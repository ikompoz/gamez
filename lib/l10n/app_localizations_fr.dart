// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Gamez';

  @override
  String get homeTagline =>
      '100 jeux de logique. Choisis-en un et bats ton record !';

  @override
  String get homeSearchHint => 'Rechercher un jeu…';

  @override
  String get homeNoResults => 'Aucun jeu trouvé.';

  @override
  String get homeCategoryAll => 'Tous';

  @override
  String get settingsTitle => 'Réglages';

  @override
  String get settingsSectionLook => 'Apparence';

  @override
  String get settingsColors => 'Couleurs';

  @override
  String get paletteNamePow => 'Pow';

  @override
  String get paletteNameJungle => 'Jungle';

  @override
  String get paletteNamePopArt => 'Pop art';

  @override
  String get settingsTheme => 'Thème';

  @override
  String get settingsThemeLight => 'Clair';

  @override
  String get settingsThemeDark => 'Sombre';

  @override
  String get settingsThemeSystem => 'Système';

  @override
  String get settingsTextSize => 'Taille du texte';

  @override
  String get settingsTextSizeStandard => 'Standard';

  @override
  String get settingsTextSizeLarge => 'Grand';

  @override
  String get settingsTextSizeLarger => 'Plus grand';

  @override
  String get settingsLanguage => 'Langue';

  @override
  String get settingsLanguageDevice => 'Langue de l\'appareil';

  @override
  String get settingsSectionSound => 'Son et vibration';

  @override
  String get settingsSounds => 'Sons';

  @override
  String get settingsSoundsSubtitle =>
      'Bruitages de BD pour les coups, les victoires et les erreurs.';

  @override
  String get settingsVibration => 'Vibration';

  @override
  String get settingsVibrationSubtitle =>
      'Une légère vibration pour les coups, les victoires et les erreurs.';

  @override
  String get settingsMotion => 'Animations';

  @override
  String get settingsMotionOff =>
      'Les animations sont désactivées, selon le réglage « Réduire les animations » de ton appareil.';

  @override
  String get settingsMotionOn =>
      'Les jeux sont animés. Active « Réduire les animations » dans les réglages de ton appareil pour les couper.';

  @override
  String get settingsSectionSupport => 'Aide et infos';

  @override
  String get settingsAbout => 'À propos';

  @override
  String get settingsLicenses => 'Licences';

  @override
  String get settingsAboutBlurb =>
      '100 jeux de logique, dessinés comme une BD.';

  @override
  String get feedbackProblemTitle => 'Signaler un problème';

  @override
  String get feedbackIdeaTitle => 'Suggérer une fonctionnalité';

  @override
  String get feedbackOtherTitle => 'Envoyer un avis';

  @override
  String get feedbackProblemSubtitle =>
      'Quelque chose de cassé, faux ou déroutant';

  @override
  String get feedbackIdeaSubtitle => 'Une idée pour rendre Gamez plus amusant';

  @override
  String get feedbackOtherSubtitle =>
      'Tout ce que tu aimerais nous dire d\'autre';

  @override
  String get feedbackProblemChip => 'Problème';

  @override
  String get feedbackIdeaChip => 'Idée';

  @override
  String get feedbackOtherChip => 'Avis';

  @override
  String get feedbackCouldNotOpen =>
      'Impossible d\'ouvrir le site. Copie ton message et colle-le plutôt sur ikompoz.com/contact.';

  @override
  String get feedbackCopiedPasteIt =>
      'Copié. Colle-le sur ikompoz.com/contact.';

  @override
  String get feedbackCopyMessage => 'Copier mon message';

  @override
  String get feedbackContinue => 'Continuer sur ikompoz.com';

  @override
  String get feedbackProblemIntro =>
      'Dis-nous ce qui n\'a pas marché. Nous lisons chaque signalement, et une description claire accélère la correction.';

  @override
  String get feedbackIdeaIntro =>
      'Qu\'est-ce qui rendrait Gamez meilleur pour toi ? Nous lisons chaque idée : nouveau jeu, nouveau niveau ou petit changement.';

  @override
  String get feedbackOtherIntro =>
      'Ce que tu aimes, ce que tu n\'aimes pas, ce que tu voudrais différent. Nous lisons chaque message.';

  @override
  String get feedbackProblemHint =>
      'À quel jeu jouais-tu, que s\'est-il passé et à quoi t\'attendais-tu ?';

  @override
  String get feedbackIdeaHint =>
      'À quoi aimerais-tu jouer, ou que voudrais-tu faire, qui n\'est pas possible aujourd\'hui ?';

  @override
  String get feedbackOtherHint => 'Ton message';

  @override
  String feedbackMinLength(int count) {
    return 'Écris au moins $count caractères.';
  }

  @override
  String get feedbackPrivacyNote =>
      'Ton message s\'ouvre sur notre site, où tu ajoutes ton nom et ton e-mail pour qu\'on puisse te répondre. Ne mets pas d\'informations personnelles dans le message lui-même.';

  @override
  String get feedbackIncludeDetails => 'Inclure les détails techniques';

  @override
  String get feedbackIncludeDetailsSubtitle =>
      'Nous aide à trouver la cause plus vite. Rien dedans ne t\'identifie.';

  @override
  String get feedbackHideDetails => 'Masquer les détails';

  @override
  String get feedbackSeeDetails => 'Voir ce qui est envoyé';

  @override
  String get feedbackProblemThanks =>
      'Ton signalement est prérempli sur notre site. Ajoute ton nom et ton e-mail, puis appuie sur Envoyer. Nous les lisons tous et corrigeons ce que nous pouvons au plus vite.';

  @override
  String get feedbackIdeaThanks =>
      'Ton idée est préremplie sur notre site. Ajoute ton nom et ton e-mail, puis appuie sur Envoyer. Chaque suggestion est lue et prise en compte quand nous planifions la suite.';

  @override
  String get feedbackOtherThanks =>
      'Ton message est prérempli sur notre site. Ajoute ton nom et ton e-mail, puis appuie sur Envoyer — nous les lisons tous.';

  @override
  String get feedbackAlmostThere => 'Presque fini';

  @override
  String get feedbackYourReference => 'Ta référence';

  @override
  String get feedbackReferenceNote =>
      'Elle figure dans l\'objet. Cite-la si tu nous écris au sujet de ce message.';

  @override
  String get commonCopy => 'Copier';

  @override
  String get commonCopied => 'Copié';

  @override
  String get commonDone => 'Terminé';

  @override
  String get commonCancel => 'Annuler';

  @override
  String get commonNewGame => 'Nouvelle partie';

  @override
  String get gameRestartTitle => 'Commencer une nouvelle partie ?';

  @override
  String get gameRestartBody => 'Ta progression actuelle sera perdue.';

  @override
  String get gameHowToPlay => 'Comment jouer';

  @override
  String get gameNewGameTooltip => 'Nouvelle partie';

  @override
  String get gameNewPersonalBest => 'Nouveau record personnel !';

  @override
  String get howToPlayObjective => 'Objectif';

  @override
  String get howToPlayTips => 'Astuces';

  @override
  String get game01Name => '2048';

  @override
  String get game02Name => 'Sudoku';

  @override
  String get game03Name => 'Démineur';

  @override
  String get game04Name => 'Serpent';

  @override
  String get game05Name => 'Tetris';

  @override
  String get game06Name => 'Taquin';

  @override
  String get game07Name => 'Quatre en ligne';

  @override
  String get game08Name => 'Nonogramme';

  @override
  String get game09Name => 'Wordle';

  @override
  String get game10Name => 'Lumières éteintes';

  @override
  String get game11Name => 'Mastermind';

  @override
  String get game12Name => 'Inondation';

  @override
  String get game13Name => 'Flux';

  @override
  String get game14Name => 'Sokoban';

  @override
  String get game15Name => 'Tuyaux';

  @override
  String get game16Name => 'Jacques a dit';

  @override
  String get game17Name => 'Mémoire';

  @override
  String get game18Name => 'Bataille navale';

  @override
  String get game19Name => 'Pendu';

  @override
  String get game20Name => 'Mots mêlés';

  @override
  String get game21Name => 'Mini mots croisés';

  @override
  String get game22Name => 'Taquin 3×3';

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
  String get game28Name => 'Tentes';

  @override
  String get game29Name => 'Tranches de nonogramme';

  @override
  String get game30Name => 'KenKen';

  @override
  String get game31Name => 'Cryptarithmes';

  @override
  String get game32Name => 'Carré magique';

  @override
  String get game33Name => 'Portes logiques';

  @override
  String get game34Name => 'Nim';

  @override
  String get game35Name => 'Pipopipette';

  @override
  String get game36Name => 'Morpion';

  @override
  String get game37Name => 'Gomoku';

  @override
  String get game38Name => 'Reversi';

  @override
  String get game39Name => 'Problèmes d\'échecs';

  @override
  String get game40Name => 'Dames';

  @override
  String get game41Name => 'Mahjong solitaire';

  @override
  String get game42Name => 'Solitaire Klondike';

  @override
  String get game43Name => 'FreeCell';

  @override
  String get game44Name => 'Solitaire Spider';

  @override
  String get game45Name => 'Mancala';

  @override
  String get game46Name => 'Tours de Hanoï';

  @override
  String get game47Name => 'Labyrinthe';

  @override
  String get game48Name => 'Plus court chemin';

  @override
  String get game49Name => 'Ponts';

  @override
  String get game50Name => 'Puzzle binaire';

  @override
  String get game51Name => 'Énigme d\'Einstein';

  @override
  String get game52Name => 'Bataille d\'étoiles';

  @override
  String get game53Name => 'Thermomètres';

  @override
  String get game54Name => 'Binairo';

  @override
  String get game55Name => 'Gratte-ciel';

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
  String get game61Name => 'Galaxies';

  @override
  String get game62Name => 'Yin-Yang';

  @override
  String get game63Name => 'Dominosa';

  @override
  String get game64Name => 'Masyu';

  @override
  String get game65Name => 'Ruisseau';

  @override
  String get game66Name => 'Mochikoro';

  @override
  String get game67Name => 'Shakashaka';

  @override
  String get game68Name => 'Puzzle de blocs';

  @override
  String get game69Name => 'Tangram';

  @override
  String get game70Name => 'Pentaminos';

  @override
  String get game71Name => 'Tri des couleurs';

  @override
  String get game72Name => 'Tri de l\'eau';

  @override
  String get game73Name => 'Tri des boules';

  @override
  String get game74Name => 'Jeu du solitaire';

  @override
  String get game75Name => 'Hi-Q';

  @override
  String get game76Name => 'Heure de pointe';

  @override
  String get game77Name => 'Débloque-moi';

  @override
  String get game78Name => 'Embouteillage au parking';

  @override
  String get game79Name => 'Puzzle logique';

  @override
  String get game80Name => 'Labyrinthe de miroirs';

  @override
  String get game81Name => 'Boîte laser';

  @override
  String get game82Name => 'Croisement de nombres';

  @override
  String get game83Name => 'Sudoku irrégulier';

  @override
  String get game84Name => 'Sudoku flèches';

  @override
  String get game85Name => 'Killer sudoku';

  @override
  String get game86Name => 'N reines';

  @override
  String get game87Name => 'Tour du cavalier';

  @override
  String get game88Name => 'Coloriage de carte';

  @override
  String get game89Name => 'Chemin eulérien';

  @override
  String get game90Name => 'Triplets';

  @override
  String get game91Name => 'Jeu du 24';

  @override
  String get game92Name => 'Nombre cible';

  @override
  String get game93Name => 'Devine la suite';

  @override
  String get game94Name => 'L\'intrus';

  @override
  String get game95Name => 'Schéma de déverrouillage';

  @override
  String get game96Name => 'Rotation mentale';

  @override
  String get game97Name => 'Défi Stroop';

  @override
  String get game98Name => 'Temps de réaction';

  @override
  String get game99Name => 'Décodeur';

  @override
  String get game100Name => 'Labyrinthe glissant';

  @override
  String get categoryArcade => 'Arcade';

  @override
  String get categoryCard => 'Cartes';

  @override
  String get categoryChess => 'Échecs';

  @override
  String get categoryCognitive => 'Cognitif';

  @override
  String get categoryDeduction => 'Déduction';

  @override
  String get categoryFitting => 'Assemblage';

  @override
  String get categoryGraph => 'Graphes';

  @override
  String get categoryJumping => 'Sauts';

  @override
  String get categoryLogic => 'Logique';

  @override
  String get categoryMatching => 'Associations';

  @override
  String get categoryMath => 'Maths';

  @override
  String get categoryMemory => 'Mémoire';

  @override
  String get categoryNavigation => 'Navigation';

  @override
  String get categoryNumber => 'Nombres';

  @override
  String get categoryOptics => 'Optique';

  @override
  String get categoryPath => 'Chemins';

  @override
  String get categoryPattern => 'Motifs';

  @override
  String get categoryPuzzle => 'Casse-tête';

  @override
  String get categoryRotation => 'Rotation';

  @override
  String get categorySliding => 'Glissement';

  @override
  String get categorySorting => 'Tri';

  @override
  String get categorySpatial => 'Spatial';

  @override
  String get categoryStrategy => 'Stratégie';

  @override
  String get categoryToggle => 'Interrupteurs';

  @override
  String get categoryTwoPlayer => 'Deux joueurs';

  @override
  String get categoryWord => 'Mots';

  @override
  String get game01Description => 'Fusionne les tuiles jusqu\'à 2048.';

  @override
  String get game02Description =>
      'Place les chiffres 1 à 9 sans répétition par ligne, colonne ou bloc.';

  @override
  String get game03Description => 'Révèle les cases et repère les mines.';

  @override
  String get game04Description => 'Mange, grandis et évite ta queue.';

  @override
  String get game05Description =>
      'Empile les pièces qui tombent et efface des lignes.';

  @override
  String get game06Description =>
      'Fais glisser les tuiles 1 à 15 dans l\'ordre.';

  @override
  String get game07Description => 'Fais tomber des jetons pour en aligner 4.';

  @override
  String get game08Description =>
      'Noircis les cases selon les indices des lignes et colonnes.';

  @override
  String get game09Description => 'Devine le mot de 5 lettres en 6 essais.';

  @override
  String get game10Description =>
      'Actionne les lumières pour toutes les éteindre.';

  @override
  String get game11Description => 'Devine le code secret de 4 couleurs.';

  @override
  String get game12Description =>
      'Choisis des couleurs pour conquérir toute la grille.';

  @override
  String get game13Description =>
      'Relie les points de même couleur en remplissant toutes les cases.';

  @override
  String get game14Description => 'Pousse les caisses sur les cases cibles.';

  @override
  String get game15Description =>
      'Tourne les tuyaux pour relier la source à l\'évacuation.';

  @override
  String get game16Description =>
      'Répète une suite de couleurs qui s\'allonge.';

  @override
  String get game17Description => 'Retourne les cartes et trouve les paires.';

  @override
  String get game18Description => 'Coule la flotte ennemie.';

  @override
  String get game19Description =>
      'Devine le mot avant que le pendu soit dessiné.';

  @override
  String get game20Description =>
      'Trouve les mots cachés dans une grille de lettres.';

  @override
  String get game21Description => 'Résous une grille de mots croisés 5×5.';

  @override
  String get game22Description => 'Fais glisser 8 tuiles dans l\'ordre.';

  @override
  String get game23Description =>
      'Place des chiffres pour que chaque bloc atteigne sa somme.';

  @override
  String get game24Description =>
      'Noircis des cases pour supprimer les doublons.';

  @override
  String get game25Description => 'Partage la grille en îles et en mer.';

  @override
  String get game26Description =>
      'Trace une seule boucle fermée qui respecte les nombres.';

  @override
  String get game27Description =>
      'Place des ampoules pour éclairer toutes les cases blanches.';

  @override
  String get game28Description =>
      'Place des tentes près des arbres sans qu\'elles se touchent.';

  @override
  String get game29Description => 'Reconstitue une forme à partir de 3 bandes.';

  @override
  String get game30Description =>
      'Remplis la grille en respectant le calcul de chaque cage.';

  @override
  String get game31Description =>
      'Trouve quel chiffre se cache derrière chaque lettre.';

  @override
  String get game32Description =>
      'Range les nombres pour que toutes les lignes aient la même somme.';

  @override
  String get game33Description =>
      'Suis les bits à travers des portes AND/OR/NOT.';

  @override
  String get game34Description =>
      'Retire des objets avec stratégie pour gagner.';

  @override
  String get game35Description => 'Ferme des carrés pour marquer des points.';

  @override
  String get game36Description => 'Aligne trois symboles.';

  @override
  String get game37Description =>
      'Le premier qui aligne 5 pions sur 15×15 gagne.';

  @override
  String get game38Description =>
      'Retourne les pions adverses pour dominer le plateau.';

  @override
  String get game39Description => 'Résous des problèmes de mat en 1 et en 2.';

  @override
  String get game40Description => 'Prends toutes les pièces adverses.';

  @override
  String get game41Description =>
      'Retire les paires de tuiles libres identiques.';

  @override
  String get game42Description =>
      'Monte quatre fondations par couleur, de l\'As au Roi.';

  @override
  String get game43Description =>
      'Range toutes les cartes à l\'aide de quatre cases libres.';

  @override
  String get game44Description =>
      'Forme des suites complètes d\'une couleur et retire-les.';

  @override
  String get game45Description => 'Sème les graines pour remplir ton grenier.';

  @override
  String get game46Description =>
      'Déplace la pile de disques sur une autre tige.';

  @override
  String get game47Description => 'Traverse un labyrinthe généré au hasard.';

  @override
  String get game48Description =>
      'Regarde BFS et A* trouver le plus court chemin.';

  @override
  String get game49Description => 'Relie les îles avec le bon nombre de ponts.';

  @override
  String get game50Description =>
      'Remplis de 0 et de 1, équilibrés et sans doublons.';

  @override
  String get game51Description =>
      'Déduis grâce aux indices qui possède le poisson.';

  @override
  String get game52Description =>
      'Place 2 étoiles par ligne, colonne et région.';

  @override
  String get game53Description =>
      'Remplis les thermomètres selon les nombres des lignes et colonnes.';

  @override
  String get game54Description =>
      'Puzzle binaire 6×6 avec règles d\'équilibre.';

  @override
  String get game55Description =>
      'Place des hauteurs selon les immeubles visibles depuis le bord.';

  @override
  String get game56Description =>
      'Place des chiffres en respectant les signes d\'inégalité.';

  @override
  String get game57Description =>
      'Place des nombres consécutifs voisins, même en diagonale.';

  @override
  String get game58Description =>
      'Place des nombres consécutifs côte à côte, sans diagonale.';

  @override
  String get game59Description => 'Calculs par cages sans chiffre répété.';

  @override
  String get game60Description =>
      'Remplis chaque région de 1 à N, sans chiffres identiques voisins.';

  @override
  String get game61Description =>
      'Crée des régions symétriques par rotation autour des points.';

  @override
  String get game62Description =>
      'Colorie les cases en noir ou blanc ; chaque couleur reste d\'un seul tenant.';

  @override
  String get game63Description =>
      'Trouve comment les dominos sont placés dans la grille.';

  @override
  String get game64Description =>
      'Trace une boucle qui respecte les cercles blancs et noirs.';

  @override
  String get game65Description =>
      'Noircis des cases sans bloquer l\'eau ; les indices des coins décident.';

  @override
  String get game66Description =>
      'Forme des îles rectangulaires contenant chacune un nombre égal à leur taille.';

  @override
  String get game67Description =>
      'Place des triangles pour former des rectangles blancs.';

  @override
  String get game68Description =>
      'Fais glisser des blocs pour compléter des lignes sur une grille 10×10.';

  @override
  String get game69Description =>
      'Assemble les 7 pièces pour remplir une silhouette.';

  @override
  String get game70Description => 'Range les 12 pentaminos dans un rectangle.';

  @override
  String get game71Description =>
      'Verse le liquide pour trier chaque tube par couleur.';

  @override
  String get game72Description =>
      'Trie des tubes de 4 couches de liquide coloré.';

  @override
  String get game73Description =>
      'Déplace les boules pour trier chaque tube par couleur.';

  @override
  String get game74Description =>
      'Saute les pions jusqu\'à n\'en laisser qu\'un au centre.';

  @override
  String get game75Description =>
      'Variante du solitaire sur plateau en losange.';

  @override
  String get game76Description =>
      'Déplace les voitures pour sortir la voiture rouge des bouchons.';

  @override
  String get game77Description =>
      'Fais glisser les blocs pour libérer la pièce de sortie.';

  @override
  String get game78Description => 'Fais sortir les voitures du parking.';

  @override
  String get game79Description =>
      'Tourne les pièces pour que tous les bords correspondent.';

  @override
  String get game80Description =>
      'Place des miroirs pour diriger le laser vers les cibles.';

  @override
  String get game81Description =>
      'Déduis les miroirs cachés d\'après l\'entrée et la sortie du laser.';

  @override
  String get game82Description =>
      'Retire des nombres pour que lignes et colonnes atteignent leur somme sans doublon.';

  @override
  String get game83Description => 'Sudoku aux régions de formes irrégulières.';

  @override
  String get game84Description =>
      'Sudoku où les chiffres d\'une flèche font la somme de son cercle.';

  @override
  String get game85Description => 'Sudoku avec des sommes par cages.';

  @override
  String get game86Description =>
      'Place N reines sans qu\'aucune n\'en attaque une autre.';

  @override
  String get game87Description =>
      'Visite chaque case une seule fois avec le cavalier.';

  @override
  String get game88Description =>
      'Colorie une carte avec 4 couleurs, sans voisins identiques.';

  @override
  String get game89Description =>
      'Trace toutes les arêtes une seule fois sans lever le crayon.';

  @override
  String get game90Description =>
      'Trouve 3 cartes dont chaque caractéristique est identique partout ou différente partout.';

  @override
  String get game91Description =>
      'Utilise 4 nombres et des opérations pour obtenir 24.';

  @override
  String get game92Description =>
      'Combine 6 nombres pour atteindre une cible à 3 chiffres.';

  @override
  String get game93Description => 'Devine le terme suivant d\'une suite.';

  @override
  String get game94Description =>
      'Touche l\'élément qui ne va pas avec les autres.';

  @override
  String get game95Description =>
      'Mémorise un tracé sur la grille de points et reproduis-le.';

  @override
  String get game96Description => 'Repère la forme correctement tournée.';

  @override
  String get game97Description =>
      'Touche la couleur de l\'encre, pas celle que le mot écrit.';

  @override
  String get game98Description => 'Touche l\'éclair le plus vite possible.';

  @override
  String get game99Description =>
      'Déchiffre des phrases codées par substitution.';

  @override
  String get game100Description =>
      'Fais rouler une bille dans le labyrinthe en glissant le doigt.';

  @override
  String get commonScore => 'Score';

  @override
  String get commonBest => 'Record';

  @override
  String get commonKeepPlaying => 'Continuer';

  @override
  String get commonNoMovesLeft => 'Plus aucun coup possible';

  @override
  String commonFinalScore(Object score) {
    return 'Score final : $score';
  }

  @override
  String get commonBoardSize => 'Taille de la grille';

  @override
  String get commonDifficulty => 'Difficulté';

  @override
  String get commonEasy => 'Facile';

  @override
  String get commonMedium => 'Moyen';

  @override
  String get commonHard => 'Difficile';

  @override
  String get commonTime => 'Temps';

  @override
  String get commonMoves => 'Coups';

  @override
  String get commonLevel => 'Niveau';

  @override
  String get commonPause => 'Pause';

  @override
  String get commonPlay => 'Jouer';

  @override
  String get commonStart => 'Commencer';

  @override
  String get commonGameOver => 'Partie terminée';

  @override
  String get commonYouWin => 'Tu as gagné !';

  @override
  String get commonDrawBoardFull => 'Match nul : la grille est pleine';

  @override
  String commonCellAt(Object col, Object row) {
    return 'Ligne $row, colonne $col';
  }

  @override
  String commonCellState(Object cell, Object state) {
    return '$cell, $state';
  }

  @override
  String get commonEmpty => 'vide';

  @override
  String commonSolvedInTime(Object time) {
    return 'Résolu en $time';
  }

  @override
  String commonSolvedInMoves(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Résolu en $count coups',
      one: 'Résolu en $count coup',
    );
    return '$_temp0';
  }

  @override
  String get commonShowHint => 'Afficher un indice';

  @override
  String get commonRetryPuzzle => 'Recommencer ce puzzle';

  @override
  String get commonErase => 'Effacer';

  @override
  String get commonDelete => 'Supprimer';

  @override
  String get commonYou => 'Toi';

  @override
  String get commonAi => 'IA';

  @override
  String get commonAiDifficulty => 'Difficulté de l\'IA';

  @override
  String get commonAiThinking => 'L\'IA réfléchit…';

  @override
  String get commonTapNewGame => 'Touche « Nouvelle partie » pour rejouer.';

  @override
  String get commonMistakes => 'Erreurs';

  @override
  String get commonSolved => 'Résolus';

  @override
  String get commonStreak => 'Série';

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
    return '$size×$size — plus facile';
  }

  @override
  String commonGridSizeHarder(Object size) {
    return '$size×$size — plus difficile';
  }

  @override
  String get g01Objective =>
      'Fusionne les tuiles pour obtenir une tuile de 2048.';

  @override
  String get g01Rule1 =>
      'Glisse le doigt (ou utilise les flèches) pour pousser toutes les tuiles dans une direction.';

  @override
  String get g01Rule2 =>
      'Deux tuiles identiques fusionnent en une tuile de valeur double.';

  @override
  String get g01Rule3 =>
      'Un nouveau 2 ou 4 apparaît après chaque coup qui change la grille.';

  @override
  String get g01Rule4 =>
      'La partie se termine quand la grille est pleine et qu\'aucune fusion n\'est possible.';

  @override
  String get g01Tip1 =>
      'Garde ta plus grosse tuile dans un coin et construis une rangée vers elle.';

  @override
  String get g01Tip2 =>
      'Évite de glisser dans le sens qui éloignerait ta plus grosse tuile.';

  @override
  String g01Reached(Object tile) {
    return 'Tu as atteint $tile !';
  }

  @override
  String get g01KeepGoing => 'Continue pour un meilleur score.';

  @override
  String g01Board(Object size, Object target) {
    return '$size×$size jusqu\'à $target';
  }

  @override
  String g01BoardHarder(Object size, Object target) {
    return '$size×$size jusqu\'à $target — plus difficile';
  }

  @override
  String g01BoardRoomier(Object size, Object target) {
    return '$size×$size jusqu\'à $target — plus d\'espace';
  }

  @override
  String get g01Footer => 'Glisse pour déplacer les tuiles.';

  @override
  String get g02Objective =>
      'Remplis chaque case vide pour que chaque ligne, colonne et bloc 3×3 contienne les chiffres 1 à 9 une seule fois.';

  @override
  String get g02Rule1 =>
      'Touche une case pour la choisir, puis un chiffre pour la remplir.';

  @override
  String get g02Rule2 =>
      'Touche à nouveau le même chiffre — ou la touche Effacer — pour vider une case.';

  @override
  String get g02Rule3 =>
      'Les indices de départ sont en gras et ne peuvent pas être modifiés.';

  @override
  String get g02Rule4 =>
      'Les chiffres en double sont mis en évidence pour repérer facilement les erreurs.';

  @override
  String get g02Tip1 =>
      'Cherche les lignes, colonnes ou blocs qui ont déjà huit chiffres.';

  @override
  String get g02Tip2 =>
      'Si tu bloques, utilise un indice : il remplit correctement une case.';

  @override
  String get g02RevealCell => 'Révéler une case';

  @override
  String g02CellsLeft(Object count) {
    return 'Reste $count';
  }

  @override
  String g02HintsUsed(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count indices utilisés — résous sans indice pour battre un record.',
      one: '$count indice utilisé — résous sans indice pour battre un record.',
    );
    return '$_temp0';
  }

  @override
  String get g03Objective =>
      'Révèle toutes les cases qui ne cachent pas de mine.';

  @override
  String get g03Rule1 =>
      'Touche une case pour la révéler. Le premier coup est toujours sans danger.';

  @override
  String get g03Rule2 =>
      'Un nombre indique combien de mines touchent cette case.';

  @override
  String get g03Rule3 =>
      'Appuie longuement sur une case pour signaler une mine probable.';

  @override
  String get g03Rule4 =>
      'Touche un nombre révélé dont toutes les mines sont signalées pour dégager le reste.';

  @override
  String get g03Rule5 => 'Si tu révèles une mine, la manche est perdue.';

  @override
  String get g03Tip1 =>
      'Commence au milieu : le premier coup dégage toujours toute une zone.';

  @override
  String get g03Tip2 =>
      'Un « 1 » qui touche une seule case cachée signifie que cette case est une mine.';

  @override
  String g03ClearedIn(Object time) {
    return 'Déminé en $time';
  }

  @override
  String get g03HitMine => 'Tu as touché une mine';

  @override
  String get g03MinesShown => 'Les mines restantes sont affichées en rouge.';

  @override
  String get g03Mines => 'Mines';

  @override
  String get g03Reveal => 'Révéler';

  @override
  String get g03Flag => 'Drapeau';

  @override
  String get g03Flagged => 'signalée';

  @override
  String get g03Hidden => 'cachée';

  @override
  String get g03Mine => 'mine';

  @override
  String get g04Objective => 'Mange le plus possible sans te cogner.';

  @override
  String get g04Rule1 =>
      'Glisse le doigt, ou utilise les flèches, pour diriger le serpent.';

  @override
  String get g04Rule2 =>
      'Chaque morceau rapporte 10 points et allonge le serpent.';

  @override
  String get g04Rule3 => 'Le serpent accélère en grandissant.';

  @override
  String get g04Rule4 =>
      'Heurter un mur ou ton propre corps met fin à la partie.';

  @override
  String get g04Tip1 =>
      'Tu peux suivre ta queue sans danger : elle se déplace à temps.';

  @override
  String get g04Tip2 => 'Au début, longe les bords et garde le centre libre.';

  @override
  String get g04Perfect => 'Partie parfaite : tu as rempli la grille !';

  @override
  String g04LengthScore(Object length, Object score) {
    return 'Longueur $length · Score $score';
  }

  @override
  String get g04Length => 'Longueur';

  @override
  String get g04FooterRunning => 'Glisse pour diriger.';

  @override
  String get g04FooterIdle => 'Glisse ou appuie sur Jouer pour commencer.';

  @override
  String get g05Objective =>
      'Efface un maximum de lignes avant que la pile atteigne le haut.';

  @override
  String get g05Rule1 =>
      'Glisse à gauche ou à droite pour déplacer la pièce ; touche pour la tourner.';

  @override
  String get g05Rule2 =>
      'Glisse vers le bas pour faire tomber la pièce d\'un coup.';

  @override
  String get g05Rule3 =>
      'Remplis une ligne entière pour l\'effacer et marquer des points.';

  @override
  String get g05Rule4 =>
      'Effacer plusieurs lignes d\'un coup rapporte bien plus.';

  @override
  String get g05Rule5 =>
      'Toutes les dix lignes, le niveau monte et les pièces tombent plus vite.';

  @override
  String get g05Tip1 => 'Le contour pâle montre où la pièce va atterrir.';

  @override
  String get g05Tip2 =>
      'Mets de côté une pièce que tu ne peux pas encore placer et reprends-la plus tard.';

  @override
  String get g05Tip3 =>
      'Garde une colonne libre pour qu\'une pièce longue efface quatre lignes d\'un coup.';

  @override
  String get g05Lines => 'Lignes';

  @override
  String get g05ToppedOut => 'La pile a atteint le haut';

  @override
  String g05LinesLevel(Object level, Object lines) {
    return 'Lignes : $lines · Niveau : $level';
  }

  @override
  String get g05FieldRunning =>
      'Zone de jeu. Touche pour tourner ; glisse pour déplacer ou lâcher.';

  @override
  String get g05FieldIdle => 'Zone de jeu. Touche pour commencer.';

  @override
  String get g05Hold => 'Réserve';

  @override
  String get g05Next => 'Suivante';

  @override
  String g05SlotEmpty(Object slot) {
    return '$slot : vide';
  }

  @override
  String g05SlotPiece(Object piece, Object slot) {
    return '$slot : pièce $piece';
  }

  @override
  String get g05MoveLeft => 'Vers la gauche';

  @override
  String get g05Rotate => 'Tourner';

  @override
  String get g05HardDrop => 'Chute directe';

  @override
  String get g05MoveRight => 'Vers la droite';

  @override
  String get g06Objective =>
      'Fais glisser les tuiles jusqu\'à lire 1 à 15, avec le trou en dernier.';

  @override
  String get g06Rule1 =>
      'Touche une tuile dans la même ligne ou colonne que le trou.';

  @override
  String get g06Rule2 =>
      'Toute la ligne ou colonne entre la tuile et le trou glisse d\'un coup.';

  @override
  String get g06Rule3 => 'Les tuiles déjà bien placées sont mises en évidence.';

  @override
  String get g06Tip1 =>
      'Range d\'abord la ligne du haut, puis la colonne de gauche, et avance vers l\'intérieur.';

  @override
  String get g06Tip2 => 'Chaque grille proposée a forcément une solution.';

  @override
  String get g06Placed => 'Placées';

  @override
  String get g06Footer => 'Touche une tuile en relief pour la faire glisser.';

  @override
  String g06Tile(Object col, Object row, Object value) {
    return 'Tuile $value, ligne $row, colonne $col';
  }

  @override
  String g06TileMovable(Object col, Object row, Object value) {
    return 'Tuile $value, ligne $row, colonne $col, déplaçable';
  }

  @override
  String get g07Objective => 'Aligne quatre de tes jetons avant l\'IA.';

  @override
  String get g07Rule1 => 'Touche une colonne pour y lâcher un jeton.';

  @override
  String get g07Rule2 => 'Les jetons s\'empilent de bas en haut.';

  @override
  String get g07Rule3 =>
      'Quatre alignés gagnent : en ligne, en colonne ou en diagonale.';

  @override
  String get g07Rule4 =>
      'Si la grille se remplit sans alignement, c\'est un match nul.';

  @override
  String get g07Tip1 =>
      'La colonne centrale fait partie du plus grand nombre d\'alignements gagnants.';

  @override
  String get g07Tip2 => 'Guette le coup qui te donne deux menaces à la fois.';

  @override
  String get g07FourInRow => 'Quatre alignés.';

  @override
  String get g07AiWins => 'L\'IA gagne';

  @override
  String get g07TryCentre => 'Essaie la colonne centrale la prochaine fois.';

  @override
  String get g07YourTurn => 'À toi : touche une colonne pour lâcher un jeton.';

  @override
  String g07ColumnDrop(Object col) {
    return 'Colonne $col, touche pour lâcher';
  }

  @override
  String g07ColumnFull(Object col) {
    return 'Colonne $col, pleine';
  }

  @override
  String get g08Objective => 'Noircis les cases qui forment l\'image cachée.';

  @override
  String get g08Rule1 =>
      'Les nombres à côté d\'une ligne ou colonne donnent, dans l\'ordre, les blocs de cases pleines.';

  @override
  String get g08Rule2 =>
      'L\'indice « 3 1 » signifie trois cases pleines, au moins un vide, puis une pleine.';

  @override
  String get g08Rule3 =>
      'Touche une case pour la noircir ; touche-la encore pour la vider.';

  @override
  String get g08Rule4 =>
      'Utilise le mode croix pour noter les cases que tu sais vides.';

  @override
  String get g08Rule5 => 'Un indice s\'estompe quand la ligne le respecte.';

  @override
  String get g08Tip1 =>
      'Commence par les plus grands indices : ils ont le moins de positions possibles.';

  @override
  String get g08Tip2 =>
      'Chaque puzzle se résout par déduction ; inutile de deviner.';

  @override
  String get g08ClearMarks => 'Effacer les marques';

  @override
  String get g08Left => 'Restantes';

  @override
  String get g08Complete => 'Image terminée !';

  @override
  String get g08NoMistakes => 'Résolu sans la moindre erreur.';

  @override
  String g08MistakesAlongTheWay(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count erreurs en route.',
      one: '$count erreur en route.',
    );
    return '$_temp0';
  }

  @override
  String get g08Fill => 'Remplir';

  @override
  String get g08Cross => 'Croix';

  @override
  String get g08Filled => 'noircie';

  @override
  String get g08Crossed => 'barrée';

  @override
  String get g09Objective =>
      'Devine le mot caché de cinq lettres en six essais.';

  @override
  String get g09Rule1 =>
      'Tape un mot de cinq lettres et appuie sur Entrée pour le valider.';

  @override
  String get g09Rule2 => 'Une case verte : la lettre est juste et bien placée.';

  @override
  String get g09Rule3 =>
      'Une case jaune : la lettre est dans le mot, mais ailleurs.';

  @override
  String get g09Rule4 =>
      'Une case grise : la lettre n\'est pas du tout dans le mot.';

  @override
  String get g09Rule5 =>
      'Le clavier se colore à mesure que tu découvres chaque lettre.';

  @override
  String get g09Rule6 =>
      'Mode difficile (la flamme, avant ton premier essai) : tu dois utiliser chaque indice déjà vu — les lettres vertes restent en place, les jaunes doivent figurer.';

  @override
  String get g09Tip1 =>
      'Commence par un mot riche en voyelles et en consonnes courantes.';

  @override
  String get g09Tip2 =>
      'Une lettre répétée n\'est marquée qu\'autant de fois qu\'elle figure dans la réponse.';

  @override
  String get g09HardOn =>
      'Mode difficile : les indices révélés sont obligatoires';

  @override
  String get g09HardOff => 'Mode difficile désactivé';

  @override
  String get g09TooShort => 'Pas assez de lettres';

  @override
  String get g09NotAWord => 'Absent de la liste de mots';

  @override
  String get g09RoundOver => 'La manche est terminée';

  @override
  String get g09UseHints => 'Utilise les indices';

  @override
  String g09MustPlace(Object letter, Object position) {
    return 'La lettre $position doit être $letter.';
  }

  @override
  String g09MustContain(Object letter) {
    return 'Le mot doit contenir $letter.';
  }

  @override
  String g09SolvedIn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Trouvé en $count essais',
      one: 'Trouvé en $count essai',
    );
    return '$_temp0';
  }

  @override
  String g09StreakValue(Object count) {
    return 'Série : $count';
  }

  @override
  String get g09NextWord => 'Mot suivant';

  @override
  String g09WordWas(Object word) {
    return 'Le mot était $word';
  }

  @override
  String get g09StreakReset => 'Ta série repart à zéro.';

  @override
  String get g09TryAnother => 'Essayer un autre';

  @override
  String get g09HardModeOnTooltip => 'Mode difficile activé';

  @override
  String get g09HardModeTooltip => 'Mode difficile (avant ton premier essai)';

  @override
  String get g09Tries => 'Essais';

  @override
  String get g09Correct => 'juste';

  @override
  String get g09WrongPlace => 'mal placée';

  @override
  String get g09NotInWord => 'absente';

  @override
  String get g09NotSubmitted => 'non validée';

  @override
  String get g09Enter => 'ENTRÉE';

  @override
  String get g10Objective => 'Éteins toutes les lumières.';

  @override
  String get g10Rule1 =>
      'Toucher une lumière l\'inverse, elle et ses quatre voisines.';

  @override
  String get g10Rule2 => 'Les voisines en diagonale ne changent pas.';

  @override
  String get g10Rule3 => 'Toucher deux fois la même lumière annule l\'effet.';

  @override
  String get g10Rule4 => 'Chaque puzzle proposé a une solution.';

  @override
  String get g10Tip1 =>
      'Descends ligne par ligne : éteins la ligne du haut, puis sers-toi de celle du dessous.';

  @override
  String get g10Tip2 =>
      'L\'ordre ne compte pas : seulement quelles lumières tu touches, et combien de fois.';

  @override
  String get g10Lit => 'Allumées';

  @override
  String g10AllOut(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tout est éteint en $count coups',
      one: 'Tout est éteint en $count coup',
    );
    return '$_temp0';
  }

  @override
  String get g10Footer =>
      'Touche une lumière pour l\'inverser avec ses voisines.';

  @override
  String get g10On => 'allumée';

  @override
  String get g10Off => 'éteinte';
}
