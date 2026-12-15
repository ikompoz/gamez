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
  String commonCellAt(Object row, Object col) {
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
  String commonLevelWithSize(Object level, Object rows, Object cols) {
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
  String g05LinesLevel(Object lines, Object level) {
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
  String g05SlotPiece(Object slot, Object piece) {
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
  String g06Tile(Object value, Object row, Object col) {
    return 'Tuile $value, ligne $row, colonne $col';
  }

  @override
  String g06TileMovable(Object value, Object row, Object col) {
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
  String g09MustPlace(Object position, Object letter) {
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

  @override
  String get commonColorBlue => 'Bleu';

  @override
  String get commonColorYellow => 'Jaune';

  @override
  String get commonColorGreen => 'Vert';

  @override
  String get commonColorRed => 'Rouge';

  @override
  String get commonColorPurple => 'Violet';

  @override
  String get commonColorCyan => 'Cyan';

  @override
  String get commonColorPink => 'Rose';

  @override
  String get commonColorOrange => 'Orange';

  @override
  String get commonColorLime => 'Vert citron';

  @override
  String get commonColorNavy => 'Bleu marine';

  @override
  String get commonNormal => 'Normal';

  @override
  String get commonUndo => 'Annuler';

  @override
  String get commonRestart => 'Recommencer';

  @override
  String get commonNewPuzzle => 'Nouveau puzzle';

  @override
  String get commonNextPuzzle => 'Puzzle suivant';

  @override
  String get commonNextLevel => 'Niveau suivant';

  @override
  String get commonPlayAgain => 'Rejouer';

  @override
  String get commonChooseLevel => 'Choisir un niveau';

  @override
  String get commonPairs => 'Paires';

  @override
  String get commonFound => 'Trouvés';

  @override
  String get commonWins => 'Victoires';

  @override
  String commonBestTime(Object time) {
    return 'Meilleur temps : $time';
  }

  @override
  String get commonOutOfMoves => 'Plus de coups';

  @override
  String get commonDirUp => 'haut';

  @override
  String get commonDirDown => 'bas';

  @override
  String get commonDirLeft => 'gauche';

  @override
  String get commonDirRight => 'droite';

  @override
  String get g11Objective =>
      'Trouvez le code secret de quatre couleurs en dix essais maximum.';

  @override
  String get g11Rule1 =>
      'Touchez un emplacement pour le choisir, puis une couleur pour la placer.';

  @override
  String get g11Rule2 => 'Validez quand les quatre emplacements sont remplis.';

  @override
  String get g11Rule3 =>
      'Un pion plein signifie une bonne couleur à la bonne place.';

  @override
  String get g11Rule4 =>
      'Un pion creux signifie une bonne couleur à la mauvaise place.';

  @override
  String get g11Rule5 =>
      'La position des pions n\'indique pas à quel emplacement ils correspondent.';

  @override
  String get g11Tip1 =>
      'Commencez par trouver quelles couleurs sont présentes, puis placez-les.';

  @override
  String get g11Tip2 =>
      'Un indice remplit un essai compatible avec tout ce que vous savez déjà.';

  @override
  String g11LevelOption(Object level, Object colors) {
    return '$level · $colors couleurs';
  }

  @override
  String get g11SuggestGuess => 'Suggérer un essai';

  @override
  String get g11Tries => 'Essais';

  @override
  String g11Cracked(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Code trouvé en $count essais',
      one: 'Code trouvé en $count essai',
    );
    return '$_temp0';
  }

  @override
  String get g11OutOfGuesses => 'Plus d\'essais';

  @override
  String g11CodeWas(Object code) {
    return 'Le code était $code.';
  }

  @override
  String get g11EmptySlot => 'Emplacement vide';

  @override
  String get g11FilledSlot => 'Emplacement rempli';

  @override
  String g11Feedback(Object exact, Object misplaced) {
    return '$exact bien placés, $misplaced mal placés';
  }

  @override
  String get g11Submit => 'Valider l\'essai';

  @override
  String get g12Objective =>
      'Inondez tout le plateau d\'une seule couleur avant d\'épuiser vos coups.';

  @override
  String get g12Rule1 => 'Votre zone commence dans le coin supérieur gauche.';

  @override
  String get g12Rule2 =>
      'Choisissez une couleur pour repeindre toute votre zone.';

  @override
  String get g12Rule3 =>
      'Les cases voisines de cette couleur rejoignent votre zone.';

  @override
  String get g12Rule4 =>
      'Les cases se relient en haut, en bas, à gauche et à droite, jamais en diagonale.';

  @override
  String get g12Tip1 =>
      'Chaque pastille indique combien de cases elle vous ferait gagner.';

  @override
  String get g12Tip2 =>
      'Le plus gros gain immédiat n\'est pas toujours le meilleur coup à long terme.';

  @override
  String get g12PlayBestMove => 'Jouer le meilleur coup';

  @override
  String get g12Claimed => 'Conquis';

  @override
  String g12Flooded(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Inondé en $count coups',
      one: 'Inondé en $count coup',
    );
    return '$_temp0';
  }

  @override
  String g12ToSpare(Object count) {
    return '$count en réserve.';
  }

  @override
  String g12ClaimedPercent(Object percent) {
    return '$percent % conquis.';
  }

  @override
  String get g12CurrentColour => 'Couleur actuelle';

  @override
  String g12Gains(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Gagne $count cases',
      one: 'Gagne $count case',
    );
    return '$_temp0';
  }

  @override
  String get g13Objective =>
      'Reliez chaque paire de points identiques et remplissez toutes les cases.';

  @override
  String get g13Rule1 =>
      'Faites glisser d\'un point à son partenaire pour tracer un tuyau.';

  @override
  String get g13Rule2 =>
      'Les tuyaux ne se croisent pas : tracer sur un autre le raccourcit.';

  @override
  String get g13Rule3 =>
      'Revenez en arrière sur un tuyau pour en effacer une partie.';

  @override
  String get g13Rule4 =>
      'Le puzzle n\'est résolu que si toutes les cases sont couvertes.';

  @override
  String get g13Tip1 =>
      'Commencez par les points dans les coins et sur les bords : ils ont moins de chemins.';

  @override
  String get g13Tip2 =>
      'Si une seule couleur peut atteindre une case, cette couleur doit l\'utiliser.';

  @override
  String get g13ClearAll => 'Effacer tous les tuyaux';

  @override
  String get g13Filled => 'Remplies';

  @override
  String get g13Won => 'Tous les tuyaux sont reliés';

  @override
  String g13WonDetail(Object count) {
    return 'Plateau rempli avec $count couleurs.';
  }

  @override
  String get g13Hint => 'Faites glisser d\'un point vers son partenaire.';

  @override
  String get g14Objective => 'Poussez chaque caisse sur une case cible.';

  @override
  String get g14Rule1 =>
      'Balayez, ou utilisez les flèches du clavier, pour marcher.';

  @override
  String get g14Rule2 => 'Marcher contre une caisse la pousse d\'une case.';

  @override
  String get g14Rule3 =>
      'Vous ne pouvez que pousser, jamais tirer, et une seule caisse à la fois.';

  @override
  String get g14Rule4 =>
      'Une caisse avec des murs sur deux côtés voisins ne bouge plus jamais.';

  @override
  String get g14Tip1 =>
      'Une caisse poussée dans un coin est bloquée ; le jeu vous préviendra.';

  @override
  String get g14Tip2 => 'Annulez librement : mieux vaut prévoir que deviner.';

  @override
  String g14Complete(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Niveau terminé en $count coups',
      one: 'Niveau terminé en $count coup',
    );
    return '$_temp0';
  }

  @override
  String g14Pushes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count poussées.',
      one: '$count poussée.',
    );
    return '$_temp0';
  }

  @override
  String get g14Stuck => 'Une caisse est bloquée dans un coin';

  @override
  String get g14StuckDetail => 'Annulez, ou recommencez le niveau.';

  @override
  String get g14Boxes => 'Caisses';

  @override
  String get g14Done => 'Réussis';

  @override
  String get g14Wall => 'mur';

  @override
  String get g14You => 'vous';

  @override
  String get g14YouOnGoal => 'vous, sur une cible';

  @override
  String get g14Box => 'caisse';

  @override
  String get g14BoxOnGoal => 'caisse, sur une cible';

  @override
  String get g14Goal => 'cible';

  @override
  String get g14Floor => 'sol';

  @override
  String get g14LevelFirstSteps => 'Premiers pas';

  @override
  String get g14LevelTwoBoxes => 'Deux caisses';

  @override
  String get g14LevelCornerStore => 'L\'épicerie du coin';

  @override
  String get g14LevelSideBySide => 'Côte à côte';

  @override
  String get g14LevelCorridor => 'Le couloir';

  @override
  String get g14LevelCrossing => 'Le croisement';

  @override
  String get g14LevelThreeInARow => 'Trois à la file';

  @override
  String get g14LevelAroundTheBlock => 'Le tour du pâté';

  @override
  String get g14LevelPantry => 'Le garde-manger';

  @override
  String get g14LevelZigZag => 'Zigzag';

  @override
  String get g14LevelFourCorners => 'Quatre coins';

  @override
  String get g14LevelWarehouse => 'L\'entrepôt';

  @override
  String get g15Objective =>
      'Faites pivoter les tuyaux pour relier chaque tuile à la source.';

  @override
  String get g15Rule1 =>
      'Touchez une tuile pour la tourner d\'un quart de tour dans le sens horaire.';

  @override
  String get g15Rule2 => 'L\'eau part du coin supérieur gauche.';

  @override
  String get g15Rule3 =>
      'Les tuyaux remplis s\'allument ; les tuyaux secs restent ternes.';

  @override
  String get g15Rule4 =>
      'Le puzzle est résolu quand chaque tuile est alimentée et qu\'aucun tuyau ne reste ouvert.';

  @override
  String get g15Tip1 =>
      'Progressez depuis la source : une tuile alimentée est réglée.';

  @override
  String get g15Tip2 =>
      'Les tuiles des coins et des bords ont moins d\'orientations possibles.';

  @override
  String get g15FixTile => 'Corriger une tuile';

  @override
  String get g15Turns => 'Rotations';

  @override
  String get g15Fed => 'Alimentées';

  @override
  String g15Won(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Réseau terminé en $count rotations',
      one: 'Réseau terminé en $count rotation',
    );
    return '$_temp0';
  }

  @override
  String get g15Hint => 'Touchez une tuile pour la faire pivoter.';

  @override
  String g15Tile(Object sides, Object state) {
    return 'ouvert vers $sides, $state';
  }

  @override
  String g15SourceTile(Object sides, Object state) {
    return 'source, ouvert vers $sides, $state';
  }

  @override
  String get g15Flowing => 'alimenté';

  @override
  String get g15Dry => 'sec';

  @override
  String get g16Objective =>
      'Répétez la séquence de couleurs. Elle s\'allonge d\'une couleur à chaque manche.';

  @override
  String get g16Rule1 => 'Regardez les boutons s\'allumer dans l\'ordre.';

  @override
  String get g16Rule2 => 'Touchez-les dans le même ordre.';

  @override
  String get g16Rule3 => 'Un mauvais bouton met fin à la partie.';

  @override
  String get g16Rule4 => 'La séquence accélère toutes les cinq manches.';

  @override
  String get g16Tip1 =>
      'Dites les couleurs à voix haute : on retient mieux un son qu\'une image.';

  @override
  String get g16Tip2 =>
      'Découpez les longues séquences en paires plutôt que d\'apprendre une liste.';

  @override
  String get g16PressStart => 'Appuyez sur Commencer pour jouer';

  @override
  String get g16Watch => 'Regardez la séquence…';

  @override
  String g16YourTurn(Object count) {
    return 'À vous : encore $count';
  }

  @override
  String g16Reached(Object level) {
    return 'Vous avez atteint le niveau $level';
  }

  @override
  String g16Lit(Object color) {
    return '$color, allumé';
  }

  @override
  String get g17Objective =>
      'Trouvez toutes les paires en un minimum de coups.';

  @override
  String get g17Rule1 => 'Touchez une carte pour la retourner.';

  @override
  String get g17Rule2 =>
      'Retournez deux cartes : si elles sont identiques, elles restent visibles.';

  @override
  String get g17Rule3 => 'Sinon, elles se retournent toutes les deux.';

  @override
  String get g17Rule4 => 'Un coup correspond à deux cartes retournées.';

  @override
  String get g17Tip1 =>
      'Procédez coin par coin : on retient mieux une position qu\'un symbole.';

  @override
  String get g17Tip2 =>
      'Quand vous retournez une nouvelle carte, nommez ce qu\'elle montre et où elle est.';

  @override
  String g17Won(num count, Object time) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Toutes les paires en $count coups · $time',
      one: 'Toutes les paires en $count coup · $time',
    );
    return '$_temp0';
  }

  @override
  String get g17NewDeal => 'Nouvelle donne';

  @override
  String get g17Hint => 'Touchez deux cartes pour trouver une paire.';

  @override
  String get g17Matched => 'appariée';

  @override
  String get g17FaceUp => 'face visible';

  @override
  String get g17FaceDown => 'face cachée';

  @override
  String g17Card(Object number, Object state) {
    return 'Carte $number, $state';
  }

  @override
  String g17CardSymbol(Object number, Object state, Object symbol) {
    return 'Carte $number, $state, symbole $symbol';
  }

  @override
  String get g18Objective =>
      'Coulez les cinq navires ennemis avant que l\'ordinateur ne coule les vôtres.';

  @override
  String get g18Rule1 => 'Touchez une case de la grille ennemie pour tirer.';

  @override
  String get g18Rule2 =>
      'Une case rouge est un tir réussi, un point pâle un tir manqué.';

  @override
  String get g18Rule3 => 'Les navires font 5, 4, 3, 3 et 2 cases.';

  @override
  String get g18Rule4 =>
      'L\'ordinateur riposte après chacun de vos tirs. Choisissez sa précision dans le menu : Facile tire au hasard, Normal fouille autour d\'un tir réussi, Difficile vise là où vos navires peuvent encore être.';

  @override
  String get g18Tip1 =>
      'Balayez en quadrillage diagonal : aucun navire ne peut y échapper.';

  @override
  String get g18Tip2 =>
      'Après un tir réussi, suivez la ligne et la colonne pour trouver le reste.';

  @override
  String get g18FirstShot => 'Tirez votre premier coup.';

  @override
  String get g18YouSank => 'Vous avez coulé un navire ennemi !';

  @override
  String get g18Hit => 'Touché !';

  @override
  String get g18Miss => 'Manqué.';

  @override
  String g18TheySank(Object event) {
    return '$event Ils ont coulé un des vôtres.';
  }

  @override
  String get g18Opponent => 'Adversaire';

  @override
  String get g18AiEasy => 'Facile : tire au hasard';

  @override
  String get g18AiNormal => 'Normal : traque après un tir réussi';

  @override
  String get g18AiHard => 'Difficile : vise où les navires tiennent';

  @override
  String get g18Shots => 'Tirs';

  @override
  String get g18Enemy => 'Ennemi';

  @override
  String get g18Yours => 'Vous';

  @override
  String g18Won(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Flotte ennemie détruite en $count tirs',
      one: 'Flotte ennemie détruite en $count tir',
    );
    return '$_temp0';
  }

  @override
  String get g18Lost => 'Votre flotte a été coulée';

  @override
  String get g18NewBattle => 'Nouvelle bataille';

  @override
  String get g18EnemyWaters => 'Eaux ennemies';

  @override
  String get g18TapToFire => 'Touchez pour tirer';

  @override
  String get g18YourFleet => 'Votre flotte';

  @override
  String get g18IncomingFire => 'Tirs ennemis';

  @override
  String get g18HitCell => 'touché';

  @override
  String g18HitSunk(Object ship) {
    return 'touché, $ship coulé';
  }

  @override
  String get g18MissCell => 'manqué';

  @override
  String get g18Unknown => 'inconnu';

  @override
  String get g18Carrier => 'Porte-avions';

  @override
  String get g18Battleship => 'Cuirassé';

  @override
  String get g18Cruiser => 'Croiseur';

  @override
  String get g18Submarine => 'Sous-marin';

  @override
  String get g18Destroyer => 'Destroyer';

  @override
  String get g19Objective => 'Devinez le mot caché lettre par lettre.';

  @override
  String get g19Rule1 => 'Touchez une lettre pour la proposer.';

  @override
  String get g19Rule2 =>
      'Les bonnes lettres apparaissent partout où elles figurent.';

  @override
  String get g19Rule3 =>
      'Chaque mauvaise lettre dessine une partie de plus du personnage.';

  @override
  String get g19Rule4 => 'Six erreurs et la manche est perdue.';

  @override
  String get g19Tip1 =>
      'Commencez par les voyelles : chaque mot en a au moins une.';

  @override
  String get g19Tip2 =>
      'La catégorie est un vrai indice : servez-vous-en pour cibler.';

  @override
  String get g19WordLength => 'Longueur du mot';

  @override
  String get g19AnyLength => 'Toute longueur';

  @override
  String get g19Easy => 'Facile : 8 lettres ou plus';

  @override
  String get g19Medium => 'Moyen : 7 lettres';

  @override
  String get g19Hard => 'Difficile : 6 lettres ou moins';

  @override
  String get g19Lives => 'Vies';

  @override
  String g19YouGot(Object word) {
    return 'Vous avez trouvé « $word »';
  }

  @override
  String g19WordWas(Object word) {
    return 'Le mot était « $word »';
  }

  @override
  String get g19NextWord => 'Mot suivant';

  @override
  String g19WordLabel(Object letters) {
    return 'Mot : $letters';
  }

  @override
  String get g19Blank => 'vide';

  @override
  String get g19NotTried => 'pas encore essayée';

  @override
  String get g19Correct => 'correcte';

  @override
  String get g19Wrong => 'incorrecte';

  @override
  String g19WrongGuesses(Object count, Object max) {
    return '$count erreurs sur $max';
  }

  @override
  String get g19TopicAnimals => 'Animaux';

  @override
  String get g19TopicFood => 'Nourriture et boissons';

  @override
  String get g19TopicPlaces => 'Lieux';

  @override
  String get g19TopicScience => 'Sciences';

  @override
  String get g19TopicSport => 'Sports et jeux';

  @override
  String get g19TopicArt => 'Musique et art';

  @override
  String get g19TopicEveryday => 'Quotidien';

  @override
  String get g20Objective => 'Trouvez tous les mots cachés dans la grille.';

  @override
  String get g20Rule1 =>
      'Les mots vont dans tous les sens, y compris à l\'envers et en diagonale, sauf en Facile, où ils vont seulement de gauche à droite ou vers le bas.';

  @override
  String get g20Rule2 =>
      'Choisissez Facile (10×10), Normal (12×12) ou Difficile (14×14) dans le menu.';

  @override
  String get g20Rule3 =>
      'Faites glisser de la première à la dernière lettre pour valider un mot.';

  @override
  String get g20Rule4 =>
      'Les mots trouvés sont surlignés et rayés de la liste.';

  @override
  String get g20Rule5 =>
      'Le puzzle est terminé quand tous les mots sont trouvés.';

  @override
  String get g20Tip1 =>
      'Cherchez d\'abord les lettres rares : elles réduisent vite les possibilités.';

  @override
  String get g20Tip2 =>
      'Vérifiez les diagonales : ce sont les plus faciles à manquer.';

  @override
  String g20LevelOption(Object level, Object size, Object count) {
    return '$level : $size×$size, $count mots';
  }

  @override
  String g20LevelOptionForwards(Object level, Object size, Object count) {
    return '$level : $size×$size, $count mots, dans le sens de lecture';
  }

  @override
  String g20Won(Object time) {
    return 'Tous les mots trouvés en $time';
  }

  @override
  String g20LetterFound(Object letter) {
    return '$letter, trouvé';
  }

  @override
  String get commonConflict => 'conflit';

  @override
  String commonDigit(Object digit) {
    return 'Chiffre $digit';
  }

  @override
  String get commonNewBoard => 'Nouvelle grille';

  @override
  String get commonNeeded => 'Requis';

  @override
  String get commonFilled => 'Remplies';

  @override
  String get commonUndecided => 'indécise';

  @override
  String get commonCrossed => 'barrée';

  @override
  String get commonTarget => 'Objectif';

  @override
  String get g22Objective =>
      'Faites glisser les tuiles jusqu\'à lire 1 à 8, le trou en dernier.';

  @override
  String get g22Rule1 =>
      'Touchez une tuile à côté du trou pour la glisser dedans.';

  @override
  String get g22Rule2 =>
      'Les tuiles plus loin sur la ligne ou la colonne glissent ensemble.';

  @override
  String get g22Rule3 => 'Chaque partie a forcément une solution.';

  @override
  String get g22Tip1 =>
      'Finissez d\'abord la ligne du haut, puis la colonne de gauche : il reste un puzzle 2×2.';

  @override
  String get g22Tip2 =>
      'L\'objectif indique le nombre minimal de coups depuis votre grille de départ.';

  @override
  String get g22Perfect => 'Parfait : résolu avec le moins de coups possible';

  @override
  String g22Solved(num count, Object best) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Résolu en $count coups (le minimum était $best)',
      one: 'Résolu en $count coup (le minimum était $best)',
    );
    return '$_temp0';
  }

  @override
  String get g22Hint => 'Touchez une tuile à côté du trou.';

  @override
  String get g22Gap => 'Trou';

  @override
  String g22Tile(Object value, Object row, Object col) {
    return 'Tuile $value, ligne $row, colonne $col';
  }

  @override
  String get g22InPlace => 'à sa place';

  @override
  String get g22CanMove => 'déplaçable';

  @override
  String get g23Objective =>
      'Remplissez chaque case blanche avec 1 à 9 pour que chaque bloc fasse la somme indiquée.';

  @override
  String get g23Rule1 =>
      'L\'indice au-dessus de la diagonale est la somme du bloc à sa droite.';

  @override
  String get g23Rule2 =>
      'L\'indice sous la diagonale est la somme du bloc en dessous.';

  @override
  String get g23Rule3 => 'Aucun chiffre ne se répète dans un même bloc.';

  @override
  String get g23Rule4 => 'Touchez une case, puis un chiffre pour le placer.';

  @override
  String get g23Tip1 =>
      'Commencez par les blocs courts aux sommes extrêmes : 3 sur deux cases ne peut être que 1 et 2.';

  @override
  String get g23Tip2 =>
      'Une case commune à deux blocs est doublement contrainte : commencez là.';

  @override
  String get g23Reveal => 'Révéler la solution';

  @override
  String get g23Boards => 'Grilles';

  @override
  String get g23Won => 'Toutes les sommes sont justes';

  @override
  String get g23Block => 'Case noire';

  @override
  String g23Clue(Object parts) {
    return 'Indice : $parts';
  }

  @override
  String g23ClueDown(Object sum) {
    return 'vers le bas $sum';
  }

  @override
  String g23ClueAcross(Object sum) {
    return 'vers la droite $sum';
  }

  @override
  String get g24Objective =>
      'Noircissez des cases pour qu\'aucun nombre ne se répète sur une ligne ou une colonne.';

  @override
  String get g24Rule1 =>
      'Touchez une fois pour noircir, encore pour entourer, encore pour effacer.';

  @override
  String get g24Rule2 =>
      'Deux cases noircies ne se touchent jamais par un côté.';

  @override
  String get g24Rule3 =>
      'Toutes les cases blanches doivent rester reliées en une seule zone.';

  @override
  String get g24Rule4 => 'Seul un nombre répété mérite d\'être noirci.';

  @override
  String get g24Tip1 =>
      'Trois nombres identiques à la suite : celui du milieu reste.';

  @override
  String get g24Tip2 =>
      'Entourer est une note pour vous : utilisez-le pour les cases qui doivent rester.';

  @override
  String get g24Repeats =>
      'Un nombre se répète encore sur une ligne ou une colonne.';

  @override
  String get g24Touching => 'Deux cases noircies se touchent.';

  @override
  String get g24NotRepeat => 'Une case noircie n\'était pas un doublon.';

  @override
  String get g24Split => 'Les cases blanches sont séparées en plusieurs zones.';

  @override
  String get g24ShadeOne => 'Noircir une case';

  @override
  String get g24Shaded => 'Noircies';

  @override
  String get g24Won => 'Plus aucun doublon sur les lignes et colonnes';

  @override
  String get g24Hint => 'Touchez une case pour la noircir.';

  @override
  String get g24ShadedState => 'noircie';

  @override
  String get g24CircledState => 'entourée';

  @override
  String get g25Objective =>
      'Coloriez la grille pour que chaque nombre soit sur une île de cette taille et que le reste forme une seule mer.';

  @override
  String get g25Rule1 =>
      'Touchez une case pour alterner : vide → mer → île → vide.';

  @override
  String get g25Rule2 =>
      'Chaque île contient exactement un nombre, égal à sa taille.';

  @override
  String get g25Rule3 => 'Les îles ne se touchent jamais par un côté.';

  @override
  String get g25Rule4 =>
      'La mer est d\'un seul tenant et ne contient aucun bloc 2×2.';

  @override
  String get g25Tip1 =>
      'Une case entre deux nombres est forcément de la mer : elle ne peut appartenir aux deux.';

  @override
  String get g25Tip2 =>
      'Commencez par les 1 : tous leurs voisins sont de la mer.';

  @override
  String get g25Pool => 'Un bloc 2×2 n\'est que de la mer.';

  @override
  String get g25SeaSplit => 'La mer est coupée en plusieurs morceaux.';

  @override
  String get g25BadIsland => 'Une île n\'a pas la bonne taille.';

  @override
  String g25Undecided(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Encore $count cases indécises.',
      one: 'Encore $count case indécise.',
    );
    return '$_temp0';
  }

  @override
  String get g25PaintOne => 'Colorier une case';

  @override
  String get g25Sea => 'Mer';

  @override
  String get g25Left => 'Restantes';

  @override
  String get g25Won => 'Toutes les îles ont la bonne taille';

  @override
  String g25IslandOf(Object size) {
    return 'île de $size';
  }

  @override
  String get g25SeaState => 'mer';

  @override
  String get g25IslandState => 'île';

  @override
  String get g26Objective =>
      'Tracez une seule boucle fermée le long des points.';

  @override
  String get g26Rule1 =>
      'Touchez entre deux points pour alterner : rien → trait → croix → rien.';

  @override
  String get g26Rule2 =>
      'Un nombre indique combien des quatre côtés de la case la boucle utilise.';

  @override
  String get g26Rule3 => 'La boucle ne se ramifie jamais et ne se croise pas.';

  @override
  String get g26Rule4 =>
      'Tous les traits doivent former une seule boucle, pas plusieurs.';

  @override
  String get g26Tip1 =>
      'Un 0 signifie qu\'aucun côté n\'est utilisé : barrez les quatre tout de suite.';

  @override
  String get g26Tip2 =>
      'Les croix sont aussi utiles que les traits : exclure un côté réduit le reste.';

  @override
  String get g26Start => 'Touchez entre deux points pour tracer un trait.';

  @override
  String get g26Branch => 'Un point a plus de deux traits.';

  @override
  String get g26WrongClue => 'Un nombre ne correspond pas à ses côtés.';

  @override
  String get g26LooseEnd => 'Le trait a une extrémité libre.';

  @override
  String get g26TwoLoops => 'Il y a plus d\'une boucle.';

  @override
  String get g26DrawOne => 'Tracer un trait';

  @override
  String get g26Lines => 'Traits';

  @override
  String get g26Won => 'Une boucle parfaite';

  @override
  String g26EdgeAcross(Object row, Object col, Object state) {
    return 'Côté horizontal depuis ligne $row, colonne $col, $state';
  }

  @override
  String g26EdgeDown(Object row, Object col, Object state) {
    return 'Côté vertical depuis ligne $row, colonne $col, $state';
  }

  @override
  String get g26Blank => 'vide';

  @override
  String get g26Line => 'trait';

  @override
  String get g27Objective =>
      'Éclairez toutes les cases blanches sans que deux ampoules s\'éclairent.';

  @override
  String get g27Rule1 =>
      'Touchez une case blanche pour alterner : vide → ampoule → croix → vide.';

  @override
  String get g27Rule2 =>
      'Une ampoule éclaire sa case et toute sa ligne et sa colonne jusqu\'à un mur.';

  @override
  String get g27Rule3 => 'Aucune ampoule ne doit en éclairer une autre.';

  @override
  String get g27Rule4 =>
      'Un mur numéroté touche exactement autant d\'ampoules.';

  @override
  String get g27Tip1 =>
      'Un 0 exclut les quatre cases voisines : barrez-les tout de suite.';

  @override
  String get g27Tip2 =>
      'Un 4 remplit les quatre ; un 3 dans un coin est presque aussi forcé.';

  @override
  String get g27SeeEachOther => 'Deux ampoules s\'éclairent l\'une l\'autre.';

  @override
  String get g27WrongClue =>
      'Un mur numéroté n\'a pas le bon nombre d\'ampoules.';

  @override
  String g27Dark(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Encore $count cases dans le noir.',
      one: 'Encore $count case dans le noir.',
    );
    return '$_temp0';
  }

  @override
  String get g27PlaceOne => 'Placer une ampoule';

  @override
  String get g27Bulbs => 'Ampoules';

  @override
  String get g27DarkPill => 'Sombres';

  @override
  String get g27Won => 'Toutes les cases sont éclairées';

  @override
  String get g27Wall => 'mur';

  @override
  String g27WallNeeding(Object count) {
    return 'mur demandant $count';
  }

  @override
  String get g27Lit => 'éclairée';

  @override
  String get g27DarkState => 'sombre';

  @override
  String get g27Bulb => 'ampoule';

  @override
  String get g28Objective =>
      'Plantez une tente à côté de chaque arbre, en respectant les nombres des lignes et colonnes.';

  @override
  String get g28Rule1 =>
      'Touchez une case pour alterner : vide → tente → herbe → vide.';

  @override
  String get g28Rule2 =>
      'Chaque tente va avec un arbre juste au-dessus, en dessous, à gauche ou à droite.';

  @override
  String get g28Rule3 => 'Deux tentes ne se touchent jamais, même par un coin.';

  @override
  String get g28Rule4 =>
      'Les nombres indiquent combien de tentes vont sur cette ligne ou colonne.';

  @override
  String get g28Tip1 =>
      'Une ligne ou colonne marquée 0 peut être remplie d\'herbe tout de suite.';

  @override
  String get g28Tip2 =>
      'Un arbre avec un seul voisin libre impose une tente à cet endroit.';

  @override
  String get g28Touching => 'Deux tentes se touchent.';

  @override
  String get g28NoPairing => 'Les tentes ne s\'apparient pas avec les arbres.';

  @override
  String get g28WrongCount =>
      'Le nombre d\'une ligne ou colonne ne correspond pas.';

  @override
  String g28Left(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Encore $count tentes à planter.',
      one: 'Encore $count tente à planter.',
    );
    return '$_temp0';
  }

  @override
  String get g28PitchOne => 'Planter une tente';

  @override
  String get g28Tents => 'Tentes';

  @override
  String get g28Trees => 'Arbres';

  @override
  String get g28Won => 'Chaque arbre a sa tente';

  @override
  String g28ColumnNeeds(num count, Object column) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'La colonne $column demande $count tentes',
      one: 'La colonne $column demande $count tente',
    );
    return '$_temp0';
  }

  @override
  String g28RowNeeds(num count, Object row) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'La ligne $row demande $count tentes',
      one: 'La ligne $row demande $count tente',
    );
    return '$_temp0';
  }

  @override
  String get g28Tree => 'arbre';

  @override
  String get g28Tent => 'tente';

  @override
  String get g28Grass => 'herbe';

  @override
  String get g29Objective =>
      'Remplissez les cases pour que chaque ligne et colonne corresponde à son indice.';

  @override
  String get g29Rule1 =>
      'Touchez une case pour alterner : inconnue → pleine → creusée → inconnue.';

  @override
  String get g29Rule2 =>
      'Un indice donne, dans l\'ordre, la longueur des blocs pleins de cette ligne.';

  @override
  String get g29Rule3 =>
      'Les blocs sont séparés par au moins une case creusée.';

  @override
  String get g29Rule4 =>
      'La forme apparaît quand chaque ligne et colonne est correcte.';

  @override
  String get g29Tip1 =>
      'Un indice égal à la longueur de la ligne la remplit entièrement.';

  @override
  String get g29Tip2 =>
      'Creuser une case est aussi utile que la remplir : cela sépare les blocs.';

  @override
  String get g29SettleOne => 'Fixer une case';

  @override
  String get g29Lines => 'Lignes';

  @override
  String get g29Won => 'La forme est correcte';

  @override
  String get g29NewShape => 'Nouvelle forme';

  @override
  String g29ToMatch(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Encore $count lignes à faire correspondre.',
      one: 'Encore $count ligne à faire correspondre.',
    );
    return '$_temp0';
  }

  @override
  String g29ColumnClue(Object column, Object runs) {
    return 'Colonne $column, indice $runs';
  }

  @override
  String g29RowClue(Object row, Object runs) {
    return 'Ligne $row, indice $runs';
  }

  @override
  String get g29Zero => 'zéro';

  @override
  String get g29FilledState => 'pleine';

  @override
  String get g29Carved => 'creusée';

  @override
  String get g30Objective =>
      'Remplissez la grille pour que chaque ligne et colonne contienne chaque chiffre une fois et que chaque cage atteigne sa cible.';

  @override
  String get g30Rule1 => 'Touchez une case, puis un chiffre pour le placer.';

  @override
  String get g30Rule2 =>
      'Une cage est le groupe entouré en gras ; son étiquette donne la cible et l\'opération.';

  @override
  String get g30Rule3 =>
      'La soustraction et la division marchent dans les deux sens.';

  @override
  String get g30Rule4 =>
      'Une cage avec un nombre seul contient simplement ce chiffre.';

  @override
  String get g30Tip1 =>
      'Les cages d\'une case sont offertes : remplissez-les d\'abord.';

  @override
  String get g30Tip2 =>
      'Une cage de deux cases avec un grand produit a souvent peu d\'options.';

  @override
  String get g30FillOne => 'Remplir une case';

  @override
  String get g30Cages => 'Cages';

  @override
  String get g30Won => 'Toutes les cages sont justes';

  @override
  String g30Holds(Object target) {
    return 'Cette case contient $target.';
  }

  @override
  String g30Makes(Object target, Object count) {
    return 'Cette cage fait $target avec $count cases.';
  }

  @override
  String g30CageAnchor(Object label) {
    return 'cage $label';
  }

  @override
  String get commonCpu => 'Ordi';

  @override
  String get commonComputerWins => 'L\'ordinateur gagne.';

  @override
  String get commonComputerThinking => 'L\'ordinateur réfléchit…';

  @override
  String get commonDraw => 'Match nul.';

  @override
  String get commonYourTurnBlack => 'À vous — vous jouez les noirs.';

  @override
  String get commonWinningLine => 'ligne gagnante';

  @override
  String get commonSelected => 'sélectionnée';

  @override
  String get commonCanMoveHere => 'déplacement possible ici';

  @override
  String get commonPuzzle => 'Puzzle';

  @override
  String get g31Objective =>
      'Trouvez quel chiffre représente chaque lettre pour que l\'addition soit juste.';

  @override
  String get g31Rule1 =>
      'Touchez une lettre, puis un chiffre pour le lui attribuer.';

  @override
  String get g31Rule2 => 'Chaque lettre prend un chiffre différent.';

  @override
  String get g31Rule3 => 'Aucun mot ne peut commencer par zéro.';

  @override
  String get g31Rule4 => 'Le puzzle est résolu quand l\'addition est juste.';

  @override
  String get g31Tip1 =>
      'La première lettre d\'un résultat plus long vaut presque toujours 1.';

  @override
  String get g31Tip2 =>
      'Commencez par la colonne de droite : elle ne reçoit aucune retenue.';

  @override
  String get g31ChoosePuzzle => 'Choisir un puzzle';

  @override
  String get g31RevealLetter => 'Révéler une lettre';

  @override
  String get g31Letters => 'Lettres';

  @override
  String g31Solved(Object puzzle) {
    return '$puzzle — résolu';
  }

  @override
  String g31PuzzleLabel(Object puzzle) {
    return 'Puzzle : $puzzle';
  }

  @override
  String get g31AssignAll =>
      'Attribuez toutes les lettres pour vérifier l\'addition.';

  @override
  String g31Correct(Object total) {
    return '$total — juste';
  }

  @override
  String g31Wrong(Object total, Object target) {
    return '$total, mais le résultat indique $target';
  }

  @override
  String g31Letter(Object letter) {
    return 'Lettre $letter';
  }

  @override
  String get g31Unassigned => 'non attribuée';

  @override
  String get g31InUse => 'déjà utilisé';

  @override
  String get g32Objective =>
      'Placez les nombres pour que chaque ligne, chaque colonne et les deux diagonales aient la même somme.';

  @override
  String get g32Rule1 => 'Touchez une case, puis un nombre pour l\'y placer.';

  @override
  String get g32Rule2 => 'Chaque nombre est utilisé une seule fois.';

  @override
  String get g32Rule3 =>
      'Les cases foncées sont données et ne peuvent pas être déplacées.';

  @override
  String get g32Rule4 =>
      'Un nombre déjà placé se déplace si vous le posez à nouveau.';

  @override
  String get g32Tip1 =>
      'Dans un 3×3, la case centrale est toujours le nombre du milieu, 5.';

  @override
  String get g32Tip2 =>
      'Une ligne pleine dont la somme est fausse s\'affiche en rouge.';

  @override
  String g32LevelOption(Object rows, Object cols, Object total) {
    return '$rows×$cols · somme $total';
  }

  @override
  String get g32FillOne => 'Remplir une case';

  @override
  String get g32Placed => 'Placés';

  @override
  String get g32Lines => 'Lignes';

  @override
  String g32Won(Object total) {
    return 'Chaque ligne fait $total';
  }

  @override
  String g32MustSum(Object total) {
    return 'Chaque ligne doit faire $total.';
  }

  @override
  String get g32Given => 'donnée';

  @override
  String get g32LineWrong => 'ligne fausse';

  @override
  String g32Number(Object number) {
    return 'Nombre $number';
  }

  @override
  String get g32PlacedState => 'placé';

  @override
  String get g33Objective =>
      'Déterminez ce que le circuit donne en sortie pour les entrées tirées.';

  @override
  String get g33Rule1 =>
      'Chaque manche tire les bits d\'entrée. Suivez-les à travers les portes.';

  @override
  String get g33Rule2 => 'Puis prédisez la sortie : touchez 0 ou 1.';

  @override
  String get g33Rule3 =>
      'Une fois votre réponse donnée, les fils s\'allument et montrent ce qui s\'est vraiment passé.';

  @override
  String g33Rule4(Object count) {
    return 'Les bonnes réponses d\'affilée forment une série. Après les $count circuits faits main vient Circuit aléatoire : un nouveau à chaque manche.';
  }

  @override
  String get g33Tip1 =>
      'Travaillez de haut en bas en notant chaque fil au passage.';

  @override
  String get g33Tip2 =>
      'NAND et NOR sont simplement AND et OR avec le résultat inversé.';

  @override
  String get g33ChooseCircuit => 'Choisir un circuit';

  @override
  String get g33RandomOption => 'Circuit aléatoire (nouveau à chaque manche)';

  @override
  String get g33RandomCircuit => 'Circuit aléatoire';

  @override
  String g33HalfAdder(Object formula) {
    return 'Retenue du demi-additionneur : $formula';
  }

  @override
  String get g33Majority => 'Majorité : au moins deux entrées valent 1';

  @override
  String g33Correct(Object value) {
    return 'Exact — la sortie vaut $value';
  }

  @override
  String g33WrongOutput(Object value, Object guess) {
    return 'La sortie vaut $value, pas $guess';
  }

  @override
  String get g33NextCircuit => 'Circuit suivant';

  @override
  String g33Depth(num count, Object depth) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Profondeur $depth · $count portes',
      one: 'Profondeur $depth · $count porte',
    );
    return '$_temp0';
  }

  @override
  String get g33Another => 'Un autre circuit';

  @override
  String get g33NewInputs => 'Nouvelles entrées, même circuit';

  @override
  String g33Input(Object name, Object value) {
    return 'Entrée $name, $value';
  }

  @override
  String g33Step(Object wire, Object gate, Object inputs) {
    return '$wire : $gate de $inputs';
  }

  @override
  String g33TwoInputs(Object a, Object b) {
    return '$a et $b';
  }

  @override
  String get g33Question => 'Que donne le circuit en sortie ?';

  @override
  String g33Answer(Object value) {
    return 'Réponse $value';
  }

  @override
  String get g33HintAnd =>
      'La sortie vaut 1 seulement si les deux entrées valent 1.';

  @override
  String get g33HintOr => 'La sortie vaut 1 dès qu\'une entrée vaut 1.';

  @override
  String get g33HintNot =>
      'La sortie est l\'inverse de A. B n\'est pas branchée.';

  @override
  String get g33HintXor => 'La sortie vaut 1 quand les entrées diffèrent.';

  @override
  String get g33HintNand =>
      'La sortie vaut 0 seulement si les deux entrées valent 1.';

  @override
  String get g33HintAndOr =>
      'Faites AND des deux premières, puis OR du résultat avec C.';

  @override
  String get g33HintAndBOrC =>
      'Faites OR des deux dernières, puis AND du résultat avec A.';

  @override
  String get g33HintNotXor =>
      'Inversez d\'abord A, puis XOR du résultat avec B.';

  @override
  String get g33HintXorNotC => 'A et B doivent différer, et C doit valoir 0.';

  @override
  String get g33HintNor => 'NOR vaut 1 seulement si ses deux entrées valent 0.';

  @override
  String get g33HintHalfAdder =>
      'A doit valoir 1, ainsi qu\'exactement une entrée parmi B et C.';

  @override
  String get g33HintMajority =>
      'La sortie vaut 1 si au moins deux des trois entrées valent 1.';

  @override
  String get g33HintRandom => 'Avancez porte par porte en notant chaque fil.';

  @override
  String get g34Objective =>
      'Retirez des objets des tas. La règle choisie décide du sort de celui qui prend le dernier.';

  @override
  String get g34Rule1 =>
      'À votre tour, retirez autant d\'objets que vous voulez d\'un seul tas.';

  @override
  String get g34Rule2 => 'Vous devez en prendre au moins un.';

  @override
  String get g34Rule3 =>
      'L\'ordinateur joue un Nim parfait : il ne rate jamais une victoire.';

  @override
  String get g34Rule4 =>
      'Passez de « le dernier gagne » à « le dernier perd » depuis le menu.';

  @override
  String get g34Tip1 =>
      'Une position est perdante pour vous quand le XOR de tous les tas vaut zéro.';

  @override
  String get g34Tip2 =>
      'Cherchez à laisser une position équilibrée à l\'ordinateur plutôt que de prendre goulûment.';

  @override
  String g34TakeFrom(Object pile) {
    return 'Prenez dans le tas $pile.';
  }

  @override
  String g34ComputerTook(Object count, Object pile) {
    return 'L\'ordinateur a pris $count dans le tas $pile.';
  }

  @override
  String get g34TapPile => 'Touchez un tas pour y prendre.';

  @override
  String get g34ScoringRule => 'Règle de victoire';

  @override
  String get g34Left => 'Restants';

  @override
  String get g34WonBanner => 'Vous avez battu un joueur parfait';

  @override
  String get g34LostNormal => 'L\'ordinateur a pris le dernier objet';

  @override
  String get g34LostMisere => 'Il vous est resté le dernier objet';

  @override
  String g34Pile(num count, Object pile) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tas $pile, $count objets',
      one: 'Tas $pile, $count objet',
    );
    return '$_temp0';
  }

  @override
  String g34Take(Object count) {
    return 'Prendre $count';
  }

  @override
  String get g34RuleNormal => 'Le dernier gagne';

  @override
  String get g34RuleNormalDesc => 'Prenez le dernier objet pour gagner.';

  @override
  String get g34RuleMisere => 'Le dernier perd';

  @override
  String get g34RuleMisereDesc =>
      'Celui qui est obligé de prendre le dernier objet perd.';

  @override
  String get g35Objective => 'Fermez plus de cases que l\'ordinateur.';

  @override
  String get g35Rule1 =>
      'Touchez entre deux points pour tracer le trait le plus proche de votre doigt.';

  @override
  String get g35Rule2 =>
      'Fermer le quatrième côté d\'une case vous la donne — et vous rejouez.';

  @override
  String get g35Rule3 =>
      'La partie se termine quand tous les traits sont tracés.';

  @override
  String get g35Rule4 => 'Le plus de cases l\'emporte.';

  @override
  String get g35Tip1 =>
      'Évitez de tracer le troisième côté d\'une case : vous la donnez.';

  @override
  String get g35Tip2 =>
      'En fin de partie, ouvrir la chaîne la plus courte donne le moins de cases.';

  @override
  String get g35YourTurn => 'À vous — touchez entre deux points.';

  @override
  String g35Level(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Égalité à $count cases chacun',
      one: 'Égalité à $count case chacun',
    );
    return '$_temp0';
  }

  @override
  String g35EdgeAcross(Object row, Object col) {
    return 'Trait horizontal depuis la ligne $row, colonne $col';
  }

  @override
  String g35EdgeDown(Object row, Object col) {
    return 'Trait vertical depuis la ligne $row, colonne $col';
  }

  @override
  String get g35Drawn => 'tracé';

  @override
  String get g35Open => 'libre';

  @override
  String get g36Objective => 'Alignez vos symboles avant l\'ordinateur.';

  @override
  String get g36Rule1 => 'Vous êtes X et commencez toujours.';

  @override
  String get g36Rule2 => 'Touchez une case vide pour y placer votre symbole.';

  @override
  String get g36Rule3 =>
      'Le classique demande trois alignés ; le Gomoku, quatre sur un plateau 5×5.';

  @override
  String get g36Rule4 =>
      'Un alignement peut être horizontal, vertical ou diagonal.';

  @override
  String get g36Tip1 =>
      'En 3×3, l\'ordinateur joue parfaitement : au mieux, vous obtiendrez un nul.';

  @override
  String get g36Tip2 =>
      'En 3×3, prendre le centre d\'abord est la meilleure ouverture.';

  @override
  String get g36YourTurn => 'À vous — vous êtes X.';

  @override
  String get g36Variant => 'Variante';

  @override
  String get g36WinDrawLoss => 'V/N/D';

  @override
  String get g36DrawBanner => 'Personne n\'a pu forcer un alignement';

  @override
  String get g36Won => 'Vous y êtes arrivé le premier';

  @override
  String get g36Lost => 'L\'ordinateur y est arrivé le premier';

  @override
  String get g36Gomoku => 'Gomoku 5×5';

  @override
  String get g37Objective => 'Alignez cinq de vos pierres avant l\'ordinateur.';

  @override
  String get g37Rule1 => 'Vous jouez les noirs (●) et commencez toujours.';

  @override
  String get g37Rule2 => 'Touchez une intersection pour poser une pierre.';

  @override
  String get g37Rule3 =>
      'L\'alignement de cinq peut être horizontal, vertical ou diagonal.';

  @override
  String get g37Rule4 => 'Les pierres ne sont jamais capturées ni retirées.';

  @override
  String get g37Tip1 =>
      'Un trois ouvert — trois pierres libres aux deux bouts — devient un quatre imparable si on l\'ignore.';

  @override
  String get g37Tip2 =>
      'Surveillez les deux bouts de chaque ligne : une série bloquée des deux côtés n\'atteindra jamais cinq.';

  @override
  String get g37Tip3 =>
      'Annuler reprend votre coup et la réponse de l\'ordinateur ensemble.';

  @override
  String get g37Full => 'Le plateau est plein — match nul.';

  @override
  String get g37WinLoss => 'V/D';

  @override
  String get g37DrawBanner => 'Aucun camp n\'a aligné cinq';

  @override
  String get g37Won => 'Cinq alignés';

  @override
  String get g37Lost => 'L\'ordinateur a aligné cinq en premier';

  @override
  String get g37BlackStone => 'pierre noire';

  @override
  String get g37WhiteStone => 'pierre blanche';

  @override
  String get g38Objective =>
      'Terminez avec plus de pions sur le plateau que l\'ordinateur.';

  @override
  String get g38Rule1 => 'Vous jouez les noirs (●) et commencez toujours.';

  @override
  String get g38Rule2 =>
      'Un coup doit enfermer une ligne de pions de l\'ordinateur entre le pion posé et l\'un des vôtres.';

  @override
  String get g38Rule3 =>
      'Chaque pion enfermé prend votre couleur, dans toutes les directions à la fois.';

  @override
  String get g38Rule4 =>
      'Sans coup légal, vous passez et l\'adversaire rejoue.';

  @override
  String get g38Rule5 => 'La partie se termine quand aucun camp ne peut jouer.';

  @override
  String get g38Tip1 =>
      'Les coins ne peuvent jamais être retournés : ce sont les cases les plus fortes.';

  @override
  String get g38Tip2 =>
      'Évitez les cases voisines d\'un coin vide : elles le donnent souvent.';

  @override
  String get g38Tip3 =>
      'Mener largement tôt est un piège. Moins de pions en milieu de partie donne souvent plus de choix ensuite.';

  @override
  String g38DrawEach(Object count) {
    return 'Match nul — $count chacun.';
  }

  @override
  String g38YouWin(Object you, Object cpu) {
    return 'Vous gagnez $you–$cpu.';
  }

  @override
  String g38ComputerWins(Object cpu, Object you) {
    return 'L\'ordinateur gagne $cpu–$you.';
  }

  @override
  String get g38Passed =>
      'L\'ordinateur n\'avait aucun coup — à vous de rejouer.';

  @override
  String get g38DrawBanner => 'Le plateau est partagé à égalité';

  @override
  String get g38Won => 'Vous terminez avec plus de pions';

  @override
  String get g38Lost => 'L\'ordinateur termine avec plus de pions';

  @override
  String get g38BlackDisc => 'pion noir';

  @override
  String get g38WhiteDisc => 'pion blanc';

  @override
  String get g38Playable => 'jouable';

  @override
  String get g39Objective =>
      'Trouvez le coup qui force l\'échec et mat. Les blancs jouent toujours en premier.';

  @override
  String get g39Rule1 =>
      'Touchez l\'une de vos pièces, puis la case où elle doit aller.';

  @override
  String get g39Rule2 =>
      'Les cases qu\'elle peut atteindre légalement sont marquées.';

  @override
  String get g39Rule3 =>
      'Un mat en 1 demande un seul coup ; un mat en 2, un second après la réponse des noirs.';

  @override
  String get g39Rule4 =>
      'Tout coup qui mate réellement est accepté, pas seulement une réponse enregistrée.';

  @override
  String get g39Tip1 =>
      'Cherchez d\'abord les échecs, puis demandez-vous auquel le roi ne peut pas répondre.';

  @override
  String get g39Tip2 =>
      'Un roi sans case de fuite est souvent maté parce que ses propres pièces l\'enferment.';

  @override
  String get g39Tip3 => 'Révéler joue la solution si vous préférez la voir.';

  @override
  String get g39Solved => 'Échec et mat — bien joué.';

  @override
  String get g39FinishIt => 'Maintenant, concluez.';

  @override
  String g39Replied(Object move) {
    return 'Les noirs ont répondu $move. Maintenant, concluez.';
  }

  @override
  String get g39Wrong => 'Pas celui-là — réessayez.';

  @override
  String get g39Puzzles => 'Puzzles';

  @override
  String g39AllOption(Object count) {
    return 'Tous les puzzles ($count)';
  }

  @override
  String g39MateIn1Option(Object count) {
    return 'Mat en un coup ($count)';
  }

  @override
  String g39MateIn2Option(Object count) {
    return 'Mat en deux coups — plus dur ($count)';
  }

  @override
  String get g39Reveal => 'Révéler la solution';

  @override
  String get g39MateIn1 => 'Mat en un coup';

  @override
  String get g39MateIn2 => 'Mat en deux coups';

  @override
  String get g39Previous => 'Puzzle précédent';

  @override
  String get g39Next => 'Puzzle suivant';

  @override
  String g39Title1(Object piece) {
    return 'Mat en 1 — $piece';
  }

  @override
  String g39Title2(Object piece) {
    return 'Mat en 2 — $piece';
  }

  @override
  String g39Hint1(Object piece, Object square) {
    return 'Pièce clé : $piece en $square. L\'un de ses coups conclut immédiatement.';
  }

  @override
  String g39Hint2(Object piece, Object square) {
    return 'Pièce clé : $piece en $square. Commencez par elle — chaque réponse noire mène au mat.';
  }

  @override
  String get g39King => 'Roi';

  @override
  String get g39Queen => 'Dame';

  @override
  String get g39Rook => 'Tour';

  @override
  String get g39Bishop => 'Fou';

  @override
  String get g39Knight => 'Cavalier';

  @override
  String get g39Pawn => 'Pion';

  @override
  String get g39WhiteKing => 'roi blanc';

  @override
  String get g39WhiteQueen => 'dame blanche';

  @override
  String get g39WhiteRook => 'tour blanche';

  @override
  String get g39WhiteBishop => 'fou blanc';

  @override
  String get g39WhiteKnight => 'cavalier blanc';

  @override
  String get g39WhitePawn => 'pion blanc';

  @override
  String get g39BlackKing => 'roi noir';

  @override
  String get g39BlackQueen => 'dame noire';

  @override
  String get g39BlackRook => 'tour noire';

  @override
  String get g39BlackBishop => 'fou noir';

  @override
  String get g39BlackKnight => 'cavalier noir';

  @override
  String get g39BlackPawn => 'pion noir';

  @override
  String get g40Objective =>
      'Prenez toutes les pièces de l\'ordinateur ou laissez-le sans coup possible.';

  @override
  String get g40Rule1 =>
      'Vous jouez les rouges et commencez, vers le haut du plateau.';

  @override
  String get g40Rule2 =>
      'Les pièces avancent d\'une case en diagonale sur une case foncée.';

  @override
  String get g40Rule3 =>
      'Sautez par-dessus une pièce adverse voisine pour la prendre.';

  @override
  String get g40Rule4 =>
      'La prise est obligatoire : si un saut existe, vous devez le faire.';

  @override
  String get g40Rule5 =>
      'Un saut qui peut se poursuivre doit se poursuivre, dans le même tour.';

  @override
  String get g40Rule6 =>
      'Atteindre la dernière rangée couronne la pièce, et une dame se déplace dans les deux sens.';

  @override
  String get g40Tip1 =>
      'Comme la prise est obligatoire, offrir une pièce peut entraîner l\'ordinateur là où il ne voulait pas aller.';

  @override
  String get g40Tip2 =>
      'Garder votre dernière rangée empêche l\'ordinateur d\'aller à dame.';

  @override
  String get g40Tip3 =>
      'Sans prise ni coup de pion pendant 80 tours, la partie est nulle.';

  @override
  String get g40DrawStatus => 'Match nul — aucun progrès depuis un moment.';

  @override
  String get g40KeepJumping => 'Continuez à sauter — c\'est obligatoire.';

  @override
  String get g40MustCapture => 'Vous devez prendre.';

  @override
  String get g40YourTurn => 'À vous — vous jouez les rouges.';

  @override
  String get g40DrawBanner => 'Aucun camp n\'a pu progresser';

  @override
  String get g40Won => 'Vous avez vidé le plateau';

  @override
  String get g40Lost => 'L\'ordinateur a vidé le plateau';

  @override
  String get g40RedPiece => 'pièce rouge';

  @override
  String get g40RedKing => 'dame rouge';

  @override
  String get g40BlackPiece => 'pièce noire';

  @override
  String get g40BlackKing => 'dame noire';

  @override
  String get g40Movable => 'déplaçable';
}
