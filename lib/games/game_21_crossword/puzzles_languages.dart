// Mini Crossword puzzles in the other languages.
//
// Spanish, German, French, Italian, Portuguese, Russian and Indonesian have
// their own grids: a lattice of three across and three down five-letter
// words, found by a solver over each language's everyday words and clued
// by hand. Every other language plays the English grids with the clues in its
// own language: Arabic, Hindi and Chinese here, the rest in
// clues_languages.dart.
library;

import 'clues_languages.dart';
import 'puzzles.dart';

/// The puzzles for [languageCode]; English for a language without its own.
List<CrosswordPuzzle> crosswordPuzzles(String languageCode) =>
    kCrosswordByLanguage[languageCode] ??
    _withClues[languageCode] ??
    kCrosswordPuzzles;

/// The English grids with each language's clues.
final Map<String, List<CrosswordPuzzle>> _withClues = {
  for (final MapEntry(key: code, value: puzzles) in kCrosswordClues.entries)
    code: [
      for (final (i, puzzle) in kCrosswordPuzzles.indexed)
        _reclued(puzzle, puzzles[i]),
    ],
};

CrosswordPuzzle _reclued(CrosswordPuzzle puzzle, List<String> texts) {
  final clues = [
    for (final (i, clue) in [...puzzle.across, ...puzzle.down].indexed)
      Clue(number: clue.number, answer: clue.answer, text: texts[i + 1]),
  ];
  return CrosswordPuzzle(
    name: texts.first,
    grid: puzzle.grid,
    across: clues.sublist(0, puzzle.across.length),
    down: clues.sublist(puzzle.across.length),
  );
}

/// The keyboard rows for [languageCode].
List<String> crosswordKeyRows(String languageCode) =>
    _keyRows[languageCode] ?? const ['QWERTYUIOP', 'ASDFGHJKL', 'ZXCVBNM'];

const Map<String, List<String>> _keyRows = {
  'es': ['QWERTYUIOP', 'ASDFGHJKLÑ', 'ZXCVBNM'],
  'de': ['QWERTZUIOPÜ', 'ASDFGHJKLÖÄ', 'YXCVBNM'],
  'fr': ['AZERTYUIOP', 'QSDFGHJKLM', 'WXCVBN'],
  'ru': ['ЙЦУКЕНГШЩЗХЪ', 'ФЫВАПРОЛДЖЭ', 'ЯЧСМИТЬБЮ'],
};

const Map<String, List<CrosswordPuzzle>> kCrosswordByLanguage = {
  'es': [
    CrosswordPuzzle(
      name: 'Cesta y costa',
      grid: ['CESTA', 'O#A#B', 'SOLAR', 'T#U#I', 'ANDAR'],
      across: [
        Clue(number: 1, answer: 'CESTA', text: 'Recipiente de mimbre con asa'),
        Clue(number: 4, answer: 'SOLAR', text: 'Relativo al Sol'),
        Clue(number: 5, answer: 'ANDAR', text: 'Moverse a pie'),
      ],
      down: [
        Clue(number: 1, answer: 'COSTA', text: 'Orilla del mar'),
        Clue(number: 2, answer: 'SALUD', text: 'Lo que se desea al brindar'),
        Clue(number: 3, answer: 'ABRIR', text: 'Lo contrario de cerrar'),
      ],
    ),
    CrosswordPuzzle(
      name: 'Ratón verde',
      grid: ['RIVAL', 'A#E#L', 'TORTA', 'O#D#V', 'NIEVE'],
      across: [
        Clue(number: 1, answer: 'RIVAL', text: 'Competidor, adversario'),
        Clue(number: 4, answer: 'TORTA', text: 'Pastel o bizcocho'),
        Clue(number: 5, answer: 'NIEVE', text: 'Cae blanca en invierno'),
      ],
      down: [
        Clue(number: 1, answer: 'RATON', text: 'Animal que persigue el gato'),
        Clue(number: 2, answer: 'VERDE', text: 'Color de la hierba'),
        Clue(number: 3, answer: 'LLAVE', text: 'Abre la cerradura'),
      ],
    ),
    CrosswordPuzzle(
      name: 'Canal lugar',
      grid: ['CALDO', 'A#U#T', 'NEGRO', 'A#A#Ñ', 'LARGO'],
      across: [
        Clue(
          number: 1,
          answer: 'CALDO',
          text: 'Sopa líquida de carne o verduras',
        ),
        Clue(number: 4, answer: 'NEGRO', text: 'Color de la noche'),
        Clue(number: 5, answer: 'LARGO', text: 'Lo contrario de corto'),
      ],
      down: [
        Clue(number: 1, answer: 'CANAL', text: 'Cauce artificial de agua'),
        Clue(number: 2, answer: 'LUGAR', text: 'Sitio, espacio'),
        Clue(number: 3, answer: 'OTOÑO', text: 'Estación de las hojas caídas'),
      ],
    ),
    CrosswordPuzzle(
      name: 'Noche de canto',
      grid: ['CANTO', 'A#O#V', 'LECHE', 'O#H#J', 'RUEDA'],
      across: [
        Clue(
          number: 1,
          answer: 'CANTO',
          text: 'Lo que hace un pájaro al amanecer',
        ),
        Clue(number: 4, answer: 'LECHE', text: 'Bebida blanca de la vaca'),
        Clue(number: 5, answer: 'RUEDA', text: 'Pieza redonda de un coche'),
      ],
      down: [
        Clue(number: 1, answer: 'CALOR', text: 'Lo que se siente en verano'),
        Clue(number: 2, answer: 'NOCHE', text: 'Cuando sale la luna'),
        Clue(number: 3, answer: 'OVEJA', text: 'Animal que da lana'),
      ],
    ),
    CrosswordPuzzle(
      name: 'Lápiz y limón',
      grid: ['LAPIZ', 'I#A#O', 'MORIR', 'O#T#R', 'NUEVO'],
      across: [
        Clue(
          number: 1,
          answer: 'LAPIZ',
          text: 'Sirve para escribir y se puede borrar',
        ),
        Clue(number: 4, answer: 'MORIR', text: 'Dejar de vivir'),
        Clue(number: 5, answer: 'NUEVO', text: 'Recién hecho, sin estrenar'),
      ],
      down: [
        Clue(number: 1, answer: 'LIMON', text: 'Fruta amarilla y ácida'),
        Clue(number: 2, answer: 'PARTE', text: 'Trozo de un todo'),
        Clue(number: 3, answer: 'ZORRO', text: 'Animal astuto de cola larga'),
      ],
    ),
    CrosswordPuzzle(
      name: 'Mitad total',
      grid: ['MITAD', 'E#O#O', 'NATAL', 'O#A#O', 'SALIR'],
      across: [
        Clue(number: 1, answer: 'MITAD', text: 'Una de dos partes iguales'),
        Clue(number: 4, answer: 'NATAL', text: 'Del nacimiento: ciudad ___'),
        Clue(number: 5, answer: 'SALIR', text: 'Ir de dentro hacia fuera'),
      ],
      down: [
        Clue(number: 1, answer: 'MENOS', text: 'Signo de la resta'),
        Clue(number: 2, answer: 'TOTAL', text: 'Suma final'),
        Clue(number: 3, answer: 'DOLOR', text: 'Lo que se siente al golpearse'),
      ],
    ),
  ],
  'de': [
    CrosswordPuzzle(
      name: 'Kabel und Käfer',
      grid: ['KABEL', 'Ä#R#I', 'FRAGE', 'E#U#B', 'RINDE'],
      across: [
        Clue(number: 1, answer: 'KABEL', text: 'Leitung für Strom'),
        Clue(number: 4, answer: 'FRAGE', text: 'Satz, der eine Antwort sucht'),
        Clue(number: 5, answer: 'RINDE', text: 'Äußere Schicht eines Baumes'),
      ],
      down: [
        Clue(number: 1, answer: 'KÄFER', text: 'Insekt mit harten Flügeln'),
        Clue(number: 2, answer: 'BRAUN', text: 'Farbe von Schokolade'),
        Clue(number: 3, answer: 'LIEBE', text: 'Starkes Gefühl der Zuneigung'),
      ],
    ),
    CrosswordPuzzle(
      name: 'Tisch und Tiger',
      grid: ['TISCH', 'I#P#Ü', 'GEIST', 'E#E#T', 'ROLLE'],
      across: [
        Clue(number: 1, answer: 'TISCH', text: 'Möbel zum Essen'),
        Clue(number: 4, answer: 'GEIST', text: 'Gespenst'),
        Clue(
          number: 5,
          answer: 'ROLLE',
          text: 'Figur, die ein Schauspieler spielt',
        ),
      ],
      down: [
        Clue(number: 1, answer: 'TIGER', text: 'Gestreifte Raubkatze'),
        Clue(
          number: 2,
          answer: 'SPIEL',
          text: 'Schach oder Fußball zum Beispiel',
        ),
        Clue(
          number: 3,
          answer: 'HÜTTE',
          text: 'Kleines Holzhaus in den Bergen',
        ),
      ],
    ),
    CrosswordPuzzle(
      name: 'Angst und Achse',
      grid: ['ANGST', 'C#E#A', 'HABEN', 'S#E#T', 'ERNTE'],
      across: [
        Clue(number: 1, answer: 'ANGST', text: 'Gefühl bei Gefahr'),
        Clue(number: 4, answer: 'HABEN', text: 'Besitzen'),
        Clue(
          number: 5,
          answer: 'ERNTE',
          text: 'Einbringen von Obst und Getreide',
        ),
      ],
      down: [
        Clue(
          number: 1,
          answer: 'ACHSE',
          text: 'Stange, um die sich ein Rad dreht',
        ),
        Clue(number: 2, answer: 'GEBEN', text: 'Das Gegenteil von nehmen'),
        Clue(number: 3, answer: 'TANTE', text: 'Schwester der Mutter'),
      ],
    ),
    CrosswordPuzzle(
      name: 'Pokal und Puppe',
      grid: ['POKAL', 'U#R#A', 'PFERD', 'P#I#E', 'ESSEN'],
      across: [
        Clue(number: 1, answer: 'POKAL', text: 'Preis für den Sieger'),
        Clue(number: 4, answer: 'PFERD', text: 'Tier, auf dem man reitet'),
        Clue(number: 5, answer: 'ESSEN', text: 'Nahrung zu sich nehmen'),
      ],
      down: [
        Clue(number: 1, answer: 'PUPPE', text: 'Spielzeug mit Gesicht'),
        Clue(number: 2, answer: 'KREIS', text: 'Runde Form'),
        Clue(number: 3, answer: 'LADEN', text: 'Geschäft'),
      ],
    ),
    CrosswordPuzzle(
      name: 'Essig und Eimer',
      grid: ['ESSIG', 'I#A#E', 'MILCH', 'E#A#E', 'RATEN'],
      across: [
        Clue(number: 1, answer: 'ESSIG', text: 'Saure Würze für Salat'),
        Clue(number: 4, answer: 'MILCH', text: 'Weißes Getränk von der Kuh'),
        Clue(number: 5, answer: 'RATEN', text: 'Eine Lösung vermuten'),
      ],
      down: [
        Clue(number: 1, answer: 'EIMER', text: 'Gefäß mit Henkel für Wasser'),
        Clue(number: 2, answer: 'SALAT', text: 'Grüne Beilage'),
        Clue(number: 3, answer: 'GEHEN', text: 'Sich zu Fuß bewegen'),
      ],
    ),
    CrosswordPuzzle(
      name: 'Fremd und Fisch',
      grid: ['FREMD', 'I#N#A', 'SAGEN', 'C#E#K', 'HALLE'],
      across: [
        Clue(number: 1, answer: 'FREMD', text: 'Unbekannt'),
        Clue(number: 4, answer: 'SAGEN', text: 'Sprechen, äußern'),
        Clue(number: 5, answer: 'HALLE', text: 'Großer Raum, etwa für Sport'),
      ],
      down: [
        Clue(number: 1, answer: 'FISCH', text: 'Lebt im Wasser und hat Kiemen'),
        Clue(number: 2, answer: 'ENGEL', text: 'Himmlisches Wesen mit Flügeln'),
        Clue(
          number: 3,
          answer: 'DANKE',
          text: 'Wort der Höflichkeit nach einem Geschenk',
        ),
      ],
    ),
  ],
  'fr': [
    CrosswordPuzzle(
      name: 'Repas et roche',
      grid: ['REPAS', 'O#I#C', 'CRABE', 'H#N#N', 'ECOLE'],
      across: [
        Clue(number: 1, answer: 'REPAS', text: 'Déjeuner ou dîner'),
        Clue(number: 4, answer: 'CRABE', text: 'Il marche de côté'),
        Clue(number: 5, answer: 'ECOLE', text: 'On y apprend à lire'),
      ],
      down: [
        Clue(number: 1, answer: 'ROCHE', text: 'Grosse pierre'),
        Clue(
          number: 2,
          answer: 'PIANO',
          text: 'Instrument à touches noires et blanches',
        ),
        Clue(number: 3, answer: 'SCENE', text: 'Lieu où jouent les acteurs'),
      ],
    ),
    CrosswordPuzzle(
      name: 'Frais et fouet',
      grid: ['FRAIS', 'O#D#O', 'UNION', 'E#E#D', 'TAUPE'],
      across: [
        Clue(number: 1, answer: 'FRAIS', text: 'Légèrement froid'),
        Clue(number: 4, answer: 'UNION', text: 'Fait de s’unir'),
        Clue(
          number: 5,
          answer: 'TAUPE',
          text: 'Animal qui creuse des galeries',
        ),
      ],
      down: [
        Clue(
          number: 1,
          answer: 'FOUET',
          text: 'Ustensile pour battre les œufs',
        ),
        Clue(number: 2, answer: 'ADIEU', text: 'Au revoir pour toujours'),
        Clue(
          number: 3,
          answer: 'SONDE',
          text: 'Appareil qui mesure en profondeur',
        ),
      ],
    ),
    CrosswordPuzzle(
      name: 'Copie et cacao',
      grid: ['COPIE', 'A#O#C', 'CRIER', 'A#R#A', 'OCEAN'],
      across: [
        Clue(number: 1, answer: 'COPIE', text: 'Reproduction d’un original'),
        Clue(number: 4, answer: 'CRIER', text: 'Parler très fort'),
        Clue(number: 5, answer: 'OCEAN', text: 'Vaste étendue d’eau salée'),
      ],
      down: [
        Clue(number: 1, answer: 'CACAO', text: 'Base du chocolat'),
        Clue(number: 2, answer: 'POIRE', text: 'Fruit à pépins'),
        Clue(number: 3, answer: 'ECRAN', text: 'On y regarde un film'),
      ],
    ),
    CrosswordPuzzle(
      name: 'Temps et tabac',
      grid: ['TEMPS', 'A#A#U', 'BEIGE', 'A#R#U', 'COEUR'],
      across: [
        Clue(number: 1, answer: 'TEMPS', text: 'Il passe, ou il fait beau'),
        Clue(number: 4, answer: 'BEIGE', text: 'Couleur sable clair'),
        Clue(number: 5, answer: 'COEUR', text: 'Organe qui bat'),
      ],
      down: [
        Clue(number: 1, answer: 'TABAC', text: 'Plante que l’on fume'),
        Clue(number: 2, answer: 'MAIRE', text: 'Il dirige la commune'),
        Clue(number: 3, answer: 'SUEUR', text: 'Elle coule quand on a chaud'),
      ],
    ),
    CrosswordPuzzle(
      name: 'Poète et petit',
      grid: ['POETE', 'E#S#T', 'TISSU', 'I#A#D', 'TUILE'],
      across: [
        Clue(number: 1, answer: 'POETE', text: 'Il écrit des vers'),
        Clue(number: 4, answer: 'TISSU', text: 'Étoffe'),
        Clue(number: 5, answer: 'TUILE', text: 'Elle couvre le toit'),
      ],
      down: [
        Clue(number: 1, answer: 'PETIT', text: 'Le contraire de grand'),
        Clue(number: 2, answer: 'ESSAI', text: 'Tentative, ou point au rugby'),
        Clue(number: 3, answer: 'ETUDE', text: 'Travail pour apprendre'),
      ],
    ),
    CrosswordPuzzle(
      name: 'Actif et agent',
      grid: ['ACTIF', 'G#R#L', 'ETAGE', 'N#I#U', 'TENIR'],
      across: [
        Clue(number: 1, answer: 'ACTIF', text: 'Qui agit beaucoup'),
        Clue(number: 4, answer: 'ETAGE', text: 'Niveau d’un immeuble'),
        Clue(number: 5, answer: 'TENIR', text: 'Garder en main'),
      ],
      down: [
        Clue(number: 1, answer: 'AGENT', text: 'Policier'),
        Clue(number: 2, answer: 'TRAIN', text: 'Il roule sur des rails'),
        Clue(number: 3, answer: 'FLEUR', text: 'La rose en est une'),
      ],
    ),
  ],
  'it': [
    CrosswordPuzzle(
      name: 'Volta e video',
      grid: ['VOLTA', 'I#I#R', 'DENTE', 'E#C#N', 'OPERA'],
      across: [
        Clue(number: 1, answer: 'VOLTA', text: 'Una ___ c’era…'),
        Clue(number: 4, answer: 'DENTE', text: 'Si lava con lo spazzolino'),
        Clue(number: 5, answer: 'OPERA', text: 'Spettacolo cantato'),
      ],
      down: [
        Clue(number: 1, answer: 'VIDEO', text: 'Filmato'),
        Clue(number: 2, answer: 'LINCE', text: 'Felino dalla vista acuta'),
        Clue(number: 3, answer: 'ARENA', text: 'Anfiteatro romano'),
      ],
    ),
    CrosswordPuzzle(
      name: 'Multa e molla',
      grid: ['MULTA', 'O#U#V', 'LEONE', 'L#G#R', 'AMORE'],
      across: [
        Clue(number: 1, answer: 'MULTA', text: 'Sanzione da pagare'),
        Clue(number: 4, answer: 'LEONE', text: 'Re della savana'),
        Clue(number: 5, answer: 'AMORE', text: 'Sentimento forte'),
      ],
      down: [
        Clue(number: 1, answer: 'MOLLA', text: 'Spirale elastica'),
        Clue(number: 2, answer: 'LUOGO', text: 'Posto'),
        Clue(number: 3, answer: 'AVERE', text: 'Possedere'),
      ],
    ),
    CrosswordPuzzle(
      name: 'Danza e dolce',
      grid: ['DANZA', 'O#O#V', 'LATTE', 'C#T#N', 'EDERA'],
      across: [
        Clue(number: 1, answer: 'DANZA', text: 'Ballo'),
        Clue(number: 4, answer: 'LATTE', text: 'Bevanda bianca della mucca'),
        Clue(number: 5, answer: 'EDERA', text: 'Pianta rampicante'),
      ],
      down: [
        Clue(number: 1, answer: 'DOLCE', text: 'Il contrario di amaro'),
        Clue(number: 2, answer: 'NOTTE', text: 'Quando si dorme'),
        Clue(number: 3, answer: 'AVENA', text: 'Cereale dei fiocchi'),
      ],
    ),
    CrosswordPuzzle(
      name: 'Madre e magia',
      grid: ['MADRE', 'A#R#P', 'GRADO', 'I#G#C', 'AROMA'],
      across: [
        Clue(number: 1, answer: 'MADRE', text: 'Mamma'),
        Clue(number: 4, answer: 'GRADO', text: 'Unità della temperatura'),
        Clue(number: 5, answer: 'AROMA', text: 'Profumo'),
      ],
      down: [
        Clue(number: 1, answer: 'MAGIA', text: 'Arte del mago'),
        Clue(number: 2, answer: 'DRAGO', text: 'Mostro che sputa fuoco'),
        Clue(number: 3, answer: 'EPOCA', text: 'Periodo storico'),
      ],
    ),
    CrosswordPuzzle(
      name: 'Pigna e pesce',
      grid: ['PIGNA', 'E#U#B', 'STILE', 'C#D#T', 'ESAME'],
      across: [
        Clue(number: 1, answer: 'PIGNA', text: 'Frutto del pino'),
        Clue(number: 4, answer: 'STILE', text: 'Modo di vestire o di scrivere'),
        Clue(number: 5, answer: 'ESAME', text: 'Prova a scuola'),
      ],
      down: [
        Clue(number: 1, answer: 'PESCE', text: 'Vive nell’acqua'),
        Clue(number: 2, answer: 'GUIDA', text: 'Chi accompagna i turisti'),
        Clue(number: 3, answer: 'ABETE', text: 'Albero di Natale'),
      ],
    ),
    CrosswordPuzzle(
      name: 'Virus e villa',
      grid: ['VIRUS', 'I#O#U', 'LIBRO', 'L#O#N', 'ASTRO'],
      across: [
        Clue(number: 1, answer: 'VIRUS', text: 'Causa l’influenza'),
        Clue(number: 4, answer: 'LIBRO', text: 'Si legge pagina dopo pagina'),
        Clue(number: 5, answer: 'ASTRO', text: 'Stella o pianeta'),
      ],
      down: [
        Clue(number: 1, answer: 'VILLA', text: 'Casa grande con giardino'),
        Clue(number: 2, answer: 'ROBOT', text: 'Macchina che imita l’uomo'),
        Clue(number: 3, answer: 'SUONO', text: 'Ciò che si sente'),
      ],
    ),
  ],
  'pt': [
    CrosswordPuzzle(
      name: 'Torta e turma',
      grid: ['TORTA', 'U#O#P', 'RESTO', 'M#T#I', 'ATOMO'],
      across: [
        Clue(number: 1, answer: 'TORTA', text: 'Doce de massa assada'),
        Clue(number: 4, answer: 'RESTO', text: 'O que sobra'),
        Clue(number: 5, answer: 'ATOMO', text: 'Menor parte de um elemento'),
      ],
      down: [
        Clue(number: 1, answer: 'TURMA', text: 'Alunos de uma mesma classe'),
        Clue(number: 2, answer: 'ROSTO', text: 'Cara'),
        Clue(number: 3, answer: 'APOIO', text: 'Ajuda, suporte'),
      ],
    ),
    CrosswordPuzzle(
      name: 'Cesta e carne',
      grid: ['CESTA', 'A#A#R', 'ROLHA', 'N#S#M', 'EXAME'],
      across: [
        Clue(number: 1, answer: 'CESTA', text: 'Recipiente trançado com alça'),
        Clue(number: 4, answer: 'ROLHA', text: 'Fecha a garrafa de vinho'),
        Clue(number: 5, answer: 'EXAME', text: 'Prova escolar'),
      ],
      down: [
        Clue(number: 1, answer: 'CARNE', text: 'Bife, por exemplo'),
        Clue(number: 2, answer: 'SALSA', text: 'Erva aromática'),
        Clue(number: 3, answer: 'ARAME', text: 'Fio de metal'),
      ],
    ),
    CrosswordPuzzle(
      name: 'Massa e magia',
      grid: ['MASSA', 'A#U#D', 'GRADE', 'I#V#G', 'AREIA'],
      across: [
        Clue(number: 1, answer: 'MASSA', text: 'Macarrão'),
        Clue(number: 4, answer: 'GRADE', text: 'Cerca de barras de ferro'),
        Clue(number: 5, answer: 'AREIA', text: 'Cobre a praia'),
      ],
      down: [
        Clue(number: 1, answer: 'MAGIA', text: 'Arte do mágico'),
        Clue(number: 2, answer: 'SUAVE', text: 'Macio, delicado'),
        Clue(number: 3, answer: 'ADEGA', text: 'Lugar onde se guarda vinho'),
      ],
    ),
    CrosswordPuzzle(
      name: 'Claro e creme',
      grid: ['CLARO', 'R#M#P', 'ELITE', 'M#G#R', 'ETAPA'],
      across: [
        Clue(number: 1, answer: 'CLARO', text: 'Cheio de luz'),
        Clue(number: 4, answer: 'ELITE', text: 'Os melhores de um grupo'),
        Clue(number: 5, answer: 'ETAPA', text: 'Fase de um processo'),
      ],
      down: [
        Clue(number: 1, answer: 'CREME', text: 'Pasta para a pele'),
        Clue(number: 2, answer: 'AMIGA', text: 'Companheira querida'),
        Clue(number: 3, answer: 'OPERA', text: 'Teatro cantado'),
      ],
    ),
    CrosswordPuzzle(
      name: 'Calor e canal',
      grid: ['CALOR', 'A#U#E', 'NIVEL', 'A#A#V', 'LISTA'],
      across: [
        Clue(number: 1, answer: 'CALOR', text: 'O que se sente no verão'),
        Clue(number: 4, answer: 'NIVEL', text: 'Altura, grau'),
        Clue(number: 5, answer: 'LISTA', text: 'Relação de nomes ou compras'),
      ],
      down: [
        Clue(number: 1, answer: 'CANAL', text: 'Curso de água artificial'),
        Clue(number: 2, answer: 'LUVAS', text: 'Protegem as mãos do frio'),
        Clue(number: 3, answer: 'RELVA', text: 'Grama'),
      ],
    ),
    CrosswordPuzzle(
      name: 'Serra e sabor',
      grid: ['SERRA', 'A#A#C', 'BOMBA', 'O#O#S', 'RISCO'],
      across: [
        Clue(
          number: 1,
          answer: 'SERRA',
          text: 'Ferramenta para cortar madeira',
        ),
        Clue(number: 4, answer: 'BOMBA', text: 'Explode'),
        Clue(number: 5, answer: 'RISCO', text: 'Perigo'),
      ],
      down: [
        Clue(number: 1, answer: 'SABOR', text: 'Gosto'),
        Clue(number: 2, answer: 'RAMOS', text: 'Galhos'),
        Clue(number: 3, answer: 'ACASO', text: 'Sorte, por ___'),
      ],
    ),
  ],
  'ru': [
    CrosswordPuzzle(
      name: 'Слово и спорт',
      grid: ['СЛОВО', 'П#К#Х', 'ОЗЕРО', 'Р#А#Т', 'ТОННА'],
      across: [
        Clue(number: 1, answer: 'СЛОВО', text: 'Единица речи'),
        Clue(number: 4, answer: 'ОЗЕРО', text: 'Байкал, например'),
        Clue(number: 5, answer: 'ТОННА', text: 'Тысяча килограммов'),
      ],
      down: [
        Clue(number: 1, answer: 'СПОРТ', text: 'Футбол, теннис, бокс'),
        Clue(number: 2, answer: 'ОКЕАН', text: 'Тихий или Атлантический'),
        Clue(number: 3, answer: 'ОХОТА', text: 'Добыча диких зверей'),
      ],
    ),
    CrosswordPuzzle(
      name: 'Пункт и порог',
      grid: ['ПУНКТ', 'О#О#А', 'РОМАН', 'О#Е#Г', 'ГОРЛО'],
      across: [
        Clue(number: 1, answer: 'ПУНКТ', text: 'Точка на маршруте'),
        Clue(
          number: 4,
          answer: 'РОМАН',
          text: 'Большое литературное произведение',
        ),
        Clue(number: 5, answer: 'ГОРЛО', text: 'Болит при ангине'),
      ],
      down: [
        Clue(
          number: 1,
          answer: 'ПОРОГ',
          text: 'Через него переступают, входя в дом',
        ),
        Clue(number: 2, answer: 'НОМЕР', text: 'Цифра на двери гостиницы'),
        Clue(number: 3, answer: 'ТАНГО', text: 'Аргентинский танец'),
      ],
    ),
    CrosswordPuzzle(
      name: 'Факел и фасад',
      grid: ['ФАКЕЛ', 'А#А#А', 'СКРИП', 'А#Т#Ш', 'ДРАКА'],
      across: [
        Clue(number: 1, answer: 'ФАКЕЛ', text: 'Горящий светильник на палке'),
        Clue(number: 4, answer: 'СКРИП', text: 'Звук старой двери'),
        Clue(number: 5, answer: 'ДРАКА', text: 'Потасовка'),
      ],
      down: [
        Clue(number: 1, answer: 'ФАСАД', text: 'Лицевая сторона здания'),
        Clue(number: 2, answer: 'КАРТА', text: 'Географическая или игральная'),
        Clue(number: 3, answer: 'ЛАПША', text: 'Длинные полоски теста'),
      ],
    ),
    CrosswordPuzzle(
      name: 'Закат и заряд',
      grid: ['ЗАКАТ', 'А#О#К', 'РЕПКА', 'Я#Ь#Н', 'ДВЕРЬ'],
      across: [
        Clue(number: 1, answer: 'ЗАКАТ', text: 'Заход солнца'),
        Clue(number: 4, answer: 'РЕПКА', text: 'Сказка про деда и внучку'),
        Clue(number: 5, answer: 'ДВЕРЬ', text: 'Её открывают ключом'),
      ],
      down: [
        Clue(number: 1, answer: 'ЗАРЯД', text: 'Уровень батареи телефона'),
        Clue(number: 2, answer: 'КОПЬЕ', text: 'Древнее оружие с наконечником'),
        Clue(number: 3, answer: 'ТКАНЬ', text: 'Из неё шьют одежду'),
      ],
    ),
    CrosswordPuzzle(
      name: 'Бокал и берег',
      grid: ['БОКАЛ', 'Е#А#У', 'РУБИН', 'Е#А#К', 'ГОНКА'],
      across: [
        Clue(number: 1, answer: 'БОКАЛ', text: 'Стеклянный сосуд для вина'),
        Clue(number: 4, answer: 'РУБИН', text: 'Красный драгоценный камень'),
        Clue(number: 5, answer: 'ГОНКА', text: 'Соревнование в скорости'),
      ],
      down: [
        Clue(number: 1, answer: 'БЕРЕГ', text: 'Край суши у воды'),
        Clue(number: 2, answer: 'КАБАН', text: 'Дикая свинья'),
        Clue(number: 3, answer: 'ЛУНКА', text: 'Ямка для мяча в гольфе'),
      ],
    ),
    CrosswordPuzzle(
      name: 'Пират и пенал',
      grid: ['ПИРАТ', 'Е#А#Е', 'НАУКА', 'А#Н#Т', 'ЛИДЕР'],
      across: [
        Clue(number: 1, answer: 'ПИРАТ', text: 'Морской разбойник'),
        Clue(number: 4, answer: 'НАУКА', text: 'Физика, химия, биология'),
        Clue(number: 5, answer: 'ЛИДЕР', text: 'Тот, кто впереди'),
      ],
      down: [
        Clue(number: 1, answer: 'ПЕНАЛ', text: 'Футляр для ручек и карандашей'),
        Clue(number: 2, answer: 'РАУНД', text: 'Часть боксёрского поединка'),
        Clue(number: 3, answer: 'ТЕАТР', text: 'Здесь играют спектакли'),
      ],
    ),
  ],
  'id': [
    CrosswordPuzzle(
      name: 'Kamis dan komet',
      grid: ['KAMIS', 'O#U#E', 'MUSUH', 'E#I#A', 'TOMAT'],
      across: [
        Clue(number: 1, answer: 'KAMIS', text: 'Hari sesudah Rabu'),
        Clue(number: 4, answer: 'MUSUH', text: 'Lawan dalam perang'),
        Clue(number: 5, answer: 'TOMAT', text: 'Buah merah untuk saus'),
      ],
      down: [
        Clue(number: 1, answer: 'KOMET', text: 'Benda langit berekor'),
        Clue(number: 2, answer: 'MUSIM', text: 'Hujan atau kemarau'),
        Clue(number: 3, answer: 'SEHAT', text: 'Tidak sakit'),
      ],
    ),
    CrosswordPuzzle(
      name: 'Salad dan semut',
      grid: ['SALAD', 'E#I#O', 'MALAM', 'U#I#B', 'TINTA'],
      across: [
        Clue(number: 1, answer: 'SALAD', text: 'Hidangan sayur segar'),
        Clue(number: 4, answer: 'MALAM', text: 'Waktu bulan bersinar'),
        Clue(number: 5, answer: 'TINTA', text: 'Isi pulpen'),
      ],
      down: [
        Clue(number: 1, answer: 'SEMUT', text: 'Serangga kecil yang suka gula'),
        Clue(number: 2, answer: 'LILIN', text: 'Dinyalakan saat listrik padam'),
        Clue(number: 3, answer: 'DOMBA', text: 'Hewan berbulu wol'),
      ],
    ),
    CrosswordPuzzle(
      name: 'Cepat dan catur',
      grid: ['CEPAT', 'A#A#I', 'TAMAN', 'U#A#J', 'RINDU'],
      across: [
        Clue(number: 1, answer: 'CEPAT', text: 'Lawan kata lambat'),
        Clue(number: 4, answer: 'TAMAN', text: 'Tempat bermain berisi bunga'),
        Clue(number: 5, answer: 'RINDU', text: 'Ingin sekali bertemu'),
      ],
      down: [
        Clue(number: 1, answer: 'CATUR', text: 'Permainan raja dan menteri'),
        Clue(number: 2, answer: 'PAMAN', text: 'Adik laki-laki ayah'),
        Clue(number: 3, answer: 'TINJU', text: 'Olahraga dengan sarung tangan'),
      ],
    ),
    CrosswordPuzzle(
      name: 'Rumus dan rubah',
      grid: ['RUMUS', 'U#U#E', 'BULAN', 'A#U#A', 'HITAM'],
      across: [
        Clue(number: 1, answer: 'RUMUS', text: 'E = mc² adalah contohnya'),
        Clue(number: 4, answer: 'BULAN', text: 'Bersinar di malam hari'),
        Clue(number: 5, answer: 'HITAM', text: 'Warna arang'),
      ],
      down: [
        Clue(number: 1, answer: 'RUBAH', text: 'Hewan licik berekor lebat'),
        Clue(number: 2, answer: 'MULUT', text: 'Tempat gigi dan lidah'),
        Clue(number: 3, answer: 'SENAM', text: 'Olahraga gerak badan'),
      ],
    ),
    CrosswordPuzzle(
      name: 'Timah dan tikus',
      grid: ['TIMAH', 'I#E#A', 'KASUR', 'U#I#G', 'SINGA'],
      across: [
        Clue(number: 1, answer: 'TIMAH', text: 'Logam untuk kaleng'),
        Clue(number: 4, answer: 'KASUR', text: 'Alas tidur yang empuk'),
        Clue(number: 5, answer: 'SINGA', text: 'Raja hutan'),
      ],
      down: [
        Clue(number: 1, answer: 'TIKUS', text: 'Dikejar kucing'),
        Clue(number: 2, answer: 'MESIN', text: 'Penggerak mobil'),
        Clue(number: 3, answer: 'HARGA', text: 'Nilai barang dalam uang'),
      ],
    ),
    CrosswordPuzzle(
      name: 'Kakek dan kapal',
      grid: ['KAKEK', 'A#E#O', 'PILOT', 'A#A#O', 'LASER'],
      across: [
        Clue(number: 1, answer: 'KAKEK', text: 'Ayah dari ayah'),
        Clue(number: 4, answer: 'PILOT', text: 'Menerbangkan pesawat'),
        Clue(
          number: 5,
          answer: 'LASER',
          text: 'Sinar yang sangat terang dan lurus',
        ),
      ],
      down: [
        Clue(number: 1, answer: 'KAPAL', text: 'Kendaraan di laut'),
        Clue(number: 2, answer: 'KELAS', text: 'Ruang belajar di sekolah'),
        Clue(number: 3, answer: 'KOTOR', text: 'Lawan kata bersih'),
      ],
    ),
  ],
  'ar': [
    CrosswordPuzzle(
      name: 'القصر الريفي',
      grid: ['#VET#', 'MANOR', 'OUTDO', 'PLEAD', '#TRY#'],
      across: [
        Clue(number: 1, answer: 'VET', text: 'طبيب الحيوانات، اختصارًا'),
        Clue(number: 4, answer: 'MANOR', text: 'منزل ريفي فخم'),
        Clue(number: 5, answer: 'OUTDO', text: 'يتفوّق على غيره'),
        Clue(number: 6, answer: 'PLEAD', text: 'يتوسّل بإلحاح'),
        Clue(number: 7, answer: 'TRY', text: 'جرِّبها'),
      ],
      down: [
        Clue(number: 1, answer: 'VAULT', text: 'غرفة الخزنة في المصرف'),
        Clue(number: 2, answer: 'ENTER', text: 'يدخل'),
        Clue(number: 3, answer: 'TODAY', text: 'هذا اليوم بالذات'),
        Clue(number: 4, answer: 'MOP', text: 'أداة لمسح الأرض'),
        Clue(number: 8, answer: 'ROD', text: 'قضيب رفيع مستقيم'),
      ],
    ),
    CrosswordPuzzle(
      name: 'فضاء مفتوح',
      grid: ['##PAW', 'SPACE', 'HOURS', 'ONSET', 'EYE##'],
      across: [
        Clue(number: 1, answer: 'PAW', text: 'قدم القطة'),
        Clue(number: 4, answer: 'SPACE', text: 'الحدود الأخيرة للاستكشاف'),
        Clue(number: 5, answer: 'HOURS', text: 'فترات من ستين دقيقة'),
        Clue(number: 6, answer: 'ONSET', text: 'البداية تمامًا'),
        Clue(number: 7, answer: 'EYE', text: 'عضو البصر'),
      ],
      down: [
        Clue(number: 1, answer: 'PAUSE', text: 'توقف قصير'),
        Clue(number: 2, answer: 'ACRE', text: 'وحدة لقياس الأرض'),
        Clue(number: 3, answer: 'WEST', text: 'حيث تغرب الشمس'),
        Clue(number: 4, answer: 'SHOE', text: 'يُلبس في القدم'),
        Clue(number: 8, answer: 'PONY', text: 'حصان صغير'),
      ],
    ),
    CrosswordPuzzle(
      name: 'طبيعة صامتة',
      grid: ['SPA##', 'EASEL', 'ALIVE', 'MEDIA', '##ELF'],
      across: [
        Clue(number: 1, answer: 'SPA', text: 'مكان للتدليك'),
        Clue(number: 4, answer: 'EASEL', text: 'حامل لوحة الرسام'),
        Clue(number: 5, answer: 'ALIVE', text: 'ليس ميتًا'),
        Clue(number: 6, answer: 'MEDIA', text: 'الصحافة والإذاعة والتلفاز'),
        Clue(number: 7, answer: 'ELF', text: 'جنيّ صغير يسكن الغابة'),
      ],
      down: [
        Clue(number: 1, answer: 'SEAM', text: 'خط التقاء قطعتي قماش'),
        Clue(number: 2, answer: 'PALE', text: 'فاتح اللون'),
        Clue(number: 3, answer: 'ASIDE', text: 'كلام لا يُقصد أن يُسمع'),
        Clue(number: 4, answer: 'EVIL', text: 'شرير'),
        Clue(number: 8, answer: 'LEAF', text: 'تسقط في الخريف'),
      ],
    ),
    CrosswordPuzzle(
      name: 'جديد تمامًا',
      grid: ['#SNAP', '#LOGO', 'MOVED', 'OPEN#', 'BELT#'],
      across: [
        Clue(number: 1, answer: 'SNAP', text: 'صورة سريعة'),
        Clue(number: 4, answer: 'LOGO', text: 'شعار الشركة'),
        Clue(
          number: 5,
          answer: 'MOVED',
          text: 'انتقل إلى مكان آخر؛ وأيضًا تأثّر بعمق',
        ),
        Clue(number: 6, answer: 'OPEN', text: 'غير مغلق'),
        Clue(number: 7, answer: 'BELT', text: 'يمسك البنطال في مكانه'),
      ],
      down: [
        Clue(number: 1, answer: 'SLOPE', text: 'منحدر التل'),
        Clue(number: 2, answer: 'NOVEL', text: 'قصة بطول كتاب'),
        Clue(number: 3, answer: 'AGENT', text: 'من يتصرف نيابة عن غيره'),
        Clue(number: 5, answer: 'MOB', text: 'حشد غوغائي'),
        Clue(number: 8, answer: 'POD', text: 'غلاف حبات البازلاء'),
      ],
    ),
    CrosswordPuzzle(
      name: 'فرص ضئيلة',
      grid: ['#ODDS', 'OPERA', 'DEMON', 'DROVE', 'SANE#'],
      across: [
        Clue(number: 1, answer: 'ODDS', text: 'أرقام وكيل المراهنات'),
        Clue(number: 4, answer: 'OPERA', text: 'دراما مغنّاة'),
        Clue(number: 5, answer: 'DEMON', text: 'روح شريرة'),
        Clue(number: 6, answer: 'DROVE', text: 'أمسك المقود'),
        Clue(number: 7, answer: 'SANE', text: 'سليم العقل'),
      ],
      down: [
        Clue(number: 1, answer: 'ODDS', text: 'فرص الفوز'),
        Clue(number: 2, answer: 'OPERA', text: 'كثيرًا ما تنتهي بمأساة'),
        Clue(number: 3, answer: 'DEMON', text: 'شيطان'),
        Clue(number: 4, answer: 'DROVE', text: 'ساق الماشية'),
        Clue(number: 8, answer: 'SANE', text: 'عاقل'),
      ],
    ),
    CrosswordPuzzle(
      name: 'زقاق خلفي',
      grid: ['WASP#', 'ALLEY', 'SLIDE', 'PEDAL', '#YELL'],
      across: [
        Clue(number: 1, answer: 'WASP', text: 'حشرة لاسعة'),
        Clue(number: 4, answer: 'ALLEY', text: 'ممر ضيق بين المباني'),
        Clue(number: 5, answer: 'SLIDE', text: 'زحليقة الملعب'),
        Clue(number: 6, answer: 'PEDAL', text: 'تضغطها لتقود الدراجة'),
        Clue(number: 7, answer: 'YELL', text: 'يصرخ بصوت عالٍ'),
      ],
      down: [
        Clue(number: 1, answer: 'WASP', text: 'تبني عشًّا من الورق'),
        Clue(number: 2, answer: 'ALLEY', text: 'مسار البولينغ'),
        Clue(number: 3, answer: 'SLIDE', text: 'ينزلق بنعومة'),
        Clue(number: 4, answer: 'PEDAL', text: 'دواسة البيانو'),
        Clue(number: 8, answer: 'YELL', text: 'ينادي بصوت عالٍ'),
      ],
    ),
  ],
  'hi': [
    CrosswordPuzzle(
      name: 'जागीर का घर',
      grid: ['#VET#', 'MANOR', 'OUTDO', 'PLEAD', '#TRY#'],
      across: [
        Clue(number: 1, answer: 'VET', text: 'जानवरों का डॉक्टर, संक्षेप में'),
        Clue(number: 4, answer: 'MANOR', text: 'गाँव का शानदार बड़ा घर'),
        Clue(number: 5, answer: 'OUTDO', text: 'किसी से बेहतर कर दिखाना'),
        Clue(number: 6, answer: 'PLEAD', text: 'गिड़गिड़ाकर विनती करना'),
        Clue(number: 7, answer: 'TRY', text: 'कोशिश करो'),
      ],
      down: [
        Clue(number: 1, answer: 'VAULT', text: 'बैंक का तिजोरी-कक्ष'),
        Clue(number: 2, answer: 'ENTER', text: 'अंदर जाना'),
        Clue(number: 3, answer: 'TODAY', text: 'आज का ही दिन'),
        Clue(number: 4, answer: 'MOP', text: 'फ़र्श पोंछने का औज़ार'),
        Clue(number: 8, answer: 'ROD', text: 'पतली सीधी छड़'),
      ],
    ),
    CrosswordPuzzle(
      name: 'खुली जगह',
      grid: ['##PAW', 'SPACE', 'HOURS', 'ONSET', 'EYE##'],
      across: [
        Clue(number: 1, answer: 'PAW', text: 'बिल्ली का पंजा'),
        Clue(number: 4, answer: 'SPACE', text: 'खोज की आख़िरी सरहद'),
        Clue(number: 5, answer: 'HOURS', text: 'साठ-साठ मिनट के हिस्से'),
        Clue(number: 6, answer: 'ONSET', text: 'बिल्कुल शुरुआत'),
        Clue(number: 7, answer: 'EYE', text: 'देखने का अंग'),
      ],
      down: [
        Clue(number: 1, answer: 'PAUSE', text: 'छोटा-सा ठहराव'),
        Clue(number: 2, answer: 'ACRE', text: 'ज़मीन नापने की इकाई'),
        Clue(number: 3, answer: 'WEST', text: 'जहाँ सूरज डूबता है'),
        Clue(number: 4, answer: 'SHOE', text: 'पैर में पहनी जाने वाली चीज़'),
        Clue(number: 8, answer: 'PONY', text: 'छोटा घोड़ा'),
      ],
    ),
    CrosswordPuzzle(
      name: 'स्थिर चित्र',
      grid: ['SPA##', 'EASEL', 'ALIVE', 'MEDIA', '##ELF'],
      across: [
        Clue(number: 1, answer: 'SPA', text: 'मालिश की जगह'),
        Clue(number: 4, answer: 'EASEL', text: 'चित्रकार का स्टैंड'),
        Clue(number: 5, answer: 'ALIVE', text: 'जीवित'),
        Clue(number: 6, answer: 'MEDIA', text: 'प्रेस और प्रसारक'),
        Clue(number: 7, answer: 'ELF', text: 'जंगल की छोटी परी'),
      ],
      down: [
        Clue(number: 1, answer: 'SEAM', text: 'जहाँ दो कपड़े सिले जाते हैं'),
        Clue(number: 2, answer: 'PALE', text: 'हल्के रंग का'),
        Clue(number: 3, answer: 'ASIDE', text: 'ऐसी बात जो सुनाने के लिए न हो'),
        Clue(number: 4, answer: 'EVIL', text: 'दुष्ट'),
        Clue(number: 8, answer: 'LEAF', text: 'पतझड़ में गिरती है'),
      ],
    ),
    CrosswordPuzzle(
      name: 'बिल्कुल नया',
      grid: ['#SNAP', '#LOGO', 'MOVED', 'OPEN#', 'BELT#'],
      across: [
        Clue(number: 1, answer: 'SNAP', text: 'झटपट खींची गई फ़ोटो'),
        Clue(number: 4, answer: 'LOGO', text: 'कंपनी का प्रतीक-चिह्न'),
        Clue(number: 5, answer: 'MOVED', text: 'जगह बदली; गहराई से भावुक भी'),
        Clue(number: 6, answer: 'OPEN', text: 'बंद नहीं'),
        Clue(number: 7, answer: 'BELT', text: 'पतलून को थामे रखती है'),
      ],
      down: [
        Clue(number: 1, answer: 'SLOPE', text: 'पहाड़ी की ढलान'),
        Clue(number: 2, answer: 'NOVEL', text: 'किताब जितनी लंबी कहानी'),
        Clue(number: 3, answer: 'AGENT', text: 'जो किसी और की ओर से काम करे'),
        Clue(number: 5, answer: 'MOB', text: 'बेकाबू भीड़'),
        Clue(number: 8, answer: 'POD', text: 'मटर की फली'),
      ],
    ),
    CrosswordPuzzle(
      name: 'कम संभावना',
      grid: ['#ODDS', 'OPERA', 'DEMON', 'DROVE', 'SANE#'],
      across: [
        Clue(number: 1, answer: 'ODDS', text: 'सट्टेबाज़ के अंक'),
        Clue(number: 4, answer: 'OPERA', text: 'गाया जाने वाला नाटक'),
        Clue(number: 5, answer: 'DEMON', text: 'दुष्ट आत्मा'),
        Clue(number: 6, answer: 'DROVE', text: 'गाड़ी चलाई'),
        Clue(number: 7, answer: 'SANE', text: 'स्वस्थ दिमाग़ वाला'),
      ],
      down: [
        Clue(number: 1, answer: 'ODDS', text: 'जीतने की संभावना'),
        Clue(
          number: 2,
          answer: 'OPERA',
          text: 'अक्सर त्रासदी पर ख़त्म होता है',
        ),
        Clue(number: 3, answer: 'DEMON', text: 'राक्षस'),
        Clue(number: 4, answer: 'DROVE', text: 'मवेशियों को हाँका'),
        Clue(number: 8, answer: 'SANE', text: 'समझदार'),
      ],
    ),
    CrosswordPuzzle(
      name: 'पिछली गली',
      grid: ['WASP#', 'ALLEY', 'SLIDE', 'PEDAL', '#YELL'],
      across: [
        Clue(number: 1, answer: 'WASP', text: 'डंक मारने वाला कीड़ा'),
        Clue(number: 4, answer: 'ALLEY', text: 'इमारतों के बीच की तंग गली'),
        Clue(number: 5, answer: 'SLIDE', text: 'खेल के मैदान की फिसलपट्टी'),
        Clue(
          number: 6,
          answer: 'PEDAL',
          text: 'साइकिल चलाने के लिए जिसे दबाते हैं',
        ),
        Clue(number: 7, answer: 'YELL', text: 'ज़ोर से चिल्लाना'),
      ],
      down: [
        Clue(number: 1, answer: 'WASP', text: 'काग़ज़ जैसा घोंसला बनाती है'),
        Clue(number: 2, answer: 'ALLEY', text: 'बॉलिंग की लेन'),
        Clue(number: 3, answer: 'SLIDE', text: 'आराम से फिसलना'),
        Clue(number: 4, answer: 'PEDAL', text: 'पियानो का पैर वाला लीवर'),
        Clue(number: 8, answer: 'YELL', text: 'पुकारना'),
      ],
    ),
  ],
  'zh': [
    CrosswordPuzzle(
      name: '庄园大宅',
      grid: ['#VET#', 'MANOR', 'OUTDO', 'PLEAD', '#TRY#'],
      across: [
        Clue(number: 1, answer: 'VET', text: '兽医（简称）'),
        Clue(number: 4, answer: 'MANOR', text: '乡间大宅'),
        Clue(number: 5, answer: 'OUTDO', text: '胜过；超越'),
        Clue(number: 6, answer: 'PLEAD', text: '恳求'),
        Clue(number: 7, answer: 'TRY', text: '试一试'),
      ],
      down: [
        Clue(number: 1, answer: 'VAULT', text: '银行金库'),
        Clue(number: 2, answer: 'ENTER', text: '进入'),
        Clue(number: 3, answer: 'TODAY', text: '今天'),
        Clue(number: 4, answer: 'MOP', text: '拖把'),
        Clue(number: 8, answer: 'ROD', text: '细直杆'),
      ],
    ),
    CrosswordPuzzle(
      name: '开阔空间',
      grid: ['##PAW', 'SPACE', 'HOURS', 'ONSET', 'EYE##'],
      across: [
        Clue(number: 1, answer: 'PAW', text: '猫爪'),
        Clue(number: 4, answer: 'SPACE', text: '最后的边疆（太空）'),
        Clue(number: 5, answer: 'HOURS', text: '六十分钟的时段'),
        Clue(number: 6, answer: 'ONSET', text: '开端'),
        Clue(number: 7, answer: 'EYE', text: '视觉器官'),
      ],
      down: [
        Clue(number: 1, answer: 'PAUSE', text: '短暂停顿'),
        Clue(number: 2, answer: 'ACRE', text: '土地面积单位（英亩）'),
        Clue(number: 3, answer: 'WEST', text: '太阳落下的方向'),
        Clue(number: 4, answer: 'SHOE', text: '穿在脚上的东西'),
        Clue(number: 8, answer: 'PONY', text: '小马'),
      ],
    ),
    CrosswordPuzzle(
      name: '静物',
      grid: ['SPA##', 'EASEL', 'ALIVE', 'MEDIA', '##ELF'],
      across: [
        Clue(number: 1, answer: 'SPA', text: '做按摩的地方'),
        Clue(number: 4, answer: 'EASEL', text: '画架'),
        Clue(number: 5, answer: 'ALIVE', text: '活着的'),
        Clue(number: 6, answer: 'MEDIA', text: '新闻与广播媒体'),
        Clue(number: 7, answer: 'ELF', text: '林中小精灵'),
      ],
      down: [
        Clue(number: 1, answer: 'SEAM', text: '两块布相接的线'),
        Clue(number: 2, answer: 'PALE', text: '颜色浅的'),
        Clue(number: 3, answer: 'ASIDE', text: '旁白；不想让人听到的话'),
        Clue(number: 4, answer: 'EVIL', text: '邪恶的'),
        Clue(number: 8, answer: 'LEAF', text: '秋天会落下的东西'),
      ],
    ),
    CrosswordPuzzle(
      name: '崭新',
      grid: ['#SNAP', '#LOGO', 'MOVED', 'OPEN#', 'BELT#'],
      across: [
        Clue(number: 1, answer: 'SNAP', text: '快照'),
        Clue(number: 4, answer: 'LOGO', text: '公司标志'),
        Clue(number: 5, answer: 'MOVED', text: '搬走了；也指深受感动'),
        Clue(number: 6, answer: 'OPEN', text: '没有关上的'),
        Clue(number: 7, answer: 'BELT', text: '系住裤子的东西'),
      ],
      down: [
        Clue(number: 1, answer: 'SLOPE', text: '山坡'),
        Clue(number: 2, answer: 'NOVEL', text: '长篇小说'),
        Clue(number: 3, answer: 'AGENT', text: '代理人'),
        Clue(number: 5, answer: 'MOB', text: '乱哄哄的人群'),
        Clue(number: 8, answer: 'POD', text: '豆荚'),
      ],
    ),
    CrosswordPuzzle(
      name: '胜算渺茫',
      grid: ['#ODDS', 'OPERA', 'DEMON', 'DROVE', 'SANE#'],
      across: [
        Clue(number: 1, answer: 'ODDS', text: '博彩公司给出的赔率'),
        Clue(number: 4, answer: 'OPERA', text: '歌剧'),
        Clue(number: 5, answer: 'DEMON', text: '恶灵'),
        Clue(number: 6, answer: 'DROVE', text: '开过车'),
        Clue(number: 7, answer: 'SANE', text: '神志正常的'),
      ],
      down: [
        Clue(number: 1, answer: 'ODDS', text: '获胜的机会'),
        Clue(number: 2, answer: 'OPERA', text: '常以悲剧收场的演出'),
        Clue(number: 3, answer: 'DEMON', text: '魔鬼'),
        Clue(number: 4, answer: 'DROVE', text: '赶过（牲畜）'),
        Clue(number: 8, answer: 'SANE', text: '理智的'),
      ],
    ),
    CrosswordPuzzle(
      name: '后巷',
      grid: ['WASP#', 'ALLEY', 'SLIDE', 'PEDAL', '#YELL'],
      across: [
        Clue(number: 1, answer: 'WASP', text: '会蜇人的昆虫'),
        Clue(number: 4, answer: 'ALLEY', text: '楼房之间的窄巷'),
        Clue(number: 5, answer: 'SLIDE', text: '游乐场滑梯'),
        Clue(number: 6, answer: 'PEDAL', text: '骑车时用脚踩的东西'),
        Clue(number: 7, answer: 'YELL', text: '大声叫喊'),
      ],
      down: [
        Clue(number: 1, answer: 'WASP', text: '会筑纸巢的昆虫'),
        Clue(number: 2, answer: 'ALLEY', text: '保龄球道'),
        Clue(number: 3, answer: 'SLIDE', text: '顺滑地滑下'),
        Clue(number: 4, answer: 'PEDAL', text: '钢琴的踏板'),
        Clue(number: 8, answer: 'YELL', text: '高声呼喊'),
      ],
    ),
  ],
};
