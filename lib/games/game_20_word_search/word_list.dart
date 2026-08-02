/// Words for Word Search (game 20).
///
/// Uppercase A–Z only, since the grid renders single uppercase letters.
/// Lengths run 4–10: shorter than four is trivially spotted in a 12×12
/// grid, and longer than ten leaves too few placements to fit ten words.
///
/// Everyday vocabulary rather than jargon — the puzzle should be solvable
/// by anyone, not only by a developer who recognises API names.
library;

/// Words the puzzle may hide.
const List<String> kWordSearchWords = [
  // Nature
  'ACORN', 'AUTUMN', 'BLOSSOM', 'BOULDER', 'BRANCH', 'BREEZE',
  'CANYON', 'CLOUD', 'DESERT', 'FOREST', 'GARDEN', 'GLACIER',
  'HARVEST', 'ISLAND', 'JUNGLE', 'LAGOON', 'MEADOW', 'MOUNTAIN',
  'ORCHARD', 'PEBBLE', 'PRAIRIE', 'RAINBOW', 'RIVER', 'SUNSET',
  'THUNDER', 'VALLEY', 'VOLCANO', 'WILLOW', 'WINTER',

  // Animals
  'BADGER', 'CHEETAH', 'DOLPHIN', 'ELEPHANT', 'FALCON', 'GIRAFFE',
  'HAMSTER', 'IGUANA', 'JAGUAR', 'LEOPARD', 'LOBSTER', 'MEERKAT',
  'OSTRICH', 'PANTHER', 'PARROT', 'PELICAN', 'PENGUIN', 'RABBIT',
  'RACCOON', 'SALMON', 'SPARROW', 'SQUIRREL', 'TORTOISE', 'WALRUS',
  'ZEBRA',

  // Food
  'APRICOT', 'AVOCADO', 'BANANA', 'BISCUIT', 'CABBAGE', 'CARAMEL',
  'CARROT', 'CHEESE', 'CHERRY', 'COCONUT', 'CUSTARD', 'GARLIC',
  'GINGER', 'HONEY', 'LETTUCE', 'MANGO', 'MUSTARD', 'NOODLE',
  'OATMEAL', 'PANCAKE', 'PARSLEY', 'PEANUT', 'PEPPER', 'POPCORN',
  'POTATO', 'PUDDING', 'PUMPKIN', 'TOMATO', 'VANILLA', 'WAFFLE',

  // Around the house
  'BLANKET', 'BOTTLE', 'BUTTON', 'CANDLE', 'CARPET', 'CEILING',
  'CURTAIN', 'CUSHION', 'DRAWER', 'ENVELOPE', 'HAMMER', 'JACKET',
  'KETTLE', 'LADDER', 'LANTERN', 'MIRROR', 'NAPKIN', 'PILLOW',
  'POCKET', 'RIBBON', 'SCISSORS', 'SLIPPER', 'SUITCASE', 'SWEATER',
  'TOASTER', 'TOWEL', 'UMBRELLA', 'WALLET', 'WINDOW',

  // Travel and places
  'AIRPORT', 'BAKERY', 'BALCONY', 'BRIDGE', 'CASTLE', 'CINEMA',
  'COTTAGE', 'FACTORY', 'GALLERY', 'HARBOUR', 'HOSPITAL', 'KITCHEN',
  'LIBRARY', 'MARKET', 'MONUMENT', 'MUSEUM', 'PALACE', 'STADIUM',
  'STATION', 'TEMPLE', 'THEATRE', 'TUNNEL', 'VILLAGE',

  // Activities
  'ARCHERY', 'BAKING', 'CAMPING', 'CLIMBING', 'CYCLING', 'DANCING',
  'DRAWING', 'FISHING', 'HIKING', 'JOGGING', 'JUGGLING', 'KNITTING',
  'PAINTING', 'READING', 'ROWING', 'SAILING', 'SINGING', 'SKATING',
  'SKIING', 'SURFING', 'SWIMMING', 'WRITING',

  // Weather and time
  'AFTERNOON', 'BLIZZARD', 'DAYBREAK', 'DRIZZLE', 'EVENING',
  'MIDNIGHT', 'MORNING', 'MONSOON', 'SEASON', 'SHOWER',
  'SUNSHINE', 'TONIGHT', 'TWILIGHT', 'WEEKEND',
];
