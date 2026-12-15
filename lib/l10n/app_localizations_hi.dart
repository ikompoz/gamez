// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appTitle => 'Gamez';

  @override
  String get homeTagline => '100 लॉजिक गेम। कोई एक चुनो और अपना रिकॉर्ड तोड़ो!';

  @override
  String get homeSearchHint => 'गेम खोजें…';

  @override
  String get homeNoResults => 'कोई गेम नहीं मिला।';

  @override
  String get homeCategoryAll => 'सभी';

  @override
  String get settingsTitle => 'सेटिंग्स';

  @override
  String get settingsSectionLook => 'रूप-रंग';

  @override
  String get settingsColors => 'रंग';

  @override
  String get paletteNamePow => 'धमाका';

  @override
  String get paletteNameJungle => 'जंगल';

  @override
  String get paletteNamePopArt => 'पॉप आर्ट';

  @override
  String get settingsTheme => 'थीम';

  @override
  String get settingsThemeLight => 'लाइट';

  @override
  String get settingsThemeDark => 'डार्क';

  @override
  String get settingsThemeSystem => 'सिस्टम';

  @override
  String get settingsTextSize => 'टेक्स्ट का आकार';

  @override
  String get settingsTextSizeStandard => 'सामान्य';

  @override
  String get settingsTextSizeLarge => 'बड़ा';

  @override
  String get settingsTextSizeLarger => 'और बड़ा';

  @override
  String get settingsLanguage => 'भाषा';

  @override
  String get settingsLanguageDevice => 'डिवाइस की भाषा';

  @override
  String get settingsSectionSound => 'आवाज़ और वाइब्रेशन';

  @override
  String get settingsSounds => 'आवाज़ें';

  @override
  String get settingsSoundsSubtitle =>
      'चाल, जीत और गलती पर कॉमिक साउंड इफ़ेक्ट।';

  @override
  String get settingsVibration => 'वाइब्रेशन';

  @override
  String get settingsVibrationSubtitle =>
      'चाल, जीत और गलती पर हल्का वाइब्रेशन।';

  @override
  String get settingsMotion => 'एनिमेशन';

  @override
  String get settingsMotionOff =>
      'आपके डिवाइस की \'मोशन कम करें\' सेटिंग के कारण एनिमेशन बंद हैं।';

  @override
  String get settingsMotionOn =>
      'गेम में एनिमेशन हैं। उन्हें बंद करने के लिए डिवाइस सेटिंग में \'मोशन कम करें\' चालू करें।';

  @override
  String get settingsSectionSupport => 'सहायता और जानकारी';

  @override
  String get settingsAbout => 'ऐप के बारे में';

  @override
  String get settingsLicenses => 'लाइसेंस';

  @override
  String get settingsAboutBlurb => '100 लॉजिक गेम, कॉमिक बुक की तरह बने।';

  @override
  String get feedbackProblemTitle => 'समस्या बताएँ';

  @override
  String get feedbackIdeaTitle => 'सुविधा सुझाएँ';

  @override
  String get feedbackOtherTitle => 'प्रतिक्रिया भेजें';

  @override
  String get feedbackProblemSubtitle => 'कुछ टूटा, गलत या उलझन भरा';

  @override
  String get feedbackIdeaSubtitle => 'कोई आइडिया जिससे Gamez और मज़ेदार बने';

  @override
  String get feedbackOtherSubtitle => 'और कुछ भी जो आप हमें बताना चाहें';

  @override
  String get feedbackProblemChip => 'समस्या';

  @override
  String get feedbackIdeaChip => 'आइडिया';

  @override
  String get feedbackOtherChip => 'प्रतिक्रिया';

  @override
  String get feedbackCouldNotOpen =>
      'वेबसाइट नहीं खुल सकी। अपना संदेश कॉपी करें और ikompoz.com/contact पर पेस्ट करें।';

  @override
  String get feedbackCopiedPasteIt =>
      'कॉपी हो गया। इसे ikompoz.com/contact पर पेस्ट करें।';

  @override
  String get feedbackCopyMessage => 'मेरा संदेश कॉपी करें';

  @override
  String get feedbackContinue => 'ikompoz.com पर जारी रखें';

  @override
  String get feedbackProblemIntro =>
      'बताइए क्या गड़बड़ हुई। हम हर रिपोर्ट पढ़ते हैं, और साफ़ विवरण से सुधार जल्दी होता है।';

  @override
  String get feedbackIdeaIntro =>
      'Gamez को आपके लिए बेहतर क्या बनाएगा? हम हर आइडिया पढ़ते हैं, चाहे नया गेम हो, नया लेवल या छोटा बदलाव।';

  @override
  String get feedbackOtherIntro =>
      'कुछ जो पसंद है, कुछ जो नहीं, कुछ जो आप अलग चाहते हैं। हम हर संदेश पढ़ते हैं।';

  @override
  String get feedbackProblemHint =>
      'आप कौन-सा गेम खेल रहे थे, क्या हुआ, और आप क्या होने की उम्मीद कर रहे थे?';

  @override
  String get feedbackIdeaHint =>
      'आप क्या खेलना या करना चाहेंगे जो आज नहीं कर पाते?';

  @override
  String get feedbackOtherHint => 'आपका संदेश';

  @override
  String feedbackMinLength(int count) {
    return 'कम से कम $count अक्षर लिखें।';
  }

  @override
  String get feedbackPrivacyNote =>
      'आपका संदेश हमारी वेबसाइट पर खुलेगा, जहाँ आप अपना नाम और ईमेल जोड़ेंगे ताकि हम जवाब दे सकें। कृपया संदेश में निजी जानकारी न लिखें।';

  @override
  String get feedbackIncludeDetails => 'तकनीकी जानकारी शामिल करें';

  @override
  String get feedbackIncludeDetailsSubtitle =>
      'इससे हमें कारण जल्दी मिलता है। इसमें कुछ भी आपकी पहचान नहीं बताता।';

  @override
  String get feedbackHideDetails => 'जानकारी छिपाएँ';

  @override
  String get feedbackSeeDetails => 'देखें क्या भेजा जाता है';

  @override
  String get feedbackProblemThanks =>
      'आपकी रिपोर्ट हमारी वेबसाइट पर भर दी गई है। वहाँ अपना नाम और ईमेल जोड़ें और भेजें दबाएँ। हम हर रिपोर्ट पढ़ते हैं और जितनी जल्दी हो सके सुधारते हैं।';

  @override
  String get feedbackIdeaThanks =>
      'आपका आइडिया हमारी वेबसाइट पर भर दिया गया है। वहाँ अपना नाम और ईमेल जोड़ें और भेजें दबाएँ। हर सुझाव पढ़ा जाता है और आगे की योजना में ध्यान में रखा जाता है।';

  @override
  String get feedbackOtherThanks =>
      'आपका संदेश हमारी वेबसाइट पर भर दिया गया है। वहाँ अपना नाम और ईमेल जोड़ें और भेजें दबाएँ — हम हर संदेश पढ़ते हैं।';

  @override
  String get feedbackAlmostThere => 'बस थोड़ा और';

  @override
  String get feedbackYourReference => 'आपका संदर्भ नंबर';

  @override
  String get feedbackReferenceNote =>
      'यह विषय में है। इस संदेश के बारे में लिखें तो इसका उल्लेख करें।';

  @override
  String get commonCopy => 'कॉपी करें';

  @override
  String get commonCopied => 'कॉपी हो गया';

  @override
  String get commonDone => 'हो गया';

  @override
  String get commonCancel => 'रद्द करें';

  @override
  String get commonNewGame => 'नया गेम';

  @override
  String get gameRestartTitle => 'नया गेम शुरू करें?';

  @override
  String get gameRestartBody => 'आपकी मौजूदा प्रगति खो जाएगी।';

  @override
  String get gameHowToPlay => 'कैसे खेलें';

  @override
  String get gameNewGameTooltip => 'नया गेम';

  @override
  String get gameNewPersonalBest => 'नया निजी रिकॉर्ड!';

  @override
  String get howToPlayObjective => 'लक्ष्य';

  @override
  String get howToPlayTips => 'सुझाव';

  @override
  String get game01Name => '2048';

  @override
  String get game02Name => 'सुडोकू';

  @override
  String get game03Name => 'माइनस्वीपर';

  @override
  String get game04Name => 'साँप';

  @override
  String get game05Name => 'टेट्रिस';

  @override
  String get game06Name => '15 पहेली';

  @override
  String get game07Name => 'चार की कतार';

  @override
  String get game08Name => 'नोनोग्राम';

  @override
  String get game09Name => 'Wordle';

  @override
  String get game10Name => 'बत्ती बुझाओ';

  @override
  String get game11Name => 'मास्टरमाइंड';

  @override
  String get game12Name => 'रंग बाढ़';

  @override
  String get game13Name => 'रंग धाराएँ';

  @override
  String get game14Name => 'सोकोबान';

  @override
  String get game15Name => 'पाइप';

  @override
  String get game16Name => 'साइमन कहता है';

  @override
  String get game17Name => 'जोड़ी याद करो';

  @override
  String get game18Name => 'युद्धपोत';

  @override
  String get game19Name => 'हैंगमैन';

  @override
  String get game20Name => 'शब्द खोज';

  @override
  String get game21Name => 'मिनी क्रॉसवर्ड';

  @override
  String get game22Name => '8 पहेली';

  @override
  String get game23Name => 'काकुरो';

  @override
  String get game24Name => 'हितोरी';

  @override
  String get game25Name => 'नुरिकाबे';

  @override
  String get game26Name => 'स्लिदरलिंक';

  @override
  String get game27Name => 'अकारी';

  @override
  String get game28Name => 'तंबू';

  @override
  String get game29Name => 'नोनोग्राम स्लाइस';

  @override
  String get game30Name => 'केनकेन';

  @override
  String get game31Name => 'अक्षर गणित';

  @override
  String get game32Name => 'जादुई वर्ग';

  @override
  String get game33Name => 'लॉजिक गेट';

  @override
  String get game34Name => 'निम';

  @override
  String get game35Name => 'बिंदु और डिब्बे';

  @override
  String get game36Name => 'टिक-टैक-टो';

  @override
  String get game37Name => 'गोमोकू';

  @override
  String get game38Name => 'रिवर्सी';

  @override
  String get game39Name => 'शतरंज पहेलियाँ';

  @override
  String get game40Name => 'चेकर्स';

  @override
  String get game41Name => 'माहजोंग सॉलिटेयर';

  @override
  String get game42Name => 'क्लोंडाइक सॉलिटेयर';

  @override
  String get game43Name => 'फ्रीसेल';

  @override
  String get game44Name => 'स्पाइडर सॉलिटेयर';

  @override
  String get game45Name => 'मनकला';

  @override
  String get game46Name => 'हनोई की मीनारें';

  @override
  String get game47Name => 'भूलभुलैया';

  @override
  String get game48Name => 'सबसे छोटा रास्ता';

  @override
  String get game49Name => 'पुल';

  @override
  String get game50Name => 'बाइनरी पहेली';

  @override
  String get game51Name => 'आइंस्टीन की पहेली';

  @override
  String get game52Name => 'तारा युद्ध';

  @override
  String get game53Name => 'थर्मामीटर';

  @override
  String get game54Name => 'बिनैरो';

  @override
  String get game55Name => 'गगनचुंबी इमारतें';

  @override
  String get game56Name => 'फ़ुतोशिकी';

  @override
  String get game57Name => 'हिदातो';

  @override
  String get game58Name => 'नंब्रिक्स';

  @override
  String get game59Name => 'कैल्कुडोकू';

  @override
  String get game60Name => 'सुगुरु';

  @override
  String get game61Name => 'आकाशगंगाएँ';

  @override
  String get game62Name => 'यिन-यांग';

  @override
  String get game63Name => 'डोमिनोसा';

  @override
  String get game64Name => 'मास्यू';

  @override
  String get game65Name => 'धारा';

  @override
  String get game66Name => 'मोचिकोरो';

  @override
  String get game67Name => 'शाकाशाका';

  @override
  String get game68Name => 'ब्लॉक पहेली';

  @override
  String get game69Name => 'टैनग्राम';

  @override
  String get game70Name => 'पेंटोमिनो';

  @override
  String get game71Name => 'रंग छँटाई';

  @override
  String get game72Name => 'पानी छँटाई';

  @override
  String get game73Name => 'गेंद छँटाई';

  @override
  String get game74Name => 'पेग सॉलिटेयर';

  @override
  String get game75Name => 'हाय-क्यू';

  @override
  String get game76Name => 'भीड़ का समय';

  @override
  String get game77Name => 'मुझे निकालो';

  @override
  String get game78Name => 'पार्किंग जाम';

  @override
  String get game79Name => 'लॉजिक जिगसॉ';

  @override
  String get game80Name => 'दर्पण भूलभुलैया';

  @override
  String get game81Name => 'लेज़र बॉक्स';

  @override
  String get game82Name => 'संख्या क्रॉस';

  @override
  String get game83Name => 'जिगसॉ सुडोकू';

  @override
  String get game84Name => 'तीर सुडोकू';

  @override
  String get game85Name => 'किलर सुडोकू';

  @override
  String get game86Name => 'N रानियाँ';

  @override
  String get game87Name => 'घोड़े की यात्रा';

  @override
  String get game88Name => 'नक्शा रंगना';

  @override
  String get game89Name => 'ऑयलर पथ';

  @override
  String get game90Name => 'तिकड़ी';

  @override
  String get game91Name => '24 का खेल';

  @override
  String get game92Name => 'लक्ष्य संख्या';

  @override
  String get game93Name => 'अनुक्रम पहचानो';

  @override
  String get game94Name => 'अलग कौन?';

  @override
  String get game95Name => 'पैटर्न लॉक';

  @override
  String get game96Name => 'मानसिक घुमाव';

  @override
  String get game97Name => 'स्ट्रूप चुनौती';

  @override
  String get game98Name => 'प्रतिक्रिया समय';

  @override
  String get game99Name => 'सिफ़र डिकोडर';

  @override
  String get game100Name => 'फिसलती भूलभुलैया';

  @override
  String get categoryArcade => 'आर्केड';

  @override
  String get categoryCard => 'ताश';

  @override
  String get categoryChess => 'शतरंज';

  @override
  String get categoryCognitive => 'संज्ञानात्मक';

  @override
  String get categoryDeduction => 'तर्क-निष्कर्ष';

  @override
  String get categoryFitting => 'फ़िटिंग';

  @override
  String get categoryGraph => 'ग्राफ़';

  @override
  String get categoryJumping => 'कूद';

  @override
  String get categoryLogic => 'तर्क';

  @override
  String get categoryMatching => 'मिलान';

  @override
  String get categoryMath => 'गणित';

  @override
  String get categoryMemory => 'याददाश्त';

  @override
  String get categoryNavigation => 'नेविगेशन';

  @override
  String get categoryNumber => 'संख्या';

  @override
  String get categoryOptics => 'प्रकाशिकी';

  @override
  String get categoryPath => 'रास्ते';

  @override
  String get categoryPattern => 'पैटर्न';

  @override
  String get categoryPuzzle => 'पहेली';

  @override
  String get categoryRotation => 'घुमाव';

  @override
  String get categorySliding => 'खिसकाना';

  @override
  String get categorySorting => 'छँटाई';

  @override
  String get categorySpatial => 'स्थानिक';

  @override
  String get categoryStrategy => 'रणनीति';

  @override
  String get categoryToggle => 'टॉगल';

  @override
  String get categoryTwoPlayer => 'दो खिलाड़ी';

  @override
  String get categoryWord => 'शब्द';

  @override
  String get game01Description => 'टाइलें जोड़कर 2048 तक पहुँचो।';

  @override
  String get game02Description =>
      '1–9 के अंक भरो, पंक्ति, कॉलम या बॉक्स में बिना दोहराए।';

  @override
  String get game03Description => 'खाने खोलो और माइनों पर झंडा लगाओ।';

  @override
  String get game04Description => 'खाओ, लंबे बनो, खुद से बचो।';

  @override
  String get game05Description => 'गिरते टुकड़े जमाओ और लाइनें साफ़ करो।';

  @override
  String get game06Description => '1–15 की टाइलें खिसकाकर क्रम में लगाओ।';

  @override
  String get game07Description => 'गोटियाँ गिराओ और 4 की कतार बनाओ।';

  @override
  String get game08Description => 'पंक्ति और कॉलम के संकेतों से खाने भरो।';

  @override
  String get game09Description => '6 कोशिशों में 5 अक्षरों का शब्द पहचानो।';

  @override
  String get game10Description => 'बत्तियाँ बदलो और सबको बुझा दो।';

  @override
  String get game11Description => '4 रंगों का गुप्त कोड पहचानो।';

  @override
  String get game12Description => 'रंग चुनकर पूरा ग्रिड जीत लो।';

  @override
  String get game13Description => 'एक रंग के बिंदु जोड़ो और सारे खाने भरो।';

  @override
  String get game14Description => 'बक्सों को लक्ष्य वाले खानों पर धकेलो।';

  @override
  String get game15Description => 'पाइप घुमाकर स्रोत को निकास से जोड़ो।';

  @override
  String get game16Description => 'बढ़ता हुआ रंगों का क्रम दोहराओ।';

  @override
  String get game17Description => 'पत्ते पलटो और जोड़ियाँ ढूँढो।';

  @override
  String get game18Description => 'दुश्मन का बेड़ा डुबो दो।';

  @override
  String get game19Description =>
      'फाँसी का चित्र पूरा होने से पहले शब्द पहचानो।';

  @override
  String get game20Description => 'अक्षरों के ग्रिड में छिपे शब्द ढूँढो।';

  @override
  String get game21Description => '5×5 का क्रॉसवर्ड हल करो।';

  @override
  String get game22Description => '8 टाइलें खिसकाकर क्रम में लगाओ।';

  @override
  String get game23Description =>
      'अंक भरो ताकि हर पंक्ति का योग संकेत के बराबर हो।';

  @override
  String get game24Description => 'खाने रंगकर दोहराए गए अंक हटाओ।';

  @override
  String get game25Description => 'ग्रिड को द्वीपों और समुद्र में बाँटो।';

  @override
  String get game26Description => 'संख्या-संकेतों के अनुसार एक बंद लूप बनाओ।';

  @override
  String get game27Description => 'बल्ब लगाकर हर सफ़ेद खाना रोशन करो।';

  @override
  String get game28Description => 'पेड़ों के पास तंबू लगाओ, आपस में छुए बिना।';

  @override
  String get game29Description => '3 पट्टी पहेलियों से आकृति फिर बनाओ।';

  @override
  String get game30Description => 'हर पिंजरे का गणित सही रखते हुए ग्रिड भरो।';

  @override
  String get game31Description => 'पता लगाओ कि हर अक्षर कौन-सा अंक है।';

  @override
  String get game32Description => 'अंक ऐसे लगाओ कि हर रेखा का योग बराबर हो।';

  @override
  String get game33Description => 'AND/OR/NOT गेट से बिट संकेतों को ट्रेस करो।';

  @override
  String get game34Description => 'चतुराई से चीज़ें हटाओ और जीतो।';

  @override
  String get game35Description => 'डिब्बे पूरे करो और अंक पाओ।';

  @override
  String get game36Description => 'तीन एक कतार में लगाओ।';

  @override
  String get game37Description => '15×15 बोर्ड पर पहले 5 की कतार बनाओ।';

  @override
  String get game38Description => 'विरोधी की गोटियाँ पलटो और बोर्ड पर छा जाओ।';

  @override
  String get game39Description => '1 और 2 चाल में मात वाली पहेलियाँ हल करो।';

  @override
  String get game40Description => 'विरोधी के सारे मोहरे पकड़ो।';

  @override
  String get game41Description => 'एक जैसी खुली टाइलों के जोड़े हटाओ।';

  @override
  String get game42Description => 'इक्के से बादशाह तक चार रंगों की नींव बनाओ।';

  @override
  String get game43Description => 'चार खाली खानों की मदद से सारे पत्ते हटाओ।';

  @override
  String get game44Description => 'एक रंग के पूरे क्रम बनाओ और हटाओ।';

  @override
  String get game45Description => 'बीज बोकर अपना भंडार भरो।';

  @override
  String get game46Description => 'डिस्कों का ढेर दूसरी खूँटी पर ले जाओ।';

  @override
  String get game47Description => 'अपने-आप बनी भूलभुलैया पार करो।';

  @override
  String get game48Description =>
      'देखो BFS/A* सबसे छोटा रास्ता कैसे ढूँढते हैं।';

  @override
  String get game49Description => 'द्वीपों को सही संख्या में पुलों से जोड़ो।';

  @override
  String get game50Description =>
      '0 और 1 भरो, बराबर संख्या में और बिना दोहराव।';

  @override
  String get game51Description => 'संकेतों से पता लगाओ कि मछली किसकी है।';

  @override
  String get game52Description => 'हर पंक्ति, कॉलम और क्षेत्र में 2 तारे रखो।';

  @override
  String get game53Description =>
      'पंक्ति और कॉलम की गिनती के अनुसार थर्मामीटर भरो।';

  @override
  String get game54Description => 'संतुलन नियमों वाली 6×6 बाइनरी पहेली।';

  @override
  String get game55Description =>
      'ऊँचाइयाँ भरो ताकि किनारे से दिखने वाले संकेत मिलें।';

  @override
  String get game56Description => 'असमानता के निशान मानते हुए अंक भरो।';

  @override
  String get game57Description => 'लगातार अंक पास-पास रखो, तिरछे भी।';

  @override
  String get game58Description => 'लगातार अंक ऊपर-नीचे या दाएँ-बाएँ पास रखो।';

  @override
  String get game59Description => 'पिंजरों का गणित, बिना अंक दोहराए।';

  @override
  String get game60Description =>
      'क्षेत्रों में 1–N भरो, एक जैसे अंक पास न हों।';

  @override
  String get game61Description =>
      'बिंदुओं के चारों ओर घूर्णन-सममित क्षेत्र बनाओ।';

  @override
  String get game62Description =>
      'खानों को काला या सफ़ेद रंगो; हर रंग जुड़ा रहे।';

  @override
  String get game63Description => 'अंकों के ग्रिड में छिपी डोमिनो जमावट ढूँढो।';

  @override
  String get game64Description => 'सफ़ेद और काले घेरों के नियम मानकर लूप बनाओ।';

  @override
  String get game65Description =>
      'खाने रंगो ताकि पानी बहे; कोनों के संकेत तय करते हैं।';

  @override
  String get game66Description =>
      'आयताकार द्वीप बनाओ, हर एक में उसका आकार बताने वाला अंक।';

  @override
  String get game67Description => 'त्रिकोण रखो जिनसे सफ़ेद आयत बनें।';

  @override
  String get game68Description => 'ब्लॉक खींचकर 10×10 ग्रिड पर लाइनें भरो।';

  @override
  String get game69Description => '7 टुकड़े जमाकर आकृति भरो।';

  @override
  String get game70Description => 'सभी 12 पेंटोमिनो एक आयत में भरो।';

  @override
  String get game71Description => 'तरल डालकर हर नली को एक रंग की बनाओ।';

  @override
  String get game72Description => 'रंगीन पानी की 4 परतों वाली नलियाँ छाँटो।';

  @override
  String get game73Description => 'गेंदें हटाकर हर नली को एक रंग की बनाओ।';

  @override
  String get game74Description => 'गोटियाँ कुदाओ ताकि बीच में सिर्फ़ एक बचे।';

  @override
  String get game75Description => 'हीरे के आकार वाले बोर्ड पर पेग सॉलिटेयर।';

  @override
  String get game76Description =>
      'गाड़ियाँ खिसकाकर लाल गाड़ी को जाम से निकालो।';

  @override
  String get game77Description =>
      'ब्लॉक खिसकाकर निकास वाले टुकड़े का रास्ता खोलो।';

  @override
  String get game78Description => 'पार्किंग से गाड़ियाँ बाहर निकालो।';

  @override
  String get game79Description => 'टुकड़े घुमाओ ताकि हर साझा किनारा मेल खाए।';

  @override
  String get game80Description => 'दर्पण लगाकर लेज़र को लक्ष्यों तक पहुँचाओ।';

  @override
  String get game81Description =>
      'लेज़र के घुसने और निकलने से छिपे दर्पण पहचानो।';

  @override
  String get game82Description =>
      'अंक हटाओ ताकि पंक्ति और कॉलम बिना दोहराव के लक्ष्य योग दें।';

  @override
  String get game83Description => 'अनियमित आकार वाले क्षेत्रों का सुडोकू।';

  @override
  String get game84Description =>
      'सुडोकू जिसमें तीर के अंकों का योग उसके घेरे के बराबर हो।';

  @override
  String get game85Description => 'पिंजरों के योग वाली सुडोकू।';

  @override
  String get game86Description =>
      'N रानियाँ ऐसे रखो कि कोई किसी पर हमला न करे।';

  @override
  String get game87Description => 'घोड़े से हर खाने पर ठीक एक बार जाओ।';

  @override
  String get game88Description =>
      'नक्शे को 4 रंगों से रंगो, पड़ोसी एक रंग के न हों।';

  @override
  String get game89Description => 'कलम उठाए बिना हर रेखा पर ठीक एक बार चलो।';

  @override
  String get game90Description =>
      '3 कार्ड ढूँढो जिनकी हर विशेषता या तो सब में एक जैसी हो या सब में अलग।';

  @override
  String get game91Description => '4 संख्याओं और गणित से 24 बनाओ।';

  @override
  String get game92Description =>
      '6 संख्याओं को जोड़-तोड़कर 3 अंकों का लक्ष्य पाओ।';

  @override
  String get game93Description => 'संख्याओं के क्रम का अगला पद बताओ।';

  @override
  String get game94Description =>
      'उस चीज़ पर टैप करो जो बाकी से मेल नहीं खाती।';

  @override
  String get game95Description =>
      'बिंदुओं के ग्रिड का पैटर्न याद करो और दोहराओ।';

  @override
  String get game96Description => 'सही ढंग से घुमाई गई आकृति पहचानो।';

  @override
  String get game97Description => 'शब्द को छोड़ो, अक्षरों के रंग पर टैप करो।';

  @override
  String get game98Description => 'चमक पर जितनी जल्दी हो सके टैप करो।';

  @override
  String get game99Description => 'प्रतिस्थापन कूट में लिखे वाक्य खोलो।';

  @override
  String get game100Description => 'स्वाइप करके गेंद को भूलभुलैया से निकालो।';

  @override
  String get commonScore => 'स्कोर';

  @override
  String get commonBest => 'सर्वश्रेष्ठ';

  @override
  String get commonKeepPlaying => 'खेलते रहो';

  @override
  String get commonNoMovesLeft => 'कोई चाल नहीं बची';

  @override
  String commonFinalScore(Object score) {
    return 'अंतिम स्कोर: $score';
  }

  @override
  String get commonBoardSize => 'बोर्ड का आकार';

  @override
  String get commonDifficulty => 'कठिनाई';

  @override
  String get commonEasy => 'आसान';

  @override
  String get commonMedium => 'मध्यम';

  @override
  String get commonHard => 'कठिन';

  @override
  String get commonTime => 'समय';

  @override
  String get commonMoves => 'चालें';

  @override
  String get commonLevel => 'स्तर';

  @override
  String get commonPause => 'रोकें';

  @override
  String get commonPlay => 'खेलें';

  @override
  String get commonStart => 'शुरू करें';

  @override
  String get commonGameOver => 'खेल ख़त्म';

  @override
  String get commonYouWin => 'आप जीत गए!';

  @override
  String get commonDrawBoardFull => 'बराबरी — बोर्ड भर गया';

  @override
  String commonCellAt(Object row, Object col) {
    return 'पंक्ति $row, कॉलम $col';
  }

  @override
  String commonCellState(Object cell, Object state) {
    return '$cell, $state';
  }

  @override
  String get commonEmpty => 'खाली';

  @override
  String commonSolvedInTime(Object time) {
    return '$time में हल किया';
  }

  @override
  String commonSolvedInMoves(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count चालों में हल किया',
      one: '$count चाल में हल किया',
    );
    return '$_temp0';
  }

  @override
  String get commonShowHint => 'संकेत दिखाएँ';

  @override
  String get commonRetryPuzzle => 'यही पहेली फिर से';

  @override
  String get commonErase => 'मिटाएँ';

  @override
  String get commonDelete => 'हटाएँ';

  @override
  String get commonYou => 'आप';

  @override
  String get commonAi => 'AI';

  @override
  String get commonAiDifficulty => 'AI की कठिनाई';

  @override
  String get commonAiThinking => 'AI सोच रहा है…';

  @override
  String get commonTapNewGame => 'फिर खेलने के लिए \'नया गेम\' दबाएँ।';

  @override
  String get commonMistakes => 'गलतियाँ';

  @override
  String get commonSolved => 'हल किए';

  @override
  String get commonStreak => 'लगातार जीत';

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
    return '$size×$size — आसान';
  }

  @override
  String commonGridSizeHarder(Object size) {
    return '$size×$size — कठिन';
  }

  @override
  String get g01Objective => 'टाइलें जोड़कर 2048 वाली टाइल बनाओ।';

  @override
  String get g01Rule1 =>
      'सभी टाइलें एक दिशा में खिसकाने के लिए स्वाइप करो (या ऐरो कुंजियाँ दबाओ)।';

  @override
  String get g01Rule2 =>
      'एक जैसे अंक वाली दो टाइलें मिलकर दोगुने मान की एक टाइल बनती हैं।';

  @override
  String get g01Rule3 => 'बोर्ड बदलने वाली हर चाल के बाद एक नया 2 या 4 आता है।';

  @override
  String get g01Rule4 =>
      'बोर्ड भर जाने और कोई जोड़ न बचने पर खेल ख़त्म होता है।';

  @override
  String get g01Tip1 =>
      'सबसे बड़ी टाइल को कोने में रखो और उसकी ओर एक पंक्ति बनाओ।';

  @override
  String get g01Tip2 =>
      'उस दिशा में स्वाइप मत करो जिससे सबसे बड़ी टाइल हट जाए।';

  @override
  String g01Reached(Object tile) {
    return 'आप $tile तक पहुँच गए!';
  }

  @override
  String get g01KeepGoing => 'ज़्यादा स्कोर के लिए खेलते रहो।';

  @override
  String g01Board(Object size, Object target) {
    return '$size×$size, $target तक';
  }

  @override
  String g01BoardHarder(Object size, Object target) {
    return '$size×$size, $target तक — कठिन';
  }

  @override
  String g01BoardRoomier(Object size, Object target) {
    return '$size×$size, $target तक — ज़्यादा जगह';
  }

  @override
  String get g01Footer => 'टाइलें खिसकाने के लिए स्वाइप करो।';

  @override
  String get g02Objective =>
      'हर खाली खाना भरो ताकि हर पंक्ति, कॉलम और 3×3 बॉक्स में 1 से 9 तक के अंक ठीक एक बार आएँ।';

  @override
  String get g02Rule1 =>
      'खाना चुनने के लिए उस पर टैप करो, फिर अंक भरने के लिए अंक पर टैप करो।';

  @override
  String get g02Rule2 =>
      'खाना खाली करने के लिए वही अंक फिर दबाओ — या मिटाएँ बटन।';

  @override
  String get g02Rule3 =>
      'शुरुआती संकेत मोटे अक्षरों में हैं और बदले नहीं जा सकते।';

  @override
  String get g02Rule4 =>
      'दोहराए गए अंक हाइलाइट होते हैं ताकि गलती आसानी से दिखे।';

  @override
  String get g02Tip1 =>
      'ऐसी पंक्तियाँ, कॉलम या बॉक्स ढूँढो जिनमें पहले से आठ अंक हों।';

  @override
  String get g02Tip2 => 'अटक जाओ तो संकेत लो — यह एक खाना सही भर देता है।';

  @override
  String get g02RevealCell => 'एक खाना दिखाएँ';

  @override
  String g02CellsLeft(Object count) {
    return '$count बाकी';
  }

  @override
  String g02HintsUsed(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count संकेत इस्तेमाल हुए — रिकॉर्ड के लिए बिना संकेत हल करो।',
      one: '$count संकेत इस्तेमाल हुआ — रिकॉर्ड के लिए बिना संकेत हल करो।',
    );
    return '$_temp0';
  }

  @override
  String get g03Objective => 'हर वह खाना खोलो जिसमें माइन नहीं है।';

  @override
  String get g03Rule1 =>
      'खाना खोलने के लिए उस पर टैप करो। पहला टैप हमेशा सुरक्षित होता है।';

  @override
  String get g03Rule2 => 'अंक बताता है कि उस खाने को कितनी माइनें छूती हैं।';

  @override
  String get g03Rule3 =>
      'संदिग्ध माइन पर झंडा लगाने के लिए खाने को देर तक दबाओ।';

  @override
  String get g03Rule4 =>
      'जिस खुले अंक की सभी माइनों पर झंडा हो, उस पर टैप करो, बाकी खुल जाएगा।';

  @override
  String get g03Rule5 => 'माइन खुली तो राउंड ख़त्म।';

  @override
  String get g03Tip1 =>
      'बीच से शुरू करो — पहला टैप हमेशा पूरा इलाका खोल देता है।';

  @override
  String get g03Tip2 =>
      'अगर \"1\" ठीक एक छिपे खाने को छूता है, तो उसमें माइन है।';

  @override
  String g03ClearedIn(Object time) {
    return '$time में साफ़ किया';
  }

  @override
  String get g03HitMine => 'आपने माइन छू ली';

  @override
  String get g03MinesShown => 'बाकी माइनें लाल रंग में दिख रही हैं।';

  @override
  String get g03Mines => 'माइनें';

  @override
  String get g03Reveal => 'खोलें';

  @override
  String get g03Flag => 'झंडा';

  @override
  String get g03Flagged => 'झंडा लगा';

  @override
  String get g03Hidden => 'छिपा हुआ';

  @override
  String get g03Mine => 'माइन';

  @override
  String get g04Objective => 'बिना टकराए जितना हो सके उतना खाओ।';

  @override
  String get g04Rule1 =>
      'साँप को मोड़ने के लिए स्वाइप करो या ऐरो कुंजियाँ दबाओ।';

  @override
  String get g04Rule2 => 'हर खाना 10 अंक देता है और साँप को लंबा करता है।';

  @override
  String get g04Rule3 => 'साँप जितना बढ़ता है, उतना तेज़ होता है।';

  @override
  String get g04Rule4 => 'दीवार या अपने ही शरीर से टकराने पर खेल ख़त्म।';

  @override
  String get g04Tip1 =>
      'अपनी पूँछ के पीछे चलना सुरक्षित है — वह रास्ते से हट जाती है।';

  @override
  String get g04Tip2 => 'शुरू में किनारों पर रहो और बीच खाली छोड़ो।';

  @override
  String get g04Perfect => 'परफ़ेक्ट रन — आपने पूरा बोर्ड भर दिया!';

  @override
  String g04LengthScore(Object length, Object score) {
    return 'लंबाई $length · स्कोर $score';
  }

  @override
  String get g04Length => 'लंबाई';

  @override
  String get g04FooterRunning => 'मोड़ने के लिए स्वाइप करो।';

  @override
  String get g04FooterIdle => 'शुरू करने के लिए स्वाइप करो या खेलें दबाओ।';

  @override
  String get g05Objective =>
      'ढेर ऊपर तक पहुँचे उससे पहले जितनी हो सके उतनी लाइनें साफ़ करो।';

  @override
  String get g05Rule1 =>
      'टुकड़ा खिसकाने के लिए बाएँ या दाएँ स्वाइप करो; घुमाने के लिए टैप करो।';

  @override
  String get g05Rule2 => 'टुकड़ा तुरंत गिराने के लिए नीचे स्वाइप करो।';

  @override
  String get g05Rule3 => 'पूरी पंक्ति भरो, वह साफ़ होगी और अंक मिलेंगे।';

  @override
  String get g05Rule4 =>
      'एक साथ कई पंक्तियाँ साफ़ करने पर कहीं ज़्यादा अंक मिलते हैं।';

  @override
  String get g05Rule5 =>
      'हर दस लाइनों पर स्तर बढ़ता है और टुकड़े तेज़ी से गिरते हैं।';

  @override
  String get g05Tip1 => 'हल्की रूपरेखा बताती है कि टुकड़ा कहाँ गिरेगा।';

  @override
  String get g05Tip2 => 'जो टुकड़ा अभी फ़िट न हो, उसे रोककर बाद में वापस लाओ।';

  @override
  String get g05Tip3 =>
      'एक कॉलम खाली रखो ताकि लंबा टुकड़ा एक साथ चार लाइनें साफ़ करे।';

  @override
  String get g05Lines => 'लाइनें';

  @override
  String get g05ToppedOut => 'ढेर ऊपर तक पहुँच गया';

  @override
  String g05LinesLevel(Object lines, Object level) {
    return 'लाइनें: $lines · स्तर: $level';
  }

  @override
  String get g05FieldRunning =>
      'खेल का मैदान। घुमाने के लिए टैप करो; खिसकाने या गिराने के लिए स्वाइप करो।';

  @override
  String get g05FieldIdle => 'खेल का मैदान। शुरू करने के लिए टैप करो।';

  @override
  String get g05Hold => 'रोकें';

  @override
  String get g05Next => 'अगला';

  @override
  String g05SlotEmpty(Object slot) {
    return '$slot: खाली';
  }

  @override
  String g05SlotPiece(Object slot, Object piece) {
    return '$slot: $piece टुकड़ा';
  }

  @override
  String get g05MoveLeft => 'बाएँ खिसकाएँ';

  @override
  String get g05Rotate => 'घुमाएँ';

  @override
  String get g05HardDrop => 'तुरंत गिराएँ';

  @override
  String get g05MoveRight => 'दाएँ खिसकाएँ';

  @override
  String get g06Objective =>
      'टाइलें खिसकाओ ताकि 1 से 15 क्रम में हों और खाली जगह आख़िर में।';

  @override
  String get g06Rule1 =>
      'खाली जगह वाली पंक्ति या कॉलम की किसी भी टाइल पर टैप करो।';

  @override
  String get g06Rule2 =>
      'टाइल और खाली जगह के बीच की पूरी पंक्ति या कॉलम एक साथ खिसकती है।';

  @override
  String get g06Rule3 => 'सही जगह पर पहुँची टाइलें हाइलाइट होती हैं।';

  @override
  String get g06Tip1 =>
      'पहले ऊपर की पंक्ति, फिर बायाँ कॉलम हल करो, फिर अंदर की ओर बढ़ो।';

  @override
  String get g06Tip2 => 'हर बोर्ड का हल ज़रूर होता है।';

  @override
  String get g06Placed => 'सही जगह';

  @override
  String get g06Footer => 'खिसकाने के लिए उभरी हुई टाइल पर टैप करो।';

  @override
  String g06Tile(Object value, Object row, Object col) {
    return 'टाइल $value, पंक्ति $row, कॉलम $col';
  }

  @override
  String g06TileMovable(Object value, Object row, Object col) {
    return 'टाइल $value, पंक्ति $row, कॉलम $col, खिसक सकती है';
  }

  @override
  String get g07Objective => 'AI से पहले अपनी चार गोटियों की कतार बनाओ।';

  @override
  String get g07Rule1 => 'गोटी गिराने के लिए किसी कॉलम पर टैप करो।';

  @override
  String get g07Rule2 => 'गोटियाँ नीचे से ऊपर जमती हैं।';

  @override
  String get g07Rule3 => 'चार एक कतार में जीतते हैं — आड़े, खड़े या तिरछे।';

  @override
  String get g07Rule4 => 'बिना कतार बने बोर्ड भर जाए तो बराबरी।';

  @override
  String get g07Tip1 =>
      'बीच वाला कॉलम सबसे ज़्यादा जीतने वाली कतारों में आता है।';

  @override
  String get g07Tip2 => 'ऐसी चाल देखो जिससे एक साथ दो ख़तरे बनें।';

  @override
  String get g07FourInRow => 'चार एक कतार में।';

  @override
  String get g07AiWins => 'AI जीत गया';

  @override
  String get g07TryCentre => 'अगली बार बीच वाला कॉलम आज़माओ।';

  @override
  String get g07YourTurn => 'आपकी बारी — गोटी गिराने के लिए कॉलम पर टैप करो।';

  @override
  String g07ColumnDrop(Object col) {
    return 'कॉलम $col, गिराने के लिए टैप करो';
  }

  @override
  String g07ColumnFull(Object col) {
    return 'कॉलम $col, भरा हुआ';
  }

  @override
  String get g08Objective => 'वे खाने भरो जिनसे छिपी तस्वीर बनती है।';

  @override
  String get g08Rule1 =>
      'पंक्ति या कॉलम के पास के अंक क्रम से भरे खानों के समूह बताते हैं।';

  @override
  String get g08Rule2 =>
      '\"3 1\" का मतलब: तीन भरे, कम से कम एक खाली, फिर एक भरा।';

  @override
  String get g08Rule3 =>
      'खाना भरने के लिए टैप करो; फिर से टैप करने पर खाली होगा।';

  @override
  String get g08Rule4 =>
      'जो खाने पक्के खाली हैं, उन्हें क्रॉस मोड से निशान लगाओ।';

  @override
  String get g08Rule5 => 'पंक्ति के मेल खाते ही संकेत हल्का हो जाता है।';

  @override
  String get g08Tip1 =>
      'सबसे लंबे संकेतों से शुरू करो — उनकी सबसे कम संभावित जगहें होती हैं।';

  @override
  String get g08Tip2 =>
      'हर पहेली तर्क से हल होती है; अंदाज़ा लगाने की ज़रूरत नहीं।';

  @override
  String get g08ClearMarks => 'निशान हटाएँ';

  @override
  String get g08Left => 'बाकी';

  @override
  String get g08Complete => 'तस्वीर पूरी!';

  @override
  String get g08NoMistakes => 'बिना एक भी गलती के हल किया।';

  @override
  String g08MistakesAlongTheWay(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'रास्ते में $count गलतियाँ।',
      one: 'रास्ते में $count गलती।',
    );
    return '$_temp0';
  }

  @override
  String get g08Fill => 'भरें';

  @override
  String get g08Cross => 'क्रॉस';

  @override
  String get g08Filled => 'भरा हुआ';

  @override
  String get g08Crossed => 'कटा हुआ';

  @override
  String get g09Objective => 'छह कोशिशों में पाँच अक्षरों का छिपा शब्द पहचानो।';

  @override
  String get g09Rule1 => 'पाँच अक्षरों का शब्द लिखो और भेजने के लिए एंटर दबाओ।';

  @override
  String get g09Rule2 => 'हरी टाइल: अक्षर सही है और सही जगह पर है।';

  @override
  String get g09Rule3 => 'पीली टाइल: अक्षर शब्द में है, पर कहीं और।';

  @override
  String get g09Rule4 => 'स्लेटी टाइल: अक्षर शब्द में है ही नहीं।';

  @override
  String get g09Rule5 =>
      'हर अक्षर के बारे में पता चलते ही कीबोर्ड रंगीन होता जाता है।';

  @override
  String get g09Rule6 =>
      'कठिन मोड (लौ वाला बटन, पहले अनुमान से पहले): दिखे हुए हर संकेत का इस्तेमाल ज़रूरी — हरे अक्षर अपनी जगह रहें, पीले शब्द में हों।';

  @override
  String get g09Tip1 =>
      'ऐसे शब्द से शुरू करो जिसमें ज़्यादा स्वर और आम व्यंजन हों।';

  @override
  String get g09Tip2 =>
      'दोहराया अक्षर उतनी ही बार रंगा जाता है जितनी बार उत्तर में है।';

  @override
  String get g09HardOn => 'कठिन मोड: दिखे संकेत इस्तेमाल करने होंगे';

  @override
  String get g09HardOff => 'कठिन मोड बंद';

  @override
  String get g09TooShort => 'अक्षर कम हैं';

  @override
  String get g09NotAWord => 'शब्द सूची में नहीं';

  @override
  String get g09RoundOver => 'राउंड ख़त्म हो गया';

  @override
  String get g09UseHints => 'संकेतों का इस्तेमाल करो';

  @override
  String g09MustPlace(Object position, Object letter) {
    return 'अक्षर $position $letter होना चाहिए।';
  }

  @override
  String g09MustContain(Object letter) {
    return 'शब्द में $letter होना चाहिए।';
  }

  @override
  String g09SolvedIn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count कोशिशों में हल किया',
      one: '$count कोशिश में हल किया',
    );
    return '$_temp0';
  }

  @override
  String g09StreakValue(Object count) {
    return 'लगातार जीत: $count';
  }

  @override
  String get g09NextWord => 'अगला शब्द';

  @override
  String g09WordWas(Object word) {
    return 'शब्द था $word';
  }

  @override
  String get g09StreakReset => 'आपकी लगातार जीत शून्य हो गई।';

  @override
  String get g09TryAnother => 'दूसरा आज़माओ';

  @override
  String get g09HardModeOnTooltip => 'कठिन मोड चालू है';

  @override
  String get g09HardModeTooltip => 'कठिन मोड (पहले अनुमान से पहले)';

  @override
  String get g09Tries => 'कोशिशें';

  @override
  String get g09Correct => 'सही';

  @override
  String get g09WrongPlace => 'गलत जगह';

  @override
  String get g09NotInWord => 'शब्द में नहीं';

  @override
  String get g09NotSubmitted => 'भेजा नहीं गया';

  @override
  String get g09Enter => 'एंटर';

  @override
  String get g10Objective => 'सारी बत्तियाँ बुझा दो।';

  @override
  String get g10Rule1 =>
      'बत्ती पर टैप करने से वह और उसके पास की चार बत्तियाँ बदलती हैं।';

  @override
  String get g10Rule2 => 'तिरछी पड़ोसी बत्तियाँ नहीं बदलतीं।';

  @override
  String get g10Rule3 => 'एक ही बत्ती दो बार दबाने से असर उलट जाता है।';

  @override
  String get g10Rule4 => 'हर पहेली हल हो सकती है।';

  @override
  String get g10Tip1 =>
      'ऊपर से नीचे चलो: ऊपर की पंक्ति बुझाओ, फिर उसके नीचे वाली पंक्ति का इस्तेमाल करो।';

  @override
  String get g10Tip2 =>
      'क्रम मायने नहीं रखता — सिर्फ़ कौन-सी बत्तियाँ और कितनी बार दबाईं।';

  @override
  String get g10Lit => 'जलीं';

  @override
  String g10AllOut(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count चालों में सारी बत्तियाँ बुझीं',
      one: '$count चाल में सारी बत्तियाँ बुझीं',
    );
    return '$_temp0';
  }

  @override
  String get g10Footer => 'बत्ती और उसकी पड़ोसियों को बदलने के लिए टैप करो।';

  @override
  String get g10On => 'जली';

  @override
  String get g10Off => 'बुझी';

  @override
  String get commonColorBlue => 'नीला';

  @override
  String get commonColorYellow => 'पीला';

  @override
  String get commonColorGreen => 'हरा';

  @override
  String get commonColorRed => 'लाल';

  @override
  String get commonColorPurple => 'बैंगनी';

  @override
  String get commonColorCyan => 'आसमानी';

  @override
  String get commonColorPink => 'गुलाबी';

  @override
  String get commonColorOrange => 'नारंगी';

  @override
  String get commonColorLime => 'हल्का हरा';

  @override
  String get commonColorNavy => 'गहरा नीला';

  @override
  String get commonNormal => 'सामान्य';

  @override
  String get commonUndo => 'पूर्ववत करें';

  @override
  String get commonRestart => 'फिर से शुरू करें';

  @override
  String get commonNewPuzzle => 'नई पहेली';

  @override
  String get commonNextPuzzle => 'अगली पहेली';

  @override
  String get commonNextLevel => 'अगला स्तर';

  @override
  String get commonPlayAgain => 'फिर से खेलें';

  @override
  String get commonChooseLevel => 'स्तर चुनें';

  @override
  String get commonPairs => 'जोड़े';

  @override
  String get commonFound => 'मिले';

  @override
  String get commonWins => 'जीत';

  @override
  String commonBestTime(Object time) {
    return 'सर्वश्रेष्ठ समय: $time';
  }

  @override
  String get commonOutOfMoves => 'चालें खत्म';

  @override
  String get commonDirUp => 'ऊपर';

  @override
  String get commonDirDown => 'नीचे';

  @override
  String get commonDirLeft => 'बाएँ';

  @override
  String get commonDirRight => 'दाएँ';

  @override
  String get g11Objective =>
      'दस प्रयासों में छिपा हुआ चार रंगों का कोड पता करें।';

  @override
  String get g11Rule1 =>
      'किसी खाने को चुनने के लिए उस पर टैप करें, फिर रंग रखने के लिए रंग पर टैप करें।';

  @override
  String get g11Rule2 => 'चारों खाने भरने के बाद अनुमान भेजें।';

  @override
  String get g11Rule3 =>
      'भरी हुई खूँटी का मतलब है रंग सही है और सही जगह पर है।';

  @override
  String get g11Rule4 => 'खोखली खूँटी का मतलब है रंग सही है पर जगह गलत है।';

  @override
  String get g11Rule5 =>
      'खूँटियों की जगह से यह पता नहीं चलता कि वे किस खाने की हैं।';

  @override
  String get g11Tip1 =>
      'पहले पता करें कि कौन-से रंग कोड में हैं, फिर उन्हें जगह दें।';

  @override
  String get g11Tip2 =>
      'संकेत एक ऐसा अनुमान भर देता है जो आपकी हर जानकारी से मेल खाता है।';

  @override
  String g11LevelOption(Object level, Object colors) {
    return '$level · $colors रंग';
  }

  @override
  String get g11SuggestGuess => 'अनुमान सुझाएँ';

  @override
  String get g11Tries => 'प्रयास';

  @override
  String g11Cracked(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count प्रयासों में कोड खुल गया',
      one: '$count प्रयास में कोड खुल गया',
    );
    return '$_temp0';
  }

  @override
  String get g11OutOfGuesses => 'प्रयास खत्म';

  @override
  String g11CodeWas(Object code) {
    return 'कोड था: $code।';
  }

  @override
  String get g11EmptySlot => 'खाली खाना';

  @override
  String get g11FilledSlot => 'भरा हुआ खाना';

  @override
  String g11Feedback(Object exact, Object misplaced) {
    return '$exact सही जगह, $misplaced गलत जगह';
  }

  @override
  String get g11Submit => 'अनुमान भेजें';

  @override
  String get g12Objective =>
      'चालें खत्म होने से पहले पूरे बोर्ड को एक ही रंग से भर दें।';

  @override
  String get g12Rule1 => 'आपका इलाका ऊपर बाएँ कोने से शुरू होता है।';

  @override
  String get g12Rule2 => 'अपने पूरे इलाके को रंगने के लिए एक रंग चुनें।';

  @override
  String get g12Rule3 =>
      'उस रंग के सटे हुए सभी खाने आपके इलाके में जुड़ जाते हैं।';

  @override
  String get g12Rule4 =>
      'खाने सिर्फ ऊपर, नीचे, बाएँ और दाएँ जुड़ते हैं, तिरछे कभी नहीं।';

  @override
  String get g12Tip1 => 'हर रंग के नीचे दिखता है कि उससे कितने खाने मिलेंगे।';

  @override
  String get g12Tip2 =>
      'अभी का सबसे बड़ा फ़ायदा हमेशा आगे के लिए सबसे अच्छी चाल नहीं होता।';

  @override
  String get g12PlayBestMove => 'सबसे अच्छी चाल चलें';

  @override
  String get g12Claimed => 'कब्ज़ा';

  @override
  String g12Flooded(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count चालों में भर दिया',
      one: '$count चाल में भर दिया',
    );
    return '$_temp0';
  }

  @override
  String g12ToSpare(Object count) {
    return '$count बचीं।';
  }

  @override
  String g12ClaimedPercent(Object percent) {
    return '$percent% पर कब्ज़ा।';
  }

  @override
  String get g12CurrentColour => 'मौजूदा रंग';

  @override
  String g12Gains(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count खाने मिलेंगे',
      one: '$count खाना मिलेगा',
    );
    return '$_temp0';
  }

  @override
  String get g13Objective =>
      'हर जोड़ी के मिलते-जुलते बिंदुओं को जोड़ें और हर खाना भरें।';

  @override
  String get g13Rule1 =>
      'पाइप बनाने के लिए एक बिंदु से उसके जोड़ीदार तक खींचें।';

  @override
  String get g13Rule2 =>
      'पाइप एक-दूसरे को काट नहीं सकते; दूसरे पाइप के ऊपर खींचने से वह छोटा हो जाता है।';

  @override
  String get g13Rule3 => 'पाइप का कुछ हिस्सा हटाने के लिए उस पर वापस खींचें।';

  @override
  String get g13Rule4 => 'पहेली तभी हल होती है जब हर खाना भर जाए।';

  @override
  String get g13Tip1 =>
      'कोनों और किनारों के बिंदुओं से शुरू करें; उनके रास्ते कम होते हैं।';

  @override
  String get g13Tip2 =>
      'अगर किसी खाने तक सिर्फ एक रंग पहुँच सकता है, तो उसे वहीं से जाना होगा।';

  @override
  String get g13ClearAll => 'सभी पाइप मिटाएँ';

  @override
  String get g13Filled => 'भरे';

  @override
  String get g13Won => 'सभी पाइप जुड़ गए';

  @override
  String g13WonDetail(Object count) {
    return 'बोर्ड $count रंगों से भर गया।';
  }

  @override
  String get g13Hint => 'किसी बिंदु से उसके जोड़ीदार तक खींचें।';

  @override
  String get g14Objective => 'हर बक्से को निशान वाले लक्ष्य खाने पर धकेलें।';

  @override
  String get g14Rule1 => 'चलने के लिए स्वाइप करें या तीर वाली कुंजियाँ दबाएँ।';

  @override
  String get g14Rule2 => 'बक्से की ओर चलने से वह एक खाना खिसक जाता है।';

  @override
  String get g14Rule3 =>
      'आप सिर्फ धकेल सकते हैं, खींच नहीं सकते, और एक बार में एक ही बक्सा।';

  @override
  String get g14Rule4 =>
      'जिस बक्से के दो सटे हुए किनारों पर दीवार हो, वह फिर कभी नहीं हिलता।';

  @override
  String get g14Tip1 =>
      'कोने में धकेला गया बक्सा फँस जाता है; खेल आपको चेतावनी देगा।';

  @override
  String get g14Tip2 =>
      'बेझिझक पूर्ववत करें; पहले से सोचना अंदाज़ा लगाने से बेहतर है।';

  @override
  String g14Complete(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count चालों में स्तर पूरा',
      one: '$count चाल में स्तर पूरा',
    );
    return '$_temp0';
  }

  @override
  String g14Pushes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count धक्के।',
      one: '$count धक्का।',
    );
    return '$_temp0';
  }

  @override
  String get g14Stuck => 'एक बक्सा कोने में फँस गया';

  @override
  String get g14StuckDetail => 'पूर्ववत करें, या स्तर फिर से शुरू करें।';

  @override
  String get g14Boxes => 'बक्से';

  @override
  String get g14Done => 'पूरे';

  @override
  String get g14Wall => 'दीवार';

  @override
  String get g14You => 'आप';

  @override
  String get g14YouOnGoal => 'आप, लक्ष्य पर';

  @override
  String get g14Box => 'बक्सा';

  @override
  String get g14BoxOnGoal => 'बक्सा, लक्ष्य पर';

  @override
  String get g14Goal => 'लक्ष्य';

  @override
  String get g14Floor => 'फ़र्श';

  @override
  String get g14LevelFirstSteps => 'पहले कदम';

  @override
  String get g14LevelTwoBoxes => 'दो बक्से';

  @override
  String get g14LevelCornerStore => 'नुक्कड़ की दुकान';

  @override
  String get g14LevelSideBySide => 'साथ-साथ';

  @override
  String get g14LevelCorridor => 'गलियारा';

  @override
  String get g14LevelCrossing => 'चौराहा';

  @override
  String get g14LevelThreeInARow => 'तीन एक कतार में';

  @override
  String get g14LevelAroundTheBlock => 'मोहल्ले का चक्कर';

  @override
  String get g14LevelPantry => 'भंडार घर';

  @override
  String get g14LevelZigZag => 'टेढ़ा-मेढ़ा';

  @override
  String get g14LevelFourCorners => 'चार कोने';

  @override
  String get g14LevelWarehouse => 'गोदाम';

  @override
  String get g15Objective => 'पाइपों को घुमाएँ ताकि हर टाइल स्रोत से जुड़ जाए।';

  @override
  String get g15Rule1 => 'टाइल पर टैप करके उसे घड़ी की दिशा में चौथाई घुमाएँ।';

  @override
  String get g15Rule2 => 'पानी ऊपर बाएँ कोने से बहता है।';

  @override
  String get g15Rule3 => 'भरे हुए पाइप चमकते हैं; सूखे फीके रहते हैं।';

  @override
  String get g15Rule4 =>
      'पहेली तब हल होती है जब हर टाइल में पानी हो और कोई पाइप खुला न रहे।';

  @override
  String get g15Tip1 =>
      'स्रोत से बाहर की ओर बढ़ें; जिस टाइल में पानी आ गया वह तय हो गई।';

  @override
  String get g15Tip2 => 'कोने और किनारे की टाइलों के सही रुख कम होते हैं।';

  @override
  String get g15FixTile => 'एक टाइल ठीक करें';

  @override
  String get g15Turns => 'घुमाव';

  @override
  String get g15Fed => 'पानी पहुँचा';

  @override
  String g15Won(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count घुमावों में नेटवर्क पूरा',
      one: '$count घुमाव में नेटवर्क पूरा',
    );
    return '$_temp0';
  }

  @override
  String get g15Hint => 'टाइल घुमाने के लिए उस पर टैप करें।';

  @override
  String g15Tile(Object sides, Object state) {
    return '$sides की ओर खुली, $state';
  }

  @override
  String g15SourceTile(Object sides, Object state) {
    return 'स्रोत, $sides की ओर खुली, $state';
  }

  @override
  String get g15Flowing => 'पानी बह रहा है';

  @override
  String get g15Dry => 'सूखी';

  @override
  String get g16Objective =>
      'रंगों का क्रम दोहराएँ। हर दौर में यह एक बढ़ जाता है।';

  @override
  String get g16Rule1 => 'देखें कि बटन किस क्रम में जलते हैं।';

  @override
  String get g16Rule2 => 'उन्हें उसी क्रम में टैप करें।';

  @override
  String get g16Rule3 => 'एक गलत बटन और खेल खत्म।';

  @override
  String get g16Rule4 => 'हर पाँच दौर में क्रम तेज़ हो जाता है।';

  @override
  String get g16Tip1 =>
      'रंगों को ज़ोर से बोलें; आवाज़ याद रखना देखने से आसान है।';

  @override
  String get g16Tip2 =>
      'लंबे क्रम को सूची की तरह रटने के बजाय जोड़ियों में बाँटें।';

  @override
  String get g16PressStart => 'खेलने के लिए शुरू करें दबाएँ';

  @override
  String get g16Watch => 'क्रम देखें…';

  @override
  String g16YourTurn(Object count) {
    return 'आपकी बारी — $count बाकी';
  }

  @override
  String g16Reached(Object level) {
    return 'आप स्तर $level तक पहुँचे';
  }

  @override
  String g16Lit(Object color) {
    return '$color, जल रहा है';
  }

  @override
  String get g17Objective => 'कम से कम चालों में सभी जोड़े ढूँढें।';

  @override
  String get g17Rule1 => 'कार्ड पलटने के लिए उस पर टैप करें।';

  @override
  String get g17Rule2 => 'दो कार्ड पलटें: अगर वे मिलते हैं तो खुले रहते हैं।';

  @override
  String get g17Rule3 => 'अगर नहीं मिलते, तो दोनों फिर पलट जाते हैं।';

  @override
  String get g17Rule4 => 'दो कार्ड पलटना एक चाल है।';

  @override
  String get g17Tip1 =>
      'एक बार में एक कोने पर ध्यान दें; जगह याद रखना चिह्न से आसान है।';

  @override
  String get g17Tip2 => 'नया कार्ड पलटें तो बोलें कि वह क्या है और कहाँ है।';

  @override
  String g17Won(num count, Object time) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count चालों में सभी जोड़े · $time',
      one: '$count चाल में सभी जोड़े · $time',
    );
    return '$_temp0';
  }

  @override
  String get g17NewDeal => 'नया बँटवारा';

  @override
  String get g17Hint => 'जोड़ा ढूँढने के लिए दो कार्ड टैप करें।';

  @override
  String get g17Matched => 'जोड़ा मिला';

  @override
  String get g17FaceUp => 'खुला';

  @override
  String get g17FaceDown => 'बंद';

  @override
  String g17Card(Object number, Object state) {
    return 'कार्ड $number, $state';
  }

  @override
  String g17CardSymbol(Object number, Object state, Object symbol) {
    return 'कार्ड $number, $state, चिह्न $symbol';
  }

  @override
  String get g18Objective =>
      'कंप्यूटर से पहले दुश्मन के पाँचों जहाज़ डुबो दें।';

  @override
  String get g18Rule1 =>
      'फ़ायर करने के लिए दुश्मन के ग्रिड के किसी खाने पर टैप करें।';

  @override
  String get g18Rule2 => 'लाल खाना निशाना लगना है, हल्का बिंदु चूक है।';

  @override
  String get g18Rule3 => 'जहाज़ 5, 4, 3, 3 और 2 खाने लंबे हैं।';

  @override
  String get g18Rule4 =>
      'आपके हर शॉट के बाद कंप्यूटर जवाबी फ़ायर करता है। मेन्यू से उसका निशाना चुनें: आसान बेतरतीब चलाता है, सामान्य निशाने के आसपास ढूँढता है, कठिन वहाँ निशाना लगाता है जहाँ आपके जहाज़ अब भी हो सकते हैं।';

  @override
  String get g18Tip1 =>
      'तिरछी जाली के ढंग से खोजें; उससे कोई जहाज़ नहीं छिप सकता।';

  @override
  String get g18Tip2 =>
      'निशाना लगने के बाद बाकी जहाज़ के लिए उसकी पंक्ति और कॉलम में खोजें।';

  @override
  String get g18FirstShot => 'अपना पहला शॉट लगाएँ।';

  @override
  String get g18YouSank => 'आपने दुश्मन का एक जहाज़ डुबो दिया!';

  @override
  String get g18Hit => 'सीधा निशाना!';

  @override
  String get g18Miss => 'निशाना चूक गया।';

  @override
  String g18TheySank(Object event) {
    return '$event उन्होंने आपका एक जहाज़ डुबो दिया।';
  }

  @override
  String get g18Opponent => 'प्रतिद्वंद्वी';

  @override
  String get g18AiEasy => 'आसान — बेतरतीब फ़ायर';

  @override
  String get g18AiNormal => 'सामान्य — निशाने के बाद खोजता है';

  @override
  String get g18AiHard => 'कठिन — जहाँ जहाज़ आ सकें वहाँ निशाना';

  @override
  String get g18Shots => 'शॉट';

  @override
  String get g18Enemy => 'दुश्मन';

  @override
  String get g18Yours => 'आपके';

  @override
  String g18Won(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count शॉट में दुश्मन का बेड़ा तबाह',
      one: '$count शॉट में दुश्मन का बेड़ा तबाह',
    );
    return '$_temp0';
  }

  @override
  String get g18Lost => 'आपका बेड़ा डूब गया';

  @override
  String get g18NewBattle => 'नई लड़ाई';

  @override
  String get g18EnemyWaters => 'दुश्मन का समुद्र';

  @override
  String get g18TapToFire => 'फ़ायर के लिए टैप करें';

  @override
  String get g18YourFleet => 'आपका बेड़ा';

  @override
  String get g18IncomingFire => 'आती हुई गोलाबारी';

  @override
  String get g18HitCell => 'निशाना लगा';

  @override
  String g18HitSunk(Object ship) {
    return 'निशाना लगा, $ship डूब गया';
  }

  @override
  String get g18MissCell => 'चूक';

  @override
  String get g18Unknown => 'अज्ञात';

  @override
  String get g18Carrier => 'विमानवाहक पोत';

  @override
  String get g18Battleship => 'युद्धपोत';

  @override
  String get g18Cruiser => 'क्रूज़र';

  @override
  String get g18Submarine => 'पनडुब्बी';

  @override
  String get g18Destroyer => 'विध्वंसक';

  @override
  String get g19Objective => 'छिपे हुए शब्द को एक-एक अक्षर करके बूझें।';

  @override
  String get g19Rule1 => 'अनुमान लगाने के लिए किसी अक्षर पर टैप करें।';

  @override
  String get g19Rule2 => 'सही अक्षर हर उस जगह दिख जाते हैं जहाँ वे हैं।';

  @override
  String get g19Rule3 => 'हर गलत अक्षर आकृति का एक और हिस्सा बना देता है।';

  @override
  String get g19Rule4 => 'छह गलत अनुमान और दौर हार जाते हैं।';

  @override
  String get g19Tip1 => 'स्वरों से शुरू करें; हर शब्द में कम से कम एक होता है।';

  @override
  String get g19Tip2 => 'श्रेणी सच्चा संकेत है; इससे विकल्प कम करें।';

  @override
  String get g19WordLength => 'शब्द की लंबाई';

  @override
  String get g19AnyLength => 'कोई भी लंबाई';

  @override
  String get g19Easy => 'आसान — 8 या ज़्यादा अक्षर';

  @override
  String get g19Medium => 'मध्यम — 7 अक्षर';

  @override
  String get g19Hard => 'कठिन — 6 या कम अक्षर';

  @override
  String get g19Lives => 'जानें';

  @override
  String g19YouGot(Object word) {
    return 'आपने \"$word\" बूझ लिया';
  }

  @override
  String g19WordWas(Object word) {
    return 'शब्द था \"$word\"';
  }

  @override
  String get g19NextWord => 'अगला शब्द';

  @override
  String g19WordLabel(Object letters) {
    return 'शब्द: $letters';
  }

  @override
  String get g19Blank => 'खाली';

  @override
  String get g19NotTried => 'अभी नहीं आज़माया';

  @override
  String get g19Correct => 'सही';

  @override
  String get g19Wrong => 'गलत';

  @override
  String g19WrongGuesses(Object count, Object max) {
    return '$max में से $count गलत अनुमान';
  }

  @override
  String get g19TopicAnimals => 'जानवर';

  @override
  String get g19TopicFood => 'खाना-पीना';

  @override
  String get g19TopicPlaces => 'जगहें';

  @override
  String get g19TopicScience => 'विज्ञान';

  @override
  String get g19TopicSport => 'खेल-कूद';

  @override
  String get g19TopicArt => 'संगीत और कला';

  @override
  String get g19TopicEveryday => 'रोज़मर्रा';

  @override
  String get g20Objective => 'अक्षरों के ग्रिड में छिपे सभी शब्द ढूँढें।';

  @override
  String get g20Rule1 =>
      'शब्द किसी भी दिशा में हो सकते हैं, उल्टे और तिरछे भी — सिवाय आसान स्तर के, जहाँ वे सिर्फ बाएँ से दाएँ या ऊपर से नीचे चलते हैं।';

  @override
  String get g20Rule2 =>
      'मेन्यू से आसान (10×10), सामान्य (12×12) या कठिन (14×14) चुनें।';

  @override
  String get g20Rule3 => 'शब्द चुनने के लिए पहले अक्षर से आखिरी तक खींचें।';

  @override
  String get g20Rule4 => 'मिले हुए शब्द चमक उठते हैं और सूची में कट जाते हैं।';

  @override
  String get g20Rule5 => 'सभी शब्द मिलने पर पहेली पूरी होती है।';

  @override
  String get g20Tip1 =>
      'पहले कम आने वाले अक्षर खोजें; वे जल्दी दायरा छोटा करते हैं।';

  @override
  String get g20Tip2 => 'तिरछी पंक्तियाँ देखें; वे सबसे आसानी से छूट जाती हैं।';

  @override
  String g20LevelOption(Object level, Object size, Object count) {
    return '$level — $size×$size, $count शब्द';
  }

  @override
  String g20LevelOptionForwards(Object level, Object size, Object count) {
    return '$level — $size×$size, $count शब्द, सिर्फ आगे की ओर';
  }

  @override
  String g20Won(Object time) {
    return 'सभी शब्द $time में मिले';
  }

  @override
  String g20LetterFound(Object letter) {
    return '$letter, मिला';
  }

  @override
  String get commonConflict => 'टकराव';

  @override
  String commonDigit(Object digit) {
    return 'अंक $digit';
  }

  @override
  String get commonNewBoard => 'नया बोर्ड';

  @override
  String get commonNeeded => 'ज़रूरी';

  @override
  String get commonFilled => 'भरे';

  @override
  String get commonUndecided => 'तय नहीं';

  @override
  String get commonCrossed => 'काटा गया';

  @override
  String get commonTarget => 'लक्ष्य';

  @override
  String get g22Objective =>
      'टाइलों को तब तक खिसकाएँ जब तक वे 1 से 8 तक न हो जाएँ और खाली जगह आखिर में।';

  @override
  String get g22Rule1 => 'खाली जगह के बगल वाली टाइल पर टैप करके उसे खिसकाएँ।';

  @override
  String get g22Rule2 =>
      'उसी पंक्ति या कॉलम में आगे की टाइलें एक साथ खिसकती हैं।';

  @override
  String get g22Rule3 => 'हर बँटवारा हल होने की गारंटी है।';

  @override
  String get g22Tip1 =>
      'पहले ऊपर की पंक्ति, फिर बायाँ कॉलम पूरा करें — बाकी 2×2 की पहेली रह जाती है।';

  @override
  String get g22Tip2 =>
      'लक्ष्य बताता है कि शुरुआती बोर्ड से कम से कम कितनी चालें संभव हैं।';

  @override
  String get g22Perfect => 'बढ़िया — सबसे कम चालों में हल किया';

  @override
  String g22Solved(num count, Object best) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count चालों में हल (सबसे कम संभव $best)',
      one: '$count चाल में हल (सबसे कम संभव $best)',
    );
    return '$_temp0';
  }

  @override
  String get g22Hint => 'खाली जगह के बगल की टाइल पर टैप करें।';

  @override
  String get g22Gap => 'खाली जगह';

  @override
  String g22Tile(Object value, Object row, Object col) {
    return 'टाइल $value, पंक्ति $row, कॉलम $col';
  }

  @override
  String get g22InPlace => 'सही जगह पर';

  @override
  String get g22CanMove => 'खिसक सकती है';

  @override
  String get g23Objective =>
      'हर सफ़ेद खाने में 1–9 भरें ताकि हर कतार का जोड़ उसके संकेत के बराबर हो।';

  @override
  String get g23Rule1 =>
      'विकर्ण के ऊपर का संकेत उसके दाईं ओर की कतार का जोड़ है।';

  @override
  String get g23Rule2 =>
      'विकर्ण के नीचे का संकेत उसके नीचे की कतार का जोड़ है।';

  @override
  String get g23Rule3 => 'एक कतार में कोई अंक दोहराया नहीं जा सकता।';

  @override
  String get g23Rule4 =>
      'किसी खाने पर टैप करें, फिर अंक रखने के लिए अंक पर टैप करें।';

  @override
  String get g23Tip1 =>
      'छोटी कतारों और चरम जोड़ों से शुरू करें: दो खानों में 3 सिर्फ 1 और 2 हो सकता है।';

  @override
  String get g23Tip2 =>
      'दो कतारों में साझा खाने पर दोहरी शर्त होती है — वहीं से शुरू करें।';

  @override
  String get g23Reveal => 'उत्तर दिखाएँ';

  @override
  String get g23Boards => 'बोर्ड';

  @override
  String get g23Won => 'हर कतार का जोड़ सही है';

  @override
  String get g23Block => 'बंद खाना';

  @override
  String g23Clue(Object parts) {
    return 'संकेत: $parts';
  }

  @override
  String g23ClueDown(Object sum) {
    return 'नीचे $sum';
  }

  @override
  String g23ClueAcross(Object sum) {
    return 'दाईं ओर $sum';
  }

  @override
  String get g24Objective =>
      'खानों को रंगें ताकि किसी पंक्ति या कॉलम में कोई संख्या न दोहराए।';

  @override
  String get g24Rule1 =>
      'एक बार टैप से खाना रंगें, दोबारा से घेरें, फिर से साफ़ करें।';

  @override
  String get g24Rule2 => 'दो रंगे हुए खाने कभी एक किनारा साझा नहीं कर सकते।';

  @override
  String get g24Rule3 =>
      'सभी बिना रंगे खाने एक जुड़े हुए हिस्से में रहने चाहिए।';

  @override
  String get g24Rule4 => 'सिर्फ दोहराई गई संख्या को रंगना ठीक है।';

  @override
  String get g24Tip1 =>
      'एक कतार में तीन एक जैसी संख्याएँ हों तो बीच वाली रहती है।';

  @override
  String get g24Tip2 =>
      'घेरा अपने लिए नोट है — उन खानों पर लगाएँ जिनका रहना तय है।';

  @override
  String get g24Repeats =>
      'किसी पंक्ति या कॉलम में अब भी कोई संख्या दोहराई जा रही है।';

  @override
  String get g24Touching => 'दो रंगे खाने एक-दूसरे को छू रहे हैं।';

  @override
  String get g24NotRepeat => 'एक रंगा गया खाना दोहराया हुआ नहीं था।';

  @override
  String get g24Split => 'बिना रंगे खाने अलग-अलग हिस्सों में बँट गए हैं।';

  @override
  String get g24ShadeOne => 'एक खाना रंगें';

  @override
  String get g24Shaded => 'रंगे';

  @override
  String get g24Won => 'हर पंक्ति और कॉलम साफ़ है';

  @override
  String get g24Hint => 'खाना रंगने के लिए उस पर टैप करें।';

  @override
  String get g24ShadedState => 'रंगा हुआ';

  @override
  String get g24CircledState => 'घेरा हुआ';

  @override
  String get g25Objective =>
      'ग्रिड को ऐसे रंगें कि हर संख्या उतने ही आकार के द्वीप पर हो और बाकी एक जुड़ा हुआ समुद्र हो।';

  @override
  String get g25Rule1 =>
      'खाने पर टैप करके बदलें: खाली → समुद्र → द्वीप → खाली।';

  @override
  String get g25Rule2 =>
      'हर द्वीप में ठीक एक संख्या होती है, जो उसके आकार के बराबर है।';

  @override
  String get g25Rule3 => 'द्वीप कभी किनारे से किनारा नहीं छूते।';

  @override
  String get g25Rule4 =>
      'समुद्र एक ही टुकड़ा है और उसमें कोई 2×2 खंड नहीं होता।';

  @override
  String get g25Tip1 =>
      'दो संख्याओं के बीच का खाना समुद्र ही होगा — वह दोनों का नहीं हो सकता।';

  @override
  String get g25Tip2 => '1 से शुरू करें: 1 का हर पड़ोसी समुद्र है।';

  @override
  String get g25Pool => 'एक 2×2 खंड पूरा समुद्र है।';

  @override
  String get g25SeaSplit => 'समुद्र अलग-अलग हिस्सों में बँट गया है।';

  @override
  String get g25BadIsland => 'एक द्वीप का आकार गलत है।';

  @override
  String g25Undecided(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count खाने अभी तय नहीं।',
      one: '$count खाना अभी तय नहीं।',
    );
    return '$_temp0';
  }

  @override
  String get g25PaintOne => 'एक खाना रंगें';

  @override
  String get g25Sea => 'समुद्र';

  @override
  String get g25Left => 'बाकी';

  @override
  String get g25Won => 'हर द्वीप सही आकार का है';

  @override
  String g25IslandOf(Object size) {
    return '$size का द्वीप';
  }

  @override
  String get g25SeaState => 'समुद्र';

  @override
  String get g25IslandState => 'द्वीप';

  @override
  String get g26Objective => 'बिंदुओं के साथ-साथ एक ही बंद घेरा बनाएँ।';

  @override
  String get g26Rule1 =>
      'दो बिंदुओं के बीच टैप करके बदलें: कुछ नहीं → रेखा → क्रॉस → कुछ नहीं।';

  @override
  String get g26Rule2 =>
      'संख्या बताती है कि उस खाने की चार भुजाओं में से कितनी घेरे में हैं।';

  @override
  String get g26Rule3 => 'घेरा न कभी शाखाओं में बँटता है, न खुद को काटता है।';

  @override
  String get g26Rule4 => 'सारी रेखाएँ एक ही घेरा बनाएँ, कई नहीं।';

  @override
  String get g26Tip1 =>
      '0 का मतलब कोई भुजा इस्तेमाल नहीं होती — चारों पर तुरंत क्रॉस लगाएँ।';

  @override
  String get g26Tip2 =>
      'क्रॉस रेखाओं जितने ही काम के हैं: एक किनारा हटाने से बाकी विकल्प घटते हैं।';

  @override
  String get g26Start => 'रेखा खींचने के लिए दो बिंदुओं के बीच टैप करें।';

  @override
  String get g26Branch => 'किसी बिंदु पर दो से ज़्यादा रेखाएँ हैं।';

  @override
  String get g26WrongClue => 'कोई संख्या अपनी भुजाओं से मेल नहीं खाती।';

  @override
  String get g26LooseEnd => 'रेखा का एक सिरा खुला है।';

  @override
  String get g26TwoLoops => 'एक से ज़्यादा घेरे हैं।';

  @override
  String get g26DrawOne => 'एक रेखा खींचें';

  @override
  String get g26Lines => 'रेखाएँ';

  @override
  String get g26Won => 'एक साफ़ घेरा';

  @override
  String g26EdgeAcross(Object row, Object col, Object state) {
    return 'पंक्ति $row, कॉलम $col से आड़ी भुजा, $state';
  }

  @override
  String g26EdgeDown(Object row, Object col, Object state) {
    return 'पंक्ति $row, कॉलम $col से खड़ी भुजा, $state';
  }

  @override
  String get g26Blank => 'खाली';

  @override
  String get g26Line => 'रेखा';

  @override
  String get g27Objective =>
      'हर सफ़ेद खाने को रोशन करें, पर कोई दो बल्ब एक-दूसरे पर न चमकें।';

  @override
  String get g27Rule1 =>
      'सफ़ेद खाने पर टैप करके बदलें: खाली → बल्ब → क्रॉस → खाली।';

  @override
  String get g27Rule2 =>
      'बल्ब अपना खाना और अपनी पंक्ति-कॉलम तब तक रोशन करता है जब तक कोई दीवार न रोके।';

  @override
  String get g27Rule3 => 'कोई बल्ब दूसरे बल्ब पर नहीं चमक सकता।';

  @override
  String get g27Rule4 => 'संख्या वाली दीवार को ठीक उतने ही बल्ब छूने चाहिए।';

  @override
  String get g27Tip1 =>
      '0 बगल के चारों खानों को रद्द करता है — उन पर तुरंत क्रॉस लगाएँ।';

  @override
  String get g27Tip2 => '4 चारों भर देता है; कोने में 3 भी लगभग तय होता है।';

  @override
  String get g27SeeEachOther => 'दो बल्ब एक-दूसरे पर चमक रहे हैं।';

  @override
  String get g27WrongClue => 'संख्या वाली किसी दीवार के बल्ब गलत हैं।';

  @override
  String g27Dark(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count खाने अब भी अँधेरे में।',
      one: '$count खाना अब भी अँधेरे में।',
    );
    return '$_temp0';
  }

  @override
  String get g27PlaceOne => 'एक बल्ब लगाएँ';

  @override
  String get g27Bulbs => 'बल्ब';

  @override
  String get g27DarkPill => 'अँधेरे';

  @override
  String get g27Won => 'हर खाना रोशन है';

  @override
  String get g27Wall => 'दीवार';

  @override
  String g27WallNeeding(Object count) {
    return '$count वाली दीवार';
  }

  @override
  String get g27Lit => 'रोशन';

  @override
  String get g27DarkState => 'अँधेरा';

  @override
  String get g27Bulb => 'बल्ब';

  @override
  String get g28Objective =>
      'हर पेड़ के बगल में एक तंबू लगाएँ, पंक्ति और कॉलम की गिनती के अनुसार।';

  @override
  String get g28Rule1 => 'खाने पर टैप करके बदलें: खाली → तंबू → घास → खाली।';

  @override
  String get g28Rule2 =>
      'हर तंबू ठीक ऊपर, नीचे, बाएँ या दाएँ वाले एक पेड़ से जुड़ता है।';

  @override
  String get g28Rule3 => 'दो तंबू एक-दूसरे को नहीं छू सकते, कोने से भी नहीं।';

  @override
  String get g28Rule4 =>
      'संख्याएँ बताती हैं कि उस पंक्ति या कॉलम में कितने तंबू होंगे।';

  @override
  String get g28Tip1 => '0 वाली पंक्ति या कॉलम को तुरंत घास से भर दें।';

  @override
  String get g28Tip2 => 'जिस पेड़ का सिर्फ एक खाली पड़ोसी हो, तंबू वहीं लगेगा।';

  @override
  String get g28Touching => 'दो तंबू एक-दूसरे को छू रहे हैं।';

  @override
  String get g28NoPairing => 'तंबू पेड़ों के साथ जोड़ी नहीं बना रहे।';

  @override
  String get g28WrongCount => 'किसी पंक्ति या कॉलम की गिनती मेल नहीं खाती।';

  @override
  String g28Left(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count और तंबू लगाने हैं।',
      one: '$count और तंबू लगाना है।',
    );
    return '$_temp0';
  }

  @override
  String get g28PitchOne => 'एक तंबू लगाएँ';

  @override
  String get g28Tents => 'तंबू';

  @override
  String get g28Trees => 'पेड़';

  @override
  String get g28Won => 'हर पेड़ का अपना तंबू है';

  @override
  String g28ColumnNeeds(num count, Object column) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'कॉलम $column में $count तंबू चाहिए',
      one: 'कॉलम $column में $count तंबू चाहिए',
    );
    return '$_temp0';
  }

  @override
  String g28RowNeeds(num count, Object row) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'पंक्ति $row में $count तंबू चाहिए',
      one: 'पंक्ति $row में $count तंबू चाहिए',
    );
    return '$_temp0';
  }

  @override
  String get g28Tree => 'पेड़';

  @override
  String get g28Tent => 'तंबू';

  @override
  String get g28Grass => 'घास';

  @override
  String get g29Objective =>
      'खाने भरें ताकि हर पंक्ति और कॉलम अपने संकेत से मेल खाए।';

  @override
  String get g29Rule1 =>
      'खाने पर टैप करके बदलें: अज्ञात → भरा → तराशा → अज्ञात।';

  @override
  String get g29Rule2 =>
      'संकेत उस रेखा में भरे टुकड़ों की लंबाई क्रम से बताता है।';

  @override
  String get g29Rule3 => 'टुकड़ों के बीच कम से कम एक तराशा खाना होता है।';

  @override
  String get g29Rule4 => 'हर पंक्ति और कॉलम सही होने पर आकृति मिल जाती है।';

  @override
  String get g29Tip1 => 'रेखा की लंबाई जितना संकेत पूरी रेखा भर देता है।';

  @override
  String get g29Tip2 =>
      'खाना तराशना भरने जितना ही काम का है — इससे टुकड़े अलग होते हैं।';

  @override
  String get g29SettleOne => 'एक खाना तय करें';

  @override
  String get g29Lines => 'रेखाएँ';

  @override
  String get g29Won => 'आकृति सही बनी';

  @override
  String get g29NewShape => 'नई आकृति';

  @override
  String g29ToMatch(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count रेखाएँ अभी मिलानी हैं।',
      one: '$count रेखा अभी मिलानी है।',
    );
    return '$_temp0';
  }

  @override
  String g29ColumnClue(Object column, Object runs) {
    return 'कॉलम $column, संकेत $runs';
  }

  @override
  String g29RowClue(Object row, Object runs) {
    return 'पंक्ति $row, संकेत $runs';
  }

  @override
  String get g29Zero => 'शून्य';

  @override
  String get g29FilledState => 'भरा';

  @override
  String get g29Carved => 'तराशा';

  @override
  String get g30Objective =>
      'ग्रिड ऐसे भरें कि हर पंक्ति और कॉलम में हर अंक एक बार आए और हर पिंजरा अपना लक्ष्य पाए।';

  @override
  String get g30Rule1 => 'किसी खाने पर टैप करें, फिर अंक पर टैप करें।';

  @override
  String get g30Rule2 =>
      'पिंजरा मोटी रेखा से घिरा समूह है; उसका लेबल लक्ष्य और संक्रिया बताता है।';

  @override
  String get g30Rule3 => 'घटाना और भाग किसी भी क्रम में चलते हैं।';

  @override
  String get g30Rule4 => 'सिर्फ संख्या वाले पिंजरे में वही अंक होता है।';

  @override
  String get g30Tip1 => 'एक खाने वाले पिंजरे मुफ़्त हैं — उन्हें पहले भरें।';

  @override
  String get g30Tip2 =>
      'दो खानों वाले बड़े गुणनफल के पिंजरे में आमतौर पर कम विकल्प होते हैं।';

  @override
  String get g30FillOne => 'एक खाना भरें';

  @override
  String get g30Cages => 'पिंजरे';

  @override
  String get g30Won => 'हर पिंजरा सही है';

  @override
  String g30Holds(Object target) {
    return 'इस खाने में $target है।';
  }

  @override
  String g30Makes(Object target, Object count) {
    return 'यह पिंजरा $count खानों से $target बनाता है।';
  }

  @override
  String g30CageAnchor(Object label) {
    return 'पिंजरा $label';
  }

  @override
  String get commonCpu => 'कंप्यूटर';

  @override
  String get commonComputerWins => 'कंप्यूटर जीत गया।';

  @override
  String get commonComputerThinking => 'कंप्यूटर सोच रहा है…';

  @override
  String get commonDraw => 'बराबरी।';

  @override
  String get commonYourTurnBlack => 'आपकी बारी — आप काले हैं।';

  @override
  String get commonWinningLine => 'जीत की पंक्ति';

  @override
  String get commonSelected => 'चुना गया';

  @override
  String get commonCanMoveHere => 'यहाँ चल सकते हैं';

  @override
  String get commonPuzzle => 'पहेली';

  @override
  String get g31Objective =>
      'पता लगाइए कि हर अक्षर किस अंक का है ताकि जोड़ सही बैठे।';

  @override
  String get g31Rule1 =>
      'किसी अक्षर पर टैप करें, फिर उसे देने के लिए किसी अंक पर।';

  @override
  String get g31Rule2 => 'हर अक्षर का अंक अलग होता है।';

  @override
  String get g31Rule3 => 'कोई भी शब्द शून्य से शुरू नहीं हो सकता।';

  @override
  String get g31Rule4 => 'जोड़ सही होते ही पहेली हल हो जाती है।';

  @override
  String get g31Tip1 => 'लंबे उत्तर का पहला अक्षर लगभग हमेशा 1 होता है।';

  @override
  String get g31Tip2 =>
      'सबसे दाएँ कॉलम से शुरू करें — उसमें कोई हासिल नहीं आता।';

  @override
  String get g31ChoosePuzzle => 'पहेली चुनें';

  @override
  String get g31RevealLetter => 'एक अक्षर दिखाएँ';

  @override
  String get g31Letters => 'अक्षर';

  @override
  String g31Solved(Object puzzle) {
    return '$puzzle — हल हो गया';
  }

  @override
  String g31PuzzleLabel(Object puzzle) {
    return 'पहेली: $puzzle';
  }

  @override
  String get g31AssignAll => 'जोड़ जाँचने के लिए हर अक्षर को अंक दें।';

  @override
  String g31Correct(Object total) {
    return '$total — सही';
  }

  @override
  String g31Wrong(Object total, Object target) {
    return '$total, पर उत्तर में $target है';
  }

  @override
  String g31Letter(Object letter) {
    return 'अक्षर $letter';
  }

  @override
  String get g31Unassigned => 'अभी तय नहीं';

  @override
  String get g31InUse => 'उपयोग में';

  @override
  String get g32Objective =>
      'संख्याएँ ऐसे रखें कि हर पंक्ति, हर कॉलम और दोनों विकर्णों का योग बराबर हो।';

  @override
  String get g32Rule1 =>
      'किसी खाने पर टैप करें, फिर रखने के लिए किसी संख्या पर।';

  @override
  String get g32Rule2 => 'हर संख्या ठीक एक बार इस्तेमाल होती है।';

  @override
  String get g32Rule3 => 'गहरे खाने पहले से दिए गए हैं और हिलाए नहीं जा सकते।';

  @override
  String get g32Rule4 =>
      'बोर्ड पर पहले से रखी संख्या दोबारा रखने पर वहाँ से हट जाती है।';

  @override
  String get g32Tip1 =>
      '3×3 में बीच वाला खाना हमेशा बीच की संख्या, 5, होता है।';

  @override
  String get g32Tip2 => 'भरी हुई लेकिन गलत पंक्ति लाल दिखेगी।';

  @override
  String g32LevelOption(Object rows, Object cols, Object total) {
    return '$rows×$cols · योग $total';
  }

  @override
  String get g32FillOne => 'एक खाना भरें';

  @override
  String get g32Placed => 'रखे गए';

  @override
  String get g32Lines => 'रेखाएँ';

  @override
  String g32Won(Object total) {
    return 'हर रेखा का योग $total है';
  }

  @override
  String g32MustSum(Object total) {
    return 'हर रेखा का योग $total होना चाहिए।';
  }

  @override
  String get g32Given => 'दिया हुआ';

  @override
  String get g32LineWrong => 'रेखा गलत';

  @override
  String g32Number(Object number) {
    return 'संख्या $number';
  }

  @override
  String get g32PlacedState => 'रखा गया';

  @override
  String get g33Objective =>
      'दिए गए इनपुट पर सर्किट क्या आउटपुट देगा, पता लगाइए।';

  @override
  String get g33Rule1 =>
      'हर राउंड में इनपुट बिट दिए जाते हैं। उन्हें गेटों से होकर ले जाइए।';

  @override
  String get g33Rule2 => 'फिर आउटपुट का अनुमान लगाइए: 0 या 1 पर टैप करें।';

  @override
  String get g33Rule3 =>
      'जवाब देते ही तार जल उठते हैं और दिखाते हैं कि असल में क्या हुआ।';

  @override
  String g33Rule4(Object count) {
    return 'लगातार सही जवाबों से सिलसिला बनता है। $count हाथ से बने सर्किटों के बाद आता है रैंडम सर्किट: हर राउंड नया।';
  }

  @override
  String get g33Tip1 => 'ऊपर से नीचे चलें और हर तार का मान लिखते जाएँ।';

  @override
  String get g33Tip2 => 'NAND और NOR बस AND और OR हैं, जवाब उलटा करके।';

  @override
  String get g33ChooseCircuit => 'सर्किट चुनें';

  @override
  String get g33RandomOption => 'रैंडम सर्किट (हर राउंड नया)';

  @override
  String get g33RandomCircuit => 'रैंडम सर्किट';

  @override
  String g33HalfAdder(Object formula) {
    return 'हाफ़ ऐडर कैरी: $formula';
  }

  @override
  String get g33Majority => 'बहुमत: दो या अधिक इनपुट 1 हैं';

  @override
  String g33Correct(Object value) {
    return 'सही — आउटपुट $value है';
  }

  @override
  String g33WrongOutput(Object value, Object guess) {
    return 'आउटपुट $value है, $guess नहीं';
  }

  @override
  String get g33NextCircuit => 'अगला सर्किट';

  @override
  String g33Depth(num count, Object depth) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'गहराई $depth · $count गेट',
      one: 'गहराई $depth · $count गेट',
    );
    return '$_temp0';
  }

  @override
  String get g33Another => 'दूसरा सर्किट';

  @override
  String get g33NewInputs => 'नए इनपुट, वही सर्किट';

  @override
  String g33Input(Object name, Object value) {
    return 'इनपुट $name, $value';
  }

  @override
  String g33Step(Object wire, Object gate, Object inputs) {
    return '$wire: $inputs का $gate';
  }

  @override
  String g33TwoInputs(Object a, Object b) {
    return '$a और $b';
  }

  @override
  String get g33Question => 'सर्किट का आउटपुट क्या है?';

  @override
  String g33Answer(Object value) {
    return 'जवाब $value';
  }

  @override
  String get g33HintAnd => 'आउटपुट तभी 1 है जब दोनों इनपुट 1 हों।';

  @override
  String get g33HintOr => 'कम से कम एक इनपुट 1 हो तो आउटपुट 1 है।';

  @override
  String get g33HintNot => 'आउटपुट A का उलटा है। B जुड़ा नहीं है।';

  @override
  String get g33HintXor => 'इनपुट अलग हों तो आउटपुट 1 है।';

  @override
  String get g33HintNand => 'आउटपुट तभी 0 है जब दोनों इनपुट 1 हों।';

  @override
  String get g33HintAndOr => 'पहले दोनों का AND लें, फिर उसका C के साथ OR।';

  @override
  String get g33HintAndBOrC =>
      'पहले आख़िरी दोनों का OR लें, फिर उसका A के साथ AND।';

  @override
  String get g33HintNotXor => 'पहले A को उलटें, फिर नतीजे का B के साथ XOR।';

  @override
  String get g33HintXorNotC => 'A और B अलग होने चाहिए, और C को 0 होना चाहिए।';

  @override
  String get g33HintNor => 'NOR तभी 1 होता है जब उसके दोनों इनपुट 0 हों।';

  @override
  String get g33HintHalfAdder =>
      'A को 1 होना चाहिए, और B या C में से ठीक एक को।';

  @override
  String get g33HintMajority =>
      'तीन में से कम से कम दो इनपुट 1 हों तो आउटपुट 1 है।';

  @override
  String get g33HintRandom => 'एक-एक गेट करके चलें और हर तार लिखते जाएँ।';

  @override
  String get g34Objective =>
      'ढेरों से चीज़ें उठाइए। आख़िरी चीज़ उठाने वाले का क्या होगा, यह आपका चुना नियम तय करता है।';

  @override
  String get g34Rule1 => 'अपनी बारी में किसी एक ढेर से कितनी भी चीज़ें उठाइए।';

  @override
  String get g34Rule2 => 'कम से कम एक उठाना ज़रूरी है।';

  @override
  String get g34Rule3 =>
      'कंप्यूटर निम एकदम सही खेलता है — कोई जीत नहीं छोड़ता।';

  @override
  String get g34Rule4 =>
      'मेन्यू से “आख़िरी वाला जीतता है” और “आख़िरी वाला हारता है” के बीच बदलें।';

  @override
  String get g34Tip1 =>
      'जब सारे ढेरों का XOR शून्य हो, तो स्थिति आपके लिए हारी हुई है।';

  @override
  String get g34Tip2 =>
      'लालच में ज़्यादा उठाने के बजाय कंप्यूटर को संतुलित स्थिति देने की कोशिश करें।';

  @override
  String g34TakeFrom(Object pile) {
    return 'ढेर $pile से उठाइए।';
  }

  @override
  String g34ComputerTook(Object count, Object pile) {
    return 'कंप्यूटर ने ढेर $pile से $count उठाए।';
  }

  @override
  String get g34TapPile => 'उठाने के लिए किसी ढेर पर टैप करें।';

  @override
  String get g34ScoringRule => 'जीत का नियम';

  @override
  String get g34Left => 'बचे';

  @override
  String get g34WonBanner => 'आपने एक परफ़ेक्ट खिलाड़ी को हराया';

  @override
  String get g34LostNormal => 'आख़िरी चीज़ कंप्यूटर ने उठाई';

  @override
  String get g34LostMisere => 'आख़िरी चीज़ आपके हिस्से आई';

  @override
  String g34Pile(num count, Object pile) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ढेर $pile, $count चीज़ें',
      one: 'ढेर $pile, $count चीज़',
    );
    return '$_temp0';
  }

  @override
  String g34Take(Object count) {
    return '$count उठाएँ';
  }

  @override
  String get g34RuleNormal => 'आख़िरी वाला जीतता है';

  @override
  String get g34RuleNormalDesc => 'जीतने के लिए आख़िरी चीज़ उठाइए।';

  @override
  String get g34RuleMisere => 'आख़िरी वाला हारता है';

  @override
  String get g34RuleMisereDesc => 'जिसे आख़िरी चीज़ उठानी पड़े, वह हारता है।';

  @override
  String get g35Objective => 'कंप्यूटर से ज़्यादा डिब्बे बंद कीजिए।';

  @override
  String get g35Rule1 =>
      'उँगली के सबसे पास वाली रेखा खींचने के लिए दो बिंदुओं के बीच टैप करें।';

  @override
  String get g35Rule2 =>
      'डिब्बे की चौथी भुजा बंद करने पर वह आपका हो जाता है — और आप फिर चलते हैं।';

  @override
  String get g35Rule3 => 'सारी रेखाएँ खिंचते ही खेल ख़त्म होता है।';

  @override
  String get g35Rule4 => 'सबसे ज़्यादा डिब्बों वाला जीतता है।';

  @override
  String get g35Tip1 =>
      'किसी डिब्बे की तीसरी भुजा न खींचें: इससे वह डिब्बा दूसरे को मिल जाता है।';

  @override
  String get g35Tip2 =>
      'आख़िर में सबसे छोटी कड़ी खोलने से सबसे कम डिब्बे जाते हैं।';

  @override
  String get g35YourTurn => 'आपकी बारी — दो बिंदुओं के बीच टैप करें।';

  @override
  String g35Level(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'बराबरी — दोनों के $count डिब्बे',
      one: 'बराबरी — दोनों के $count डिब्बा',
    );
    return '$_temp0';
  }

  @override
  String g35EdgeAcross(Object row, Object col) {
    return 'पंक्ति $row, कॉलम $col से आड़ी रेखा';
  }

  @override
  String g35EdgeDown(Object row, Object col) {
    return 'पंक्ति $row, कॉलम $col से खड़ी रेखा';
  }

  @override
  String get g35Drawn => 'खिंची हुई';

  @override
  String get g35Open => 'खाली';

  @override
  String get g36Objective => 'कंप्यूटर से पहले अपने निशान एक पंक्ति में लगाइए।';

  @override
  String get g36Rule1 => 'आप X हैं और हमेशा पहले चलते हैं।';

  @override
  String get g36Rule2 => 'अपना निशान लगाने के लिए किसी खाली खाने पर टैप करें।';

  @override
  String get g36Rule3 =>
      'क्लासिक में तीन एक पंक्ति में चाहिए; गोमोकू में 5×5 बोर्ड पर चार।';

  @override
  String get g36Rule4 => 'पंक्ति आड़ी, खड़ी या तिरछी हो सकती है।';

  @override
  String get g36Tip1 =>
      '3×3 पर कंप्यूटर एकदम सही खेलता है — आप ज़्यादा से ज़्यादा बराबरी ला सकते हैं।';

  @override
  String get g36Tip2 => '3×3 पर पहले बीच वाला खाना लेना सबसे मज़बूत शुरुआत है।';

  @override
  String get g36YourTurn => 'आपकी बारी — आप X हैं।';

  @override
  String get g36Variant => 'प्रकार';

  @override
  String get g36WinDrawLoss => 'जी/ब/हा';

  @override
  String get g36DrawBanner => 'कोई भी पंक्ति पूरी नहीं कर सका';

  @override
  String get g36Won => 'आप पहले पहुँचे';

  @override
  String get g36Lost => 'कंप्यूटर पहले पहुँचा';

  @override
  String get g36Gomoku => 'गोमोकू 5×5';

  @override
  String get g37Objective =>
      'कंप्यूटर से पहले अपने पाँच पत्थर एक पंक्ति में लगाइए।';

  @override
  String get g37Rule1 => 'आप काले (●) हैं और हमेशा पहले चलते हैं।';

  @override
  String get g37Rule2 => 'पत्थर रखने के लिए किसी चौराहे पर टैप करें।';

  @override
  String get g37Rule3 => 'पाँच की पंक्ति आड़ी, खड़ी या तिरछी हो सकती है।';

  @override
  String get g37Rule4 => 'पत्थर कभी पकड़े या हटाए नहीं जाते।';

  @override
  String get g37Tip1 =>
      'खुली तिकड़ी — दोनों सिरों पर जगह वाले तीन पत्थर — अनदेखी करने पर न रुकने वाली चौकड़ी बन जाती है।';

  @override
  String get g37Tip2 =>
      'हर पंक्ति के दोनों सिरों पर नज़र रखें; दोनों ओर से बंद पंक्ति कभी पाँच तक नहीं पहुँचती।';

  @override
  String get g37Tip3 =>
      'पूर्ववत करने से आपकी चाल और कंप्यूटर का जवाब दोनों वापस होते हैं।';

  @override
  String get g37Full => 'बोर्ड भर गया — बराबरी।';

  @override
  String get g37WinLoss => 'जी/हा';

  @override
  String get g37DrawBanner => 'कोई भी पाँच नहीं बना सका';

  @override
  String get g37Won => 'पाँच एक पंक्ति में';

  @override
  String get g37Lost => 'कंप्यूटर ने पहले पाँच बनाए';

  @override
  String get g37BlackStone => 'काला पत्थर';

  @override
  String get g37WhiteStone => 'सफ़ेद पत्थर';

  @override
  String get g38Objective =>
      'खेल के अंत में बोर्ड पर कंप्यूटर से ज़्यादा गोटियाँ रखिए।';

  @override
  String get g38Rule1 => 'आप काले (●) हैं और हमेशा पहले चलते हैं।';

  @override
  String get g38Rule2 =>
      'हर चाल में कंप्यूटर की गोटियों की एक पंक्ति आपकी रखी गोटी और आपकी किसी दूसरी गोटी के बीच फँसनी चाहिए।';

  @override
  String get g38Rule3 =>
      'फँसी हुई हर गोटी एक साथ सभी दिशाओं में आपके रंग की हो जाती है।';

  @override
  String get g38Rule4 =>
      'कोई वैध चाल न हो तो आप पास करते हैं और दूसरा पक्ष फिर चलता है।';

  @override
  String get g38Rule5 => 'जब किसी के पास चाल न बचे, खेल ख़त्म हो जाता है।';

  @override
  String get g38Tip1 =>
      'कोनों की गोटियाँ कभी पलटी नहीं जा सकतीं — ये बोर्ड के सबसे मज़बूत खाने हैं।';

  @override
  String get g38Tip2 =>
      'खाली कोने के पास वाले खानों से बचें; वे अक्सर कोना दूसरे को दे देते हैं।';

  @override
  String get g38Tip3 =>
      'शुरू में बड़ी बढ़त एक जाल है। बीच के खेल में कम गोटियाँ अक्सर बाद में ज़्यादा विकल्प देती हैं।';

  @override
  String g38DrawEach(Object count) {
    return 'बराबरी — दोनों के $count।';
  }

  @override
  String g38YouWin(Object you, Object cpu) {
    return 'आप $you–$cpu से जीते।';
  }

  @override
  String g38ComputerWins(Object cpu, Object you) {
    return 'कंप्यूटर $cpu–$you से जीता।';
  }

  @override
  String get g38Passed => 'कंप्यूटर के पास कोई चाल नहीं थी — फिर आपकी बारी।';

  @override
  String get g38DrawBanner => 'बोर्ड बराबर बँट गया';

  @override
  String get g38Won => 'आपकी गोटियाँ ज़्यादा रहीं';

  @override
  String get g38Lost => 'कंप्यूटर की गोटियाँ ज़्यादा रहीं';

  @override
  String get g38BlackDisc => 'काली गोटी';

  @override
  String get g38WhiteDisc => 'सफ़ेद गोटी';

  @override
  String get g38Playable => 'चल सकते हैं';

  @override
  String get g39Objective =>
      'वह चाल खोजिए जो शह-मात को मजबूर करे। सफ़ेद हमेशा पहले चलता है।';

  @override
  String get g39Rule1 =>
      'अपना कोई मोहरा टैप करें, फिर वह खाना जहाँ उसे जाना है।';

  @override
  String get g39Rule2 => 'जिन खानों तक वह नियम से जा सकता है, वे चिह्नित हैं।';

  @override
  String get g39Rule3 =>
      'एक चाल में मात के लिए एक चाल चाहिए; दो चाल में मात के लिए काले के जवाब के बाद दूसरी।';

  @override
  String get g39Rule4 =>
      'असल में मात देने वाली कोई भी चाल मानी जाती है, सिर्फ़ एक तय जवाब नहीं।';

  @override
  String get g39Tip1 =>
      'पहले शह देखें, फिर सोचें कि राजा किसका जवाब नहीं दे सकता।';

  @override
  String get g39Tip2 =>
      'बिना भागने के खानों वाले राजा को अक्सर इसलिए मात मिलती है क्योंकि उसके अपने मोहरे उसे घेरे होते हैं।';

  @override
  String get g39Tip3 => 'देखना चाहें तो ‘हल दिखाएँ’ हल चलकर दिखा देता है।';

  @override
  String get g39Solved => 'शह-मात — बढ़िया खेला।';

  @override
  String get g39FinishIt => 'अब इसे ख़त्म कीजिए।';

  @override
  String g39Replied(Object move) {
    return 'काले ने $move चला। अब इसे ख़त्म कीजिए।';
  }

  @override
  String get g39Wrong => 'यह नहीं — फिर कोशिश करें।';

  @override
  String get g39Puzzles => 'पहेलियाँ';

  @override
  String g39AllOption(Object count) {
    return 'सभी पहेलियाँ ($count)';
  }

  @override
  String g39MateIn1Option(Object count) {
    return 'एक चाल में मात ($count)';
  }

  @override
  String g39MateIn2Option(Object count) {
    return 'दो चाल में मात — ज़्यादा कठिन ($count)';
  }

  @override
  String get g39Reveal => 'हल दिखाएँ';

  @override
  String get g39MateIn1 => 'एक चाल में मात';

  @override
  String get g39MateIn2 => 'दो चाल में मात';

  @override
  String get g39Previous => 'पिछली पहेली';

  @override
  String get g39Next => 'अगली पहेली';

  @override
  String g39Title1(Object piece) {
    return '1 चाल में मात — $piece';
  }

  @override
  String g39Title2(Object piece) {
    return '2 चाल में मात — $piece';
  }

  @override
  String g39Hint1(Object piece, Object square) {
    return 'मुख्य मोहरा: $square पर $piece। उसकी एक चाल तुरंत खेल ख़त्म कर देती है।';
  }

  @override
  String g39Hint2(Object piece, Object square) {
    return 'मुख्य मोहरा: $square पर $piece। उसी से शुरू करें — काले का हर जवाब मात में बदलता है।';
  }

  @override
  String get g39King => 'राजा';

  @override
  String get g39Queen => 'वज़ीर';

  @override
  String get g39Rook => 'हाथी';

  @override
  String get g39Bishop => 'ऊँट';

  @override
  String get g39Knight => 'घोड़ा';

  @override
  String get g39Pawn => 'प्यादा';

  @override
  String get g39WhiteKing => 'सफ़ेद राजा';

  @override
  String get g39WhiteQueen => 'सफ़ेद वज़ीर';

  @override
  String get g39WhiteRook => 'सफ़ेद हाथी';

  @override
  String get g39WhiteBishop => 'सफ़ेद ऊँट';

  @override
  String get g39WhiteKnight => 'सफ़ेद घोड़ा';

  @override
  String get g39WhitePawn => 'सफ़ेद प्यादा';

  @override
  String get g39BlackKing => 'काला राजा';

  @override
  String get g39BlackQueen => 'काला वज़ीर';

  @override
  String get g39BlackRook => 'काला हाथी';

  @override
  String get g39BlackBishop => 'काला ऊँट';

  @override
  String get g39BlackKnight => 'काला घोड़ा';

  @override
  String get g39BlackPawn => 'काला प्यादा';

  @override
  String get g40Objective =>
      'कंप्यूटर की सारी गोटियाँ ले लीजिए या उसे बिना चाल के छोड़ दीजिए।';

  @override
  String get g40Rule1 =>
      'आप लाल हैं, पहले चलते हैं और बोर्ड पर ऊपर की ओर बढ़ते हैं।';

  @override
  String get g40Rule2 => 'गोटियाँ एक खाना तिरछे किसी गहरे खाने पर चलती हैं।';

  @override
  String get g40Rule3 => 'बगल की दुश्मन गोटी को लाँघकर उसे पकड़िए।';

  @override
  String get g40Rule4 =>
      'पकड़ना ज़रूरी है — अगर लाँघ सकते हैं तो लाँघना ही होगा।';

  @override
  String get g40Rule5 =>
      'जो लाँघ आगे जारी रह सकती है, उसे उसी बारी में जारी रखना होगा।';

  @override
  String get g40Rule6 =>
      'आख़िरी पंक्ति तक पहुँचने पर गोटी राजा बनती है, और राजा दोनों ओर चलता है।';

  @override
  String get g40Tip1 =>
      'क्योंकि पकड़ना ज़रूरी है, एक गोटी देकर आप कंप्यूटर को वहाँ खींच सकते हैं जहाँ वह नहीं जाना चाहता था।';

  @override
  String get g40Tip2 =>
      'अपनी पिछली पंक्ति थामे रखने से कंप्यूटर राजा नहीं बना पाता।';

  @override
  String get g40Tip3 =>
      '80 बारियों तक न कोई पकड़ हो, न साधारण गोटी चले, तो खेल बराबरी पर ख़त्म होता है।';

  @override
  String get g40DrawStatus => 'बराबरी — काफ़ी देर से कोई प्रगति नहीं।';

  @override
  String get g40KeepJumping => 'लाँघते रहिए — ज़रूरी है।';

  @override
  String get g40MustCapture => 'आपको पकड़ना होगा।';

  @override
  String get g40YourTurn => 'आपकी बारी — आप लाल हैं।';

  @override
  String get g40DrawBanner => 'कोई भी पक्ष आगे नहीं बढ़ सका';

  @override
  String get g40Won => 'आपने बोर्ड साफ़ कर दिया';

  @override
  String get g40Lost => 'कंप्यूटर ने बोर्ड साफ़ कर दिया';

  @override
  String get g40RedPiece => 'लाल गोटी';

  @override
  String get g40RedKing => 'लाल राजा';

  @override
  String get g40BlackPiece => 'काली गोटी';

  @override
  String get g40BlackKing => 'काला राजा';

  @override
  String get g40Movable => 'चल सकती है';
}
