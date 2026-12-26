// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appTitle => 'Gamez';

  @override
  String get homeTagline =>
      '100 giochi di logica. Scegline uno e batti il tuo record!';

  @override
  String get homeSearchHint => 'Cerca giochi…';

  @override
  String get homeNoResults => 'Nessun gioco trovato.';

  @override
  String get homeCategoryAll => 'Tutti';

  @override
  String get settingsTitle => 'Impostazioni';

  @override
  String get settingsSectionLook => 'Aspetto';

  @override
  String get settingsColors => 'Colori';

  @override
  String get paletteNamePow => 'Pow';

  @override
  String get paletteNameJungle => 'Giungla';

  @override
  String get paletteNamePopArt => 'Pop art';

  @override
  String get settingsTheme => 'Tema';

  @override
  String get settingsThemeLight => 'Chiaro';

  @override
  String get settingsThemeDark => 'Scuro';

  @override
  String get settingsThemeSystem => 'Sistema';

  @override
  String get settingsTextSize => 'Dimensione del testo';

  @override
  String get settingsTextSizeStandard => 'Standard';

  @override
  String get settingsTextSizeLarge => 'Grande';

  @override
  String get settingsTextSizeLarger => 'Più grande';

  @override
  String get settingsLanguage => 'Lingua';

  @override
  String get settingsLanguageDevice => 'Lingua del dispositivo';

  @override
  String get settingsSectionSound => 'Suono e vibrazione';

  @override
  String get settingsSounds => 'Suoni';

  @override
  String get settingsSoundsSubtitle =>
      'Effetti sonori da fumetto su mosse, vittorie ed errori.';

  @override
  String get settingsVibration => 'Vibrazione';

  @override
  String get settingsVibrationSubtitle =>
      'Una leggera vibrazione su mosse, vittorie ed errori.';

  @override
  String get settingsMotion => 'Movimento';

  @override
  String get settingsMotionOff =>
      'Le animazioni sono disattivate, come da impostazione di riduzione del movimento del dispositivo.';

  @override
  String get settingsMotionOn =>
      'I giochi sono animati. Attiva la riduzione del movimento nelle impostazioni del dispositivo per spegnere le animazioni.';

  @override
  String get settingsSectionSupport => 'Supporto e info';

  @override
  String get settingsAbout => 'Informazioni';

  @override
  String get settingsLicenses => 'Licenze';

  @override
  String get settingsAboutBlurb =>
      '100 giochi di logica, disegnati come un fumetto.';

  @override
  String get feedbackProblemTitle => 'Segnala un problema';

  @override
  String get feedbackIdeaTitle => 'Suggerisci una funzione';

  @override
  String get feedbackOtherTitle => 'Invia un feedback';

  @override
  String get feedbackProblemSubtitle =>
      'Qualcosa di rotto, sbagliato o poco chiaro';

  @override
  String get feedbackIdeaSubtitle =>
      'Un\'idea per rendere Gamez più divertente';

  @override
  String get feedbackOtherSubtitle => 'Qualsiasi altra cosa vuoi farci sapere';

  @override
  String get feedbackProblemChip => 'Problema';

  @override
  String get feedbackIdeaChip => 'Idea';

  @override
  String get feedbackOtherChip => 'Feedback';

  @override
  String get feedbackCouldNotOpen =>
      'Impossibile aprire il sito. Copia il messaggio e incollalo su ikompoz.com/contact.';

  @override
  String get feedbackCopiedPasteIt =>
      'Copiato. Incollalo su ikompoz.com/contact.';

  @override
  String get feedbackCopyMessage => 'Copia il mio messaggio';

  @override
  String get feedbackContinue => 'Continua su ikompoz.com';

  @override
  String get feedbackProblemIntro =>
      'Dicci cosa è andato storto. Leggiamo ogni segnalazione e una descrizione chiara aiuta a risolvere prima.';

  @override
  String get feedbackIdeaIntro =>
      'Cosa renderebbe Gamez migliore per te? Leggiamo ogni idea, che sia un nuovo gioco, un nuovo livello o una piccola modifica.';

  @override
  String get feedbackOtherIntro =>
      'Qualcosa che ti piace, qualcosa che non ti piace, qualcosa che vorresti diverso. Leggiamo ogni messaggio.';

  @override
  String get feedbackProblemHint =>
      'A quale gioco stavi giocando, cosa è successo e cosa ti aspettavi?';

  @override
  String get feedbackIdeaHint =>
      'Cosa vorresti giocare o fare che oggi non puoi?';

  @override
  String get feedbackOtherHint => 'Il tuo messaggio';

  @override
  String feedbackMinLength(int count) {
    return 'Scrivi almeno $count caratteri.';
  }

  @override
  String get feedbackPrivacyNote =>
      'Il messaggio si apre sul nostro sito, dove aggiungi nome ed email per ricevere risposta. Non inserire dati personali nel messaggio stesso.';

  @override
  String get feedbackIncludeDetails => 'Includi dettagli tecnici';

  @override
  String get feedbackIncludeDetailsSubtitle =>
      'Ci aiuta a trovare prima la causa. Niente in essi ti identifica.';

  @override
  String get feedbackHideDetails => 'Nascondi dettagli';

  @override
  String get feedbackSeeDetails => 'Vedi cosa viene inviato';

  @override
  String get feedbackProblemThanks =>
      'La segnalazione è già compilata sul nostro sito. Aggiungi nome ed email e premi Invia. Le leggiamo tutte e risolviamo il possibile il prima possibile.';

  @override
  String get feedbackIdeaThanks =>
      'La tua idea è già compilata sul nostro sito. Aggiungi nome ed email e premi Invia. Ogni suggerimento viene letto e valutato quando pianifichiamo le novità.';

  @override
  String get feedbackOtherThanks =>
      'Il tuo messaggio è già compilato sul nostro sito. Aggiungi nome ed email e premi Invia: li leggiamo tutti.';

  @override
  String get feedbackAlmostThere => 'Quasi fatto';

  @override
  String get feedbackYourReference => 'Il tuo riferimento';

  @override
  String get feedbackReferenceNote =>
      'È nell\'oggetto. Citalo se ci scrivi riguardo a questo messaggio.';

  @override
  String get commonCopy => 'Copia';

  @override
  String get commonCopied => 'Copiato';

  @override
  String get commonDone => 'Fatto';

  @override
  String get commonCancel => 'Annulla';

  @override
  String get commonNewGame => 'Nuova partita';

  @override
  String get gameRestartTitle => 'Iniziare una nuova partita?';

  @override
  String get gameRestartBody => 'I progressi attuali andranno persi.';

  @override
  String get gameHowToPlay => 'Come si gioca';

  @override
  String get gameNewGameTooltip => 'Nuova partita';

  @override
  String get gameNewPersonalBest => 'Nuovo record personale!';

  @override
  String get howToPlayObjective => 'Obiettivo';

  @override
  String get howToPlayTips => 'Consigli';

  @override
  String get game01Name => '2048';

  @override
  String get game02Name => 'Sudoku';

  @override
  String get game03Name => 'Campo minato';

  @override
  String get game04Name => 'Serpente';

  @override
  String get game05Name => 'Blocchi cadenti';

  @override
  String get game06Name => 'Gioco del 15';

  @override
  String get game07Name => 'Quattro in fila';

  @override
  String get game08Name => 'Nonogramma';

  @override
  String get game09Name => 'Indovina la parola';

  @override
  String get game10Name => 'Luci spente';

  @override
  String get game11Name => 'Decifra il codice';

  @override
  String get game12Name => 'Inondazione';

  @override
  String get game13Name => 'Flussi';

  @override
  String get game14Name => 'Sokoban';

  @override
  String get game15Name => 'Tubi';

  @override
  String get game16Name => 'Eco di colori';

  @override
  String get game17Name => 'Trova le coppie';

  @override
  String get game18Name => 'Battaglia navale';

  @override
  String get game19Name => 'Impiccato';

  @override
  String get game20Name => 'Crucipuzzle';

  @override
  String get game21Name => 'Mini cruciverba';

  @override
  String get game22Name => 'Gioco dell\'8';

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
  String get game28Name => 'Tende';

  @override
  String get game29Name => 'Fette di nonogramma';

  @override
  String get game30Name => 'Gabbie di calcolo';

  @override
  String get game31Name => 'Criptoaritmetica';

  @override
  String get game32Name => 'Quadrato magico';

  @override
  String get game33Name => 'Porte logiche';

  @override
  String get game34Name => 'Nim';

  @override
  String get game35Name => 'Punti e quadrati';

  @override
  String get game36Name => 'Tris';

  @override
  String get game37Name => 'Gomoku';

  @override
  String get game38Name => 'Reversi';

  @override
  String get game39Name => 'Problemi di scacchi';

  @override
  String get game40Name => 'Dama';

  @override
  String get game41Name => 'Mahjong solitario';

  @override
  String get game42Name => 'Solitario Klondike';

  @override
  String get game43Name => 'FreeCell';

  @override
  String get game44Name => 'Solitario Spider';

  @override
  String get game45Name => 'Mancala';

  @override
  String get game46Name => 'Torre di Hanoi';

  @override
  String get game47Name => 'Labirinto';

  @override
  String get game48Name => 'Percorso minimo';

  @override
  String get game49Name => 'Ponti';

  @override
  String get game50Name => 'Puzzle binario';

  @override
  String get game51Name => 'Indovinello di Einstein';

  @override
  String get game52Name => 'Battaglia di stelle';

  @override
  String get game53Name => 'Termometri';

  @override
  String get game54Name => 'Binairo';

  @override
  String get game55Name => 'Grattacieli';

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
  String get game61Name => 'Galassie';

  @override
  String get game62Name => 'Yin-Yang';

  @override
  String get game63Name => 'Dominosa';

  @override
  String get game64Name => 'Masyu';

  @override
  String get game65Name => 'Ruscello';

  @override
  String get game66Name => 'Mochikoro';

  @override
  String get game67Name => 'Shakashaka';

  @override
  String get game68Name => 'Puzzle a blocchi';

  @override
  String get game69Name => 'Tangram';

  @override
  String get game70Name => 'Pentamini';

  @override
  String get game71Name => 'Ordina i colori';

  @override
  String get game72Name => 'Ordina l\'acqua';

  @override
  String get game73Name => 'Ordina le palline';

  @override
  String get game74Name => 'Solitario con pioli';

  @override
  String get game75Name => 'Solitario a rombo';

  @override
  String get game76Name => 'Ora di punta';

  @override
  String get game77Name => 'Fuga del blocco';

  @override
  String get game78Name => 'Ingorgo al parcheggio';

  @override
  String get game79Name => 'Puzzle logico';

  @override
  String get game80Name => 'Labirinto di specchi';

  @override
  String get game81Name => 'Scatola laser';

  @override
  String get game82Name => 'Incrocio di numeri';

  @override
  String get game83Name => 'Sudoku irregolare';

  @override
  String get game84Name => 'Sudoku a frecce';

  @override
  String get game85Name => 'Killer Sudoku';

  @override
  String get game86Name => 'N regine';

  @override
  String get game87Name => 'Giro del cavallo';

  @override
  String get game88Name => 'Colora la mappa';

  @override
  String get game89Name => 'Cammino euleriano';

  @override
  String get game90Name => 'Terne';

  @override
  String get game91Name => 'Gioco del 24';

  @override
  String get game92Name => 'Numero obiettivo';

  @override
  String get game93Name => 'Indovina la sequenza';

  @override
  String get game94Name => 'L\'intruso';

  @override
  String get game95Name => 'Sequenza di sblocco';

  @override
  String get game96Name => 'Rotazione mentale';

  @override
  String get game97Name => 'Sfida Stroop';

  @override
  String get game98Name => 'Tempo di reazione';

  @override
  String get game99Name => 'Decifratore';

  @override
  String get game100Name => 'Labirinto scorrevole';

  @override
  String get categoryArcade => 'Arcade';

  @override
  String get categoryCard => 'Carte';

  @override
  String get categoryChess => 'Scacchi';

  @override
  String get categoryCognitive => 'Cognitivi';

  @override
  String get categoryDeduction => 'Deduzione';

  @override
  String get categoryFitting => 'Incastri';

  @override
  String get categoryGraph => 'Grafi';

  @override
  String get categoryJumping => 'Salti';

  @override
  String get categoryLogic => 'Logica';

  @override
  String get categoryMatching => 'Abbinamenti';

  @override
  String get categoryMath => 'Matematica';

  @override
  String get categoryMemory => 'Memoria';

  @override
  String get categoryNavigation => 'Navigazione';

  @override
  String get categoryNumber => 'Numeri';

  @override
  String get categoryOptics => 'Ottica';

  @override
  String get categoryPath => 'Percorsi';

  @override
  String get categoryPattern => 'Schemi';

  @override
  String get categoryPuzzle => 'Rompicapo';

  @override
  String get categoryRotation => 'Rotazione';

  @override
  String get categorySliding => 'Scorrimento';

  @override
  String get categorySorting => 'Ordinamento';

  @override
  String get categorySpatial => 'Spaziale';

  @override
  String get categoryStrategy => 'Strategia';

  @override
  String get categoryToggle => 'Interruttori';

  @override
  String get categoryTwoPlayer => 'Due giocatori';

  @override
  String get categoryWord => 'Parole';

  @override
  String get game01Description => 'Unisci le tessere fino a 2048.';

  @override
  String get game02Description =>
      'Inserisci le cifre 1–9 senza ripeterle in riga, colonna o riquadro.';

  @override
  String get game03Description => 'Scopri le caselle e segna le mine.';

  @override
  String get game04Description => 'Mangia, cresci ed evita te stesso.';

  @override
  String get game05Description =>
      'Impila i pezzi che cadono e completa le righe.';

  @override
  String get game06Description => 'Fai scorrere le tessere 1–15 in ordine.';

  @override
  String get game07Description => 'Lascia cadere i dischi e allineane 4.';

  @override
  String get game08Description =>
      'Riempi le caselle seguendo gli indizi di righe e colonne.';

  @override
  String get game09Description =>
      'Indovina la parola di 5 lettere in 6 tentativi.';

  @override
  String get game10Description => 'Accendi e spegni finché sono tutte spente.';

  @override
  String get game11Description => 'Indovina il codice segreto di 4 colori.';

  @override
  String get game12Description =>
      'Scegli i colori per conquistare tutta la griglia.';

  @override
  String get game13Description =>
      'Collega i punti dello stesso colore riempiendo tutte le caselle.';

  @override
  String get game14Description => 'Spingi le casse sulle caselle obiettivo.';

  @override
  String get game15Description =>
      'Ruota i tubi per collegare la sorgente allo scarico.';

  @override
  String get game16Description =>
      'Ripeti una sequenza di colori sempre più lunga.';

  @override
  String get game17Description => 'Gira le carte e trova le coppie.';

  @override
  String get game18Description => 'Affonda la flotta nemica.';

  @override
  String get game19Description =>
      'Indovina la parola prima che l\'impiccato sia disegnato.';

  @override
  String get game20Description =>
      'Trova le parole nascoste in una griglia di lettere.';

  @override
  String get game21Description => 'Risolvi un cruciverba 5×5.';

  @override
  String get game22Description => 'Fai scorrere 8 tessere in ordine.';

  @override
  String get game23Description =>
      'Inserisci cifre perché ogni tratto dia la somma indicata.';

  @override
  String get game24Description =>
      'Annerisci caselle per eliminare i numeri doppi.';

  @override
  String get game25Description => 'Dividi la griglia in isole e mare.';

  @override
  String get game26Description =>
      'Traccia un unico anello chiuso che rispetti i numeri.';

  @override
  String get game27Description =>
      'Posiziona lampadine per illuminare ogni casella bianca.';

  @override
  String get game28Description =>
      'Metti le tende accanto agli alberi senza che si tocchino.';

  @override
  String get game29Description => 'Ricostruisci una forma da 3 strisce.';

  @override
  String get game30Description =>
      'Riempi la griglia rispettando i calcoli di ogni gabbia.';

  @override
  String get game31Description =>
      'Scopri quale cifra si nasconde dietro ogni lettera.';

  @override
  String get game32Description =>
      'Disponi i numeri perché tutte le linee diano la stessa somma.';

  @override
  String get game33Description => 'Segui i bit attraverso le porte AND/OR/NOT.';

  @override
  String get game34Description =>
      'Togli gli oggetti con strategia per vincere.';

  @override
  String get game35Description => 'Chiudi i quadrati per fare punti.';

  @override
  String get game36Description => 'Fai tris.';

  @override
  String get game37Description =>
      'Vince chi allinea per primo 5 pedine su 15×15.';

  @override
  String get game38Description =>
      'Gira le pedine avversarie per dominare la scacchiera.';

  @override
  String get game39Description => 'Risolvi problemi di matto in 1 e in 2.';

  @override
  String get game40Description => 'Cattura tutte le pedine avversarie.';

  @override
  String get game41Description => 'Rimuovi le coppie di tessere libere uguali.';

  @override
  String get game42Description =>
      'Costruisci quattro basi per seme, dall\'Asso al Re.';

  @override
  String get game43Description =>
      'Libera tutte le carte usando quattro celle libere.';

  @override
  String get game44Description =>
      'Forma sequenze complete dello stesso seme e rimuovile.';

  @override
  String get game45Description =>
      'Semina le pietre per riempire il tuo granaio.';

  @override
  String get game46Description => 'Sposta la pila di dischi su un altro piolo.';

  @override
  String get game47Description => 'Attraversa un labirinto generato a caso.';

  @override
  String get game48Description =>
      'Guarda BFS e A* trovare il percorso più breve.';

  @override
  String get game49Description =>
      'Collega le isole con il giusto numero di ponti.';

  @override
  String get game50Description =>
      'Riempi con 0 e 1, in equilibrio e senza doppioni.';

  @override
  String get game51Description => 'Deduci dagli indizi chi possiede il pesce.';

  @override
  String get game52Description => 'Metti 2 stelle per riga, colonna e regione.';

  @override
  String get game53Description =>
      'Riempi i termometri secondo i numeri di righe e colonne.';

  @override
  String get game54Description =>
      'Puzzle binario 6×6 con regole di equilibrio.';

  @override
  String get game55Description =>
      'Inserisci le altezze in base agli edifici visibili dal bordo.';

  @override
  String get game56Description =>
      'Inserisci cifre rispettando i segni di disuguaglianza.';

  @override
  String get game57Description =>
      'Metti numeri consecutivi vicini, anche in diagonale.';

  @override
  String get game58Description =>
      'Metti numeri consecutivi in caselle adiacenti, senza diagonali.';

  @override
  String get game59Description => 'Calcoli nelle gabbie senza cifre ripetute.';

  @override
  String get game60Description =>
      'Riempi le regioni con 1–N, senza cifre uguali vicine.';

  @override
  String get game61Description =>
      'Crea regioni simmetriche per rotazione attorno ai punti.';

  @override
  String get game62Description =>
      'Colora le caselle di bianco o nero; ogni colore resta unito.';

  @override
  String get game63Description =>
      'Scopri come sono disposte le tessere del domino.';

  @override
  String get game64Description =>
      'Traccia un anello che rispetti i cerchi bianchi e neri.';

  @override
  String get game65Description =>
      'Annerisci caselle lasciando scorrere l\'acqua; decidono gli indizi agli angoli.';

  @override
  String get game66Description =>
      'Forma isole rettangolari con un numero pari alla loro area.';

  @override
  String get game67Description =>
      'Posiziona triangoli che formino rettangoli bianchi.';

  @override
  String get game68Description =>
      'Trascina i blocchi per completare linee su una griglia 10×10.';

  @override
  String get game69Description => 'Disponi i 7 pezzi per riempire una sagoma.';

  @override
  String get game70Description =>
      'Sistema tutti i 12 pentamini in un rettangolo.';

  @override
  String get game71Description =>
      'Versa il liquido finché ogni provetta ha un solo colore.';

  @override
  String get game72Description =>
      'Ordina provette con 4 strati di liquido colorato.';

  @override
  String get game73Description =>
      'Sposta le palline finché ogni provetta ha un solo colore.';

  @override
  String get game74Description =>
      'Salta i pioli finché ne resta uno al centro.';

  @override
  String get game75Description => 'Variante del solitario su tavola a rombo.';

  @override
  String get game76Description =>
      'Sposta le auto per liberare quella rossa dall\'ingorgo.';

  @override
  String get game77Description =>
      'Fai scorrere i blocchi per liberare il pezzo d\'uscita.';

  @override
  String get game78Description => 'Fai uscire le auto dal parcheggio.';

  @override
  String get game79Description =>
      'Ruota i pezzi finché tutti i bordi combaciano.';

  @override
  String get game80Description =>
      'Metti specchi per guidare il laser verso i bersagli.';

  @override
  String get game81Description =>
      'Deduci gli specchi nascosti dai punti di entrata e uscita del laser.';

  @override
  String get game82Description =>
      'Togli numeri finché righe e colonne danno la somma senza doppioni.';

  @override
  String get game83Description => 'Sudoku con regioni di forma irregolare.';

  @override
  String get game84Description =>
      'Sudoku in cui le cifre di una freccia sommano il suo cerchio.';

  @override
  String get game85Description => 'Sudoku con somme nelle gabbie.';

  @override
  String get game86Description => 'Disponi N regine senza che si attacchino.';

  @override
  String get game87Description =>
      'Visita ogni casella una sola volta con il cavallo.';

  @override
  String get game88Description =>
      'Colora una mappa con 4 colori, senza vicini uguali.';

  @override
  String get game89Description =>
      'Percorri tutti i lati una sola volta senza staccare la penna.';

  @override
  String get game90Description =>
      'Trova 3 carte con ogni caratteristica tutta uguale o tutta diversa.';

  @override
  String get game91Description => 'Usa 4 numeri e le operazioni per fare 24.';

  @override
  String get game92Description =>
      'Combina 6 numeri per raggiungere un obiettivo di 3 cifre.';

  @override
  String get game93Description =>
      'Indovina il termine successivo di una sequenza.';

  @override
  String get game94Description => 'Tocca l\'elemento che non c\'entra.';

  @override
  String get game95Description =>
      'Memorizza e ripeti uno schema sulla griglia di punti.';

  @override
  String get game96Description => 'Riconosci la forma ruotata correttamente.';

  @override
  String get game97Description =>
      'Tocca il colore dell\'inchiostro, non quello scritto.';

  @override
  String get game98Description => 'Tocca il lampo il più in fretta possibile.';

  @override
  String get game99Description => 'Decifra frasi in codice a sostituzione.';

  @override
  String get game100Description =>
      'Fai rotolare una pallina nel labirinto con uno swipe.';

  @override
  String get commonScore => 'Punti';

  @override
  String get commonBest => 'Record';

  @override
  String get commonKeepPlaying => 'Continua a giocare';

  @override
  String get commonNoMovesLeft => 'Nessuna mossa rimasta';

  @override
  String commonFinalScore(Object score) {
    return 'Punteggio finale: $score';
  }

  @override
  String get commonBoardSize => 'Dimensione del tabellone';

  @override
  String get commonDifficulty => 'Difficoltà';

  @override
  String get commonEasy => 'Facile';

  @override
  String get commonMedium => 'Medio';

  @override
  String get commonHard => 'Difficile';

  @override
  String get commonTime => 'Tempo';

  @override
  String get commonMoves => 'Mosse';

  @override
  String get commonLevel => 'Livello';

  @override
  String get commonPause => 'Pausa';

  @override
  String get commonPlay => 'Gioca';

  @override
  String get commonStart => 'Inizia';

  @override
  String get commonGameOver => 'Partita finita';

  @override
  String get commonYouWin => 'Hai vinto!';

  @override
  String get commonDrawBoardFull => 'Pareggio: il tabellone è pieno';

  @override
  String commonCellAt(Object row, Object col) {
    return 'Riga $row, colonna $col';
  }

  @override
  String commonCellState(Object cell, Object state) {
    return '$cell, $state';
  }

  @override
  String get commonEmpty => 'vuota';

  @override
  String commonSolvedInTime(Object time) {
    return 'Risolto in $time';
  }

  @override
  String commonSolvedInMoves(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Risolto in $count mosse',
      one: 'Risolto in $count mossa',
    );
    return '$_temp0';
  }

  @override
  String get commonShowHint => 'Mostra un suggerimento';

  @override
  String get commonRetryPuzzle => 'Riprova questo puzzle';

  @override
  String get commonErase => 'Cancella';

  @override
  String get commonDelete => 'Elimina';

  @override
  String get commonYou => 'Tu';

  @override
  String get commonAi => 'IA';

  @override
  String get commonAiDifficulty => 'Difficoltà dell\'IA';

  @override
  String get commonAiThinking => 'L\'IA sta pensando…';

  @override
  String get commonTapNewGame => 'Tocca «Nuova partita» per giocare ancora.';

  @override
  String get commonMistakes => 'Errori';

  @override
  String get commonSolved => 'Risolti';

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
    return '$size×$size — più facile';
  }

  @override
  String commonGridSizeHarder(Object size) {
    return '$size×$size — più difficile';
  }

  @override
  String get g01Objective => 'Unisci le tessere fino a crearne una da 2048.';

  @override
  String get g01Rule1 =>
      'Scorri (o usa le frecce) per spostare tutte le tessere in una direzione.';

  @override
  String get g01Rule2 =>
      'Due tessere con lo stesso numero si uniscono in una che vale il doppio.';

  @override
  String get g01Rule3 =>
      'Dopo ogni mossa che cambia il tabellone compare un nuovo 2 o 4.';

  @override
  String get g01Rule4 =>
      'La partita finisce quando il tabellone è pieno e non restano unioni.';

  @override
  String get g01Tip1 =>
      'Tieni la tessera più alta in un angolo e costruisci una fila verso di essa.';

  @override
  String get g01Tip2 =>
      'Evita di scorrere nella direzione che sposterebbe la tessera più alta.';

  @override
  String g01Reached(Object tile) {
    return 'Hai raggiunto $tile!';
  }

  @override
  String get g01KeepGoing => 'Continua per un punteggio più alto.';

  @override
  String g01Board(Object size, Object target) {
    return '$size×$size fino a $target';
  }

  @override
  String g01BoardHarder(Object size, Object target) {
    return '$size×$size fino a $target — più difficile';
  }

  @override
  String g01BoardRoomier(Object size, Object target) {
    return '$size×$size fino a $target — più spazio';
  }

  @override
  String get g01Footer => 'Scorri per spostare le tessere.';

  @override
  String get g02Objective =>
      'Riempi ogni casella vuota perché ogni riga, colonna e riquadro 3×3 contenga le cifre da 1 a 9 una sola volta.';

  @override
  String get g02Rule1 =>
      'Tocca una casella per sceglierla, poi tocca una cifra per riempirla.';

  @override
  String get g02Rule2 =>
      'Tocca di nuovo la stessa cifra, o usa il tasto Cancella, per svuotare una casella.';

  @override
  String get g02Rule3 =>
      'Gli indizi iniziali sono in grassetto e non si possono cambiare.';

  @override
  String get g02Rule4 =>
      'Le cifre ripetute vengono evidenziate, così gli errori si notano subito.';

  @override
  String get g02Tip1 =>
      'Cerca righe, colonne o riquadri che hanno già otto cifre.';

  @override
  String get g02Tip2 =>
      'Se ti blocchi, usa un suggerimento: riempie correttamente una casella.';

  @override
  String get g02RevealCell => 'Rivela una casella';

  @override
  String g02CellsLeft(Object count) {
    return 'Ne restano $count';
  }

  @override
  String g02HintsUsed(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count suggerimenti usati: risolvi senza suggerimenti per un record.',
      one:
          '$count suggerimento usato: risolvi senza suggerimenti per un record.',
    );
    return '$_temp0';
  }

  @override
  String get g03Objective =>
      'Scopri tutte le caselle che non nascondono una mina.';

  @override
  String get g03Rule1 =>
      'Tocca una casella per scoprirla. Il primo tocco è sempre sicuro.';

  @override
  String get g03Rule2 => 'Un numero indica quante mine toccano quella casella.';

  @override
  String get g03Rule3 =>
      'Tieni premuta una casella per segnare una possibile mina.';

  @override
  String get g03Rule4 =>
      'Tocca un numero scoperto con tutte le sue mine segnate per liberare il resto.';

  @override
  String get g03Rule5 => 'Se scopri una mina, il round finisce.';

  @override
  String get g03Tip1 =>
      'Comincia dal centro: il primo tocco libera sempre un\'intera zona.';

  @override
  String get g03Tip2 =>
      'Un «1» che tocca una sola casella coperta significa che lì c\'è una mina.';

  @override
  String g03ClearedIn(Object time) {
    return 'Sgomberato in $time';
  }

  @override
  String get g03HitMine => 'Hai colpito una mina';

  @override
  String get g03MinesShown => 'Le mine rimanenti sono mostrate in rosso.';

  @override
  String get g03Mines => 'Mine';

  @override
  String get g03Reveal => 'Scopri';

  @override
  String get g03Flag => 'Bandiera';

  @override
  String get g03Flagged => 'segnata';

  @override
  String get g03Hidden => 'coperta';

  @override
  String get g03Mine => 'mina';

  @override
  String get g04Objective => 'Mangia più che puoi senza schiantarti.';

  @override
  String get g04Rule1 => 'Scorri, o usa le frecce, per guidare il serpente.';

  @override
  String get g04Rule2 => 'Ogni boccone vale 10 punti e allunga il serpente.';

  @override
  String get g04Rule3 => 'Il serpente accelera mentre cresce.';

  @override
  String get g04Rule4 =>
      'Sbattere contro un muro o il tuo corpo chiude la partita.';

  @override
  String get g04Tip1 =>
      'Puoi seguire la tua coda senza pericolo: si sposta in tempo.';

  @override
  String get g04Tip2 =>
      'All\'inizio resta sui bordi e lascia libero il centro.';

  @override
  String get g04Perfect => 'Partita perfetta: hai riempito il campo!';

  @override
  String g04LengthScore(Object length, Object score) {
    return 'Lunghezza $length · Punti $score';
  }

  @override
  String get g04Length => 'Lunghezza';

  @override
  String get g04FooterRunning => 'Scorri per sterzare.';

  @override
  String get g04FooterIdle => 'Scorri o premi Gioca per iniziare.';

  @override
  String get g05Objective =>
      'Completa più righe che puoi prima che la pila arrivi in cima.';

  @override
  String get g05Rule1 =>
      'Scorri a sinistra o a destra per spostare il pezzo; tocca per ruotarlo.';

  @override
  String get g05Rule2 =>
      'Scorri verso il basso per far cadere subito il pezzo.';

  @override
  String get g05Rule3 => 'Riempi un\'intera riga per eliminarla e fare punti.';

  @override
  String get g05Rule4 => 'Eliminare più righe insieme vale molti più punti.';

  @override
  String get g05Rule5 =>
      'Ogni dieci righe sale il livello e i pezzi cadono più veloci.';

  @override
  String get g05Tip1 => 'Il contorno tenue mostra dove atterrerà il pezzo.';

  @override
  String get g05Tip2 =>
      'Metti da parte un pezzo che non puoi ancora piazzare e riprendilo dopo.';

  @override
  String get g05Tip3 =>
      'Lascia una colonna libera perché un pezzo lungo elimini quattro righe.';

  @override
  String get g05Lines => 'Righe';

  @override
  String get g05ToppedOut => 'La pila è arrivata in cima';

  @override
  String g05LinesLevel(Object lines, Object level) {
    return 'Righe: $lines · Livello: $level';
  }

  @override
  String get g05FieldRunning =>
      'Campo di gioco. Tocca per ruotare; scorri per spostare o far cadere.';

  @override
  String get g05FieldIdle => 'Campo di gioco. Tocca per iniziare.';

  @override
  String get g05Hold => 'Riserva';

  @override
  String get g05Next => 'Prossimo';

  @override
  String g05SlotEmpty(Object slot) {
    return '$slot: vuoto';
  }

  @override
  String g05SlotPiece(Object slot, Object piece) {
    return '$slot: pezzo $piece';
  }

  @override
  String get g05MoveLeft => 'Sposta a sinistra';

  @override
  String get g05Rotate => 'Ruota';

  @override
  String get g05HardDrop => 'Caduta immediata';

  @override
  String get g05MoveRight => 'Sposta a destra';

  @override
  String get g06Objective =>
      'Fai scorrere le tessere finché vanno da 1 a 15, con lo spazio vuoto in fondo.';

  @override
  String get g06Rule1 =>
      'Tocca una tessera nella stessa riga o colonna dello spazio vuoto.';

  @override
  String get g06Rule2 =>
      'Tutta la riga o colonna tra la tessera e lo spazio scorre insieme.';

  @override
  String get g06Rule3 => 'Le tessere già al posto giusto sono evidenziate.';

  @override
  String get g06Tip1 =>
      'Risolvi prima la riga in alto, poi la colonna a sinistra, e procedi verso l\'interno.';

  @override
  String get g06Tip2 => 'Ogni tabellone proposto è sicuramente risolvibile.';

  @override
  String get g06Placed => 'A posto';

  @override
  String get g06Footer => 'Tocca una tessera in rilievo per farla scorrere.';

  @override
  String g06Tile(Object value, Object row, Object col) {
    return 'Tessera $value, riga $row, colonna $col';
  }

  @override
  String g06TileMovable(Object value, Object row, Object col) {
    return 'Tessera $value, riga $row, colonna $col, si può spostare';
  }

  @override
  String get g07Objective => 'Allinea quattro dei tuoi dischi prima dell\'IA.';

  @override
  String get g07Rule1 => 'Tocca una colonna per lasciarci cadere un disco.';

  @override
  String get g07Rule2 => 'I dischi si impilano dal basso verso l\'alto.';

  @override
  String get g07Rule3 =>
      'Quattro in fila vincono: in orizzontale, verticale o diagonale.';

  @override
  String get g07Rule4 => 'Se il tabellone si riempie senza linee, è pareggio.';

  @override
  String get g07Tip1 =>
      'La colonna centrale fa parte del maggior numero di linee vincenti.';

  @override
  String get g07Tip2 => 'Cerca una mossa che ti dia due minacce insieme.';

  @override
  String get g07FourInRow => 'Quattro in fila.';

  @override
  String get g07AiWins => 'Vince l\'IA';

  @override
  String get g07TryCentre => 'La prossima volta prova la colonna centrale.';

  @override
  String get g07YourTurn =>
      'Tocca a te: tocca una colonna per far cadere un disco.';

  @override
  String g07ColumnDrop(Object col) {
    return 'Colonna $col, tocca per far cadere';
  }

  @override
  String g07ColumnFull(Object col) {
    return 'Colonna $col, piena';
  }

  @override
  String get g08Objective =>
      'Riempi le caselle che formano l\'immagine nascosta.';

  @override
  String get g08Rule1 =>
      'I numeri accanto a righe e colonne indicano in ordine i gruppi di caselle piene.';

  @override
  String get g08Rule2 =>
      'L\'indizio «3 1» significa tre piene, almeno un vuoto, poi una piena.';

  @override
  String get g08Rule3 =>
      'Tocca una casella per riempirla; toccala di nuovo per svuotarla.';

  @override
  String get g08Rule4 =>
      'Usa la modalità croce per segnare le caselle che sai vuote.';

  @override
  String get g08Rule5 =>
      'Un indizio diventa tenue quando la linea lo rispetta.';

  @override
  String get g08Tip1 =>
      'Inizia dagli indizi più lunghi: hanno meno posizioni possibili.';

  @override
  String get g08Tip2 =>
      'Ogni puzzle si risolve per deduzione; non serve mai tirare a indovinare.';

  @override
  String get g08ClearMarks => 'Cancella i segni';

  @override
  String get g08Left => 'Rimaste';

  @override
  String get g08Complete => 'Immagine completa!';

  @override
  String get g08NoMistakes => 'Risolto senza un solo errore.';

  @override
  String g08MistakesAlongTheWay(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count errori lungo la strada.',
      one: '$count errore lungo la strada.',
    );
    return '$_temp0';
  }

  @override
  String get g08Fill => 'Riempi';

  @override
  String get g08Cross => 'Croce';

  @override
  String get g08Filled => 'piena';

  @override
  String get g08Crossed => 'barrata';

  @override
  String get g09Objective =>
      'Indovina la parola nascosta di cinque lettere in sei tentativi.';

  @override
  String get g09Rule1 =>
      'Scrivi una parola di cinque lettere e premi Invio per inviarla.';

  @override
  String get g09Rule2 =>
      'Una casella verde: la lettera è giusta e al posto giusto.';

  @override
  String get g09Rule3 =>
      'Una casella gialla: la lettera c\'è, ma in un altro punto.';

  @override
  String get g09Rule4 => 'Una casella grigia: la lettera non c\'è proprio.';

  @override
  String get g09Rule5 =>
      'La tastiera si colora man mano che scopri le lettere.';

  @override
  String get g09Rule6 =>
      'Modalità difficile (la fiamma, prima del primo tentativo): devi usare ogni indizio visto — le verdi restano al loro posto, le gialle devono comparire.';

  @override
  String get g09Tip1 =>
      'Comincia con una parola ricca di vocali e consonanti comuni.';

  @override
  String get g09Tip2 =>
      'Una lettera ripetuta viene segnata solo quante volte compare nella risposta.';

  @override
  String get g09HardOn => 'Modalità difficile: gli indizi rivelati vanno usati';

  @override
  String get g09HardOff => 'Modalità difficile disattivata';

  @override
  String get g09TooShort => 'Lettere insufficienti';

  @override
  String get g09NotAWord => 'Non è nell\'elenco di parole';

  @override
  String get g09RoundOver => 'Il round è finito';

  @override
  String get g09UseHints => 'Usa gli indizi';

  @override
  String g09MustPlace(Object position, Object letter) {
    return 'La lettera $position deve essere $letter.';
  }

  @override
  String g09MustContain(Object letter) {
    return 'La parola deve contenere $letter.';
  }

  @override
  String g09SolvedIn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Risolto in $count tentativi',
      one: 'Risolto in $count tentativo',
    );
    return '$_temp0';
  }

  @override
  String g09StreakValue(Object count) {
    return 'Serie: $count';
  }

  @override
  String get g09NextWord => 'Parola successiva';

  @override
  String g09WordWas(Object word) {
    return 'La parola era $word';
  }

  @override
  String get g09StreakReset => 'La tua serie si è azzerata.';

  @override
  String get g09TryAnother => 'Provane un\'altra';

  @override
  String get g09HardModeOnTooltip => 'Modalità difficile attiva';

  @override
  String get g09HardModeTooltip =>
      'Modalità difficile (prima del primo tentativo)';

  @override
  String get g09Tries => 'Tentativi';

  @override
  String get g09Correct => 'giusta';

  @override
  String get g09WrongPlace => 'posto sbagliato';

  @override
  String get g09NotInWord => 'non presente';

  @override
  String get g09NotSubmitted => 'non inviata';

  @override
  String get g09Enter => 'INVIO';

  @override
  String get g10Objective => 'Spegni tutte le luci.';

  @override
  String get g10Rule1 => 'Toccare una luce inverte lei e le quattro accanto.';

  @override
  String get g10Rule2 => 'Le vicine in diagonale non cambiano.';

  @override
  String get g10Rule3 => 'Premere due volte la stessa luce annulla l\'effetto.';

  @override
  String get g10Rule4 => 'Ogni puzzle proposto si può risolvere.';

  @override
  String get g10Tip1 =>
      'Procedi verso il basso: spegni la riga in alto, poi usa quella sotto.';

  @override
  String get g10Tip2 =>
      'L\'ordine non conta: conta solo quali luci premi e quante volte.';

  @override
  String get g10Lit => 'Accese';

  @override
  String g10AllOut(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tutto spento in $count mosse',
      one: 'Tutto spento in $count mossa',
    );
    return '$_temp0';
  }

  @override
  String get g10Footer => 'Tocca una luce per invertirla insieme alle vicine.';

  @override
  String get g10On => 'accesa';

  @override
  String get g10Off => 'spenta';

  @override
  String get commonColorBlue => 'Blu';

  @override
  String get commonColorYellow => 'Giallo';

  @override
  String get commonColorGreen => 'Verde';

  @override
  String get commonColorRed => 'Rosso';

  @override
  String get commonColorPurple => 'Viola';

  @override
  String get commonColorCyan => 'Ciano';

  @override
  String get commonColorPink => 'Rosa';

  @override
  String get commonColorOrange => 'Arancione';

  @override
  String get commonColorLime => 'Lime';

  @override
  String get commonColorNavy => 'Blu navy';

  @override
  String get commonNormal => 'Normale';

  @override
  String get commonUndo => 'Annulla';

  @override
  String get commonRestart => 'Ricomincia';

  @override
  String get commonNewPuzzle => 'Nuovo puzzle';

  @override
  String get commonNextPuzzle => 'Puzzle successivo';

  @override
  String get commonNextLevel => 'Livello successivo';

  @override
  String get commonPlayAgain => 'Gioca ancora';

  @override
  String get commonChooseLevel => 'Scegli il livello';

  @override
  String get commonPairs => 'Coppie';

  @override
  String get commonFound => 'Trovate';

  @override
  String get commonWins => 'Vittorie';

  @override
  String commonBestTime(Object time) {
    return 'Miglior tempo: $time';
  }

  @override
  String get commonOutOfMoves => 'Mosse esaurite';

  @override
  String get commonDirUp => 'su';

  @override
  String get commonDirDown => 'giù';

  @override
  String get commonDirLeft => 'sinistra';

  @override
  String get commonDirRight => 'destra';

  @override
  String get g11Objective =>
      'Scopri il codice segreto di quattro colori in dieci tentativi.';

  @override
  String get g11Rule1 =>
      'Tocca uno spazio per selezionarlo, poi un colore per inserirlo.';

  @override
  String get g11Rule2 => 'Invia quando tutti e quattro gli spazi sono pieni.';

  @override
  String get g11Rule3 =>
      'Un piolo pieno indica un colore giusto al posto giusto.';

  @override
  String get g11Rule4 =>
      'Un piolo vuoto indica un colore giusto al posto sbagliato.';

  @override
  String get g11Rule5 =>
      'La posizione dei pioli non indica a quale spazio si riferiscono.';

  @override
  String get g11Tip1 =>
      'Prima scopri quali colori ci sono, poi mettili al posto giusto.';

  @override
  String get g11Tip2 =>
      'Un suggerimento inserisce un tentativo coerente con tutto ciò che sai.';

  @override
  String g11LevelOption(Object level, Object colors) {
    return '$level · $colors colori';
  }

  @override
  String get g11SuggestGuess => 'Suggerisci un tentativo';

  @override
  String get g11Tries => 'Tentativi';

  @override
  String g11Cracked(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Decifrato in $count tentativi',
      one: 'Decifrato in $count tentativo',
    );
    return '$_temp0';
  }

  @override
  String get g11OutOfGuesses => 'Tentativi esauriti';

  @override
  String g11CodeWas(Object code) {
    return 'Il codice era $code.';
  }

  @override
  String get g11EmptySlot => 'Spazio vuoto';

  @override
  String get g11FilledSlot => 'Spazio pieno';

  @override
  String g11Feedback(Object exact, Object misplaced) {
    return '$exact esatti, $misplaced fuori posto';
  }

  @override
  String get g11Submit => 'Invia tentativo';

  @override
  String get g12Objective =>
      'Inonda tutto il tabellone con un solo colore prima di finire le mosse.';

  @override
  String get g12Rule1 => 'La tua zona parte dall\'angolo in alto a sinistra.';

  @override
  String get g12Rule2 => 'Scegli un colore per ridipingere tutta la tua zona.';

  @override
  String get g12Rule3 =>
      'Le caselle vicine di quel colore entrano nella tua zona.';

  @override
  String get g12Rule4 =>
      'Le caselle si collegano sopra, sotto, a sinistra e a destra, mai in diagonale.';

  @override
  String get g12Tip1 =>
      'Ogni campione mostra quante caselle ti farebbe guadagnare.';

  @override
  String get g12Tip2 =>
      'Il guadagno più grande subito non è sempre la mossa migliore a lungo termine.';

  @override
  String get g12PlayBestMove => 'Gioca la mossa migliore';

  @override
  String get g12Claimed => 'Conquistato';

  @override
  String g12Flooded(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Inondato in $count mosse',
      one: 'Inondato in $count mossa',
    );
    return '$_temp0';
  }

  @override
  String g12ToSpare(Object count) {
    return '$count di scorta.';
  }

  @override
  String g12ClaimedPercent(Object percent) {
    return '$percent% conquistato.';
  }

  @override
  String get g12CurrentColour => 'Colore attuale';

  @override
  String g12Gains(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Guadagna $count caselle',
      one: 'Guadagna $count casella',
    );
    return '$_temp0';
  }

  @override
  String get g13Objective =>
      'Collega ogni coppia di punti uguali e riempi tutte le caselle.';

  @override
  String get g13Rule1 =>
      'Trascina da un punto al suo compagno per disegnare un tubo.';

  @override
  String get g13Rule2 =>
      'I tubi non si incrociano: disegnare sopra un altro lo accorcia.';

  @override
  String get g13Rule3 =>
      'Torna indietro lungo un tubo per annullarne una parte.';

  @override
  String get g13Rule4 =>
      'Il puzzle è risolto solo quando ogni casella è coperta.';

  @override
  String get g13Tip1 =>
      'Inizia dai punti negli angoli e sui bordi: hanno meno percorsi.';

  @override
  String get g13Tip2 =>
      'Se una casella è raggiungibile da un solo colore, quel colore deve usarla.';

  @override
  String get g13ClearAll => 'Cancella tutti i tubi';

  @override
  String get g13Filled => 'Piene';

  @override
  String get g13Won => 'Tutti i tubi collegati';

  @override
  String g13WonDetail(Object count) {
    return 'Tabellone riempito con $count colori.';
  }

  @override
  String get g13Hint => 'Trascina da un punto al suo compagno.';

  @override
  String get g14Objective => 'Spingi ogni cassa su una casella obiettivo.';

  @override
  String get g14Rule1 =>
      'Scorri, o usa le frecce della tastiera, per camminare.';

  @override
  String get g14Rule2 =>
      'Camminando contro una cassa la spingi di una casella.';

  @override
  String get g14Rule3 =>
      'Puoi solo spingere, mai tirare, e una cassa alla volta.';

  @override
  String get g14Rule4 =>
      'Una cassa con muri su due lati vicini non si muove più.';

  @override
  String get g14Tip1 =>
      'Le casse spinte in un angolo restano bloccate; il gioco ti avviserà.';

  @override
  String get g14Tip2 => 'Annulla pure: pianificare batte tirare a indovinare.';

  @override
  String g14Complete(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Livello completato in $count mosse',
      one: 'Livello completato in $count mossa',
    );
    return '$_temp0';
  }

  @override
  String g14Pushes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count spinte.',
      one: '$count spinta.',
    );
    return '$_temp0';
  }

  @override
  String get g14Stuck => 'Una cassa è bloccata in un angolo';

  @override
  String get g14StuckDetail => 'Annulla, o ricomincia il livello.';

  @override
  String get g14Boxes => 'Casse';

  @override
  String get g14Done => 'Superati';

  @override
  String get g14Wall => 'muro';

  @override
  String get g14You => 'tu';

  @override
  String get g14YouOnGoal => 'tu, su un obiettivo';

  @override
  String get g14Box => 'cassa';

  @override
  String get g14BoxOnGoal => 'cassa, su un obiettivo';

  @override
  String get g14Goal => 'obiettivo';

  @override
  String get g14Floor => 'pavimento';

  @override
  String get g14LevelFirstSteps => 'Primi passi';

  @override
  String get g14LevelTwoBoxes => 'Due casse';

  @override
  String get g14LevelCornerStore => 'Il negozio all\'angolo';

  @override
  String get g14LevelSideBySide => 'Fianco a fianco';

  @override
  String get g14LevelCorridor => 'Il corridoio';

  @override
  String get g14LevelCrossing => 'L\'incrocio';

  @override
  String get g14LevelThreeInARow => 'Tre in fila';

  @override
  String get g14LevelAroundTheBlock => 'Il giro dell\'isolato';

  @override
  String get g14LevelPantry => 'La dispensa';

  @override
  String get g14LevelZigZag => 'Zigzag';

  @override
  String get g14LevelFourCorners => 'Quattro angoli';

  @override
  String get g14LevelWarehouse => 'Il magazzino';

  @override
  String get g15Objective =>
      'Ruota i tubi finché ogni tessera è collegata alla sorgente.';

  @override
  String get g15Rule1 =>
      'Tocca una tessera per ruotarla di un quarto di giro in senso orario.';

  @override
  String get g15Rule2 => 'L\'acqua parte dall\'angolo in alto a sinistra.';

  @override
  String get g15Rule3 =>
      'I tubi pieni si illuminano; quelli asciutti restano spenti.';

  @override
  String get g15Rule4 =>
      'Il puzzle è risolto quando ogni tessera ha acqua e nessun tubo resta aperto.';

  @override
  String get g15Tip1 =>
      'Procedi dalla sorgente verso l\'esterno: una tessera con acqua è sistemata.';

  @override
  String get g15Tip2 =>
      'Le tessere sugli angoli e sui bordi hanno meno orientamenti validi.';

  @override
  String get g15FixTile => 'Sistema una tessera';

  @override
  String get g15Turns => 'Rotazioni';

  @override
  String get g15Fed => 'Con acqua';

  @override
  String g15Won(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Rete completata in $count rotazioni',
      one: 'Rete completata in $count rotazione',
    );
    return '$_temp0';
  }

  @override
  String get g15Hint => 'Tocca una tessera per ruotarla.';

  @override
  String g15Tile(Object sides, Object state) {
    return 'aperta verso $sides, $state';
  }

  @override
  String g15SourceTile(Object sides, Object state) {
    return 'sorgente, aperta verso $sides, $state';
  }

  @override
  String get g15Flowing => 'con acqua';

  @override
  String get g15Dry => 'asciutta';

  @override
  String get g16Objective =>
      'Ripeti la sequenza di colori. Si allunga di uno a ogni round.';

  @override
  String get g16Rule1 => 'Guarda i pulsanti accendersi in ordine.';

  @override
  String get g16Rule2 => 'Toccali nello stesso ordine.';

  @override
  String get g16Rule3 => 'Un pulsante sbagliato chiude la partita.';

  @override
  String get g16Rule4 => 'La sequenza accelera ogni cinque round.';

  @override
  String get g16Tip1 =>
      'Pronuncia i colori ad alta voce: un suono si ricorda meglio di un\'immagine.';

  @override
  String get g16Tip2 =>
      'Dividi le sequenze lunghe in coppie invece di memorizzare un elenco.';

  @override
  String get g16PressStart => 'Premi Inizia per giocare';

  @override
  String get g16Watch => 'Guarda la sequenza…';

  @override
  String g16YourTurn(Object count) {
    return 'Tocca a te: ne mancano $count';
  }

  @override
  String g16Reached(Object level) {
    return 'Hai raggiunto il livello $level';
  }

  @override
  String g16Lit(Object color) {
    return '$color, acceso';
  }

  @override
  String get g17Objective =>
      'Trova tutte le coppie con il minor numero di mosse.';

  @override
  String get g17Rule1 => 'Tocca una carta per girarla.';

  @override
  String get g17Rule2 => 'Gira due carte: se sono uguali restano scoperte.';

  @override
  String get g17Rule3 => 'Se non lo sono, tornano entrambe coperte.';

  @override
  String get g17Rule4 => 'Una mossa è una coppia di carte girate.';

  @override
  String get g17Tip1 =>
      'Procedi un angolo alla volta: la posizione si ricorda meglio del simbolo.';

  @override
  String get g17Tip2 =>
      'Quando giri una carta nuova, di\' cos\'è e dove si trova.';

  @override
  String g17Won(num count, Object time) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tutte le coppie in $count mosse · $time',
      one: 'Tutte le coppie in $count mossa · $time',
    );
    return '$_temp0';
  }

  @override
  String get g17NewDeal => 'Nuova mano';

  @override
  String get g17Hint => 'Tocca due carte per trovare una coppia.';

  @override
  String get g17Matched => 'abbinata';

  @override
  String get g17FaceUp => 'scoperta';

  @override
  String get g17FaceDown => 'coperta';

  @override
  String g17Card(Object number, Object state) {
    return 'Carta $number, $state';
  }

  @override
  String g17CardSymbol(Object number, Object state, Object symbol) {
    return 'Carta $number, $state, simbolo $symbol';
  }

  @override
  String get g18Objective =>
      'Affonda tutte e cinque le navi nemiche prima che il computer affondi le tue.';

  @override
  String get g18Rule1 => 'Tocca una casella della griglia nemica per sparare.';

  @override
  String get g18Rule2 =>
      'Una casella rossa è un colpo a segno, un punto chiaro un colpo a vuoto.';

  @override
  String get g18Rule3 => 'Le navi sono lunghe 5, 4, 3, 3 e 2 caselle.';

  @override
  String get g18Rule4 =>
      'Il computer risponde dopo ogni tuo colpo. Scegli la sua mira dal menu: Facile spara a caso, Normale cerca attorno a un colpo a segno, Difficile mira dove le tue navi possono ancora trovarsi.';

  @override
  String get g18Tip1 =>
      'Spazza la griglia a reticolo diagonale: nessuna nave può sfuggire.';

  @override
  String get g18Tip2 =>
      'Dopo un colpo a segno, segui riga e colonna per trovare il resto.';

  @override
  String get g18FirstShot => 'Spara il primo colpo.';

  @override
  String get g18YouSank => 'Hai affondato una nave nemica!';

  @override
  String get g18Hit => 'Colpito!';

  @override
  String get g18Miss => 'Mancato.';

  @override
  String g18TheySank(Object event) {
    return '$event Hanno affondato una delle tue.';
  }

  @override
  String get g18Opponent => 'Avversario';

  @override
  String get g18AiEasy => 'Facile: spara a caso';

  @override
  String get g18AiNormal => 'Normale: insegue dopo un colpo a segno';

  @override
  String get g18AiHard => 'Difficile: mira dove le navi possono stare';

  @override
  String get g18Shots => 'Colpi';

  @override
  String get g18Enemy => 'Nemico';

  @override
  String get g18Yours => 'Tue';

  @override
  String g18Won(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Flotta nemica distrutta in $count colpi',
      one: 'Flotta nemica distrutta in $count colpo',
    );
    return '$_temp0';
  }

  @override
  String get g18Lost => 'La tua flotta è stata affondata';

  @override
  String get g18NewBattle => 'Nuova battaglia';

  @override
  String get g18EnemyWaters => 'Acque nemiche';

  @override
  String get g18TapToFire => 'Tocca per sparare';

  @override
  String get g18YourFleet => 'La tua flotta';

  @override
  String get g18IncomingFire => 'Fuoco nemico';

  @override
  String get g18HitCell => 'colpito';

  @override
  String g18HitSunk(Object ship) {
    return 'colpito, $ship affondata';
  }

  @override
  String get g18MissCell => 'mancato';

  @override
  String get g18Unknown => 'sconosciuto';

  @override
  String get g18Carrier => 'Portaerei';

  @override
  String get g18Battleship => 'Corazzata';

  @override
  String get g18Cruiser => 'Incrociatore';

  @override
  String get g18Submarine => 'Sottomarino';

  @override
  String get g18Destroyer => 'Cacciatorpediniere';

  @override
  String get g19Objective =>
      'Indovina la parola nascosta una lettera alla volta.';

  @override
  String get g19Rule1 => 'Tocca una lettera per provarla.';

  @override
  String get g19Rule2 => 'Le lettere giuste compaiono ovunque si trovino.';

  @override
  String get g19Rule3 =>
      'Ogni lettera sbagliata disegna un\'altra parte della figura.';

  @override
  String get g19Rule4 => 'Sei errori e il round è perso.';

  @override
  String get g19Tip1 => 'Inizia dalle vocali: ogni parola ne ha almeno una.';

  @override
  String get g19Tip2 =>
      'La categoria è un vero indizio: usala per restringere il campo.';

  @override
  String get g19WordLength => 'Lunghezza della parola';

  @override
  String get g19AnyLength => 'Qualsiasi lunghezza';

  @override
  String get g19Easy => 'Facile: 8 lettere o più';

  @override
  String get g19Medium => 'Medio: 7 lettere';

  @override
  String get g19Hard => 'Difficile: 6 lettere o meno';

  @override
  String get g19Lives => 'Vite';

  @override
  String g19YouGot(Object word) {
    return 'Hai indovinato «$word»';
  }

  @override
  String g19WordWas(Object word) {
    return 'La parola era «$word»';
  }

  @override
  String get g19NextWord => 'Parola successiva';

  @override
  String g19WordLabel(Object letters) {
    return 'Parola: $letters';
  }

  @override
  String get g19Blank => 'vuoto';

  @override
  String get g19NotTried => 'non provata';

  @override
  String get g19Correct => 'giusta';

  @override
  String get g19Wrong => 'sbagliata';

  @override
  String g19WrongGuesses(Object count, Object max) {
    return '$count errori su $max';
  }

  @override
  String get g19TopicAnimals => 'Animali';

  @override
  String get g19TopicFood => 'Cibo e bevande';

  @override
  String get g19TopicPlaces => 'Luoghi';

  @override
  String get g19TopicScience => 'Scienza';

  @override
  String get g19TopicSport => 'Sport e giochi';

  @override
  String get g19TopicArt => 'Musica e arte';

  @override
  String get g19TopicEveryday => 'Vita quotidiana';

  @override
  String get g20Objective =>
      'Trova tutte le parole nascoste nella griglia di lettere.';

  @override
  String get g20Rule1 =>
      'Le parole vanno in ogni direzione, anche al contrario e in diagonale, tranne in Facile, dove vanno solo da sinistra a destra o verso il basso.';

  @override
  String get g20Rule2 =>
      'Scegli Facile (10×10), Normale (12×12) o Difficile (14×14) dal menu.';

  @override
  String get g20Rule3 =>
      'Trascina dalla prima all\'ultima lettera per segnare una parola.';

  @override
  String get g20Rule4 =>
      'Le parole trovate si evidenziano e vengono barrate nell\'elenco.';

  @override
  String get g20Rule5 => 'Il puzzle è finito quando trovi tutte le parole.';

  @override
  String get g20Tip1 =>
      'Cerca prima le lettere rare: restringono subito il campo.';

  @override
  String get g20Tip2 =>
      'Controlla le diagonali: sono le più facili da trascurare.';

  @override
  String g20LevelOption(Object level, Object size, Object count) {
    return '$level: $size×$size, $count parole';
  }

  @override
  String g20LevelOptionForwards(Object level, Object size, Object count) {
    return '$level: $size×$size, $count parole, solo in avanti';
  }

  @override
  String g20Won(Object time) {
    return 'Tutte le parole trovate in $time';
  }

  @override
  String g20LetterFound(Object letter) {
    return '$letter, trovata';
  }

  @override
  String get commonConflict => 'conflitto';

  @override
  String commonDigit(Object digit) {
    return 'Cifra $digit';
  }

  @override
  String get commonNewBoard => 'Nuova griglia';

  @override
  String get commonNeeded => 'Richiesti';

  @override
  String get commonFilled => 'Piene';

  @override
  String get commonUndecided => 'da decidere';

  @override
  String get commonCrossed => 'barrata';

  @override
  String get commonTarget => 'Obiettivo';

  @override
  String get g22Objective =>
      'Fai scorrere le tessere finché leggi da 1 a 8 con il buco in fondo.';

  @override
  String get g22Rule1 =>
      'Tocca una tessera accanto al buco per farla scorrere.';

  @override
  String get g22Rule2 =>
      'Le tessere più lontane nella stessa riga o colonna scorrono insieme.';

  @override
  String get g22Rule3 => 'Ogni partita è sicuramente risolvibile.';

  @override
  String get g22Tip1 =>
      'Completa prima la riga in alto, poi la colonna a sinistra: il resto è un puzzle 2×2.';

  @override
  String get g22Tip2 =>
      'L\'obiettivo indica il minimo di mosse possibile dalla tua griglia iniziale.';

  @override
  String get g22Perfect => 'Perfetto: risolto con il minimo di mosse';

  @override
  String g22Solved(num count, Object best) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Risolto in $count mosse (il minimo era $best)',
      one: 'Risolto in $count mossa (il minimo era $best)',
    );
    return '$_temp0';
  }

  @override
  String get g22Hint => 'Tocca una tessera accanto al buco.';

  @override
  String get g22Gap => 'Buco';

  @override
  String g22Tile(Object value, Object row, Object col) {
    return 'Tessera $value, riga $row, colonna $col';
  }

  @override
  String get g22InPlace => 'al suo posto';

  @override
  String get g22CanMove => 'si può muovere';

  @override
  String get g23Objective =>
      'Riempi ogni casella bianca con 1–9 perché ogni tratto dia la somma indicata.';

  @override
  String get g23Rule1 =>
      'L\'indizio sopra la diagonale è la somma del tratto alla sua destra.';

  @override
  String get g23Rule2 =>
      'L\'indizio sotto la diagonale è la somma del tratto sottostante.';

  @override
  String get g23Rule3 => 'Nessuna cifra può ripetersi in un tratto.';

  @override
  String get g23Rule4 => 'Tocca una casella, poi una cifra per inserirla.';

  @override
  String get g23Tip1 =>
      'Parti dai tratti corti con somme estreme: 3 su due caselle può essere solo 1 e 2.';

  @override
  String get g23Tip2 =>
      'Una casella condivisa da due tratti ha un doppio vincolo: inizia da lì.';

  @override
  String get g23Reveal => 'Mostra la soluzione';

  @override
  String get g23Boards => 'Griglie';

  @override
  String get g23Won => 'Tutte le somme tornano';

  @override
  String get g23Block => 'Blocco';

  @override
  String g23Clue(Object parts) {
    return 'Indizio: $parts';
  }

  @override
  String g23ClueDown(Object sum) {
    return 'in giù $sum';
  }

  @override
  String g23ClueAcross(Object sum) {
    return 'a destra $sum';
  }

  @override
  String get g24Objective =>
      'Annerisci le caselle finché nessun numero si ripete in righe o colonne.';

  @override
  String get g24Rule1 =>
      'Tocca una volta per annerire, di nuovo per cerchiare, ancora per cancellare.';

  @override
  String get g24Rule2 =>
      'Due caselle annerite non possono mai condividere un lato.';

  @override
  String get g24Rule3 =>
      'Tutte le caselle bianche devono restare collegate in un\'unica zona.';

  @override
  String get g24Rule4 => 'Conviene annerire solo un numero ripetuto.';

  @override
  String get g24Tip1 => 'Tre numeri uguali in fila: quello centrale resta.';

  @override
  String get g24Tip2 =>
      'Cerchiare è un appunto per te: usalo per le caselle che devono restare.';

  @override
  String get g24Repeats => 'Un numero si ripete ancora in una riga o colonna.';

  @override
  String get g24Touching => 'Due caselle annerite si toccano.';

  @override
  String get g24NotRepeat => 'Una casella annerita non era un doppione.';

  @override
  String get g24Split => 'Le caselle bianche sono divise in zone separate.';

  @override
  String get g24ShadeOne => 'Annerisci una casella';

  @override
  String get g24Shaded => 'Annerite';

  @override
  String get g24Won => 'Nessun doppione in righe e colonne';

  @override
  String get g24Hint => 'Tocca una casella per annerirla.';

  @override
  String get commonShaded => 'annerita';

  @override
  String get g24CircledState => 'cerchiata';

  @override
  String get g25Objective =>
      'Colora la griglia così che ogni numero stia su un\'isola di quella dimensione e il resto sia un unico mare.';

  @override
  String get g25Rule1 =>
      'Tocca una casella per alternare: vuota → mare → isola → vuota.';

  @override
  String get g25Rule2 =>
      'Ogni isola contiene esattamente un numero, pari alla sua dimensione.';

  @override
  String get g25Rule3 => 'Le isole non si toccano mai lato a lato.';

  @override
  String get g25Rule4 => 'Il mare è un pezzo unico e non contiene blocchi 2×2.';

  @override
  String get g25Tip1 =>
      'Una casella tra due numeri deve essere mare: non può appartenere a entrambi.';

  @override
  String get g25Tip2 => 'Inizia dagli 1: tutti i loro vicini sono mare.';

  @override
  String get g25Pool => 'Un blocco 2×2 è tutto mare.';

  @override
  String get g25SeaSplit => 'Il mare è diviso in parti separate.';

  @override
  String get g25BadIsland => 'Un\'isola ha la dimensione sbagliata.';

  @override
  String g25Undecided(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mancano ancora $count caselle.',
      one: 'Manca ancora $count casella.',
    );
    return '$_temp0';
  }

  @override
  String get g25PaintOne => 'Colora una casella';

  @override
  String get g25Sea => 'Mare';

  @override
  String get g25Left => 'Restanti';

  @override
  String get g25Won => 'Tutte le isole hanno la giusta dimensione';

  @override
  String g25IslandOf(Object size) {
    return 'isola da $size';
  }

  @override
  String get g25SeaState => 'mare';

  @override
  String get g25IslandState => 'isola';

  @override
  String get g26Objective => 'Traccia un unico anello chiuso lungo i punti.';

  @override
  String get g26Rule1 =>
      'Tocca tra due punti per alternare: niente → linea → croce → niente.';

  @override
  String get g26Rule2 =>
      'Un numero indica quanti dei quattro lati della casella usa l\'anello.';

  @override
  String get g26Rule3 => 'L\'anello non si dirama né si incrocia mai.';

  @override
  String get g26Rule4 =>
      'Tutte le linee devono formare un solo anello, non vari.';

  @override
  String get g26Tip1 =>
      'Uno 0 significa che nessun lato è usato: barrali subito tutti e quattro.';

  @override
  String get g26Tip2 =>
      'Le croci valgono quanto le linee: escludere un lato restringe il resto.';

  @override
  String get g26Start => 'Tocca tra due punti per tracciare una linea.';

  @override
  String get g26Branch => 'Un punto ha più di due linee.';

  @override
  String get g26WrongClue => 'Un numero non corrisponde ai suoi lati.';

  @override
  String get g26LooseEnd => 'La linea ha un\'estremità libera.';

  @override
  String get g26TwoLoops => 'C\'è più di un anello.';

  @override
  String get g26DrawOne => 'Traccia una linea';

  @override
  String get g26Lines => 'Linee';

  @override
  String get g26Won => 'Un anello perfetto';

  @override
  String g26EdgeAcross(Object row, Object col, Object state) {
    return 'Lato orizzontale da riga $row, colonna $col, $state';
  }

  @override
  String g26EdgeDown(Object row, Object col, Object state) {
    return 'Lato verticale da riga $row, colonna $col, $state';
  }

  @override
  String get commonBlank => 'vuoto';

  @override
  String get g26Line => 'linea';

  @override
  String get g27Objective =>
      'Illumina tutte le caselle bianche senza che due lampadine si illuminino a vicenda.';

  @override
  String get g27Rule1 =>
      'Tocca una casella bianca per alternare: vuota → lampadina → croce → vuota.';

  @override
  String get g27Rule2 =>
      'Una lampadina illumina la sua casella e la riga e la colonna fino a un muro.';

  @override
  String get g27Rule3 => 'Nessuna lampadina può illuminarne un\'altra.';

  @override
  String get g27Rule4 =>
      'Un muro numerato deve toccare esattamente quel numero di lampadine.';

  @override
  String get g27Tip1 =>
      'Uno 0 esclude le quattro caselle accanto: barrale subito.';

  @override
  String get g27Tip2 =>
      'Un 4 le riempie tutte e quattro; un 3 in un angolo è quasi altrettanto obbligato.';

  @override
  String get g27SeeEachOther => 'Due lampadine si illuminano a vicenda.';

  @override
  String get g27WrongClue =>
      'Un muro numerato ha un numero sbagliato di lampadine.';

  @override
  String g27Dark(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ancora $count caselle al buio.',
      one: 'Ancora $count casella al buio.',
    );
    return '$_temp0';
  }

  @override
  String get g27PlaceOne => 'Metti una lampadina';

  @override
  String get g27Bulbs => 'Lampadine';

  @override
  String get g27DarkPill => 'Al buio';

  @override
  String get g27Won => 'Tutte le caselle sono illuminate';

  @override
  String get commonWall => 'muro';

  @override
  String g27WallNeeding(Object count) {
    return 'muro che richiede $count';
  }

  @override
  String get g27Lit => 'illuminata';

  @override
  String get g27DarkState => 'al buio';

  @override
  String get g27Bulb => 'lampadina';

  @override
  String get g28Objective =>
      'Pianta una tenda accanto a ogni albero, rispettando i numeri di righe e colonne.';

  @override
  String get g28Rule1 =>
      'Tocca una casella per alternare: vuota → tenda → prato → vuota.';

  @override
  String get g28Rule2 =>
      'Ogni tenda va con un albero subito sopra, sotto, a sinistra o a destra.';

  @override
  String get g28Rule3 =>
      'Due tende non possono toccarsi, nemmeno in diagonale.';

  @override
  String get g28Rule4 =>
      'I numeri dicono quante tende vanno in quella riga o colonna.';

  @override
  String get g28Tip1 =>
      'Una riga o colonna con 0 si può riempire subito di prato.';

  @override
  String get g28Tip2 =>
      'Un albero con un solo vicino libero obbliga a mettere lì la tenda.';

  @override
  String get g28Touching => 'Due tende si toccano.';

  @override
  String get g28NoPairing => 'Le tende non si abbinano agli alberi.';

  @override
  String get g28WrongCount => 'Il numero di una riga o colonna non torna.';

  @override
  String g28Left(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mancano ancora $count tende.',
      one: 'Manca ancora $count tenda.',
    );
    return '$_temp0';
  }

  @override
  String get g28PitchOne => 'Pianta una tenda';

  @override
  String get g28Tents => 'Tende';

  @override
  String get g28Trees => 'Alberi';

  @override
  String get g28Won => 'Ogni albero ha la sua tenda';

  @override
  String g28ColumnNeeds(num count, Object column) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'La colonna $column richiede $count tende',
      one: 'La colonna $column richiede $count tenda',
    );
    return '$_temp0';
  }

  @override
  String g28RowNeeds(num count, Object row) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'La riga $row richiede $count tende',
      one: 'La riga $row richiede $count tenda',
    );
    return '$_temp0';
  }

  @override
  String get g28Tree => 'albero';

  @override
  String get g28Tent => 'tenda';

  @override
  String get g28Grass => 'prato';

  @override
  String get g29Objective =>
      'Riempi le caselle così che ogni riga e colonna rispetti il suo indizio.';

  @override
  String get g29Rule1 =>
      'Tocca una casella per alternare: ignota → piena → scavata → ignota.';

  @override
  String get g29Rule2 =>
      'Un indizio elenca in ordine le lunghezze dei tratti pieni di quella linea.';

  @override
  String get g29Rule3 =>
      'I tratti sono separati da almeno una casella scavata.';

  @override
  String get g29Rule4 => 'La forma è trovata quando ogni riga e colonna torna.';

  @override
  String get g29Tip1 =>
      'Un indizio pari alla lunghezza della linea la riempie tutta.';

  @override
  String get g29Tip2 =>
      'Scavare una casella è utile quanto riempirla: separa i tratti.';

  @override
  String get g29SettleOne => 'Fissa una casella';

  @override
  String get g29Lines => 'Linee';

  @override
  String get g29Won => 'La forma è corretta';

  @override
  String get g29NewShape => 'Nuova forma';

  @override
  String g29ToMatch(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ancora $count linee da sistemare.',
      one: 'Ancora $count linea da sistemare.',
    );
    return '$_temp0';
  }

  @override
  String g29ColumnClue(Object column, Object runs) {
    return 'Colonna $column, indizio $runs';
  }

  @override
  String g29RowClue(Object row, Object runs) {
    return 'Riga $row, indizio $runs';
  }

  @override
  String get g29Zero => 'zero';

  @override
  String get g29FilledState => 'piena';

  @override
  String get g29Carved => 'scavata';

  @override
  String get g30Objective =>
      'Riempi la griglia così che ogni riga e colonna contenga ogni cifra una volta e ogni gabbia raggiunga il suo obiettivo.';

  @override
  String get g30Rule1 => 'Tocca una casella, poi una cifra per inserirla.';

  @override
  String get g30Rule2 =>
      'Una gabbia è il gruppo bordato in grassetto; l\'etichetta indica obiettivo e operazione.';

  @override
  String get g30Rule3 => 'Sottrazione e divisione valgono in entrambi i versi.';

  @override
  String get g30Rule4 => 'Una gabbia con un numero solo contiene quella cifra.';

  @override
  String get g30Tip1 =>
      'Le gabbie da una casella sono gratis: riempile per prime.';

  @override
  String get g30Tip2 =>
      'Una gabbia di due caselle con un prodotto grande ha di solito poche opzioni.';

  @override
  String get g30FillOne => 'Riempi una casella';

  @override
  String get g30Cages => 'Gabbie';

  @override
  String get g30Won => 'Tutte le gabbie tornano';

  @override
  String g30Holds(Object target) {
    return 'Questa casella contiene $target.';
  }

  @override
  String g30Makes(Object target, Object count) {
    return 'Questa gabbia fa $target con $count caselle.';
  }

  @override
  String g30CageAnchor(Object label) {
    return 'gabbia $label';
  }

  @override
  String get commonCpu => 'CPU';

  @override
  String get commonComputerWins => 'Vince il computer.';

  @override
  String get commonComputerThinking => 'Il computer sta pensando…';

  @override
  String get commonDraw => 'Pareggio.';

  @override
  String get commonYourTurnBlack => 'Tocca a te: giochi con il nero.';

  @override
  String get commonWinningLine => 'linea vincente';

  @override
  String get commonSelected => 'selezionata';

  @override
  String get commonCanMoveHere => 'puoi muovere qui';

  @override
  String get commonPuzzle => 'Puzzle';

  @override
  String get g31Objective =>
      'Scopri quale cifra rappresenta ogni lettera perché la somma torni.';

  @override
  String get g31Rule1 => 'Tocca una lettera, poi una cifra per assegnargliela.';

  @override
  String get g31Rule2 => 'Ogni lettera ha una cifra diversa.';

  @override
  String get g31Rule3 => 'Nessuna parola può iniziare con zero.';

  @override
  String get g31Rule4 => 'Il puzzle è risolto quando la somma è corretta.';

  @override
  String get g31Tip1 =>
      'La prima lettera di un risultato più lungo è quasi sempre 1.';

  @override
  String get g31Tip2 => 'Parti dalla colonna più a destra: non riceve riporti.';

  @override
  String get g31ChoosePuzzle => 'Scegli il puzzle';

  @override
  String get g31RevealLetter => 'Rivela una lettera';

  @override
  String get g31Letters => 'Lettere';

  @override
  String g31Solved(Object puzzle) {
    return '$puzzle: risolto';
  }

  @override
  String g31PuzzleLabel(Object puzzle) {
    return 'Puzzle: $puzzle';
  }

  @override
  String get g31AssignAll =>
      'Assegna tutte le lettere per controllare la somma.';

  @override
  String g31Correct(Object total) {
    return '$total: corretto';
  }

  @override
  String g31Wrong(Object total, Object target) {
    return '$total, ma il risultato dice $target';
  }

  @override
  String g31Letter(Object letter) {
    return 'Lettera $letter';
  }

  @override
  String get g31Unassigned => 'non assegnata';

  @override
  String get g31InUse => 'in uso';

  @override
  String get g32Objective =>
      'Disponi i numeri in modo che ogni riga, colonna e le due diagonali diano la stessa somma.';

  @override
  String get g32Rule1 => 'Tocca una casella, poi un numero per inserirlo.';

  @override
  String get g32Rule2 => 'Ogni numero si usa esattamente una volta.';

  @override
  String get g32Rule3 =>
      'Le caselle scure sono date e non si possono spostare.';

  @override
  String get g32Rule4 =>
      'Un numero già sulla griglia si sposta se lo inserisci di nuovo.';

  @override
  String get g32Tip1 =>
      'In un 3×3 la casella centrale è sempre il numero di mezzo, il 5.';

  @override
  String get g32Tip2 =>
      'Una linea piena con la somma sbagliata appare in rosso.';

  @override
  String g32LevelOption(Object rows, Object cols, Object total) {
    return '$rows×$cols · somma $total';
  }

  @override
  String get g32FillOne => 'Riempi una casella';

  @override
  String get commonPlaced => 'Inseriti';

  @override
  String get g32Lines => 'Linee';

  @override
  String g32Won(Object total) {
    return 'Ogni linea fa $total';
  }

  @override
  String g32MustSum(Object total) {
    return 'Ogni linea deve fare $total.';
  }

  @override
  String get g32Given => 'data';

  @override
  String get g32LineWrong => 'linea sbagliata';

  @override
  String g32Number(Object number) {
    return 'Numero $number';
  }

  @override
  String get g32PlacedState => 'inserito';

  @override
  String get g33Objective =>
      'Scopri cosa restituisce il circuito con gli ingressi che ti toccano.';

  @override
  String get g33Rule1 =>
      'Ogni round assegna i bit d\'ingresso. Seguili attraverso le porte.';

  @override
  String get g33Rule2 => 'Poi prevedi l\'uscita: tocca 0 o 1.';

  @override
  String get g33Rule3 =>
      'Dopo la risposta, i fili si illuminano e mostrano cosa è successo davvero.';

  @override
  String g33Rule4(Object count) {
    return 'Le risposte giuste di fila creano una serie. Dopo i $count circuiti fatti a mano arriva Circuito casuale: uno nuovo a ogni round.';
  }

  @override
  String get g33Tip1 =>
      'Procedi dall\'alto in basso, annotando ogni filo strada facendo.';

  @override
  String get g33Tip2 => 'NAND e NOR sono AND e OR con il risultato invertito.';

  @override
  String get g33ChooseCircuit => 'Scegli il circuito';

  @override
  String get g33RandomOption => 'Circuito casuale (nuovo a ogni round)';

  @override
  String get g33RandomCircuit => 'Circuito casuale';

  @override
  String g33HalfAdder(Object formula) {
    return 'Riporto del semisommatore: $formula';
  }

  @override
  String get g33Majority => 'Maggioranza: due o più ingressi valgono 1';

  @override
  String g33Correct(Object value) {
    return 'Esatto: l\'uscita è $value';
  }

  @override
  String g33WrongOutput(Object value, Object guess) {
    return 'L\'uscita è $value, non $guess';
  }

  @override
  String get g33NextCircuit => 'Circuito successivo';

  @override
  String g33Depth(num count, Object depth) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Profondità $depth · $count porte',
      one: 'Profondità $depth · $count porta',
    );
    return '$_temp0';
  }

  @override
  String get g33Another => 'Un altro circuito';

  @override
  String get g33NewInputs => 'Nuovi ingressi, stesso circuito';

  @override
  String g33Input(Object name, Object value) {
    return 'Ingresso $name, $value';
  }

  @override
  String g33Step(Object wire, Object gate, Object inputs) {
    return '$wire: $gate di $inputs';
  }

  @override
  String g33TwoInputs(Object a, Object b) {
    return '$a e $b';
  }

  @override
  String get g33Question => 'Cosa restituisce il circuito?';

  @override
  String g33Answer(Object value) {
    return 'Risposta $value';
  }

  @override
  String get g33HintAnd =>
      'L\'uscita è 1 solo se entrambi gli ingressi sono 1.';

  @override
  String get g33HintOr => 'L\'uscita è 1 se almeno un ingresso è 1.';

  @override
  String get g33HintNot => 'L\'uscita è l\'inverso di A. B non è collegato.';

  @override
  String get g33HintXor => 'L\'uscita è 1 quando gli ingressi sono diversi.';

  @override
  String get g33HintNand =>
      'L\'uscita è 0 solo se entrambi gli ingressi sono 1.';

  @override
  String get g33HintAndOr =>
      'Fai AND dei primi due, poi OR del risultato con C.';

  @override
  String get g33HintAndBOrC =>
      'Fai OR degli ultimi due, poi AND del risultato con A.';

  @override
  String get g33HintNotXor => 'Inverti prima A, poi XOR del risultato con B.';

  @override
  String get g33HintXorNotC => 'A e B devono essere diversi e C deve essere 0.';

  @override
  String get g33HintNor =>
      'NOR vale 1 solo se entrambi i suoi ingressi sono 0.';

  @override
  String get g33HintHalfAdder => 'A deve essere 1, e solo uno tra B e C.';

  @override
  String get g33HintMajority =>
      'L\'uscita è 1 se almeno due dei tre ingressi sono 1.';

  @override
  String get g33HintRandom =>
      'Procedi una porta alla volta, annotando ogni filo.';

  @override
  String get g34Objective =>
      'Togli oggetti dai mucchi. Cosa conti prendere l\'ultimo lo decide la regola scelta.';

  @override
  String get g34Rule1 =>
      'Al tuo turno togli quanti oggetti vuoi da un solo mucchio.';

  @override
  String get g34Rule2 => 'Devi toglierne almeno uno.';

  @override
  String get g34Rule3 =>
      'Il computer gioca un Nim perfetto: non si lascia mai sfuggire una vittoria.';

  @override
  String get g34Rule4 =>
      'Passa da «l\'ultimo vince» a «l\'ultimo perde» dal menu.';

  @override
  String get g34Tip1 =>
      'Una posizione è persa per te quando lo XOR di tutti i mucchi è zero.';

  @override
  String get g34Tip2 =>
      'Cerca di lasciare al computer una posizione bilanciata invece di prendere avidamente.';

  @override
  String g34TakeFrom(Object pile) {
    return 'Togli dal mucchio $pile.';
  }

  @override
  String g34ComputerTook(Object count, Object pile) {
    return 'Il computer ha tolto $count dal mucchio $pile.';
  }

  @override
  String get g34TapPile => 'Tocca un mucchio per toglierne.';

  @override
  String get g34ScoringRule => 'Regola di vittoria';

  @override
  String get g34Left => 'Rimasti';

  @override
  String get g34WonBanner => 'Hai battuto un giocatore perfetto';

  @override
  String get g34LostNormal => 'Il computer ha preso l\'ultimo oggetto';

  @override
  String get g34LostMisere => 'Ti è rimasto l\'ultimo oggetto';

  @override
  String g34Pile(num count, Object pile) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mucchio $pile, $count oggetti',
      one: 'Mucchio $pile, $count oggetto',
    );
    return '$_temp0';
  }

  @override
  String g34Take(Object count) {
    return 'Togli $count';
  }

  @override
  String get g34RuleNormal => 'L\'ultimo vince';

  @override
  String get g34RuleNormalDesc => 'Prendi l\'ultimo oggetto per vincere.';

  @override
  String get g34RuleMisere => 'L\'ultimo perde';

  @override
  String get g34RuleMisereDesc =>
      'Perde chi è costretto a prendere l\'ultimo oggetto.';

  @override
  String get g35Objective => 'Chiudi più quadrati del computer.';

  @override
  String get g35Rule1 =>
      'Tocca tra due punti per tracciare il lato più vicino al dito.';

  @override
  String get g35Rule2 =>
      'Chiudere il quarto lato di un quadrato te lo assegna, e rigiochi.';

  @override
  String get g35Rule3 =>
      'La partita finisce quando tutti i lati sono tracciati.';

  @override
  String get g35Rule4 => 'Vince chi ha più quadrati.';

  @override
  String get g35Tip1 =>
      'Evita di tracciare il terzo lato di un quadrato: lo regali.';

  @override
  String get g35Tip2 =>
      'Verso la fine, aprire la catena più corta regala meno quadrati.';

  @override
  String get g35YourTurn => 'Tocca a te: tocca tra due punti.';

  @override
  String g35Level(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pari con $count quadrati a testa',
      one: 'Pari con $count quadrato a testa',
    );
    return '$_temp0';
  }

  @override
  String g35EdgeAcross(Object row, Object col) {
    return 'Lato orizzontale da riga $row, colonna $col';
  }

  @override
  String g35EdgeDown(Object row, Object col) {
    return 'Lato verticale da riga $row, colonna $col';
  }

  @override
  String get g35Drawn => 'tracciato';

  @override
  String get g35Open => 'libero';

  @override
  String get g36Objective => 'Metti in fila i tuoi segni prima del computer.';

  @override
  String get g36Rule1 => 'Sei X e muovi sempre per primo.';

  @override
  String get g36Rule2 => 'Tocca una casella vuota per mettere il tuo segno.';

  @override
  String get g36Rule3 =>
      'Il classico richiede tre in fila; il Gomoku quattro su una griglia 5×5.';

  @override
  String get g36Rule4 =>
      'La fila può essere orizzontale, verticale o diagonale.';

  @override
  String get g36Tip1 =>
      'Sul 3×3 il computer gioca alla perfezione: al massimo puoi pareggiare.';

  @override
  String get g36Tip2 =>
      'Sul 3×3, prendere subito il centro è l\'apertura più forte.';

  @override
  String get g36YourTurn => 'Tocca a te: sei X.';

  @override
  String get g36Variant => 'Variante';

  @override
  String get g36WinDrawLoss => 'V/P/S';

  @override
  String get g36DrawBanner => 'Nessuno è riuscito a fare una fila';

  @override
  String get g36Won => 'Ci sei arrivato per primo';

  @override
  String get g36Lost => 'Il computer ci è arrivato per primo';

  @override
  String get g36Gomoku => 'Gomoku 5×5';

  @override
  String get g37Objective =>
      'Metti in fila cinque delle tue pietre prima del computer.';

  @override
  String get g37Rule1 => 'Giochi con il nero (●) e muovi sempre per primo.';

  @override
  String get g37Rule2 => 'Tocca un\'intersezione per mettere una pietra.';

  @override
  String get g37Rule3 =>
      'La fila di cinque può essere orizzontale, verticale o diagonale.';

  @override
  String get g37Rule4 => 'Le pietre non vengono mai catturate né rimosse.';

  @override
  String get g37Tip1 =>
      'Un tre aperto, tre pietre con spazio a entrambe le estremità, diventa un quattro inarrestabile se lo ignori.';

  @override
  String get g37Tip2 =>
      'Tieni d\'occhio entrambe le estremità di ogni fila: una fila chiusa da entrambi i lati non arriverà mai a cinque.';

  @override
  String get g37Tip3 =>
      'Annulla ritira insieme la tua mossa e la risposta del computer.';

  @override
  String get g37Full => 'La griglia è piena: pareggio.';

  @override
  String get g37WinLoss => 'V/S';

  @override
  String get g37DrawBanner => 'Nessuno è riuscito a fare cinque';

  @override
  String get g37Won => 'Cinque in fila';

  @override
  String get g37Lost => 'Il computer ha fatto cinque per primo';

  @override
  String get g37BlackStone => 'pietra nera';

  @override
  String get g37WhiteStone => 'pietra bianca';

  @override
  String get g38Objective =>
      'Finisci con più pedine sulla griglia del computer.';

  @override
  String get g38Rule1 => 'Giochi con il nero (●) e muovi sempre per primo.';

  @override
  String get g38Rule2 =>
      'Una mossa deve intrappolare una fila di pedine del computer tra quella che metti e una tua.';

  @override
  String get g38Rule3 =>
      'Ogni pedina intrappolata passa al tuo colore, in tutte le direzioni insieme.';

  @override
  String get g38Rule4 =>
      'Se non hai mosse valide passi, e l\'avversario rigioca.';

  @override
  String get g38Rule5 =>
      'La partita finisce quando nessuno dei due può muovere.';

  @override
  String get g38Tip1 =>
      'Gli angoli non si possono mai ribaltare: sono le caselle più forti della griglia.';

  @override
  String get g38Tip2 =>
      'Evita le caselle accanto a un angolo vuoto: di solito lo regalano.';

  @override
  String get g38Tip3 =>
      'Avere un grande vantaggio presto è una trappola. Meno pedine a metà partita spesso significa più scelte dopo.';

  @override
  String g38DrawEach(Object count) {
    return 'Pareggio: $count a testa.';
  }

  @override
  String g38YouWin(Object you, Object cpu) {
    return 'Vinci $you–$cpu.';
  }

  @override
  String g38ComputerWins(Object cpu, Object you) {
    return 'Vince il computer $cpu–$you.';
  }

  @override
  String get g38Passed => 'Il computer non aveva mosse: tocca di nuovo a te.';

  @override
  String get g38DrawBanner => 'La griglia è divisa a metà';

  @override
  String get g38Won => 'Hai finito con più pedine';

  @override
  String get g38Lost => 'Il computer ha finito con più pedine';

  @override
  String get g38BlackDisc => 'pedina nera';

  @override
  String get g38WhiteDisc => 'pedina bianca';

  @override
  String get g38Playable => 'giocabile';

  @override
  String get g39Objective =>
      'Trova la mossa che forza lo scacco matto. Il bianco muove sempre per primo.';

  @override
  String get g39Rule1 =>
      'Tocca uno dei tuoi pezzi, poi la casella in cui deve andare.';

  @override
  String get g39Rule2 =>
      'Le caselle che può raggiungere regolarmente sono segnate.';

  @override
  String get g39Rule3 =>
      'Un matto in 1 richiede una sola mossa; un matto in 2 una seconda dopo la risposta del nero.';

  @override
  String get g39Rule4 =>
      'Vale qualsiasi mossa che dia davvero matto, non solo una risposta memorizzata.';

  @override
  String get g39Tip1 =>
      'Cerca prima gli scacchi, poi chiediti a quale il re non può rispondere.';

  @override
  String get g39Tip2 =>
      'Un re senza case di fuga viene spesso mattato perché i suoi stessi pezzi lo chiudono.';

  @override
  String get g39Tip3 => 'Rivela mostra la soluzione se preferisci vederla.';

  @override
  String get g39Solved => 'Scacco matto: ben giocato.';

  @override
  String get g39FinishIt => 'Ora chiudi la partita.';

  @override
  String g39Replied(Object move) {
    return 'Il nero ha risposto $move. Ora chiudi la partita.';
  }

  @override
  String get g39Wrong => 'Non è quella: riprova.';

  @override
  String get g39Puzzles => 'Puzzle';

  @override
  String g39AllOption(Object count) {
    return 'Tutti i puzzle ($count)';
  }

  @override
  String g39MateIn1Option(Object count) {
    return 'Matto in una ($count)';
  }

  @override
  String g39MateIn2Option(Object count) {
    return 'Matto in due, più difficile ($count)';
  }

  @override
  String get g39Reveal => 'Rivela la soluzione';

  @override
  String get g39MateIn1 => 'Matto in una';

  @override
  String get g39MateIn2 => 'Matto in due';

  @override
  String get commonPuzzlePrevious => 'Puzzle precedente';

  @override
  String get commonPuzzleNext => 'Puzzle successivo';

  @override
  String g39Title1(Object piece) {
    return 'Matto in 1 · $piece';
  }

  @override
  String g39Title2(Object piece) {
    return 'Matto in 2 · $piece';
  }

  @override
  String g39Hint1(Object piece, Object square) {
    return 'Pezzo chiave: $piece in $square. Una delle sue mosse chiude subito.';
  }

  @override
  String g39Hint2(Object piece, Object square) {
    return 'Pezzo chiave: $piece in $square. Inizia con questo: ogni risposta del nero finisce in matto.';
  }

  @override
  String get g39King => 'Re';

  @override
  String get g39Queen => 'Donna';

  @override
  String get g39Rook => 'Torre';

  @override
  String get g39Bishop => 'Alfiere';

  @override
  String get g39Knight => 'Cavallo';

  @override
  String get g39Pawn => 'Pedone';

  @override
  String get g39WhiteKing => 're bianco';

  @override
  String get g39WhiteQueen => 'donna bianca';

  @override
  String get g39WhiteRook => 'torre bianca';

  @override
  String get g39WhiteBishop => 'alfiere bianco';

  @override
  String get g39WhiteKnight => 'cavallo bianco';

  @override
  String get g39WhitePawn => 'pedone bianco';

  @override
  String get g39BlackKing => 're nero';

  @override
  String get g39BlackQueen => 'donna nera';

  @override
  String get g39BlackRook => 'torre nera';

  @override
  String get g39BlackBishop => 'alfiere nero';

  @override
  String get g39BlackKnight => 'cavallo nero';

  @override
  String get g39BlackPawn => 'pedone nero';

  @override
  String get g40Objective =>
      'Cattura tutti i pezzi del computer o lascialo senza mosse.';

  @override
  String get g40Rule1 =>
      'Giochi con il rosso e muovi per primo, verso l\'alto.';

  @override
  String get g40Rule2 =>
      'I pezzi si muovono di una casella in diagonale su una casella scura.';

  @override
  String get g40Rule3 => 'Salta un pezzo avversario adiacente per catturarlo.';

  @override
  String get g40Rule4 =>
      'La presa è obbligatoria: se c\'è un salto devi farlo.';

  @override
  String get g40Rule5 =>
      'Un salto che può continuare deve continuare, nello stesso turno.';

  @override
  String get g40Rule6 =>
      'Raggiungere l\'ultima riga trasforma il pezzo in dama, che si muove in entrambe le direzioni.';

  @override
  String get g40Tip1 =>
      'Poiché la presa è obbligatoria, offrire un pezzo può trascinare il computer dove non voleva andare.';

  @override
  String get g40Tip2 =>
      'Tenere la tua ultima riga impedisce al computer di fare dama.';

  @override
  String get g40Tip3 =>
      'Senza prese né mosse di pedina per 80 turni la partita è patta.';

  @override
  String get g40DrawStatus => 'Pareggio: nessun progresso da un po\'.';

  @override
  String get g40KeepJumping => 'Continua a saltare: è obbligatorio.';

  @override
  String get g40MustCapture => 'Devi catturare.';

  @override
  String get g40YourTurn => 'Tocca a te: giochi con il rosso.';

  @override
  String get g40DrawBanner => 'Nessuno dei due è riuscito ad avanzare';

  @override
  String get g40Won => 'Hai ripulito la griglia';

  @override
  String get g40Lost => 'Il computer ha ripulito la griglia';

  @override
  String get g40RedPiece => 'pezzo rosso';

  @override
  String get g40RedKing => 'dama rossa';

  @override
  String get g40BlackPiece => 'pezzo nero';

  @override
  String get g40BlackKing => 'dama nera';

  @override
  String get g40Movable => 'muovibile';

  @override
  String commonColumn(Object column) {
    return 'Colonna $column';
  }

  @override
  String commonColumnCard(Object column, Object position) {
    return 'Colonna $column, carta $position';
  }

  @override
  String get commonFaceDown => 'coperta';

  @override
  String commonFoundation(Object suit) {
    return 'Fondazione di $suit';
  }

  @override
  String commonCardName(Object rank, Object suit) {
    return '$rank di $suit';
  }

  @override
  String get commonRankAce => 'Asso';

  @override
  String get commonRankJack => 'Fante';

  @override
  String get commonRankQueen => 'Donna';

  @override
  String get commonRankKing => 'Re';

  @override
  String get commonSuitSpades => 'picche';

  @override
  String get commonSuitHearts => 'cuori';

  @override
  String get commonSuitDiamonds => 'quadri';

  @override
  String get commonSuitClubs => 'fiori';

  @override
  String get commonHome => 'In base';

  @override
  String get commonNewDeal => 'Nuova mano';

  @override
  String get commonAllFoundations =>
      'Tutte e quattro le fondazioni sono complete.';

  @override
  String get commonTapDestination => 'Tocca dove deve andare la carta.';

  @override
  String get commonHint => 'Suggerimento';

  @override
  String get commonOpponent => 'Avversario';

  @override
  String commonPlayingLevel(Object level) {
    return 'Livello: $level';
  }

  @override
  String get commonNotRecordedHint =>
      'Non registrato: hai usato un suggerimento';

  @override
  String get commonLeft => 'Rimasti';

  @override
  String get commonGiven => 'data';

  @override
  String get commonPlayable => 'giocabile';

  @override
  String get g41Objective =>
      'Elimina tutte le 144 tessere prendendo coppie uguali.';

  @override
  String get g41Rule1 =>
      'Una tessera è libera se non ha nulla sopra e il suo lato sinistro o destro è sgombro.';

  @override
  String get g41Rule2 => 'Tocca due tessere libere uguali per prenderle.';

  @override
  String get g41Rule3 =>
      'Qualsiasi fiore si abbina a un altro fiore, e qualsiasi stagione a un\'altra stagione.';

  @override
  String get g41Rule4 =>
      'Quando sei bloccato, Mescola ridistribuisce le tessere rimaste.';

  @override
  String get g41Tip1 =>
      'Ogni partita si può risolvere, ma non ogni mossa valida porta alla vittoria.';

  @override
  String get g41Tip2 =>
      'Prendi prima le tessere in alto e alle estremità: sbloccano di più.';

  @override
  String get g41Tip3 =>
      'Annulla ti tira fuori da un vicolo cieco; un suggerimento mostra una coppia che porta ancora alla fine.';

  @override
  String get g41Cleared => 'Tavolo ripulito.';

  @override
  String get g41NoMovesUndo => 'Nessuna mossa: annulla o mescola.';

  @override
  String get g41NoMovesShuffle => 'Nessuna mossa: mescola per continuare.';

  @override
  String g41TilesLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Restano $count tessere.',
      one: 'Resta $count tessera.',
    );
    return '$_temp0';
  }

  @override
  String get g41Shuffle => 'Mescola';

  @override
  String get g41Shuffles => 'Mescolate';

  @override
  String get g41NoShuffle => 'Ripulito senza mescolare';

  @override
  String g41ClearedShuffles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ripulito con $count mescolate',
      one: 'Ripulito con $count mescolata',
    );
    return '$_temp0';
  }

  @override
  String g41Tile(Object slot) {
    return 'Tessera $slot';
  }

  @override
  String get g41Free => 'libera';

  @override
  String get g41Blocked => 'bloccata';

  @override
  String get g41Hinted => 'suggerita';

  @override
  String g41Circles(Object number) {
    return 'Cerchi $number';
  }

  @override
  String g41Bamboo(Object number) {
    return 'Bambù $number';
  }

  @override
  String g41Characters(Object number) {
    return 'Caratteri $number';
  }

  @override
  String get g41WindEast => 'Vento dell\'est';

  @override
  String get g41WindSouth => 'Vento del sud';

  @override
  String get g41WindWest => 'Vento dell\'ovest';

  @override
  String get g41WindNorth => 'Vento del nord';

  @override
  String get g41DragonRed => 'Drago rosso';

  @override
  String get g41DragonGreen => 'Drago verde';

  @override
  String get g41DragonWhite => 'Drago bianco';

  @override
  String g41Flower(Object number) {
    return 'Fiore $number';
  }

  @override
  String g41Season(Object number) {
    return 'Stagione $number';
  }

  @override
  String get g42Objective =>
      'Costruisci le quattro fondazioni dall\'Asso al Re.';

  @override
  String get g42Rule1 =>
      'Tocca una carta per prenderla, poi tocca dove deve andare. Annulla ritira una mossa, ma conta come mossa.';

  @override
  String get g42Rule2 =>
      'Sul tavolo le carte si impilano in ordine decrescente alternando i colori.';

  @override
  String get g42Rule3 => 'Solo un Re può iniziare una colonna vuota.';

  @override
  String get g42Rule4 =>
      'Una sequenza di carte si sposta insieme solo se è già in ordine.';

  @override
  String get g42Rule5 =>
      'Tocca il mazzo per girare una carta, oppure tre alla volta (si gioca solo quella in cima) se scegli Pesca tre dal menu. Il mazzo si ricicla quando finisce.';

  @override
  String get g42Tip1 =>
      'Scopri presto le carte coperte: una colonna sepolta è un peso morto.';

  @override
  String get g42Tip2 =>
      'Mandare una carta in fondazione troppo presto può bloccare quella che ne aveva bisogno. Puoi sempre riportarla giù.';

  @override
  String get g42Tip3 =>
      'Quando tutte le carte sono scoperte, Completa fa il resto.';

  @override
  String get g42EveryCardUp => 'Tutte le carte sono scoperte: completa.';

  @override
  String g42HomeCount(Object count) {
    return '$count di 52 in base.';
  }

  @override
  String get g42Draw => 'Pesca';

  @override
  String get g42DrawOne => 'Pesca una carta';

  @override
  String get g42DrawThree => 'Pesca tre, più difficile';

  @override
  String get g42Finish => 'Completa';

  @override
  String get g42StockRecycle => 'Mazzo vuoto, tocca per riciclare';

  @override
  String g42Stock(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mazzo, $count carte',
      one: 'Mazzo, $count carta',
    );
    return '$_temp0';
  }

  @override
  String get g42Waste => 'Scarti';

  @override
  String get g43Objective =>
      'Costruisci le quattro fondazioni dall\'Asso al Re.';

  @override
  String get g43Rule1 =>
      'Tutte le carte sono scoperte dall\'inizio: niente è nascosto.';

  @override
  String get g43Rule2 => 'Annulla ritira una mossa, ma conta come mossa.';

  @override
  String get g43Rule3 =>
      'Sul tavolo le carte si impilano in ordine decrescente alternando i colori.';

  @override
  String get g43Rule4 => 'Qualsiasi carta può iniziare una colonna vuota.';

  @override
  String get g43Rule5 => 'Una cella libera contiene una carta.';

  @override
  String get g43Rule6 =>
      'Una sequenza si sposta solo se le celle libere potrebbero portarla una carta alla volta.';

  @override
  String get g43Tip1 =>
      'Il limite è (celle libere + 1) × 2 per ogni colonna vuota: tenere celle libere è ciò che ti permette di muovere qualcosa.';

  @override
  String get g43Tip2 =>
      'Svuotare una colonna vale più di quanto sembri: raddoppia ciò che puoi spostare.';

  @override
  String get g43Tip3 =>
      'Quasi ogni mano si può vincere: un vicolo cieco di solito è un errore, non sfortuna.';

  @override
  String get g43NoMoves => 'Nessuna mossa: distribuisci di nuovo.';

  @override
  String g43Holding(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hai $count carte: tocca una destinazione.',
      one: 'Hai $count carta: tocca una destinazione.',
    );
    return '$_temp0';
  }

  @override
  String g43CanMove(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Puoi spostare $count carte alla volta.',
      one: 'Puoi spostare $count carta alla volta.',
    );
    return '$_temp0';
  }

  @override
  String g43FreeCell(Object number) {
    return 'Cella libera $number';
  }

  @override
  String get g44Objective =>
      'Forma otto sequenze dal Re all\'Asso. Ogni sequenza completa lascia il tavolo.';

  @override
  String get g44Rule1 =>
      'Metti una carta su una di valore subito superiore: un 7 va su un 8.';

  @override
  String get g44Rule2 =>
      'Una sequenza decrescente si sposta in blocco se non ha nulla sopra.';

  @override
  String get g44Rule3 => 'Qualsiasi carta può iniziare una colonna vuota.';

  @override
  String get g44Rule4 =>
      'Distribuire aggiunge una carta a ogni colonna, ma solo se nessuna è vuota.';

  @override
  String get g44Rule5 => 'Una carta coperta che resta scoperta si gira.';

  @override
  String get g44Tip1 =>
      'Svuota una colonna quando puoi: è l\'unico posto dove può andare un Re.';

  @override
  String get g44Tip2 =>
      'Prima di distribuire, controlla che ogni colonna possa usare la carta in arrivo; una mano inutilizzabile è difficile da recuperare.';

  @override
  String get g44Tip3 =>
      'Annulla è illimitato fino all\'ultima distribuzione: provare non costa nulla.';

  @override
  String get g44AllRuns => 'Tutte e otto le sequenze sono complete.';

  @override
  String get g44HoldingOne => 'Hai una carta: tocca dove va.';

  @override
  String g44Holding(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hai $count carte: tocca dove vanno.',
      one: 'Hai $count carta: tocca dove va.',
    );
    return '$_temp0';
  }

  @override
  String get g44Stuck => 'Nessuna mossa e niente da annullare.';

  @override
  String get g44FillEmpty => 'Riempi la colonna vuota prima di distribuire.';

  @override
  String get g44NoMoves => 'Nessuna mossa: annulla o distribuisci.';

  @override
  String g44DealsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count distribuzioni rimaste',
      one: '$count distribuzione rimasta',
    );
    return '$_temp0';
  }

  @override
  String g44FaceDownCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count carte coperte.',
      one: '$count carta coperta.',
    );
    return '$_temp0';
  }

  @override
  String get g44Runs => 'Sequenze';

  @override
  String g44RunsCompleted(Object done, Object total) {
    return '$done sequenze su $total completate';
  }

  @override
  String g44Deal(Object count) {
    return 'Distribuisci ($count)';
  }

  @override
  String get g44CanDrop => 'puoi lasciare qui';

  @override
  String get g45Objective =>
      'Finisci con più semi nel tuo magazzino dell\'avversario.';

  @override
  String get g45Rule1 => 'Tocca una delle tue sei buche per prenderne i semi.';

  @override
  String get g45Rule2 =>
      'I semi si seminano uno per buca in senso antiorario, nel tuo magazzino ma mai in quello dell\'avversario.';

  @override
  String get g45Rule3 =>
      'Se l\'ultimo seme finisce nel tuo magazzino, rigiochi.';

  @override
  String get g45Rule4 =>
      'Se finisce in una buca vuota dal tuo lato, catturi quel seme e tutto ciò che c\'è nella buca di fronte.';

  @override
  String get g45Rule5 =>
      'Quando un lato resta senza semi, l\'altro tiene quelli rimasti.';

  @override
  String get g45Tip1 =>
      'I turni extra si concatenano: cerca una buca i cui semi arrivino esatti al tuo magazzino, poi cerca ancora.';

  @override
  String get g45Tip2 =>
      'Una buca vuota dal tuo lato è una trappola che aspetta una cattura.';

  @override
  String get g45Tip3 =>
      'Guarda cosa lascia la tua mossa di fronte alle buche vuote dell\'avversario.';

  @override
  String g45YouWin(Object you, Object opponent) {
    return 'Vinci $you–$opponent.';
  }

  @override
  String g45OpponentWins(Object opponent, Object you) {
    return 'Vince l\'avversario $opponent–$you.';
  }

  @override
  String g45Draw(Object count) {
    return 'Pareggio a $count.';
  }

  @override
  String get g45Thinking => 'L\'avversario sta pensando…';

  @override
  String g45Captured(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Catturati $count semi.',
      one: 'Catturato $count seme.',
    );
    return '$_temp0';
  }

  @override
  String get g45FreeTurn => 'Turno extra: gioca ancora.';

  @override
  String get g45OpponentFreeTurn => 'L\'avversario ha un turno extra.';

  @override
  String get g45YourTurn => 'Tocca a te: tocca una delle tue buche.';

  @override
  String g45OpponentPit(Object number) {
    return 'Buca avversaria $number';
  }

  @override
  String g45YourPit(Object number) {
    return 'La tua buca $number';
  }

  @override
  String g45Stones(num count, Object place) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$place, $count semi',
      one: '$place, $count seme',
    );
    return '$_temp0';
  }

  @override
  String get g45YourStore => 'Il tuo magazzino';

  @override
  String get g45OpponentStore => 'Magazzino dell\'avversario';

  @override
  String get g46Objective => 'Sposta tutta la pila su un altro piolo.';

  @override
  String get g46Rule1 =>
      'Tocca un piolo per prendere il disco in cima, poi tocca dove deve andare.';

  @override
  String get g46Rule2 => 'Si sposta un solo disco alla volta.';

  @override
  String get g46Rule3 => 'Un disco non può mai stare su uno più piccolo.';

  @override
  String get g46Rule4 => 'Vale finire su uno qualsiasi degli altri due pioli.';

  @override
  String get g46Tip1 =>
      'N dischi richiedono almeno 2^N − 1 mosse: 7 per tre, 63 per sei.';

  @override
  String get g46Tip2 =>
      'Per spostare N dischi devi prima togliere di mezzo N−1: tutto il puzzle in una frase.';

  @override
  String get g46Tip3 =>
      'Annulla è gratis: toglie anche la mossa dal conteggio.';

  @override
  String g46SolvedPerfect(Object count) {
    return 'Risolto in $count: il minimo possibile.';
  }

  @override
  String g46SolvedWasted(Object moves, Object wasted) {
    return 'Risolto in $moves, $wasted più del necessario.';
  }

  @override
  String g46TryDisc(Object disc, Object from, Object to) {
    return 'Prova il disco $disc: $from → $to.';
  }

  @override
  String get g46TapPeg => 'Tocca un piolo per posarlo.';

  @override
  String g46MovesLeft(Object count) {
    return 'Da qui almeno $count mosse.';
  }

  @override
  String get g46BestPossible => 'Minimo';

  @override
  String g46PerfectBanner(Object count) {
    return 'Perfetto: $count mosse';
  }

  @override
  String g46FewestFor(Object count) {
    return 'Il minimo possibile con $count dischi';
  }

  @override
  String g46FewestIs(Object count) {
    return 'Il minimo possibile è $count';
  }

  @override
  String get g46Discs => 'Dischi';

  @override
  String g46Peg(Object name) {
    return 'Piolo $name';
  }

  @override
  String g46PegDiscs(Object list) {
    return 'dischi $list';
  }

  @override
  String get g46HintTarget => 'destinazione suggerita';

  @override
  String get g47Objective =>
      'Cammina dall\'angolo in alto a sinistra fino alla stella in basso a destra.';

  @override
  String get g47Rule1 =>
      'Scorri sul labirinto o usa le frecce per muoverti di una casella.';

  @override
  String get g47Rule2 =>
      'I muri bloccano il passaggio: puoi passare solo da un\'apertura.';

  @override
  String get g47Rule3 =>
      'Ogni labirinto ha esattamente un percorso tra due caselle qualsiasi.';

  @override
  String get g47Rule4 =>
      'Contano anche i passi indietro, quindi una svolta sbagliata costa doppio.';

  @override
  String get g47Tip1 =>
      'Il suggerimento mostra la prossima mossa sul percorso più breve da dove sei, non dall\'inizio.';

  @override
  String get g47Tip2 => 'Una partita con suggerimento non vale come record.';

  @override
  String get g47Tip3 =>
      'Seguire il muro da un lato ti fa sempre uscire da un labirinto perfetto, anche se raramente per la via più breve.';

  @override
  String g47SolvedPerfect(Object count) {
    return 'Risolto in $count passi: il minimo possibile.';
  }

  @override
  String g47SolvedOptimal(Object steps, Object optimal) {
    return 'Risolto in $steps passi; ne bastavano $optimal.';
  }

  @override
  String get g47RouteShown => 'Il percorso è mostrato.';

  @override
  String get g47KeepGoing => 'Vai avanti.';

  @override
  String g47TryMoving(Object direction) {
    return 'Prova: $direction.';
  }

  @override
  String g47StepsLeft(Object count) {
    return 'Da qui almeno $count passi.';
  }

  @override
  String get g47BackToStart => 'Torna all\'inizio';

  @override
  String get g47Steps => 'Passi';

  @override
  String get g47Shortest => 'Più breve';

  @override
  String g47PerfectBanner(Object count) {
    return 'Percorso perfetto: $count passi';
  }

  @override
  String g47SolvedBanner(Object count) {
    return 'Risolto in $count passi';
  }

  @override
  String g47ShortestWas(Object count) {
    return 'Il percorso più breve era di $count passi';
  }

  @override
  String get g47NewMaze => 'Nuovo labirinto';

  @override
  String g47Semantics(Object size, Object row, Object col, Object steps) {
    return 'Labirinto $size per $size. Sei alla riga $row, colonna $col. A $steps passi dal traguardo.';
  }

  @override
  String get g47Solve => 'Risolvi';

  @override
  String g47Move(Object direction) {
    return 'Muovi: $direction';
  }

  @override
  String get g47Blocked => 'bloccato';

  @override
  String get g48Objective =>
      'Guarda due algoritmi di ricerca trovare il percorso più breve sulla stessa griglia e scopri quanto lavorano in modo diverso.';

  @override
  String get g48Rule1 =>
      'Trascina sulla griglia per disegnare muri, o toccane uno per toglierlo.';

  @override
  String get g48Rule2 =>
      'L\'angolo verde è la partenza, quello rosso il traguardo.';

  @override
  String get g48Rule3 =>
      'La ricerca in ampiezza si espande in modo uniforme in ogni direzione.';

  @override
  String get g48Rule4 =>
      'A* usa la distanza rimanente come guida, quindi punta al traguardo.';

  @override
  String get g48Rule5 =>
      'Entrambi trovano sempre un percorso più breve: la differenza è quanto lavoro serve.';

  @override
  String get g48Tip1 =>
      'Esegui entrambi sulla stessa griglia per vedere la differenza: A* di solito esamina poco più della metà delle caselle.';

  @override
  String get g48Tip2 =>
      'Chiudi un corridoio e A* perde il suo vantaggio: la stima aiuta solo se la linea diretta è più o meno giusta.';

  @override
  String get g48Tip3 =>
      'Le griglie casuali lasciano sempre un percorso aperto: la ricerca fallisce solo se lo chiudi tu.';

  @override
  String get g48Searching => 'Ricerca in corso…';

  @override
  String g48DrawWalls(Object algorithm) {
    return 'Disegna i muri, poi esegui $algorithm.';
  }

  @override
  String get g48NoRouteRemove =>
      'Nessun percorso: togli un muro o genera a caso.';

  @override
  String get g48NoRoute => 'Nessun percorso fino al traguardo.';

  @override
  String g48Fewer(Object algorithm, Object count, Object other) {
    return '$algorithm ha esaminato $count caselle in meno di $other.';
  }

  @override
  String g48More(Object algorithm, Object count, Object other) {
    return '$algorithm ha esaminato $count caselle in più di $other.';
  }

  @override
  String get g48Same => 'Entrambi hanno esaminato lo stesso numero di caselle.';

  @override
  String g48Found(Object steps, Object cells) {
    return 'Percorso di $steps passi trovato dopo aver esaminato $cells caselle.';
  }

  @override
  String get g48LookedAt => 'Esaminate';

  @override
  String get g48Route => 'Percorso';

  @override
  String get g48BestAStar => 'Record A*';

  @override
  String g48Run(Object algorithm) {
    return 'Esegui $algorithm';
  }

  @override
  String get g48Random => 'Casuale';

  @override
  String get g48Clear => 'Pulisci';

  @override
  String g48Summary(Object algorithm, Object cells, Object steps) {
    return '$algorithm ha esaminato $cells caselle, percorso di $steps passi';
  }

  @override
  String g48Line(Object algorithm, Object cells, Object steps) {
    return '$algorithm: $cells caselle · $steps passi';
  }

  @override
  String g48Grid(Object walls, Object cells) {
    return 'Griglia, $walls muri. $cells caselle esaminate.';
  }

  @override
  String get g48NoRouteShown => 'Nessun percorso mostrato.';

  @override
  String g48RouteOf(Object steps) {
    return 'Percorso di $steps passi.';
  }

  @override
  String get g48BfsDesc => 'Esplora in modo uniforme in tutte le direzioni.';

  @override
  String get g48AStarDesc =>
      'Punta al traguardo usando la distanza di Manhattan.';

  @override
  String get g49Objective =>
      'Collega le isole con ponti in modo che ognuna abbia esattamente il suo numero e tutte formino un unico gruppo.';

  @override
  String get g49Rule1 =>
      'Tocca un\'isola, poi un\'altra, per costruire un ponte tra loro.';

  @override
  String get g49Rule2 =>
      'Tocca di nuovo la stessa coppia per un ponte doppio, e ancora per toglierlo.';

  @override
  String get g49Rule3 =>
      'I ponti sono orizzontali o verticali, mai in diagonale.';

  @override
  String get g49Rule4 =>
      'I ponti non possono incrociarsi né passare sopra un\'isola.';

  @override
  String get g49Rule5 =>
      'Un\'isola è completa quando il numero di ponti corrisponde al suo numero.';

  @override
  String get g49Tip1 =>
      'Un\'isola con 8 richiede due ponti in tutte e quattro le direzioni, quindi si possono sempre disegnare per primi.';

  @override
  String get g49Tip2 =>
      'Un 1 accanto a un 1 non si può mai collegare: la coppia resterebbe isolata dal resto.';

  @override
  String get g49Tip3 =>
      'Completare tutti i numeri non basta: le isole devono formare un unico gruppo.';

  @override
  String get g49Building => 'Creazione del puzzle…';

  @override
  String get g49Connected => 'Tutte le isole collegate.';

  @override
  String g49NeedsMore(Object count) {
    return 'Tocca un\'altra isola: a questa ne servono ancora $count.';
  }

  @override
  String get g49IslandDone =>
      'Quest\'isola è completa. Toccane un\'altra per collegare altrove.';

  @override
  String get g49NotConnected =>
      'Tutti i numeri sono soddisfatti, ma le isole non sono tutte collegate.';

  @override
  String g49IslandsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count isole hanno ancora bisogno di ponti.',
      one: '$count isola ha ancora bisogno di ponti.',
    );
    return '$_temp0';
  }

  @override
  String get g49ClearBridges => 'Togli i ponti';

  @override
  String g49Island(Object row, Object col, Object needed, Object built) {
    return 'Isola alla riga $row colonna $col, richiede $needed, ne ha $built';
  }

  @override
  String get g49Done => 'completa';

  @override
  String get g50Objective =>
      'Riempi ogni casella vuota con 0 o 1 senza violare alcuna regola.';

  @override
  String get g50Rule1 =>
      'Tocca una casella per alternare: vuota, 0, 1, di nuovo vuota.';

  @override
  String get g50Rule2 =>
      'Non possono esserci tre cifre uguali di fila, in orizzontale o in verticale.';

  @override
  String get g50Rule3 => 'Ogni riga e ogni colonna ha tanti 0 quanti 1.';

  @override
  String get g50Rule4 =>
      'Non possono esserci due righe uguali né due colonne uguali.';

  @override
  String get g50Rule5 =>
      'Le cifre date sono ombreggiate e non si possono cambiare.';

  @override
  String get g50Tip1 =>
      'Una coppia come 0 0 impone un 1 su entrambi i lati: è la mossa da cercare per prima.';

  @override
  String get g50Tip2 =>
      'Uno spazio tra due cifre uguali, 1 _ 1, deve avere l\'altra cifra.';

  @override
  String get g50Tip3 =>
      'Quando una riga ha già tutti i suoi 1, le caselle rimaste sono 0.';

  @override
  String get g50AllRules => 'Tutte le regole sono rispettate.';

  @override
  String g50Breaking(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count caselle violano una regola.',
      one: '$count casella viola una regola.',
    );
    return '$_temp0';
  }

  @override
  String get g50FullWrong => 'La griglia è piena, ma qualcosa non va.';

  @override
  String commonCellsLeftToFill(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Restano $count caselle da riempire.',
      one: 'Resta $count casella da riempire.',
    );
    return '$_temp0';
  }

  @override
  String get commonHideMistakes => 'Nascondi errori';

  @override
  String get commonShowMistakes => 'Mostra errori';

  @override
  String get commonClearEntries => 'Cancella i miei inserimenti';

  @override
  String get commonRevealCell => 'Rivela una casella';

  @override
  String get commonBreaksRule => 'viola una regola';

  @override
  String get g51Objective =>
      'Scopri quale casa ha ciascun valore di ogni categoria, poi rispondi alla domanda.';

  @override
  String get g51Rule1 =>
      'Le case sono in fila, numerate da 1 partendo da sinistra.';

  @override
  String get g51Rule2 =>
      'Classico è il famoso indovinello delle cinque case. Facile, Medio e Difficile propongono ogni volta un indovinello nuovo con 3, 4 o 5 case.';

  @override
  String get g51Rule3 =>
      'Ogni valore compare in una sola casa, quindi nessun valore si ripete in una riga della griglia.';

  @override
  String get g51Rule4 =>
      'Tocca una casella per scorrere i valori di quella categoria.';

  @override
  String get g51Rule5 =>
      'Gli indizi bastano a determinare una sola disposizione e nessun\'altra.';

  @override
  String get g51Tip1 =>
      '«Il norvegese vive nella prima casa» e «nella casa centrale si beve latte» fissano subito una casella ciascuna: comincia da lì.';

  @override
  String get g51Tip2 =>
      '«Accanto» vuol dire da una parte o dall\'altra; «subito a sinistra» no.';

  @override
  String get g51Tip3 =>
      'L\'elenco degli indizi è sempre a un tocco di distanza ed evidenzia quelli che la tua griglia contraddice.';

  @override
  String g51Solved(Object question, Object answer) {
    return '$question $answer.';
  }

  @override
  String g51CluesBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count indizi sono contraddetti.',
      one: '$count indizio è contraddetto.',
    );
    return '$_temp0';
  }

  @override
  String get g51ValueTwice => 'Un valore è usato due volte nella stessa riga.';

  @override
  String g51CellsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mancano $count caselle da dedurre.',
      one: 'Manca $count casella da dedurre.',
    );
    return '$_temp0';
  }

  @override
  String get g51RiddleMenu => 'Indovinello';

  @override
  String get g51ClassicOption => 'Classico (5 case)';

  @override
  String g51SizeOption(Object level, Object houses) {
    return '$level ($houses case, nuovo ogni volta)';
  }

  @override
  String get g51ClearGrid => 'Svuota la griglia';

  @override
  String get g51StopChecking => 'Smetti di controllare';

  @override
  String get g51CheckWork => 'Controlla il mio lavoro';

  @override
  String get g51StartOver => 'Ricomincia';

  @override
  String get g51NewRiddle => 'Nuovo indovinello';

  @override
  String get g51ClassicLine => 'Indovinello classico · 5 case';

  @override
  String g51SizeLine(Object level, Object houses) {
    return 'Indovinello $level · $houses case';
  }

  @override
  String get g51Grid => 'Griglia';

  @override
  String get g51Clues => 'Indizi';

  @override
  String g51ClueLabel(Object number, Object clue) {
    return 'Indizio $number. $clue';
  }

  @override
  String get g51Contradicts => 'La tua griglia lo contraddice.';

  @override
  String g51House(Object number) {
    return 'Casa $number';
  }

  @override
  String g51CellLabel(Object category, Object house) {
    return '$category, casa $house';
  }

  @override
  String get g51UsedTwice => 'usato due volte';

  @override
  String get g51Wrong => 'sbagliato';

  @override
  String g51ClueAtHouse(Object who, Object house) {
    return '$who abita nella casa $house.';
  }

  @override
  String g51ClueSame(Object a, Object b) {
    return '$a è $b.';
  }

  @override
  String g51ClueLeftOf(Object a, Object b) {
    return '$a e $b sono vicini, e $a abita a sinistra.';
  }

  @override
  String g51ClueNextTo(Object a, Object b) {
    return '$a e $b abitano in case vicine.';
  }

  @override
  String g51Question(Object who) {
    return 'Chi è $who?';
  }

  @override
  String get g51ClassicQuestion => 'Chi possiede il pesce?';

  @override
  String get g51Classic1 => 'Il britannico vive nella casa rossa.';

  @override
  String get g51Classic2 => 'Lo svedese ha dei cani.';

  @override
  String get g51Classic3 => 'Il danese beve tè.';

  @override
  String get g51Classic4 =>
      'La casa verde è subito a sinistra della casa bianca.';

  @override
  String get g51Classic5 => 'Il proprietario della casa verde beve caffè.';

  @override
  String get g51Classic6 => 'Chi fuma Marlboro alleva uccelli.';

  @override
  String get g51Classic7 => 'Il proprietario della casa gialla fuma Dunhill.';

  @override
  String get g51Classic8 => 'L\'uomo della casa centrale beve latte.';

  @override
  String get g51Classic9 => 'Il norvegese vive nella prima casa.';

  @override
  String get g51Classic10 => 'Chi fuma Blend vive accanto a chi ha i gatti.';

  @override
  String get g51Classic11 =>
      'Chi ha i cavalli vive accanto a chi fuma Dunhill.';

  @override
  String get g51Classic12 => 'Chi fuma BlueMaster beve birra.';

  @override
  String get g51Classic13 => 'Il tedesco fuma Prince.';

  @override
  String get g51Classic14 => 'Il norvegese vive accanto alla casa blu.';

  @override
  String get g51Classic15 => 'Chi fuma Blend ha un vicino che beve acqua.';

  @override
  String get g51CatNationality => 'Nazionalità';

  @override
  String get g51CatColour => 'Colore';

  @override
  String get g51CatPet => 'Animale';

  @override
  String get g51CatDrink => 'Bevanda';

  @override
  String get g51CatHobby => 'Hobby';

  @override
  String get g51CatSmoke => 'Sigarette';

  @override
  String get g51VBrit => 'Britannico';

  @override
  String get g51VSwede => 'Svedese';

  @override
  String get g51VDane => 'Danese';

  @override
  String get g51VNorwegian => 'Norvegese';

  @override
  String get g51VGerman => 'Tedesco';

  @override
  String get g51VItalian => 'Italiano';

  @override
  String get g51VRed => 'Rossa';

  @override
  String get g51VGreen => 'Verde';

  @override
  String get g51VWhite => 'Bianca';

  @override
  String get g51VYellow => 'Gialla';

  @override
  String get g51VBlue => 'Blu';

  @override
  String get g51VOrange => 'Arancione';

  @override
  String get g51VDog => 'Cane';

  @override
  String get g51VCat => 'Gatto';

  @override
  String get g51VBird => 'Uccello';

  @override
  String get g51VHorse => 'Cavallo';

  @override
  String get g51VFish => 'Pesce';

  @override
  String get g51VRabbit => 'Coniglio';

  @override
  String get g51VTea => 'Tè';

  @override
  String get g51VCoffee => 'Caffè';

  @override
  String get g51VMilk => 'Latte';

  @override
  String get g51VJuice => 'Succo';

  @override
  String get g51VWater => 'Acqua';

  @override
  String get g51VCocoa => 'Cacao';

  @override
  String get g51VBeer => 'Birra';

  @override
  String get g51VChess => 'Scacchi';

  @override
  String get g51VPainting => 'Pittura';

  @override
  String get g51VGardening => 'Giardinaggio';

  @override
  String get g51VCycling => 'Ciclismo';

  @override
  String get g51VMusic => 'Musica';

  @override
  String get g51VReading => 'Lettura';

  @override
  String get g51PBrit => 'il britannico';

  @override
  String get g51PSwede => 'lo svedese';

  @override
  String get g51PDane => 'il danese';

  @override
  String get g51PNorwegian => 'il norvegese';

  @override
  String get g51PGerman => 'il tedesco';

  @override
  String get g51PItalian => 'l\'italiano';

  @override
  String get g51PRed => 'chi abita nella casa rossa';

  @override
  String get g51PGreen => 'chi abita nella casa verde';

  @override
  String get g51PWhite => 'chi abita nella casa bianca';

  @override
  String get g51PYellow => 'chi abita nella casa gialla';

  @override
  String get g51PBlue => 'chi abita nella casa blu';

  @override
  String get g51POrange => 'chi abita nella casa arancione';

  @override
  String get g51PDog => 'il padrone del cane';

  @override
  String get g51PCat => 'il padrone del gatto';

  @override
  String get g51PBird => 'il padrone dell\'uccello';

  @override
  String get g51PHorse => 'il padrone del cavallo';

  @override
  String get g51PFish => 'il padrone del pesce';

  @override
  String get g51PRabbit => 'il padrone del coniglio';

  @override
  String get g51PTea => 'chi beve tè';

  @override
  String get g51PCoffee => 'chi beve caffè';

  @override
  String get g51PMilk => 'chi beve latte';

  @override
  String get g51PJuice => 'chi beve succo';

  @override
  String get g51PWater => 'chi beve acqua';

  @override
  String get g51PCocoa => 'chi beve cacao';

  @override
  String get g51PChess => 'lo scacchista';

  @override
  String get g51PPainting => 'il pittore';

  @override
  String get g51PGardening => 'il giardiniere';

  @override
  String get g51PCycling => 'il ciclista';

  @override
  String get g51PMusic => 'il musicista';

  @override
  String get g51PReading => 'il lettore';

  @override
  String get commonClearCell => 'Svuota la casella';

  @override
  String get commonPickCellFirst => 'scegli prima una casella';

  @override
  String get commonRepeated => 'ripetuto';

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
      'Metti due stelle in ogni riga, ogni colonna e ogni regione delimitata.';

  @override
  String get g52Rule1 =>
      'Tocca una casella una volta per una stella, di nuovo per escluderla, ancora per svuotarla.';

  @override
  String get g52Rule2 =>
      'Due stelle non possono toccarsi, nemmeno in diagonale.';

  @override
  String get g52Rule3 =>
      'Ogni riga, colonna e regione ha esattamente due stelle, non di più.';

  @override
  String get g52Rule4 =>
      'I puntini sono solo tuoi appunti; non influiscono sulle regole.';

  @override
  String get g52Tip1 =>
      'Una regione racchiusa in due righe deve usarle entrambe, quindi tutte le altre caselle di quelle righe sono escluse.';

  @override
  String get g52Tip2 =>
      'Quando una riga ha le sue due stelle, escludi il resto: di solito risolve una regione vicina.';

  @override
  String get g52Tip3 =>
      'Una stella esclude le otto caselle intorno: è la deduzione singola più forte sul tabellone.';

  @override
  String get g52AllStars => 'Ogni riga, colonna e regione ha due stelle.';

  @override
  String g52StarsBreaking(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stelle violano una regola.',
      one: '$count stella viola una regola.',
    );
    return '$_temp0';
  }

  @override
  String get g52AllPlacedWrong =>
      'Tutte le stelle sono piazzate, ma qualcosa non va.';

  @override
  String g52StarsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mancano $count stelle da piazzare.',
      one: 'Manca $count stella da piazzare.',
    );
    return '$_temp0';
  }

  @override
  String get commonClearMarks => 'Cancella i miei segni';

  @override
  String get g52Stars => 'Stelle';

  @override
  String g52Summary(num count, Object size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$size×$size, $count stelle',
      one: '$size×$size, $count stella',
    );
    return '$_temp0';
  }

  @override
  String get g52RevealStar => 'Rivela una stella';

  @override
  String g52Region(Object region) {
    return 'regione $region';
  }

  @override
  String get g52Star => 'stella';

  @override
  String get g52RuledOut => 'esclusa';

  @override
  String get g53Objective =>
      'Riempi i termometri in modo che il numero accanto a ogni riga e colonna indichi quante sue caselle contengono mercurio.';

  @override
  String get g53Rule1 =>
      'Il mercurio sale dal bulbo rotondo e non lascia mai vuoti.';

  @override
  String get g53Rule2 =>
      'Tocca una casella per riempire fino a lì; toccala di nuovo per svuotare sotto di essa.';

  @override
  String get g53Rule3 =>
      'Un termometro può restare vuoto, pieno fino in cima o a metà strada.';

  @override
  String get g53Rule4 => 'Ogni casella appartiene a un solo termometro.';

  @override
  String get g53Tip1 =>
      'Una riga il cui numero è uguale alla sua larghezza è tutta piena, e questo fissa la base di ogni termometro che la attraversa.';

  @override
  String get g53Tip2 =>
      'Un numero zero svuota ogni bulbo di quella linea, e un bulbo che non può riempirsi impedisce di riempire ciò che c\'è sopra.';

  @override
  String get g53Tip3 =>
      'Parti dai bulbi: il mercurio deve raggiungere una casella prima che si possa riempire ciò che viene dopo.';

  @override
  String get g53AllMatch => 'Tutte le righe e colonne corrispondono.';

  @override
  String g53TooMuch(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count linee hanno troppo mercurio.',
      one: '$count linea ha troppo mercurio.',
    );
    return '$_temp0';
  }

  @override
  String g53NotMatching(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count linee non corrispondono ancora.',
      one: '$count linea non corrisponde ancora.',
    );
    return '$_temp0';
  }

  @override
  String get g53DrainAll => 'Svuota tutti i termometri';

  @override
  String get g53LinesLeft => 'Linee rimaste';

  @override
  String get g53FillOne => 'Riempi un termometro';

  @override
  String g53ColumnClue(Object column, Object needed, Object has) {
    return 'Colonna $column: servono $needed, ce ne sono $has';
  }

  @override
  String g53RowClue(Object row, Object needed, Object has) {
    return 'Riga $row: servono $needed, ce ne sono $has';
  }

  @override
  String g53Thermometer(Object number) {
    return 'termometro $number';
  }

  @override
  String get g53Bulb => 'bulbo';

  @override
  String get g53Tip => 'punta';

  @override
  String get g53Middle => 'centro';

  @override
  String get g53Filled => 'pieno';

  @override
  String get g54Rule2 =>
      'Tre cifre uguali non possono stare in fila, né in orizzontale né in verticale.';

  @override
  String get g54Rule5 =>
      'Le cifre ombreggiate sono date e non si possono cambiare.';

  @override
  String get g54Tip1 =>
      'Una coppia come 1 1 impone uno 0 su entrambi i lati: cercale per prime.';

  @override
  String get g54Tip2 =>
      'Uno spazio tra cifre uguali, 0 _ 0, deve avere l\'altra cifra.';

  @override
  String get g54Tip3 =>
      'Tutti ricevono lo stesso puzzle del giorno, quindi uno risolto resta tale fino a domani.';

  @override
  String get g54DailyDone => 'Il puzzle di oggi è fatto. Domani uno nuovo.';

  @override
  String get g54Today => 'Oggi';

  @override
  String get g54Daily => 'Del giorno';

  @override
  String get g54Practice => 'Allenamento';

  @override
  String g54DailyNumber(Object day) {
    return 'Del giorno n. $day';
  }

  @override
  String get g55Objective =>
      'Riempi la griglia con le altezze degli edifici in modo che ogni numero sul bordo indichi quanti edifici si vedono da quel lato.';

  @override
  String get g55Rule1 =>
      'Ogni riga e colonna usa una volta ogni altezza da 1 alla dimensione della griglia.';

  @override
  String get g55Rule2 =>
      'Un edificio si vede a meno che uno più alto non gli stia davanti.';

  @override
  String get g55Rule3 =>
      'Tocca una casella, poi un\'altezza. Tocca di nuovo la stessa altezza per cancellarla.';

  @override
  String get g55Rule4 =>
      'I numeri fuori dalla griglia contano gli edifici visibili guardando verso l\'interno.';

  @override
  String get g55Tip1 =>
      'Un numero 1 significa che l\'edificio più alto è proprio su quel bordo.';

  @override
  String get g55Tip2 =>
      'Un numero uguale alla dimensione della griglia significa che la linea sale in ordine: 1, 2, 3 e così via.';

  @override
  String get g55Tip3 =>
      'Un numero 2 su una 4×4 esclude l\'edificio più alto dalle due caselle più vicine a quel bordo.';

  @override
  String get g55AllClues => 'Tutti gli indizi corrispondono.';

  @override
  String get g55HeightRepeated =>
      'Un\'altezza è ripetuta in una riga o colonna.';

  @override
  String g55LinesWrong(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count linee non corrispondono ai loro indizi.',
      one: '$count linea non corrisponde al suo indizio.',
    );
    return '$_temp0';
  }

  @override
  String get g55ChooseHeight => 'Scegli un\'altezza per quella casella.';

  @override
  String g55HeightButton(Object height) {
    return 'Altezza $height';
  }

  @override
  String g55HeightCell(Object height) {
    return 'altezza $height';
  }

  @override
  String g55ClueTop(Object number, Object clue, Object visible) {
    return 'Indizio in alto $number: $clue visibili, ora $visible';
  }

  @override
  String g55ClueBottom(Object number, Object clue, Object visible) {
    return 'Indizio in basso $number: $clue visibili, ora $visible';
  }

  @override
  String g55ClueLeft(Object number, Object clue, Object visible) {
    return 'Indizio a sinistra $number: $clue visibili, ora $visible';
  }

  @override
  String g55ClueRight(Object number, Object clue, Object visible) {
    return 'Indizio a destra $number: $clue visibili, ora $visible';
  }

  @override
  String get g55NoMatch => 'non corrisponde';

  @override
  String get g56Objective =>
      'Riempi la griglia in modo che ogni riga e colonna usi ogni valore una volta e ogni segno di disuguaglianza tra due caselle sia rispettato.';

  @override
  String get g56Rule1 =>
      'Una riga o colonna di una griglia N×N usa una volta ogni valore da 1 a N.';

  @override
  String get g56Rule2 =>
      'I segni tra le caselle puntano verso il valore minore.';

  @override
  String get g56Rule3 =>
      'Tocca una casella, poi un valore. Tocca di nuovo lo stesso valore per cancellarlo.';

  @override
  String get g56Rule4 =>
      'Solo alcune caselle sono date: i segni reggono quasi tutto il puzzle.';

  @override
  String get g56Tip1 =>
      'Una catena di segni nello stesso verso fissa tutta la serie: su una 5×5, a < b < c < d < e può essere solo 1 2 3 4 5.';

  @override
  String get g56Tip2 =>
      'Una casella sul lato maggiore di un segno non può mai essere 1, e una sul lato minore mai N.';

  @override
  String get g56Tip3 =>
      'Ogni segno è necessario: se puoi ignorarne uno, hai sbagliato da qualche parte.';

  @override
  String get g56AllSigns => 'Tutti i segni sono rispettati.';

  @override
  String get g56ValueRepeated => 'Un valore è ripetuto in una riga o colonna.';

  @override
  String g56SignsBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count segni non sono rispettati.',
      one: '$count segno non è rispettato.',
    );
    return '$_temp0';
  }

  @override
  String get g56ChooseValue => 'Scegli un valore per quella casella.';

  @override
  String g56ValueButton(Object value) {
    return 'Valore $value';
  }

  @override
  String g56ValueCell(Object value) {
    return 'valore $value';
  }

  @override
  String g56Sign(Object row1, Object col1, Object row2, Object col2) {
    return 'Segno tra riga $row1 colonna $col1 e riga $row2 colonna $col2: la prima è minore';
  }

  @override
  String get g56Contradicted => 'non rispettato';

  @override
  String get g57Objective =>
      'Riempi la griglia con i numeri da 1 in su in modo che ogni numero tocchi il successivo.';

  @override
  String get g57Rule1 =>
      'Toccare include le diagonali, quindi un numero ha fino a otto vicini.';

  @override
  String get g57Rule2 =>
      'Ogni casella è usata una volta e ogni numero compare una volta.';

  @override
  String get g57Rule3 =>
      'Tocca una casella, poi un numero. Tocca di nuovo lo stesso numero per cancellarlo.';

  @override
  String get g57Rule4 => 'Il primo e l\'ultimo numero sono sempre dati.';

  @override
  String get g57Tip1 =>
      'Parti da un numero dato: i suoi vicini sono gli unici posti dove può andare il successivo.';

  @override
  String get g57Tip2 =>
      'Quando due numeri dati sono vicini, conta le caselle tra loro: il divario va colmato esattamente.';

  @override
  String get g57Tip3 =>
      'Una casella d\'angolo ha solo tre vicini, quindi la catena di solito deve attraversarla.';

  @override
  String get g57ChainDone => 'La catena arriva fino in fondo.';

  @override
  String get g57NumberTwice => 'Un numero è usato più di una volta.';

  @override
  String g57NotTouching(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count numeri non toccano il successivo.',
      one: '$count numero non tocca il successivo.',
    );
    return '$_temp0';
  }

  @override
  String get g57ChooseNumber => 'Scegli un numero per quella casella.';

  @override
  String g57LeftNext(num count, Object next) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mancano $count caselle: il prossimo è $next.',
      one: 'Manca $count casella: il prossimo è $next.',
    );
    return '$_temp0';
  }

  @override
  String get g57AlreadyPlaced => 'già piazzato';

  @override
  String get g57NextNeeded => 'il prossimo richiesto';

  @override
  String get g57NotTouchingNext => 'non tocca il successivo';

  @override
  String get g58Objective =>
      'Riempi la griglia con i numeri da 1 in su in modo che ogni numero stia accanto al successivo.';

  @override
  String get g58Rule1 =>
      '«Accanto» vuol dire solo in orizzontale o verticale: le diagonali non contano.';

  @override
  String get g58Tip1 =>
      'Con sole quattro direzioni, una casella d\'angolo ha due vicini: lì la catena deve girare.';

  @override
  String get g58Tip2 =>
      'Due numeri dati che differiscono di due hanno esattamente una casella in mezzo, che deve toccarli entrambi.';

  @override
  String get g58Tip3 =>
      'È Hidato senza diagonali, il che rende ogni passo molto più obbligato.';

  @override
  String get g59Objective =>
      'Riempi la griglia in modo che ogni riga e colonna contenga ogni cifra una volta e ogni gabbia raggiunga il suo obiettivo.';

  @override
  String get g59Rule1 => 'Tocca una casella, poi una cifra per inserirla.';

  @override
  String get g59Rule2 =>
      'Una gabbia è il gruppo con il bordo spesso; la sua etichetta mette prima l\'operatore, come +12 o ×24.';

  @override
  String get g59Rule3 => 'Sottrazione e divisione valgono in entrambi i sensi.';

  @override
  String get g59Rule4 =>
      'Una gabbia con un numero da solo contiene quella cifra.';

  @override
  String get g59Tip1 =>
      'Una gabbia di due caselle con un prodotto grande di solito ha una sola coppia possibile.';

  @override
  String get g59Tip2 =>
      'Inizia dove una gabbia incrocia una riga quasi piena: la gabbia restringe la cifra e la riga esclude il resto.';

  @override
  String get g59Tip3 =>
      'Calcudoku è lo stesso puzzle di Gabbie di calcolo, con l\'operatore scritto per primo.';

  @override
  String get g60Objective =>
      'Riempi ogni regione con i numeri da 1 alla sua dimensione, senza che due caselle che si toccano abbiano lo stesso numero.';

  @override
  String get g60Rule1 =>
      'Una regione di tre caselle contiene 1, 2 e 3, ciascuno una sola volta.';

  @override
  String get g60Rule2 =>
      'Toccare include le diagonali, quindi un numero ha fino a otto vicini in cui non può ripetersi.';

  @override
  String get g60Rule4 =>
      'I numeri dati sono in grassetto e non si possono cambiare.';

  @override
  String get g60Tip1 =>
      'Inizia dalle regioni più piccole. Una regione di due caselle ha solo due disposizioni.';

  @override
  String get g60Tip2 =>
      'Un 1 esclude l\'1 nelle otto caselle intorno, cosa che spesso risolve subito una regione vicina.';

  @override
  String get g60Tip3 =>
      'Dove una regione grande ne avvolge una piccola, di solito si risolve prima quella piccola.';

  @override
  String get g60AllRegions => 'Tutte le regioni sono riempite correttamente.';

  @override
  String get g60RepeatedInRegion =>
      'Un numero è ripetuto all\'interno di una regione.';

  @override
  String g60PairsTouching(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count coppie di caselle vicine hanno lo stesso numero.',
      one: '$count coppia di caselle vicine ha lo stesso numero.',
    );
    return '$_temp0';
  }

  @override
  String g60RegionHolds(Object highest) {
    return 'Quella regione contiene da 1 a $highest: scegline uno.';
  }

  @override
  String g60CellsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mancano $count caselle.',
      one: 'Manca $count casella.',
    );
    return '$_temp0';
  }

  @override
  String get g60TooLarge => 'troppo grande per questa regione';

  @override
  String g60Region(Object region, Object size) {
    return 'regione $region di $size caselle';
  }

  @override
  String get g61Objective =>
      'Dividi tutta la griglia in regioni, una attorno a ogni punto, in modo che ogni regione resti uguale dopo mezzo giro attorno al suo punto.';

  @override
  String get g61Rule1 =>
      'Ogni casella appartiene a una sola regione, e ogni regione contiene esattamente un punto.';

  @override
  String get g61Rule2 =>
      'Una regione deve restare uguale dopo una rotazione di 180° attorno al proprio punto.';

  @override
  String get g61Rule3 =>
      'Una regione deve essere unita: le caselle che si toccano solo in un angolo non sono collegate.';

  @override
  String get g61Rule4 =>
      'Tocca una casella per darla alla galassia più vicina che può prenderla. Tocca di nuovo per passare alle altre, e tieni premuto per svuotarla.';

  @override
  String get g61Tip1 =>
      'Ogni tocco prende la casella e la sua immagine speculare insieme, quindi piazzi sempre una coppia simmetrica.';

  @override
  String get g61Tip2 =>
      'Inizia dagli angoli e dai bordi. Una casella vicino al bordo può appartenere solo a un punto vicino allo stesso bordo, quindi spesso c\'è una sola scelta.';

  @override
  String get g61Tip3 =>
      'Un punto al centro di una casella può possedere solo quella; uno su un lato o un angolo ne possiede sempre almeno due o quattro.';

  @override
  String get g61AllWhole => 'Ogni galassia è completa e simmetrica.';

  @override
  String g61NotJoined(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count galassie non sono unite.',
      one: '$count galassia non è unita.',
    );
    return '$_temp0';
  }

  @override
  String g61NoMirror(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count caselle non hanno la loro immagine speculare nella galassia.',
      one: '$count casella non ha la sua immagine speculare nella galassia.',
    );
    return '$_temp0';
  }

  @override
  String get g61AllClaimed =>
      'Tutte le caselle sono assegnate: controlla le forme.';

  @override
  String g61LeftClaim(num count, Object galaxy) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Mancano $count caselle da assegnare. Stai riempiendo la galassia $galaxy.',
      one:
          'Manca $count casella da assegnare. Stai riempiendo la galassia $galaxy.',
    );
    return '$_temp0';
  }

  @override
  String get g61ClearClaims => 'Cancella le mie assegnazioni';

  @override
  String g61Detail(num count, Object size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$size×$size · $count galassie',
      one: '$size×$size · $count galassia',
    );
    return '$_temp0';
  }

  @override
  String g61Galaxy(Object number) {
    return 'Galassia $number';
  }

  @override
  String g61GalaxyCell(Object number) {
    return 'galassia $number';
  }

  @override
  String get g61Unclaimed => 'non assegnata';

  @override
  String get g61Dot => 'punto';

  @override
  String g61OutOfReach(Object number) {
    return 'fuori portata per la galassia $number';
  }

  @override
  String g61Options(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count opzioni',
      one: '$count opzione',
    );
    return '$_temp0';
  }

  @override
  String get g62Objective =>
      'Colora ogni casella di chiaro o di scuro in modo che ogni colore formi un\'unica regione connessa e nessun quadrato 2×2 sia tutto di un colore.';

  @override
  String get g62Rule1 =>
      'Connesso vuol dire unito lato a lato: toccarsi in un angolo non conta.';

  @override
  String get g62Rule2 =>
      'Ogni casella finisce di un colore o dell\'altro; nessuna resta vuota.';

  @override
  String get g62Rule3 =>
      'Tocca una casella per alternarla: vuota, chiara, scura, vuota.';

  @override
  String get g62Rule4 =>
      'Le caselle date sono segnate e non si possono cambiare.';

  @override
  String get g62Tip1 =>
      'Cerca una casella in cui un colore formerebbe un blocco 2×2. Allora l\'altro colore è obbligato.';

  @override
  String get g62Tip2 =>
      'Un colore non può restare isolato. Se colorare una casella dividerebbe una regione in due, deve essere dell\'altro colore.';

  @override
  String get g62Tip3 =>
      'Gli angoli sono un buon inizio: un angolo e le sue due vicine spesso si risolvono a vicenda.';

  @override
  String get g62AllWhole =>
      'Entrambe le regioni sono intere, senza blocchi 2×2.';

  @override
  String g62Blocks(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count quadrati 2×2 sono tutti di un colore.',
      one: '$count quadrato 2×2 è tutto di un colore.',
    );
    return '$_temp0';
  }

  @override
  String get g62LightSplit => 'La regione chiara è divisa in più pezzi.';

  @override
  String get g62DarkSplit => 'La regione scura è divisa in più pezzi.';

  @override
  String get g62BothSplit => 'Entrambe le regioni sono divise in più pezzi.';

  @override
  String g62CellsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mancano $count caselle da colorare.',
      one: 'Manca $count casella da colorare.',
    );
    return '$_temp0';
  }

  @override
  String get commonClearColours => 'Cancella i miei colori';

  @override
  String get g62Light => 'chiara';

  @override
  String get g62Dark => 'scura';

  @override
  String get g62InBlock => 'in un quadrato 2×2 di un solo colore';

  @override
  String get g63Objective =>
      'Un set completo di tessere del domino è scoperto, ma mancano le linee tra loro. Accoppia caselle vicine per trovare ogni tessera.';

  @override
  String get g63Rule1 =>
      'Ogni tessera copre due caselle che condividono un lato.';

  @override
  String get g63Rule2 =>
      'Ogni tessera del set compare una sola volta, quindi due coppie non possono essere uguali.';

  @override
  String get g63Rule3 => 'Ogni casella appartiene a una sola tessera.';

  @override
  String get g63Rule4 =>
      'Tocca una casella e poi una vicina per accoppiarle; tocca due volte una casella accoppiata per separarla.';

  @override
  String get g63Tip1 =>
      'Inizia da una coppia di numeri che compare una sola volta in tutta la griglia: quella tessera ha un solo posto possibile.';

  @override
  String get g63Tip2 =>
      'L\'elenco sotto mostra le tessere che mancano. Vale la pena guardare un numero che compare in pochi posti.';

  @override
  String get g63Tip3 =>
      'Una casella d\'angolo ha solo due vicine, quindi spesso si risolve presto.';

  @override
  String get g63AllFound => 'Tutte le tessere sono state trovate.';

  @override
  String g63UsedTwice(Object dominoes) {
    return 'Hai usato $dominoes più di una volta.';
  }

  @override
  String get g63TapNeighbour => 'Ora tocca una casella vicina.';

  @override
  String g63StillToFind(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mancano $count tessere da trovare.',
      one: 'Manca $count tessera da trovare.',
    );
    return '$_temp0';
  }

  @override
  String get g63ClearPairings => 'Cancella le mie coppie';

  @override
  String g63Set(Object range) {
    return 'Il set $range';
  }

  @override
  String get g63RevealDomino => 'Rivela una tessera';

  @override
  String g63Domino(Object low, Object high) {
    return 'Tessera $low $high';
  }

  @override
  String get g63ToFind => 'da trovare';

  @override
  String get g63Found => 'trovata';

  @override
  String get g63Paired => 'accoppiata';

  @override
  String get g63Unpaired => 'non accoppiata';

  @override
  String get g63Duplicate => 'tessera ripetuta';

  @override
  String get g64Objective =>
      'Disegna un unico anello chiuso che passi per i cerchi. Corre tra caselle vicine, non si incrocia mai e non deve per forza visitare ogni casella.';

  @override
  String get g64Rule1 =>
      'Cerchio bianco: l\'anello lo attraversa dritto e deve girare in almeno una delle caselle ai lati.';

  @override
  String get g64Rule2 =>
      'Cerchio nero: l\'anello gira sul cerchio e deve andare dritto in entrambe le caselle ai lati.';

  @override
  String get g64Rule3 =>
      'Tocca tra due caselle vicine per disegnare o cancellare quel tratto.';

  @override
  String get g64Rule4 => 'Ogni cerchio deve trovarsi sull\'anello.';

  @override
  String get g64Tip1 =>
      'Un cerchio nero sul bordo può girare in un solo modo, quindi inizia da lì.';

  @override
  String get g64Tip2 =>
      'Due cerchi bianchi affiancati vanno entrambi dritti, quindi l\'anello li percorre dritto e deve girare subito dopo.';

  @override
  String get g64Tip3 =>
      'Un cerchio nero ha bisogno di due caselle libere per lato, quindi non può mai stare vicino al bordo nella direzione in cui corre.';

  @override
  String get g64AllDone => 'Un solo anello, e tutti i cerchi sono rispettati.';

  @override
  String get g64TapBetween => 'Tocca tra due caselle per disegnare un tratto.';

  @override
  String g64Branches(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count caselle hanno più di due tratti.',
      one: '$count casella ha più di due tratti.',
    );
    return '$_temp0';
  }

  @override
  String g64LooseEnds(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count estremità libere: l\'anello deve chiudersi.',
      one: '$count estremità libera: l\'anello deve chiudersi.',
    );
    return '$_temp0';
  }

  @override
  String g64CirclesBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cerchi non sono rispettati.',
      one: '$count cerchio non è rispettato.',
    );
    return '$_temp0';
  }

  @override
  String g64SegmentsDrawn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tratti disegnati.',
      one: '$count tratto disegnato.',
    );
    return '$_temp0';
  }

  @override
  String get g64EraseLoop => 'Cancella il mio anello';

  @override
  String get g64Circles => 'Cerchi';

  @override
  String get g64RevealSegment => 'Rivela un tratto';

  @override
  String g64Segment(Object row1, Object col1, Object row2, Object col2) {
    return 'Tratto tra riga $row1 colonna $col1 e riga $row2 colonna $col2';
  }

  @override
  String get g64Drawn => 'disegnato';

  @override
  String get g65Objective =>
      'Ombreggia alcune caselle in modo che ogni angolo numerato tocchi esattamente quel numero di caselle ombreggiate e tutte le altre restino unite.';

  @override
  String get g65Rule1 =>
      'Un numero sta su un angolo, non in una casella, e conta le caselle attorno a quell\'angolo: quattro all\'interno, due sul bordo, una in un angolo della griglia.';

  @override
  String get g65Rule2 =>
      'Le caselle non ombreggiate formano il ruscello, che deve essere tutto unito: caselle unite lato a lato, mai solo in un angolo.';

  @override
  String get g65Rule3 =>
      'Tocca una casella per alternarla: vuota, ombreggiata, libera, vuota.';

  @override
  String get g65Rule4 =>
      'Segnare una casella come libera è un promemoria per te, e il ruscello viene giudicato su di esse.';

  @override
  String get g65Tip1 =>
      'Uno 0 risolve subito tutte le caselle intorno, e un 4 fa lo stesso.';

  @override
  String get g65Tip2 =>
      'Un angolo della griglia tocca una sola casella, quindi il suo numero è subito la risposta per quella casella.';

  @override
  String get g65Tip3 =>
      'Attenzione alle diagonali ombreggiate: due caselle che si toccano solo in un angolo non uniscono il ruscello, quindi una diagonale lo divide in due.';

  @override
  String get g65AllDone =>
      'Tutti gli angoli corrispondono e il ruscello è intero.';

  @override
  String g65CornersBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count angoli non si possono più soddisfare.',
      one: '$count angolo non si può più soddisfare.',
    );
    return '$_temp0';
  }

  @override
  String get g65Split => 'Il ruscello è diviso in più pezzi.';

  @override
  String get g65AllDecided =>
      'Tutte le caselle sono decise: controlla gli angoli.';

  @override
  String get g65ClearShading => 'Cancella la mia ombreggiatura';

  @override
  String g65Corner(Object row, Object col, Object value) {
    return 'Angolo $row, $col: $value';
  }

  @override
  String get g65CannotSatisfy => 'non soddisfacibile';

  @override
  String get g65Clear => 'libera';

  @override
  String get g65BesideBroken => 'accanto a un angolo non soddisfacibile';

  @override
  String get commonTurn => 'Ruota';

  @override
  String get commonFlip => 'Capovolgi';

  @override
  String get commonPickPieceFirst => 'Scegli prima un pezzo.';

  @override
  String get commonPieceNoFit => 'Quel pezzo non entra lì.';

  @override
  String commonPiece(Object name) {
    return 'Pezzo $name';
  }

  @override
  String get commonInTray => 'nel vassoio';

  @override
  String commonOnBoardAt(Object row, Object col) {
    return 'sul tabellone, riga $row colonna $col';
  }

  @override
  String commonTurnNumber(Object turn) {
    return 'rotazione $turn';
  }

  @override
  String commonPiecesPlaced(Object placed, Object total) {
    return '$placed pezzi su $total piazzati.';
  }

  @override
  String get g66Objective =>
      'Ombreggia un rettangolo attorno a ogni numero, grande quanto dice il numero, lasciando l\'acqua non ombreggiata tutta unita.';

  @override
  String get g66Rule1 =>
      'Ogni blocco ombreggiato è un rettangolo con esattamente un numero, e la sua area è uguale a quel numero.';

  @override
  String get g66Rule2 =>
      'Due rettangoli ombreggiati non si toccano mai, nemmeno in un angolo.';

  @override
  String get g66Rule3 =>
      'Tutte le caselle non ombreggiate devono essere unite, lato a lato.';

  @override
  String get g66Rule4 =>
      'Nessun blocco 2×2 può essere del tutto non ombreggiato.';

  @override
  String get g66Rule5 =>
      'Tocca una casella per alternarla: vuota, acqua, ombreggiata, vuota.';

  @override
  String get g66Tip1 =>
      'Un 1 è un rettangolo a sé, quindi ogni casella intorno è acqua.';

  @override
  String get g66Tip2 =>
      'È la regola del 2×2 a fare il lavoro: ogni 2×2 d\'acqua significa che un rettangolo deve arrivarci.';

  @override
  String get g66Tip3 =>
      'Un numero vicino a un bordo ha meno forme possibili: un 6 a una casella dal lato può essere solo 2×3.';

  @override
  String get g66AllDone => 'Tutti i rettangoli vanno bene e l\'acqua è intera.';

  @override
  String g66WaterBlocks(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count blocchi 2×2 sono tutti acqua.',
      one: '$count blocco 2×2 è tutto acqua.',
    );
    return '$_temp0';
  }

  @override
  String get g66NotRectangle => 'Un blocco ombreggiato non è un rettangolo.';

  @override
  String get g66WrongNumber =>
      'Un blocco ombreggiato non corrisponde al suo numero.';

  @override
  String get g66CornerTouch =>
      'Due blocchi ombreggiati si toccano in un angolo.';

  @override
  String get g66WaterSplit => 'L\'acqua è divisa in più pezzi.';

  @override
  String get g66AllDecided =>
      'Tutte le caselle sono decise: controlla i rettangoli.';

  @override
  String commonCellsLeftToDecide(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mancano $count caselle da decidere.',
      one: 'Manca $count casella da decidere.',
    );
    return '$_temp0';
  }

  @override
  String get g66Water => 'acqua';

  @override
  String get g67Objective =>
      'Metti triangoli neri nelle caselle bianche in modo che ogni area bianca rimasta sia un rettangolo, dritto o inclinato di 45°.';

  @override
  String get g67Rule1 =>
      'Un triangolo riempie metà casella, tagliata da angolo ad angolo. Al massimo uno per casella.';

  @override
  String get g67Rule2 =>
      'Un numero su un muro nero conta i triangoli nelle caselle subito accanto.';

  @override
  String get g67Rule3 =>
      'Tocca vicino a un angolo di una casella per mettervi un triangolo; tocca di nuovo lo stesso angolo per toglierlo.';

  @override
  String get g67Rule4 =>
      'Tocca il centro di una casella per metterci un punto, un promemoria che lì non va un triangolo.';

  @override
  String get g67Tip1 =>
      'Uno 0 significa che ogni casella accanto resta tutta bianca.';

  @override
  String get g67Tip2 =>
      'I rettangoli inclinati sono bordati di triangoli tutto intorno: quattro formano il rombo più piccolo.';

  @override
  String get g67Tip3 =>
      'Un angolo bianco non può mai essere appuntito: se un\'area finisce a cuneo di 45°, qualcosa non va lì vicino.';

  @override
  String get g67AllDone => 'Ogni area bianca è un rettangolo.';

  @override
  String g67NumbersBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count numeri non si possono più rispettare.',
      one: '$count numero non si può più rispettare.',
    );
    return '$_temp0';
  }

  @override
  String get g67NotRectangle =>
      'Un\'area bianca non può più essere un rettangolo.';

  @override
  String get g67TapCorner =>
      'Tocca un angolo di una casella per mettere un triangolo.';

  @override
  String g67TrianglesPlaced(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count triangoli piazzati.',
      one: '$count triangolo piazzato.',
    );
    return '$_temp0';
  }

  @override
  String get g67ClearTriangles => 'Cancella i miei triangoli';

  @override
  String get g67Triangles => 'Triangoli';

  @override
  String g67WallNumbered(Object number) {
    return 'muro con il numero $number';
  }

  @override
  String get g67CannotMeet => 'non rispettabile';

  @override
  String get commonSatisfied => 'rispettato';

  @override
  String get g67TriNE => 'triangolo nell\'angolo nord-est';

  @override
  String get g67TriSE => 'triangolo nell\'angolo sud-est';

  @override
  String get g67TriSW => 'triangolo nell\'angolo sud-ovest';

  @override
  String get g67TriNW => 'triangolo nell\'angolo nord-ovest';

  @override
  String get g67Dotted => 'con punto';

  @override
  String get g67BreaksRectangle => 'rompe un rettangolo';

  @override
  String get g68Objective =>
      'Incastra i pezzi sul tabellone e completa linee il più a lungo possibile.';

  @override
  String get g68Rule1 =>
      'Trascina un pezzo dal vassoio al tabellone. Oppure tocca un pezzo e poi dove deve andare il suo centro.';

  @override
  String get g68Rule2 =>
      'Una riga o colonna con tutte le caselle piene si svuota subito.';

  @override
  String get g68Rule3 =>
      'I pezzi non si possono ruotare. Arrivano tre nuovi pezzi quando hai piazzato tutti e tre.';

  @override
  String get g68Rule4 =>
      'La partita finisce quando nessuno dei pezzi rimasti entra.';

  @override
  String get g68Rule5 =>
      'Ogni casella piazzata vale 1. Le linee valgono 10, e più linee insieme valgono di più: 30 per due, 60 per tre.';

  @override
  String get g68Tip1 =>
      'Tieni spazio per il grande quadrato 3×3 e la barra da cinque: sono quelli che occupano più posto.';

  @override
  String get g68Tip2 =>
      'Svuotare insieme una riga e una colonna conta come due linee.';

  @override
  String get g68NoRoom => 'Non c\'è più posto per nessun pezzo.';

  @override
  String get g68TapMiddle => 'Tocca dove va il centro del pezzo.';

  @override
  String get g68DragHint =>
      'Trascina un pezzo sul tabellone, oppure toccalo e poi una casella.';

  @override
  String get g68Lines => 'Linee';

  @override
  String get g68NoRoomBanner => 'Niente più spazio';

  @override
  String g68FinalScore(num count, Object score) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Punteggio finale: $score · $count linee',
      one: 'Punteggio finale: $score · $count linea',
    );
    return '$_temp0';
  }

  @override
  String get g68Filled => 'piena';

  @override
  String g68PieceOf(Object number) {
    return 'Pezzo $number di 3';
  }

  @override
  String get g68Placed => 'piazzato';

  @override
  String g68Squares(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count caselle',
      one: '$count casella',
    );
    return '$_temp0';
  }

  @override
  String g68Size(Object width, Object height) {
    return '$width di larghezza per $height di altezza';
  }

  @override
  String get g68FitsNowhere => 'non entra da nessuna parte';

  @override
  String get g69Objective =>
      'Riempi esattamente la sagoma scura con tutti e sette i pezzi: due triangoli grandi, uno medio, due piccoli, un quadrato e un parallelogramma.';

  @override
  String get g69Rule1 =>
      'Trascina un pezzo dal vassoio al tabellone, oppure toccalo e poi tocca il tabellone.';

  @override
  String get g69Rule2 =>
      'Trascina un pezzo sul tabellone per spostarlo. Toccalo per selezionarlo.';

  @override
  String get g69Rule3 =>
      'Con i pulsanti sotto il tabellone, ruota il pezzo scelto di un quarto di giro, capovolgilo o rimettilo nel vassoio.';

  @override
  String get g69Rule4 =>
      'I pezzi non possono sovrapporsi né sporgere. Vale qualsiasi disposizione che riempia la forma.';

  @override
  String get g69Tip1 =>
      'Piazza prima i due triangoli grandi: decidono gran parte della forma.';

  @override
  String get g69Tip2 => 'Solo il parallelogramma cambia quando lo capovolgi.';

  @override
  String get g69Tip3 =>
      'La figura è disegnata ruotata di 45° rispetto all\'immagine solita, quindi il quadrato classico poggia su un angolo.';

  @override
  String get g69Filled => 'La sagoma è piena.';

  @override
  String get g69Overlap => 'Due pezzi si sovrappongono.';

  @override
  String get g69Spill => 'Un pezzo sporge dalla forma.';

  @override
  String get g69DragHint => 'Trascina un pezzo sulla sagoma.';

  @override
  String get g69BackToTray => 'Torna nel vassoio';

  @override
  String g69Board(Object name, Object covered) {
    return 'Tabellone, sagoma $name, $covered parti coperte su 32';
  }

  @override
  String get g69PieceLarge => 'triangolo grande';

  @override
  String get g69PieceMedium => 'triangolo medio';

  @override
  String get g69PieceSmall => 'triangolo piccolo';

  @override
  String get g69PieceSquare => 'quadrato';

  @override
  String get g69PieceParallelogram => 'parallelogramma';

  @override
  String get g69Square => 'Quadrato';

  @override
  String get g69Rectangle => 'Rettangolo';

  @override
  String get g69Triangle => 'Triangolo';

  @override
  String get g69Parallelogram => 'Parallelogramma';

  @override
  String get g69Trapezoid => 'Trapezio';

  @override
  String get g69House => 'Casa';

  @override
  String get g69Arrow => 'Freccia';

  @override
  String get g69Hexagon => 'Esagono';

  @override
  String get g69Sailboat => 'Barca a vela';

  @override
  String get g69Tent => 'Tenda';

  @override
  String get g69Steps => 'Scalini';

  @override
  String get g69Bridge => 'Ponte';

  @override
  String get g69LetterT => 'Lettera T';

  @override
  String get g69Boot => 'Stivale';

  @override
  String get g69Rocket => 'Razzo';

  @override
  String get g69Hourglass => 'Clessidra';

  @override
  String get g69Lamp => 'Lampada';

  @override
  String get g69Chevron => 'Gallone';

  @override
  String get g69Signpost => 'Cartello';

  @override
  String get g69Turtle => 'Tartaruga';

  @override
  String get g70Objective =>
      'Incastra tutti e dodici i pentamini nel rettangolo, senza vuoti né sovrapposizioni.';

  @override
  String get g70Rule1 =>
      'Scegli un pezzo dal vassoio. Ruotalo o capovolgilo con i pulsanti, poi trascinalo sul tabellone o tocca dove deve andare il suo centro.';

  @override
  String get g70Rule2 => 'Tocca un pezzo sul tabellone per riprenderlo.';

  @override
  String get g70Rule3 =>
      'Ogni tabellone ha esattamente 60 caselle: dodici pezzi da cinque.';

  @override
  String get g70Rule4 =>
      'Il cronometro parte con il primo pezzo. Il tuo tempo migliore viene salvato per ogni tabellone.';

  @override
  String get g70Tip1 =>
      'Riempi prima angoli e bordi; la X e la U lì si incastrano male.';

  @override
  String get g70Tip2 =>
      'Un vuoto chiuso che non è multiplo di cinque caselle non si può mai riempire: l\'aiuto ti dirà quando i tuoi pezzi non possono essere completati.';

  @override
  String get g70Tip3 => 'Il 3×20 ha solo due soluzioni. Il 6×10 ne ha 2339.';

  @override
  String get g70NoAnswer =>
      'Questi pezzi non possono restare tutti: nessuna soluzione li mantiene.';

  @override
  String get commonHintTimeout => 'Nessun aiuto trovato in tempo. Riprova.';

  @override
  String get g70AllFit => 'Tutti e dodici i pezzi entrano.';

  @override
  String get g70TurnHint =>
      'Ruotalo o capovolgilo, poi trascinalo o tocca dove va.';

  @override
  String commonLevelNumber(Object number) {
    return 'Livello $number';
  }

  @override
  String get commonLevelPrevious => 'Livello precedente';

  @override
  String get commonLevelNext => 'Livello successivo';

  @override
  String get commonRestartDeal => 'Ricomincia questa partita';

  @override
  String get commonPar => 'Par';

  @override
  String commonParIs(Object par) {
    return 'Il par è $par.';
  }

  @override
  String commonPerfectPar(Object par) {
    return 'Una soluzione perfetta: il par è $par.';
  }

  @override
  String get commonColorTeal => 'Verde acqua';

  @override
  String get commonColorIndigo => 'Indaco';

  @override
  String get commonColorBrown => 'Marrone';

  @override
  String get commonColorSilver => 'Argento';

  @override
  String get g71Objective =>
      'Versa finché ogni provetta contiene un solo colore.';

  @override
  String get g71Rule1 =>
      'Tocca una provetta, poi dove versare. Il colore in cima viene versato, quanto ne entra.';

  @override
  String get g71Rule2 =>
      'Puoi versare sullo stesso colore o in una provetta vuota.';

  @override
  String get g71Rule3 =>
      'Annulla toglie una mossa. Ogni partita si può risolvere.';

  @override
  String get g71Tip1 =>
      'Tieni una provetta vuota di scorta il più a lungo possibile.';

  @override
  String get g71Tip2 =>
      'Se sei bloccato, l\'aiuto ti dice se la posizione si può ancora risolvere.';

  @override
  String get g71BallNoFit => 'Quella pallina non può andare lì.';

  @override
  String get g71PourNoFit => 'Non si può versare lì.';

  @override
  String get g71DeadEnd =>
      'Questa posizione non si può risolvere: annulla qualche mossa.';

  @override
  String get g71AllSorted => 'Tutte le provette sono ordinate.';

  @override
  String get g71NoMoves => 'Nessuna mossa rimasta: annulla o ricomincia.';

  @override
  String get g71TapBallTarget => 'Ora tocca dove va la pallina in cima.';

  @override
  String get g71TapPourTarget => 'Ora tocca dove versare.';

  @override
  String get g71TapTube =>
      'Tocca una provetta, poi quella in cui spostare il colore in cima.';

  @override
  String g71SortedIn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ordinato in $count mosse',
      one: 'Ordinato in $count mossa',
    );
    return '$_temp0';
  }

  @override
  String g71Tube(Object number, Object count) {
    return 'Provetta $number di $count';
  }

  @override
  String g71BottomToTop(Object colours) {
    return 'dal basso in alto: $colours';
  }

  @override
  String get g71Complete => 'completa';

  @override
  String get g72Objective =>
      'Versa finché ogni provetta contiene un solo colore, livello dopo livello.';

  @override
  String get g72Rule3 =>
      'Ogni livello è un puzzle fisso: sei colori all\'inizio, dodici alla fine. Ognuno si può risolvere.';

  @override
  String get g72Tip1 =>
      'Riempi presto una provetta con un solo colore: libera spazio per il resto.';

  @override
  String get g72Tip2 =>
      'Usa l\'aiuto per controllare se una posizione si può ancora risolvere.';

  @override
  String get g73Objective =>
      'Sposta le palline finché ogni provetta contiene un solo colore.';

  @override
  String get g73Rule1 =>
      'Tocca una provetta, poi dove va la sua pallina in cima. Si muove una pallina alla volta.';

  @override
  String get g73Rule2 =>
      'Una pallina può andare su una dello stesso colore o in una provetta vuota.';

  @override
  String get g73Tip1 =>
      'Muovere una pallina alla volta richiede più mosse che versare: pianifica l\'ordine prima di riempire una provetta libera.';

  @override
  String get g74Objective =>
      'Salta i pioli finché ne resta uno, nel foro centrale.';

  @override
  String get g74Rule1 =>
      'Tocca un piolo, poi un foro vuoto a due passi, in alto, in basso, a sinistra o a destra. Il piolo scavalcato viene tolto.';

  @override
  String get g74Rule2 =>
      'La partita finisce quando non restano salti. Un piolo al centro è un finale perfetto; meno pioli restano, meglio è.';

  @override
  String get g74Rule3 => 'Annulla toglie un salto.';

  @override
  String get g74Tip1 => 'Svuota i bracci della croce prima del centro.';

  @override
  String get g74Tip2 =>
      'I pioli rimasti isolati in un angolo di un braccio non si possono più raggiungere.';

  @override
  String get g74NoJump => 'Quel piolo non può saltare.';

  @override
  String get g74BadJump =>
      'Un piolo salta un vicino e finisce in un foro vuoto.';

  @override
  String get g74DeadEnd =>
      'Questa posizione non si può completare: annulla qualche salto.';

  @override
  String get g74HintTimeout =>
      'Nessun aiuto trovato in tempo da qui. Annulla e riprova.';

  @override
  String get g74Solved => 'Resta un piolo, sul foro d\'arrivo.';

  @override
  String get g74NotOnFinish => 'Resta un piolo, ma non sul foro d\'arrivo.';

  @override
  String g74Stuck(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nessun salto rimasto. Restano $count pioli.',
      one: 'Nessun salto rimasto. Resta $count piolo.',
    );
    return '$_temp0';
  }

  @override
  String get g74TapHole => 'Tocca un foro evidenziato per saltarci.';

  @override
  String get g74TapPeg => 'Tocca un piolo, poi il foro in cui salta.';

  @override
  String get g74Pegs => 'Pioli';

  @override
  String get g74Jumps => 'Salti';

  @override
  String g74LeftCount(Object count) {
    return '$count rimasti';
  }

  @override
  String get g74SolvedBang => 'Risolto!';

  @override
  String g74PegsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Restano $count pioli',
      one: 'Resta $count piolo',
    );
    return '$_temp0';
  }

  @override
  String get g74LastPegFinish => 'L\'ultimo piolo è sul foro d\'arrivo.';

  @override
  String get g74UndoTryAnother => 'Annulla per provare un\'altra strada.';

  @override
  String get g74NextPattern => 'Schema successivo';

  @override
  String get g74PatternPrevious => 'Schema precedente';

  @override
  String get g74PatternNext => 'Schema successivo';

  @override
  String get g74Peg => 'piolo';

  @override
  String get g74FinishHole => 'foro d\'arrivo';

  @override
  String get g74CanLand => 'si può atterrare qui';

  @override
  String get g75Objective =>
      'Riduci ogni schema a un solo piolo, al centro del rombo.';

  @override
  String get g75Rule2 =>
      'Ogni livello parte da uno schema diverso. Il foro cerchiato al centro è dove deve stare l\'ultimo piolo.';

  @override
  String get g75Rule3 =>
      'Annulla toglie un salto. Ogni schema si può risolvere.';

  @override
  String get g75Tip1 =>
      'Lavora dall\'esterno verso l\'interno: i pioli lontani dal centro hanno più bisogno di aiuto per tornare.';

  @override
  String get g75Tip2 =>
      'L\'aiuto ti dice anche quando una posizione non si può più completare.';

  @override
  String get g75Cross => 'Croce';

  @override
  String get g75LowCross => 'Croce bassa';

  @override
  String get g75LongCross => 'Croce lunga';

  @override
  String get g75Plus => 'Più';

  @override
  String get g75Tee => 'Ti';

  @override
  String get g75Arrow => 'Freccia';

  @override
  String get g75Fountain => 'Fontana';

  @override
  String get g75Ring => 'Anello';

  @override
  String get g75Pyramid => 'Piramide';

  @override
  String get g75Hourglass => 'Clessidra';

  @override
  String get g75Window => 'Finestra';

  @override
  String get g75Diamond => 'Rombo';

  @override
  String get g75Square => 'Quadrato';

  @override
  String get g76Objective =>
      'Sposta le altre auto in modo che quella rossa possa uscire dall\'uscita a destra.';

  @override
  String get g76Rule1 =>
      'Le auto si muovono solo avanti e indietro, lungo la propria corsia.';

  @override
  String get g76Rule2 =>
      'Trascina un\'auto per spostarla, oppure toccala e poi una casella della sua corsia.';

  @override
  String get g76Rule3 =>
      'Una mossa è uno spostamento, di qualunque lunghezza. Il par è il minimo di mosse del livello.';

  @override
  String get g76Tip1 =>
      'Ragiona al contrario: cosa deve muoversi prima dell\'auto che blocca quella rossa?';

  @override
  String get g76Tip2 =>
      'L\'aiuto dà sempre la prima mossa di una soluzione più breve.';

  @override
  String get g76CarBlocked =>
      'Quell\'auto è bloccata davanti. Falla retrocedere o libera la strada.';

  @override
  String get g76BlockNoSlide => 'Quel blocco non può scivolare lì.';

  @override
  String get g76WayOut => 'L\'uscita è libera!';

  @override
  String get g76LotEmpty => 'Il parcheggio è vuoto!';

  @override
  String get g76DragCar =>
      'Trascina un\'auto lungo la sua corsia, oppure toccala e poi una casella.';

  @override
  String get g76DragBlock =>
      'Trascina un blocco lungo la sua corsia, oppure toccalo e poi una casella.';

  @override
  String get g76TapLane =>
      'Tocca una casella della sua corsia per farlo scivolare lì.';

  @override
  String g76TapCar(Object count) {
    return 'Tocca un\'auto per farla avanzare, oppure trascinala. Ne restano $count.';
  }

  @override
  String get g76FacingRight => 'rivolta a destra';

  @override
  String get g76FacingLeft => 'rivolta a sinistra';

  @override
  String get g76FacingDown => 'rivolta in basso';

  @override
  String get g76FacingUp => 'rivolta in alto';

  @override
  String get g76LyingAcross => 'in orizzontale';

  @override
  String get g76StandingUp => 'in verticale';

  @override
  String g76Target(Object letter) {
    return 'Obiettivo $letter';
  }

  @override
  String g76Vehicle(Object letter) {
    return 'Veicolo $letter';
  }

  @override
  String g76FromTo(Object row1, Object col1, Object row2, Object col2) {
    return 'dalla riga $row1 colonna $col1 alla riga $row2 colonna $col2';
  }

  @override
  String get g77Objective =>
      'Fai scorrere i blocchi di legno finché quello rosso può uscire dall\'apertura a destra.';

  @override
  String get g77Rule1 =>
      'I blocchi orizzontali scorrono a destra e sinistra; quelli verticali in alto e in basso.';

  @override
  String get g77Rule2 =>
      'Trascina un blocco per spostarlo, oppure toccalo e poi una casella della sua corsia.';

  @override
  String get g77Rule3 =>
      'Una mossa è uno spostamento, di qualunque lunghezza. Il par è il minimo di mosse di un livello.';

  @override
  String get g77Tip1 =>
      'Trova il blocco che ostacola quello rosso, poi chiediti cosa ostacola quello.';

  @override
  String get g77Tip2 => 'Trenta livelli, da due a venticinque mosse.';

  @override
  String get g78Objective => 'Fai uscire tutte le auto dal parcheggio.';

  @override
  String get g78Rule1 =>
      'Un\'auto esce in avanti, dove puntano i fari, quando nulla la ostacola fino al bordo.';

  @override
  String get g78Rule2 =>
      'Tocca un\'auto per farla avanzare il più possibile, fuori se la strada è libera. Trascinala per farla retrocedere o spostarla lungo la corsia.';

  @override
  String get g78Rule3 =>
      'Una mossa è un\'avanzata o uno spostamento. Il par è il minimo di mosse di un livello.';

  @override
  String get g78Tip1 =>
      'Un\'auto bloccata davanti potrebbe dover retrocedere per far passare un\'auto che incrocia.';

  @override
  String get g78Tip2 =>
      'Le auto rivolte a una corsia vuota possono sempre partire per prime.';

  @override
  String get g79Objective =>
      'Posiziona e ruota i pezzi in modo che ogni coppia di bordi a contatto combaci, con i bordi lisci tutto intorno all\'esterno.';

  @override
  String get g79Rule1 =>
      'Tocca un pezzo per ruotarlo di un quarto in senso orario.';

  @override
  String get g79Rule2 =>
      'Trascina un pezzo su un altro per scambiarli, oppure tieni premuto un pezzo e tocca dove deve andare.';

  @override
  String get g79Rule3 =>
      'I bordi combaciano se hanno lo stesso colore e simbolo.';

  @override
  String get g79Tip1 =>
      'I pezzi con due bordi lisci sono angoli; con uno, lati.';

  @override
  String get g79Tip2 =>
      'Costruisci prima il bordo, poi procedi verso l\'interno.';

  @override
  String get g79RedCircle => 'cerchio rosso';

  @override
  String get g79BlueTriangle => 'triangolo blu';

  @override
  String get g79YellowSquare => 'quadrato giallo';

  @override
  String get g79GreenDiamond => 'rombo verde';

  @override
  String get g79Flat => 'liscio';

  @override
  String get g79AllMatch => 'Tutti i bordi combaciano.';

  @override
  String get g79TapWhere => 'Tocca dove deve andare questo pezzo.';

  @override
  String g79EdgesWrong(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bordi non combaciano.',
      one: '$count bordo non combacia.',
    );
    return '$_temp0';
  }

  @override
  String g79RoughBorder(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bordi sagomati sono sul contorno.',
      one: '$count bordo sagomato è sul contorno.',
    );
    return '$_temp0';
  }

  @override
  String get g79TapTurn => 'Tocca per ruotare, trascina per scambiare.';

  @override
  String get g79HideMismatches => 'Nascondi gli errori';

  @override
  String get g79ShowMismatches => 'Mostra gli errori';

  @override
  String get g79PlacePiece => 'Piazza un pezzo';

  @override
  String g79PieceEdges(Object north, Object east, Object south, Object west) {
    return 'pezzo con nord $north, est $east, sud $south, ovest $west';
  }

  @override
  String get g79PickedUp => 'preso';

  @override
  String get g80Objective =>
      'Posiziona gli specchi in modo che il laser attraversi ogni bersaglio.';

  @override
  String get g80Rule1 =>
      'Tocca una casella vuota per mettere uno specchio; di nuovo per ruotarlo, una terza volta per toglierlo.';

  @override
  String get g80Rule2 =>
      'Ogni livello dà esattamente gli specchi che servono, non di più.';

  @override
  String get g80Rule3 =>
      'I muri fermano il raggio. Gli specchi grigi sono fissi. I bersagli lo lasciano passare.';

  @override
  String get g80Tip1 => 'Segui il raggio all\'indietro dall\'ultimo bersaglio.';

  @override
  String get g80Tip2 =>
      'Uno specchio fisso può farti risparmiare uno dei tuoi.';

  @override
  String get g80NoMirrors =>
      'Niente più specchi: sposta uno di quelli piazzati.';

  @override
  String get g80AllLit => 'Tutti i bersagli sono illuminati.';

  @override
  String g80TargetsLit(num all, Object lit) {
    String _temp0 = intl.Intl.pluralLogic(
      all,
      locale: localeName,
      other: '$lit bersagli illuminati su $all.',
      one: '$lit bersaglio illuminato su $all.',
    );
    return '$_temp0';
  }

  @override
  String get g80Mirrors => 'Specchi';

  @override
  String get g80Lit => 'Illuminati';

  @override
  String get g80Target => 'bersaglio';

  @override
  String get g80TargetLit => 'illuminato';

  @override
  String get g80YourMirror => 'il tuo specchio';

  @override
  String get g80FixedMirror => 'specchio fisso';

  @override
  String get commonRestartPuzzle => 'Ricomincia questo puzzle';

  @override
  String commonRowNumber(Object number) {
    return 'Riga $number';
  }

  @override
  String get commonColorAmber => 'Ambra';

  @override
  String get g81Objective =>
      'Trova gli specchi nascosti nella scatola usando meno laser possibile.';

  @override
  String get g81Rule1 =>
      'Tocca una porta sul bordo per sparare un laser. Il punto d\'ingresso e quello d\'uscita sono segnati con lo stesso numero.';

  @override
  String get g81Rule2 =>
      'Tocca una casella per segnare uno specchio: / poi \\ poi niente.';

  @override
  String get g81Rule3 =>
      'Premi Verifica quando pensi di averli trovati. Hai ragione se ogni laser uscirebbe dalla tua scatola proprio come da quella vera. Una verifica sbagliata costa 5.';

  @override
  String get g81Tip1 =>
      'Un laser che esce di fronte a dove è entrato non ha incontrato specchi.';

  @override
  String get g81Tip2 =>
      'Il punteggio è laser sparati più verifiche sbagliate: più basso è, meglio è.';

  @override
  String get g81Top => 'alto';

  @override
  String get g81Right => 'destra';

  @override
  String get g81Bottom => 'basso';

  @override
  String get g81Left => 'sinistra';

  @override
  String get g81AlreadyFired =>
      'Già sparato: quel laser ti ha detto tutto quello che può.';

  @override
  String g81NotYet(num count, Object cost) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Non ancora: $count laser uscirebbero in modo diverso. Costa $cost.',
      one: 'Non ancora: $count laser uscirebbe in modo diverso. Costa $cost.',
    );
    return '$_temp0';
  }

  @override
  String get g81FoundThem => 'Li hai trovati.';

  @override
  String get g81TapPort => 'Tocca una porta sul bordo per sparare un laser.';

  @override
  String g81MirrorsMarked(Object marked, Object total) {
    return '$marked specchi segnati su $total.';
  }

  @override
  String get g81RestartBox => 'Ricomincia questa scatola';

  @override
  String get g81Lasers => 'Laser';

  @override
  String g81FoundScore(Object score) {
    return 'Trovati con un punteggio di $score';
  }

  @override
  String g81LasersCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count laser',
      one: '$count laser',
    );
    return '$_temp0';
  }

  @override
  String g81WrongChecks(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count verifiche sbagliate',
      one: '$count verifica sbagliata',
    );
    return '$_temp0';
  }

  @override
  String get g81NewBox => 'Nuova scatola';

  @override
  String get commonCheck => 'Verifica';

  @override
  String get g81ShowMirror => 'Mostra uno specchio';

  @override
  String g81Port(Object side, Object number) {
    return 'Porta $side $number';
  }

  @override
  String get g81Fire => 'spara';

  @override
  String g81Shot(Object label) {
    return 'colpo $label';
  }

  @override
  String get g81Mirror => 'specchio';

  @override
  String get g81Marked => 'segnato';

  @override
  String get g82Objective =>
      'Cancella numeri in modo che quelli rimasti in ogni riga e colonna diano l\'indizio accanto, senza cifre ripetute in una riga o colonna.';

  @override
  String get g82Rule1 =>
      'Tocca un numero per cancellarlo; di nuovo per ripristinarlo.';

  @override
  String get g82Rule2 =>
      'Tieni premuto un numero per cerchiarlo come uno che resta di sicuro.';

  @override
  String get g82Rule3 =>
      'L\'indizio a destra è l\'obiettivo della riga; quello sotto, della colonna. Ogni puzzle ha una sola soluzione.';

  @override
  String get g82Tip1 =>
      'Due cifre uguali in una riga: almeno una deve sparire.';

  @override
  String get g82Tip2 =>
      'Una riga i cui numeri danno già l\'indizio li tiene tutti.';

  @override
  String get g82AllMet => 'Tutte le somme sono rispettate, senza ripetizioni.';

  @override
  String g82Repeats(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count numeri si ripetono in una riga o colonna finita.',
      one: '$count numero si ripete in una riga o colonna finita.',
    );
    return '$_temp0';
  }

  @override
  String g82SumsMet(Object met, Object total) {
    return '$met somme rispettate su $total.';
  }

  @override
  String get g82HideRepeats => 'Nascondi le ripetizioni';

  @override
  String get g82ShowRepeats => 'Mostra le ripetizioni';

  @override
  String g82Clue(Object what, Object target, Object sum) {
    return '$what, obiettivo $target, ora $sum';
  }

  @override
  String get g82CrossedOut => 'cancellato';

  @override
  String get g82Circled => 'cerchiato';

  @override
  String get g82RepeatsLine => 'si ripete in una linea finita';

  @override
  String get g83Objective =>
      'Riempi la griglia in modo che ogni riga, colonna e regione delimitata contenga ogni cifra una volta.';

  @override
  String get g83Rule1 =>
      'Le regioni sono irregolari: ognuna è contornata in grassetto e ha tante caselle quanto è larga la griglia.';

  @override
  String get g83Rule2 =>
      'Tocca una casella, poi una cifra. Le cifre che violano una regola diventano rosse.';

  @override
  String get g83Rule3 => 'Ogni puzzle ha una sola soluzione.';

  @override
  String get g83Tip1 =>
      'Le regioni che sporgono in una riga o colonna possono fissare una cifra nella parte fuori da esse.';

  @override
  String get g83ClearDigits => 'Cancella le mie cifre';

  @override
  String get g83Empty => 'Vuote';

  @override
  String get g83Dealing => 'Preparazione del puzzle…';

  @override
  String g83InCage(Object count, Object sum) {
    return 'in una gabbia di $count che somma $sum';
  }

  @override
  String g83ArrowCircle(Object count) {
    return 'cerchio di una freccia di $count';
  }

  @override
  String get g83OnArrow => 'su una freccia';

  @override
  String get g84Objective =>
      'Riempi la griglia in modo che ogni riga, colonna e riquadro contenga ogni cifra una volta, e le cifre lungo ogni freccia diano la cifra nel suo cerchio.';

  @override
  String get g84Rule1 =>
      'Una freccia parte da un cerchio. Le caselle lungo l\'asta danno la cifra del cerchio; possono ripetersi se non sono nella stessa riga, colonna o riquadro.';

  @override
  String get g84Tip1 =>
      'Un cerchio è sempre più grande di qualsiasi cifra sulla sua freccia.';

  @override
  String get g84Tip2 =>
      'Una freccia di due caselle su una griglia 1–9 non può mai avere un cerchio di 1 o 2.';

  @override
  String get g85Objective =>
      'Riempi la griglia in modo che ogni riga, colonna e riquadro contenga ogni cifra una volta, e le cifre in ogni gabbia tratteggiata diano il numerino nel suo angolo.';

  @override
  String get g85Rule1 => 'Nessuna cifra si ripete in una gabbia.';

  @override
  String get g85Rule3 =>
      'Ogni puzzle ha una sola soluzione, spesso senza cifre date.';

  @override
  String get g85Tip1 =>
      'Ogni riga, colonna e riquadro dà lo stesso totale: 21 in un 6×6, 45 in un 9×9.';

  @override
  String get g85Tip2 =>
      'Una gabbia di due caselle con 3 può contenere solo 1 e 2.';

  @override
  String get g86Objective =>
      'Metti N regine su una scacchiera N×N in modo che nessuna coppia condivida riga, colonna o diagonale, poi trova tutti gli altri modi.';

  @override
  String get g86Rule1 =>
      'Tocca una casella per mettere una regina; toccala di nuovo per toglierla.';

  @override
  String get g86Rule2 =>
      'Le regine che si attaccano diventano rosse. Le caselle ombreggiate sono sotto attacco.';

  @override
  String get g86Rule3 =>
      'Ogni dimensione ha un numero fisso di soluzioni: 2 su 4×4, 92 su 8×8. Ogni soluzione trovata viene conservata.';

  @override
  String get g86Tip1 =>
      'Una regina per riga e per colonna: parti dalla riga in alto e scendi.';

  @override
  String get g86Tip2 => 'Una regina in un angolo blocca un\'intera diagonale.';

  @override
  String get g86HintSolved =>
      'Risolto con un suggerimento: non aggiunto alla tua collezione.';

  @override
  String get g86FoundBefore =>
      'Questa l\'hai già trovata. Svuota la scacchiera e provane un\'altra.';

  @override
  String get g86NoAnswer =>
      'Nessuna soluzione tiene queste regine: togline una.';

  @override
  String get g86NoAttack => 'Nessuna regina ne attacca un\'altra.';

  @override
  String g86UnderAttack(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count regine sono sotto attacco.',
      one: '$count regina è sotto attacco.',
    );
    return '$_temp0';
  }

  @override
  String g86LeftToPlace(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Restano $count regine da mettere.',
      one: 'Resta $count regina da mettere.',
    );
    return '$_temp0';
  }

  @override
  String get g86HideAttacked => 'Nascondi le caselle attaccate';

  @override
  String get g86ShowAttacked => 'Mostra le caselle attaccate';

  @override
  String get g86Queens => 'Regine';

  @override
  String get g86NewAnswer => 'Una nuova soluzione!';

  @override
  String g86AllFound(Object total, Object size) {
    return 'Hai trovato tutte le $total del $size×$size.';
  }

  @override
  String g86FoundOf(Object found, Object total, Object size) {
    return '$found su $total trovate per il $size×$size.';
  }

  @override
  String get g86FindAnother => 'Trovane un\'altra';

  @override
  String get g86Clear => 'Svuota';

  @override
  String get g86Queen => 'regina';

  @override
  String get g86UnderAttackState => 'sotto attacco';

  @override
  String get g86Attacked => 'attaccata';

  @override
  String get g87Objective =>
      'Muovi il cavallo in modo che passi su ogni casella esattamente una volta.';

  @override
  String get g87Rule1 =>
      'Tocca una casella per mettere lì il cavallo e iniziare. Sul 5×5 solo le caselle segnate possono iniziare un giro.';

  @override
  String get g87Rule2 =>
      'Poi tocca una casella evidenziata: il cavallo si muove di due caselle in una direzione e una nell\'altra.';

  @override
  String get g87Rule3 =>
      'Annulla ritira una mossa. Un numero mostra quando ogni casella è stata visitata.';

  @override
  String get g87Tip1 =>
      'Visita prima le caselle con poche uscite: angoli e bordi.';

  @override
  String get g87Tip2 =>
      'Andare sempre sulla casella con meno mosse successive trova quasi sempre un giro.';

  @override
  String get g87NoStart =>
      'Da lì non può partire nessun giro: scegli una casella segnata.';

  @override
  String get g87BadMove =>
      'Il cavallo si muove di due caselle in una direzione e una nell\'altra, verso una casella non ancora visitata.';

  @override
  String get g87TapMarked => 'Tocca una casella segnata per iniziare.';

  @override
  String get g87NoTourQuick =>
      'Nessun giro trovato in fretta da qui: prova ad annullare.';

  @override
  String get g87NoTourFinish =>
      'Da qui nessun giro può essere completato: annulla qualche mossa.';

  @override
  String get g87AllVisited => 'Tutte le caselle visitate!';

  @override
  String get g87TapPlace => 'Tocca una casella per mettere il cavallo.';

  @override
  String g87StuckAfter(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Nessuna mossa dopo $count caselle: annulla per provare un\'altra strada.',
      one:
          'Nessuna mossa dopo $count casella: annulla per provare un\'altra strada.',
    );
    return '$_temp0';
  }

  @override
  String g87SquaresLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Restano $count caselle.',
      one: 'Resta $count casella.',
    );
    return '$_temp0';
  }

  @override
  String get g87Visited => 'Visitate';

  @override
  String get g87FullTour => 'Un giro completo!';

  @override
  String g87StuckBanner(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bloccato dopo $count caselle',
      one: 'Bloccato dopo $count casella',
    );
    return '$_temp0';
  }

  @override
  String g87AllSquares(Object count) {
    return 'Tutte le $count caselle, ognuna una volta.';
  }

  @override
  String get g87UndoAnother => 'Annulla per trovare un\'altra strada.';

  @override
  String g87Knight(Object move) {
    return 'cavallo, mossa $move';
  }

  @override
  String g87VisitedOn(Object move) {
    return 'visitata alla mossa $move';
  }

  @override
  String get g87NotVisited => 'non visitata';

  @override
  String get g87CanJump => 'il cavallo può saltare qui';

  @override
  String get g87CanStart => 'un giro può iniziare qui';

  @override
  String get g88Objective =>
      'Colora ogni paese in modo che due paesi confinanti non abbiano lo stesso colore.';

  @override
  String get g88Rule1 =>
      'Scegli un colore in basso, poi tocca un paese per riempirlo. Toccalo di nuovo con lo stesso colore, o usa la gomma, per cancellarlo.';

  @override
  String get g88Rule2 =>
      'I paesi che si toccano solo in un angolo non hanno confine in comune.';

  @override
  String get g88Rule3 =>
      'I paesi con un punto sono già colorati e non cambiano. Lasciano una sola soluzione.';

  @override
  String get g88Rule4 =>
      'Il confine tra due paesi dello stesso colore diventa rosso.';

  @override
  String get g88Tip1 =>
      'Cerca un paese i cui vicini mostrano già tre colori: deve prendere il quarto.';

  @override
  String get g88Tip2 =>
      'Ogni colore ha un suo segno, così i colori si distinguono anche senza vederli.';

  @override
  String g88ColouredIn(Object time) {
    return 'Colorato in $time';
  }

  @override
  String g88Countries(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count paesi',
      one: '$count paese',
    );
    return '$_temp0';
  }

  @override
  String get g88NewMap => 'Nuova mappa';

  @override
  String get g88AllColoured => 'Tutti i paesi colorati!';

  @override
  String g88Clashes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count paesi hanno lo stesso colore di un vicino.',
      one: '$count paese ha lo stesso colore di un vicino.',
    );
    return '$_temp0';
  }

  @override
  String get g88PickColour => 'Scegli un colore, poi tocca un paese.';

  @override
  String g88Paint(Object colour) {
    return 'Dipingi di $colour';
  }

  @override
  String get g88Eraser => 'Gomma';

  @override
  String g88Country(Object number) {
    return 'Paese $number';
  }

  @override
  String get g88Uncoloured => 'non colorato';

  @override
  String g88Borders(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'confina con $count paesi',
      one: 'confina con $count paese',
    );
    return '$_temp0';
  }

  @override
  String get g88Clash => 'stesso colore di un vicino';

  @override
  String get g89Objective =>
      'Ripassa ogni linea esattamente una volta senza staccare la penna.';

  @override
  String get g89Rule1 =>
      'Tocca un punto per appoggiare la penna, poi trascina lungo le linee, oppure tocca un punto cerchiato dopo l\'altro.';

  @override
  String get g89Rule2 =>
      'Una linea si può tracciare una sola volta. Annulla toglie l\'ultima linea.';

  @override
  String get g89Rule3 =>
      'Se le linee rimaste non si possono più tracciare tutte, lo saprai subito.';

  @override
  String get g89Tip1 =>
      'Conta le linee di ogni punto. Se due punti ne hanno un numero dispari, parti da uno: il disegno finisce nell\'altro.';

  @override
  String get g89Tip2 =>
      'Evita di percorrere una linea che è l\'unica via verso linee non ancora tracciate.';

  @override
  String get g89AllDrawn => 'Tutte le linee tracciate!';

  @override
  String get g89TouchDot => 'Tocca un punto per appoggiare la penna.';

  @override
  String get g89Stuck => 'Nessuna linea rimasta da questo punto: annulla.';

  @override
  String get g89CannotFinish =>
      'Le linee rimaste non si possono più tracciare tutte: annulla.';

  @override
  String g89LinesLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Restano $count linee.',
      one: 'Resta $count linea.',
    );
    return '$_temp0';
  }

  @override
  String get g89RestartDrawing => 'Ricomincia questo disegno';

  @override
  String get g89Lines => 'Linee';

  @override
  String g89DrawnIn(Object time) {
    return 'Tracciato in $time';
  }

  @override
  String get g89NewDrawing => 'Nuovo disegno';

  @override
  String g89LinesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count linee',
      one: '$count linea',
    );
    return '$_temp0';
  }

  @override
  String commonDot(Object number) {
    return 'Punto $number';
  }

  @override
  String g89LinesLeftOf(num total, Object left) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$left di $total linee rimaste',
      one: '$left di $total linea rimasta',
    );
    return '$_temp0';
  }

  @override
  String get g89PenHere => 'penna qui';

  @override
  String get g89CanDraw => 'si può tracciare fin qui';

  @override
  String get g90Objective =>
      'Trova tris finché il mazzo non finisce, il più in fretta possibile.';

  @override
  String get g90Rule1 =>
      'Ogni carta ha quattro caratteristiche: quanti segni, il colore, la forma e il riempimento.';

  @override
  String get g90Rule2 =>
      'Tre carte sono un tris quando ogni caratteristica è uguale su tutte e tre, o diversa su tutte e tre.';

  @override
  String get g90Rule3 =>
      'Tocca tre carte. Un tris viene tolto e sostituito; altrimenti ti viene detto quale caratteristica lo rompe.';

  @override
  String get g90Rule4 =>
      'Quando sul tavolo non c\'è nessun tris, vengono date altre tre carte.';

  @override
  String get g90Tip1 =>
      'Due carte qualsiasi hanno esattamente una carta che le completa. Scegline due, deduci la terza e cercala.';

  @override
  String get g90Tip2 =>
      'Un suggerimento sceglie due carte di un tris, ma poi il tempo non viene registrato.';

  @override
  String g90Circles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cerchi',
      one: '$count cerchio',
    );
    return '$_temp0';
  }

  @override
  String g90Triangles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count triangoli',
      one: '$count triangolo',
    );
    return '$_temp0';
  }

  @override
  String g90Squares(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count quadrati',
      one: '$count quadrato',
    );
    return '$_temp0';
  }

  @override
  String get g90Blue => 'blu';

  @override
  String get g90Amber => 'ambra';

  @override
  String get g90Pink => 'rosa';

  @override
  String get g90Solid => 'pieno';

  @override
  String get g90Striped => 'a righe';

  @override
  String get g90Outlined => 'solo contorno';

  @override
  String get g90FeatCount => 'numero';

  @override
  String get g90FeatColour => 'colore';

  @override
  String get g90FeatShape => 'forma';

  @override
  String get g90FeatFill => 'riempimento';

  @override
  String g90NotTriple(Object features) {
    return 'Non è un tris: né tutto uguale né tutto diverso in $features.';
  }

  @override
  String get g90Triple => 'Tris!';

  @override
  String get g90CardsAdded => 'Nessun tris sul tavolo: aggiunte 3 carte.';

  @override
  String get g90HintPicked =>
      'Due carte di un tris sono scelte: trova la terza.';

  @override
  String g90DeckCleared(Object time) {
    return 'Mazzo finito in $time';
  }

  @override
  String g90TriplesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tris',
      one: '$count tris',
    );
    return '$_temp0';
  }

  @override
  String g90MissesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count errori',
      one: '$count errore',
    );
    return '$_temp0';
  }

  @override
  String g90DeckLine(Object deck, Object misses) {
    return 'Mazzo: $deck  ·  Errori: $misses';
  }

  @override
  String get g90TapThree => 'Tocca tre carte che formano un tris.';

  @override
  String g90Card(Object number) {
    return 'Carta $number';
  }

  @override
  String get commonPicked => 'scelta';

  @override
  String get g93Objective =>
      'Scopri la regola dietro cinque numeri e dai il sesto.';

  @override
  String get g93Rule1 =>
      'Scrivi la risposta sul tastierino e premi Verifica. Hai due tentativi.';

  @override
  String get g93Rule2 =>
      'Ogni domanda ha una sola risposta tra i 50 tipi di sequenza che il gioco conosce; la regola viene mostrata dopo.';

  @override
  String get g93Rule3 =>
      'Le risposte giuste di fila formano una serie. Un errore, arrendersi o saltare la interrompe; una risposta giusta dopo un suggerimento la mantiene ma non la aumenta.';

  @override
  String get g93Tip1 =>
      'Guarda le differenze tra i numeri. Se cambiano, guarda le differenze tra le differenze.';

  @override
  String get g93Tip2 =>
      'Se i numeri crescono molto in fretta, prova a dividere ciascuno per il precedente.';

  @override
  String get g93Tip3 => 'Il suggerimento ti mostra le differenze.';

  @override
  String g93NotValue(Object value) {
    return 'Non è $value: ancora un tentativo.';
  }

  @override
  String get g93Tries => 'Tentativi';

  @override
  String g93SeqLabel(Object terms) {
    return 'Sequenza $terms, e poi?';
  }

  @override
  String g93YourAnswer(Object answer) {
    return 'La tua risposta $answer';
  }

  @override
  String g93Gaps(Object gaps) {
    return 'Differenze: $gaps';
  }

  @override
  String get g93NextSequence => 'Sequenza successiva';

  @override
  String get g93GiveUp => 'Arrenditi';

  @override
  String get g93RightHint => 'Giusto, con un suggerimento.';

  @override
  String g93AnswerIs(Object answer) {
    return 'La risposta è $answer.';
  }

  @override
  String g93SeqAdd(Object a) {
    return 'Aggiungi $a ogni volta.';
  }

  @override
  String g93SeqTakeAway(Object a) {
    return 'Togli $a ogni volta.';
  }

  @override
  String get g93SeqDoubleEach => 'Raddoppia ogni volta.';

  @override
  String get g93SeqTriple => 'Moltiplica per 3 ogni volta.';

  @override
  String get g93SeqTimesTen => 'Moltiplica per 10 ogni volta.';

  @override
  String get g93SeqHalve => 'Dimezza ogni volta.';

  @override
  String get g93SeqSquares => 'Quadrati: n × n.';

  @override
  String g93SeqTwoSteps(Object a, Object b) {
    return 'Aggiungi $a, poi $b, a turno.';
  }

  @override
  String get g93SeqEachTwice => 'Ogni numero due volte, contando in avanti.';

  @override
  String get g93SeqTriangles =>
      'Numeri triangolari: aggiungi uno in più ogni volta.';

  @override
  String get g93SeqCubes => 'Cubi: n × n × n.';

  @override
  String get g93SeqAddTwoBefore => 'Somma i due numeri precedenti.';

  @override
  String get g93SeqTimesFour => 'Moltiplica per 4 ogni volta.';

  @override
  String get g93SeqTimesFive => 'Moltiplica per 5 ogni volta.';

  @override
  String g93SeqStepGrowsOne(Object a, Object b, Object c) {
    return 'Aggiungi $a, poi $b, poi $c: il passo cresce di 1.';
  }

  @override
  String g93SeqStepGrowsMore(Object a, Object b, Object c, Object k) {
    return 'Aggiungi $a, poi $b, poi $c: il passo cresce di $k.';
  }

  @override
  String g93SeqSquaresPlus(Object a) {
    return 'Quadrati più $a.';
  }

  @override
  String get g93SeqSquaresMinusOne => 'Quadrati meno 1.';

  @override
  String g93SeqDoubleAdd(Object a) {
    return 'Raddoppia, poi aggiungi $a.';
  }

  @override
  String g93SeqDoubleTakeAway(Object a) {
    return 'Raddoppia, poi togli $a.';
  }

  @override
  String g93SeqTripleTakeAway(Object a) {
    return 'Moltiplica per 3, poi togli $a.';
  }

  @override
  String get g93SeqPrimes => 'Numeri primi.';

  @override
  String get g93SeqOblong => 'n × (n + 1): 1 × 2, 2 × 3, 3 × 4 e così via.';

  @override
  String g93SeqStepDoubles(Object a, Object b, Object c) {
    return 'Aggiungi $a, poi $b, poi $c: il passo raddoppia.';
  }

  @override
  String get g93SeqOddSquares => 'Quadrati dei numeri dispari.';

  @override
  String get g93SeqSquaresDown => 'Quadrati, contando all\'indietro.';

  @override
  String g93SeqUpDown(Object a, Object b) {
    return 'Aggiungi $a, poi togli $b, a turno.';
  }

  @override
  String g93SeqTwoSequences(Object a, Object b) {
    return 'Due sequenze si alternano: una aggiunge $a, l\'altra aggiunge $b.';
  }

  @override
  String get g93SeqPowersMinusOne => 'Uno in meno di 2, 4, 8, 16 e così via.';

  @override
  String g93SeqDoubleAddTurn(Object a) {
    return 'Raddoppia, poi aggiungi $a, a turno.';
  }

  @override
  String get g93SeqTimesOneMore => 'Moltiplica per 2, poi 3, poi 4 e così via.';

  @override
  String get g93SeqAddThreeBefore => 'Somma i tre numeri precedenti.';

  @override
  String get g93SeqDoubleAddBefore =>
      'Raddoppia l\'ultimo numero e aggiungi quello prima.';

  @override
  String get g93SeqStepsSquares =>
      'Aggiungi 1, poi 4, poi 9, poi 16: quadrati.';

  @override
  String get g93SeqStepsPrimes =>
      'Aggiungi 2, poi 3, poi 5, poi 7: numeri primi.';

  @override
  String get g93SeqTetrahedral =>
      'Aggiungi a turno i numeri triangolari 1, 3, 6, 10…';

  @override
  String get g93SeqCubesPlusOne => 'Cubi più 1.';

  @override
  String get g93SeqCentredSquares =>
      'Aggiungi 4, poi 8, poi 12: il passo cresce di 4.';

  @override
  String get g93SeqPowersPlusN =>
      '2ⁿ + n: una potenza di due più la sua posizione.';

  @override
  String get g93SeqCollatz =>
      'Dimezza un numero pari; per uno dispari, per 3 più 1.';

  @override
  String get g93SeqAddDigits => 'Aggiungi al numero le sue cifre.';

  @override
  String g93SeqOneMoreDigit(Object a) {
    return 'Scrivi un altro $a in fondo.';
  }

  @override
  String get g93SeqNextDigit => 'Scrivi la cifra successiva in fondo.';

  @override
  String get g93SeqTimesMinusTwo => 'Moltiplica per −2 ogni volta.';

  @override
  String g93SeqTakeAwayMore(Object a, Object b, Object c) {
    return 'Togli $a, poi $b, poi $c: uno in più ogni volta.';
  }

  @override
  String get g93SeqDivideThree => 'Dividi per 3 ogni volta.';

  @override
  String get g93SeqTimesTwoThree => 'Moltiplica per 2, poi per 3, a turno.';

  @override
  String get g93SeqPrimeSquares => 'Quadrati dei numeri primi.';

  @override
  String get g93SeqSumBefore => 'Ogni numero è la somma di tutti i precedenti.';

  @override
  String g93SeqAddDouble(Object a) {
    return 'Aggiungi $a, poi raddoppia, a turno.';
  }

  @override
  String get commonOpAdd => 'Somma';

  @override
  String get commonOpSubtract => 'Sottrai';

  @override
  String get commonOpMultiply => 'Moltiplica';

  @override
  String get commonOpDivide => 'Dividi';

  @override
  String commonPlace(Object number) {
    return 'Posto $number';
  }

  @override
  String get commonUsed => 'usato';

  @override
  String commonMadeFrom(Object expression) {
    return 'ottenuto da $expression';
  }

  @override
  String get commonRound => 'Turno';

  @override
  String commonPoints(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count punti',
      one: '$count punto',
    );
    return '$_temp0';
  }

  @override
  String get commonNextRound => 'Turno successivo';

  @override
  String get commonRight => 'Giusto!';

  @override
  String get commonMinus => 'Meno';

  @override
  String get commonLives => 'Vite';

  @override
  String get commonOutOfLives => 'Vite finite';

  @override
  String commonRightCount(Object count) {
    return '$count giuste';
  }

  @override
  String get commonNewRun => 'Nuova partita';

  @override
  String get commonYourPick => 'la tua scelta';

  @override
  String commonSecondsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count secondi',
      one: '$count secondo',
    );
    return '$_temp0';
  }

  @override
  String get g91Objective =>
      'Usa tutti e quattro i numeri, una volta ciascuno, con + − × ÷ per fare 24.';

  @override
  String get g91Rule1 =>
      'Tocca un numero, un\'operazione, poi un altro numero: i due diventano il loro risultato, al posto del secondo.';

  @override
  String get g91Rule2 =>
      'Continua finché resta un solo numero. Se è 24, vinci.';

  @override
  String get g91Rule3 => 'La divisione è esatta: le frazioni come 8/3 restano.';

  @override
  String get g91Rule4 => 'Annulla toglie un passo. Ogni mano si può risolvere.';

  @override
  String get g91Rule5 =>
      'Risolvi mani di fila per fare una serie. Un suggerimento, la risposta o saltare la interrompe.';

  @override
  String get g91Tip1 =>
      'Cerca due numeri che insieme fanno 24 (3 e 8, 4 e 6, 2 e 12) e prova a ricavarne uno dal resto.';

  @override
  String get g91Tip2 =>
      'Le mani difficili richiedono una frazione lungo il percorso o hanno pochissime soluzioni.';

  @override
  String get g91DivZero => 'Non si può dividere per zero.';

  @override
  String g91NotTwentyFour(Object value) {
    return 'Fa $value, non 24: annulla e riprova.';
  }

  @override
  String get g91NoLonger => 'Con questi non si può più fare 24: annulla.';

  @override
  String g91NextStep(Object step) {
    return 'Passo successivo: $step';
  }

  @override
  String g91WithHelp(Object expression) {
    return '$expression, con aiuto';
  }

  @override
  String get g91NextDeal => 'Mano successiva';

  @override
  String get g91OneAnswer => 'Una soluzione';

  @override
  String get g91TapNumber => 'Tocca un numero.';

  @override
  String get g91NowOperation => 'Ora un\'operazione, o un altro numero.';

  @override
  String get g91NowSecond => 'Ora il secondo numero.';

  @override
  String get g91Answer => 'Risposta';

  @override
  String get g92Objective =>
      'Combina sei numeri con + − × ÷ per avvicinarti il più possibile all\'obiettivo.';

  @override
  String get g92Rule2 =>
      'Ogni passo deve dare un numero intero sopra lo zero. Non serve usare tutti i numeri.';

  @override
  String get g92Rule3 =>
      'Centra l\'obiettivo e il turno finisce. Altrimenti premi Fatto: conta il numero più vicino.';

  @override
  String get g92Rule4 =>
      'Esatto vale 10, entro 5 vale 7, entro 10 vale 5. Una partita è di cinque turni; ogni obiettivo si può raggiungere esattamente.';

  @override
  String get g92Tip1 =>
      'Avvicinati prima all\'obiettivo con i numeri grandi, poi correggi la differenza con i piccoli.';

  @override
  String get g92Tip2 =>
      'Moltiplicare per un numero piccolo e aggiungerne o toglierne un altro è il modo solito.';

  @override
  String get g92SubOrder =>
      'Togli il minore dal maggiore: i risultati restano sopra lo zero.';

  @override
  String get g92NotExact => 'Questa divisione non è esatta.';

  @override
  String g92Exact(Object expression, Object target) {
    return 'Esatto! $expression = $target. +10';
  }

  @override
  String g92ClosestPts(Object value, Object off, Object points) {
    return 'Più vicino: $value, a $off. +$points';
  }

  @override
  String g92OneWay(Object answer, Object target) {
    return 'Un modo: $answer = $target';
  }

  @override
  String g92RoundsDetail(Object scores, Object max) {
    return 'Turni: $scores (su $max)';
  }

  @override
  String get g92Dealing => 'Distribuzione…';

  @override
  String g92TargetLabel(Object target) {
    return 'Obiettivo $target';
  }

  @override
  String g92ClosestSoFar(Object value, Object off) {
    return 'Il più vicino finora: $value (a $off).';
  }

  @override
  String g92DonePoints(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Fatto: $count punti',
      one: 'Fatto: $count punto',
    );
    return '$_temp0';
  }

  @override
  String get g94Objective =>
      'Trova l\'unico elemento su cinque che non c\'entra.';

  @override
  String get g94Rule1 =>
      'Quattro elementi hanno qualcosa in comune: una forma, un colore, un tipo di numero, un gruppo di parole. Tocca il quinto.';

  @override
  String get g94Rule2 =>
      'Ogni turno ha una sola risposta; il motivo appare dopo la scelta.';

  @override
  String get g94Rule3 =>
      'Una partita è di 100 turni con 3 vite. Una scelta sbagliata costa una vita.';

  @override
  String get g94Rule4 =>
      'I turni diventano più difficili: le forme variano di più, i numeri seguono regole più sottili e le parole vengono da gruppi più vicini.';

  @override
  String get g94Tip1 =>
      'Controlla ogni caratteristica a turno: per le forme, forma, colore, riempimento e dimensione.';

  @override
  String get g94Tip2 =>
      'Per i numeri, prova pari e dispari, multipli, quadrati e primi.';

  @override
  String g94AllRounds(Object count) {
    return 'Tutti i $count turni!';
  }

  @override
  String g94OutOfLivesAt(Object round) {
    return 'Vite finite al turno $round';
  }

  @override
  String g94RoundOf(Object round, Object total) {
    return 'Turno $round di $total: quale non c\'entra?';
  }

  @override
  String get g94TapOdd => 'Tocca l\'intruso.';

  @override
  String g94RightReason(Object reason) {
    return 'Giusto! $reason';
  }

  @override
  String g94WrongReason(Object reason) {
    return 'Non quello. $reason';
  }

  @override
  String g94Item(Object number) {
    return 'Elemento $number';
  }

  @override
  String get g94TheOdd => 'l\'intruso';

  @override
  String get g95Objective =>
      'Guarda un disegno tracciato sui punti, poi ritraccialo.';

  @override
  String get g95Rule1 =>
      'Il disegno viene tracciato linea per linea, poi nascosto.';

  @override
  String get g95Rule2 =>
      'Traccialo con un solo gesto, o tocca i punti in ordine. Una linea che passa su un punto non usato lo include, come nello sblocco del telefono.';

  @override
  String get g95Rule3 =>
      'Alza il dito per verificare. I disegni partono da 4 punti e crescono di uno ogni due risposte giuste, fino a 9.';

  @override
  String get g95Rule4 =>
      'Hai 3 vite. Un disegno sbagliato ne costa una e mostra quello giusto.';

  @override
  String get g95Tip1 =>
      'Ripeti la forma tra te: «giù, di lato, su in diagonale».';

  @override
  String get g95Tip2 => 'Guarda dove inizia: il primo punto è cerchiato.';

  @override
  String get g95Watch => 'Guarda…';

  @override
  String g95DrawNow(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ora disegnalo: $count punti.',
      one: 'Ora disegnalo: $count punto.',
    );
    return '$_temp0';
  }

  @override
  String g95DotsOf(Object drawn, Object total) {
    return '$drawn punti su $total.';
  }

  @override
  String get g95NotQuite => 'Non proprio: il disegno giusto è in verde.';

  @override
  String get g95ClearDrawing => 'Cancella il mio disegno';

  @override
  String g95PatternsRight(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count disegni giusti',
      one: '$count disegno giusto',
    );
    return '$_temp0';
  }

  @override
  String g95DotPattern(Object count) {
    return 'Disegno di $count punti';
  }

  @override
  String get g95NextPattern => 'Disegno successivo';

  @override
  String g95Drawn(Object order) {
    return 'tracciato $order°';
  }

  @override
  String g95PatternOrder(Object order) {
    return 'disegno $order°';
  }

  @override
  String get g96Objective =>
      'Trova l\'opzione che è la forma ruotata, non specchiata.';

  @override
  String get g96Rule1 =>
      'Un\'opzione è la forma ruotata di un quarto, mezzo o tre quarti di giro. Le altre sono la sua immagine speculare o una forma con un quadrato spostato.';

  @override
  String g96Rule2(Object seconds) {
    return 'Ogni turno ha $seconds secondi. Una scelta giusta vale 10 più un punto per ogni secondo rimasto.';
  }

  @override
  String g96Rule3(Object rounds) {
    return 'Una partita è di $rounds turni; le forme crescono man mano.';
  }

  @override
  String get g96Tip1 =>
      'Scegli un\'estremità della forma e seguila nella rotazione.';

  @override
  String get g96Tip2 =>
      'Un\'immagine speculare non si può mai ruotare fino a coincidere: guarda da che lato è la sporgenza.';

  @override
  String get g96QuarterCw => 'un quarto di giro in senso orario';

  @override
  String get g96HalfTurn => 'mezzo giro';

  @override
  String get g96QuarterCcw => 'un quarto di giro in senso antiorario';

  @override
  String g96TimeUp(Object option, Object turn) {
    return 'Tempo! L\'opzione $option era $turn.';
  }

  @override
  String g96RightTurn(Object turn, Object points) {
    return 'Giusto: $turn. +$points';
  }

  @override
  String g96NotThat(Object option, Object turn) {
    return 'Non quella. L\'opzione $option era $turn.';
  }

  @override
  String g96RightOf(Object right, Object total) {
    return '$right su $total giuste';
  }

  @override
  String g96Shape(Object shape) {
    return 'Forma: $shape';
  }

  @override
  String get g96Which => 'Qual è ruotata, non specchiata?';

  @override
  String g96TimeLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tempo rimasto: $count secondi',
      one: 'Tempo rimasto: $count secondo',
    );
    return '$_temp0';
  }

  @override
  String g96Option(Object number) {
    return 'Opzione $number';
  }

  @override
  String get g96TheTurned => 'la forma ruotata';

  @override
  String get g97Objective =>
      'Tocca il nome del colore in cui è scritta la parola, non la parola stessa.';

  @override
  String get g97Rule1 => 'BLU scritto in inchiostro rosso: tocca ROSSO.';

  @override
  String get g97Rule2 =>
      'A volte la parola corrisponde all\'inchiostro, quindi non basta evitarla.';

  @override
  String g97Rule3(Object seconds, Object penalty) {
    return 'Hai $seconds secondi. Ogni errore ne costa $penalty e interrompe la serie.';
  }

  @override
  String get g97Rule4 =>
      'Alla fine vedi il tuo effetto Stroop: quanto più tempo ci hai messo quando parola e inchiostro non coincidevano.';

  @override
  String get g97Tip1 =>
      'Guarda il colore, non le lettere: sfoca un po\' lo sguardo.';

  @override
  String get g97Tip2 =>
      'La precisione conta: un errore costa più tempo di una risposta attenta.';

  @override
  String g97Summary(num mistakes, Object streak) {
    String _temp0 = intl.Intl.pluralLogic(
      mistakes,
      locale: localeName,
      other: '$mistakes errori, serie migliore $streak.',
      one: '$mistakes errore, serie migliore $streak.',
    );
    return '$_temp0';
  }

  @override
  String g97Slowed(Object ms) {
    return 'Le parole discordanti ti hanno rallentato di $ms ms';
  }

  @override
  String g97Faster(Object ms) {
    return 'Sei stato $ms ms più veloce con le parole discordanti';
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
  String get g97NameInk => 'Indica il colore dell\'INCHIOSTRO,\nnon la parola.';

  @override
  String g97WordInInk(Object word, Object ink) {
    return 'La parola $word, colore dell’inchiostro: $ink';
  }

  @override
  String g97RightStreak(Object streak) {
    return 'Giusto: serie $streak';
  }

  @override
  String g97WrongPenalty(Object penalty) {
    return 'Sbagliato: −$penalty s';
  }

  @override
  String get g98Objective => 'Tocca appena il pannello diventa verde.';

  @override
  String get g98Rule1 =>
      'Tocca il pannello per iniziare. Aspetta finché è scuro: l\'attesa è casuale.';

  @override
  String get g98Rule2 =>
      'Quando diventa verde, tocca il più in fretta possibile.';

  @override
  String g98Rule3(Object ms) {
    return 'Toccare prima del verde, o entro $ms ms (più in fretta di quanto chiunque possa reagire, quindi a caso), è una falsa partenza: il turno si ripete.';
  }

  @override
  String get g98Rule4 => 'Dieci turni; il punteggio è la media.';

  @override
  String get g98Tip1 => 'Tieni un dito appena sopra il pannello.';

  @override
  String get g98Tip2 => 'Guarda il pannello, non il dito.';

  @override
  String get g98TapToStart => 'Tocca per iniziare';

  @override
  String g98RoundsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count turni',
      one: '$count turno',
    );
    return '$_temp0';
  }

  @override
  String get g98Tap => 'TOCCA!';

  @override
  String get g98WaitGreen => 'Aspetta il verde…';

  @override
  String g98RoundOf(Object round, Object total) {
    return 'Turno $round di $total';
  }

  @override
  String get g98TooSoon => 'Troppo presto!';

  @override
  String g98TryAgain(Object round) {
    return 'Tocca per ripetere il turno $round';
  }

  @override
  String g98Ms(Object ms) {
    return '$ms ms';
  }

  @override
  String g98TapForRound(Object round) {
    return 'Tocca per il turno $round';
  }

  @override
  String g98AverageOf(Object count) {
    return 'Media su $count';
  }

  @override
  String get g98AvgMs => 'Media ms';

  @override
  String get g98BestMs => 'Migliore ms';

  @override
  String g98AverageMs(Object ms) {
    return 'Media $ms ms';
  }

  @override
  String g98FastSlow(Object fastest, Object slowest) {
    return 'Più veloce $fastest ms, più lento $slowest ms';
  }

  @override
  String g98FalseStarts(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count false partenze',
      one: '$count falsa partenza',
    );
    return '$_temp0';
  }

  @override
  String get g100Objective =>
      'Fai rotolare la pallina nel traguardo senza cadere in una buca.';

  @override
  String get g100Rule1 =>
      'Scorri, usa le frecce o i tasti freccia per inclinare il tabellone. La pallina rotola finché un muro la ferma.';

  @override
  String get g100Rule2 =>
      'Passando sul traguardo la pallina ci cade dentro: livello superato.';

  @override
  String get g100Rule3 =>
      'Passando su una buca ci cade anche lì, e torna all\'inizio.';

  @override
  String g100Rule4(Object levels) {
    return 'Ogni livello mostra il suo par, il minimo di mosse possibile. Supera un livello per aprire il successivo; ce ne sono $levels.';
  }

  @override
  String get g100Tip1 =>
      'Ragiona al contrario: quali muri potrebbero fermare la pallina in linea con il traguardo?';

  @override
  String get g100Tip2 =>
      'Il suggerimento mostra la prima mossa di un percorso più breve da dove si trova la pallina.';

  @override
  String get g100IntoHole => 'In una buca: si torna all\'inizio.';

  @override
  String g100LevelIn(num moves, Object level) {
    String _temp0 = intl.Intl.pluralLogic(
      moves,
      locale: localeName,
      other: 'Livello $level in $moves mosse',
      one: 'Livello $level in $moves mossa',
    );
    return '$_temp0';
  }

  @override
  String get g100ThatIsPar => 'È il par!';

  @override
  String g100LevelInfo(Object level, Object total, Object size) {
    return 'Livello $level/$total · $size×$size';
  }

  @override
  String g100Holes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count buche',
      one: '$count buca',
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
    return 'Pallina in riga $ballRow, colonna $ballCol; traguardo in riga $goalRow, colonna $goalCol';
  }

  @override
  String g100Try(Object direction) {
    return 'Prova: $direction.';
  }

  @override
  String get g100Swipe => 'Scorri per inclinare il tabellone.';

  @override
  String g100Tilt(Object direction) {
    return 'Inclina: $direction';
  }

  @override
  String get g94OthersCircles => 'Tutte le altre sono cerchi.';

  @override
  String get g94OthersTriangles => 'Tutte le altre sono triangoli.';

  @override
  String get g94OthersSquares => 'Tutte le altre sono quadrati.';

  @override
  String get g94OthersPentagons => 'Tutte le altre sono pentagoni.';

  @override
  String get g94OthersStars => 'Tutte le altre sono stelle.';

  @override
  String get g94OthersBlue => 'Tutte le altre sono blu.';

  @override
  String get g94OthersAmber => 'Tutte le altre sono color ambra.';

  @override
  String get g94OthersGreen => 'Tutte le altre sono verdi.';

  @override
  String get g94OthersRed => 'Tutte le altre sono rosse.';

  @override
  String get g94OthersSolid => 'Tutte le altre sono piene.';

  @override
  String get g94OthersOutlined => 'Tutte le altre sono solo contorni.';

  @override
  String get g94OthersLarge => 'Tutte le altre sono grandi.';

  @override
  String get g94OthersSmall => 'Tutte le altre sono piccole.';

  @override
  String get g94OthersEven => 'Tutti gli altri sono pari.';

  @override
  String get g94OthersOdd => 'Tutti gli altri sono dispari.';

  @override
  String g94OthersMultiple(Object n) {
    return 'Tutti gli altri sono multipli di $n.';
  }

  @override
  String get g94OthersTwoDigit => 'Tutti gli altri hanno due cifre.';

  @override
  String get g94OthersSquareNumbers =>
      'Tutti gli altri sono quadrati perfetti.';

  @override
  String get g94OthersPrime => 'Tutti gli altri sono numeri primi.';

  @override
  String g94OthersDigitSum(Object n) {
    return 'In tutti gli altri la somma delle cifre è $n.';
  }

  @override
  String g94WordsFruits(Object word) {
    return 'Le altre quattro parole sono frutti; $word no.';
  }

  @override
  String g94WordsVegetables(Object word) {
    return 'Le altre quattro parole sono ortaggi; $word no.';
  }

  @override
  String g94WordsColours(Object word) {
    return 'Le altre quattro parole sono colori; $word no.';
  }

  @override
  String g94WordsMammals(Object word) {
    return 'Le altre quattro parole sono mammiferi; $word no.';
  }

  @override
  String g94WordsBirds(Object word) {
    return 'Le altre quattro parole sono uccelli; $word no.';
  }

  @override
  String g94WordsFish(Object word) {
    return 'Le altre quattro parole sono pesci; $word no.';
  }

  @override
  String g94WordsPlanets(Object word) {
    return 'Le altre quattro parole sono pianeti; $word no.';
  }

  @override
  String g94WordsMetals(Object word) {
    return 'Le altre quattro parole sono metalli; $word no.';
  }

  @override
  String g94WordsInstruments(Object word) {
    return 'Le altre quattro parole sono strumenti musicali; $word no.';
  }

  @override
  String g94WordsDays(Object word) {
    return 'Le altre quattro parole sono giorni della settimana; $word no.';
  }

  @override
  String g94WordsMonths(Object word) {
    return 'Le altre quattro parole sono mesi; $word no.';
  }

  @override
  String g94WordsBody(Object word) {
    return 'Le altre quattro parole sono parti del corpo; $word no.';
  }

  @override
  String g94WordsFurniture(Object word) {
    return 'Le altre quattro parole sono mobili; $word no.';
  }

  @override
  String g94WordsTools(Object word) {
    return 'Le altre quattro parole sono attrezzi; $word no.';
  }

  @override
  String g94WordsVehicles(Object word) {
    return 'Le altre quattro parole sono veicoli; $word no.';
  }

  @override
  String g94WordsTrees(Object word) {
    return 'Le altre quattro parole sono alberi; $word no.';
  }

  @override
  String g94WordsSports(Object word) {
    return 'Le altre quattro parole sono sport; $word no.';
  }

  @override
  String g94WordsWeather(Object word) {
    return 'Le altre quattro parole sono fenomeni meteorologici; $word no.';
  }

  @override
  String g94ShapeDescription(
    Object size,
    Object fill,
    Object colour,
    Object shape,
  ) {
    return '$shape $colour, $fill, $size';
  }

  @override
  String get g94Circle => 'cerchio';

  @override
  String get g94Triangle => 'triangolo';

  @override
  String get g94Square => 'quadrato';

  @override
  String get g94Pentagon => 'pentagono';

  @override
  String get g94Star => 'stella';

  @override
  String get g94DescBlue => 'di colore blu';

  @override
  String get g94DescAmber => 'di colore ambra';

  @override
  String get g94DescGreen => 'di colore verde';

  @override
  String get g94DescRed => 'di colore rosso';

  @override
  String get g94DescSolid => 'con riempimento';

  @override
  String get g94DescOutlined => 'solo contorno';

  @override
  String get g94DescLarge => 'di grandi dimensioni';

  @override
  String get g94DescSmall => 'di piccole dimensioni';

  @override
  String get g99Objective =>
      'Ogni lettera di un proverbio è stata sostituita da un’altra. Scopri quale è quale.';

  @override
  String get g99Rule1 =>
      'Ogni lettera sta per un’altra, sempre la stessa, e mai per sé stessa.';

  @override
  String get g99Rule2 =>
      'Tocca una lettera del rebus, poi quella per cui pensi che stia. Tutte le sue copie cambiano insieme.';

  @override
  String get g99Rule3 =>
      'Le lettere verdi sono indizi e non si possono cambiare. Una lettera usata due volte diventa rossa.';

  @override
  String get g99Rule4 =>
      'Risolvilo senza suggerimenti per stabilire un miglior tempo.';

  @override
  String get g99Tip1 =>
      'Le parole di una lettera sono spesso E, A oppure O. CHE e NON sono molto comuni.';

  @override
  String get g99Tip2 => 'La lettera più frequente è spesso E, A oppure I.';

  @override
  String get g99ClearLetters => 'Cancella le mie lettere';

  @override
  String g99CrackedIn(Object time) {
    return 'Decifrato in $time';
  }

  @override
  String get g99NewCipher => 'Nuovo cifrario';

  @override
  String get g99AllPlacedWrong =>
      'Tutte le lettere sono inserite, ma alcune sono sbagliate.';

  @override
  String get g99RedTwice =>
      'Una lettera rossa è usata per due lettere diverse.';

  @override
  String get g99TapLetter => 'Tocca una lettera del rebus.';

  @override
  String g99PickFor(Object letter) {
    return 'Ora scegli per cosa sta $letter.';
  }

  @override
  String g99Cipher(Object letter) {
    return 'Lettera cifrata $letter';
  }

  @override
  String g99Reads(Object letter) {
    return 'si legge $letter';
  }

  @override
  String get g99Unknown => 'sconosciuta';

  @override
  String get g99Clue => 'indizio';

  @override
  String get g99UsedTwice => 'usata due volte';

  @override
  String get g21Objective =>
      'Riempi ogni casella bianca in modo che le risposte orizzontali e verticali corrispondano alle definizioni.';

  @override
  String get g21Rule1 =>
      'Tocca una casella per selezionarla; toccala di nuovo per passare da orizzontale a verticale.';

  @override
  String get g21Rule2 => 'Scrivi con la tastiera qui sotto.';

  @override
  String get g21Rule3 =>
      'La definizione evidenziata è quella a cui stai rispondendo.';

  @override
  String get g21Rule4 => 'Controlla segna in rosso le lettere sbagliate.';

  @override
  String get g21Tip1 =>
      'Inizia dalle risposte di cui sei sicuro; gli incroci faranno il resto.';

  @override
  String get g21Tip2 =>
      'Una lettera d’incrocio sicura esclude quasi tutte le alternative.';

  @override
  String get g21ChoosePuzzle => 'Scegli il cruciverba';

  @override
  String get g21CheckLetters => 'Controlla le lettere';

  @override
  String get g21RevealAnswer => 'Mostra questa risposta';

  @override
  String g21PuzzleComplete(Object name) {
    return '«$name» completato';
  }

  @override
  String get g21Across => 'Orizzontale';

  @override
  String get g21Down => 'Verticale';

  @override
  String g21ClueLine(Object number, Object direction, Object clue) {
    return '$number $direction: $clue';
  }

  @override
  String get g21Blocked => 'nera';

  @override
  String g21ClueNumber(Object number) {
    return 'definizione $number';
  }

  @override
  String get g21Wrong => 'sbagliata';

  @override
  String g21Key(Object letter) {
    return 'Tasto $letter';
  }

  @override
  String get settingsRate => 'Valuta Gamez';

  @override
  String get settingsRateSubtitle =>
      'Lascia un voto o una recensione nello store.';

  @override
  String get storeCouldNotOpen =>
      'Impossibile aprire la pagina dello store al momento.';

  @override
  String get updateTitle => 'Aggiornamento disponibile';

  @override
  String get updateBody =>
      'È uscita una nuova versione di Gamez. I tuoi punteggi e i tuoi progressi restano salvati.';

  @override
  String get updateNow => 'Aggiorna ora';

  @override
  String get updateLater => 'Più tardi';

  @override
  String get updateRequiredTitle => 'Aggiornamento richiesto';

  @override
  String get updateRequiredBody =>
      'Questa versione di Gamez non è più supportata. Aggiornala per continuare a giocare. I tuoi punteggi e i tuoi progressi restano salvati.';
}
