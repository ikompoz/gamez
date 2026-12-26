// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Georgian (`ka`).
class AppLocalizationsKa extends AppLocalizations {
  AppLocalizationsKa([String locale = 'ka']) : super(locale);

  @override
  String get appTitle => 'Gamez';

  @override
  String get homeTagline =>
      '100 ლოგიკური თამაში. აირჩიე ერთი და მოხსენი შენი რეკორდი!';

  @override
  String get homeSearchHint => 'თამაშის ძებნა…';

  @override
  String get homeNoResults => 'თამაში ვერ მოიძებნა.';

  @override
  String get homeCategoryAll => 'ყველა';

  @override
  String get settingsTitle => 'პარამეტრები';

  @override
  String get settingsSectionLook => 'იერსახე';

  @override
  String get settingsColors => 'ფერები';

  @override
  String get paletteNamePow => 'Pow';

  @override
  String get paletteNameJungle => 'ჯუნგლი';

  @override
  String get paletteNamePopArt => 'პოპ-არტი';

  @override
  String get settingsTheme => 'თემა';

  @override
  String get settingsThemeLight => 'ნათელი';

  @override
  String get settingsThemeDark => 'მუქი';

  @override
  String get settingsThemeSystem => 'სისტემური';

  @override
  String get settingsTextSize => 'ტექსტის ზომა';

  @override
  String get settingsTextSizeStandard => 'საშუალო';

  @override
  String get settingsTextSizeLarge => 'დიდი';

  @override
  String get settingsTextSizeLarger => 'უფრო დიდი';

  @override
  String get settingsLanguage => 'ენა';

  @override
  String get settingsLanguageDevice => 'მოწყობილობის ენა';

  @override
  String get settingsSectionSound => 'ხმა და ვიბრაცია';

  @override
  String get settingsSounds => 'ხმები';

  @override
  String get settingsSoundsSubtitle =>
      'კომიქსური ხმოვანი ეფექტები სვლების, მოგებისა და შეცდომების დროს.';

  @override
  String get settingsVibration => 'ვიბრაცია';

  @override
  String get settingsVibrationSubtitle =>
      'მსუბუქი ვიბრაცია სვლების, მოგებისა და შეცდომების დროს.';

  @override
  String get settingsMotion => 'ანიმაცია';

  @override
  String get settingsMotionOff =>
      'ანიმაციები გამორთულია, რადგან მოწყობილობაზე მოძრაობის შემცირება ჩართულია.';

  @override
  String get settingsMotionOn =>
      'თამაშებში ანიმაციაა. გამოსართავად ჩართე მოძრაობის შემცირება მოწყობილობის პარამეტრებში.';

  @override
  String get settingsSectionSupport => 'დახმარება და ინფო';

  @override
  String get settingsAbout => 'აპის შესახებ';

  @override
  String get settingsLicenses => 'ლიცენზიები';

  @override
  String get settingsAboutBlurb =>
      '100 ლოგიკური თამაში, კომიქსის სტილში დახატული.';

  @override
  String get feedbackProblemTitle => 'პრობლემის შეტყობინება';

  @override
  String get feedbackIdeaTitle => 'ფუნქციის შეთავაზება';

  @override
  String get feedbackOtherTitle => 'აზრის გაზიარება';

  @override
  String get feedbackProblemSubtitle =>
      'რაღაც გაფუჭდა, არასწორია ან გაუგებარია';

  @override
  String get feedbackIdeaSubtitle =>
      'იდეა, რომელიც Gamez-ს უფრო სახალისოს გახდის';

  @override
  String get feedbackOtherSubtitle => 'ნებისმიერი სხვა რამ, რისი თქმაც გსურს';

  @override
  String get feedbackProblemChip => 'პრობლემა';

  @override
  String get feedbackIdeaChip => 'იდეა';

  @override
  String get feedbackOtherChip => 'აზრი';

  @override
  String get feedbackCouldNotOpen =>
      'ვებსაიტი ვერ გაიხსნა. დააკოპირე შეტყობინება და ჩასვი ikompoz.com/contact-ზე.';

  @override
  String get feedbackCopiedPasteIt =>
      'დაკოპირდა. ჩასვი ikompoz.com/contact-ზე.';

  @override
  String get feedbackCopyMessage => 'ტექსტის კოპირება';

  @override
  String get feedbackContinue => 'გაგრძელება ikompoz.com-ზე';

  @override
  String get feedbackProblemIntro =>
      'მოგვიყევი, რა მოხდა. ყველა შეტყობინებას ვკითხულობთ, და ნათელი აღწერა გამოსწორებას აჩქარებს.';

  @override
  String get feedbackIdeaIntro =>
      'რა გახდიდა Gamez-ს შენთვის უკეთესს? ყველა იდეას ვკითხულობთ: ახალი თამაში იქნება, ახალი დონე თუ პატარა ცვლილება.';

  @override
  String get feedbackOtherIntro =>
      'რა მოგწონს, რა არ მოგწონს, რას შეცვლიდი. ყველა შეტყობინებას ვკითხულობთ.';

  @override
  String get feedbackProblemHint =>
      'რომელ თამაშს თამაშობდი, რა მოხდა და რას ელოდი?';

  @override
  String get feedbackIdeaHint =>
      'რისი თამაში ან გაკეთება გინდა, რაც ჯერ არ შეგიძლია?';

  @override
  String get feedbackOtherHint => 'შენი ტექსტი';

  @override
  String feedbackMinLength(int count) {
    return 'დაწერე მინიმუმ $count სიმბოლო.';
  }

  @override
  String get feedbackPrivacyNote =>
      'შეტყობინება ჩვენს ვებსაიტზე გაიხსნება, სადაც სახელსა და ელფოსტას დაამატებ, რომ გიპასუხოთ. თავად ტექსტში პირად მონაცემებს ნუ ჩაწერ.';

  @override
  String get feedbackIncludeDetails => 'ტექნიკური დეტალების დართვა';

  @override
  String get feedbackIncludeDetailsSubtitle =>
      'გვეხმარება მიზეზის სწრაფად პოვნაში. მათით შენი ამოცნობა შეუძლებელია.';

  @override
  String get feedbackHideDetails => 'დეტალების დამალვა';

  @override
  String get feedbackSeeDetails => 'ნახე, რა იგზავნება';

  @override
  String get feedbackProblemThanks =>
      'შენი შეტყობინება ჩვენს ვებსაიტზე შევსებულია. იქ დაამატე სახელი და ელფოსტა და დააჭირე გაგზავნას. ყველას ვკითხულობთ და რაც შეგვიძლია, სწრაფად ვასწორებთ.';

  @override
  String get feedbackIdeaThanks =>
      'შენი იდეა ჩვენს ვებსაიტზე შევსებულია. იქ დაამატე სახელი და ელფოსტა და დააჭირე გაგზავნას. ყველა შემოთავაზებას ვკითხულობთ და გეგმების შედგენისას ვითვალისწინებთ.';

  @override
  String get feedbackOtherThanks =>
      'შენი ტექსტი ჩვენს ვებსაიტზე შევსებულია. იქ დაამატე სახელი და ელფოსტა და დააჭირე გაგზავნას — ყველას ვკითხულობთ.';

  @override
  String get feedbackAlmostThere => 'თითქმის მზადაა';

  @override
  String get feedbackYourReference => 'შენი საცნობარო კოდი';

  @override
  String get feedbackReferenceNote =>
      'ის წერილის სათაურშია. მიუთითე, თუ ამ შეტყობინებაზე მოგვწერ.';

  @override
  String get commonCopy => 'კოპირება';

  @override
  String get commonCopied => 'დაკოპირდა';

  @override
  String get commonDone => 'მზადაა';

  @override
  String get commonCancel => 'გაუქმება';

  @override
  String get commonNewGame => 'ახალი თამაში';

  @override
  String get gameRestartTitle => 'დაიწყოს ახალი თამაში?';

  @override
  String get gameRestartBody => 'მიმდინარე პროგრესი დაიკარგება.';

  @override
  String get gameHowToPlay => 'როგორ ვითამაშო';

  @override
  String get gameNewGameTooltip => 'ახალი თამაში';

  @override
  String get gameNewPersonalBest => 'ახალი პირადი რეკორდი!';

  @override
  String get howToPlayObjective => 'მიზანი';

  @override
  String get howToPlayTips => 'რჩევები';

  @override
  String get game01Name => '2048';

  @override
  String get game02Name => 'სუდოკუ';

  @override
  String get game03Name => 'საპიორი';

  @override
  String get game04Name => 'გველი';

  @override
  String get game05Name => 'ჩამომავალი ბლოკები';

  @override
  String get game06Name => 'თხუთმეტიანი';

  @override
  String get game07Name => 'ოთხი რიგში';

  @override
  String get game08Name => 'ნონოგრამა';

  @override
  String get game09Name => 'გამოიცანი სიტყვა';

  @override
  String get game10Name => 'ჩააქრე შუქი';

  @override
  String get game11Name => 'გატეხე კოდი';

  @override
  String get game12Name => 'ფერის ტალღა';

  @override
  String get game13Name => 'ფერის მილები';

  @override
  String get game14Name => 'სოკობანი';

  @override
  String get game15Name => 'მილები';

  @override
  String get game16Name => 'ფერის ექო';

  @override
  String get game17Name => 'იპოვე წყვილი';

  @override
  String get game18Name => 'საზღვაო ბრძოლა';

  @override
  String get game19Name => 'სახრჩობელა';

  @override
  String get game20Name => 'სიტყვების ძებნა';

  @override
  String get game21Name => 'მინი კროსვორდი';

  @override
  String get game22Name => 'რვიანი';

  @override
  String get game23Name => 'კაკურო';

  @override
  String get game24Name => 'ჰიტორი';

  @override
  String get game25Name => 'ნურიკაბე';

  @override
  String get game26Name => 'სლიზერლინკი';

  @override
  String get game27Name => 'აკარი';

  @override
  String get game28Name => 'კარვები';

  @override
  String get game29Name => 'ნონოგრამის ჭრილები';

  @override
  String get game30Name => 'არითმეტიკული გალია';

  @override
  String get game31Name => 'ასოების არითმეტიკა';

  @override
  String get game32Name => 'მაგიური კვადრატი';

  @override
  String get game33Name => 'ლოგიკური ელემენტები';

  @override
  String get game34Name => 'ნიმი';

  @override
  String get game35Name => 'წერტილები';

  @override
  String get game36Name => 'იქს-ნოლი';

  @override
  String get game37Name => 'გომოკუ';

  @override
  String get game38Name => 'რევერსი';

  @override
  String get game39Name => 'საჭადრაკო ამოცანები';

  @override
  String get game40Name => 'შაში';

  @override
  String get game41Name => 'მაჯონგ-პასიანსი';

  @override
  String get game42Name => 'კლონდაიკი';

  @override
  String get game43Name => 'ფრისელი';

  @override
  String get game44Name => 'ობობა';

  @override
  String get game45Name => 'მანკალა';

  @override
  String get game46Name => 'ჰანოის კოშკი';

  @override
  String get game47Name => 'ლაბირინთი';

  @override
  String get game48Name => 'უმოკლესი გზა';

  @override
  String get game49Name => 'ხიდები';

  @override
  String get game50Name => 'ორობითი თავსატეხი';

  @override
  String get game51Name => 'აინშტაინის ამოცანა';

  @override
  String get game52Name => 'ვარსკვლავების ბრძოლა';

  @override
  String get game53Name => 'თერმომეტრები';

  @override
  String get game54Name => 'ბინაირო';

  @override
  String get game55Name => 'ცათამბჯენები';

  @override
  String get game56Name => 'ფუტოშიკი';

  @override
  String get game57Name => 'ჰიდატო';

  @override
  String get game58Name => 'ნუმბრიქსი';

  @override
  String get game59Name => 'კალკუდოკუ';

  @override
  String get game60Name => 'სუგურუ';

  @override
  String get game61Name => 'გალაქტიკები';

  @override
  String get game62Name => 'ინ-იანი';

  @override
  String get game63Name => 'დომინოზა';

  @override
  String get game64Name => 'მასიუ';

  @override
  String get game65Name => 'ნაკადული';

  @override
  String get game66Name => 'მოჩიკორო';

  @override
  String get game67Name => 'შაკაშაკა';

  @override
  String get game68Name => 'ბლოკების თავსატეხი';

  @override
  String get game69Name => 'ტანგრამი';

  @override
  String get game70Name => 'პენტომინო';

  @override
  String get game71Name => 'ფერების დახარისხება';

  @override
  String get game72Name => 'წყლის დახარისხება';

  @override
  String get game73Name => 'ბურთების დახარისხება';

  @override
  String get game74Name => 'ფიშკების პასიანსი';

  @override
  String get game75Name => 'რომბის ფიშკები';

  @override
  String get game76Name => 'საცობი';

  @override
  String get game77Name => 'ბლოკის გაქცევა';

  @override
  String get game78Name => 'პარკინგის ქაოსი';

  @override
  String get game79Name => 'ლოგიკური ფაზლი';

  @override
  String get game80Name => 'სარკის ლაბირინთი';

  @override
  String get game81Name => 'ლაზერის ყუთი';

  @override
  String get game82Name => 'რიცხვების ჯვარი';

  @override
  String get game83Name => 'ფაზლ-სუდოკუ';

  @override
  String get game84Name => 'ისრიანი სუდოკუ';

  @override
  String get game85Name => 'კილერ-სუდოკუ';

  @override
  String get game86Name => 'N ლაზიერი';

  @override
  String get game87Name => 'მხედრის მოგზაურობა';

  @override
  String get game88Name => 'რუკის გაფერადება';

  @override
  String get game89Name => 'ეილერის გზა';

  @override
  String get game90Name => 'სამეულები';

  @override
  String get game91Name => 'თამაში 24';

  @override
  String get game92Name => 'სამიზნე რიცხვი';

  @override
  String get game93Name => 'გამოიცანი მიმდევრობა';

  @override
  String get game94Name => 'რომელია ზედმეტი';

  @override
  String get game95Name => 'დაიმახსოვრე ნახატი';

  @override
  String get game96Name => 'გონებრივი ბრუნი';

  @override
  String get game97Name => 'სტრუპის ტესტი';

  @override
  String get game98Name => 'რეაქციის დრო';

  @override
  String get game99Name => 'შიფრის გატეხვა';

  @override
  String get game100Name => 'მოძრავი ლაბირინთი';

  @override
  String get categoryArcade => 'არკადა';

  @override
  String get categoryCard => 'კარტი';

  @override
  String get categoryChess => 'ჭადრაკი';

  @override
  String get categoryCognitive => 'კოგნიტური';

  @override
  String get categoryDeduction => 'დედუქცია';

  @override
  String get categoryFitting => 'ჩასმა';

  @override
  String get categoryGraph => 'გრაფი';

  @override
  String get categoryJumping => 'ხტომა';

  @override
  String get categoryLogic => 'ლოგიკა';

  @override
  String get categoryMatching => 'წყვილები';

  @override
  String get categoryMath => 'მათემატიკა';

  @override
  String get categoryMemory => 'მეხსიერება';

  @override
  String get categoryNavigation => 'ნავიგაცია';

  @override
  String get categoryNumber => 'რიცხვი';

  @override
  String get categoryOptics => 'ოპტიკა';

  @override
  String get categoryPath => 'გზა';

  @override
  String get categoryPattern => 'კანონზომიერება';

  @override
  String get categoryPuzzle => 'თავსატეხი';

  @override
  String get categoryRotation => 'ბრუნვა';

  @override
  String get categorySliding => 'სრიალი';

  @override
  String get categorySorting => 'დახარისხება';

  @override
  String get categorySpatial => 'სივრცითი';

  @override
  String get categoryStrategy => 'სტრატეგია';

  @override
  String get categoryToggle => 'გადამრთველი';

  @override
  String get categoryTwoPlayer => 'ორი მოთამაშე';

  @override
  String get categoryWord => 'სიტყვები';

  @override
  String get game01Description => 'შეაერთე ფილები და მიაღწიე 2048-ს.';

  @override
  String get game02Description =>
      'შეავსე 1–9 ისე, რომ რიგში, სვეტსა და ბლოკში არ გამეორდეს.';

  @override
  String get game03Description => 'გახსენი უჯრები და მონიშნე ნაღმები.';

  @override
  String get game04Description =>
      'ჭამე, გაიზარდე და საკუთარ თავს ნუ შეეჯახები.';

  @override
  String get game05Description =>
      'დააწყვე ჩამომავალი ტეტრომინოები და გაწმინდე ხაზები.';

  @override
  String get game06Description => 'დაალაგე ფილები 1–15 რიგით.';

  @override
  String get game07Description => 'ჩაყარე დისკები და შეაერთე 4 ზედიზედ.';

  @override
  String get game08Description =>
      'შეავსე უჯრები რიგებისა და სვეტების რიცხვების მიხედვით.';

  @override
  String get game09Description => 'გამოიცანი 5-ასოიანი სიტყვა 6 ცდაში.';

  @override
  String get game10Description => 'გადართე ნათურები და ყველა ჩააქრე.';

  @override
  String get game11Description => 'გამოიცანი საიდუმლო 4-ფერიანი კოდი.';

  @override
  String get game12Description => 'აირჩიე ფერები და დაიპყარი მთელი ბადე.';

  @override
  String get game13Description =>
      'შეაერთე ერთნაირი ფერის წერტილები და შეავსე ყველა უჯრა.';

  @override
  String get game14Description => 'მიაგორე ყუთები სამიზნე უჯრებზე.';

  @override
  String get game15Description => 'აბრუნე მილები და შეაერთე წყარო მიმღებთან.';

  @override
  String get game16Description => 'გაიმეორე მზარდი ფერების თანმიმდევრობა.';

  @override
  String get game17Description =>
      'გადაატრიალე კარტები და იპოვე ერთნაირი წყვილები.';

  @override
  String get game18Description => 'ჩაძირე მტრის ფლოტი.';

  @override
  String get game19Description => 'გამოიცანი სიტყვა, სანამ კაცუნა დაიხატება.';

  @override
  String get game20Description => 'იპოვე დამალული სიტყვები ასოების ბადეში.';

  @override
  String get game21Description => 'ამოხსენი 5×5 კროსვორდი.';

  @override
  String get game22Description => 'დაალაგე 8 ფილა რიგითობით.';

  @override
  String get game23Description =>
      'ჩაწერე ციფრები ისე, რომ ჯამები მითითებულს ემთხვეოდეს.';

  @override
  String get game24Description =>
      'გაამუქე უჯრები, რომ განმეორებული რიცხვები გაქრეს.';

  @override
  String get game25Description => 'დაყავი ბადე კუნძულებად და ზღვად.';

  @override
  String get game26Description =>
      'გაავლე ერთი ჩაკეტილი კონტური რიცხვების მიხედვით.';

  @override
  String get game27Description => 'დადე ნათურები და გაანათე ყველა თეთრი უჯრა.';

  @override
  String get game28Description =>
      'გაშალე კარვები ხეებთან ისე, რომ არ ეხებოდნენ.';

  @override
  String get game29Description => 'აღადგინე ფიგურა 3 ზოლის თავსატეხით.';

  @override
  String get game30Description => 'შეავსე ბადე გალიების არითმეტიკის დაცვით.';

  @override
  String get game31Description => 'გაშიფრე ასოებით ჩანაცვლებული ციფრები.';

  @override
  String get game32Description =>
      'დაალაგე რიცხვები ისე, რომ ყველა ხაზის ჯამი ტოლი იყოს.';

  @override
  String get game33Description =>
      'გაჰყევი ბიტის სიგნალს AND/OR/NOT ელემენტებში.';

  @override
  String get game34Description => 'აიღე საგნები გონივრულად და მოიგე.';

  @override
  String get game35Description => 'შეკარი კვადრატები და დააგროვე ქულები.';

  @override
  String get game36Description => 'შეკრიბე სამი ზედიზედ.';

  @override
  String get game37Description => 'პირველმა შეკარი 5 ზედიზედ 15×15 დაფაზე.';

  @override
  String get game38Description =>
      'გადააბრუნე მეტოქის დისკები და დაეუფლე დაფას.';

  @override
  String get game39Description => 'ამოხსენი შამათის ამოცანები 1 და 2 სვლაში.';

  @override
  String get game40Description => 'მოიგე მეტოქის ყველა ქვა.';

  @override
  String get game41Description => 'აიღე თავისუფალი ფილების ერთნაირი წყვილები.';

  @override
  String get game42Description => 'ააგე ოთხი ფერის საძირკველი ტუზიდან მეფემდე.';

  @override
  String get game43Description => 'გაწმინდე ყველა კარტი ოთხი თავისუფალი უჯრით.';

  @override
  String get game44Description => 'ააწყე და მოაშორე ერთი ფერის სრული რიგები.';

  @override
  String get game45Description => 'დათესე ქვები და შეავსე შენი საცავი.';

  @override
  String get game46Description => 'გადაიტანე დისკების კოშკი სხვა ღეროზე.';

  @override
  String get game47Description => 'გაიარე შემთხვევით შექმნილი ლაბირინთი.';

  @override
  String get game48Description => 'ნახე, როგორ პოულობს BFS/A* უმოკლეს გზას.';

  @override
  String get game49Description =>
      'შეაერთე კუნძულები საჭირო რაოდენობის ხიდებით.';

  @override
  String get game50Description =>
      'შეავსე 0-ებითა და 1-ებით ბალანსისა და უნიკალურობის დაცვით.';

  @override
  String get game51Description => 'გაარკვიე მითითებებით, ვის ჰყავს თევზი.';

  @override
  String get game52Description =>
      'დასვი 2 ვარსკვლავი ყოველ რიგში, სვეტსა და არეში.';

  @override
  String get game53Description =>
      'შეავსე თერმომეტრები რიგებისა და სვეტების რიცხვების მიხედვით.';

  @override
  String get game54Description => '6×6 ორობითი თავსატეხი ბალანსის წესებით.';

  @override
  String get game55Description =>
      'შეავსე სიმაღლეები კიდის ხილვადობის რიცხვების მიხედვით.';

  @override
  String get game56Description => 'შეავსე ციფრები უტოლობების დაცვით.';

  @override
  String get game57Description =>
      'დაალაგე ზედიზედ რიცხვები მეზობლად, დიაგონალზეც.';

  @override
  String get game58Description => 'დაალაგე ზედიზედ რიცხვები გვერდით მეზობლად.';

  @override
  String get game59Description => 'გალიების არითმეტიკა ციფრების გაუმეორებლად.';

  @override
  String get game60Description =>
      'შეავსე არეები 1–N-ით, მეზობლად ერთნაირი ციფრის გარეშე.';

  @override
  String get game61Description =>
      'შექმენი წერტილების გარშემო ბრუნვით სიმეტრიული არეები.';

  @override
  String get game62Description =>
      'შეღებე უჯრები შავად და თეთრად; ყოველი ფერი ერთიანი რჩება.';

  @override
  String get game63Description =>
      'იპოვე დამალული დომინოს ქვები რიცხვების ბადეში.';

  @override
  String get game64Description =>
      'გაავლე კონტური თეთრი და შავი წრეების წესებით.';

  @override
  String get game65Description =>
      'გაამუქე უჯრები, რომ წყალი გაედინოს; კუთხის რიცხვები ზღუდავს.';

  @override
  String get game66Description =>
      'გაამუქე მართკუთხა კუნძულები, თითოში ერთი ზომის რიცხვი.';

  @override
  String get game67Description =>
      'დადე სამკუთხედები, რომ თეთრი მართკუთხედები შეიქმნას.';

  @override
  String get game68Description =>
      'გადაათრიე ბლოკები და შეავსე ხაზები 10×10 ბადეზე.';

  @override
  String get game69Description => 'დაალაგე 7 ფიგურა სილუეტის შესავსებად.';

  @override
  String get game70Description => 'ჩაალაგე 12-ვე პენტომინო მართკუთხედში.';

  @override
  String get game71Description =>
      'ჩაასხი სითხე, რომ ყოველი კოლბა ერთფეროვანი გახდეს.';

  @override
  String get game72Description =>
      'დაახარისხე ფერადი სითხის 4-სეგმენტიანი კოლბები.';

  @override
  String get game73Description =>
      'გადაიტანე ბურთები, რომ კოლბები ფერებად დახარისხდეს.';

  @override
  String get game74Description =>
      'გადაახტუნე ფიშკები, რომ ცენტრში ერთი დარჩეს.';

  @override
  String get game75Description => 'ფიშკების პასიანსი რომბისებრ დაფაზე.';

  @override
  String get game76Description => 'გაასრიალე მანქანები და გაათავისუფლე წითელი.';

  @override
  String get game77Description =>
      'გაასრიალე ბლოკები და გაათავისუფლე გასასვლელი.';

  @override
  String get game78Description => 'გამოიყვანე მანქანები სადგომიდან.';

  @override
  String get game79Description =>
      'აბრუნე ნაწილები, რომ საერთო კიდეები ემთხვეოდეს.';

  @override
  String get game80Description =>
      'დადე სარკეები და სხივი სამიზნეებისკენ მიმართე.';

  @override
  String get game81Description =>
      'ლაზერის შესვლა-გამოსვლით იპოვე დამალული სარკეები.';

  @override
  String get game82Description =>
      'ამოშალე რიცხვები, რომ ჯამები დაემთხვეს გაუმეორებლად.';

  @override
  String get game83Description => 'სუდოკუ არაწესიერი ფორმის არეებით.';

  @override
  String get game84Description =>
      'სუდოკუ, სადაც ისრის ციფრების ჯამი წრეს უდრის.';

  @override
  String get game85Description => 'სუდოკუ გალიების ჯამის შეზღუდვებით.';

  @override
  String get game86Description =>
      'დადგი N ლაზიერი ისე, რომ ერთმანეთს არ ესხმოდნენ.';

  @override
  String get game87Description =>
      'მხედრით ყოველი უჯრა ზუსტად ერთხელ მოინახულე.';

  @override
  String get game88Description =>
      'გააფერადე რუკა 4 ფერით; მეზობლები ერთფეროვანი არ იყოს.';

  @override
  String get game89Description => 'შემოხაზე ყველა კიდე ერთხელ კალმის აუღებლად.';

  @override
  String get game90Description =>
      'იპოვე 3 კარტი, რომელთა ნიშნები ყველა ერთნაირი ან სხვადასხვაა.';

  @override
  String get game91Description => '4 რიცხვისა და მოქმედებებით მიიღე 24.';

  @override
  String get game92Description => '6 რიცხვით მიაღწიე სამნიშნა მიზანს.';

  @override
  String get game93Description =>
      'გამოიცანი რიცხვების მიმდევრობის შემდეგი წევრი.';

  @override
  String get game94Description => 'შეეხე საგანს, რომელიც არ ეკუთვნის ჯგუფს.';

  @override
  String get game95Description => 'დაიმახსოვრე და გაიმეორე წერტილების ნახატი.';

  @override
  String get game96Description => 'იპოვე სწორად მობრუნებული ფიგურა.';

  @override
  String get game97Description =>
      'შეეხე შრიფტის ფერს, სიტყვის ტექსტს ყურადღება არ მიაქციო.';

  @override
  String get game98Description => 'შეეხე ნათებას რაც შეიძლება სწრაფად.';

  @override
  String get game99Description => 'გაშიფრე ჩანაცვლებული ასოების ფრაზები.';

  @override
  String get game100Description => 'აგორე ბურთი ლაბირინთში თითის გადასმით.';

  @override
  String get commonScore => 'ქულა';

  @override
  String get commonBest => 'რეკორდი';

  @override
  String get commonKeepPlaying => 'თამაშის გაგრძელება';

  @override
  String get commonNoMovesLeft => 'სვლა აღარ დარჩა';

  @override
  String commonFinalScore(Object score) {
    return 'საბოლოო ქულა: $score';
  }

  @override
  String get commonBoardSize => 'დაფის ზომა';

  @override
  String get commonDifficulty => 'სირთულე';

  @override
  String get commonEasy => 'ადვილი';

  @override
  String get commonMedium => 'საშუ.';

  @override
  String get commonHard => 'რთული';

  @override
  String get commonTime => 'დრო';

  @override
  String get commonMoves => 'სვლები';

  @override
  String get commonLevel => 'დონე';

  @override
  String get commonPause => 'პაუზა';

  @override
  String get commonPlay => 'თამაში';

  @override
  String get commonStart => 'დაწყება';

  @override
  String get commonGameOver => 'თამაში დასრულდა';

  @override
  String get commonYouWin => 'შენ მოიგე!';

  @override
  String get commonDrawBoardFull => 'ფრე — დაფა სავსეა';

  @override
  String commonCellAt(Object row, Object col) {
    return 'რიგი $row, სვეტი $col';
  }

  @override
  String commonCellState(Object cell, Object state) {
    return '$cell, $state';
  }

  @override
  String get commonEmpty => 'ცარიელი';

  @override
  String commonSolvedInTime(Object time) {
    return 'ამოხსნის დრო: $time';
  }

  @override
  String commonSolvedInMoves(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ამოხსნილია $count სვლაში',
      one: 'ამოხსნილია $count სვლაში',
    );
    return '$_temp0';
  }

  @override
  String get commonShowHint => 'მინიშნების ჩვენება';

  @override
  String get commonRetryPuzzle => 'სცადე ეს თავსატეხი თავიდან';

  @override
  String get commonErase => 'წაშლა';

  @override
  String get commonDelete => 'წაშლა';

  @override
  String get commonYou => 'შენ';

  @override
  String get commonAi => 'AI';

  @override
  String get commonAiDifficulty => 'AI-ს სირთულე';

  @override
  String get commonAiThinking => 'AI ფიქრობს…';

  @override
  String get commonTapNewGame => 'სათამაშოდ დააჭირე „ახალი თამაში“-ს.';

  @override
  String get commonMistakes => 'შეცდომა';

  @override
  String get commonSolved => 'ამოხსნილი';

  @override
  String get commonStreak => 'სერია';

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
    return '$size×$size — უფრო ადვილი';
  }

  @override
  String commonGridSizeHarder(Object size) {
    return '$size×$size — უფრო რთული';
  }

  @override
  String get g01Objective => 'შეაერთე ფილები და შექმენი 2048-ის ფილა.';

  @override
  String get g01Rule1 =>
      'გადაუსვი თითი (ან გამოიყენე ისრები), რომ ყველა ფილა ერთი მიმართულებით გაასრიალო.';

  @override
  String get g01Rule2 =>
      'ერთნაირი რიცხვის ორი ფილა ერთდება ორმაგი ღირებულების ფილად.';

  @override
  String get g01Rule3 =>
      'ყოველი სვლის შემდეგ, რომელიც დაფას ცვლის, ჩნდება ახალი 2 ან 4.';

  @override
  String get g01Rule4 =>
      'თამაში მთავრდება, როცა დაფა სავსეა და შეერთება აღარ შეიძლება.';

  @override
  String get g01Tip1 =>
      'ყველაზე დიდი ფილა კუთხეში გააჩერე და მისკენ რიგი ააგე.';

  @override
  String get g01Tip2 =>
      'ნუ გადაუსვამ იმ მიმართულებით, რომელიც დიდ ფილას კუთხიდან მოაშორებს.';

  @override
  String g01Reached(Object tile) {
    return 'მიაღწიე $tile-ს!';
  }

  @override
  String get g01KeepGoing => 'განაგრძე მეტი ქულისთვის.';

  @override
  String g01Board(Object size, Object target) {
    return '$size×$size, მიზანი $target';
  }

  @override
  String g01BoardHarder(Object size, Object target) {
    return '$size×$size, მიზანი $target — უფრო რთული';
  }

  @override
  String g01BoardRoomier(Object size, Object target) {
    return '$size×$size, მიზანი $target — უფრო ფართო';
  }

  @override
  String get g01Footer => 'გადაუსვი თითი ფილების გადასაადგილებლად.';

  @override
  String get g02Objective =>
      'შეავსე ყველა ცარიელი უჯრა ისე, რომ ყოველ რიგში, სვეტსა და 3×3 ბლოკში ციფრები 1-დან 9-მდე ზუსტად ერთხელ იყოს.';

  @override
  String get g02Rule1 =>
      'შეეხე უჯრას მის ასარჩევად, შემდეგ კი ციფრს ჩასაწერად.';

  @override
  String get g02Rule2 =>
      'უჯრის გასასუფთავებლად იმავე ციფრს კიდევ შეეხე ან წაშლის ღილაკი გამოიყენე.';

  @override
  String get g02Rule3 => 'საწყისი ციფრები მუქი შრიფტითაა და ვერ შეიცვლება.';

  @override
  String get g02Rule4 =>
      'გამეორებული ციფრები გამოიყოფა, რომ შეცდომა ადვილად შენიშნო.';

  @override
  String get g02Tip1 =>
      'მოძებნე რიგი, სვეტი ან ბლოკი, რომელშიც უკვე რვა ციფრია.';

  @override
  String get g02Tip2 =>
      'თუ გაიჭედე, გამოიყენე მინიშნება — ის ერთ უჯრას სწორად შეავსებს.';

  @override
  String get g02RevealCell => 'ერთი უჯრის გახსნა';

  @override
  String g02CellsLeft(Object count) {
    return 'დარჩა $count';
  }

  @override
  String g02HintsUsed(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'გამოყენებულია $count მინიშნება — რეკორდისთვის ამოხსენი მათ გარეშე.',
      one: 'გამოყენებულია $count მინიშნება — რეკორდისთვის ამოხსენი მათ გარეშე.',
    );
    return '$_temp0';
  }

  @override
  String get g03Objective => 'გახსენი ყველა უჯრა, რომელშიც ნაღმი არ არის.';

  @override
  String get g03Rule1 =>
      'შეეხე უჯრას მის გასახსნელად. პირველი შეხება ყოველთვის უსაფრთხოა.';

  @override
  String get g03Rule2 => 'რიცხვი გიჩვენებს, რამდენი ნაღმი ესაზღვრება ამ უჯრას.';

  @override
  String get g03Rule3 =>
      'საეჭვო ნაღმის ალმით მოსანიშნად უჯრას ხანგრძლივად დააჭირე.';

  @override
  String get g03Rule4 =>
      'თუ გახსნილი რიცხვის ყველა ნაღმი მონიშნულია, შეეხე მას დანარჩენი უჯრების გასახსნელად.';

  @override
  String get g03Rule5 => 'თუ ნაღმს გახსნი, რაუნდი მთავრდება.';

  @override
  String get g03Tip1 =>
      'დაიწყე შუიდან — პირველი შეხება ყოველთვის მთელ არეს ხსნის.';

  @override
  String get g03Tip2 =>
      'თუ „1“ ზუსტად ერთ დახურულ უჯრას ესაზღვრება, იქ ნაღმია.';

  @override
  String g03ClearedIn(Object time) {
    return 'გაიწმინდა: $time';
  }

  @override
  String get g03HitMine => 'ნაღმზე აფეთქდი';

  @override
  String get g03MinesShown => 'დარჩენილი ნაღმები წითლადაა ნაჩვენები.';

  @override
  String get g03Mines => 'ნაღმი';

  @override
  String get g03Reveal => 'გახსნა';

  @override
  String get g03Flag => 'ალამი';

  @override
  String get g03Flagged => 'ალმიანი';

  @override
  String get g03Hidden => 'დახურული';

  @override
  String get g03Mine => 'ნაღმი';

  @override
  String get g04Objective =>
      'შეჭამე რაც შეიძლება მეტი საკვები შეჯახების გარეშე.';

  @override
  String get g04Rule1 => 'გველის სამართავად გადაუსვი თითი ან გამოიყენე ისრები.';

  @override
  String get g04Rule2 => 'ყოველი საკვები 10 ქულას გაძლევს და გველს აგრძელებს.';

  @override
  String get g04Rule3 => 'გველი ზრდასთან ერთად ჩქარდება.';

  @override
  String get g04Rule4 =>
      'კედელთან ან საკუთარ სხეულთან შეჯახება თამაშს ამთავრებს.';

  @override
  String get g04Tip1 => 'საკუთარ კუდს უსაფრთხოდ მიჰყვები — ის გზას გითმობს.';

  @override
  String get g04Tip2 =>
      'თავიდან კიდეებთან იარე და შუა ადგილი თავისუფალი დატოვე.';

  @override
  String get g04Perfect => 'იდეალური თამაში — მთელი დაფა შეავსე!';

  @override
  String g04LengthScore(Object length, Object score) {
    return 'სიგრძე $length · ქულა $score';
  }

  @override
  String get g04Length => 'სიგრძე';

  @override
  String get g04FooterRunning => 'გადაუსვი სამართავად.';

  @override
  String get g04FooterIdle => 'დასაწყებად გადაუსვი ან დააჭირე თამაშს.';

  @override
  String get g05Objective =>
      'გაწმინდე რაც შეიძლება მეტი ხაზი, სანამ გროვა ზემოთ ავა.';

  @override
  String get g05Rule1 =>
      'ფიგურის გადასაადგილებლად გადაუსვი მარცხნივ ან მარჯვნივ; მოსაბრუნებლად შეეხე.';

  @override
  String get g05Rule2 => 'ფიგურის მყისიერად ჩასაგდებად გადაუსვი ქვემოთ.';

  @override
  String get g05Rule3 => 'შეავსე მთელი რიგი, რომ გაქრეს და ქულა მიიღო.';

  @override
  String get g05Rule4 =>
      'რამდენიმე რიგის ერთად გაწმენდა გაცილებით მეტ ქულას იძლევა.';

  @override
  String get g05Rule5 =>
      'ყოველი ათი ხაზი დონეს ზრდის და ფიგურები უფრო სწრაფად ცვივა.';

  @override
  String get g05Tip1 => 'მკრთალი კონტური გიჩვენებს, სად დაეცემა ფიგურა.';

  @override
  String get g05Tip2 =>
      'ფიგურა, რომელსაც ჯერ ვერ დებ, შეინახე და მოგვიანებით დააბრუნე.';

  @override
  String get g05Tip3 =>
      'ერთი სვეტი თავისუფალი დატოვე გრძელი ფიგურისთვის, რომ ოთხი ხაზი ერთად გაწმინდო.';

  @override
  String get g05Lines => 'ხაზი';

  @override
  String get g05ToppedOut => 'გროვამ ზემოთ მიაღწია';

  @override
  String g05LinesLevel(Object lines, Object level) {
    return 'ხაზები: $lines · დონე: $level';
  }

  @override
  String get g05FieldRunning =>
      'სათამაშო ველი. შეეხე მოსაბრუნებლად; გადაუსვი გადასაადგილებლად ან ჩასაგდებად.';

  @override
  String get g05FieldIdle => 'სათამაშო ველი. დაიწყე შეხებით.';

  @override
  String get g05Hold => 'შენახვა';

  @override
  String get g05Next => 'შემდეგი';

  @override
  String g05SlotEmpty(Object slot) {
    return '$slot: ცარიელია';
  }

  @override
  String g05SlotPiece(Object slot, Object piece) {
    return '$slot: ფიგურა $piece';
  }

  @override
  String get g05MoveLeft => 'მარცხნივ გადაწევა';

  @override
  String get g05Rotate => 'მობრუნება';

  @override
  String get g05HardDrop => 'მყისიერი ჩაგდება';

  @override
  String get g05MoveRight => 'მარჯვნივ გადაწევა';

  @override
  String get g06Objective =>
      'ასრიალე ფილები, სანამ 1-დან 15-მდე არ დალაგდება და ცარიელი ადგილი ბოლოში არ იქნება.';

  @override
  String get g06Rule1 =>
      'შეეხე ნებისმიერ ფილას ცარიელი ადგილის რიგში ან სვეტში.';

  @override
  String get g06Rule2 =>
      'ფილასა და ცარიელ ადგილს შორის მთელი რიგი ან სვეტი ერთად სრიალებს.';

  @override
  String get g06Rule3 => 'თავის ადგილზე მდგომი ფილები გამოყოფილია.';

  @override
  String get g06Tip1 =>
      'ჯერ ზედა რიგი ამოხსენი, შემდეგ მარცხენა სვეტი და შიგნით გადაინაცვლე.';

  @override
  String get g06Tip2 => 'ყოველი დარიგებული დაფა გარანტირებულად ამოხსნადია.';

  @override
  String get g06Placed => 'ადგილზე';

  @override
  String get g06Footer => 'შეეხე აწეულ ფილას გასასრიალებლად.';

  @override
  String g06Tile(Object value, Object row, Object col) {
    return 'ფილა $value, რიგი $row, სვეტი $col';
  }

  @override
  String g06TileMovable(Object value, Object row, Object col) {
    return 'ფილა $value, რიგი $row, სვეტი $col, შეიძლება გადაადგილება';
  }

  @override
  String get g07Objective => 'AI-ზე ადრე ჩაამწკრივე ოთხი შენი დისკი.';

  @override
  String get g07Rule1 => 'შეეხე სვეტს, რომ მასში დისკი ჩააგდო.';

  @override
  String get g07Rule2 => 'დისკები ქვემოდან ზემოთ ლაგდება.';

  @override
  String get g07Rule3 =>
      'იგებს ოთხი ზედიზედ — ჰორიზონტალურად, ვერტიკალურად ან დიაგონალზე.';

  @override
  String get g07Rule4 => 'თუ დაფა ისე შეივსო, რომ ხაზი არ გამოვიდა, ფრეა.';

  @override
  String get g07Tip1 => 'შუა სვეტი ყველაზე მეტ მომგებიან ხაზში მონაწილეობს.';

  @override
  String get g07Tip2 => 'ეძებე სვლა, რომელიც ერთდროულად ორ საფრთხეს ქმნის.';

  @override
  String get g07FourInRow => 'ოთხი ზედიზედ.';

  @override
  String get g07AiWins => 'AI-მ მოიგო';

  @override
  String get g07TryCentre => 'შემდეგ ჯერზე შუა სვეტი სცადე.';

  @override
  String get g07YourTurn => 'შენი სვლაა — შეეხე სვეტს დისკის ჩასაგდებად.';

  @override
  String g07ColumnDrop(Object col) {
    return 'სვეტი $col, შეეხე ჩასაგდებად';
  }

  @override
  String g07ColumnFull(Object col) {
    return 'სვეტი $col, სავსეა';
  }

  @override
  String get g08Objective => 'შეავსე უჯრები, რომლებიც დამალულ ნახატს ქმნის.';

  @override
  String get g08Rule1 =>
      'რიგთან ან სვეტთან მყოფი რიცხვები თანმიმდევრობით აჩვენებს შევსებული უჯრების ჯგუფებს.';

  @override
  String get g08Rule2 =>
      '„3 1“ ნიშნავს: სამი შევსებული, მინიმუმ ერთი შუალედი, შემდეგ ერთი შევსებული.';

  @override
  String get g08Rule3 => 'შეეხე უჯრას შესავსებად; კიდევ შეეხე გასასუფთავებლად.';

  @override
  String get g08Rule4 =>
      'ჯვრის რეჟიმით მონიშნე უჯრები, რომლებიც ნამდვილად ცარიელია.';

  @override
  String get g08Rule5 => 'მითითება მკრთალდება, როცა ხაზი მას ემთხვევა.';

  @override
  String get g08Tip1 =>
      'დაიწყე ყველაზე გრძელი მითითებებით — მათ ყველაზე ცოტა შესაძლო ადგილი აქვთ.';

  @override
  String get g08Tip2 =>
      'ყოველი თავსატეხი ლოგიკით იხსნება; გამოცნობა არასდროს გჭირდება.';

  @override
  String get g08ClearMarks => 'ნიშნების წაშლა';

  @override
  String get g08Left => 'დარჩა';

  @override
  String get g08Complete => 'ნახატი მზადაა!';

  @override
  String get g08NoMistakes => 'ამოხსნილია უშეცდომოდ.';

  @override
  String g08MistakesAlongTheWay(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'გზად $count შეცდომა.',
      one: 'გზად $count შეცდომა.',
    );
    return '$_temp0';
  }

  @override
  String get g08Fill => 'შევსება';

  @override
  String get g08Cross => 'ჯვარი';

  @override
  String get g08Filled => 'შევსებული';

  @override
  String get g08Crossed => 'გადახაზული';

  @override
  String get g09Objective => 'გამოიცანი დამალული ხუთასოიანი სიტყვა ექვს ცდაში.';

  @override
  String get g09Rule1 =>
      'აკრიფე ხუთასოიანი სიტყვა და გასაგზავნად დააჭირე Enter-ს.';

  @override
  String get g09Rule2 =>
      'მწვანე ფილა ნიშნავს, რომ ასო სწორია და სწორ ადგილასაა.';

  @override
  String get g09Rule3 =>
      'ყვითელი ფილა ნიშნავს, რომ ასო სიტყვაშია, ოღონდ სხვა ადგილას.';

  @override
  String get g09Rule4 =>
      'ნაცრისფერი ფილა ნიშნავს, რომ ასო სიტყვაში საერთოდ არ არის.';

  @override
  String get g09Rule5 =>
      'კლავიატურა ფერადდება, რაც უფრო მეტს იგებ თითოეულ ასოზე.';

  @override
  String get g09Rule6 =>
      'რთული რეჟიმი (ალი, პირველ ცდამდე): ყველა ნაჩვენები მინიშნება უნდა გამოიყენო — მწვანე ასოები ადგილზე რჩება, ყვითელი კი უნდა იყოს სიტყვაში.';

  @override
  String get g09Tip1 =>
      'დაიწყე ხმოვნებითა და ხშირი თანხმოვნებით მდიდარი სიტყვით.';

  @override
  String get g09Tip2 =>
      'გამეორებულ ასოს მხოლოდ იმდენი ნიშანი აქვს, რამდენჯერაც პასუხშია.';

  @override
  String get g09HardOn => 'რთული რეჟიმი: გახსნილი მინიშნებები სავალდებულოა';

  @override
  String get g09HardOff => 'რთული რეჟიმი გამორთულია';

  @override
  String get g09TooShort => 'ასოები არ კმარა';

  @override
  String get g09NotAWord => 'ასეთი სიტყვა სიაში არაა';

  @override
  String get g09RoundOver => 'რაუნდი დასრულდა';

  @override
  String get g09UseHints => 'გამოიყენე მინიშნებები';

  @override
  String g09MustPlace(Object position, Object letter) {
    return 'ასო $position უნდა იყოს $letter.';
  }

  @override
  String g09MustContain(Object letter) {
    return 'სიტყვაში უნდა იყოს $letter.';
  }

  @override
  String g09SolvedIn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ამოხსნილია $count ცდაში',
      one: 'ამოხსნილია $count ცდაში',
    );
    return '$_temp0';
  }

  @override
  String g09StreakValue(Object count) {
    return 'სერია: $count';
  }

  @override
  String get g09NextWord => 'შემდეგი სიტყვა';

  @override
  String g09WordWas(Object word) {
    return 'სიტყვა იყო $word';
  }

  @override
  String get g09StreakReset => 'შენი სერია განულდა.';

  @override
  String get g09TryAnother => 'სხვა სცადე';

  @override
  String get g09HardModeOnTooltip => 'რთული რეჟიმი ჩართულია';

  @override
  String get g09HardModeTooltip => 'რთული რეჟიმი (პირველ ცდამდე)';

  @override
  String get g09Tries => 'ცდები';

  @override
  String get g09Correct => 'სწორია';

  @override
  String get g09WrongPlace => 'სხვა ადგილას';

  @override
  String get g09NotInWord => 'სიტყვაში არაა';

  @override
  String get g09NotSubmitted => 'არ გაგზავნილა';

  @override
  String get g09Enter => 'ENTER';

  @override
  String get g10Objective => 'ჩააქრე ყველა ნათურა.';

  @override
  String get g10Rule1 =>
      'ნათურაზე შეხება გადართავს მას და მის გვერდით მყოფ ოთხს.';

  @override
  String get g10Rule2 => 'დიაგონალურ მეზობლებზე ეს არ მოქმედებს.';

  @override
  String get g10Rule3 => 'ერთ ნათურაზე ორჯერ დაჭერა ერთმანეთს აბათილებს.';

  @override
  String get g10Rule4 => 'ყოველი დარიგებული თავსატეხი ამოხსნადია.';

  @override
  String get g10Tip1 =>
      'იმოძრავე ზემოდან ქვემოთ: გაწმინდე ზედა რიგი, შემდეგ გამოიყენე მის ქვემოთ მდებარე.';

  @override
  String get g10Tip2 =>
      'თანმიმდევრობას მნიშვნელობა არ აქვს — მხოლოდ რომელ ნათურებს აჭერ და რამდენჯერ.';

  @override
  String get g10Lit => 'ანთია';

  @override
  String g10AllOut(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ყველა ნათურა ჩაქრა $count სვლაში',
      one: 'ყველა ნათურა ჩაქრა $count სვლაში',
    );
    return '$_temp0';
  }

  @override
  String get g10Footer => 'შეეხე ნათურას მისი და მეზობლების გადასართავად.';

  @override
  String get g10On => 'ანთია';

  @override
  String get g10Off => 'ჩამქრალი';

  @override
  String get commonColorBlue => 'ლურჯი';

  @override
  String get commonColorYellow => 'ყვითელი';

  @override
  String get commonColorGreen => 'მწვანე';

  @override
  String get commonColorRed => 'წითელი';

  @override
  String get commonColorPurple => 'იისფერი';

  @override
  String get commonColorCyan => 'ცისფერი';

  @override
  String get commonColorPink => 'ვარდისფერი';

  @override
  String get commonColorOrange => 'ნარინჯისფერი';

  @override
  String get commonColorLime => 'სალათისფერი';

  @override
  String get commonColorNavy => 'მუქი ლურჯი';

  @override
  String get commonNormal => 'საშუალო';

  @override
  String get commonUndo => 'დაბრუნება';

  @override
  String get commonRestart => 'თავიდან';

  @override
  String get commonNewPuzzle => 'ახალი თავსატეხი';

  @override
  String get commonNextPuzzle => 'შემდეგი თავსატეხი';

  @override
  String get commonNextLevel => 'შემდეგი დონე';

  @override
  String get commonPlayAgain => 'კიდევ თამაში';

  @override
  String get commonChooseLevel => 'აირჩიე დონე';

  @override
  String get commonPairs => 'წყვილი';

  @override
  String get commonFound => 'ნაპოვნი';

  @override
  String get commonWins => 'მოგება';

  @override
  String commonBestTime(Object time) {
    return 'საუკეთესო დრო: $time';
  }

  @override
  String get commonOutOfMoves => 'სვლები ამოიწურა';

  @override
  String get commonDirUp => 'ზემოთ';

  @override
  String get commonDirDown => 'ქვემოთ';

  @override
  String get commonDirLeft => 'მარცხნივ';

  @override
  String get commonDirRight => 'მარჯვნივ';

  @override
  String get g11Objective => 'ათ ცდაში გამოიცანი დამალული ოთხფერიანი კოდი.';

  @override
  String get g11Rule1 =>
      'შეეხე ბუდეს მის ასარჩევად, შემდეგ კი ფერს მის ჩასასმელად.';

  @override
  String get g11Rule2 => 'გაგზავნე, როცა ოთხივე ბუდე შევსებულია.';

  @override
  String get g11Rule3 => 'სავსე კოჭა ნიშნავს: ფერი სწორია და სწორ ადგილასაა.';

  @override
  String get g11Rule4 => 'ღრუ კოჭა ნიშნავს: ფერი სწორია, მაგრამ სხვა ადგილას.';

  @override
  String get g11Rule5 => 'კოჭების მდებარეობა არ გეუბნება, რომელ ბუდეს ეხება.';

  @override
  String get g11Tip1 =>
      'ჯერ შეამოწმე, რომელი ფერებია კოდში, შემდეგ კი დაალაგე.';

  @override
  String get g11Tip2 =>
      'მინიშნება შეავსებს ცდას, რომელიც ყველაფერს შეესაბამება, რაც უკვე იცი.';

  @override
  String g11LevelOption(Object level, Object colors) {
    return '$level · $colors ფერი';
  }

  @override
  String get g11SuggestGuess => 'შემომთავაზე ცდა';

  @override
  String get g11Tries => 'ცდები';

  @override
  String g11Cracked(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'გატეხილია $count ცდაში',
      one: 'გატეხილია $count ცდაში',
    );
    return '$_temp0';
  }

  @override
  String get g11OutOfGuesses => 'ცდები ამოიწურა';

  @override
  String g11CodeWas(Object code) {
    return 'კოდი იყო $code.';
  }

  @override
  String get g11EmptySlot => 'ცარიელი ბუდე';

  @override
  String get g11FilledSlot => 'შევსებული ბუდე';

  @override
  String g11Feedback(Object exact, Object misplaced) {
    return 'ზუსტი: $exact, სხვა ადგილას: $misplaced';
  }

  @override
  String get g11Submit => 'ცდის გაგზავნა';

  @override
  String get g12Objective =>
      'მთელი დაფა ერთ ფერად შეღებე, სანამ სვლები ამოიწურება.';

  @override
  String get g12Rule1 => 'შენი არე ზედა მარცხენა კუთხიდან იწყება.';

  @override
  String get g12Rule2 => 'აირჩიე ფერი და მთელი შენი არე გადაიღებება.';

  @override
  String get g12Rule3 => 'ამ ფერის მომიჯნავე უჯრები შენს არეს შეუერთდება.';

  @override
  String get g12Rule4 =>
      'უჯრები ერთდება მხოლოდ ზემოთ, ქვემოთ, მარცხნივ და მარჯვნივ — არასდროს დიაგონალზე.';

  @override
  String get g12Tip1 => 'ყოველ ფერზე ჩანს, რამდენ უჯრას მოგიპოვებს.';

  @override
  String get g12Tip2 =>
      'ყველაზე დიდი მყისიერი მოგება ყოველთვის საუკეთესო სვლა არ არის.';

  @override
  String get g12PlayBestMove => 'საუკეთესო სვლა';

  @override
  String get g12Claimed => 'დაპყრობილი';

  @override
  String g12Flooded(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'დაფა შეიღება $count სვლაში',
      one: 'დაფა შეიღება $count სვლაში',
    );
    return '$_temp0';
  }

  @override
  String g12ToSpare(Object count) {
    return 'მარაგში დარჩა $count.';
  }

  @override
  String g12ClaimedPercent(Object percent) {
    return 'დაპყრობილია $percent%.';
  }

  @override
  String get g12CurrentColour => 'მიმდინარე ფერი';

  @override
  String g12Gains(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'მოგიტანს $count უჯრას',
      one: 'მოგიტანს $count უჯრას',
    );
    return '$_temp0';
  }

  @override
  String get g13Objective =>
      'შეაერთე ერთნაირი წერტილების ყოველი წყვილი და შეავსე ყველა უჯრა.';

  @override
  String get g13Rule1 =>
      'მილის გასაყვანად ერთი წერტილიდან მის წყვილამდე გადაატარე თითი.';

  @override
  String get g13Rule2 => 'მილები არ იკვეთება — სხვა მილზე გავლა მას წყვეტს.';

  @override
  String get g13Rule3 =>
      'მილის ნაწილის დასაბრუნებლად მასზე უკან გადაატარე თითი.';

  @override
  String get g13Rule4 =>
      'თავსატეხი ამოხსნილია მხოლოდ მაშინ, როცა ყველა უჯრა დაფარულია.';

  @override
  String get g13Tip1 =>
      'დაიწყე კუთხეებსა და კიდეებზე მყოფი წერტილებით — მათ ნაკლები გზა აქვთ.';

  @override
  String get g13Tip2 =>
      'თუ უჯრამდე მხოლოდ ერთი ფერი აღწევს, ამ ფერმა უნდა გამოიყენოს ის.';

  @override
  String get g13ClearAll => 'ყველა მილის წაშლა';

  @override
  String get g13Filled => 'შევსებული';

  @override
  String get g13Won => 'ყველა მილი შეერთდა';

  @override
  String g13WonDetail(Object count) {
    return 'დაფა შეივსო $count ფერით.';
  }

  @override
  String get g13Hint => 'გადაატარე თითი წერტილიდან მის წყვილამდე.';

  @override
  String get g14Objective => 'მიაწექი ყველა ყუთი მონიშნულ სამიზნე უჯრებზე.';

  @override
  String get g14Rule1 => 'სასიარულოდ გადაუსვი თითი ან გამოიყენე ისრები.';

  @override
  String get g14Rule2 => 'თუ ყუთს მიადგები, ის ერთი უჯრით გადაიწევს.';

  @override
  String get g14Rule3 =>
      'შეგიძლია მხოლოდ მიაწვე, არასდროს მოქაჩო, და ერთდროულად მხოლოდ ერთ ყუთს.';

  @override
  String get g14Rule4 =>
      'ყუთი, რომელსაც ორ მომიჯნავე მხარეს კედელი აქვს, ვეღარასდროს დაიძვრება.';

  @override
  String get g14Tip1 => 'კუთხეში შეგდებული ყუთი იჭედება; თამაში გაგაფრთხილებს.';

  @override
  String get g14Tip2 =>
      'თამამად დააბრუნე სვლები — წინასწარ დაგეგმვა გამოცნობას სჯობს.';

  @override
  String g14Complete(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'დონე დასრულდა $count სვლაში',
      one: 'დონე დასრულდა $count სვლაში',
    );
    return '$_temp0';
  }

  @override
  String g14Pushes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count მიწოლა.',
      one: '$count მიწოლა.',
    );
    return '$_temp0';
  }

  @override
  String get g14Stuck => 'ყუთი კუთხეში გაიჭედა';

  @override
  String get g14StuckDetail => 'დააბრუნე სვლა ან დაიწყე დონე თავიდან.';

  @override
  String get g14Boxes => 'ყუთები';

  @override
  String get g14Done => 'მზადაა';

  @override
  String get g14Wall => 'კედელი';

  @override
  String get g14You => 'შენ';

  @override
  String get g14YouOnGoal => 'შენ, სამიზნეზე';

  @override
  String get g14Box => 'ყუთი';

  @override
  String get g14BoxOnGoal => 'ყუთი სამიზნეზე';

  @override
  String get g14Goal => 'სამიზნე';

  @override
  String get g14Floor => 'იატაკი';

  @override
  String get g14LevelFirstSteps => 'პირველი ნაბიჯები';

  @override
  String get g14LevelTwoBoxes => 'ორი ყუთი';

  @override
  String get g14LevelCornerStore => 'კუთხის მაღაზია';

  @override
  String get g14LevelSideBySide => 'გვერდიგვერდ';

  @override
  String get g14LevelCorridor => 'დერეფანი';

  @override
  String get g14LevelCrossing => 'გზაჯვარედინი';

  @override
  String get g14LevelThreeInARow => 'სამი რიგში';

  @override
  String get g14LevelAroundTheBlock => 'კვარტლის გარშემო';

  @override
  String get g14LevelPantry => 'საკუჭნაო';

  @override
  String get g14LevelZigZag => 'ზიგზაგი';

  @override
  String get g14LevelFourCorners => 'ოთხი კუთხე';

  @override
  String get g14LevelWarehouse => 'საწყობი';

  @override
  String get g15Objective =>
      'აბრუნე მილები ისე, რომ ყველა ფილა წყაროსთან იყოს შეერთებული.';

  @override
  String get g15Rule1 =>
      'შეეხე ფილას, რომ საათის ისრის მიმართულებით მეოთხედი ბრუნით მოტრიალდეს.';

  @override
  String get g15Rule2 => 'წყალი ზედა მარცხენა კუთხიდან მოდის.';

  @override
  String get g15Rule3 => 'წყლიანი მილები გამოყოფილია; მშრალები მკრთალი რჩება.';

  @override
  String get g15Rule4 =>
      'თავსატეხი ამოხსნილია, როცა ყველა ფილას წყალი აქვს და არცერთი მილი არ არის ღია.';

  @override
  String get g15Tip1 =>
      'იმოქმედე წყაროდან გარეთ — წყლიანი ფილა უკვე თავის ადგილზეა.';

  @override
  String get g15Tip2 =>
      'კუთხისა და კიდის ფილებს ნაკლები სწორი მდგომარეობა აქვთ.';

  @override
  String get g15FixTile => 'ერთი ფილის გასწორება';

  @override
  String get g15Turns => 'ბრუნები';

  @override
  String get g15Fed => 'წყლიანი';

  @override
  String g15Won(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ქსელი აეწყო $count ბრუნში',
      one: 'ქსელი აეწყო $count ბრუნში',
    );
    return '$_temp0';
  }

  @override
  String get g15Hint => 'შეეხე ფილას მის მოსაბრუნებლად.';

  @override
  String g15Tile(Object sides, Object state) {
    return 'ღიაა $sides, $state';
  }

  @override
  String g15SourceTile(Object sides, Object state) {
    return 'წყარო, ღიაა $sides, $state';
  }

  @override
  String get g15Flowing => 'წყლიანი';

  @override
  String get g15Dry => 'მშრალი';

  @override
  String get g16Objective =>
      'გაიმეორე ფერების თანმიმდევრობა. ყოველ რაუნდში ის ერთით იზრდება.';

  @override
  String get g16Rule1 => 'უყურე, როგორი თანმიმდევრობით ინთება ღილაკები.';

  @override
  String get g16Rule2 => 'შეეხე მათ იმავე თანმიმდევრობით.';

  @override
  String get g16Rule3 => 'ერთი არასწორი ღილაკი თამაშს ამთავრებს.';

  @override
  String get g16Rule4 => 'ყოველ ხუთ რაუნდში თანმიმდევრობა ჩქარდება.';

  @override
  String get g16Tip1 =>
      'ფერები ხმამაღლა თქვი — ნათქვამი ნანახზე ადვილად დასამახსოვრებელია.';

  @override
  String get g16Tip2 =>
      'გრძელი თანმიმდევრობა წყვილებად დაყავი და სიის დაზეპირებას ნუ ცდილობ.';

  @override
  String get g16PressStart => 'დასაწყებად დააჭირე დაწყებას';

  @override
  String get g16Watch => 'უყურე თანმიმდევრობას…';

  @override
  String g16YourTurn(Object count) {
    return 'შენი ჯერია — დარჩა $count';
  }

  @override
  String g16Reached(Object level) {
    return 'მიაღწიე $level დონეს';
  }

  @override
  String g16Lit(Object color) {
    return '$color, ანთებული';
  }

  @override
  String get g17Objective => 'იპოვე ყველა წყვილი რაც შეიძლება ცოტა სვლაში.';

  @override
  String get g17Rule1 => 'შეეხე კარტს მის გადმოსაბრუნებლად.';

  @override
  String get g17Rule2 => 'გადმოაბრუნე ორი კარტი: თუ ემთხვევა, ღია რჩება.';

  @override
  String get g17Rule3 => 'თუ არ ემთხვევა, ორივე ისევ იხურება.';

  @override
  String get g17Rule4 => 'ერთი სვლა ორი კარტის გადმობრუნებაა.';

  @override
  String get g17Tip1 =>
      'იმუშავე კუთხე-კუთხე — ადგილის დამახსოვრება სიმბოლოსაზე ადვილია.';

  @override
  String get g17Tip2 => 'ახალი კარტის გახსნისას თქვი, რა არის და სად დევს.';

  @override
  String g17Won(num count, Object time) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ყველა წყვილი ნაპოვნია $count სვლაში · $time',
      one: 'ყველა წყვილი ნაპოვნია $count სვლაში · $time',
    );
    return '$_temp0';
  }

  @override
  String get g17NewDeal => 'ახალი დარიგება';

  @override
  String get g17Hint => 'შეეხე ორ კარტს წყვილის საპოვნელად.';

  @override
  String get g17Matched => 'ნაპოვნი';

  @override
  String get g17FaceUp => 'ღია';

  @override
  String get g17FaceDown => 'დახურული';

  @override
  String g17Card(Object number, Object state) {
    return 'კარტი $number, $state';
  }

  @override
  String g17CardSymbol(Object number, Object state, Object symbol) {
    return 'კარტი $number, $state, სიმბოლო $symbol';
  }

  @override
  String get g18Objective =>
      'ჩაძირე მტრის ხუთივე ხომალდი, სანამ კომპიუტერი შენსას ჩაძირავს.';

  @override
  String get g18Rule1 => 'სასროლად შეეხე მტრის ბადის უჯრას.';

  @override
  String get g18Rule2 => 'წითელი უჯრა მოხვედრაა, მკრთალი წერტილი — აცდენა.';

  @override
  String get g18Rule3 => 'ხომალდების სიგრძე 5, 4, 3, 3 და 2 უჯრაა.';

  @override
  String get g18Rule4 =>
      'კომპიუტერი ყოველი შენი გასროლის შემდეგ გპასუხობს. მენიუში აირჩიე, რამდენად ზუსტად უმიზნებს: ადვილი შემთხვევით ისვრის, საშუალო მოხვედრის ირგვლივ ეძებს, რთული კი უმიზნებს იქ, სადაც შენი ხომალდები შეიძლება ისევ იყოს.';

  @override
  String get g18Tip1 =>
      'ისროლე დიაგონალური ბადით — ვერცერთი ხომალდი ვერ დაემალება.';

  @override
  String get g18Tip2 =>
      'მოხვედრის შემდეგ გაჰყევი რიგსა და სვეტს, რომ დანარჩენი იპოვო.';

  @override
  String get g18FirstShot => 'ისროლე პირველად.';

  @override
  String get g18YouSank => 'მტრის ხომალდი ჩაძირე!';

  @override
  String get g18Hit => 'მოარტყი!';

  @override
  String get g18Miss => 'აცდა.';

  @override
  String g18TheySank(Object event) {
    return '$event მათ შენი ერთი ხომალდი ჩაძირეს.';
  }

  @override
  String get g18Opponent => 'მეტოქე';

  @override
  String get g18AiEasy => 'ადვილი — შემთხვევით ისვრის';

  @override
  String get g18AiNormal => 'საშუალო — მოხვედრის შემდეგ ეძებს';

  @override
  String get g18AiHard => 'რთული — ხომალდებს უმიზნებს';

  @override
  String get g18Shots => 'გასროლა';

  @override
  String get g18Enemy => 'მტერი';

  @override
  String get g18Yours => 'შენი';

  @override
  String g18Won(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'მტრის ფლოტი განადგურდა $count გასროლაში',
      one: 'მტრის ფლოტი განადგურდა $count გასროლაში',
    );
    return '$_temp0';
  }

  @override
  String get g18Lost => 'შენი ფლოტი ჩაიძირა';

  @override
  String get g18NewBattle => 'ახალი ბრძოლა';

  @override
  String get g18EnemyWaters => 'მტრის წყლები';

  @override
  String get g18TapToFire => 'შეეხე სასროლად';

  @override
  String get g18YourFleet => 'შენი ფლოტი';

  @override
  String get g18IncomingFire => 'მტრის ცეცხლი';

  @override
  String get g18HitCell => 'მოხვედრა';

  @override
  String g18HitSunk(Object ship) {
    return 'მოხვედრა, $ship ჩაიძირა';
  }

  @override
  String get g18MissCell => 'აცდენა';

  @override
  String get g18Unknown => 'უცნობი';

  @override
  String get g18Carrier => 'ავიამზიდი';

  @override
  String get g18Battleship => 'ლინკორი';

  @override
  String get g18Cruiser => 'კრეისერი';

  @override
  String get g18Submarine => 'წყალქვეშა ნავი';

  @override
  String get g18Destroyer => 'ნაღმოსანი';

  @override
  String get g19Objective => 'გამოიცანი დამალული სიტყვა ასო-ასო.';

  @override
  String get g19Rule1 => 'შეეხე ასოს მის გამოსაცნობად.';

  @override
  String get g19Rule2 => 'სწორი ასოები ყველგან იხსნება, სადაც გვხვდება.';

  @override
  String get g19Rule3 => 'ყოველი არასწორი ასო ფიგურის ახალ ნაწილს ხატავს.';

  @override
  String get g19Rule4 => 'ექვსი არასწორი ცდა და რაუნდი წაგებულია.';

  @override
  String get g19Tip1 => 'დაიწყე ხმოვნებით — ყველა სიტყვას აქვს მინიმუმ ერთი.';

  @override
  String get g19Tip2 =>
      'კატეგორია ნამდვილი მინიშნებაა; გამოიყენე ის ძებნის შესავიწროებლად.';

  @override
  String get g19WordLength => 'სიტყვის სიგრძე';

  @override
  String get g19AnyLength => 'ნებისმიერი';

  @override
  String get g19Easy => 'ადვილი — 8 ასო ან მეტი';

  @override
  String get g19Medium => 'საშუალო — 7 ასო';

  @override
  String get g19Hard => 'რთული — 6 ასო ან ნაკლები';

  @override
  String get g19Lives => 'ცდა';

  @override
  String g19YouGot(Object word) {
    return 'გამოიცანი „$word“';
  }

  @override
  String g19WordWas(Object word) {
    return 'სიტყვა იყო „$word“';
  }

  @override
  String get g19NextWord => 'შემდეგი სიტყვა';

  @override
  String g19WordLabel(Object letters) {
    return 'სიტყვა: $letters';
  }

  @override
  String get g19Blank => 'ცარიელი';

  @override
  String get g19NotTried => 'არ გისინჯავს';

  @override
  String get g19Correct => 'სწორია';

  @override
  String get g19Wrong => 'არასწორია';

  @override
  String g19WrongGuesses(Object count, Object max) {
    return 'არასწორი ცდები: $count, სულ $max';
  }

  @override
  String get g19TopicAnimals => 'ცხოველი';

  @override
  String get g19TopicFood => 'საჭმელ-სასმელი';

  @override
  String get g19TopicPlaces => 'ადგილი';

  @override
  String get g19TopicScience => 'მეცნიერება';

  @override
  String get g19TopicSport => 'სპორტი და თამაში';

  @override
  String get g19TopicArt => 'მუსიკა და ხელოვნება';

  @override
  String get g19TopicEveryday => 'ყოველდღიური';

  @override
  String get g20Objective => 'იპოვე ასოების ბადეში ყველა დამალული სიტყვა.';

  @override
  String get g20Rule1 =>
      'სიტყვები ნებისმიერი მიმართულებით იწერება, უკუღმა და დიაგონალზეც — გარდა ადვილი დონისა, სადაც მხოლოდ მარცხნიდან მარჯვნივ ან ზემოდან ქვემოთ იკითხება.';

  @override
  String get g20Rule2 =>
      'მენიუდან აირჩიე ადვილი (10×10), საშუალო (12×12) ან რთული (14×14).';

  @override
  String get g20Rule3 =>
      'სიტყვის მოსანიშნად გადაატარე თითი პირველი ასოდან ბოლომდე.';

  @override
  String get g20Rule4 => 'ნაპოვნი სიტყვები გამოიყოფა და სიაში გადაიხაზება.';

  @override
  String get g20Rule5 => 'თავსატეხი დასრულებულია, როცა ყველა სიტყვა ნაპოვნია.';

  @override
  String get g20Tip1 =>
      'ჯერ იშვიათი ასოები მოძებნე — ისინი ძებნას სწრაფად ავიწროებს.';

  @override
  String get g20Tip2 =>
      'შეამოწმე დიაგონალები; მათი გამოტოვება ყველაზე ადვილია.';

  @override
  String g20LevelOption(Object level, Object size, Object count) {
    return '$level — $size×$size, $count სიტყვა';
  }

  @override
  String g20LevelOptionForwards(Object level, Object size, Object count) {
    return '$level — $size×$size, $count სიტყვა, მხოლოდ წინ';
  }

  @override
  String g20Won(Object time) {
    return 'ყველა სიტყვა ნაპოვნია: $time';
  }

  @override
  String g20LetterFound(Object letter) {
    return '$letter, ნაპოვნი';
  }

  @override
  String get commonConflict => 'კონფლიქტი';

  @override
  String commonDigit(Object digit) {
    return 'ციფრი $digit';
  }

  @override
  String get commonNewBoard => 'ახალი დაფა';

  @override
  String get commonNeeded => 'საჭიროა';

  @override
  String get commonFilled => 'შევსებული';

  @override
  String get commonUndecided => 'გაურკვეველი';

  @override
  String get commonCrossed => 'გადახაზული';

  @override
  String get commonTarget => 'სამიზნე';

  @override
  String get g22Objective =>
      'ასრიალე ფილები, სანამ 1-დან 8-მდე არ დალაგდება და ცარიელი ადგილი ბოლოში არ იქნება.';

  @override
  String get g22Rule1 =>
      'შეეხე ცარიელი ადგილის გვერდით მყოფ ფილას, რომ შიგ შესრიალდეს.';

  @override
  String get g22Rule2 =>
      'რიგში ან სვეტში უფრო შორს მყოფი ფილები ჯგუფად სრიალებს.';

  @override
  String get g22Rule3 => 'ყოველი დარიგება გარანტირებულად ამოხსნადია.';

  @override
  String get g22Tip1 =>
      'ჯერ ზედა რიგი დაასრულე, შემდეგ მარცხენა სვეტი — დანარჩენი 2×2 თავსატეხია.';

  @override
  String get g22Tip2 =>
      'მიზანი გიჩვენებს საწყისი დაფიდან შესაძლო სვლების მინიმუმს.';

  @override
  String get g22Perfect => 'იდეალურია — ამოხსნილია სვლების მინიმუმით';

  @override
  String g22Solved(num count, Object best) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ამოხსნილია $count სვლაში (შესაძლო მინიმუმი $best)',
      one: 'ამოხსნილია $count სვლაში (შესაძლო მინიმუმი $best)',
    );
    return '$_temp0';
  }

  @override
  String get g22Hint => 'შეეხე ცარიელ ადგილთან მყოფ ფილას გასასრიალებლად.';

  @override
  String get g22Gap => 'ცარიელი';

  @override
  String g22Tile(Object value, Object row, Object col) {
    return 'ფილა $value, რიგი $row, სვეტი $col';
  }

  @override
  String get g22InPlace => 'ადგილზე';

  @override
  String get g22CanMove => 'გადადის';

  @override
  String get g23Objective =>
      'შეავსე ყველა თეთრი უჯრა 1–9-ით ისე, რომ ყოველი ჯგუფის ჯამი მითითებას ემთხვეოდეს.';

  @override
  String get g23Rule1 =>
      'დიაგონალის ზემოთ მდებარე რიცხვი მარჯვნივ მყოფი ჯგუფის ჯამია.';

  @override
  String get g23Rule2 =>
      'დიაგონალის ქვემოთ მდებარე რიცხვი ქვემოთ მყოფი ჯგუფის ჯამია.';

  @override
  String get g23Rule3 => 'ერთ ჯგუფში ციფრი არ უნდა გამეორდეს.';

  @override
  String get g23Rule4 => 'შეეხე უჯრას, შემდეგ ციფრს მის ჩასაწერად.';

  @override
  String get g23Tip1 =>
      'მოკლე ჯგუფები უკიდურესი ჯამებით გასაღებია: 3 ორ უჯრაში შეიძლება იყოს მხოლოდ 1 და 2.';

  @override
  String get g23Tip2 =>
      'ორი ჯგუფის საერთო უჯრა ორმაგად შეზღუდულია — დაიწყე იქიდან.';

  @override
  String get g23Reveal => 'პასუხის ჩვენება';

  @override
  String get g23Boards => 'დაფები';

  @override
  String get g23Won => 'ყველა ჯამი ემთხვევა';

  @override
  String get g23Block => 'დახურული უჯრა';

  @override
  String g23Clue(Object parts) {
    return 'მითითება: $parts';
  }

  @override
  String g23ClueDown(Object sum) {
    return 'ქვემოთ $sum';
  }

  @override
  String g23ClueAcross(Object sum) {
    return 'მარჯვნივ $sum';
  }

  @override
  String get g24Objective =>
      'გაამუქე უჯრები ისე, რომ არცერთ რიგსა და სვეტში რიცხვი არ მეორდებოდეს.';

  @override
  String get g24Rule1 =>
      'ერთი შეხება უჯრას ამუქებს, მეორე წრეს შემოხაზავს, მესამე ასუფთავებს.';

  @override
  String get g24Rule2 => 'ორ გამუქებულ უჯრას საერთო გვერდი არ უნდა ჰქონდეს.';

  @override
  String get g24Rule3 =>
      'ყველა გაუმუქებელი უჯრა ერთ დაკავშირებულ არედ უნდა რჩებოდეს.';

  @override
  String get g24Rule4 =>
      'გამუქება მხოლოდ განმეორებულ რიცხვს შეიძლება სჭირდებოდეს.';

  @override
  String get g24Tip1 => 'თუ სამი ერთნაირი რიცხვი ზედიზედაა, შუა რჩება.';

  @override
  String get g24Tip2 =>
      'წრე შენთვის ჩანიშვნაა — გამოიყენე იმ უჯრებზე, რომლებიც დარწმუნებით რჩება.';

  @override
  String get g24Repeats => 'რიგში ან სვეტში რიცხვი ისევ მეორდება.';

  @override
  String get g24Touching => 'ორი გამუქებული უჯრა ეხება ერთმანეთს.';

  @override
  String get g24NotRepeat => 'გამუქებული უჯრა განმეორებული არ იყო.';

  @override
  String get g24Split => 'გაუმუქებელი უჯრები ცალკე არეებადაა გაყოფილი.';

  @override
  String get g24ShadeOne => 'ერთი უჯრის გამუქება';

  @override
  String get g24Shaded => 'გამუქებული';

  @override
  String get g24Won => 'ყველა რიგი და სვეტი სუფთაა';

  @override
  String get g24Hint => 'შეეხე უჯრას მის გასამუქებლად.';

  @override
  String get commonShaded => 'გამუქებული';

  @override
  String get g24CircledState => 'შემოხაზული';

  @override
  String get g25Objective =>
      'შეღებე ბადე ისე, რომ ყოველი რიცხვი იმ ზომის კუნძულზე იყოს, დანარჩენი კი ერთიანი ზღვა.';

  @override
  String get g25Rule1 =>
      'შეეხე უჯრას მდგომარეობის შესაცვლელად: ცარიელი → ზღვა → კუნძული → ცარიელი.';

  @override
  String get g25Rule2 => 'ყოველ კუნძულზე ზუსტად ერთი რიცხვია, მისი ზომის ტოლი.';

  @override
  String get g25Rule3 => 'კუნძულები გვერდებით ერთმანეთს არ ეხება.';

  @override
  String get g25Rule4 => 'ზღვა ერთიანია და მასში 2×2 ბლოკი არ არის.';

  @override
  String get g25Tip1 =>
      'ორ რიცხვს შორის მყოფი უჯრა ზღვაა — ორივეს ვერ მიეკუთვნება.';

  @override
  String get g25Tip2 => 'დაიწყე 1-ებით: 1-ის ყველა მეზობელი ზღვაა.';

  @override
  String get g25Pool => '2×2 ბლოკი მთლიანად ზღვაა.';

  @override
  String get g25SeaSplit => 'ზღვა ცალკე ნაწილებადაა გაყოფილი.';

  @override
  String get g25BadIsland => 'კუნძულის ზომა არასწორია.';

  @override
  String g25Undecided(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count უჯრა ჯერ გაურკვეველია.',
      one: '$count უჯრა ჯერ გაურკვეველია.',
    );
    return '$_temp0';
  }

  @override
  String get g25PaintOne => 'ერთი უჯრის შეღებვა';

  @override
  String get g25Sea => 'ზღვა';

  @override
  String get g25Left => 'დარჩა';

  @override
  String get g25Won => 'ყველა კუნძულის ზომა სწორია';

  @override
  String g25IslandOf(Object size) {
    return 'კუნძული, ზომა $size';
  }

  @override
  String get g25SeaState => 'ზღვა';

  @override
  String get g25IslandState => 'კუნძული';

  @override
  String get g26Objective => 'გაავლე ერთი ჩაკეტილი კონტური წერტილებს შორის.';

  @override
  String get g26Rule1 =>
      'შეეხე ორ წერტილს შორის: არაფერი → ხაზი → ჯვარი → არაფერი.';

  @override
  String get g26Rule2 =>
      'რიცხვი გეუბნება, უჯრის ოთხი გვერდიდან რამდენს იყენებს კონტური.';

  @override
  String get g26Rule3 => 'კონტური არასდროს იტოტება და არ კვეთს თავის თავს.';

  @override
  String get g26Rule4 =>
      'ყველა ხაზი ერთ კონტურს უნდა ქმნიდეს და არა რამდენიმეს.';

  @override
  String get g26Tip1 =>
      '0 ნიშნავს, რომ არცერთი გვერდი არ გამოიყენება — ოთხივე მაშინვე გადახაზე.';

  @override
  String get g26Tip2 =>
      'ჯვრები ისეთივე სასარგებლოა, როგორც ხაზები: გვერდის გამორიცხვა დანარჩენს ავიწროებს.';

  @override
  String get g26Start => 'შეეხე ორ წერტილს შორის ხაზის გასავლებად.';

  @override
  String get g26Branch => 'წერტილზე ორზე მეტი ხაზია.';

  @override
  String get g26WrongClue => 'რიცხვი გვერდებს არ ემთხვევა.';

  @override
  String get g26LooseEnd => 'ხაზს ღია ბოლო აქვს.';

  @override
  String get g26TwoLoops => 'ერთზე მეტი კონტურია.';

  @override
  String get g26DrawOne => 'ერთი ხაზის გავლება';

  @override
  String get g26Lines => 'ხაზი';

  @override
  String get g26Won => 'ერთი სუფთა კონტური';

  @override
  String g26EdgeAcross(Object row, Object col, Object state) {
    return 'ჰორიზონტალური გვერდი, რიგი $row, სვეტი $col, $state';
  }

  @override
  String g26EdgeDown(Object row, Object col, Object state) {
    return 'ვერტიკალური გვერდი, რიგი $row, სვეტი $col, $state';
  }

  @override
  String get commonBlank => 'ცარიელი';

  @override
  String get g26Line => 'ხაზი';

  @override
  String get g27Objective =>
      'გაანათე ყველა თეთრი უჯრა ისე, რომ ორი ნათურა ერთმანეთს არ ანათებდეს.';

  @override
  String get g27Rule1 =>
      'შეეხე თეთრ უჯრას: ცარიელი → ნათურა → ჯვარი → ცარიელი.';

  @override
  String get g27Rule2 =>
      'ნათურა თავის უჯრას ანათებს და სინათლეს რიგსა და სვეტში კედლამდე აგზავნის.';

  @override
  String get g27Rule3 => 'არცერთმა ნათურამ სხვა ნათურა არ უნდა გაანათოს.';

  @override
  String get g27Rule4 =>
      'რიცხვიან კედელს ზუსტად იმდენი ნათურა უნდა ესაზღვრებოდეს.';

  @override
  String get g27Tip1 =>
      '0 გამორიცხავს მის გვერდით ოთხივე უჯრას — მაშინვე გადახაზე.';

  @override
  String get g27Tip2 =>
      '4 ოთხივეს ავსებს; კუთხეში მყოფი 3 თითქმის ისეთივე განსაზღვრულია.';

  @override
  String get g27SeeEachOther => 'ორი ნათურა ერთმანეთს ანათებს.';

  @override
  String get g27WrongClue => 'რიცხვიან კედელთან ნათურების რაოდენობა არასწორია.';

  @override
  String g27Dark(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count უჯრა ჯერ ბნელია.',
      one: '$count უჯრა ჯერ ბნელია.',
    );
    return '$_temp0';
  }

  @override
  String get g27PlaceOne => 'ერთი ნათურის დადება';

  @override
  String get g27Bulbs => 'ნათურა';

  @override
  String get g27DarkPill => 'ბნელი';

  @override
  String get g27Won => 'ყველა უჯრა განათდა';

  @override
  String get commonWall => 'კედელი';

  @override
  String g27WallNeeding(Object count) {
    return 'კედელი, სჭირდება $count';
  }

  @override
  String get g27Lit => 'ნათელი';

  @override
  String get g27DarkState => 'ბნელი';

  @override
  String get g27Bulb => 'ნათურა';

  @override
  String get g28Objective =>
      'გაშალე ყოველი ხის გვერდით ერთი კარავი ისე, რომ რიგებისა და სვეტების რაოდენობა ემთხვეოდეს.';

  @override
  String get g28Rule1 => 'შეეხე უჯრას: ცარიელი → კარავი → ბალახი → ცარიელი.';

  @override
  String get g28Rule2 =>
      'ყოველი კარავი ერთ ხეს უწყვილდება, რომელიც პირდაპირ ზემოთ, ქვემოთ, მარცხნივ ან მარჯვნივაა.';

  @override
  String get g28Rule3 => 'ორი კარავი არ უნდა ეხებოდეს ერთმანეთს, კუთხითაც კი.';

  @override
  String get g28Rule4 =>
      'რიცხვები გეუბნება, რამდენი კარავია ამ რიგში ან სვეტში.';

  @override
  String get g28Tip1 =>
      '0-ით აღნიშნული რიგი ან სვეტი მაშინვე ბალახით შეგიძლია შეავსო.';

  @override
  String get g28Tip2 =>
      'ხე, რომელსაც მხოლოდ ერთი თავისუფალი მეზობელი აქვს, კარავს იქ აიძულებს.';

  @override
  String get g28Touching => 'ორი კარავი ეხება ერთმანეთს.';

  @override
  String get g28NoPairing => 'კარვები ხეებს ვერ უწყვილდება.';

  @override
  String get g28WrongCount => 'რიგის ან სვეტის რაოდენობა არ ემთხვევა.';

  @override
  String g28Left(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'გასაშლელია კიდევ $count კარავი.',
      one: 'გასაშლელია კიდევ $count კარავი.',
    );
    return '$_temp0';
  }

  @override
  String get g28PitchOne => 'ერთი კარვის გაშლა';

  @override
  String get g28Tents => 'კარავი';

  @override
  String get g28Trees => 'ხე';

  @override
  String get g28Won => 'ყველა ხეს თავისი კარავი აქვს';

  @override
  String g28ColumnNeeds(num count, Object column) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'სვეტ $column-ს სჭირდება $count კარავი',
      one: 'სვეტ $column-ს სჭირდება $count კარავი',
    );
    return '$_temp0';
  }

  @override
  String g28RowNeeds(num count, Object row) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'რიგ $row-ს სჭირდება $count კარავი',
      one: 'რიგ $row-ს სჭირდება $count კარავი',
    );
    return '$_temp0';
  }

  @override
  String get g28Tree => 'ხე';

  @override
  String get g28Tent => 'კარავი';

  @override
  String get g28Grass => 'ბალახი';

  @override
  String get g29Objective =>
      'შეავსე უჯრები ისე, რომ ყოველი რიგი და სვეტი თავის მითითებას ემთხვეოდეს.';

  @override
  String get g29Rule1 => 'შეეხე უჯრას: უცნობი → შევსებული → ამოჭრილი → უცნობი.';

  @override
  String get g29Rule2 =>
      'მითითება ჩამოთვლის ამ ხაზზე შევსებული ჯგუფების სიგრძეებს თანმიმდევრობით.';

  @override
  String get g29Rule3 => 'ჯგუფებს შორის მინიმუმ ერთი ამოჭრილი უჯრაა.';

  @override
  String get g29Rule4 =>
      'ფიგურა ნაპოვნია, როცა ყველა რიგი და სვეტი სწორად იკითხება.';

  @override
  String get g29Tip1 => 'თუ მითითება ხაზის სიგრძის ტოლია, მთელი ხაზი ივსება.';

  @override
  String get g29Tip2 =>
      'უჯრის ამოჭრა შევსებასავით სასარგებლოა — ის ჯგუფებს ყოფს.';

  @override
  String get g29SettleOne => 'ერთი უჯრის გარკვევა';

  @override
  String get g29Lines => 'ხაზი';

  @override
  String get g29Won => 'ფიგურა სწორად იკითხება';

  @override
  String get g29NewShape => 'ახალი ფიგურა';

  @override
  String g29ToMatch(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'დასამთხვევია კიდევ $count ხაზი.',
      one: 'დასამთხვევია კიდევ $count ხაზი.',
    );
    return '$_temp0';
  }

  @override
  String g29ColumnClue(Object column, Object runs) {
    return 'სვეტი $column, მითითება $runs';
  }

  @override
  String g29RowClue(Object row, Object runs) {
    return 'რიგი $row, მითითება $runs';
  }

  @override
  String get g29Zero => 'ნული';

  @override
  String get g29FilledState => 'შევსებული';

  @override
  String get g29Carved => 'ამოჭრილი';

  @override
  String get g30Objective =>
      'შეავსე ბადე ისე, რომ ყოველ რიგსა და სვეტში თითო ციფრი ერთხელ იყოს და ყოველი გალია მიზანს აღწევდეს.';

  @override
  String get g30Rule1 => 'შეეხე უჯრას, შემდეგ ციფრს მის ჩასაწერად.';

  @override
  String get g30Rule2 =>
      'გალია მუქად შემოხაზული ჯგუფია; მისი წარწერა მიზანსა და მოქმედებას აჩვენებს.';

  @override
  String get g30Rule3 =>
      'გამოკლება და გაყოფა ნებისმიერი თანმიმდევრობით მუშაობს.';

  @override
  String get g30Rule4 => 'გალიაში, სადაც მხოლოდ რიცხვია, სწორედ ეს ციფრია.';

  @override
  String get g30Tip1 => 'ერთუჯრიანი გალიები საჩუქარია — ჯერ ისინი შეავსე.';

  @override
  String get g30Tip2 =>
      'ორუჯრიან გალიას დიდი ნამრავლით ჩვეულებრივ ცოტა ვარიანტი აქვს.';

  @override
  String get g30FillOne => 'ერთი უჯრის შევსება';

  @override
  String get g30Cages => 'გალია';

  @override
  String get g30Won => 'ყველა გალია სწორია';

  @override
  String g30Holds(Object target) {
    return 'ამ უჯრაშია $target.';
  }

  @override
  String g30Makes(Object target, Object count) {
    return 'ეს გალია $count უჯრით იძლევა $target.';
  }

  @override
  String g30CageAnchor(Object label) {
    return 'გალია $label';
  }

  @override
  String get commonCpu => 'CPU';

  @override
  String get commonComputerWins => 'კომპიუტერმა მოიგო.';

  @override
  String get commonComputerThinking => 'კომპიუტერი ფიქრობს…';

  @override
  String get commonDraw => 'ფრე.';

  @override
  String get commonYourTurnBlack => 'შენი სვლაა — შავებით თამაშობ.';

  @override
  String get commonWinningLine => 'მომგებიანი ხაზი';

  @override
  String get commonSelected => 'არჩეული';

  @override
  String get commonCanMoveHere => 'აქ შეიძლება გადასვლა';

  @override
  String get commonPuzzle => 'თავსატეხი';

  @override
  String get g31Objective =>
      'გაარკვიე, რომელ ციფრს ნიშნავს თითოეული ასო, რომ ჯამი გამოვიდეს.';

  @override
  String get g31Rule1 => 'შეეხე ასოს, შემდეგ ციფრს მის მისანიჭებლად.';

  @override
  String get g31Rule2 => 'ყოველ ასოს განსხვავებული ციფრი აქვს.';

  @override
  String get g31Rule3 => 'არცერთი სიტყვა ნულით არ იწყება.';

  @override
  String get g31Rule4 => 'თავსატეხი დასრულებულია, როცა შეკრება სწორია.';

  @override
  String get g31Tip1 =>
      'უფრო გრძელი პასუხის პირველი ასო თითქმის ყოველთვის 1-ია.';

  @override
  String get g31Tip2 =>
      'ჯერ ყველაზე მარჯვენა სვეტი ამოხსენი — მას გადმოტანილი არ აქვს.';

  @override
  String get g31ChoosePuzzle => 'აირჩიე თავსატეხი';

  @override
  String get g31RevealLetter => 'ერთი ასოს გახსნა';

  @override
  String get g31Letters => 'ასოები';

  @override
  String g31Solved(Object puzzle) {
    return '$puzzle — ამოხსნილია';
  }

  @override
  String g31PuzzleLabel(Object puzzle) {
    return 'თავსატეხი: $puzzle';
  }

  @override
  String get g31AssignAll => 'ჯამის შესამოწმებლად ყველა ასოს მიანიჭე ციფრი.';

  @override
  String g31Correct(Object total) {
    return '$total — სწორია';
  }

  @override
  String g31Wrong(Object total, Object target) {
    return '$total, პასუხი კი უნდა იყოს $target';
  }

  @override
  String g31Letter(Object letter) {
    return 'ასო $letter';
  }

  @override
  String get g31Unassigned => 'მიუნიჭებელი';

  @override
  String get g31InUse => 'დაკავებული';

  @override
  String get g32Objective =>
      'დაალაგე რიცხვები ისე, რომ ყველა რიგის, სვეტისა და ორივე დიაგონალის ჯამი ერთნაირი იყოს.';

  @override
  String get g32Rule1 => 'შეეხე უჯრას, შემდეგ რიცხვს მის ჩასასმელად.';

  @override
  String get g32Rule2 => 'ყოველი რიცხვი ზუსტად ერთხელ გამოიყენება.';

  @override
  String get g32Rule3 =>
      'მუქი უჯრები წინასწარაა მოცემული და ვერ გადაადგილდება.';

  @override
  String get g32Rule4 =>
      'დაფაზე უკვე მდგომი რიცხვი გადაინაცვლებს, თუ ხელახლა ჩასვამ.';

  @override
  String get g32Tip1 => '3×3 კვადრატის შუა უჯრაში ყოველთვის შუა რიცხვია, 5.';

  @override
  String get g32Tip2 => 'უკვე სავსე, მაგრამ არასწორი ხაზი წითლად გამოჩნდება.';

  @override
  String g32LevelOption(Object rows, Object cols, Object total) {
    return '$rows×$cols · ჯამი $total';
  }

  @override
  String get g32FillOne => 'ერთი უჯრის შევსება';

  @override
  String get commonPlaced => 'დადებული';

  @override
  String get g32Lines => 'ხაზი';

  @override
  String g32Won(Object total) {
    return 'ყველა ხაზის ჯამია $total';
  }

  @override
  String g32MustSum(Object total) {
    return 'ყველა ხაზის ჯამი უნდა იყოს $total.';
  }

  @override
  String get g32Given => 'მოცემული';

  @override
  String get g32LineWrong => 'ხაზი არასწორია';

  @override
  String g32Number(Object number) {
    return 'რიცხვი $number';
  }

  @override
  String get g32PlacedState => 'ჩასმული';

  @override
  String get g33Objective =>
      'გაარკვიე, რას გამოიტანს წრედი მოცემული შესასვლელებისთვის.';

  @override
  String get g33Rule1 =>
      'ყოველ რაუნდში მოცემულია შესასვლელი ბიტები. გაატარე ისინი ელემენტებში.';

  @override
  String get g33Rule2 =>
      'შემდეგ იწინასწარმეტყველე გამოსასვლელი: შეეხე 0-ს ან 1-ს.';

  @override
  String get g33Rule3 =>
      'პასუხის შემდეგ სადენები ინთება და აჩვენებს, რა მოხდა სინამდვილეში.';

  @override
  String g33Rule4(Object count) {
    return 'ზედიზედ სწორი პასუხები სერიას ქმნის. ხელით აწყობილი $count წრედის შემდეგ მოდის შემთხვევითი წრედი: ყოველ რაუნდში ახალი.';
  }

  @override
  String get g33Tip1 =>
      'იმუშავე ზემოდან ქვემოთ და ყოველ სადენს მიაწერე მნიშვნელობა.';

  @override
  String get g33Tip2 => 'NAND და NOR უბრალოდ AND და OR-ია შებრუნებული პასუხით.';

  @override
  String get g33ChooseCircuit => 'აირჩიე წრედი';

  @override
  String get g33RandomOption => 'შემთხვევითი წრედი (ყოველ რაუნდში ახალი)';

  @override
  String get g33RandomCircuit => 'შემთხვევითი წრედი';

  @override
  String g33HalfAdder(Object formula) {
    return 'ნახევარჯამელის გადატანა: $formula';
  }

  @override
  String get g33Majority => 'უმრავლესობა: ორი ან მეტი შესასვლელი 1-ია';

  @override
  String g33Correct(Object value) {
    return 'სწორია — გამოსასვლელია $value';
  }

  @override
  String g33WrongOutput(Object value, Object guess) {
    return 'გამოსასვლელია $value და არა $guess';
  }

  @override
  String get g33NextCircuit => 'შემდეგი წრედი';

  @override
  String g33Depth(num count, Object depth) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'სიღრმე $depth · $count ელემენტი',
      one: 'სიღრმე $depth · $count ელემენტი',
    );
    return '$_temp0';
  }

  @override
  String get g33Another => 'სხვა წრედი';

  @override
  String get g33NewInputs => 'ახალი შესასვლელები, იგივე წრედი';

  @override
  String g33Input(Object name, Object value) {
    return 'შესასვლელი $name, $value';
  }

  @override
  String g33Step(Object wire, Object gate, Object inputs) {
    return '$wire: $gate ($inputs)';
  }

  @override
  String g33TwoInputs(Object a, Object b) {
    return '$a და $b';
  }

  @override
  String get g33Question => 'რას გამოიტანს წრედი?';

  @override
  String g33Answer(Object value) {
    return 'პასუხი $value';
  }

  @override
  String get g33HintAnd =>
      'გამოსასვლელი 1-ია მხოლოდ მაშინ, როცა ორივე შესასვლელი 1-ია.';

  @override
  String get g33HintOr => 'გამოსასვლელი 1-ია, როცა ერთი შესასვლელი მაინც 1-ია.';

  @override
  String get g33HintNot =>
      'გამოსასვლელი A-ს შებრუნებულია. B არ არის შეერთებული.';

  @override
  String get g33HintXor => 'გამოსასვლელი 1-ია, როცა შესასვლელები განსხვავდება.';

  @override
  String get g33HintNand =>
      'გამოსასვლელი 0-ია მხოლოდ მაშინ, როცა ორივე შესასვლელი 1-ია.';

  @override
  String get g33HintAndOr => 'ჯერ პირველი ორის AND, შემდეგ შედეგის OR C-სთან.';

  @override
  String get g33HintAndBOrC => 'ჯერ ბოლო ორის OR, შემდეგ შედეგის AND A-სთან.';

  @override
  String get g33HintNotXor =>
      'ჯერ შეაბრუნე A, შემდეგ შედეგს XOR გაუკეთე B-სთან.';

  @override
  String get g33HintXorNotC => 'A და B უნდა განსხვავდებოდეს, C კი 0 უნდა იყოს.';

  @override
  String get g33HintNor => 'NOR 1-ია მხოლოდ მაშინ, როცა ორივე შესასვლელი 0-ია.';

  @override
  String get g33HintHalfAdder => 'A უნდა იყოს 1, ხოლო B და C-დან ზუსტად ერთი.';

  @override
  String get g33HintMajority =>
      'გამოსასვლელი 1-ია, როცა სამი შესასვლელიდან ორი მაინც 1-ია.';

  @override
  String get g33HintRandom =>
      'იმუშავე ერთ ელემენტზე ერთდროულად და ყოველი სადენი ჩაინიშნე.';

  @override
  String get g34Objective =>
      'აიღე საგნები გროვებიდან. ვის რგებს ბოლო საგანი, არჩეული წესი წყვეტს.';

  @override
  String get g34Rule1 => 'შენს ჯერზე აიღე ნებისმიერი რაოდენობა ერთი გროვიდან.';

  @override
  String get g34Rule2 => 'მინიმუმ ერთი უნდა აიღო.';

  @override
  String get g34Rule3 =>
      'კომპიუტერი ნიმს უშეცდომოდ თამაშობს — მოგების შანსს არ უშვებს.';

  @override
  String get g34Rule4 => 'მენიუდან აირჩიე „ბოლო იგებს“ ან „ბოლო აგებს“.';

  @override
  String get g34Tip1 =>
      'პოზიცია წაგებულია შენთვის, თუ ყველა გროვის XOR ნულის ტოლია.';

  @override
  String get g34Tip2 =>
      'ეცადე კომპიუტერს გაწონასწორებული პოზიცია დაუტოვო, ნუ აიღებ ხარბად.';

  @override
  String g34TakeFrom(Object pile) {
    return 'აიღე გროვიდან $pile.';
  }

  @override
  String g34ComputerTook(Object count, Object pile) {
    return 'კომპიუტერმა გროვიდან $pile აიღო $count.';
  }

  @override
  String get g34TapPile => 'შეეხე გროვას ასაღებად.';

  @override
  String get g34ScoringRule => 'მოგების წესი';

  @override
  String get g34Left => 'დარჩა';

  @override
  String get g34WonBanner => 'დაამარცხე უშეცდომო მოთამაშე';

  @override
  String get g34LostNormal => 'კომპიუტერმა ბოლო საგანი აიღო';

  @override
  String get g34LostMisere => 'ბოლო საგანი შენ დაგრჩა';

  @override
  String g34Pile(num count, Object pile) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'გროვა $pile, $count საგანი',
      one: 'გროვა $pile, $count საგანი',
    );
    return '$_temp0';
  }

  @override
  String g34Take(Object count) {
    return 'აიღე $count';
  }

  @override
  String get g34RuleNormal => 'ბოლო იგებს';

  @override
  String get g34RuleNormalDesc => 'მოსაგებად აიღე ბოლო საგანი.';

  @override
  String get g34RuleMisere => 'ბოლო აგებს';

  @override
  String get g34RuleMisereDesc => 'აგებს ის, ვისაც ბოლო საგნის აღება მოუწევს.';

  @override
  String get g35Objective => 'შეკარი კომპიუტერზე მეტი კვადრატი.';

  @override
  String get g35Rule1 =>
      'შეეხე ორ წერტილს შორის, რომ თითთან ყველაზე ახლო გვერდი გაავლო.';

  @override
  String get g35Rule2 =>
      'კვადრატის მეოთხე გვერდის გავლებით მას იღებ — და კიდევ ერთხელ თამაშობ.';

  @override
  String get g35Rule3 => 'თამაში მთავრდება, როცა ყველა გვერდი გავლებულია.';

  @override
  String get g35Rule4 => 'იგებს ვისაც მეტი კვადრატი აქვს.';

  @override
  String get g35Tip1 =>
      'ნუ გაავლებ კვადრატის მესამე გვერდს: ის მეტოქეს გადაეცემა.';

  @override
  String get g35Tip2 =>
      'თამაშის ბოლოს უმოკლესი ჯაჭვის გახსნა ყველაზე ცოტა კვადრატს გაჩუქებინებს.';

  @override
  String get g35YourTurn => 'შენი სვლაა — შეეხე ორ წერტილს შორის.';

  @override
  String g35Level(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ფრე: თითოს $count კვადრატი',
      one: 'ფრე: თითოს $count კვადრატი',
    );
    return '$_temp0';
  }

  @override
  String g35EdgeAcross(Object row, Object col) {
    return 'ჰორიზონტალური გვერდი, რიგი $row, სვეტი $col';
  }

  @override
  String g35EdgeDown(Object row, Object col) {
    return 'ვერტიკალური გვერდი, რიგი $row, სვეტი $col';
  }

  @override
  String get g35Drawn => 'გავლებული';

  @override
  String get g35Open => 'ღია';

  @override
  String get g36Objective => 'ჩაამწკრივე შენი ნიშნები კომპიუტერზე ადრე.';

  @override
  String get g36Rule1 => 'შენ X ხარ და ყოველთვის პირველი დადიხარ.';

  @override
  String get g36Rule2 => 'შეეხე ცარიელ უჯრას ნიშნის დასასმელად.';

  @override
  String get g36Rule3 =>
      'კლასიკურში საჭიროა სამი ზედიზედ; გომოკუში — ოთხი 5×5 დაფაზე.';

  @override
  String get g36Rule4 =>
      'ხაზი შეიძლება იყოს ჰორიზონტალური, ვერტიკალური ან დიაგონალური.';

  @override
  String get g36Tip1 =>
      '3×3-ზე კომპიუტერი უშეცდომოდ თამაშობს — საუკეთესო შედეგი ფრეა.';

  @override
  String get g36Tip2 => '3×3-ზე ცენტრის დაკავება ყველაზე ძლიერი დასაწყისია.';

  @override
  String get g36YourTurn => 'შენი სვლაა — შენ X ხარ.';

  @override
  String get g36Variant => 'ვარიანტი';

  @override
  String get g36WinDrawLoss => 'მ/ფ/წ';

  @override
  String get g36DrawBanner => 'ხაზი ვერავინ შეკრა';

  @override
  String get g36Won => 'შენ შეკარი პირველმა';

  @override
  String get g36Lost => 'კომპიუტერმა შეკრა პირველმა';

  @override
  String get g36Gomoku => 'გომოკუ 5×5';

  @override
  String get g37Objective => 'ჩაამწკრივე ხუთი შენი ქვა კომპიუტერზე ადრე.';

  @override
  String get g37Rule1 => 'შენ შავები ხარ (●) და ყოველთვის პირველი დადიხარ.';

  @override
  String get g37Rule2 => 'შეეხე გადაკვეთას ქვის დასადებად.';

  @override
  String get g37Rule3 =>
      'ხუთი ქვის ხაზი შეიძლება იყოს ჰორიზონტალური, ვერტიკალური ან დიაგონალური.';

  @override
  String get g37Rule4 => 'ქვები არასდროს იჭრება და არ იშლება.';

  @override
  String get g37Tip1 =>
      'ღია სამიანი — სამი ქვა, ორივე ბოლოში თავისუფალი ადგილით — უგულებელყოფის შემთხვევაში შეუჩერებელ ოთხიანად იქცევა.';

  @override
  String get g37Tip2 =>
      'აკვირდი ყოველი ხაზის ორივე ბოლოს; ორივე მხრიდან ჩაკეტილი რიგი ხუთამდე ვერ მიაღწევს.';

  @override
  String get g37Tip3 =>
      'დაბრუნება ერთად აუქმებს შენს სვლასა და კომპიუტერის პასუხს.';

  @override
  String get g37Full => 'დაფა სავსეა — ფრე.';

  @override
  String get g37WinLoss => 'მ/წ';

  @override
  String get g37DrawBanner => 'ხუთი ვერცერთმა შეკრა';

  @override
  String get g37Won => 'ხუთი ზედიზედ';

  @override
  String get g37Lost => 'კომპიუტერმა შეკრა ხუთი';

  @override
  String get g37BlackStone => 'შავი ქვა';

  @override
  String get g37WhiteStone => 'თეთრი ქვა';

  @override
  String get g38Objective =>
      'თამაშის ბოლოს დაფაზე კომპიუტერზე მეტი დისკი გქონდეს.';

  @override
  String get g38Rule1 => 'შენ შავები ხარ (●) და ყოველთვის პირველი დადიხარ.';

  @override
  String get g38Rule2 =>
      'სვლამ კომპიუტერის დისკების ხაზი უნდა მოაქციოს შენს დადებულ და შენს სხვა დისკს შორის.';

  @override
  String get g38Rule3 =>
      'ყოველი მოქცეული დისკი შენს ფერზე გადაბრუნდება, ყველა მიმართულებით ერთდროულად.';

  @override
  String get g38Rule4 =>
      'თუ დასაშვები სვლა არ გაქვს, ტოვებ სვლას და მეტოქე კიდევ თამაშობს.';

  @override
  String get g38Rule5 => 'თამაში მთავრდება, როცა ვერცერთი მხარე ვერ დადის.';

  @override
  String get g38Tip1 =>
      'კუთხეები ვეღარასდროს გადაბრუნდება — ისინი დაფაზე ყველაზე ძლიერი უჯრებია.';

  @override
  String get g38Tip2 =>
      'მოერიდე ცარიელი კუთხის მეზობელ უჯრებს; ისინი ხშირად მას მეტოქეს უთმობს.';

  @override
  String get g38Tip3 =>
      'თავიდან დიდი უპირატესობა მახეა. შუა თამაშში ნაკლები დისკი ხშირად მოგვიანებით მეტ არჩევანს ნიშნავს.';

  @override
  String g38DrawEach(Object count) {
    return 'ფრე — თითოს $count.';
  }

  @override
  String g38YouWin(Object you, Object cpu) {
    return 'შენ მოიგე $you–$cpu.';
  }

  @override
  String g38ComputerWins(Object cpu, Object you) {
    return 'კომპიუტერმა მოიგო $cpu–$you.';
  }

  @override
  String get g38Passed => 'კომპიუტერს სვლა არ ჰქონდა — ისევ შენ თამაშობ.';

  @override
  String get g38DrawBanner => 'დაფა თანაბრად გაიყო';

  @override
  String get g38Won => 'მეტი დისკი დაგრჩა';

  @override
  String get g38Lost => 'კომპიუტერს მეტი დისკი დარჩა';

  @override
  String get g38BlackDisc => 'შავი დისკი';

  @override
  String get g38WhiteDisc => 'თეთრი დისკი';

  @override
  String get g38Playable => 'სათამაშო';

  @override
  String get g39Objective =>
      'იპოვე სვლა, რომელიც შამათს აიძულებს. თეთრები ყოველთვის პირველი დადიან.';

  @override
  String get g39Rule1 =>
      'შეეხე შენს ფიგურას, შემდეგ უჯრას, სადაც უნდა გადავიდეს.';

  @override
  String get g39Rule2 => 'მონიშნულია უჯრები, სადაც ის კანონიერად გადადის.';

  @override
  String get g39Rule3 =>
      'ერთსვლიან შამათს ერთი სვლა სჭირდება; ორსვლიანს — მეორე, შავების პასუხის შემდეგ.';

  @override
  String get g39Rule4 =>
      'მიიღება ნებისმიერი სვლა, რომელიც მართლა შამათია და არა მხოლოდ ერთი შენახული პასუხი.';

  @override
  String get g39Tip1 =>
      'ჯერ ქიში მოძებნე, შემდეგ იკითხე, რომელს ვერ უპასუხებს მეფე.';

  @override
  String get g39Tip2 =>
      'მეფეს, რომელსაც გასაქცევი უჯრა არ აქვს, ხშირად საკუთარი ფიგურები ამწყვდევენ.';

  @override
  String get g39Tip3 =>
      'თუ გინდა ნახო, ამოხსნის ჩვენება მას ბოლომდე გაათამაშებს.';

  @override
  String get g39Solved => 'შამათი — ყოჩაღ!';

  @override
  String get g39FinishIt => 'ახლა დაასრულე.';

  @override
  String g39Replied(Object move) {
    return 'შავებმა უპასუხეს $move. ახლა დაასრულე.';
  }

  @override
  String get g39Wrong => 'ეს არა — სცადე კიდევ.';

  @override
  String get g39Puzzles => 'ამოცანები';

  @override
  String g39AllOption(Object count) {
    return 'ყველა ამოცანა ($count)';
  }

  @override
  String g39MateIn1Option(Object count) {
    return 'შამათი ერთ სვლაში ($count)';
  }

  @override
  String g39MateIn2Option(Object count) {
    return 'შამათი ორ სვლაში — რთული ($count)';
  }

  @override
  String get g39Reveal => 'ამოხსნის ჩვენება';

  @override
  String get g39MateIn1 => 'შამათი 1 სვლაში';

  @override
  String get g39MateIn2 => 'შამათი 2 სვლაში';

  @override
  String get commonPuzzlePrevious => 'წინა თავსატეხი';

  @override
  String get commonPuzzleNext => 'შემდეგი თავსატეხი';

  @override
  String g39Title1(Object piece) {
    return 'შამათი 1 სვლაში — $piece';
  }

  @override
  String g39Title2(Object piece) {
    return 'შამათი 2 სვლაში — $piece';
  }

  @override
  String g39Hint1(Object piece, Object square) {
    return 'მთავარი ფიგურა: $piece, უჯრა $square. მისი ერთი სვლა მაშინვე ამთავრებს.';
  }

  @override
  String g39Hint2(Object piece, Object square) {
    return 'მთავარი ფიგურა: $piece, უჯრა $square. დაიწყე მით — შავების ყოველ პასუხს შამათი მოჰყვება.';
  }

  @override
  String get g39King => 'მეფე';

  @override
  String get g39Queen => 'ლაზიერი';

  @override
  String get g39Rook => 'ეტლი';

  @override
  String get g39Bishop => 'კუ';

  @override
  String get g39Knight => 'მხედარი';

  @override
  String get g39Pawn => 'პაიკი';

  @override
  String get g39WhiteKing => 'თეთრი მეფე';

  @override
  String get g39WhiteQueen => 'თეთრი ლაზიერი';

  @override
  String get g39WhiteRook => 'თეთრი ეტლი';

  @override
  String get g39WhiteBishop => 'თეთრი კუ';

  @override
  String get g39WhiteKnight => 'თეთრი მხედარი';

  @override
  String get g39WhitePawn => 'თეთრი პაიკი';

  @override
  String get g39BlackKing => 'შავი მეფე';

  @override
  String get g39BlackQueen => 'შავი ლაზიერი';

  @override
  String get g39BlackRook => 'შავი ეტლი';

  @override
  String get g39BlackBishop => 'შავი კუ';

  @override
  String get g39BlackKnight => 'შავი მხედარი';

  @override
  String get g39BlackPawn => 'შავი პაიკი';

  @override
  String get g40Objective =>
      'აიღე კომპიუტერის ყველა ქვა ან დატოვე ის სვლის გარეშე.';

  @override
  String get g40Rule1 => 'შენ წითლები ხარ და პირველი დადიხარ, დაფაზე ზემოთ.';

  @override
  String get g40Rule2 => 'ქვები ერთი უჯრით დიაგონალზე, მუქ უჯრაზე გადადის.';

  @override
  String get g40Rule3 => 'მეტოქის მეზობელ ქვას გადაახტი, რომ აიღო.';

  @override
  String get g40Rule4 =>
      'აღება სავალდებულოა — თუ ნახტომია შესაძლებელი, უნდა აიღო.';

  @override
  String get g40Rule5 =>
      'ნახტომი, რომელიც შეიძლება გაგრძელდეს, იმავე სვლაში უნდა გაგრძელდეს.';

  @override
  String get g40Rule6 =>
      'ბოლო რიგს მიღწეული ქვა დამკა ხდება, დამკა კი ორივე მიმართულებით დადის.';

  @override
  String get g40Tip1 =>
      'რადგან აღება სავალდებულოა, ქვის შეთავაზებით კომპიუტერს იქ გადაათრევ, სადაც არ უნდოდა.';

  @override
  String get g40Tip2 =>
      'უკანა რიგის შენარჩუნება კომპიუტერს დამკის გაკეთებაში ხელს უშლის.';

  @override
  String get g40Tip3 =>
      'თუ 80 სვლა აღებისა და ჩვეულებრივი ქვის სვლის გარეშე გავიდა, ფრეა.';

  @override
  String get g40DrawStatus => 'ფრე — დიდხანს პროგრესი არ იყო.';

  @override
  String get g40KeepJumping => 'გააგრძელე ხტომა.';

  @override
  String get g40MustCapture => 'უნდა აიღო.';

  @override
  String get g40YourTurn => 'შენი სვლაა — შენ წითლები ხარ.';

  @override
  String get g40DrawBanner => 'ვერცერთმა მხარემ წინ ვერ წაიწია';

  @override
  String get g40Won => 'დაფა გაწმინდე';

  @override
  String get g40Lost => 'კომპიუტერმა დაფა გაწმინდა';

  @override
  String get g40RedPiece => 'წითელი ქვა';

  @override
  String get g40RedKing => 'წითელი დამკა';

  @override
  String get g40BlackPiece => 'შავი ქვა';

  @override
  String get g40BlackKing => 'შავი დამკა';

  @override
  String get g40Movable => 'გადადის';

  @override
  String commonColumn(Object column) {
    return 'სვეტი $column';
  }

  @override
  String commonColumnCard(Object column, Object position) {
    return 'სვეტი $column, კარტი $position';
  }

  @override
  String get commonFaceDown => 'პირქვე';

  @override
  String commonFoundation(Object suit) {
    return 'საძირკველი: $suit';
  }

  @override
  String commonCardName(Object rank, Object suit) {
    return '$suit: $rank';
  }

  @override
  String get commonRankAce => 'ტუზი';

  @override
  String get commonRankJack => 'ვალეტი';

  @override
  String get commonRankQueen => 'ქალი';

  @override
  String get commonRankKing => 'მეფე';

  @override
  String get commonSuitSpades => 'ყვავი';

  @override
  String get commonSuitHearts => 'გული';

  @override
  String get commonSuitDiamonds => 'აგური';

  @override
  String get commonSuitClubs => 'ჯვარი';

  @override
  String get commonHome => 'აწყობილი';

  @override
  String get commonNewDeal => 'ახალი დარიგება';

  @override
  String get commonAllFoundations => 'ოთხივე საძირკველი შევსებულია.';

  @override
  String get commonTapDestination => 'შეეხე, სადაც კარტი უნდა წავიდეს.';

  @override
  String get commonHint => 'მინიშნება';

  @override
  String get commonOpponent => 'მეტოქე';

  @override
  String commonPlayingLevel(Object level) {
    return 'დონე: $level';
  }

  @override
  String get commonNotRecordedHint =>
      'რეკორდში არ ჩაითვალა — მინიშნება გამოიყენე';

  @override
  String get commonLeft => 'დარჩა';

  @override
  String get commonGiven => 'მოცემული';

  @override
  String get commonPlayable => 'სათამაშო';

  @override
  String get g41Objective => 'ერთნაირი წყვილების აღებით გაწმინდე 144-ვე ფილა.';

  @override
  String get g41Rule1 =>
      'ფილა თავისუფალია, როცა მას ზემოდან არაფერი ადევს და მარცხენა ან მარჯვენა გვერდი ღიაა.';

  @override
  String get g41Rule2 => 'შეეხე ერთი სახის ორ თავისუფალ ფილას მათ ასაღებად.';

  @override
  String get g41Rule3 =>
      'ნებისმიერი ყვავილი ნებისმიერ ყვავილს უწყვილდება, ნებისმიერი სეზონი კი ნებისმიერ სეზონს.';

  @override
  String get g41Rule4 =>
      'როცა სვლები გამოგელევა, არევა დაფაზე დარჩენილ ფილებს ხელახლა არიგებს.';

  @override
  String get g41Tip1 =>
      'ყოველი დარიგება შეიძლება გაიწმინდოს, მაგრამ ყოველი სწორი სვლა მოგებამდე არ მიგიყვანს.';

  @override
  String get g41Tip2 =>
      'ჯერ ზემოდან და ბოლოებიდან აიღე ფილები — ისინი ყველაზე მეტს ათავისუფლებს.';

  @override
  String get g41Tip3 =>
      'თუ გაიჭედე, დაბრუნება უკან გაბრუნებს; მინიშნება აჩვენებს წყვილს, რომელიც ისევ დასასრულამდე მიდის.';

  @override
  String get g41Cleared => 'დაფა გაიწმინდა.';

  @override
  String get g41NoMovesUndo => 'სვლა აღარაა — დააბრუნე ან არიე.';

  @override
  String get g41NoMovesShuffle => 'სვლა აღარაა — არიე და განაგრძე.';

  @override
  String g41TilesLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'დარჩა $count ფილა.',
      one: 'დარჩა $count ფილა.',
    );
    return '$_temp0';
  }

  @override
  String get g41Shuffle => 'არევა';

  @override
  String get g41Shuffles => 'არევები';

  @override
  String get g41NoShuffle => 'გაწმენდილია არევის გარეშე';

  @override
  String g41ClearedShuffles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'გაწმენდილია $count არევით',
      one: 'გაწმენდილია $count არევით',
    );
    return '$_temp0';
  }

  @override
  String g41Tile(Object slot) {
    return 'ფილა $slot';
  }

  @override
  String get g41Free => 'თავისუფალი';

  @override
  String get g41Blocked => 'დაბლოკილი';

  @override
  String get g41Hinted => 'ნაჩვენები';

  @override
  String g41Circles(Object number) {
    return 'წრეები $number';
  }

  @override
  String g41Bamboo(Object number) {
    return 'ბამბუკი $number';
  }

  @override
  String g41Characters(Object number) {
    return 'იეროგლიფები $number';
  }

  @override
  String get g41WindEast => 'აღმოს. ქარი';

  @override
  String get g41WindSouth => 'სამხრ. ქარი';

  @override
  String get g41WindWest => 'დასავლ. ქარი';

  @override
  String get g41WindNorth => 'ჩრდილ. ქარი';

  @override
  String get g41DragonRed => 'წითელი დრაკონი';

  @override
  String get g41DragonGreen => 'მწვანე დრაკონი';

  @override
  String get g41DragonWhite => 'თეთრი დრაკონი';

  @override
  String g41Flower(Object number) {
    return 'ყვავილი $number';
  }

  @override
  String g41Season(Object number) {
    return 'სეზონი $number';
  }

  @override
  String get g42Objective => 'ააგე ოთხივე საძირკველი ტუზიდან მეფემდე.';

  @override
  String get g42Rule1 =>
      'შეეხე კარტს ასაღებად, შემდეგ ადგილს, სადაც უნდა წავიდეს. დაბრუნება სვლას აუქმებს; ისიც სვლად ითვლება.';

  @override
  String get g42Rule2 =>
      'მაგიდაზე კარტები კლებადობით, მონაცვლე ფერებით ლაგდება.';

  @override
  String get g42Rule3 => 'ცარიელ სვეტში მხოლოდ მეფე შეიძლება ჩაიდოს.';

  @override
  String get g42Rule4 =>
      'კარტების ჯგუფი ერთად გადადის მხოლოდ მაშინ, თუ უკვე დალაგებულია.';

  @override
  String get g42Rule5 =>
      'შეეხე დასტას კარტის გადმოსაბრუნებლად — ან სამი ერთად, თუ მენიუდან აირჩევ „აიღე სამი“ რეჟიმს, სადაც მხოლოდ ზედა თამაშობს. დასტა ამოწურვისას ისევ ივსება.';

  @override
  String get g42Tip1 =>
      'ადრევე გადმოაბრუნე დახურული კარტები — დამარხული სვეტი ზედმეტი ტვირთია.';

  @override
  String get g42Tip2 =>
      'საძირკველზე ნაადრევად გაგზავნილმა კარტმა შეიძლება ჩიხში ჩააგდოს ის, ვისაც სჭირდებოდა. ყოველთვის შეგიძლია უკან ჩამოიღო.';

  @override
  String get g42Tip3 =>
      'როცა ყველა კარტი ღიაა, დასრულება ავტომატურად შეგიძლია.';

  @override
  String get g42EveryCardUp => 'ყველა კარტი ღიაა — დაასრულე.';

  @override
  String g42HomeCount(Object count) {
    return '52-დან აწყობილია $count.';
  }

  @override
  String get g42Draw => 'აღება';

  @override
  String get g42DrawOne => 'აიღე ერთი';

  @override
  String get g42DrawThree => 'აიღე სამი — რთული';

  @override
  String get g42Finish => 'დასრულება';

  @override
  String get g42StockRecycle => 'დასტა ცარიელია, შეეხე შესავსებად';

  @override
  String g42Stock(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'დასტა, $count კარტი',
      one: 'დასტა, $count კარტი',
    );
    return '$_temp0';
  }

  @override
  String get g42Waste => 'ნაყარი';

  @override
  String get g43Objective => 'ააგე ოთხივე საძირკველი ტუზიდან მეფემდე.';

  @override
  String get g43Rule1 => 'ყველა კარტი თავიდანვე ღიაა — არაფერია დამალული.';

  @override
  String get g43Rule2 => 'დაბრუნება სვლას აუქმებს; ისიც სვლად ითვლება.';

  @override
  String get g43Rule3 =>
      'მაგიდაზე კარტები კლებადობით, მონაცვლე ფერებით ლაგდება.';

  @override
  String get g43Rule4 => 'ცარიელ სვეტში ნებისმიერი კარტი ჩაიდება.';

  @override
  String get g43Rule5 => 'თავისუფალ უჯრაში ერთი კარტი ეტევა.';

  @override
  String get g43Rule6 =>
      'ჯგუფი გადადის მხოლოდ მაშინ, თუ თავისუფალი უჯრებით სათითაოდ შეძლებდი.';

  @override
  String get g43Tip1 =>
      'ერთდროული გადატანის ლიმიტია (თავისუფალი უჯრები + 1) × 2 ყოველ ცარიელ სვეტზე, ამიტომ ცარიელი უჯრები გაძლევს მოძრაობის საშუალებას.';

  @override
  String get g43Tip2 =>
      'სვეტის დაცლა უფრო ღირებულია, ვიდრე ჩანს — ის აორმაგებს გადასატანის რაოდენობას.';

  @override
  String get g43Tip3 =>
      'თითქმის ყოველი დარიგება მოგებადია, ამიტომ ჩიხი ჩვეულებრივ შეცდომაა და არა უიღბლობა.';

  @override
  String get g43NoMoves => 'სვლა აღარაა — დაარიგე ხელახლა.';

  @override
  String g43Holding(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ხელში $count კარტია — შეეხე დანიშნულებას.',
      one: 'ხელში $count კარტია — შეეხე დანიშნულებას.',
    );
    return '$_temp0';
  }

  @override
  String g43CanMove(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ერთად გადაიტანება $count კარტი.',
      one: 'ერთად გადაიტანება $count კარტი.',
    );
    return '$_temp0';
  }

  @override
  String g43FreeCell(Object number) {
    return 'თავისუფალი უჯრა $number';
  }

  @override
  String get g44Objective =>
      'ააწყე რვა რიგი მეფიდან ტუზამდე. ყოველი დასრულებული რიგი დაფიდან ქრება.';

  @override
  String get g44Rule1 =>
      'კარტი დადე ზუსტად ერთი საფეხურით მაღალზე — 7 ედება 8-ს.';

  @override
  String get g44Rule2 =>
      'კლებადი რიგი ერთ მთლიანობად გადადის, თუ ზემოთ არაფერი ადევს.';

  @override
  String get g44Rule3 => 'ცარიელ სვეტში ნებისმიერი კარტი ჩაიდება.';

  @override
  String get g44Rule4 =>
      'დარიგება ყოველ სვეტს ერთ კარტს უმატებს, მაგრამ მხოლოდ მაშინ, როცა ცარიელი სვეტი არ არის.';

  @override
  String get g44Rule5 => 'დახურული კარტი გახსნისას გადმობრუნდება.';

  @override
  String get g44Tip1 => 'დააცალე სვეტი, როცა შეგიძლია — მხოლოდ იქ წავა მეფე.';

  @override
  String get g44Tip2 =>
      'დარიგებამდე შეამოწმე, რომ ყოველ სვეტს შეუძლია მიიღოს ახალი კარტი; უსარგებლო დარიგებიდან თავის დაღწევა რთულია.';

  @override
  String get g44Tip3 =>
      'ბოლო დარიგებამდე დაბრუნება შეუზღუდავია, ამიტომ ცდა არაფერს გიჯდება.';

  @override
  String get g44AllRuns => 'რვავე რიგი დასრულდა.';

  @override
  String get g44HoldingOne => 'ხელში კარტია — შეეხე ადგილს.';

  @override
  String g44Holding(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ხელში $count კარტია — შეეხე ადგილს.',
      one: 'ხელში $count კარტია — შეეხე ადგილს.',
    );
    return '$_temp0';
  }

  @override
  String get g44Stuck => 'სვლა აღარაა და დასაბრუნებელიც არაფერია.';

  @override
  String get g44FillEmpty => 'დარიგებამდე შეავსე ცარიელი სვეტი.';

  @override
  String get g44NoMoves => 'სვლა აღარაა — დააბრუნე ან დაარიგე.';

  @override
  String g44DealsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'დარჩა $count დარიგება',
      one: 'დარჩა $count დარიგება',
    );
    return '$_temp0';
  }

  @override
  String g44FaceDownCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count დახურული კარტი.',
      one: '$count დახურული კარტი.',
    );
    return '$_temp0';
  }

  @override
  String get g44Runs => 'რიგები';

  @override
  String g44RunsCompleted(Object done, Object total) {
    return 'დასრულებულია $total რიგიდან $done';
  }

  @override
  String g44Deal(Object count) {
    return 'დარიგება ($count)';
  }

  @override
  String get g44CanDrop => 'აქ შეიძლება დადება';

  @override
  String get g45Objective => 'თამაშის ბოლოს საცავში მეტოქეზე მეტი ქვა გქონდეს.';

  @override
  String get g45Rule1 => 'შეეხე ექვსი ორმოდან ერთს, რომ ქვები ამოიღო.';

  @override
  String get g45Rule2 =>
      'ქვები თითო-თითოდ იყრება ორმოებში საათის ისრის საწინააღმდეგოდ, შენს საცავშიც, მაგრამ არასდროს მეტოქისაში.';

  @override
  String get g45Rule3 => 'თუ ბოლო ქვა შენს საცავში ჩავარდა, კიდევ თამაშობ.';

  @override
  String get g45Rule4 =>
      'თუ ის შენს მხარეს ცარიელ ორმოში ჩავარდა, იღებ ამ ქვას და მოპირდაპირე ორმოს მთელ შიგთავსს.';

  @override
  String get g45Rule5 =>
      'როცა ერთ მხარეს ქვები ამოეწურება, მეორე დარჩენილს იტოვებს.';

  @override
  String get g45Tip1 =>
      'უფასო სვლები ჯაჭვდება — მოძებნე ორმო, რომლის რაოდენობა ზუსტად საცავამდე აღწევს, შემდეგ ისევ მოძებნე.';

  @override
  String get g45Tip2 =>
      'შენს მხარეს ცარიელი ორმო აღების მოლოდინში მყოფი მახეა.';

  @override
  String get g45Tip3 =>
      'აკვირდი, რას ტოვებს სვლა მეტოქის ცარიელი ორმოების მოპირდაპირედ.';

  @override
  String g45YouWin(Object you, Object opponent) {
    return 'შენ მოიგე $you–$opponent.';
  }

  @override
  String g45OpponentWins(Object opponent, Object you) {
    return 'მეტოქემ მოიგო $opponent–$you.';
  }

  @override
  String g45Draw(Object count) {
    return 'ფრე — თითოს $count.';
  }

  @override
  String get g45Thinking => 'მეტოქე ფიქრობს…';

  @override
  String g45Captured(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'აღებულია $count ქვა.',
      one: 'აღებულია $count ქვა.',
    );
    return '$_temp0';
  }

  @override
  String get g45FreeTurn => 'უფასო სვლა — კიდევ თამაშობ.';

  @override
  String get g45OpponentFreeTurn => 'მეტოქემ უფასო სვლა მიიღო.';

  @override
  String get g45YourTurn => 'შენი სვლაა — შეეხე შენს ორმოს.';

  @override
  String g45OpponentPit(Object number) {
    return 'მეტოქის ორმო $number';
  }

  @override
  String g45YourPit(Object number) {
    return 'შენი ორმო $number';
  }

  @override
  String g45Stones(num count, Object place) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$place, $count ქვა',
      one: '$place, $count ქვა',
    );
    return '$_temp0';
  }

  @override
  String get g45YourStore => 'შენი საცავი';

  @override
  String get g45OpponentStore => 'მეტოქის საცავი';

  @override
  String get g46Objective => 'გადაიტანე მთელი კოშკი სხვა ღეროზე.';

  @override
  String get g46Rule1 =>
      'შეეხე ღეროს ზედა დისკის ასაღებად, შემდეგ იქ, სადაც უნდა დაიდოს.';

  @override
  String get g46Rule2 => 'ერთდროულად მხოლოდ ერთი დისკი მოძრაობს.';

  @override
  String get g46Rule3 => 'დისკი არასდროს არ უნდა დაიდოს უფრო პატარაზე.';

  @override
  String get g46Rule4 => 'დასრულება ორივე დანარჩენ ღეროზე ითვლება.';

  @override
  String get g46Tip1 =>
      'N დისკს საუკეთესოდ ყოველთვის 2^N − 1 სვლა სჭირდება: 7 სამისთვის, 63 ექვსისთვის.';

  @override
  String get g46Tip2 =>
      'N დისკის გადასატანად ჯერ N−1 უნდა გადააცალო — მთელი თავსატეხი ერთ წინადადებაში.';

  @override
  String get g46Tip3 => 'დაბრუნება უფასოა — სვლა შენი ანგარიშიდანაც იხსნება.';

  @override
  String g46SolvedPerfect(Object count) {
    return 'ამოხსნილია $count სვლაში — ეს მინიმუმია.';
  }

  @override
  String g46SolvedWasted(Object moves, Object wasted) {
    return 'ამოხსნილია $moves სვლაში, ზედმეტი: $wasted.';
  }

  @override
  String g46TryDisc(Object disc, Object from, Object to) {
    return 'სცადე დისკი $disc: $from → $to.';
  }

  @override
  String get g46TapPeg => 'შეეხე ღეროს დასადებად.';

  @override
  String g46MovesLeft(Object count) {
    return 'აქედან საუკეთესოდ $count სვლაა.';
  }

  @override
  String get g46BestPossible => 'მინიმუმი';

  @override
  String g46PerfectBanner(Object count) {
    return 'იდეალური — $count სვლა';
  }

  @override
  String g46FewestFor(Object count) {
    return 'შესაძლო მინიმუმი, $count დისკისთვის';
  }

  @override
  String g46FewestIs(Object count) {
    return '$count შესაძლო მინიმუმია';
  }

  @override
  String get g46Discs => 'დისკი';

  @override
  String g46Peg(Object name) {
    return 'ღერო $name';
  }

  @override
  String g46PegDiscs(Object list) {
    return 'დისკები $list';
  }

  @override
  String get g46HintTarget => 'მინიშნების სამიზნე';

  @override
  String get g47Objective =>
      'მიდი ზედა მარცხენა კუთხიდან ქვედა მარჯვენაში მდებარე ვარსკვლავამდე.';

  @override
  String get g47Rule1 =>
      'ერთი უჯრით გადასასვლელად გადაუსვი ლაბირინთზე ან გამოიყენე ისრები.';

  @override
  String get g47Rule2 =>
      'კედლები გზას კეტავს — გავლა მხოლოდ ღია ადგილზეა შესაძლებელი.';

  @override
  String get g47Rule3 =>
      'ყოველ ლაბირინთში ნებისმიერ ორ უჯრას შორის ზუსტად ერთი გზაა.';

  @override
  String get g47Rule4 =>
      'უკან დაბრუნებული ნაბიჯებიც ითვლება, ამიტომ არასწორი მოხვევა ორმაგად გიჯდება.';

  @override
  String get g47Tip1 =>
      'მინიშნება აჩვენებს უმოკლესი გზის შემდეგ სვლას იქიდან, სადაც ხარ, და არა დასაწყისიდან.';

  @override
  String get g47Tip2 => 'თუ მინიშნება გამოიყენე, შედეგი რეკორდად არ ჩაიწერება.';

  @override
  String get g47Tip3 =>
      'ერთი მხრის კედელს მიყოლა იდეალური ლაბირინთიდან ყოველთვის გამოგიყვანს, თუმცა იშვიათად უმოკლესი გზით.';

  @override
  String g47SolvedPerfect(Object count) {
    return 'გავლილია $count ნაბიჯში — ეს მინიმუმია.';
  }

  @override
  String g47SolvedOptimal(Object steps, Object optimal) {
    return 'გავლილია $steps ნაბიჯში — შესაძლო იყო $optimal.';
  }

  @override
  String get g47RouteShown => 'გზა ნაჩვენებია.';

  @override
  String get g47KeepGoing => 'განაგრძე.';

  @override
  String g47TryMoving(Object direction) {
    return 'სცადე წასვლა $direction.';
  }

  @override
  String g47StepsLeft(Object count) {
    return 'აქედან საუკეთესოდ $count ნაბიჯია.';
  }

  @override
  String get g47BackToStart => 'თავიდან დაწყება';

  @override
  String get g47Steps => 'ნაბიჯი';

  @override
  String get g47Shortest => 'უმოკლესი';

  @override
  String g47PerfectBanner(Object count) {
    return 'იდეალური გზა — $count ნაბიჯი';
  }

  @override
  String g47SolvedBanner(Object count) {
    return 'გავლილია $count ნაბიჯში';
  }

  @override
  String g47ShortestWas(Object count) {
    return 'უმოკლესი გზა $count ნაბიჯი იყო';
  }

  @override
  String get g47NewMaze => 'ახალი ლაბირინთი';

  @override
  String g47Semantics(Object size, Object row, Object col, Object steps) {
    return 'ლაბირინთი, $size×$size. შენ ხარ რიგში $row, სვეტში $col. მიზნამდე $steps ნაბიჯია.';
  }

  @override
  String get g47Solve => 'ამოხსნა';

  @override
  String g47Move(Object direction) {
    return 'გადაადგილება $direction';
  }

  @override
  String get g47Blocked => 'დაკეტილი';

  @override
  String get g48Objective =>
      'უყურე, როგორ პოულობს ორი ძებნის ალგორითმი უმოკლეს გზას ერთ ბადეში და რამდენად განსხვავებულად მუშაობს ისინი.';

  @override
  String get g48Rule1 =>
      'კედლების დასახატად გადაატარე ბადეზე, ან შეეხე კედელს მის წასაშლელად.';

  @override
  String get g48Rule2 => 'მწვანე კუთხე დასაწყისია, წითელი კი — მიზანი.';

  @override
  String get g48Rule3 =>
      'სიგანეში ძებნა ყველა მიმართულებით თანაბრად ვრცელდება.';

  @override
  String get g48Rule4 =>
      'A* დარჩენილ მანძილს იყენებს ორიენტირად და ამიტომ მიზნისკენ მიემართება.';

  @override
  String get g48Rule5 =>
      'ორივე ყოველთვის უმოკლეს გზას პოულობს — განსხვავება ისაა, რამდენი სამუშაო სჭირდებათ.';

  @override
  String get g48Tip1 =>
      'ორივე ერთ ბადეზე გაუშვი: A* ჩვეულებრივ ნახევარზე ოდნავ მეტ უჯრას ამოწმებს.';

  @override
  String get g48Tip2 =>
      'დერეფანი კედლით გადაკეტე და A* უპირატესობას კარგავს — ვარაუდი მხოლოდ მაშინ შველის, როცა პირდაპირი ხაზი დაახლოებით სწორია.';

  @override
  String get g48Tip3 =>
      'შემთხვევით ბადეებში გზა ყოველთვის ღია რჩება, ამიტომ ძებნა არ ჩაიშლება, თუ თავად არ გადაკეტავ.';

  @override
  String get g48Searching => 'ძებნა…';

  @override
  String g48DrawWalls(Object algorithm) {
    return 'დახატე კედლები, შემდეგ გაუშვი $algorithm.';
  }

  @override
  String get g48NoRouteRemove =>
      'გზა არ არის — წაშალე კედელი ან აირჩიე შემთხვევითი.';

  @override
  String get g48NoRoute => 'მიზნამდე გზა არ არის.';

  @override
  String g48Fewer(Object algorithm, Object count, Object other) {
    return '$algorithm: შემოწმდა $count უჯრით ნაკლები, ვიდრე $other.';
  }

  @override
  String g48More(Object algorithm, Object count, Object other) {
    return '$algorithm: შემოწმდა $count უჯრით მეტი, ვიდრე $other.';
  }

  @override
  String get g48Same => 'ორივემ ერთნაირი რაოდენობის უჯრა შეამოწმა.';

  @override
  String g48Found(Object steps, Object cells) {
    return 'გზა ნაპოვნია: $steps ნაბიჯი, შემოწმდა $cells უჯრა.';
  }

  @override
  String get g48LookedAt => 'შემოწმდა';

  @override
  String get g48Route => 'გზა';

  @override
  String get g48BestAStar => 'საუკ. A*';

  @override
  String g48Run(Object algorithm) {
    return 'გაშვება $algorithm';
  }

  @override
  String get g48Random => 'შემთხვევ.';

  @override
  String get g48Clear => 'წაშლა';

  @override
  String g48Summary(Object algorithm, Object cells, Object steps) {
    return '$algorithm: შემოწმდა $cells უჯრა, გზა $steps ნაბიჯი';
  }

  @override
  String g48Line(Object algorithm, Object cells, Object steps) {
    return '$algorithm: $cells უჯრა · $steps ნაბიჯი';
  }

  @override
  String g48Grid(Object walls, Object cells) {
    return 'ბადე, კედლები: $walls. შემოწმდა $cells უჯრა.';
  }

  @override
  String get g48NoRouteShown => 'გზა არ არის ნაჩვენები.';

  @override
  String g48RouteOf(Object steps) {
    return 'გზა $steps ნაბიჯია.';
  }

  @override
  String get g48BfsDesc => 'ყველა მიმართულებით თანაბრად იკვლევს.';

  @override
  String get g48AStarDesc =>
      'მიზნისკენ მიემართება მანჰეტენის მანძილის გამოყენებით.';

  @override
  String get g49Objective =>
      'შეაერთე ყველა კუნძული ხიდებით ისე, რომ თითოეულს ზუსტად თავისი რაოდენობა ჰქონდეს და ყველა ერთ ჯგუფად იყოს დაკავშირებული.';

  @override
  String get g49Rule1 =>
      'შეეხე ერთ კუნძულს, შემდეგ მეორეს, რომ მათ შორის ხიდი ააშენო.';

  @override
  String get g49Rule2 =>
      'იმავე წყვილს კიდევ შეეხე ორმაგი ხიდისთვის, კიდევ ერთხელ კი — წასაშლელად.';

  @override
  String get g49Rule3 =>
      'ხიდები სწორად, ჰორიზონტალურად ან ვერტიკალურად მიდის — არასდროს დიაგონალზე.';

  @override
  String get g49Rule4 =>
      'ხიდები არ უნდა იკვეთებოდეს და კუნძულზე არ უნდა გადადიოდეს.';

  @override
  String get g49Rule5 =>
      'კუნძული მზადაა, როცა ხიდების რაოდენობა მის რიცხვს ემთხვევა.';

  @override
  String get g49Tip1 =>
      'კუნძულს, რომელზეც 8 წერია, ოთხივე მიმართულებით ორ-ორი ხიდი სჭირდება, ამიტომ მათი აშენება ყოველთვის უსაფრთხოა.';

  @override
  String get g49Tip2 =>
      '1-ს და მეორე 1-ს ვერასდროს შეაერთებ — წყვილი დანარჩენს მოწყდება.';

  @override
  String get g49Tip3 =>
      'ყველა რიცხვის შესრულება საკმარისი არაა: კუნძულები ერთ ჯგუფად უნდა იყოს დაკავშირებული.';

  @override
  String get g49Building => 'თავსატეხი იგება…';

  @override
  String get g49Connected => 'ყველა კუნძული შეერთდა.';

  @override
  String g49NeedsMore(Object count) {
    return 'შეეხე სხვა კუნძულს — ამას კიდევ $count სჭირდება.';
  }

  @override
  String get g49IslandDone =>
      'ეს კუნძული მზადაა. შეეხე სხვას, რომ სხვაგან შეაერთო.';

  @override
  String get g49NotConnected =>
      'ყველა რიცხვი შესრულდა, მაგრამ კუნძულები ყველა ერთად არაა დაკავშირებული.';

  @override
  String g49IslandsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ხიდები კიდევ სჭირდება $count კუნძულს.',
      one: 'ხიდები კიდევ სჭირდება $count კუნძულს.',
    );
    return '$_temp0';
  }

  @override
  String get g49ClearBridges => 'ხიდების წაშლა';

  @override
  String g49Island(Object row, Object col, Object needed, Object built) {
    return 'კუნძული, რიგი $row, სვეტი $col, საჭიროა $needed, აქვს $built';
  }

  @override
  String get g49Done => 'მზადაა';

  @override
  String get g50Objective =>
      'შეავსე ყველა ცარიელი უჯრა 0-ით ან 1-ით წესების დაურღვევლად.';

  @override
  String get g50Rule1 => 'შეეხე უჯრას: ცარიელი, 0, 1, ისევ ცარიელი.';

  @override
  String get g50Rule2 =>
      'სამი ერთნაირი ციფრი ერთმანეთის გვერდით არ შეიძლება, არც რიგში, არც სვეტში.';

  @override
  String get g50Rule3 => 'ყოველ რიგსა და სვეტში 0-ები და 1-ები თანაბრადაა.';

  @override
  String get g50Rule4 => 'ორი რიგი არ უნდა იყოს ერთნაირი და ორი სვეტიც არა.';

  @override
  String get g50Rule5 => 'მოცემული ციფრები გამუქებულია და ვერ შეიცვლება.';

  @override
  String get g50Tip1 =>
      'წყვილი, მაგალითად 0 0, ორივე მხარეს 1-ს აიძულებს — პირველად ეს სვლა ეძებე.';

  @override
  String get g50Tip2 =>
      'შუალედში ორ ერთნაირ ციფრს შორის, 1 _ 1, მეორე ციფრი უნდა იყოს.';

  @override
  String get g50Tip3 => 'როცა რიგში უკვე ყველა 1-ია, დარჩენილი უჯრები 0-ია.';

  @override
  String get g50AllRules => 'ყველა წესი დაცულია.';

  @override
  String g50Breaking(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count უჯრა არღვევს წესს.',
      one: '$count უჯრა არღვევს წესს.',
    );
    return '$_temp0';
  }

  @override
  String get g50FullWrong => 'ბადე სავსეა, მაგრამ რაღაც არასწორია.';

  @override
  String commonCellsLeftToFill(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'შესავსებია $count უჯრა.',
      one: 'შესავსებია $count უჯრა.',
    );
    return '$_temp0';
  }

  @override
  String get commonHideMistakes => 'შეცდომების დამალვა';

  @override
  String get commonShowMistakes => 'შეცდომების ჩვენება';

  @override
  String get commonClearEntries => 'ჩემი ჩანაწერების წაშლა';

  @override
  String get commonRevealCell => 'უჯრის გახსნა';

  @override
  String get commonBreaksRule => 'არღვევს წესს';

  @override
  String get g51Objective =>
      'გაარკვიე, თითოეული კატეგორიის რომელი მნიშვნელობა რომელ სახლშია — შემდეგ უპასუხე კითხვას.';

  @override
  String get g51Rule1 => 'სახლები ერთ რიგში დგას და მარცხნიდან 1-დან ინომრება.';

  @override
  String get g51Rule2 =>
      'კლასიკური ცნობილი ხუთსახლიანი ამოცანაა. ადვილი, საშუალო და რთული ყოველ ჯერზე ახალ ამოცანას გაძლევს: 3, 4 ან 5 სახლით.';

  @override
  String get g51Rule3 =>
      'ყოველი მნიშვნელობა ზუსტად ერთ სახლშია, ამიტომ ბადის რიგში არაფერი მეორდება.';

  @override
  String get g51Rule4 =>
      'შეეხე უჯრას ამ კატეგორიის მნიშვნელობების გადასართავად.';

  @override
  String get g51Rule5 =>
      'მითითებები საკმარისია ერთადერთი განლაგების დასადგენად.';

  @override
  String get g51Tip1 =>
      '„ნორვეგიელი პირველ სახლში ცხოვრობს“ და „შუა სახლში რძეს სვამენ“ პირდაპირ ავსებს უჯრას — დაიწყე მათგან.';

  @override
  String get g51Tip2 =>
      '„გვერდით“ ნიშნავს ნებისმიერ მხარეს; „უშუალოდ მარცხნივ“ — არა.';

  @override
  String get g51Tip3 =>
      'მითითებების სია ყოველთვის ერთი შეხებით იხსნება და გამოყოფს იმათ, რომლებსაც შენი ბადე ეწინააღმდეგება.';

  @override
  String g51Solved(Object question, Object answer) {
    return '$question $answer.';
  }

  @override
  String g51CluesBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'დარღვეულია $count მითითება.',
      one: 'დარღვეულია $count მითითება.',
    );
    return '$_temp0';
  }

  @override
  String get g51ValueTwice => 'ერთ რიგში მნიშვნელობა ორჯერაა გამოყენებული.';

  @override
  String g51CellsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'გასარკვევია $count უჯრა.',
      one: 'გასარკვევია $count უჯრა.',
    );
    return '$_temp0';
  }

  @override
  String get g51RiddleMenu => 'ამოცანა';

  @override
  String get g51ClassicOption => 'კლასიკური (5 სახლი)';

  @override
  String g51SizeOption(Object level, Object houses) {
    return '$level ($houses სახლი, ყოველ ჯერზე ახალი)';
  }

  @override
  String get g51ClearGrid => 'ბადის გასუფთავება';

  @override
  String get g51StopChecking => 'შემოწმების შეწყვეტა';

  @override
  String get g51CheckWork => 'ჩემი ნამუშევრის შემოწმება';

  @override
  String get g51StartOver => 'თავიდან დაწყება';

  @override
  String get g51NewRiddle => 'ახალი ამოცანა';

  @override
  String get g51ClassicLine => 'კლასიკური ამოცანა · 5 სახლი';

  @override
  String g51SizeLine(Object level, Object houses) {
    return '$level ამოცანა · $houses სახლი';
  }

  @override
  String get g51Grid => 'ბადე';

  @override
  String get g51Clues => 'მითითებები';

  @override
  String g51ClueLabel(Object number, Object clue) {
    return 'მითითება $number. $clue';
  }

  @override
  String get g51Contradicts => 'შენი ბადე ამას ეწინააღმდეგება.';

  @override
  String g51House(Object number) {
    return 'სახლი $number';
  }

  @override
  String g51CellLabel(Object category, Object house) {
    return '$category, სახლი $house';
  }

  @override
  String get g51UsedTwice => 'ორჯერაა';

  @override
  String get g51Wrong => 'არასწორი';

  @override
  String g51ClueAtHouse(Object who, Object house) {
    return '$who ცხოვრობს სახლში ნომერი $house.';
  }

  @override
  String g51ClueSame(Object a, Object b) {
    return '$a და $b ერთი და იგივე პირია.';
  }

  @override
  String g51ClueLeftOf(Object a, Object b) {
    return '$a ცხოვრობს პირდაპირ მარცხნივ, ხოლო მის მარჯვნივ — $b.';
  }

  @override
  String g51ClueNextTo(Object a, Object b) {
    return 'მეზობლად ცხოვრობენ: $a და $b.';
  }

  @override
  String g51Question(Object who) {
    return 'ვინ არის $who?';
  }

  @override
  String get g51ClassicQuestion => 'ვის ჰყავს თევზი?';

  @override
  String get g51Classic1 => 'ბრიტანელი წითელ სახლში ცხოვრობს.';

  @override
  String get g51Classic2 => 'შვედს ძაღლები ჰყავს.';

  @override
  String get g51Classic3 => 'დანიელი ჩაის სვამს.';

  @override
  String get g51Classic4 => 'მწვანე სახლი თეთრი სახლის უშუალოდ მარცხნივაა.';

  @override
  String get g51Classic5 => 'მწვანე სახლის პატრონი ყავას სვამს.';

  @override
  String get g51Classic6 => 'Marlboro-ს მწეველს ჩიტები ჰყავს.';

  @override
  String get g51Classic7 => 'ყვითელი სახლის პატრონი Dunhill-ს ეწევა.';

  @override
  String get g51Classic8 => 'შუა სახლში მცხოვრები რძეს სვამს.';

  @override
  String get g51Classic9 => 'ნორვეგიელი პირველ სახლში ცხოვრობს.';

  @override
  String get g51Classic10 => 'Blend-ის მწეველი კატის პატრონის მეზობელია.';

  @override
  String get g51Classic11 => 'ცხენების პატრონი Dunhill-ის მწეველის მეზობელია.';

  @override
  String get g51Classic12 => 'BlueMaster-ის მწეველი ლუდს სვამს.';

  @override
  String get g51Classic13 => 'გერმანელი Prince-ს ეწევა.';

  @override
  String get g51Classic14 => 'ნორვეგიელი ცისფერი სახლის მეზობელია.';

  @override
  String get g51Classic15 =>
      'Blend-ის მწეველს ჰყავს მეზობელი, რომელიც წყალს სვამს.';

  @override
  String get g51CatNationality => 'ეროვნება';

  @override
  String get g51CatColour => 'ფერი';

  @override
  String get g51CatPet => 'ცხოველი';

  @override
  String get g51CatDrink => 'სასმელი';

  @override
  String get g51CatHobby => 'ჰობი';

  @override
  String get g51CatSmoke => 'სიგარეტი';

  @override
  String get g51VBrit => 'ბრიტანელი';

  @override
  String get g51VSwede => 'შვედი';

  @override
  String get g51VDane => 'დანიელი';

  @override
  String get g51VNorwegian => 'ნორვეგიელი';

  @override
  String get g51VGerman => 'გერმანელი';

  @override
  String get g51VItalian => 'იტალიელი';

  @override
  String get g51VRed => 'წითელი';

  @override
  String get g51VGreen => 'მწვანე';

  @override
  String get g51VWhite => 'თეთრი';

  @override
  String get g51VYellow => 'ყვითელი';

  @override
  String get g51VBlue => 'ლურჯი';

  @override
  String get g51VOrange => 'ნარინჯ.';

  @override
  String get g51VDog => 'ძაღლი';

  @override
  String get g51VCat => 'კატა';

  @override
  String get g51VBird => 'ჩიტი';

  @override
  String get g51VHorse => 'ცხენი';

  @override
  String get g51VFish => 'თევზი';

  @override
  String get g51VRabbit => 'კურდღელი';

  @override
  String get g51VTea => 'ჩაი';

  @override
  String get g51VCoffee => 'ყავა';

  @override
  String get g51VMilk => 'რძე';

  @override
  String get g51VJuice => 'წვენი';

  @override
  String get g51VWater => 'წყალი';

  @override
  String get g51VCocoa => 'კაკაო';

  @override
  String get g51VBeer => 'ლუდი';

  @override
  String get g51VChess => 'ჭადრაკი';

  @override
  String get g51VPainting => 'ხატვა';

  @override
  String get g51VGardening => 'მებაღეობა';

  @override
  String get g51VCycling => 'ველოსპორტი';

  @override
  String get g51VMusic => 'მუსიკა';

  @override
  String get g51VReading => 'კითხვა';

  @override
  String get g51PBrit => 'ბრიტანელი';

  @override
  String get g51PSwede => 'შვედი';

  @override
  String get g51PDane => 'დანიელი';

  @override
  String get g51PNorwegian => 'ნორვეგიელი';

  @override
  String get g51PGerman => 'გერმანელი';

  @override
  String get g51PItalian => 'იტალიელი';

  @override
  String get g51PRed => 'წითელი სახლის მცხოვრები';

  @override
  String get g51PGreen => 'მწვანე სახლის მცხოვრები';

  @override
  String get g51PWhite => 'თეთრი სახლის მცხოვრები';

  @override
  String get g51PYellow => 'ყვითელი სახლის მცხოვრები';

  @override
  String get g51PBlue => 'ლურჯი სახლის მცხოვრები';

  @override
  String get g51POrange => 'ნარინჯისფერი სახლის მცხოვრები';

  @override
  String get g51PDog => 'ძაღლის პატრონი';

  @override
  String get g51PCat => 'კატის პატრონი';

  @override
  String get g51PBird => 'ჩიტის პატრონი';

  @override
  String get g51PHorse => 'ცხენის პატრონი';

  @override
  String get g51PFish => 'თევზის პატრონი';

  @override
  String get g51PRabbit => 'კურდღლის პატრონი';

  @override
  String get g51PTea => 'ჩაის მსმელი';

  @override
  String get g51PCoffee => 'ყავის მსმელი';

  @override
  String get g51PMilk => 'რძის მსმელი';

  @override
  String get g51PJuice => 'წვენის მსმელი';

  @override
  String get g51PWater => 'წყლის მსმელი';

  @override
  String get g51PCocoa => 'კაკაოს მსმელი';

  @override
  String get g51PChess => 'მოჭადრაკე';

  @override
  String get g51PPainting => 'მხატვარი';

  @override
  String get g51PGardening => 'მებაღე';

  @override
  String get g51PCycling => 'ველოსპორტსმენი';

  @override
  String get g51PMusic => 'მუსიკოსი';

  @override
  String get g51PReading => 'მკითხველი';

  @override
  String get commonClearCell => 'უჯრის გასუფთავება';

  @override
  String get commonPickCellFirst => 'ჯერ აირჩიე უჯრა';

  @override
  String get commonRepeated => 'მეორდება';

  @override
  String commonNumberButton(Object number) {
    return 'რიცხვი $number';
  }

  @override
  String commonNumberCell(Object number) {
    return 'რიცხვი $number';
  }

  @override
  String get g52Objective =>
      'დასვი ორი ვარსკვლავი ყოველ რიგში, სვეტსა და შემოხაზულ არეში.';

  @override
  String get g52Rule1 =>
      'უჯრაზე ერთი შეხება ვარსკვლავს სვამს, მეორე გამორიცხულად ნიშნავს, მესამე ასუფთავებს.';

  @override
  String get g52Rule2 =>
      'ორი ვარსკვლავი არ უნდა ეხებოდეს ერთმანეთს — დიაგონალზეც კი.';

  @override
  String get g52Rule3 =>
      'ყოველ რიგს, სვეტსა და არეს ზუსტად ორი ვარსკვლავი აქვს, არც მეტი.';

  @override
  String get g52Rule4 =>
      'წერტილები მხოლოდ შენი ჩანიშვნებია; წესებზე არ მოქმედებს.';

  @override
  String get g52Tip1 =>
      'ორ რიგში მოქცეული არე ორივეს იყენებს, ამიტომ ამ რიგების დანარჩენი უჯრები გამორიცხულია.';

  @override
  String get g52Tip2 =>
      'როცა რიგს ორი ვარსკვლავი აქვს, დანარჩენი გამორიცხე — ეს ხშირად მეზობელ არეს წყვეტს.';

  @override
  String get g52Tip3 =>
      'ვარსკვლავი გარშემო რვავე უჯრას გამორიცხავს — ეს დაფაზე ყველაზე ძლიერი დასკვნაა.';

  @override
  String get g52AllStars => 'ყოველ რიგს, სვეტსა და არეს ორი ვარსკვლავი აქვს.';

  @override
  String g52StarsBreaking(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ვარსკვლავი არღვევს წესს.',
      one: '$count ვარსკვლავი არღვევს წესს.',
    );
    return '$_temp0';
  }

  @override
  String get g52AllPlacedWrong =>
      'ყველა ვარსკვლავი დასმულია, მაგრამ რაღაც არასწორია.';

  @override
  String g52StarsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'დასასმელია $count ვარსკვლავი.',
      one: 'დასასმელია $count ვარსკვლავი.',
    );
    return '$_temp0';
  }

  @override
  String get commonClearMarks => 'ჩემი ნიშნების წაშლა';

  @override
  String get g52Stars => 'ვარსკვლავი';

  @override
  String g52Summary(num count, Object size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$size×$size, $count ვარსკვლავი',
      one: '$size×$size, $count ვარსკვლავი',
    );
    return '$_temp0';
  }

  @override
  String get g52RevealStar => 'ვარსკვლავის ჩვენება';

  @override
  String g52Region(Object region) {
    return 'არე $region';
  }

  @override
  String get g52Star => 'ვარსკვლავი';

  @override
  String get g52RuledOut => 'გამორიცხული';

  @override
  String get g53Objective =>
      'შეავსე თერმომეტრები ისე, რომ ყოველი რიგისა და სვეტის რიცხვი ემთხვეოდეს ვერცხლისწყლიანი უჯრების რაოდენობას.';

  @override
  String get g53Rule1 =>
      'ვერცხლისწყალი მრგვალი ბოლოდან ადის და შუალედს არასდროს ტოვებს.';

  @override
  String get g53Rule2 =>
      'შეეხე უჯრას მანამდე შესავსებად; კიდევ შეეხე, რომ მის ქვემოთ ჩამოვიდეს.';

  @override
  String get g53Rule3 =>
      'თერმომეტრი შეიძლება ცარიელი, ბოლომდე სავსე ან ნებისმიერ შუა დონეზე იყოს.';

  @override
  String get g53Rule4 => 'დაფის ყოველი უჯრა ზუსტად ერთ თერმომეტრს ეკუთვნის.';

  @override
  String get g53Tip1 =>
      'რიგი, რომლის რიცხვი მის სიგანეს უდრის, სრულად უნდა იყოს სავსე, რაც მის გადამკვეთ თერმომეტრების ქვედა ნაწილს განსაზღვრავს.';

  @override
  String get g53Tip2 =>
      'ნული ამ ხაზის ყველა ბოლქვს ცარიელს ტოვებს — და თუ ბოლქვი ვერ ივსება, ზემოთაც არაფერი შეივსება.';

  @override
  String get g53Tip3 =>
      'დაიწყე ბოლქვებიდან: ვერცხლისწყალმა უჯრას უნდა მიაღწიოს, სანამ შემდეგი შეივსება.';

  @override
  String get g53AllMatch => 'ყველა რიგი და სვეტი ემთხვევა.';

  @override
  String g53TooMuch(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ხაზში ზედმეტი ვერცხლისწყალია.',
      one: '$count ხაზში ზედმეტი ვერცხლისწყალია.',
    );
    return '$_temp0';
  }

  @override
  String g53NotMatching(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ხაზი ჯერ არ ემთხვევა.',
      one: '$count ხაზი ჯერ არ ემთხვევა.',
    );
    return '$_temp0';
  }

  @override
  String get g53DrainAll => 'ყველა თერმომეტრის დაცლა';

  @override
  String get g53LinesLeft => 'დარჩა ხაზი';

  @override
  String get g53FillOne => 'ერთი თერმომეტრის შევსება';

  @override
  String g53ColumnClue(Object column, Object needed, Object has) {
    return 'სვეტი $column: საჭიროა $needed, არის $has';
  }

  @override
  String g53RowClue(Object row, Object needed, Object has) {
    return 'რიგი $row: საჭიროა $needed, არის $has';
  }

  @override
  String g53Thermometer(Object number) {
    return 'თერმომეტრი $number';
  }

  @override
  String get g53Bulb => 'ბოლქვი';

  @override
  String get g53Tip => 'წვერი';

  @override
  String get g53Middle => 'შუა';

  @override
  String get g53Filled => 'სავსე';

  @override
  String get g54Rule2 =>
      'სამი ერთნაირი ციფრი ერთად არ შეიძლება, არც რიგში, არც სვეტში.';

  @override
  String get g54Rule5 => 'გამუქებული ციფრები მოცემულია და ვერ შეიცვლება.';

  @override
  String get g54Tip1 =>
      'წყვილი, მაგალითად 1 1, ორივე მხარეს 0-ს აიძულებს — ჯერ ესენი ეძებე.';

  @override
  String get g54Tip2 =>
      'შუალედში ერთნაირ ციფრებს შორის, 0 _ 0, მეორე ციფრი უნდა იყოს.';

  @override
  String get g54Tip3 =>
      'ყველას ერთი და იგივე დღის თავსატეხი აქვს, ამიტომ ამოხსნილი ხვალამდე ამოხსნილი რჩება.';

  @override
  String get g54DailyDone =>
      'დღევანდელი თავსატეხი ამოხსნილია. ხვალ ახალი იქნება.';

  @override
  String get g54Today => 'დღეს';

  @override
  String get g54Daily => 'ყოველდღე';

  @override
  String get g54Practice => 'ვარჯიში';

  @override
  String g54DailyNumber(Object day) {
    return 'დღის #$day';
  }

  @override
  String get g55Objective =>
      'შეავსე ბადე შენობების სიმაღლეებით ისე, რომ ყოველი კიდის რიცხვი იმ მხრიდან ხილულ შენობებს ემთხვეოდეს.';

  @override
  String get g55Rule1 =>
      'ყოველ რიგსა და სვეტში ყველა სიმაღლე 1-დან ბადის ზომამდე ერთხელ გამოიყენება.';

  @override
  String get g55Rule2 => 'შენობა ჩანს, თუ წინ უფრო მაღალი არ დგას.';

  @override
  String get g55Rule3 =>
      'შეეხე უჯრას, შემდეგ სიმაღლეს. იმავე სიმაღლეს კიდევ შეეხე წასაშლელად.';

  @override
  String get g55Rule4 =>
      'ბადის გარეთ რიცხვები იქიდან შეხედვისას ხილულ შენობებს ითვლის.';

  @override
  String get g55Tip1 =>
      '1 ნიშნავს, რომ ყველაზე მაღალი შენობა სწორედ ამ კიდესთანაა.';

  @override
  String get g55Tip2 =>
      'თუ რიცხვი ბადის ზომას უდრის, ხაზი თანდათან იზრდება: 1, 2, 3 და ასე შემდეგ.';

  @override
  String get g55Tip3 =>
      '4×4-ზე 2 ყველაზე მაღალ შენობას გამორიცხავს ამ კიდესთან ორი უახლოესი უჯრიდან.';

  @override
  String get g55AllClues => 'ყველა რიცხვი ემთხვევა.';

  @override
  String get g55HeightRepeated => 'რიგში ან სვეტში სიმაღლე მეორდება.';

  @override
  String g55LinesWrong(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ხაზი არ ემთხვევა რიცხვს.',
      one: '$count ხაზი არ ემთხვევა რიცხვს.',
    );
    return '$_temp0';
  }

  @override
  String get g55ChooseHeight => 'აირჩიე სიმაღლე ამ უჯრისთვის.';

  @override
  String g55HeightButton(Object height) {
    return 'სიმაღლე $height';
  }

  @override
  String g55HeightCell(Object height) {
    return 'სიმაღლე $height';
  }

  @override
  String g55ClueTop(Object number, Object clue, Object visible) {
    return 'ზედა რიცხვი $number: ხილული $clue, ახლა $visible';
  }

  @override
  String g55ClueBottom(Object number, Object clue, Object visible) {
    return 'ქვედა რიცხვი $number: ხილული $clue, ახლა $visible';
  }

  @override
  String g55ClueLeft(Object number, Object clue, Object visible) {
    return 'მარცხენა რიცხვი $number: ხილული $clue, ახლა $visible';
  }

  @override
  String g55ClueRight(Object number, Object clue, Object visible) {
    return 'მარჯვენა რიცხვი $number: ხილული $clue, ახლა $visible';
  }

  @override
  String get g55NoMatch => 'არ ემთხვევა';

  @override
  String get g56Objective =>
      'შეავსე ბადე ისე, რომ ყოველ რიგსა და სვეტში ყველა მნიშვნელობა ერთხელ იყოს და ყოველი უტოლობის ნიშანი სრულდებოდეს.';

  @override
  String get g56Rule1 =>
      'N×N ბადის რიგი ან სვეტი 1-დან N-მდე ყოველ მნიშვნელობას ერთხელ იყენებს.';

  @override
  String get g56Rule2 =>
      'უჯრებს შორის ნიშნები უმცირესი მნიშვნელობისკენ უთითებს.';

  @override
  String get g56Rule3 =>
      'შეეხე უჯრას, შემდეგ მნიშვნელობას. იმავეს კიდევ შეეხე წასაშლელად.';

  @override
  String get g56Rule4 =>
      'მხოლოდ ზოგი უჯრაა მოცემული — თავსატეხის დიდი ნაწილი ნიშნებზეა.';

  @override
  String get g56Tip1 =>
      'ერთი მიმართულების ნიშნების ჯაჭვი მთელ რიგს განსაზღვრავს: 5×5-ზე a < b < c < d < e მხოლოდ 1 2 3 4 5 შეიძლება იყოს.';

  @override
  String get g56Tip2 =>
      'ნიშნის დიდ მხარეს მდებარე უჯრა ვერასდროს იქნება 1, ხოლო პატარა მხარეს — N.';

  @override
  String get g56Tip3 =>
      'ყველა ნიშანი საჭიროა — თუ რომელიმეს უგულებელყოფა შეგიძლია, სადღაც შეცდომა გაქვს.';

  @override
  String get g56AllSigns => 'ყველა ნიშანი სრულდება.';

  @override
  String get g56ValueRepeated => 'რიგში ან სვეტში მნიშვნელობა მეორდება.';

  @override
  String g56SignsBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'დარღვეულია $count ნიშანი.',
      one: 'დარღვეულია $count ნიშანი.',
    );
    return '$_temp0';
  }

  @override
  String get g56ChooseValue => 'აირჩიე მნიშვნელობა ამ უჯრისთვის.';

  @override
  String g56ValueButton(Object value) {
    return 'მნიშვნელობა $value';
  }

  @override
  String g56ValueCell(Object value) {
    return 'მნიშვნელობა $value';
  }

  @override
  String g56Sign(Object row1, Object col1, Object row2, Object col2) {
    return 'ნიშანი უჯრებს შორის, რიგი $row1 სვეტი $col1 და რიგი $row2 სვეტი $col2: პირველი უფრო მცირეა';
  }

  @override
  String get g56Contradicted => 'დარღვეული';

  @override
  String get g57Objective =>
      'შეავსე ბადე რიცხვებით 1-დან ისე, რომ ყოველი რიცხვი შემდეგს ეხებოდეს.';

  @override
  String get g57Rule1 =>
      'შეხება დიაგონალსაც მოიცავს, ამიტომ რიცხვს რვა მეზობელამდე აქვს.';

  @override
  String get g57Rule2 =>
      'ყოველი უჯრა ზუსტად ერთხელ გამოიყენება და ყოველი რიცხვი ერთხელ გვხვდება.';

  @override
  String get g57Rule3 =>
      'შეეხე უჯრას, შემდეგ რიცხვს. იმავე რიცხვს კიდევ შეეხე წასაშლელად.';

  @override
  String get g57Rule4 => 'პირველი და ბოლო რიცხვი ყოველთვის მოცემულია.';

  @override
  String get g57Tip1 =>
      'იმოძრავე მოცემული რიცხვიდან — შემდეგი რიცხვი მხოლოდ მის მეზობლებში წავა.';

  @override
  String get g57Tip2 =>
      'თუ ორი მოცემული რიცხვი რამდენიმეთი განსხვავდება, დაითვალე მათ შორის უჯრები: შუალედი ზუსტად უნდა შეივსოს.';

  @override
  String get g57Tip3 =>
      'კუთხის უჯრას მხოლოდ სამი მეზობელი აქვს, ამიტომ ჯაჭვი ჩვეულებრივ პირდაპირ მასზე გადის.';

  @override
  String get g57ChainDone => 'ჯაჭვი ბოლომდე მიდის.';

  @override
  String get g57NumberTwice => 'რიცხვი ერთზე მეტჯერაა გამოყენებული.';

  @override
  String g57NotTouching(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count რიცხვი შემდეგს არ ეხება.',
      one: '$count რიცხვი შემდეგს არ ეხება.',
    );
    return '$_temp0';
  }

  @override
  String get g57ChooseNumber => 'აირჩიე რიცხვი ამ უჯრისთვის.';

  @override
  String g57LeftNext(num count, Object next) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'დარჩა $count უჯრა — შემდეგია $next.',
      one: 'დარჩა $count უჯრა — შემდეგია $next.',
    );
    return '$_temp0';
  }

  @override
  String get g57AlreadyPlaced => 'უკვე ჩასმულია';

  @override
  String get g57NextNeeded => 'შემდეგი საჭირო';

  @override
  String get g57NotTouchingNext => 'შემდეგს არ ეხება';

  @override
  String get g58Objective =>
      'შეავსე ბადე რიცხვებით 1-დან ისე, რომ ყოველი რიცხვი შემდეგის გვერდით იყოს.';

  @override
  String get g58Rule1 =>
      'გვერდით ნიშნავს მხოლოდ ჰორიზონტალურად ან ვერტიკალურად — დიაგონალი არ ითვლება.';

  @override
  String get g58Tip1 =>
      'მხოლოდ ოთხი მიმართულებისას კუთხის უჯრას ორი მეზობელი აქვს — ჯაჭვმა იქ უნდა მოუხვიოს.';

  @override
  String get g58Tip2 =>
      'ორ მოცემულ რიცხვს შორის, რომლებიც ორით განსხვავდება, ზუსტად ერთი უჯრაა და ის ორივეს უნდა ეხებოდეს.';

  @override
  String get g58Tip3 =>
      'ეს ჰიდატოა დიაგონალების გარეშე, რაც ყოველ ნაბიჯს ბევრად განსაზღვრულს ხდის.';

  @override
  String get g59Objective =>
      'შეავსე ბადე ისე, რომ ყოველ რიგსა და სვეტში თითო ციფრი ერთხელ იყოს და ყოველი გალია მიზანს აღწევდეს.';

  @override
  String get g59Rule1 => 'შეეხე უჯრას, შემდეგ ციფრს მის ჩასაწერად.';

  @override
  String get g59Rule2 =>
      'გალია მუქად შემოხაზული ჯგუფია; მის წარწერაში ჯერ მოქმედება იკითხება, მაგალითად +12 ან ×24.';

  @override
  String get g59Rule3 =>
      'გამოკლება და გაყოფა ნებისმიერი თანმიმდევრობით მუშაობს.';

  @override
  String get g59Rule4 => 'გალიაში, სადაც მხოლოდ რიცხვია, სწორედ ეს ციფრია.';

  @override
  String get g59Tip1 =>
      'ორუჯრიან გალიას დიდი ნამრავლით ჩვეულებრივ ერთი შესაფერისი წყვილი აქვს.';

  @override
  String get g59Tip2 =>
      'დაიწყე იქ, სადაც გალია თითქმის სავსე რიგს კვეთს — გალია ავიწროებს ციფრს, რიგი კი დანარჩენს გამორიცხავს.';

  @override
  String get g59Tip3 =>
      'კალკუდოკუ იგივე თავსატეხია, რაც არითმეტიკული გალია, ოღონდ მოქმედება წინ წერია.';

  @override
  String get g60Objective =>
      'შეავსე ყოველი არე რიცხვებით 1-დან მის ზომამდე ისე, რომ ორ შეხებულ უჯრაში ერთი და იგივე რიცხვი არ იყოს.';

  @override
  String get g60Rule1 => 'სამუჯრიან არეში არის 1, 2 და 3 — თითო ზუსტად ერთხელ.';

  @override
  String get g60Rule2 =>
      'შეხება დიაგონალსაც მოიცავს, ამიტომ რიცხვს რვამდე მეზობელი აქვს, სადაც არ უნდა გამეორდეს.';

  @override
  String get g60Rule4 => 'მოცემული რიცხვები მუქი შრიფტითაა და ვერ შეიცვლება.';

  @override
  String get g60Tip1 =>
      'დაიწყე უმცირესი არეებით. ორუჯრიან არეს მხოლოდ ორი განლაგება აქვს.';

  @override
  String get g60Tip2 =>
      '1 გამორიცხავს 1-ს გარშემო რვავე უჯრაში, რაც ხშირად მეზობელ არეს მაშინვე წყვეტს.';

  @override
  String get g60Tip3 =>
      'სადაც დიდი არე პატარას ეხვევა, პატარა ჩვეულებრივ ადრე იხსნება.';

  @override
  String get g60AllRegions => 'ყოველი არე სწორადაა შევსებული.';

  @override
  String get g60RepeatedInRegion => 'არეში რიცხვი მეორდება.';

  @override
  String g60PairsTouching(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count წყვილ შეხებულ უჯრაში ერთნაირი რიცხვია.',
      one: '$count წყვილ შეხებულ უჯრაში ერთნაირი რიცხვია.',
    );
    return '$_temp0';
  }

  @override
  String g60RegionHolds(Object highest) {
    return 'ამ არეში 1-დან $highest-მდე რიცხვებია — აირჩიე.';
  }

  @override
  String g60CellsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'დარჩა $count უჯრა.',
      one: 'დარჩა $count უჯრა.',
    );
    return '$_temp0';
  }

  @override
  String get g60TooLarge => 'ამ არესთვის დიდია';

  @override
  String g60Region(Object region, Object size) {
    return 'არე $region, ზომა $size უჯრა';
  }

  @override
  String get g61Objective =>
      'დაყავი მთელი ბადე არეებად, თითო ყოველი წერტილის გარშემო, ისე, რომ ყოველი არე ნახევარი ბრუნის შემდეგ ერთნაირად გამოიყურებოდეს.';

  @override
  String get g61Rule1 =>
      'ყოველი უჯრა ზუსტად ერთ არეს ეკუთვნის და ყოველ არეში ზუსტად ერთი წერტილია.';

  @override
  String get g61Rule2 =>
      'არე არ უნდა შეიცვალოს საკუთარი წერტილის გარშემო 180°-იანი ბრუნით.';

  @override
  String get g61Rule3 =>
      'არე ერთიანი უნდა იყოს — მხოლოდ კუთხით შეხებული უჯრები არ არის დაკავშირებული.';

  @override
  String get g61Rule4 =>
      'შეეხე უჯრას, რომ უახლოეს შესაფერის გალაქტიკას მიაკუთვნო. კიდევ შეეხე სხვების გადასარჩევად, ხანგრძლივი დაჭერით კი გაასუფთავე.';

  @override
  String get g61Tip1 =>
      'ყოველი შეხება უჯრასაც და მის სარკისებურს ერთად იღებს, ამიტომ ყოველთვის სიმეტრიულ წყვილს სვამ.';

  @override
  String get g61Tip2 =>
      'დაიწყე კუთხეებითა და კიდეებით. კიდესთან მყოფი უჯრა მხოლოდ ამავე კიდესთან მყოფ წერტილს ეკუთვნის, ამიტომ ხშირად ერთი არჩევანია.';

  @override
  String get g61Tip3 =>
      'უჯრის შუაში მყოფი წერტილი შეიძლება მხოლოდ ამ უჯრას ფლობდეს; კიდეზე ან კუთხეში მყოფი — ყოველთვის სულ ცოტა ორს ან ოთხს.';

  @override
  String get g61AllWhole => 'ყველა გალაქტიკა მთლიანი და სიმეტრიულია.';

  @override
  String g61NotJoined(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count გალაქტიკა არ არის ერთიანი.',
      one: '$count გალაქტიკა არ არის ერთიანი.',
    );
    return '$_temp0';
  }

  @override
  String g61NoMirror(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count უჯრას თავის გალაქტიკაში სარკისებური არ აქვს.',
      one: '$count უჯრას თავის გალაქტიკაში სარკისებური არ აქვს.',
    );
    return '$_temp0';
  }

  @override
  String get g61AllClaimed => 'ყველა უჯრა მიკუთვნებულია — შეამოწმე ფორმები.';

  @override
  String g61LeftClaim(num count, Object galaxy) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'მისაკუთვნებელია $count უჯრა. ივსება გალაქტიკა $galaxy.',
      one: 'მისაკუთვნებელია $count უჯრა. ივსება გალაქტიკა $galaxy.',
    );
    return '$_temp0';
  }

  @override
  String get g61ClearClaims => 'ჩემი მიკუთვნებების წაშლა';

  @override
  String g61Detail(num count, Object size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$size×$size · $count გალაქტიკა',
      one: '$size×$size · $count გალაქტიკა',
    );
    return '$_temp0';
  }

  @override
  String g61Galaxy(Object number) {
    return 'გალაქტიკა $number';
  }

  @override
  String g61GalaxyCell(Object number) {
    return 'გალაქტიკა $number';
  }

  @override
  String get g61Unclaimed => 'თავისუფალი';

  @override
  String get g61Dot => 'წერტ.';

  @override
  String g61OutOfReach(Object number) {
    return 'მიუწვდომელია გალაქტიკისთვის $number';
  }

  @override
  String g61Options(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ვარიანტი',
      one: '$count ვარიანტი',
    );
    return '$_temp0';
  }

  @override
  String get g62Objective =>
      'შეღებე ყველა უჯრა ღიად ან მუქად ისე, რომ ყოველი ფერი ერთ დაკავშირებულ არეს ქმნიდეს და არცერთი 2×2 კვადრატი არ იყოს ერთფეროვანი.';

  @override
  String get g62Rule1 =>
      'დაკავშირებული ნიშნავს გვერდით შეერთებულს — კუთხით შეხება არ ითვლება.';

  @override
  String get g62Rule2 => 'ყოველი უჯრა ერთ-ერთ ფერს იღებს; ცარიელი არ რჩება.';

  @override
  String get g62Rule3 => 'შეეხე უჯრას: ცარიელი, ღია, მუქი, ცარიელი.';

  @override
  String get g62Rule4 => 'მოცემული უჯრები მონიშნულია და ვერ შეიცვლება.';

  @override
  String get g62Tip1 =>
      'მოძებნე უჯრა, სადაც ერთი ფერი 2×2 ბლოკს შექმნიდა. მაშინ მეორე ფერი აუცილებელია.';

  @override
  String get g62Tip2 =>
      'ფერის გამოკეტვა არ შეიძლება. თუ უჯრის შეღებვა არეს ორად გაყოფდა, ის მეორე ფერის უნდა იყოს.';

  @override
  String get g62Tip3 =>
      'კუთხეები კარგი დასაწყისია: კუთხე და მისი ორი მეზობელი ხშირად ერთმანეთს წყვეტს.';

  @override
  String get g62AllWhole => 'ორივე არე მთლიანია და 2×2 ბლოკი არ არის.';

  @override
  String g62Blocks(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 2×2 კვადრატი ერთფეროვანია.',
      one: '$count 2×2 კვადრატი ერთფეროვანია.',
    );
    return '$_temp0';
  }

  @override
  String get g62LightSplit => 'ღია არე ერთზე მეტ ნაწილადაა.';

  @override
  String get g62DarkSplit => 'მუქი არე ერთზე მეტ ნაწილადაა.';

  @override
  String get g62BothSplit => 'ორივე არე ერთზე მეტ ნაწილადაა.';

  @override
  String g62CellsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'შესაღებია $count უჯრა.',
      one: 'შესაღებია $count უჯრა.',
    );
    return '$_temp0';
  }

  @override
  String get commonClearColours => 'ფერების წაშლა';

  @override
  String get g62Light => 'ღია';

  @override
  String get g62Dark => 'მუქი';

  @override
  String get g62InBlock => 'ერთფეროვან 2×2 კვადრატშია';

  @override
  String get g63Objective =>
      'დომინოს სრული ნაკრები პირაღმაა დაწყობილი, მაგრამ მათ შორის საზღვრები არ ჩანს. დააწყვილე მეზობელი უჯრები და იპოვე ყველა ქვა.';

  @override
  String get g63Rule1 =>
      'ყოველი ქვა ფარავს ორ უჯრას, რომელთაც საერთო გვერდი აქვთ.';

  @override
  String get g63Rule2 =>
      'ნაკრების ყოველი ქვა ზუსტად ერთხელ გვხვდება, ამიტომ ორი წყვილი ერთნაირად არ უნდა იკითხებოდეს.';

  @override
  String get g63Rule3 => 'ყოველი უჯრა ზუსტად ერთ ქვას ეკუთვნის.';

  @override
  String get g63Rule4 =>
      'შეეხე ერთ უჯრას, შემდეგ მეზობელს დასაწყვილებლად; დაწყვილებულ უჯრას ორჯერ შეეხე გასაყოფად.';

  @override
  String get g63Tip1 =>
      'დაიწყე რიცხვების წყვილით, რომელიც მთელ ბადეში მხოლოდ ერთხელ გვხვდება — ამ ქვას ერთადერთი ადგილი აქვს.';

  @override
  String get g63Tip2 =>
      'ქვემოთ აღრიცხვა გიჩვენებს, რომელი ქვები გაკლია. რიცხვი, რომელიც ცოტა ადგილას გვხვდება, ყურადღების ღირსია.';

  @override
  String get g63Tip3 =>
      'კუთხის უჯრას მხოლოდ ორი მეზობელი აქვს, ამიტომ ხშირად ადრე წყდება.';

  @override
  String get g63AllFound => 'ყველა ქვა ნაპოვნია.';

  @override
  String g63UsedTwice(Object dominoes) {
    return '$dominoes ერთზე მეტჯერაა გამოყენებული.';
  }

  @override
  String get g63TapNeighbour => 'ახლა შეეხე მეზობელ უჯრას.';

  @override
  String g63StillToFind(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'საპოვნელია $count ქვა.',
      one: 'საპოვნელია $count ქვა.',
    );
    return '$_temp0';
  }

  @override
  String get g63ClearPairings => 'ჩემი წყვილების წაშლა';

  @override
  String g63Set(Object range) {
    return 'ნაკრები $range';
  }

  @override
  String get g63RevealDomino => 'ერთი ქვის ჩვენება';

  @override
  String g63Domino(Object low, Object high) {
    return 'ქვა $low $high';
  }

  @override
  String get g63ToFind => 'საპოვნელი';

  @override
  String get g63Found => 'ნაპოვნი';

  @override
  String get g63Paired => 'დაწყვილებული';

  @override
  String get g63Unpaired => 'დაუწყვილებელი';

  @override
  String get g63Duplicate => 'გამეორებული ქვა';

  @override
  String get g64Objective =>
      'გაავლე წრეებზე ერთი ჩაკეტილი კონტური. ის მეზობელ უჯრებს შორის მიდის, არ კვეთს თავის თავს და ყველა უჯრის გავლა საჭირო არ არის.';

  @override
  String get g64Rule1 =>
      'თეთრი წრე: კონტური მას პირდაპირ გადის და ერთ-ერთ მეზობელ უჯრაში მაინც უხვევს.';

  @override
  String get g64Rule2 =>
      'შავი წრე: კონტური წრეში უხვევს და ორივე მეზობელ უჯრაში პირდაპირ უნდა გავიდეს.';

  @override
  String get g64Rule3 =>
      'შეეხე ორ მეზობელ უჯრას შორის მონაკვეთის გასავლებად ან წასაშლელად.';

  @override
  String get g64Rule4 => 'ყველა წრე კონტურზე უნდა იყოს.';

  @override
  String get g64Tip1 =>
      'ბადის კიდეზე მყოფ შავ წრეს მოხვევის მხოლოდ ერთი გზა აქვს, ამიტომ დაიწყე იქიდან.';

  @override
  String get g64Tip2 =>
      'გვერდიგვერდ მყოფი ორი თეთრი წრე ორივე პირდაპირ უნდა გაიაროს, ამიტომ კონტური მათ პირდაპირ გადის და მათ მიღმა უხვევს.';

  @override
  String get g64Tip3 =>
      'შავ წრეს ყოველ მხარეს ორი უჯრის სწორი გზა სჭირდება, ამიტომ ის კიდის მახლობლად იმ მიმართულებით ვერ იქნება.';

  @override
  String get g64AllDone => 'ერთი კონტური და ყველა წრე შესრულებულია.';

  @override
  String get g64TapBetween => 'შეეხე ორ უჯრას შორის მონაკვეთის გასავლებად.';

  @override
  String g64Branches(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count უჯრაში ორზე მეტი მონაკვეთია.',
      one: '$count უჯრაში ორზე მეტი მონაკვეთია.',
    );
    return '$_temp0';
  }

  @override
  String g64LooseEnds(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ღია ბოლო — კონტური უნდა ჩაიკეტოს.',
      one: '$count ღია ბოლო — კონტური უნდა ჩაიკეტოს.',
    );
    return '$_temp0';
  }

  @override
  String g64CirclesBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count წრე არ არის შესრულებული.',
      one: '$count წრე არ არის შესრულებული.',
    );
    return '$_temp0';
  }

  @override
  String g64SegmentsDrawn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'გავლებულია $count მონაკვეთი.',
      one: 'გავლებულია $count მონაკვეთი.',
    );
    return '$_temp0';
  }

  @override
  String get g64EraseLoop => 'ჩემი კონტურის წაშლა';

  @override
  String get g64Circles => 'წრეები';

  @override
  String get g64RevealSegment => 'მონაკვეთის ჩვენება';

  @override
  String g64Segment(Object row1, Object col1, Object row2, Object col2) {
    return 'მონაკვეთი უჯრებს შორის: რიგი $row1 სვეტი $col1 და რიგი $row2 სვეტი $col2';
  }

  @override
  String get g64Drawn => 'გავლებული';

  @override
  String get g65Objective =>
      'გაამუქე ზოგი უჯრა ისე, რომ ყოველ დანომრილ კუთხეს ზუსტად ამდენი გამუქებული უჯრა ეხებოდეს და ყველა გაუმუქებელი დაკავშირებული იყოს.';

  @override
  String get g65Rule1 =>
      'რიცხვი კუთხეზეა და არა უჯრაში და ითვლის ამ კუთხის გარშემო უჯრებს — ოთხს ბადის შიგნით, ორს კიდეზე, ერთს ბადის კუთხეში.';

  @override
  String get g65Rule2 =>
      'გაუმუქებელი უჯრები ნაკადულს ქმნის და ერთიანი უნდა იყოს: გვერდით შეერთებული და არა მხოლოდ კუთხით.';

  @override
  String get g65Rule3 => 'შეეხე უჯრას: ცარიელი, გამუქებული, სუფთა, ცარიელი.';

  @override
  String get g65Rule4 =>
      'უჯრის სუფთად მონიშვნა შენთვის ჩანიშვნაა და ნაკადული მათ მიხედვით ფასდება.';

  @override
  String get g65Tip1 => '0 გარშემო ყველა უჯრას მაშინვე წყვეტს, ასევე 4.';

  @override
  String get g65Tip2 =>
      'ბადის კუთხე ერთ უჯრას ეხება, ამიტომ მისი რიცხვი ამ უჯრის პასუხია.';

  @override
  String get g65Tip3 =>
      'ფრთხილად გამუქებულ დიაგონალთან: მხოლოდ კუთხით შეხებული ორი უჯრა ნაკადულს არ აერთებს, ამიტომ დიაგონალი მას ორად ჭრის.';

  @override
  String get g65AllDone => 'ყველა კუთხე ემთხვევა და ნაკადული მთლიანია.';

  @override
  String g65CornersBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count კუთხე ახლა ვეღარ შესრულდება.',
      one: '$count კუთხე ახლა ვეღარ შესრულდება.',
    );
    return '$_temp0';
  }

  @override
  String get g65Split => 'ნაკადული ერთზე მეტ ნაწილადაა.';

  @override
  String get g65AllDecided => 'ყველა უჯრა გადაწყვეტილია — შეამოწმე კუთხეები.';

  @override
  String get g65ClearShading => 'ჩემი გამუქებების წაშლა';

  @override
  String g65Corner(Object row, Object col, Object value) {
    return 'კუთხე $row, $col: $value';
  }

  @override
  String get g65CannotSatisfy => 'ვერ შესრულდება';

  @override
  String get g65Clear => 'სუფთა';

  @override
  String get g65BesideBroken => 'შეუსრულებელი კუთხის გვერდით';

  @override
  String get commonTurn => 'ბრუნი';

  @override
  String get commonFlip => 'არეკვლა';

  @override
  String get commonPickPieceFirst => 'ჯერ აირჩიე ფიგურა.';

  @override
  String get commonPieceNoFit => 'ეს ფიგურა იქ არ ეტევა.';

  @override
  String commonPiece(Object name) {
    return 'ფიგურა $name';
  }

  @override
  String get commonInTray => 'ლანგარზე';

  @override
  String commonOnBoardAt(Object row, Object col) {
    return 'დაფაზე: რიგი $row, სვეტი $col';
  }

  @override
  String commonTurnNumber(Object turn) {
    return 'ბრუნი $turn';
  }

  @override
  String commonPiecesPlaced(Object placed, Object total) {
    return 'დადებულია $total ფიგურიდან $placed.';
  }

  @override
  String get g66Objective =>
      'გაამუქე მართკუთხედი ყოველი რიცხვის გარშემო, ამ რიცხვის ზომისა, ისე, რომ გაუმუქებელი წყალი ერთიანი დარჩეს.';

  @override
  String get g66Rule1 =>
      'ყოველი გამუქებული ბლოკი მართკუთხედია ზუსტად ერთი რიცხვით და მისი ფართობი ამ რიცხვს უდრის.';

  @override
  String get g66Rule2 =>
      'ორი გამუქებული მართკუთხედი არასდროს ეხება, კუთხითაც კი.';

  @override
  String get g66Rule3 =>
      'ყველა გაუმუქებელი უჯრა გვერდებით უნდა იყოს დაკავშირებული.';

  @override
  String get g66Rule4 => 'არცერთი 2×2 ბლოკი არ უნდა იყოს მთლიანად გაუმუქებელი.';

  @override
  String get g66Rule5 => 'შეეხე უჯრას: ცარიელი, წყალი, გამუქებული, ცარიელი.';

  @override
  String get g66Tip1 =>
      '1 თავად არის მართკუთხედი, ამიტომ გარშემო ყველა უჯრა წყალია.';

  @override
  String get g66Tip2 =>
      '2×2-ის აკრძალვაა მთავარი წესი: თუ სადმე წყლის 2×2 გამოდის, მართკუთხედმა იქ უნდა მიაღწიოს.';

  @override
  String get g66Tip3 =>
      'კიდესთან რიცხვს ნაკლები ფორმა აქვს — კიდიდან ერთ უჯრაში მყოფი 6 მხოლოდ 2×3 შეიძლება იყოს.';

  @override
  String get g66AllDone => 'ყველა მართკუთხედი ეტევა და წყალი ერთიანია.';

  @override
  String g66WaterBlocks(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 2×2 ბლოკი მთლიანად წყალია.',
      one: '$count 2×2 ბლოკი მთლიანად წყალია.',
    );
    return '$_temp0';
  }

  @override
  String get g66NotRectangle => 'გამუქებული ბლოკი მართკუთხედი არ არის.';

  @override
  String get g66WrongNumber => 'გამუქებული ბლოკი თავის რიცხვს არ ემთხვევა.';

  @override
  String get g66CornerTouch => 'ორი გამუქებული ბლოკი კუთხით ეხება.';

  @override
  String get g66WaterSplit => 'წყალი ერთზე მეტ ნაწილადაა.';

  @override
  String get g66AllDecided =>
      'ყველა უჯრა გადაწყვეტილია — შეამოწმე მართკუთხედები.';

  @override
  String commonCellsLeftToDecide(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'გადასაწყვეტია $count უჯრა.',
      one: 'გადასაწყვეტია $count უჯრა.',
    );
    return '$_temp0';
  }

  @override
  String get g66Water => 'წყალი';

  @override
  String get g67Objective =>
      'დადე შავი სამკუთხედები თეთრ უჯრებში ისე, რომ ყველა დარჩენილი თეთრი არე მართკუთხედი იყოს — სწორი ან 45°-ით დახრილი.';

  @override
  String get g67Rule1 =>
      'სამკუთხედი ავსებს უჯრის ნახევარს, კუთხიდან კუთხემდე გაჭრილს. უჯრაში მაქსიმუმ ერთი.';

  @override
  String get g67Rule2 =>
      'შავ კედელზე რიცხვი ითვლის სამკუთხედებს მის პირდაპირ მეზობელ უჯრებში.';

  @override
  String get g67Rule3 =>
      'შეეხე უჯრის კუთხესთან, რომ იქ სამკუთხედი დადო; იმავე კუთხეს კიდევ შეეხე მოსაშორებლად.';

  @override
  String get g67Rule4 =>
      'შეეხე უჯრის შუას წერტილის დასასმელად — შენი ჩანიშვნა, რომ იქ სამკუთხედი არ იქნება.';

  @override
  String get g67Tip1 =>
      '0 ნიშნავს, რომ მის გვერდით ყველა უჯრა სრულად თეთრი რჩება.';

  @override
  String get g67Tip2 =>
      'დახრილი მართკუთხედები მთელ კიდეზე სამკუთხედებით იგება — ოთხი ქმნის უმცირეს რომბს.';

  @override
  String get g67Tip3 =>
      'თეთრი კუთხე არასდროს არ უნდა იყოს წვეტიანი: თუ არე 45°-იანი სოლით მთავრდება, ახლომახლო რაღაც არასწორია.';

  @override
  String get g67AllDone => 'ყველა თეთრი არე მართკუთხედია.';

  @override
  String g67NumbersBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count რიცხვი ახლა ვეღარ შესრულდება.',
      one: '$count რიცხვი ახლა ვეღარ შესრულდება.',
    );
    return '$_temp0';
  }

  @override
  String get g67NotRectangle => 'თეთრი არე ვეღარ იქნება მართკუთხედი.';

  @override
  String get g67TapCorner => 'შეეხე უჯრის კუთხეს სამკუთხედის დასადებად.';

  @override
  String g67TrianglesPlaced(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'დადებულია $count სამკუთხედი.',
      one: 'დადებულია $count სამკუთხედი.',
    );
    return '$_temp0';
  }

  @override
  String get g67ClearTriangles => 'ჩემი სამკუთხედების წაშლა';

  @override
  String get g67Triangles => 'სამკუთხედი';

  @override
  String g67WallNumbered(Object number) {
    return 'კედელი რიცხვით $number';
  }

  @override
  String get g67CannotMeet => 'ვერ შესრულდება';

  @override
  String get commonSatisfied => 'შესრულებული';

  @override
  String get g67TriNE => 'სამკუთხედი ჩრდილო-აღმოსავლეთ კუთხეში';

  @override
  String get g67TriSE => 'სამკუთხედი სამხრეთ-აღმოსავლეთ კუთხეში';

  @override
  String get g67TriSW => 'სამკუთხედი სამხრეთ-დასავლეთ კუთხეში';

  @override
  String get g67TriNW => 'სამკუთხედი ჩრდილო-დასავლეთ კუთხეში';

  @override
  String get g67Dotted => 'წერტილით';

  @override
  String get g67BreaksRectangle => 'არღვევს მართკუთხედს';

  @override
  String get g68Objective =>
      'ჩაალაგე ფიგურები დაფაზე და გაწმინდე ხაზები, რამდენ ხანსაც შეძლებ.';

  @override
  String get g68Rule1 =>
      'გადაათრიე ფიგურა ლანგრიდან დაფაზე. ან შეეხე ფიგურას, შემდეგ იქ, სადაც მისი შუა უნდა იყოს.';

  @override
  String get g68Rule2 => 'სავსე რიგი ან სვეტი მაშინვე ქრება.';

  @override
  String get g68Rule3 =>
      'ფიგურები ვერ ტრიალდება. სამივეს დადების შემდეგ ახალი სამეული მოდის.';

  @override
  String get g68Rule4 =>
      'თამაში მთავრდება, როცა დარჩენილი ფიგურებიდან არცერთი არ ეტევა.';

  @override
  String get g68Rule5 =>
      'ყოველი დადებული უჯრა 1 ქულაა. ხაზი 10 ქულაა, რამდენიმე ერთად კი მეტი: 30 ორისთვის, 60 სამისთვის.';

  @override
  String get g68Tip1 =>
      'დატოვე ადგილი დიდი 3×3 კვადრატისა და სწორი ხუთიანისთვის — მათ ყველაზე მეტი ადგილი სჭირდებათ.';

  @override
  String get g68Tip2 => 'რიგისა და სვეტის ერთად გაწმენდა ორ ხაზად ითვლება.';

  @override
  String get g68NoRoom => 'არცერთი ფიგურისთვის ადგილი აღარაა.';

  @override
  String get g68TapMiddle => 'შეეხე, სადაც ფიგურის შუა უნდა იყოს.';

  @override
  String get g68DragHint =>
      'გადაათრიე ფიგურა დაფაზე, ან შეეხე მას და შემდეგ უჯრას.';

  @override
  String get g68Lines => 'ხაზი';

  @override
  String get g68NoRoomBanner => 'ადგილი აღარაა';

  @override
  String g68FinalScore(num count, Object score) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'საბოლოო ქულა: $score · $count ხაზი',
      one: 'საბოლოო ქულა: $score · $count ხაზი',
    );
    return '$_temp0';
  }

  @override
  String get g68Filled => 'შევსებული';

  @override
  String g68PieceOf(Object number) {
    return 'ფიგურა $number სამიდან';
  }

  @override
  String get g68Placed => 'დადებული';

  @override
  String g68Squares(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count უჯრა',
      one: '$count უჯრა',
    );
    return '$_temp0';
  }

  @override
  String g68Size(Object width, Object height) {
    return 'სიგანე $width, სიმაღლე $height';
  }

  @override
  String get g68FitsNowhere => 'არსად ეტევა';

  @override
  String get g69Objective =>
      'ზუსტად შეავსე მუქი სილუეტი შვიდივე ფიგურით: ორი დიდი სამკუთხედი, საშუალო სამკუთხედი, ორი პატარა სამკუთხედი, კვადრატი და პარალელოგრამი.';

  @override
  String get g69Rule1 =>
      'გადაათრიე ფიგურა ლანგრიდან დაფაზე, ან შეეხე მას და შემდეგ დაფას.';

  @override
  String get g69Rule2 =>
      'დაფაზე ფიგურას გადაათრიე გადასაადგილებლად. შეეხე ასარჩევად.';

  @override
  String get g69Rule3 =>
      'დაფის ქვემოთ ღილაკებით არჩეული ფიგურა მეოთხედი ბრუნით მოაბრუნე, გადააბრუნე ან ლანგარზე დააბრუნე.';

  @override
  String get g69Rule4 =>
      'ფიგურები არ უნდა გადაფარავდეს ან გარეთ გამოდიოდეს. ნებისმიერი განლაგება, რომელიც ფორმას ავსებს, ითვლება.';

  @override
  String get g69Tip1 =>
      'ჯერ ორი დიდი სამკუთხედი დადე — ისინი ფორმის უმეტესობას წყვეტს.';

  @override
  String get g69Tip2 => 'გადაბრუნებისას მხოლოდ პარალელოგრამი იცვლება.';

  @override
  String get g69Tip3 =>
      'ფიგურა ჩვეულებრივ ნახატთან შედარებით 45°-ითაა მობრუნებული, ამიტომ კლასიკური კვადრატი კუთხეზე დგას.';

  @override
  String get g69Filled => 'სილუეტი შევსებულია.';

  @override
  String get g69Overlap => 'ორი ფიგურა ფარავს.';

  @override
  String get g69Spill => 'ფიგურა ფორმიდან გარეთ გამოდის.';

  @override
  String get g69DragHint => 'გადაათრიე ფიგურა სილუეტზე.';

  @override
  String get g69BackToTray => 'ლანგარზე დაბრუნება';

  @override
  String g69Board(Object name, Object covered) {
    return 'დაფა, სილუეტი $name, დაფარულია 32 ნაწილიდან $covered';
  }

  @override
  String get g69PieceLarge => 'დიდი სამკუთხედი';

  @override
  String get g69PieceMedium => 'საშ. სამკუთხედი';

  @override
  String get g69PieceSmall => 'პატარა სამკუთხედი';

  @override
  String get g69PieceSquare => 'კვადრატი';

  @override
  String get g69PieceParallelogram => 'პარალელოგრამი';

  @override
  String get g69Square => 'კვადრატი';

  @override
  String get g69Rectangle => 'მართკუთხედი';

  @override
  String get g69Triangle => 'სამკუთხედი';

  @override
  String get g69Parallelogram => 'პარალელოგრამი';

  @override
  String get g69Trapezoid => 'ტრაპეცია';

  @override
  String get g69House => 'სახლი';

  @override
  String get g69Arrow => 'ისარი';

  @override
  String get g69Hexagon => 'ექვსკუთხედი';

  @override
  String get g69Sailboat => 'იალქნიანი';

  @override
  String get g69Tent => 'კარავი';

  @override
  String get g69Steps => 'საფეხურები';

  @override
  String get g69Bridge => 'ხიდი';

  @override
  String get g69LetterT => 'ასო T';

  @override
  String get g69Boot => 'ჩექმა';

  @override
  String get g69Rocket => 'რაკეტა';

  @override
  String get g69Hourglass => 'ქვიშის საათი';

  @override
  String get g69Lamp => 'ლამპა';

  @override
  String get g69Chevron => 'შევრონი';

  @override
  String get g69Signpost => 'საგზაო მაჩვენებელი';

  @override
  String get g69Turtle => 'კუ';

  @override
  String get g70Objective =>
      'ჩაალაგე თორმეტივე პენტომინო მართკუთხედში ცარიელი ადგილებისა და გადაფარვის გარეშე.';

  @override
  String get g70Rule1 =>
      'აირჩიე ფიგურა ლანგრიდან. ღილაკებით მოაბრუნე ან გადააბრუნე, შემდეგ გადაათრიე დაფაზე ან შეეხე, სადაც მისი შუა უნდა იყოს.';

  @override
  String get g70Rule2 => 'დაფაზე ფიგურას შეეხე, რომ უკან აიღო.';

  @override
  String get g70Rule3 =>
      'ყოველ დაფაზე ზუსტად 60 უჯრაა — თორმეტი ხუთუჯრიანი ფიგურა.';

  @override
  String get g70Rule4 =>
      'საათი პირველი ფიგურით იწყება. საუკეთესო დრო ყოველი დაფისთვის ინახება.';

  @override
  String get g70Tip1 =>
      'ჯერ კუთხეები და კიდეები შეავსე; X და U იქ მოუხერხებელია.';

  @override
  String get g70Tip2 =>
      'გამოკეტილი ცარიელი ადგილი, რომელიც 5-ის ჯერადი არაა, ვერასდროს შეივსება — მინიშნება გეტყვის, თუ შენი ფიგურებით ვერ დასრულდება.';

  @override
  String get g70Tip3 => '3×20-ს მხოლოდ ორი ამონახსნი აქვს. 6×10-ს — 2,339.';

  @override
  String get g70NoAnswer =>
      'ეს ფიგურები ყველა ვერ დარჩება — ამონახსნი მათთან არ არსებობს.';

  @override
  String get commonHintTimeout =>
      'მინიშნება დროულად ვერ მოიძებნა. სცადე ხელახლა.';

  @override
  String get g70AllFit => 'თორმეტივე ფიგურა ჩაეტია.';

  @override
  String get g70TurnHint =>
      'მოაბრუნე ან გადააბრუნე, შემდეგ გადაათრიე ან შეეხე ადგილს.';

  @override
  String commonLevelNumber(Object number) {
    return 'დონე $number';
  }

  @override
  String get commonLevelPrevious => 'წინა დონე';

  @override
  String get commonLevelNext => 'შემდეგი დონე';

  @override
  String get commonRestartDeal => 'დარიგების თავიდან დაწყება';

  @override
  String get commonPar => 'ნორმა';

  @override
  String commonParIs(Object par) {
    return 'ნორმაა $par.';
  }

  @override
  String commonPerfectPar(Object par) {
    return 'იდეალური ამოხსნა — ნორმაა $par.';
  }

  @override
  String get commonColorTeal => 'ფირუზისფერი';

  @override
  String get commonColorIndigo => 'ინდიგო';

  @override
  String get commonColorBrown => 'ყავისფერი';

  @override
  String get commonColorSilver => 'ვერცხლისფერი';

  @override
  String get g71Objective => 'ასხი, სანამ ყოველ კოლბაში ერთი ფერი არ დარჩება.';

  @override
  String get g71Rule1 =>
      'შეეხე კოლბას, შემდეგ იქ, სადაც უნდა ჩაასხა. ზედა ფერი გადაისხმება, რამდენიც ჩაეტევა.';

  @override
  String get g71Rule2 => 'შეგიძლია ჩაასხა იმავე ფერზე ან ცარიელ კოლბაში.';

  @override
  String get g71Rule3 => 'დაბრუნება სვლას აუქმებს. ყოველი დარიგება ამოხსნადია.';

  @override
  String get g71Tip1 =>
      'დამატებითი კოლბა რაც შეიძლება დიდხანს ცარიელი შეინარჩუნე.';

  @override
  String get g71Tip2 =>
      'თუ გაიჭედე, მინიშნება გეტყვის, კიდევ ამოხსნადია თუ არა პოზიცია.';

  @override
  String get g71BallNoFit => 'ეს ბურთი იქ ვერ წავა.';

  @override
  String get g71PourNoFit => 'იქ ვერ ჩაისხმება.';

  @override
  String get g71DeadEnd =>
      'ეს პოზიცია ვერ ამოიხსნება — დააბრუნე რამდენიმე სვლა.';

  @override
  String get g71AllSorted => 'ყველა კოლბა დახარისხებულია.';

  @override
  String get g71NoMoves => 'სვლა აღარაა — დააბრუნე ან დაიწყე თავიდან.';

  @override
  String get g71TapBallTarget => 'ახლა შეეხე, სად წავა ზედა ბურთი.';

  @override
  String get g71TapPourTarget => 'ახლა შეეხე, სად ჩაასხა.';

  @override
  String get g71TapTube =>
      'შეეხე კოლბას, შემდეგ კოლბას, სადაც ზედა ფერი გადავა.';

  @override
  String g71SortedIn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'დახარისხდა $count სვლაში',
      one: 'დახარისხდა $count სვლაში',
    );
    return '$_temp0';
  }

  @override
  String g71Tube(Object number, Object count) {
    return 'კოლბა $number, სულ $count';
  }

  @override
  String g71BottomToTop(Object colours) {
    return 'ქვემოდან ზემოთ: $colours';
  }

  @override
  String get g71Complete => 'მზადაა';

  @override
  String get g72Objective =>
      'ასხი, სანამ ყოველ კოლბაში ერთი ფერი არ დარჩება, დონე დონის შემდეგ.';

  @override
  String get g72Rule3 =>
      'ყოველი დონე ფიქსირებული თავსატეხია — თავიდან ექვსი ფერი, ბოლოს თორმეტი. ყველა ამოხსნადია.';

  @override
  String get g72Tip1 =>
      'ადრევე შეავსე ერთი კოლბა ერთი ფერით: ეს დანარჩენისთვის ადგილს ათავისუფლებს.';

  @override
  String get g72Tip2 => 'მინიშნებით შეამოწმე, კიდევ ამოხსნადია თუ არა პოზიცია.';

  @override
  String get g73Objective =>
      'გადაიტანე ბურთები, სანამ ყოველ კოლბაში ერთი ფერი არ დარჩება.';

  @override
  String get g73Rule1 =>
      'შეეხე კოლბას, შემდეგ იქ, სადაც მისი ზედა ბურთი წავა. ერთდროულად ერთი ბურთი გადადის.';

  @override
  String get g73Rule2 =>
      'ბურთი შეიძლება დაიდოს იმავე ფერის ბურთზე ან ცარიელ კოლბაში.';

  @override
  String get g73Tip1 =>
      'სათითაოდ გადატანას მეტი სვლა სჭირდება, ვიდრე ჩასხმას — დაგეგმე თანმიმდევრობა, სანამ დამატებით კოლბას შეავსებ.';

  @override
  String get g74Objective =>
      'ახტუნე ფიშკები, სანამ ერთი არ დარჩება — ცენტრალურ ორმოში.';

  @override
  String get g74Rule1 =>
      'შეეხე ფიშკას, შემდეგ ორი ნაბიჯით მოშორებულ ცარიელ ორმოს: ზემოთ, ქვემოთ, მარცხნივ ან მარჯვნივ. გადახტომილი ფიშკა იშლება.';

  @override
  String get g74Rule2 =>
      'თამაში მთავრდება, როცა ნახტომი აღარაა. ცენტრში ერთი ფიშკა იდეალური დასასრულია; რაც ნაკლები დარჩება, მით უკეთესი.';

  @override
  String get g74Rule3 => 'დაბრუნება ნახტომს აუქმებს.';

  @override
  String get g74Tip1 => 'შუამდე ჯვრის მკლავები გაწმინდე.';

  @override
  String get g74Tip2 =>
      'მკლავის კუთხეში გაჭედილ ფიშკებამდე ვეღარასდროს მიხვალ.';

  @override
  String get g74NoJump => 'ამ ფიშკას ნახტომი არ აქვს.';

  @override
  String get g74BadJump => 'ფიშკა ერთ მეზობელს გადაახტება ცარიელ ორმოში.';

  @override
  String get g74DeadEnd =>
      'ეს პოზიცია ვერ დასრულდება — დააბრუნე რამდენიმე ნახტომი.';

  @override
  String get g74HintTimeout =>
      'მინიშნება აქედან დროულად ვერ მოიძებნა. დააბრუნე და სცადე ხელახლა.';

  @override
  String get g74Solved => 'დარჩა ერთი ფიშკა საბოლოო ორმოში.';

  @override
  String get g74NotOnFinish => 'დარჩა ერთი ფიშკა — მაგრამ არა საბოლოო ორმოში.';

  @override
  String g74Stuck(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ნახტომი აღარაა. დარჩა $count ფიშკა.',
      one: 'ნახტომი აღარაა. დარჩა $count ფიშკა.',
    );
    return '$_temp0';
  }

  @override
  String get g74TapHole => 'შეეხე გამოყოფილ ორმოს იქ გადასახტომად.';

  @override
  String get g74TapPeg => 'შეეხე ფიშკას, შემდეგ ორმოს, სადაც გადახტება.';

  @override
  String get g74Pegs => 'ფიშკა';

  @override
  String get g74Jumps => 'ნახტომი';

  @override
  String g74LeftCount(Object count) {
    return 'დარჩა $count';
  }

  @override
  String get g74SolvedBang => 'ამოხსნილია!';

  @override
  String g74PegsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'დარჩა $count ფიშკა',
      one: 'დარჩა $count ფიშკა',
    );
    return '$_temp0';
  }

  @override
  String get g74LastPegFinish => 'ბოლო ფიშკა საბოლოო ორმოში დგას.';

  @override
  String get g74UndoTryAnother => 'დააბრუნე და სხვა გზა სცადე.';

  @override
  String get g74NextPattern => 'შემდეგი ნიმუში';

  @override
  String get g74PatternPrevious => 'წინა ნიმუში';

  @override
  String get g74PatternNext => 'შემდეგი ნიმუში';

  @override
  String get g74Peg => 'ფიშკა';

  @override
  String get g74FinishHole => 'საბოლოო ორმო';

  @override
  String get g74CanLand => 'აქ შეიძლება დახტომა';

  @override
  String get g75Objective =>
      'ყოველი ნიმუში გაწმინდე ერთ ფიშკამდე, რომბის ცენტრში.';

  @override
  String get g75Rule2 =>
      'ყოველი დონე სხვა ნიმუშით იწყება. შუა შემოხაზული ორმო ბოლო ფიშკის ადგილია.';

  @override
  String get g75Rule3 => 'დაბრუნება ნახტომს აუქმებს. ყოველი ნიმუში ამოხსნადია.';

  @override
  String get g75Tip1 =>
      'იმოქმედე გარედან შიგნით: ცენტრიდან შორს მყოფ ფიშკებს დაბრუნებაში ყველაზე მეტი დახმარება სჭირდებათ.';

  @override
  String get g75Tip2 =>
      'მინიშნება ასევე გეტყვის, როცა პოზიცია ვეღარ დასრულდება.';

  @override
  String get g75Cross => 'ჯვარი';

  @override
  String get g75LowCross => 'დაბალი ჯვარი';

  @override
  String get g75LongCross => 'გრძელი ჯვარი';

  @override
  String get g75Plus => 'პლუსი';

  @override
  String get g75Tee => 'ასო T';

  @override
  String get g75Arrow => 'ისარი';

  @override
  String get g75Fountain => 'შადრევანი';

  @override
  String get g75Ring => 'რგოლი';

  @override
  String get g75Pyramid => 'პირამიდა';

  @override
  String get g75Hourglass => 'ქვიშის საათი';

  @override
  String get g75Window => 'ფანჯარა';

  @override
  String get g75Diamond => 'რომბი';

  @override
  String get g75Square => 'კვადრატი';

  @override
  String get g76Objective =>
      'მოაშორე სხვა მანქანები, რომ წითელი მარჯვენა გასასვლელით გავიდეს.';

  @override
  String get g76Rule1 =>
      'მანქანები მხოლოდ წინ და უკან სრიალებს, საკუთარ ზოლში.';

  @override
  String get g76Rule2 =>
      'გადაათრიე მანქანა, ან შეეხე მას და შემდეგ მის ზოლში უჯრას.';

  @override
  String get g76Rule3 =>
      'სვლა ერთი გასრიალებაა, რამდენზეც არ უნდა იყოს. ნორმა დონისთვის საჭირო სვლების მინიმუმია.';

  @override
  String get g76Tip1 =>
      'იფიქრე უკუღმა: რა უნდა გადაადგილდეს მანამ, სანამ წითლის დამბლოკავი მანქანა შეძლებს?';

  @override
  String get g76Tip2 =>
      'მინიშნება ყოველთვის უმოკლესი ამოხსნის პირველ სვლას გაძლევს.';

  @override
  String get g76CarBlocked =>
      'მანქანას წინ გზა აქვს გადაკეტილი. უკან წაიყვანე ან გზა გაწმინდე.';

  @override
  String get g76BlockNoSlide => 'ბლოკი იქ ვერ გასრიალდება.';

  @override
  String get g76WayOut => 'გასასვლელი თავისუფალია!';

  @override
  String get g76LotEmpty => 'სადგომი ცარიელია!';

  @override
  String get g76DragCar =>
      'გადაათრიე მანქანა მის ზოლში, ან შეეხე მას და შემდეგ უჯრას.';

  @override
  String get g76DragBlock =>
      'გადაათრიე ბლოკი მის ზოლში, ან შეეხე მას და შემდეგ უჯრას.';

  @override
  String get g76TapLane => 'შეეხე უჯრას მის ზოლში იქ გასასრიალებლად.';

  @override
  String g76TapCar(Object count) {
    return 'შეეხე მანქანას წინ წასასვლელად, ან გადაათრიე. დარჩა $count.';
  }

  @override
  String get g76FacingRight => 'მარჯვნივ მიმართული';

  @override
  String get g76FacingLeft => 'მარცხნივ მიმართული';

  @override
  String get g76FacingDown => 'ქვემოთ მიმართული';

  @override
  String get g76FacingUp => 'ზემოთ მიმართული';

  @override
  String get g76LyingAcross => 'ჰორიზონტალური';

  @override
  String get g76StandingUp => 'ვერტიკალური';

  @override
  String g76Target(Object letter) {
    return 'სამიზნე $letter';
  }

  @override
  String g76Vehicle(Object letter) {
    return 'მანქანა $letter';
  }

  @override
  String g76FromTo(Object row1, Object col1, Object row2, Object col2) {
    return 'რიგი $row1 სვეტი $col1-დან რიგი $row2 სვეტი $col2-მდე';
  }

  @override
  String get g77Objective =>
      'ასრიალე ხის ბლოკები, სანამ წითელი ბლოკი მარჯვენა ღიობიდან არ გავა.';

  @override
  String get g77Rule1 =>
      'გრძელი ბლოკები მარცხნივ-მარჯვნივ სრიალებს; მაღალი — ზემოთ-ქვემოთ.';

  @override
  String get g77Rule2 =>
      'გადაათრიე ბლოკი, ან შეეხე მას და შემდეგ მის ზოლში უჯრას.';

  @override
  String get g77Rule3 =>
      'სვლა ერთი გასრიალებაა, რამდენზეც არ უნდა იყოს. ნორმა დონისთვის საჭირო სვლების მინიმუმია.';

  @override
  String get g77Tip1 =>
      'მოძებნე წითელი ბლოკის გზაზე მდგომი ბლოკი, შემდეგ იკითხე, რა ბლოკავს მას.';

  @override
  String get g77Tip2 => 'ოცდაათი დონე, ორი სვლიდან ოცდახუთამდე.';

  @override
  String get g78Objective => 'გამოიყვანე ყველა მანქანა სადგომიდან.';

  @override
  String get g78Rule1 =>
      'მანქანა წინ გადის — იქით, საითაც ფარები იყურება — როცა კიდემდე არაფერი უშლის.';

  @override
  String get g78Rule2 =>
      'შეეხე მანქანას, რომ რაც შეიძლება შორს წავიდეს წინ, ღია გზაზე კი გავიდეს. გადაათრიე, რომ უკან წაიყვანო ან ზოლში გადააადგილო.';

  @override
  String get g78Rule3 =>
      'სვლა ერთი გასვლა ან გასრიალებაა. ნორმა დონისთვის საჭირო სვლების მინიმუმია.';

  @override
  String get g78Tip1 =>
      'წინ დაბლოკილი მანქანა შეიძლება უკან უნდა წავიდეს, რომ გადამკვეთი გაატაროს.';

  @override
  String get g78Tip2 =>
      'ცარიელი ზოლისკენ მიმართული მანქანები ყოველთვის პირველი წავა.';

  @override
  String get g79Objective =>
      'დაალაგე და აბრუნე ნაწილები ისე, რომ ყოველი შეხებული კიდე ემთხვეოდეს, ხოლო სწორი კიდეები გარშემო იყოს.';

  @override
  String get g79Rule1 =>
      'შეეხე ნაწილს, რომ საათის ისრის მიმართულებით მეოთხედით მოტრიალდეს.';

  @override
  String get g79Rule2 =>
      'გადაათრიე ნაწილი მეორეზე ადგილების გასაცვლელად — ან ხანგრძლივად დააჭირე ერთს და შეეხე, სადაც უნდა წავიდეს.';

  @override
  String get g79Rule3 => 'კიდეები ემთხვევა, როცა ფერიც და სიმბოლოც ერთნაირია.';

  @override
  String get g79Tip1 =>
      'ორი სწორი კიდის მქონე ნაწილი კუთხეა; ერთი სწორი კიდით — გვერდი.';

  @override
  String get g79Tip2 => 'ჯერ ჩარჩო ააგე, შემდეგ შიგნით იმუშავე.';

  @override
  String get g79RedCircle => 'წითელი წრე';

  @override
  String get g79BlueTriangle => 'ლურჯი სამკუთხედი';

  @override
  String get g79YellowSquare => 'ყვითელი კვადრატი';

  @override
  String get g79GreenDiamond => 'მწვანე რომბი';

  @override
  String get g79Flat => 'სწორი';

  @override
  String get g79AllMatch => 'ყველა კიდე ემთხვევა.';

  @override
  String get g79TapWhere => 'შეეხე, სადაც ეს ნაწილი უნდა წავიდეს.';

  @override
  String g79EdgesWrong(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count კიდე არ ემთხვევა.',
      one: '$count კიდე არ ემთხვევა.',
    );
    return '$_temp0';
  }

  @override
  String g79RoughBorder(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'საზღვარზე $count ფიგურული კიდეა.',
      one: 'საზღვარზე $count ფიგურული კიდეა.',
    );
    return '$_temp0';
  }

  @override
  String get g79TapTurn => 'შეეხე მოსაბრუნებლად, გადაათრიე გასაცვლელად.';

  @override
  String get g79HideMismatches => 'შეუსაბამობების დამალვა';

  @override
  String get g79ShowMismatches => 'შეუსაბამობების ჩვენება';

  @override
  String get g79PlacePiece => 'ნაწილის დადება';

  @override
  String g79PieceEdges(Object north, Object east, Object south, Object west) {
    return 'ნაწილი: ჩრდილოეთი $north, აღმოსავლეთი $east, სამხრეთი $south, დასავლეთი $west';
  }

  @override
  String get g79PickedUp => 'აღებული';

  @override
  String get g80Objective =>
      'დადე სარკეები ისე, რომ ლაზერმა ყველა სამიზნე გაიაროს.';

  @override
  String get g80Rule1 =>
      'შეეხე ცარიელ უჯრას სარკის დასადებად; კიდევ შეეხე მოსაბრუნებლად, მესამედ — ასაღებად.';

  @override
  String get g80Rule2 =>
      'ყოველ დონეს ზუსტად იმდენი სარკე აქვს, რამდენიც სჭირდება.';

  @override
  String get g80Rule3 =>
      'კედლები სხივს აჩერებს. ნაცრისფერი სარკეები უძრავია. სამიზნეები სხივს ატარებს.';

  @override
  String get g80Tip1 => 'გაჰყევი სხივს უკუღმა ბოლო სამიზნიდან.';

  @override
  String get g80Tip2 => 'უძრავი სარკე შეიძლება შენს ერთ სარკეს გიზოგავდეს.';

  @override
  String get g80NoMirrors => 'სარკე აღარ დარჩა — გადაადგილე უკვე დადებული.';

  @override
  String get g80AllLit => 'ყველა სამიზნე განათებულია.';

  @override
  String g80TargetsLit(num all, Object lit) {
    String _temp0 = intl.Intl.pluralLogic(
      all,
      locale: localeName,
      other: 'განათდა $all სამიზნიდან $lit.',
      one: 'განათდა $all სამიზნიდან $lit.',
    );
    return '$_temp0';
  }

  @override
  String get g80Mirrors => 'სარკე';

  @override
  String get g80Lit => 'ანთია';

  @override
  String get g80Target => 'სამიზნე';

  @override
  String get g80TargetLit => 'განათებული';

  @override
  String get g80YourMirror => 'შენი სარკე';

  @override
  String get g80FixedMirror => 'უძრავი სარკე';

  @override
  String get commonRestartPuzzle => 'თავსატეხის თავიდან დაწყება';

  @override
  String commonRowNumber(Object number) {
    return 'რიგი $number';
  }

  @override
  String get commonColorAmber => 'ქარვისფერი';

  @override
  String get g81Objective =>
      'იპოვე ყუთში დამალული სარკეები რაც შეიძლება ცოტა ლაზერით.';

  @override
  String get g81Rule1 =>
      'შეეხე კიდის პორტს, რომ ლაზერი შიგ გაუშვა. შესვლისა და გამოსვლის ადგილი ერთი რიცხვით აღინიშნება.';

  @override
  String get g81Rule2 =>
      'შეეხე უჯრას სარკის მოსანიშნად: / შემდეგ \\ შემდეგ არაფერი.';

  @override
  String get g81Rule3 =>
      'როცა გგონია, რომ იპოვე, დააჭირე შემოწმებას. მართალი ხარ, თუ ყოველი ლაზერი შენი ყუთიდან ისე გამოდის, როგორც ნამდვილიდან. არასწორი შემოწმება 5 ქულა ღირს.';

  @override
  String get g81Tip1 =>
      'ლაზერს, რომელიც შესვლის ადგილის პირდაპირ გამოდის, სარკე არ გადაუკვეთავს.';

  @override
  String get g81Tip2 =>
      'ქულა = გაშვებული ლაზერები და არასწორი შემოწმებები — ნაკლები უკეთესია.';

  @override
  String get g81Top => 'ზემოთ';

  @override
  String get g81Right => 'მარჯვნივ';

  @override
  String get g81Bottom => 'ქვემოთ';

  @override
  String get g81Left => 'მარცხნივ';

  @override
  String get g81AlreadyFired =>
      'უკვე გაშვებულია — ამ ლაზერმა ყველაფერი გითხრა.';

  @override
  String g81NotYet(num count, Object cost) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'ჯერ არა: $count ლაზერი სხვანაირად გამოვიდოდა. ეს $cost ქულა დაგიჯდა.',
      one:
          'ჯერ არა: $count ლაზერი სხვანაირად გამოვიდოდა. ეს $cost ქულა დაგიჯდა.',
    );
    return '$_temp0';
  }

  @override
  String get g81FoundThem => 'იპოვე ისინი.';

  @override
  String get g81TapPort => 'შეეხე კიდის პორტს ლაზერის გასაშვებად.';

  @override
  String g81MirrorsMarked(Object marked, Object total) {
    return 'მონიშნულია $total სარკიდან $marked.';
  }

  @override
  String get g81RestartBox => 'ამ ყუთის თავიდან დაწყება';

  @override
  String get g81Lasers => 'ლაზერი';

  @override
  String g81FoundScore(Object score) {
    return 'ნაპოვნია, ქულა: $score';
  }

  @override
  String g81LasersCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ლაზერი',
      one: '$count ლაზერი',
    );
    return '$_temp0';
  }

  @override
  String g81WrongChecks(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count არასწორი შემოწმება',
      one: '$count არასწორი შემოწმება',
    );
    return '$_temp0';
  }

  @override
  String get g81NewBox => 'ახალი ყუთი';

  @override
  String get commonCheck => 'შემოწმება';

  @override
  String get g81ShowMirror => 'სარკის ჩვენება';

  @override
  String g81Port(Object side, Object number) {
    return 'პორტი $side $number';
  }

  @override
  String get g81Fire => 'გაშვება';

  @override
  String g81Shot(Object label) {
    return 'გასროლა $label';
  }

  @override
  String get g81Mirror => 'სარკე';

  @override
  String get g81Marked => 'მონიშნ.';

  @override
  String get g82Objective =>
      'გადახაზე რიცხვები ისე, რომ ყოველ რიგსა და სვეტში დარჩენილების ჯამი მის გვერდით მითითებას ემთხვეოდეს — და ციფრი არ მეორდებოდეს.';

  @override
  String get g82Rule1 =>
      'შეეხე რიცხვს მის გადასახაზად; კიდევ შეეხე დასაბრუნებლად.';

  @override
  String get g82Rule2 =>
      'ხანგრძლივად დააჭირე რიცხვს, რომ შემოხაზო, როგორც აუცილებლად დასატოვებელი.';

  @override
  String get g82Rule3 =>
      'მარჯვენა რიცხვი რიგის მიზანია; ქვემოთ — სვეტის. ყოველ თავსატეხს ზუსტად ერთი ამონახსნი აქვს.';

  @override
  String get g82Tip1 => 'რიგში ორი ტოლი ციფრი: ერთი მაინც უნდა წავიდეს.';

  @override
  String get g82Tip2 =>
      'რიგი, რომლის რიცხვების ჯამი უკვე მიზანს უდრის, ყველას ინარჩუნებს.';

  @override
  String get g82AllMet => 'ყველა ჯამი შესრულდა გამეორების გარეშე.';

  @override
  String g82Repeats(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count რიცხვი მეორდება დასრულებულ რიგში ან სვეტში.',
      one: '$count რიცხვი მეორდება დასრულებულ რიგში ან სვეტში.',
    );
    return '$_temp0';
  }

  @override
  String g82SumsMet(Object met, Object total) {
    return 'შესრულებულია $total ჯამიდან $met.';
  }

  @override
  String get g82HideRepeats => 'გამეორებების დამალვა';

  @override
  String get g82ShowRepeats => 'გამეორებების ჩვენება';

  @override
  String g82Clue(Object what, Object target, Object sum) {
    return '$what, მიზანი $target, ახლა $sum';
  }

  @override
  String get g82CrossedOut => 'გადახაზული';

  @override
  String get g82Circled => 'შემოხაზული';

  @override
  String get g82RepeatsLine => 'მეორდება დასრულებულ ხაზში';

  @override
  String get g83Objective =>
      'შეავსე ბადე ისე, რომ ყოველ რიგს, სვეტსა და შემოხაზულ არეში თითო ციფრი ერთხელ იყოს.';

  @override
  String get g83Rule1 =>
      'არეები არაწესიერია: თითოეული მუქად შემოხაზულია და იმდენი უჯრა აქვს, რამდენიც ბადის სიგანეა.';

  @override
  String get g83Rule2 =>
      'შეეხე უჯრას, შემდეგ ციფრს. წესის დამრღვევი ციფრები წითლდება.';

  @override
  String get g83Rule3 => 'ყოველ თავსატეხს ზუსტად ერთი ამონახსნი აქვს.';

  @override
  String get g83Tip1 =>
      'რიგში ან სვეტში გამოშვერილ არეს შეუძლია ციფრი რიგის არის გარეთ ნაწილს მიაჯაჭვოს.';

  @override
  String get g83ClearDigits => 'ჩემი ციფრების წაშლა';

  @override
  String get g83Empty => 'ცარიელი';

  @override
  String get g83Dealing => 'თავსატეხი მზადდება…';

  @override
  String g83InCage(Object count, Object sum) {
    return 'გალიაში $count უჯრა, ჯამი $sum';
  }

  @override
  String g83ArrowCircle(Object count) {
    return 'ისრის წრე, $count უჯრა';
  }

  @override
  String get g83OnArrow => 'ისარზე';

  @override
  String get g84Objective =>
      'შეავსე ბადე ისე, რომ ყოველ რიგს, სვეტსა და ბლოკში თითო ციფრი ერთხელ იყოს — და ყოველი ისრის ციფრების ჯამი მის წრეში ციფრს უდრიდეს.';

  @override
  String get g84Rule1 =>
      'ისარი წრიდან იწყება. მის ღერძზე უჯრების ჯამი წრის ციფრს უდრის; ისინი შეიძლება გამეორდეს, თუ ერთ რიგში, სვეტში ან ბლოკში არ არიან.';

  @override
  String get g84Tip1 => 'წრე ყოველთვის მეტია ისრის ნებისმიერ ცალკე ციფრზე.';

  @override
  String get g84Tip2 =>
      '1–9 ბადეზე ორუჯრიან ისარს წრეში 1 ან 2 ვერასდროს ექნება.';

  @override
  String get g85Objective =>
      'შეავსე ბადე ისე, რომ ყოველ რიგს, სვეტსა და ბლოკში თითო ციფრი ერთხელ იყოს — და ყოველი წყვეტილი გალიის ციფრების ჯამი მის კუთხეში პატარა რიცხვს უდრიდეს.';

  @override
  String get g85Rule1 => 'გალიაში ციფრი არ მეორდება.';

  @override
  String get g85Rule3 =>
      'ყოველ თავსატეხს ზუსტად ერთი ამონახსნი აქვს, ხშირად მოცემული ციფრების გარეშე.';

  @override
  String get g85Tip1 =>
      'ყოველი რიგის, სვეტისა და ბლოკის ჯამი ერთნაირია: 21 6×6-ზე, 45 9×9-ზე.';

  @override
  String get g85Tip2 => 'ორუჯრიან გალიაში ჯამით 3 მხოლოდ 1 და 2 შეიძლება იყოს.';

  @override
  String get g86Objective =>
      'დადგი N ლაზიერი N×N დაფაზე ისე, რომ არცერთი ორი არ იყოს ერთ რიგში, სვეტში ან დიაგონალზე — შემდეგ იპოვე დანარჩენი ყველა ვარიანტი.';

  @override
  String get g86Rule1 =>
      'შეეხე უჯრას ლაზიერის დასადგმელად; კიდევ შეეხე ასაღებად.';

  @override
  String get g86Rule2 =>
      'ერთმანეთის მსხვერპლი ლაზიერები წითლდება. გამუქებული უჯრები საფრთხის ქვეშაა.';

  @override
  String get g86Rule3 =>
      'ყოველ ზომას ამონახსნების ფიქსირებული რაოდენობა აქვს: 2 4×4-ზე, 92 8×8-ზე. ყოველი ნაპოვნი ინახება.';

  @override
  String get g86Tip1 =>
      'თითო ლაზიერი ყოველ რიგსა და სვეტში — დაიწყე ზედა რიგიდან და ჩადი ქვემოთ.';

  @override
  String get g86Tip2 => 'კუთხეში მდგომი ლაზიერი მთელ დიაგონალს ბლოკავს.';

  @override
  String get g86HintSolved => 'ამოხსნილია მინიშნებით — კოლექციაში არ დაემატა.';

  @override
  String get g86FoundBefore =>
      'ეს უკვე ნაპოვნი გაქვს. გაასუფთავე დაფა და სცადე სხვა.';

  @override
  String get g86NoAnswer => 'ამ ლაზიერებით ამონახსნი არ არის — ერთი აიღე.';

  @override
  String get g86NoAttack => 'არცერთი ლაზიერი არ ესხმის სხვას.';

  @override
  String g86UnderAttack(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ლაზიერი საფრთხეშია.',
      one: '$count ლაზიერი საფრთხეშია.',
    );
    return '$_temp0';
  }

  @override
  String g86LeftToPlace(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'დასადგმელია $count ლაზიერი.',
      one: 'დასადგმელია $count ლაზიერი.',
    );
    return '$_temp0';
  }

  @override
  String get g86HideAttacked => 'საფრთხის უჯრების დამალვა';

  @override
  String get g86ShowAttacked => 'საფრთხის უჯრების ჩვენება';

  @override
  String get g86Queens => 'ლაზ.';

  @override
  String get g86NewAnswer => 'ახალი ამონახსნი!';

  @override
  String g86AllFound(Object total, Object size) {
    return 'იპოვე $size×$size-ის ყველა ამონახსნი: $total.';
  }

  @override
  String g86FoundOf(Object found, Object total, Object size) {
    return '$size×$size: ნაპოვნია $total-დან $found.';
  }

  @override
  String get g86FindAnother => 'სხვის პოვნა';

  @override
  String get g86Clear => 'წაშლა';

  @override
  String get g86Queen => 'ლაზიერი';

  @override
  String get g86UnderAttackState => 'საფრთხეშია';

  @override
  String get g86Attacked => 'საფრთხე';

  @override
  String get g87Objective =>
      'ატარე მხედარი ისე, რომ დაფის ყოველ უჯრაზე ზუსტად ერთხელ მოხვდეს.';

  @override
  String get g87Rule1 =>
      'დასაწყებად შეეხე უჯრას მხედრის დასაყენებლად. 5×5-ზე მარშრუტი მხოლოდ მონიშნული უჯრებიდან იწყება.';

  @override
  String get g87Rule2 =>
      'შემდეგ შეეხე გამოყოფილ უჯრას: მხედარი ორი უჯრით ერთი მიმართულებით და ერთით განივად გადადის.';

  @override
  String get g87Rule3 =>
      'დაბრუნება სვლას აუქმებს. რიცხვი აჩვენებს, როდის მოინახულე უჯრა.';

  @override
  String get g87Tip1 =>
      'ჯერ ცოტა გამოსასვლელის მქონე უჯრები მოინახულე — კუთხეები და კიდეები.';

  @override
  String get g87Tip2 =>
      'ყოველთვის იმ უჯრაზე გადასვლა, საიდანაც ყველაზე ცოტა გაგრძელებაა, თითქმის ყოველთვის პოულობს მარშრუტს.';

  @override
  String get g87NoStart =>
      'იქიდან მარშრუტი ვერ დაიწყება — აირჩიე მონიშნული უჯრა.';

  @override
  String get g87BadMove =>
      'მხედარი ორი უჯრით ერთ მხარეს და ერთით განივად გადადის, ჯერ მოუნახულებელ უჯრაზე.';

  @override
  String get g87TapMarked => 'დასაწყებად შეეხე მონიშნულ უჯრას.';

  @override
  String get g87NoTourQuick =>
      'აქედან მარშრუტი სწრაფად ვერ მოიძებნა — სცადე დაბრუნება.';

  @override
  String get g87NoTourFinish =>
      'აქედან მარშრუტი ვერ დასრულდება — დააბრუნე რამდენიმე სვლა.';

  @override
  String get g87AllVisited => 'ყველა უჯრა მოინახულე!';

  @override
  String get g87TapPlace => 'შეეხე უჯრას მხედრის დასაყენებლად.';

  @override
  String g87StuckAfter(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count უჯრის შემდეგ სვლა აღარაა — დააბრუნე და სხვა გზა სცადე.',
      one: '$count უჯრის შემდეგ სვლა აღარაა — დააბრუნე და სხვა გზა სცადე.',
    );
    return '$_temp0';
  }

  @override
  String g87SquaresLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'დარჩა $count უჯრა.',
      one: 'დარჩა $count უჯრა.',
    );
    return '$_temp0';
  }

  @override
  String get g87Visited => 'მონახული';

  @override
  String get g87FullTour => 'სრული მარშრუტი!';

  @override
  String g87StuckBanner(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'გაიჭედე $count უჯრის შემდეგ',
      one: 'გაიჭედე $count უჯრის შემდეგ',
    );
    return '$_temp0';
  }

  @override
  String g87AllSquares(Object count) {
    return '$count-ვე უჯრა, თითო ერთხელ.';
  }

  @override
  String get g87UndoAnother => 'დააბრუნე და სხვა გზა მოძებნე.';

  @override
  String g87Knight(Object move) {
    return 'მხედარი, სვლა $move';
  }

  @override
  String g87VisitedOn(Object move) {
    return 'მონახულია სვლაზე $move';
  }

  @override
  String get g87NotVisited => 'მოუნახულებელი';

  @override
  String get g87CanJump => 'მხედარი აქ გადახტება';

  @override
  String get g87CanStart => 'მარშრუტი აქ დაიწყება';

  @override
  String get g88Objective =>
      'გააფერადე ყველა ქვეყანა ისე, რომ საერთო საზღვრის მქონე ორ ქვეყანას ერთნაირი ფერი არ ჰქონდეს.';

  @override
  String get g88Rule1 =>
      'აირჩიე ფერი ქვემოთ, შემდეგ შეეხე ქვეყანას შესავსებად. იმავე ფერით კიდევ შეეხე, ან საშლელი გამოიყენე წასაშლელად.';

  @override
  String get g88Rule2 =>
      'მხოლოდ კუთხით შეხებულ ქვეყნებს საერთო საზღვარი არ აქვთ.';

  @override
  String get g88Rule3 =>
      'წერტილიანი ქვეყნები უკვე გაფერადებულია და ვერ შეიცვლება. ისინი ზუსტად ერთ ამონახსნს უშვებს.';

  @override
  String get g88Rule4 => 'ერთფეროვანი ორი ქვეყნის საზღვარი წითლდება.';

  @override
  String get g88Tip1 =>
      'მოძებნე ქვეყანა, რომლის მეზობლებს უკვე სამი ფერი აქვს: მან მეოთხე უნდა მიიღოს.';

  @override
  String get g88Tip2 =>
      'ყოველ ფერს თავისი ნიშანი აქვს, ამიტომ მათი გარჩევა ფერის ხილვის გარეშეც შეიძლება.';

  @override
  String g88ColouredIn(Object time) {
    return 'გაფერადდა: $time';
  }

  @override
  String g88Countries(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ქვეყანა',
      one: '$count ქვეყანა',
    );
    return '$_temp0';
  }

  @override
  String get g88NewMap => 'ახალი რუკა';

  @override
  String get g88AllColoured => 'ყველა ქვეყანა გაფერადდა!';

  @override
  String g88Clashes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ქვეყანა მეზობელს ემთხვევა.',
      one: '$count ქვეყანა მეზობელს ემთხვევა.',
    );
    return '$_temp0';
  }

  @override
  String get g88PickColour => 'აირჩიე ფერი, შემდეგ შეეხე ქვეყანას.';

  @override
  String g88Paint(Object colour) {
    return 'შეღებვა: $colour';
  }

  @override
  String get g88Eraser => 'საშლელი';

  @override
  String g88Country(Object number) {
    return 'ქვეყანა $number';
  }

  @override
  String get g88Uncoloured => 'გაუფერადებელი';

  @override
  String g88Borders(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ესაზღვრება $count ქვეყანას',
      one: 'ესაზღვრება $count ქვეყანას',
    );
    return '$_temp0';
  }

  @override
  String get g88Clash => 'მეზობლის ფერისაა';

  @override
  String get g89Objective =>
      'გაავლე ყველა ხაზი ზუსტად ერთხელ, კალმის აუღებლად.';

  @override
  String get g89Rule1 =>
      'შეეხე წერტილს კალმის დასადებად და გადაატარე ხაზებზე — ან მიყოლებით შეეხე შემოხაზულ წერტილებს.';

  @override
  String get g89Rule2 =>
      'ხაზი მხოლოდ ერთხელ გაივლება. დაბრუნება ბოლო ხაზს აუქმებს.';

  @override
  String get g89Rule3 => 'თუ დარჩენილი ხაზები ვეღარ გაივლება, მაშინვე გაიგებ.';

  @override
  String get g89Tip1 =>
      'დაითვალე ხაზები ყოველ წერტილთან. თუ ორ წერტილს კენტი რაოდენობა აქვს, ერთ-ერთიდან დაიწყე — ნახატი მეორეში დასრულდება.';

  @override
  String get g89Tip2 =>
      'ნუ გადაკვეთ ხაზს, რომელიც ჯერ გაუვლებელ ხაზებთან დაბრუნების ერთადერთი გზაა.';

  @override
  String get g89AllDrawn => 'ყველა ხაზი გაივლო!';

  @override
  String get g89TouchDot => 'შეეხე წერტილს კალმის დასადებად.';

  @override
  String get g89Stuck => 'ამ წერტილიდან ხაზი აღარაა — დააბრუნე.';

  @override
  String get g89CannotFinish => 'დარჩენილი ხაზები ვეღარ გაივლება — დააბრუნე.';

  @override
  String g89LinesLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'დარჩა $count ხაზი.',
      one: 'დარჩა $count ხაზი.',
    );
    return '$_temp0';
  }

  @override
  String get g89RestartDrawing => 'ნახატის თავიდან დაწყება';

  @override
  String get g89Lines => 'ხაზი';

  @override
  String g89DrawnIn(Object time) {
    return 'დაიხატა: $time';
  }

  @override
  String get g89NewDrawing => 'ახალი ნახატი';

  @override
  String g89LinesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ხაზი',
      one: '$count ხაზი',
    );
    return '$_temp0';
  }

  @override
  String commonDot(Object number) {
    return 'წერტილი $number';
  }

  @override
  String g89LinesLeftOf(num total, Object left) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'დარჩა $total-დან $left ხაზი',
      one: 'დარჩა $total-დან $left ხაზი',
    );
    return '$_temp0';
  }

  @override
  String get g89PenHere => 'კალამი აქაა';

  @override
  String get g89CanDraw => 'აქ გაივლება';

  @override
  String get g90Objective =>
      'იპოვე სამეულები, სანამ დასტა ამოიწურება, რაც შეიძლება სწრაფად.';

  @override
  String get g90Rule1 =>
      'ყოველ კარტს ოთხი ნიშანი აქვს: ფიგურების რაოდენობა, ფერი, ფორმა და შევსება.';

  @override
  String get g90Rule2 =>
      'სამი კარტი სამეულია, როცა თითოეული ნიშანი სამივეზე ერთნაირია, ან სამივეზე სხვადასხვა.';

  @override
  String get g90Rule3 =>
      'შეეხე სამ კარტს. სამეული იშლება და ახლით იცვლება; თუ არა, გაიგებ, რომელი ნიშანი არღვევს.';

  @override
  String get g90Rule4 =>
      'როცა მაგიდაზე სამეული არ არის, კიდევ სამი კარტი რიგდება.';

  @override
  String get g90Tip1 =>
      'ნებისმიერ ორ კარტს ზუსტად ერთი კარტი ასრულებს. აირჩიე ორი, გამოთვალე მესამე და მოძებნე.';

  @override
  String get g90Tip2 =>
      'მინიშნება სამეულის ორ კარტს ირჩევს, მაგრამ მაშინ დრო აღარ ჩაიწერება.';

  @override
  String g90Circles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count წრე',
      one: '$count წრე',
    );
    return '$_temp0';
  }

  @override
  String g90Triangles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count სამკუთხედი',
      one: '$count სამკუთხედი',
    );
    return '$_temp0';
  }

  @override
  String g90Squares(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count კვადრატი',
      one: '$count კვადრატი',
    );
    return '$_temp0';
  }

  @override
  String get g90Blue => 'ლურჯი';

  @override
  String get g90Amber => 'ქარვისფერი';

  @override
  String get g90Pink => 'ვარდისფერი';

  @override
  String get g90Solid => 'სავსე';

  @override
  String get g90Striped => 'ზოლიანი';

  @override
  String get g90Outlined => 'კონტურული';

  @override
  String get g90FeatCount => 'რაოდენობა';

  @override
  String get g90FeatColour => 'ფერი';

  @override
  String get g90FeatShape => 'ფორმა';

  @override
  String get g90FeatFill => 'შევსება';

  @override
  String g90NotTriple(Object features) {
    return 'სამეული არაა — ნიშანი არც ყველა ერთნაირია, არც სხვადასხვა: $features.';
  }

  @override
  String get g90Triple => 'სამეული!';

  @override
  String get g90CardsAdded => 'მაგიდაზე სამეული არაა — დაემატა 3 კარტი.';

  @override
  String get g90HintPicked => 'სამეულის ორი კარტი არჩეულია — იპოვე მესამე.';

  @override
  String g90DeckCleared(Object time) {
    return 'დასტა ამოიწურა: $time';
  }

  @override
  String g90TriplesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count სამეული',
      one: '$count სამეული',
    );
    return '$_temp0';
  }

  @override
  String g90MissesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count აცდენა',
      one: '$count აცდენა',
    );
    return '$_temp0';
  }

  @override
  String g90DeckLine(Object deck, Object misses) {
    return 'დასტა: $deck  ·  აცდენები: $misses';
  }

  @override
  String get g90TapThree => 'შეეხე სამ კარტს, რომლებიც სამეულს ქმნის.';

  @override
  String g90Card(Object number) {
    return 'კარტი $number';
  }

  @override
  String get commonPicked => 'არჩეული';

  @override
  String get g93Objective => 'გაარკვიე ხუთი რიცხვის წესი და დაასახელე მეექვსე.';

  @override
  String get g93Rule1 =>
      'აკრიფე პასუხი კლავიატურაზე და დააჭირე შემოწმებას. ორი ცდა გაქვს.';

  @override
  String get g93Rule2 =>
      'თამაშის მიერ ცნობილ 50 სახის მიმდევრობაში ყოველ კითხვას ზუსტად ერთი პასუხი აქვს; წესი შემდეგ გაჩვენება.';

  @override
  String get g93Rule3 =>
      'ზედიზედ სწორი პასუხები სერიას ქმნის. არასწორი პასუხი, დანებება ან გამოტოვება წყვეტს; მინიშნების შემდეგ სწორი პასუხი სერიას ინარჩუნებს, მაგრამ არ უმატებს.';

  @override
  String get g93Tip1 =>
      'შეხედე რიცხვებს შორის სხვაობებს. თუ სხვაობები იცვლება, შეხედე სხვაობების სხვაობებს.';

  @override
  String get g93Tip2 =>
      'თუ რიცხვები ძალიან სწრაფად იზრდება, სცადე თითოეულის წინაზე გაყოფა.';

  @override
  String get g93Tip3 => 'მინიშნება სხვაობებს გაჩვენებს.';

  @override
  String g93NotValue(Object value) {
    return 'არა $value — კიდევ ერთი ცდა.';
  }

  @override
  String get g93Tries => 'ცდები';

  @override
  String g93SeqLabel(Object terms) {
    return 'მიმდევრობა $terms, შემდეგ რა?';
  }

  @override
  String g93YourAnswer(Object answer) {
    return 'შენი პასუხი $answer';
  }

  @override
  String g93Gaps(Object gaps) {
    return 'სხვაობები: $gaps';
  }

  @override
  String get g93NextSequence => 'შემდეგი მიმდევრობა';

  @override
  String get g93GiveUp => 'დანებება';

  @override
  String get g93RightHint => 'სწორია — მინიშნებით.';

  @override
  String g93AnswerIs(Object answer) {
    return 'პასუხია $answer.';
  }

  @override
  String g93SeqAdd(Object a) {
    return 'ყოველ ჯერზე დაუმატე $a.';
  }

  @override
  String g93SeqTakeAway(Object a) {
    return 'ყოველ ჯერზე გამოაკელი $a.';
  }

  @override
  String get g93SeqDoubleEach => 'ყოველ ჯერზე გააორმაგე.';

  @override
  String get g93SeqTriple => 'ყოველ ჯერზე გაამრავლე 3-ზე.';

  @override
  String get g93SeqTimesTen => 'ყოველ ჯერზე გაამრავლე 10-ზე.';

  @override
  String get g93SeqHalve => 'ყოველ ჯერზე გაყავი შუაზე.';

  @override
  String get g93SeqSquares => 'კვადრატები: n × n.';

  @override
  String g93SeqTwoSteps(Object a, Object b) {
    return 'მონაცვლეობით დაუმატე $a, შემდეგ $b.';
  }

  @override
  String get g93SeqEachTwice => 'ყოველი რიცხვი ორჯერ, ზრდადობით.';

  @override
  String get g93SeqTriangles =>
      'სამკუთხა რიცხვები: ყოველ ჯერზე ერთით მეტს უმატებ.';

  @override
  String get g93SeqCubes => 'კუბები: n × n × n.';

  @override
  String get g93SeqAddTwoBefore => 'შეკრიბე წინა ორი რიცხვი.';

  @override
  String get g93SeqTimesFour => 'ყოველ ჯერზე გაამრავლე 4-ზე.';

  @override
  String get g93SeqTimesFive => 'ყოველ ჯერზე გაამრავლე 5-ზე.';

  @override
  String g93SeqStepGrowsOne(Object a, Object b, Object c) {
    return 'დაუმატე $a, შემდეგ $b, შემდეგ $c: ნაბიჯი 1-ით იზრდება.';
  }

  @override
  String g93SeqStepGrowsMore(Object a, Object b, Object c, Object k) {
    return 'დაუმატე $a, შემდეგ $b, შემდეგ $c: ნაბიჯი $k-ით იზრდება.';
  }

  @override
  String g93SeqSquaresPlus(Object a) {
    return 'კვადრატები პლუს $a.';
  }

  @override
  String get g93SeqSquaresMinusOne => 'კვადრატები მინუს 1.';

  @override
  String g93SeqDoubleAdd(Object a) {
    return 'გააორმაგე, შემდეგ დაუმატე $a.';
  }

  @override
  String g93SeqDoubleTakeAway(Object a) {
    return 'გააორმაგე, შემდეგ გამოაკელი $a.';
  }

  @override
  String g93SeqTripleTakeAway(Object a) {
    return 'გაამრავლე 3-ზე, შემდეგ გამოაკელი $a.';
  }

  @override
  String get g93SeqPrimes => 'მარტივი რიცხვები.';

  @override
  String get g93SeqOblong => 'n × (n + 1): 1 × 2, 2 × 3, 3 × 4 და ასე შემდეგ.';

  @override
  String g93SeqStepDoubles(Object a, Object b, Object c) {
    return 'დაუმატე $a, შემდეგ $b, შემდეგ $c: ნაბიჯი ორმაგდება.';
  }

  @override
  String get g93SeqOddSquares => 'კენტი რიცხვების კვადრატები.';

  @override
  String get g93SeqSquaresDown => 'კვადრატები კლებადობით.';

  @override
  String g93SeqUpDown(Object a, Object b) {
    return 'მონაცვლეობით დაუმატე $a, შემდეგ გამოაკელი $b.';
  }

  @override
  String g93SeqTwoSequences(Object a, Object b) {
    return 'ორი მიმდევრობა მონაცვლეობს: ერთი $a-ს უმატებს, მეორე $b-ს.';
  }

  @override
  String get g93SeqPowersMinusOne =>
      '2, 4, 8, 16 და ასე შემდეგ — თითოზე ერთით ნაკლები.';

  @override
  String g93SeqDoubleAddTurn(Object a) {
    return 'მონაცვლეობით გააორმაგე, შემდეგ დაუმატე $a.';
  }

  @override
  String get g93SeqTimesOneMore =>
      'გაამრავლე 2-ზე, შემდეგ 3-ზე, 4-ზე და ასე შემდეგ.';

  @override
  String get g93SeqAddThreeBefore => 'შეკრიბე წინა სამი რიცხვი.';

  @override
  String get g93SeqDoubleAddBefore =>
      'ბოლო რიცხვი გააორმაგე და მის წინა დაუმატე.';

  @override
  String get g93SeqStepsSquares => 'დაუმატე 1, შემდეგ 4, 9, 16: კვადრატები.';

  @override
  String get g93SeqStepsPrimes =>
      'დაუმატე 2, შემდეგ 3, 5, 7: მარტივი რიცხვები.';

  @override
  String get g93SeqTetrahedral =>
      'რიგრიგობით დაუმატე სამკუთხა რიცხვები 1, 3, 6, 10 …';

  @override
  String get g93SeqCubesPlusOne => 'კუბები პლუს 1.';

  @override
  String get g93SeqCentredSquares =>
      'დაუმატე 4, შემდეგ 8, 12: ნაბიჯი 4-ით იზრდება.';

  @override
  String get g93SeqPowersPlusN => '2ⁿ + n: ორის ხარისხს პლუს მისი ნომერი.';

  @override
  String get g93SeqCollatz =>
      'ლუწი გაყავი შუაზე; კენტი გაამრავლე 3-ზე და დაუმატე 1.';

  @override
  String get g93SeqAddDigits => 'რიცხვს დაუმატე მისივე ციფრების ჯამი.';

  @override
  String g93SeqOneMoreDigit(Object a) {
    return 'ბოლოში კიდევ ერთი $a მიაწერე.';
  }

  @override
  String get g93SeqNextDigit => 'ბოლოში შემდეგი ციფრი მიაწერე.';

  @override
  String get g93SeqTimesMinusTwo => 'ყოველ ჯერზე გაამრავლე −2-ზე.';

  @override
  String g93SeqTakeAwayMore(Object a, Object b, Object c) {
    return 'გამოაკელი $a, შემდეგ $b, $c: ყოველ ჯერზე ერთით მეტი.';
  }

  @override
  String get g93SeqDivideThree => 'ყოველ ჯერზე გაყავი 3-ზე.';

  @override
  String get g93SeqTimesTwoThree => 'მონაცვლეობით გაამრავლე 2-ზე, შემდეგ 3-ზე.';

  @override
  String get g93SeqPrimeSquares => 'მარტივი რიცხვების კვადრატები.';

  @override
  String get g93SeqSumBefore => 'ყოველი რიცხვი ყველა წინა რიცხვის ჯამია.';

  @override
  String g93SeqAddDouble(Object a) {
    return 'მონაცვლეობით დაუმატე $a, შემდეგ გააორმაგე.';
  }

  @override
  String get commonOpAdd => 'მიმატება';

  @override
  String get commonOpSubtract => 'გამოკლება';

  @override
  String get commonOpMultiply => 'გამრავლება';

  @override
  String get commonOpDivide => 'გაყოფა';

  @override
  String commonPlace(Object number) {
    return 'ჩასვი $number';
  }

  @override
  String get commonUsed => 'გამოყენებული';

  @override
  String commonMadeFrom(Object expression) {
    return 'მიღებულია: $expression';
  }

  @override
  String get commonRound => 'რაუნდი';

  @override
  String commonPoints(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ქულა',
      one: '$count ქულა',
    );
    return '$_temp0';
  }

  @override
  String get commonNextRound => 'შემდეგი რაუნდი';

  @override
  String get commonRight => 'სწორია!';

  @override
  String get commonMinus => 'მინუსი';

  @override
  String get commonLives => 'სიცო.';

  @override
  String get commonOutOfLives => 'სიცოცხლე აღარაა';

  @override
  String commonRightCount(Object count) {
    return 'სწორი: $count';
  }

  @override
  String get commonNewRun => 'ახალი ცდა';

  @override
  String get commonYourPick => 'შენი არჩევანი';

  @override
  String commonSecondsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count წამი',
      one: '$count წამი',
    );
    return '$_temp0';
  }

  @override
  String get g91Objective =>
      'გამოიყენე ოთხივე რიცხვი, თითო ერთხელ, + − × ÷ ნიშნებით და მიიღე 24.';

  @override
  String get g91Rule1 =>
      'შეეხე რიცხვს, მოქმედებას, შემდეგ სხვა რიცხვს: ორივე მათი შედეგით იცვლება, მეორე რიცხვის ადგილას.';

  @override
  String get g91Rule2 =>
      'განაგრძე, სანამ ერთი რიცხვი დარჩება. თუ ის 24-ია, მოიგე.';

  @override
  String get g91Rule3 => 'გაყოფა ზუსტია — წილადები, მაგალითად 8/3, ინახება.';

  @override
  String get g91Rule4 =>
      'დაბრუნება ნაბიჯს აუქმებს. ყოველი დარიგება შესაძლებელია.';

  @override
  String get g91Rule5 =>
      'ზედიზედ ამოხსნა სერიას ქმნის. მინიშნება, პასუხი ან გამოტოვება სერიას წყვეტს.';

  @override
  String get g91Tip1 =>
      'მოძებნე ორი რიცხვი, რომელიც ერთად 24-ს ქმნის — 3 და 8, 4 და 6, 2 და 12 — და ეცადე დანარჩენისგან ერთი ააწყო.';

  @override
  String get g91Tip2 =>
      'რთულ დარიგებას გზაში წილადი სჭირდება ან ძალიან ცოტა პასუხი აქვს.';

  @override
  String get g91DivZero => 'ნულზე გაყოფა არ შეიძლება.';

  @override
  String g91NotTwentyFour(Object value) {
    return 'გამოდის $value და არა 24 — დააბრუნე და სცადე ხელახლა.';
  }

  @override
  String get g91NoLonger => 'ამათგან 24 ვეღარ მიიღება — დააბრუნე.';

  @override
  String g91NextStep(Object step) {
    return 'შემდეგი ნაბიჯი: $step';
  }

  @override
  String g91WithHelp(Object expression) {
    return '$expression — დახმარებით';
  }

  @override
  String get g91NextDeal => 'შემდეგი ამოცანა';

  @override
  String get g91OneAnswer => 'ერთი პასუხი';

  @override
  String get g91TapNumber => 'შეეხე რიცხვს.';

  @override
  String get g91NowOperation => 'ახლა მოქმედება — ან სხვა რიცხვი.';

  @override
  String get g91NowSecond => 'ახლა მეორე რიცხვი.';

  @override
  String get g91Answer => 'პასუხი';

  @override
  String get g92Objective =>
      'ექვსი რიცხვი + − × ÷ ნიშნებით ისე დააკავშირე, რომ მიზანს მაქსიმალურად მიუახლოვდე.';

  @override
  String get g92Rule2 =>
      'ყოველი ნაბიჯი ნულზე მეტ მთელ რიცხვს უნდა იძლეოდეს. ყველა რიცხვის გამოყენება სავალდებულო არ არის.';

  @override
  String get g92Rule3 =>
      'მიზანს მიაღწევ — რაუნდი მთავრდება. სხვა შემთხვევაში დააჭირე „მზადაა“: ითვლება უახლოესი რიცხვი.';

  @override
  String get g92Rule4 =>
      'ზუსტი პასუხი 10 ქულაა, 5-ის ფარგლებში 7, 10-ის ფარგლებში 5. თამაში ხუთი რაუნდია; ყოველი მიზანი ზუსტად მიიღწევა.';

  @override
  String get g92Tip1 =>
      'ჯერ დიდი რიცხვებით მიუახლოვდი მიზანს, შემდეგ სხვაობა პატარებით გაასწორე.';

  @override
  String get g92Tip2 =>
      'ჩვეულებრივ გზაა პატარა რიცხვზე გამრავლება და მეორის მიმატება ან გამოკლება.';

  @override
  String get g92SubOrder =>
      'დიდს გამოაკელი პატარა — შედეგი ნულზე მეტი უნდა იყოს.';

  @override
  String get g92NotExact => 'ეს უნაშთოდ არ იყოფა.';

  @override
  String g92Exact(Object expression, Object target) {
    return 'ზუსტია! $expression = $target. +10';
  }

  @override
  String g92ClosestPts(Object value, Object off, Object points) {
    return 'უახლოესი: $value, სხვაობა $off. +$points';
  }

  @override
  String g92OneWay(Object answer, Object target) {
    return 'ერთი გზა: $answer = $target';
  }

  @override
  String g92RoundsDetail(Object scores, Object max) {
    return 'რაუნდები: $scores ($max-დან)';
  }

  @override
  String get g92Dealing => 'რიგდება…';

  @override
  String g92TargetLabel(Object target) {
    return 'მიზანი $target';
  }

  @override
  String g92ClosestSoFar(Object value, Object off) {
    return 'ჯერ უახლოესი: $value (სხვაობა $off).';
  }

  @override
  String g92DonePoints(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'მზადაა — $count ქულა',
      one: 'მზადაა — $count ქულა',
    );
    return '$_temp0';
  }

  @override
  String get g94Objective => 'იპოვე ხუთიდან ერთი ზედმეტი საგანი.';

  @override
  String get g94Rule1 =>
      'ოთხს რაღაც საერთო აქვს — ფორმა, ფერი, რიცხვის სახე ან სიტყვების ჯგუფი. შეეხე მეხუთეს.';

  @override
  String get g94Rule2 =>
      'ყოველ რაუნდს ზუსტად ერთი პასუხი აქვს; მიზეზი არჩევის შემდეგ გამოჩნდება.';

  @override
  String get g94Rule3 =>
      'ცდა 100 რაუნდია 3 სიცოცხლით. არასწორი არჩევანი ერთ სიცოცხლეს გართმევს.';

  @override
  String get g94Rule4 =>
      'რაუნდები რთულდება: ფორმები მეტი ნიშნით განსხვავდება, რიცხვების წესი უფრო ფარულია, სიტყვები კი ახლო ჯგუფებიდანაა.';

  @override
  String get g94Tip1 =>
      'შეამოწმე თითო ნიშანი: ფიგურებისთვის ფორმა, ფერი, შევსება და ზომა.';

  @override
  String get g94Tip2 =>
      'რიცხვებისთვის სცადე ლუწი და კენტი, ჯერადები, კვადრატები და მარტივი რიცხვები.';

  @override
  String g94AllRounds(Object count) {
    return 'ყველა $count რაუნდი!';
  }

  @override
  String g94OutOfLivesAt(Object round) {
    return 'სიცოცხლე გათავდა რაუნდზე $round';
  }

  @override
  String g94RoundOf(Object round, Object total) {
    return 'რაუნდი $round, სულ $total: რომელი არ ეკუთვნის?';
  }

  @override
  String get g94TapOdd => 'შეეხე ზედმეტს.';

  @override
  String g94RightReason(Object reason) {
    return 'სწორია! $reason';
  }

  @override
  String g94WrongReason(Object reason) {
    return 'ეს არა. $reason';
  }

  @override
  String g94Item(Object number) {
    return 'საგანი $number';
  }

  @override
  String get g94TheOdd => 'ზედმეტი საგანი';

  @override
  String get g95Objective =>
      'უყურე წერტილებზე დახატულ ნახატს და ხელახლა დახატე.';

  @override
  String get g95Rule1 => 'ნახატი ხაზ-ხაზ იხატება, შემდეგ იმალება.';

  @override
  String get g95Rule2 =>
      'დახატე ერთი გადატარებით — ან შეეხე წერტილებს რიგრიგობით. ხაზი, რომელიც გამოუყენებელ წერტილზე გადის, მას ერთვის, როგორც ტელეფონის საკეტში.';

  @override
  String get g95Rule3 =>
      'აწიე თითი შესამოწმებლად. ნიმუში იწყება 4 წერტილით და ყოველ ორ სწორ პასუხზე ერთით იზრდება, 9-მდე.';

  @override
  String get g95Rule4 =>
      '3 სიცოცხლე გაქვს. არასწორი ნახატი ერთს წაგართმევს და სწორს გაჩვენებს.';

  @override
  String get g95Tip1 =>
      'ფორმა თავისთვის თქვი: „ქვემოთ, გვერდით, დიაგონალზე ზემოთ“.';

  @override
  String get g95Tip2 => 'აკვირდი, საიდან იწყება — პირველი წერტილი შემოხაზულია.';

  @override
  String get g95Watch => 'უყურე…';

  @override
  String g95DrawNow(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ახლა დახატე — $count წერტილი.',
      one: 'ახლა დახატე — $count წერტილი.',
    );
    return '$_temp0';
  }

  @override
  String g95DotsOf(Object drawn, Object total) {
    return '$total წერტილიდან $drawn.';
  }

  @override
  String get g95NotQuite => 'არც ისე — სწორი ნახატი მწვანითაა.';

  @override
  String get g95ClearDrawing => 'ჩემი ნახატის წაშლა';

  @override
  String g95PatternsRight(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ნახატი სწორია',
      one: '$count ნახატი სწორია',
    );
    return '$_temp0';
  }

  @override
  String g95DotPattern(Object count) {
    return 'ნახატი $count წერტილით';
  }

  @override
  String get g95NextPattern => 'შემდეგი ნახატი';

  @override
  String g95Drawn(Object order) {
    return 'დახატულია $order';
  }

  @override
  String g95PatternOrder(Object order) {
    return 'ნახატი $order';
  }

  @override
  String get g96Objective =>
      'იპოვე ვარიანტი, სადაც ფიგურა მობრუნებულია — და არა გადაბრუნებული.';

  @override
  String get g96Rule1 =>
      'ერთი ვარიანტი ფიგურაა მეოთხედით, ნახევრად ან სამი მეოთხედით მობრუნებული. დანარჩენი მისი სარკისებური ასლია ან ერთი უჯრით შეცვლილი ფიგურა.';

  @override
  String g96Rule2(Object seconds) {
    return 'ყოველ რაუნდს $seconds წამი აქვს. სწორი არჩევანი 10 ქულაა, პლუს თითო ქულა ყოველ დარჩენილ წამზე.';
  }

  @override
  String g96Rule3(Object rounds) {
    return 'ცდა $rounds რაუნდია; ფიგურები თანდათან იზრდება.';
  }

  @override
  String get g96Tip1 => 'აირჩიე ფიგურის ერთი ბოლო და მას გაჰყევი.';

  @override
  String get g96Tip2 =>
      'სარკისებური ასლი მობრუნებით ვერასდროს დაემთხვევა — ნახე, რომელ მხარესაა ამობურცულობა.';

  @override
  String get g96QuarterCw => 'მეოთხედი ბრუნი საათის ისრით';

  @override
  String get g96HalfTurn => 'ნახევარი ბრუნი';

  @override
  String get g96QuarterCcw => 'მეოთხედი ბრუნი საათის საწინააღმდეგოდ';

  @override
  String g96TimeUp(Object option, Object turn) {
    return 'დრო ამოიწურა! ვარიანტი $option იყო: $turn.';
  }

  @override
  String g96RightTurn(Object turn, Object points) {
    return 'სწორია — $turn. +$points';
  }

  @override
  String g96NotThat(Object option, Object turn) {
    return 'ეს არა. ვარიანტი $option იყო: $turn.';
  }

  @override
  String g96RightOf(Object right, Object total) {
    return 'სწორია $total-დან $right';
  }

  @override
  String g96Shape(Object shape) {
    return 'ფიგურა: $shape';
  }

  @override
  String get g96Which => 'რომელია მობრუნებული და არა გადაბრუნებული?';

  @override
  String g96TimeLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'დარჩა $count წამი',
      one: 'დარჩა $count წამი',
    );
    return '$_temp0';
  }

  @override
  String g96Option(Object number) {
    return 'ვარიანტი $number';
  }

  @override
  String get g96TheTurned => 'მობრუნებული ფიგურა';

  @override
  String get g97Objective =>
      'შეეხე იმ ფერის სახელს, რომლითაც სიტყვაა დაწერილი — და არა თავად სიტყვას.';

  @override
  String get g97Rule1 => '„ლურჯი“ წითელი მელნით წერია: შეეხე „წითელს“.';

  @override
  String get g97Rule2 =>
      'ზოგჯერ სიტყვა თავის ფერს ემთხვევა, ამიტომ მისი უბრალოდ გამორიცხვა არ გამოდგება.';

  @override
  String g97Rule3(Object seconds, Object penalty) {
    return 'გაქვს $seconds წამი. ყოველი არასწორი პასუხი $penalty წამს გართმევს და სერიას წყვეტს.';
  }

  @override
  String get g97Rule4 =>
      'ბოლოს ნახავ საკუთარ სტრუპის ეფექტს: რამდენით მეტი დრო დაგჭირდა, როცა სიტყვა და ფერი არ ემთხვეოდა.';

  @override
  String get g97Tip1 => 'უყურე ფერს და არა ასოებს — ოდნავ გაბუნდოვანე მზერა.';

  @override
  String get g97Tip2 =>
      'სიზუსტე მნიშვნელოვანია: შეცდომა ფრთხილ პასუხზე მეტ დროს გიჯდება.';

  @override
  String g97Summary(num mistakes, Object streak) {
    String _temp0 = intl.Intl.pluralLogic(
      mistakes,
      locale: localeName,
      other: '$mistakes შეცდომა, საუკეთესო სერია $streak.',
      one: '$mistakes შეცდომა, საუკეთესო სერია $streak.',
    );
    return '$_temp0';
  }

  @override
  String g97Slowed(Object ms) {
    return 'შეუსაბამო სიტყვებმა $ms მწმ-ით შეგანელა';
  }

  @override
  String g97Faster(Object ms) {
    return 'შეუსაბამო სიტყვებზე $ms მწმ-ით სწრაფი იყავი';
  }

  @override
  String g97Effect(Object effect, Object summary) {
    return '$effect. $summary';
  }

  @override
  String g97SecondsShort(Object count) {
    return '$countწმ';
  }

  @override
  String get g97NameInk => 'თქვი მელნის ფერი,\nარა სიტყვა.';

  @override
  String g97WordInInk(Object word, Object ink) {
    return 'სიტყვა $word, მელნის ფერი: $ink';
  }

  @override
  String g97RightStreak(Object streak) {
    return 'სწორია — სერია $streak';
  }

  @override
  String g97WrongPenalty(Object penalty) {
    return 'არასწორია — −$penaltyწმ';
  }

  @override
  String get g98Objective => 'შეეხე, როგორც კი პანელი გამწვანდება.';

  @override
  String get g98Rule1 =>
      'დასაწყებად შეეხე პანელს. დაელოდე, სანამ ბნელია — ლოდინი შემთხვევითია.';

  @override
  String get g98Rule2 => 'როცა გამწვანდება, შეეხე რაც შეიძლება სწრაფად.';

  @override
  String g98Rule3(Object ms) {
    return 'გამწვანებამდე ან მისგან $ms მწმ-ში შეხება (ადამიანის რეაქციაზე სწრაფი, ანუ გამოცნობა) ფალსტარტია: რაუნდი თავიდან გაიმართება.';
  }

  @override
  String get g98Rule4 => 'ათი რაუნდია; შენი ქულა საშუალოა.';

  @override
  String get g98Tip1 => 'თითი პანელის ოდნავ ზემოთ გეჭიროს.';

  @override
  String get g98Tip2 => 'უყურე პანელს და არა თითს.';

  @override
  String get g98TapToStart => 'შეეხე დასაწყებად';

  @override
  String g98RoundsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count რაუნდი',
      one: '$count რაუნდი',
    );
    return '$_temp0';
  }

  @override
  String get g98Tap => 'შეეხე!';

  @override
  String get g98WaitGreen => 'ელოდე მწვანეს…';

  @override
  String g98RoundOf(Object round, Object total) {
    return 'რაუნდი $round / $total';
  }

  @override
  String get g98TooSoon => 'ძალიან ადრე!';

  @override
  String g98TryAgain(Object round) {
    return 'შეეხე $round რაუნდის ხელახლა საცდელად';
  }

  @override
  String g98Ms(Object ms) {
    return '$ms მწმ';
  }

  @override
  String g98TapForRound(Object round) {
    return 'შეეხე, რაუნდი $round';
  }

  @override
  String g98AverageOf(Object count) {
    return '$count რაუნდის საშუალო';
  }

  @override
  String get g98AvgMs => 'საშ. მწმ';

  @override
  String get g98BestMs => 'საუკ. მწმ';

  @override
  String g98AverageMs(Object ms) {
    return 'საშუალო $ms მწმ';
  }

  @override
  String g98FastSlow(Object fastest, Object slowest) {
    return 'უსწრაფესი $fastest მწმ, უნელესი $slowest მწმ';
  }

  @override
  String g98FalseStarts(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ფალსტარტი',
      one: '$count ფალსტარტი',
    );
    return '$_temp0';
  }

  @override
  String get g100Objective =>
      'მიიყვანე ბურთი მიზანთან ისე, რომ ორმოში არ ჩავარდეს.';

  @override
  String get g100Rule1 =>
      'გადაუსვი, გამოიყენე ისრები ან ისრის ღილაკები დაფის დასახრელად. ბურთი გორავს, სანამ კედელი არ გააჩერებს.';

  @override
  String get g100Rule2 =>
      'თუ ბურთი მიზანზე გადაივლის, ჩავარდება: დონე გავლილია.';

  @override
  String get g100Rule3 =>
      'თუ ორმოზე გადაივლის, იქაც ჩავარდება — და დასაწყისში ბრუნდება.';

  @override
  String g100Rule4(Object levels) {
    return 'ყოველ დონეს თავისი ნორმა აქვს — სვლების მინიმუმი. გაიარე დონე, რომ შემდეგი გაიხსნას; სულ $levels.';
  }

  @override
  String get g100Tip1 =>
      'იფიქრე უკუღმა: რომელ კედლებს შეუძლია ბურთი მიზნის გასწვრივ გააჩეროს?';

  @override
  String get g100Tip2 =>
      'მინიშნება აჩვენებს უმოკლესი გზის პირველ სვლას ბურთის მიმდინარე ადგილიდან.';

  @override
  String get g100IntoHole => 'ორმოში ჩავარდა — დასაწყისში.';

  @override
  String g100LevelIn(num moves, Object level) {
    String _temp0 = intl.Intl.pluralLogic(
      moves,
      locale: localeName,
      other: 'დონე $level: $moves სვლა',
      one: 'დონე $level: $moves სვლა',
    );
    return '$_temp0';
  }

  @override
  String get g100ThatIsPar => 'ეს ნორმაა!';

  @override
  String g100LevelInfo(Object level, Object total, Object size) {
    return 'დონე $level/$total · $size×$size';
  }

  @override
  String g100Holes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ორმო',
      one: '$count ორმო',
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
    return 'ბურთი: რიგი $ballRow, სვეტი $ballCol; მიზანი: რიგი $goalRow, სვეტი $goalCol';
  }

  @override
  String g100Try(Object direction) {
    return 'სცადე: $direction.';
  }

  @override
  String get g100Swipe => 'გადაუსვი დაფის დასახრელად.';

  @override
  String g100Tilt(Object direction) {
    return 'დახარე: $direction';
  }

  @override
  String get g94OthersCircles => 'სხვები წრეებია.';

  @override
  String get g94OthersTriangles => 'სხვები სამკუთხედებია.';

  @override
  String get g94OthersSquares => 'სხვები კვადრატებია.';

  @override
  String get g94OthersPentagons => 'სხვები ხუთკუთხედებია.';

  @override
  String get g94OthersStars => 'სხვები ვარსკვლავებია.';

  @override
  String get g94OthersBlue => 'სხვები ლურჯია.';

  @override
  String get g94OthersAmber => 'სხვები ქარვისფერია.';

  @override
  String get g94OthersGreen => 'სხვები მწვანეა.';

  @override
  String get g94OthersRed => 'სხვები წითელია.';

  @override
  String get g94OthersSolid => 'სხვები სავსეა.';

  @override
  String get g94OthersOutlined => 'სხვები კონტურულია.';

  @override
  String get g94OthersLarge => 'სხვები დიდია.';

  @override
  String get g94OthersSmall => 'სხვები პატარაა.';

  @override
  String get g94OthersEven => 'სხვები ლუწია.';

  @override
  String get g94OthersOdd => 'სხვები კენტია.';

  @override
  String g94OthersMultiple(Object n) {
    return 'სხვები $n-ის ჯერადია.';
  }

  @override
  String get g94OthersTwoDigit => 'სხვები ორნიშნა რიცხვებია.';

  @override
  String get g94OthersSquareNumbers => 'სხვები კვადრატებია.';

  @override
  String get g94OthersPrime => 'სხვები მარტივი რიცხვებია.';

  @override
  String g94OthersDigitSum(Object n) {
    return 'სხვების ციფრების ჯამია $n.';
  }

  @override
  String g94WordsFruits(Object word) {
    return 'დანარჩენი ხილია — $word კი არა.';
  }

  @override
  String g94WordsVegetables(Object word) {
    return 'დანარჩენი ბოსტნეულია — $word კი არა.';
  }

  @override
  String g94WordsColours(Object word) {
    return 'დანარჩენი ფერებია — $word კი არა.';
  }

  @override
  String g94WordsMammals(Object word) {
    return 'დანარჩენი ძუძუმწოვრებია — $word კი არა.';
  }

  @override
  String g94WordsBirds(Object word) {
    return 'დანარჩენი ფრინველებია — $word კი არა.';
  }

  @override
  String g94WordsFish(Object word) {
    return 'დანარჩენი თევზებია — $word კი არა.';
  }

  @override
  String g94WordsPlanets(Object word) {
    return 'დანარჩენი პლანეტებია — $word კი არა.';
  }

  @override
  String g94WordsMetals(Object word) {
    return 'დანარჩენი ლითონებია — $word კი არა.';
  }

  @override
  String g94WordsInstruments(Object word) {
    return 'დანარჩენი საკრავებია — $word კი არა.';
  }

  @override
  String g94WordsDays(Object word) {
    return 'დანარჩენი კვირის დღეებია — $word კი არა.';
  }

  @override
  String g94WordsMonths(Object word) {
    return 'დანარჩენი თვეებია — $word კი არა.';
  }

  @override
  String g94WordsBody(Object word) {
    return 'დანარჩენი სხეულის ნაწილებია — $word კი არა.';
  }

  @override
  String g94WordsFurniture(Object word) {
    return 'დანარჩენი ავეჯია — $word კი არა.';
  }

  @override
  String g94WordsTools(Object word) {
    return 'დანარჩენი ხელსაწყოებია — $word კი არა.';
  }

  @override
  String g94WordsVehicles(Object word) {
    return 'დანარჩენი ტრანსპორტია — $word კი არა.';
  }

  @override
  String g94WordsTrees(Object word) {
    return 'დანარჩენი ხეებია — $word კი არა.';
  }

  @override
  String g94WordsSports(Object word) {
    return 'დანარჩენი სპორტის სახეობებია — $word კი არა.';
  }

  @override
  String g94WordsWeather(Object word) {
    return 'დანარჩენი ამინდის მოვლენებია — $word კი არა.';
  }

  @override
  String g94ShapeDescription(
    Object size,
    Object fill,
    Object colour,
    Object shape,
  ) {
    return '$size $fill $colour $shape';
  }

  @override
  String get g94Circle => 'წრე';

  @override
  String get g94Triangle => 'სამკუთხედი';

  @override
  String get g94Square => 'კვადრატი';

  @override
  String get g94Pentagon => 'ხუთკუთხედი';

  @override
  String get g94Star => 'ვარსკვლავი';

  @override
  String get g94DescBlue => 'ლურჯი';

  @override
  String get g94DescAmber => 'ქარვისფერი';

  @override
  String get g94DescGreen => 'მწვანე';

  @override
  String get g94DescRed => 'წითელი';

  @override
  String get g94DescSolid => 'სავსე';

  @override
  String get g94DescOutlined => 'კონტურული';

  @override
  String get g94DescLarge => 'დიდი';

  @override
  String get g94DescSmall => 'პატარა';

  @override
  String get g99Objective =>
      'ანდაზის ყოველი ასო სხვა ასოთია შეცვლილი. გაარკვიე, რომელი რომელია.';

  @override
  String get g99Rule1 =>
      'ყოველი ასო ერთ სხვა ასოს ნიშნავს, მთელ ტექსტში ერთსა და იმავეს, და არასდროს საკუთარ თავს.';

  @override
  String get g99Rule2 =>
      'შეეხე ასოს თავსატეხში, შემდეგ ასოს, რომელსაც ფიქრობ, რომ ნიშნავს. ყველა ასლი ერთად იცვლება.';

  @override
  String get g99Rule3 =>
      'მწვანე ასოები მინიშნებებია და ვერ შეიცვლება. ორჯერ გამოყენებული ასო წითლდება.';

  @override
  String get g99Rule4 =>
      'ამოხსენი მინიშნებების გარეშე, რომ საუკეთესო დრო დააფიქსირო.';

  @override
  String get g99Tip1 =>
      'ერთასოიანი სიტყვა არის A ან I. THE ყველაზე ხშირი სამასოიანი სიტყვაა.';

  @override
  String get g99Tip2 => 'ყველაზე ხშირად გამოჩენილი ასო ხშირად E, T ან A-ა.';

  @override
  String get g99ClearLetters => 'ჩემი ასოების წაშლა';

  @override
  String g99CrackedIn(Object time) {
    return 'გატეხილია: $time';
  }

  @override
  String get g99NewCipher => 'ახალი შიფრი';

  @override
  String get g99AllPlacedWrong => 'ყველა ასო ჩასმულია, მაგრამ ზოგი არასწორია.';

  @override
  String get g99RedTwice => 'წითელი ასო ორი სხვადასხვასთვისაა გამოყენებული.';

  @override
  String get g99TapLetter => 'შეეხე ასოს თავსატეხში.';

  @override
  String g99PickFor(Object letter) {
    return 'ახლა აირჩიე, რას ნიშნავს $letter.';
  }

  @override
  String g99Cipher(Object letter) {
    return 'შიფრი $letter';
  }

  @override
  String g99Reads(Object letter) {
    return 'იკითხება $letter';
  }

  @override
  String get g99Unknown => 'უცნობი';

  @override
  String get g99Clue => 'მინიშნ.';

  @override
  String get g99UsedTwice => 'ორჯერაა';

  @override
  String get g21Objective =>
      'შეავსე ყველა თეთრი უჯრა ისე, რომ ჰორიზონტალური და ვერტიკალური პასუხები მითითებებს შეესაბამებოდეს.';

  @override
  String get g21Rule1 =>
      'შეეხე უჯრას ასარჩევად; კიდევ შეეხე მიმართულების გადასართავად.';

  @override
  String get g21Rule2 => 'აკრიფე ქვემოთ მოცემულ კლავიატურაზე.';

  @override
  String get g21Rule3 => 'გამოყოფილი მითითება ისაა, რომელსაც ახლა პასუხობ.';

  @override
  String get g21Rule4 => 'შემოწმება არასწორ ასოებს წითლად ნიშნავს.';

  @override
  String get g21Tip1 =>
      'დაიწყე პასუხებით, რომლებშიც დარწმუნებული ხარ; დანარჩენს გადაკვეთები იზამს.';

  @override
  String get g21Tip2 =>
      'სანდო გადამკვეთი ასო ვარიანტების უმეტესობას გამორიცხავს.';

  @override
  String get g21ChoosePuzzle => 'აირჩიე თავსატეხი';

  @override
  String get g21CheckLetters => 'ასოების შემოწმება';

  @override
  String get g21RevealAnswer => 'პასუხის ჩვენება';

  @override
  String g21PuzzleComplete(Object name) {
    return '„$name“ დასრულებულია';
  }

  @override
  String get g21Across => 'ჰორიზონტალი';

  @override
  String get g21Down => 'ვერტიკალი';

  @override
  String g21ClueLine(Object number, Object direction, Object clue) {
    return '$number $direction — $clue';
  }

  @override
  String get g21Blocked => 'დახურული';

  @override
  String g21ClueNumber(Object number) {
    return 'მითითება $number';
  }

  @override
  String get g21Wrong => 'არასწორი';

  @override
  String g21Key(Object letter) {
    return 'ღილაკი $letter';
  }

  @override
  String get settingsRate => 'შეაფასე Gamez';

  @override
  String get settingsRateSubtitle => 'დატოვე შეფასება ან მიმოხილვა მაღაზიაში.';

  @override
  String get storeCouldNotOpen => 'მაღაზიის გვერდი ახლა ვერ იხსნება.';

  @override
  String get updateTitle => 'ხელმისაწვდომია განახლება';

  @override
  String get updateBody =>
      'გამოვიდა Gamez-ის ახალი ვერსია. შენი ქულები და პროგრესი უცვლელი დარჩება.';

  @override
  String get updateNow => 'განახლება';

  @override
  String get updateLater => 'მოგვიანებით';

  @override
  String get updateRequiredTitle => 'საჭიროა განახლება';

  @override
  String get updateRequiredBody =>
      'Gamez-ის ეს ვერსია აღარ არის მხარდაჭერილი. თამაშის გასაგრძელებლად განაახლე. შენი ქულები და პროგრესი უცვლელი დარჩება.';
}
