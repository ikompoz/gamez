// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Marathi (`mr`).
class AppLocalizationsMr extends AppLocalizations {
  AppLocalizationsMr([String locale = 'mr']) : super(locale);

  @override
  String get appTitle => 'Gamez';

  @override
  String get homeTagline => '100 तर्क खेळ. एक निवडा आणि स्वतःचा विक्रम मोडा!';

  @override
  String get homeSearchHint => 'खेळ शोधा…';

  @override
  String get homeNoResults => 'एकही खेळ सापडला नाही.';

  @override
  String get homeCategoryAll => 'सर्व';

  @override
  String get settingsTitle => 'सेटिंग्ज';

  @override
  String get settingsSectionLook => 'रूप आणि शैली';

  @override
  String get settingsColors => 'रंग';

  @override
  String get paletteNamePow => 'धूम';

  @override
  String get paletteNameJungle => 'जंगल';

  @override
  String get paletteNamePopArt => 'पॉप आर्ट';

  @override
  String get settingsTheme => 'थीम';

  @override
  String get settingsThemeLight => 'उजळ';

  @override
  String get settingsThemeDark => 'गडद';

  @override
  String get settingsThemeSystem => 'सिस्टम';

  @override
  String get settingsTextSize => 'अक्षरांचा आकार';

  @override
  String get settingsTextSizeStandard => 'सामान्य';

  @override
  String get settingsTextSizeLarge => 'मोठा';

  @override
  String get settingsTextSizeLarger => 'अधिक मोठा';

  @override
  String get settingsLanguage => 'भाषा';

  @override
  String get settingsLanguageDevice => 'डिव्हाइसची भाषा';

  @override
  String get settingsSectionSound => 'आवाज आणि कंपन';

  @override
  String get settingsSounds => 'आवाज';

  @override
  String get settingsSoundsSubtitle =>
      'चाली, विजय आणि चुकांवर कॉमिक ध्वनी परिणाम.';

  @override
  String get settingsVibration => 'कंपन';

  @override
  String get settingsVibrationSubtitle => 'चाली, विजय आणि चुकांवर हलके कंपन.';

  @override
  String get settingsMotion => 'हालचाल';

  @override
  String get settingsMotionOff =>
      'तुमच्या डिव्हाइसच्या कमी हालचाल सेटिंगनुसार अ‍ॅनिमेशन बंद आहेत.';

  @override
  String get settingsMotionOn =>
      'खेळांमध्ये अ‍ॅनिमेशन आहे. ते बंद करण्यासाठी डिव्हाइस सेटिंग्जमध्ये कमी हालचाल चालू करा.';

  @override
  String get settingsSectionSupport => 'मदत आणि माहिती';

  @override
  String get settingsAbout => 'अ‍ॅपविषयी';

  @override
  String get settingsLicenses => 'परवाने';

  @override
  String get settingsAboutBlurb => '100 तर्क खेळ, कॉमिक पुस्तकाच्या शैलीत.';

  @override
  String get feedbackProblemTitle => 'समस्या कळवा';

  @override
  String get feedbackIdeaTitle => 'नवीन सुविधा सुचवा';

  @override
  String get feedbackOtherTitle => 'अभिप्राय पाठवा';

  @override
  String get feedbackProblemSubtitle =>
      'काहीतरी बिघडले, चुकले किंवा गोंधळात टाकणारे आहे';

  @override
  String get feedbackIdeaSubtitle => 'Gamez आणखी मजेदार करणारी कल्पना';

  @override
  String get feedbackOtherSubtitle =>
      'तुम्हाला आम्हाला सांगावेसे वाटणारे आणखी काही';

  @override
  String get feedbackProblemChip => 'समस्या';

  @override
  String get feedbackIdeaChip => 'सूचना';

  @override
  String get feedbackOtherChip => 'अभिप्राय';

  @override
  String get feedbackCouldNotOpen =>
      'वेबसाइट उघडता आली नाही. त्याऐवजी तुमचा संदेश कॉपी करा आणि ikompoz.com/contact वर पेस्ट करा.';

  @override
  String get feedbackCopiedPasteIt =>
      'कॉपी झाले. ikompoz.com/contact वर पेस्ट करा.';

  @override
  String get feedbackCopyMessage => 'माझा संदेश कॉपी करा';

  @override
  String get feedbackContinue => 'ikompoz.com वर पुढे जा';

  @override
  String get feedbackProblemIntro =>
      'काय चुकले ते सांगा. आम्ही प्रत्येक अहवाल वाचतो, आणि स्पष्ट वर्णन असेल तर दुरुस्ती लवकर होते.';

  @override
  String get feedbackIdeaIntro =>
      'तुमच्यासाठी Gamez कशामुळे अधिक चांगले होईल? नवीन खेळ असो, नवीन पातळी किंवा छोटा बदल — आम्ही प्रत्येक कल्पना वाचतो.';

  @override
  String get feedbackOtherIntro =>
      'काही आवडले, काही आवडले नाही, काही वेगळे हवे होते. आम्ही प्रत्येक संदेश वाचतो.';

  @override
  String get feedbackProblemHint =>
      'तुम्ही कोणता खेळ खेळत होता, काय झाले आणि काय होईल असे वाटले होते?';

  @override
  String get feedbackIdeaHint =>
      'आज शक्य नसलेले काय खेळायला किंवा करायला आवडेल?';

  @override
  String get feedbackOtherHint => 'तुमचा संदेश';

  @override
  String feedbackMinLength(int count) {
    return 'किमान $count अक्षरे लिहा.';
  }

  @override
  String get feedbackPrivacyNote =>
      'तुमचा संदेश आमच्या वेबसाइटवर उघडतो; तेथे उत्तर देता यावे म्हणून तुमचे नाव आणि ईमेल भरा. कृपया संदेशात वैयक्तिक माहिती लिहू नका.';

  @override
  String get feedbackIncludeDetails => 'तांत्रिक तपशील जोडा';

  @override
  String get feedbackIncludeDetailsSubtitle =>
      'यामुळे कारण लवकर शोधता येते. यातील काहीही तुमची ओळख सांगत नाही.';

  @override
  String get feedbackHideDetails => 'तपशील लपवा';

  @override
  String get feedbackSeeDetails => 'काय पाठवले जाते ते पाहा';

  @override
  String get feedbackProblemThanks =>
      'तुमचा अहवाल आमच्या वेबसाइटवर भरलेला आहे. तेथे नाव आणि ईमेल भरून पाठवा दाबा. आम्ही प्रत्येक अहवाल वाचतो आणि जमेल ते शक्य तितक्या लवकर दुरुस्त करतो.';

  @override
  String get feedbackIdeaThanks =>
      'तुमची कल्पना आमच्या वेबसाइटवर भरलेली आहे. तेथे नाव आणि ईमेल भरून पाठवा दाबा. पुढे काय बनवायचे ठरवताना प्रत्येक सूचना वाचली आणि विचारात घेतली जाते.';

  @override
  String get feedbackOtherThanks =>
      'तुमचा संदेश आमच्या वेबसाइटवर भरलेला आहे. तेथे नाव आणि ईमेल भरून पाठवा दाबा — आम्ही प्रत्येक संदेश वाचतो.';

  @override
  String get feedbackAlmostThere => 'जवळजवळ झाले';

  @override
  String get feedbackYourReference => 'तुमचा संदर्भ';

  @override
  String get feedbackReferenceNote =>
      'तो विषयामध्ये आहे. या संदेशाबद्दल आम्हाला लिहिल्यास तो नमूद करा.';

  @override
  String get commonCopy => 'कॉपी करा';

  @override
  String get commonCopied => 'कॉपी झाले';

  @override
  String get commonDone => 'झाले';

  @override
  String get commonCancel => 'रद्द करा';

  @override
  String get commonNewGame => 'नवीन खेळ';

  @override
  String get gameRestartTitle => 'नवीन खेळ सुरू करायचा?';

  @override
  String get gameRestartBody => 'तुमची सध्याची प्रगती पुसली जाईल.';

  @override
  String get gameHowToPlay => 'कसे खेळायचे';

  @override
  String get gameNewGameTooltip => 'नवीन खेळ';

  @override
  String get gameNewPersonalBest => 'नवा वैयक्तिक विक्रम!';

  @override
  String get howToPlayObjective => 'उद्दिष्ट';

  @override
  String get howToPlayTips => 'टिप्स';

  @override
  String get game01Name => '2048';

  @override
  String get game02Name => 'सुडोकू';

  @override
  String get game03Name => 'माइनस्वीपर';

  @override
  String get game04Name => 'साप';

  @override
  String get game05Name => 'पडते ठोकळे';

  @override
  String get game06Name => '15 कोडे';

  @override
  String get game07Name => 'सलग चार';

  @override
  String get game08Name => 'नोनोग्राम';

  @override
  String get game09Name => 'शब्द ओळखा';

  @override
  String get game10Name => 'दिवे बंद';

  @override
  String get game11Name => 'कोड भेदक';

  @override
  String get game12Name => 'रंग पूर';

  @override
  String get game13Name => 'रंग प्रवाह';

  @override
  String get game14Name => 'सोकोबान';

  @override
  String get game15Name => 'पाइप';

  @override
  String get game16Name => 'रंग प्रतिध्वनी';

  @override
  String get game17Name => 'जोड्या जुळवा';

  @override
  String get game18Name => 'सागरी युद्ध';

  @override
  String get game19Name => 'हँगमन';

  @override
  String get game20Name => 'शब्द शोध';

  @override
  String get game21Name => 'मिनी शब्दकोडे';

  @override
  String get game22Name => '8 कोडे';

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
  String get game29Name => 'नोनोग्राम काप';

  @override
  String get game30Name => 'गणित पिंजरे';

  @override
  String get game31Name => 'अक्षर गणित';

  @override
  String get game32Name => 'जादूचा चौरस';

  @override
  String get game33Name => 'लॉजिक गेट';

  @override
  String get game34Name => 'निम';

  @override
  String get game35Name => 'ठिपके आणि चौकोन';

  @override
  String get game36Name => 'फुली-गोळा';

  @override
  String get game37Name => 'गोमोकू';

  @override
  String get game38Name => 'रिव्हर्सी';

  @override
  String get game39Name => 'बुद्धिबळ कोडी';

  @override
  String get game40Name => 'चेकर्स';

  @override
  String get game41Name => 'माहजोंग सॉलिटेअर';

  @override
  String get game42Name => 'क्लोनडाइक सॉलिटेअर';

  @override
  String get game43Name => 'फ्रीसेल';

  @override
  String get game44Name => 'स्पायडर सॉलिटेअर';

  @override
  String get game45Name => 'मंकाला';

  @override
  String get game46Name => 'हनोई मनोरे';

  @override
  String get game47Name => 'चक्रव्यूह';

  @override
  String get game48Name => 'सर्वात लहान मार्ग';

  @override
  String get game49Name => 'पूल';

  @override
  String get game50Name => 'बायनरी कोडे';

  @override
  String get game51Name => 'आइन्स्टाइनचे कोडे';

  @override
  String get game52Name => 'तारा युद्ध';

  @override
  String get game53Name => 'थर्मामीटर';

  @override
  String get game54Name => 'बिनायरो';

  @override
  String get game55Name => 'गगनचुंबी इमारती';

  @override
  String get game56Name => 'फुटोशिकी';

  @override
  String get game57Name => 'हिदातो';

  @override
  String get game58Name => 'नंब्रिक्स';

  @override
  String get game59Name => 'कॅल्कुडोकू';

  @override
  String get game60Name => 'सुगुरु';

  @override
  String get game61Name => 'दीर्घिका';

  @override
  String get game62Name => 'यिन-यांग';

  @override
  String get game63Name => 'डोमिनोसा';

  @override
  String get game64Name => 'मास्यू';

  @override
  String get game65Name => 'ओढा';

  @override
  String get game66Name => 'मोचिकोरो';

  @override
  String get game67Name => 'शाकाशाका';

  @override
  String get game68Name => 'ठोकळे कोडे';

  @override
  String get game69Name => 'टॅनग्राम';

  @override
  String get game70Name => 'पेंटोमिनो जुळणी';

  @override
  String get game71Name => 'रंग वर्गीकरण';

  @override
  String get game72Name => 'पाणी वर्गीकरण';

  @override
  String get game73Name => 'चेंडू वर्गीकरण';

  @override
  String get game74Name => 'खुंटी सॉलिटेअर';

  @override
  String get game75Name => 'हिरा खुंट्या';

  @override
  String get game76Name => 'वाहतूक कोंडी';

  @override
  String get game77Name => 'ठोकळा सुटका';

  @override
  String get game78Name => 'पार्किंग गोंधळ';

  @override
  String get game79Name => 'तर्क जिगसॉ';

  @override
  String get game80Name => 'आरसा चक्रव्यूह';

  @override
  String get game81Name => 'लेझर पेटी';

  @override
  String get game82Name => 'संख्या छेद';

  @override
  String get game83Name => 'जिगसॉ सुडोकू';

  @override
  String get game84Name => 'बाण सुडोकू';

  @override
  String get game85Name => 'किलर सुडोकू';

  @override
  String get game86Name => 'N-वजीर';

  @override
  String get game87Name => 'घोड्याची सफर';

  @override
  String get game88Name => 'नकाशा रंगवा';

  @override
  String get game89Name => 'ऑयलर मार्ग';

  @override
  String get game90Name => 'त्रिकूट';

  @override
  String get game91Name => '24 चा खेळ';

  @override
  String get game92Name => 'लक्ष्य संख्या';

  @override
  String get game93Name => 'क्रम ओळखा';

  @override
  String get game94Name => 'वेगळा ओळखा';

  @override
  String get game95Name => 'पॅटर्न लॉक';

  @override
  String get game96Name => 'मनातले फिरवणे';

  @override
  String get game97Name => 'स्ट्रूप आव्हान';

  @override
  String get game98Name => 'प्रतिक्रिया वेळ';

  @override
  String get game99Name => 'गुप्तलिपी उकल';

  @override
  String get game100Name => 'घसरता चक्रव्यूह';

  @override
  String get categoryArcade => 'आर्केड';

  @override
  String get categoryCard => 'पत्ते';

  @override
  String get categoryChess => 'बुद्धिबळ';

  @override
  String get categoryCognitive => 'आकलन';

  @override
  String get categoryDeduction => 'अनुमान';

  @override
  String get categoryFitting => 'जुळवणी';

  @override
  String get categoryGraph => 'आलेख';

  @override
  String get categoryJumping => 'उड्या';

  @override
  String get categoryLogic => 'तर्क';

  @override
  String get categoryMatching => 'जोड्या';

  @override
  String get categoryMath => 'गणित';

  @override
  String get categoryMemory => 'स्मरण';

  @override
  String get categoryNavigation => 'दिशाशोध';

  @override
  String get categoryNumber => 'अंक';

  @override
  String get categoryOptics => 'प्रकाश';

  @override
  String get categoryPath => 'मार्ग';

  @override
  String get categoryPattern => 'नमुना';

  @override
  String get categoryPuzzle => 'कोडे';

  @override
  String get categoryRotation => 'फिरवणे';

  @override
  String get categorySliding => 'सरकवणे';

  @override
  String get categorySorting => 'वर्गीकरण';

  @override
  String get categorySpatial => 'अवकाश';

  @override
  String get categoryStrategy => 'डावपेच';

  @override
  String get categoryToggle => 'स्विच';

  @override
  String get categoryTwoPlayer => 'दोन खेळाडू';

  @override
  String get categoryWord => 'शब्द';

  @override
  String get game01Description => 'टाइल जोडून 2048 गाठा.';

  @override
  String get game02Description =>
      'प्रत्येक ओळ, स्तंभ व चौकोनात 1–9 अंक पुनरावृत्तीशिवाय भरा.';

  @override
  String get game03Description => 'घरे उघडा आणि सुरुंगांवर झेंडे लावा.';

  @override
  String get game04Description => 'अन्न खा, लांब व्हा, स्वतःला धडकू नका.';

  @override
  String get game05Description => 'पडणारे ठोकळे रचा आणि ओळी साफ करा.';

  @override
  String get game06Description => '1–15 टाइल सरकवून क्रमाने लावा.';

  @override
  String get game07Description => 'चकत्या टाकून सलग 4 जोडा.';

  @override
  String get game08Description => 'ओळ/स्तंभाच्या इशाऱ्यांनुसार घरे भरा.';

  @override
  String get game09Description => '6 प्रयत्नांत 5 अक्षरी शब्द ओळखा.';

  @override
  String get game10Description => 'सर्व दिवे बंद करण्यासाठी ते टॉगल करा.';

  @override
  String get game11Description => '4 रंगांचा गुप्त कोड ओळखा.';

  @override
  String get game12Description => 'रंग निवडून संपूर्ण जाळी काबीज करा.';

  @override
  String get game13Description => 'जुळणारे रंगीत ठिपके जोडा आणि सर्व घरे भरा.';

  @override
  String get game14Description => 'पेट्या लक्ष्य घरांवर ढकला.';

  @override
  String get game15Description => 'पाइप टाइल फिरवून स्रोत ते टाकी जोडा.';

  @override
  String get game16Description => 'वाढत जाणारा रंगक्रम पुन्हा करा.';

  @override
  String get game17Description => 'पत्ते उलटा आणि जुळणाऱ्या जोड्या शोधा.';

  @override
  String get game18Description => 'शत्रूचा आरमार बुडवा.';

  @override
  String get game19Description => 'आकृती पूर्ण होण्याआधी शब्द ओळखा.';

  @override
  String get game20Description => 'अक्षरांच्या जाळीत लपलेले शब्द शोधा.';

  @override
  String get game21Description => '5×5 शब्दकोडे सोडवा.';

  @override
  String get game22Description => '8 टाइल सरकवून क्रमाने लावा.';

  @override
  String get game23Description => 'अंक भरा ज्यांची बेरीज इशाऱ्याइतकी होईल.';

  @override
  String get game24Description =>
      'घरे छायांकित करून पुन्हा येणाऱ्या संख्या काढा.';

  @override
  String get game25Description => 'जाळीचे बेटांत आणि समुद्रात विभाजन करा.';

  @override
  String get game26Description => 'संख्या इशाऱ्यांनुसार एक बंद वळसा काढा.';

  @override
  String get game27Description => 'प्रत्येक पांढरे घर उजळेल असे दिवे ठेवा.';

  @override
  String get game28Description => 'झाडांशेजारी, एकमेकांना न लागता तंबू ठोका.';

  @override
  String get game29Description => '3 पट्टी कोड्यांतून आकार पुन्हा बनवा.';

  @override
  String get game30Description => 'पिंजऱ्यांचे गणित जुळवून जाळी भरा.';

  @override
  String get game31Description => 'अक्षरांच्या जागी अंक लावण्याची कोडी सोडवा.';

  @override
  String get game32Description =>
      'सर्व रेषांची बेरीज समान येईल अशा संख्या लावा.';

  @override
  String get game33Description =>
      'AND/OR/NOT गेटमधून बिट सिग्नलचा मागोवा घ्या.';

  @override
  String get game34Description => 'डावपेचाने वस्तू काढा आणि जिंका.';

  @override
  String get game35Description => 'चौकोन पूर्ण करून गुण मिळवा.';

  @override
  String get game36Description => 'सलग तीन खुणा आणा.';

  @override
  String get game37Description => '15×15 पटावर आधी सलग 5 जोडा.';

  @override
  String get game38Description =>
      'प्रतिस्पर्ध्याच्या चकत्या उलटून पटावर वर्चस्व मिळवा.';

  @override
  String get game39Description => '1 आणि 2 चालींत मात करण्याची कोडी.';

  @override
  String get game40Description => 'प्रतिस्पर्ध्याच्या सर्व सोंगट्या मारा.';

  @override
  String get game41Description => 'जुळणाऱ्या मोकळ्या टाइल जोड्या काढा.';

  @override
  String get game42Description =>
      'एक्क्यापासून राजापर्यंत चार रंगांचे फाउंडेशन रचा.';

  @override
  String get game43Description => 'चार मोकळ्या जागा वापरून सर्व पत्ते साफ करा.';

  @override
  String get game44Description => 'एकाच रंगाचे पूर्ण क्रम रचा आणि काढा.';

  @override
  String get game45Description => 'खडे पेरून आपले भांडार भरा.';

  @override
  String get game46Description => 'चकत्यांची रास दुसऱ्या खुंटीवर न्या.';

  @override
  String get game47Description => 'आपोआप बनलेल्या चक्रव्यूहातून वाट काढा.';

  @override
  String get game48Description =>
      'BFS/A* सर्वात लहान मार्ग कसा शोधतात ते पाहा.';

  @override
  String get game49Description => 'योग्य संख्येच्या पुलांनी बेटे जोडा.';

  @override
  String get game50Description => '0 आणि 1 समतोल आणि वेगळेपणाने भरा.';

  @override
  String get game51Description => 'इशाऱ्यांवरून मासा कोणाचा ते शोधा.';

  @override
  String get game52Description => 'प्रत्येक ओळ, स्तंभ आणि भागात 2 तारे ठेवा.';

  @override
  String get game53Description => 'ओळ/स्तंभ संख्येनुसार थर्मामीटर भरा.';

  @override
  String get game54Description => 'समतोल नियमांचे 6×6 बायनरी कोडे.';

  @override
  String get game55Description => 'कडांवरील दिसणाऱ्या इमारतींनुसार उंची भरा.';

  @override
  String get game56Description => 'असमानता अटी पाळून अंक भरा.';

  @override
  String get game57Description => 'तिरक्या शेजारासह सलग संख्या ठेवा.';

  @override
  String get game58Description => 'आडव्या-उभ्या शेजारात सलग संख्या ठेवा.';

  @override
  String get game59Description => 'अंक पुनरावृत्तीशिवाय पिंजरा गणित.';

  @override
  String get game60Description => 'भागांत 1–N भरा, शेजारी समान अंक नको.';

  @override
  String get game61Description => 'ठिपक्यांभोवती फिरवता-सममित भाग बनवा.';

  @override
  String get game62Description =>
      'घरे काळी/पांढरी रंगवा; प्रत्येक रंग जोडलेला ठेवा.';

  @override
  String get game63Description => 'संख्या जाळीत लपलेली डोमिनो मांडणी शोधा.';

  @override
  String get game64Description =>
      'पांढऱ्या-काळ्या वर्तुळांचे नियम पाळून वळसा काढा.';

  @override
  String get game65Description =>
      'पाणी वाहील अशी घरे छायांकित करा; कोपरा इशारे पाळा.';

  @override
  String get game66Description =>
      'प्रत्येकी एक संख्या असलेली आयताकृती बेटे छायांकित करा.';

  @override
  String get game67Description => 'पांढरे आयत बनवणारे त्रिकोण ठेवा.';

  @override
  String get game68Description => '10×10 जाळीत ठोकळे ओढून ओळी भरा.';

  @override
  String get game69Description => '7 तुकड्यांनी सावलीआकार भरा.';

  @override
  String get game70Description => 'सर्व 12 पेंटोमिनो आयतात बसवा.';

  @override
  String get game71Description => 'द्रव ओतून प्रत्येक नळीत एकच रंग करा.';

  @override
  String get game72Description => '4 भागांच्या नळ्यांत रंगीत द्रव लावा.';

  @override
  String get game73Description => 'चेंडू हलवून प्रत्येक नळी रंगानुसार लावा.';

  @override
  String get game74Description => 'उड्या मारून मध्यात एकच खुंटी ठेवा.';

  @override
  String get game75Description => 'हिऱ्याच्या पटावरील खुंटी सॉलिटेअर.';

  @override
  String get game76Description =>
      'कोंडीतून लाल गाडी सोडवण्यासाठी गाड्या सरकवा.';

  @override
  String get game77Description => 'बाहेर जाणारा ठोकळा सोडवण्यासाठी सरकवा.';

  @override
  String get game78Description => 'गाड्या पार्किंगमधून बाहेर काढा.';

  @override
  String get game79Description => 'सर्व सामाईक कडा जुळतील असे तुकडे फिरवा.';

  @override
  String get game80Description => 'लेझर लक्ष्यांकडे वळवण्यासाठी आरसे ठेवा.';

  @override
  String get game81Description =>
      'लेझरच्या प्रवेश-निकासावरून लपलेले आरसे शोधा.';

  @override
  String get game82Description =>
      'पुनरावृत्ती न ठेवता बेरीज जुळेल अशा संख्या काढा.';

  @override
  String get game83Description => 'वेड्यावाकड्या भागांचे सुडोकू.';

  @override
  String get game84Description =>
      'बाणावरील अंकांची बेरीज वर्तुळाइतकी असलेले सुडोकू.';

  @override
  String get game85Description => 'पिंजरा बेरीज अटींचे सुडोकू.';

  @override
  String get game86Description => 'कोणीही हल्ला करणार नाही असे N वजीर ठेवा.';

  @override
  String get game87Description => 'घोड्याने प्रत्येक घराला एकदाच भेट द्या.';

  @override
  String get game88Description =>
      '4 रंगांनी नकाशा रंगवा; शेजाऱ्यांचा रंग वेगळा.';

  @override
  String get game89Description => 'पेन न उचलता सर्व रेषा एकदाच गिरवा.';

  @override
  String get game90Description =>
      'प्रत्येक गुण सर्व सारखा किंवा सर्व वेगळा असलेली 3 पत्ती शोधा.';

  @override
  String get game91Description => '4 संख्यांवर गणित करून 24 बनवा.';

  @override
  String get game92Description => '6 संख्या जोडून 3 अंकी लक्ष्य गाठा.';

  @override
  String get game93Description => 'संख्याक्रमातील पुढचे पद ओळखा.';

  @override
  String get game94Description => 'गटात न बसणाऱ्या गोष्टीवर टॅप करा.';

  @override
  String get game95Description => 'ठिपक्यांचा नमुना लक्षात ठेवून पुन्हा काढा.';

  @override
  String get game96Description => 'बरोबर फिरवलेला आकार ओळखा.';

  @override
  String get game97Description => 'शब्द दुर्लक्षून अक्षरांच्या रंगावर टॅप करा.';

  @override
  String get game98Description => 'रंग चमकताच शक्य तितक्या लवकर टॅप करा.';

  @override
  String get game99Description => 'अक्षरे बदललेली वाक्ये उलगडा.';

  @override
  String get game100Description => 'स्वाइप करून चेंडू चक्रव्यूहातून घरंगळवा.';

  @override
  String get commonScore => 'गुण';

  @override
  String get commonBest => 'विक्रम';

  @override
  String get commonKeepPlaying => 'खेळत राहा';

  @override
  String get commonNoMovesLeft => 'कोणतीही चाल उरली नाही';

  @override
  String commonFinalScore(Object score) {
    return 'अंतिम गुण: $score';
  }

  @override
  String get commonBoardSize => 'पटाचा आकार';

  @override
  String get commonDifficulty => 'काठिण्य पातळी';

  @override
  String get commonEasy => 'सोपे';

  @override
  String get commonMedium => 'मध्यम';

  @override
  String get commonHard => 'कठीण';

  @override
  String get commonTime => 'वेळ';

  @override
  String get commonMoves => 'चाली';

  @override
  String get commonLevel => 'पातळी';

  @override
  String get commonPause => 'थांबा';

  @override
  String get commonPlay => 'खेळा';

  @override
  String get commonStart => 'सुरू करा';

  @override
  String get commonGameOver => 'खेळ संपला';

  @override
  String get commonYouWin => 'तुम्ही जिंकलात!';

  @override
  String get commonDrawBoardFull => 'बरोबरी — पट भरला आहे';

  @override
  String commonCellAt(Object row, Object col) {
    return 'ओळ $row, स्तंभ $col';
  }

  @override
  String commonCellState(Object cell, Object state) {
    return '$cell, $state';
  }

  @override
  String get commonEmpty => 'रिकामे';

  @override
  String commonSolvedInTime(Object time) {
    return '$time मध्ये सोडवले';
  }

  @override
  String commonSolvedInMoves(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count चालींत सोडवले',
      one: '$count चालीत सोडवले',
    );
    return '$_temp0';
  }

  @override
  String get commonShowHint => 'संकेत दाखवा';

  @override
  String get commonRetryPuzzle => 'हे कोडे पुन्हा सोडवा';

  @override
  String get commonErase => 'पुसा';

  @override
  String get commonDelete => 'काढा';

  @override
  String get commonYou => 'मी';

  @override
  String get commonAi => 'AI';

  @override
  String get commonAiDifficulty => 'AI ची काठिण्य पातळी';

  @override
  String get commonAiThinking => 'AI विचार करत आहे…';

  @override
  String get commonTapNewGame => 'पुन्हा खेळण्यासाठी नवीन खेळ वर टॅप करा.';

  @override
  String get commonMistakes => 'चुका';

  @override
  String get commonSolved => 'सोडवले';

  @override
  String get commonStreak => 'सलग विजय';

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
    return '$size×$size — सोपे';
  }

  @override
  String commonGridSizeHarder(Object size) {
    return '$size×$size — कठीण';
  }

  @override
  String get g01Objective => 'टाइल जोडून 2048 मूल्याची टाइल तयार करा.';

  @override
  String get g01Rule1 =>
      'सर्व टाइल एका दिशेने सरकवण्यासाठी स्वाइप करा (किंवा बाण कळा वापरा).';

  @override
  String get g01Rule2 =>
      'एकाच संख्येच्या दोन टाइल मिळून दुप्पट मूल्याची एक टाइल होते.';

  @override
  String get g01Rule3 => 'पट बदलणाऱ्या प्रत्येक चालीनंतर नवीन 2 किंवा 4 येते.';

  @override
  String get g01Rule4 => 'पट भरला आणि एकही जोडणी उरली नाही की खेळ संपतो.';

  @override
  String get g01Tip1 =>
      'सर्वात मोठी टाइल कोपऱ्यात ठेवा आणि तिच्या दिशेने ओळ बांधा.';

  @override
  String get g01Tip2 =>
      'ज्या दिशेने तुमची सर्वात मोठी टाइल हलेल तिकडे स्वाइप करणे टाळा.';

  @override
  String g01Reached(Object tile) {
    return 'तुम्ही $tile गाठले!';
  }

  @override
  String get g01KeepGoing => 'जास्त गुणांसाठी खेळत राहा.';

  @override
  String g01Board(Object size, Object target) {
    return '$size×$size, लक्ष्य $target';
  }

  @override
  String g01BoardHarder(Object size, Object target) {
    return '$size×$size, लक्ष्य $target — कठीण';
  }

  @override
  String g01BoardRoomier(Object size, Object target) {
    return '$size×$size, लक्ष्य $target — मोकळे';
  }

  @override
  String get g01Footer => 'टाइल हलवण्यासाठी स्वाइप करा.';

  @override
  String get g02Objective =>
      'प्रत्येक ओळ, स्तंभ आणि 3×3 चौकोनात 1 ते 9 अंक एकदाच येतील असे सर्व रिकामे घर भरा.';

  @override
  String get g02Rule1 =>
      'घर निवडण्यासाठी त्यावर टॅप करा, मग भरण्यासाठी अंकावर टॅप करा.';

  @override
  String get g02Rule2 =>
      'घर रिकामे करण्यासाठी तोच अंक पुन्हा टॅप करा — किंवा पुसा कळ वापरा.';

  @override
  String get g02Rule3 => 'सुरुवातीचे दिलेले अंक ठळक आहेत आणि बदलता येत नाहीत.';

  @override
  String get g02Rule4 =>
      'चुका सहज दिसाव्यात म्हणून पुन्हा आलेले अंक ठळक दाखवले जातात.';

  @override
  String get g02Tip1 => 'आधीच आठ अंक असलेल्या ओळी, स्तंभ किंवा चौकोन शोधा.';

  @override
  String get g02Tip2 => 'अडकलात तर संकेत वापरा — तो एक घर अचूक भरतो.';

  @override
  String get g02RevealCell => 'एक घर उघडा';

  @override
  String g02CellsLeft(Object count) {
    return '$count बाकी';
  }

  @override
  String g02HintsUsed(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count संकेत वापरले — विक्रमासाठी संकेताशिवाय सोडवा.',
      one: '$count संकेत वापरला — विक्रमासाठी संकेताशिवाय सोडवा.',
    );
    return '$_temp0';
  }

  @override
  String get g03Objective => 'सुरुंग नसलेले प्रत्येक घर उघडा.';

  @override
  String get g03Rule1 =>
      'घर उघडण्यासाठी त्यावर टॅप करा. पहिला टॅप नेहमी सुरक्षित असतो.';

  @override
  String get g03Rule2 => 'संख्या सांगते की त्या घराला किती सुरुंग लागून आहेत.';

  @override
  String get g03Rule3 => 'संशयित सुरुंगावर झेंडा लावण्यासाठी घर दाबून धरा.';

  @override
  String get g03Rule4 =>
      'सर्व सुरुंगांवर झेंडे लावलेल्या उघड्या संख्येवर टॅप करून बाकीची घरे उघडा.';

  @override
  String get g03Rule5 => 'सुरुंग उघडला की डाव संपतो.';

  @override
  String get g03Tip1 => 'मध्यापासून सुरू करा — पहिला टॅप नेहमी मोठा भाग उघडतो.';

  @override
  String get g03Tip2 =>
      'एकाच लपलेल्या घराला लागून असलेला \"1\" म्हणजे त्या घरात सुरुंग आहे.';

  @override
  String g03ClearedIn(Object time) {
    return '$time मध्ये साफ केले';
  }

  @override
  String get g03HitMine => 'तुम्ही सुरुंगावर पाय दिला';

  @override
  String get g03MinesShown => 'उरलेले सुरुंग लाल रंगात दाखवले आहेत.';

  @override
  String get g03Mines => 'सुरुंग';

  @override
  String get g03Reveal => 'उघडा';

  @override
  String get g03Flag => 'झेंडा';

  @override
  String get g03Flagged => 'झेंडा';

  @override
  String get g03Hidden => 'लपलेले';

  @override
  String get g03Mine => 'सुरुंग';

  @override
  String get g04Objective => 'न धडकता जितके जमेल तितके अन्न खा.';

  @override
  String get g04Rule1 => 'साप वळवण्यासाठी स्वाइप करा किंवा बाण कळा वापरा.';

  @override
  String get g04Rule2 => 'प्रत्येक अन्नकणाला 10 गुण मिळतात आणि साप लांब होतो.';

  @override
  String get g04Rule3 => 'साप जसा वाढतो तसा वेगवान होतो.';

  @override
  String get g04Rule4 => 'भिंतीला किंवा स्वतःच्या शरीराला धडकल्यास डाव संपतो.';

  @override
  String get g04Tip1 =>
      'स्वतःच्या शेपटीमागे सुरक्षितपणे जाता येते — ती बाजूला सरकते.';

  @override
  String get g04Tip2 => 'सुरुवातीला कडांजवळ राहा आणि मधला भाग मोकळा ठेवा.';

  @override
  String get g04Perfect => 'परिपूर्ण डाव — तुम्ही पट भरला!';

  @override
  String g04LengthScore(Object length, Object score) {
    return 'लांबी $length · गुण $score';
  }

  @override
  String get g04Length => 'लांबी';

  @override
  String get g04FooterRunning => 'वळवण्यासाठी स्वाइप करा.';

  @override
  String get g04FooterIdle => 'सुरू करण्यासाठी स्वाइप करा किंवा खेळा दाबा.';

  @override
  String get g05Objective =>
      'रास वरपर्यंत पोहोचण्याआधी जास्तीत जास्त ओळी साफ करा.';

  @override
  String get g05Rule1 =>
      'पडणारा तुकडा हलवण्यासाठी डावीकडे किंवा उजवीकडे स्वाइप करा; फिरवण्यासाठी टॅप करा.';

  @override
  String get g05Rule2 => 'तुकडा लगेच खाली टाकण्यासाठी खाली स्वाइप करा.';

  @override
  String get g05Rule3 => 'पूर्ण ओळ भरली की ती साफ होते आणि गुण मिळतात.';

  @override
  String get g05Rule4 => 'एकाच वेळी अनेक ओळी साफ केल्यास खूप जास्त गुण मिळतात.';

  @override
  String get g05Rule5 => 'दर दहा ओळींनी पातळी वाढते आणि तुकडे वेगाने पडतात.';

  @override
  String get g05Tip1 => 'फिकट रूपरेषा तुकडा कुठे पडेल ते दाखवते.';

  @override
  String get g05Tip2 => 'आत्ता बसत नसलेला तुकडा राखून ठेवा आणि नंतर परत आणा.';

  @override
  String get g05Tip3 =>
      'चार ओळी एकदम साफ करण्यासाठी लांब तुकड्याकरिता एक स्तंभ मोकळा ठेवा.';

  @override
  String get g05Lines => 'ओळी';

  @override
  String get g05ToppedOut => 'रास वरपर्यंत पोहोचली';

  @override
  String g05LinesLevel(Object lines, Object level) {
    return 'ओळी: $lines · पातळी: $level';
  }

  @override
  String get g05FieldRunning =>
      'खेळाचे मैदान. फिरवण्यासाठी टॅप करा; हलवण्यासाठी किंवा टाकण्यासाठी स्वाइप करा.';

  @override
  String get g05FieldIdle => 'खेळाचे मैदान. सुरू करण्यासाठी टॅप करा.';

  @override
  String get g05Hold => 'राखा';

  @override
  String get g05Next => 'पुढचा';

  @override
  String g05SlotEmpty(Object slot) {
    return '$slot: रिकामे';
  }

  @override
  String g05SlotPiece(Object slot, Object piece) {
    return '$slot: $piece तुकडा';
  }

  @override
  String get g05MoveLeft => 'डावीकडे सरका';

  @override
  String get g05Rotate => 'फिरवा';

  @override
  String get g05HardDrop => 'झटक्यात टाका';

  @override
  String get g05MoveRight => 'उजवीकडे सरका';

  @override
  String get g06Objective =>
      'टाइल 1 ते 15 क्रमाने येईपर्यंत सरकवा, रिकामी जागा शेवटी.';

  @override
  String get g06Rule1 =>
      'रिकाम्या जागेच्या ओळीतील किंवा स्तंभातील कोणत्याही टाइलवर टॅप करा.';

  @override
  String get g06Rule2 =>
      'टाइल आणि रिकामी जागा यांच्यामधील संपूर्ण ओळ किंवा स्तंभ एकदम सरकतो.';

  @override
  String get g06Rule3 => 'योग्य जागी असलेल्या टाइल ठळक दाखवल्या जातात.';

  @override
  String get g06Tip1 => 'आधी वरची ओळ, मग डावा स्तंभ सोडवा आणि आत सरकत जा.';

  @override
  String get g06Tip2 => 'वाटलेला प्रत्येक पट सोडवता येतोच.';

  @override
  String get g06Placed => 'जागेवर';

  @override
  String get g06Footer => 'सरकवण्यासाठी उंचावलेल्या टाइलवर टॅप करा.';

  @override
  String g06Tile(Object value, Object row, Object col) {
    return 'टाइल $value, ओळ $row, स्तंभ $col';
  }

  @override
  String g06TileMovable(Object value, Object row, Object col) {
    return 'टाइल $value, ओळ $row, स्तंभ $col, हलवता येते';
  }

  @override
  String get g07Objective =>
      'AI च्या आधी तुमच्या चार चकत्या एका सरळ रेषेत आणा.';

  @override
  String get g07Rule1 => 'चकती टाकण्यासाठी स्तंभावर टॅप करा.';

  @override
  String get g07Rule2 => 'चकत्या खालून वर रचल्या जातात.';

  @override
  String get g07Rule3 =>
      'सलग चार झाल्या की विजय — आडव्या, उभ्या किंवा तिरक्या.';

  @override
  String get g07Rule4 => 'रेषा न होता पट भरला तर बरोबरी.';

  @override
  String get g07Tip1 => 'मधल्या स्तंभातून सर्वाधिक विजयी रेषा जातात.';

  @override
  String get g07Tip2 => 'एकाच वेळी दोन धमक्या देणारी चाल शोधा.';

  @override
  String get g07FourInRow => 'सलग चार.';

  @override
  String get g07AiWins => 'AI जिंकला';

  @override
  String get g07TryCentre => 'पुढच्या वेळी मधला स्तंभ वापरून पाहा.';

  @override
  String get g07YourTurn => 'तुमची पाळी — चकती टाकण्यासाठी स्तंभावर टॅप करा.';

  @override
  String g07ColumnDrop(Object col) {
    return 'स्तंभ $col, टाकण्यासाठी टॅप करा';
  }

  @override
  String g07ColumnFull(Object col) {
    return 'स्तंभ $col, भरला आहे';
  }

  @override
  String get g08Objective => 'लपलेले चित्र बनवणारी घरे भरा.';

  @override
  String get g08Rule1 =>
      'ओळी किंवा स्तंभाजवळील संख्या भरलेल्या घरांचे सलग गट क्रमाने सांगतात.';

  @override
  String get g08Rule2 =>
      '\"3 1\" इशारा म्हणजे तीन भरलेली, किमान एक रिकामे, मग एक भरलेले.';

  @override
  String get g08Rule3 => 'घर भरण्यासाठी टॅप करा; पुसण्यासाठी पुन्हा टॅप करा.';

  @override
  String get g08Rule4 =>
      'रिकामी असल्याची खात्री असलेली घरे नोंदवण्यासाठी फुली मोड वापरा.';

  @override
  String get g08Rule5 => 'ओळ इशाऱ्याशी जुळली की इशारा फिकट होतो.';

  @override
  String get g08Tip1 =>
      'सर्वात मोठ्या इशाऱ्यांपासून सुरू करा — त्यांच्या जागा सर्वात कमी असतात.';

  @override
  String get g08Tip2 =>
      'प्रत्येक कोडे तर्काने सुटते; अंदाज लावण्याची गरज पडत नाही.';

  @override
  String get g08ClearMarks => 'खुणा पुसा';

  @override
  String get g08Left => 'उरले';

  @override
  String get g08Complete => 'चित्र पूर्ण!';

  @override
  String get g08NoMistakes => 'एकही चूक न करता सोडवले.';

  @override
  String g08MistakesAlongTheWay(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'वाटेत $count चुका झाल्या.',
      one: 'वाटेत $count चूक झाली.',
    );
    return '$_temp0';
  }

  @override
  String get g08Fill => 'भरा';

  @override
  String get g08Cross => 'फुली';

  @override
  String get g08Filled => 'भरलेले';

  @override
  String get g08Crossed => 'फुली मारलेले';

  @override
  String get g09Objective => 'सहा प्रयत्नांत लपलेला पाच अक्षरी शब्द ओळखा.';

  @override
  String get g09Rule1 => 'पाच अक्षरी शब्द टाइप करा आणि पाठवण्यासाठी एंटर दाबा.';

  @override
  String get g09Rule2 => 'हिरवी टाइल म्हणजे अक्षर बरोबर आणि योग्य जागी आहे.';

  @override
  String get g09Rule3 => 'पिवळी टाइल म्हणजे अक्षर शब्दात आहे पण दुसऱ्या जागी.';

  @override
  String get g09Rule4 => 'राखाडी टाइल म्हणजे अक्षर शब्दात अजिबात नाही.';

  @override
  String get g09Rule5 => 'प्रत्येक अक्षराबद्दल कळत जाईल तसा कीबोर्ड रंगतो.';

  @override
  String get g09Rule6 =>
      'कठीण मोड (ज्योत, पहिल्या अंदाजाआधी): दाखवलेला प्रत्येक संकेत वापरावाच लागतो — हिरवी अक्षरे जागीच राहतात, पिवळी अक्षरे यावीच लागतात.';

  @override
  String get g09Tip1 =>
      'भरपूर स्वर आणि नेहमीची व्यंजने असलेल्या शब्दाने सुरुवात करा.';

  @override
  String get g09Tip2 =>
      'पुन्हा आलेल्या अक्षराला उत्तरात जितक्या वेळा ते आहे तितक्याच खुणा दिसतात.';

  @override
  String get g09HardOn => 'कठीण मोड: दिसलेले संकेत वापरावेच लागतील';

  @override
  String get g09HardOff => 'कठीण मोड बंद';

  @override
  String get g09TooShort => 'अक्षरे पुरेशी नाहीत';

  @override
  String get g09NotAWord => 'शब्दसूचीत नाही';

  @override
  String get g09RoundOver => 'डाव संपला आहे';

  @override
  String get g09UseHints => 'संकेत वापरा';

  @override
  String g09MustPlace(Object position, Object letter) {
    return '$position क्रमांकाचे अक्षर $letter असले पाहिजे.';
  }

  @override
  String g09MustContain(Object letter) {
    return 'अंदाजात $letter असलेच पाहिजे.';
  }

  @override
  String g09SolvedIn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count प्रयत्नांत सोडवले',
      one: '$count प्रयत्नात सोडवले',
    );
    return '$_temp0';
  }

  @override
  String g09StreakValue(Object count) {
    return 'सलग विजय: $count';
  }

  @override
  String get g09NextWord => 'पुढचा शब्द';

  @override
  String g09WordWas(Object word) {
    return 'शब्द होता $word';
  }

  @override
  String get g09StreakReset => 'तुमची सलग विजयमालिका खंडित झाली.';

  @override
  String get g09TryAnother => 'दुसरा करून पाहा';

  @override
  String get g09HardModeOnTooltip => 'कठीण मोड चालू आहे';

  @override
  String get g09HardModeTooltip => 'कठीण मोड (पहिल्या अंदाजाआधी)';

  @override
  String get g09Tries => 'प्रयत्न';

  @override
  String get g09Correct => 'बरोबर';

  @override
  String get g09WrongPlace => 'चुकीची जागा';

  @override
  String get g09NotInWord => 'शब्दात नाही';

  @override
  String get g09NotSubmitted => 'न पाठवलेले';

  @override
  String get g09Enter => 'एंटर';

  @override
  String get g10Objective => 'प्रत्येक दिवा बंद करा.';

  @override
  String get g10Rule1 =>
      'दिव्यावर टॅप केल्यास तो आणि त्याच्या शेजारचे चार दिवे बदलतात.';

  @override
  String get g10Rule2 => 'तिरक्या शेजाऱ्यांवर परिणाम होत नाही.';

  @override
  String get g10Rule3 => 'एकच दिवा दोनदा दाबल्यास परिणाम रद्द होतो.';

  @override
  String get g10Rule4 => 'वाटलेले प्रत्येक कोडे सोडवता येते.';

  @override
  String get g10Tip1 =>
      'वरून खाली या: आधी वरची ओळ विझवा, त्यासाठी तिच्या खालची ओळ वापरा.';

  @override
  String get g10Tip2 =>
      'क्रम महत्त्वाचा नाही — फक्त कोणते दिवे आणि किती वेळा दाबता हे महत्त्वाचे.';

  @override
  String get g10Lit => 'चालू';

  @override
  String g10AllOut(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count चालींत सर्व दिवे बंद',
      one: '$count चालीत सर्व दिवे बंद',
    );
    return '$_temp0';
  }

  @override
  String get g10Footer => 'दिवा आणि शेजारचे बदलण्यासाठी त्यावर टॅप करा.';

  @override
  String get g10On => 'चालू';

  @override
  String get g10Off => 'बंद';

  @override
  String get commonColorBlue => 'निळा';

  @override
  String get commonColorYellow => 'पिवळा';

  @override
  String get commonColorGreen => 'हिरवा';

  @override
  String get commonColorRed => 'लाल';

  @override
  String get commonColorPurple => 'जांभळा';

  @override
  String get commonColorCyan => 'आकाशी';

  @override
  String get commonColorPink => 'गुलाबी';

  @override
  String get commonColorOrange => 'नारिंगी';

  @override
  String get commonColorLime => 'पोपटी';

  @override
  String get commonColorNavy => 'गडद निळा';

  @override
  String get commonNormal => 'सामान्य';

  @override
  String get commonUndo => 'पूर्ववत';

  @override
  String get commonRestart => 'पुन्हा सुरू';

  @override
  String get commonNewPuzzle => 'नवीन कोडे';

  @override
  String get commonNextPuzzle => 'पुढचे कोडे';

  @override
  String get commonNextLevel => 'पुढची पातळी';

  @override
  String get commonPlayAgain => 'पुन्हा खेळा';

  @override
  String get commonChooseLevel => 'पातळी निवडा';

  @override
  String get commonPairs => 'जोड्या';

  @override
  String get commonFound => 'सापडले';

  @override
  String get commonWins => 'विजय';

  @override
  String commonBestTime(Object time) {
    return 'सर्वोत्तम वेळ: $time';
  }

  @override
  String get commonOutOfMoves => 'चाली संपल्या';

  @override
  String get commonDirUp => 'वर';

  @override
  String get commonDirDown => 'खाली';

  @override
  String get commonDirLeft => 'डावीकडे';

  @override
  String get commonDirRight => 'उजवीकडे';

  @override
  String get g11Objective => 'दहा अंदाजांत लपलेला चार रंगांचा कोड शोधा.';

  @override
  String get g11Rule1 =>
      'जागा निवडण्यासाठी टॅप करा, मग रंग ठेवण्यासाठी रंगावर टॅप करा.';

  @override
  String get g11Rule2 => 'चारही जागा भरल्यावर अंदाज पाठवा.';

  @override
  String get g11Rule3 => 'भरीव खुंटी म्हणजे एक रंग बरोबर आणि योग्य जागी आहे.';

  @override
  String get g11Rule4 => 'पोकळ खुंटी म्हणजे एक रंग बरोबर पण चुकीच्या जागी आहे.';

  @override
  String get g11Rule5 =>
      'खुंट्यांची जागा त्या कोणत्या स्थानाबद्दल आहेत हे सांगत नाही.';

  @override
  String get g11Tip1 => 'आधी कोणते रंग आहेत ते तपासा, मग त्यांच्या जागा शोधा.';

  @override
  String get g11Tip2 =>
      'संकेत तुम्हाला आजवर कळलेल्या सर्व गोष्टींशी जुळणारा अंदाज भरतो.';

  @override
  String g11LevelOption(Object level, Object colors) {
    return '$level · $colors रंग';
  }

  @override
  String get g11SuggestGuess => 'अंदाज सुचवा';

  @override
  String get g11Tries => 'प्रयत्न';

  @override
  String g11Cracked(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count अंदाजांत कोड भेदला',
      one: '$count अंदाजात कोड भेदला',
    );
    return '$_temp0';
  }

  @override
  String get g11OutOfGuesses => 'अंदाज संपले';

  @override
  String g11CodeWas(Object code) {
    return 'कोड होता $code.';
  }

  @override
  String get g11EmptySlot => 'रिकामी जागा';

  @override
  String get g11FilledSlot => 'भरलेली जागा';

  @override
  String g11Feedback(Object exact, Object misplaced) {
    return '$exact अचूक, $misplaced चुकीच्या जागी';
  }

  @override
  String get g11Submit => 'अंदाज पाठवा';

  @override
  String get g12Objective => 'चाली संपण्याआधी संपूर्ण पट एकाच रंगाने भरा.';

  @override
  String get g12Rule1 => 'तुमचा भाग वरच्या डाव्या कोपऱ्यातून सुरू होतो.';

  @override
  String get g12Rule2 => 'तुमचा संपूर्ण भाग रंगवण्यासाठी रंग निवडा.';

  @override
  String get g12Rule3 =>
      'त्या रंगाची लागून असलेली घरे तुमच्या भागात सामील होतात.';

  @override
  String get g12Rule4 =>
      'घरे फक्त वर, खाली, डावीकडे व उजवीकडे जोडली जातात — तिरकी कधीच नाही.';

  @override
  String get g12Tip1 =>
      'प्रत्येक रंगनमुना तो तुम्हाला किती घरे मिळवून देईल ते दाखवतो.';

  @override
  String get g12Tip2 =>
      'लगेचचा सर्वात मोठा फायदा नेहमीच सर्वोत्तम दीर्घकालीन चाल नसते.';

  @override
  String get g12PlayBestMove => 'सर्वोत्तम चाल खेळा';

  @override
  String get g12Claimed => 'काबीज';

  @override
  String g12Flooded(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count चालींत भरले',
      one: '$count चालीत भरले',
    );
    return '$_temp0';
  }

  @override
  String g12ToSpare(Object count) {
    return '$count शिल्लक.';
  }

  @override
  String g12ClaimedPercent(Object percent) {
    return '$percent% काबीज.';
  }

  @override
  String get g12CurrentColour => 'सध्याचा रंग';

  @override
  String g12Gains(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count घरे मिळतील',
      one: '$count घर मिळेल',
    );
    return '$_temp0';
  }

  @override
  String get g13Objective =>
      'जुळणाऱ्या ठिपक्यांची प्रत्येक जोडी जोडा आणि प्रत्येक घर भरा.';

  @override
  String get g13Rule1 =>
      'पाइप काढण्यासाठी एका ठिपक्यापासून त्याच्या जोडीपर्यंत ओढा.';

  @override
  String get g13Rule2 =>
      'पाइप एकमेकांना छेदू शकत नाहीत — दुसऱ्यावर काढल्यास तो कापला जातो.';

  @override
  String get g13Rule3 => 'पाइपचा काही भाग काढण्यासाठी त्यावरून मागे ओढा.';

  @override
  String get g13Rule4 => 'प्रत्येक घर झाकले तरच कोडे सुटते.';

  @override
  String get g13Tip1 =>
      'कोपऱ्यातील आणि कडांवरील ठिपक्यांपासून सुरू करा — त्यांचे मार्ग कमी असतात.';

  @override
  String get g13Tip2 =>
      'एखाद्या घरापर्यंत एकच रंग पोहोचू शकत असेल, तर त्याच रंगाने ते वापरले पाहिजे.';

  @override
  String get g13ClearAll => 'सर्व पाइप पुसा';

  @override
  String get g13Filled => 'भरलेले';

  @override
  String get g13Won => 'सर्व पाइप जोडले';

  @override
  String g13WonDetail(Object count) {
    return 'पट $count रंगांनी भरला.';
  }

  @override
  String get g13Hint => 'ठिपक्यापासून त्याच्या जोडीपर्यंत ओढा.';

  @override
  String get g14Objective => 'प्रत्येक पेटी खूण केलेल्या लक्ष्य घरावर ढकला.';

  @override
  String get g14Rule1 => 'चालण्यासाठी स्वाइप करा किंवा बाण कळा वापरा.';

  @override
  String get g14Rule2 => 'पेटीकडे चालल्यास ती एक घर पुढे ढकलली जाते.';

  @override
  String get g14Rule3 =>
      'फक्त ढकलता येते — ओढता येत नाही — आणि एका वेळी एकच पेटी.';

  @override
  String get g14Rule4 =>
      'लागून असलेल्या दोन बाजूंना भिंत असलेली पेटी पुन्हा कधीच हलत नाही.';

  @override
  String get g14Tip1 =>
      'कोपऱ्यात ढकललेल्या पेट्या अडकतात; खेळ तुम्हाला सावध करेल.';

  @override
  String get g14Tip2 =>
      'बिनधास्त पूर्ववत करा — अंदाजापेक्षा आधी नियोजन चांगले.';

  @override
  String g14Complete(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count चालींत पातळी पूर्ण',
      one: '$count चालीत पातळी पूर्ण',
    );
    return '$_temp0';
  }

  @override
  String g14Pushes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ढकला.',
      one: '$count ढकल.',
    );
    return '$_temp0';
  }

  @override
  String get g14Stuck => 'एक पेटी कोपऱ्यात अडकली आहे';

  @override
  String get g14StuckDetail => 'पूर्ववत करा किंवा पातळी पुन्हा सुरू करा.';

  @override
  String get g14Boxes => 'पेट्या';

  @override
  String get g14Done => 'पूर्ण';

  @override
  String get g14Wall => 'भिंत';

  @override
  String get g14You => 'तू';

  @override
  String get g14YouOnGoal => 'तू, लक्ष्यावर';

  @override
  String get g14Box => 'पेटी';

  @override
  String get g14BoxOnGoal => 'पेटी, लक्ष्यावर';

  @override
  String get g14Goal => 'लक्ष्य';

  @override
  String get g14Floor => 'जमीन';

  @override
  String get g14LevelFirstSteps => 'पहिली पावले';

  @override
  String get g14LevelTwoBoxes => 'दोन पेट्या';

  @override
  String get g14LevelCornerStore => 'कोपऱ्यावरचे दुकान';

  @override
  String get g14LevelSideBySide => 'शेजारी शेजारी';

  @override
  String get g14LevelCorridor => 'बोळ';

  @override
  String get g14LevelCrossing => 'चौफुली';

  @override
  String get g14LevelThreeInARow => 'ओळीत तीन';

  @override
  String get g14LevelAroundTheBlock => 'इमारतीभोवती';

  @override
  String get g14LevelPantry => 'कोठार';

  @override
  String get g14LevelZigZag => 'नागमोडी';

  @override
  String get g14LevelFourCorners => 'चार कोपरे';

  @override
  String get g14LevelWarehouse => 'गोदाम';

  @override
  String get g15Objective =>
      'प्रत्येक टाइल स्रोताशी जोडली जाईल असे पाइप फिरवा.';

  @override
  String get g15Rule1 =>
      'टाइल घड्याळाच्या दिशेने पाव वळण फिरवण्यासाठी टॅप करा.';

  @override
  String get g15Rule2 => 'पाणी वरच्या डाव्या कोपऱ्यातून वाहते.';

  @override
  String get g15Rule3 => 'पाणी भरलेले पाइप ठळक दिसतात; कोरडे फिकट राहतात.';

  @override
  String get g15Rule4 =>
      'प्रत्येक टाइलला पाणी मिळाले आणि एकही पाइप उघडा नसेल तर कोडे सुटते.';

  @override
  String get g15Tip1 =>
      'स्रोतापासून बाहेर जात काम करा — पाणी मिळालेली टाइल निश्चित असते.';

  @override
  String get g15Tip2 => 'कोपऱ्यातील आणि कडेच्या टाइलना योग्य दिशा कमी असतात.';

  @override
  String get g15FixTile => 'एक टाइल बसवा';

  @override
  String get g15Turns => 'वळणे';

  @override
  String get g15Fed => 'पाणी';

  @override
  String g15Won(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count वळणांत जाळे पूर्ण',
      one: '$count वळणात जाळे पूर्ण',
    );
    return '$_temp0';
  }

  @override
  String get g15Hint => 'टाइल फिरवण्यासाठी तिच्यावर टॅप करा.';

  @override
  String g15Tile(Object sides, Object state) {
    return 'उघड्या बाजू $sides, $state';
  }

  @override
  String g15SourceTile(Object sides, Object state) {
    return 'स्रोत, उघड्या बाजू $sides, $state';
  }

  @override
  String get g15Flowing => 'पाणी वाहते';

  @override
  String get g15Dry => 'कोरडे';

  @override
  String get g16Objective =>
      'रंगांचा क्रम पुन्हा करा. प्रत्येक फेरीत तो एकाने वाढतो.';

  @override
  String get g16Rule1 => 'बटणे क्रमाने उजळताना पाहा.';

  @override
  String get g16Rule2 => 'त्याच क्रमाने त्यांवर टॅप करा.';

  @override
  String get g16Rule3 => 'एक चुकीचे बटण आणि डाव संपतो.';

  @override
  String get g16Rule4 => 'दर पाच फेऱ्यांनी क्रम वेगवान होतो.';

  @override
  String get g16Tip1 =>
      'रंगांची नावे मोठ्याने म्हणा — दृश्यापेक्षा आवाज लक्षात ठेवणे सोपे.';

  @override
  String get g16Tip2 =>
      'लांब क्रम पूर्ण यादी म्हणून पाठ न करता जोड्यांमध्ये विभागा.';

  @override
  String get g16PressStart => 'खेळण्यासाठी सुरू करा दाबा';

  @override
  String get g16Watch => 'क्रम पाहा…';

  @override
  String g16YourTurn(Object count) {
    return 'तुमची पाळी — $count बाकी';
  }

  @override
  String g16Reached(Object level) {
    return 'तुम्ही पातळी $level गाठली';
  }

  @override
  String g16Lit(Object color) {
    return '$color, उजळला';
  }

  @override
  String get g17Objective => 'कमीत कमी चालींत प्रत्येक जुळणारी जोडी शोधा.';

  @override
  String get g17Rule1 => 'पत्ता उलटण्यासाठी त्यावर टॅप करा.';

  @override
  String get g17Rule2 => 'दोन पत्ते उलटा: जुळले तर उघडेच राहतात.';

  @override
  String get g17Rule3 => 'जुळले नाहीत तर दोन्ही पुन्हा पालथे होतात.';

  @override
  String get g17Rule4 => 'दोन पत्ते उलटणे म्हणजे एक चाल.';

  @override
  String get g17Tip1 =>
      'एका वेळी एक कोपरा घ्या — चिन्हापेक्षा जागा लक्षात ठेवणे सोपे.';

  @override
  String get g17Tip2 =>
      'नवीन पत्ता उलटताना तो काय आहे आणि कुठे आहे हे मनात म्हणा.';

  @override
  String g17Won(num count, Object time) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count चालींत सर्व जोड्या सापडल्या · $time',
      one: '$count चालीत सर्व जोड्या सापडल्या · $time',
    );
    return '$_temp0';
  }

  @override
  String get g17NewDeal => 'नवीन डाव';

  @override
  String get g17Hint => 'जोडी शोधण्यासाठी दोन पत्त्यांवर टॅप करा.';

  @override
  String get g17Matched => 'जुळले';

  @override
  String get g17FaceUp => 'उघडा';

  @override
  String get g17FaceDown => 'पालथा';

  @override
  String g17Card(Object number, Object state) {
    return 'पत्ता $number, $state';
  }

  @override
  String g17CardSymbol(Object number, Object state, Object symbol) {
    return 'पत्ता $number, $state, चिन्ह $symbol';
  }

  @override
  String get g18Objective =>
      'संगणकाने तुमची जहाजे बुडवण्याआधी त्याची पाचही जहाजे बुडवा.';

  @override
  String get g18Rule1 => 'मारा करण्यासाठी शत्रूच्या जाळीतील घरावर टॅप करा.';

  @override
  String get g18Rule2 => 'लाल घर म्हणजे निशाणा लागला, फिकट ठिपका म्हणजे हुकला.';

  @override
  String get g18Rule3 => 'जहाजे 5, 4, 3, 3 आणि 2 घरांची आहेत.';

  @override
  String get g18Rule4 =>
      'तुमच्या प्रत्येक माऱ्यानंतर संगणक प्रत्युत्तर देतो. त्याचा नेम मेनूमधून निवडा: सोपे म्हणजे यादृच्छिक मारा, सामान्य निशाण्याभोवती शोधतो, कठीण तुमची जहाजे असू शकतात तिथे मारतो.';

  @override
  String get g18Tip1 =>
      'तिरक्या जाळीच्या पद्धतीने मारा करा — एकही जहाज सुटू शकत नाही.';

  @override
  String get g18Tip2 =>
      'निशाणा लागल्यावर उरलेला भाग शोधण्यासाठी ओळ आणि स्तंभ तपासा.';

  @override
  String get g18FirstShot => 'पहिला मारा करा.';

  @override
  String get g18YouSank => 'तुम्ही शत्रूचे जहाज बुडवले!';

  @override
  String get g18Hit => 'अचूक निशाणा!';

  @override
  String get g18Miss => 'हुकला.';

  @override
  String g18TheySank(Object event) {
    return '$event त्यांनी तुमचे एक जहाज बुडवले.';
  }

  @override
  String get g18Opponent => 'प्रतिस्पर्धी';

  @override
  String get g18AiEasy => 'सोपे — यादृच्छिक मारा';

  @override
  String get g18AiNormal => 'सामान्य — निशाण्यानंतर शोधतो';

  @override
  String get g18AiHard => 'कठीण — जहाजे बसतील तिथे मारतो';

  @override
  String get g18Shots => 'मारे';

  @override
  String get g18Enemy => 'शत्रू';

  @override
  String get g18Yours => 'तुमचे';

  @override
  String g18Won(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count माऱ्यांत शत्रूचा आरमार नष्ट',
      one: '$count माऱ्यात शत्रूचा आरमार नष्ट',
    );
    return '$_temp0';
  }

  @override
  String get g18Lost => 'तुमचा आरमार बुडाला';

  @override
  String get g18NewBattle => 'नवीन लढाई';

  @override
  String get g18EnemyWaters => 'शत्रूचा समुद्र';

  @override
  String get g18TapToFire => 'मारा करण्यासाठी टॅप करा';

  @override
  String get g18YourFleet => 'तुमचा आरमार';

  @override
  String get g18IncomingFire => 'शत्रूचा मारा';

  @override
  String get g18HitCell => 'निशाणा';

  @override
  String g18HitSunk(Object ship) {
    return 'निशाणा, $ship बुडाले';
  }

  @override
  String get g18MissCell => 'हुकला';

  @override
  String get g18Unknown => 'अज्ञात';

  @override
  String get g18Carrier => 'विमानवाहू';

  @override
  String get g18Battleship => 'युद्धनौका';

  @override
  String get g18Cruiser => 'क्रूझर';

  @override
  String get g18Submarine => 'पाणबुडी';

  @override
  String get g18Destroyer => 'विनाशिका';

  @override
  String get g19Objective => 'एकेक अक्षर करून लपलेला शब्द ओळखा.';

  @override
  String get g19Rule1 => 'अंदाज करण्यासाठी अक्षरावर टॅप करा.';

  @override
  String get g19Rule2 => 'बरोबर अक्षरे जिथे जिथे येतात तिथे उघडतात.';

  @override
  String get g19Rule3 =>
      'प्रत्येक चुकीच्या अक्षराने आकृतीचा आणखी एक भाग काढला जातो.';

  @override
  String get g19Rule4 => 'सहा चुकीचे अंदाज झाले की डाव हरता.';

  @override
  String get g19Tip1 => 'स्वरांपासून सुरू करा — प्रत्येक शब्दात किमान एक असतो.';

  @override
  String get g19Tip2 =>
      'विषय हा खरा संकेत आहे; पर्याय कमी करण्यासाठी तो वापरा.';

  @override
  String get g19WordLength => 'शब्दाची लांबी';

  @override
  String get g19AnyLength => 'कोणतीही लांबी';

  @override
  String get g19Easy => 'सोपे — 8 किंवा जास्त अक्षरे';

  @override
  String get g19Medium => 'मध्यम — 7 अक्षरे';

  @override
  String get g19Hard => 'कठीण — 6 किंवा कमी अक्षरे';

  @override
  String get g19Lives => 'जीव';

  @override
  String g19YouGot(Object word) {
    return 'तुम्ही \"$word\" ओळखले';
  }

  @override
  String g19WordWas(Object word) {
    return 'शब्द होता \"$word\"';
  }

  @override
  String get g19NextWord => 'पुढचा शब्द';

  @override
  String g19WordLabel(Object letters) {
    return 'शब्द: $letters';
  }

  @override
  String get g19Blank => 'कोरे';

  @override
  String get g19NotTried => 'न वापरलेले';

  @override
  String get g19Correct => 'बरोबर';

  @override
  String get g19Wrong => 'चूक';

  @override
  String g19WrongGuesses(Object count, Object max) {
    return '$max पैकी $count चुकीचे अंदाज';
  }

  @override
  String get g19TopicAnimals => 'प्राणी';

  @override
  String get g19TopicFood => 'खाद्य आणि पेये';

  @override
  String get g19TopicPlaces => 'ठिकाणे';

  @override
  String get g19TopicScience => 'विज्ञान';

  @override
  String get g19TopicSport => 'खेळ आणि क्रीडा';

  @override
  String get g19TopicArt => 'संगीत आणि कला';

  @override
  String get g19TopicEveryday => 'दैनंदिन';

  @override
  String get g20Objective => 'अक्षरांच्या जाळीतील प्रत्येक लपलेला शब्द शोधा.';

  @override
  String get g20Rule1 =>
      'शब्द उलटे आणि तिरके धरून कोणत्याही दिशेने असू शकतात — सोप्या पातळीवर मात्र फक्त डावीकडून उजवीकडे किंवा वरून खाली.';

  @override
  String get g20Rule2 =>
      'मेनूमधून सोपे (10×10), सामान्य (12×12) किंवा कठीण (14×14) निवडा.';

  @override
  String get g20Rule3 =>
      'शब्द निवडण्यासाठी पहिल्या अक्षरापासून शेवटच्या अक्षरापर्यंत ओढा.';

  @override
  String get g20Rule4 => 'सापडलेले शब्द ठळक होतात आणि यादीतून खोडले जातात.';

  @override
  String get g20Rule5 => 'सर्व शब्द सापडले की कोडे पूर्ण होते.';

  @override
  String get g20Tip1 =>
      'आधी दुर्मीळ अक्षरे शोधा — त्यामुळे पर्याय पटकन कमी होतात.';

  @override
  String get g20Tip2 => 'तिरक्या रेषा तपासा; त्या सहज नजरेतून सुटतात.';

  @override
  String g20LevelOption(Object level, Object size, Object count) {
    return '$level — $size×$size, $count शब्द';
  }

  @override
  String g20LevelOptionForwards(Object level, Object size, Object count) {
    return '$level — $size×$size, $count शब्द, फक्त सरळ दिशेने';
  }

  @override
  String g20Won(Object time) {
    return '$time मध्ये सर्व शब्द सापडले';
  }

  @override
  String g20LetterFound(Object letter) {
    return '$letter, सापडले';
  }

  @override
  String get commonConflict => 'संघर्ष';

  @override
  String commonDigit(Object digit) {
    return 'अंक $digit';
  }

  @override
  String get commonNewBoard => 'नवीन पट';

  @override
  String get commonNeeded => 'आवश्यक';

  @override
  String get commonFilled => 'भरलेले';

  @override
  String get commonUndecided => 'अनिश्चित';

  @override
  String get commonCrossed => 'फुली मारलेले';

  @override
  String get commonTarget => 'लक्ष्य';

  @override
  String get g22Objective =>
      'टाइल 1 ते 8 क्रमाने येईपर्यंत सरकवा, रिकामी जागा शेवटी.';

  @override
  String get g22Rule1 => 'रिकाम्या जागेशेजारील टाइलवर टॅप करून ती तिथे सरकवा.';

  @override
  String get g22Rule2 => 'ओळीत किंवा स्तंभात पुढच्या टाइल एकत्र सरकतात.';

  @override
  String get g22Rule3 => 'प्रत्येक डाव सोडवता येतोच.';

  @override
  String get g22Tip1 =>
      'आधी वरची ओळ, मग डावा स्तंभ पूर्ण करा — उरते ते 2×2 कोडे.';

  @override
  String get g22Tip2 =>
      'लक्ष्य तुमच्या सुरुवातीच्या पटावरून शक्य असलेल्या कमीत कमी चाली दाखवते.';

  @override
  String get g22Perfect => 'परिपूर्ण — कमीत कमी शक्य चालींत सोडवले';

  @override
  String g22Solved(num count, Object best) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count चालींत सोडवले (सर्वोत्तम शक्य $best)',
      one: '$count चालीत सोडवले (सर्वोत्तम शक्य $best)',
    );
    return '$_temp0';
  }

  @override
  String get g22Hint => 'रिकाम्या जागेशेजारील टाइल सरकवण्यासाठी टॅप करा.';

  @override
  String get g22Gap => 'रिकामी जागा';

  @override
  String g22Tile(Object value, Object row, Object col) {
    return 'टाइल $value, ओळ $row, स्तंभ $col';
  }

  @override
  String get g22InPlace => 'जागेवर';

  @override
  String get g22CanMove => 'हलवता येते';

  @override
  String get g23Objective =>
      'प्रत्येक पांढऱ्या घरात 1–9 भरा, म्हणजे प्रत्येक गटाची बेरीज त्याच्या इशाऱ्याइतकी होईल.';

  @override
  String get g23Rule1 => 'कर्णरेषेच्या वरचा इशारा उजवीकडील गटाची बेरीज असते.';

  @override
  String get g23Rule2 => 'कर्णरेषेखालचा इशारा खालील गटाची बेरीज असते.';

  @override
  String get g23Rule3 => 'एका गटात कोणताही अंक पुन्हा येऊ शकत नाही.';

  @override
  String get g23Rule4 => 'घरावर टॅप करा, मग ठेवण्यासाठी अंकावर टॅप करा.';

  @override
  String get g23Tip1 =>
      'टोकाच्या बेरजेचे छोटे गट हा सुरुवातीचा मार्ग: दोन घरांत 3 म्हणजे फक्त 1 आणि 2.';

  @override
  String get g23Tip2 =>
      'दोन गटांत सामाईक असलेल्या घरावर दोन बंधने असतात — तिथून सुरू करा.';

  @override
  String get g23Reveal => 'उत्तर दाखवा';

  @override
  String get g23Boards => 'पट';

  @override
  String get g23Won => 'प्रत्येक बेरीज जुळली';

  @override
  String get g23Block => 'बंद घर';

  @override
  String g23Clue(Object parts) {
    return 'इशारा: $parts';
  }

  @override
  String g23ClueDown(Object sum) {
    return 'खाली $sum';
  }

  @override
  String g23ClueAcross(Object sum) {
    return 'आडवी $sum';
  }

  @override
  String get g24Objective =>
      'कोणत्याही ओळीत किंवा स्तंभात संख्या पुन्हा येणार नाही अशी घरे छायांकित करा.';

  @override
  String get g24Rule1 =>
      'छायांकनासाठी एकदा, वर्तुळासाठी पुन्हा, पुसण्यासाठी आणखी एकदा टॅप करा.';

  @override
  String get g24Rule2 => 'दोन छायांकित घरांची बाजू कधीच सामाईक नसावी.';

  @override
  String get g24Rule3 =>
      'सर्व छायांकित नसलेली घरे एकाच जोडलेल्या भागात राहिली पाहिजेत.';

  @override
  String get g24Rule4 => 'फक्त पुन्हा आलेली संख्याच छायांकित करणे उपयोगी असते.';

  @override
  String get g24Tip1 => 'एका रेषेत तीन सारख्या संख्या असतील तर मधली राहते.';

  @override
  String get g24Tip2 =>
      'वर्तुळ ही स्वतःसाठी नोंद आहे — जी घरे राहणारच हे सिद्ध केले त्यांसाठी वापरा.';

  @override
  String get g24Repeats => 'ओळीत किंवा स्तंभात अजूनही संख्या पुन्हा येते.';

  @override
  String get g24Touching => 'दोन छायांकित घरे लागून आहेत.';

  @override
  String get g24NotRepeat => 'छायांकित घरातील संख्या पुन्हा आलेली नव्हती.';

  @override
  String get g24Split => 'छायांकित नसलेली घरे वेगवेगळ्या भागांत विभागली आहेत.';

  @override
  String get g24ShadeOne => 'एक घर छायांकित करा';

  @override
  String get g24Shaded => 'छायांकित';

  @override
  String get g24Won => 'प्रत्येक ओळ आणि स्तंभ अचूक';

  @override
  String get g24Hint => 'छायांकित करण्यासाठी घरावर टॅप करा.';

  @override
  String get commonShaded => 'छायांकित';

  @override
  String get g24CircledState => 'वर्तुळात';

  @override
  String get g25Objective =>
      'प्रत्येक संख्या तेवढ्याच आकाराच्या बेटावर आणि बाकीचा एकच जोडलेला समुद्र होईल अशी जाळी रंगवा.';

  @override
  String get g25Rule1 => 'घरावर टॅप करून बदला: रिकामे → समुद्र → बेट → रिकामे.';

  @override
  String get g25Rule2 =>
      'प्रत्येक बेटावर एकच संख्या असते, ती त्याच्या आकाराइतकी.';

  @override
  String get g25Rule3 => 'बेटे एकमेकांना बाजूने कधीच लागत नाहीत.';

  @override
  String get g25Rule4 => 'समुद्र एकसंध असतो आणि त्यात 2×2 चा ठोकळा नसतो.';

  @override
  String get g25Tip1 =>
      'दोन संख्यांमधील घर समुद्रच असले पाहिजे — ते दोघांचे असू शकत नाही.';

  @override
  String get g25Tip2 => '1 पासून सुरू करा: 1 चा प्रत्येक शेजारी समुद्र आहे.';

  @override
  String get g25Pool => 'एक 2×2 ठोकळा पूर्ण समुद्र आहे.';

  @override
  String get g25SeaSplit => 'समुद्र वेगवेगळ्या भागांत विभागला आहे.';

  @override
  String get g25BadIsland => 'एका बेटाचा आकार चुकीचा आहे.';

  @override
  String g25Undecided(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count घरे अजून अनिश्चित.',
      one: '$count घर अजून अनिश्चित.',
    );
    return '$_temp0';
  }

  @override
  String get g25PaintOne => 'एक घर रंगवा';

  @override
  String get g25Sea => 'समुद्र';

  @override
  String get g25Left => 'उरले';

  @override
  String get g25Won => 'प्रत्येक बेटाचा आकार बरोबर';

  @override
  String g25IslandOf(Object size) {
    return '$size आकाराचे बेट';
  }

  @override
  String get g25SeaState => 'समुद्र';

  @override
  String get g25IslandState => 'बेट';

  @override
  String get g26Objective => 'ठिपक्यांवरून एकच बंद वळसा काढा.';

  @override
  String get g26Rule1 =>
      'दोन ठिपक्यांमध्ये टॅप करून बदला: काही नाही → रेषा → फुली → काही नाही.';

  @override
  String get g26Rule2 =>
      'संख्या सांगते की त्या घराच्या चार बाजूंपैकी किती बाजू वळसा वापरतो.';

  @override
  String get g26Rule3 => 'वळशाला फाटे फुटत नाहीत आणि तो स्वतःला छेदत नाही.';

  @override
  String get g26Rule4 => 'सर्व रेषांचा मिळून एकच वळसा झाला पाहिजे, अनेक नव्हे.';

  @override
  String get g26Tip1 =>
      '0 म्हणजे एकही बाजू वापरली नाही — लगेच चारही बाजूंवर फुली मारा.';

  @override
  String get g26Tip2 =>
      'फुल्या रेषांइतक्याच उपयोगी: एक बाजू बाद केल्यास बाकीच्या शक्यता कमी होतात.';

  @override
  String get g26Start => 'रेषा काढण्यासाठी दोन ठिपक्यांमध्ये टॅप करा.';

  @override
  String get g26Branch => 'एका ठिपक्याला दोनपेक्षा जास्त रेषा आहेत.';

  @override
  String get g26WrongClue => 'एक संख्या तिच्या बाजूंशी जुळत नाही.';

  @override
  String get g26LooseEnd => 'रेषेचे एक टोक मोकळे आहे.';

  @override
  String get g26TwoLoops => 'एकापेक्षा जास्त वळसे आहेत.';

  @override
  String get g26DrawOne => 'एक रेषा काढा';

  @override
  String get g26Lines => 'रेषा';

  @override
  String get g26Won => 'एक अचूक वळसा';

  @override
  String g26EdgeAcross(Object row, Object col, Object state) {
    return 'ओळ $row, स्तंभ $col पासून आडवी बाजू, $state';
  }

  @override
  String g26EdgeDown(Object row, Object col, Object state) {
    return 'ओळ $row, स्तंभ $col पासून उभी बाजू, $state';
  }

  @override
  String get commonBlank => 'कोरे';

  @override
  String get g26Line => 'रेषा';

  @override
  String get g27Objective =>
      'कोणतेही दोन दिवे एकमेकांवर प्रकाश न टाकता प्रत्येक पांढरे घर उजळा.';

  @override
  String get g27Rule1 =>
      'पांढऱ्या घरावर टॅप करून बदला: रिकामे → दिवा → फुली → रिकामे.';

  @override
  String get g27Rule2 =>
      'दिवा स्वतःचे घर उजळतो आणि भिंत अडवेपर्यंत ओळीत व स्तंभात प्रकाश टाकतो.';

  @override
  String get g27Rule3 => 'कोणत्याही दिव्याचा प्रकाश दुसऱ्या दिव्यावर पडू नये.';

  @override
  String get g27Rule4 =>
      'संख्या असलेल्या भिंतीला नेमके तेवढेच दिवे लागून असले पाहिजेत.';

  @override
  String get g27Tip1 => '0 शेजारची चारही घरे बाद करतो — लगेच फुली मारा.';

  @override
  String get g27Tip2 =>
      '4 म्हणजे चारही घरांत दिवे; कोपऱ्यातील 3 ही जवळजवळ तितकेच निश्चित.';

  @override
  String get g27SeeEachOther => 'दोन दिव्यांचा प्रकाश एकमेकांवर पडतो आहे.';

  @override
  String get g27WrongClue =>
      'एका संख्या असलेल्या भिंतीजवळ दिव्यांची संख्या चुकीची आहे.';

  @override
  String g27Dark(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count घरे अजून अंधारात.',
      one: '$count घर अजून अंधारात.',
    );
    return '$_temp0';
  }

  @override
  String get g27PlaceOne => 'एक दिवा ठेवा';

  @override
  String get g27Bulbs => 'दिवे';

  @override
  String get g27DarkPill => 'अंधार';

  @override
  String get g27Won => 'प्रत्येक घर उजळले';

  @override
  String get commonWall => 'भिंत';

  @override
  String g27WallNeeding(Object count) {
    return '$count दिवे हवी असलेली भिंत';
  }

  @override
  String get g27Lit => 'उजळलेले';

  @override
  String get g27DarkState => 'अंधारे';

  @override
  String get g27Bulb => 'दिवा';

  @override
  String get g28Objective =>
      'ओळ आणि स्तंभाच्या संख्यांशी जुळवत प्रत्येक झाडाशेजारी एक तंबू ठोका.';

  @override
  String get g28Rule1 => 'घरावर टॅप करून बदला: रिकामे → तंबू → गवत → रिकामे.';

  @override
  String get g28Rule2 =>
      'प्रत्येक तंबूची जोडी वर, खाली, डावीकडे किंवा उजवीकडील एका झाडाशी असते.';

  @override
  String get g28Rule3 => 'कोणतेही दोन तंबू लागू नयेत, कोपऱ्यातसुद्धा नाही.';

  @override
  String get g28Rule4 =>
      'संख्या त्या ओळीत किंवा स्तंभात किती तंबू हवेत ते सांगतात.';

  @override
  String get g28Tip1 => '0 असलेली ओळ किंवा स्तंभ लगेच गवताने भरता येते.';

  @override
  String get g28Tip2 =>
      'फक्त एकच मोकळा शेजारी असलेल्या झाडाचा तंबू तिथेच येतो.';

  @override
  String get g28Touching => 'दोन तंबू एकमेकांना लागले आहेत.';

  @override
  String get g28NoPairing => 'तंबू आणि झाडांच्या जोड्या जुळत नाहीत.';

  @override
  String get g28WrongCount => 'एका ओळीची किंवा स्तंभाची संख्या जुळत नाही.';

  @override
  String g28Left(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'आणखी $count तंबू ठोकायचे.',
      one: 'आणखी $count तंबू ठोकायचा.',
    );
    return '$_temp0';
  }

  @override
  String get g28PitchOne => 'एक तंबू ठोका';

  @override
  String get g28Tents => 'तंबू';

  @override
  String get g28Trees => 'झाडे';

  @override
  String get g28Won => 'प्रत्येक झाडाला तंबू मिळाला';

  @override
  String g28ColumnNeeds(num count, Object column) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'स्तंभ $column ला $count तंबू हवेत',
      one: 'स्तंभ $column ला $count तंबू हवा',
    );
    return '$_temp0';
  }

  @override
  String g28RowNeeds(num count, Object row) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ओळ $row ला $count तंबू हवेत',
      one: 'ओळ $row ला $count तंबू हवा',
    );
    return '$_temp0';
  }

  @override
  String get g28Tree => 'झाड';

  @override
  String get g28Tent => 'तंबू';

  @override
  String get g28Grass => 'गवत';

  @override
  String get g29Objective =>
      'प्रत्येक ओळ आणि स्तंभ त्याच्या इशाऱ्याशी जुळेल अशी घरे भरा.';

  @override
  String get g29Rule1 =>
      'घरावर टॅप करून बदला: अज्ञात → भरलेले → कोरून काढलेले → अज्ञात.';

  @override
  String get g29Rule2 =>
      'इशारा त्या रेषेतील भरलेल्या सलग गटांची लांबी क्रमाने सांगतो.';

  @override
  String get g29Rule3 => 'दोन गटांमध्ये किमान एक कोरलेले घर असते.';

  @override
  String get g29Rule4 =>
      'प्रत्येक ओळ आणि स्तंभ बरोबर वाचला गेला की आकार सापडतो.';

  @override
  String get g29Tip1 => 'रेषेच्या लांबीइतका इशारा असेल तर पूर्ण रेषा भरा.';

  @override
  String get g29Tip2 =>
      'घर कोरून काढणे भरण्याइतकेच उपयोगी — त्यामुळे गट वेगळे होतात.';

  @override
  String get g29SettleOne => 'एक घर निश्चित करा';

  @override
  String get g29Lines => 'रेषा';

  @override
  String get g29Won => 'आकार बरोबर जुळला';

  @override
  String get g29NewShape => 'नवीन आकार';

  @override
  String g29ToMatch(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count रेषा जुळायच्या बाकी.',
      one: '$count रेषा जुळायची बाकी.',
    );
    return '$_temp0';
  }

  @override
  String g29ColumnClue(Object column, Object runs) {
    return 'स्तंभ $column इशारा $runs';
  }

  @override
  String g29RowClue(Object row, Object runs) {
    return 'ओळ $row इशारा $runs';
  }

  @override
  String get g29Zero => 'शून्य';

  @override
  String get g29FilledState => 'भरलेले';

  @override
  String get g29Carved => 'कोरलेले';

  @override
  String get g30Objective =>
      'प्रत्येक ओळ आणि स्तंभात प्रत्येक अंक एकदाच आणि प्रत्येक पिंजरा लक्ष्य गाठेल अशी जाळी भरा.';

  @override
  String get g30Rule1 => 'घरावर टॅप करा, मग ठेवण्यासाठी अंकावर टॅप करा.';

  @override
  String get g30Rule2 =>
      'पिंजरा म्हणजे ठळक रेषेने वेढलेला गट; त्याच्या लेबलवर लक्ष्य आणि क्रिया असते.';

  @override
  String get g30Rule3 => 'वजाबाकी आणि भागाकार कोणत्याही क्रमाने चालतात.';

  @override
  String get g30Rule4 => 'फक्त संख्या असलेल्या पिंजऱ्यात तोच अंक येतो.';

  @override
  String get g30Tip1 => 'एका घराचे पिंजरे फुकटचे — आधी ते भरा.';

  @override
  String get g30Tip2 =>
      'मोठा गुणाकार असलेल्या दोन घरांच्या पिंजऱ्याला सहसा कमी पर्याय असतात.';

  @override
  String get g30FillOne => 'एक घर भरा';

  @override
  String get g30Cages => 'पिंजरे';

  @override
  String get g30Won => 'प्रत्येक पिंजरा जुळला';

  @override
  String g30Holds(Object target) {
    return 'या घरात $target येते.';
  }

  @override
  String g30Makes(Object target, Object count) {
    return 'या पिंजऱ्यातील घरे $count, लक्ष्य $target.';
  }

  @override
  String g30CageAnchor(Object label) {
    return 'पिंजरा $label';
  }

  @override
  String get commonCpu => 'CPU';

  @override
  String get commonComputerWins => 'संगणक जिंकला.';

  @override
  String get commonComputerThinking => 'संगणक विचार करत आहे…';

  @override
  String get commonDraw => 'बरोबरी.';

  @override
  String get commonYourTurnBlack => 'तुमची पाळी — तुम्ही काळे आहात.';

  @override
  String get commonWinningLine => 'विजयी रेषा';

  @override
  String get commonSelected => 'निवडलेले';

  @override
  String get commonCanMoveHere => 'येथे चाल करता येईल';

  @override
  String get commonPuzzle => 'कोडे';

  @override
  String get g31Objective =>
      'बेरीज बरोबर येईल असे प्रत्येक अक्षर कोणता अंक आहे ते शोधा.';

  @override
  String get g31Rule1 =>
      'अक्षरावर टॅप करा, मग त्याला देण्यासाठी अंकावर टॅप करा.';

  @override
  String get g31Rule2 => 'प्रत्येक अक्षराचा अंक वेगळा असतो.';

  @override
  String get g31Rule3 => 'कोणताही शब्द शून्याने सुरू होत नाही.';

  @override
  String get g31Rule4 => 'बेरीज बरोबर झाली की कोडे पूर्ण होते.';

  @override
  String get g31Tip1 => 'मोठ्या उत्तराचे पहिले अक्षर जवळजवळ नेहमी 1 असते.';

  @override
  String get g31Tip2 => 'आधी सर्वात उजवा स्तंभ सोडवा — तिथे हातचा येत नाही.';

  @override
  String get g31ChoosePuzzle => 'कोडे निवडा';

  @override
  String get g31RevealLetter => 'एक अक्षर उघडा';

  @override
  String get g31Letters => 'अक्षरे';

  @override
  String g31Solved(Object puzzle) {
    return '$puzzle — सोडवले';
  }

  @override
  String g31PuzzleLabel(Object puzzle) {
    return 'कोडे: $puzzle';
  }

  @override
  String get g31AssignAll => 'बेरीज तपासण्यासाठी प्रत्येक अक्षराला अंक द्या.';

  @override
  String g31Correct(Object total) {
    return '$total — बरोबर';
  }

  @override
  String g31Wrong(Object total, Object target) {
    return '$total येते, पण उत्तर $target वाचते';
  }

  @override
  String g31Letter(Object letter) {
    return 'अक्षर $letter';
  }

  @override
  String get g31Unassigned => 'अंक दिलेला नाही';

  @override
  String get g31InUse => 'वापरात';

  @override
  String get g32Objective =>
      'प्रत्येक ओळ, स्तंभ आणि दोन्ही कर्णांची बेरीज सारखी येईल अशा संख्या लावा.';

  @override
  String get g32Rule1 => 'घरावर टॅप करा, मग ठेवण्यासाठी संख्येवर टॅप करा.';

  @override
  String get g32Rule2 => 'प्रत्येक संख्या नेमकी एकदाच वापरली जाते.';

  @override
  String get g32Rule3 => 'गडद घरे आधीच भरलेली आहेत आणि ती हलवता येत नाहीत.';

  @override
  String get g32Rule4 => 'पटावरील संख्या पुन्हा ठेवल्यास ती नव्या जागी जाते.';

  @override
  String get g32Tip1 => '3×3 चे मधले घर नेहमी मधली संख्या, 5, असते.';

  @override
  String get g32Tip2 => 'भरलेली पण चुकीची रेषा लाल दिसते.';

  @override
  String g32LevelOption(Object rows, Object cols, Object total) {
    return '$rows×$cols · बेरीज $total';
  }

  @override
  String get g32FillOne => 'एक घर भरा';

  @override
  String get commonPlaced => 'ठेवलेले';

  @override
  String get g32Lines => 'रेषा';

  @override
  String g32Won(Object total) {
    return 'प्रत्येक रेषेची बेरीज $total';
  }

  @override
  String g32MustSum(Object total) {
    return 'प्रत्येक रेषेची बेरीज $total असली पाहिजे.';
  }

  @override
  String get g32Given => 'दिलेले';

  @override
  String get g32LineWrong => 'रेषा चुकीची';

  @override
  String g32Number(Object number) {
    return 'संख्या $number';
  }

  @override
  String get g32PlacedState => 'ठेवलेली';

  @override
  String get g33Objective =>
      'दिलेल्या इनपुटसाठी सर्किटचे आउटपुट काय येईल ते शोधा.';

  @override
  String get g33Rule1 =>
      'प्रत्येक फेरीत इनपुट बिट दिले जातात. त्यांचा गेटमधून मागोवा घ्या.';

  @override
  String get g33Rule2 => 'मग आउटपुटचा अंदाज सांगा: 0 किंवा 1 वर टॅप करा.';

  @override
  String get g33Rule3 =>
      'उत्तर दिल्यावर तारा उजळतात आणि खरे काय घडले ते दिसते.';

  @override
  String g33Rule4(Object count) {
    return 'सलग बरोबर उत्तरांनी मालिका बनते. हाताने बनवलेल्या $count सर्किटनंतर यादृच्छिक सर्किट येते: दर फेरीला नवीन.';
  }

  @override
  String get g33Tip1 => 'वरून खाली जा आणि प्रत्येक तारेचे मूल्य लिहीत जा.';

  @override
  String get g33Tip2 => 'NAND आणि NOR म्हणजे उलट उत्तर असलेले AND आणि OR.';

  @override
  String get g33ChooseCircuit => 'सर्किट निवडा';

  @override
  String get g33RandomOption => 'यादृच्छिक सर्किट (दर फेरीला नवीन)';

  @override
  String get g33RandomCircuit => 'यादृच्छिक सर्किट';

  @override
  String g33HalfAdder(Object formula) {
    return 'हाफ अ‍ॅडर कॅरी: $formula';
  }

  @override
  String get g33Majority => 'बहुमत: दोन किंवा अधिक इनपुट 1 आहेत';

  @override
  String g33Correct(Object value) {
    return 'बरोबर — आउटपुट $value आहे';
  }

  @override
  String g33WrongOutput(Object value, Object guess) {
    return 'आउटपुट $value आहे, $guess नाही';
  }

  @override
  String get g33NextCircuit => 'पुढचे सर्किट';

  @override
  String g33Depth(num count, Object depth) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'खोली $depth · $count गेट',
      one: 'खोली $depth · $count गेट',
    );
    return '$_temp0';
  }

  @override
  String get g33Another => 'दुसरे सर्किट';

  @override
  String get g33NewInputs => 'नवीन इनपुट, तेच सर्किट';

  @override
  String g33Input(Object name, Object value) {
    return 'इनपुट $name, $value';
  }

  @override
  String g33Step(Object wire, Object gate, Object inputs) {
    return '$wire: $inputs यांवर $gate';
  }

  @override
  String g33TwoInputs(Object a, Object b) {
    return '$a आणि $b';
  }

  @override
  String get g33Question => 'सर्किटचे आउटपुट काय येईल?';

  @override
  String g33Answer(Object value) {
    return 'उत्तर $value';
  }

  @override
  String get g33HintAnd => 'दोन्ही इनपुट 1 असतील तरच आउटपुट 1 येते.';

  @override
  String get g33HintOr => 'किमान एक इनपुट 1 असल्यास आउटपुट 1 येते.';

  @override
  String get g33HintNot => 'आउटपुट हे A च्या उलट आहे. B जोडलेले नाही.';

  @override
  String get g33HintXor => 'इनपुट वेगळे असतील तेव्हा आउटपुट 1 येते.';

  @override
  String get g33HintNand => 'दोन्ही इनपुट 1 असतील तरच आउटपुट 0 येते.';

  @override
  String get g33HintAndOr =>
      'पहिल्या दोघांचे AND करा, मग त्याचे C सोबत OR करा.';

  @override
  String get g33HintAndBOrC =>
      'शेवटच्या दोघांचे OR करा, मग त्याचे A सोबत AND करा.';

  @override
  String get g33HintNotXor => 'आधी A उलट करा, मग निकालाचे B सोबत XOR करा.';

  @override
  String get g33HintXorNotC =>
      'A आणि B वेगळे असले पाहिजेत आणि C 0 असला पाहिजे.';

  @override
  String get g33HintNor => 'NOR चे दोन्ही इनपुट 0 असतील तरच 1 येते.';

  @override
  String get g33HintHalfAdder => 'A 1 हवा आणि B किंवा C पैकी नेमका एक.';

  @override
  String get g33HintMajority => 'तीनपैकी किमान दोन इनपुट 1 असल्यास आउटपुट 1.';

  @override
  String get g33HintRandom =>
      'एका वेळी एक गेट घ्या आणि प्रत्येक तारेचे मूल्य लिहा.';

  @override
  String get g34Objective =>
      'ढिगांतून वस्तू उचला. शेवटची उचलणाऱ्याचे काय होते ते तुम्ही निवडलेल्या नियमावर ठरते.';

  @override
  String get g34Rule1 => 'तुमच्या पाळीत एकाच ढिगातून कितीही वस्तू घ्या.';

  @override
  String get g34Rule2 => 'किमान एक तरी घ्यावीच लागते.';

  @override
  String get g34Rule3 =>
      'संगणक निम अचूक खेळतो — जिंकण्याची संधी कधीच सोडत नाही.';

  @override
  String get g34Rule4 =>
      'मेनूमधून “शेवटचा घेणारा जिंकतो” आणि “शेवटचा घेणारा हरतो” यांत बदल करा.';

  @override
  String get g34Tip1 =>
      'सर्व ढिगांचा XOR शून्य असेल तर ती स्थिती तुमच्यासाठी हरलेली आहे.';

  @override
  String get g34Tip2 =>
      'हावरेपणाने घेण्याऐवजी संगणकाकडे संतुलित स्थिती सोपवण्याचा प्रयत्न करा.';

  @override
  String g34TakeFrom(Object pile) {
    return 'ढीग $pile मधून घ्या.';
  }

  @override
  String g34ComputerTook(Object count, Object pile) {
    return 'संगणकाने ढीग $pile मधून $count घेतल्या.';
  }

  @override
  String get g34TapPile => 'घेण्यासाठी एखाद्या ढिगावर टॅप करा.';

  @override
  String get g34ScoringRule => 'विजयाचा नियम';

  @override
  String get g34Left => 'उरले';

  @override
  String get g34WonBanner => 'तुम्ही अचूक खेळाडूला हरवले';

  @override
  String get g34LostNormal => 'शेवटची वस्तू संगणकाने घेतली';

  @override
  String get g34LostMisere => 'शेवटची वस्तू तुमच्याकडे राहिली';

  @override
  String g34Pile(num count, Object pile) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ढीग $pile, $count वस्तू',
      one: 'ढीग $pile, $count वस्तू',
    );
    return '$_temp0';
  }

  @override
  String g34Take(Object count) {
    return '$count घ्या';
  }

  @override
  String get g34RuleNormal => 'शेवटचा जिंकतो';

  @override
  String get g34RuleNormalDesc => 'शेवटची वस्तू घेऊन जिंका.';

  @override
  String get g34RuleMisere => 'शेवटचा हरतो';

  @override
  String get g34RuleMisereDesc => 'शेवटची वस्तू घ्यावी लागणारा हरतो.';

  @override
  String get g35Objective => 'संगणकापेक्षा जास्त चौकोन पूर्ण करा.';

  @override
  String get g35Rule1 =>
      'बोटाजवळची बाजू काढण्यासाठी दोन ठिपक्यांमध्ये टॅप करा.';

  @override
  String get g35Rule2 =>
      'चौकोनाची चौथी बाजू काढली की तो तुमचा — आणि पुन्हा तुमचीच पाळी.';

  @override
  String get g35Rule3 => 'सर्व बाजू काढल्या की खेळ संपतो.';

  @override
  String get g35Rule4 => 'जास्त चौकोन असणारा जिंकतो.';

  @override
  String get g35Tip1 =>
      'चौकोनाची तिसरी बाजू काढणे टाळा: त्यामुळे तो समोरच्याला मिळतो.';

  @override
  String get g35Tip2 =>
      'शेवटच्या टप्प्यात सर्वात लहान साखळी उघडल्यास सर्वात कमी चौकोन जातात.';

  @override
  String get g35YourTurn => 'तुमची पाळी — दोन ठिपक्यांमध्ये टॅप करा.';

  @override
  String g35Level(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'बरोबरी, प्रत्येकी $count चौकोन',
      one: 'बरोबरी, प्रत्येकी $count चौकोन',
    );
    return '$_temp0';
  }

  @override
  String g35EdgeAcross(Object row, Object col) {
    return 'ओळ $row, स्तंभ $col पासून आडवी बाजू';
  }

  @override
  String g35EdgeDown(Object row, Object col) {
    return 'ओळ $row, स्तंभ $col पासून उभी बाजू';
  }

  @override
  String get g35Drawn => 'काढलेली';

  @override
  String get g35Open => 'मोकळी';

  @override
  String get g36Objective => 'संगणकाच्या आधी तुमच्या खुणा एका रेषेत आणा.';

  @override
  String get g36Rule1 => 'तुम्ही X आहात आणि नेहमी पहिली चाल तुमची.';

  @override
  String get g36Rule2 => 'तुमची खूण ठेवण्यासाठी रिकाम्या घरावर टॅप करा.';

  @override
  String get g36Rule3 =>
      'क्लासिकमध्ये सलग तीन लागतात; गोमोकूमध्ये 5×5 पटावर चार.';

  @override
  String get g36Rule4 => 'रेषा आडवी, उभी किंवा तिरकी असू शकते.';

  @override
  String get g36Tip1 =>
      '3×3 वर संगणक अचूक खेळतो — तुम्ही जास्तीत जास्त बरोबरी करू शकता.';

  @override
  String get g36Tip2 => '3×3 वर आधी मधले घर घेणे ही सर्वात भक्कम सुरुवात.';

  @override
  String get g36YourTurn => 'तुमची पाळी — तुम्ही X आहात.';

  @override
  String get g36Variant => 'प्रकार';

  @override
  String get g36WinDrawLoss => 'वि/ब/प';

  @override
  String get g36DrawBanner => 'कोणालाही रेषा करता आली नाही';

  @override
  String get g36Won => 'तुम्ही आधी पोहोचलात';

  @override
  String get g36Lost => 'संगणक आधी पोहोचला';

  @override
  String get g36Gomoku => 'गोमोकू 5×5';

  @override
  String get g37Objective =>
      'संगणकाच्या आधी तुमच्या पाच सोंगट्या एका रेषेत आणा.';

  @override
  String get g37Rule1 => 'तुम्ही काळे (●) आहात आणि नेहमी पहिली चाल तुमची.';

  @override
  String get g37Rule2 => 'सोंगटी ठेवण्यासाठी छेदबिंदूवर टॅप करा.';

  @override
  String get g37Rule3 => 'पाचाची रेषा आडवी, उभी किंवा तिरकी असू शकते.';

  @override
  String get g37Rule4 => 'सोंगट्या कधीच मारल्या किंवा काढल्या जात नाहीत.';

  @override
  String get g37Tip1 =>
      'दोन्ही टोकांना जागा असलेल्या तीन सोंगट्या दुर्लक्षिल्यास थांबवता न येणारे चार बनतात.';

  @override
  String get g37Tip2 =>
      'प्रत्येक रेषेची दोन्ही टोके पाहा; दोन्ही बाजूंनी अडवलेली रेषा पाच होऊ शकत नाही.';

  @override
  String get g37Tip3 =>
      'पूर्ववत केल्यास तुमची चाल आणि संगणकाचे उत्तर दोन्ही मागे जातात.';

  @override
  String get g37Full => 'पट भरला — बरोबरी.';

  @override
  String get g37WinLoss => 'वि/प';

  @override
  String get g37DrawBanner => 'कोणालाही पाच करता आले नाहीत';

  @override
  String get g37Won => 'सलग पाच';

  @override
  String get g37Lost => 'संगणकाने आधी पाच केले';

  @override
  String get g37BlackStone => 'काळी सोंगटी';

  @override
  String get g37WhiteStone => 'पांढरी सोंगटी';

  @override
  String get g38Objective => 'संगणकापेक्षा जास्त चकत्यांसह खेळ संपवा.';

  @override
  String get g38Rule1 => 'तुम्ही काळे (●) आहात आणि नेहमी पहिली चाल तुमची.';

  @override
  String get g38Rule2 =>
      'चालीत तुम्ही ठेवलेली चकती आणि तुमची दुसरी चकती यांच्यात संगणकाच्या चकत्यांची रेषा अडकली पाहिजे.';

  @override
  String get g38Rule3 =>
      'अडकलेली प्रत्येक चकती सर्व दिशांनी एकदम तुमच्या रंगाची होते.';

  @override
  String get g38Rule4 => 'वैध चाल नसल्यास पाळी जाते आणि समोरचा पुन्हा खेळतो.';

  @override
  String get g38Rule5 => 'दोघांनाही चाल नसेल तेव्हा खेळ संपतो.';

  @override
  String get g38Tip1 =>
      'कोपरे कधीच उलटता येत नाहीत — पटावरील सर्वात भक्कम घरे तीच.';

  @override
  String get g38Tip2 =>
      'रिकाम्या कोपऱ्याशेजारील घरे टाळा; ती सहसा कोपरा देऊन टाकतात.';

  @override
  String get g38Tip3 =>
      'सुरुवातीची मोठी आघाडी हा सापळा आहे. मध्यावर कमी चकत्या म्हणजे पुढे जास्त पर्याय.';

  @override
  String g38DrawEach(Object count) {
    return 'बरोबरी — प्रत्येकी $count.';
  }

  @override
  String g38YouWin(Object you, Object cpu) {
    return 'तुम्ही $you–$cpu ने जिंकलात.';
  }

  @override
  String g38ComputerWins(Object cpu, Object you) {
    return 'संगणक $cpu–$you ने जिंकला.';
  }

  @override
  String get g38Passed => 'संगणकाला चाल नव्हती — पुन्हा तुमची पाळी.';

  @override
  String get g38DrawBanner => 'पट समसमान वाटला गेला';

  @override
  String get g38Won => 'तुमच्याकडे जास्त चकत्या राहिल्या';

  @override
  String get g38Lost => 'संगणकाकडे जास्त चकत्या राहिल्या';

  @override
  String get g38BlackDisc => 'काळी चकती';

  @override
  String get g38WhiteDisc => 'पांढरी चकती';

  @override
  String get g38Playable => 'खेळता येईल';

  @override
  String get g39Objective =>
      'शहमात घडवणारी चाल शोधा. पहिली चाल नेहमी पांढऱ्याची.';

  @override
  String get g39Rule1 =>
      'तुमच्या मोहऱ्यावर टॅप करा, मग तो जिथे जाणार तिथे टॅप करा.';

  @override
  String get g39Rule2 => 'तो वैधपणे जाऊ शकेल अशी घरे खुणावलेली असतात.';

  @override
  String get g39Rule3 =>
      '1 चालीच्या मातेसाठी एकच चाल लागते; 2 चालींच्या मातेत काळ्याच्या उत्तरानंतर दुसरी चाल लागते.';

  @override
  String get g39Rule4 =>
      'प्रत्यक्ष मात देणारी कोणतीही चाल स्वीकारली जाते, फक्त साठवलेले एकच उत्तर नाही.';

  @override
  String get g39Tip1 =>
      'आधी शह पाहा, मग त्यांपैकी कोणत्याला राजा उत्तर देऊ शकत नाही ते विचारा.';

  @override
  String get g39Tip2 =>
      'सुटकेचे घर नसलेल्या राजावर अनेकदा त्याच्याच मोहऱ्यांनी अडवलेल्या मोहऱ्याने मात होते.';

  @override
  String get g39Tip3 => 'हवे असल्यास उकल दाखवा बटण पूर्ण उत्तर खेळून दाखवते.';

  @override
  String get g39Solved => 'शहमात — छान खेळलात.';

  @override
  String get g39FinishIt => 'आता पूर्ण करा.';

  @override
  String g39Replied(Object move) {
    return 'काळ्याने $move खेळले. आता पूर्ण करा.';
  }

  @override
  String get g39Wrong => 'ती नाही — पुन्हा प्रयत्न करा.';

  @override
  String get g39Puzzles => 'कोडी';

  @override
  String g39AllOption(Object count) {
    return 'सर्व कोडी ($count)';
  }

  @override
  String g39MateIn1Option(Object count) {
    return 'एका चालीत मात ($count)';
  }

  @override
  String g39MateIn2Option(Object count) {
    return 'दोन चालींत मात — कठीण ($count)';
  }

  @override
  String get g39Reveal => 'उकल दाखवा';

  @override
  String get g39MateIn1 => 'एका चालीत मात';

  @override
  String get g39MateIn2 => 'दोन चालींत मात';

  @override
  String get commonPuzzlePrevious => 'मागचे कोडे';

  @override
  String get commonPuzzleNext => 'पुढचे कोडे';

  @override
  String g39Title1(Object piece) {
    return '1 चालीत मात — $piece';
  }

  @override
  String g39Title2(Object piece) {
    return '2 चालींत मात — $piece';
  }

  @override
  String g39Hint1(Object piece, Object square) {
    return 'मुख्य मोहरा: $square वरील $piece. त्याची एक चाल लगेच खेळ संपवते.';
  }

  @override
  String g39Hint2(Object piece, Object square) {
    return 'मुख्य मोहरा: $square वरील $piece. त्याने सुरू करा — काळ्याच्या प्रत्येक उत्तरावर मात होते.';
  }

  @override
  String get g39King => 'राजा';

  @override
  String get g39Queen => 'वजीर';

  @override
  String get g39Rook => 'हत्ती';

  @override
  String get g39Bishop => 'उंट';

  @override
  String get g39Knight => 'घोडा';

  @override
  String get g39Pawn => 'प्यादे';

  @override
  String get g39WhiteKing => 'पांढरा राजा';

  @override
  String get g39WhiteQueen => 'पांढरा वजीर';

  @override
  String get g39WhiteRook => 'पांढरा हत्ती';

  @override
  String get g39WhiteBishop => 'पांढरा उंट';

  @override
  String get g39WhiteKnight => 'पांढरा घोडा';

  @override
  String get g39WhitePawn => 'पांढरे प्यादे';

  @override
  String get g39BlackKing => 'काळा राजा';

  @override
  String get g39BlackQueen => 'काळा वजीर';

  @override
  String get g39BlackRook => 'काळा हत्ती';

  @override
  String get g39BlackBishop => 'काळा उंट';

  @override
  String get g39BlackKnight => 'काळा घोडा';

  @override
  String get g39BlackPawn => 'काळे प्यादे';

  @override
  String get g40Objective =>
      'संगणकाची प्रत्येक सोंगटी मारा किंवा त्याला एकही चाल उरू देऊ नका.';

  @override
  String get g40Rule1 => 'तुम्ही लाल आहात आणि पहिली चाल करून पटावर वर सरकता.';

  @override
  String get g40Rule2 => 'सोंगट्या तिरक्या एक घर पुढे गडद घरावर जातात.';

  @override
  String get g40Rule3 => 'शेजारच्या शत्रू सोंगटीवरून उडी मारून तिला मारा.';

  @override
  String get g40Rule4 => 'मारणे सक्तीचे आहे — उडी शक्य असेल तर घ्यावीच लागते.';

  @override
  String get g40Rule5 =>
      'पुढे चालू राहू शकणारी उडी त्याच पाळीत चालूच ठेवावी लागते.';

  @override
  String get g40Rule6 =>
      'शेवटच्या ओळीत पोहोचलेल्या सोंगटीला मुकुट मिळतो, आणि राजा दोन्ही दिशांना जातो.';

  @override
  String get g40Tip1 =>
      'मारणे सक्तीचे असल्याने एक सोंगटी देऊन संगणकाला त्याला नको तिथे ओढता येते.';

  @override
  String get g40Tip2 => 'मागची ओळ राखल्यास संगणकाला राजा करता येत नाही.';

  @override
  String get g40Tip3 =>
      '80 पाळ्या मारा किंवा साध्या सोंगटीची चाल नसेल तर बरोबरी होते.';

  @override
  String get g40DrawStatus => 'बरोबरी — बराच वेळ प्रगती नाही.';

  @override
  String get g40KeepJumping => 'उडी चालू ठेवा — ती सक्तीची आहे.';

  @override
  String get g40MustCapture => 'तुम्हाला मारावेच लागेल.';

  @override
  String get g40YourTurn => 'तुमची पाळी — तुम्ही लाल आहात.';

  @override
  String get g40DrawBanner => 'कोणालाही प्रगती करता आली नाही';

  @override
  String get g40Won => 'तुम्ही पट साफ केला';

  @override
  String get g40Lost => 'संगणकाने पट साफ केला';

  @override
  String get g40RedPiece => 'लाल सोंगटी';

  @override
  String get g40RedKing => 'लाल राजा';

  @override
  String get g40BlackPiece => 'काळी सोंगटी';

  @override
  String get g40BlackKing => 'काळा राजा';

  @override
  String get g40Movable => 'हलवता येते';

  @override
  String commonColumn(Object column) {
    return 'स्तंभ $column';
  }

  @override
  String commonColumnCard(Object column, Object position) {
    return 'स्तंभ $column पत्ता $position';
  }

  @override
  String get commonFaceDown => 'पालथा';

  @override
  String commonFoundation(Object suit) {
    return 'फाउंडेशन $suit';
  }

  @override
  String commonCardName(Object rank, Object suit) {
    return '$suit $rank';
  }

  @override
  String get commonRankAce => 'एक्का';

  @override
  String get commonRankJack => 'गुलाम';

  @override
  String get commonRankQueen => 'राणी';

  @override
  String get commonRankKing => 'राजा';

  @override
  String get commonSuitSpades => 'इस्पिक';

  @override
  String get commonSuitHearts => 'बदाम';

  @override
  String get commonSuitDiamonds => 'चौकट';

  @override
  String get commonSuitClubs => 'किलवर';

  @override
  String get commonHome => 'जमा';

  @override
  String get commonNewDeal => 'नवीन डाव';

  @override
  String get commonAllFoundations => 'चारही फाउंडेशन पूर्ण झाली.';

  @override
  String get commonTapDestination => 'पत्ता जिथे ठेवायचा तिथे टॅप करा.';

  @override
  String get commonHint => 'संकेत';

  @override
  String get commonOpponent => 'प्रतिस्पर्धी';

  @override
  String commonPlayingLevel(Object level) {
    return 'सध्या: $level';
  }

  @override
  String get commonNotRecordedHint => 'नोंद नाही — तुम्ही संकेत वापरला';

  @override
  String get commonLeft => 'उरले';

  @override
  String get commonGiven => 'दिलेले';

  @override
  String get commonPlayable => 'खेळता येईल';

  @override
  String get g41Objective => 'जुळणाऱ्या जोड्या घेत सर्व 144 टाइल काढा.';

  @override
  String get g41Rule1 =>
      'टाइलवर काही नसेल आणि तिची डावी किंवा उजवी बाजू मोकळी असेल तर ती मोकळी.';

  @override
  String get g41Rule2 =>
      'एकाच प्रकारच्या दोन मोकळ्या टाइलवर टॅप करून त्या काढा.';

  @override
  String get g41Rule3 =>
      'कोणतेही फूल कोणत्याही फुलाशी आणि कोणताही ऋतू कोणत्याही ऋतूशी जुळतो.';

  @override
  String get g41Rule4 =>
      'चाली संपल्यास पिसा पटावरील उरलेल्या टाइल पुन्हा वाटतो.';

  @override
  String get g41Tip1 =>
      'प्रत्येक डाव साफ करता येतो, पण प्रत्येक वैध चाल विजयाकडे नेत नाही.';

  @override
  String get g41Tip2 =>
      'आधी वरच्या आणि टोकांच्या टाइल घ्या — त्या सर्वाधिक टाइल मोकळ्या करतात.';

  @override
  String get g41Tip3 =>
      'अडकलात तर पूर्ववत करा; संकेत अशी जोडी दाखवतो जिच्यातून शेवट गाठता येतो.';

  @override
  String get g41Cleared => 'पट साफ झाला.';

  @override
  String get g41NoMovesUndo => 'चाली संपल्या — पूर्ववत करा किंवा पिसा.';

  @override
  String get g41NoMovesShuffle => 'चाली संपल्या — पुढे जाण्यासाठी पिसा.';

  @override
  String g41TilesLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count टाइल बाकी.',
      one: '$count टाइल बाकी.',
    );
    return '$_temp0';
  }

  @override
  String get g41Shuffle => 'पिसा';

  @override
  String get g41Shuffles => 'पिसणे';

  @override
  String get g41NoShuffle => 'एकदाही न पिसता साफ';

  @override
  String g41ClearedShuffles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count वेळा पिसून साफ',
      one: '$count वेळा पिसून साफ',
    );
    return '$_temp0';
  }

  @override
  String g41Tile(Object slot) {
    return 'टाइल $slot';
  }

  @override
  String get g41Free => 'मोकळी';

  @override
  String get g41Blocked => 'अडकलेली';

  @override
  String get g41Hinted => 'सुचवलेली';

  @override
  String g41Circles(Object number) {
    return 'वर्तुळे $number';
  }

  @override
  String g41Bamboo(Object number) {
    return 'बांबू $number';
  }

  @override
  String g41Characters(Object number) {
    return 'अक्षरचिन्ह $number';
  }

  @override
  String get g41WindEast => 'पूर्वेचा वारा';

  @override
  String get g41WindSouth => 'दक्षिण वारा';

  @override
  String get g41WindWest => 'पश्चिम वारा';

  @override
  String get g41WindNorth => 'उत्तर वारा';

  @override
  String get g41DragonRed => 'लाल ड्रॅगन';

  @override
  String get g41DragonGreen => 'हिरवा ड्रॅगन';

  @override
  String get g41DragonWhite => 'पांढरा ड्रॅगन';

  @override
  String g41Flower(Object number) {
    return 'फूल $number';
  }

  @override
  String g41Season(Object number) {
    return 'ऋतू $number';
  }

  @override
  String get g42Objective => 'चारही फाउंडेशन एक्क्यापासून राजापर्यंत रचा.';

  @override
  String get g42Rule1 =>
      'पत्ता उचलण्यासाठी टॅप करा, मग ठेवायच्या जागी टॅप करा. पूर्ववत चाल मागे घेते; तीही एक चाल गणली जाते.';

  @override
  String get g42Rule2 =>
      'टेबलावर पत्ते उतरत्या क्रमाने आणि आलटून पालटून रंगात रचतात.';

  @override
  String get g42Rule3 => 'रिकाम्या स्तंभात फक्त राजाच सुरुवात करू शकतो.';

  @override
  String get g42Rule4 => 'पत्त्यांचा गट आधीच क्रमात असेल तरच एकत्र हलतो.';

  @override
  String get g42Rule5 =>
      'पत्ता उलटण्यासाठी गड्डीवर टॅप करा — किंवा मेनूमधून तीन काढा निवडल्यास एकावेळी तीन, ज्यांत फक्त वरचा खेळता येतो. गड्डी संपली की पुन्हा फिरते.';

  @override
  String get g42Tip1 =>
      'पालथे पत्ते लवकर उघडा — गाडलेला स्तंभ निरुपयोगी ओझे असतो.';

  @override
  String get g42Tip2 =>
      'पत्ता फाउंडेशनला फार लवकर पाठवल्यास त्याची गरज असलेला पत्ता अडकू शकतो. तो कधीही परत खाली घेता येतो.';

  @override
  String get g42Tip3 => 'सर्व पत्ते उघडे झाले की पूर्ण करा बटण काम करते.';

  @override
  String get g42EveryCardUp => 'सर्व पत्ते उघडे — आता पूर्ण करा.';

  @override
  String g42HomeCount(Object count) {
    return '52 पैकी $count जमा.';
  }

  @override
  String get g42Draw => 'काढा';

  @override
  String get g42DrawOne => 'एक पत्ता काढा';

  @override
  String get g42DrawThree => 'तीन काढा — कठीण';

  @override
  String get g42Finish => 'पूर्ण करा';

  @override
  String get g42StockRecycle => 'गड्डी रिकामी, पुन्हा फिरवण्यासाठी टॅप करा';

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
  String get g42Waste => 'टाकलेले पत्ते';

  @override
  String get g43Objective => 'चारही फाउंडेशन एक्क्यापासून राजापर्यंत रचा.';

  @override
  String get g43Rule1 => 'सुरुवातीपासून सर्व पत्ते उघडे — काहीही लपलेले नाही.';

  @override
  String get g43Rule2 => 'पूर्ववत चाल मागे घेते; तीही एक चाल गणली जाते.';

  @override
  String get g43Rule3 =>
      'टेबलावर पत्ते उतरत्या क्रमाने आणि आलटून पालटून रंगात रचतात.';

  @override
  String get g43Rule4 => 'कोणताही पत्ता रिकाम्या स्तंभात सुरुवात करू शकतो.';

  @override
  String get g43Rule5 => 'एका मोकळ्या जागेत एकच पत्ता राहतो.';

  @override
  String get g43Rule6 =>
      'गट तेव्हाच हलतो जेव्हा मोकळ्या जागांमुळे तो एकेक करून नेता येईल.';

  @override
  String get g43Tip1 =>
      'चालीची मर्यादा (मोकळ्या जागा + 1), प्रत्येक रिकाम्या स्तंभासाठी ×2; म्हणून जागा मोकळ्या ठेवल्यानेच काहीही हलवता येते.';

  @override
  String get g43Tip2 =>
      'स्तंभ रिकामा करणे दिसते त्यापेक्षा मोलाचे — हलवता येणारे पत्ते दुप्पट होतात.';

  @override
  String get g43Tip3 =>
      'जवळजवळ प्रत्येक डाव जिंकता येतो, म्हणून अडथळा सहसा चुकीच्या वळणामुळे येतो, नशिबामुळे नाही.';

  @override
  String get g43NoMoves => 'चाली संपल्या — पुन्हा वाटा.';

  @override
  String g43Holding(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'हातात $count पत्ते — ठेवायच्या जागी टॅप करा.',
      one: 'हातात $count पत्ता — ठेवायच्या जागी टॅप करा.',
    );
    return '$_temp0';
  }

  @override
  String g43CanMove(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'एकदम $count पत्ते हलवता येतात.',
      one: 'एकदम $count पत्ता हलवता येतो.',
    );
    return '$_temp0';
  }

  @override
  String g43FreeCell(Object number) {
    return 'मोकळी जागा $number';
  }

  @override
  String get g44Objective =>
      'राजापासून एक्क्यापर्यंत आठ क्रम रचा. प्रत्येक पूर्ण क्रम पटावरून निघतो.';

  @override
  String get g44Rule1 =>
      'पत्ता नेमक्या एक दर्जा वरच्या पत्त्यावर ठेवा — 7 हा 8 वर जातो.';

  @override
  String get g44Rule2 => 'वर काही नसेल तर उतरता क्रम एकाच गटाप्रमाणे हलतो.';

  @override
  String get g44Rule3 => 'कोणताही पत्ता रिकाम्या स्तंभात सुरुवात करू शकतो.';

  @override
  String get g44Rule4 =>
      'वाटप प्रत्येक स्तंभात एक पत्ता जोडते, पण एकही स्तंभ रिकामा नसेल तेव्हाच.';

  @override
  String get g44Rule5 => 'पालथा पत्ता मोकळा झाला की तो उलटतो.';

  @override
  String get g44Tip1 => 'जमेल तेव्हा स्तंभ रिकामा करा — राजा फक्त तिथेच जातो.';

  @override
  String get g44Tip2 =>
      'वाटण्यापूर्वी प्रत्येक स्तंभ येणारा पत्ता घेऊ शकतो का ते पाहा; न वापरता येणाऱ्या वाटपातून सावरणे कठीण.';

  @override
  String get g44Tip3 =>
      'शेवटच्या वाटपापर्यंत कितीही वेळा पूर्ववत करता येते, त्यामुळे एखादा मार्ग वापरून पाहायला काही खर्च नाही.';

  @override
  String get g44AllRuns => 'आठही क्रम पूर्ण.';

  @override
  String get g44HoldingOne => 'हातात पत्ता आहे — तो ठेवायच्या जागी टॅप करा.';

  @override
  String g44Holding(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'हातात $count पत्ते — ठेवायच्या जागी टॅप करा.',
      one: 'हातात $count पत्ता — ठेवायच्या जागी टॅप करा.',
    );
    return '$_temp0';
  }

  @override
  String get g44Stuck => 'चाली संपल्या आणि पूर्ववत करायला काही नाही.';

  @override
  String get g44FillEmpty => 'वाटण्यापूर्वी रिकामा स्तंभ भरा.';

  @override
  String get g44NoMoves => 'चाली संपल्या — पूर्ववत करा किंवा पुन्हा वाटा.';

  @override
  String g44DealsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count वाटपे बाकी',
      one: '$count वाटप बाकी',
    );
    return '$_temp0';
  }

  @override
  String g44FaceDownCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count पत्ते पालथे.',
      one: '$count पत्ता पालथा.',
    );
    return '$_temp0';
  }

  @override
  String get g44Runs => 'क्रम';

  @override
  String g44RunsCompleted(Object done, Object total) {
    return '$total पैकी $done क्रम पूर्ण';
  }

  @override
  String g44Deal(Object count) {
    return 'वाटा ($count)';
  }

  @override
  String get g44CanDrop => 'येथे ठेवता येईल';

  @override
  String get g45Objective =>
      'प्रतिस्पर्ध्यापेक्षा तुमच्या भांडारात जास्त खडे जमवा.';

  @override
  String get g45Rule1 =>
      'तुमच्या सहा खड्ड्यांपैकी एकावर टॅप करून त्यातील खडे उचला.';

  @override
  String get g45Rule2 =>
      'खडे घड्याळाच्या उलट दिशेने एकेक करून टाकले जातात, तुमच्या भांडारात येतात पण प्रतिस्पर्ध्याच्या कधीच नाही.';

  @override
  String get g45Rule3 =>
      'शेवटचा खडा तुमच्या भांडारात पडला तर पुन्हा तुमची पाळी.';

  @override
  String get g45Rule4 =>
      'तो तुमच्या बाजूच्या रिकाम्या खड्ड्यात पडला तर तो खडा आणि समोरच्या खड्ड्यातील सर्व खडे तुमचे.';

  @override
  String get g45Rule5 => 'एका बाजूचे खडे संपले की उरलेले दुसऱ्याचे होतात.';

  @override
  String get g45Tip1 =>
      'मोफत पाळ्यांची साखळी बनते — नेमके भांडारापर्यंत पोहोचणारा खड्डा शोधा, मग पुन्हा पाहा.';

  @override
  String get g45Tip2 =>
      'तुमच्या बाजूचा रिकामा खड्डा म्हणजे खडे पकडण्याचा सापळा.';

  @override
  String get g45Tip3 =>
      'चालीनंतर प्रतिस्पर्ध्याच्या रिकाम्या खड्ड्यांसमोर काय राहते ते पाहा.';

  @override
  String g45YouWin(Object you, Object opponent) {
    return 'तुम्ही $you–$opponent ने जिंकलात.';
  }

  @override
  String g45OpponentWins(Object opponent, Object you) {
    return 'प्रतिस्पर्धी $opponent–$you ने जिंकला.';
  }

  @override
  String g45Draw(Object count) {
    return 'प्रत्येकी $count वर बरोबरी.';
  }

  @override
  String get g45Thinking => 'प्रतिस्पर्धी विचार करत आहे…';

  @override
  String g45Captured(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count खडे पकडले.',
      one: '$count खडा पकडला.',
    );
    return '$_temp0';
  }

  @override
  String get g45FreeTurn => 'मोफत पाळी — पुन्हा खेळा.';

  @override
  String get g45OpponentFreeTurn => 'प्रतिस्पर्ध्याला मोफत पाळी मिळाली.';

  @override
  String get g45YourTurn => 'तुमची पाळी — तुमच्या खड्ड्यावर टॅप करा.';

  @override
  String g45OpponentPit(Object number) {
    return 'प्रतिस्पर्ध्याचा खड्डा $number';
  }

  @override
  String g45YourPit(Object number) {
    return 'तुमचा खड्डा $number';
  }

  @override
  String g45Stones(num count, Object place) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$place, $count खडे',
      one: '$place, $count खडा',
    );
    return '$_temp0';
  }

  @override
  String get g45YourStore => 'तुमचे भांडार';

  @override
  String get g45OpponentStore => 'प्रतिस्पर्ध्याचे भांडार';

  @override
  String get g46Objective => 'संपूर्ण रास दुसऱ्या खुंटीवर हलवा.';

  @override
  String get g46Rule1 =>
      'वरची चकती उचलण्यासाठी खुंटीवर टॅप करा, मग ठेवायच्या खुंटीवर टॅप करा.';

  @override
  String get g46Rule2 => 'एका वेळी एकच चकती हलते.';

  @override
  String get g46Rule3 => 'चकती कधीही लहान चकतीवर ठेवता येत नाही.';

  @override
  String get g46Rule4 =>
      'बाकीच्या दोन्ही खुंट्यांपैकी कोणत्याही एकीवर पूर्ण केले तरी चालते.';

  @override
  String get g46Tip1 =>
      'N चकत्यांना कमीत कमी 2^N − 1 चाली लागतात: तीनसाठी 7, सहांसाठी 63.';

  @override
  String get g46Tip2 =>
      'N चकत्या हलवण्यासाठी आधी N−1 बाजूला कराव्या लागतात, आणि हेच संपूर्ण कोडे.';

  @override
  String get g46Tip3 =>
      'पूर्ववत फुकट आहे — ती चाल तुमच्या मोजणीतूनही वजा होते.';

  @override
  String g46SolvedPerfect(Object count) {
    return '$count चालींत सोडवले — कमीत कमी शक्य.';
  }

  @override
  String g46SolvedWasted(Object moves, Object wasted) {
    return '$moves चालींत सोडवले, गरजेपेक्षा $wasted जास्त.';
  }

  @override
  String g46TryDisc(Object disc, Object from, Object to) {
    return 'चकती $disc हलवून पाहा: $from → $to.';
  }

  @override
  String get g46TapPeg => 'ठेवण्यासाठी खुंटीवर टॅप करा.';

  @override
  String g46MovesLeft(Object count) {
    return 'येथून किमान $count चाली.';
  }

  @override
  String get g46BestPossible => 'किमान शक्य';

  @override
  String g46PerfectBanner(Object count) {
    return 'परिपूर्ण — $count चाली';
  }

  @override
  String g46FewestFor(Object count) {
    return '$count चकत्यांसाठी कमीत कमी शक्य';
  }

  @override
  String g46FewestIs(Object count) {
    return 'कमीत कमी शक्य चाली $count';
  }

  @override
  String get g46Discs => 'चकत्या';

  @override
  String g46Peg(Object name) {
    return 'खुंटी $name';
  }

  @override
  String g46PegDiscs(Object list) {
    return 'चकत्या $list';
  }

  @override
  String get g46HintTarget => 'सुचवलेली जागा';

  @override
  String get g47Objective =>
      'वरच्या डाव्या कोपऱ्यातून खालच्या उजव्या ताऱ्यापर्यंत चालत जा.';

  @override
  String get g47Rule1 =>
      'एक घर हलण्यासाठी चक्रव्यूहावर स्वाइप करा किंवा बाण पॅड वापरा.';

  @override
  String get g47Rule2 => 'भिंती अडवतात — फक्त मोकळ्या जागेतून जाता येते.';

  @override
  String get g47Rule3 =>
      'प्रत्येक चक्रव्यूहात कोणत्याही दोन घरांमध्ये नेमका एकच मार्ग असतो.';

  @override
  String get g47Rule4 =>
      'मागे जाणारी पावलेही मोजतात, त्यामुळे चुकीचे वळण दुप्पट महागात पडते.';

  @override
  String get g47Tip1 =>
      'संकेत सुरुवातीपासून नव्हे तर तुम्ही आहात तिथून सर्वात लहान मार्गावरील पुढची चाल दाखवतो.';

  @override
  String get g47Tip2 => 'संकेत वापरलेला डाव विक्रम म्हणून नोंदवला जात नाही.';

  @override
  String get g47Tip3 =>
      'एका बाजूची भिंत धरून चालल्यास परिपूर्ण चक्रव्यूहातून नेहमी बाहेर पडता येते, पण सहसा लहान मार्गाने नाही.';

  @override
  String g47SolvedPerfect(Object count) {
    return '$count पावलांत सोडवले — कमीत कमी शक्य.';
  }

  @override
  String g47SolvedOptimal(Object steps, Object optimal) {
    return '$steps पावलांत सोडवले — $optimal शक्य होती.';
  }

  @override
  String get g47RouteShown => 'मार्ग दाखवला आहे.';

  @override
  String get g47KeepGoing => 'चालत राहा.';

  @override
  String g47TryMoving(Object direction) {
    return '$direction जाऊन पाहा.';
  }

  @override
  String g47StepsLeft(Object count) {
    return 'येथून किमान $count पावले.';
  }

  @override
  String get g47BackToStart => 'सुरुवातीला परत';

  @override
  String get g47Steps => 'पावले';

  @override
  String get g47Shortest => 'किमान';

  @override
  String g47PerfectBanner(Object count) {
    return 'परिपूर्ण मार्ग — $count पावले';
  }

  @override
  String g47SolvedBanner(Object count) {
    return '$count पावलांत सोडवले';
  }

  @override
  String g47ShortestWas(Object count) {
    return 'सर्वात लहान मार्ग $count पावलांचा होता';
  }

  @override
  String get g47NewMaze => 'नवीन चक्रव्यूह';

  @override
  String g47Semantics(Object size, Object row, Object col, Object steps) {
    return 'चक्रव्यूह, $size × $size. तुम्ही ओळ $row, स्तंभ $col येथे आहात. लक्ष्यापासून $steps पावले.';
  }

  @override
  String get g47Solve => 'सोडवा';

  @override
  String g47Move(Object direction) {
    return '$direction जा';
  }

  @override
  String get g47Blocked => 'अडवलेले';

  @override
  String get g48Objective =>
      'एकाच जाळीत दोन शोध पद्धती सर्वात लहान मार्ग शोधताना पाहा आणि त्या किती वेगळ्या काम करतात ते अनुभवा.';

  @override
  String get g48Rule1 =>
      'भिंती काढण्यासाठी जाळीवर ओढा, किंवा काढून टाकण्यासाठी एखादीवर टॅप करा.';

  @override
  String get g48Rule2 => 'हिरवा कोपरा सुरुवात आणि लाल कोपरा लक्ष्य.';

  @override
  String get g48Rule3 => 'ब्रेड्थ-फर्स्ट शोध सर्व दिशांना सारखा पसरतो.';

  @override
  String get g48Rule4 =>
      'A* उरलेल्या अंतराचा मार्गदर्शक म्हणून वापर करतो, म्हणून तो लक्ष्याकडे झेपावतो.';

  @override
  String get g48Rule5 =>
      'दोन्ही नेहमी सर्वात लहान मार्ग देतात — फरक फक्त तो शोधायला लागणाऱ्या कामात आहे.';

  @override
  String get g48Tip1 =>
      'फरक पाहण्यासाठी एकाच जाळीवर दोन्ही चालवा: A* सहसा निम्म्याहून थोडी जास्त घरेच तपासतो.';

  @override
  String get g48Tip2 =>
      'बोळ अडवा आणि A* चा फायदा जातो — सरळ रेषा साधारण बरोबर असेल तरच अंदाज उपयोगी.';

  @override
  String get g48Tip3 =>
      'यादृच्छिक जाळीत नेहमी एक मार्ग खुला असतो, म्हणून तुम्ही स्वतः बंद केल्याशिवाय शोध अपयशी होत नाही.';

  @override
  String get g48Searching => 'शोध सुरू आहे…';

  @override
  String g48DrawWalls(Object algorithm) {
    return 'भिंती काढा, मग $algorithm चालवा.';
  }

  @override
  String get g48NoRouteRemove =>
      'मार्ग नाही — एखादी भिंत काढा किंवा यादृच्छिक जाळी घ्या.';

  @override
  String get g48NoRoute => 'लक्ष्यापर्यंत मार्ग नाही.';

  @override
  String g48Fewer(Object algorithm, Object count, Object other) {
    return '$algorithm ने $other पेक्षा $count कमी घरे तपासली.';
  }

  @override
  String g48More(Object algorithm, Object count, Object other) {
    return '$algorithm ने $other पेक्षा $count जास्त घरे तपासली.';
  }

  @override
  String get g48Same => 'दोघांनी सारखीच घरे तपासली.';

  @override
  String g48Found(Object steps, Object cells) {
    return '$cells घरे तपासल्यानंतर $steps पावलांचा मार्ग सापडला.';
  }

  @override
  String get g48LookedAt => 'तपासलेली';

  @override
  String get g48Route => 'मार्ग';

  @override
  String get g48BestAStar => 'A* विक्रम';

  @override
  String g48Run(Object algorithm) {
    return '$algorithm चालवा';
  }

  @override
  String get g48Random => 'यादृच्छिक';

  @override
  String get g48Clear => 'साफ करा';

  @override
  String g48Summary(Object algorithm, Object cells, Object steps) {
    return '$algorithm ने $cells घरे तपासली, मार्ग $steps पावले';
  }

  @override
  String g48Line(Object algorithm, Object cells, Object steps) {
    return '$algorithm: $cells घरे · $steps पावले';
  }

  @override
  String g48Grid(Object walls, Object cells) {
    return 'जाळी, $walls भिंती. $cells घरे तपासली.';
  }

  @override
  String get g48NoRouteShown => 'मार्ग दाखवलेला नाही.';

  @override
  String g48RouteOf(Object steps) {
    return '$steps पावलांचा मार्ग.';
  }

  @override
  String get g48BfsDesc => 'सर्व दिशांना सारखा शोध घेतो.';

  @override
  String get g48AStarDesc => 'मॅनहॅटन अंतर वापरून लक्ष्याकडे जातो.';

  @override
  String get g49Objective =>
      'प्रत्येक बेटाला त्याच्या संख्येइतके पूल आणि सर्व बेटे एकाच गटात येतील असे पूल बांधा.';

  @override
  String get g49Rule1 => 'पूल बांधण्यासाठी एका बेटावर, मग दुसऱ्यावर टॅप करा.';

  @override
  String get g49Rule2 =>
      'दुहेरी पुलासाठी तीच जोडी पुन्हा टॅप करा, काढण्यासाठी आणखी एकदा.';

  @override
  String get g49Rule3 => 'पूल सरळ आडवे किंवा उभे जातात — तिरके कधीच नाही.';

  @override
  String get g49Rule4 =>
      'पूल एकमेकांना छेदू शकत नाहीत किंवा बेटावरून जाऊ शकत नाहीत.';

  @override
  String get g49Rule5 =>
      'पुलांची संख्या बेटाच्या संख्येइतकी झाली की बेट पूर्ण.';

  @override
  String get g49Tip1 =>
      '8 दाखवणाऱ्या बेटाला चारही दिशांना दोन पूल लागतात, म्हणून ते आधी काढणे सुरक्षित.';

  @override
  String get g49Tip2 =>
      '1 ला शेजारच्या 1 शी कधीच जोडता येत नाही — ती जोडी बाकीच्यांपासून तुटेल.';

  @override
  String get g49Tip3 =>
      'सर्व संख्या पूर्ण करणे पुरेसे नाही: सर्व बेटे एकाच गटात जोडली पाहिजेत.';

  @override
  String get g49Building => 'कोडे तयार होत आहे…';

  @override
  String get g49Connected => 'सर्व बेटे जोडली.';

  @override
  String g49NeedsMore(Object count) {
    return 'दुसऱ्या बेटावर टॅप करा — याला आणखी $count पूल हवेत.';
  }

  @override
  String get g49IslandDone =>
      'हे बेट पूर्ण झाले. इतरत्र जोडण्यासाठी दुसरे टॅप करा.';

  @override
  String get g49NotConnected =>
      'सर्व संख्या पूर्ण, पण सर्व बेटे जोडलेली नाहीत.';

  @override
  String g49IslandsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count बेटांना अजून पूल हवेत.',
      one: '$count बेटाला अजून पूल हवेत.',
    );
    return '$_temp0';
  }

  @override
  String get g49ClearBridges => 'पूल काढा';

  @override
  String g49Island(Object row, Object col, Object needed, Object built) {
    return 'ओळ $row स्तंभ $col येथील बेट, हवेत $needed, आहेत $built';
  }

  @override
  String get g49Done => 'पूर्ण';

  @override
  String get g50Objective =>
      'कोणताही नियम न मोडता प्रत्येक रिकाम्या घरात 0 किंवा 1 भरा.';

  @override
  String get g50Rule1 => 'घरावर टॅप करून बदला: रिकामे, 0, 1, पुन्हा रिकामे.';

  @override
  String get g50Rule2 => 'आडवे किंवा उभे एकाच अंकाचे तीन शेजारी येऊ नयेत.';

  @override
  String get g50Rule3 =>
      'प्रत्येक ओळीत आणि स्तंभात 0 आणि 1 सारख्याच संख्येने असतात.';

  @override
  String get g50Rule4 =>
      'कोणत्याही दोन ओळी सारख्या नसाव्यात आणि कोणतेही दोन स्तंभ सारखे नसावेत.';

  @override
  String get g50Rule5 => 'दिलेले अंक छायांकित आहेत आणि बदलता येत नाहीत.';

  @override
  String get g50Tip1 =>
      '0 0 सारखी जोडी दोन्ही बाजूंना 1 सक्तीने आणते — आधी हीच चाल शोधा.';

  @override
  String get g50Tip2 => 'दोन सारख्या अंकांमधील जागेत, 1 _ 1, दुसरा अंक येतो.';

  @override
  String get g50Tip3 => 'ओळीत सर्व 1 आले की उरलेली प्रत्येक घरे 0.';

  @override
  String get g50AllRules => 'सर्व नियम पाळले.';

  @override
  String g50Breaking(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count घरे नियम मोडतात.',
      one: '$count घर नियम मोडते.',
    );
    return '$_temp0';
  }

  @override
  String get g50FullWrong => 'जाळी भरली आहे पण काहीतरी चुकले आहे.';

  @override
  String commonCellsLeftToFill(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count घरे भरायची बाकी.',
      one: '$count घर भरायचे बाकी.',
    );
    return '$_temp0';
  }

  @override
  String get commonHideMistakes => 'चुका लपवा';

  @override
  String get commonShowMistakes => 'चुका दाखवा';

  @override
  String get commonClearEntries => 'माझ्या नोंदी पुसा';

  @override
  String get commonRevealCell => 'एक घर उघडा';

  @override
  String get commonBreaksRule => 'नियम मोडतो';

  @override
  String get g51Objective =>
      'प्रत्येक प्रकारातील प्रत्येक मूल्य कोणत्या घराचे ते शोधा — मग प्रश्नाचे उत्तर द्या.';

  @override
  String get g51Rule1 => 'घरे एका रांगेत आहेत, डावीकडून 1 पासून क्रमांकित.';

  @override
  String get g51Rule2 =>
      'क्लासिक म्हणजे प्रसिद्ध पाच घरांचे कोडे. सोपे, मध्यम आणि कठीण दरवेळी 3, 4 किंवा 5 घरांचे नवे कोडे देतात.';

  @override
  String get g51Rule3 =>
      'प्रत्येक मूल्य नेमक्या एका घरात येते, त्यामुळे तक्त्याच्या ओळीत कोणतेही मूल्य पुन्हा येत नाही.';

  @override
  String get g51Rule4 =>
      'त्या प्रकारातील मूल्ये बदलण्यासाठी रकान्यावर टॅप करा.';

  @override
  String get g51Rule5 => 'इशारे एकच मांडणी ठरवण्यासाठी पुरेसे आहेत.';

  @override
  String get g51Tip1 =>
      '\"नॉर्वेजियन पहिल्या घरात राहतो\" आणि \"मधल्या घरात दूध पितात\" हे प्रत्येकी एक रकाना थेट निश्चित करतात — तिथून सुरू करा.';

  @override
  String get g51Tip2 =>
      '\"शेजारी\" म्हणजे दोन्ही बाजू; \"लगेच डावीकडे\" तसे नाही.';

  @override
  String get g51Tip3 =>
      'इशाऱ्यांची यादी एका टॅपवर असते आणि तुमच्या तक्त्याशी विरोधी इशारे ठळक करते.';

  @override
  String g51Solved(Object question, Object answer) {
    return '$question $answer.';
  }

  @override
  String g51CluesBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count इशाऱ्यांशी विरोध आहे.',
      one: '$count इशाऱ्याशी विरोध आहे.',
    );
    return '$_temp0';
  }

  @override
  String get g51ValueTwice => 'एकाच ओळीत एक मूल्य दोनदा वापरले आहे.';

  @override
  String g51CellsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count रकाने शोधायचे बाकी.',
      one: '$count रकाना शोधायचा बाकी.',
    );
    return '$_temp0';
  }

  @override
  String get g51RiddleMenu => 'कोडे';

  @override
  String get g51ClassicOption => 'क्लासिक (5 घरे)';

  @override
  String g51SizeOption(Object level, Object houses) {
    return '$level ($houses घरे, दरवेळी नवीन)';
  }

  @override
  String get g51ClearGrid => 'तक्ता साफ करा';

  @override
  String get g51StopChecking => 'तपासणी थांबवा';

  @override
  String get g51CheckWork => 'माझे काम तपासा';

  @override
  String get g51StartOver => 'नव्याने सुरू';

  @override
  String get g51NewRiddle => 'नवीन कोडे';

  @override
  String get g51ClassicLine => 'क्लासिक कोडे · 5 घरे';

  @override
  String g51SizeLine(Object level, Object houses) {
    return '$level कोडे · $houses घरे';
  }

  @override
  String get g51Grid => 'तक्ता';

  @override
  String get g51Clues => 'इशारे';

  @override
  String g51ClueLabel(Object number, Object clue) {
    return 'इशारा $number. $clue';
  }

  @override
  String get g51Contradicts => 'तुमचा तक्ता याच्या विरोधात आहे.';

  @override
  String g51House(Object number) {
    return 'घर $number';
  }

  @override
  String g51CellLabel(Object category, Object house) {
    return '$category, घर $house';
  }

  @override
  String get g51UsedTwice => 'दोनदा वापरले';

  @override
  String get g51Wrong => 'चूक';

  @override
  String g51ClueAtHouse(Object who, Object house) {
    return '$who घर $house मध्ये राहते.';
  }

  @override
  String g51ClueSame(Object a, Object b) {
    return '$a म्हणजेच $b.';
  }

  @override
  String g51ClueLeftOf(Object a, Object b) {
    return '$b जिथे राहते त्याच्या लगेच डावीकडे $a राहते.';
  }

  @override
  String g51ClueNextTo(Object a, Object b) {
    return '$a आणि $b शेजारी शेजारी राहतात.';
  }

  @override
  String g51Question(Object who) {
    return '$who कोण आहे?';
  }

  @override
  String get g51ClassicQuestion => 'मासा कोणाचा आहे?';

  @override
  String get g51Classic1 => 'ब्रिटिश माणूस लाल घरात राहतो.';

  @override
  String get g51Classic2 => 'स्वीडिश माणूस कुत्रे पाळतो.';

  @override
  String get g51Classic3 => 'डॅनिश माणूस चहा पितो.';

  @override
  String get g51Classic4 => 'हिरवे घर पांढऱ्या घराच्या लगेच डावीकडे आहे.';

  @override
  String get g51Classic5 => 'हिरव्या घराचा मालक कॉफी पितो.';

  @override
  String get g51Classic6 => 'Marlboro ओढणारा पक्षी पाळतो.';

  @override
  String get g51Classic7 => 'पिवळ्या घराचा मालक Dunhill ओढतो.';

  @override
  String get g51Classic8 => 'मधल्या घरातील माणूस दूध पितो.';

  @override
  String get g51Classic9 => 'नॉर्वेजियन पहिल्या घरात राहतो.';

  @override
  String get g51Classic10 => 'Blend ओढणारा मांजर पाळणाऱ्याच्या शेजारी राहतो.';

  @override
  String get g51Classic11 => 'घोडे पाळणारा Dunhill ओढणाऱ्याच्या शेजारी राहतो.';

  @override
  String get g51Classic12 => 'BlueMaster ओढणारा बिअर पितो.';

  @override
  String get g51Classic13 => 'जर्मन माणूस Prince ओढतो.';

  @override
  String get g51Classic14 => 'नॉर्वेजियन निळ्या घराच्या शेजारी राहतो.';

  @override
  String get g51Classic15 => 'Blend ओढणाऱ्याचा एक शेजारी पाणी पितो.';

  @override
  String get g51CatNationality => 'राष्ट्रीयत्व';

  @override
  String get g51CatColour => 'रंग';

  @override
  String get g51CatPet => 'पाळीव';

  @override
  String get g51CatDrink => 'पेय';

  @override
  String get g51CatHobby => 'छंद';

  @override
  String get g51CatSmoke => 'सिगारेट';

  @override
  String get g51VBrit => 'ब्रिटिश';

  @override
  String get g51VSwede => 'स्वीडिश';

  @override
  String get g51VDane => 'डॅनिश';

  @override
  String get g51VNorwegian => 'नॉर्वेजियन';

  @override
  String get g51VGerman => 'जर्मन';

  @override
  String get g51VItalian => 'इटालियन';

  @override
  String get g51VRed => 'लाल';

  @override
  String get g51VGreen => 'हिरवा';

  @override
  String get g51VWhite => 'पांढरा';

  @override
  String get g51VYellow => 'पिवळा';

  @override
  String get g51VBlue => 'निळा';

  @override
  String get g51VOrange => 'नारिंगी';

  @override
  String get g51VDog => 'कुत्रा';

  @override
  String get g51VCat => 'मांजर';

  @override
  String get g51VBird => 'पक्षी';

  @override
  String get g51VHorse => 'घोडा';

  @override
  String get g51VFish => 'मासा';

  @override
  String get g51VRabbit => 'ससा';

  @override
  String get g51VTea => 'चहा';

  @override
  String get g51VCoffee => 'कॉफी';

  @override
  String get g51VMilk => 'दूध';

  @override
  String get g51VJuice => 'रस';

  @override
  String get g51VWater => 'पाणी';

  @override
  String get g51VCocoa => 'कोको';

  @override
  String get g51VBeer => 'बिअर';

  @override
  String get g51VChess => 'बुद्धिबळ';

  @override
  String get g51VPainting => 'चित्रकला';

  @override
  String get g51VGardening => 'बागकाम';

  @override
  String get g51VCycling => 'सायकलिंग';

  @override
  String get g51VMusic => 'संगीत';

  @override
  String get g51VReading => 'वाचन';

  @override
  String get g51PBrit => 'ब्रिटिश व्यक्ती';

  @override
  String get g51PSwede => 'स्वीडिश व्यक्ती';

  @override
  String get g51PDane => 'डॅनिश व्यक्ती';

  @override
  String get g51PNorwegian => 'नॉर्वेची व्यक्ती';

  @override
  String get g51PGerman => 'जर्मन व्यक्ती';

  @override
  String get g51PItalian => 'इटालियन व्यक्ती';

  @override
  String get g51PRed => 'लाल घरातील व्यक्ती';

  @override
  String get g51PGreen => 'हिरव्या घरातील व्यक्ती';

  @override
  String get g51PWhite => 'पांढऱ्या घरातील व्यक्ती';

  @override
  String get g51PYellow => 'पिवळ्या घरातील व्यक्ती';

  @override
  String get g51PBlue => 'निळ्या घरातील व्यक्ती';

  @override
  String get g51POrange => 'नारिंगी घरातील व्यक्ती';

  @override
  String get g51PDog => 'कुत्रा पाळणारी व्यक्ती';

  @override
  String get g51PCat => 'मांजर पाळणारी व्यक्ती';

  @override
  String get g51PBird => 'पक्षी पाळणारी व्यक्ती';

  @override
  String get g51PHorse => 'घोडा पाळणारी व्यक्ती';

  @override
  String get g51PFish => 'मासा पाळणारी व्यक्ती';

  @override
  String get g51PRabbit => 'ससा पाळणारी व्यक्ती';

  @override
  String get g51PTea => 'चहा पिणारी व्यक्ती';

  @override
  String get g51PCoffee => 'कॉफी पिणारी व्यक्ती';

  @override
  String get g51PMilk => 'दूध पिणारी व्यक्ती';

  @override
  String get g51PJuice => 'रस पिणारी व्यक्ती';

  @override
  String get g51PWater => 'पाणी पिणारी व्यक्ती';

  @override
  String get g51PCocoa => 'कोको पिणारी व्यक्ती';

  @override
  String get g51PChess => 'बुद्धिबळपटू';

  @override
  String get g51PPainting => 'चित्रकार';

  @override
  String get g51PGardening => 'माळी';

  @override
  String get g51PCycling => 'सायकलपटू';

  @override
  String get g51PMusic => 'संगीतकार';

  @override
  String get g51PReading => 'वाचक व्यक्ती';

  @override
  String get commonClearCell => 'घर रिकामे करा';

  @override
  String get commonPickCellFirst => 'आधी एक घर निवडा';

  @override
  String get commonRepeated => 'पुन्हा';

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
      'प्रत्येक ओळ, स्तंभ आणि रेषांकित भागात दोन तारे ठेवा.';

  @override
  String get g52Rule1 =>
      'ताऱ्यासाठी एकदा, बाद म्हणून खुणेसाठी पुन्हा, पुसण्यासाठी आणखी एकदा टॅप करा.';

  @override
  String get g52Rule2 => 'कोणतेही दोन तारे लागू नयेत — तिरकेसुद्धा नाही.';

  @override
  String get g52Rule3 =>
      'प्रत्येक ओळ, स्तंभ आणि भागात नेमके दोन तारे, जास्त नाही.';

  @override
  String get g52Rule4 =>
      'ठिपके ही फक्त तुमची नोंद आहे; त्यांचा नियमांवर परिणाम नाही.';

  @override
  String get g52Tip1 =>
      'दोनच ओळींत मावणारा भाग त्या दोन्ही वापरतो, त्यामुळे त्या ओळींतील इतर घरे बाद होतात.';

  @override
  String get g52Tip2 =>
      'ओळीत दोन तारे झाले की बाकीची बाद करा — त्याने सहसा शेजारचा भाग ठरतो.';

  @override
  String get g52Tip3 =>
      'एक तारा भोवतीची आठही घरे बाद करतो, हे पटावरील सर्वात भक्कम अनुमान.';

  @override
  String get g52AllStars => 'प्रत्येक ओळ, स्तंभ आणि भागात दोन तारे आहेत.';

  @override
  String g52StarsBreaking(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count तारे नियम मोडतात.',
      one: '$count तारा नियम मोडतो.',
    );
    return '$_temp0';
  }

  @override
  String get g52AllPlacedWrong => 'सर्व तारे ठेवले, पण काहीतरी चुकले आहे.';

  @override
  String g52StarsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count तारे ठेवायचे बाकी.',
      one: '$count तारा ठेवायचा बाकी.',
    );
    return '$_temp0';
  }

  @override
  String get commonClearMarks => 'माझ्या खुणा पुसा';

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
  String get g52RevealStar => 'एक तारा उघडा';

  @override
  String g52Region(Object region) {
    return 'भाग $region';
  }

  @override
  String get g52Star => 'तारा';

  @override
  String get g52RuledOut => 'बाद';

  @override
  String get g53Objective =>
      'प्रत्येक ओळ व स्तंभाजवळील संख्येइतकी घरे पाऱ्याने भरतील असे थर्मामीटर भरा.';

  @override
  String get g53Rule1 =>
      'पारा गोल फुग्याच्या टोकापासून चढतो आणि मध्ये जागा सोडत नाही.';

  @override
  String get g53Rule2 =>
      'घरापर्यंत भरण्यासाठी टॅप करा; त्याखाली रिकामे करण्यासाठी पुन्हा टॅप करा.';

  @override
  String get g53Rule3 =>
      'थर्मामीटर रिकामे, वरपर्यंत भरलेले किंवा मध्ये कुठेही असू शकते.';

  @override
  String get g53Rule4 => 'पटावरील प्रत्येक घर नेमक्या एका थर्मामीटरचे आहे.';

  @override
  String get g53Tip1 =>
      'रुंदीइतका इशारा असलेली ओळ पूर्ण भरलेली असते, त्यामुळे तिला छेदणाऱ्या प्रत्येक थर्मामीटरचा खालचा भाग ठरतो.';

  @override
  String get g53Tip2 =>
      'शून्य इशारा त्या रेषेतील सर्व फुगे रिकामे ठेवतो — आणि फुगा रिकामा तर त्यावरचेही रिकामेच.';

  @override
  String get g53Tip3 =>
      'फुग्यांपासून काम करा: पुढचे घर भरण्याआधी पारा त्याच्या आधीच्या घरात पोहोचला पाहिजे.';

  @override
  String get g53AllMatch => 'प्रत्येक ओळ आणि स्तंभ जुळतो.';

  @override
  String g53TooMuch(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count रेषांत पारा जास्त आहे.',
      one: '$count रेषेत पारा जास्त आहे.',
    );
    return '$_temp0';
  }

  @override
  String g53NotMatching(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count रेषा अजून जुळत नाहीत.',
      one: '$count रेषा अजून जुळत नाही.',
    );
    return '$_temp0';
  }

  @override
  String get g53DrainAll => 'सर्व थर्मामीटर रिकामे करा';

  @override
  String get g53LinesLeft => 'उरलेल्या रेषा';

  @override
  String get g53FillOne => 'एक थर्मामीटर भरा';

  @override
  String g53ColumnClue(Object column, Object needed, Object has) {
    return 'स्तंभ $column: हवे $needed, आहेत $has';
  }

  @override
  String g53RowClue(Object row, Object needed, Object has) {
    return 'ओळ $row: हवे $needed, आहेत $has';
  }

  @override
  String g53Thermometer(Object number) {
    return 'थर्मामीटर $number';
  }

  @override
  String get g53Bulb => 'फुगा';

  @override
  String get g53Tip => 'टोक';

  @override
  String get g53Middle => 'मधला';

  @override
  String get g53Filled => 'भरलेले';

  @override
  String get g54Rule2 => 'आडवे किंवा उभे एकाच अंकाचे तीन एकत्र येऊ नयेत.';

  @override
  String get g54Rule5 => 'छायांकित अंक दिलेले आहेत आणि बदलता येत नाहीत.';

  @override
  String get g54Tip1 =>
      '1 1 सारखी जोडी दोन्ही बाजूंना 0 सक्तीने आणते — आधी अशा जोड्या शोधा.';

  @override
  String get g54Tip2 => 'सारख्या अंकांमधील जागेत, 0 _ 0, दुसरा अंक येतो.';

  @override
  String get g54Tip3 =>
      'सर्वांना रोजचे कोडे सारखेच मिळते, त्यामुळे सोडवलेले उद्यापर्यंत सोडवलेलेच राहते.';

  @override
  String get g54DailyDone => 'आजचे कोडे झाले. उद्या नवीन.';

  @override
  String get g54Today => 'आज';

  @override
  String get g54Daily => 'रोजचे';

  @override
  String get g54Practice => 'सराव';

  @override
  String g54DailyNumber(Object day) {
    return 'रोजचे #$day';
  }

  @override
  String get g55Objective =>
      'प्रत्येक कडेची संख्या त्या बाजूने दिसणाऱ्या इमारतींशी जुळेल अशी जाळी उंचींनी भरा.';

  @override
  String get g55Rule1 =>
      'प्रत्येक ओळीत आणि स्तंभात 1 पासून जाळीच्या आकारापर्यंत प्रत्येक उंची एकदा येते.';

  @override
  String get g55Rule2 => 'समोर काही उंच नसेल तर इमारत दिसते.';

  @override
  String get g55Rule3 =>
      'घरावर, मग उंचीवर टॅप करा. पुसण्यासाठी तीच उंची पुन्हा टॅप करा.';

  @override
  String get g55Rule4 =>
      'जाळीबाहेरील संख्या आत पाहताना दिसणाऱ्या इमारती मोजतात.';

  @override
  String get g55Tip1 => '1 चा इशारा म्हणजे सर्वात उंच इमारत त्या कडेलाच आहे.';

  @override
  String get g55Tip2 =>
      'इशारा जाळीच्या आकाराइतका असेल तर रेषा क्रमाने चढते: 1, 2, 3 आणि पुढे.';

  @override
  String get g55Tip3 =>
      '4×4 वर 2 चा इशारा त्या कडेजवळील दोन घरांतून सर्वात उंच इमारत बाद करतो.';

  @override
  String get g55AllClues => 'सर्व इशारे जुळतात.';

  @override
  String get g55HeightRepeated => 'ओळीत किंवा स्तंभात उंची पुन्हा आली आहे.';

  @override
  String g55LinesWrong(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count रेषा इशाऱ्यांशी जुळत नाहीत.',
      one: '$count रेषा इशाऱ्याशी जुळत नाही.',
    );
    return '$_temp0';
  }

  @override
  String get g55ChooseHeight => 'त्या घरासाठी उंची निवडा.';

  @override
  String g55HeightButton(Object height) {
    return 'उंची $height';
  }

  @override
  String g55HeightCell(Object height) {
    return 'उंची $height';
  }

  @override
  String g55ClueTop(Object number, Object clue, Object visible) {
    return 'वरचा इशारा $number: $clue दिसाव्यात, सध्या $visible';
  }

  @override
  String g55ClueBottom(Object number, Object clue, Object visible) {
    return 'खालचा इशारा $number: $clue दिसाव्यात, सध्या $visible';
  }

  @override
  String g55ClueLeft(Object number, Object clue, Object visible) {
    return 'डावा इशारा $number: $clue दिसाव्यात, सध्या $visible';
  }

  @override
  String g55ClueRight(Object number, Object clue, Object visible) {
    return 'उजवा इशारा $number: $clue दिसाव्यात, सध्या $visible';
  }

  @override
  String get g55NoMatch => 'जुळत नाही';

  @override
  String get g56Objective =>
      'प्रत्येक ओळ व स्तंभात प्रत्येक मूल्य एकदा आणि घरांमधील प्रत्येक असमानता चिन्ह खरे ठरेल अशी जाळी भरा.';

  @override
  String get g56Rule1 =>
      'N×N जाळीतील ओळ किंवा स्तंभ 1 ते N मधील प्रत्येक मूल्य एकदा वापरतो.';

  @override
  String get g56Rule2 => 'घरांमधील चिन्हांचे टोक लहान मूल्याकडे असते.';

  @override
  String get g56Rule3 =>
      'घरावर, मग मूल्यावर टॅप करा. पुसण्यासाठी तेच मूल्य पुन्हा टॅप करा.';

  @override
  String get g56Rule4 =>
      'फक्त काही घरे दिलेली असतात — कोड्याचा बहुतेक भार चिन्हांवर.';

  @override
  String get g56Tip1 =>
      'एकाच दिशेने निर्देश करणारी चिन्हांची साखळी पूर्ण क्रम ठरवते: 5×5 वर a < b < c < d < e म्हणजे फक्त 1 2 3 4 5.';

  @override
  String get g56Tip2 =>
      'चिन्हाच्या मोठ्या बाजूचे घर कधीच 1 नसते आणि लहान बाजूचे कधीच N नसते.';

  @override
  String get g56Tip3 =>
      'कोड्यातील प्रत्येक चिन्ह आवश्यक आहे — एखादे दुर्लक्षिता येत असेल तर कुठेतरी चूक झाली आहे.';

  @override
  String get g56AllSigns => 'सर्व चिन्हे बरोबर.';

  @override
  String get g56ValueRepeated => 'ओळीत किंवा स्तंभात मूल्य पुन्हा आले आहे.';

  @override
  String g56SignsBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count चिन्हे खोटी ठरतात.',
      one: '$count चिन्ह खोटे ठरते.',
    );
    return '$_temp0';
  }

  @override
  String get g56ChooseValue => 'त्या घरासाठी मूल्य निवडा.';

  @override
  String g56ValueButton(Object value) {
    return 'मूल्य $value';
  }

  @override
  String g56ValueCell(Object value) {
    return 'मूल्य $value';
  }

  @override
  String g56Sign(Object row1, Object col1, Object row2, Object col2) {
    return 'ओळ $row1 स्तंभ $col1 आणि ओळ $row2 स्तंभ $col2 मधील चिन्ह: पहिले लहान';
  }

  @override
  String get g56Contradicted => 'खोटे ठरले';

  @override
  String get g57Objective =>
      'प्रत्येक संख्या पुढच्या संख्येला लागून येईल अशा 1 पासूनच्या संख्या जाळीत भरा.';

  @override
  String get g57Rule1 =>
      'लागून असण्यात तिरके धरले जाते, त्यामुळे संख्येला आठपर्यंत शेजारी असतात.';

  @override
  String get g57Rule2 =>
      'प्रत्येक घर एकदाच वापरले जाते आणि प्रत्येक संख्या एकदाच येते.';

  @override
  String get g57Rule3 =>
      'घरावर, मग संख्येवर टॅप करा. पुसण्यासाठी तीच संख्या पुन्हा टॅप करा.';

  @override
  String get g57Rule4 => 'पहिली आणि शेवटची संख्या नेहमी दिलेली असते.';

  @override
  String get g57Tip1 =>
      'दिलेल्या संख्येपासून बाहेर काम करा — पुढची संख्या फक्त तिच्या शेजारीच जाऊ शकते.';

  @override
  String get g57Tip2 =>
      'दोन दिलेल्या संख्या जवळच्या असतील तर मधील घरे मोजा: अंतर नेमके भरावे लागते.';

  @override
  String get g57Tip3 =>
      'कोपऱ्याच्या घराला तीनच शेजारी असतात, म्हणून साखळी सहसा त्यातून सरळ पार जाते.';

  @override
  String get g57ChainDone => 'साखळी शेवटपर्यंत पूर्ण झाली.';

  @override
  String get g57NumberTwice => 'एक संख्या एकापेक्षा जास्त वेळा आहे.';

  @override
  String g57NotTouching(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count संख्या पुढच्या संख्येला लागत नाहीत.',
      one: '$count संख्या पुढच्या संख्येला लागत नाही.',
    );
    return '$_temp0';
  }

  @override
  String get g57ChooseNumber => 'त्या घरासाठी संख्या निवडा.';

  @override
  String g57LeftNext(num count, Object next) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count घरे बाकी — पुढची $next.',
      one: '$count घर बाकी — पुढची $next.',
    );
    return '$_temp0';
  }

  @override
  String get g57AlreadyPlaced => 'आधीच ठेवलेली';

  @override
  String get g57NextNeeded => 'पुढची हवी असलेली';

  @override
  String get g57NotTouchingNext => 'पुढच्या संख्येला लागत नाही';

  @override
  String get g58Objective =>
      'प्रत्येक संख्या पुढच्या संख्येशेजारी येईल अशा 1 पासूनच्या संख्या जाळीत भरा.';

  @override
  String get g58Rule1 => 'शेजारी म्हणजे फक्त आडवे किंवा उभे — तिरके धरत नाहीत.';

  @override
  String get g58Tip1 =>
      'चारच दिशा असल्याने कोपऱ्याच्या घराला दोन शेजारी — साखळीला तिथे वळावेच लागते.';

  @override
  String get g58Tip2 =>
      'दोनचा फरक असलेल्या दोन दिलेल्या संख्यांमध्ये नेमके एक घर असते, आणि ते दोन्हींना लागले पाहिजे.';

  @override
  String get g58Tip3 =>
      'हे तिरक्या शेजाराशिवायचे हिदातो आहे, त्यामुळे प्रत्येक पाऊल जास्त निश्चित होते.';

  @override
  String get g59Objective =>
      'प्रत्येक ओळ व स्तंभात प्रत्येक अंक एकदा आणि प्रत्येक पिंजरा लक्ष्य गाठेल अशी जाळी भरा.';

  @override
  String get g59Rule1 => 'घरावर टॅप करा, मग ठेवण्यासाठी अंकावर टॅप करा.';

  @override
  String get g59Rule2 =>
      'पिंजरा म्हणजे ठळक रेषेने वेढलेला गट; त्याच्या लेबलवर आधी क्रिया असते, जसे +12 किंवा ×24.';

  @override
  String get g59Rule3 => 'वजाबाकी आणि भागाकार कोणत्याही क्रमाने चालतात.';

  @override
  String get g59Rule4 => 'फक्त संख्या असलेल्या पिंजऱ्यात तोच अंक येतो.';

  @override
  String get g59Tip1 =>
      'मोठा गुणाकार असलेल्या दोन घरांच्या पिंजऱ्याला सहसा एकच जोडी बसते.';

  @override
  String get g59Tip2 =>
      'पिंजरा आणि जवळजवळ भरलेली ओळ भेटतात तिथून सुरू करा — पिंजरा अंक कमी करतो आणि ओळ बाकीचे बाद करते.';

  @override
  String get g59Tip3 =>
      'कॅल्कुडोकू हे गणित पिंजरेसारखेच कोडे आहे, फक्त क्रिया आधी लिहिलेली असते.';

  @override
  String get g60Objective =>
      'प्रत्येक भागात 1 पासून त्याच्या आकारापर्यंत संख्या भरा, आणि कोणत्याही दोन लागून असलेल्या घरांत सारखी संख्या नको.';

  @override
  String get g60Rule1 =>
      'तीन घरांच्या भागात 1, 2 आणि 3 येतात — प्रत्येकी एकदाच.';

  @override
  String get g60Rule2 =>
      'लागून असण्यात तिरके धरले जाते, त्यामुळे संख्या आठपर्यंत शेजाऱ्यांत पुन्हा येऊ शकत नाही.';

  @override
  String get g60Rule4 =>
      'दिलेल्या संख्या ठळक छापलेल्या आहेत आणि बदलता येत नाहीत.';

  @override
  String get g60Tip1 =>
      'सर्वात लहान भागांपासून सुरू करा. दोन घरांच्या भागाला फक्त दोन मांडण्या असतात.';

  @override
  String get g60Tip2 =>
      'एक 1 भोवतीच्या आठही घरांतून 1 बाद करतो, त्यामुळे अनेकदा शेजारचा भाग लगेच ठरतो.';

  @override
  String get g60Tip3 =>
      'मोठा भाग लहान भागाला वेढत असेल तर सहसा लहान भाग आधी सुटतो.';

  @override
  String get g60AllRegions => 'प्रत्येक भाग अचूक भरला आहे.';

  @override
  String get g60RepeatedInRegion => 'भागात एक संख्या पुन्हा आली आहे.';

  @override
  String g60PairsTouching(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count लागून असलेल्या घरांच्या जोड्यांत सारखी संख्या आहे.',
      one: '$count लागून असलेल्या घरांच्या जोडीत सारखी संख्या आहे.',
    );
    return '$_temp0';
  }

  @override
  String g60RegionHolds(Object highest) {
    return 'त्या भागात 1 ते $highest येतात — एक निवडा.';
  }

  @override
  String g60CellsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count घरे बाकी.',
      one: '$count घर बाकी.',
    );
    return '$_temp0';
  }

  @override
  String get g60TooLarge => 'या भागासाठी फार मोठी';

  @override
  String g60Region(Object region, Object size) {
    return 'भाग $region, घरे $size';
  }

  @override
  String get g61Objective =>
      'संपूर्ण जाळी प्रत्येक ठिपक्याभोवती एक अशा भागांत विभागा; प्रत्येक भाग त्याच्या ठिपक्याभोवती अर्धे वळण फिरवल्यावर तसाच दिसावा.';

  @override
  String get g61Rule1 =>
      'प्रत्येक घर नेमक्या एका भागाचे आणि प्रत्येक भागात नेमका एक ठिपका.';

  @override
  String get g61Rule2 => 'भाग स्वतःच्या ठिपक्याभोवती 180° फिरवल्यावर बदलू नये.';

  @override
  String get g61Rule3 =>
      'भाग एकसंध हवा — फक्त कोपऱ्यात लागलेली घरे जोडलेली मानत नाहीत.';

  @override
  String get g61Rule4 =>
      'घर घेऊ शकणाऱ्या जवळच्या दीर्घिकेला देण्यासाठी टॅप करा. इतरांसाठी पुन्हा टॅप करा, पुसण्यासाठी दाबून धरा.';

  @override
  String get g61Tip1 =>
      'प्रत्येक टॅप घर आणि त्याचे प्रतिबिंब एकदम घेतो, म्हणून तुम्ही नेहमी सममित जोडी ठेवता.';

  @override
  String get g61Tip2 =>
      'कोपरे आणि कडांपासून सुरू करा. कडेजवळचे घर त्याच कडेजवळच्या ठिपक्याचेच असू शकते, म्हणून अनेकदा एकच पर्याय असतो.';

  @override
  String get g61Tip3 =>
      'घराच्या मध्यावरील ठिपका ते एकटे घर घेऊ शकतो; बाजूवरील किंवा कोपऱ्यावरील ठिपका किमान दोन किंवा चार घरे घेतो.';

  @override
  String get g61AllWhole => 'प्रत्येक दीर्घिका पूर्ण आणि सममित आहे.';

  @override
  String g61NotJoined(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count दीर्घिका एकसंध नाहीत.',
      one: '$count दीर्घिका एकसंध नाही.',
    );
    return '$_temp0';
  }

  @override
  String g61NoMirror(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count घरांची प्रतिबिंबे त्यांच्या दीर्घिकेत नाहीत.',
      one: '$count घराचे प्रतिबिंब त्याच्या दीर्घिकेत नाही.',
    );
    return '$_temp0';
  }

  @override
  String get g61AllClaimed => 'सर्व घरे वाटली — आकार तपासा.';

  @override
  String g61LeftClaim(num count, Object galaxy) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count घरे बाकी. आत्ता दीर्घिका $galaxy भरत आहे.',
      one: '$count घर बाकी. आत्ता दीर्घिका $galaxy भरत आहे.',
    );
    return '$_temp0';
  }

  @override
  String get g61ClearClaims => 'माझे वाटप पुसा';

  @override
  String g61Detail(num count, Object size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$size×$size · $count दीर्घिका',
      one: '$size×$size · $count दीर्घिका',
    );
    return '$_temp0';
  }

  @override
  String g61Galaxy(Object number) {
    return 'दीर्घिका $number';
  }

  @override
  String g61GalaxyCell(Object number) {
    return 'दीर्घिका $number';
  }

  @override
  String get g61Unclaimed => 'न वाटलेले';

  @override
  String get g61Dot => 'ठिपका';

  @override
  String g61OutOfReach(Object number) {
    return 'दीर्घिका $number साठी आवाक्याबाहेर';
  }

  @override
  String g61Options(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count पर्याय',
      one: '$count पर्याय',
    );
    return '$_temp0';
  }

  @override
  String get g62Objective =>
      'प्रत्येक घर उजळ किंवा गडद रंगवा; प्रत्येक रंगाचा एकच जोडलेला भाग असावा आणि कोणताही 2×2 चौरस एकाच रंगाचा नसावा.';

  @override
  String get g62Rule1 =>
      'जोडलेले म्हणजे बाजूने लागलेले — कोपऱ्यात लागणे धरत नाहीत.';

  @override
  String get g62Rule2 =>
      'प्रत्येक घराला दोनपैकी एक रंग मिळतो; एकही कोरे राहत नाही.';

  @override
  String get g62Rule3 => 'घरावर टॅप करून बदला: कोरे, उजळ, गडद, कोरे.';

  @override
  String get g62Rule4 => 'दिलेली घरे खुणावलेली आहेत आणि बदलता येत नाहीत.';

  @override
  String get g62Tip1 =>
      'जिथे एका रंगाने 2×2 ठोकळा बनेल असे घर शोधा. मग दुसरा रंग सक्तीचा.';

  @override
  String get g62Tip2 =>
      'रंगाला भिंत घालता येत नाही. घर रंगवल्याने भागाचे दोन तुकडे होत असतील तर त्याला दुसरा रंग हवा.';

  @override
  String get g62Tip3 =>
      'कोपरे चांगली सुरुवात: कोपरा आणि त्याचे दोन शेजारी अनेकदा एकमेकांना ठरवतात.';

  @override
  String get g62AllWhole => 'दोन्ही भाग एकसंध, आणि 2×2 ठोकळा नाही.';

  @override
  String g62Blocks(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 2×2 चौरस पूर्ण एका रंगाचे आहेत.',
      one: '$count 2×2 चौरस पूर्ण एका रंगाचा आहे.',
    );
    return '$_temp0';
  }

  @override
  String get g62LightSplit => 'उजळ भागाचे एकापेक्षा जास्त तुकडे आहेत.';

  @override
  String get g62DarkSplit => 'गडद भागाचे एकापेक्षा जास्त तुकडे आहेत.';

  @override
  String get g62BothSplit => 'दोन्ही भागांचे एकापेक्षा जास्त तुकडे आहेत.';

  @override
  String g62CellsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count घरे रंगवायची बाकी.',
      one: '$count घर रंगवायचे बाकी.',
    );
    return '$_temp0';
  }

  @override
  String get commonClearColours => 'माझे रंग पुसा';

  @override
  String get g62Light => 'उजळ';

  @override
  String get g62Dark => 'गडद';

  @override
  String get g62InBlock => 'एकाच रंगाच्या 2×2 चौरसात';

  @override
  String get g63Objective =>
      'डोमिनोचा पूर्ण संच उघडा मांडला आहे, पण त्यांच्यामधील रेषा नाहीत. प्रत्येक डोमिनो शोधण्यासाठी शेजारच्या घरांच्या जोड्या लावा.';

  @override
  String get g63Rule1 => 'प्रत्येक डोमिनो बाजू सामाईक असलेली दोन घरे व्यापतो.';

  @override
  String get g63Rule2 =>
      'संचातील प्रत्येक डोमिनो नेमका एकदाच येतो, म्हणून दोन जोड्या सारख्या वाचल्या जाऊ नयेत.';

  @override
  String get g63Rule3 => 'प्रत्येक घर नेमक्या एका डोमिनोचे असते.';

  @override
  String get g63Rule4 =>
      'जोडी करण्यासाठी एका घरावर, मग शेजारच्यावर टॅप करा; जोडी तोडण्यासाठी तिच्यावर दोनदा टॅप करा.';

  @override
  String get g63Tip1 =>
      'पूर्ण जाळीत एकदाच येणाऱ्या संख्यांच्या जोडीपासून सुरू करा — त्या डोमिनोला एकच जागा शक्य.';

  @override
  String get g63Tip2 =>
      'खालील हिशेब कोणते डोमिनो बाकी ते दाखवतो. कमी ठिकाणी येणारी संख्या पाहण्यासारखी.';

  @override
  String get g63Tip3 => 'कोपऱ्यातील घराला दोनच शेजारी, म्हणून ते लवकर ठरते.';

  @override
  String get g63AllFound => 'सर्व डोमिनो सापडले.';

  @override
  String g63UsedTwice(Object dominoes) {
    return 'तुम्ही $dominoes एकापेक्षा जास्त वेळा वापरले आहे.';
  }

  @override
  String get g63TapNeighbour => 'आता शेजारच्या घरावर टॅप करा.';

  @override
  String g63StillToFind(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count डोमिनो शोधायचे बाकी.',
      one: '$count डोमिनो शोधायचा बाकी.',
    );
    return '$_temp0';
  }

  @override
  String get g63ClearPairings => 'माझ्या जोड्या पुसा';

  @override
  String g63Set(Object range) {
    return '$range संच';
  }

  @override
  String get g63RevealDomino => 'एक डोमिनो उघडा';

  @override
  String g63Domino(Object low, Object high) {
    return 'डोमिनो $low $high';
  }

  @override
  String get g63ToFind => 'शोधायचा बाकी';

  @override
  String get g63Found => 'सापडला';

  @override
  String get g63Paired => 'जोडलेले';

  @override
  String get g63Unpaired => 'न जोडलेले';

  @override
  String get g63Duplicate => 'दुहेरी डोमिनो';

  @override
  String get g64Objective =>
      'वर्तुळांतून एक बंद वळसा काढा. तो शेजारच्या घरांमधून जातो, स्वतःला छेदत नाही आणि प्रत्येक घरात जाण्याची गरज नाही.';

  @override
  String get g64Rule1 =>
      'पांढरे वर्तुळ: वळसा सरळ पार जातो आणि दोन्ही बाजूंच्या घरांपैकी किमान एकात वळलाच पाहिजे.';

  @override
  String get g64Rule2 =>
      'काळे वर्तुळ: वळसा वर्तुळावर वळतो आणि दोन्ही बाजूंच्या घरांतून सरळ जातो.';

  @override
  String get g64Rule3 =>
      'तुकडा काढण्यासाठी किंवा पुसण्यासाठी दोन शेजारच्या घरांमध्ये टॅप करा.';

  @override
  String get g64Rule4 => 'प्रत्येक वर्तुळ वळशावर असले पाहिजे.';

  @override
  String get g64Tip1 =>
      'जाळीच्या कडेवरील काळ्या वर्तुळाला वळण्याचा एकच मार्ग असतो, म्हणून तिथून सुरू करा.';

  @override
  String get g64Tip2 =>
      'शेजारी शेजारी दोन पांढरी वर्तुळे असतील तर दोन्हींतून सरळ जावे लागते, आणि लगेच पुढे वळावे लागते.';

  @override
  String get g64Tip3 =>
      'काळ्या वर्तुळाला दोन्ही बाजूंना दोन सरळ घरे हवीत, म्हणून तो जाण्याच्या दिशेने कडेला लागून असू शकत नाही.';

  @override
  String get g64AllDone => 'एक वळसा, आणि सर्व वर्तुळे पाळली.';

  @override
  String get g64TapBetween => 'तुकडा काढण्यासाठी दोन घरांमध्ये टॅप करा.';

  @override
  String g64Branches(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count घरांत दोनपेक्षा जास्त तुकडे आहेत.',
      one: '$count घरात दोनपेक्षा जास्त तुकडे आहेत.',
    );
    return '$_temp0';
  }

  @override
  String g64LooseEnds(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count मोकळी टोके — वळसा बंद झाला पाहिजे.',
      one: '$count मोकळे टोक — वळसा बंद झाला पाहिजे.',
    );
    return '$_temp0';
  }

  @override
  String g64CirclesBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count वर्तुळांच्या अटी पूर्ण नाहीत.',
      one: '$count वर्तुळाची अट पूर्ण नाही.',
    );
    return '$_temp0';
  }

  @override
  String g64SegmentsDrawn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count तुकडे काढले.',
      one: '$count तुकडा काढला.',
    );
    return '$_temp0';
  }

  @override
  String get g64EraseLoop => 'माझा वळसा पुसा';

  @override
  String get g64Circles => 'वर्तुळे';

  @override
  String get g64RevealSegment => 'एक तुकडा उघडा';

  @override
  String g64Segment(Object row1, Object col1, Object row2, Object col2) {
    return 'ओळ $row1 स्तंभ $col1 आणि ओळ $row2 स्तंभ $col2 मधील तुकडा';
  }

  @override
  String get g64Drawn => 'काढलेला';

  @override
  String get g65Objective =>
      'प्रत्येक क्रमांकित कोपऱ्याला नेमकी तेवढी छायांकित घरे लागतील आणि छायांकित नसलेली सर्व घरे जोडलेली राहतील अशी घरे छायांकित करा.';

  @override
  String get g65Rule1 =>
      'संख्या घरात नव्हे तर कोपऱ्यावर असते आणि त्याभोवतीची घरे मोजते — जाळीच्या आत चार, कडेला दोन, जाळीच्या कोपऱ्यात एक.';

  @override
  String get g65Rule2 =>
      'छायांकित नसलेली घरे मिळून ओढा बनतो, तो एकसंध हवा: बाजूने जोडलेली घरे, फक्त कोपऱ्यात नव्हे.';

  @override
  String get g65Rule3 => 'घरावर टॅप करून बदला: कोरे, छायांकित, मोकळे, कोरे.';

  @override
  String get g65Rule4 =>
      'घर मोकळे म्हणून खुणावणे ही तुमची नोंद आहे, आणि ओढा त्यांवरून तपासला जातो.';

  @override
  String get g65Tip1 => 'एक 0 भोवतीची सर्व घरे एकदम ठरवतो, आणि 4 ही तेच करतो.';

  @override
  String get g65Tip2 =>
      'जाळीचा कोपरा एकाच घराला लागतो, म्हणून त्याची संख्या हेच त्या घराचे उत्तर.';

  @override
  String get g65Tip3 =>
      'तिरक्या छायांकनावर लक्ष ठेवा: कोपऱ्यात भेटणारी दोन घरे ओढा जोडत नाहीत, म्हणून तिरकी रेषा त्याचे दोन तुकडे करते.';

  @override
  String get g65AllDone => 'सर्व कोपरे जुळले आणि ओढा एकसंध आहे.';

  @override
  String g65CornersBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count कोपरे आता पूर्ण होऊ शकत नाहीत.',
      one: '$count कोपरा आता पूर्ण होऊ शकत नाही.',
    );
    return '$_temp0';
  }

  @override
  String get g65Split => 'ओढ्याचे एकापेक्षा जास्त तुकडे आहेत.';

  @override
  String get g65AllDecided => 'प्रत्येक घर ठरले — कोपरे तपासा.';

  @override
  String get g65ClearShading => 'माझे छायांकन पुसा';

  @override
  String g65Corner(Object row, Object col, Object value) {
    return 'कोपरा $row, $col: $value';
  }

  @override
  String get g65CannotSatisfy => 'पूर्ण होऊ शकत नाही';

  @override
  String get g65Clear => 'मोकळे';

  @override
  String get g65BesideBroken => 'पूर्ण न होणाऱ्या कोपऱ्याजवळ';

  @override
  String get commonTurn => 'फिरवा';

  @override
  String get commonFlip => 'पलटा';

  @override
  String get commonPickPieceFirst => 'आधी एक तुकडा निवडा.';

  @override
  String get commonPieceNoFit => 'तो तुकडा तिथे बसत नाही.';

  @override
  String commonPiece(Object name) {
    return 'तुकडा $name';
  }

  @override
  String get commonInTray => 'ट्रेमध्ये';

  @override
  String commonOnBoardAt(Object row, Object col) {
    return 'पटावर ओळ $row स्तंभ $col येथे';
  }

  @override
  String commonTurnNumber(Object turn) {
    return 'वळण $turn';
  }

  @override
  String commonPiecesPlaced(Object placed, Object total) {
    return '$total पैकी $placed तुकडे ठेवले.';
  }

  @override
  String get g66Objective =>
      'प्रत्येक संख्येभोवती तितक्याच आकाराचा आयत छायांकित करा, आणि छायांकित नसलेले पाणी एकसंध ठेवा.';

  @override
  String get g66Rule1 =>
      'प्रत्येक छायांकित गट हा नेमकी एक संख्या असलेला आयत असतो, आणि त्याचे क्षेत्रफळ त्या संख्येइतके.';

  @override
  String get g66Rule2 =>
      'दोन छायांकित आयत कधीच लागत नाहीत, कोपऱ्यातसुद्धा नाही.';

  @override
  String get g66Rule3 => 'छायांकित नसलेली सर्व घरे बाजूंनी जोडलेली हवीत.';

  @override
  String get g66Rule4 => 'कोणताही 2×2 ठोकळा पूर्ण छायांकित नसलेला असू नये.';

  @override
  String get g66Rule5 => 'घरावर टॅप करून बदला: कोरे, पाणी, छायांकित, कोरे.';

  @override
  String get g66Tip1 =>
      '1 हा स्वतःचाच आयत, म्हणून त्याच्या भोवतीची सर्व घरे पाणी.';

  @override
  String get g66Tip2 =>
      'खरे काम 2×2 नियमच करतो: पाण्याचा कोणताही 2×2 म्हणजे तिथे एखादा आयत पोहोचलाच पाहिजे.';

  @override
  String get g66Tip3 =>
      'कडेजवळच्या संख्येला कमी आकार शक्य — बाजूपासून एका घरावरील 6 फक्त 2×3 असू शकतो.';

  @override
  String get g66AllDone => 'सर्व आयत बसले आणि पाणी एकसंध आहे.';

  @override
  String g66WaterBlocks(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 2×2 ठोकळे पूर्ण पाणी आहेत.',
      one: '$count 2×2 ठोकळा पूर्ण पाणी आहे.',
    );
    return '$_temp0';
  }

  @override
  String get g66NotRectangle => 'एक छायांकित गट आयत नाही.';

  @override
  String get g66WrongNumber => 'एक छायांकित गट त्याच्या संख्येशी जुळत नाही.';

  @override
  String get g66CornerTouch => 'दोन छायांकित गट कोपऱ्यात भेटतात.';

  @override
  String get g66WaterSplit => 'पाण्याचे एकापेक्षा जास्त तुकडे आहेत.';

  @override
  String get g66AllDecided => 'प्रत्येक घर ठरले — आयत तपासा.';

  @override
  String commonCellsLeftToDecide(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count घरे ठरवायची बाकी.',
      one: '$count घर ठरवायचे बाकी.',
    );
    return '$_temp0';
  }

  @override
  String get g66Water => 'पाणी';

  @override
  String get g67Objective =>
      'पांढऱ्या घरांत काळे त्रिकोण असे ठेवा की उरलेला प्रत्येक पांढरा भाग आयत होईल — सरळ किंवा 45° तिरका.';

  @override
  String get g67Rule1 =>
      'त्रिकोण कोपऱ्यापासून कोपऱ्यापर्यंत कापलेले अर्धे घर भरतो. एका घरात जास्तीत जास्त एक.';

  @override
  String get g67Rule2 =>
      'काळ्या भिंतीवरील संख्या लगेच शेजारच्या घरांतील त्रिकोण मोजते.';

  @override
  String get g67Rule3 =>
      'त्या कोपऱ्यात त्रिकोण ठेवण्यासाठी घराच्या कोपऱ्याजवळ टॅप करा; काढण्यासाठी तोच कोपरा पुन्हा टॅप करा.';

  @override
  String get g67Rule4 =>
      'घराच्या मध्यावर टॅप करून ठिपका द्या, म्हणजे तिथे त्रिकोण नाही अशी स्वतःची नोंद.';

  @override
  String get g67Tip1 => '0 म्हणजे शेजारचे प्रत्येक घर पूर्ण पांढरे राहते.';

  @override
  String get g67Tip2 =>
      'तिरके आयत कडेभोवती त्रिकोणांनी बनतात — सर्वात लहान हिऱ्याला चार लागतात.';

  @override
  String get g67Tip3 =>
      'पांढरा कोपरा कधीच अणकुचीदार नसतो: भागाचा शेवट 45° टोकात होत असेल तर जवळ कुठेतरी चूक आहे.';

  @override
  String get g67AllDone => 'प्रत्येक पांढरा भाग आयत आहे.';

  @override
  String g67NumbersBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count संख्या आता पूर्ण होऊ शकत नाहीत.',
      one: '$count संख्या आता पूर्ण होऊ शकत नाही.',
    );
    return '$_temp0';
  }

  @override
  String get g67NotRectangle => 'एक पांढरा भाग आता आयत होऊ शकत नाही.';

  @override
  String get g67TapCorner => 'त्रिकोण ठेवण्यासाठी घराच्या कोपऱ्यावर टॅप करा.';

  @override
  String g67TrianglesPlaced(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count त्रिकोण ठेवले.',
      one: '$count त्रिकोण ठेवला.',
    );
    return '$_temp0';
  }

  @override
  String get g67ClearTriangles => 'माझे त्रिकोण पुसा';

  @override
  String get g67Triangles => 'त्रिकोण';

  @override
  String g67WallNumbered(Object number) {
    return '$number क्रमांकाची भिंत';
  }

  @override
  String get g67CannotMeet => 'पूर्ण होऊ शकत नाही';

  @override
  String get commonSatisfied => 'पूर्ण';

  @override
  String get g67TriNE => 'ईशान्य कोपऱ्यात त्रिकोण';

  @override
  String get g67TriSE => 'आग्नेय कोपऱ्यात त्रिकोण';

  @override
  String get g67TriSW => 'नैर्ऋत्य कोपऱ्यात त्रिकोण';

  @override
  String get g67TriNW => 'वायव्य कोपऱ्यात त्रिकोण';

  @override
  String get g67Dotted => 'ठिपका';

  @override
  String get g67BreaksRectangle => 'आयत बिघडवतो';

  @override
  String get g68Objective =>
      'जितका वेळ जमेल तितका तुकडे पटावर बसवा आणि ओळी साफ करा.';

  @override
  String get g68Rule1 =>
      'ट्रेमधून तुकडा पटावर ओढा. किंवा तुकड्यावर टॅप करा, मग त्याचा मध्य जिथे हवा तिथे टॅप करा.';

  @override
  String get g68Rule2 => 'सर्व घरे भरलेली ओळ किंवा स्तंभ लगेच साफ होतो.';

  @override
  String get g68Rule3 =>
      'तुकडे फिरवता येत नाहीत. तिन्ही ठेवल्यावर तीनचा नवा संच येतो.';

  @override
  String get g68Rule4 => 'उरलेला एकही तुकडा बसत नसेल तेव्हा खेळ संपतो.';

  @override
  String get g68Rule5 =>
      'प्रत्येक ठेवलेल्या घराला 1 गुण. ओळींना 10, आणि एकदम अनेक साफ केल्यास जास्त: दोनसाठी 30, तीनसाठी 60.';

  @override
  String get g68Tip1 =>
      'मोठ्या 3×3 चौरसासाठी आणि सरळ पाचच्या तुकड्यासाठी जागा ठेवा — त्यांना सर्वात जास्त जागा लागते.';

  @override
  String get g68Tip2 =>
      'एक ओळ आणि एक स्तंभ एकत्र साफ केल्यास दोन रेषा गणल्या जातात.';

  @override
  String get g68NoRoom => 'कोणत्याही तुकड्याला जागा उरली नाही.';

  @override
  String get g68TapMiddle => 'तुकड्याचा मध्य जिथे जाईल तिथे टॅप करा.';

  @override
  String get g68DragHint =>
      'तुकडा पटावर ओढा, किंवा त्यावर टॅप करून मग घरावर टॅप करा.';

  @override
  String get g68Lines => 'रेषा';

  @override
  String get g68NoRoomBanner => 'जागा उरली नाही';

  @override
  String g68FinalScore(num count, Object score) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'अंतिम गुण: $score · $count रेषा',
      one: 'अंतिम गुण: $score · $count रेषा',
    );
    return '$_temp0';
  }

  @override
  String get g68Filled => 'भरलेले';

  @override
  String g68PieceOf(Object number) {
    return '3 पैकी तुकडा $number';
  }

  @override
  String get g68Placed => 'ठेवलेला';

  @override
  String g68Squares(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count घरे',
      one: '$count घर',
    );
    return '$_temp0';
  }

  @override
  String g68Size(Object width, Object height) {
    return 'रुंदी $width, उंची $height';
  }

  @override
  String get g68FitsNowhere => 'कुठेही बसत नाही';

  @override
  String get g69Objective =>
      'सातही तुकड्यांनी गडद आकार नेमका भरा: दोन मोठे त्रिकोण, एक मध्यम त्रिकोण, दोन लहान त्रिकोण, एक चौरस आणि एक समांतरभुज.';

  @override
  String get g69Rule1 =>
      'ट्रेमधून तुकडा पटावर ओढा, किंवा त्यावर टॅप करून पटावर टॅप करा.';

  @override
  String get g69Rule2 => 'पटावरील तुकडा हलवण्यासाठी ओढा. निवडण्यासाठी टॅप करा.';

  @override
  String get g69Rule3 =>
      'पटाखालील बटणांनी निवडलेला तुकडा पाव वळण फिरवा, पलटा किंवा ट्रेमध्ये परत पाठवा.';

  @override
  String get g69Rule4 =>
      'तुकडे एकमेकांवर येऊ नयेत किंवा बाहेर डोकावू नयेत. आकार भरणारी कोणतीही मांडणी चालते.';

  @override
  String get g69Tip1 =>
      'आधी दोन मोठे त्रिकोण ठेवा — त्याने आकाराचा बहुतेक भाग ठरतो.';

  @override
  String get g69Tip2 => 'पलटल्यावर फक्त समांतरभुज बदलतो.';

  @override
  String get g69Tip3 =>
      'आकृती नेहमीच्या चित्रापेक्षा 45° फिरवून काढली आहे, त्यामुळे क्लासिक चौरस कोपऱ्यावर उभा आहे.';

  @override
  String get g69Filled => 'आकार भरला आहे.';

  @override
  String get g69Overlap => 'दोन तुकडे एकमेकांवर आले.';

  @override
  String get g69Spill => 'एक तुकडा आकाराबाहेर डोकावतो.';

  @override
  String get g69DragHint => 'आकारावर तुकडा ओढा.';

  @override
  String get g69BackToTray => 'ट्रेमध्ये परत';

  @override
  String g69Board(Object name, Object covered) {
    return 'पट, $name आकार, 32 पैकी $covered भाग झाकले';
  }

  @override
  String get g69PieceLarge => 'मोठा त्रिकोण';

  @override
  String get g69PieceMedium => 'मध्यम त्रिकोण';

  @override
  String get g69PieceSmall => 'लहान त्रिकोण';

  @override
  String get g69PieceSquare => 'चौरस';

  @override
  String get g69PieceParallelogram => 'समांतरभुज';

  @override
  String get g69Square => 'चौरस';

  @override
  String get g69Rectangle => 'आयत';

  @override
  String get g69Triangle => 'त्रिकोण';

  @override
  String get g69Parallelogram => 'समांतरभुज';

  @override
  String get g69Trapezoid => 'समलंब';

  @override
  String get g69House => 'घर';

  @override
  String get g69Arrow => 'बाण';

  @override
  String get g69Hexagon => 'षटकोन';

  @override
  String get g69Sailboat => 'शिडाची होडी';

  @override
  String get g69Tent => 'तंबू';

  @override
  String get g69Steps => 'पायऱ्या';

  @override
  String get g69Bridge => 'पूल';

  @override
  String get g69LetterT => 'अक्षर T';

  @override
  String get g69Boot => 'बूट';

  @override
  String get g69Rocket => 'रॉकेट';

  @override
  String get g69Hourglass => 'वाळूचे घड्याळ';

  @override
  String get g69Lamp => 'दिवा';

  @override
  String get g69Chevron => 'शेवरॉन';

  @override
  String get g69Signpost => 'दिशादर्शक फलक';

  @override
  String get g69Turtle => 'कासव';

  @override
  String get g70Objective =>
      'सर्व बारा पेंटोमिनो जागा न सोडता आणि एकमेकांवर न येता आयतात बसवा.';

  @override
  String get g70Rule1 =>
      'ट्रेमधून तुकडा निवडा. बटणांनी फिरवा किंवा पलटा, मग पटावर ओढा किंवा त्याचा मध्य जिथे हवा तिथे टॅप करा.';

  @override
  String get g70Rule2 => 'पटावरील तुकडा परत उचलण्यासाठी त्यावर टॅप करा.';

  @override
  String get g70Rule3 => 'प्रत्येक पटावर नेमकी 60 घरे — पाचचे बारा तुकडे.';

  @override
  String get g70Rule4 =>
      'पहिला तुकडा ठेवताच घड्याळ सुरू होते. प्रत्येक पटाची सर्वोत्तम वेळ जपली जाते.';

  @override
  String get g70Tip1 => 'आधी कोपरे आणि कडा भरा; तिथे X आणि U अवघड जातात.';

  @override
  String get g70Tip2 =>
      'पाचाच्या पटीत नसलेली बंद जागा कधीच भरता येत नाही — तुमचे तुकडे पूर्ण होऊ शकत नसल्यास संकेत सांगेल.';

  @override
  String get g70Tip3 => '3×20 ला फक्त दोन उत्तरे. 6×10 ला 2,339.';

  @override
  String get g70NoAnswer =>
      'हे सर्व तुकडे राहू शकत नाहीत — त्यांसह एकही उत्तर नाही.';

  @override
  String get commonHintTimeout =>
      'वेळेत संकेत सापडला नाही. पुन्हा प्रयत्न करा.';

  @override
  String get g70AllFit => 'सर्व बारा तुकडे बसले.';

  @override
  String get g70TurnHint => 'फिरवा किंवा पलटा, मग ओढा किंवा जागेवर टॅप करा.';

  @override
  String commonLevelNumber(Object number) {
    return 'पातळी $number';
  }

  @override
  String get commonLevelPrevious => 'मागची पातळी';

  @override
  String get commonLevelNext => 'पुढची पातळी';

  @override
  String get commonRestartDeal => 'हा डाव पुन्हा सुरू करा';

  @override
  String get commonPar => 'पार';

  @override
  String commonParIs(Object par) {
    return 'पार $par आहे.';
  }

  @override
  String commonPerfectPar(Object par) {
    return 'अचूक उकल — पार $par आहे.';
  }

  @override
  String get commonColorTeal => 'मोरपंखी';

  @override
  String get commonColorIndigo => 'इंडिगो';

  @override
  String get commonColorBrown => 'तपकिरी';

  @override
  String get commonColorSilver => 'चंदेरी';

  @override
  String get g71Objective => 'प्रत्येक नळीत एकच रंग येईपर्यंत ओता.';

  @override
  String get g71Rule1 =>
      'नळीवर टॅप करा, मग ओतायच्या नळीवर. वरचा रंग जितका मावेल तितका ओतला जातो.';

  @override
  String get g71Rule2 => 'त्याच रंगावर किंवा रिकाम्या नळीत ओतता येते.';

  @override
  String get g71Rule3 => 'पूर्ववत चाल मागे घेते. प्रत्येक डाव सोडवता येतो.';

  @override
  String get g71Tip1 => 'जमेल तितका वेळ एक जादा नळी रिकामी ठेवा.';

  @override
  String get g71Tip2 =>
      'अडकलात तर ही स्थिती अजून सोडवता येते का ते संकेत सांगतो.';

  @override
  String get g71BallNoFit => 'तो चेंडू तिथे जाऊ शकत नाही.';

  @override
  String get g71PourNoFit => 'तिथे ओतता येत नाही.';

  @override
  String get g71DeadEnd => 'ही स्थिती सोडवता येत नाही — काही चाली पूर्ववत करा.';

  @override
  String get g71AllSorted => 'प्रत्येक नळी लावून झाली.';

  @override
  String get g71NoMoves => 'चाली संपल्या — पूर्ववत करा किंवा पुन्हा सुरू करा.';

  @override
  String get g71TapBallTarget => 'आता वरचा चेंडू जाईल तिथे टॅप करा.';

  @override
  String get g71TapPourTarget => 'आता ओतायच्या जागी टॅप करा.';

  @override
  String get g71TapTube =>
      'नळीवर, मग तिचा वरचा रंग ज्यात न्यायचा तिच्यावर टॅप करा.';

  @override
  String g71SortedIn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count चालींत लावून झाले',
      one: '$count चालीत लावून झाले',
    );
    return '$_temp0';
  }

  @override
  String g71Tube(Object number, Object count) {
    return '$count पैकी नळी $number';
  }

  @override
  String g71BottomToTop(Object colours) {
    return 'खालून वर: $colours';
  }

  @override
  String get g71Complete => 'पूर्ण';

  @override
  String get g72Objective =>
      'पातळीमागून पातळी, प्रत्येक नळीत एकच रंग येईपर्यंत ओता.';

  @override
  String get g72Rule3 =>
      'प्रत्येक पातळी ठरलेले कोडे आहे — सुरुवातीला सहा रंग, शेवटी बारा. प्रत्येक सोडवता येते.';

  @override
  String get g72Tip1 =>
      'लवकरच एखादी नळी एका रंगाने भरा: त्यामुळे बाकीच्यांसाठी जागा मोकळी होते.';

  @override
  String get g72Tip2 =>
      'स्थिती अजून सोडवता येते का ते तपासण्यासाठी संकेत वापरा.';

  @override
  String get g73Objective => 'प्रत्येक नळीत एकच रंग येईपर्यंत चेंडू हलवा.';

  @override
  String get g73Rule1 =>
      'नळीवर टॅप करा, मग तिचा वरचा चेंडू जाईल तिथे टॅप करा. एका वेळी एकच चेंडू हलतो.';

  @override
  String get g73Rule2 =>
      'चेंडू त्याच रंगाच्या चेंडूवर किंवा रिकाम्या नळीत जाऊ शकतो.';

  @override
  String get g73Tip1 =>
      'एकेक चेंडू हलवायला ओतण्यापेक्षा जास्त चाली लागतात — जादा नळी भरण्यापूर्वी क्रम ठरवा.';

  @override
  String get g74Objective => 'एकच खुंटी उरेपर्यंत उड्या मारा — मधल्या भोकात.';

  @override
  String get g74Rule1 =>
      'खुंटीवर, मग वर, खाली, डावीकडे किंवा उजवीकडे दोन पावलांवरील रिकाम्या भोकावर टॅप करा. ओलांडलेली खुंटी काढली जाते.';

  @override
  String get g74Rule2 =>
      'उडी शक्य नसली की खेळ संपतो. मध्यात एक खुंटी म्हणजे परिपूर्ण शेवट; कमी खुंट्या तितके चांगले.';

  @override
  String get g74Rule3 => 'पूर्ववत उडी मागे घेते.';

  @override
  String get g74Tip1 => 'मधल्या भागाआधी क्रॉसचे हात साफ करा.';

  @override
  String get g74Tip2 =>
      'हाताच्या कोपऱ्यात अडकलेल्या खुंट्यांपर्यंत पुन्हा कधीच पोहोचता येत नाही.';

  @override
  String get g74NoJump => 'त्या खुंटीला उडी नाही.';

  @override
  String get g74BadJump => 'खुंटी एका शेजाऱ्यावरून रिकाम्या भोकात उडी मारते.';

  @override
  String get g74DeadEnd =>
      'ही स्थिती पूर्ण करता येत नाही — काही उड्या पूर्ववत करा.';

  @override
  String get g74HintTimeout =>
      'येथून वेळेत संकेत सापडला नाही. पूर्ववत करून पुन्हा प्रयत्न करा.';

  @override
  String get g74Solved => 'अंतिम भोकात एकच खुंटी उरली.';

  @override
  String get g74NotOnFinish => 'एकच खुंटी उरली — पण अंतिम भोकात नाही.';

  @override
  String g74Stuck(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'उड्या संपल्या. $count खुंट्या उरल्या.',
      one: 'उड्या संपल्या. $count खुंटी उरली.',
    );
    return '$_temp0';
  }

  @override
  String get g74TapHole => 'उडी मारण्यासाठी ठळक भोकावर टॅप करा.';

  @override
  String get g74TapPeg => 'खुंटीवर, मग ती उडी मारेल त्या भोकावर टॅप करा.';

  @override
  String get g74Pegs => 'खुंट्या';

  @override
  String get g74Jumps => 'उड्या';

  @override
  String g74LeftCount(Object count) {
    return '$count बाकी';
  }

  @override
  String get g74SolvedBang => 'सोडवले!';

  @override
  String g74PegsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count खुंट्या बाकी',
      one: '$count खुंटी बाकी',
    );
    return '$_temp0';
  }

  @override
  String get g74LastPegFinish => 'शेवटची खुंटी अंतिम भोकात आहे.';

  @override
  String get g74UndoTryAnother => 'दुसरा मार्ग पाहण्यासाठी पूर्ववत करा.';

  @override
  String get g74NextPattern => 'पुढचा नमुना';

  @override
  String get g74PatternPrevious => 'मागचा नमुना';

  @override
  String get g74PatternNext => 'पुढचा नमुना';

  @override
  String get g74Peg => 'खुंटी';

  @override
  String get g74FinishHole => 'अंतिम भोक';

  @override
  String get g74CanLand => 'येथे उतरता येईल';

  @override
  String get g75Objective =>
      'प्रत्येक नमुना हिऱ्याच्या मध्यात एका खुंटीपर्यंत साफ करा.';

  @override
  String get g75Rule2 =>
      'प्रत्येक पातळी वेगळ्या नमुन्यातून सुरू होते. मधल्या वर्तुळांकित भोकात शेवटची खुंटी राहिली पाहिजे.';

  @override
  String get g75Rule3 => 'पूर्ववत उडी मागे घेते. प्रत्येक नमुना सोडवता येतो.';

  @override
  String get g75Tip1 =>
      'बाहेरून आत काम करा: मध्यापासून दूरच्या खुंट्यांना परत येण्यासाठी सर्वात जास्त मदत लागते.';

  @override
  String get g75Tip2 => 'स्थिती पूर्ण करता येणार नसेल तेही संकेत सांगतो.';

  @override
  String get g75Cross => 'क्रॉस';

  @override
  String get g75LowCross => 'खालचा क्रॉस';

  @override
  String get g75LongCross => 'लांब क्रॉस';

  @override
  String get g75Plus => 'अधिक';

  @override
  String get g75Tee => 'टी';

  @override
  String get g75Arrow => 'बाण';

  @override
  String get g75Fountain => 'कारंजे';

  @override
  String get g75Ring => 'कडे';

  @override
  String get g75Pyramid => 'पिरॅमिड';

  @override
  String get g75Hourglass => 'वाळूचे घड्याळ';

  @override
  String get g75Window => 'खिडकी';

  @override
  String get g75Diamond => 'हिरा';

  @override
  String get g75Square => 'चौरस';

  @override
  String get g76Objective =>
      'लाल गाडी उजवीकडील बाहेर पडण्याच्या वाटेने जाईल असे इतर गाड्या बाजूला सरकवा.';

  @override
  String get g76Rule1 => 'गाड्या स्वतःच्या पट्टीत फक्त पुढे-मागे सरकतात.';

  @override
  String get g76Rule2 =>
      'गाडी सरकवण्यासाठी ओढा, किंवा त्यावर टॅप करून तिच्या पट्टीतील घरावर टॅप करा.';

  @override
  String get g76Rule3 =>
      'कितीही लांब असो, एक सरकवणे म्हणजे एक चाल. पार म्हणजे पातळीला लागणाऱ्या कमीत कमी चाली.';

  @override
  String get g76Tip1 =>
      'उलट विचार करा: लाल गाडी अडवणारी गाडी हलण्यापूर्वी काय हलले पाहिजे?';

  @override
  String get g76Tip2 => 'संकेत नेहमी सर्वात लहान उकलीची पहिली चाल देतो.';

  @override
  String get g76CarBlocked =>
      'त्या गाडीसमोर अडथळा आहे. मागे घ्या किंवा वाट साफ करा.';

  @override
  String get g76BlockNoSlide => 'तो ठोकळा तिथे सरकू शकत नाही.';

  @override
  String get g76WayOut => 'बाहेर पडण्याची वाट मोकळी!';

  @override
  String get g76LotEmpty => 'वाहनतळ रिकामा झाला!';

  @override
  String get g76DragCar =>
      'गाडी तिच्या पट्टीत ओढा, किंवा त्यावर टॅप करून घरावर टॅप करा.';

  @override
  String get g76DragBlock =>
      'ठोकळा त्याच्या पट्टीत ओढा, किंवा त्यावर टॅप करून घरावर टॅप करा.';

  @override
  String get g76TapLane => 'तिथे सरकवण्यासाठी तिच्या पट्टीतील घरावर टॅप करा.';

  @override
  String g76TapCar(Object count) {
    return 'गाडी पुढे नेण्यासाठी टॅप करा किंवा ओढा. $count बाकी.';
  }

  @override
  String get g76FacingRight => 'तोंड उजवीकडे';

  @override
  String get g76FacingLeft => 'तोंड डावीकडे';

  @override
  String get g76FacingDown => 'तोंड खाली';

  @override
  String get g76FacingUp => 'तोंड वर';

  @override
  String get g76LyingAcross => 'आडवी';

  @override
  String get g76StandingUp => 'उभी';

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
    return 'ओळ $row1 स्तंभ $col1 पासून ओळ $row2 स्तंभ $col2 पर्यंत';
  }

  @override
  String get g77Objective =>
      'लाल ठोकळा उजवीकडील मोकळ्या जागेतून बाहेर जाईल असे लाकडी ठोकळे सरकवा.';

  @override
  String get g77Rule1 => 'लांब ठोकळे डावी-उजवीकडे; उभे ठोकळे वर-खाली सरकतात.';

  @override
  String get g77Rule2 =>
      'ठोकळा सरकवण्यासाठी ओढा, किंवा त्यावर टॅप करून त्याच्या पट्टीतील घरावर टॅप करा.';

  @override
  String get g77Rule3 =>
      'कितीही लांब असो, एक सरकवणे म्हणजे एक चाल. पार म्हणजे पातळीला लागणाऱ्या कमीत कमी चाली.';

  @override
  String get g77Tip1 =>
      'लाल ठोकळ्याच्या वाटेतील ठोकळा शोधा, मग तो कशाने अडला आहे ते विचारा.';

  @override
  String get g77Tip2 => 'तीस पातळ्या, दोन चालींपासून पंचवीसपर्यंत.';

  @override
  String get g78Objective => 'प्रत्येक गाडी पार्किंगमधून बाहेर काढा.';

  @override
  String get g78Rule1 =>
      'कडेपर्यंत अडथळा नसेल तर गाडी पुढे — दिवे ज्या दिशेला तिकडे — बाहेर जाते.';

  @override
  String get g78Rule2 =>
      'गाडीवर टॅप केल्यास ती शक्य तितकी पुढे जाते, वाट मोकळी असल्यास बाहेर. मागे घेण्यासाठी किंवा पट्टीत हलवण्यासाठी ओढा.';

  @override
  String get g78Rule3 =>
      'एकदा चालवणे किंवा सरकवणे म्हणजे एक चाल. पार म्हणजे पातळीला लागणाऱ्या कमीत कमी चाली.';

  @override
  String get g78Tip1 =>
      'समोर अडलेल्या गाडीला छेदणाऱ्या गाडीसाठी मागे जावे लागू शकते.';

  @override
  String get g78Tip2 =>
      'रिकाम्या पट्टीकडे तोंड असलेल्या गाड्या नेहमी आधी जाऊ शकतात.';

  @override
  String get g79Objective =>
      'लागून असलेल्या कडांची प्रत्येक जोडी जुळेल आणि सपाट कडा बाहेर राहतील असे तुकडे ठेवा व फिरवा.';

  @override
  String get g79Rule1 =>
      'घड्याळाच्या दिशेने पाव वळण फिरवण्यासाठी तुकड्यावर टॅप करा.';

  @override
  String get g79Rule2 =>
      'अदलाबदलीसाठी एक तुकडा दुसऱ्यावर ओढा — किंवा एक दाबून धरा, मग जिथे हवा तिथे टॅप करा.';

  @override
  String get g79Rule3 => 'कडांचा रंग आणि चिन्ह सारखे असले की त्या जुळतात.';

  @override
  String get g79Tip1 => 'दोन सपाट कडांचे तुकडे कोपरे; एक सपाट कड म्हणजे बाजू.';

  @override
  String get g79Tip2 => 'आधी चौकट पूर्ण करा, मग आत जा.';

  @override
  String get g79RedCircle => 'लाल वर्तुळ';

  @override
  String get g79BlueTriangle => 'निळा त्रिकोण';

  @override
  String get g79YellowSquare => 'पिवळा चौरस';

  @override
  String get g79GreenDiamond => 'हिरवा हिरा';

  @override
  String get g79Flat => 'सपाट';

  @override
  String get g79AllMatch => 'सर्व कडा जुळतात.';

  @override
  String get g79TapWhere => 'हा तुकडा जिथे जाईल तिथे टॅप करा.';

  @override
  String g79EdgesWrong(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count कडा जुळत नाहीत.',
      one: '$count कड जुळत नाही.',
    );
    return '$_temp0';
  }

  @override
  String g79RoughBorder(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'सीमेवर $count आकाराच्या कडा आहेत.',
      one: 'सीमेवर $count आकाराची कड आहे.',
    );
    return '$_temp0';
  }

  @override
  String get g79TapTurn => 'फिरवण्यासाठी टॅप, अदलाबदलीसाठी ओढा.';

  @override
  String get g79HideMismatches => 'न जुळणारे लपवा';

  @override
  String get g79ShowMismatches => 'न जुळणारे दाखवा';

  @override
  String get g79PlacePiece => 'एक तुकडा ठेवा';

  @override
  String g79PieceEdges(Object north, Object east, Object south, Object west) {
    return 'तुकड्याच्या कडा: उत्तर $north, पूर्व $east, दक्षिण $south, पश्चिम $west';
  }

  @override
  String get g79PickedUp => 'उचलला';

  @override
  String get g80Objective => 'लेझर प्रत्येक लक्ष्यातून जाईल असे आरसे ठेवा.';

  @override
  String get g80Rule1 =>
      'आरसा ठेवण्यासाठी रिकाम्या घरावर टॅप करा; फिरवण्यासाठी पुन्हा, काढण्यासाठी तिसऱ्यांदा.';

  @override
  String get g80Rule2 =>
      'प्रत्येक पातळीला नेमके गरजेइतकेच आरसे मिळतात — जास्त नाही.';

  @override
  String get g80Rule3 =>
      'भिंती किरण अडवतात. राखाडी आरसे स्थिर असतात. लक्ष्यांतून किरण पार जातो.';

  @override
  String get g80Tip1 => 'शेवटच्या लक्ष्यापासून किरणाचा उलट मागोवा घ्या.';

  @override
  String get g80Tip2 => 'स्थिर आरसा तुमचा एक आरसा वाचवू शकतो.';

  @override
  String get g80NoMirrors => 'आरसे संपले — ठेवलेला एखादा हलवा.';

  @override
  String get g80AllLit => 'प्रत्येक लक्ष्य उजळले.';

  @override
  String g80TargetsLit(num all, Object lit) {
    String _temp0 = intl.Intl.pluralLogic(
      all,
      locale: localeName,
      other: '$all पैकी $lit लक्ष्ये उजळली.',
      one: '$all पैकी $lit लक्ष्य उजळले.',
    );
    return '$_temp0';
  }

  @override
  String get g80Mirrors => 'आरसे';

  @override
  String get g80Lit => 'उजळले';

  @override
  String get g80Target => 'लक्ष्य';

  @override
  String get g80TargetLit => 'उजळलेले';

  @override
  String get g80YourMirror => 'तुमचा आरसा';

  @override
  String get g80FixedMirror => 'स्थिर आरसा';

  @override
  String get commonRestartPuzzle => 'हे कोडे पुन्हा सुरू करा';

  @override
  String commonRowNumber(Object number) {
    return 'ओळ $number';
  }

  @override
  String get commonColorAmber => 'अंबर';

  @override
  String get g81Objective => 'कमीत कमी लेझर वापरून पेटीत लपलेले आरसे शोधा.';

  @override
  String get g81Rule1 =>
      'लेझर सोडण्यासाठी कडेवरील दारावर टॅप करा. तो आत गेला आणि बाहेर आला त्या जागा एकाच क्रमांकाने खुणावतात.';

  @override
  String get g81Rule2 =>
      'आरसा खुणावण्यासाठी घरावर टॅप करा: / मग \\ मग काही नाही.';

  @override
  String get g81Rule3 =>
      'आरसे सापडले असे वाटले की तपासा दाबा. प्रत्येक लेझर खऱ्या पेटीतून येतो तसाच तुमच्या पेटीतून आला तर तुम्ही बरोबर. चुकीच्या तपासणीचे 5 गुण.';

  @override
  String get g81Tip1 =>
      'आत गेला त्याच्या समोरच्या बाजूने बाहेर आलेल्या लेझरला आरसा लागला नाही.';

  @override
  String get g81Tip2 =>
      'गुण म्हणजे सोडलेले लेझर अधिक चुकीच्या तपासण्या — कमी तितके चांगले.';

  @override
  String get g81Top => 'वर';

  @override
  String get g81Right => 'उजवे';

  @override
  String get g81Bottom => 'खाली';

  @override
  String get g81Left => 'डावे';

  @override
  String get g81AlreadyFired =>
      'आधीच सोडला आहे — त्या लेझरने सांगायचे ते सांगितले.';

  @override
  String g81NotYet(num count, Object cost) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'अजून नाही: $count लेझर वेगळे बाहेर येतील. दंड $cost.',
      one: 'अजून नाही: $count लेझर वेगळा बाहेर येईल. दंड $cost.',
    );
    return '$_temp0';
  }

  @override
  String get g81FoundThem => 'तुम्ही ते शोधले.';

  @override
  String get g81TapPort => 'लेझर सोडण्यासाठी कडेवरील दारावर टॅप करा.';

  @override
  String g81MirrorsMarked(Object marked, Object total) {
    return '$total पैकी $marked आरसे खुणावले.';
  }

  @override
  String get g81RestartBox => 'ही पेटी पुन्हा सुरू करा';

  @override
  String get g81Lasers => 'लेझर';

  @override
  String g81FoundScore(Object score) {
    return '$score गुणांसह सापडले';
  }

  @override
  String g81LasersCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count लेझर',
      one: '$count लेझर',
    );
    return '$_temp0';
  }

  @override
  String g81WrongChecks(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count चुकीच्या तपासण्या',
      one: '$count चुकीची तपासणी',
    );
    return '$_temp0';
  }

  @override
  String get g81NewBox => 'नवीन पेटी';

  @override
  String get commonCheck => 'तपासा';

  @override
  String get g81ShowMirror => 'एक आरसा दाखवा';

  @override
  String g81Port(Object side, Object number) {
    return 'दार $side $number';
  }

  @override
  String get g81Fire => 'सोडा';

  @override
  String g81Shot(Object label) {
    return 'मारा $label';
  }

  @override
  String get g81Mirror => 'आरसा';

  @override
  String get g81Marked => 'खुणावलेले';

  @override
  String get g82Objective =>
      'प्रत्येक ओळ व स्तंभातील उरलेल्या संख्यांची बेरीज शेजारच्या इशाऱ्याइतकी होईल अशा संख्या खोडा — आणि कोणताही अंक पुन्हा नको.';

  @override
  String get g82Rule1 =>
      'खोडण्यासाठी संख्येवर टॅप करा; परत आणण्यासाठी पुन्हा टॅप करा.';

  @override
  String get g82Rule2 => 'नक्की ठेवायची संख्या वर्तुळात घेण्यासाठी दाबून धरा.';

  @override
  String get g82Rule3 =>
      'उजवीकडील इशारा ओळीचे लक्ष्य; खालचा स्तंभाचे. प्रत्येक कोड्याला नेमके एक उत्तर.';

  @override
  String get g82Tip1 => 'ओळीत दोन सारखे अंक असतील तर किमान एक गेलाच पाहिजे.';

  @override
  String get g82Tip2 =>
      'ज्या ओळीची बेरीज आधीच इशाऱ्याइतकी आहे ती सर्व संख्या ठेवते.';

  @override
  String get g82AllMet => 'सर्व बेरजा जुळल्या, पुनरावृत्ती नाही.';

  @override
  String g82Repeats(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'पूर्ण ओळीत किंवा स्तंभात $count संख्या पुन्हा आल्या.',
      one: 'पूर्ण ओळीत किंवा स्तंभात $count संख्या पुन्हा आली.',
    );
    return '$_temp0';
  }

  @override
  String g82SumsMet(Object met, Object total) {
    return '$total पैकी $met बेरजा जुळल्या.';
  }

  @override
  String get g82HideRepeats => 'पुनरावृत्ती लपवा';

  @override
  String get g82ShowRepeats => 'पुनरावृत्ती दाखवा';

  @override
  String g82Clue(Object what, Object target, Object sum) {
    return '$what, लक्ष्य $target, सध्या $sum';
  }

  @override
  String get g82CrossedOut => 'खोडलेली';

  @override
  String get g82Circled => 'वर्तुळात';

  @override
  String get g82RepeatsLine => 'पूर्ण रेषेत पुन्हा येते';

  @override
  String get g83Objective =>
      'प्रत्येक ओळ, स्तंभ आणि रेषांकित भागात प्रत्येक अंक एकदाच येईल अशी जाळी भरा.';

  @override
  String get g83Rule1 =>
      'भाग अनियमित आहेत: प्रत्येक ठळक रेषेने वेढलेला, आणि जाळीच्या रुंदीइतकी घरे असलेला.';

  @override
  String get g83Rule2 =>
      'घरावर, मग अंकावर टॅप करा. नियम मोडणारे अंक लाल होतात.';

  @override
  String get g83Rule3 => 'प्रत्येक कोड्याला नेमके एक उत्तर.';

  @override
  String get g83Tip1 =>
      'ओळीत किंवा स्तंभात फुगलेले भाग ओळीच्या बाहेरच्या भागात अंक निश्चित करू शकतात.';

  @override
  String get g83ClearDigits => 'माझे अंक पुसा';

  @override
  String get g83Empty => 'रिकामे';

  @override
  String get g83Dealing => 'कोडे तयार होत आहे…';

  @override
  String g83InCage(Object count, Object sum) {
    return '$count घरांच्या पिंजऱ्यात, बेरीज $sum';
  }

  @override
  String g83ArrowCircle(Object count) {
    return '$count घरांच्या बाणाचे वर्तुळ';
  }

  @override
  String get g83OnArrow => 'बाणावर';

  @override
  String get g84Objective =>
      'प्रत्येक ओळ, स्तंभ आणि चौकोनात प्रत्येक अंक एकदा येईल — आणि प्रत्येक बाणावरील अंकांची बेरीज त्याच्या वर्तुळातील अंकाइतकी होईल अशी जाळी भरा.';

  @override
  String get g84Rule1 =>
      'बाण वर्तुळातून सुरू होतो. त्याच्या दांडीवरील घरांची बेरीज वर्तुळातील अंकाइतकी; एकाच ओळीत, स्तंभात किंवा चौकोनात नसतील तर अंक पुन्हा येऊ शकतात.';

  @override
  String get g84Tip1 =>
      'वर्तुळ नेहमी त्याच्या बाणावरील कोणत्याही एका अंकापेक्षा मोठे असते.';

  @override
  String get g84Tip2 =>
      '1–9 जाळीवरील दोन घरांच्या बाणाचे वर्तुळ कधीच 1 किंवा 2 नसते.';

  @override
  String get g85Objective =>
      'प्रत्येक ओळ, स्तंभ आणि चौकोनात प्रत्येक अंक एकदा येईल — आणि प्रत्येक तुटक पिंजऱ्यातील अंकांची बेरीज कोपऱ्यातील लहान संख्येइतकी होईल अशी जाळी भरा.';

  @override
  String get g85Rule1 => 'पिंजऱ्यात अंक पुन्हा येत नाही.';

  @override
  String get g85Rule3 =>
      'प्रत्येक कोड्याला नेमके एक उत्तर, अनेकदा एकही अंक न देता.';

  @override
  String get g85Tip1 =>
      'प्रत्येक ओळ, स्तंभ व चौकोनाची बेरीज सारखी: 6×6 वर 21, 9×9 वर 45.';

  @override
  String get g85Tip2 =>
      '3 बेरजेच्या दोन घरांच्या पिंजऱ्यात फक्त 1 आणि 2 येतात.';

  @override
  String get g86Objective =>
      'N×N पटावर N वजीर असे ठेवा की कोणतेही दोन एका ओळीत, स्तंभात किंवा कर्णात नसतील — मग इतर सर्व मार्ग शोधा.';

  @override
  String get g86Rule1 =>
      'वजीर ठेवण्यासाठी घरावर टॅप करा; काढण्यासाठी पुन्हा टॅप करा.';

  @override
  String get g86Rule2 =>
      'एकमेकांवर हल्ला करणारे वजीर लाल होतात. छायांकित घरे हल्ल्यात आहेत.';

  @override
  String get g86Rule3 =>
      'प्रत्येक आकाराला ठरलेली उत्तरे आहेत: 4×4 वर 2, 8×8 वर 92. सापडलेले प्रत्येक उत्तर जपले जाते.';

  @override
  String get g86Tip1 =>
      'प्रत्येक ओळीत आणि स्तंभात एक वजीर — वरच्या ओळीपासून खाली काम करा.';

  @override
  String get g86Tip2 => 'कोपऱ्यातील वजीर संपूर्ण कर्ण अडवतो.';

  @override
  String get g86HintSolved => 'संकेताने सोडवले — तुमच्या संग्रहात जोडले नाही.';

  @override
  String get g86FoundBefore =>
      'हे उत्तर आधीच सापडले आहे. पट साफ करून दुसरे शोधा.';

  @override
  String get g86NoAnswer => 'हे वजीर ठेवून एकही उत्तर नाही — एक काढा.';

  @override
  String get g86NoAttack => 'कोणताही वजीर हल्ला करत नाही.';

  @override
  String g86UnderAttack(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count वजीर हल्ल्यात आहेत.',
      one: '$count वजीर हल्ल्यात आहे.',
    );
    return '$_temp0';
  }

  @override
  String g86LeftToPlace(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count वजीर ठेवायचे बाकी.',
      one: '$count वजीर ठेवायचा बाकी.',
    );
    return '$_temp0';
  }

  @override
  String get g86HideAttacked => 'हल्ल्यातील घरे लपवा';

  @override
  String get g86ShowAttacked => 'हल्ल्यातील घरे दाखवा';

  @override
  String get g86Queens => 'वजीर';

  @override
  String get g86NewAnswer => 'नवीन उत्तर!';

  @override
  String g86AllFound(Object total, Object size) {
    return '$size×$size साठी सर्व $total सापडली.';
  }

  @override
  String g86FoundOf(Object found, Object total, Object size) {
    return '$size×$size साठी $total पैकी $found सापडली.';
  }

  @override
  String get g86FindAnother => 'आणखी शोधा';

  @override
  String get g86Clear => 'साफ करा';

  @override
  String get g86Queen => 'वजीर';

  @override
  String get g86UnderAttackState => 'हल्ल्यात';

  @override
  String get g86Attacked => 'धोक्यात';

  @override
  String get g87Objective =>
      'घोडा पटावरील प्रत्येक घरावर नेमका एकदाच उतरेल असा हलवा.';

  @override
  String get g87Rule1 =>
      'सुरुवातीसाठी घोडा ठेवायच्या घरावर टॅप करा. 5×5 वर फक्त खुणावलेल्या घरांतून सफर सुरू होऊ शकते.';

  @override
  String get g87Rule2 =>
      'मग ठळक घरावर टॅप करा: घोडा एका दिशेने दोन आणि दुसऱ्या दिशेने एक घर जातो.';

  @override
  String get g87Rule3 =>
      'पूर्ववत चाल मागे घेते. संख्या दाखवते की घराला कधी भेट दिली.';

  @override
  String get g87Tip1 => 'कमी वाटा असलेली घरे आधी घ्या — कोपरे आणि कडा.';

  @override
  String get g87Tip2 =>
      'पुढे सर्वात कमी चाली असलेल्या घराकडे नेहमी गेल्यास जवळजवळ नेहमी सफर पूर्ण होते.';

  @override
  String get g87NoStart => 'तिथून सफर सुरू होत नाही — खुणावलेले घर निवडा.';

  @override
  String get g87BadMove =>
      'घोडा एका दिशेने दोन आणि दुसऱ्या दिशेने एक, अजून न भेटलेल्या घरात जातो.';

  @override
  String get g87TapMarked => 'सुरुवातीसाठी खुणावलेल्या घरावर टॅप करा.';

  @override
  String get g87NoTourQuick =>
      'येथून लवकर सफर सापडली नाही — पूर्ववत करून पाहा.';

  @override
  String get g87NoTourFinish =>
      'येथून सफर पूर्ण होऊ शकत नाही — काही चाली पूर्ववत करा.';

  @override
  String get g87AllVisited => 'प्रत्येक घराला भेट दिली!';

  @override
  String get g87TapPlace => 'घोडा ठेवण्यासाठी घरावर टॅप करा.';

  @override
  String g87StuckAfter(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count घरांनंतर चाली संपल्या — दुसरा मार्ग पाहण्यासाठी पूर्ववत करा.',
      one: '$count घरानंतर चाली संपल्या — दुसरा मार्ग पाहण्यासाठी पूर्ववत करा.',
    );
    return '$_temp0';
  }

  @override
  String g87SquaresLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count घरे बाकी.',
      one: '$count घर बाकी.',
    );
    return '$_temp0';
  }

  @override
  String get g87Visited => 'भेट दिली';

  @override
  String get g87FullTour => 'पूर्ण सफर!';

  @override
  String g87StuckBanner(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count घरांनंतर अडकलात',
      one: '$count घरानंतर अडकलात',
    );
    return '$_temp0';
  }

  @override
  String g87AllSquares(Object count) {
    return 'सर्व $count घरे, प्रत्येकी एकदा.';
  }

  @override
  String get g87UndoAnother => 'दुसरा मार्ग शोधण्यासाठी पूर्ववत करा.';

  @override
  String g87Knight(Object move) {
    return 'घोडा, चाल $move';
  }

  @override
  String g87VisitedOn(Object move) {
    return 'चाल $move ला भेट दिली';
  }

  @override
  String get g87NotVisited => 'भेट नाही';

  @override
  String get g87CanJump => 'घोडा येथे उडी मारू शकतो';

  @override
  String get g87CanStart => 'येथून सफर सुरू होऊ शकते';

  @override
  String get g88Objective =>
      'सीमा सामाईक असलेल्या कोणत्याही दोन देशांचा रंग सारखा नसेल असा प्रत्येक देश रंगवा.';

  @override
  String get g88Rule1 =>
      'खालून रंग निवडा, मग देशावर टॅप करा. पुसण्यासाठी त्याच रंगाने पुन्हा टॅप करा किंवा खोडरबर वापरा.';

  @override
  String get g88Rule2 =>
      'फक्त कोपऱ्यात भेटणाऱ्या देशांची सीमा सामाईक मानत नाहीत.';

  @override
  String get g88Rule3 =>
      'ठिपका असलेले देश रंगून आलेले आहेत आणि बदलत नाहीत. त्यांमुळे नेमके एक उत्तर राहते.';

  @override
  String get g88Rule4 => 'एकाच रंगाच्या दोन देशांमधील सीमा लाल होते.';

  @override
  String get g88Tip1 =>
      'ज्याच्या शेजाऱ्यांत आधीच तीन रंग आहेत तो देश शोधा: त्याला चौथा रंग हवा.';

  @override
  String get g88Tip2 =>
      'प्रत्येक रंगाची स्वतःची खूण आहे, त्यामुळे रंग न दिसताही ओळखता येतात.';

  @override
  String g88ColouredIn(Object time) {
    return '$time मध्ये रंगवले';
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
  String get g88NewMap => 'नवीन नकाशा';

  @override
  String get g88AllColoured => 'प्रत्येक देश रंगवला!';

  @override
  String g88Clashes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count देशांचा रंग शेजाऱ्यांशी जुळतो.',
      one: '$count देशाचा रंग शेजाऱ्याशी जुळतो.',
    );
    return '$_temp0';
  }

  @override
  String get g88PickColour => 'रंग निवडा, मग देशावर टॅप करा.';

  @override
  String g88Paint(Object colour) {
    return '$colour रंग लावा';
  }

  @override
  String get g88Eraser => 'खोडरबर';

  @override
  String g88Country(Object number) {
    return 'देश $number';
  }

  @override
  String get g88Uncoloured => 'न रंगवलेला';

  @override
  String g88Borders(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count देशांशी सीमा',
      one: '$count देशाशी सीमा',
    );
    return '$_temp0';
  }

  @override
  String get g88Clash => 'शेजाऱ्यासारखाच रंग';

  @override
  String get g89Objective => 'पेन न उचलता प्रत्येक रेषेवरून नेमके एकदा काढा.';

  @override
  String get g89Rule1 =>
      'पेन ठेवण्यासाठी ठिपक्याला स्पर्श करा, मग रेषांवरून ओढा — किंवा वर्तुळांकित ठिपके एकेक करून टॅप करा.';

  @override
  String get g89Rule2 =>
      'रेषा एकदाच काढता येते. पूर्ववत शेवटची रेषा मागे घेते.';

  @override
  String get g89Rule3 =>
      'उरलेल्या सर्व रेषा काढणे अशक्य झाल्यास तुम्हाला लगेच सांगितले जाते.';

  @override
  String get g89Tip1 =>
      'प्रत्येक ठिपक्यावरील रेषा मोजा. दोन ठिपक्यांवर विषम संख्या असेल तर एकावरून सुरू करा — चित्र दुसऱ्यावर संपते.';

  @override
  String get g89Tip2 =>
      'न काढलेल्या रेषांकडे परतण्याचा एकमेव मार्ग असलेली रेषा ओलांडू नका.';

  @override
  String get g89AllDrawn => 'प्रत्येक रेषा काढली!';

  @override
  String get g89TouchDot => 'पेन ठेवण्यासाठी ठिपक्याला स्पर्श करा.';

  @override
  String get g89Stuck => 'या ठिपक्यावरून रेषा उरली नाही — पूर्ववत करा.';

  @override
  String get g89CannotFinish =>
      'उरलेल्या सर्व रेषा काढता येणार नाहीत — पूर्ववत करा.';

  @override
  String g89LinesLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count रेषा बाकी.',
      one: '$count रेषा बाकी.',
    );
    return '$_temp0';
  }

  @override
  String get g89RestartDrawing => 'हे चित्र पुन्हा सुरू करा';

  @override
  String get g89Lines => 'रेषा';

  @override
  String g89DrawnIn(Object time) {
    return '$time मध्ये काढले';
  }

  @override
  String get g89NewDrawing => 'नवीन चित्र';

  @override
  String g89LinesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count रेषा',
      one: '$count रेषा',
    );
    return '$_temp0';
  }

  @override
  String commonDot(Object number) {
    return 'ठिपका $number';
  }

  @override
  String g89LinesLeftOf(num total, Object left) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total पैकी $left रेषा बाकी',
      one: '$total पैकी $left रेषा बाकी',
    );
    return '$_temp0';
  }

  @override
  String get g89PenHere => 'पेन येथे';

  @override
  String get g89CanDraw => 'येथे रेषा काढता येईल';

  @override
  String get g90Objective =>
      'गड्डी संपेपर्यंत शक्य तितक्या वेगाने त्रिकुटे शोधा.';

  @override
  String get g90Rule1 =>
      'प्रत्येक पत्त्याचे चार गुण: खुणांची संख्या, रंग, आकार आणि भरण.';

  @override
  String get g90Rule2 =>
      'प्रत्येक गुण तिन्ही पत्त्यांवर सारखा किंवा तिन्हींवर वेगळा असेल तर ते त्रिकूट.';

  @override
  String get g90Rule3 =>
      'तीन पत्त्यांवर टॅप करा. त्रिकूट काढून नवे पत्ते येतात; नसेल तर कोणता गुण मोडतो ते सांगितले जाते.';

  @override
  String get g90Rule4 => 'टेबलावर त्रिकूट नसेल तर आणखी तीन पत्ते वाटले जातात.';

  @override
  String get g90Tip1 =>
      'कोणत्याही दोन पत्त्यांना पूर्ण करणारा नेमका एक पत्ता असतो. दोन निवडा, तिसरा ठरवा आणि तो शोधा.';

  @override
  String get g90Tip2 =>
      'संकेत त्रिकुटातील दोन पत्ते निवडतो, पण मग वेळ नोंदवली जात नाही.';

  @override
  String g90Circles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count वर्तुळे',
      one: '$count वर्तुळ',
    );
    return '$_temp0';
  }

  @override
  String g90Triangles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count त्रिकोण',
      one: '$count त्रिकोण',
    );
    return '$_temp0';
  }

  @override
  String g90Squares(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count चौरस',
      one: '$count चौरस',
    );
    return '$_temp0';
  }

  @override
  String get g90Blue => 'निळा';

  @override
  String get g90Amber => 'अंबर';

  @override
  String get g90Pink => 'गुलाबी';

  @override
  String get g90Solid => 'भरीव';

  @override
  String get g90Striped => 'पट्टेरी';

  @override
  String get g90Outlined => 'पोकळ';

  @override
  String get g90FeatCount => 'संख्या';

  @override
  String get g90FeatColour => 'रंग';

  @override
  String get g90FeatShape => 'आकार';

  @override
  String get g90FeatFill => 'भरण';

  @override
  String g90NotTriple(Object features) {
    return 'त्रिकूट नाही — सर्व सारखे नाही आणि सर्व वेगळेही नाही: $features.';
  }

  @override
  String get g90Triple => 'त्रिकूट!';

  @override
  String get g90CardsAdded => 'टेबलावर त्रिकूट नाही — 3 पत्ते जोडले.';

  @override
  String get g90HintPicked => 'त्रिकुटातील दोन पत्ते निवडले — तिसरा शोधा.';

  @override
  String g90DeckCleared(Object time) {
    return '$time मध्ये गड्डी संपवली';
  }

  @override
  String g90TriplesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count त्रिकुटे',
      one: '$count त्रिकूट',
    );
    return '$_temp0';
  }

  @override
  String g90MissesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count चुका',
      one: '$count चूक',
    );
    return '$_temp0';
  }

  @override
  String g90DeckLine(Object deck, Object misses) {
    return 'गड्डी: $deck  ·  चुका: $misses';
  }

  @override
  String get g90TapThree => 'त्रिकूट होईल अशा तीन पत्त्यांवर टॅप करा.';

  @override
  String g90Card(Object number) {
    return 'पत्ता $number';
  }

  @override
  String get commonPicked => 'निवडले';

  @override
  String get g93Objective => 'पाच संख्यांमागील नियम शोधा आणि सहावी सांगा.';

  @override
  String get g93Rule1 =>
      'कीपॅडवर उत्तर टाइप करा आणि तपासा दाबा. दोन प्रयत्न आहेत.';

  @override
  String get g93Rule2 =>
      'खेळाला माहीत असलेल्या 50 प्रकारच्या क्रमांत प्रत्येक प्रश्नाला नेमके एक उत्तर आहे; नियम नंतर दाखवला जातो.';

  @override
  String get g93Rule3 =>
      'सलग बरोबर उत्तरांनी मालिका बनते. चूक, हार मानणे किंवा वगळणे ती तोडते; संकेतानंतरचे बरोबर उत्तर ती टिकवते पण वाढवत नाही.';

  @override
  String get g93Tip1 =>
      'संख्यांमधील अंतर पाहा. अंतर बदलत असेल तर अंतरांमधील अंतर पाहा.';

  @override
  String get g93Tip2 =>
      'संख्या फार वेगाने वाढत असतील तर प्रत्येकीला आधीच्या संख्येने भागून पाहा.';

  @override
  String get g93Tip3 => 'संकेत तुमच्यासाठी अंतरे दाखवतो.';

  @override
  String g93NotValue(Object value) {
    return '$value नाही — आणखी एक प्रयत्न.';
  }

  @override
  String get g93Tries => 'प्रयत्न';

  @override
  String g93SeqLabel(Object terms) {
    return 'क्रम $terms, पुढे काय?';
  }

  @override
  String g93YourAnswer(Object answer) {
    return 'तुमचे उत्तर $answer';
  }

  @override
  String g93Gaps(Object gaps) {
    return 'अंतरे: $gaps';
  }

  @override
  String get g93NextSequence => 'पुढचा क्रम';

  @override
  String get g93GiveUp => 'हार माना';

  @override
  String get g93RightHint => 'बरोबर — संकेतासह.';

  @override
  String g93AnswerIs(Object answer) {
    return 'उत्तर $answer आहे.';
  }

  @override
  String g93SeqAdd(Object a) {
    return 'दरवेळी $a मिळवा.';
  }

  @override
  String g93SeqTakeAway(Object a) {
    return 'दरवेळी $a वजा करा.';
  }

  @override
  String get g93SeqDoubleEach => 'दरवेळी दुप्पट करा.';

  @override
  String get g93SeqTriple => 'दरवेळी 3 ने गुणा.';

  @override
  String get g93SeqTimesTen => 'दरवेळी 10 ने गुणा.';

  @override
  String get g93SeqHalve => 'दरवेळी निम्मे करा.';

  @override
  String get g93SeqSquares => 'वर्ग संख्या: n × n.';

  @override
  String g93SeqTwoSteps(Object a, Object b) {
    return 'आलटून पालटून $a, मग $b मिळवा.';
  }

  @override
  String get g93SeqEachTwice => 'प्रत्येक संख्या दोनदा, चढत्या क्रमात.';

  @override
  String get g93SeqTriangles => 'त्रिकोणी संख्या: दरवेळी एक जास्त मिळवा.';

  @override
  String get g93SeqCubes => 'घन संख्या: n × n × n.';

  @override
  String get g93SeqAddTwoBefore => 'आधीच्या दोन संख्या मिळवा.';

  @override
  String get g93SeqTimesFour => 'दरवेळी 4 ने गुणा.';

  @override
  String get g93SeqTimesFive => 'दरवेळी 5 ने गुणा.';

  @override
  String g93SeqStepGrowsOne(Object a, Object b, Object c) {
    return '$a, मग $b, मग $c मिळवा: पायरी 1 ने वाढते.';
  }

  @override
  String g93SeqStepGrowsMore(Object a, Object b, Object c, Object k) {
    return '$a, मग $b, मग $c मिळवा: पायरी $k ने वाढते.';
  }

  @override
  String g93SeqSquaresPlus(Object a) {
    return 'वर्ग संख्या अधिक $a.';
  }

  @override
  String get g93SeqSquaresMinusOne => 'वर्ग संख्या वजा 1.';

  @override
  String g93SeqDoubleAdd(Object a) {
    return 'दुप्पट करा, मग $a मिळवा.';
  }

  @override
  String g93SeqDoubleTakeAway(Object a) {
    return 'दुप्पट करा, मग $a वजा करा.';
  }

  @override
  String g93SeqTripleTakeAway(Object a) {
    return '3 ने गुणा, मग $a वजा करा.';
  }

  @override
  String get g93SeqPrimes => 'मूळ संख्या.';

  @override
  String get g93SeqOblong => 'n × (n + 1): 1 × 2, 2 × 3, 3 × 4 आणि पुढे.';

  @override
  String g93SeqStepDoubles(Object a, Object b, Object c) {
    return '$a, मग $b, मग $c मिळवा: पायरी दुप्पट होते.';
  }

  @override
  String get g93SeqOddSquares => 'विषम संख्यांचे वर्ग.';

  @override
  String get g93SeqSquaresDown => 'वर्ग संख्या, उतरत्या क्रमात.';

  @override
  String g93SeqUpDown(Object a, Object b) {
    return 'आलटून पालटून $a मिळवा, मग $b वजा करा.';
  }

  @override
  String g93SeqTwoSequences(Object a, Object b) {
    return 'दोन क्रम आलटून येतात: एकात $a मिळते, दुसऱ्यात $b.';
  }

  @override
  String get g93SeqPowersMinusOne => '2, 4, 8, 16 आणि पुढे, यापेक्षा एक कमी.';

  @override
  String g93SeqDoubleAddTurn(Object a) {
    return 'आलटून पालटून दुप्पट करा, मग $a मिळवा.';
  }

  @override
  String get g93SeqTimesOneMore => '2 ने, मग 3 ने, मग 4 ने गुणा आणि पुढे.';

  @override
  String get g93SeqAddThreeBefore => 'आधीच्या तीन संख्या मिळवा.';

  @override
  String get g93SeqDoubleAddBefore =>
      'शेवटची संख्या दुप्पट करून त्याआधीची मिळवा.';

  @override
  String get g93SeqStepsSquares => '1, मग 4, मग 9, मग 16 मिळवा: वर्ग संख्या.';

  @override
  String get g93SeqStepsPrimes => '2, मग 3, मग 5, मग 7 मिळवा: मूळ संख्या.';

  @override
  String get g93SeqTetrahedral =>
      'त्रिकोणी संख्या 1, 3, 6, 10 … क्रमाने मिळवा.';

  @override
  String get g93SeqCubesPlusOne => 'घन संख्या अधिक 1.';

  @override
  String get g93SeqCentredSquares => '4, मग 8, मग 12 मिळवा: पायरी 4 ने वाढते.';

  @override
  String get g93SeqPowersPlusN => '2ⁿ + n: दोनचा घात अधिक त्याचे स्थान.';

  @override
  String get g93SeqCollatz =>
      'सम संख्या निम्मी करा; विषम असेल तर 3 ने गुणून 1 मिळवा.';

  @override
  String get g93SeqAddDigits => 'संख्येचे स्वतःचे अंक तिच्यात मिळवा.';

  @override
  String g93SeqOneMoreDigit(Object a) {
    return 'शेवटी आणखी एक $a लिहा.';
  }

  @override
  String get g93SeqNextDigit => 'शेवटी पुढचा अंक लिहा.';

  @override
  String get g93SeqTimesMinusTwo => 'दरवेळी −2 ने गुणा.';

  @override
  String g93SeqTakeAwayMore(Object a, Object b, Object c) {
    return '$a, मग $b, मग $c वजा करा: दरवेळी एक जास्त.';
  }

  @override
  String get g93SeqDivideThree => 'दरवेळी 3 ने भागा.';

  @override
  String get g93SeqTimesTwoThree => 'आलटून पालटून 2 ने, मग 3 ने गुणा.';

  @override
  String get g93SeqPrimeSquares => 'मूळ संख्यांचे वर्ग.';

  @override
  String get g93SeqSumBefore =>
      'प्रत्येक संख्या म्हणजे आधीच्या सर्वांची बेरीज.';

  @override
  String g93SeqAddDouble(Object a) {
    return 'आलटून पालटून $a मिळवा, मग दुप्पट करा.';
  }

  @override
  String get commonOpAdd => 'बेरीज';

  @override
  String get commonOpSubtract => 'वजाबाकी';

  @override
  String get commonOpMultiply => 'गुणाकार';

  @override
  String get commonOpDivide => 'भागाकार';

  @override
  String commonPlace(Object number) {
    return '$number ठेवा';
  }

  @override
  String get commonUsed => 'वापरले';

  @override
  String commonMadeFrom(Object expression) {
    return '$expression पासून बनवले';
  }

  @override
  String get commonRound => 'फेरी';

  @override
  String commonPoints(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count गुण',
      one: '$count गुण',
    );
    return '$_temp0';
  }

  @override
  String get commonNextRound => 'पुढची फेरी';

  @override
  String get commonRight => 'बरोबर!';

  @override
  String get commonMinus => 'वजा';

  @override
  String get commonLives => 'जीव';

  @override
  String get commonOutOfLives => 'जीव संपले';

  @override
  String commonRightCount(Object count) {
    return '$count बरोबर';
  }

  @override
  String get commonNewRun => 'नवीन फेरफटका';

  @override
  String get commonYourPick => 'तुमची निवड';

  @override
  String commonSecondsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सेकंद',
      one: '$count सेकंद',
    );
    return '$_temp0';
  }

  @override
  String get g91Objective =>
      'चारही संख्या, प्रत्येकी एकदा, + − × ÷ वापरून 24 बनवा.';

  @override
  String get g91Rule1 =>
      'संख्या, क्रिया, मग दुसरी संख्या टॅप करा: दोघांचा निकाल दुसऱ्या संख्येच्या जागी येतो.';

  @override
  String get g91Rule2 =>
      'एक संख्या उरेपर्यंत चालू ठेवा. ती 24 असेल तर तुम्ही जिंकलात.';

  @override
  String get g91Rule3 => 'भागाकार अचूक असतो — 8/3 सारखे अपूर्णांक ठेवले जातात.';

  @override
  String get g91Rule4 =>
      'पूर्ववत एक पायरी मागे घेते. प्रत्येक डाव सोडवता येतो.';

  @override
  String get g91Rule5 =>
      'सलग डाव सोडवून मालिका बनवा. संकेत, उत्तर किंवा वगळणे मालिका तोडते.';

  @override
  String get g91Tip1 =>
      'एकत्र 24 होणाऱ्या दोन संख्या शोधा — 3 आणि 8, 4 आणि 6, 2 आणि 12 — आणि बाकीच्यांमधून एक बनवा.';

  @override
  String get g91Tip2 =>
      'कठीण डावांत मध्ये अपूर्णांक लागतो किंवा उत्तरे फार कमी असतात.';

  @override
  String get g91DivZero => 'शून्याने भाग देता येत नाही.';

  @override
  String g91NotTwentyFour(Object value) {
    return 'याचे $value होते, 24 नाही — पूर्ववत करून पुन्हा प्रयत्न करा.';
  }

  @override
  String get g91NoLonger => 'यातून आता 24 बनू शकत नाही — पूर्ववत करा.';

  @override
  String g91NextStep(Object step) {
    return 'पुढची पायरी: $step';
  }

  @override
  String g91WithHelp(Object expression) {
    return '$expression — मदतीने';
  }

  @override
  String get g91NextDeal => 'पुढचा डाव';

  @override
  String get g91OneAnswer => 'एक उत्तर';

  @override
  String get g91TapNumber => 'संख्येवर टॅप करा.';

  @override
  String get g91NowOperation => 'आता क्रिया — किंवा दुसरी संख्या.';

  @override
  String get g91NowSecond => 'आता दुसरी संख्या.';

  @override
  String get g91Answer => 'उत्तर';

  @override
  String get g92Objective =>
      'सहा संख्यांवर + − × ÷ करून लक्ष्याच्या जितके जवळ जाता येईल तितके जा.';

  @override
  String get g92Rule2 =>
      'प्रत्येक पायरीचे उत्तर शून्यापेक्षा मोठी पूर्ण संख्या हवे. सर्व संख्या वापरणे गरजेचे नाही.';

  @override
  String get g92Rule3 =>
      'लक्ष्य गाठले की फेरी संपते. नाहीतर झाले दाबा: तुमची सर्वात जवळची संख्या गणली जाते.';

  @override
  String get g92Rule4 =>
      'अचूकला 10 गुण, 5 च्या आत 7, 10 च्या आत 5. खेळ पाच फेऱ्यांचा; प्रत्येक लक्ष्य अचूक बनू शकते.';

  @override
  String get g92Tip1 =>
      'आधी मोठ्या संख्यांनी लक्ष्याजवळ जा, मग फरक लहानांनी भरा.';

  @override
  String get g92Tip2 =>
      'लहान संख्येने गुणून दुसरी मिळवणे किंवा वजा करणे हा नेहमीचा मार्ग.';

  @override
  String get g92SubOrder =>
      'मोठ्यातून लहान वजा करा — निकाल शून्यापेक्षा मोठा राहतो.';

  @override
  String get g92NotExact => 'भाग पूर्ण जात नाही.';

  @override
  String g92Exact(Object expression, Object target) {
    return 'अचूक! $expression = $target. +10';
  }

  @override
  String g92ClosestPts(Object value, Object off, Object points) {
    return 'सर्वात जवळ: $value, $off अंतर. +$points';
  }

  @override
  String g92OneWay(Object answer, Object target) {
    return 'एक मार्ग: $answer = $target';
  }

  @override
  String g92RoundsDetail(Object scores, Object max) {
    return 'फेऱ्या: $scores ($max पैकी)';
  }

  @override
  String get g92Dealing => 'वाटप सुरू…';

  @override
  String g92TargetLabel(Object target) {
    return 'लक्ष्य $target';
  }

  @override
  String g92ClosestSoFar(Object value, Object off) {
    return 'आतापर्यंत सर्वात जवळ: $value ($off अंतर).';
  }

  @override
  String g92DonePoints(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'झाले — $count गुण',
      one: 'झाले — $count गुण',
    );
    return '$_temp0';
  }

  @override
  String get g94Objective => 'पाचपैकी गटात न बसणारी एक गोष्ट शोधा.';

  @override
  String get g94Rule1 =>
      'चार गोष्टींत काहीतरी समान असते — आकार, रंग, संख्येचा प्रकार, शब्दांचा गट. पाचवीवर टॅप करा.';

  @override
  String get g94Rule2 =>
      'प्रत्येक फेरीला नेमके एक उत्तर; निवडीनंतर कारण दाखवले जाते.';

  @override
  String get g94Rule3 =>
      'एक फेरफटका म्हणजे 3 जीवांसह 100 फेऱ्या. चुकीच्या निवडीला एक जीव जातो.';

  @override
  String get g94Rule4 =>
      'पुढे फेऱ्या कठीण होतात: आकार अधिक प्रकारे बदलतात, संख्यांचे नियम सूक्ष्म होतात आणि शब्द जवळच्या गटांतून येतात.';

  @override
  String get g94Tip1 => 'एकेक गुण तपासा: आकारांसाठी आकार, रंग, भरण आणि माप.';

  @override
  String get g94Tip2 => 'संख्यांसाठी सम-विषम, पटी, वर्ग आणि मूळ संख्या तपासा.';

  @override
  String g94AllRounds(Object count) {
    return 'सर्व $count फेऱ्या!';
  }

  @override
  String g94OutOfLivesAt(Object round) {
    return 'फेरी $round ला जीव संपले';
  }

  @override
  String g94RoundOf(Object round, Object total) {
    return '$total पैकी फेरी $round: गटात कोण बसत नाही?';
  }

  @override
  String get g94TapOdd => 'वेगळ्यावर टॅप करा.';

  @override
  String g94RightReason(Object reason) {
    return 'बरोबर! $reason';
  }

  @override
  String g94WrongReason(Object reason) {
    return 'ते नाही. $reason';
  }

  @override
  String g94Item(Object number) {
    return 'वस्तू $number';
  }

  @override
  String get g94TheOdd => 'वेगळा';

  @override
  String get g95Objective => 'ठिपक्यांवर काढलेला नमुना पाहा, मग पुन्हा काढा.';

  @override
  String get g95Rule1 => 'नमुना एकेक रेषा काढून मग लपवला जातो.';

  @override
  String get g95Rule2 =>
      'एका स्वाइपने काढा — किंवा ठिपके क्रमाने टॅप करा. फोन लॉकप्रमाणे न वापरलेल्या ठिपक्यावरून जाणारी रेषा तो जोडते.';

  @override
  String get g95Rule3 =>
      'तपासण्यासाठी बोट उचला. नमुने 4 ठिपक्यांपासून सुरू होतात आणि दर दोन बरोबर उत्तरांनी एकाने वाढतात, 9 पर्यंत.';

  @override
  String get g95Rule4 =>
      'तुमचे 3 जीव आहेत. चुकीच्या नमुन्याला एक जातो आणि बरोबर नमुना दाखवला जातो.';

  @override
  String get g95Tip1 => 'आकार मनात म्हणा: \"खाली, आडवे, कर्णावरून वर\".';

  @override
  String get g95Tip2 =>
      'सुरुवात कुठून होते ते पाहा — पहिल्या ठिपक्याभोवती वर्तुळ असते.';

  @override
  String get g95Watch => 'पाहा…';

  @override
  String g95DrawNow(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'आता काढा — $count ठिपके.',
      one: 'आता काढा — $count ठिपका.',
    );
    return '$_temp0';
  }

  @override
  String g95DotsOf(Object drawn, Object total) {
    return '$total पैकी $drawn ठिपके.';
  }

  @override
  String get g95NotQuite => 'थोडक्यात चुकले — बरोबर नमुना हिरव्या रंगात.';

  @override
  String get g95ClearDrawing => 'माझे रेखाटन पुसा';

  @override
  String g95PatternsRight(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count नमुने बरोबर',
      one: '$count नमुना बरोबर',
    );
    return '$_temp0';
  }

  @override
  String g95DotPattern(Object count) {
    return '$count-ठिपक्यांचा नमुना';
  }

  @override
  String get g95NextPattern => 'पुढचा नमुना';

  @override
  String g95Drawn(Object order) {
    return 'काढलेला क्रम $order';
  }

  @override
  String g95PatternOrder(Object order) {
    return 'नमुना क्रम $order';
  }

  @override
  String get g96Objective =>
      'पलटलेला नव्हे तर फिरवलेला आकार असलेला पर्याय शोधा.';

  @override
  String get g96Rule1 =>
      'एक पर्याय आकार पाव, अर्धा किंवा पाऊण वळण फिरवलेला आहे. इतर त्याची आरशातील प्रतिमा किंवा एक घर हलवलेला आकार आहेत.';

  @override
  String g96Rule2(Object seconds) {
    return 'प्रत्येक फेरीला $seconds सेकंद. बरोबर निवडीला 10 गुण आणि उरलेल्या प्रत्येक सेकंदाला एक.';
  }

  @override
  String g96Rule3(Object rounds) {
    return 'एक फेरफटका $rounds फेऱ्यांचा; पुढे आकार मोठे होतात.';
  }

  @override
  String get g96Tip1 => 'आकाराचे एक टोक निवडा आणि त्याचा फिरून मागोवा घ्या.';

  @override
  String get g96Tip2 =>
      'आरशातील प्रतिमा फिरवून कधीच जुळत नाही — फुगवटा कोणत्या बाजूला आहे ते पाहा.';

  @override
  String get g96QuarterCw => 'घड्याळाच्या दिशेने पाव वळण';

  @override
  String get g96HalfTurn => 'अर्धे वळण';

  @override
  String get g96QuarterCcw => 'घड्याळाच्या उलट पाव वळण';

  @override
  String g96TimeUp(Object option, Object turn) {
    return 'वेळ संपली! पर्याय $option म्हणजे $turn.';
  }

  @override
  String g96RightTurn(Object turn, Object points) {
    return 'बरोबर — $turn. +$points';
  }

  @override
  String g96NotThat(Object option, Object turn) {
    return 'तो नाही. पर्याय $option म्हणजे $turn.';
  }

  @override
  String g96RightOf(Object right, Object total) {
    return '$total पैकी $right बरोबर';
  }

  @override
  String g96Shape(Object shape) {
    return 'आकार: $shape';
  }

  @override
  String get g96Which => 'पलटलेला नव्हे, फिरवलेला कोणता?';

  @override
  String g96TimeLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'उरलेला वेळ, $count सेकंद',
      one: 'उरलेला वेळ, $count सेकंद',
    );
    return '$_temp0';
  }

  @override
  String g96Option(Object number) {
    return 'पर्याय $number';
  }

  @override
  String get g96TheTurned => 'फिरवलेला आकार';

  @override
  String get g97Objective =>
      'शब्द ज्या रंगात छापला आहे त्या रंगाच्या नावावर टॅप करा — शब्दावर नव्हे.';

  @override
  String get g97Rule1 => 'लाल शाईत \"निळा\" छापला असेल: लाल वर टॅप करा.';

  @override
  String get g97Rule2 =>
      'कधी कधी शब्द आणि शाई जुळतात, त्यामुळे शब्दाकडे पूर्ण दुर्लक्ष करता येत नाही.';

  @override
  String g97Rule3(Object seconds, Object penalty) {
    return 'तुमच्याकडे $seconds सेकंद आहेत. प्रत्येक चुकीच्या उत्तराने $penalty सेकंद जातात आणि मालिका तुटते.';
  }

  @override
  String get g97Rule4 =>
      'शेवटी तुमचा स्ट्रूप परिणाम दिसतो: शब्द आणि शाई वेगळे असताना तुम्हाला किती जास्त वेळ लागला.';

  @override
  String get g97Tip1 => 'अक्षरे नव्हे, रंग पाहा — डोळे किंचित धूसर करा.';

  @override
  String get g97Tip2 =>
      'अचूकता महत्त्वाची: चूक काळजीपूर्वक उत्तरापेक्षा जास्त वेळ खाते.';

  @override
  String g97Summary(num mistakes, Object streak) {
    String _temp0 = intl.Intl.pluralLogic(
      mistakes,
      locale: localeName,
      other: '$mistakes चुका, सर्वोत्तम मालिका $streak.',
      one: '$mistakes चूक, सर्वोत्तम मालिका $streak.',
    );
    return '$_temp0';
  }

  @override
  String g97Slowed(Object ms) {
    return 'न जुळणाऱ्या शब्दांमुळे तुम्ही $ms ms मंद झालात';
  }

  @override
  String g97Faster(Object ms) {
    return 'न जुळणाऱ्या शब्दांवर तुम्ही $ms ms वेगवान होतात';
  }

  @override
  String g97Effect(Object effect, Object summary) {
    return '$effect. $summary';
  }

  @override
  String g97SecondsShort(Object count) {
    return '$count से';
  }

  @override
  String get g97NameInk => 'शब्द नव्हे,\nशाईचा रंग सांगा.';

  @override
  String g97WordInInk(Object word, Object ink) {
    return 'शब्द $word, शाईचा रंग: $ink';
  }

  @override
  String g97RightStreak(Object streak) {
    return 'बरोबर — मालिका $streak';
  }

  @override
  String g97WrongPenalty(Object penalty) {
    return 'चूक — −$penalty से';
  }

  @override
  String get g98Objective => 'पॅनेल हिरवे होताच टॅप करा.';

  @override
  String get g98Rule1 =>
      'सुरू करण्यासाठी पॅनेलवर टॅप करा. गडद असताना थांबा — प्रतीक्षा यादृच्छिक असते.';

  @override
  String get g98Rule2 => 'ते हिरवे झाले की शक्य तितक्या लवकर टॅप करा.';

  @override
  String g98Rule3(Object ms) {
    return 'हिरवे होण्याआधी किंवा त्यानंतर $ms ms च्या आत टॅप करणे (कोणीही इतक्या लवकर प्रतिक्रिया देऊ शकत नाही, म्हणून अंदाज) ही चुकीची सुरुवात: फेरी पुन्हा होते.';
  }

  @override
  String get g98Rule4 => 'दहा फेऱ्या; तुमचा गुण म्हणजे सरासरी.';

  @override
  String get g98Tip1 => 'बोट पॅनेलच्या अगदी वर तयार ठेवा.';

  @override
  String get g98Tip2 => 'बोटाकडे नव्हे, पॅनेलकडे पाहा.';

  @override
  String get g98TapToStart => 'सुरू करायला टॅप करा';

  @override
  String g98RoundsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count फेऱ्या',
      one: '$count फेरी',
    );
    return '$_temp0';
  }

  @override
  String get g98Tap => 'टॅप!';

  @override
  String get g98WaitGreen => 'हिरव्याची वाट पाहा…';

  @override
  String g98RoundOf(Object round, Object total) {
    return '$total पैकी फेरी $round';
  }

  @override
  String get g98TooSoon => 'फार लवकर!';

  @override
  String g98TryAgain(Object round) {
    return 'फेरी $round पुन्हा करण्यासाठी टॅप करा';
  }

  @override
  String g98Ms(Object ms) {
    return '$ms ms';
  }

  @override
  String g98TapForRound(Object round) {
    return 'फेरी $round साठी टॅप करा';
  }

  @override
  String g98AverageOf(Object count) {
    return '$count ची सरासरी';
  }

  @override
  String get g98AvgMs => 'सरासरी ms';

  @override
  String get g98BestMs => 'विक्रम ms';

  @override
  String g98AverageMs(Object ms) {
    return 'सरासरी $ms ms';
  }

  @override
  String g98FastSlow(Object fastest, Object slowest) {
    return 'सर्वात जलद $fastest ms, सर्वात मंद $slowest ms';
  }

  @override
  String g98FalseStarts(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count चुकीच्या सुरुवाती',
      one: '$count चुकीची सुरुवात',
    );
    return '$_temp0';
  }

  @override
  String get g100Objective => 'खड्ड्यात न पडता चेंडू लक्ष्यात न्या.';

  @override
  String get g100Rule1 =>
      'पट कलवण्यासाठी स्वाइप करा, बाण किंवा बाण कळा वापरा. भिंत अडवेपर्यंत चेंडू घरंगळतो.';

  @override
  String get g100Rule2 => 'लक्ष्यावरून जाताना चेंडू त्यात पडतो: पातळी पूर्ण.';

  @override
  String get g100Rule3 =>
      'खड्ड्यावरून गेल्यास चेंडू त्यातही पडतो — आणि सुरुवातीला परत जातो.';

  @override
  String g100Rule4(Object levels) {
    return 'प्रत्येक पातळीचा पार म्हणजे कमीत कमी चाली. पुढची उघडण्यासाठी पातळी पूर्ण करा; एकूण $levels आहेत.';
  }

  @override
  String get g100Tip1 =>
      'उलट विचार करा: कोणत्या भिंती चेंडूला लक्ष्याच्या रेषेत थांबवू शकतात?';

  @override
  String get g100Tip2 =>
      'संकेत चेंडू आहे तिथून सर्वात लहान मार्गाची पहिली चाल दाखवतो.';

  @override
  String get g100IntoHole => 'खड्ड्यात — पुन्हा सुरुवातीला.';

  @override
  String g100LevelIn(num moves, Object level) {
    String _temp0 = intl.Intl.pluralLogic(
      moves,
      locale: localeName,
      other: 'पातळी $level, $moves चालींत',
      one: 'पातळी $level, $moves चालीत',
    );
    return '$_temp0';
  }

  @override
  String get g100ThatIsPar => 'हा तर पार!';

  @override
  String g100LevelInfo(Object level, Object total, Object size) {
    return 'पातळी $level/$total · $size×$size';
  }

  @override
  String g100Holes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count खड्डे',
      one: '$count खड्डा',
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
    return 'चेंडू ओळ $ballRow, स्तंभ $ballCol; लक्ष्य ओळ $goalRow, स्तंभ $goalCol';
  }

  @override
  String g100Try(Object direction) {
    return '$direction करून पाहा.';
  }

  @override
  String get g100Swipe => 'पट कलवण्यासाठी स्वाइप करा.';

  @override
  String g100Tilt(Object direction) {
    return '$direction कलवा';
  }

  @override
  String get g94OthersCircles => 'बाकी सर्व वर्तुळे आहेत.';

  @override
  String get g94OthersTriangles => 'बाकी सर्व त्रिकोण आहेत.';

  @override
  String get g94OthersSquares => 'बाकी सर्व चौरस आहेत.';

  @override
  String get g94OthersPentagons => 'बाकी सर्व पंचकोन आहेत.';

  @override
  String get g94OthersStars => 'बाकी सर्व तारे आहेत.';

  @override
  String get g94OthersBlue => 'बाकी सर्वांचा रंग निळा आहे.';

  @override
  String get g94OthersAmber => 'बाकी सर्वांचा रंग अंबर आहे.';

  @override
  String get g94OthersGreen => 'बाकी सर्वांचा रंग हिरवा आहे.';

  @override
  String get g94OthersRed => 'बाकी सर्वांचा रंग लाल आहे.';

  @override
  String get g94OthersSolid => 'बाकी सर्व भरीव आहेत.';

  @override
  String get g94OthersOutlined => 'बाकी सर्व पोकळ आहेत.';

  @override
  String get g94OthersLarge => 'बाकी सर्व मोठे आहेत.';

  @override
  String get g94OthersSmall => 'बाकी सर्व लहान आहेत.';

  @override
  String get g94OthersEven => 'बाकी सर्व सम आहेत.';

  @override
  String get g94OthersOdd => 'बाकी सर्व विषम आहेत.';

  @override
  String g94OthersMultiple(Object n) {
    return 'बाकी सर्व $n च्या पटीत आहेत.';
  }

  @override
  String get g94OthersTwoDigit => 'बाकी सर्व दोन अंकी संख्या आहेत.';

  @override
  String get g94OthersSquareNumbers => 'बाकी सर्व वर्ग संख्या आहेत.';

  @override
  String get g94OthersPrime => 'बाकी सर्व मूळ संख्या आहेत.';

  @override
  String g94OthersDigitSum(Object n) {
    return 'बाकी सर्व संख्यांच्या अंकांची बेरीज $n आहे.';
  }

  @override
  String g94WordsFruits(Object word) {
    return 'बाकी सर्व फळे आहेत — $word नाही.';
  }

  @override
  String g94WordsVegetables(Object word) {
    return 'बाकी सर्व भाज्या आहेत — $word नाही.';
  }

  @override
  String g94WordsColours(Object word) {
    return 'बाकी सर्व रंग आहेत — $word नाही.';
  }

  @override
  String g94WordsMammals(Object word) {
    return 'बाकी सर्व सस्तन प्राणी आहेत — $word नाही.';
  }

  @override
  String g94WordsBirds(Object word) {
    return 'बाकी सर्व पक्षी आहेत — $word नाही.';
  }

  @override
  String g94WordsFish(Object word) {
    return 'बाकी सर्व मासे आहेत — $word नाही.';
  }

  @override
  String g94WordsPlanets(Object word) {
    return 'बाकी सर्व ग्रह आहेत — $word नाही.';
  }

  @override
  String g94WordsMetals(Object word) {
    return 'बाकी सर्व धातू आहेत — $word नाही.';
  }

  @override
  String g94WordsInstruments(Object word) {
    return 'बाकी सर्व वाद्ये आहेत — $word नाही.';
  }

  @override
  String g94WordsDays(Object word) {
    return 'बाकी सर्व आठवड्याचे वार आहेत — $word नाही.';
  }

  @override
  String g94WordsMonths(Object word) {
    return 'बाकी सर्व महिने आहेत — $word नाही.';
  }

  @override
  String g94WordsBody(Object word) {
    return 'बाकी सर्व शरीराचे अवयव आहेत — $word नाही.';
  }

  @override
  String g94WordsFurniture(Object word) {
    return 'बाकी सर्व फर्निचर आहे — $word नाही.';
  }

  @override
  String g94WordsTools(Object word) {
    return 'बाकी सर्व अवजारे आहेत — $word नाही.';
  }

  @override
  String g94WordsVehicles(Object word) {
    return 'बाकी सर्व वाहने आहेत — $word नाही.';
  }

  @override
  String g94WordsTrees(Object word) {
    return 'बाकी सर्व झाडे आहेत — $word नाही.';
  }

  @override
  String g94WordsSports(Object word) {
    return 'बाकी सर्व क्रीडाप्रकार आहेत — $word नाही.';
  }

  @override
  String g94WordsWeather(Object word) {
    return 'बाकी सर्व हवामानाचे प्रकार आहेत — $word नाही.';
  }

  @override
  String g94ShapeDescription(
    Object size,
    Object fill,
    Object colour,
    Object shape,
  ) {
    return '$shape: $size, $fill, रंग $colour';
  }

  @override
  String get g94Circle => 'वर्तुळ';

  @override
  String get g94Triangle => 'त्रिकोण';

  @override
  String get g94Square => 'चौरस';

  @override
  String get g94Pentagon => 'पंचकोन';

  @override
  String get g94Star => 'तारा';

  @override
  String get g94DescBlue => 'निळा';

  @override
  String get g94DescAmber => 'अंबर';

  @override
  String get g94DescGreen => 'हिरवा';

  @override
  String get g94DescRed => 'लाल';

  @override
  String get g94DescSolid => 'भरीव';

  @override
  String get g94DescOutlined => 'पोकळ';

  @override
  String get g94DescLarge => 'मोठा आकार';

  @override
  String get g94DescSmall => 'लहान आकार';

  @override
  String get g99Objective =>
      'एका म्हणीतील प्रत्येक अक्षराच्या जागी दुसरे ठेवले आहे. कोणते कोणाचे ते शोधा.';

  @override
  String get g99Rule1 =>
      'प्रत्येक अक्षर एका दुसऱ्या अक्षरासाठी, सर्वत्र तेच, आणि स्वतःसाठी कधीच नाही.';

  @override
  String get g99Rule2 =>
      'कोड्यातील अक्षरावर, मग ते ज्याच्या जागी आहे असे वाटते त्यावर टॅप करा. सर्व प्रती एकदम बदलतात.';

  @override
  String get g99Rule3 =>
      'हिरवी अक्षरे इशारे आहेत आणि बदलत नाहीत. दोनदा वापरलेले अक्षर लाल होते.';

  @override
  String get g99Rule4 => 'सर्वोत्तम वेळेसाठी संकेताशिवाय सोडवा.';

  @override
  String get g99Tip1 =>
      'एका अक्षराचे शब्द A किंवा I असतात. THE हा सर्वात सामान्य तीन अक्षरी शब्द.';

  @override
  String get g99Tip2 => 'सर्वात जास्त येणारे अक्षर अनेकदा E, T किंवा A असते.';

  @override
  String get g99ClearLetters => 'माझी अक्षरे पुसा';

  @override
  String g99CrackedIn(Object time) {
    return '$time मध्ये उलगडले';
  }

  @override
  String get g99NewCipher => 'नवीन गुप्तलिपी';

  @override
  String get g99AllPlacedWrong => 'सर्व अक्षरे ठेवली, पण काही चुकीची आहेत.';

  @override
  String get g99RedTwice => 'लाल अक्षर दोन वेगळ्या अक्षरांसाठी वापरले आहे.';

  @override
  String get g99TapLetter => 'कोड्यातील अक्षरावर टॅप करा.';

  @override
  String g99PickFor(Object letter) {
    return 'आता $letter कोणासाठी आहे ते निवडा.';
  }

  @override
  String g99Cipher(Object letter) {
    return 'गुप्त अक्षर $letter';
  }

  @override
  String g99Reads(Object letter) {
    return 'वाचन $letter';
  }

  @override
  String get g99Unknown => 'अज्ञात';

  @override
  String get g99Clue => 'इशारा';

  @override
  String get g99UsedTwice => 'दोनदा वापरले';

  @override
  String get g21Objective =>
      'आडवी आणि उभी उत्तरे इशाऱ्यांशी जुळतील असे प्रत्येक पांढरे घर भरा.';

  @override
  String get g21Rule1 =>
      'घर निवडण्यासाठी टॅप करा; आडवे/उभे बदलण्यासाठी पुन्हा टॅप करा.';

  @override
  String get g21Rule2 => 'खालील कीबोर्डने टाइप करा.';

  @override
  String get g21Rule3 => 'ठळक केलेला इशारा हा तुम्ही सोडवत असलेला आहे.';

  @override
  String get g21Rule4 => 'तपासा केल्यास चुकीची अक्षरे लाल रंगात दिसतात.';

  @override
  String get g21Tip1 =>
      'खात्री असलेल्या उत्तरांपासून सुरू करा; बाकीचे काम छेद करतात.';

  @override
  String get g21Tip2 => 'विश्वासू छेद अक्षर बहुतेक पर्याय बाद करते.';

  @override
  String get g21ChoosePuzzle => 'कोडे निवडा';

  @override
  String get g21CheckLetters => 'अक्षरे तपासा';

  @override
  String get g21RevealAnswer => 'हे उत्तर दाखवा';

  @override
  String g21PuzzleComplete(Object name) {
    return '“$name” पूर्ण';
  }

  @override
  String get g21Across => 'आडवे';

  @override
  String get g21Down => 'उभे';

  @override
  String g21ClueLine(Object number, Object direction, Object clue) {
    return '$number $direction — $clue';
  }

  @override
  String get g21Blocked => 'बंद घर';

  @override
  String g21ClueNumber(Object number) {
    return 'इशारा $number';
  }

  @override
  String get g21Wrong => 'चूक';

  @override
  String g21Key(Object letter) {
    return 'कळ $letter';
  }

  @override
  String get settingsRate => 'Gamez ला रेट करा';

  @override
  String get settingsRateSubtitle => 'स्टोअरमध्ये रेटिंग किंवा परीक्षण द्या.';

  @override
  String get storeCouldNotOpen => 'आत्ता स्टोअरचे पान उघडता आले नाही.';

  @override
  String get updateTitle => 'अपडेट उपलब्ध आहे';

  @override
  String get updateBody =>
      'Gamez ची नवीन आवृत्ती आली आहे. तुमचे गुण आणि प्रगती तशीच राहते.';

  @override
  String get updateNow => 'आत्ता अपडेट करा';

  @override
  String get updateLater => 'नंतर';

  @override
  String get updateRequiredTitle => 'अपडेट आवश्यक आहे';

  @override
  String get updateRequiredBody =>
      'Gamez ची ही आवृत्ती आता समर्थित नाही. खेळत राहण्यासाठी अपडेट करा. तुमचे गुण आणि प्रगती तशीच राहते.';
}
