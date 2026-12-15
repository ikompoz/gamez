// Proverbs, alphabets and keyboards for Cipher Decoder.
//
// Every language with its own word games has its own proverbs, written in
// capitals the way crosswords write them: accents dropped, except for
// the letters an alphabet counts as its own (Ñ; Ä, Ö, Ü), and Ё written
// as Е. Arabic, Hindi and Chinese play the English proverbs.
library;

/// What one language plays with.
class CipherContent {
  /// Every letter a cipher may use, in order.
  final String alphabet;

  /// The keyboard, row by row: every letter of [alphabet] once.
  final List<String> keyRows;

  /// Traditional proverbs, in capitals; spaces, apostrophes and hyphens
  /// are not enciphered.
  final List<String> phrases;

  const CipherContent({
    required this.alphabet,
    required this.keyRows,
    required this.phrases,
  });
}

/// The content for [languageCode]: English for a language without its own.
CipherContent cipherContent(String languageCode) =>
    kCipherContent[languageCode] ?? kCipherContent['en']!;

const Map<String, CipherContent> kCipherContent = {
  'en': CipherContent(
    alphabet: 'ABCDEFGHIJKLMNOPQRSTUVWXYZ',
    keyRows: ['QWERTYUIOP', 'ASDFGHJKL', 'ZXCVBNM'],
    phrases: [
      'THE EARLY BIRD CATCHES THE WORM', // l10n-ignore
      'ACTIONS SPEAK LOUDER THAN WORDS', // l10n-ignore
      'EVERY CLOUD HAS A SILVER LINING', // l10n-ignore
      'LOOK BEFORE YOU LEAP', // l10n-ignore
      'BETTER LATE THAN NEVER', // l10n-ignore
      'TWO WRONGS DO NOT MAKE A RIGHT', // l10n-ignore
      'THE PEN IS MIGHTIER THAN THE SWORD', // l10n-ignore
      'WHEN IN ROME DO AS THE ROMANS DO', // l10n-ignore
      'A STITCH IN TIME SAVES NINE', // l10n-ignore
      'GOOD THINGS COME TO THOSE WHO WAIT', // l10n-ignore
      'TOO MANY COOKS SPOIL THE BROTH', // l10n-ignore
      'BEGGARS CANNOT BE CHOOSERS', // l10n-ignore
      'FORTUNE FAVOURS THE BOLD', // l10n-ignore
      'HONESTY IS THE BEST POLICY', // l10n-ignore
      'PRACTICE MAKES PERFECT', // l10n-ignore
      'ALL THAT GLITTERS IS NOT GOLD', // l10n-ignore
      'WHERE THERE IS A WILL THERE IS A WAY', // l10n-ignore
      'A FRIEND IN NEED IS A FRIEND INDEED', // l10n-ignore
      'ROME WAS NOT BUILT IN A DAY', // l10n-ignore
      'NECESSITY IS THE MOTHER OF INVENTION', // l10n-ignore
      'BIRDS OF A FEATHER FLOCK TOGETHER', // l10n-ignore
      'DO NOT JUDGE A BOOK BY ITS COVER', // l10n-ignore
      'MANY HANDS MAKE LIGHT WORK', // l10n-ignore
      'STILL WATERS RUN DEEP', // l10n-ignore
      'TIME AND TIDE WAIT FOR NO MAN', // l10n-ignore
      'KNOWLEDGE IS POWER', // l10n-ignore
      'EASY COME EASY GO', // l10n-ignore
      'SLOW AND STEADY WINS THE RACE', // l10n-ignore
      'THE BEST THINGS IN LIFE ARE FREE', // l10n-ignore
      'OUT OF SIGHT OUT OF MIND', // l10n-ignore
    ],
  ),
  'es': CipherContent(
    alphabet: 'ABCDEFGHIJKLMNÑOPQRSTUVWXYZ',
    keyRows: ['QWERTYUIOP', 'ASDFGHJKLÑ', 'ZXCVBNM'],
    phrases: [
      'MAS VALE TARDE QUE NUNCA', // l10n-ignore
      'EN BOCA CERRADA NO ENTRAN MOSCAS', // l10n-ignore
      'A QUIEN MADRUGA DIOS LE AYUDA', // l10n-ignore
      'NO HAY MAL QUE POR BIEN NO VENGA', // l10n-ignore
      'PERRO LADRADOR POCO MORDEDOR', // l10n-ignore
      'MAS VALE PAJARO EN MANO QUE CIEN VOLANDO', // l10n-ignore
      'DIME CON QUIEN ANDAS Y TE DIRE QUIEN ERES', // l10n-ignore
      'EL QUE NO ARRIESGA NO GANA', // l10n-ignore
      'OJOS QUE NO VEN CORAZON QUE NO SIENTE', // l10n-ignore
      'CAMARON QUE SE DUERME SE LO LLEVA LA CORRIENTE', // l10n-ignore
      'A CABALLO REGALADO NO LE MIRES EL DIENTE', // l10n-ignore
      'NO TODO LO QUE BRILLA ES ORO', // l10n-ignore
      'DEL DICHO AL HECHO HAY MUCHO TRECHO', // l10n-ignore
      'QUIEN MUCHO ABARCA POCO APRIETA', // l10n-ignore
      'LA PRACTICA HACE AL MAESTRO', // l10n-ignore
      'CRIA CUERVOS Y TE SACARAN LOS OJOS', // l10n-ignore
      'AL MAL TIEMPO BUENA CARA', // l10n-ignore
      'EL SABER NO OCUPA LUGAR', // l10n-ignore
      'NUNCA ES TARDE PARA APRENDER', // l10n-ignore
      'CADA OVEJA CON SU PAREJA', // l10n-ignore
      'AÑO DE NIEVES AÑO DE BIENES', // l10n-ignore
      'AGUA QUE NO HAS DE BEBER DEJALA CORRER', // l10n-ignore
      'MAS SABE EL DIABLO POR VIEJO QUE POR DIABLO', // l10n-ignore
      'EL HABITO NO HACE AL MONJE', // l10n-ignore
    ],
  ),
  'de': CipherContent(
    alphabet: 'ABCDEFGHIJKLMNOPQRSTUVWXYZÄÖÜ',
    keyRows: ['QWERTZUIOPÜ', 'ASDFGHJKLÖÄ', 'YXCVBNM'],
    phrases: [
      'ÜBUNG MACHT DEN MEISTER', // l10n-ignore
      'MORGENSTUNDE HAT GOLD IM MUNDE', // l10n-ignore
      'WER RASTET DER ROSTET', // l10n-ignore
      'LÜGEN HABEN KURZE BEINE', // l10n-ignore
      'ALLER ANFANG IST SCHWER', // l10n-ignore
      'ENDE GUT ALLES GUT', // l10n-ignore
      'ES IST NICHT ALLES GOLD WAS GLÄNZT', // l10n-ignore
      'DER APFEL FÄLLT NICHT WEIT VOM STAMM', // l10n-ignore
      'HUNDE DIE BELLEN BEISSEN NICHT', // l10n-ignore
      'REDEN IST SILBER SCHWEIGEN IST GOLD', // l10n-ignore
      'WER ZULETZT LACHT LACHT AM BESTEN', // l10n-ignore
      'VIELE KÖCHE VERDERBEN DEN BREI', // l10n-ignore
      'ROM WURDE AUCH NICHT AN EINEM TAG ERBAUT', // l10n-ignore
      'OHNE FLEISS KEIN PREIS', // l10n-ignore
      'DER KLÜGERE GIBT NACH', // l10n-ignore
      'EILE MIT WEILE', // l10n-ignore
      'GETEILTES LEID IST HALBES LEID', // l10n-ignore
      'KLEIDER MACHEN LEUTE', // l10n-ignore
      'STILLE WASSER SIND TIEF', // l10n-ignore
      'AUCH EIN BLINDES HUHN FINDET MAL EIN KORN', // l10n-ignore
      'WO EIN WILLE IST IST AUCH EIN WEG', // l10n-ignore
      'DER FRÜHE VOGEL FÄNGT DEN WURM', // l10n-ignore
      'WIE DU MIR SO ICH DIR', // l10n-ignore
      'SCHUSTER BLEIB BEI DEINEN LEISTEN', // l10n-ignore
    ],
  ),
  'fr': CipherContent(
    alphabet: 'ABCDEFGHIJKLMNOPQRSTUVWXYZ',
    keyRows: ['AZERTYUIOP', 'QSDFGHJKLM', 'WXCVBN'],
    phrases: [
      "PETIT A PETIT L'OISEAU FAIT SON NID", // l10n-ignore
      "L'HABIT NE FAIT PAS LE MOINE", // l10n-ignore
      'QUI VA A LA CHASSE PERD SA PLACE', // l10n-ignore
      'MIEUX VAUT TARD QUE JAMAIS', // l10n-ignore
      "TOUT CE QUI BRILLE N'EST PAS OR", // l10n-ignore
      'LES PETITS RUISSEAUX FONT LES GRANDES RIVIERES', // l10n-ignore
      "QUI SE RESSEMBLE S'ASSEMBLE", // l10n-ignore
      'APRES LA PLUIE LE BEAU TEMPS', // l10n-ignore
      'LA NUIT PORTE CONSEIL', // l10n-ignore
      "L'APPETIT VIENT EN MANGEANT", // l10n-ignore
      'RIEN NE SERT DE COURIR IL FAUT PARTIR A POINT', // l10n-ignore
      'UNE HIRONDELLE NE FAIT PAS LE PRINTEMPS', // l10n-ignore
      'QUI VEUT VOYAGER LOIN MENAGE SA MONTURE', // l10n-ignore
      'LOIN DES YEUX LOIN DU COEUR', // l10n-ignore
      "C'EST EN FORGEANT QU'ON DEVIENT FORGERON", // l10n-ignore
      "CHAT ECHAUDE CRAINT L'EAU FROIDE", // l10n-ignore
      "VOULOIR C'EST POUVOIR", // l10n-ignore
      "L'UNION FAIT LA FORCE", // l10n-ignore
      'QUI SEME LE VENT RECOLTE LA TEMPETE', // l10n-ignore
      "IL N'Y A PAS DE FUMEE SANS FEU", // l10n-ignore
      "LE TEMPS C'EST DE L'ARGENT", // l10n-ignore
      "LA PAROLE EST D'ARGENT MAIS LE SILENCE EST D'OR", // l10n-ignore
      "AIDE-TOI ET LE CIEL T'AIDERA", // l10n-ignore
      'LES CHIENS ABOIENT LA CARAVANE PASSE', // l10n-ignore
    ],
  ),
  'it': CipherContent(
    alphabet: 'ABCDEFGHIJKLMNOPQRSTUVWXYZ',
    keyRows: ['QWERTYUIOP', 'ASDFGHJKL', 'ZXCVBNM'],
    phrases: [
      'CHI DORME NON PIGLIA PESCI', // l10n-ignore
      'MEGLIO TARDI CHE MAI', // l10n-ignore
      'CHI VA PIANO VA SANO E VA LONTANO', // l10n-ignore
      "L'ABITO NON FA IL MONACO", // l10n-ignore
      'NON TUTTO IL MALE VIENE PER NUOCERE', // l10n-ignore
      "TRA IL DIRE E IL FARE C'E DI MEZZO IL MARE", // l10n-ignore
      'CHI TROVA UN AMICO TROVA UN TESORO', // l10n-ignore
      "L'APPETITO VIEN MANGIANDO", // l10n-ignore
      'NON E TUTTO ORO QUELLO CHE LUCCICA', // l10n-ignore
      'CAN CHE ABBAIA NON MORDE', // l10n-ignore
      'CHI SEMINA VENTO RACCOGLIE TEMPESTA', // l10n-ignore
      'MEGLIO UN UOVO OGGI CHE UNA GALLINA DOMANI', // l10n-ignore
      "IL MATTINO HA L'ORO IN BOCCA", // l10n-ignore
      'RIDE BENE CHI RIDE ULTIMO', // l10n-ignore
      'CHI FA DA SE FA PER TRE', // l10n-ignore
      'OCCHIO NON VEDE CUORE NON DUOLE', // l10n-ignore
      "L'UNIONE FA LA FORZA", // l10n-ignore
      'CHI TROPPO VUOLE NULLA STRINGE', // l10n-ignore
      'PAESE CHE VAI USANZA CHE TROVI', // l10n-ignore
      'A CAVAL DONATO NON SI GUARDA IN BOCCA', // l10n-ignore
      'CHI CERCA TROVA', // l10n-ignore
      'ROMA NON FU FATTA IN UN GIORNO', // l10n-ignore
      'MEGLIO SOLI CHE MALE ACCOMPAGNATI', // l10n-ignore
      'LA PRATICA VALE PIU DELLA GRAMMATICA', // l10n-ignore
    ],
  ),
  'pt': CipherContent(
    alphabet: 'ABCDEFGHIJKLMNOPQRSTUVWXYZ',
    keyRows: ['QWERTYUIOP', 'ASDFGHJKL', 'ZXCVBNM'],
    phrases: [
      'DEUS AJUDA QUEM CEDO MADRUGA', // l10n-ignore
      'AGUA MOLE EM PEDRA DURA TANTO BATE ATE QUE FURA', // l10n-ignore
      'MAIS VALE UM PASSARO NA MAO DO QUE DOIS VOANDO', // l10n-ignore
      'QUEM NAO ARRISCA NAO PETISCA', // l10n-ignore
      'CAO QUE LADRA NAO MORDE', // l10n-ignore
      'A PRESSA E INIMIGA DA PERFEICAO', // l10n-ignore
      'DE GRAO EM GRAO A GALINHA ENCHE O PAPO', // l10n-ignore
      'QUEM AMA O FEIO BONITO LHE PARECE', // l10n-ignore
      'EM BOCA FECHADA NAO ENTRA MOSCA', // l10n-ignore
      'MAIS VALE TARDE DO QUE NUNCA', // l10n-ignore
      'QUEM VE CARA NAO VE CORACAO', // l10n-ignore
      'CADA MACACO NO SEU GALHO', // l10n-ignore
      'A UNIAO FAZ A FORCA', // l10n-ignore
      'QUEM SEMEIA VENTOS COLHE TEMPESTADES', // l10n-ignore
      'FILHO DE PEIXE PEIXINHO E', // l10n-ignore
      'DIZ-ME COM QUEM ANDAS E TE DIREI QUEM ES', // l10n-ignore
      'NEM TUDO QUE RELUZ E OURO', // l10n-ignore
      'A CAVALO DADO NAO SE OLHAM OS DENTES', // l10n-ignore
      'O QUE OS OLHOS NAO VEEM O CORACAO NAO SENTE', // l10n-ignore
      'QUEM ESPERA SEMPRE ALCANCA', // l10n-ignore
      'ROMA NAO FOI FEITA NUM DIA', // l10n-ignore
      'DEPOIS DA TEMPESTADE VEM A BONANCA', // l10n-ignore
      'QUEM TEM BOCA VAI A ROMA', // l10n-ignore
      'A PRATICA LEVA A PERFEICAO', // l10n-ignore
    ],
  ),
  'ru': CipherContent(
    alphabet: 'АБВГДЕЖЗИЙКЛМНОПРСТУФХЦЧШЩЪЫЬЭЮЯ',
    keyRows: ['ЙЦУКЕНГШЩЗХЪ', 'ФЫВАПРОЛДЖЭ', 'ЯЧСМИТЬБЮ'],
    phrases: [
      'ТИШЕ ЕДЕШЬ ДАЛЬШЕ БУДЕШЬ', // l10n-ignore
      'БЕЗ ТРУДА НЕ ВЫТАЩИШЬ И РЫБКУ ИЗ ПРУДА', // l10n-ignore
      'НЕ ИМЕЙ СТО РУБЛЕЙ А ИМЕЙ СТО ДРУЗЕЙ', // l10n-ignore
      'ДЕЛУ ВРЕМЯ ПОТЕХЕ ЧАС', // l10n-ignore
      'СЕМЬ РАЗ ОТМЕРЬ ОДИН РАЗ ОТРЕЖЬ', // l10n-ignore
      'ЛУЧШЕ ПОЗДНО ЧЕМ НИКОГДА', // l10n-ignore
      'НЕ ВСЕ ТО ЗОЛОТО ЧТО БЛЕСТИТ', // l10n-ignore
      'ВОЛКОВ БОЯТЬСЯ В ЛЕС НЕ ХОДИТЬ', // l10n-ignore
      'ПОВТОРЕНИЕ МАТЬ УЧЕНИЯ', // l10n-ignore
      'ЦЫПЛЯТ ПО ОСЕНИ СЧИТАЮТ', // l10n-ignore
      'ДРУГ ПОЗНАЕТСЯ В БЕДЕ', // l10n-ignore
      'УТРО ВЕЧЕРА МУДРЕНЕЕ', // l10n-ignore
      'В ТИХОМ ОМУТЕ ЧЕРТИ ВОДЯТСЯ', // l10n-ignore
      'СЛОВО СЕРЕБРО А МОЛЧАНИЕ ЗОЛОТО', // l10n-ignore
      'КТО РАНО ВСТАЕТ ТОМУ БОГ ПОДАЕТ', // l10n-ignore
      'ЧТО ПОСЕЕШЬ ТО И ПОЖНЕШЬ', // l10n-ignore
      'МОСКВА НЕ СРАЗУ СТРОИЛАСЬ', // l10n-ignore
      'ВЕК ЖИВИ ВЕК УЧИСЬ', // l10n-ignore
      'ГЛАЗА БОЯТСЯ А РУКИ ДЕЛАЮТ', // l10n-ignore
      'ЯБЛОКО ОТ ЯБЛОНИ НЕДАЛЕКО ПАДАЕТ', // l10n-ignore
      'НА ВКУС И ЦВЕТ ТОВАРИЩЕЙ НЕТ', // l10n-ignore
      'ЛЮБИШЬ КАТАТЬСЯ ЛЮБИ И САНОЧКИ ВОЗИТЬ', // l10n-ignore
      'ДОРОГА ЛОЖКА К ОБЕДУ', // l10n-ignore
      'ЗА ДВУМЯ ЗАЙЦАМИ ПОГОНИШЬСЯ НИ ОДНОГО НЕ ПОЙМАЕШЬ', // l10n-ignore
    ],
  ),
  'id': CipherContent(
    alphabet: 'ABCDEFGHIJKLMNOPQRSTUVWXYZ',
    keyRows: ['QWERTYUIOP', 'ASDFGHJKL', 'ZXCVBNM'],
    phrases: [
      'AIR BERIAK TANDA TAK DALAM', // l10n-ignore
      'SEDIKIT DEMI SEDIKIT LAMA-LAMA MENJADI BUKIT', // l10n-ignore
      'BERSATU KITA TEGUH BERCERAI KITA RUNTUH', // l10n-ignore
      'ADA GULA ADA SEMUT', // l10n-ignore
      'BAGAI AIR DI DAUN TALAS', // l10n-ignore
      'TONG KOSONG NYARING BUNYINYA', // l10n-ignore
      'MALU BERTANYA SESAT DI JALAN', // l10n-ignore
      'BERAT SAMA DIPIKUL RINGAN SAMA DIJINJING', // l10n-ignore
      'AIR SUSU DIBALAS AIR TUBA', // l10n-ignore
      'BAGAI KATAK DALAM TEMPURUNG', // l10n-ignore
      'DI MANA BUMI DIPIJAK DI SITU LANGIT DIJUNJUNG', // l10n-ignore
      'BERAKIT-RAKIT KE HULU BERENANG-RENANG KE TEPIAN', // l10n-ignore
      'BERSAKIT-SAKIT DAHULU BERSENANG-SENANG KEMUDIAN', // l10n-ignore
      'GAJAH MATI MENINGGALKAN GADING', // l10n-ignore
      'NASI SUDAH MENJADI BUBUR', // l10n-ignore
      'SEPANDAI-PANDAI TUPAI MELOMPAT AKHIRNYA JATUH JUGA', // l10n-ignore
      'TAK ADA GADING YANG TAK RETAK', // l10n-ignore
      'BUAH JATUH TAK JAUH DARI POHONNYA', // l10n-ignore
      'HEMAT PANGKAL KAYA', // l10n-ignore
      'RAJIN PANGKAL PANDAI', // l10n-ignore
      'LAIN LADANG LAIN BELALANG', // l10n-ignore
      'ADA UDANG DI BALIK BATU', // l10n-ignore
    ],
  ),
};
