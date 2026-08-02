/// Words for Hangman (game 19).
///
/// Grouped by category so the player gets a themed hint, which is how the
/// pen-and-paper game is normally played and keeps a hard word fair.
///
/// Words are lowercase a–z only: the keyboard offers 26 letters, so a word
/// containing anything else could never be completed. Lengths run 4–10 —
/// shorter than four is over too quickly, longer than ten does not fit the
/// display comfortably on a phone.
library;

/// A themed group of words.
class WordCategory {
  final String name;
  final List<String> words;

  const WordCategory({required this.name, required this.words});
}

/// Every category Hangman draws from.
const List<WordCategory> kHangmanCategories = [
  WordCategory(
    name: 'Animals',
    words: [
      'badger', 'beetle', 'buffalo', 'camel', 'cheetah', 'chicken',
      'dolphin', 'donkey', 'elephant', 'falcon', 'ferret', 'flamingo',
      'gazelle', 'gibbon', 'giraffe', 'hamster', 'hedgehog', 'iguana',
      'jaguar', 'kangaroo', 'leopard', 'lizard', 'lobster', 'magpie',
      'meerkat', 'mongoose', 'ostrich', 'otter', 'panther', 'parrot',
      'peacock', 'pelican', 'penguin', 'porcupine', 'rabbit', 'raccoon',
      'reindeer', 'rhino', 'salmon', 'scorpion', 'seagull', 'sparrow',
      'squirrel', 'starfish', 'stingray', 'tortoise', 'toucan', 'vulture',
      'walrus', 'weasel', 'wombat', 'zebra',
    ],
  ),
  WordCategory(
    name: 'Food & Drink',
    words: [
      'almond', 'apricot', 'avocado', 'banana', 'biscuit', 'broccoli',
      'butter', 'cabbage', 'caramel', 'carrot', 'cashew', 'celery',
      'cheese', 'cherry', 'chocolate', 'cinnamon', 'coconut', 'coffee',
      'cucumber', 'custard', 'dumpling', 'espresso', 'garlic', 'ginger',
      'granola', 'honey', 'lasagne', 'lemonade', 'lettuce', 'liquorice',
      'mango', 'mustard', 'noodle', 'nutmeg', 'oatmeal', 'olive',
      'omelette', 'oregano', 'pancake', 'paprika', 'parsley', 'pasta',
      'peanut', 'pepper', 'pineapple', 'popcorn', 'potato', 'pretzel',
      'pudding', 'pumpkin', 'raisin', 'rhubarb', 'risotto', 'saffron',
      'sandwich', 'sausage', 'spinach', 'strawberry', 'toffee', 'tomato',
      'vanilla', 'waffle', 'walnut', 'yoghurt',
    ],
  ),
  WordCategory(
    name: 'Places',
    words: [
      'airport', 'bakery', 'balcony', 'basement', 'bridge', 'cabin',
      'castle', 'cathedral', 'cavern', 'cinema', 'cottage', 'desert',
      'factory', 'forest', 'gallery', 'garden', 'glacier', 'harbour',
      'hospital', 'iceberg', 'island', 'jungle', 'kitchen', 'lagoon',
      'library', 'lighthouse', 'market', 'meadow', 'monument', 'mountain',
      'museum', 'oasis', 'orchard', 'palace', 'pavilion', 'peninsula',
      'plateau', 'prairie', 'quarry', 'ranch', 'reservoir', 'restaurant',
      'sanctuary', 'stadium', 'station', 'temple', 'theatre', 'tunnel',
      'valley', 'village', 'volcano', 'warehouse', 'waterfall',
    ],
  ),
  WordCategory(
    name: 'Science',
    words: [
      'antibody', 'asteroid', 'atmosphere', 'bacteria', 'catalyst',
      'chemistry', 'chromosome', 'circuit', 'comet', 'compound',
      'crystal', 'diagnosis', 'eclipse', 'electron', 'element',
      'energy', 'enzyme', 'equation', 'evolution', 'experiment',
      'friction', 'galaxy', 'gravity', 'helium', 'hormone',
      'hydrogen', 'inertia', 'isotope', 'magnet', 'membrane',
      'meteor', 'microbe', 'mineral', 'molecule', 'momentum',
      'nebula', 'neuron', 'neutron', 'nitrogen', 'nucleus',
      'orbit', 'organism', 'oxygen', 'particle', 'photon',
      'planet', 'plasma', 'pressure', 'proton', 'quantum',
      'radiation', 'reaction', 'satellite', 'solvent', 'spectrum',
      'telescope', 'velocity', 'vitamin', 'voltage',
    ],
  ),
  WordCategory(
    name: 'Sport & Games',
    words: [
      'archery', 'athlete', 'badminton', 'baseball', 'boxing',
      'canoeing', 'champion', 'climbing', 'cricket', 'cycling',
      'discus', 'diving', 'dressage', 'fencing', 'football',
      'goalkeeper', 'gymnastics', 'handball', 'hockey', 'hurdles',
      'javelin', 'judo', 'karate', 'marathon', 'medal',
      'netball', 'olympics', 'paddle', 'penalty', 'racket',
      'referee', 'rowing', 'rugby', 'sailing', 'skating',
      'skiing', 'snooker', 'soccer', 'sprint', 'squash',
      'stadium', 'surfing', 'swimming', 'tackle', 'tennis',
      'trophy', 'umpire', 'volleyball', 'wrestling',
    ],
  ),
  WordCategory(
    name: 'Music & Art',
    words: [
      'acoustic', 'ballad', 'banjo', 'bassoon', 'canvas',
      'cello', 'chorus', 'clarinet', 'composer', 'concerto',
      'conductor', 'crayon', 'cymbal', 'drummer', 'easel',
      'flute', 'gallery', 'guitar', 'harmony', 'improvise',
      'jazz', 'keyboard', 'lyrics', 'mandolin', 'melody',
      'mosaic', 'mural', 'octave', 'opera', 'orchestra',
      'painting', 'palette', 'percussion', 'piano', 'portrait',
      'quartet', 'recorder', 'rhythm', 'sculpture', 'serenade',
      'sketch', 'sonata', 'soprano', 'symphony', 'tempo',
      'trombone', 'trumpet', 'ukulele', 'violin', 'woodwind',
    ],
  ),
  WordCategory(
    name: 'Everyday',
    words: [
      'blanket', 'bottle', 'bracelet', 'breakfast', 'briefcase',
      'button', 'calendar', 'candle', 'carpet', 'ceiling',
      'chimney', 'cupboard', 'curtain', 'cushion', 'doorway',
      'drawer', 'envelope', 'fireplace', 'furniture', 'hammer',
      'jacket', 'jigsaw', 'kettle', 'ladder', 'lantern',
      'mattress', 'mirror', 'napkin', 'necklace', 'newspaper',
      'notebook', 'pillow', 'pocket', 'postcard', 'quilt',
      'ribbon', 'sandal', 'scissors', 'shelf', 'slipper',
      'staircase', 'suitcase', 'sweater', 'telephone', 'toaster',
      'towel', 'trousers', 'umbrella', 'wallet', 'wardrobe',
      'window',
    ],
  ),
];
