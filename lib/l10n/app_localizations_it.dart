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
  String get game05Name => 'Tetris';

  @override
  String get game06Name => 'Gioco del 15';

  @override
  String get game07Name => 'Quattro in fila';

  @override
  String get game08Name => 'Nonogramma';

  @override
  String get game09Name => 'Wordle';

  @override
  String get game10Name => 'Luci spente';

  @override
  String get game11Name => 'Mastermind';

  @override
  String get game12Name => 'Inondazione';

  @override
  String get game13Name => 'Flussi';

  @override
  String get game14Name => 'Sokoban';

  @override
  String get game15Name => 'Tubi';

  @override
  String get game16Name => 'Simon dice';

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
  String get game30Name => 'KenKen';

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
  String get game75Name => 'Hi-Q';

  @override
  String get game76Name => 'Ora di punta';

  @override
  String get game77Name => 'Sbloccami';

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
  String get g24ShadedState => 'annerita';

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
  String get g26Blank => 'vuoto';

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
  String get g27Wall => 'muro';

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
}
