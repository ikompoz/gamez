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
  String get game05Name => 'Blocs qui tombent';

  @override
  String get game06Name => 'Taquin';

  @override
  String get game07Name => 'Quatre en ligne';

  @override
  String get game08Name => 'Nonogramme';

  @override
  String get game09Name => 'Mot mystère';

  @override
  String get game10Name => 'Lumières éteintes';

  @override
  String get game11Name => 'Casse-code';

  @override
  String get game12Name => 'Inondation';

  @override
  String get game13Name => 'Flux';

  @override
  String get game14Name => 'Sokoban';

  @override
  String get game15Name => 'Tuyaux';

  @override
  String get game16Name => 'Écho des couleurs';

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
  String get game30Name => 'Cages de calcul';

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
  String get game75Name => 'Solitaire en losange';

  @override
  String get game76Name => 'Heure de pointe';

  @override
  String get game77Name => 'Bloc en fuite';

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
  String get commonShaded => 'noircie';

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
  String get commonBlank => 'vide';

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
  String get commonWall => 'mur';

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
  String get commonPlaced => 'Placés';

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
  String get commonPuzzlePrevious => 'Puzzle précédent';

  @override
  String get commonPuzzleNext => 'Puzzle suivant';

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

  @override
  String commonColumn(Object column) {
    return 'Colonne $column';
  }

  @override
  String commonColumnCard(Object column, Object position) {
    return 'Colonne $column, carte $position';
  }

  @override
  String get commonFaceDown => 'face cachée';

  @override
  String commonFoundation(Object suit) {
    return 'Fondation de $suit';
  }

  @override
  String commonCardName(Object rank, Object suit) {
    return '$rank de $suit';
  }

  @override
  String get commonRankAce => 'As';

  @override
  String get commonRankJack => 'Valet';

  @override
  String get commonRankQueen => 'Dame';

  @override
  String get commonRankKing => 'Roi';

  @override
  String get commonSuitSpades => 'pique';

  @override
  String get commonSuitHearts => 'cœur';

  @override
  String get commonSuitDiamonds => 'carreau';

  @override
  String get commonSuitClubs => 'trèfle';

  @override
  String get commonHome => 'Rangées';

  @override
  String get commonNewDeal => 'Nouvelle donne';

  @override
  String get commonAllFoundations => 'Les quatre fondations sont complètes.';

  @override
  String get commonTapDestination =>
      'Touchez l\'endroit où doit aller la carte.';

  @override
  String get commonHint => 'Indice';

  @override
  String get commonOpponent => 'Adversaire';

  @override
  String commonPlayingLevel(Object level) {
    return 'Niveau : $level';
  }

  @override
  String get commonNotRecordedHint =>
      'Non enregistré — vous avez utilisé un indice';

  @override
  String get commonLeft => 'Restants';

  @override
  String get commonGiven => 'donnée';

  @override
  String get commonPlayable => 'jouable';

  @override
  String get g41Objective =>
      'Retirez les 144 tuiles en prenant des paires identiques.';

  @override
  String get g41Rule1 =>
      'Une tuile est libre si rien ne la recouvre et que son côté gauche ou droit est dégagé.';

  @override
  String get g41Rule2 =>
      'Touchez deux tuiles libres identiques pour les retirer.';

  @override
  String get g41Rule3 =>
      'N\'importe quelle fleur va avec une autre fleur, et une saison avec une saison.';

  @override
  String get g41Rule4 =>
      'Quand vous êtes bloqué, Mélanger redistribue les tuiles restantes.';

  @override
  String get g41Tip1 =>
      'Chaque donne peut être résolue, mais tous les coups légaux ne mènent pas à la victoire.';

  @override
  String get g41Tip2 =>
      'Prenez d\'abord les tuiles du haut et des extrémités : elles en libèrent le plus.';

  @override
  String get g41Tip3 =>
      'Annuler vous tire d\'une impasse ; un indice montre une paire qui mène encore à la fin.';

  @override
  String get g41Cleared => 'Plateau vidé.';

  @override
  String get g41NoMovesUndo => 'Plus aucun coup — annulez ou mélangez.';

  @override
  String get g41NoMovesShuffle => 'Plus aucun coup — mélangez pour continuer.';

  @override
  String g41TilesLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tuiles restantes.',
      one: '$count tuile restante.',
    );
    return '$_temp0';
  }

  @override
  String get g41Shuffle => 'Mélanger';

  @override
  String get g41Shuffles => 'Mélanges';

  @override
  String get g41NoShuffle => 'Vidé sans mélanger';

  @override
  String g41ClearedShuffles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vidé avec $count mélanges',
      one: 'Vidé avec $count mélange',
    );
    return '$_temp0';
  }

  @override
  String g41Tile(Object slot) {
    return 'Tuile $slot';
  }

  @override
  String get g41Free => 'libre';

  @override
  String get g41Blocked => 'bloquée';

  @override
  String get g41Hinted => 'suggérée';

  @override
  String g41Circles(Object number) {
    return 'Cercles $number';
  }

  @override
  String g41Bamboo(Object number) {
    return 'Bambou $number';
  }

  @override
  String g41Characters(Object number) {
    return 'Caractères $number';
  }

  @override
  String get g41WindEast => 'Vent d\'est';

  @override
  String get g41WindSouth => 'Vent du sud';

  @override
  String get g41WindWest => 'Vent d\'ouest';

  @override
  String get g41WindNorth => 'Vent du nord';

  @override
  String get g41DragonRed => 'Dragon rouge';

  @override
  String get g41DragonGreen => 'Dragon vert';

  @override
  String get g41DragonWhite => 'Dragon blanc';

  @override
  String g41Flower(Object number) {
    return 'Fleur $number';
  }

  @override
  String g41Season(Object number) {
    return 'Saison $number';
  }

  @override
  String get g42Objective => 'Montez les quatre fondations de l\'As au Roi.';

  @override
  String get g42Rule1 =>
      'Touchez une carte pour la prendre, puis sa destination. Annuler reprend un coup, mais compte comme un coup.';

  @override
  String get g42Rule2 =>
      'Sur le tableau, les cartes s\'empilent en descendant, en alternant les couleurs.';

  @override
  String get g42Rule3 => 'Seul un Roi peut occuper une colonne vide.';

  @override
  String get g42Rule4 =>
      'Une suite de cartes ne se déplace d\'un bloc que si elle est déjà en ordre.';

  @override
  String get g42Rule5 =>
      'Touchez la pioche pour retourner une carte — ou trois à la fois, seule celle du dessus étant jouable, si vous choisissez Piocher trois dans le menu. La pioche se recycle quand elle est vide.';

  @override
  String get g42Tip1 =>
      'Retournez tôt les cartes cachées : une colonne enfouie est un poids mort.';

  @override
  String get g42Tip2 =>
      'Envoyer une carte trop tôt sur une fondation peut bloquer celle qui en avait besoin. Vous pouvez toujours la redescendre.';

  @override
  String get g42Tip3 =>
      'Une fois toutes les cartes visibles, Terminer prend le relais.';

  @override
  String get g42EveryCardUp => 'Toutes les cartes sont visibles — terminez.';

  @override
  String g42HomeCount(Object count) {
    return '$count sur 52 rangées.';
  }

  @override
  String get g42Draw => 'Pioche';

  @override
  String get g42DrawOne => 'Piocher une carte';

  @override
  String get g42DrawThree => 'Piocher trois — plus dur';

  @override
  String get g42Finish => 'Terminer';

  @override
  String get g42StockRecycle => 'Pioche vide, touchez pour recycler';

  @override
  String g42Stock(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pioche, $count cartes',
      one: 'Pioche, $count carte',
    );
    return '$_temp0';
  }

  @override
  String get g42Waste => 'Défausse';

  @override
  String get g43Objective => 'Montez les quatre fondations de l\'As au Roi.';

  @override
  String get g43Rule1 =>
      'Toutes les cartes sont visibles dès le départ — rien n\'est caché.';

  @override
  String get g43Rule2 => 'Annuler reprend un coup, mais compte comme un coup.';

  @override
  String get g43Rule3 =>
      'Sur le tableau, les cartes s\'empilent en descendant, en alternant les couleurs.';

  @override
  String get g43Rule4 =>
      'N\'importe quelle carte peut occuper une colonne vide.';

  @override
  String get g43Rule5 => 'Une cellule libre contient une carte.';

  @override
  String get g43Rule6 =>
      'Une suite ne se déplace que si les cellules libres pouvaient la porter carte par carte.';

  @override
  String get g43Tip1 =>
      'La limite est (cellules libres + 1) × 2 par colonne vide : garder des cellules libres est ce qui permet de bouger quoi que ce soit.';

  @override
  String get g43Tip2 =>
      'Vider une colonne vaut plus qu\'il n\'y paraît : cela double ce que vous pouvez déplacer.';

  @override
  String get g43Tip3 =>
      'Presque toutes les donnes se gagnent : une impasse vient en général d\'une erreur, pas de la malchance.';

  @override
  String get g43NoMoves => 'Plus aucun coup — redonnez.';

  @override
  String g43Holding(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cartes en main — touchez une destination.',
      one: '$count carte en main — touchez une destination.',
    );
    return '$_temp0';
  }

  @override
  String g43CanMove(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vous pouvez déplacer $count cartes à la fois.',
      one: 'Vous pouvez déplacer $count carte à la fois.',
    );
    return '$_temp0';
  }

  @override
  String g43FreeCell(Object number) {
    return 'Cellule libre $number';
  }

  @override
  String get g44Objective =>
      'Formez huit suites du Roi à l\'As. Chaque suite complète quitte le plateau.';

  @override
  String get g44Rule1 =>
      'Posez une carte sur une autre d\'un rang juste au-dessus : un 7 sur un 8.';

  @override
  String get g44Rule2 =>
      'Une suite descendante se déplace d\'un bloc si rien n\'est posé dessus.';

  @override
  String get g44Rule3 =>
      'N\'importe quelle carte peut occuper une colonne vide.';

  @override
  String get g44Rule4 =>
      'Distribuer ajoute une carte à chaque colonne, mais seulement si aucune n\'est vide.';

  @override
  String get g44Rule5 =>
      'Une carte cachée qui se retrouve dégagée se retourne.';

  @override
  String get g44Tip1 =>
      'Videz une colonne dès que possible : c\'est le seul endroit où un Roi peut aller.';

  @override
  String get g44Tip2 =>
      'Avant de distribuer, vérifiez que chaque colonne peut accueillir la carte qu\'elle va recevoir ; une donne inutilisable se rattrape mal.';

  @override
  String get g44Tip3 =>
      'Annuler est illimité jusqu\'à la dernière donne : essayer ne coûte rien.';

  @override
  String get g44AllRuns => 'Les huit suites sont complètes.';

  @override
  String get g44HoldingOne => 'Une carte en main — touchez sa destination.';

  @override
  String g44Holding(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cartes en main — touchez leur destination.',
      one: '$count carte en main — touchez sa destination.',
    );
    return '$_temp0';
  }

  @override
  String get g44Stuck => 'Plus aucun coup et rien à annuler.';

  @override
  String get g44FillEmpty => 'Remplissez la colonne vide avant de distribuer.';

  @override
  String get g44NoMoves => 'Plus aucun coup — annulez ou distribuez.';

  @override
  String g44DealsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count donnes restantes',
      one: '$count donne restante',
    );
    return '$_temp0';
  }

  @override
  String g44FaceDownCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cartes face cachée.',
      one: '$count carte face cachée.',
    );
    return '$_temp0';
  }

  @override
  String get g44Runs => 'Suites';

  @override
  String g44RunsCompleted(Object done, Object total) {
    return '$done suites sur $total terminées';
  }

  @override
  String g44Deal(Object count) {
    return 'Distribuer ($count)';
  }

  @override
  String get g44CanDrop => 'dépôt possible ici';

  @override
  String get g45Objective =>
      'Terminez avec plus de graines dans votre grenier que l\'adversaire.';

  @override
  String get g45Rule1 =>
      'Touchez l\'un de vos six trous pour en prendre les graines.';

  @override
  String get g45Rule2 =>
      'Les graines sont semées une par trou dans le sens antihoraire, dans votre grenier mais jamais dans celui de l\'adversaire.';

  @override
  String get g45Rule3 =>
      'Si la dernière graine tombe dans votre grenier, vous rejouez.';

  @override
  String get g45Rule4 =>
      'Si elle tombe dans un trou vide de votre côté, vous capturez cette graine et tout le trou d\'en face.';

  @override
  String get g45Rule5 =>
      'Quand un camp n\'a plus de graines, l\'autre garde ce qui reste.';

  @override
  String get g45Tip1 =>
      'Les tours gratuits s\'enchaînent : cherchez un trou dont les graines tombent pile dans votre grenier, puis recommencez.';

  @override
  String get g45Tip2 =>
      'Un trou vide de votre côté est un piège qui attend une capture.';

  @override
  String get g45Tip3 =>
      'Surveillez ce que votre coup laisse en face des trous vides de l\'adversaire.';

  @override
  String g45YouWin(Object you, Object opponent) {
    return 'Vous gagnez $you–$opponent.';
  }

  @override
  String g45OpponentWins(Object opponent, Object you) {
    return 'L\'adversaire gagne $opponent–$you.';
  }

  @override
  String g45Draw(Object count) {
    return 'Égalité à $count partout.';
  }

  @override
  String get g45Thinking => 'L\'adversaire réfléchit…';

  @override
  String g45Captured(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count graines capturées.',
      one: '$count graine capturée.',
    );
    return '$_temp0';
  }

  @override
  String get g45FreeTurn => 'Tour gratuit — rejouez.';

  @override
  String get g45OpponentFreeTurn => 'L\'adversaire obtient un tour gratuit.';

  @override
  String get g45YourTurn => 'À vous — touchez l\'un de vos trous.';

  @override
  String g45OpponentPit(Object number) {
    return 'Trou adverse $number';
  }

  @override
  String g45YourPit(Object number) {
    return 'Votre trou $number';
  }

  @override
  String g45Stones(num count, Object place) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$place, $count graines',
      one: '$place, $count graine',
    );
    return '$_temp0';
  }

  @override
  String get g45YourStore => 'Votre grenier';

  @override
  String get g45OpponentStore => 'Grenier adverse';

  @override
  String get g46Objective => 'Déplacez toute la pile sur un autre piquet.';

  @override
  String get g46Rule1 =>
      'Touchez un piquet pour prendre son disque du haut, puis sa destination.';

  @override
  String get g46Rule2 => 'Un seul disque se déplace à la fois.';

  @override
  String get g46Rule3 => 'Un disque ne peut jamais reposer sur un plus petit.';

  @override
  String get g46Rule4 =>
      'Terminer sur l\'un ou l\'autre des deux autres piquets compte.';

  @override
  String get g46Tip1 =>
      'N disques demandent au mieux 2^N − 1 coups : 7 pour trois, 63 pour six.';

  @override
  String get g46Tip2 =>
      'Pour déplacer N disques, il faut d\'abord écarter N−1 disques : tout le puzzle en une phrase.';

  @override
  String get g46Tip3 =>
      'Annuler est gratuit : le coup est aussi retiré du compteur.';

  @override
  String g46SolvedPerfect(Object count) {
    return 'Résolu en $count — le minimum possible.';
  }

  @override
  String g46SolvedWasted(Object moves, Object wasted) {
    return 'Résolu en $moves, $wasted de plus que nécessaire.';
  }

  @override
  String g46TryDisc(Object disc, Object from, Object to) {
    return 'Essayez le disque $disc : $from → $to.';
  }

  @override
  String get g46TapPeg => 'Touchez un piquet pour le poser.';

  @override
  String g46MovesLeft(Object count) {
    return 'Au mieux $count coups d\'ici.';
  }

  @override
  String get g46BestPossible => 'Minimum';

  @override
  String g46PerfectBanner(Object count) {
    return 'Parfait — $count coups';
  }

  @override
  String g46FewestFor(Object count) {
    return 'Le minimum possible pour $count disques';
  }

  @override
  String g46FewestIs(Object count) {
    return 'Le minimum possible est $count';
  }

  @override
  String get g46Discs => 'Disques';

  @override
  String g46Peg(Object name) {
    return 'Piquet $name';
  }

  @override
  String g46PegDiscs(Object list) {
    return 'disques $list';
  }

  @override
  String get g46HintTarget => 'cible suggérée';

  @override
  String get g47Objective =>
      'Allez du coin en haut à gauche jusqu\'à l\'étoile en bas à droite.';

  @override
  String get g47Rule1 =>
      'Balayez le labyrinthe ou utilisez les flèches pour avancer d\'une case.';

  @override
  String get g47Rule2 =>
      'Les murs bloquent le passage : on ne traverse que par une ouverture.';

  @override
  String get g47Rule3 =>
      'Chaque labyrinthe a exactement un chemin entre deux cases.';

  @override
  String get g47Rule4 =>
      'Les pas en arrière comptent aussi : une erreur coûte double.';

  @override
  String get g47Tip1 =>
      'L\'indice montre le prochain pas sur le chemin le plus court depuis votre position, pas depuis le départ.';

  @override
  String get g47Tip2 =>
      'Une partie avec indice n\'est pas enregistrée comme record.';

  @override
  String get g47Tip3 =>
      'Longer un mur d\'un côté fait toujours sortir d\'un labyrinthe parfait, mais rarement par le plus court chemin.';

  @override
  String g47SolvedPerfect(Object count) {
    return 'Résolu en $count pas — le minimum possible.';
  }

  @override
  String g47SolvedOptimal(Object steps, Object optimal) {
    return 'Résolu en $steps pas — $optimal était possible.';
  }

  @override
  String get g47RouteShown => 'Le chemin est affiché.';

  @override
  String get g47KeepGoing => 'Continuez.';

  @override
  String g47TryMoving(Object direction) {
    return 'Essayez : $direction.';
  }

  @override
  String g47StepsLeft(Object count) {
    return 'Au mieux $count pas d\'ici.';
  }

  @override
  String get g47BackToStart => 'Retour au départ';

  @override
  String get g47Steps => 'Pas';

  @override
  String get g47Shortest => 'Plus court';

  @override
  String g47PerfectBanner(Object count) {
    return 'Chemin parfait — $count pas';
  }

  @override
  String g47SolvedBanner(Object count) {
    return 'Résolu en $count pas';
  }

  @override
  String g47ShortestWas(Object count) {
    return 'Le chemin le plus court faisait $count pas';
  }

  @override
  String get g47NewMaze => 'Nouveau labyrinthe';

  @override
  String g47Semantics(Object size, Object row, Object col, Object steps) {
    return 'Labyrinthe de $size sur $size. Vous êtes ligne $row, colonne $col. À $steps pas de l\'arrivée.';
  }

  @override
  String get g47Solve => 'Résoudre';

  @override
  String g47Move(Object direction) {
    return 'Déplacer : $direction';
  }

  @override
  String get g47Blocked => 'bloqué';

  @override
  String get g48Objective =>
      'Regardez deux algorithmes de recherche trouver le plus court chemin dans la même grille, et voyez à quel point ils diffèrent.';

  @override
  String get g48Rule1 =>
      'Glissez sur la grille pour tracer des murs, ou touchez-en un pour l\'enlever.';

  @override
  String get g48Rule2 =>
      'Le coin vert est le départ, le coin rouge l\'arrivée.';

  @override
  String get g48Rule3 =>
      'Le parcours en largeur s\'étend uniformément dans toutes les directions.';

  @override
  String get g48Rule4 =>
      'A* se guide sur la distance restante, il vise donc l\'arrivée.';

  @override
  String get g48Rule5 =>
      'Les deux trouvent toujours un plus court chemin — la différence est le travail nécessaire.';

  @override
  String get g48Tip1 =>
      'Lancez les deux sur la même grille : A* examine en général à peine plus de la moitié des cases.';

  @override
  String get g48Tip2 =>
      'Murez un couloir et A* perd son avantage : l\'estimation n\'aide que si la ligne droite est à peu près juste.';

  @override
  String get g48Tip3 =>
      'Les grilles aléatoires laissent toujours un chemin ouvert : la recherche n\'échoue que si vous le fermez.';

  @override
  String get g48Searching => 'Recherche…';

  @override
  String g48DrawWalls(Object algorithm) {
    return 'Tracez des murs, puis lancez $algorithm.';
  }

  @override
  String get g48NoRouteRemove =>
      'Aucun chemin — enlevez un mur ou tirez au hasard.';

  @override
  String get g48NoRoute => 'Aucun chemin jusqu\'à l\'arrivée.';

  @override
  String g48Fewer(Object algorithm, Object count, Object other) {
    return '$algorithm a examiné $count cases de moins que $other.';
  }

  @override
  String g48More(Object algorithm, Object count, Object other) {
    return '$algorithm a examiné $count cases de plus que $other.';
  }

  @override
  String get g48Same => 'Les deux ont examiné autant de cases.';

  @override
  String g48Found(Object steps, Object cells) {
    return 'Chemin de $steps pas trouvé après $cells cases examinées.';
  }

  @override
  String get g48LookedAt => 'Examinées';

  @override
  String get g48Route => 'Chemin';

  @override
  String get g48BestAStar => 'Record A*';

  @override
  String g48Run(Object algorithm) {
    return 'Lancer $algorithm';
  }

  @override
  String get g48Random => 'Aléatoire';

  @override
  String get g48Clear => 'Effacer';

  @override
  String g48Summary(Object algorithm, Object cells, Object steps) {
    return '$algorithm a examiné $cells cases, chemin de $steps pas';
  }

  @override
  String g48Line(Object algorithm, Object cells, Object steps) {
    return '$algorithm : $cells cases · $steps pas';
  }

  @override
  String g48Grid(Object walls, Object cells) {
    return 'Grille, $walls murs. $cells cases examinées.';
  }

  @override
  String get g48NoRouteShown => 'Aucun chemin affiché.';

  @override
  String g48RouteOf(Object steps) {
    return 'Chemin de $steps pas.';
  }

  @override
  String get g48BfsDesc => 'Explore uniformément dans toutes les directions.';

  @override
  String get g48AStarDesc =>
      'Vise l\'arrivée grâce à la distance de Manhattan.';

  @override
  String get g49Objective =>
      'Reliez les îles par des ponts pour que chacune ait exactement son nombre et que toutes forment un seul groupe.';

  @override
  String get g49Rule1 =>
      'Touchez une île puis une autre pour construire un pont entre elles.';

  @override
  String get g49Rule2 =>
      'Touchez la même paire à nouveau pour un pont double, et encore une fois pour l\'effacer.';

  @override
  String get g49Rule3 =>
      'Les ponts sont horizontaux ou verticaux — jamais en diagonale.';

  @override
  String get g49Rule4 =>
      'Les ponts ne peuvent pas se croiser ni passer sur une île.';

  @override
  String get g49Rule5 =>
      'Une île est terminée quand son nombre de ponts correspond à son chiffre.';

  @override
  String get g49Tip1 =>
      'Une île marquée 8 prend deux ponts dans les quatre directions : on peut toujours les tracer d\'abord.';

  @override
  String get g49Tip2 =>
      'Un 1 à côté d\'un 1 ne peut jamais être relié : la paire serait coupée du reste.';

  @override
  String get g49Tip3 =>
      'Remplir tous les nombres ne suffit pas : les îles doivent toutes former un seul groupe.';

  @override
  String get g49Building => 'Création du puzzle…';

  @override
  String get g49Connected => 'Toutes les îles sont reliées.';

  @override
  String g49NeedsMore(Object count) {
    return 'Touchez une autre île — celle-ci en demande encore $count.';
  }

  @override
  String get g49IslandDone =>
      'Cette île est terminée. Touchez-en une autre pour relier ailleurs.';

  @override
  String get g49NotConnected =>
      'Tous les nombres sont atteints, mais les îles ne sont pas toutes reliées.';

  @override
  String g49IslandsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count îles ont encore besoin de ponts.',
      one: '$count île a encore besoin de ponts.',
    );
    return '$_temp0';
  }

  @override
  String get g49ClearBridges => 'Effacer les ponts';

  @override
  String g49Island(Object row, Object col, Object needed, Object built) {
    return 'Île ligne $row colonne $col, demande $needed, a $built';
  }

  @override
  String get g49Done => 'terminée';

  @override
  String get g50Objective =>
      'Remplissez chaque case vide avec un 0 ou un 1 sans enfreindre de règle.';

  @override
  String get g50Rule1 =>
      'Touchez une case pour alterner : vide, 0, 1, puis vide.';

  @override
  String get g50Rule2 =>
      'Pas trois chiffres identiques côte à côte, horizontalement ou verticalement.';

  @override
  String get g50Rule3 =>
      'Chaque ligne et chaque colonne contient autant de 0 que de 1.';

  @override
  String get g50Rule4 =>
      'Deux lignes ne peuvent pas être identiques, ni deux colonnes.';

  @override
  String get g50Rule5 =>
      'Les chiffres donnés sont grisés et ne peuvent pas être modifiés.';

  @override
  String get g50Tip1 =>
      'Une paire comme 0 0 impose un 1 de chaque côté : c\'est le coup à chercher en premier.';

  @override
  String get g50Tip2 =>
      'Un trou entre deux chiffres identiques, 1 _ 1, prend l\'autre chiffre.';

  @override
  String get g50Tip3 =>
      'Quand une ligne a déjà tous ses 1, les cases restantes sont des 0.';

  @override
  String get g50AllRules => 'Toutes les règles sont respectées.';

  @override
  String g50Breaking(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cases enfreignent une règle.',
      one: '$count case enfreint une règle.',
    );
    return '$_temp0';
  }

  @override
  String get g50FullWrong => 'La grille est pleine, mais quelque chose cloche.';

  @override
  String commonCellsLeftToFill(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Encore $count cases à remplir.',
      one: 'Encore $count case à remplir.',
    );
    return '$_temp0';
  }

  @override
  String get commonHideMistakes => 'Masquer les erreurs';

  @override
  String get commonShowMistakes => 'Afficher les erreurs';

  @override
  String get commonClearEntries => 'Effacer mes saisies';

  @override
  String get commonRevealCell => 'Révéler une case';

  @override
  String get commonBreaksRule => 'enfreint une règle';

  @override
  String get g51Objective =>
      'Trouvez quelle maison possède chaque valeur de chaque catégorie, puis répondez à la question.';

  @override
  String get g51Rule1 =>
      'Les maisons sont alignées, numérotées à partir de 1 depuis la gauche.';

  @override
  String get g51Rule2 =>
      'Classique est la célèbre énigme à cinq maisons. Facile, Moyen et Difficile proposent à chaque fois une nouvelle énigme de 3, 4 ou 5 maisons.';

  @override
  String get g51Rule3 =>
      'Chaque valeur apparaît dans une seule maison : aucune valeur ne se répète dans une ligne de la grille.';

  @override
  String get g51Rule4 =>
      'Touchez une case pour faire défiler les valeurs de cette catégorie.';

  @override
  String get g51Rule5 =>
      'Les indices suffisent à déterminer une seule disposition, et aucune autre.';

  @override
  String get g51Tip1 =>
      '« Le Norvégien habite la première maison » et « la maison du milieu boit du lait » fixent chacune une case d\'emblée : commencez par là.';

  @override
  String get g51Tip2 =>
      '« À côté » signifie d\'un côté ou de l\'autre ; « juste à gauche », non.';

  @override
  String get g51Tip3 =>
      'La liste des indices est toujours à portée de doigt et signale ceux que votre grille contredit.';

  @override
  String g51Solved(Object question, Object answer) {
    return '$question $answer.';
  }

  @override
  String g51CluesBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count indices sont contredits.',
      one: '$count indice est contredit.',
    );
    return '$_temp0';
  }

  @override
  String get g51ValueTwice =>
      'Une valeur est utilisée deux fois dans la même ligne.';

  @override
  String g51CellsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Encore $count cases à trouver.',
      one: 'Encore $count case à trouver.',
    );
    return '$_temp0';
  }

  @override
  String get g51RiddleMenu => 'Énigme';

  @override
  String get g51ClassicOption => 'Classique (5 maisons)';

  @override
  String g51SizeOption(Object level, Object houses) {
    return '$level ($houses maisons, nouvelle à chaque fois)';
  }

  @override
  String get g51ClearGrid => 'Effacer la grille';

  @override
  String get g51StopChecking => 'Arrêter la vérification';

  @override
  String get g51CheckWork => 'Vérifier ma grille';

  @override
  String get g51StartOver => 'Recommencer';

  @override
  String get g51NewRiddle => 'Nouvelle énigme';

  @override
  String get g51ClassicLine => 'Énigme classique · 5 maisons';

  @override
  String g51SizeLine(Object level, Object houses) {
    return 'Énigme $level · $houses maisons';
  }

  @override
  String get g51Grid => 'Grille';

  @override
  String get g51Clues => 'Indices';

  @override
  String g51ClueLabel(Object number, Object clue) {
    return 'Indice $number. $clue';
  }

  @override
  String get g51Contradicts => 'Votre grille le contredit.';

  @override
  String g51House(Object number) {
    return 'Maison $number';
  }

  @override
  String g51CellLabel(Object category, Object house) {
    return '$category, maison $house';
  }

  @override
  String get g51UsedTwice => 'utilisée deux fois';

  @override
  String get g51Wrong => 'incorrect';

  @override
  String g51ClueAtHouse(Object who, Object house) {
    return '$who habite la maison $house.';
  }

  @override
  String g51ClueSame(Object a, Object b) {
    return '$a est $b.';
  }

  @override
  String g51ClueLeftOf(Object a, Object b) {
    return '$a et $b sont voisins, $a habitant à gauche.';
  }

  @override
  String g51ClueNextTo(Object a, Object b) {
    return '$a et $b habitent des maisons voisines.';
  }

  @override
  String g51Question(Object who) {
    return 'Qui est $who ?';
  }

  @override
  String get g51ClassicQuestion => 'Qui possède le poisson ?';

  @override
  String get g51Classic1 => 'Le Britannique habite la maison rouge.';

  @override
  String get g51Classic2 => 'Le Suédois a des chiens.';

  @override
  String get g51Classic3 => 'Le Danois boit du thé.';

  @override
  String get g51Classic4 =>
      'La maison verte est juste à gauche de la maison blanche.';

  @override
  String get g51Classic5 => 'Le propriétaire de la maison verte boit du café.';

  @override
  String get g51Classic6 =>
      'La personne qui fume des Marlboro élève des oiseaux.';

  @override
  String get g51Classic7 =>
      'Le propriétaire de la maison jaune fume des Dunhill.';

  @override
  String get g51Classic8 => 'L\'homme de la maison du milieu boit du lait.';

  @override
  String get g51Classic9 => 'Le Norvégien habite la première maison.';

  @override
  String get g51Classic10 =>
      'L\'homme qui fume des Blend vit à côté de celui qui a des chats.';

  @override
  String get g51Classic11 =>
      'L\'homme qui a des chevaux vit à côté du fumeur de Dunhill.';

  @override
  String get g51Classic12 => 'Le fumeur de BlueMaster boit de la bière.';

  @override
  String get g51Classic13 => 'L\'Allemand fume des Prince.';

  @override
  String get g51Classic14 => 'Le Norvégien vit à côté de la maison bleue.';

  @override
  String get g51Classic15 =>
      'Le fumeur de Blend a un voisin qui boit de l\'eau.';

  @override
  String get g51CatNationality => 'Nationalité';

  @override
  String get g51CatColour => 'Couleur';

  @override
  String get g51CatPet => 'Animal';

  @override
  String get g51CatDrink => 'Boisson';

  @override
  String get g51CatHobby => 'Loisir';

  @override
  String get g51CatSmoke => 'Tabac';

  @override
  String get g51VBrit => 'Britannique';

  @override
  String get g51VSwede => 'Suédois';

  @override
  String get g51VDane => 'Danois';

  @override
  String get g51VNorwegian => 'Norvégien';

  @override
  String get g51VGerman => 'Allemand';

  @override
  String get g51VItalian => 'Italien';

  @override
  String get g51VRed => 'Rouge';

  @override
  String get g51VGreen => 'Verte';

  @override
  String get g51VWhite => 'Blanche';

  @override
  String get g51VYellow => 'Jaune';

  @override
  String get g51VBlue => 'Bleue';

  @override
  String get g51VOrange => 'Orange';

  @override
  String get g51VDog => 'Chien';

  @override
  String get g51VCat => 'Chat';

  @override
  String get g51VBird => 'Oiseau';

  @override
  String get g51VHorse => 'Cheval';

  @override
  String get g51VFish => 'Poisson';

  @override
  String get g51VRabbit => 'Lapin';

  @override
  String get g51VTea => 'Thé';

  @override
  String get g51VCoffee => 'Café';

  @override
  String get g51VMilk => 'Lait';

  @override
  String get g51VJuice => 'Jus';

  @override
  String get g51VWater => 'Eau';

  @override
  String get g51VCocoa => 'Cacao';

  @override
  String get g51VBeer => 'Bière';

  @override
  String get g51VChess => 'Échecs';

  @override
  String get g51VPainting => 'Peinture';

  @override
  String get g51VGardening => 'Jardinage';

  @override
  String get g51VCycling => 'Vélo';

  @override
  String get g51VMusic => 'Musique';

  @override
  String get g51VReading => 'Lecture';

  @override
  String get g51PBrit => 'le Britannique';

  @override
  String get g51PSwede => 'le Suédois';

  @override
  String get g51PDane => 'le Danois';

  @override
  String get g51PNorwegian => 'le Norvégien';

  @override
  String get g51PGerman => 'l\'Allemand';

  @override
  String get g51PItalian => 'l\'Italien';

  @override
  String get g51PRed => 'l\'habitant de la maison rouge';

  @override
  String get g51PGreen => 'l\'habitant de la maison verte';

  @override
  String get g51PWhite => 'l\'habitant de la maison blanche';

  @override
  String get g51PYellow => 'l\'habitant de la maison jaune';

  @override
  String get g51PBlue => 'l\'habitant de la maison bleue';

  @override
  String get g51POrange => 'l\'habitant de la maison orange';

  @override
  String get g51PDog => 'le propriétaire du chien';

  @override
  String get g51PCat => 'le propriétaire du chat';

  @override
  String get g51PBird => 'le propriétaire de l\'oiseau';

  @override
  String get g51PHorse => 'le propriétaire du cheval';

  @override
  String get g51PFish => 'le propriétaire du poisson';

  @override
  String get g51PRabbit => 'le propriétaire du lapin';

  @override
  String get g51PTea => 'le buveur de thé';

  @override
  String get g51PCoffee => 'le buveur de café';

  @override
  String get g51PMilk => 'le buveur de lait';

  @override
  String get g51PJuice => 'le buveur de jus';

  @override
  String get g51PWater => 'le buveur d\'eau';

  @override
  String get g51PCocoa => 'le buveur de cacao';

  @override
  String get g51PChess => 'le joueur d\'échecs';

  @override
  String get g51PPainting => 'le peintre';

  @override
  String get g51PGardening => 'le jardinier';

  @override
  String get g51PCycling => 'le cycliste';

  @override
  String get g51PMusic => 'le musicien';

  @override
  String get g51PReading => 'le lecteur';

  @override
  String get commonClearCell => 'Effacer la case';

  @override
  String get commonPickCellFirst => 'choisissez d\'abord une case';

  @override
  String get commonRepeated => 'répété';

  @override
  String commonNumberButton(Object number) {
    return 'Nombre $number';
  }

  @override
  String commonNumberCell(Object number) {
    return 'nombre $number';
  }

  @override
  String get g52Objective =>
      'Placez deux étoiles dans chaque ligne, chaque colonne et chaque région délimitée.';

  @override
  String get g52Rule1 =>
      'Touchez une case une fois pour une étoile, une deuxième fois pour l\'exclure, une troisième pour l\'effacer.';

  @override
  String get g52Rule2 =>
      'Deux étoiles ne peuvent pas se toucher, même en diagonale.';

  @override
  String get g52Rule3 =>
      'Chaque ligne, colonne et région reçoit exactement deux étoiles, pas plus.';

  @override
  String get g52Rule4 =>
      'Les points ne sont que vos notes ; ils n\'affectent pas les règles.';

  @override
  String get g52Tip1 =>
      'Une région tenant sur deux lignes doit les utiliser toutes les deux : toutes les autres cases de ces lignes sont exclues.';

  @override
  String get g52Tip2 =>
      'Dès qu\'une ligne a ses deux étoiles, excluez le reste : cela règle souvent une région voisine.';

  @override
  String get g52Tip3 =>
      'Une étoile exclut les huit cases qui l\'entourent : c\'est la déduction la plus forte du plateau.';

  @override
  String get g52AllStars => 'Chaque ligne, colonne et région a deux étoiles.';

  @override
  String g52StarsBreaking(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count étoiles enfreignent une règle.',
      one: '$count étoile enfreint une règle.',
    );
    return '$_temp0';
  }

  @override
  String get g52AllPlacedWrong =>
      'Toutes les étoiles sont placées, mais quelque chose cloche.';

  @override
  String g52StarsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Encore $count étoiles à placer.',
      one: 'Encore $count étoile à placer.',
    );
    return '$_temp0';
  }

  @override
  String get commonClearMarks => 'Effacer mes marques';

  @override
  String get g52Stars => 'Étoiles';

  @override
  String g52Summary(num count, Object size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$size×$size, $count étoiles',
      one: '$size×$size, $count étoile',
    );
    return '$_temp0';
  }

  @override
  String get g52RevealStar => 'Révéler une étoile';

  @override
  String g52Region(Object region) {
    return 'région $region';
  }

  @override
  String get g52Star => 'étoile';

  @override
  String get g52RuledOut => 'exclue';

  @override
  String get g53Objective =>
      'Remplissez les thermomètres pour que le nombre à côté de chaque ligne et colonne corresponde au nombre de ses cases contenant du mercure.';

  @override
  String get g53Rule1 =>
      'Le mercure monte depuis le réservoir rond et ne laisse jamais de vide.';

  @override
  String get g53Rule2 =>
      'Touchez une case pour remplir jusqu\'à elle ; touchez-la encore pour vider en dessous.';

  @override
  String get g53Rule3 =>
      'Un thermomètre peut rester vide, être plein ou rempli à mi-chemin.';

  @override
  String get g53Rule4 =>
      'Chaque case du plateau appartient à un seul thermomètre.';

  @override
  String get g53Tip1 =>
      'Une ligne dont l\'indice égale sa largeur est entièrement pleine, ce qui fixe le bas de chaque thermomètre qui la traverse.';

  @override
  String get g53Tip2 =>
      'Un indice de zéro vide chaque réservoir de la ligne, et un réservoir vide empêche tout ce qui est au-dessus de se remplir.';

  @override
  String get g53Tip3 =>
      'Partez des réservoirs : le mercure doit atteindre une case avant que ce qui suit puisse se remplir.';

  @override
  String get g53AllMatch => 'Toutes les lignes et colonnes correspondent.';

  @override
  String g53TooMuch(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lignes ont trop de mercure.',
      one: '$count ligne a trop de mercure.',
    );
    return '$_temp0';
  }

  @override
  String g53NotMatching(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lignes ne correspondent pas encore.',
      one: '$count ligne ne correspond pas encore.',
    );
    return '$_temp0';
  }

  @override
  String get g53DrainAll => 'Vider tous les thermomètres';

  @override
  String get g53LinesLeft => 'Lignes restantes';

  @override
  String get g53FillOne => 'Remplir un thermomètre';

  @override
  String g53ColumnClue(Object column, Object needed, Object has) {
    return 'Colonne $column : il en faut $needed, il y en a $has';
  }

  @override
  String g53RowClue(Object row, Object needed, Object has) {
    return 'Ligne $row : il en faut $needed, il y en a $has';
  }

  @override
  String g53Thermometer(Object number) {
    return 'thermomètre $number';
  }

  @override
  String get g53Bulb => 'réservoir';

  @override
  String get g53Tip => 'pointe';

  @override
  String get g53Middle => 'milieu';

  @override
  String get g53Filled => 'rempli';

  @override
  String get g54Rule2 =>
      'Trois chiffres identiques ne peuvent pas se suivre, ni en ligne ni en colonne.';

  @override
  String get g54Rule5 =>
      'Les chiffres grisés sont donnés et ne peuvent pas être modifiés.';

  @override
  String get g54Tip1 =>
      'Une paire comme 1 1 impose un 0 de chaque côté : cherchez-les d\'abord.';

  @override
  String get g54Tip2 =>
      'Un trou entre deux chiffres identiques, 0 _ 0, prend l\'autre chiffre.';

  @override
  String get g54Tip3 =>
      'Tout le monde reçoit le même puzzle du jour : une fois résolu, il le reste jusqu\'à demain.';

  @override
  String get g54DailyDone =>
      'Le puzzle du jour est terminé. Un nouveau demain.';

  @override
  String get g54Today => 'Aujourd\'hui';

  @override
  String get g54Daily => 'Du jour';

  @override
  String get g54Practice => 'Entraînement';

  @override
  String g54DailyNumber(Object day) {
    return 'Puzzle du jour nº $day';
  }

  @override
  String get g55Objective =>
      'Remplissez la grille avec des hauteurs d\'immeubles pour que chaque nombre du bord indique combien d\'immeubles sont visibles de ce côté.';

  @override
  String get g55Rule1 =>
      'Chaque ligne et colonne utilise une fois chaque hauteur de 1 à la taille de la grille.';

  @override
  String get g55Rule2 =>
      'Un immeuble est visible sauf si un plus haut se trouve devant.';

  @override
  String get g55Rule3 =>
      'Touchez une case, puis une hauteur. Touchez la même hauteur pour l\'effacer.';

  @override
  String get g55Rule4 =>
      'Les nombres à l\'extérieur comptent les immeubles visibles en regardant vers l\'intérieur.';

  @override
  String get g55Tip1 =>
      'Un indice de 1 signifie que l\'immeuble le plus haut est juste au bord.';

  @override
  String get g55Tip2 =>
      'Un indice égal à la taille de la grille signifie que la ligne monte régulièrement : 1, 2, 3, etc.';

  @override
  String get g55Tip3 =>
      'Un indice de 2 sur une grille 4×4 exclut l\'immeuble le plus haut des deux cases les plus proches de ce bord.';

  @override
  String get g55AllClues => 'Tous les indices correspondent.';

  @override
  String get g55HeightRepeated =>
      'Une hauteur est répétée dans une ligne ou une colonne.';

  @override
  String g55LinesWrong(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lignes ne correspondent pas à leurs indices.',
      one: '$count ligne ne correspond pas à son indice.',
    );
    return '$_temp0';
  }

  @override
  String get g55ChooseHeight => 'Choisissez une hauteur pour cette case.';

  @override
  String g55HeightButton(Object height) {
    return 'Hauteur $height';
  }

  @override
  String g55HeightCell(Object height) {
    return 'hauteur $height';
  }

  @override
  String g55ClueTop(Object number, Object clue, Object visible) {
    return 'Indice du haut $number : $clue visibles, actuellement $visible';
  }

  @override
  String g55ClueBottom(Object number, Object clue, Object visible) {
    return 'Indice du bas $number : $clue visibles, actuellement $visible';
  }

  @override
  String g55ClueLeft(Object number, Object clue, Object visible) {
    return 'Indice de gauche $number : $clue visibles, actuellement $visible';
  }

  @override
  String g55ClueRight(Object number, Object clue, Object visible) {
    return 'Indice de droite $number : $clue visibles, actuellement $visible';
  }

  @override
  String get g55NoMatch => 'ne correspond pas';

  @override
  String get g56Objective =>
      'Remplissez la grille pour que chaque ligne et colonne utilise chaque valeur une fois et que chaque signe d\'inégalité entre deux cases soit respecté.';

  @override
  String get g56Rule1 =>
      'Une ligne ou colonne d\'une grille N×N utilise une fois chaque valeur de 1 à N.';

  @override
  String get g56Rule2 =>
      'Les signes entre les cases pointent vers la plus petite valeur.';

  @override
  String get g56Rule3 =>
      'Touchez une case, puis une valeur. Touchez la même valeur pour l\'effacer.';

  @override
  String get g56Rule4 =>
      'Seules quelques cases sont données : les signes portent l\'essentiel du puzzle.';

  @override
  String get g56Tip1 =>
      'Une chaîne de signes dans le même sens fixe toute la suite : sur une 5×5, a < b < c < d < e ne peut être que 1 2 3 4 5.';

  @override
  String get g56Tip2 =>
      'Une case du côté large d\'un signe ne peut jamais valoir 1, et une case du côté étroit jamais N.';

  @override
  String get g56Tip3 =>
      'Chaque signe est nécessaire : si vous pouvez en ignorer un, vous vous êtes trompé quelque part.';

  @override
  String get g56AllSigns => 'Tous les signes sont respectés.';

  @override
  String get g56ValueRepeated =>
      'Une valeur est répétée dans une ligne ou une colonne.';

  @override
  String g56SignsBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count signes ne sont pas respectés.',
      one: '$count signe n\'est pas respecté.',
    );
    return '$_temp0';
  }

  @override
  String get g56ChooseValue => 'Choisissez une valeur pour cette case.';

  @override
  String g56ValueButton(Object value) {
    return 'Valeur $value';
  }

  @override
  String g56ValueCell(Object value) {
    return 'valeur $value';
  }

  @override
  String g56Sign(Object row1, Object col1, Object row2, Object col2) {
    return 'Signe entre ligne $row1 colonne $col1 et ligne $row2 colonne $col2 : la première est plus petite';
  }

  @override
  String get g56Contradicted => 'non respecté';

  @override
  String get g57Objective =>
      'Remplissez la grille avec les nombres à partir de 1 pour que chaque nombre touche le suivant.';

  @override
  String get g57Rule1 =>
      'Toucher inclut les diagonales : un nombre a jusqu\'à huit voisins.';

  @override
  String get g57Rule2 =>
      'Chaque case est utilisée une fois et chaque nombre apparaît une fois.';

  @override
  String get g57Rule3 =>
      'Touchez une case, puis un nombre. Touchez le même nombre pour l\'effacer.';

  @override
  String get g57Rule4 =>
      'Le premier et le dernier nombre sont toujours donnés.';

  @override
  String get g57Tip1 =>
      'Partez d\'un nombre donné : ses voisins sont les seuls endroits possibles pour le suivant.';

  @override
  String get g57Tip2 =>
      'Quand deux nombres donnés sont proches, comptez les cases entre eux : l\'écart doit être comblé exactement.';

  @override
  String get g57Tip3 =>
      'Une case d\'angle n\'a que trois voisins : la chaîne doit souvent passer directement par elle.';

  @override
  String get g57ChainDone => 'La chaîne va d\'un bout à l\'autre.';

  @override
  String get g57NumberTwice => 'Un nombre est utilisé plus d\'une fois.';

  @override
  String g57NotTouching(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nombres ne touchent pas le suivant.',
      one: '$count nombre ne touche pas le suivant.',
    );
    return '$_temp0';
  }

  @override
  String get g57ChooseNumber => 'Choisissez un nombre pour cette case.';

  @override
  String g57LeftNext(num count, Object next) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Encore $count cases — le suivant est $next.',
      one: 'Encore $count case — le suivant est $next.',
    );
    return '$_temp0';
  }

  @override
  String get g57AlreadyPlaced => 'déjà placé';

  @override
  String get g57NextNeeded => 'le suivant attendu';

  @override
  String get g57NotTouchingNext => 'ne touche pas le suivant';

  @override
  String get g58Objective =>
      'Remplissez la grille avec les nombres à partir de 1 pour que chaque nombre soit à côté du suivant.';

  @override
  String get g58Rule1 =>
      '« À côté » signifie seulement en ligne ou en colonne : les diagonales ne comptent pas.';

  @override
  String get g58Tip1 =>
      'Avec seulement quatre directions, une case d\'angle a deux voisins : la chaîne doit y tourner.';

  @override
  String get g58Tip2 =>
      'Deux nombres donnés qui diffèrent de deux ont exactement une case entre eux, qui doit toucher les deux.';

  @override
  String get g58Tip3 =>
      'C\'est Hidato sans diagonales, ce qui rend chaque pas bien plus contraint.';

  @override
  String get g59Objective =>
      'Remplissez la grille pour que chaque ligne et colonne contienne chaque chiffre une fois et que chaque cage atteigne sa cible.';

  @override
  String get g59Rule1 => 'Touchez une case, puis un chiffre pour le placer.';

  @override
  String get g59Rule2 =>
      'Une cage est le groupe entouré en gras ; son étiquette commence par l\'opérateur, comme +12 ou ×24.';

  @override
  String get g59Rule3 =>
      'La soustraction et la division marchent dans les deux sens.';

  @override
  String get g59Rule4 => 'Une cage avec un simple nombre contient ce chiffre.';

  @override
  String get g59Tip1 =>
      'Une cage de deux cases avec un grand produit n\'admet souvent qu\'une paire.';

  @override
  String get g59Tip2 =>
      'Commencez là où une cage croise une ligne presque pleine : la cage restreint le chiffre et la ligne exclut le reste.';

  @override
  String get g59Tip3 =>
      'Calcudoku est le même puzzle que Cages de calcul, avec l\'opérateur écrit en premier.';

  @override
  String get g60Objective =>
      'Remplissez chaque région avec les nombres de 1 à sa taille, sans que deux cases qui se touchent aient le même nombre.';

  @override
  String get g60Rule1 =>
      'Une région de trois cases contient 1, 2 et 3, chacun une seule fois.';

  @override
  String get g60Rule2 =>
      'Toucher inclut les diagonales : un nombre a jusqu\'à huit voisins où il ne peut pas se répéter.';

  @override
  String get g60Rule4 =>
      'Les nombres donnés sont en gras et ne peuvent pas être modifiés.';

  @override
  String get g60Tip1 =>
      'Commencez par les plus petites régions. Une région de deux cases n\'a que deux dispositions.';

  @override
  String get g60Tip2 =>
      'Un 1 exclut le 1 des huit cases autour, ce qui règle souvent d\'un coup une région voisine.';

  @override
  String get g60Tip3 =>
      'Quand une grande région entoure une petite, la petite se résout généralement en premier.';

  @override
  String get g60AllRegions => 'Toutes les régions sont correctement remplies.';

  @override
  String get g60RepeatedInRegion => 'Un nombre est répété dans une région.';

  @override
  String g60PairsTouching(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count paires de cases voisines partagent un nombre.',
      one: '$count paire de cases voisines partage un nombre.',
    );
    return '$_temp0';
  }

  @override
  String g60RegionHolds(Object highest) {
    return 'Cette région contient de 1 à $highest : choisissez-en un.';
  }

  @override
  String g60CellsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Encore $count cases.',
      one: 'Encore $count case.',
    );
    return '$_temp0';
  }

  @override
  String get g60TooLarge => 'trop grand pour cette région';

  @override
  String g60Region(Object region, Object size) {
    return 'région $region de $size cases';
  }

  @override
  String get g61Objective =>
      'Divisez toute la grille en régions, une autour de chaque point, pour que chaque région reste identique après un demi-tour autour de son point.';

  @override
  String get g61Rule1 =>
      'Chaque case appartient à une seule région, et chaque région contient exactement un point.';

  @override
  String get g61Rule2 =>
      'Une région doit rester identique après une rotation de 180° autour de son point.';

  @override
  String get g61Rule3 =>
      'Une région doit être d\'un seul tenant : des cases qui ne se touchent que par un coin ne sont pas reliées.';

  @override
  String get g61Rule4 =>
      'Touchez une case pour la donner à la galaxie la plus proche qui peut la prendre. Touchez encore pour passer aux autres, et appuyez longuement pour l\'effacer.';

  @override
  String get g61Tip1 =>
      'Chaque toucher prend la case et son reflet à la fois : vous placez toujours une paire symétrique.';

  @override
  String get g61Tip2 =>
      'Commencez par les coins et les bords. Une case près du bord ne peut appartenir qu\'à un point près du même bord : il n\'y a souvent qu\'un choix.';

  @override
  String get g61Tip3 =>
      'Un point au centre d\'une case peut ne posséder que cette case ; un point sur une arête ou un coin en possède toujours au moins deux ou quatre.';

  @override
  String get g61AllWhole => 'Chaque galaxie est complète et symétrique.';

  @override
  String g61NotJoined(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count galaxies ne sont pas d\'un seul tenant.',
      one: '$count galaxie n\'est pas d\'un seul tenant.',
    );
    return '$_temp0';
  }

  @override
  String g61NoMirror(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cases n\'ont pas de reflet dans leur galaxie.',
      one: '$count case n\'a pas de reflet dans sa galaxie.',
    );
    return '$_temp0';
  }

  @override
  String get g61AllClaimed =>
      'Toutes les cases sont prises : vérifiez les formes.';

  @override
  String g61LeftClaim(num count, Object galaxy) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Encore $count cases à prendre. Galaxie $galaxy en cours.',
      one: 'Encore $count case à prendre. Galaxie $galaxy en cours.',
    );
    return '$_temp0';
  }

  @override
  String get g61ClearClaims => 'Effacer mes choix';

  @override
  String g61Detail(num count, Object size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$size×$size · $count galaxies',
      one: '$size×$size · $count galaxie',
    );
    return '$_temp0';
  }

  @override
  String g61Galaxy(Object number) {
    return 'Galaxie $number';
  }

  @override
  String g61GalaxyCell(Object number) {
    return 'galaxie $number';
  }

  @override
  String get g61Unclaimed => 'libre';

  @override
  String get g61Dot => 'point';

  @override
  String g61OutOfReach(Object number) {
    return 'hors de portée de la galaxie $number';
  }

  @override
  String g61Options(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count options',
      one: '$count option',
    );
    return '$_temp0';
  }

  @override
  String get g62Objective =>
      'Coloriez chaque case en clair ou en foncé pour que chaque couleur forme une seule région connexe, sans carré 2×2 d\'une seule couleur.';

  @override
  String get g62Rule1 =>
      'Connexe signifie relié côté à côté : se toucher par un coin ne compte pas.';

  @override
  String get g62Rule2 =>
      'Chaque case finit d\'une couleur ou de l\'autre ; aucune ne reste vide.';

  @override
  String get g62Rule3 =>
      'Touchez une case pour la faire défiler : vide, clair, foncé, vide.';

  @override
  String get g62Rule4 =>
      'Les cases données sont marquées et ne peuvent pas être modifiées.';

  @override
  String get g62Tip1 =>
      'Cherchez une case où une couleur formerait un bloc 2×2. L\'autre couleur est alors forcée.';

  @override
  String get g62Tip2 =>
      'Une couleur ne peut pas être isolée. Si colorier une case couperait une région en deux, elle doit prendre l\'autre couleur.';

  @override
  String get g62Tip3 =>
      'Les coins sont un bon départ : un coin et ses deux voisines se déterminent souvent mutuellement.';

  @override
  String get g62AllWhole =>
      'Les deux régions sont d\'un seul tenant, sans bloc 2×2.';

  @override
  String g62Blocks(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count carrés 2×2 sont d\'une seule couleur.',
      one: '$count carré 2×2 est d\'une seule couleur.',
    );
    return '$_temp0';
  }

  @override
  String get g62LightSplit => 'La région claire est en plusieurs morceaux.';

  @override
  String get g62DarkSplit => 'La région foncée est en plusieurs morceaux.';

  @override
  String get g62BothSplit => 'Les deux régions sont en plusieurs morceaux.';

  @override
  String g62CellsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Encore $count cases à colorier.',
      one: 'Encore $count case à colorier.',
    );
    return '$_temp0';
  }

  @override
  String get commonClearColours => 'Effacer mes couleurs';

  @override
  String get g62Light => 'clair';

  @override
  String get g62Dark => 'foncé';

  @override
  String get g62InBlock => 'dans un carré 2×2 d\'une seule couleur';

  @override
  String get g63Objective =>
      'Un jeu complet de dominos est posé face visible, mais les traits entre eux manquent. Associez des cases voisines pour retrouver chaque domino.';

  @override
  String get g63Rule1 =>
      'Chaque domino couvre deux cases qui partagent un côté.';

  @override
  String get g63Rule2 =>
      'Chaque domino du jeu apparaît une seule fois : deux paires ne peuvent pas être identiques.';

  @override
  String get g63Rule3 => 'Chaque case appartient à un seul domino.';

  @override
  String get g63Rule4 =>
      'Touchez une case puis une voisine pour les associer ; touchez deux fois une case associée pour défaire la paire.';

  @override
  String get g63Tip1 =>
      'Commencez par une paire de nombres qui n\'apparaît qu\'une fois sur toute la grille : ce domino n\'a qu\'une place possible.';

  @override
  String get g63Tip2 =>
      'Le décompte ci-dessous montre les dominos qui manquent. Un nombre présent à peu d\'endroits mérite un coup d\'œil.';

  @override
  String get g63Tip3 =>
      'Une case d\'angle n\'a que deux voisines, elle est donc souvent réglée tôt.';

  @override
  String get g63AllFound => 'Tous les dominos sont trouvés.';

  @override
  String g63UsedTwice(Object dominoes) {
    return 'Vous avez utilisé $dominoes plus d\'une fois.';
  }

  @override
  String get g63TapNeighbour => 'Touchez maintenant une case voisine.';

  @override
  String g63StillToFind(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Encore $count dominos à trouver.',
      one: 'Encore $count domino à trouver.',
    );
    return '$_temp0';
  }

  @override
  String get g63ClearPairings => 'Effacer mes paires';

  @override
  String g63Set(Object range) {
    return 'Le jeu $range';
  }

  @override
  String get g63RevealDomino => 'Révéler un domino';

  @override
  String g63Domino(Object low, Object high) {
    return 'Domino $low $high';
  }

  @override
  String get g63ToFind => 'à trouver';

  @override
  String get g63Found => 'trouvé';

  @override
  String get g63Paired => 'associée';

  @override
  String get g63Unpaired => 'libre';

  @override
  String get g63Duplicate => 'domino en double';

  @override
  String get g64Objective =>
      'Tracez une seule boucle fermée passant par les cercles. Elle relie des cases voisines, ne se croise jamais et n\'a pas à passer partout.';

  @override
  String get g64Rule1 =>
      'Cercle blanc : la boucle le traverse en ligne droite et doit tourner dans au moins une des cases de part et d\'autre.';

  @override
  String get g64Rule2 =>
      'Cercle noir : la boucle tourne sur le cercle et doit aller tout droit dans les deux cases qui suivent de chaque côté.';

  @override
  String get g64Rule3 =>
      'Touchez entre deux cases voisines pour tracer ou effacer ce segment.';

  @override
  String get g64Rule4 => 'Chaque cercle doit se trouver sur la boucle.';

  @override
  String get g64Tip1 =>
      'Un cercle noir au bord ne peut tourner que d\'une façon : commencez par là.';

  @override
  String get g64Tip2 =>
      'Deux cercles blancs côte à côte vont tous deux tout droit : la boucle les longe et doit tourner juste après.';

  @override
  String get g64Tip3 =>
      'Un cercle noir a besoin de deux cases libres de chaque côté : il ne peut jamais toucher le bord dans le sens où il va.';

  @override
  String get g64AllDone =>
      'Une seule boucle, et tous les cercles sont respectés.';

  @override
  String get g64TapBetween =>
      'Touchez entre deux cases pour tracer un segment.';

  @override
  String g64Branches(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cases ont plus de deux segments.',
      one: '$count case a plus de deux segments.',
    );
    return '$_temp0';
  }

  @override
  String g64LooseEnds(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count extrémités libres : la boucle doit se fermer.',
      one: '$count extrémité libre : la boucle doit se fermer.',
    );
    return '$_temp0';
  }

  @override
  String g64CirclesBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cercles ne sont pas respectés.',
      one: '$count cercle n\'est pas respecté.',
    );
    return '$_temp0';
  }

  @override
  String g64SegmentsDrawn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count segments tracés.',
      one: '$count segment tracé.',
    );
    return '$_temp0';
  }

  @override
  String get g64EraseLoop => 'Effacer ma boucle';

  @override
  String get g64Circles => 'Cercles';

  @override
  String get g64RevealSegment => 'Révéler un segment';

  @override
  String g64Segment(Object row1, Object col1, Object row2, Object col2) {
    return 'Segment entre ligne $row1 colonne $col1 et ligne $row2 colonne $col2';
  }

  @override
  String get g64Drawn => 'tracé';

  @override
  String get g65Objective =>
      'Grisez des cases pour que chaque coin numéroté touche exactement ce nombre de cases grisées, et que toutes les cases non grisées restent reliées.';

  @override
  String get g65Rule1 =>
      'Un nombre est posé sur un coin, pas dans une case, et compte les cases autour de ce coin : quatre à l\'intérieur, deux sur un bord, une dans un coin de la grille.';

  @override
  String get g65Rule2 =>
      'Les cases non grisées forment la rivière, d\'un seul tenant : reliées côté à côté, jamais seulement par un coin.';

  @override
  String get g65Rule3 =>
      'Touchez une case pour la faire défiler : vide, grisée, libre, vide.';

  @override
  String get g65Rule4 =>
      'Marquer une case libre est une note pour vous, et la rivière est jugée sur elles.';

  @override
  String get g65Tip1 =>
      'Un 0 règle d\'un coup toutes les cases autour, et un 4 aussi.';

  @override
  String get g65Tip2 =>
      'Un coin de la grille ne touche qu\'une case : son nombre donne directement la réponse pour cette case.';

  @override
  String get g65Tip3 =>
      'Attention aux diagonales grisées : deux cases qui ne se touchent que par un coin ne relient pas la rivière, une diagonale la coupe donc en deux.';

  @override
  String get g65AllDone =>
      'Tous les coins correspondent et la rivière est d\'un seul tenant.';

  @override
  String g65CornersBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count coins ne peuvent plus être satisfaits.',
      one: '$count coin ne peut plus être satisfait.',
    );
    return '$_temp0';
  }

  @override
  String get g65Split => 'La rivière est en plusieurs morceaux.';

  @override
  String get g65AllDecided =>
      'Toutes les cases sont décidées : vérifiez les coins.';

  @override
  String get g65ClearShading => 'Effacer mon grisé';

  @override
  String g65Corner(Object row, Object col, Object value) {
    return 'Coin $row, $col : $value';
  }

  @override
  String get g65CannotSatisfy => 'impossible à satisfaire';

  @override
  String get g65Clear => 'libre';

  @override
  String get g65BesideBroken => 'à côté d\'un coin impossible à satisfaire';

  @override
  String get commonTurn => 'Tourner';

  @override
  String get commonFlip => 'Retourner';

  @override
  String get commonPickPieceFirst => 'Choisissez d\'abord une pièce.';

  @override
  String get commonPieceNoFit => 'Cette pièce ne rentre pas là.';

  @override
  String commonPiece(Object name) {
    return 'Pièce $name';
  }

  @override
  String get commonInTray => 'dans le plateau';

  @override
  String commonOnBoardAt(Object row, Object col) {
    return 'sur le plateau, ligne $row colonne $col';
  }

  @override
  String commonTurnNumber(Object turn) {
    return 'rotation $turn';
  }

  @override
  String commonPiecesPlaced(Object placed, Object total) {
    return '$placed pièces posées sur $total.';
  }

  @override
  String get g66Objective =>
      'Grisez un rectangle autour de chaque nombre, aussi grand que le nombre l\'indique, en laissant l\'eau non grisée d\'un seul tenant.';

  @override
  String get g66Rule1 =>
      'Chaque bloc grisé est un rectangle contenant exactement un nombre, et son aire est égale à ce nombre.';

  @override
  String get g66Rule2 =>
      'Deux rectangles grisés ne se touchent jamais, pas même par un coin.';

  @override
  String get g66Rule3 =>
      'Toutes les cases non grisées doivent être reliées, côté à côté.';

  @override
  String get g66Rule4 => 'Aucun bloc 2×2 ne peut être entièrement non grisé.';

  @override
  String get g66Rule5 =>
      'Touchez une case pour la faire défiler : vide, eau, grisée, vide.';

  @override
  String get g66Tip1 =>
      'Un 1 est son propre rectangle : toutes les cases autour sont de l\'eau.';

  @override
  String get g66Tip2 =>
      'C\'est la règle du 2×2 qui fait le travail : tout 2×2 d\'eau signifie qu\'un rectangle doit l\'atteindre.';

  @override
  String get g66Tip3 =>
      'Un nombre près d\'un bord a moins de formes possibles : un 6 à une case du bord ne peut être que 2×3.';

  @override
  String get g66AllDone =>
      'Tous les rectangles conviennent et l\'eau est d\'un seul tenant.';

  @override
  String g66WaterBlocks(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count blocs 2×2 ne sont que de l\'eau.',
      one: '$count bloc 2×2 n\'est que de l\'eau.',
    );
    return '$_temp0';
  }

  @override
  String get g66NotRectangle => 'Un bloc grisé n\'est pas un rectangle.';

  @override
  String get g66WrongNumber => 'Un bloc grisé ne correspond pas à son nombre.';

  @override
  String get g66CornerTouch => 'Deux blocs grisés se touchent par un coin.';

  @override
  String get g66WaterSplit => 'L\'eau est en plusieurs morceaux.';

  @override
  String get g66AllDecided =>
      'Toutes les cases sont décidées : vérifiez les rectangles.';

  @override
  String commonCellsLeftToDecide(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Encore $count cases à décider.',
      one: 'Encore $count case à décider.',
    );
    return '$_temp0';
  }

  @override
  String get g66Water => 'eau';

  @override
  String get g67Objective =>
      'Placez des triangles noirs dans les cases blanches pour que chaque zone blanche restante soit un rectangle, droit ou incliné à 45°.';

  @override
  String get g67Rule1 =>
      'Un triangle remplit une demi-case, coupée d\'un coin à l\'autre. Un au plus par case.';

  @override
  String get g67Rule2 =>
      'Un nombre sur un mur noir compte les triangles des cases juste à côté.';

  @override
  String get g67Rule3 =>
      'Touchez près d\'un coin d\'une case pour y mettre un triangle ; touchez le même coin pour l\'enlever.';

  @override
  String get g67Rule4 =>
      'Touchez le centre d\'une case pour y mettre un point, une note indiquant qu\'aucun triangle n\'y va.';

  @override
  String get g67Tip1 =>
      'Un 0 signifie que toutes les cases à côté restent entièrement blanches.';

  @override
  String get g67Tip2 =>
      'Les rectangles inclinés sont bordés de triangles sur tout leur pourtour : quatre forment le plus petit losange.';

  @override
  String get g67Tip3 =>
      'Un coin blanc ne peut jamais être pointu : si une zone finit en pointe à 45°, quelque chose cloche à côté.';

  @override
  String get g67AllDone => 'Chaque zone blanche est un rectangle.';

  @override
  String g67NumbersBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nombres ne peuvent plus être respectés.',
      one: '$count nombre ne peut plus être respecté.',
    );
    return '$_temp0';
  }

  @override
  String get g67NotRectangle =>
      'Une zone blanche ne peut plus être un rectangle.';

  @override
  String get g67TapCorner =>
      'Touchez un coin d\'une case pour poser un triangle.';

  @override
  String g67TrianglesPlaced(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count triangles posés.',
      one: '$count triangle posé.',
    );
    return '$_temp0';
  }

  @override
  String get g67ClearTriangles => 'Effacer mes triangles';

  @override
  String get g67Triangles => 'Triangles';

  @override
  String g67WallNumbered(Object number) {
    return 'mur numéro $number';
  }

  @override
  String get g67CannotMeet => 'impossible à respecter';

  @override
  String get commonSatisfied => 'respecté';

  @override
  String get g67TriNE => 'triangle dans le coin nord-est';

  @override
  String get g67TriSE => 'triangle dans le coin sud-est';

  @override
  String get g67TriSW => 'triangle dans le coin sud-ouest';

  @override
  String get g67TriNW => 'triangle dans le coin nord-ouest';

  @override
  String get g67Dotted => 'pointée';

  @override
  String get g67BreaksRectangle => 'casse un rectangle';

  @override
  String get g68Objective =>
      'Placez des pièces sur le plateau et effacez des lignes aussi longtemps que possible.';

  @override
  String get g68Rule1 =>
      'Faites glisser une pièce du plateau vers la grille. Ou touchez une pièce, puis l\'endroit où doit aller son centre.';

  @override
  String get g68Rule2 =>
      'Une ligne ou colonne entièrement remplie s\'efface aussitôt.';

  @override
  String get g68Rule3 =>
      'Les pièces ne tournent pas. Trois nouvelles arrivent quand les trois sont posées.';

  @override
  String get g68Rule4 =>
      'La partie se termine quand aucune pièce restante ne rentre.';

  @override
  String get g68Rule5 =>
      'Chaque case posée rapporte 1. Une ligne rapporte 10, et plusieurs à la fois davantage : 30 pour deux, 60 pour trois.';

  @override
  String get g68Tip1 =>
      'Gardez de la place pour le grand carré 3×3 et la barre de cinq : ce sont eux qui prennent le plus d\'espace.';

  @override
  String get g68Tip2 =>
      'Effacer une ligne et une colonne ensemble compte pour deux lignes.';

  @override
  String get g68NoRoom => 'Plus de place pour aucune pièce.';

  @override
  String get g68TapMiddle => 'Touchez l\'endroit où va le centre de la pièce.';

  @override
  String get g68DragHint =>
      'Faites glisser une pièce sur la grille, ou touchez-la puis une case.';

  @override
  String get g68Lines => 'Lignes';

  @override
  String get g68NoRoomBanner => 'Plus de place';

  @override
  String g68FinalScore(num count, Object score) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Score final : $score · $count lignes',
      one: 'Score final : $score · $count ligne',
    );
    return '$_temp0';
  }

  @override
  String get g68Filled => 'remplie';

  @override
  String g68PieceOf(Object number) {
    return 'Pièce $number sur 3';
  }

  @override
  String get g68Placed => 'posée';

  @override
  String g68Squares(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cases',
      one: '$count case',
    );
    return '$_temp0';
  }

  @override
  String g68Size(Object width, Object height) {
    return '$width de large sur $height de haut';
  }

  @override
  String get g68FitsNowhere => 'ne rentre nulle part';

  @override
  String get g69Objective =>
      'Remplissez exactement la silhouette sombre avec les sept pièces : deux grands triangles, un moyen, deux petits, un carré et un parallélogramme.';

  @override
  String get g69Rule1 =>
      'Faites glisser une pièce du plateau vers la grille, ou touchez-la puis touchez la grille.';

  @override
  String get g69Rule2 =>
      'Faites glisser une pièce sur la grille pour la déplacer. Touchez-la pour la sélectionner.';

  @override
  String get g69Rule3 =>
      'Avec les boutons sous la grille, tournez la pièce choisie d\'un quart de tour, retournez-la ou renvoyez-la au plateau.';

  @override
  String get g69Rule4 =>
      'Les pièces ne peuvent ni se chevaucher ni dépasser. Toute disposition qui remplit la forme compte.';

  @override
  String get g69Tip1 =>
      'Placez d\'abord les deux grands triangles : ils fixent l\'essentiel de la forme.';

  @override
  String get g69Tip2 => 'Seul le parallélogramme change quand on le retourne.';

  @override
  String get g69Tip3 =>
      'La figure est dessinée tournée de 45° par rapport à l\'image habituelle : le carré classique repose sur un coin.';

  @override
  String get g69Filled => 'La silhouette est remplie.';

  @override
  String get g69Overlap => 'Deux pièces se chevauchent.';

  @override
  String get g69Spill => 'Une pièce dépasse de la forme.';

  @override
  String get g69DragHint => 'Faites glisser une pièce sur la silhouette.';

  @override
  String get g69BackToTray => 'Retour au plateau';

  @override
  String g69Board(Object name, Object covered) {
    return 'Plateau, silhouette $name, $covered parties couvertes sur 32';
  }

  @override
  String get g69PieceLarge => 'grand triangle';

  @override
  String get g69PieceMedium => 'triangle moyen';

  @override
  String get g69PieceSmall => 'petit triangle';

  @override
  String get g69PieceSquare => 'carré';

  @override
  String get g69PieceParallelogram => 'parallélogramme';

  @override
  String get g69Square => 'Carré';

  @override
  String get g69Rectangle => 'Rectangle';

  @override
  String get g69Triangle => 'Triangle';

  @override
  String get g69Parallelogram => 'Parallélogramme';

  @override
  String get g69Trapezoid => 'Trapèze';

  @override
  String get g69House => 'Maison';

  @override
  String get g69Arrow => 'Flèche';

  @override
  String get g69Hexagon => 'Hexagone';

  @override
  String get g69Sailboat => 'Voilier';

  @override
  String get g69Tent => 'Tente';

  @override
  String get g69Steps => 'Marches';

  @override
  String get g69Bridge => 'Pont';

  @override
  String get g69LetterT => 'Lettre T';

  @override
  String get g69Boot => 'Botte';

  @override
  String get g69Rocket => 'Fusée';

  @override
  String get g69Hourglass => 'Sablier';

  @override
  String get g69Lamp => 'Lampe';

  @override
  String get g69Chevron => 'Chevron';

  @override
  String get g69Signpost => 'Panneau indicateur';

  @override
  String get g69Turtle => 'Tortue';

  @override
  String get g70Objective =>
      'Placez les douze pentominos dans le rectangle, sans trou ni chevauchement.';

  @override
  String get g70Rule1 =>
      'Choisissez une pièce dans le plateau. Tournez-la ou retournez-la avec les boutons, puis faites-la glisser sur la grille ou touchez l\'endroit où va son centre.';

  @override
  String get g70Rule2 => 'Touchez une pièce sur la grille pour la reprendre.';

  @override
  String get g70Rule3 =>
      'Chaque plateau compte exactement 60 cases : douze pièces de cinq.';

  @override
  String get g70Rule4 =>
      'Le chrono démarre avec votre première pièce. Votre meilleur temps est gardé pour chaque plateau.';

  @override
  String get g70Tip1 =>
      'Remplissez d\'abord les coins et les bords ; le X et le U y sont malcommodes.';

  @override
  String get g70Tip2 =>
      'Un trou fermé qui n\'est pas un multiple de cinq cases ne peut jamais être rempli : l\'indice vous dira quand vos pièces ne peuvent plus aboutir.';

  @override
  String get g70Tip3 => 'Le 3×20 n\'a que deux solutions. Le 6×10 en a 2 339.';

  @override
  String get g70NoAnswer =>
      'Ces pièces ne peuvent pas toutes rester : aucune solution ne les garde.';

  @override
  String get commonHintTimeout => 'Aucun indice trouvé à temps. Réessayez.';

  @override
  String get g70AllFit => 'Les douze pièces sont placées.';

  @override
  String get g70TurnHint =>
      'Tournez-la ou retournez-la, puis faites-la glisser ou touchez sa place.';

  @override
  String commonLevelNumber(Object number) {
    return 'Niveau $number';
  }

  @override
  String get commonLevelPrevious => 'Niveau précédent';

  @override
  String get commonLevelNext => 'Niveau suivant';

  @override
  String get commonRestartDeal => 'Recommencer cette donne';

  @override
  String get commonPar => 'Par';

  @override
  String commonParIs(Object par) {
    return 'Le par est de $par.';
  }

  @override
  String commonPerfectPar(Object par) {
    return 'Une résolution parfaite : le par est de $par.';
  }

  @override
  String get commonColorTeal => 'Bleu canard';

  @override
  String get commonColorIndigo => 'Indigo';

  @override
  String get commonColorBrown => 'Marron';

  @override
  String get commonColorSilver => 'Argent';

  @override
  String get g71Objective =>
      'Versez jusqu\'à ce que chaque tube ne contienne qu\'une couleur.';

  @override
  String get g71Rule1 =>
      'Touchez un tube, puis où verser. La couleur du dessus se verse, autant qu\'il en tient.';

  @override
  String get g71Rule2 =>
      'Vous pouvez verser sur la même couleur ou dans un tube vide.';

  @override
  String get g71Rule3 =>
      'Annuler reprend un coup. Chaque donne a une solution.';

  @override
  String get g71Tip1 =>
      'Gardez un tube vide en réserve aussi longtemps que possible.';

  @override
  String get g71Tip2 =>
      'Si vous êtes bloqué, l\'indice dit si la position peut encore être résolue.';

  @override
  String get g71BallNoFit => 'Cette boule ne peut pas aller là.';

  @override
  String get g71PourNoFit => 'On ne peut pas verser ça là.';

  @override
  String get g71DeadEnd =>
      'Cette position n\'a pas de solution : annulez quelques coups.';

  @override
  String get g71AllSorted => 'Tous les tubes sont triés.';

  @override
  String get g71NoMoves => 'Plus aucun coup : annulez ou recommencez.';

  @override
  String get g71TapBallTarget => 'Touchez maintenant où va la boule du dessus.';

  @override
  String get g71TapPourTarget => 'Touchez maintenant où verser.';

  @override
  String get g71TapTube =>
      'Touchez un tube, puis celui où déplacer sa couleur du dessus.';

  @override
  String g71SortedIn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Trié en $count coups',
      one: 'Trié en $count coup',
    );
    return '$_temp0';
  }

  @override
  String g71Tube(Object number, Object count) {
    return 'Tube $number sur $count';
  }

  @override
  String g71BottomToTop(Object colours) {
    return 'de bas en haut : $colours';
  }

  @override
  String get g71Complete => 'complet';

  @override
  String get g72Objective =>
      'Versez jusqu\'à ce que chaque tube ne contienne qu\'une couleur, niveau après niveau.';

  @override
  String get g72Rule3 =>
      'Chaque niveau est un puzzle fixe : six couleurs au début, douze à la fin. Tous ont une solution.';

  @override
  String get g72Tip1 =>
      'Remplissez tôt un tube d\'une seule couleur : cela libère de la place pour le reste.';

  @override
  String get g72Tip2 =>
      'Utilisez l\'indice pour vérifier si une position peut encore être résolue.';

  @override
  String get g73Objective =>
      'Déplacez les boules jusqu\'à ce que chaque tube ne contienne qu\'une couleur.';

  @override
  String get g73Rule1 =>
      'Touchez un tube, puis où va sa boule du dessus. Une seule boule bouge à la fois.';

  @override
  String get g73Rule2 =>
      'Une boule peut aller sur une boule de même couleur ou dans un tube vide.';

  @override
  String get g73Tip1 =>
      'Déplacer une boule à la fois demande plus de coups que verser : prévoyez l\'ordre avant de remplir un tube libre.';

  @override
  String get g74Objective =>
      'Faites sauter les pions jusqu\'à n\'en laisser qu\'un, dans le trou central.';

  @override
  String get g74Rule1 =>
      'Touchez un pion, puis un trou vide à deux cases, en haut, en bas, à gauche ou à droite. Le pion sauté est retiré.';

  @override
  String get g74Rule2 =>
      'La partie se termine quand aucun saut n\'est possible. Un pion au centre est une fin parfaite ; moins il en reste, mieux c\'est.';

  @override
  String get g74Rule3 => 'Annuler reprend un saut.';

  @override
  String get g74Tip1 => 'Videz les bras de la croix avant le centre.';

  @override
  String get g74Tip2 =>
      'Les pions coincés dans un coin d\'un bras ne peuvent plus jamais être atteints.';

  @override
  String get g74NoJump => 'Ce pion ne peut pas sauter.';

  @override
  String get g74BadJump =>
      'Un pion saute par-dessus un voisin dans un trou vide.';

  @override
  String get g74DeadEnd =>
      'Cette position ne peut pas être terminée : annulez quelques sauts.';

  @override
  String get g74HintTimeout =>
      'Aucun indice trouvé à temps d\'ici. Annulez et réessayez.';

  @override
  String get g74Solved => 'Il reste un pion, sur le trou d\'arrivée.';

  @override
  String get g74NotOnFinish =>
      'Il reste un pion, mais pas sur le trou d\'arrivée.';

  @override
  String g74Stuck(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Plus de saut possible. Il reste $count pions.',
      one: 'Plus de saut possible. Il reste $count pion.',
    );
    return '$_temp0';
  }

  @override
  String get g74TapHole => 'Touchez un trou en surbrillance pour y sauter.';

  @override
  String get g74TapPeg => 'Touchez un pion, puis le trou où il saute.';

  @override
  String get g74Pegs => 'Pions';

  @override
  String get g74Jumps => 'Sauts';

  @override
  String g74LeftCount(Object count) {
    return '$count restants';
  }

  @override
  String get g74SolvedBang => 'Résolu !';

  @override
  String g74PegsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pions restants',
      one: '$count pion restant',
    );
    return '$_temp0';
  }

  @override
  String get g74LastPegFinish => 'Le dernier pion est sur le trou d\'arrivée.';

  @override
  String get g74UndoTryAnother => 'Annulez pour essayer autrement.';

  @override
  String get g74NextPattern => 'Motif suivant';

  @override
  String get g74PatternPrevious => 'Motif précédent';

  @override
  String get g74PatternNext => 'Motif suivant';

  @override
  String get g74Peg => 'pion';

  @override
  String get g74FinishHole => 'trou d\'arrivée';

  @override
  String get g74CanLand => 'on peut atterrir ici';

  @override
  String get g75Objective =>
      'Réduisez chaque motif à un seul pion, au centre du losange.';

  @override
  String get g75Rule2 =>
      'Chaque niveau part d\'un motif différent. Le trou cerclé du milieu est l\'endroit où doit finir le dernier pion.';

  @override
  String get g75Rule3 =>
      'Annuler reprend un saut. Chaque motif a une solution.';

  @override
  String get g75Tip1 =>
      'Travaillez de l\'extérieur vers l\'intérieur : les pions loin du centre ont le plus besoin d\'aide pour revenir.';

  @override
  String get g75Tip2 =>
      'L\'indice vous dit aussi quand une position ne peut plus être terminée.';

  @override
  String get g75Cross => 'Croix';

  @override
  String get g75LowCross => 'Croix basse';

  @override
  String get g75LongCross => 'Croix longue';

  @override
  String get g75Plus => 'Plus';

  @override
  String get g75Tee => 'Té';

  @override
  String get g75Arrow => 'Flèche';

  @override
  String get g75Fountain => 'Fontaine';

  @override
  String get g75Ring => 'Anneau';

  @override
  String get g75Pyramid => 'Pyramide';

  @override
  String get g75Hourglass => 'Sablier';

  @override
  String get g75Window => 'Fenêtre';

  @override
  String get g75Diamond => 'Losange';

  @override
  String get g75Square => 'Carré';

  @override
  String get g76Objective =>
      'Écartez les autres voitures pour que la voiture rouge sorte par la sortie de droite.';

  @override
  String get g76Rule1 =>
      'Les voitures ne glissent qu\'en avant et en arrière, dans leur propre voie.';

  @override
  String get g76Rule2 =>
      'Faites glisser une voiture, ou touchez-la puis une case de sa voie.';

  @override
  String get g76Rule3 =>
      'Un coup est un glissement, quelle que soit la distance. Le par est le nombre minimal de coups du niveau.';

  @override
  String get g76Tip1 =>
      'Réfléchissez à l\'envers : qu\'est-ce qui doit bouger avant la voiture qui bloque la rouge ?';

  @override
  String get g76Tip2 =>
      'L\'indice donne toujours le premier coup d\'une solution la plus courte.';

  @override
  String get g76CarBlocked =>
      'Cette voiture est bloquée devant. Reculez-la ou dégagez le passage.';

  @override
  String get g76BlockNoSlide => 'Ce bloc ne peut pas glisser là.';

  @override
  String get g76WayOut => 'La sortie est dégagée !';

  @override
  String get g76LotEmpty => 'Le parking est vide !';

  @override
  String get g76DragCar =>
      'Faites glisser une voiture dans sa voie, ou touchez-la puis une case.';

  @override
  String get g76DragBlock =>
      'Faites glisser un bloc dans sa voie, ou touchez-le puis une case.';

  @override
  String get g76TapLane =>
      'Touchez une case de sa voie pour l\'y faire glisser.';

  @override
  String g76TapCar(Object count) {
    return 'Touchez une voiture pour l\'avancer, ou faites-la glisser. Encore $count.';
  }

  @override
  String get g76FacingRight => 'tournée vers la droite';

  @override
  String get g76FacingLeft => 'tournée vers la gauche';

  @override
  String get g76FacingDown => 'tournée vers le bas';

  @override
  String get g76FacingUp => 'tournée vers le haut';

  @override
  String get g76LyingAcross => 'à l\'horizontale';

  @override
  String get g76StandingUp => 'à la verticale';

  @override
  String g76Target(Object letter) {
    return 'Cible $letter';
  }

  @override
  String g76Vehicle(Object letter) {
    return 'Véhicule $letter';
  }

  @override
  String g76FromTo(Object row1, Object col1, Object row2, Object col2) {
    return 'de la ligne $row1 colonne $col1 à la ligne $row2 colonne $col2';
  }

  @override
  String get g77Objective =>
      'Faites glisser les blocs de bois jusqu\'à ce que le bloc rouge sorte par l\'ouverture de droite.';

  @override
  String get g77Rule1 =>
      'Les blocs couchés glissent à gauche et à droite ; les blocs debout, en haut et en bas.';

  @override
  String get g77Rule2 =>
      'Faites glisser un bloc, ou touchez-le puis une case de sa voie.';

  @override
  String get g77Rule3 =>
      'Un coup est un glissement, quelle que soit la distance. Le par est le nombre minimal de coups d\'un niveau.';

  @override
  String get g77Tip1 =>
      'Trouvez le bloc qui gêne le rouge, puis demandez-vous ce qui gêne celui-là.';

  @override
  String get g77Tip2 => 'Trente niveaux, de deux à vingt-cinq coups.';

  @override
  String get g78Objective => 'Faites sortir toutes les voitures du parking.';

  @override
  String get g78Rule1 =>
      'Une voiture sort en avançant, du côté de ses phares, dès que rien ne la gêne jusqu\'au bord.';

  @override
  String get g78Rule2 =>
      'Touchez une voiture pour l\'avancer au maximum, et la faire sortir si la voie est libre. Faites-la glisser pour reculer ou la déplacer dans sa voie.';

  @override
  String get g78Rule3 =>
      'Un coup est une avancée ou un glissement. Le par est le nombre minimal de coups d\'un niveau.';

  @override
  String get g78Tip1 =>
      'Une voiture bloquée devant devra peut-être reculer pour laisser passer une voiture qui croise.';

  @override
  String get g78Tip2 =>
      'Les voitures face à une voie vide peuvent toujours partir en premier.';

  @override
  String get g79Objective =>
      'Placez et tournez les pièces pour que chaque paire de bords en contact corresponde, avec les bords plats tout autour de l\'extérieur.';

  @override
  String get g79Rule1 =>
      'Touchez une pièce pour la tourner d\'un quart de tour dans le sens horaire.';

  @override
  String get g79Rule2 =>
      'Faites glisser une pièce sur une autre pour les échanger, ou appuyez longuement sur l\'une puis touchez sa place.';

  @override
  String get g79Rule3 =>
      'Les bords correspondent s\'ils ont la même couleur et le même symbole.';

  @override
  String get g79Tip1 =>
      'Les pièces à deux bords plats sont des coins ; à un bord plat, des côtés.';

  @override
  String get g79Tip2 =>
      'Construisez d\'abord le bord, puis avancez vers l\'intérieur.';

  @override
  String get g79RedCircle => 'cercle rouge';

  @override
  String get g79BlueTriangle => 'triangle bleu';

  @override
  String get g79YellowSquare => 'carré jaune';

  @override
  String get g79GreenDiamond => 'losange vert';

  @override
  String get g79Flat => 'plat';

  @override
  String get g79AllMatch => 'Tous les bords correspondent.';

  @override
  String get g79TapWhere => 'Touchez l\'endroit où doit aller cette pièce.';

  @override
  String g79EdgesWrong(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bords ne correspondent pas.',
      one: '$count bord ne correspond pas.',
    );
    return '$_temp0';
  }

  @override
  String g79RoughBorder(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bords à motif sont sur le pourtour.',
      one: '$count bord à motif est sur le pourtour.',
    );
    return '$_temp0';
  }

  @override
  String get g79TapTurn => 'Touchez pour tourner, glissez pour échanger.';

  @override
  String get g79HideMismatches => 'Masquer les erreurs';

  @override
  String get g79ShowMismatches => 'Afficher les erreurs';

  @override
  String get g79PlacePiece => 'Placer une pièce';

  @override
  String g79PieceEdges(Object north, Object east, Object south, Object west) {
    return 'pièce avec nord $north, est $east, sud $south, ouest $west';
  }

  @override
  String get g79PickedUp => 'prise';

  @override
  String get g80Objective =>
      'Placez des miroirs pour que le laser traverse chaque cible.';

  @override
  String get g80Rule1 =>
      'Touchez une case vide pour poser un miroir ; touchez encore pour le tourner, une troisième fois pour l\'enlever.';

  @override
  String get g80Rule2 =>
      'Chaque niveau donne exactement le nombre de miroirs nécessaire, pas plus.';

  @override
  String get g80Rule3 =>
      'Les murs arrêtent le rayon. Les miroirs gris sont fixes. Les cibles le laissent passer.';

  @override
  String get g80Tip1 => 'Suivez le rayon à rebours depuis la dernière cible.';

  @override
  String get g80Tip2 => 'Un miroir fixe peut vous économiser l\'un des vôtres.';

  @override
  String get g80NoMirrors =>
      'Plus de miroirs : déplacez-en un que vous avez posé.';

  @override
  String get g80AllLit => 'Toutes les cibles sont éclairées.';

  @override
  String g80TargetsLit(num all, Object lit) {
    String _temp0 = intl.Intl.pluralLogic(
      all,
      locale: localeName,
      other: '$lit cibles éclairées sur $all.',
      one: '$lit cible éclairée sur $all.',
    );
    return '$_temp0';
  }

  @override
  String get g80Mirrors => 'Miroirs';

  @override
  String get g80Lit => 'Éclairées';

  @override
  String get g80Target => 'cible';

  @override
  String get g80TargetLit => 'éclairée';

  @override
  String get g80YourMirror => 'votre miroir';

  @override
  String get g80FixedMirror => 'miroir fixe';

  @override
  String get commonRestartPuzzle => 'Recommencer ce puzzle';

  @override
  String commonRowNumber(Object number) {
    return 'Ligne $number';
  }

  @override
  String get commonColorAmber => 'Ambre';

  @override
  String get g81Objective =>
      'Trouvez les miroirs cachés dans la boîte avec le moins de lasers possible.';

  @override
  String get g81Rule1 =>
      'Touchez un port sur le bord pour tirer un laser. L\'entrée et la sortie sont marquées du même numéro.';

  @override
  String get g81Rule2 =>
      'Touchez une case pour y marquer un miroir : / puis \\ puis rien.';

  @override
  String get g81Rule3 =>
      'Appuyez sur Vérifier quand vous pensez les avoir. C\'est juste si chaque laser sortirait de votre boîte comme de la vraie. Une vérification ratée coûte 5.';

  @override
  String get g81Tip1 =>
      'Un laser qui ressort en face de son entrée n\'a croisé aucun miroir.';

  @override
  String get g81Tip2 =>
      'Le score, ce sont les lasers tirés plus les vérifications ratées : plus c\'est bas, mieux c\'est.';

  @override
  String get g81Top => 'haut';

  @override
  String get g81Right => 'droite';

  @override
  String get g81Bottom => 'bas';

  @override
  String get g81Left => 'gauche';

  @override
  String get g81AlreadyFired => 'Déjà tiré : ce laser vous a tout dit.';

  @override
  String g81NotYet(num count, Object cost) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Pas encore : $count lasers sortiraient autrement. Cela coûte $cost.',
      one: 'Pas encore : $count laser sortirait autrement. Cela coûte $cost.',
    );
    return '$_temp0';
  }

  @override
  String get g81FoundThem => 'Vous les avez trouvés.';

  @override
  String get g81TapPort => 'Touchez un port sur le bord pour tirer un laser.';

  @override
  String g81MirrorsMarked(Object marked, Object total) {
    return '$marked miroirs marqués sur $total.';
  }

  @override
  String get g81RestartBox => 'Recommencer cette boîte';

  @override
  String get g81Lasers => 'Lasers';

  @override
  String g81FoundScore(Object score) {
    return 'Trouvés avec un score de $score';
  }

  @override
  String g81LasersCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lasers',
      one: '$count laser',
    );
    return '$_temp0';
  }

  @override
  String g81WrongChecks(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vérifications ratées',
      one: '$count vérification ratée',
    );
    return '$_temp0';
  }

  @override
  String get g81NewBox => 'Nouvelle boîte';

  @override
  String get commonCheck => 'Vérifier';

  @override
  String get g81ShowMirror => 'Montrer un miroir';

  @override
  String g81Port(Object side, Object number) {
    return 'Port $side $number';
  }

  @override
  String get g81Fire => 'tirer';

  @override
  String g81Shot(Object label) {
    return 'tir $label';
  }

  @override
  String get g81Mirror => 'miroir';

  @override
  String get g81Marked => 'marqué';

  @override
  String get g82Objective =>
      'Barrez des nombres pour que ceux qui restent dans chaque ligne et colonne fassent l\'indice à côté, sans chiffre en double dans une ligne ou colonne.';

  @override
  String get g82Rule1 =>
      'Touchez un nombre pour le barrer ; touchez encore pour le rétablir.';

  @override
  String get g82Rule2 =>
      'Appuyez longuement sur un nombre pour l\'entourer comme sûr de rester.';

  @override
  String get g82Rule3 =>
      'L\'indice à droite est la cible de la ligne ; celui du dessous, celle de la colonne. Chaque puzzle a une seule solution.';

  @override
  String get g82Tip1 =>
      'Deux chiffres égaux dans une ligne : au moins un doit partir.';

  @override
  String get g82Tip2 =>
      'Une ligne dont les nombres font déjà l\'indice les garde tous.';

  @override
  String get g82AllMet => 'Toutes les sommes sont atteintes, sans répétition.';

  @override
  String g82Repeats(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nombres se répètent dans une ligne ou colonne terminée.',
      one: '$count nombre se répète dans une ligne ou colonne terminée.',
    );
    return '$_temp0';
  }

  @override
  String g82SumsMet(Object met, Object total) {
    return '$met sommes atteintes sur $total.';
  }

  @override
  String get g82HideRepeats => 'Masquer les répétitions';

  @override
  String get g82ShowRepeats => 'Afficher les répétitions';

  @override
  String g82Clue(Object what, Object target, Object sum) {
    return '$what, cible $target, actuellement $sum';
  }

  @override
  String get g82CrossedOut => 'barré';

  @override
  String get g82Circled => 'entouré';

  @override
  String get g82RepeatsLine => 'se répète dans une ligne terminée';

  @override
  String get g83Objective =>
      'Remplissez la grille pour que chaque ligne, colonne et région délimitée contienne chaque chiffre une fois.';

  @override
  String get g83Rule1 =>
      'Les régions sont irrégulières : chacune est entourée en gras et compte autant de cases que la grille est large.';

  @override
  String get g83Rule2 =>
      'Touchez une case, puis un chiffre. Les chiffres qui enfreignent une règle passent en rouge.';

  @override
  String get g83Rule3 => 'Chaque puzzle a une seule solution.';

  @override
  String get g83Tip1 =>
      'Les régions qui débordent sur une ligne ou une colonne peuvent forcer un chiffre dans la partie hors d\'elles.';

  @override
  String get g83ClearDigits => 'Effacer mes chiffres';

  @override
  String get g83Empty => 'Vides';

  @override
  String get g83Dealing => 'Préparation du puzzle…';

  @override
  String g83InCage(Object count, Object sum) {
    return 'dans une cage de $count faisant $sum';
  }

  @override
  String g83ArrowCircle(Object count) {
    return 'cercle d\'une flèche de $count';
  }

  @override
  String get g83OnArrow => 'sur une flèche';

  @override
  String get g84Objective =>
      'Remplissez la grille pour que chaque ligne, colonne et bloc contienne chaque chiffre une fois, et que les chiffres le long de chaque flèche fassent le chiffre de son cercle.';

  @override
  String get g84Rule1 =>
      'Une flèche part d\'un cercle. Les cases de sa tige font le chiffre du cercle ; elles peuvent se répéter si elles ne sont pas dans la même ligne, colonne ou bloc.';

  @override
  String get g84Tip1 =>
      'Un cercle est toujours plus grand que chaque chiffre de sa flèche.';

  @override
  String get g84Tip2 =>
      'Une flèche de deux cases sur une grille 1–9 ne peut jamais avoir un cercle de 1 ou 2.';

  @override
  String get g85Objective =>
      'Remplissez la grille pour que chaque ligne, colonne et bloc contienne chaque chiffre une fois, et que les chiffres de chaque cage en pointillé fassent le petit nombre dans son coin.';

  @override
  String get g85Rule1 => 'Aucun chiffre ne se répète dans une cage.';

  @override
  String get g85Rule3 =>
      'Chaque puzzle a une seule solution, souvent sans aucun chiffre donné.';

  @override
  String get g85Tip1 =>
      'Chaque ligne, colonne et bloc fait le même total : 21 en 6×6, 45 en 9×9.';

  @override
  String get g85Tip2 =>
      'Une cage de deux cases valant 3 ne peut contenir que 1 et 2.';

  @override
  String get g86Objective =>
      'Placez N dames sur un plateau N×N sans que deux partagent une ligne, une colonne ou une diagonale, puis trouvez toutes les autres façons.';

  @override
  String get g86Rule1 =>
      'Touchez une case pour placer une dame ; touchez-la encore pour l\'enlever.';

  @override
  String get g86Rule2 =>
      'Les dames qui s\'attaquent passent en rouge. Les cases ombrées sont attaquées.';

  @override
  String get g86Rule3 =>
      'Chaque taille a un nombre fixe de solutions : 2 en 4×4, 92 en 8×8. Chaque solution trouvée est conservée.';

  @override
  String get g86Tip1 =>
      'Une dame par ligne et par colonne : commencez par la ligne du haut et descendez.';

  @override
  String get g86Tip2 => 'Une dame dans un coin bloque toute une diagonale.';

  @override
  String get g86HintSolved =>
      'Résolu avec un indice : pas ajouté à votre collection.';

  @override
  String get g86FoundBefore =>
      'Vous avez déjà trouvé celle-ci. Videz le plateau et essayez-en une autre.';

  @override
  String get g86NoAnswer =>
      'Aucune solution ne garde ces dames : retirez-en une.';

  @override
  String get g86NoAttack => 'Aucune dame n\'en attaque une autre.';

  @override
  String g86UnderAttack(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dames sont attaquées.',
      one: '$count dame est attaquée.',
    );
    return '$_temp0';
  }

  @override
  String g86LeftToPlace(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Encore $count dames à placer.',
      one: 'Encore $count dame à placer.',
    );
    return '$_temp0';
  }

  @override
  String get g86HideAttacked => 'Masquer les cases attaquées';

  @override
  String get g86ShowAttacked => 'Afficher les cases attaquées';

  @override
  String get g86Queens => 'Dames';

  @override
  String get g86NewAnswer => 'Une nouvelle solution !';

  @override
  String g86AllFound(Object total, Object size) {
    return 'Vous avez trouvé les $total du $size×$size.';
  }

  @override
  String g86FoundOf(Object found, Object total, Object size) {
    return '$found sur $total trouvées pour le $size×$size.';
  }

  @override
  String get g86FindAnother => 'En trouver une autre';

  @override
  String get g86Clear => 'Effacer';

  @override
  String get g86Queen => 'dame';

  @override
  String get g86UnderAttackState => 'attaquée';

  @override
  String get g86Attacked => 'attaquée';

  @override
  String get g87Objective =>
      'Déplacez le cavalier pour qu\'il passe sur chaque case du plateau exactement une fois.';

  @override
  String get g87Rule1 =>
      'Touchez une case pour y poser le cavalier et commencer. En 5×5, seules les cases marquées peuvent lancer un parcours.';

  @override
  String get g87Rule2 =>
      'Puis touchez une case en surbrillance : le cavalier avance de deux cases dans un sens et d\'une dans l\'autre.';

  @override
  String get g87Rule3 =>
      'Annuler reprend un coup. Un nombre indique quand chaque case a été visitée.';

  @override
  String get g87Tip1 =>
      'Visitez d\'abord les cases avec peu d\'issues : coins et bords.';

  @override
  String get g87Tip2 =>
      'Aller toujours sur la case qui offre le moins de coups suivants trouve presque toujours un parcours.';

  @override
  String get g87NoStart =>
      'Aucun parcours ne peut commencer là : choisissez une case marquée.';

  @override
  String get g87BadMove =>
      'Le cavalier avance de deux cases dans un sens et d\'une dans l\'autre, vers une case pas encore visitée.';

  @override
  String get g87TapMarked => 'Touchez une case marquée pour commencer.';

  @override
  String get g87NoTourQuick =>
      'Aucun parcours trouvé rapidement d\'ici : essayez d\'annuler.';

  @override
  String get g87NoTourFinish =>
      'Aucun parcours ne peut être terminé d\'ici : annulez quelques coups.';

  @override
  String get g87AllVisited => 'Toutes les cases visitées !';

  @override
  String get g87TapPlace => 'Touchez une case pour placer le cavalier.';

  @override
  String g87StuckAfter(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Plus de coups après $count cases : annulez pour essayer un autre chemin.',
      one:
          'Plus de coups après $count case : annulez pour essayer un autre chemin.',
    );
    return '$_temp0';
  }

  @override
  String g87SquaresLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Encore $count cases.',
      one: 'Encore $count case.',
    );
    return '$_temp0';
  }

  @override
  String get g87Visited => 'Visitées';

  @override
  String get g87FullTour => 'Un parcours complet !';

  @override
  String g87StuckBanner(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bloqué après $count cases',
      one: 'Bloqué après $count case',
    );
    return '$_temp0';
  }

  @override
  String g87AllSquares(Object count) {
    return 'Les $count cases, chacune une fois.';
  }

  @override
  String get g87UndoAnother => 'Annulez pour trouver un autre chemin.';

  @override
  String g87Knight(Object move) {
    return 'cavalier, coup $move';
  }

  @override
  String g87VisitedOn(Object move) {
    return 'visitée au coup $move';
  }

  @override
  String get g87NotVisited => 'pas visitée';

  @override
  String get g87CanJump => 'le cavalier peut sauter ici';

  @override
  String get g87CanStart => 'un parcours peut commencer ici';

  @override
  String get g88Objective =>
      'Coloriez chaque pays pour que deux pays voisins n\'aient jamais la même couleur.';

  @override
  String get g88Rule1 =>
      'Choisissez une couleur en bas, puis touchez un pays pour le remplir. Touchez-le à nouveau avec la même couleur, ou utilisez la gomme, pour l\'effacer.';

  @override
  String get g88Rule2 =>
      'Les pays qui ne se touchent qu\'en un coin ne partagent pas de frontière.';

  @override
  String get g88Rule3 =>
      'Les pays marqués d\'un point sont déjà coloriés et ne changent pas. Ils ne laissent qu\'une solution.';

  @override
  String get g88Rule4 =>
      'Une frontière entre deux pays de même couleur devient rouge.';

  @override
  String get g88Tip1 =>
      'Cherchez un pays dont les voisins montrent déjà trois couleurs : il doit prendre la quatrième.';

  @override
  String get g88Tip2 =>
      'Chaque couleur a sa propre marque, pour les distinguer sans les voir.';

  @override
  String g88ColouredIn(Object time) {
    return 'Colorié en $time';
  }

  @override
  String g88Countries(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pays',
      one: '$count pays',
    );
    return '$_temp0';
  }

  @override
  String get g88NewMap => 'Nouvelle carte';

  @override
  String get g88AllColoured => 'Tous les pays sont coloriés !';

  @override
  String g88Clashes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pays ont la même couleur qu\'un voisin.',
      one: '$count pays a la même couleur qu\'un voisin.',
    );
    return '$_temp0';
  }

  @override
  String get g88PickColour => 'Choisissez une couleur, puis touchez un pays.';

  @override
  String g88Paint(Object colour) {
    return 'Peindre en $colour';
  }

  @override
  String get g88Eraser => 'Gomme';

  @override
  String g88Country(Object number) {
    return 'Pays $number';
  }

  @override
  String get g88Uncoloured => 'non colorié';

  @override
  String g88Borders(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'touche $count pays',
      one: 'touche $count pays',
    );
    return '$_temp0';
  }

  @override
  String get g88Clash => 'même couleur qu\'un voisin';

  @override
  String get g89Objective =>
      'Repassez chaque trait exactement une fois sans lever le crayon.';

  @override
  String get g89Rule1 =>
      'Touchez un point pour poser le crayon, puis glissez le long des traits, ou touchez un point cerclé après l\'autre.';

  @override
  String get g89Rule2 =>
      'Un trait ne peut être tracé qu\'une fois. Annuler retire le dernier trait.';

  @override
  String get g89Rule3 =>
      'Si les traits restants ne peuvent plus tous être tracés, vous êtes prévenu aussitôt.';

  @override
  String get g89Tip1 =>
      'Comptez les traits de chaque point. Si deux points en ont un nombre impair, commencez par l\'un : le dessin finit à l\'autre.';

  @override
  String get g89Tip2 =>
      'Évitez de prendre un trait qui est le seul chemin vers des traits pas encore tracés.';

  @override
  String get g89AllDrawn => 'Tous les traits sont tracés !';

  @override
  String get g89TouchDot => 'Touchez un point pour poser le crayon.';

  @override
  String get g89Stuck => 'Plus aucun trait depuis ce point : annulez.';

  @override
  String get g89CannotFinish =>
      'Les traits restants ne peuvent plus tous être tracés : annulez.';

  @override
  String g89LinesLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Encore $count traits.',
      one: 'Encore $count trait.',
    );
    return '$_temp0';
  }

  @override
  String get g89RestartDrawing => 'Recommencer ce dessin';

  @override
  String get g89Lines => 'Traits';

  @override
  String g89DrawnIn(Object time) {
    return 'Tracé en $time';
  }

  @override
  String get g89NewDrawing => 'Nouveau dessin';

  @override
  String g89LinesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count traits',
      one: '$count trait',
    );
    return '$_temp0';
  }

  @override
  String commonDot(Object number) {
    return 'Point $number';
  }

  @override
  String g89LinesLeftOf(num total, Object left) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$left traits sur $total restants',
      one: '$left trait sur $total restant',
    );
    return '$_temp0';
  }

  @override
  String get g89PenHere => 'crayon ici';

  @override
  String get g89CanDraw => 'on peut tracer jusqu\'ici';

  @override
  String get g90Objective =>
      'Trouvez des triplets jusqu\'à épuiser la pioche, le plus vite possible.';

  @override
  String get g90Rule1 =>
      'Chaque carte a quatre caractéristiques : le nombre de motifs, leur couleur, leur forme et leur remplissage.';

  @override
  String get g90Rule2 =>
      'Trois cartes forment un triplet quand chaque caractéristique est identique sur les trois, ou différente sur les trois.';

  @override
  String get g90Rule3 =>
      'Touchez trois cartes. Un triplet est retiré et remplacé ; sinon, on vous dit quelle caractéristique le casse.';

  @override
  String get g90Rule4 =>
      'Quand aucun triplet n\'est sur la table, trois cartes de plus sont distribuées.';

  @override
  String get g90Tip1 =>
      'Deux cartes quelconques n\'ont qu\'une seule carte qui les complète. Choisissez-en deux, déduisez la troisième, puis cherchez-la.';

  @override
  String get g90Tip2 =>
      'Un indice choisit deux cartes d\'un triplet, mais le temps n\'est alors pas enregistré.';

  @override
  String g90Circles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cercles',
      one: '$count cercle',
    );
    return '$_temp0';
  }

  @override
  String g90Triangles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count triangles',
      one: '$count triangle',
    );
    return '$_temp0';
  }

  @override
  String g90Squares(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count carrés',
      one: '$count carré',
    );
    return '$_temp0';
  }

  @override
  String get g90Blue => 'bleu';

  @override
  String get g90Amber => 'ambre';

  @override
  String get g90Pink => 'rose';

  @override
  String get g90Solid => 'plein';

  @override
  String get g90Striped => 'rayé';

  @override
  String get g90Outlined => 'contour seul';

  @override
  String get g90FeatCount => 'nombre';

  @override
  String get g90FeatColour => 'couleur';

  @override
  String get g90FeatShape => 'forme';

  @override
  String get g90FeatFill => 'remplissage';

  @override
  String g90NotTriple(Object features) {
    return 'Pas un triplet : ni tout identique ni tout différent pour $features.';
  }

  @override
  String get g90Triple => 'Triplet !';

  @override
  String get g90CardsAdded => 'Aucun triplet sur la table : 3 cartes ajoutées.';

  @override
  String get g90HintPicked =>
      'Deux cartes d\'un triplet sont choisies : trouvez la troisième.';

  @override
  String g90DeckCleared(Object time) {
    return 'Pioche vidée en $time';
  }

  @override
  String g90TriplesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count triplets',
      one: '$count triplet',
    );
    return '$_temp0';
  }

  @override
  String g90MissesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count erreurs',
      one: '$count erreur',
    );
    return '$_temp0';
  }

  @override
  String g90DeckLine(Object deck, Object misses) {
    return 'Pioche : $deck  ·  Erreurs : $misses';
  }

  @override
  String get g90TapThree => 'Touchez trois cartes qui forment un triplet.';

  @override
  String g90Card(Object number) {
    return 'Carte $number';
  }

  @override
  String get commonPicked => 'choisie';

  @override
  String get g93Objective =>
      'Trouvez la règle derrière cinq nombres et donnez le sixième.';

  @override
  String get g93Rule1 =>
      'Tapez votre réponse sur le pavé et appuyez sur Vérifier. Vous avez deux essais.';

  @override
  String get g93Rule2 =>
      'Chaque question a une seule réponse parmi les 50 sortes de suites que connaît le jeu ; la règle est montrée ensuite.';

  @override
  String get g93Rule3 =>
      'Les bonnes réponses à la suite forment une série. Une erreur, un abandon ou un saut y met fin ; une bonne réponse après un indice la garde sans l\'augmenter.';

  @override
  String get g93Tip1 =>
      'Regardez les écarts entre les nombres. S\'ils changent, regardez les écarts entre les écarts.';

  @override
  String get g93Tip2 =>
      'Si les nombres grandissent très vite, divisez chacun par le précédent.';

  @override
  String get g93Tip3 => 'L\'indice vous montre les écarts.';

  @override
  String g93NotValue(Object value) {
    return 'Pas $value : encore un essai.';
  }

  @override
  String get g93Tries => 'Essais';

  @override
  String g93SeqLabel(Object terms) {
    return 'Suite $terms, et ensuite ?';
  }

  @override
  String g93YourAnswer(Object answer) {
    return 'Votre réponse $answer';
  }

  @override
  String g93Gaps(Object gaps) {
    return 'Écarts : $gaps';
  }

  @override
  String get g93NextSequence => 'Suite suivante';

  @override
  String get g93GiveUp => 'Abandonner';

  @override
  String get g93RightHint => 'Juste, avec un indice.';

  @override
  String g93AnswerIs(Object answer) {
    return 'La réponse est $answer.';
  }

  @override
  String g93SeqAdd(Object a) {
    return 'Ajouter $a à chaque fois.';
  }

  @override
  String g93SeqTakeAway(Object a) {
    return 'Retirer $a à chaque fois.';
  }

  @override
  String get g93SeqDoubleEach => 'Doubler à chaque fois.';

  @override
  String get g93SeqTriple => 'Multiplier par 3 à chaque fois.';

  @override
  String get g93SeqTimesTen => 'Multiplier par 10 à chaque fois.';

  @override
  String get g93SeqHalve => 'Diviser par 2 à chaque fois.';

  @override
  String get g93SeqSquares => 'Carrés : n × n.';

  @override
  String g93SeqTwoSteps(Object a, Object b) {
    return 'Ajouter $a, puis $b, à tour de rôle.';
  }

  @override
  String get g93SeqEachTwice => 'Chaque nombre deux fois, en montant.';

  @override
  String get g93SeqTriangles =>
      'Nombres triangulaires : ajouter un de plus à chaque fois.';

  @override
  String get g93SeqCubes => 'Cubes : n × n × n.';

  @override
  String get g93SeqAddTwoBefore => 'Additionner les deux nombres précédents.';

  @override
  String get g93SeqTimesFour => 'Multiplier par 4 à chaque fois.';

  @override
  String get g93SeqTimesFive => 'Multiplier par 5 à chaque fois.';

  @override
  String g93SeqStepGrowsOne(Object a, Object b, Object c) {
    return 'Ajouter $a, puis $b, puis $c : le pas augmente de 1.';
  }

  @override
  String g93SeqStepGrowsMore(Object a, Object b, Object c, Object k) {
    return 'Ajouter $a, puis $b, puis $c : le pas augmente de $k.';
  }

  @override
  String g93SeqSquaresPlus(Object a) {
    return 'Carrés plus $a.';
  }

  @override
  String get g93SeqSquaresMinusOne => 'Carrés moins 1.';

  @override
  String g93SeqDoubleAdd(Object a) {
    return 'Doubler, puis ajouter $a.';
  }

  @override
  String g93SeqDoubleTakeAway(Object a) {
    return 'Doubler, puis retirer $a.';
  }

  @override
  String g93SeqTripleTakeAway(Object a) {
    return 'Multiplier par 3, puis retirer $a.';
  }

  @override
  String get g93SeqPrimes => 'Nombres premiers.';

  @override
  String get g93SeqOblong => 'n × (n + 1) : 1 × 2, 2 × 3, 3 × 4, etc.';

  @override
  String g93SeqStepDoubles(Object a, Object b, Object c) {
    return 'Ajouter $a, puis $b, puis $c : le pas double.';
  }

  @override
  String get g93SeqOddSquares => 'Carrés des nombres impairs.';

  @override
  String get g93SeqSquaresDown => 'Carrés, en descendant.';

  @override
  String g93SeqUpDown(Object a, Object b) {
    return 'Ajouter $a, puis retirer $b, à tour de rôle.';
  }

  @override
  String g93SeqTwoSequences(Object a, Object b) {
    return 'Deux suites alternent : l\'une ajoute $a, l\'autre ajoute $b.';
  }

  @override
  String get g93SeqPowersMinusOne => 'Un de moins que 2, 4, 8, 16, etc.';

  @override
  String g93SeqDoubleAddTurn(Object a) {
    return 'Doubler, puis ajouter $a, à tour de rôle.';
  }

  @override
  String get g93SeqTimesOneMore => 'Multiplier par 2, puis 3, puis 4, etc.';

  @override
  String get g93SeqAddThreeBefore =>
      'Additionner les trois nombres précédents.';

  @override
  String get g93SeqDoubleAddBefore =>
      'Doubler le dernier nombre et ajouter celui d\'avant.';

  @override
  String get g93SeqStepsSquares =>
      'Ajouter 1, puis 4, puis 9, puis 16 : des carrés.';

  @override
  String get g93SeqStepsPrimes =>
      'Ajouter 2, puis 3, puis 5, puis 7 : des nombres premiers.';

  @override
  String get g93SeqTetrahedral =>
      'Ajouter tour à tour les nombres triangulaires 1, 3, 6, 10…';

  @override
  String get g93SeqCubesPlusOne => 'Cubes plus 1.';

  @override
  String get g93SeqCentredSquares =>
      'Ajouter 4, puis 8, puis 12 : le pas augmente de 4.';

  @override
  String get g93SeqPowersPlusN =>
      '2ⁿ + n : une puissance de deux plus sa position.';

  @override
  String get g93SeqCollatz =>
      'Diviser par 2 un nombre pair ; un impair, fois 3 plus 1.';

  @override
  String get g93SeqAddDigits => 'Ajouter au nombre ses propres chiffres.';

  @override
  String g93SeqOneMoreDigit(Object a) {
    return 'Écrire un $a de plus à la fin.';
  }

  @override
  String get g93SeqNextDigit => 'Écrire le chiffre suivant à la fin.';

  @override
  String get g93SeqTimesMinusTwo => 'Multiplier par −2 à chaque fois.';

  @override
  String g93SeqTakeAwayMore(Object a, Object b, Object c) {
    return 'Retirer $a, puis $b, puis $c : un de plus à chaque fois.';
  }

  @override
  String get g93SeqDivideThree => 'Diviser par 3 à chaque fois.';

  @override
  String get g93SeqTimesTwoThree =>
      'Multiplier par 2, puis par 3, à tour de rôle.';

  @override
  String get g93SeqPrimeSquares => 'Carrés des nombres premiers.';

  @override
  String get g93SeqSumBefore =>
      'Chaque nombre est la somme de tous les précédents.';

  @override
  String g93SeqAddDouble(Object a) {
    return 'Ajouter $a, puis doubler, à tour de rôle.';
  }

  @override
  String get commonOpAdd => 'Additionner';

  @override
  String get commonOpSubtract => 'Soustraire';

  @override
  String get commonOpMultiply => 'Multiplier';

  @override
  String get commonOpDivide => 'Diviser';

  @override
  String commonPlace(Object number) {
    return 'Place $number';
  }

  @override
  String get commonUsed => 'utilisé';

  @override
  String commonMadeFrom(Object expression) {
    return 'obtenu par $expression';
  }

  @override
  String get commonRound => 'Manche';

  @override
  String commonPoints(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count points',
      one: '$count point',
    );
    return '$_temp0';
  }

  @override
  String get commonNextRound => 'Manche suivante';

  @override
  String get commonRight => 'Juste !';

  @override
  String get commonMinus => 'Moins';

  @override
  String get commonLives => 'Vies';

  @override
  String get commonOutOfLives => 'Plus de vies';

  @override
  String commonRightCount(Object count) {
    return '$count bonnes réponses';
  }

  @override
  String get commonNewRun => 'Nouvelle partie';

  @override
  String get commonYourPick => 'votre choix';

  @override
  String commonSecondsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count secondes',
      one: '$count seconde',
    );
    return '$_temp0';
  }

  @override
  String get g91Objective =>
      'Utilisez les quatre nombres, chacun une fois, avec + − × ÷ pour faire 24.';

  @override
  String get g91Rule1 =>
      'Touchez un nombre, une opération, puis un autre nombre : les deux deviennent leur résultat, à la place du second.';

  @override
  String get g91Rule2 =>
      'Continuez jusqu\'à ce qu\'il reste un nombre. Si c\'est 24, vous gagnez.';

  @override
  String get g91Rule3 =>
      'La division est exacte : les fractions comme 8/3 sont gardées.';

  @override
  String get g91Rule4 =>
      'Annuler reprend une étape. Chaque donne est faisable.';

  @override
  String get g91Rule5 =>
      'Résolvez des donnes à la suite pour faire une série. Un indice, la réponse ou un saut y met fin.';

  @override
  String get g91Tip1 =>
      'Cherchez deux nombres qui font 24 ensemble (3 et 8, 4 et 6, 2 et 12) et construisez l\'un avec le reste.';

  @override
  String get g91Tip2 =>
      'Les donnes difficiles demandent une fraction en route, ou ont très peu de solutions.';

  @override
  String get g91DivZero => 'Impossible de diviser par zéro.';

  @override
  String g91NotTwentyFour(Object value) {
    return 'Cela fait $value, pas 24 : annulez et réessayez.';
  }

  @override
  String get g91NoLonger => 'On ne peut plus faire 24 avec ceux-ci : annulez.';

  @override
  String g91NextStep(Object step) {
    return 'Étape suivante : $step';
  }

  @override
  String g91WithHelp(Object expression) {
    return '$expression, avec de l\'aide';
  }

  @override
  String get g91NextDeal => 'Donne suivante';

  @override
  String get g91OneAnswer => 'Une solution';

  @override
  String get g91TapNumber => 'Touchez un nombre.';

  @override
  String get g91NowOperation => 'Maintenant une opération, ou un autre nombre.';

  @override
  String get g91NowSecond => 'Maintenant le second nombre.';

  @override
  String get g91Answer => 'Réponse';

  @override
  String get g92Objective =>
      'Combinez six nombres avec + − × ÷ pour approcher le plus possible de la cible.';

  @override
  String get g92Rule2 =>
      'Chaque étape doit donner un entier supérieur à zéro. Pas besoin d\'utiliser tous les nombres.';

  @override
  String get g92Rule3 =>
      'Atteignez la cible et la manche se termine. Sinon, appuyez sur Terminé : votre nombre le plus proche compte.';

  @override
  String get g92Rule4 =>
      'Exact rapporte 10, à 5 près 7, à 10 près 5. Une partie compte cinq manches ; chaque cible peut être atteinte exactement.';

  @override
  String get g92Tip1 =>
      'Approchez-vous d\'abord de la cible avec les grands nombres, puis corrigez l\'écart avec les petits.';

  @override
  String get g92Tip2 =>
      'Multiplier par un petit nombre puis ajouter ou retirer un autre, c\'est l\'approche habituelle.';

  @override
  String get g92SubOrder =>
      'Retirez le plus petit du plus grand : les résultats restent au-dessus de zéro.';

  @override
  String get g92NotExact => 'Cela ne se divise pas exactement.';

  @override
  String g92Exact(Object expression, Object target) {
    return 'Exact ! $expression = $target. +10';
  }

  @override
  String g92ClosestPts(Object value, Object off, Object points) {
    return 'Le plus proche : $value, à $off. +$points';
  }

  @override
  String g92OneWay(Object answer, Object target) {
    return 'Une façon : $answer = $target';
  }

  @override
  String g92RoundsDetail(Object scores, Object max) {
    return 'Manches : $scores (sur $max)';
  }

  @override
  String get g92Dealing => 'Distribution…';

  @override
  String g92TargetLabel(Object target) {
    return 'Cible $target';
  }

  @override
  String g92ClosestSoFar(Object value, Object off) {
    return 'Le plus proche pour l\'instant : $value (à $off).';
  }

  @override
  String g92DonePoints(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Terminé : $count points',
      one: 'Terminé : $count point',
    );
    return '$_temp0';
  }

  @override
  String get g94Objective =>
      'Trouvez l\'élément sur cinq qui n\'a pas sa place.';

  @override
  String get g94Rule1 =>
      'Quatre éléments ont un point commun : une forme, une couleur, un type de nombre, un groupe de mots. Touchez le cinquième.';

  @override
  String get g94Rule2 =>
      'Chaque manche a une seule réponse ; la raison s\'affiche après votre choix.';

  @override
  String get g94Rule3 =>
      'Une partie compte 100 manches et 3 vies. Un mauvais choix coûte une vie.';

  @override
  String get g94Rule4 =>
      'Les manches se corsent : les formes varient davantage, les nombres suivent des règles plus subtiles et les mots viennent de groupes plus proches.';

  @override
  String get g94Tip1 =>
      'Vérifiez chaque caractéristique tour à tour : pour les formes, la forme, la couleur, le remplissage et la taille.';

  @override
  String get g94Tip2 =>
      'Pour les nombres, essayez pair et impair, multiples, carrés et premiers.';

  @override
  String g94AllRounds(Object count) {
    return 'Les $count manches !';
  }

  @override
  String g94OutOfLivesAt(Object round) {
    return 'Plus de vies à la manche $round';
  }

  @override
  String g94RoundOf(Object round, Object total) {
    return 'Manche $round sur $total : lequel n\'a pas sa place ?';
  }

  @override
  String get g94TapOdd => 'Touchez l\'intrus.';

  @override
  String g94RightReason(Object reason) {
    return 'Juste ! $reason';
  }

  @override
  String g94WrongReason(Object reason) {
    return 'Pas celui-là. $reason';
  }

  @override
  String g94Item(Object number) {
    return 'Élément $number';
  }

  @override
  String get g94TheOdd => 'l\'intrus';

  @override
  String get g95Objective =>
      'Regardez un motif tracé sur les points, puis retracez-le.';

  @override
  String get g95Rule1 => 'Le motif est tracé trait par trait, puis caché.';

  @override
  String get g95Rule2 =>
      'Tracez-le d\'un seul geste, ou touchez les points dans l\'ordre. Un trait qui passe sur un point libre l\'inclut, comme sur un verrouillage de téléphone.';

  @override
  String get g95Rule3 =>
      'Levez le doigt pour vérifier. Les motifs commencent à 4 points et gagnent un point toutes les deux bonnes réponses, jusqu\'à 9.';

  @override
  String get g95Rule4 =>
      'Vous avez 3 vies. Un motif faux en coûte une et montre le bon.';

  @override
  String get g95Tip1 =>
      'Dites-vous la forme : « en bas, en travers, en haut en diagonale ».';

  @override
  String get g95Tip2 => 'Repérez où il commence : le premier point est cerclé.';

  @override
  String get g95Watch => 'Regardez…';

  @override
  String g95DrawNow(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'À vous : $count points.',
      one: 'À vous : $count point.',
    );
    return '$_temp0';
  }

  @override
  String g95DotsOf(Object drawn, Object total) {
    return '$drawn points sur $total.';
  }

  @override
  String get g95NotQuite => 'Pas tout à fait : le bon motif est en vert.';

  @override
  String get g95ClearDrawing => 'Effacer mon tracé';

  @override
  String g95PatternsRight(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count motifs réussis',
      one: '$count motif réussi',
    );
    return '$_temp0';
  }

  @override
  String g95DotPattern(Object count) {
    return 'Motif à $count points';
  }

  @override
  String get g95NextPattern => 'Motif suivant';

  @override
  String g95Drawn(Object order) {
    return 'tracé ${order}e';
  }

  @override
  String g95PatternOrder(Object order) {
    return 'motif ${order}e';
  }

  @override
  String get g96Objective =>
      'Trouvez l\'option qui est la forme tournée, pas retournée.';

  @override
  String get g96Rule1 =>
      'Une option est la forme tournée d\'un quart, d\'un demi ou de trois quarts de tour. Les autres sont son image miroir, ou une forme avec un carré déplacé.';

  @override
  String g96Rule2(Object seconds) {
    return 'Chaque manche dure $seconds secondes. Un bon choix rapporte 10 plus un point par seconde restante.';
  }

  @override
  String g96Rule3(Object rounds) {
    return 'Une partie compte $rounds manches ; les formes grandissent au fil du jeu.';
  }

  @override
  String get g96Tip1 =>
      'Choisissez un bout de la forme et suivez-le dans la rotation.';

  @override
  String get g96Tip2 =>
      'Une image miroir ne peut jamais correspondre en tournant : regardez de quel côté est la bosse.';

  @override
  String get g96QuarterCw => 'un quart de tour dans le sens horaire';

  @override
  String get g96HalfTurn => 'un demi-tour';

  @override
  String get g96QuarterCcw => 'un quart de tour dans le sens antihoraire';

  @override
  String g96TimeUp(Object option, Object turn) {
    return 'Temps écoulé ! L\'option $option était $turn.';
  }

  @override
  String g96RightTurn(Object turn, Object points) {
    return 'Juste : $turn. +$points';
  }

  @override
  String g96NotThat(Object option, Object turn) {
    return 'Pas celle-là. L\'option $option était $turn.';
  }

  @override
  String g96RightOf(Object right, Object total) {
    return '$right sur $total justes';
  }

  @override
  String g96Shape(Object shape) {
    return 'Forme : $shape';
  }

  @override
  String get g96Which => 'Laquelle est tournée, pas retournée ?';

  @override
  String g96TimeLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Temps restant : $count secondes',
      one: 'Temps restant : $count seconde',
    );
    return '$_temp0';
  }

  @override
  String g96Option(Object number) {
    return 'Option $number';
  }

  @override
  String get g96TheTurned => 'la forme tournée';

  @override
  String get g97Objective =>
      'Touchez le nom de la couleur de l\'encre du mot, pas le mot lui-même.';

  @override
  String get g97Rule1 => 'BLEU écrit à l\'encre rouge : touchez ROUGE.';

  @override
  String get g97Rule2 =>
      'Parfois le mot correspond à son encre : impossible de simplement l\'éviter.';

  @override
  String g97Rule3(Object seconds, Object penalty) {
    return 'Vous avez $seconds secondes. Chaque erreur en coûte $penalty et met fin à votre série.';
  }

  @override
  String get g97Rule4 =>
      'À la fin, vous voyez votre propre effet Stroop : combien de temps en plus il vous a fallu quand le mot et l\'encre différaient.';

  @override
  String get g97Tip1 =>
      'Regardez la couleur, pas les lettres : floutez un peu votre regard.';

  @override
  String get g97Tip2 =>
      'La précision compte : une erreur coûte plus de temps qu\'une réponse réfléchie.';

  @override
  String g97Summary(num mistakes, Object streak) {
    String _temp0 = intl.Intl.pluralLogic(
      mistakes,
      locale: localeName,
      other: '$mistakes erreurs, meilleure série $streak.',
      one: '$mistakes erreur, meilleure série $streak.',
    );
    return '$_temp0';
  }

  @override
  String g97Slowed(Object ms) {
    return 'Les mots discordants vous ont ralenti de $ms ms';
  }

  @override
  String g97Faster(Object ms) {
    return 'Vous avez été $ms ms plus rapide sur les mots discordants';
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
  String get g97NameInk => 'Nommez la couleur de l\'ENCRE,\npas le mot.';

  @override
  String g97WordInInk(Object word, Object ink) {
    return 'Le mot $word, couleur de l’encre : $ink';
  }

  @override
  String g97RightStreak(Object streak) {
    return 'Juste : série de $streak';
  }

  @override
  String g97WrongPenalty(Object penalty) {
    return 'Faux : −$penalty s';
  }

  @override
  String get g98Objective => 'Touchez dès que le panneau devient vert.';

  @override
  String get g98Rule1 =>
      'Touchez le panneau pour commencer. Attendez tant qu\'il est sombre : l\'attente est aléatoire.';

  @override
  String get g98Rule2 =>
      'Quand il devient vert, touchez le plus vite possible.';

  @override
  String g98Rule3(Object ms) {
    return 'Toucher avant le vert, ou dans les $ms ms qui suivent (plus vite que quiconque peut réagir, donc au hasard), est un faux départ : la manche est rejouée.';
  }

  @override
  String get g98Rule4 => 'Dix manches ; votre score est la moyenne.';

  @override
  String get g98Tip1 => 'Gardez un doigt juste au-dessus du panneau.';

  @override
  String get g98Tip2 => 'Regardez le panneau, pas le doigt.';

  @override
  String get g98TapToStart => 'Touchez pour commencer';

  @override
  String g98RoundsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count manches',
      one: '$count manche',
    );
    return '$_temp0';
  }

  @override
  String get g98Tap => 'TOUCHEZ !';

  @override
  String get g98WaitGreen => 'Attendez le vert…';

  @override
  String g98RoundOf(Object round, Object total) {
    return 'Manche $round sur $total';
  }

  @override
  String get g98TooSoon => 'Trop tôt !';

  @override
  String g98TryAgain(Object round) {
    return 'Touchez pour rejouer la manche $round';
  }

  @override
  String g98Ms(Object ms) {
    return '$ms ms';
  }

  @override
  String g98TapForRound(Object round) {
    return 'Touchez pour la manche $round';
  }

  @override
  String g98AverageOf(Object count) {
    return 'Moyenne sur $count';
  }

  @override
  String get g98AvgMs => 'Moy. ms';

  @override
  String get g98BestMs => 'Meilleur ms';

  @override
  String g98AverageMs(Object ms) {
    return 'Moyenne $ms ms';
  }

  @override
  String g98FastSlow(Object fastest, Object slowest) {
    return 'Plus rapide $fastest ms, plus lent $slowest ms';
  }

  @override
  String g98FalseStarts(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count faux départs',
      one: '$count faux départ',
    );
    return '$_temp0';
  }

  @override
  String get g100Objective =>
      'Faites rouler la bille jusqu\'au but sans tomber dans un trou.';

  @override
  String get g100Rule1 =>
      'Glissez, utilisez les flèches ou les touches fléchées pour incliner le plateau. La bille roule jusqu\'à ce qu\'un mur l\'arrête.';

  @override
  String get g100Rule2 =>
      'En passant sur le but, la bille tombe dedans : niveau terminé.';

  @override
  String get g100Rule3 =>
      'En passant sur un trou, elle y tombe aussi, et revient au départ.';

  @override
  String g100Rule4(Object levels) {
    return 'Chaque niveau affiche son par, le minimum de coups possible. Terminez un niveau pour ouvrir le suivant ; il y en a $levels.';
  }

  @override
  String get g100Tip1 =>
      'Pensez à l\'envers : quels murs pourraient arrêter la bille dans l\'alignement du but ?';

  @override
  String get g100Tip2 =>
      'L\'indice montre le premier coup d\'un plus court chemin depuis la bille.';

  @override
  String get g100IntoHole => 'Dans un trou : retour au départ.';

  @override
  String g100LevelIn(num moves, Object level) {
    String _temp0 = intl.Intl.pluralLogic(
      moves,
      locale: localeName,
      other: 'Niveau $level en $moves coups',
      one: 'Niveau $level en $moves coup',
    );
    return '$_temp0';
  }

  @override
  String get g100ThatIsPar => 'C\'est le par !';

  @override
  String g100LevelInfo(Object level, Object total, Object size) {
    return 'Niveau $level/$total · $size×$size';
  }

  @override
  String g100Holes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count trous',
      one: '$count trou',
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
    return 'Bille ligne $ballRow, colonne $ballCol ; but ligne $goalRow, colonne $goalCol';
  }

  @override
  String g100Try(Object direction) {
    return 'Essayez : $direction.';
  }

  @override
  String get g100Swipe => 'Glissez pour incliner le plateau.';

  @override
  String g100Tilt(Object direction) {
    return 'Incliner : $direction';
  }

  @override
  String get g94OthersCircles => 'Toutes les autres sont des cercles.';

  @override
  String get g94OthersTriangles => 'Toutes les autres sont des triangles.';

  @override
  String get g94OthersSquares => 'Toutes les autres sont des carrés.';

  @override
  String get g94OthersPentagons => 'Toutes les autres sont des pentagones.';

  @override
  String get g94OthersStars => 'Toutes les autres sont des étoiles.';

  @override
  String get g94OthersBlue => 'Toutes les autres sont bleues.';

  @override
  String get g94OthersAmber => 'Toutes les autres sont couleur ambre.';

  @override
  String get g94OthersGreen => 'Toutes les autres sont vertes.';

  @override
  String get g94OthersRed => 'Toutes les autres sont rouges.';

  @override
  String get g94OthersSolid => 'Toutes les autres sont pleines.';

  @override
  String get g94OthersOutlined => 'Toutes les autres ne sont que des contours.';

  @override
  String get g94OthersLarge => 'Toutes les autres sont grandes.';

  @override
  String get g94OthersSmall => 'Toutes les autres sont petites.';

  @override
  String get g94OthersEven => 'Tous les autres sont pairs.';

  @override
  String get g94OthersOdd => 'Tous les autres sont impairs.';

  @override
  String g94OthersMultiple(Object n) {
    return 'Tous les autres sont des multiples de $n.';
  }

  @override
  String get g94OthersTwoDigit => 'Tous les autres ont deux chiffres.';

  @override
  String get g94OthersSquareNumbers =>
      'Tous les autres sont des carrés parfaits.';

  @override
  String get g94OthersPrime => 'Tous les autres sont des nombres premiers.';

  @override
  String g94OthersDigitSum(Object n) {
    return 'Pour tous les autres, la somme des chiffres fait $n.';
  }

  @override
  String g94WordsFruits(Object word) {
    return 'Les quatre autres sont des fruits ; $word, non.';
  }

  @override
  String g94WordsVegetables(Object word) {
    return 'Les quatre autres sont des légumes ; $word, non.';
  }

  @override
  String g94WordsColours(Object word) {
    return 'Les quatre autres sont des couleurs ; $word, non.';
  }

  @override
  String g94WordsMammals(Object word) {
    return 'Les quatre autres sont des mammifères ; $word, non.';
  }

  @override
  String g94WordsBirds(Object word) {
    return 'Les quatre autres sont des oiseaux ; $word, non.';
  }

  @override
  String g94WordsFish(Object word) {
    return 'Les quatre autres sont des poissons ; $word, non.';
  }

  @override
  String g94WordsPlanets(Object word) {
    return 'Les quatre autres sont des planètes ; $word, non.';
  }

  @override
  String g94WordsMetals(Object word) {
    return 'Les quatre autres sont des métaux ; $word, non.';
  }

  @override
  String g94WordsInstruments(Object word) {
    return 'Les quatre autres sont des instruments de musique ; $word, non.';
  }

  @override
  String g94WordsDays(Object word) {
    return 'Les quatre autres sont des jours de la semaine ; $word, non.';
  }

  @override
  String g94WordsMonths(Object word) {
    return 'Les quatre autres sont des mois ; $word, non.';
  }

  @override
  String g94WordsBody(Object word) {
    return 'Les quatre autres sont des parties du corps ; $word, non.';
  }

  @override
  String g94WordsFurniture(Object word) {
    return 'Les quatre autres sont des meubles ; $word, non.';
  }

  @override
  String g94WordsTools(Object word) {
    return 'Les quatre autres sont des outils ; $word, non.';
  }

  @override
  String g94WordsVehicles(Object word) {
    return 'Les quatre autres sont des véhicules ; $word, non.';
  }

  @override
  String g94WordsTrees(Object word) {
    return 'Les quatre autres sont des arbres ; $word, non.';
  }

  @override
  String g94WordsSports(Object word) {
    return 'Les quatre autres sont des sports ; $word, non.';
  }

  @override
  String g94WordsWeather(Object word) {
    return 'Les quatre autres sont des phénomènes météo ; $word, non.';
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
  String get g94Circle => 'cercle';

  @override
  String get g94Triangle => 'triangle';

  @override
  String get g94Square => 'carré';

  @override
  String get g94Pentagon => 'pentagone';

  @override
  String get g94Star => 'étoile';

  @override
  String get g94DescBlue => 'de couleur bleue';

  @override
  String get g94DescAmber => 'de couleur ambre';

  @override
  String get g94DescGreen => 'de couleur verte';

  @override
  String get g94DescRed => 'de couleur rouge';

  @override
  String get g94DescSolid => 'avec remplissage';

  @override
  String get g94DescOutlined => 'contour seul';

  @override
  String get g94DescLarge => 'de grande taille';

  @override
  String get g94DescSmall => 'de petite taille';

  @override
  String get g99Objective =>
      'Chaque lettre d’un proverbe a été remplacée par une autre. Trouvez laquelle est laquelle.';

  @override
  String get g99Rule1 =>
      'Chaque lettre en remplace une autre, toujours la même, et jamais elle-même.';

  @override
  String get g99Rule2 =>
      'Touchez une lettre de l’énigme, puis la lettre qu’elle remplace selon vous. Toutes ses copies changent ensemble.';

  @override
  String get g99Rule3 =>
      'Les lettres vertes sont des indices et ne peuvent pas changer. Une lettre utilisée deux fois devient rouge.';

  @override
  String get g99Rule4 =>
      'Résolvez-la sans indice pour établir un meilleur temps.';

  @override
  String get g99Tip1 =>
      'Les mots d’une lettre sont souvent A ou Y. LE, LA et DE sont très courants.';

  @override
  String get g99Tip2 =>
      'La lettre la plus fréquente est souvent E, puis A ou S.';

  @override
  String get g99ClearLetters => 'Effacer mes lettres';

  @override
  String g99CrackedIn(Object time) {
    return 'Déchiffré en $time';
  }

  @override
  String get g99NewCipher => 'Nouveau code';

  @override
  String get g99AllPlacedWrong =>
      'Toutes les lettres sont placées, mais certaines sont fausses.';

  @override
  String get g99RedTwice =>
      'Une lettre rouge sert pour deux lettres différentes.';

  @override
  String get g99TapLetter => 'Touchez une lettre de l’énigme.';

  @override
  String g99PickFor(Object letter) {
    return 'Choisissez maintenant ce que remplace $letter.';
  }

  @override
  String g99Cipher(Object letter) {
    return 'Lettre codée $letter';
  }

  @override
  String g99Reads(Object letter) {
    return 'se lit $letter';
  }

  @override
  String get g99Unknown => 'inconnue';

  @override
  String get g99Clue => 'indice';

  @override
  String get g99UsedTwice => 'utilisée deux fois';

  @override
  String get g21Objective =>
      'Remplissez chaque case blanche pour que les réponses horizontales et verticales correspondent à leurs définitions.';

  @override
  String get g21Rule1 =>
      'Touchez une case pour la choisir ; touchez-la encore pour passer de l’horizontale à la verticale.';

  @override
  String get g21Rule2 => 'Tapez avec le clavier ci-dessous.';

  @override
  String get g21Rule3 =>
      'La définition mise en avant est celle à laquelle vous répondez.';

  @override
  String get g21Rule4 => 'Vérifier affiche les lettres fausses en rouge.';

  @override
  String get g21Tip1 =>
      'Commencez par les réponses dont vous êtes sûr ; les croisements font le reste.';

  @override
  String get g21Tip2 =>
      'Une lettre croisée sûre élimine la plupart des possibilités.';

  @override
  String get g21ChoosePuzzle => 'Choisir une grille';

  @override
  String get g21CheckLetters => 'Vérifier les lettres';

  @override
  String get g21RevealAnswer => 'Révéler cette réponse';

  @override
  String g21PuzzleComplete(Object name) {
    return '« $name » terminé';
  }

  @override
  String get g21Across => 'Horizontal';

  @override
  String get g21Down => 'Vertical';

  @override
  String g21ClueLine(Object number, Object direction, Object clue) {
    return '$number $direction : $clue';
  }

  @override
  String get g21Blocked => 'noire';

  @override
  String g21ClueNumber(Object number) {
    return 'définition $number';
  }

  @override
  String get g21Wrong => 'fausse';

  @override
  String g21Key(Object letter) {
    return 'Touche $letter';
  }

  @override
  String get settingsRate => 'Noter Gamez';

  @override
  String get settingsRateSubtitle => 'Laisse une note ou un avis sur le store.';

  @override
  String get storeCouldNotOpen =>
      'Impossible d\'ouvrir la page du store pour le moment.';

  @override
  String get updateTitle => 'Mise à jour disponible';

  @override
  String get updateBody =>
      'Une nouvelle version de Gamez est sortie. Tes scores et ta progression sont conservés.';

  @override
  String get updateNow => 'Mettre à jour';

  @override
  String get updateLater => 'Plus tard';

  @override
  String get updateRequiredTitle => 'Mise à jour requise';

  @override
  String get updateRequiredBody =>
      'Cette version de Gamez n\'est plus prise en charge. Mets-la à jour pour continuer à jouer. Tes scores et ta progression sont conservés.';
}
