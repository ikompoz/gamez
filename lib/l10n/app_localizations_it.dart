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
}
