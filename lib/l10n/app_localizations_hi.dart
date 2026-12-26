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
  String get game05Name => 'गिरते ब्लॉक';

  @override
  String get game06Name => '15 पहेली';

  @override
  String get game07Name => 'चार की कतार';

  @override
  String get game08Name => 'नोनोग्राम';

  @override
  String get game09Name => 'शब्द पहचानो';

  @override
  String get game10Name => 'बत्ती बुझाओ';

  @override
  String get game11Name => 'कोड तोड़ो';

  @override
  String get game12Name => 'रंग बाढ़';

  @override
  String get game13Name => 'रंग धाराएँ';

  @override
  String get game14Name => 'सोकोबान';

  @override
  String get game15Name => 'पाइप';

  @override
  String get game16Name => 'रंगों की गूँज';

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
  String get game30Name => 'गणित पिंजरे';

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
  String get game75Name => 'हीरा खूँटी';

  @override
  String get game76Name => 'भीड़ का समय';

  @override
  String get game77Name => 'ब्लॉक निकालो';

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
  String get commonShaded => 'रंगा हुआ';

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
  String get commonBlank => 'खाली';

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
  String get commonWall => 'दीवार';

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
  String get commonPlaced => 'रखे गए';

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
  String get commonPuzzlePrevious => 'पिछली पहेली';

  @override
  String get commonPuzzleNext => 'अगली पहेली';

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

  @override
  String commonColumn(Object column) {
    return 'कॉलम $column';
  }

  @override
  String commonColumnCard(Object column, Object position) {
    return 'कॉलम $column, पत्ता $position';
  }

  @override
  String get commonFaceDown => 'उल्टा';

  @override
  String commonFoundation(Object suit) {
    return '$suit की नींव';
  }

  @override
  String commonCardName(Object rank, Object suit) {
    return '$suit का $rank';
  }

  @override
  String get commonRankAce => 'इक्का';

  @override
  String get commonRankJack => 'गुलाम';

  @override
  String get commonRankQueen => 'बेगम';

  @override
  String get commonRankKing => 'बादशाह';

  @override
  String get commonSuitSpades => 'हुकुम';

  @override
  String get commonSuitHearts => 'पान';

  @override
  String get commonSuitDiamonds => 'ईंट';

  @override
  String get commonSuitClubs => 'चिड़ी';

  @override
  String get commonHome => 'नींव पर';

  @override
  String get commonNewDeal => 'नया बँटवारा';

  @override
  String get commonAllFoundations => 'चारों नींव पूरी हो गईं।';

  @override
  String get commonTapDestination => 'जहाँ पत्ता जाना है, वहाँ टैप करें।';

  @override
  String get commonHint => 'संकेत';

  @override
  String get commonOpponent => 'विरोधी';

  @override
  String commonPlayingLevel(Object level) {
    return 'स्तर: $level';
  }

  @override
  String get commonNotRecordedHint => 'दर्ज नहीं — आपने संकेत लिया';

  @override
  String get commonLeft => 'बचे';

  @override
  String get commonGiven => 'दिया हुआ';

  @override
  String get commonPlayable => 'चल सकते हैं';

  @override
  String get g41Objective => 'मिलते-जुलते जोड़े उठाकर सभी 144 टाइलें हटाइए।';

  @override
  String get g41Rule1 =>
      'टाइल तब खाली है जब उस पर कुछ न हो और उसका बायाँ या दायाँ हिस्सा खुला हो।';

  @override
  String get g41Rule2 =>
      'एक ही तरह की दो खाली टाइलों पर टैप करके उन्हें उठाइए।';

  @override
  String get g41Rule3 =>
      'कोई भी फूल किसी भी फूल से मिलता है, और कोई भी मौसम किसी भी मौसम से।';

  @override
  String get g41Rule4 =>
      'चालें ख़त्म होने पर ‘फेंटें’ बची टाइलें फिर से बाँट देता है।';

  @override
  String get g41Tip1 =>
      'हर बँटवारा हल हो सकता है, पर हर वैध चाल जीत तक नहीं ले जाती।';

  @override
  String get g41Tip2 =>
      'पहले ऊपर और किनारों की टाइलें उठाएँ — वे सबसे ज़्यादा खोलती हैं।';

  @override
  String get g41Tip3 =>
      'फँस जाएँ तो पूर्ववत करें; संकेत ऐसा जोड़ा दिखाता है जो अब भी अंत तक ले जाता है।';

  @override
  String get g41Cleared => 'बोर्ड साफ़।';

  @override
  String get g41NoMovesUndo => 'कोई चाल नहीं बची — पूर्ववत करें या फेंटें।';

  @override
  String get g41NoMovesShuffle => 'कोई चाल नहीं बची — आगे बढ़ने के लिए फेंटें।';

  @override
  String g41TilesLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count टाइलें बचीं।',
      one: '$count टाइल बची।',
    );
    return '$_temp0';
  }

  @override
  String get g41Shuffle => 'फेंटें';

  @override
  String get g41Shuffles => 'फेंट';

  @override
  String get g41NoShuffle => 'बिना फेंटे साफ़';

  @override
  String g41ClearedShuffles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count बार फेंटकर साफ़',
      one: '$count बार फेंटकर साफ़',
    );
    return '$_temp0';
  }

  @override
  String g41Tile(Object slot) {
    return 'टाइल $slot';
  }

  @override
  String get g41Free => 'खाली';

  @override
  String get g41Blocked => 'रुकी हुई';

  @override
  String get g41Hinted => 'संकेतित';

  @override
  String g41Circles(Object number) {
    return 'गोले $number';
  }

  @override
  String g41Bamboo(Object number) {
    return 'बाँस $number';
  }

  @override
  String g41Characters(Object number) {
    return 'अक्षर $number';
  }

  @override
  String get g41WindEast => 'पूर्वी हवा';

  @override
  String get g41WindSouth => 'दक्षिणी हवा';

  @override
  String get g41WindWest => 'पश्चिमी हवा';

  @override
  String get g41WindNorth => 'उत्तरी हवा';

  @override
  String get g41DragonRed => 'लाल ड्रैगन';

  @override
  String get g41DragonGreen => 'हरा ड्रैगन';

  @override
  String get g41DragonWhite => 'सफ़ेद ड्रैगन';

  @override
  String g41Flower(Object number) {
    return 'फूल $number';
  }

  @override
  String g41Season(Object number) {
    return 'मौसम $number';
  }

  @override
  String get g42Objective => 'चारों नींव इक्के से बादशाह तक बनाइए।';

  @override
  String get g42Rule1 =>
      'पत्ता उठाने के लिए उस पर टैप करें, फिर जहाँ रखना है वहाँ। पूर्ववत एक चाल वापस लेता है, पर ख़ुद भी एक चाल गिना जाता है।';

  @override
  String get g42Rule2 =>
      'झांकी पर पत्ते घटते क्रम में, बारी-बारी रंगों में रखे जाते हैं।';

  @override
  String get g42Rule3 => 'ख़ाली कॉलम सिर्फ़ बादशाह से शुरू हो सकता है।';

  @override
  String get g42Rule4 =>
      'पत्तों की कतार तभी साथ चलती है जब वह पहले से क्रम में हो।';

  @override
  String get g42Rule5 =>
      'एक पत्ता पलटने के लिए गड्डी पर टैप करें — या मेन्यू में ‘तीन खींचें’ चुनें तो तीन एक साथ, जिनमें सिर्फ़ ऊपर वाला चल सकता है। गड्डी ख़त्म होने पर फिर से शुरू होती है।';

  @override
  String get g42Tip1 => 'उल्टे पत्ते जल्दी खोलें — दबा हुआ कॉलम बेकार बोझ है।';

  @override
  String get g42Tip2 =>
      'पत्ता जल्दी नींव पर भेजने से वह पत्ता अटक सकता है जिसे उसकी ज़रूरत थी। आप उसे हमेशा वापस ला सकते हैं।';

  @override
  String get g42Tip3 => 'सारे पत्ते खुलते ही ‘पूरा करें’ बाक़ी काम कर देता है।';

  @override
  String get g42EveryCardUp => 'सारे पत्ते खुले हैं — पूरा करें।';

  @override
  String g42HomeCount(Object count) {
    return '52 में से $count नींव पर।';
  }

  @override
  String get g42Draw => 'खींचना';

  @override
  String get g42DrawOne => 'एक पत्ता खींचें';

  @override
  String get g42DrawThree => 'तीन खींचें — ज़्यादा कठिन';

  @override
  String get g42Finish => 'पूरा करें';

  @override
  String get g42StockRecycle => 'गड्डी ख़ाली, फिर से शुरू करने के लिए टैप करें';

  @override
  String g42Stock(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'गड्डी, $count पत्ते',
      one: 'गड्डी, $count पत्ता',
    );
    return '$_temp0';
  }

  @override
  String get g42Waste => 'फेंके पत्ते';

  @override
  String get g43Objective => 'चारों नींव इक्के से बादशाह तक बनाइए।';

  @override
  String get g43Rule1 => 'शुरू से सारे पत्ते खुले हैं — कुछ छिपा नहीं।';

  @override
  String get g43Rule2 =>
      'पूर्ववत एक चाल वापस लेता है, पर ख़ुद भी एक चाल गिना जाता है।';

  @override
  String get g43Rule3 =>
      'झांकी पर पत्ते घटते क्रम में, बारी-बारी रंगों में रखे जाते हैं।';

  @override
  String get g43Rule4 => 'कोई भी पत्ता ख़ाली कॉलम शुरू कर सकता है।';

  @override
  String get g43Rule5 => 'एक खाली खाने में एक पत्ता रहता है।';

  @override
  String get g43Rule6 =>
      'कतार तभी चलती है जब खाली खाने उसे एक-एक करके ले जा सकें।';

  @override
  String get g43Tip1 =>
      'हर ख़ाली कॉलम पर चाल की सीमा (खाली खाने + 1) × 2 है, इसलिए खाने खाली रखना ही कुछ भी चलाने देता है।';

  @override
  String get g43Tip2 =>
      'एक कॉलम ख़ाली करना दिखने से ज़्यादा क़ीमती है — इससे आप दोगुना खिसका सकते हैं।';

  @override
  String get g43Tip3 =>
      'लगभग हर बँटवारा जीता जा सकता है, इसलिए फँसना अक्सर ग़लत चाल है, बदक़िस्मती नहीं।';

  @override
  String get g43NoMoves => 'कोई चाल नहीं बची — फिर से बाँटें।';

  @override
  String g43Holding(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count पत्ते उठाए — मंज़िल पर टैप करें।',
      one: '$count पत्ता उठाया — मंज़िल पर टैप करें।',
    );
    return '$_temp0';
  }

  @override
  String g43CanMove(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'एक साथ $count पत्ते चल सकते हैं।',
      one: 'एक साथ $count पत्ता चल सकता है।',
    );
    return '$_temp0';
  }

  @override
  String g43FreeCell(Object number) {
    return 'खाली खाना $number';
  }

  @override
  String get g44Objective =>
      'बादशाह से इक्के तक आठ कतारें बनाइए। हर पूरी कतार बोर्ड से हट जाती है।';

  @override
  String get g44Rule1 => 'पत्ता ठीक एक दर्जा बड़े पत्ते पर रखें — 7 को 8 पर।';

  @override
  String get g44Rule2 => 'घटती कतार एक साथ चलती है अगर उसके ऊपर कुछ न हो।';

  @override
  String get g44Rule3 => 'कोई भी पत्ता ख़ाली कॉलम शुरू कर सकता है।';

  @override
  String get g44Rule4 =>
      'बाँटने से हर कॉलम में एक पत्ता जुड़ता है, पर तभी जब कोई कॉलम ख़ाली न हो।';

  @override
  String get g44Rule5 => 'उल्टा पत्ता खुलते ही सीधा हो जाता है।';

  @override
  String get g44Tip1 =>
      'जब हो सके कॉलम ख़ाली करें — बादशाह सिर्फ़ वहीं जा सकता है।';

  @override
  String get g44Tip2 =>
      'बाँटने से पहले देखें कि हर कॉलम आने वाला पत्ता ले सके; बेकार बँटवारे से उबरना मुश्किल है।';

  @override
  String get g44Tip3 =>
      'आख़िरी बँटवारे तक पूर्ववत की कोई सीमा नहीं, इसलिए आज़माने में कुछ नहीं जाता।';

  @override
  String get g44AllRuns => 'आठों कतारें पूरी।';

  @override
  String get g44HoldingOne => 'एक पत्ता उठाया — जहाँ जाना है वहाँ टैप करें।';

  @override
  String g44Holding(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count पत्ते उठाए — जहाँ जाना है वहाँ टैप करें।',
      one: '$count पत्ता उठाया — जहाँ जाना है वहाँ टैप करें।',
    );
    return '$_temp0';
  }

  @override
  String get g44Stuck => 'कोई चाल नहीं बची और पूर्ववत करने को कुछ नहीं।';

  @override
  String get g44FillEmpty => 'बाँटने से पहले ख़ाली कॉलम भरें।';

  @override
  String get g44NoMoves => 'कोई चाल नहीं बची — पूर्ववत करें या फिर से बाँटें।';

  @override
  String g44DealsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count बँटवारे बचे',
      one: '$count बँटवारा बचा',
    );
    return '$_temp0';
  }

  @override
  String g44FaceDownCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count पत्ते उल्टे।',
      one: '$count पत्ता उल्टा।',
    );
    return '$_temp0';
  }

  @override
  String get g44Runs => 'कतारें';

  @override
  String g44RunsCompleted(Object done, Object total) {
    return '$total में से $done कतारें पूरी';
  }

  @override
  String g44Deal(Object count) {
    return 'बाँटें ($count)';
  }

  @override
  String get g44CanDrop => 'यहाँ रख सकते हैं';

  @override
  String get g45Objective =>
      'खेल के अंत में अपने भंडार में विरोधी से ज़्यादा पत्थर रखिए।';

  @override
  String get g45Rule1 =>
      'अपने छह गड्ढों में से किसी पर टैप करके उसके पत्थर उठाइए।';

  @override
  String get g45Rule2 =>
      'पत्थर घड़ी की उलटी दिशा में हर गड्ढे में एक-एक डाले जाते हैं, अपने भंडार में भी, पर विरोधी के में कभी नहीं।';

  @override
  String get g45Rule3 => 'आख़िरी पत्थर आपके भंडार में गिरे तो आप फिर चलते हैं।';

  @override
  String get g45Rule4 =>
      'अगर वह आपकी तरफ़ के ख़ाली गड्ढे में गिरे, तो आप वह पत्थर और सामने वाले गड्ढे का सब कुछ ले लेते हैं।';

  @override
  String get g45Rule5 =>
      'एक तरफ़ के पत्थर ख़त्म होने पर दूसरी तरफ़ बचे हुए पत्थर रख लेती है।';

  @override
  String get g45Tip1 =>
      'मुफ़्त चालें जुड़ती जाती हैं — ऐसा गड्ढा खोजें जिसके पत्थर ठीक आपके भंडार तक पहुँचें, फिर दोबारा देखें।';

  @override
  String get g45Tip2 =>
      'आपकी तरफ़ का ख़ाली गड्ढा पकड़ के इंतज़ार में बैठा जाल है।';

  @override
  String get g45Tip3 =>
      'देखें कि आपकी चाल विरोधी के ख़ाली गड्ढों के सामने क्या छोड़ती है।';

  @override
  String g45YouWin(Object you, Object opponent) {
    return 'आप $you–$opponent से जीते।';
  }

  @override
  String g45OpponentWins(Object opponent, Object you) {
    return 'विरोधी $opponent–$you से जीता।';
  }

  @override
  String g45Draw(Object count) {
    return 'बराबरी — दोनों के $count।';
  }

  @override
  String get g45Thinking => 'विरोधी सोच रहा है…';

  @override
  String g45Captured(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count पत्थर पकड़े।',
      one: '$count पत्थर पकड़ा।',
    );
    return '$_temp0';
  }

  @override
  String get g45FreeTurn => 'मुफ़्त चाल — फिर चलिए।';

  @override
  String get g45OpponentFreeTurn => 'विरोधी को मुफ़्त चाल मिली।';

  @override
  String get g45YourTurn => 'आपकी बारी — अपने किसी गड्ढे पर टैप करें।';

  @override
  String g45OpponentPit(Object number) {
    return 'विरोधी का गड्ढा $number';
  }

  @override
  String g45YourPit(Object number) {
    return 'आपका गड्ढा $number';
  }

  @override
  String g45Stones(num count, Object place) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$place, $count पत्थर',
      one: '$place, $count पत्थर',
    );
    return '$_temp0';
  }

  @override
  String get g45YourStore => 'आपका भंडार';

  @override
  String get g45OpponentStore => 'विरोधी का भंडार';

  @override
  String get g46Objective => 'पूरी मीनार को दूसरी खूँटी पर ले जाइए।';

  @override
  String get g46Rule1 =>
      'किसी खूँटी पर टैप करके ऊपर की चकती उठाइए, फिर जहाँ रखनी है वहाँ टैप करें।';

  @override
  String get g46Rule2 => 'एक बार में सिर्फ़ एक चकती चलती है।';

  @override
  String get g46Rule3 => 'कोई चकती कभी अपने से छोटी पर नहीं रखी जा सकती।';

  @override
  String get g46Rule4 =>
      'बाक़ी दोनों में से किसी भी खूँटी पर ख़त्म करना मान्य है।';

  @override
  String get g46Tip1 =>
      'N चकतियों के लिए कम से कम 2^N − 1 चालें लगती हैं: तीन के लिए 7, छह के लिए 63।';

  @override
  String get g46Tip2 =>
      'N चकतियाँ ले जाने के लिए पहले N−1 को रास्ते से हटाना पड़ता है — पूरी पहेली एक वाक्य में।';

  @override
  String get g46Tip3 => 'पूर्ववत मुफ़्त है — वह चाल गिनती से भी हट जाती है।';

  @override
  String g46SolvedPerfect(Object count) {
    return '$count में हल — इससे कम संभव नहीं।';
  }

  @override
  String g46SolvedWasted(Object moves, Object wasted) {
    return '$moves में हल, ज़रूरत से $wasted ज़्यादा।';
  }

  @override
  String g46TryDisc(Object disc, Object from, Object to) {
    return 'चकती $disc आज़माएँ: $from → $to।';
  }

  @override
  String get g46TapPeg => 'रखने के लिए किसी खूँटी पर टैप करें।';

  @override
  String g46MovesLeft(Object count) {
    return 'यहाँ से कम से कम $count चालें।';
  }

  @override
  String get g46BestPossible => 'न्यूनतम';

  @override
  String g46PerfectBanner(Object count) {
    return 'बेहतरीन — $count चालें';
  }

  @override
  String g46FewestFor(Object count) {
    return '$count चकतियों के लिए न्यूनतम';
  }

  @override
  String g46FewestIs(Object count) {
    return 'न्यूनतम $count है';
  }

  @override
  String get g46Discs => 'चकतियाँ';

  @override
  String g46Peg(Object name) {
    return 'खूँटी $name';
  }

  @override
  String g46PegDiscs(Object list) {
    return 'चकतियाँ $list';
  }

  @override
  String get g46HintTarget => 'संकेत की मंज़िल';

  @override
  String get g47Objective => 'ऊपर बाएँ कोने से नीचे दाएँ वाले तारे तक चलिए।';

  @override
  String get g47Rule1 =>
      'एक खाना चलने के लिए भूलभुलैया पर स्वाइप करें या तीर बटन दबाएँ।';

  @override
  String get g47Rule2 =>
      'दीवारें रोकती हैं — आप सिर्फ़ खुले रास्ते से निकल सकते हैं।';

  @override
  String get g47Rule3 =>
      'हर भूलभुलैया में किन्हीं दो खानों के बीच ठीक एक रास्ता है।';

  @override
  String get g47Rule4 =>
      'पीछे के क़दम भी गिने जाते हैं, इसलिए ग़लत मोड़ दोगुना महँगा है।';

  @override
  String get g47Tip1 =>
      'संकेत आपकी मौजूदा जगह से सबसे छोटे रास्ते की अगली चाल दिखाता है, शुरुआत से नहीं।';

  @override
  String get g47Tip2 => 'संकेत वाली दौड़ सर्वश्रेष्ठ स्कोर में दर्ज नहीं होती।';

  @override
  String get g47Tip3 =>
      'एक तरफ़ की दीवार के साथ चलते रहने से आप हमेशा परफ़ेक्ट भूलभुलैया से निकल जाते हैं, पर शायद ही सबसे छोटे रास्ते से।';

  @override
  String g47SolvedPerfect(Object count) {
    return '$count क़दमों में हल — इससे कम संभव नहीं।';
  }

  @override
  String g47SolvedOptimal(Object steps, Object optimal) {
    return '$steps क़दमों में हल — $optimal में हो सकता था।';
  }

  @override
  String get g47RouteShown => 'रास्ता दिखाया गया है।';

  @override
  String get g47KeepGoing => 'चलते रहिए।';

  @override
  String g47TryMoving(Object direction) {
    return '$direction चलकर देखें।';
  }

  @override
  String g47StepsLeft(Object count) {
    return 'यहाँ से कम से कम $count क़दम।';
  }

  @override
  String get g47BackToStart => 'शुरुआत पर लौटें';

  @override
  String get g47Steps => 'क़दम';

  @override
  String get g47Shortest => 'सबसे छोटा';

  @override
  String g47PerfectBanner(Object count) {
    return 'बेहतरीन रास्ता — $count क़दम';
  }

  @override
  String g47SolvedBanner(Object count) {
    return '$count क़दमों में हल';
  }

  @override
  String g47ShortestWas(Object count) {
    return 'सबसे छोटा रास्ता $count क़दम का था';
  }

  @override
  String get g47NewMaze => 'नई भूलभुलैया';

  @override
  String g47Semantics(Object size, Object row, Object col, Object steps) {
    return 'भूलभुलैया, $size गुणा $size। आप पंक्ति $row, कॉलम $col पर हैं। लक्ष्य से $steps क़दम दूर।';
  }

  @override
  String get g47Solve => 'हल करें';

  @override
  String g47Move(Object direction) {
    return '$direction चलें';
  }

  @override
  String get g47Blocked => 'बंद';

  @override
  String get g48Objective =>
      'देखिए कि दो खोज एल्गोरिदम एक ही ग्रिड में सबसे छोटा रास्ता कैसे ढूँढते हैं, और कितने अलग ढंग से काम करते हैं।';

  @override
  String get g48Rule1 =>
      'दीवारें बनाने के लिए ग्रिड पर खींचें, या हटाने के लिए किसी दीवार पर टैप करें।';

  @override
  String get g48Rule2 => 'हरा कोना शुरुआत है और लाल कोना लक्ष्य।';

  @override
  String get g48Rule3 => 'चौड़ाई-पहले खोज हर दिशा में बराबर फैलती है।';

  @override
  String get g48Rule4 =>
      'A* बची दूरी को दिशा-सूचक मानता है, इसलिए लक्ष्य की ओर बढ़ता है।';

  @override
  String get g48Rule5 =>
      'दोनों हमेशा सबसे छोटा रास्ता देते हैं — फ़र्क़ यह है कि उसे ढूँढने में कितनी मेहनत लगती है।';

  @override
  String get g48Tip1 =>
      'फ़र्क़ देखने के लिए दोनों को एक ही ग्रिड पर चलाएँ: A* आम तौर पर आधे से थोड़े ज़्यादा खाने देखता है।';

  @override
  String get g48Tip2 =>
      'किसी गलियारे को दीवार से बंद करें और A* की बढ़त ख़त्म — अनुमान तभी काम आता है जब सीधी रेखा लगभग सही हो।';

  @override
  String get g48Tip3 =>
      'रैंडम ग्रिड में हमेशा एक रास्ता खुला रहता है, इसलिए खोज तभी विफल होती है जब आप ख़ुद उसे बंद करें।';

  @override
  String get g48Searching => 'खोज जारी…';

  @override
  String g48DrawWalls(Object algorithm) {
    return 'दीवारें बनाइए, फिर $algorithm चलाइए।';
  }

  @override
  String get g48NoRouteRemove =>
      'कोई रास्ता नहीं — एक दीवार हटाएँ या रैंडम बनाएँ।';

  @override
  String get g48NoRoute => 'लक्ष्य तक कोई रास्ता नहीं।';

  @override
  String g48Fewer(Object algorithm, Object count, Object other) {
    return '$algorithm ने $other से $count खाने कम देखे।';
  }

  @override
  String g48More(Object algorithm, Object count, Object other) {
    return '$algorithm ने $other से $count खाने ज़्यादा देखे।';
  }

  @override
  String get g48Same => 'दोनों ने बराबर खाने देखे।';

  @override
  String g48Found(Object steps, Object cells) {
    return '$cells खाने देखने के बाद $steps क़दम का रास्ता मिला।';
  }

  @override
  String get g48LookedAt => 'देखे गए';

  @override
  String get g48Route => 'रास्ता';

  @override
  String get g48BestAStar => 'सर्वश्रेष्ठ A*';

  @override
  String g48Run(Object algorithm) {
    return '$algorithm चलाएँ';
  }

  @override
  String get g48Random => 'रैंडम';

  @override
  String get g48Clear => 'साफ़ करें';

  @override
  String g48Summary(Object algorithm, Object cells, Object steps) {
    return '$algorithm ने $cells खाने देखे, रास्ता $steps क़दम';
  }

  @override
  String g48Line(Object algorithm, Object cells, Object steps) {
    return '$algorithm: $cells खाने · $steps क़दम';
  }

  @override
  String g48Grid(Object walls, Object cells) {
    return 'ग्रिड, $walls दीवारें। $cells खाने खोजे गए।';
  }

  @override
  String get g48NoRouteShown => 'कोई रास्ता नहीं दिखाया गया।';

  @override
  String g48RouteOf(Object steps) {
    return '$steps क़दम का रास्ता।';
  }

  @override
  String get g48BfsDesc => 'हर दिशा में बराबर खोजता है।';

  @override
  String get g48AStarDesc => 'मैनहटन दूरी से लक्ष्य की ओर बढ़ता है।';

  @override
  String get g49Objective =>
      'हर द्वीप को पुलों से जोड़िए ताकि हर एक में ठीक उसकी संख्या जितने पुल हों और सारे द्वीप एक समूह में जुड़ें।';

  @override
  String get g49Rule1 => 'पुल बनाने के लिए एक द्वीप पर टैप करें, फिर दूसरे पर।';

  @override
  String get g49Rule2 =>
      'दोहरे पुल के लिए वही जोड़ा फिर टैप करें, और हटाने के लिए एक बार और।';

  @override
  String get g49Rule3 => 'पुल सीधे आड़े या खड़े बनते हैं — कभी तिरछे नहीं।';

  @override
  String get g49Rule4 =>
      'पुल एक-दूसरे को काट नहीं सकते और न किसी द्वीप के ऊपर से गुज़र सकते हैं।';

  @override
  String get g49Rule5 =>
      'द्वीप तब पूरा है जब उसके पुलों की गिनती उसकी संख्या के बराबर हो।';

  @override
  String get g49Tip1 =>
      '8 वाले द्वीप को चारों दिशाओं में दो-दो पुल चाहिए, इसलिए उन्हें पहले बनाना हमेशा सुरक्षित है।';

  @override
  String get g49Tip2 =>
      '1 के बगल वाले 1 को कभी नहीं जोड़ा जा सकता — इससे वह जोड़ा बाक़ी सब से कट जाएगा।';

  @override
  String get g49Tip3 =>
      'सभी संख्याएँ पूरी करना काफ़ी नहीं: सारे द्वीप एक ही समूह में जुड़ने चाहिए।';

  @override
  String get g49Building => 'पहेली बन रही है…';

  @override
  String get g49Connected => 'सारे द्वीप जुड़ गए।';

  @override
  String g49NeedsMore(Object count) {
    return 'दूसरे द्वीप पर टैप करें — इसे $count और चाहिए।';
  }

  @override
  String get g49IslandDone =>
      'यह द्वीप पूरा है। कहीं और जोड़ने के लिए दूसरे पर टैप करें।';

  @override
  String get g49NotConnected =>
      'सारी संख्याएँ पूरी, पर सारे द्वीप जुड़े नहीं हैं।';

  @override
  String g49IslandsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count द्वीपों को अभी पुल चाहिए।',
      one: '$count द्वीप को अभी पुल चाहिए।',
    );
    return '$_temp0';
  }

  @override
  String get g49ClearBridges => 'पुल हटाएँ';

  @override
  String g49Island(Object row, Object col, Object needed, Object built) {
    return 'पंक्ति $row कॉलम $col पर द्वीप, चाहिए $needed, हैं $built';
  }

  @override
  String get g49Done => 'पूरा';

  @override
  String get g50Objective =>
      'हर ख़ाली खाने में 0 या 1 भरिए, बिना कोई नियम तोड़े।';

  @override
  String get g50Rule1 => 'खाने पर टैप करके बदलें: ख़ाली, 0, 1, फिर ख़ाली।';

  @override
  String get g50Rule2 => 'एक जैसे तीन अंक आड़े या खड़े लगातार नहीं हो सकते।';

  @override
  String get g50Rule3 => 'हर पंक्ति और हर कॉलम में जितने 0 हों उतने ही 1।';

  @override
  String get g50Rule4 =>
      'कोई दो पंक्तियाँ और कोई दो कॉलम एक जैसे नहीं हो सकते।';

  @override
  String get g50Rule5 => 'दिए गए अंक छायांकित हैं और बदले नहीं जा सकते।';

  @override
  String get g50Tip1 =>
      '0 0 जैसा जोड़ा दोनों ओर 1 को मजबूर करता है — सबसे पहले यही चाल खोजें।';

  @override
  String get g50Tip2 =>
      'दो एक जैसे अंकों के बीच की जगह, 1 _ 1, में दूसरा अंक आता है।';

  @override
  String get g50Tip3 =>
      'जब किसी पंक्ति में सारे 1 आ चुके हों, बाक़ी हर खाना 0 है।';

  @override
  String get g50AllRules => 'सारे नियम पूरे।';

  @override
  String g50Breaking(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count खाने एक नियम तोड़ते हैं।',
      one: '$count खाना एक नियम तोड़ता है।',
    );
    return '$_temp0';
  }

  @override
  String get g50FullWrong => 'ग्रिड भरा है पर कुछ ग़लत है।';

  @override
  String commonCellsLeftToFill(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count खाने भरने बाक़ी।',
      one: '$count खाना भरना बाक़ी।',
    );
    return '$_temp0';
  }

  @override
  String get commonHideMistakes => 'ग़लतियाँ छिपाएँ';

  @override
  String get commonShowMistakes => 'ग़लतियाँ दिखाएँ';

  @override
  String get commonClearEntries => 'मेरी प्रविष्टियाँ मिटाएँ';

  @override
  String get commonRevealCell => 'एक खाना दिखाएँ';

  @override
  String get commonBreaksRule => 'नियम तोड़ता है';

  @override
  String get g51Objective =>
      'पता लगाएँ कि हर श्रेणी का हर मान किस घर का है — फिर सवाल का जवाब दें।';

  @override
  String get g51Rule1 =>
      'घर एक कतार में हैं, बाईं ओर से 1 से शुरू करके क्रमांकित।';

  @override
  String get g51Rule2 =>
      'क्लासिक पाँच घरों वाली मशहूर पहेली है। आसान, मध्यम और कठिन हर बार 3, 4 या 5 घरों की नई पहेली देते हैं।';

  @override
  String get g51Rule3 =>
      'हर मान ठीक एक घर में आता है, इसलिए ग्रिड की किसी पंक्ति में कोई मान दोहराया नहीं जाता।';

  @override
  String get g51Rule4 =>
      'उस श्रेणी के मानों को बारी-बारी से बदलने के लिए खाने पर टैप करें।';

  @override
  String get g51Rule5 =>
      'सुराग एक ही व्यवस्था तय करने के लिए काफ़ी हैं, किसी और के लिए नहीं।';

  @override
  String get g51Tip1 =>
      '“नॉर्वेजियन पहले घर में रहता है” और “बीच वाले घर में दूध पिया जाता है” — दोनों सीधे एक-एक खाना तय कर देते हैं, वहीं से शुरू करें।';

  @override
  String get g51Tip2 =>
      '“बगल में” का मतलब किसी भी तरफ़ है; “ठीक बाईं ओर” का नहीं।';

  @override
  String get g51Tip3 =>
      'सुरागों की सूची हमेशा एक टैप दूर है, और जिन सुरागों से आपका ग्रिड अभी टकराता है उन्हें उजागर करती है।';

  @override
  String g51Solved(Object question, Object answer) {
    return '$question $answer।';
  }

  @override
  String g51CluesBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सुरागों से टकराव है।',
      one: '$count सुराग से टकराव है।',
    );
    return '$_temp0';
  }

  @override
  String get g51ValueTwice => 'एक ही पंक्ति में कोई मान दो बार है।';

  @override
  String g51CellsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count खाने पता करने बाकी हैं।',
      one: '$count खाना पता करना बाकी है।',
    );
    return '$_temp0';
  }

  @override
  String get g51RiddleMenu => 'पहेली';

  @override
  String get g51ClassicOption => 'क्लासिक (5 घर)';

  @override
  String g51SizeOption(Object level, Object houses) {
    return '$level ($houses घर, हर बार नई)';
  }

  @override
  String get g51ClearGrid => 'ग्रिड साफ़ करें';

  @override
  String get g51StopChecking => 'जाँचना बंद करें';

  @override
  String get g51CheckWork => 'मेरा काम जाँचें';

  @override
  String get g51StartOver => 'फिर से शुरू करें';

  @override
  String get g51NewRiddle => 'नई पहेली';

  @override
  String get g51ClassicLine => 'क्लासिक पहेली · 5 घर';

  @override
  String g51SizeLine(Object level, Object houses) {
    return '$level पहेली · $houses घर';
  }

  @override
  String get g51Grid => 'ग्रिड';

  @override
  String get g51Clues => 'सुराग';

  @override
  String g51ClueLabel(Object number, Object clue) {
    return 'सुराग $number. $clue';
  }

  @override
  String get g51Contradicts => 'आपका ग्रिड इससे टकराता है।';

  @override
  String g51House(Object number) {
    return 'घर $number';
  }

  @override
  String g51CellLabel(Object category, Object house) {
    return '$category, घर $house';
  }

  @override
  String get g51UsedTwice => 'दो बार इस्तेमाल';

  @override
  String get g51Wrong => 'ग़लत';

  @override
  String g51ClueAtHouse(Object who, Object house) {
    return '$who घर $house में रहता है।';
  }

  @override
  String g51ClueSame(Object a, Object b) {
    return '$a ही $b है।';
  }

  @override
  String g51ClueLeftOf(Object a, Object b) {
    return '$a और $b पड़ोसी हैं, और $a बाईं ओर रहता है।';
  }

  @override
  String g51ClueNextTo(Object a, Object b) {
    return '$a और $b अगल-बगल के घरों में रहते हैं।';
  }

  @override
  String g51Question(Object who) {
    return '$who कौन है?';
  }

  @override
  String get g51ClassicQuestion => 'मछली किसकी है?';

  @override
  String get g51Classic1 => 'ब्रिटिश व्यक्ति लाल घर में रहता है।';

  @override
  String get g51Classic2 => 'स्वीडिश व्यक्ति कुत्ते पालता है।';

  @override
  String get g51Classic3 => 'डेनिश व्यक्ति चाय पीता है।';

  @override
  String get g51Classic4 => 'हरा घर सफ़ेद घर के ठीक बाईं ओर है।';

  @override
  String get g51Classic5 => 'हरे घर का मालिक कॉफ़ी पीता है।';

  @override
  String get g51Classic6 => 'जो Marlboro पीता है, वह पक्षी पालता है।';

  @override
  String get g51Classic7 => 'पीले घर का मालिक Dunhill पीता है।';

  @override
  String get g51Classic8 => 'बीच वाले घर का व्यक्ति दूध पीता है।';

  @override
  String get g51Classic9 => 'नॉर्वेजियन व्यक्ति पहले घर में रहता है।';

  @override
  String get g51Classic10 => 'Blend पीने वाला बिल्ली वाले के बगल में रहता है।';

  @override
  String get g51Classic11 =>
      'घोड़े पालने वाला Dunhill पीने वाले के बगल में रहता है।';

  @override
  String get g51Classic12 => 'BlueMaster पीने वाला बीयर पीता है।';

  @override
  String get g51Classic13 => 'जर्मन व्यक्ति Prince पीता है।';

  @override
  String get g51Classic14 => 'नॉर्वेजियन व्यक्ति नीले घर के बगल में रहता है।';

  @override
  String get g51Classic15 => 'Blend पीने वाले का पड़ोसी पानी पीता है।';

  @override
  String get g51CatNationality => 'राष्ट्रीयता';

  @override
  String get g51CatColour => 'रंग';

  @override
  String get g51CatPet => 'पालतू';

  @override
  String get g51CatDrink => 'पेय';

  @override
  String get g51CatHobby => 'शौक';

  @override
  String get g51CatSmoke => 'सिगरेट';

  @override
  String get g51VBrit => 'ब्रिटिश';

  @override
  String get g51VSwede => 'स्वीडिश';

  @override
  String get g51VDane => 'डेनिश';

  @override
  String get g51VNorwegian => 'नॉर्वेजियन';

  @override
  String get g51VGerman => 'जर्मन';

  @override
  String get g51VItalian => 'इतालवी';

  @override
  String get g51VRed => 'लाल';

  @override
  String get g51VGreen => 'हरा';

  @override
  String get g51VWhite => 'सफ़ेद';

  @override
  String get g51VYellow => 'पीला';

  @override
  String get g51VBlue => 'नीला';

  @override
  String get g51VOrange => 'नारंगी';

  @override
  String get g51VDog => 'कुत्ता';

  @override
  String get g51VCat => 'बिल्ली';

  @override
  String get g51VBird => 'पक्षी';

  @override
  String get g51VHorse => 'घोड़ा';

  @override
  String get g51VFish => 'मछली';

  @override
  String get g51VRabbit => 'खरगोश';

  @override
  String get g51VTea => 'चाय';

  @override
  String get g51VCoffee => 'कॉफ़ी';

  @override
  String get g51VMilk => 'दूध';

  @override
  String get g51VJuice => 'जूस';

  @override
  String get g51VWater => 'पानी';

  @override
  String get g51VCocoa => 'कोको';

  @override
  String get g51VBeer => 'बीयर';

  @override
  String get g51VChess => 'शतरंज';

  @override
  String get g51VPainting => 'चित्रकारी';

  @override
  String get g51VGardening => 'बागवानी';

  @override
  String get g51VCycling => 'साइकिलिंग';

  @override
  String get g51VMusic => 'संगीत';

  @override
  String get g51VReading => 'पढ़ना';

  @override
  String get g51PBrit => 'ब्रिटिश व्यक्ति';

  @override
  String get g51PSwede => 'स्वीडिश व्यक्ति';

  @override
  String get g51PDane => 'डेनिश व्यक्ति';

  @override
  String get g51PNorwegian => 'नॉर्वेजियन व्यक्ति';

  @override
  String get g51PGerman => 'जर्मन व्यक्ति';

  @override
  String get g51PItalian => 'इतालवी व्यक्ति';

  @override
  String get g51PRed => 'लाल घर वाला व्यक्ति';

  @override
  String get g51PGreen => 'हरे घर वाला व्यक्ति';

  @override
  String get g51PWhite => 'सफ़ेद घर वाला व्यक्ति';

  @override
  String get g51PYellow => 'पीले घर वाला व्यक्ति';

  @override
  String get g51PBlue => 'नीले घर वाला व्यक्ति';

  @override
  String get g51POrange => 'नारंगी घर वाला व्यक्ति';

  @override
  String get g51PDog => 'कुत्ते का मालिक';

  @override
  String get g51PCat => 'बिल्ली का मालिक';

  @override
  String get g51PBird => 'पक्षी का मालिक';

  @override
  String get g51PHorse => 'घोड़े का मालिक';

  @override
  String get g51PFish => 'मछली का मालिक';

  @override
  String get g51PRabbit => 'खरगोश का मालिक';

  @override
  String get g51PTea => 'चाय पीने वाला';

  @override
  String get g51PCoffee => 'कॉफ़ी पीने वाला';

  @override
  String get g51PMilk => 'दूध पीने वाला';

  @override
  String get g51PJuice => 'जूस पीने वाला';

  @override
  String get g51PWater => 'पानी पीने वाला';

  @override
  String get g51PCocoa => 'कोको पीने वाला';

  @override
  String get g51PChess => 'शतरंज खिलाड़ी';

  @override
  String get g51PPainting => 'चित्रकार';

  @override
  String get g51PGardening => 'माली';

  @override
  String get g51PCycling => 'साइकिल चालक';

  @override
  String get g51PMusic => 'संगीतकार';

  @override
  String get g51PReading => 'पाठक';

  @override
  String get commonClearCell => 'खाना साफ़ करें';

  @override
  String get commonPickCellFirst => 'पहले एक खाना चुनें';

  @override
  String get commonRepeated => 'दोहराया गया';

  @override
  String commonNumberButton(Object number) {
    return 'संख्या $number';
  }

  @override
  String commonNumberCell(Object number) {
    return 'संख्या $number';
  }

  @override
  String get g52Objective =>
      'हर पंक्ति, हर स्तंभ और हर घिरे क्षेत्र में दो तारे रखें।';

  @override
  String get g52Rule1 =>
      'तारे के लिए खाने पर एक बार टैप करें, उसे बाहर करने के लिए दोबारा, और साफ़ करने के लिए फिर से।';

  @override
  String get g52Rule2 => 'कोई दो तारे छू नहीं सकते — तिरछे भी नहीं।';

  @override
  String get g52Rule3 =>
      'हर पंक्ति, स्तंभ और क्षेत्र में ठीक दो तारे होते हैं, ज़्यादा नहीं।';

  @override
  String get g52Rule4 =>
      'बिंदु सिर्फ़ आपके अपने नोट हैं; ये नियमों पर असर नहीं डालते।';

  @override
  String get g52Tip1 =>
      'दो पंक्तियों में सिमटा क्षेत्र दोनों का इस्तेमाल करेगा, इसलिए उन पंक्तियों के बाकी सभी खाने बाहर हो जाते हैं।';

  @override
  String get g52Tip2 =>
      'जब किसी पंक्ति में दो तारे हो जाएँ, बाकी खाने बाहर कर दें — इससे अक्सर पड़ोसी क्षेत्र तय हो जाता है।';

  @override
  String get g52Tip3 =>
      'एक तारा अपने चारों ओर के आठों खाने बाहर कर देता है — बोर्ड पर यही सबसे मज़बूत निष्कर्ष है।';

  @override
  String get g52AllStars => 'हर पंक्ति, स्तंभ और क्षेत्र में दो तारे हैं।';

  @override
  String g52StarsBreaking(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count तारे नियम तोड़ते हैं।',
      one: '$count तारा नियम तोड़ता है।',
    );
    return '$_temp0';
  }

  @override
  String get g52AllPlacedWrong => 'सारे तारे रख दिए, पर कुछ ग़लत है।';

  @override
  String g52StarsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count तारे रखने बाकी हैं।',
      one: '$count तारा रखना बाकी है।',
    );
    return '$_temp0';
  }

  @override
  String get commonClearMarks => 'मेरे निशान मिटाएँ';

  @override
  String get g52Stars => 'तारे';

  @override
  String g52Summary(num count, Object size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$size×$size, $count तारे',
      one: '$size×$size, $count तारा',
    );
    return '$_temp0';
  }

  @override
  String get g52RevealStar => 'एक तारा दिखाएँ';

  @override
  String g52Region(Object region) {
    return 'क्षेत्र $region';
  }

  @override
  String get g52Star => 'तारा';

  @override
  String get g52RuledOut => 'बाहर';

  @override
  String get g53Objective =>
      'थर्मामीटर ऐसे भरें कि हर पंक्ति और स्तंभ के पास वाली संख्या बताए कि उसके कितने खानों में पारा है।';

  @override
  String get g53Rule1 =>
      'पारा गोल बल्ब वाले सिरे से ऊपर चढ़ता है और कभी बीच में खाली जगह नहीं छोड़ता।';

  @override
  String get g53Rule2 =>
      'किसी खाने तक भरने के लिए उस पर टैप करें; उसके नीचे तक खाली करने के लिए दोबारा टैप करें।';

  @override
  String get g53Rule3 =>
      'थर्मामीटर खाली रह सकता है, ऊपर तक भरा हो सकता है, या बीच में कहीं तक।';

  @override
  String get g53Rule4 => 'बोर्ड का हर खाना ठीक एक थर्मामीटर का हिस्सा है।';

  @override
  String get g53Tip1 =>
      'जिस पंक्ति का सुराग उसकी चौड़ाई के बराबर हो, वह पूरी भरी होगी — इससे उसे पार करने वाले हर थर्मामीटर का निचला हिस्सा तय हो जाता है।';

  @override
  String get g53Tip2 =>
      'शून्य का सुराग उस रेखा के हर बल्ब को खाली कर देता है — और जो बल्ब नहीं भर सकता, उसके ऊपर का कुछ भी नहीं भर सकता।';

  @override
  String get g53Tip3 =>
      'बल्बों से शुरू करें: पारे को किसी खाने तक पहुँचना होता है, तभी उसके आगे कुछ भर सकता है।';

  @override
  String get g53AllMatch => 'हर पंक्ति और स्तंभ मेल खाता है।';

  @override
  String g53TooMuch(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count रेखाओं में पारा ज़्यादा है।',
      one: '$count रेखा में पारा ज़्यादा है।',
    );
    return '$_temp0';
  }

  @override
  String g53NotMatching(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count रेखाएँ अभी मेल नहीं खातीं।',
      one: '$count रेखा अभी मेल नहीं खाती।',
    );
    return '$_temp0';
  }

  @override
  String get g53DrainAll => 'सारे थर्मामीटर खाली करें';

  @override
  String get g53LinesLeft => 'बची रेखाएँ';

  @override
  String get g53FillOne => 'एक थर्मामीटर भरें';

  @override
  String g53ColumnClue(Object column, Object needed, Object has) {
    return 'स्तंभ $column को $needed चाहिए, हैं $has';
  }

  @override
  String g53RowClue(Object row, Object needed, Object has) {
    return 'पंक्ति $row को $needed चाहिए, हैं $has';
  }

  @override
  String g53Thermometer(Object number) {
    return 'थर्मामीटर $number';
  }

  @override
  String get g53Bulb => 'बल्ब';

  @override
  String get g53Tip => 'सिरा';

  @override
  String get g53Middle => 'बीच';

  @override
  String get g53Filled => 'भरा';

  @override
  String get g54Rule2 => 'एक जैसे तीन अंक साथ-साथ नहीं हो सकते, न आड़े न खड़े।';

  @override
  String get g54Rule5 => 'छायांकित अंक दिए हुए हैं और बदले नहीं जा सकते।';

  @override
  String get g54Tip1 =>
      '1 1 जैसी जोड़ी दोनों तरफ़ 0 तय कर देती है — पहले ऐसी जोड़ियाँ खोजें।';

  @override
  String get g54Tip2 =>
      'दो एक जैसे अंकों के बीच का खाना, 0 _ 0, दूसरा अंक लेता है।';

  @override
  String get g54Tip3 =>
      'सबको एक ही रोज़ की पहेली मिलती है, इसलिए हल की गई पहेली कल तक हल ही रहती है।';

  @override
  String get g54DailyDone => 'आज की पहेली हो गई। कल नई आएगी।';

  @override
  String get g54Today => 'आज';

  @override
  String get g54Daily => 'रोज़ाना';

  @override
  String get g54Practice => 'अभ्यास';

  @override
  String g54DailyNumber(Object day) {
    return 'रोज़ाना #$day';
  }

  @override
  String get g55Objective =>
      'ग्रिड को इमारतों की ऊँचाइयों से भरें ताकि किनारे की हर संख्या बताए कि उस तरफ़ से कितनी इमारतें दिखती हैं।';

  @override
  String get g55Rule1 =>
      'हर पंक्ति और स्तंभ में 1 से ग्रिड के आकार तक हर ऊँचाई एक बार आती है।';

  @override
  String get g55Rule2 =>
      'इमारत तब तक दिखती है जब तक उसके आगे कोई ऊँची इमारत न हो।';

  @override
  String get g55Rule3 =>
      'किसी खाने पर टैप करें, फिर ऊँचाई पर। उसी ऊँचाई पर दोबारा टैप करने से वह मिट जाती है।';

  @override
  String get g55Rule4 =>
      'ग्रिड के बाहर की संख्याएँ अंदर देखने पर दिखने वाली इमारतें गिनती हैं।';

  @override
  String get g55Tip1 => '1 का सुराग मतलब सबसे ऊँची इमारत ठीक उसी किनारे पर है।';

  @override
  String get g55Tip2 =>
      'ग्रिड के आकार के बराबर सुराग का मतलब है कि रेखा क्रम से बढ़ती है: 1, 2, 3 वगैरह।';

  @override
  String get g55Tip3 =>
      '4×4 पर 2 का सुराग उस किनारे के सबसे पास वाले दो खानों से सबसे ऊँची इमारत को बाहर कर देता है।';

  @override
  String get g55AllClues => 'हर सुराग मेल खाता है।';

  @override
  String get g55HeightRepeated =>
      'किसी पंक्ति या स्तंभ में एक ऊँचाई दोहराई गई है।';

  @override
  String g55LinesWrong(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count रेखाएँ अपने सुरागों से मेल नहीं खातीं।',
      one: '$count रेखा अपने सुराग से मेल नहीं खाती।',
    );
    return '$_temp0';
  }

  @override
  String get g55ChooseHeight => 'उस खाने के लिए ऊँचाई चुनें।';

  @override
  String g55HeightButton(Object height) {
    return 'ऊँचाई $height';
  }

  @override
  String g55HeightCell(Object height) {
    return 'ऊँचाई $height';
  }

  @override
  String g55ClueTop(Object number, Object clue, Object visible) {
    return 'ऊपर का सुराग $number: $clue दिखती हैं, अभी $visible';
  }

  @override
  String g55ClueBottom(Object number, Object clue, Object visible) {
    return 'नीचे का सुराग $number: $clue दिखती हैं, अभी $visible';
  }

  @override
  String g55ClueLeft(Object number, Object clue, Object visible) {
    return 'बाईं ओर का सुराग $number: $clue दिखती हैं, अभी $visible';
  }

  @override
  String g55ClueRight(Object number, Object clue, Object visible) {
    return 'दाईं ओर का सुराग $number: $clue दिखती हैं, अभी $visible';
  }

  @override
  String get g55NoMatch => 'मेल नहीं खाता';

  @override
  String get g56Objective =>
      'ग्रिड ऐसे भरें कि हर पंक्ति और स्तंभ में हर मान एक बार आए, और दो खानों के बीच का हर असमानता चिह्न सही रहे।';

  @override
  String get g56Rule1 =>
      'N×N ग्रिड की हर पंक्ति या स्तंभ में 1 से N तक हर मान एक बार आता है।';

  @override
  String get g56Rule2 => 'खानों के बीच के चिह्न छोटे मान की ओर इशारा करते हैं।';

  @override
  String get g56Rule3 =>
      'किसी खाने पर टैप करें, फिर मान पर। उसी मान पर दोबारा टैप करने से वह मिट जाता है।';

  @override
  String get g56Rule4 =>
      'सिर्फ़ कुछ खाने दिए होते हैं — पहेली का ज़्यादातर भार चिह्नों पर है।';

  @override
  String get g56Tip1 =>
      'एक ही दिशा वाले चिह्नों की शृंखला पूरी कतार तय कर देती है: 5×5 पर a < b < c < d < e सिर्फ़ 1 2 3 4 5 हो सकता है।';

  @override
  String get g56Tip2 =>
      'चिह्न की बड़ी तरफ़ वाला खाना कभी 1 नहीं हो सकता, और छोटी तरफ़ वाला कभी N नहीं।';

  @override
  String get g56Tip3 =>
      'पहेली का हर चिह्न ज़रूरी है — अगर कोई अनदेखा कर पा रहे हैं, तो कहीं ग़लती हुई है।';

  @override
  String get g56AllSigns => 'हर चिह्न सही है।';

  @override
  String get g56ValueRepeated =>
      'किसी पंक्ति या स्तंभ में एक मान दोहराया गया है।';

  @override
  String g56SignsBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count चिह्न ग़लत हैं।',
      one: '$count चिह्न ग़लत है।',
    );
    return '$_temp0';
  }

  @override
  String get g56ChooseValue => 'उस खाने के लिए मान चुनें।';

  @override
  String g56ValueButton(Object value) {
    return 'मान $value';
  }

  @override
  String g56ValueCell(Object value) {
    return 'मान $value';
  }

  @override
  String g56Sign(Object row1, Object col1, Object row2, Object col2) {
    return 'पंक्ति $row1 स्तंभ $col1 और पंक्ति $row2 स्तंभ $col2 के बीच चिह्न: पहला छोटा है';
  }

  @override
  String get g56Contradicted => 'ग़लत';

  @override
  String get g57Objective =>
      'ग्रिड को 1 से आगे की संख्याओं से भरें ताकि हर संख्या अगली को छुए।';

  @override
  String get g57Rule1 =>
      'छूने में तिरछे भी शामिल हैं, इसलिए एक संख्या के आठ तक पड़ोसी होते हैं।';

  @override
  String get g57Rule2 =>
      'हर खाना ठीक एक बार इस्तेमाल होता है, और हर संख्या एक बार आती है।';

  @override
  String get g57Rule3 =>
      'किसी खाने पर टैप करें, फिर संख्या पर। उसी संख्या पर दोबारा टैप करने से वह मिट जाती है।';

  @override
  String get g57Rule4 => 'पहली और आख़िरी संख्या हमेशा दी होती है।';

  @override
  String get g57Tip1 =>
      'किसी दी हुई संख्या से बाहर की ओर बढ़ें — अगली संख्या सिर्फ़ उसके पड़ोसियों में जा सकती है।';

  @override
  String get g57Tip2 =>
      'जब दो दी हुई संख्याओं में थोड़ा ही अंतर हो, उनके बीच के खाने गिनें: यह फ़ासला ठीक-ठीक भरना होगा।';

  @override
  String get g57Tip3 =>
      'कोने वाले खाने के सिर्फ़ तीन पड़ोसी होते हैं, इसलिए शृंखला को अक्सर सीधे उससे गुज़रना पड़ता है।';

  @override
  String get g57ChainDone => 'शृंखला शुरू से अंत तक जुड़ी है।';

  @override
  String get g57NumberTwice => 'एक संख्या एक से ज़्यादा बार इस्तेमाल हुई है।';

  @override
  String g57NotTouching(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count संख्याएँ अगली को नहीं छूतीं।',
      one: '$count संख्या अगली को नहीं छूती।',
    );
    return '$_temp0';
  }

  @override
  String get g57ChooseNumber => 'उस खाने के लिए संख्या चुनें।';

  @override
  String g57LeftNext(num count, Object next) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count खाने बाकी — अगली संख्या $next है।',
      one: '$count खाना बाकी — अगली संख्या $next है।',
    );
    return '$_temp0';
  }

  @override
  String get g57AlreadyPlaced => 'पहले से रखा है';

  @override
  String get g57NextNeeded => 'अगला ज़रूरी';

  @override
  String get g57NotTouchingNext => 'अगली को नहीं छूती';

  @override
  String get g58Objective =>
      'ग्रिड को 1 से आगे की संख्याओं से भरें ताकि हर संख्या अपनी अगली संख्या के बगल में हो।';

  @override
  String get g58Rule1 =>
      'बगल का मतलब सिर्फ़ आड़ा या खड़ा है — तिरछे नहीं गिने जाते।';

  @override
  String get g58Tip1 =>
      'सिर्फ़ चार दिशाओं के साथ कोने वाले खाने के दो पड़ोसी होते हैं — शृंखला को वहाँ मुड़ना ही होगा।';

  @override
  String get g58Tip2 =>
      'जिन दो दी हुई संख्याओं में दो का अंतर हो, उनके बीच ठीक एक खाना होता है, जो दोनों को छूता है।';

  @override
  String get g58Tip3 =>
      'यह बिना तिरछे वाला हिडाटो है, जिससे हर क़दम कहीं ज़्यादा तय हो जाता है।';

  @override
  String get g59Objective =>
      'ग्रिड ऐसे भरें कि हर पंक्ति और स्तंभ में हर अंक एक बार हो, और हर पिंजरा अपना लक्ष्य पूरा करे।';

  @override
  String get g59Rule1 => 'किसी खाने पर टैप करें, फिर अंक रखने के लिए अंक पर।';

  @override
  String get g59Rule2 =>
      'पिंजरा मोटी रेखा से घिरा समूह है; उसके लेबल में पहले संक्रिया आती है, जैसे +12 या ×24।';

  @override
  String get g59Rule3 => 'घटाना और भाग किसी भी क्रम में चलते हैं।';

  @override
  String get g59Rule4 => 'सिर्फ़ संख्या वाला पिंजरा बस वही अंक रखता है।';

  @override
  String get g59Tip1 =>
      'बड़े गुणनफल वाले दो खानों के पिंजरे में अक्सर एक ही जोड़ी फ़िट होती है।';

  @override
  String get g59Tip2 =>
      'वहाँ से शुरू करें जहाँ पिंजरा और लगभग भरी पंक्ति मिलते हैं — पिंजरा अंक सीमित करता है और पंक्ति बाकी को बाहर करती है।';

  @override
  String get g59Tip3 =>
      'कैल्कुडोकू वही पहेली है जो “गणित पिंजरे” है, बस संक्रिया पहले लिखी जाती है।';

  @override
  String get g60Objective =>
      'हर क्षेत्र को 1 से उसके आकार तक की संख्याओं से भरें, ताकि छूते हुए कोई दो खाने एक ही संख्या न रखें।';

  @override
  String get g60Rule1 =>
      'तीन खानों वाले क्षेत्र में 1, 2 और 3 होते हैं — हर एक ठीक एक बार।';

  @override
  String get g60Rule2 =>
      'छूने में तिरछे भी शामिल हैं, इसलिए हर संख्या के आठ तक पड़ोसी हैं जिनमें वह दोहराई नहीं जा सकती।';

  @override
  String get g60Rule4 =>
      'दी हुई संख्याएँ मोटे अक्षरों में हैं और बदली नहीं जा सकतीं।';

  @override
  String get g60Tip1 =>
      'सबसे छोटे क्षेत्रों से शुरू करें। दो खानों वाले क्षेत्र की सिर्फ़ दो व्यवस्थाएँ होती हैं।';

  @override
  String get g60Tip2 =>
      '1 अपने आसपास के आठों खानों से 1 को बाहर कर देता है, जिससे अक्सर पड़ोसी क्षेत्र तुरंत तय हो जाता है।';

  @override
  String get g60Tip3 =>
      'जहाँ बड़ा क्षेत्र छोटे को घेरता है, वहाँ अक्सर छोटा पहले हल होता है।';

  @override
  String get g60AllRegions => 'हर क्षेत्र सही भरा है।';

  @override
  String get g60RepeatedInRegion =>
      'किसी क्षेत्र के अंदर एक संख्या दोहराई गई है।';

  @override
  String g60PairsTouching(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'छूते खानों की $count जोड़ियों में एक ही संख्या है।',
      one: 'छूते खानों की $count जोड़ी में एक ही संख्या है।',
    );
    return '$_temp0';
  }

  @override
  String g60RegionHolds(Object highest) {
    return 'उस क्षेत्र में 1 से $highest तक हैं — एक चुनें।';
  }

  @override
  String g60CellsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count खाने बाकी।',
      one: '$count खाना बाकी।',
    );
    return '$_temp0';
  }

  @override
  String get g60TooLarge => 'इस क्षेत्र के लिए बहुत बड़ी';

  @override
  String g60Region(Object region, Object size) {
    return '$size खानों वाला क्षेत्र $region';
  }

  @override
  String get g61Objective =>
      'पूरे ग्रिड को क्षेत्रों में बाँटें, हर बिंदु के चारों ओर एक, ताकि हर क्षेत्र अपने बिंदु के चारों ओर आधा घुमाने पर भी वैसा ही दिखे।';

  @override
  String get g61Rule1 =>
      'हर खाना ठीक एक क्षेत्र का है, और हर क्षेत्र में ठीक एक बिंदु है।';

  @override
  String get g61Rule2 =>
      'अपने बिंदु के चारों ओर 180° घुमाने पर क्षेत्र बदलना नहीं चाहिए।';

  @override
  String get g61Rule3 =>
      'क्षेत्र जुड़ा हुआ होना चाहिए — सिर्फ़ कोने से छूते खाने जुड़े नहीं माने जाते।';

  @override
  String get g61Rule4 =>
      'किसी खाने को सबसे पास की उस आकाशगंगा को देने के लिए टैप करें जो उसे ले सकती है। दूसरी आकाशगंगाओं के लिए फिर टैप करें, और साफ़ करने के लिए देर तक दबाएँ।';

  @override
  String get g61Tip1 =>
      'हर टैप खाने और उसकी प्रतिबिंब वाले खाने को एक साथ लेता है, इसलिए आप हमेशा एक सममित जोड़ी रखते हैं।';

  @override
  String get g61Tip2 =>
      'कोनों और किनारों से शुरू करें। किनारे के पास का खाना सिर्फ़ उसी किनारे के पास वाले बिंदु का हो सकता है, इसलिए अक्सर एक ही विकल्प होता है।';

  @override
  String get g61Tip3 =>
      'खाने के बीच का बिंदु सिर्फ़ उसी खाने का मालिक हो सकता है; किनारे या कोने वाला बिंदु हमेशा कम से कम दो या चार खानों का मालिक होता है।';

  @override
  String get g61AllWhole => 'हर आकाशगंगा पूरी और सममित है।';

  @override
  String g61NotJoined(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count आकाशगंगाएँ जुड़ी हुई नहीं हैं।',
      one: '$count आकाशगंगा जुड़ी हुई नहीं है।',
    );
    return '$_temp0';
  }

  @override
  String g61NoMirror(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count खानों का अपनी आकाशगंगा में प्रतिबिंब नहीं है।',
      one: '$count खाने का अपनी आकाशगंगा में प्रतिबिंब नहीं है।',
    );
    return '$_temp0';
  }

  @override
  String get g61AllClaimed => 'हर खाना ले लिया गया है — आकार जाँचें।';

  @override
  String g61LeftClaim(num count, Object galaxy) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count खाने लेने बाकी। आकाशगंगा $galaxy भरी जा रही है।',
      one: '$count खाना लेना बाकी। आकाशगंगा $galaxy भरी जा रही है।',
    );
    return '$_temp0';
  }

  @override
  String get g61ClearClaims => 'मेरे चुने खाने मिटाएँ';

  @override
  String g61Detail(num count, Object size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$size×$size · $count आकाशगंगाएँ',
      one: '$size×$size · $count आकाशगंगा',
    );
    return '$_temp0';
  }

  @override
  String g61Galaxy(Object number) {
    return 'आकाशगंगा $number';
  }

  @override
  String g61GalaxyCell(Object number) {
    return 'आकाशगंगा $number';
  }

  @override
  String get g61Unclaimed => 'खाली';

  @override
  String get g61Dot => 'बिंदु';

  @override
  String g61OutOfReach(Object number) {
    return 'आकाशगंगा $number की पहुँच से बाहर';
  }

  @override
  String g61Options(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count विकल्प',
      one: '$count विकल्प',
    );
    return '$_temp0';
  }

  @override
  String get g62Objective =>
      'हर खाने को हल्का या गहरा रंगें ताकि हर रंग एक जुड़ा हुआ क्षेत्र बनाए, और कोई 2×2 वर्ग पूरा एक रंग का न हो।';

  @override
  String get g62Rule1 =>
      'जुड़ा हुआ मतलब किनारे से किनारा मिला — कोने से छूना नहीं गिना जाता।';

  @override
  String get g62Rule2 =>
      'हर खाना आख़िर में किसी एक रंग का होता है; कोई खाली नहीं रहता।';

  @override
  String get g62Rule3 => 'खाने पर टैप करके बदलें: खाली, हल्का, गहरा, खाली।';

  @override
  String get g62Rule4 => 'दिए हुए खाने चिह्नित हैं और बदले नहीं जा सकते।';

  @override
  String get g62Tip1 =>
      'ऐसा खाना खोजें जहाँ एक रंग 2×2 ब्लॉक बना दे। तब दूसरा रंग तय हो जाता है।';

  @override
  String get g62Tip2 =>
      'किसी रंग को घेरकर अलग नहीं किया जा सकता। अगर किसी खाने को रंगने से क्षेत्र दो हिस्सों में बँटे, तो उसे दूसरा रंग मिलेगा।';

  @override
  String get g62Tip3 =>
      'कोने अच्छी शुरुआत हैं: कोना और उसके दो पड़ोसी अक्सर एक-दूसरे को तय कर देते हैं।';

  @override
  String get g62AllWhole => 'दोनों क्षेत्र पूरे हैं, कोई 2×2 ब्लॉक नहीं।';

  @override
  String g62Blocks(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 2×2 वर्ग पूरे एक रंग के हैं।',
      one: '$count 2×2 वर्ग पूरा एक रंग का है।',
    );
    return '$_temp0';
  }

  @override
  String get g62LightSplit => 'हल्का क्षेत्र एक से ज़्यादा टुकड़ों में है।';

  @override
  String get g62DarkSplit => 'गहरा क्षेत्र एक से ज़्यादा टुकड़ों में है।';

  @override
  String get g62BothSplit => 'दोनों क्षेत्र एक से ज़्यादा टुकड़ों में हैं।';

  @override
  String g62CellsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count खाने रंगने बाकी हैं।',
      one: '$count खाना रंगना बाकी है।',
    );
    return '$_temp0';
  }

  @override
  String get commonClearColours => 'मेरे रंग मिटाएँ';

  @override
  String get g62Light => 'हल्का';

  @override
  String get g62Dark => 'गहरा';

  @override
  String get g62InBlock => 'एक रंग के 2×2 वर्ग में';

  @override
  String get g63Objective =>
      'डोमिनो का पूरा सेट सीधा बिछा है, पर उनके बीच की रेखाएँ गायब हैं। हर डोमिनो खोजने के लिए पड़ोसी खानों की जोड़ियाँ बनाएँ।';

  @override
  String get g63Rule1 =>
      'हर डोमिनो दो ऐसे खाने ढकता है जिनका एक किनारा साझा हो।';

  @override
  String get g63Rule2 =>
      'सेट का हर डोमिनो ठीक एक बार आता है, इसलिए कोई दो जोड़ियाँ एक जैसी नहीं हो सकतीं।';

  @override
  String get g63Rule3 => 'हर खाना ठीक एक डोमिनो का है।';

  @override
  String get g63Rule4 =>
      'जोड़ी बनाने के लिए एक खाने पर, फिर उसके पड़ोसी पर टैप करें; जोड़ी तोड़ने के लिए जुड़े खाने पर दो बार टैप करें।';

  @override
  String get g63Tip1 =>
      'ऐसी संख्या-जोड़ी से शुरू करें जो पूरे ग्रिड में सिर्फ़ एक बार आती है — उस डोमिनो की एक ही जगह हो सकती है।';

  @override
  String get g63Tip2 =>
      'नीचे की सूची बताती है कौन-से डोमिनो अभी बाकी हैं। जो संख्या कम जगहों पर आती है, उस पर ध्यान दें।';

  @override
  String get g63Tip3 =>
      'कोने वाले खाने के सिर्फ़ दो पड़ोसी होते हैं, इसलिए वह अक्सर जल्दी तय हो जाता है।';

  @override
  String get g63AllFound => 'हर डोमिनो मिल गया।';

  @override
  String g63UsedTwice(Object dominoes) {
    return 'आपने $dominoes एक से ज़्यादा बार इस्तेमाल किया है।';
  }

  @override
  String get g63TapNeighbour => 'अब किसी पड़ोसी खाने पर टैप करें।';

  @override
  String g63StillToFind(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count डोमिनो खोजने बाकी हैं।',
      one: '$count डोमिनो खोजना बाकी है।',
    );
    return '$_temp0';
  }

  @override
  String get g63ClearPairings => 'मेरी जोड़ियाँ मिटाएँ';

  @override
  String g63Set(Object range) {
    return '$range सेट';
  }

  @override
  String get g63RevealDomino => 'एक डोमिनो दिखाएँ';

  @override
  String g63Domino(Object low, Object high) {
    return 'डोमिनो $low $high';
  }

  @override
  String get g63ToFind => 'अभी खोजना है';

  @override
  String get g63Found => 'मिल गया';

  @override
  String get g63Paired => 'जुड़ा हुआ';

  @override
  String get g63Unpaired => 'अकेला';

  @override
  String get g63Duplicate => 'दोहराया डोमिनो';

  @override
  String get g64Objective =>
      'गोलों से होकर एक बंद लूप बनाएँ। लूप पड़ोसी खानों के बीच चलता है, खुद को कभी नहीं काटता, और हर खाने से गुज़रना ज़रूरी नहीं।';

  @override
  String get g64Rule1 =>
      'सफ़ेद गोला: लूप उससे सीधा गुज़रता है, और दोनों तरफ़ के खानों में से कम से कम एक में मुड़ता है।';

  @override
  String get g64Rule2 =>
      'काला गोला: लूप गोले पर मुड़ता है, और दोनों तरफ़ के खानों से सीधा गुज़रता है।';

  @override
  String get g64Rule3 =>
      'उस हिस्से को बनाने या मिटाने के लिए दो पड़ोसी खानों के बीच टैप करें।';

  @override
  String get g64Rule4 => 'हर गोला लूप पर होना चाहिए।';

  @override
  String get g64Tip1 =>
      'ग्रिड के किनारे पर काला गोला सिर्फ़ एक ही तरह मुड़ सकता है, वहीं से शुरू करें।';

  @override
  String get g64Tip2 =>
      'अगल-बगल के दो सफ़ेद गोले दोनों सीधे चलते हैं, इसलिए लूप दोनों से सीधा गुज़रकर ठीक उनके बाद मुड़ता है।';

  @override
  String get g64Tip3 =>
      'काले गोले को हर तरफ़ दो खाली खाने चाहिए, इसलिए वह अपनी दिशा में कभी किनारे से सटा नहीं हो सकता।';

  @override
  String get g64AllDone => 'एक लूप, और हर गोले का नियम पूरा।';

  @override
  String get g64TapBetween => 'हिस्सा बनाने के लिए दो खानों के बीच टैप करें।';

  @override
  String g64Branches(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count खानों में दो से ज़्यादा हिस्से हैं।',
      one: '$count खाने में दो से ज़्यादा हिस्से हैं।',
    );
    return '$_temp0';
  }

  @override
  String g64LooseEnds(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count खुले सिरे — लूप बंद होना चाहिए।',
      one: '$count खुला सिरा — लूप बंद होना चाहिए।',
    );
    return '$_temp0';
  }

  @override
  String g64CirclesBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count गोलों के नियम पूरे नहीं।',
      one: '$count गोले का नियम पूरा नहीं।',
    );
    return '$_temp0';
  }

  @override
  String g64SegmentsDrawn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count हिस्से बने।',
      one: '$count हिस्सा बना।',
    );
    return '$_temp0';
  }

  @override
  String get g64EraseLoop => 'मेरा लूप मिटाएँ';

  @override
  String get g64Circles => 'गोले';

  @override
  String get g64RevealSegment => 'एक हिस्सा दिखाएँ';

  @override
  String g64Segment(Object row1, Object col1, Object row2, Object col2) {
    return 'पंक्ति $row1 स्तंभ $col1 और पंक्ति $row2 स्तंभ $col2 के बीच का हिस्सा';
  }

  @override
  String get g64Drawn => 'बना हुआ';

  @override
  String get g65Objective =>
      'कुछ खाने छायांकित करें ताकि हर संख्या वाले कोने को ठीक उतने छायांकित खाने छुएँ, और सारे बिना छाया वाले खाने जुड़े रहें।';

  @override
  String get g65Rule1 =>
      'संख्या कोने पर होती है, खाने में नहीं, और उस कोने के आसपास के खाने गिनती है — अंदर चार, किनारे पर दो, ग्रिड के कोने में एक।';

  @override
  String get g65Rule2 =>
      'बिना छाया वाले खाने नाला बनाते हैं, और वह एक टुकड़े में होना चाहिए: खाने किनारे से किनारे जुड़े, सिर्फ़ कोने से कभी नहीं।';

  @override
  String get g65Rule3 => 'खाने पर टैप करके बदलें: खाली, छायांकित, साफ़, खाली।';

  @override
  String get g65Rule4 =>
      'खाने को साफ़ चिह्नित करना आपके लिए एक नोट है, और नाले को उन्हीं से परखा जाता है।';

  @override
  String get g65Tip1 =>
      '0 अपने आसपास के सारे खाने एक साथ तय कर देता है, और 4 भी।';

  @override
  String get g65Tip2 =>
      'ग्रिड का कोना एक ही खाने को छूता है, इसलिए उसकी संख्या सीधे उस खाने का जवाब है।';

  @override
  String get g65Tip3 =>
      'छायांकित तिरछी रेखा पर ध्यान दें: सिर्फ़ कोने से मिलने वाले दो खाने नाले को नहीं जोड़ते, इसलिए तिरछी रेखा उसे दो हिस्सों में काट देती है।';

  @override
  String get g65AllDone => 'हर कोना मेल खाता है और नाला पूरा है।';

  @override
  String g65CornersBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count कोने अब पूरे नहीं हो सकते।',
      one: '$count कोना अब पूरा नहीं हो सकता।',
    );
    return '$_temp0';
  }

  @override
  String get g65Split => 'नाला एक से ज़्यादा टुकड़ों में है।';

  @override
  String get g65AllDecided => 'हर खाना तय है — कोने जाँचें।';

  @override
  String get g65ClearShading => 'मेरी छाया मिटाएँ';

  @override
  String g65Corner(Object row, Object col, Object value) {
    return 'कोना $row, $col: $value';
  }

  @override
  String get g65CannotSatisfy => 'पूरा नहीं हो सकता';

  @override
  String get g65Clear => 'साफ़';

  @override
  String get g65BesideBroken => 'ऐसे कोने के पास जो पूरा नहीं हो सकता';

  @override
  String get commonTurn => 'घुमाएँ';

  @override
  String get commonFlip => 'पलटें';

  @override
  String get commonPickPieceFirst => 'पहले एक टुकड़ा चुनें।';

  @override
  String get commonPieceNoFit => 'वह टुकड़ा वहाँ नहीं आता।';

  @override
  String commonPiece(Object name) {
    return 'टुकड़ा $name';
  }

  @override
  String get commonInTray => 'ट्रे में';

  @override
  String commonOnBoardAt(Object row, Object col) {
    return 'बोर्ड पर पंक्ति $row स्तंभ $col में';
  }

  @override
  String commonTurnNumber(Object turn) {
    return 'घुमाव $turn';
  }

  @override
  String commonPiecesPlaced(Object placed, Object total) {
    return '$total में से $placed टुकड़े रखे गए।';
  }

  @override
  String get g66Objective =>
      'हर संख्या के चारों ओर उतना बड़ा आयत छायांकित करें जितनी संख्या है, और बिना छाया वाला पानी एक टुकड़े में रहने दें।';

  @override
  String get g66Rule1 =>
      'हर छायांकित खंड एक आयत है जिसमें ठीक एक संख्या है, और उसका क्षेत्रफल उसी संख्या के बराबर है।';

  @override
  String get g66Rule2 => 'दो छायांकित आयत कभी नहीं छूते, कोने से भी नहीं।';

  @override
  String get g66Rule3 =>
      'सारे बिना छाया वाले खाने किनारे से किनारे जुड़े होने चाहिए।';

  @override
  String get g66Rule4 => 'कोई भी 2×2 खंड पूरा बिना छाया का नहीं हो सकता।';

  @override
  String get g66Rule5 => 'खाने पर टैप करके बदलें: खाली, पानी, छायांकित, खाली।';

  @override
  String get g66Tip1 => '1 अपना आयत खुद है, इसलिए उसके आसपास हर खाना पानी है।';

  @override
  String get g66Tip2 =>
      'असली काम 2×2 वाला नियम करता है: पानी का कोई भी 2×2 बताता है कि किसी आयत को उसमें पहुँचना होगा।';

  @override
  String get g66Tip3 =>
      'किनारे के पास की संख्या के लिए कम आकार बचते हैं — किनारे से एक खाने दूर का 6 सिर्फ़ 2×3 हो सकता है।';

  @override
  String get g66AllDone => 'हर आयत सही है और पानी पूरा है।';

  @override
  String g66WaterBlocks(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 2×2 खंड पूरे पानी हैं।',
      one: '$count 2×2 खंड पूरा पानी है।',
    );
    return '$_temp0';
  }

  @override
  String get g66NotRectangle => 'एक छायांकित खंड आयत नहीं है।';

  @override
  String get g66WrongNumber => 'एक छायांकित खंड अपनी संख्या से मेल नहीं खाता।';

  @override
  String get g66CornerTouch => 'दो छायांकित खंड एक कोने पर मिलते हैं।';

  @override
  String get g66WaterSplit => 'पानी एक से ज़्यादा टुकड़ों में है।';

  @override
  String get g66AllDecided => 'हर खाना तय है — आयत जाँचें।';

  @override
  String commonCellsLeftToDecide(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count खाने तय करने बाकी हैं।',
      one: '$count खाना तय करना बाकी है।',
    );
    return '$_temp0';
  }

  @override
  String get g66Water => 'पानी';

  @override
  String get g67Objective =>
      'सफ़ेद खानों में काले त्रिकोण रखें ताकि बचा हर सफ़ेद हिस्सा आयत हो — सीधा या 45° झुका हुआ।';

  @override
  String get g67Rule1 =>
      'त्रिकोण आधा खाना भरता है, कोने से कोने तक कटा हुआ। हर खाने में ज़्यादा से ज़्यादा एक।';

  @override
  String get g67Rule2 =>
      'काली दीवार पर लिखी संख्या ठीक बगल के खानों में त्रिकोण गिनती है।';

  @override
  String get g67Rule3 =>
      'किसी खाने के कोने के पास टैप करके उस कोने में त्रिकोण रखें; हटाने के लिए उसी कोने पर फिर टैप करें।';

  @override
  String get g67Rule4 =>
      'खाने के बीच टैप करके बिंदु लगाएँ — अपने लिए नोट कि वहाँ त्रिकोण नहीं आएगा।';

  @override
  String get g67Tip1 => '0 का मतलब है कि उसके बगल का हर खाना पूरा सफ़ेद रहेगा।';

  @override
  String get g67Tip2 =>
      'झुके हुए आयत अपनी पूरी किनारी पर त्रिकोणों से बनते हैं — चार त्रिकोण सबसे छोटा हीरा बनाते हैं।';

  @override
  String get g67Tip3 =>
      'सफ़ेद कोना कभी नुकीला नहीं हो सकता: अगर कोई हिस्सा 45° की नोक पर ख़त्म हो, तो आसपास कुछ गड़बड़ है।';

  @override
  String get g67AllDone => 'हर सफ़ेद हिस्सा आयत है।';

  @override
  String g67NumbersBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count संख्याएँ अब पूरी नहीं हो सकतीं।',
      one: '$count संख्या अब पूरी नहीं हो सकती।',
    );
    return '$_temp0';
  }

  @override
  String get g67NotRectangle => 'एक सफ़ेद हिस्सा अब आयत नहीं बन सकता।';

  @override
  String get g67TapCorner =>
      'त्रिकोण रखने के लिए किसी खाने के कोने पर टैप करें।';

  @override
  String g67TrianglesPlaced(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count त्रिकोण रखे गए।',
      one: '$count त्रिकोण रखा गया।',
    );
    return '$_temp0';
  }

  @override
  String get g67ClearTriangles => 'मेरे त्रिकोण मिटाएँ';

  @override
  String get g67Triangles => 'त्रिकोण';

  @override
  String g67WallNumbered(Object number) {
    return 'संख्या $number वाली दीवार';
  }

  @override
  String get g67CannotMeet => 'पूरा नहीं हो सकता';

  @override
  String get commonSatisfied => 'पूरा';

  @override
  String get g67TriNE => 'उत्तर-पूर्वी कोने में त्रिकोण';

  @override
  String get g67TriSE => 'दक्षिण-पूर्वी कोने में त्रिकोण';

  @override
  String get g67TriSW => 'दक्षिण-पश्चिमी कोने में त्रिकोण';

  @override
  String get g67TriNW => 'उत्तर-पश्चिमी कोने में त्रिकोण';

  @override
  String get g67Dotted => 'बिंदु लगा';

  @override
  String get g67BreaksRectangle => 'आयत तोड़ता है';

  @override
  String get g68Objective =>
      'बोर्ड पर टुकड़े बिठाएँ और जितनी देर हो सके लाइनें साफ़ करें।';

  @override
  String get g68Rule1 =>
      'ट्रे से एक टुकड़ा बोर्ड पर खींचें। या टुकड़े पर टैप करें, फिर वहाँ टैप करें जहाँ उसका बीच आना चाहिए।';

  @override
  String get g68Rule2 =>
      'जो पंक्ति या स्तंभ पूरा भर जाए, वह तुरंत साफ़ हो जाता है।';

  @override
  String get g68Rule3 =>
      'टुकड़े घुमाए नहीं जा सकते। तीनों रख देने पर तीन नए आते हैं।';

  @override
  String get g68Rule4 => 'जब बचा कोई भी टुकड़ा फ़िट न हो, खेल ख़त्म।';

  @override
  String get g68Rule5 =>
      'हर रखा गया खाना 1 अंक देता है। लाइन 10 देती है, और एक साथ कई साफ़ करने पर ज़्यादा: दो के 30, तीन के 60।';

  @override
  String get g68Tip1 =>
      'बड़े 3×3 वर्ग और सीधे पाँच वाले टुकड़े के लिए जगह रखें — इन्हें सबसे ज़्यादा जगह चाहिए।';

  @override
  String get g68Tip2 =>
      'एक पंक्ति और एक स्तंभ साथ में साफ़ करना दो लाइनें गिना जाता है।';

  @override
  String get g68NoRoom => 'किसी भी टुकड़े के लिए जगह नहीं बची।';

  @override
  String get g68TapMiddle => 'वहाँ टैप करें जहाँ टुकड़े का बीच आएगा।';

  @override
  String get g68DragHint =>
      'टुकड़े को बोर्ड पर खींचें, या उस पर टैप करके फिर किसी खाने पर।';

  @override
  String get g68Lines => 'लाइनें';

  @override
  String get g68NoRoomBanner => 'जगह नहीं बची';

  @override
  String g68FinalScore(num count, Object score) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'अंतिम स्कोर: $score · $count लाइनें',
      one: 'अंतिम स्कोर: $score · $count लाइन',
    );
    return '$_temp0';
  }

  @override
  String get g68Filled => 'भरा';

  @override
  String g68PieceOf(Object number) {
    return '3 में से टुकड़ा $number';
  }

  @override
  String get g68Placed => 'रखा गया';

  @override
  String g68Squares(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count खाने',
      one: '$count खाना',
    );
    return '$_temp0';
  }

  @override
  String g68Size(Object width, Object height) {
    return '$width चौड़ा, $height ऊँचा';
  }

  @override
  String get g68FitsNowhere => 'कहीं फ़िट नहीं होता';

  @override
  String get g69Objective =>
      'गहरी आकृति को सातों टुकड़ों से ठीक-ठीक भरें: दो बड़े त्रिकोण, एक मध्यम त्रिकोण, दो छोटे त्रिकोण, एक वर्ग और एक समांतर चतुर्भुज।';

  @override
  String get g69Rule1 =>
      'ट्रे से टुकड़ा बोर्ड पर खींचें, या उस पर टैप करके फिर बोर्ड पर टैप करें।';

  @override
  String get g69Rule2 =>
      'बोर्ड पर टुकड़े को खिसकाने के लिए खींचें। चुनने के लिए टैप करें।';

  @override
  String get g69Rule3 =>
      'बोर्ड के नीचे के बटनों से चुने टुकड़े को चौथाई घुमाएँ, पलटें, या ट्रे में वापस भेजें।';

  @override
  String get g69Rule4 =>
      'टुकड़े एक-दूसरे पर नहीं चढ़ सकते और बाहर नहीं निकल सकते। आकार भरने वाली कोई भी व्यवस्था मान्य है।';

  @override
  String get g69Tip1 =>
      'पहले दोनों बड़े त्रिकोण रखें — वे आकार का ज़्यादातर हिस्सा तय कर देते हैं।';

  @override
  String get g69Tip2 => 'पलटने पर सिर्फ़ समांतर चतुर्भुज बदलता है।';

  @override
  String get g69Tip3 =>
      'आकृति सामान्य तस्वीर से 45° घुमाकर बनी है, इसलिए क्लासिक वर्ग अपने कोने पर खड़ा है।';

  @override
  String get g69Filled => 'आकृति भर गई।';

  @override
  String get g69Overlap => 'दो टुकड़े एक-दूसरे पर चढ़े हैं।';

  @override
  String get g69Spill => 'एक टुकड़ा आकार से बाहर निकला है।';

  @override
  String get g69DragHint => 'किसी टुकड़े को आकृति पर खींचें।';

  @override
  String get g69BackToTray => 'ट्रे में वापस';

  @override
  String g69Board(Object name, Object covered) {
    return 'बोर्ड, $name आकृति, 32 में से $covered हिस्से ढके';
  }

  @override
  String get g69PieceLarge => 'बड़ा त्रिकोण';

  @override
  String get g69PieceMedium => 'मध्यम त्रिकोण';

  @override
  String get g69PieceSmall => 'छोटा त्रिकोण';

  @override
  String get g69PieceSquare => 'वर्ग';

  @override
  String get g69PieceParallelogram => 'समांतर चतुर्भुज';

  @override
  String get g69Square => 'वर्ग';

  @override
  String get g69Rectangle => 'आयत';

  @override
  String get g69Triangle => 'त्रिकोण';

  @override
  String get g69Parallelogram => 'समांतर चतुर्भुज';

  @override
  String get g69Trapezoid => 'समलंब';

  @override
  String get g69House => 'घर';

  @override
  String get g69Arrow => 'तीर';

  @override
  String get g69Hexagon => 'षट्भुज';

  @override
  String get g69Sailboat => 'पाल वाली नाव';

  @override
  String get g69Tent => 'तंबू';

  @override
  String get g69Steps => 'सीढ़ियाँ';

  @override
  String get g69Bridge => 'पुल';

  @override
  String get g69LetterT => 'अक्षर T';

  @override
  String get g69Boot => 'बूट';

  @override
  String get g69Rocket => 'रॉकेट';

  @override
  String get g69Hourglass => 'रेतघड़ी';

  @override
  String get g69Lamp => 'लैंप';

  @override
  String get g69Chevron => 'शेवरॉन';

  @override
  String get g69Signpost => 'दिशा-सूचक';

  @override
  String get g69Turtle => 'कछुआ';

  @override
  String get g70Objective =>
      'बारहों पेंटोमिनो को आयत में बिठाएँ, बिना खाली जगह और बिना ओवरलैप के।';

  @override
  String get g70Rule1 =>
      'ट्रे से एक टुकड़ा चुनें। बटनों से उसे घुमाएँ या पलटें, फिर बोर्ड पर खींचें या वहाँ टैप करें जहाँ उसका बीच आना चाहिए।';

  @override
  String get g70Rule2 =>
      'बोर्ड पर रखे टुकड़े को वापस उठाने के लिए उस पर टैप करें।';

  @override
  String get g70Rule3 =>
      'हर बोर्ड में ठीक 60 खाने हैं — पाँच-पाँच के बारह टुकड़े।';

  @override
  String get g70Rule4 =>
      'घड़ी आपके पहले टुकड़े से चलती है। हर बोर्ड के लिए आपका सबसे अच्छा समय रखा जाता है।';

  @override
  String get g70Tip1 =>
      'पहले कोने और किनारे भरें; X और U वहाँ मुश्किल से बैठते हैं।';

  @override
  String get g70Tip2 =>
      'बंद खाली जगह जो पाँच खानों का गुणज न हो, कभी नहीं भर सकती — संकेत बता देगा जब आपके टुकड़ों से हल पूरा न हो सके।';

  @override
  String get g70Tip3 => '3×20 के सिर्फ़ दो हल हैं। 6×10 के 2,339 हैं।';

  @override
  String get g70NoAnswer =>
      'ये सारे टुकड़े नहीं रह सकते — कोई हल इन्हें नहीं रखता।';

  @override
  String get commonHintTimeout => 'समय पर कोई संकेत नहीं मिला। फिर कोशिश करें।';

  @override
  String get g70AllFit => 'बारहों टुकड़े फ़िट हो गए।';

  @override
  String get g70TurnHint =>
      'उसे घुमाएँ या पलटें, फिर खींचें या वहाँ टैप करें जहाँ वह जाएगा।';

  @override
  String commonLevelNumber(Object number) {
    return 'स्तर $number';
  }

  @override
  String get commonLevelPrevious => 'पिछला स्तर';

  @override
  String get commonLevelNext => 'अगला स्तर';

  @override
  String get commonRestartDeal => 'यही खेल फिर से शुरू करें';

  @override
  String get commonPar => 'पार';

  @override
  String commonParIs(Object par) {
    return 'पार $par है।';
  }

  @override
  String commonPerfectPar(Object par) {
    return 'एकदम सही हल — पार $par है।';
  }

  @override
  String get commonColorTeal => 'हरा-नीला';

  @override
  String get commonColorIndigo => 'नील';

  @override
  String get commonColorBrown => 'भूरा';

  @override
  String get commonColorSilver => 'चाँदी';

  @override
  String get g71Objective =>
      'तब तक उड़ेलें जब तक हर नली में एक ही रंग न रह जाए।';

  @override
  String get g71Rule1 =>
      'एक नली पर टैप करें, फिर जहाँ उड़ेलना है। ऊपर का रंग उड़ेला जाता है, जितना समा सके।';

  @override
  String get g71Rule2 => 'आप उसी रंग पर या खाली नली में उड़ेल सकते हैं।';

  @override
  String get g71Rule3 => 'पूर्ववत एक चाल वापस लेता है। हर खेल हल हो सकता है।';

  @override
  String get g71Tip1 => 'जितनी देर हो सके एक अतिरिक्त नली खाली रखें।';

  @override
  String get g71Tip2 =>
      'अटक जाएँ तो संकेत बताता है कि स्थिति अब भी हल हो सकती है या नहीं।';

  @override
  String get g71BallNoFit => 'वह गेंद वहाँ नहीं जा सकती।';

  @override
  String get g71PourNoFit => 'वह वहाँ नहीं उड़ेला जा सकता।';

  @override
  String get g71DeadEnd =>
      'यह स्थिति हल नहीं हो सकती — कुछ चालें पूर्ववत करें।';

  @override
  String get g71AllSorted => 'हर नली छँट गई है।';

  @override
  String get g71NoMoves => 'कोई चाल नहीं बची — पूर्ववत करें या फिर शुरू करें।';

  @override
  String get g71TapBallTarget => 'अब वहाँ टैप करें जहाँ ऊपर की गेंद जाएगी।';

  @override
  String get g71TapPourTarget => 'अब वहाँ टैप करें जहाँ उड़ेलना है।';

  @override
  String get g71TapTube =>
      'एक नली पर टैप करें, फिर उस नली पर जिसमें उसका ऊपरी रंग ले जाना है।';

  @override
  String g71SortedIn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count चालों में छँटा',
      one: '$count चाल में छँटा',
    );
    return '$_temp0';
  }

  @override
  String g71Tube(Object number, Object count) {
    return '$count में से नली $number';
  }

  @override
  String g71BottomToTop(Object colours) {
    return 'नीचे से ऊपर: $colours';
  }

  @override
  String get g71Complete => 'पूरी';

  @override
  String get g72Objective =>
      'स्तर दर स्तर, तब तक उड़ेलें जब तक हर नली में एक ही रंग न रह जाए।';

  @override
  String get g72Rule3 =>
      'हर स्तर एक तय पहेली है — शुरू में छह रंग, अंत तक बारह। हर एक हल हो सकती है।';

  @override
  String get g72Tip1 =>
      'जल्दी एक नली को एक रंग से भर दें: इससे बाकी के लिए जगह बनती है।';

  @override
  String get g72Tip2 =>
      'संकेत से जाँचें कि स्थिति अब भी हल हो सकती है या नहीं।';

  @override
  String get g73Objective =>
      'गेंदें तब तक खिसकाएँ जब तक हर नली में एक ही रंग न रह जाए।';

  @override
  String get g73Rule1 =>
      'एक नली पर टैप करें, फिर जहाँ उसकी ऊपरी गेंद जाएगी। एक बार में एक गेंद चलती है।';

  @override
  String get g73Rule2 => 'गेंद उसी रंग की गेंद पर या खाली नली में जा सकती है।';

  @override
  String get g73Tip1 =>
      'एक-एक गेंद खिसकाने में उड़ेलने से ज़्यादा चालें लगती हैं — अतिरिक्त नली भरने से पहले क्रम सोच लें।';

  @override
  String get g74Objective =>
      'खूँटियों से कूदते रहें जब तक एक न बचे — बीच वाले छेद में।';

  @override
  String get g74Rule1 =>
      'एक खूँटी पर टैप करें, फिर दो कदम दूर ऊपर, नीचे, बाएँ या दाएँ खाली छेद पर। जिस खूँटी पर से कूदी, वह हट जाती है।';

  @override
  String get g74Rule2 =>
      'कोई छलाँग न बचे तो खेल ख़त्म। बीच में एक खूँटी सबसे अच्छा अंत है; जितनी कम बचें, उतना अच्छा।';

  @override
  String get g74Rule3 => 'पूर्ववत एक छलाँग वापस लेता है।';

  @override
  String get g74Tip1 => 'बीच से पहले क्रॉस की भुजाएँ खाली करें।';

  @override
  String get g74Tip2 =>
      'किसी भुजा के कोने में अकेली छूटी खूँटियाँ फिर कभी नहीं पहुँची जा सकतीं।';

  @override
  String get g74NoJump => 'उस खूँटी के लिए कोई छलाँग नहीं।';

  @override
  String get g74BadJump => 'खूँटी एक पड़ोसी के ऊपर से खाली छेद में कूदती है।';

  @override
  String get g74DeadEnd =>
      'यह स्थिति पूरी नहीं हो सकती — कुछ छलाँगें पूर्ववत करें।';

  @override
  String get g74HintTimeout =>
      'यहाँ से समय पर कोई संकेत नहीं मिला। पूर्ववत करके फिर कोशिश करें।';

  @override
  String get g74Solved => 'एक खूँटी बची, अंतिम छेद पर।';

  @override
  String get g74NotOnFinish => 'एक खूँटी बची — पर अंतिम छेद पर नहीं।';

  @override
  String g74Stuck(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'कोई छलाँग नहीं बची। $count खूँटियाँ बची हैं।',
      one: 'कोई छलाँग नहीं बची। $count खूँटी बची है।',
    );
    return '$_temp0';
  }

  @override
  String get g74TapHole => 'वहाँ कूदने के लिए किसी चमकते छेद पर टैप करें।';

  @override
  String get g74TapPeg => 'एक खूँटी पर टैप करें, फिर उस छेद पर जहाँ वह कूदेगी।';

  @override
  String get g74Pegs => 'खूँटियाँ';

  @override
  String get g74Jumps => 'छलाँगें';

  @override
  String g74LeftCount(Object count) {
    return '$count बचीं';
  }

  @override
  String get g74SolvedBang => 'हल हो गया!';

  @override
  String g74PegsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count खूँटियाँ बचीं',
      one: '$count खूँटी बची',
    );
    return '$_temp0';
  }

  @override
  String get g74LastPegFinish => 'आख़िरी खूँटी अंतिम छेद पर है।';

  @override
  String get g74UndoTryAnother => 'दूसरा तरीका आज़माने के लिए पूर्ववत करें।';

  @override
  String get g74NextPattern => 'अगला पैटर्न';

  @override
  String get g74PatternPrevious => 'पिछला पैटर्न';

  @override
  String get g74PatternNext => 'अगला पैटर्न';

  @override
  String get g74Peg => 'खूँटी';

  @override
  String get g74FinishHole => 'अंतिम छेद';

  @override
  String get g74CanLand => 'यहाँ उतर सकते हैं';

  @override
  String get g75Objective =>
      'हर पैटर्न को एक खूँटी तक साफ़ करें, हीरे के बीच में।';

  @override
  String get g75Rule2 =>
      'हर स्तर एक अलग पैटर्न से शुरू होता है। बीच का घेरे वाला छेद वह जगह है जहाँ आख़िरी खूँटी खड़ी होनी चाहिए।';

  @override
  String get g75Rule3 =>
      'पूर्ववत एक छलाँग वापस लेता है। हर पैटर्न हल हो सकता है।';

  @override
  String get g75Tip1 =>
      'बाहर से अंदर की ओर चलें: बीच से दूर की खूँटियों को लौटने में सबसे ज़्यादा मदद चाहिए।';

  @override
  String get g75Tip2 =>
      'संकेत यह भी बताता है कि कब कोई स्थिति अब पूरी नहीं हो सकती।';

  @override
  String get g75Cross => 'क्रॉस';

  @override
  String get g75LowCross => 'नीचा क्रॉस';

  @override
  String get g75LongCross => 'लंबा क्रॉस';

  @override
  String get g75Plus => 'प्लस';

  @override
  String get g75Tee => 'टी';

  @override
  String get g75Arrow => 'तीर';

  @override
  String get g75Fountain => 'फव्वारा';

  @override
  String get g75Ring => 'छल्ला';

  @override
  String get g75Pyramid => 'पिरामिड';

  @override
  String get g75Hourglass => 'रेतघड़ी';

  @override
  String get g75Window => 'खिड़की';

  @override
  String get g75Diamond => 'हीरा';

  @override
  String get g75Square => 'वर्ग';

  @override
  String get g76Objective =>
      'दूसरी गाड़ियों को रास्ते से हटाएँ ताकि लाल गाड़ी दाईं ओर के निकास से बाहर जा सके।';

  @override
  String get g76Rule1 => 'गाड़ियाँ सिर्फ़ अपनी लेन में आगे-पीछे खिसकती हैं।';

  @override
  String get g76Rule2 =>
      'गाड़ी खिसकाने के लिए उसे खींचें, या उस पर टैप करके फिर उसकी लेन के किसी खाने पर।';

  @override
  String get g76Rule3 =>
      'एक चाल एक बार खिसकाना है, चाहे जितनी दूर। पार स्तर के लिए ज़रूरी सबसे कम चालें हैं।';

  @override
  String get g76Tip1 =>
      'उल्टा सोचें: लाल गाड़ी को रोकने वाली गाड़ी के हिलने से पहले क्या हिलना ज़रूरी है?';

  @override
  String get g76Tip2 => 'संकेत हमेशा सबसे छोटे हल की पहली चाल बताता है।';

  @override
  String get g76CarBlocked =>
      'उस गाड़ी के आगे रुकावट है। उसे पीछे करें या रास्ता खाली करें।';

  @override
  String get g76BlockNoSlide => 'वह ब्लॉक वहाँ नहीं खिसक सकता।';

  @override
  String get g76WayOut => 'बाहर का रास्ता खुला है!';

  @override
  String get g76LotEmpty => 'पार्किंग खाली है!';

  @override
  String get g76DragCar =>
      'किसी गाड़ी को उसकी लेन में खींचें, या उस पर टैप करके फिर किसी खाने पर।';

  @override
  String get g76DragBlock =>
      'किसी ब्लॉक को उसकी लेन में खींचें, या उस पर टैप करके फिर किसी खाने पर।';

  @override
  String get g76TapLane =>
      'उसे वहाँ खिसकाने के लिए उसकी लेन के किसी खाने पर टैप करें।';

  @override
  String g76TapCar(Object count) {
    return 'गाड़ी को आगे चलाने के लिए उस पर टैप करें, या खींचें। $count बचीं।';
  }

  @override
  String get g76FacingRight => 'दाईं ओर मुँह';

  @override
  String get g76FacingLeft => 'बाईं ओर मुँह';

  @override
  String get g76FacingDown => 'नीचे की ओर मुँह';

  @override
  String get g76FacingUp => 'ऊपर की ओर मुँह';

  @override
  String get g76LyingAcross => 'आड़ा पड़ा';

  @override
  String get g76StandingUp => 'खड़ा';

  @override
  String g76Target(Object letter) {
    return 'लक्ष्य $letter';
  }

  @override
  String g76Vehicle(Object letter) {
    return 'वाहन $letter';
  }

  @override
  String g76FromTo(Object row1, Object col1, Object row2, Object col2) {
    return 'पंक्ति $row1 स्तंभ $col1 से पंक्ति $row2 स्तंभ $col2 तक';
  }

  @override
  String get g77Objective =>
      'लकड़ी के ब्लॉक खिसकाएँ ताकि लाल ब्लॉक दाईं ओर के खाली स्थान से बाहर निकल सके।';

  @override
  String get g77Rule1 =>
      'लेटे ब्लॉक बाएँ-दाएँ खिसकते हैं; खड़े ब्लॉक ऊपर-नीचे।';

  @override
  String get g77Rule2 =>
      'ब्लॉक खिसकाने के लिए उसे खींचें, या उस पर टैप करके फिर उसकी लेन के किसी खाने पर।';

  @override
  String get g77Rule3 =>
      'एक चाल एक बार खिसकाना है, चाहे जितनी दूर। पार किसी स्तर के लिए ज़रूरी सबसे कम चालें हैं।';

  @override
  String get g77Tip1 =>
      'लाल ब्लॉक के रास्ते का ब्लॉक ढूँढें, फिर देखें कि उसे क्या रोक रहा है।';

  @override
  String get g77Tip2 => 'तीस स्तर, दो चालों से पच्चीस तक।';

  @override
  String get g78Objective => 'हर गाड़ी को पार्किंग से बाहर निकालें।';

  @override
  String get g78Rule1 =>
      'गाड़ी आगे की ओर — जिधर उसकी हेडलाइट हैं — तब निकलती है जब किनारे तक कुछ रास्ते में न हो।';

  @override
  String get g78Rule2 =>
      'गाड़ी पर टैप करें ताकि वह जितना हो सके आगे जाए, और रास्ता खुला हो तो बाहर निकल जाए। पीछे करने या लेन में खिसकाने के लिए खींचें।';

  @override
  String get g78Rule3 =>
      'एक चाल एक बार चलाना या खिसकाना है। पार किसी स्तर के लिए ज़रूरी सबसे कम चालें हैं।';

  @override
  String get g78Tip1 =>
      'आगे से रुकी गाड़ी को शायद पीछे होना पड़े ताकि आर-पार जाने वाली गाड़ी निकल सके।';

  @override
  String get g78Tip2 =>
      'खाली लेन की ओर मुँह वाली गाड़ियाँ हमेशा पहले जा सकती हैं।';

  @override
  String get g79Objective =>
      'टुकड़ों को रखें और घुमाएँ ताकि छूते किनारों की हर जोड़ी मेल खाए, और सपाट किनारे पूरे बाहर की ओर हों।';

  @override
  String get g79Rule1 =>
      'टुकड़े को घड़ी की दिशा में चौथाई घुमाने के लिए उस पर टैप करें।';

  @override
  String get g79Rule2 =>
      'दो टुकड़ों की जगह बदलने के लिए एक को दूसरे पर खींचें — या एक को देर तक दबाकर फिर वहाँ टैप करें जहाँ उसे जाना है।';

  @override
  String get g79Rule3 => 'किनारे तब मेल खाते हैं जब उनका रंग और चिह्न एक हो।';

  @override
  String get g79Tip1 =>
      'दो सपाट किनारों वाले टुकड़े कोने हैं; एक सपाट किनारे वाले, किनारे।';

  @override
  String get g79Tip2 => 'पहले किनारा बनाएँ, फिर अंदर की ओर बढ़ें।';

  @override
  String get g79RedCircle => 'लाल गोला';

  @override
  String get g79BlueTriangle => 'नीला त्रिकोण';

  @override
  String get g79YellowSquare => 'पीला वर्ग';

  @override
  String get g79GreenDiamond => 'हरा हीरा';

  @override
  String get g79Flat => 'सपाट';

  @override
  String get g79AllMatch => 'हर किनारा मेल खाता है।';

  @override
  String get g79TapWhere => 'वहाँ टैप करें जहाँ यह टुकड़ा जाना चाहिए।';

  @override
  String g79EdgesWrong(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count किनारे मेल नहीं खाते।',
      one: '$count किनारा मेल नहीं खाता।',
    );
    return '$_temp0';
  }

  @override
  String g79RoughBorder(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count आकार वाले किनारे बाहरी सीमा पर हैं।',
      one: '$count आकार वाला किनारा बाहरी सीमा पर है।',
    );
    return '$_temp0';
  }

  @override
  String get g79TapTurn => 'घुमाने के लिए टैप करें, बदलने के लिए खींचें।';

  @override
  String get g79HideMismatches => 'बेमेल छिपाएँ';

  @override
  String get g79ShowMismatches => 'बेमेल दिखाएँ';

  @override
  String get g79PlacePiece => 'एक टुकड़ा रखें';

  @override
  String g79PieceEdges(Object north, Object east, Object south, Object west) {
    return 'टुकड़ा: उत्तर $north, पूर्व $east, दक्षिण $south, पश्चिम $west';
  }

  @override
  String get g79PickedUp => 'उठाया गया';

  @override
  String get g80Objective => 'दर्पण रखें ताकि लेज़र हर लक्ष्य से होकर गुज़रे।';

  @override
  String get g80Rule1 =>
      'दर्पण रखने के लिए खाली खाने पर टैप करें; घुमाने के लिए फिर टैप करें, और हटाने के लिए तीसरी बार।';

  @override
  String get g80Rule2 =>
      'हर स्तर उतने ही दर्पण देता है जितने ज़रूरी हैं — ज़्यादा नहीं।';

  @override
  String get g80Rule3 =>
      'दीवारें किरण रोकती हैं। धूसर दर्पण स्थिर हैं। लक्ष्य किरण को गुज़रने देते हैं।';

  @override
  String get g80Tip1 => 'आख़िरी लक्ष्य से किरण को उल्टा ट्रेस करें।';

  @override
  String get g80Tip2 => 'एक स्थिर दर्पण आपका एक दर्पण बचा सकता है।';

  @override
  String get g80NoMirrors =>
      'कोई दर्पण नहीं बचा — रखे हुए किसी दर्पण को हटाएँ।';

  @override
  String get g80AllLit => 'हर लक्ष्य रोशन है।';

  @override
  String g80TargetsLit(num all, Object lit) {
    String _temp0 = intl.Intl.pluralLogic(
      all,
      locale: localeName,
      other: '$all में से $lit लक्ष्य रोशन।',
      one: '$all में से $lit लक्ष्य रोशन।',
    );
    return '$_temp0';
  }

  @override
  String get g80Mirrors => 'दर्पण';

  @override
  String get g80Lit => 'रोशन';

  @override
  String get g80Target => 'लक्ष्य';

  @override
  String get g80TargetLit => 'रोशन';

  @override
  String get g80YourMirror => 'आपका दर्पण';

  @override
  String get g80FixedMirror => 'स्थिर दर्पण';

  @override
  String get commonRestartPuzzle => 'यह पहेली फिर से शुरू करें';

  @override
  String commonRowNumber(Object number) {
    return 'पंक्ति $number';
  }

  @override
  String get commonColorAmber => 'अंबर';

  @override
  String get g81Objective =>
      'जितने कम लेज़र हो सकें, उनसे डिब्बे में छिपे दर्पण खोजें।';

  @override
  String get g81Rule1 =>
      'लेज़र छोड़ने के लिए किनारे के किसी पोर्ट पर टैप करें। जहाँ से वह घुसा और जहाँ से निकला, दोनों पर एक ही संख्या लगती है।';

  @override
  String get g81Rule2 =>
      'दर्पण का निशान लगाने के लिए खाने पर टैप करें: / फिर \\ फिर कुछ नहीं।';

  @override
  String get g81Rule3 =>
      'जब लगे कि सब मिल गए, तब जाँचें दबाएँ। आप सही हैं अगर हर लेज़र आपके डिब्बे से वैसे ही निकले जैसे असली से। ग़लत जाँच की कीमत 5 है।';

  @override
  String get g81Tip1 =>
      'जो लेज़र जहाँ से घुसा उसके ठीक सामने से निकले, वह किसी दर्पण से नहीं टकराया।';

  @override
  String get g81Tip2 =>
      'स्कोर = छोड़े गए लेज़र + ग़लत जाँचें — जितना कम, उतना अच्छा।';

  @override
  String get g81Top => 'ऊपर';

  @override
  String get g81Right => 'दाएँ';

  @override
  String get g81Bottom => 'नीचे';

  @override
  String get g81Left => 'बाएँ';

  @override
  String get g81AlreadyFired =>
      'पहले ही छोड़ा जा चुका — वह लेज़र जो बता सकता था, बता चुका।';

  @override
  String g81NotYet(num count, Object cost) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'अभी नहीं: $count लेज़र अलग तरह निकलेंगे। इसकी कीमत $cost।',
      one: 'अभी नहीं: $count लेज़र अलग तरह निकलेगा। इसकी कीमत $cost।',
    );
    return '$_temp0';
  }

  @override
  String get g81FoundThem => 'आपने उन्हें खोज लिया।';

  @override
  String get g81TapPort =>
      'लेज़र छोड़ने के लिए किनारे के किसी पोर्ट पर टैप करें।';

  @override
  String g81MirrorsMarked(Object marked, Object total) {
    return '$total में से $marked दर्पण चिह्नित।';
  }

  @override
  String get g81RestartBox => 'यह डिब्बा फिर से शुरू करें';

  @override
  String get g81Lasers => 'लेज़र';

  @override
  String g81FoundScore(Object score) {
    return '$score स्कोर के साथ मिल गए';
  }

  @override
  String g81LasersCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count लेज़र',
      one: '$count लेज़र',
    );
    return '$_temp0';
  }

  @override
  String g81WrongChecks(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ग़लत जाँचें',
      one: '$count ग़लत जाँच',
    );
    return '$_temp0';
  }

  @override
  String get g81NewBox => 'नया डिब्बा';

  @override
  String get commonCheck => 'जाँचें';

  @override
  String get g81ShowMirror => 'एक दर्पण दिखाएँ';

  @override
  String g81Port(Object side, Object number) {
    return 'पोर्ट $side $number';
  }

  @override
  String get g81Fire => 'छोड़ें';

  @override
  String g81Shot(Object label) {
    return 'शॉट $label';
  }

  @override
  String get g81Mirror => 'दर्पण';

  @override
  String get g81Marked => 'चिह्नित';

  @override
  String get g82Objective =>
      'संख्याएँ काटें ताकि हर पंक्ति और स्तंभ में बची संख्याओं का जोड़ बगल वाले संकेत के बराबर हो — किसी पंक्ति या स्तंभ में कोई अंक दो बार न हो।';

  @override
  String get g82Rule1 =>
      'संख्या काटने के लिए उस पर टैप करें; वापस लाने के लिए फिर टैप करें।';

  @override
  String get g82Rule2 =>
      'जो संख्या पक्का रहेगी, उसे घेरने के लिए देर तक दबाएँ।';

  @override
  String get g82Rule3 =>
      'दाईं ओर का संकेत पंक्ति का लक्ष्य है; नीचे वाला स्तंभ का। हर पहेली का ठीक एक हल है।';

  @override
  String get g82Tip1 => 'एक पंक्ति में दो बराबर अंक: कम से कम एक हटेगा।';

  @override
  String get g82Tip2 =>
      'जिस पंक्ति की संख्याओं का जोड़ पहले से संकेत के बराबर है, वह सब रखती है।';

  @override
  String get g82AllMet => 'हर जोड़ पूरा, कोई दोहराव नहीं।';

  @override
  String g82Repeats(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'पूरी हो चुकी पंक्ति या स्तंभ में $count संख्याएँ दोहराई गई हैं।',
      one: 'पूरी हो चुकी पंक्ति या स्तंभ में $count संख्या दोहराई गई है।',
    );
    return '$_temp0';
  }

  @override
  String g82SumsMet(Object met, Object total) {
    return '$total में से $met जोड़ पूरे।';
  }

  @override
  String get g82HideRepeats => 'दोहराव छिपाएँ';

  @override
  String get g82ShowRepeats => 'दोहराव दिखाएँ';

  @override
  String g82Clue(Object what, Object target, Object sum) {
    return '$what, लक्ष्य $target, अभी $sum';
  }

  @override
  String get g82CrossedOut => 'कटा हुआ';

  @override
  String get g82Circled => 'घेरा हुआ';

  @override
  String get g82RepeatsLine => 'पूरी हो चुकी रेखा में दोहराया';

  @override
  String get g83Objective =>
      'ग्रिड भरें ताकि हर पंक्ति, हर स्तंभ और हर घिरे क्षेत्र में हर अंक एक बार हो।';

  @override
  String get g83Rule1 =>
      'क्षेत्र अनियमित हैं: हर एक मोटी रेखा से घिरा है और उसमें उतने खाने हैं जितनी ग्रिड की चौड़ाई।';

  @override
  String get g83Rule2 =>
      'एक खाने पर, फिर एक अंक पर टैप करें। नियम तोड़ने वाले अंक लाल हो जाते हैं।';

  @override
  String get g83Rule3 => 'हर पहेली का ठीक एक हल है।';

  @override
  String get g83Tip1 =>
      'जो क्षेत्र किसी पंक्ति या स्तंभ में घुसते हैं, वे किसी अंक को उसके बाहर वाले हिस्से में तय कर सकते हैं।';

  @override
  String get g83ClearDigits => 'मेरे अंक मिटाएँ';

  @override
  String get g83Empty => 'ख़ाली';

  @override
  String get g83Dealing => 'पहेली बन रही है…';

  @override
  String g83InCage(Object count, Object sum) {
    return '$count खानों के पिंजरे में, जोड़ $sum';
  }

  @override
  String g83ArrowCircle(Object count) {
    return '$count खानों वाले तीर का गोला';
  }

  @override
  String get g83OnArrow => 'तीर पर';

  @override
  String get g84Objective =>
      'ग्रिड भरें ताकि हर पंक्ति, स्तंभ और बॉक्स में हर अंक एक बार हो — और हर तीर के अंकों का जोड़ उसके गोले के अंक के बराबर हो।';

  @override
  String get g84Rule1 =>
      'तीर एक गोले से शुरू होता है। उसके डंडे पर के खानों का जोड़ गोले के अंक के बराबर है; वे दोहरा सकते हैं अगर एक ही पंक्ति, स्तंभ या बॉक्स में न हों।';

  @override
  String get g84Tip1 =>
      'गोला हमेशा अपने तीर के किसी भी एक अंक से बड़ा होता है।';

  @override
  String get g84Tip2 =>
      '1–9 ग्रिड पर दो खानों वाले तीर के गोले में कभी 1 या 2 नहीं हो सकता।';

  @override
  String get g85Objective =>
      'ग्रिड भरें ताकि हर पंक्ति, स्तंभ और बॉक्स में हर अंक एक बार हो — और हर बिंदीदार पिंजरे के अंकों का जोड़ उसके कोने की छोटी संख्या के बराबर हो।';

  @override
  String get g85Rule1 => 'पिंजरे के अंदर कोई अंक नहीं दोहराता।';

  @override
  String get g85Rule3 =>
      'हर पहेली का ठीक एक हल है, अक्सर बिना दिए गए अंकों के।';

  @override
  String get g85Tip1 =>
      'हर पंक्ति, स्तंभ और बॉक्स का जोड़ एक ही है: 6×6 पर 21, 9×9 पर 45।';

  @override
  String get g85Tip2 =>
      '3 वाले दो खानों के पिंजरे में सिर्फ़ 1 और 2 आ सकते हैं।';

  @override
  String get g86Objective =>
      'N×N बोर्ड पर N रानियाँ ऐसे रखें कि कोई दो एक ही पंक्ति, स्तंभ या विकर्ण में न हों — फिर बाकी सभी तरीके खोजें।';

  @override
  String get g86Rule1 =>
      'रानी रखने के लिए खाने पर टैप करें; हटाने के लिए फिर टैप करें।';

  @override
  String get g86Rule2 =>
      'एक-दूसरे पर हमला करने वाली रानियाँ लाल हो जाती हैं। छायांकित खाने हमले में हैं।';

  @override
  String get g86Rule3 =>
      'हर आकार के हलों की संख्या तय है: 4×4 पर 2, 8×8 पर 92। आपका खोजा हर हल सहेजा जाता है।';

  @override
  String get g86Tip1 =>
      'हर पंक्ति और हर स्तंभ में एक रानी — ऊपर की पंक्ति से शुरू कर नीचे आएँ।';

  @override
  String get g86Tip2 => 'कोने की रानी पूरा एक विकर्ण रोक देती है।';

  @override
  String get g86HintSolved =>
      'संकेत से हल हुआ — आपके संग्रह में नहीं जोड़ा गया।';

  @override
  String get g86FoundBefore =>
      'यह हल आप पहले खोज चुके हैं। बोर्ड साफ़ करें और दूसरा आज़माएँ।';

  @override
  String get g86NoAnswer => 'कोई भी हल इन रानियों को नहीं रखता — एक हटाएँ।';

  @override
  String get g86NoAttack => 'कोई रानी किसी दूसरी पर हमला नहीं करती।';

  @override
  String g86UnderAttack(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count रानियाँ हमले में हैं।',
      one: '$count रानी हमले में है।',
    );
    return '$_temp0';
  }

  @override
  String g86LeftToPlace(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count रानियाँ रखनी बाकी।',
      one: '$count रानी रखनी बाकी।',
    );
    return '$_temp0';
  }

  @override
  String get g86HideAttacked => 'हमले वाले खाने छिपाएँ';

  @override
  String get g86ShowAttacked => 'हमले वाले खाने दिखाएँ';

  @override
  String get g86Queens => 'रानियाँ';

  @override
  String get g86NewAnswer => 'एक नया हल!';

  @override
  String g86AllFound(Object total, Object size) {
    return 'आपने $size×$size के सभी $total हल खोज लिए।';
  }

  @override
  String g86FoundOf(Object found, Object total, Object size) {
    return '$size×$size के $total में से $found मिले।';
  }

  @override
  String get g86FindAnother => 'दूसरा खोजें';

  @override
  String get g86Clear => 'साफ़ करें';

  @override
  String get g86Queen => 'रानी';

  @override
  String get g86UnderAttackState => 'हमले में';

  @override
  String get g86Attacked => 'हमले की ज़द में';

  @override
  String get g87Objective =>
      'घोड़े को ऐसे चलाएँ कि वह बोर्ड के हर खाने पर ठीक एक बार पहुँचे।';

  @override
  String get g87Rule1 =>
      'शुरू करने के लिए किसी खाने पर टैप कर घोड़ा रखें। 5×5 पर सिर्फ़ चिह्नित खानों से यात्रा शुरू हो सकती है।';

  @override
  String get g87Rule2 =>
      'फिर किसी हाइलाइट खाने पर टैप करें: घोड़ा एक ओर दो खाने और दूसरी ओर एक खाना चलता है।';

  @override
  String get g87Rule3 =>
      'पूर्ववत एक चाल वापस लेता है। संख्या बताती है कि हर खाने पर कब गए।';

  @override
  String get g87Tip1 => 'पहले कम निकास वाले खानों पर जाएँ — कोने और किनारे।';

  @override
  String get g87Tip2 =>
      'हमेशा उस खाने पर जाना जहाँ से सबसे कम आगे की चालें हों, लगभग हमेशा यात्रा पूरी करा देता है।';

  @override
  String get g87NoStart =>
      'वहाँ से कोई यात्रा शुरू नहीं हो सकती — चिह्नित खाना चुनें।';

  @override
  String get g87BadMove =>
      'घोड़ा एक ओर दो और दूसरी ओर एक खाना चलता है, ऐसे खाने पर जहाँ अभी नहीं गए।';

  @override
  String get g87TapMarked => 'शुरू करने के लिए चिह्नित खाने पर टैप करें।';

  @override
  String get g87NoTourQuick =>
      'यहाँ से जल्दी कोई यात्रा नहीं मिली — पूर्ववत करके देखें।';

  @override
  String get g87NoTourFinish =>
      'यहाँ से कोई यात्रा पूरी नहीं हो सकती — कुछ चालें पूर्ववत करें।';

  @override
  String get g87AllVisited => 'हर खाने पर पहुँच गए!';

  @override
  String get g87TapPlace => 'घोड़ा रखने के लिए किसी खाने पर टैप करें।';

  @override
  String g87StuckAfter(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count खानों के बाद कोई चाल नहीं — दूसरा रास्ता आज़माने के लिए पूर्ववत करें।',
      one:
          '$count खाने के बाद कोई चाल नहीं — दूसरा रास्ता आज़माने के लिए पूर्ववत करें।',
    );
    return '$_temp0';
  }

  @override
  String g87SquaresLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count खाने बाकी।',
      one: '$count खाना बाकी।',
    );
    return '$_temp0';
  }

  @override
  String get g87Visited => 'देखे गए';

  @override
  String get g87FullTour => 'पूरी यात्रा!';

  @override
  String g87StuckBanner(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count खानों के बाद अटक गए',
      one: '$count खाने के बाद अटक गए',
    );
    return '$_temp0';
  }

  @override
  String g87AllSquares(Object count) {
    return 'सभी $count खाने, हर एक एक बार।';
  }

  @override
  String get g87UndoAnother => 'दूसरा रास्ता खोजने के लिए पूर्ववत करें।';

  @override
  String g87Knight(Object move) {
    return 'घोड़ा, चाल $move';
  }

  @override
  String g87VisitedOn(Object move) {
    return 'चाल $move पर देखा गया';
  }

  @override
  String get g87NotVisited => 'नहीं देखा गया';

  @override
  String get g87CanJump => 'घोड़ा यहाँ कूद सकता है';

  @override
  String get g87CanStart => 'यहाँ से यात्रा शुरू हो सकती है';

  @override
  String get g88Objective =>
      'हर देश में रंग भरें ताकि सीमा साझा करने वाले कोई दो देश एक रंग के न हों।';

  @override
  String get g88Rule1 =>
      'नीचे से रंग चुनें, फिर देश पर टैप कर रंग भरें। मिटाने के लिए उसी रंग से फिर टैप करें या रबड़ इस्तेमाल करें।';

  @override
  String get g88Rule2 =>
      'जो देश केवल कोने पर मिलते हैं, उनकी सीमा साझा नहीं है।';

  @override
  String get g88Rule3 =>
      'बिंदु वाले देश पहले से रंगे हैं और बदल नहीं सकते। इनसे ठीक एक हल बनता है।';

  @override
  String get g88Rule4 => 'एक रंग के दो देशों के बीच की सीमा लाल हो जाती है।';

  @override
  String get g88Tip1 =>
      'ऐसा देश खोजें जिसके पड़ोसियों में पहले से तीन रंग हों: उसे चौथा रंग लेना होगा।';

  @override
  String get g88Tip2 =>
      'हर रंग का अपना निशान है, ताकि रंग देखे बिना भी पहचाने जा सकें।';

  @override
  String g88ColouredIn(Object time) {
    return '$time में रंगा';
  }

  @override
  String g88Countries(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count देश',
      one: '$count देश',
    );
    return '$_temp0';
  }

  @override
  String get g88NewMap => 'नया नक्शा';

  @override
  String get g88AllColoured => 'हर देश रंग गया!';

  @override
  String g88Clashes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count देशों का रंग पड़ोसी जैसा है।',
      one: '$count देश का रंग पड़ोसी जैसा है।',
    );
    return '$_temp0';
  }

  @override
  String get g88PickColour => 'रंग चुनें, फिर किसी देश पर टैप करें।';

  @override
  String g88Paint(Object colour) {
    return '$colour से रंगें';
  }

  @override
  String get g88Eraser => 'रबड़';

  @override
  String g88Country(Object number) {
    return 'देश $number';
  }

  @override
  String get g88Uncoloured => 'बिना रंग';

  @override
  String g88Borders(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count देशों से सीमा',
      one: '$count देश से सीमा',
    );
    return '$_temp0';
  }

  @override
  String get g88Clash => 'पड़ोसी जैसा रंग';

  @override
  String get g89Objective => 'कलम उठाए बिना हर रेखा पर ठीक एक बार चलें।';

  @override
  String get g89Rule1 =>
      'कलम रखने के लिए बिंदु छुएँ, फिर रेखाओं पर खींचें — या घेरे वाले बिंदुओं पर एक-एक कर टैप करें।';

  @override
  String get g89Rule2 =>
      'हर रेखा एक ही बार खींची जा सकती है। पूर्ववत आख़िरी रेखा वापस लेता है।';

  @override
  String get g89Rule3 =>
      'अगर बाकी रेखाएँ अब सब नहीं खींची जा सकतीं, तो तुरंत बताया जाता है।';

  @override
  String get g89Tip1 =>
      'हर बिंदु पर रेखाएँ गिनें। अगर दो बिंदुओं पर विषम संख्या हो, तो उनमें से एक से शुरू करें — चित्र दूसरे पर ख़त्म होगा।';

  @override
  String get g89Tip2 =>
      'उस रेखा पर जाने से बचें जो अभी न खींची गई रेखाओं तक लौटने का अकेला रास्ता है।';

  @override
  String get g89AllDrawn => 'हर रेखा खिंच गई!';

  @override
  String get g89TouchDot => 'कलम रखने के लिए किसी बिंदु को छुएँ।';

  @override
  String get g89Stuck => 'इस बिंदु से कोई रेखा नहीं बची — पूर्ववत करें।';

  @override
  String get g89CannotFinish =>
      'बाकी रेखाएँ अब सब नहीं खींची जा सकतीं — पूर्ववत करें।';

  @override
  String g89LinesLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count रेखाएँ बाकी।',
      one: '$count रेखा बाकी।',
    );
    return '$_temp0';
  }

  @override
  String get g89RestartDrawing => 'यह चित्र फिर से शुरू करें';

  @override
  String get g89Lines => 'रेखाएँ';

  @override
  String g89DrawnIn(Object time) {
    return '$time में बना';
  }

  @override
  String get g89NewDrawing => 'नया चित्र';

  @override
  String g89LinesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count रेखाएँ',
      one: '$count रेखा',
    );
    return '$_temp0';
  }

  @override
  String commonDot(Object number) {
    return 'बिंदु $number';
  }

  @override
  String g89LinesLeftOf(num total, Object left) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total में से $left रेखाएँ बाकी',
      one: '$total में से $left रेखा बाकी',
    );
    return '$_temp0';
  }

  @override
  String get g89PenHere => 'कलम यहाँ';

  @override
  String get g89CanDraw => 'यहाँ तक खींच सकते हैं';

  @override
  String get g90Objective =>
      'गड्डी ख़त्म होने तक जितनी जल्दी हो सके तिकड़ियाँ खोजें।';

  @override
  String get g90Rule1 =>
      'हर कार्ड की चार विशेषताएँ हैं: कितने निशान, उनका रंग, आकार और भराव।';

  @override
  String get g90Rule2 =>
      'तीन कार्ड तिकड़ी हैं जब हर विशेषता तीनों में एक जैसी हो, या तीनों में अलग-अलग।';

  @override
  String get g90Rule3 =>
      'तीन कार्ड पर टैप करें। तिकड़ी हटकर बदल दी जाती है; वरना बताया जाता है कि कौन-सी विशेषता उसे तोड़ती है।';

  @override
  String get g90Rule4 =>
      'जब मेज़ पर कोई तिकड़ी न हो, तो तीन और कार्ड बाँटे जाते हैं।';

  @override
  String get g90Tip1 =>
      'किन्हीं दो कार्डों को पूरा करने वाला ठीक एक कार्ड होता है। दो चुनें, तीसरा सोचें, फिर उसे खोजें।';

  @override
  String get g90Tip2 =>
      'संकेत किसी तिकड़ी के दो कार्ड चुन देता है, पर तब समय दर्ज नहीं होता।';

  @override
  String g90Circles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count गोले',
      one: '$count गोला',
    );
    return '$_temp0';
  }

  @override
  String g90Triangles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count त्रिभुज',
      one: '$count त्रिभुज',
    );
    return '$_temp0';
  }

  @override
  String g90Squares(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count वर्ग',
      one: '$count वर्ग',
    );
    return '$_temp0';
  }

  @override
  String get g90Blue => 'नीला';

  @override
  String get g90Amber => 'अंबर';

  @override
  String get g90Pink => 'गुलाबी';

  @override
  String get g90Solid => 'भरा हुआ';

  @override
  String get g90Striped => 'धारीदार';

  @override
  String get g90Outlined => 'केवल रूपरेखा';

  @override
  String get g90FeatCount => 'संख्या';

  @override
  String get g90FeatColour => 'रंग';

  @override
  String get g90FeatShape => 'आकार';

  @override
  String get g90FeatFill => 'भराव';

  @override
  String g90NotTriple(Object features) {
    return 'तिकड़ी नहीं — न सब एक जैसे, न सब अलग: $features।';
  }

  @override
  String get g90Triple => 'तिकड़ी!';

  @override
  String get g90CardsAdded => 'मेज़ पर कोई तिकड़ी नहीं — 3 कार्ड जोड़े गए।';

  @override
  String get g90HintPicked => 'किसी तिकड़ी के दो कार्ड चुने गए — तीसरा खोजें।';

  @override
  String g90DeckCleared(Object time) {
    return '$time में गड्डी ख़त्म';
  }

  @override
  String g90TriplesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count तिकड़ियाँ',
      one: '$count तिकड़ी',
    );
    return '$_temp0';
  }

  @override
  String g90MissesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count चूकें',
      one: '$count चूक',
    );
    return '$_temp0';
  }

  @override
  String g90DeckLine(Object deck, Object misses) {
    return 'गड्डी: $deck  ·  चूकें: $misses';
  }

  @override
  String get g90TapThree => 'तिकड़ी बनाने वाले तीन कार्ड पर टैप करें।';

  @override
  String g90Card(Object number) {
    return 'कार्ड $number';
  }

  @override
  String get commonPicked => 'चुना गया';

  @override
  String get g93Objective =>
      'पाँच संख्याओं के पीछे का नियम समझें और छठी बताएँ।';

  @override
  String get g93Rule1 =>
      'कीपैड पर अपना उत्तर लिखें और जाँचें दबाएँ। आपके पास दो कोशिशें हैं।';

  @override
  String get g93Rule2 =>
      'खेल जिन 50 तरह के अनुक्रम जानता है, उनमें हर प्रश्न का ठीक एक उत्तर है; नियम बाद में दिखाया जाता है।';

  @override
  String get g93Rule3 =>
      'लगातार सही उत्तरों से सिलसिला बनता है। ग़लत उत्तर, हार मानना या छोड़ना उसे तोड़ देता है; संकेत के बाद सही उत्तर उसे बनाए रखता है पर बढ़ाता नहीं।';

  @override
  String get g93Tip1 =>
      'संख्याओं के बीच के अंतर देखें। अगर अंतर बदलते हैं, तो अंतरों के बीच के अंतर देखें।';

  @override
  String get g93Tip2 =>
      'अगर संख्याएँ बहुत तेज़ी से बढ़ें, तो हर एक को पिछली से भाग देकर देखें।';

  @override
  String get g93Tip3 => 'संकेत आपको अंतर दिखाता है।';

  @override
  String g93NotValue(Object value) {
    return '$value नहीं — एक और कोशिश।';
  }

  @override
  String get g93Tries => 'कोशिशें';

  @override
  String g93SeqLabel(Object terms) {
    return 'अनुक्रम $terms, आगे क्या?';
  }

  @override
  String g93YourAnswer(Object answer) {
    return 'आपका उत्तर $answer';
  }

  @override
  String g93Gaps(Object gaps) {
    return 'अंतर: $gaps';
  }

  @override
  String get g93NextSequence => 'अगला अनुक्रम';

  @override
  String get g93GiveUp => 'हार मानें';

  @override
  String get g93RightHint => 'सही — संकेत के साथ।';

  @override
  String g93AnswerIs(Object answer) {
    return 'उत्तर $answer है।';
  }

  @override
  String g93SeqAdd(Object a) {
    return 'हर बार $a जोड़ें।';
  }

  @override
  String g93SeqTakeAway(Object a) {
    return 'हर बार $a घटाएँ।';
  }

  @override
  String get g93SeqDoubleEach => 'हर बार दोगुना करें।';

  @override
  String get g93SeqTriple => 'हर बार 3 से गुणा करें।';

  @override
  String get g93SeqTimesTen => 'हर बार 10 से गुणा करें।';

  @override
  String get g93SeqHalve => 'हर बार आधा करें।';

  @override
  String get g93SeqSquares => 'वर्ग संख्याएँ: n × n।';

  @override
  String g93SeqTwoSteps(Object a, Object b) {
    return 'बारी-बारी से $a, फिर $b जोड़ें।';
  }

  @override
  String get g93SeqEachTwice => 'हर संख्या दो बार, बढ़ते क्रम में।';

  @override
  String get g93SeqTriangles => 'त्रिकोणीय संख्याएँ: हर बार एक ज़्यादा जोड़ें।';

  @override
  String get g93SeqCubes => 'घन संख्याएँ: n × n × n।';

  @override
  String get g93SeqAddTwoBefore => 'पिछली दो संख्याएँ जोड़ें।';

  @override
  String get g93SeqTimesFour => 'हर बार 4 से गुणा करें।';

  @override
  String get g93SeqTimesFive => 'हर बार 5 से गुणा करें।';

  @override
  String g93SeqStepGrowsOne(Object a, Object b, Object c) {
    return '$a जोड़ें, फिर $b, फिर $c: कदम 1 बढ़ता है।';
  }

  @override
  String g93SeqStepGrowsMore(Object a, Object b, Object c, Object k) {
    return '$a जोड़ें, फिर $b, फिर $c: कदम $k बढ़ता है।';
  }

  @override
  String g93SeqSquaresPlus(Object a) {
    return 'वर्ग संख्याएँ जमा $a।';
  }

  @override
  String get g93SeqSquaresMinusOne => 'वर्ग संख्याएँ घटा 1।';

  @override
  String g93SeqDoubleAdd(Object a) {
    return 'दोगुना करें, फिर $a जोड़ें।';
  }

  @override
  String g93SeqDoubleTakeAway(Object a) {
    return 'दोगुना करें, फिर $a घटाएँ।';
  }

  @override
  String g93SeqTripleTakeAway(Object a) {
    return '3 से गुणा करें, फिर $a घटाएँ।';
  }

  @override
  String get g93SeqPrimes => 'अभाज्य संख्याएँ।';

  @override
  String get g93SeqOblong => 'n × (n + 1): 1 × 2, 2 × 3, 3 × 4, इसी तरह आगे।';

  @override
  String g93SeqStepDoubles(Object a, Object b, Object c) {
    return '$a जोड़ें, फिर $b, फिर $c: कदम दोगुना होता है।';
  }

  @override
  String get g93SeqOddSquares => 'विषम संख्याओं के वर्ग।';

  @override
  String get g93SeqSquaresDown => 'वर्ग संख्याएँ, घटते क्रम में।';

  @override
  String g93SeqUpDown(Object a, Object b) {
    return 'बारी-बारी से $a जोड़ें, फिर $b घटाएँ।';
  }

  @override
  String g93SeqTwoSequences(Object a, Object b) {
    return 'दो अनुक्रम बारी-बारी से आते हैं: एक में $a जुड़ता है, दूसरे में $b।';
  }

  @override
  String get g93SeqPowersMinusOne => '2, 4, 8, 16 वगैरह से एक कम।';

  @override
  String g93SeqDoubleAddTurn(Object a) {
    return 'बारी-बारी से दोगुना करें, फिर $a जोड़ें।';
  }

  @override
  String get g93SeqTimesOneMore => '2 से गुणा करें, फिर 3, फिर 4, इसी तरह आगे।';

  @override
  String get g93SeqAddThreeBefore => 'पिछली तीन संख्याएँ जोड़ें।';

  @override
  String get g93SeqDoubleAddBefore =>
      'आख़िरी संख्या दोगुनी करें और उससे पहले वाली जोड़ें।';

  @override
  String get g93SeqStepsSquares =>
      '1 जोड़ें, फिर 4, फिर 9, फिर 16: वर्ग संख्याएँ।';

  @override
  String get g93SeqStepsPrimes =>
      '2 जोड़ें, फिर 3, फिर 5, फिर 7: अभाज्य संख्याएँ।';

  @override
  String get g93SeqTetrahedral =>
      'क्रम से त्रिकोणीय संख्याएँ 1, 3, 6, 10 … जोड़ें।';

  @override
  String get g93SeqCubesPlusOne => 'घन संख्याएँ जमा 1।';

  @override
  String get g93SeqCentredSquares => '4 जोड़ें, फिर 8, फिर 12: कदम 4 बढ़ता है।';

  @override
  String get g93SeqPowersPlusN => '2ⁿ + n: दो की घात जमा उसका स्थान।';

  @override
  String get g93SeqCollatz =>
      'सम संख्या को आधा करें; विषम को 3 से गुणा कर 1 जोड़ें।';

  @override
  String get g93SeqAddDigits => 'संख्या में उसके अपने अंक जोड़ें।';

  @override
  String g93SeqOneMoreDigit(Object a) {
    return 'अंत में एक और $a लिखें।';
  }

  @override
  String get g93SeqNextDigit => 'अंत में अगला अंक लिखें।';

  @override
  String get g93SeqTimesMinusTwo => 'हर बार −2 से गुणा करें।';

  @override
  String g93SeqTakeAwayMore(Object a, Object b, Object c) {
    return '$a घटाएँ, फिर $b, फिर $c: हर बार एक ज़्यादा।';
  }

  @override
  String get g93SeqDivideThree => 'हर बार 3 से भाग दें।';

  @override
  String get g93SeqTimesTwoThree => 'बारी-बारी से 2, फिर 3 से गुणा करें।';

  @override
  String get g93SeqPrimeSquares => 'अभाज्य संख्याओं के वर्ग।';

  @override
  String get g93SeqSumBefore =>
      'हर संख्या अपने से पहले की सभी संख्याओं का जोड़ है।';

  @override
  String g93SeqAddDouble(Object a) {
    return 'बारी-बारी से $a जोड़ें, फिर दोगुना करें।';
  }

  @override
  String get commonOpAdd => 'जोड़ें';

  @override
  String get commonOpSubtract => 'घटाएँ';

  @override
  String get commonOpMultiply => 'गुणा करें';

  @override
  String get commonOpDivide => 'भाग दें';

  @override
  String commonPlace(Object number) {
    return 'स्थान $number';
  }

  @override
  String get commonUsed => 'इस्तेमाल हो चुका';

  @override
  String commonMadeFrom(Object expression) {
    return '$expression से बना';
  }

  @override
  String get commonRound => 'राउंड';

  @override
  String commonPoints(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count अंक',
      one: '$count अंक',
    );
    return '$_temp0';
  }

  @override
  String get commonNextRound => 'अगला राउंड';

  @override
  String get commonRight => 'सही!';

  @override
  String get commonMinus => 'ऋण';

  @override
  String get commonLives => 'जानें';

  @override
  String get commonOutOfLives => 'जानें ख़त्म';

  @override
  String commonRightCount(Object count) {
    return '$count सही';
  }

  @override
  String get commonNewRun => 'नया दौर';

  @override
  String get commonYourPick => 'आपका चुनाव';

  @override
  String commonSecondsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सेकंड',
      one: '$count सेकंड',
    );
    return '$_temp0';
  }

  @override
  String get g91Objective =>
      'चारों संख्याओं को एक-एक बार + − × ÷ के साथ इस्तेमाल कर 24 बनाएँ।';

  @override
  String get g91Rule1 =>
      'एक संख्या, फिर संक्रिया, फिर दूसरी संख्या पर टैप करें: दोनों अपने परिणाम में बदल जाती हैं, दूसरी संख्या की जगह पर।';

  @override
  String get g91Rule2 =>
      'तब तक करते रहें जब तक एक संख्या न बचे। अगर वह 24 है, आप जीते।';

  @override
  String get g91Rule3 => 'भाग सटीक है — 8/3 जैसी भिन्न बनी रहती हैं।';

  @override
  String get g91Rule4 =>
      'पूर्ववत एक कदम वापस लेता है। हर बँटवारा हल हो सकता है।';

  @override
  String get g91Rule5 =>
      'लगातार हल करके सिलसिला बनाएँ। संकेत, उत्तर देखना या छोड़ना सिलसिला तोड़ देता है।';

  @override
  String get g91Tip1 =>
      'ऐसी दो संख्याएँ खोजें जो मिलकर 24 बनाएँ — 3 और 8, 4 और 6, 2 और 12 — और बाकी से उनमें से एक बनाएँ।';

  @override
  String get g91Tip2 =>
      'कठिन बँटवारों में बीच में भिन्न चाहिए, या उनके हल बहुत कम होते हैं।';

  @override
  String get g91DivZero => 'शून्य से भाग नहीं दे सकते।';

  @override
  String g91NotTwentyFour(Object value) {
    return 'इससे $value बना, 24 नहीं — पूर्ववत करें और फिर कोशिश करें।';
  }

  @override
  String get g91NoLonger => 'इनसे अब 24 नहीं बन सकता — पूर्ववत करें।';

  @override
  String g91NextStep(Object step) {
    return 'अगला कदम: $step';
  }

  @override
  String g91WithHelp(Object expression) {
    return '$expression — मदद से';
  }

  @override
  String get g91NextDeal => 'अगला बँटवारा';

  @override
  String get g91OneAnswer => 'एक हल';

  @override
  String get g91TapNumber => 'किसी संख्या पर टैप करें।';

  @override
  String get g91NowOperation => 'अब कोई संक्रिया — या दूसरी संख्या।';

  @override
  String get g91NowSecond => 'अब दूसरी संख्या।';

  @override
  String get g91Answer => 'उत्तर';

  @override
  String get g92Objective =>
      'छह संख्याओं को + − × ÷ से जोड़कर लक्ष्य के जितना पास हो सके पहुँचें।';

  @override
  String get g92Rule2 =>
      'हर कदम का परिणाम शून्य से बड़ी पूर्ण संख्या होना चाहिए। हर संख्या इस्तेमाल करना ज़रूरी नहीं।';

  @override
  String get g92Rule3 =>
      'लक्ष्य पर पहुँचते ही राउंड ख़त्म। वरना पूरा दबाएँ: आपकी सबसे पास वाली संख्या गिनी जाएगी।';

  @override
  String get g92Rule4 =>
      'सटीक पर 10, 5 के भीतर 7, 10 के भीतर 5 अंक। एक खेल में पाँच राउंड; हर लक्ष्य ठीक-ठीक बन सकता है।';

  @override
  String get g92Tip1 =>
      'पहले बड़ी संख्याओं से लक्ष्य के पास पहुँचें, फिर छोटी संख्याओं से अंतर ठीक करें।';

  @override
  String get g92Tip2 =>
      'आम तरीका है किसी छोटी संख्या से गुणा करना और फिर दूसरी जोड़ना या घटाना।';

  @override
  String get g92SubOrder =>
      'बड़ी में से छोटी घटाएँ — परिणाम शून्य से ऊपर रहते हैं।';

  @override
  String get g92NotExact => 'यह पूरा-पूरा नहीं बँटता।';

  @override
  String g92Exact(Object expression, Object target) {
    return 'सटीक! $expression = $target. +10';
  }

  @override
  String g92ClosestPts(Object value, Object off, Object points) {
    return 'सबसे पास: $value, $off दूर। +$points';
  }

  @override
  String g92OneWay(Object answer, Object target) {
    return 'एक तरीका: $answer = $target';
  }

  @override
  String g92RoundsDetail(Object scores, Object max) {
    return 'राउंड: $scores ($max में से)';
  }

  @override
  String get g92Dealing => 'बाँटा जा रहा है…';

  @override
  String g92TargetLabel(Object target) {
    return 'लक्ष्य $target';
  }

  @override
  String g92ClosestSoFar(Object value, Object off) {
    return 'अब तक सबसे पास: $value ($off दूर)।';
  }

  @override
  String g92DonePoints(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'पूरा — $count अंक',
      one: 'पूरा — $count अंक',
    );
    return '$_temp0';
  }

  @override
  String get g94Objective => 'पाँच में से वह एक चीज़ खोजें जो मेल नहीं खाती।';

  @override
  String get g94Rule1 =>
      'चार चीज़ों में कुछ समान है — आकार, रंग, संख्या का प्रकार या शब्दों का समूह। पाँचवीं पर टैप करें।';

  @override
  String get g94Rule2 =>
      'हर राउंड का ठीक एक उत्तर है; चुनने के बाद कारण दिखता है।';

  @override
  String get g94Rule3 =>
      'एक दौर में 100 राउंड और 3 जानें हैं। ग़लत चुनाव पर एक जान जाती है।';

  @override
  String get g94Rule4 =>
      'राउंड आगे कठिन होते हैं: आकार ज़्यादा तरह से बदलते हैं, संख्याएँ बारीक नियम मानती हैं और शब्द पास-पास के समूहों से आते हैं।';

  @override
  String get g94Tip1 =>
      'हर विशेषता बारी-बारी से जाँचें: आकृतियों में आकार, रंग, भराव और माप।';

  @override
  String get g94Tip2 => 'संख्याओं में सम-विषम, गुणज, वर्ग और अभाज्य आज़माएँ।';

  @override
  String g94AllRounds(Object count) {
    return 'सभी $count राउंड!';
  }

  @override
  String g94OutOfLivesAt(Object round) {
    return 'राउंड $round पर जानें ख़त्म';
  }

  @override
  String g94RoundOf(Object round, Object total) {
    return 'राउंड $round/$total: कौन-सा मेल नहीं खाता?';
  }

  @override
  String get g94TapOdd => 'अलग वाले पर टैप करें।';

  @override
  String g94RightReason(Object reason) {
    return 'सही! $reason';
  }

  @override
  String g94WrongReason(Object reason) {
    return 'वह नहीं। $reason';
  }

  @override
  String g94Item(Object number) {
    return 'वस्तु $number';
  }

  @override
  String get g94TheOdd => 'अलग वाला';

  @override
  String get g95Objective =>
      'बिंदुओं पर बना पैटर्न देखें, फिर उसे दोबारा बनाएँ।';

  @override
  String get g95Rule1 => 'पैटर्न रेखा-दर-रेखा बनता है, फिर छिप जाता है।';

  @override
  String get g95Rule2 =>
      'इसे एक स्वाइप में बनाएँ — या बिंदुओं पर क्रम से टैप करें। किसी अप्रयुक्त बिंदु के ऊपर से जाने वाली रेखा उसे जोड़ लेती है, जैसे फ़ोन लॉक में।';

  @override
  String get g95Rule3 =>
      'जाँचने के लिए उँगली उठाएँ। पैटर्न 4 बिंदुओं से शुरू होते हैं और हर दो सही उत्तरों पर एक बढ़ते हैं, 9 तक।';

  @override
  String get g95Rule4 =>
      'आपके पास 3 जानें हैं। ग़लत पैटर्न पर एक जाती है और सही पैटर्न दिखता है।';

  @override
  String get g95Tip1 => 'आकार मन में बोलें: \"नीचे, आर-पार, तिरछा ऊपर\"।';

  @override
  String get g95Tip2 => 'देखें कहाँ से शुरू होता है — पहला बिंदु घेरे में है।';

  @override
  String get g95Watch => 'देखें…';

  @override
  String g95DrawNow(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'अब बनाएँ — $count बिंदु।',
      one: 'अब बनाएँ — $count बिंदु।',
    );
    return '$_temp0';
  }

  @override
  String g95DotsOf(Object drawn, Object total) {
    return '$total में से $drawn बिंदु।';
  }

  @override
  String get g95NotQuite => 'पूरी तरह नहीं — सही पैटर्न हरे रंग में है।';

  @override
  String get g95ClearDrawing => 'मेरा चित्र मिटाएँ';

  @override
  String g95PatternsRight(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count पैटर्न सही',
      one: '$count पैटर्न सही',
    );
    return '$_temp0';
  }

  @override
  String g95DotPattern(Object count) {
    return '$count बिंदुओं वाला पैटर्न';
  }

  @override
  String get g95NextPattern => 'अगला पैटर्न';

  @override
  String g95Drawn(Object order) {
    return '$orderवाँ बनाया';
  }

  @override
  String g95PatternOrder(Object order) {
    return 'पैटर्न में $orderवाँ';
  }

  @override
  String get g96Objective =>
      'वह विकल्प खोजें जिसमें आकृति घुमाई गई है — पलटी नहीं।';

  @override
  String get g96Rule1 =>
      'एक विकल्प आकृति को चौथाई, आधा या तीन-चौथाई घुमाकर बना है। बाकी उसका दर्पण-प्रतिबिंब हैं, या ऐसी आकृति जिसका एक खाना खिसका है।';

  @override
  String g96Rule2(Object seconds) {
    return 'हर राउंड में $seconds सेकंड हैं। सही चुनाव पर 10 अंक, साथ में हर बचे सेकंड का एक अंक।';
  }

  @override
  String g96Rule3(Object rounds) {
    return 'एक दौर में $rounds राउंड हैं; आकृतियाँ आगे बढ़ने के साथ बड़ी होती हैं।';
  }

  @override
  String get g96Tip1 => 'आकृति का एक सिरा चुनें और घुमाव में उसे देखते रहें।';

  @override
  String get g96Tip2 =>
      'दर्पण-प्रतिबिंब घुमाकर कभी मेल नहीं खाता — देखें उभार किस तरफ़ है।';

  @override
  String get g96QuarterCw => 'घड़ी की दिशा में चौथाई घुमाव';

  @override
  String get g96HalfTurn => 'आधा घुमाव';

  @override
  String get g96QuarterCcw => 'घड़ी की उलटी दिशा में चौथाई घुमाव';

  @override
  String g96TimeUp(Object option, Object turn) {
    return 'समय ख़त्म! विकल्प $option था $turn।';
  }

  @override
  String g96RightTurn(Object turn, Object points) {
    return 'सही — $turn। +$points';
  }

  @override
  String g96NotThat(Object option, Object turn) {
    return 'वह नहीं। विकल्प $option था $turn।';
  }

  @override
  String g96RightOf(Object right, Object total) {
    return '$total में से $right सही';
  }

  @override
  String g96Shape(Object shape) {
    return 'आकृति: $shape';
  }

  @override
  String get g96Which => 'कौन-सी घुमाई गई है, पलटी नहीं?';

  @override
  String g96TimeLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'बचा समय, $count सेकंड',
      one: 'बचा समय, $count सेकंड',
    );
    return '$_temp0';
  }

  @override
  String g96Option(Object number) {
    return 'विकल्प $number';
  }

  @override
  String get g96TheTurned => 'घुमाई गई आकृति';

  @override
  String get g97Objective =>
      'उस रंग का नाम टैप करें जिसमें शब्द छपा है — शब्द नहीं।';

  @override
  String get g97Rule1 => 'लाल स्याही में छपा नीला: लाल टैप करें।';

  @override
  String get g97Rule2 =>
      'कभी-कभी शब्द अपनी स्याही से मेल खाता है, इसलिए बस उससे बचना काम नहीं आता।';

  @override
  String g97Rule3(Object seconds, Object penalty) {
    return 'आपके पास $seconds सेकंड हैं। हर ग़लत उत्तर $penalty सेकंड लेता है और सिलसिला तोड़ता है।';
  }

  @override
  String get g97Rule4 =>
      'अंत में आपको अपना स्ट्रूप प्रभाव दिखता है: शब्द और स्याही अलग होने पर आपको कितना ज़्यादा समय लगा।';

  @override
  String get g97Tip1 => 'अक्षर नहीं, रंग देखें — नज़र थोड़ी धुंधली कर लें।';

  @override
  String get g97Tip2 =>
      'सटीकता मायने रखती है: एक ग़लती सोच-समझकर दिए उत्तर से ज़्यादा समय लेती है।';

  @override
  String g97Summary(num mistakes, Object streak) {
    String _temp0 = intl.Intl.pluralLogic(
      mistakes,
      locale: localeName,
      other: '$mistakes ग़लतियाँ, सबसे लंबा सिलसिला $streak।',
      one: '$mistakes ग़लती, सबसे लंबा सिलसिला $streak।',
    );
    return '$_temp0';
  }

  @override
  String g97Slowed(Object ms) {
    return 'बेमेल शब्दों ने आपको $ms ms धीमा किया';
  }

  @override
  String g97Faster(Object ms) {
    return 'बेमेल शब्दों पर आप $ms ms तेज़ थे';
  }

  @override
  String g97Effect(Object effect, Object summary) {
    return '$effect। $summary';
  }

  @override
  String g97SecondsShort(Object count) {
    return '$count से.';
  }

  @override
  String get g97NameInk => 'स्याही का रंग बताएँ,\nशब्द नहीं।';

  @override
  String g97WordInInk(Object word, Object ink) {
    return 'शब्द $word, स्याही का रंग: $ink';
  }

  @override
  String g97RightStreak(Object streak) {
    return 'सही — सिलसिला $streak';
  }

  @override
  String g97WrongPenalty(Object penalty) {
    return 'ग़लत — −$penalty से.';
  }

  @override
  String get g98Objective => 'जैसे ही पैनल हरा हो, टैप करें।';

  @override
  String get g98Rule1 =>
      'शुरू करने के लिए पैनल पर टैप करें। जब तक वह गहरा है, रुकें — इंतज़ार का समय यादृच्छिक है।';

  @override
  String get g98Rule2 => 'हरा होते ही जितनी जल्दी हो सके टैप करें।';

  @override
  String g98Rule3(Object ms) {
    return 'हरे से पहले, या उसके $ms ms के भीतर (जो किसी की प्रतिक्रिया से तेज़ है, यानी अंदाज़ा) टैप करना ग़लत शुरुआत है: राउंड दोबारा होता है।';
  }

  @override
  String get g98Rule4 => 'दस राउंड; आपका स्कोर औसत है।';

  @override
  String get g98Tip1 => 'एक उँगली पैनल के ठीक ऊपर रखें।';

  @override
  String get g98Tip2 => 'पैनल देखें, उँगली नहीं।';

  @override
  String get g98TapToStart => 'शुरू करने के लिए टैप करें';

  @override
  String g98RoundsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count राउंड',
      one: '$count राउंड',
    );
    return '$_temp0';
  }

  @override
  String get g98Tap => 'टैप!';

  @override
  String get g98WaitGreen => 'हरे का इंतज़ार करें…';

  @override
  String g98RoundOf(Object round, Object total) {
    return 'राउंड $round/$total';
  }

  @override
  String get g98TooSoon => 'बहुत जल्दी!';

  @override
  String g98TryAgain(Object round) {
    return 'राउंड $round फिर से करने के लिए टैप करें';
  }

  @override
  String g98Ms(Object ms) {
    return '$ms ms';
  }

  @override
  String g98TapForRound(Object round) {
    return 'राउंड $round के लिए टैप करें';
  }

  @override
  String g98AverageOf(Object count) {
    return '$count का औसत';
  }

  @override
  String get g98AvgMs => 'औसत ms';

  @override
  String get g98BestMs => 'सर्वश्रेष्ठ ms';

  @override
  String g98AverageMs(Object ms) {
    return 'औसत $ms ms';
  }

  @override
  String g98FastSlow(Object fastest, Object slowest) {
    return 'सबसे तेज़ $fastest ms, सबसे धीमा $slowest ms';
  }

  @override
  String g98FalseStarts(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ग़लत शुरुआतें',
      one: '$count ग़लत शुरुआत',
    );
    return '$_temp0';
  }

  @override
  String get g100Objective =>
      'गेंद को बिना किसी छेद में गिराए लक्ष्य तक लुढ़काएँ।';

  @override
  String get g100Rule1 =>
      'बोर्ड झुकाने के लिए स्वाइप करें, तीर या तीर-कुंजियाँ इस्तेमाल करें। गेंद तब तक लुढ़कती है जब तक कोई दीवार न रोके।';

  @override
  String get g100Rule2 =>
      'लक्ष्य के ऊपर से गुज़रने पर गेंद उसमें गिरती है: स्तर पार।';

  @override
  String get g100Rule3 =>
      'छेद के ऊपर से गुज़रने पर भी वह गिरती है — और शुरुआत पर लौट जाती है।';

  @override
  String g100Rule4(Object levels) {
    return 'हर स्तर अपना पार दिखाता है, यानी सबसे कम चालें जिनमें वह हो सकता है। अगला खोलने के लिए स्तर पार करें; कुल $levels हैं।';
  }

  @override
  String get g100Tip1 =>
      'उल्टा सोचें: कौन-सी दीवारें गेंद को लक्ष्य की सीध में रोक सकती हैं?';

  @override
  String get g100Tip2 =>
      'संकेत गेंद की जगह से सबसे छोटे रास्ते की पहली चाल दिखाता है।';

  @override
  String get g100IntoHole => 'छेद में — वापस शुरुआत पर।';

  @override
  String g100LevelIn(num moves, Object level) {
    String _temp0 = intl.Intl.pluralLogic(
      moves,
      locale: localeName,
      other: 'स्तर $level, $moves चालों में',
      one: 'स्तर $level, $moves चाल में',
    );
    return '$_temp0';
  }

  @override
  String get g100ThatIsPar => 'यही पार है!';

  @override
  String g100LevelInfo(Object level, Object total, Object size) {
    return 'स्तर $level/$total · $size×$size';
  }

  @override
  String g100Holes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count छेद',
      one: '$count छेद',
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
    return 'गेंद पंक्ति $ballRow, स्तंभ $ballCol पर; लक्ष्य पंक्ति $goalRow, स्तंभ $goalCol पर';
  }

  @override
  String g100Try(Object direction) {
    return '$direction आज़माएँ।';
  }

  @override
  String get g100Swipe => 'बोर्ड झुकाने के लिए स्वाइप करें।';

  @override
  String g100Tilt(Object direction) {
    return '$direction झुकाएँ';
  }

  @override
  String get g94OthersCircles => 'बाकी सभी वृत्त हैं।';

  @override
  String get g94OthersTriangles => 'बाकी सभी त्रिभुज हैं।';

  @override
  String get g94OthersSquares => 'बाकी सभी वर्ग हैं।';

  @override
  String get g94OthersPentagons => 'बाकी सभी पंचभुज हैं।';

  @override
  String get g94OthersStars => 'बाकी सभी तारे हैं।';

  @override
  String get g94OthersBlue => 'बाकी सभी नीले हैं।';

  @override
  String get g94OthersAmber => 'बाकी सभी अंबर रंग के हैं।';

  @override
  String get g94OthersGreen => 'बाकी सभी हरे हैं।';

  @override
  String get g94OthersRed => 'बाकी सभी लाल हैं।';

  @override
  String get g94OthersSolid => 'बाकी सभी भरे हुए हैं।';

  @override
  String get g94OthersOutlined => 'बाकी सभी केवल रूपरेखा हैं।';

  @override
  String get g94OthersLarge => 'बाकी सभी बड़े हैं।';

  @override
  String get g94OthersSmall => 'बाकी सभी छोटे हैं।';

  @override
  String get g94OthersEven => 'बाकी सभी सम संख्याएँ हैं।';

  @override
  String get g94OthersOdd => 'बाकी सभी विषम संख्याएँ हैं।';

  @override
  String g94OthersMultiple(Object n) {
    return 'बाकी सभी $n के गुणज हैं।';
  }

  @override
  String get g94OthersTwoDigit => 'बाकी सभी दो अंकों की संख्याएँ हैं।';

  @override
  String get g94OthersSquareNumbers => 'बाकी सभी पूर्ण वर्ग हैं।';

  @override
  String get g94OthersPrime => 'बाकी सभी अभाज्य संख्याएँ हैं।';

  @override
  String g94OthersDigitSum(Object n) {
    return 'बाकी सभी के अंकों का योग $n है।';
  }

  @override
  String g94WordsFruits(Object word) {
    return 'बाकी चारों फल हैं, $word नहीं।';
  }

  @override
  String g94WordsVegetables(Object word) {
    return 'बाकी चारों सब्ज़ियाँ हैं, $word नहीं।';
  }

  @override
  String g94WordsColours(Object word) {
    return 'बाकी चारों रंग हैं, $word नहीं।';
  }

  @override
  String g94WordsMammals(Object word) {
    return 'बाकी चारों स्तनधारी हैं, $word नहीं।';
  }

  @override
  String g94WordsBirds(Object word) {
    return 'बाकी चारों पक्षी हैं, $word नहीं।';
  }

  @override
  String g94WordsFish(Object word) {
    return 'बाकी चारों मछलियाँ हैं, $word नहीं।';
  }

  @override
  String g94WordsPlanets(Object word) {
    return 'बाकी चारों ग्रह हैं, $word नहीं।';
  }

  @override
  String g94WordsMetals(Object word) {
    return 'बाकी चारों धातुएँ हैं, $word नहीं।';
  }

  @override
  String g94WordsInstruments(Object word) {
    return 'बाकी चारों वाद्य यंत्र हैं, $word नहीं।';
  }

  @override
  String g94WordsDays(Object word) {
    return 'बाकी चारों सप्ताह के दिन हैं, $word नहीं।';
  }

  @override
  String g94WordsMonths(Object word) {
    return 'बाकी चारों महीने हैं, $word नहीं।';
  }

  @override
  String g94WordsBody(Object word) {
    return 'बाकी चारों शरीर के अंग हैं, $word नहीं।';
  }

  @override
  String g94WordsFurniture(Object word) {
    return 'बाकी चारों फ़र्नीचर हैं, $word नहीं।';
  }

  @override
  String g94WordsTools(Object word) {
    return 'बाकी चारों औज़ार हैं, $word नहीं।';
  }

  @override
  String g94WordsVehicles(Object word) {
    return 'बाकी चारों वाहन हैं, $word नहीं।';
  }

  @override
  String g94WordsTrees(Object word) {
    return 'बाकी चारों पेड़ हैं, $word नहीं।';
  }

  @override
  String g94WordsSports(Object word) {
    return 'बाकी चारों खेल हैं, $word नहीं।';
  }

  @override
  String g94WordsWeather(Object word) {
    return 'बाकी चारों मौसम की घटनाएँ हैं, $word नहीं।';
  }

  @override
  String g94ShapeDescription(
    Object size,
    Object fill,
    Object colour,
    Object shape,
  ) {
    return '$shape, $colour, $fill, $size';
  }

  @override
  String get g94Circle => 'वृत्त';

  @override
  String get g94Triangle => 'त्रिभुज';

  @override
  String get g94Square => 'वर्ग';

  @override
  String get g94Pentagon => 'पंचभुज';

  @override
  String get g94Star => 'तारा';

  @override
  String get g94DescBlue => 'नीला रंग';

  @override
  String get g94DescAmber => 'अंबर रंग';

  @override
  String get g94DescGreen => 'हरा रंग';

  @override
  String get g94DescRed => 'लाल रंग';

  @override
  String get g94DescSolid => 'भराव सहित';

  @override
  String get g94DescOutlined => 'केवल रूपरेखा';

  @override
  String get g94DescLarge => 'बड़ा आकार';

  @override
  String get g94DescSmall => 'छोटा आकार';

  @override
  String get g99Objective =>
      'एक अंग्रेज़ी कहावत का हर अक्षर किसी दूसरे अक्षर से बदल दिया गया है। पता लगाइए कि कौन-सा कौन है।';

  @override
  String get g99Rule1 =>
      'हर अक्षर किसी एक दूसरे अक्षर की जगह है, हर जगह वही, और कभी ख़ुद की जगह नहीं।';

  @override
  String get g99Rule2 =>
      'पहेली में किसी अक्षर पर टैप करें, फिर उस अक्षर पर जिसकी जगह आपको लगता है वह है। उसकी हर प्रति साथ में बदलती है।';

  @override
  String get g99Rule3 =>
      'हरे अक्षर संकेत हैं और बदले नहीं जा सकते। जो अक्षर आपने दो बार इस्तेमाल किया, वह लाल हो जाता है।';

  @override
  String get g99Rule4 =>
      'सबसे अच्छा समय बनाने के लिए इसे बिना संकेत के हल करें।';

  @override
  String get g99Tip1 =>
      'एक अक्षर वाले शब्द A या I होते हैं। THE सबसे आम तीन अक्षरों वाला शब्द है।';

  @override
  String get g99Tip2 => 'सबसे ज़्यादा आने वाला अक्षर अक्सर E, T या A होता है।';

  @override
  String get g99ClearLetters => 'मेरे अक्षर मिटाएँ';

  @override
  String g99CrackedIn(Object time) {
    return '$time में हल किया';
  }

  @override
  String get g99NewCipher => 'नया कूट';

  @override
  String get g99AllPlacedWrong => 'सारे अक्षर लग गए हैं, पर कुछ ग़लत हैं।';

  @override
  String get g99RedTwice =>
      'लाल अक्षर दो अलग-अलग अक्षरों के लिए इस्तेमाल हुआ है।';

  @override
  String get g99TapLetter => 'पहेली में किसी अक्षर पर टैप करें।';

  @override
  String g99PickFor(Object letter) {
    return 'अब चुनें कि $letter किसकी जगह है।';
  }

  @override
  String g99Cipher(Object letter) {
    return 'कूट अक्षर $letter';
  }

  @override
  String g99Reads(Object letter) {
    return 'पढ़ा गया $letter';
  }

  @override
  String get g99Unknown => 'अज्ञात';

  @override
  String get g99Clue => 'संकेत';

  @override
  String get g99UsedTwice => 'दो बार इस्तेमाल';

  @override
  String get g21Objective =>
      'हर सफ़ेद खाने को अंग्रेज़ी शब्दों से भरें ताकि आड़े और खड़े उत्तर अपने संकेतों से मेल खाएँ।';

  @override
  String get g21Rule1 =>
      'किसी खाने को चुनने के लिए उस पर टैप करें; आड़े/खड़े में बदलने के लिए फिर से टैप करें।';

  @override
  String get g21Rule2 => 'नीचे दिए कीबोर्ड से टाइप करें।';

  @override
  String get g21Rule3 => 'उभरा हुआ संकेत वही है जिसका आप उत्तर दे रहे हैं।';

  @override
  String get g21Rule4 => 'जाँच करने पर ग़लत अक्षर लाल दिखते हैं।';

  @override
  String get g21Tip1 =>
      'उन उत्तरों से शुरू करें जिन पर आपको भरोसा है; बाकी काम कटते अक्षर कर देंगे।';

  @override
  String get g21Tip2 =>
      'भरोसेमंद कटता अक्षर ज़्यादातर विकल्पों को ख़त्म कर देता है।';

  @override
  String get g21ChoosePuzzle => 'पहेली चुनें';

  @override
  String get g21CheckLetters => 'अक्षर जाँचें';

  @override
  String get g21RevealAnswer => 'यह उत्तर दिखाएँ';

  @override
  String g21PuzzleComplete(Object name) {
    return '“$name” पूरा हुआ';
  }

  @override
  String get g21Across => 'आड़ा';

  @override
  String get g21Down => 'खड़ा';

  @override
  String g21ClueLine(Object number, Object direction, Object clue) {
    return '$number $direction: $clue';
  }

  @override
  String get g21Blocked => 'बंद';

  @override
  String g21ClueNumber(Object number) {
    return 'संकेत $number';
  }

  @override
  String get g21Wrong => 'ग़लत';

  @override
  String g21Key(Object letter) {
    return 'कुंजी $letter';
  }

  @override
  String get settingsRate => 'Gamez को रेट करें';

  @override
  String get settingsRateSubtitle => 'स्टोर में रेटिंग या समीक्षा दें।';

  @override
  String get storeCouldNotOpen => 'अभी स्टोर का पेज नहीं खुल सका।';

  @override
  String get updateTitle => 'अपडेट उपलब्ध है';

  @override
  String get updateBody =>
      'Gamez का नया संस्करण आ गया है। आपके स्कोर और प्रगति वैसे ही रहेंगे।';

  @override
  String get updateNow => 'अभी अपडेट करें';

  @override
  String get updateLater => 'बाद में';

  @override
  String get updateRequiredTitle => 'अपडेट ज़रूरी है';

  @override
  String get updateRequiredBody =>
      'Gamez का यह संस्करण अब समर्थित नहीं है। खेलते रहने के लिए इसे अपडेट करें। आपके स्कोर और प्रगति वैसे ही रहेंगे।';
}
