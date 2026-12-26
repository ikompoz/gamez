// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get appTitle => 'Gamez';

  @override
  String get homeTagline => '100 trò chơi logic. Chọn một trò và phá kỷ lục!';

  @override
  String get homeSearchHint => 'Tìm trò chơi…';

  @override
  String get homeNoResults => 'Không tìm thấy trò nào.';

  @override
  String get homeCategoryAll => 'Tất cả';

  @override
  String get settingsTitle => 'Cài đặt';

  @override
  String get settingsSectionLook => 'Giao diện';

  @override
  String get settingsColors => 'Màu sắc';

  @override
  String get paletteNamePow => 'Bụp';

  @override
  String get paletteNameJungle => 'Rừng rậm';

  @override
  String get paletteNamePopArt => 'Pop art';

  @override
  String get settingsTheme => 'Chủ đề';

  @override
  String get settingsThemeLight => 'Sáng';

  @override
  String get settingsThemeDark => 'Tối';

  @override
  String get settingsThemeSystem => 'Hệ thống';

  @override
  String get settingsTextSize => 'Cỡ chữ';

  @override
  String get settingsTextSizeStandard => 'Chuẩn';

  @override
  String get settingsTextSizeLarge => 'Lớn';

  @override
  String get settingsTextSizeLarger => 'Lớn hơn';

  @override
  String get settingsLanguage => 'Ngôn ngữ';

  @override
  String get settingsLanguageDevice => 'Ngôn ngữ của máy';

  @override
  String get settingsSectionSound => 'Âm thanh và rung';

  @override
  String get settingsSounds => 'Âm thanh';

  @override
  String get settingsSoundsSubtitle =>
      'Hiệu ứng âm thanh kiểu truyện tranh khi đi nước, thắng và mắc lỗi.';

  @override
  String get settingsVibration => 'Rung';

  @override
  String get settingsVibrationSubtitle =>
      'Rung nhẹ khi đi nước, thắng và mắc lỗi.';

  @override
  String get settingsMotion => 'Chuyển động';

  @override
  String get settingsMotionOff =>
      'Hoạt ảnh đang tắt, theo cài đặt giảm chuyển động trên máy bạn.';

  @override
  String get settingsMotionOn =>
      'Trò chơi có hoạt ảnh. Bật giảm chuyển động trong cài đặt máy để tắt hoạt ảnh.';

  @override
  String get settingsSectionSupport => 'Hỗ trợ và thông tin';

  @override
  String get settingsAbout => 'Giới thiệu';

  @override
  String get settingsLicenses => 'Giấy phép';

  @override
  String get settingsAboutBlurb =>
      '100 trò chơi logic, vẽ như một cuốn truyện tranh.';

  @override
  String get feedbackProblemTitle => 'Báo lỗi';

  @override
  String get feedbackIdeaTitle => 'Đề xuất tính năng';

  @override
  String get feedbackOtherTitle => 'Gửi phản hồi';

  @override
  String get feedbackProblemSubtitle => 'Có gì đó hỏng, sai hoặc khó hiểu';

  @override
  String get feedbackIdeaSubtitle => 'Một ý tưởng giúp Gamez vui hơn';

  @override
  String get feedbackOtherSubtitle =>
      'Bất cứ điều gì bạn muốn cho chúng tôi biết';

  @override
  String get feedbackProblemChip => 'Sự cố';

  @override
  String get feedbackIdeaChip => 'Ý hay';

  @override
  String get feedbackOtherChip => 'Phản hồi';

  @override
  String get feedbackCouldNotOpen =>
      'Không mở được trang web. Hãy sao chép tin nhắn và dán vào ikompoz.com/contact.';

  @override
  String get feedbackCopiedPasteIt =>
      'Đã sao chép. Hãy dán vào ikompoz.com/contact.';

  @override
  String get feedbackCopyMessage => 'Sao chép tin nhắn';

  @override
  String get feedbackContinue => 'Tiếp tục trên ikompoz.com';

  @override
  String get feedbackProblemIntro =>
      'Cho chúng tôi biết đã xảy ra lỗi gì. Mọi báo cáo đều được đọc, mô tả rõ ràng sẽ giúp sửa nhanh hơn.';

  @override
  String get feedbackIdeaIntro =>
      'Điều gì sẽ làm Gamez hay hơn với bạn? Mọi ý tưởng đều được đọc, dù là trò mới, màn mới hay một thay đổi nhỏ.';

  @override
  String get feedbackOtherIntro =>
      'Điều bạn thích, điều bạn không thích, điều bạn mong khác đi. Mọi tin nhắn đều được đọc.';

  @override
  String get feedbackProblemHint =>
      'Bạn đang chơi trò nào, chuyện gì đã xảy ra, và bạn mong điều gì sẽ xảy ra?';

  @override
  String get feedbackIdeaHint =>
      'Bạn muốn chơi hay làm điều gì mà hiện chưa làm được?';

  @override
  String get feedbackOtherHint => 'Tin nhắn của bạn';

  @override
  String feedbackMinLength(int count) {
    return 'Viết ít nhất $count ký tự.';
  }

  @override
  String get feedbackPrivacyNote =>
      'Tin nhắn sẽ mở trên trang web của chúng tôi, tại đó bạn thêm tên và email để chúng tôi trả lời. Vui lòng đừng ghi thông tin cá nhân trong nội dung tin nhắn.';

  @override
  String get feedbackIncludeDetails => 'Kèm thông tin kỹ thuật';

  @override
  String get feedbackIncludeDetailsSubtitle =>
      'Giúp chúng tôi tìm nguyên nhân nhanh hơn. Không có gì trong đó nhận dạng bạn.';

  @override
  String get feedbackHideDetails => 'Ẩn chi tiết';

  @override
  String get feedbackSeeDetails => 'Xem nội dung được gửi';

  @override
  String get feedbackProblemThanks =>
      'Báo cáo của bạn đã được điền trên trang web của chúng tôi. Thêm tên và email rồi nhấn Gửi. Chúng tôi đọc hết và sửa nhanh nhất có thể.';

  @override
  String get feedbackIdeaThanks =>
      'Ý tưởng của bạn đã được điền trên trang web của chúng tôi. Thêm tên và email rồi nhấn Gửi. Mọi đề xuất đều được đọc và cân nhắc khi lên kế hoạch.';

  @override
  String get feedbackOtherThanks =>
      'Tin nhắn của bạn đã được điền trên trang web của chúng tôi. Thêm tên và email rồi nhấn Gửi — chúng tôi đọc hết.';

  @override
  String get feedbackAlmostThere => 'Sắp xong rồi';

  @override
  String get feedbackYourReference => 'Mã tham chiếu';

  @override
  String get feedbackReferenceNote =>
      'Mã nằm trong tiêu đề. Hãy nêu mã này nếu bạn viết cho chúng tôi về tin nhắn này.';

  @override
  String get commonCopy => 'Sao chép';

  @override
  String get commonCopied => 'Đã chép';

  @override
  String get commonDone => 'Xong';

  @override
  String get commonCancel => 'Hủy';

  @override
  String get commonNewGame => 'Ván mới';

  @override
  String get gameRestartTitle => 'Bắt đầu ván mới?';

  @override
  String get gameRestartBody => 'Tiến trình hiện tại sẽ bị mất.';

  @override
  String get gameHowToPlay => 'Cách chơi';

  @override
  String get gameNewGameTooltip => 'Ván mới';

  @override
  String get gameNewPersonalBest => 'Kỷ lục cá nhân mới!';

  @override
  String get howToPlayObjective => 'Mục tiêu';

  @override
  String get howToPlayTips => 'Mẹo';

  @override
  String get game01Name => '2048';

  @override
  String get game02Name => 'Sudoku';

  @override
  String get game03Name => 'Dò mìn';

  @override
  String get game04Name => 'Rắn săn mồi';

  @override
  String get game05Name => 'Xếp gạch';

  @override
  String get game06Name => 'Xếp số 15';

  @override
  String get game07Name => 'Cờ 4 thẳng hàng';

  @override
  String get game08Name => 'Nonogram';

  @override
  String get game09Name => 'Đoán từ';

  @override
  String get game10Name => 'Tắt đèn';

  @override
  String get game11Name => 'Phá mã';

  @override
  String get game12Name => 'Loang màu';

  @override
  String get game13Name => 'Nối màu';

  @override
  String get game14Name => 'Sokoban';

  @override
  String get game15Name => 'Nối ống';

  @override
  String get game16Name => 'Chuỗi sắc màu';

  @override
  String get game17Name => 'Lật thẻ';

  @override
  String get game18Name => 'Bắn tàu';

  @override
  String get game19Name => 'Treo cổ';

  @override
  String get game20Name => 'Tìm từ';

  @override
  String get game21Name => 'Ô chữ mini';

  @override
  String get game22Name => 'Xếp số 8';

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
  String get game28Name => 'Cắm trại';

  @override
  String get game29Name => 'Nonogram lát cắt';

  @override
  String get game30Name => 'Lồng số';

  @override
  String get game31Name => 'Toán chữ';

  @override
  String get game32Name => 'Ma phương';

  @override
  String get game33Name => 'Cổng logic';

  @override
  String get game34Name => 'Nim';

  @override
  String get game35Name => 'Nối chấm tạo ô';

  @override
  String get game36Name => 'Tic-Tac-Toe';

  @override
  String get game37Name => 'Cờ caro';

  @override
  String get game38Name => 'Reversi';

  @override
  String get game39Name => 'Câu đố cờ vua';

  @override
  String get game40Name => 'Cờ đam';

  @override
  String get game41Name => 'Mạt chược xếp cặp';

  @override
  String get game42Name => 'Xếp bài Klondike';

  @override
  String get game43Name => 'FreeCell';

  @override
  String get game44Name => 'Xếp bài Nhện';

  @override
  String get game45Name => 'Mancala';

  @override
  String get game46Name => 'Tháp Hà Nội';

  @override
  String get game47Name => 'Mê cung';

  @override
  String get game48Name => 'Đường ngắn nhất';

  @override
  String get game49Name => 'Xây cầu';

  @override
  String get game50Name => 'Câu đố nhị phân';

  @override
  String get game51Name => 'Câu đố Einstein';

  @override
  String get game52Name => 'Xếp sao';

  @override
  String get game53Name => 'Nhiệt kế';

  @override
  String get game54Name => 'Binairo';

  @override
  String get game55Name => 'Nhà chọc trời';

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
  String get game61Name => 'Thiên hà';

  @override
  String get game62Name => 'Âm dương';

  @override
  String get game63Name => 'Dominosa';

  @override
  String get game64Name => 'Masyu';

  @override
  String get game65Name => 'Con lạch';

  @override
  String get game66Name => 'Mochikoro';

  @override
  String get game67Name => 'Shakashaka';

  @override
  String get game68Name => 'Ghép khối gỗ';

  @override
  String get game69Name => 'Tangram';

  @override
  String get game70Name => 'Ghép Pentomino';

  @override
  String get game71Name => 'Rót màu';

  @override
  String get game72Name => 'Sắp nước màu';

  @override
  String get game73Name => 'Xếp bóng màu';

  @override
  String get game74Name => 'Cờ nhảy chốt';

  @override
  String get game75Name => 'Chốt hình thoi';

  @override
  String get game76Name => 'Kẹt xe';

  @override
  String get game77Name => 'Thoát khối';

  @override
  String get game78Name => 'Bãi xe hỗn loạn';

  @override
  String get game79Name => 'Ghép hình logic';

  @override
  String get game80Name => 'Mê cung gương';

  @override
  String get game81Name => 'Hộp laser';

  @override
  String get game82Name => 'Gạch số';

  @override
  String get game83Name => 'Sudoku ghép hình';

  @override
  String get game84Name => 'Sudoku mũi tên';

  @override
  String get game85Name => 'Sudoku tổng';

  @override
  String get game86Name => 'N quân hậu';

  @override
  String get game87Name => 'Mã đi tuần';

  @override
  String get game88Name => 'Tô màu bản đồ';

  @override
  String get game89Name => 'Đường đi Euler';

  @override
  String get game90Name => 'Bộ ba';

  @override
  String get game91Name => 'Trò chơi 24';

  @override
  String get game92Name => 'Số mục tiêu';

  @override
  String get game93Name => 'Đoán dãy số';

  @override
  String get game94Name => 'Tìm cái khác loại';

  @override
  String get game95Name => 'Mẫu mở khóa';

  @override
  String get game96Name => 'Xoay hình tư duy';

  @override
  String get game97Name => 'Thử thách Stroop';

  @override
  String get game98Name => 'Thời gian phản xạ';

  @override
  String get game99Name => 'Giải mật mã';

  @override
  String get game100Name => 'Mê cung trượt';

  @override
  String get categoryArcade => 'Arcade';

  @override
  String get categoryCard => 'Bài';

  @override
  String get categoryChess => 'Cờ vua';

  @override
  String get categoryCognitive => 'Nhận thức';

  @override
  String get categoryDeduction => 'Suy luận';

  @override
  String get categoryFitting => 'Xếp hình';

  @override
  String get categoryGraph => 'Đồ thị';

  @override
  String get categoryJumping => 'Nhảy';

  @override
  String get categoryLogic => 'Logic';

  @override
  String get categoryMatching => 'Ghép đôi';

  @override
  String get categoryMath => 'Toán';

  @override
  String get categoryMemory => 'Trí nhớ';

  @override
  String get categoryNavigation => 'Tìm đường';

  @override
  String get categoryNumber => 'Số';

  @override
  String get categoryOptics => 'Quang học';

  @override
  String get categoryPath => 'Đường đi';

  @override
  String get categoryPattern => 'Quy luật';

  @override
  String get categoryPuzzle => 'Giải đố';

  @override
  String get categoryRotation => 'Xoay';

  @override
  String get categorySliding => 'Trượt';

  @override
  String get categorySorting => 'Sắp xếp';

  @override
  String get categorySpatial => 'Không gian';

  @override
  String get categoryStrategy => 'Chiến thuật';

  @override
  String get categoryToggle => 'Bật tắt';

  @override
  String get categoryTwoPlayer => 'Hai người';

  @override
  String get categoryWord => 'Từ ngữ';

  @override
  String get game01Description => 'Gộp các ô để đạt 2048.';

  @override
  String get game02Description =>
      'Điền số 1–9 không trùng trong hàng, cột, khối.';

  @override
  String get game03Description => 'Mở ô và cắm cờ vào mìn.';

  @override
  String get game04Description => 'Ăn mồi, dài ra, đừng tự cắn mình.';

  @override
  String get game05Description => 'Xếp khối đang rơi và xóa hàng.';

  @override
  String get game06Description => 'Trượt các ô 1–15 cho đúng thứ tự.';

  @override
  String get game07Description => 'Thả quân để nối 4 quân thành hàng.';

  @override
  String get game08Description => 'Tô ô theo số gợi ý hàng và cột.';

  @override
  String get game09Description => 'Đoán từ 5 chữ cái trong 6 lần.';

  @override
  String get game10Description => 'Bật tắt đèn để tắt hết chúng.';

  @override
  String get game11Description => 'Đoán mã bí mật gồm 4 màu.';

  @override
  String get game12Description => 'Chọn màu để chiếm cả bàn.';

  @override
  String get game13Description => 'Nối các chấm cùng màu, phủ kín mọi ô.';

  @override
  String get game14Description => 'Đẩy thùng vào các ô đích.';

  @override
  String get game15Description => 'Xoay ống để nối nguồn với đích.';

  @override
  String get game16Description => 'Lặp lại chuỗi màu ngày càng dài.';

  @override
  String get game17Description => 'Lật thẻ và tìm các cặp giống nhau.';

  @override
  String get game18Description => 'Đánh chìm hạm đội địch.';

  @override
  String get game19Description => 'Đoán từ trước khi hình treo cổ vẽ xong.';

  @override
  String get game20Description => 'Tìm các từ ẩn trong bảng chữ cái.';

  @override
  String get game21Description => 'Giải ô chữ 5×5.';

  @override
  String get game22Description => 'Trượt 8 ô cho đúng thứ tự.';

  @override
  String get game23Description => 'Điền số sao cho mỗi dãy bằng tổng gợi ý.';

  @override
  String get game24Description => 'Tô ô để loại bỏ các số trùng.';

  @override
  String get game25Description => 'Chia lưới thành đảo và biển.';

  @override
  String get game26Description => 'Vẽ một vòng kín khớp với các số.';

  @override
  String get game27Description => 'Đặt đèn chiếu sáng mọi ô trắng.';

  @override
  String get game28Description => 'Dựng lều cạnh cây, các lều không chạm nhau.';

  @override
  String get game29Description => 'Dựng lại hình từ 3 câu đố dải.';

  @override
  String get game30Description => 'Điền lưới theo phép tính của từng lồng.';

  @override
  String get game31Description => 'Giải mã câu đố thay chữ bằng số.';

  @override
  String get game32Description => 'Xếp số để mọi đường có tổng bằng nhau.';

  @override
  String get game33Description => 'Dò tín hiệu bit qua các cổng AND/OR/NOT.';

  @override
  String get game34Description => 'Bốc vật khéo léo để giành chiến thắng.';

  @override
  String get game35Description => 'Khép kín các ô để ghi điểm.';

  @override
  String get game36Description => 'Xếp ba ký hiệu thẳng hàng.';

  @override
  String get game37Description =>
      'Ai nối 5 quân trước trên bàn 15×15 thì thắng.';

  @override
  String get game38Description => 'Lật đĩa đối thủ để thống trị bàn cờ.';

  @override
  String get game39Description => 'Giải thế chiếu hết trong 1 hoặc 2 nước.';

  @override
  String get game40Description => 'Ăn hết quân đối thủ.';

  @override
  String get game41Description => 'Gỡ các cặp quân giống nhau đang tự do.';

  @override
  String get game42Description => 'Xếp bốn ô đích theo chất từ Át đến Già.';

  @override
  String get game43Description => 'Dọn hết bài với bốn ô chứa tạm.';

  @override
  String get game44Description => 'Xếp và gỡ các dãy bài đủ cùng chất.';

  @override
  String get game45Description => 'Rải sỏi để lấp đầy kho của bạn.';

  @override
  String get game46Description => 'Chuyển chồng đĩa sang cọc khác.';

  @override
  String get game47Description => 'Tìm đường trong mê cung tạo ngẫu nhiên.';

  @override
  String get game48Description => 'Xem BFS/A* tìm đường ngắn nhất.';

  @override
  String get game49Description => 'Nối các đảo bằng đúng số cầu.';

  @override
  String get game50Description => 'Điền 0 và 1 cân bằng, không trùng lặp.';

  @override
  String get game51Description => 'Suy luận xem ai nuôi cá.';

  @override
  String get game52Description => 'Đặt 2 sao mỗi hàng, cột và vùng.';

  @override
  String get game53Description => 'Đổ đầy nhiệt kế khớp số hàng và cột.';

  @override
  String get game54Description => 'Câu đố nhị phân 6×6 cân bằng 0 và 1.';

  @override
  String get game55Description => 'Điền chiều cao khớp số tòa nhìn thấy.';

  @override
  String get game56Description => 'Điền số theo các dấu lớn bé.';

  @override
  String get game57Description =>
      'Đặt số liên tiếp, kề nhau cả theo đường chéo.';

  @override
  String get game58Description => 'Đặt số liên tiếp kề nhau theo cạnh.';

  @override
  String get game59Description => 'Toán lồng, không lặp chữ số.';

  @override
  String get game60Description => 'Điền 1–N mỗi vùng, không kề số trùng.';

  @override
  String get game61Description => 'Tạo các vùng đối xứng quay quanh chấm.';

  @override
  String get game62Description => 'Tô ô đen trắng; mỗi màu liền nhau.';

  @override
  String get game63Description => 'Tìm cách xếp domino ẩn trong lưới số.';

  @override
  String get game64Description => 'Vẽ vòng theo luật chấm trắng, đen.';

  @override
  String get game65Description => 'Tô ô cho nước chảy theo số ở góc.';

  @override
  String get game66Description => 'Tô các đảo chữ nhật chứa đúng một số.';

  @override
  String get game67Description => 'Đặt tam giác tạo hình chữ nhật trắng.';

  @override
  String get game68Description => 'Kéo khối để lấp hàng trên lưới 10×10.';

  @override
  String get game69Description => 'Xếp 7 mảnh cho kín hình bóng.';

  @override
  String get game70Description => 'Xếp 12 pentomino vào hình chữ nhật.';

  @override
  String get game71Description => 'Rót chất lỏng để mỗi ống một màu.';

  @override
  String get game72Description => 'Phân loại ống 4 tầng chất lỏng màu.';

  @override
  String get game73Description => 'Chuyển bóng để mỗi ống một màu.';

  @override
  String get game74Description => 'Nhảy chốt để còn một chốt ở giữa.';

  @override
  String get game75Description => 'Cờ nhảy chốt trên bàn hình thoi.';

  @override
  String get game76Description => 'Trượt xe để giải thoát xe đỏ.';

  @override
  String get game77Description => 'Trượt khối để mở đường cho khối đỏ.';

  @override
  String get game78Description => 'Đưa xe ra khỏi bãi đỗ.';

  @override
  String get game79Description => 'Xoay mảnh cho các cạnh chung khớp nhau.';

  @override
  String get game80Description => 'Đặt gương dẫn tia laser tới đích.';

  @override
  String get game81Description => 'Suy ra gương ẩn từ điểm vào, ra của tia.';

  @override
  String get game82Description => 'Gạch số để không trùng và đúng tổng.';

  @override
  String get game83Description => 'Sudoku với các vùng hình bất quy tắc.';

  @override
  String get game84Description => 'Sudoku với tổng mũi tên bằng số vòng tròn.';

  @override
  String get game85Description => 'Sudoku với ràng buộc tổng theo lồng.';

  @override
  String get game86Description => 'Đặt N hậu sao cho không ăn nhau.';

  @override
  String get game87Description => 'Dùng quân mã đi qua mỗi ô đúng một lần.';

  @override
  String get game88Description => 'Tô bản đồ 4 màu, vùng kề khác màu.';

  @override
  String get game89Description => 'Vẽ mọi cạnh đúng một lần, không nhấc bút.';

  @override
  String get game90Description =>
      'Tìm 3 lá mà mỗi nét đều giống hoặc đều khác.';

  @override
  String get game91Description => 'Dùng 4 số và phép tính để ra 24.';

  @override
  String get game92Description => 'Ghép 6 số để đạt số 3 chữ số.';

  @override
  String get game93Description => 'Đoán số tiếp theo trong dãy số.';

  @override
  String get game94Description => 'Chạm vào món không cùng nhóm.';

  @override
  String get game95Description => 'Ghi nhớ và vẽ lại mẫu trên lưới chấm.';

  @override
  String get game96Description => 'Nhận ra hình được xoay đúng.';

  @override
  String get game97Description => 'Chạm màu chữ, mặc kệ nội dung chữ.';

  @override
  String get game98Description => 'Chạm ô nhấp sáng nhanh nhất có thể.';

  @override
  String get game99Description => 'Giải câu mã hóa thay thế chữ cái.';

  @override
  String get game100Description => 'Vuốt để lăn bi qua mê cung.';

  @override
  String get commonScore => 'Điểm';

  @override
  String get commonBest => 'Kỷ lục';

  @override
  String get commonKeepPlaying => 'Chơi tiếp';

  @override
  String get commonNoMovesLeft => 'Hết nước đi';

  @override
  String commonFinalScore(Object score) {
    return 'Điểm cuối: $score';
  }

  @override
  String get commonBoardSize => 'Cỡ bàn';

  @override
  String get commonDifficulty => 'Độ khó';

  @override
  String get commonEasy => 'Dễ';

  @override
  String get commonMedium => 'Vừa';

  @override
  String get commonHard => 'Khó';

  @override
  String get commonTime => 'Giờ';

  @override
  String get commonMoves => 'Nước đi';

  @override
  String get commonLevel => 'Màn';

  @override
  String get commonPause => 'Dừng';

  @override
  String get commonPlay => 'Chơi';

  @override
  String get commonStart => 'Bắt đầu';

  @override
  String get commonGameOver => 'Hết ván';

  @override
  String get commonYouWin => 'Bạn thắng!';

  @override
  String get commonDrawBoardFull => 'Hòa — bàn đã đầy';

  @override
  String commonCellAt(Object row, Object col) {
    return 'Hàng $row, cột $col';
  }

  @override
  String commonCellState(Object cell, Object state) {
    return '$cell, $state';
  }

  @override
  String get commonEmpty => 'trống';

  @override
  String commonSolvedInTime(Object time) {
    return 'Giải xong trong $time';
  }

  @override
  String commonSolvedInMoves(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Giải xong sau $count nước',
    );
    return '$_temp0';
  }

  @override
  String get commonShowHint => 'Xem gợi ý';

  @override
  String get commonRetryPuzzle => 'Giải lại câu đố này';

  @override
  String get commonErase => 'Xóa';

  @override
  String get commonDelete => 'Xóa';

  @override
  String get commonYou => 'Bạn';

  @override
  String get commonAi => 'AI';

  @override
  String get commonAiDifficulty => 'Độ khó của AI';

  @override
  String get commonAiThinking => 'AI đang nghĩ…';

  @override
  String get commonTapNewGame => 'Chạm Ván mới để chơi lại.';

  @override
  String get commonMistakes => 'Lỗi sai';

  @override
  String get commonSolved => 'Đã giải';

  @override
  String get commonStreak => 'Chuỗi';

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
    return '$size×$size — dễ hơn';
  }

  @override
  String commonGridSizeHarder(Object size) {
    return '$size×$size — khó hơn';
  }

  @override
  String get g01Objective => 'Gộp các ô để tạo ra ô mang số 2048.';

  @override
  String get g01Rule1 =>
      'Vuốt (hoặc dùng phím mũi tên) để trượt mọi ô về một hướng.';

  @override
  String get g01Rule2 => 'Hai ô cùng số gộp thành một ô có giá trị gấp đôi.';

  @override
  String get g01Rule3 =>
      'Một số 2 hoặc 4 mới xuất hiện sau mỗi nước làm bàn thay đổi.';

  @override
  String get g01Rule4 =>
      'Ván kết thúc khi bàn đầy và không còn ô nào gộp được.';

  @override
  String get g01Tip1 =>
      'Giữ ô lớn nhất ở một góc và xếp một hàng dồn về phía nó.';

  @override
  String get g01Tip2 => 'Tránh vuốt theo hướng làm ô lớn nhất rời khỏi góc.';

  @override
  String g01Reached(Object tile) {
    return 'Bạn đã đạt $tile!';
  }

  @override
  String get g01KeepGoing => 'Chơi tiếp để đạt điểm cao hơn.';

  @override
  String g01Board(Object size, Object target) {
    return '$size×$size đến $target';
  }

  @override
  String g01BoardHarder(Object size, Object target) {
    return '$size×$size đến $target — khó hơn';
  }

  @override
  String g01BoardRoomier(Object size, Object target) {
    return '$size×$size đến $target — rộng hơn';
  }

  @override
  String get g01Footer => 'Vuốt để di chuyển các ô.';

  @override
  String get g02Objective =>
      'Điền mọi ô trống sao cho mỗi hàng, cột và khối 3×3 chứa các số từ 1 đến 9, mỗi số đúng một lần.';

  @override
  String get g02Rule1 => 'Chạm vào một ô để chọn, rồi chạm vào chữ số để điền.';

  @override
  String get g02Rule2 => 'Chạm lại chữ số đó — hoặc dùng phím xóa — để xóa ô.';

  @override
  String get g02Rule3 => 'Các số cho sẵn được in đậm và không thể thay đổi.';

  @override
  String get g02Rule4 => 'Số bị trùng được tô nổi để bạn dễ thấy lỗi.';

  @override
  String get g02Tip1 => 'Tìm những hàng, cột hoặc khối đã có tám chữ số.';

  @override
  String get g02Tip2 => 'Nếu bí, hãy dùng gợi ý — nó điền đúng một ô.';

  @override
  String get g02RevealCell => 'Mở một ô';

  @override
  String g02CellsLeft(Object count) {
    return 'còn $count';
  }

  @override
  String g02HintsUsed(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã dùng $count gợi ý — giải không gợi ý để lập kỷ lục.',
    );
    return '$_temp0';
  }

  @override
  String get g03Objective => 'Mở mọi ô không giấu mìn.';

  @override
  String get g03Rule1 => 'Chạm vào ô để mở. Lần chạm đầu tiên luôn an toàn.';

  @override
  String get g03Rule2 => 'Con số cho biết có bao nhiêu quả mìn kề ô đó.';

  @override
  String get g03Rule3 => 'Nhấn giữ một ô để cắm cờ vào chỗ nghi có mìn.';

  @override
  String get g03Rule4 =>
      'Chạm vào ô số đã cắm đủ cờ mìn để mở các ô còn lại quanh nó.';

  @override
  String get g03Rule5 => 'Mở trúng mìn thì ván kết thúc.';

  @override
  String get g03Tip1 => 'Bắt đầu ở giữa — lần chạm mở màn luôn mở cả một vùng.';

  @override
  String get g03Tip2 => 'Ô số \"1\" chỉ kề đúng một ô chưa mở thì ô đó là mìn.';

  @override
  String g03ClearedIn(Object time) {
    return 'Gỡ xong trong $time';
  }

  @override
  String get g03HitMine => 'Bạn đạp trúng mìn';

  @override
  String get g03MinesShown => 'Các quả mìn còn lại hiện màu đỏ.';

  @override
  String get g03Mines => 'Mìn';

  @override
  String get g03Reveal => 'Mở ô';

  @override
  String get g03Flag => 'Cắm cờ';

  @override
  String get g03Flagged => 'đã cắm cờ';

  @override
  String get g03Hidden => 'chưa mở';

  @override
  String get g03Mine => 'mìn';

  @override
  String get g04Objective => 'Ăn càng nhiều mồi càng tốt mà không đâm vào đâu.';

  @override
  String get g04Rule1 => 'Vuốt hoặc dùng phím mũi tên để lái con rắn.';

  @override
  String get g04Rule2 => 'Mỗi miếng mồi được 10 điểm và làm rắn dài thêm.';

  @override
  String get g04Rule3 => 'Rắn càng dài thì bò càng nhanh.';

  @override
  String get g04Rule4 => 'Đâm vào tường hoặc thân mình là hết lượt.';

  @override
  String get g04Tip1 =>
      'Bạn có thể bám theo đuôi mình an toàn — nó sẽ tránh đi.';

  @override
  String get g04Tip2 => 'Lúc đầu nên đi sát viền và chừa trống ở giữa.';

  @override
  String get g04Perfect => 'Lượt chơi hoàn hảo — bạn đã lấp đầy bàn!';

  @override
  String g04LengthScore(Object length, Object score) {
    return 'Dài $length · Điểm $score';
  }

  @override
  String get g04Length => 'Độ dài';

  @override
  String get g04FooterRunning => 'Vuốt để lái.';

  @override
  String get g04FooterIdle => 'Vuốt hoặc nhấn chơi để bắt đầu.';

  @override
  String get g05Objective =>
      'Xóa càng nhiều hàng càng tốt trước khi chồng gạch chạm đỉnh.';

  @override
  String get g05Rule1 =>
      'Vuốt trái hoặc phải để di chuyển khối đang rơi; chạm để xoay.';

  @override
  String get g05Rule2 => 'Vuốt xuống để thả khối rơi ngay.';

  @override
  String get g05Rule3 => 'Lấp đầy cả một hàng để xóa nó và ghi điểm.';

  @override
  String get g05Rule4 => 'Xóa nhiều hàng một lúc được điểm cao hơn nhiều.';

  @override
  String get g05Rule5 => 'Cứ mười hàng thì lên một cấp và khối rơi nhanh hơn.';

  @override
  String get g05Tip1 => 'Đường viền mờ cho biết khối sẽ rơi vào đâu.';

  @override
  String get g05Tip2 => 'Giữ lại khối chưa đặt được và dùng sau.';

  @override
  String get g05Tip3 =>
      'Chừa một cột trống cho thanh dài để ăn bốn hàng một lúc.';

  @override
  String get g05Lines => 'Hàng';

  @override
  String get g05ToppedOut => 'Gạch đã chạm đỉnh';

  @override
  String g05LinesLevel(Object lines, Object level) {
    return 'Hàng: $lines · Cấp: $level';
  }

  @override
  String get g05FieldRunning =>
      'Sân chơi. Chạm để xoay; vuốt để di chuyển hoặc thả.';

  @override
  String get g05FieldIdle => 'Sân chơi. Chạm để bắt đầu.';

  @override
  String get g05Hold => 'Giữ';

  @override
  String get g05Next => 'Tiếp';

  @override
  String g05SlotEmpty(Object slot) {
    return '$slot: trống';
  }

  @override
  String g05SlotPiece(Object slot, Object piece) {
    return '$slot: khối $piece';
  }

  @override
  String get g05MoveLeft => 'Sang trái';

  @override
  String get g05Rotate => 'Xoay';

  @override
  String get g05HardDrop => 'Thả ngay';

  @override
  String get g05MoveRight => 'Sang phải';

  @override
  String get g06Objective =>
      'Trượt các ô cho đến khi xếp từ 1 đến 15, ô trống ở cuối.';

  @override
  String get g06Rule1 => 'Chạm vào ô bất kỳ cùng hàng hoặc cột với ô trống.';

  @override
  String get g06Rule2 =>
      'Cả đoạn hàng hoặc cột giữa ô đó và ô trống cùng trượt.';

  @override
  String get g06Rule3 => 'Các ô đã đúng chỗ được tô nổi.';

  @override
  String get g06Tip1 =>
      'Giải hàng trên cùng trước, rồi cột trái, và tiến dần vào trong.';

  @override
  String get g06Tip2 => 'Mọi bàn được chia đều giải được.';

  @override
  String get g06Placed => 'Đúng chỗ';

  @override
  String get g06Footer => 'Chạm vào ô nổi lên để trượt nó.';

  @override
  String g06Tile(Object value, Object row, Object col) {
    return 'Ô $value, hàng $row, cột $col';
  }

  @override
  String g06TileMovable(Object value, Object row, Object col) {
    return 'Ô $value, hàng $row, cột $col, di chuyển được';
  }

  @override
  String get g07Objective => 'Xếp bốn quân của bạn thẳng hàng trước AI.';

  @override
  String get g07Rule1 => 'Chạm vào một cột để thả quân vào đó.';

  @override
  String get g07Rule2 => 'Quân được chồng từ dưới lên.';

  @override
  String get g07Rule3 => 'Bốn quân thẳng hàng là thắng — ngang, dọc hoặc chéo.';

  @override
  String get g07Rule4 => 'Bàn đầy mà không có hàng nào thì hòa.';

  @override
  String get g07Tip1 => 'Cột giữa góp mặt trong nhiều hàng thắng nhất.';

  @override
  String get g07Tip2 => 'Chờ nước đi tạo cho bạn hai mối đe dọa cùng lúc.';

  @override
  String get g07FourInRow => 'Bốn quân thẳng hàng.';

  @override
  String get g07AiWins => 'AI thắng';

  @override
  String get g07TryCentre => 'Lần sau hãy thử cột giữa.';

  @override
  String get g07YourTurn => 'Lượt bạn — chạm vào một cột để thả quân.';

  @override
  String g07ColumnDrop(Object col) {
    return 'Cột $col, chạm để thả';
  }

  @override
  String g07ColumnFull(Object col) {
    return 'Cột $col, đã đầy';
  }

  @override
  String get g08Objective => 'Tô các ô tạo nên bức tranh ẩn.';

  @override
  String get g08Rule1 =>
      'Các số bên hàng hoặc cột liệt kê các đoạn ô tô theo thứ tự.';

  @override
  String get g08Rule2 =>
      'Gợi ý \"3 1\" nghĩa là ba ô tô, cách ít nhất một ô, rồi một ô tô.';

  @override
  String get g08Rule3 => 'Chạm vào ô để tô; chạm lại để xóa.';

  @override
  String get g08Rule4 =>
      'Dùng chế độ gạch chéo để đánh dấu ô bạn biết là trống.';

  @override
  String get g08Rule5 => 'Số gợi ý mờ đi khi hàng đã khớp.';

  @override
  String get g08Tip1 =>
      'Bắt đầu với gợi ý dài nhất — chúng có ít vị trí khả dĩ nhất.';

  @override
  String get g08Tip2 =>
      'Mọi câu đố đều giải được bằng suy luận; không bao giờ phải đoán.';

  @override
  String get g08ClearMarks => 'Xóa đánh dấu';

  @override
  String get g08Left => 'Còn lại';

  @override
  String get g08Complete => 'Tranh hoàn tất!';

  @override
  String get g08NoMistakes => 'Giải xong không sai lỗi nào.';

  @override
  String g08MistakesAlongTheWay(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mắc $count lỗi trong khi giải.',
    );
    return '$_temp0';
  }

  @override
  String get g08Fill => 'Tô';

  @override
  String get g08Cross => 'Gạch';

  @override
  String get g08Filled => 'đã tô';

  @override
  String get g08Crossed => 'đã gạch chéo';

  @override
  String get g09Objective => 'Đoán từ ẩn gồm năm chữ cái trong sáu lần thử.';

  @override
  String get g09Rule1 => 'Gõ một từ năm chữ cái rồi nhấn Enter để gửi.';

  @override
  String get g09Rule2 => 'Ô xanh lá nghĩa là chữ cái đúng và đúng vị trí.';

  @override
  String get g09Rule3 =>
      'Ô vàng nghĩa là chữ cái có trong từ nhưng ở chỗ khác.';

  @override
  String get g09Rule4 => 'Ô xám nghĩa là chữ cái không có trong từ.';

  @override
  String get g09Rule5 => 'Bàn phím đổi màu khi bạn biết thêm về từng chữ cái.';

  @override
  String get g09Rule6 =>
      'Chế độ khó (biểu tượng ngọn lửa, trước lần đoán đầu): phải dùng mọi gợi ý đã hiện — chữ xanh giữ nguyên chỗ, chữ vàng phải có mặt.';

  @override
  String get g09Tip1 => 'Mở đầu bằng từ nhiều nguyên âm và phụ âm thông dụng.';

  @override
  String get g09Tip2 =>
      'Chữ cái lặp lại chỉ được đánh dấu đúng số lần có trong đáp án.';

  @override
  String get g09HardOn => 'Chế độ khó: phải dùng gợi ý đã hiện';

  @override
  String get g09HardOff => 'Đã tắt chế độ khó';

  @override
  String get g09TooShort => 'Chưa đủ chữ cái';

  @override
  String get g09NotAWord => 'Từ không có trong danh sách';

  @override
  String get g09RoundOver => 'Ván đã kết thúc';

  @override
  String get g09UseHints => 'Hãy dùng gợi ý';

  @override
  String g09MustPlace(Object position, Object letter) {
    return 'Chữ cái thứ $position phải là $letter.';
  }

  @override
  String g09MustContain(Object letter) {
    return 'Từ đoán phải có $letter.';
  }

  @override
  String g09SolvedIn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Giải xong sau $count lần',
    );
    return '$_temp0';
  }

  @override
  String g09StreakValue(Object count) {
    return 'Chuỗi: $count';
  }

  @override
  String get g09NextWord => 'Từ tiếp theo';

  @override
  String g09WordWas(Object word) {
    return 'Từ đó là $word';
  }

  @override
  String get g09StreakReset => 'Chuỗi của bạn đã về 0.';

  @override
  String get g09TryAnother => 'Thử từ khác';

  @override
  String get g09HardModeOnTooltip => 'Đang bật chế độ khó';

  @override
  String get g09HardModeTooltip => 'Chế độ khó (trước lần đoán đầu)';

  @override
  String get g09Tries => 'Lần thử';

  @override
  String get g09Correct => 'đúng';

  @override
  String get g09WrongPlace => 'sai vị trí';

  @override
  String get g09NotInWord => 'không có trong từ';

  @override
  String get g09NotSubmitted => 'chưa gửi';

  @override
  String get g09Enter => 'ENTER';

  @override
  String get g10Objective => 'Tắt hết mọi đèn.';

  @override
  String get g10Rule1 => 'Chạm vào đèn sẽ bật/tắt nó và bốn đèn bên cạnh.';

  @override
  String get g10Rule2 => 'Các ô chéo không bị ảnh hưởng.';

  @override
  String get g10Rule3 => 'Nhấn cùng một đèn hai lần sẽ tự triệt tiêu.';

  @override
  String get g10Rule4 => 'Mọi câu đố được chia đều giải được.';

  @override
  String get g10Tip1 =>
      'Làm từ trên xuống: tắt hàng trên cùng, rồi dùng hàng ngay dưới nó.';

  @override
  String get g10Tip2 =>
      'Thứ tự không quan trọng — chỉ cần nhấn đèn nào và bao nhiêu lần.';

  @override
  String get g10Lit => 'Đang sáng';

  @override
  String g10AllOut(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tắt hết đèn sau $count nước',
    );
    return '$_temp0';
  }

  @override
  String get g10Footer => 'Chạm vào đèn để bật/tắt nó và các đèn kề.';

  @override
  String get g10On => 'bật';

  @override
  String get g10Off => 'tắt';

  @override
  String get commonColorBlue => 'Lam';

  @override
  String get commonColorYellow => 'Vàng';

  @override
  String get commonColorGreen => 'Xanh lá';

  @override
  String get commonColorRed => 'Đỏ';

  @override
  String get commonColorPurple => 'Tím';

  @override
  String get commonColorCyan => 'Lục lam';

  @override
  String get commonColorPink => 'Hồng';

  @override
  String get commonColorOrange => 'Cam';

  @override
  String get commonColorLime => 'Xanh chanh';

  @override
  String get commonColorNavy => 'Xanh navy';

  @override
  String get commonNormal => 'Thường';

  @override
  String get commonUndo => 'Hoàn tác';

  @override
  String get commonRestart => 'Chơi lại';

  @override
  String get commonNewPuzzle => 'Câu đố mới';

  @override
  String get commonNextPuzzle => 'Câu đố tiếp';

  @override
  String get commonNextLevel => 'Màn tiếp theo';

  @override
  String get commonPlayAgain => 'Chơi lại';

  @override
  String get commonChooseLevel => 'Chọn màn';

  @override
  String get commonPairs => 'Cặp';

  @override
  String get commonFound => 'Đã tìm';

  @override
  String get commonWins => 'Thắng';

  @override
  String commonBestTime(Object time) {
    return 'Thời gian tốt nhất: $time';
  }

  @override
  String get commonOutOfMoves => 'Hết nước đi';

  @override
  String get commonDirUp => 'lên';

  @override
  String get commonDirDown => 'xuống';

  @override
  String get commonDirLeft => 'trái';

  @override
  String get commonDirRight => 'phải';

  @override
  String get g11Objective => 'Tìm ra mã bốn màu bí mật trong mười lần đoán.';

  @override
  String get g11Rule1 => 'Chạm vào một ô để chọn, rồi chạm vào màu để đặt.';

  @override
  String get g11Rule2 => 'Gửi khi cả bốn ô đã được điền.';

  @override
  String get g11Rule3 => 'Chốt đặc nghĩa là có một màu đúng và đúng vị trí.';

  @override
  String get g11Rule4 => 'Chốt rỗng nghĩa là có một màu đúng nhưng sai vị trí.';

  @override
  String get g11Rule5 => 'Vị trí của chốt không cho biết nó ứng với ô nào.';

  @override
  String get g11Tip1 =>
      'Trước hết thử xem có những màu nào, rồi mới xếp vị trí.';

  @override
  String get g11Tip2 =>
      'Gợi ý sẽ điền một lần đoán khớp với mọi điều bạn đã biết.';

  @override
  String g11LevelOption(Object level, Object colors) {
    return '$level · $colors màu';
  }

  @override
  String get g11SuggestGuess => 'Gợi ý một lần đoán';

  @override
  String get g11Tries => 'Lần thử';

  @override
  String g11Cracked(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Phá mã sau $count lần đoán',
    );
    return '$_temp0';
  }

  @override
  String get g11OutOfGuesses => 'Hết lượt đoán';

  @override
  String g11CodeWas(Object code) {
    return 'Mã đúng là $code.';
  }

  @override
  String get g11EmptySlot => 'Ô trống';

  @override
  String get g11FilledSlot => 'Ô đã điền';

  @override
  String g11Feedback(Object exact, Object misplaced) {
    return '$exact đúng chỗ, $misplaced sai chỗ';
  }

  @override
  String get g11Submit => 'Gửi lần đoán';

  @override
  String get g12Objective =>
      'Nhuộm cả bàn thành một màu trước khi hết nước đi.';

  @override
  String get g12Rule1 => 'Vùng của bạn bắt đầu từ góc trên bên trái.';

  @override
  String get g12Rule2 => 'Chọn một màu để sơn lại cả vùng của bạn.';

  @override
  String get g12Rule3 => 'Các ô màu đó kề vùng sẽ nhập vào vùng của bạn.';

  @override
  String get g12Rule4 =>
      'Ô chỉ nối nhau theo trên, dưới, trái, phải — không nối chéo.';

  @override
  String get g12Tip1 => 'Mỗi ô màu cho biết bạn sẽ chiếm thêm bao nhiêu ô.';

  @override
  String get g12Tip2 =>
      'Lợi nhiều nhất trước mắt chưa chắc là nước tốt nhất về sau.';

  @override
  String get g12PlayBestMove => 'Đi nước tốt nhất';

  @override
  String get g12Claimed => 'Đã chiếm';

  @override
  String g12Flooded(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Phủ kín sau $count nước',
    );
    return '$_temp0';
  }

  @override
  String g12ToSpare(Object count) {
    return 'Còn dư $count.';
  }

  @override
  String g12ClaimedPercent(Object percent) {
    return 'Đã chiếm $percent%.';
  }

  @override
  String get g12CurrentColour => 'Màu hiện tại';

  @override
  String g12Gains(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Thêm $count ô',
    );
    return '$_temp0';
  }

  @override
  String get g13Objective => 'Nối từng cặp chấm cùng màu và phủ kín mọi ô.';

  @override
  String get g13Rule1 => 'Kéo từ một chấm đến chấm cùng cặp để vẽ ống.';

  @override
  String get g13Rule2 =>
      'Các ống không được cắt nhau — vẽ đè lên ống khác sẽ cắt ngắn ống đó.';

  @override
  String get g13Rule3 => 'Kéo ngược dọc theo ống để xóa bớt một phần.';

  @override
  String get g13Rule4 => 'Câu đố chỉ được giải khi mọi ô đều được phủ.';

  @override
  String get g13Tip1 =>
      'Bắt đầu với các chấm ở góc và viền — chúng có ít đường đi hơn.';

  @override
  String get g13Tip2 =>
      'Nếu một ô chỉ một màu tới được thì màu đó phải đi qua.';

  @override
  String get g13ClearAll => 'Xóa toàn bộ ống';

  @override
  String get g13Filled => 'Đã phủ';

  @override
  String get g13Won => 'Đã nối hết các ống';

  @override
  String g13WonDetail(Object count) {
    return 'Bàn được phủ kín bằng $count màu.';
  }

  @override
  String get g13Hint => 'Kéo từ một chấm đến chấm cùng cặp.';

  @override
  String get g14Objective => 'Đẩy mọi thùng vào ô đích đã đánh dấu.';

  @override
  String get g14Rule1 => 'Vuốt hoặc dùng phím mũi tên để đi.';

  @override
  String get g14Rule2 => 'Đi vào thùng sẽ đẩy nó đi một ô.';

  @override
  String get g14Rule3 =>
      'Bạn chỉ có thể đẩy — không kéo được — và mỗi lần một thùng.';

  @override
  String get g14Rule4 =>
      'Thùng bị tường chặn ở hai mặt kề nhau sẽ không bao giờ di chuyển được nữa.';

  @override
  String get g14Tip1 =>
      'Thùng bị đẩy vào góc sẽ kẹt; trò chơi sẽ cảnh báo bạn.';

  @override
  String get g14Tip2 => 'Cứ hoàn tác thoải mái — tính trước hay hơn đoán mò.';

  @override
  String g14Complete(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Qua màn sau $count bước',
    );
    return '$_temp0';
  }

  @override
  String g14Pushes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lần đẩy.',
    );
    return '$_temp0';
  }

  @override
  String get g14Stuck => 'Một thùng bị kẹt ở góc';

  @override
  String get g14StuckDetail => 'Hoàn tác, hoặc chơi lại màn này.';

  @override
  String get g14Boxes => 'Thùng';

  @override
  String get g14Done => 'Vào đích';

  @override
  String get g14Wall => 'tường';

  @override
  String get g14You => 'bạn';

  @override
  String get g14YouOnGoal => 'bạn, trên ô đích';

  @override
  String get g14Box => 'thùng';

  @override
  String get g14BoxOnGoal => 'thùng, trên đích';

  @override
  String get g14Goal => 'đích';

  @override
  String get g14Floor => 'sàn';

  @override
  String get g14LevelFirstSteps => 'Bước đầu tiên';

  @override
  String get g14LevelTwoBoxes => 'Hai thùng';

  @override
  String get g14LevelCornerStore => 'Tiệm góc phố';

  @override
  String get g14LevelSideBySide => 'Kề vai nhau';

  @override
  String get g14LevelCorridor => 'Hành lang';

  @override
  String get g14LevelCrossing => 'Ngã tư';

  @override
  String get g14LevelThreeInARow => 'Ba thùng một hàng';

  @override
  String get g14LevelAroundTheBlock => 'Vòng quanh khu';

  @override
  String get g14LevelPantry => 'Kho đồ ăn';

  @override
  String get g14LevelZigZag => 'Zic zắc';

  @override
  String get g14LevelFourCorners => 'Bốn góc';

  @override
  String get g14LevelWarehouse => 'Nhà kho';

  @override
  String get g15Objective => 'Xoay các ống sao cho mọi ô đều nối với nguồn.';

  @override
  String get g15Rule1 =>
      'Chạm vào ô để xoay một phần tư vòng theo chiều kim đồng hồ.';

  @override
  String get g15Rule2 => 'Nước chảy từ góc trên bên trái.';

  @override
  String get g15Rule3 => 'Ống có nước được tô sáng; ống khô thì mờ.';

  @override
  String get g15Rule4 =>
      'Câu đố được giải khi mọi ô đều có nước và không ống nào bị hở.';

  @override
  String get g15Tip1 => 'Làm lan ra từ nguồn — ô đã có nước thì coi như xong.';

  @override
  String get g15Tip2 => 'Ô ở góc và viền có ít hướng hợp lệ hơn.';

  @override
  String get g15FixTile => 'Sửa đúng một ô';

  @override
  String get g15Turns => 'Lần xoay';

  @override
  String get g15Fed => 'Có nước';

  @override
  String g15Won(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hoàn tất mạng ống sau $count lần xoay',
    );
    return '$_temp0';
  }

  @override
  String get g15Hint => 'Chạm vào ô để xoay.';

  @override
  String g15Tile(Object sides, Object state) {
    return 'hở $sides, $state';
  }

  @override
  String g15SourceTile(Object sides, Object state) {
    return 'nguồn, hở $sides, $state';
  }

  @override
  String get g15Flowing => 'có nước';

  @override
  String get g15Dry => 'khô';

  @override
  String get g16Objective => 'Lặp lại chuỗi màu. Mỗi vòng chuỗi dài thêm một.';

  @override
  String get g16Rule1 => 'Quan sát các nút sáng lên theo thứ tự.';

  @override
  String get g16Rule2 => 'Chạm lại đúng thứ tự đó.';

  @override
  String get g16Rule3 => 'Chạm sai một nút là hết lượt.';

  @override
  String get g16Rule4 => 'Cứ năm vòng chuỗi lại chạy nhanh hơn.';

  @override
  String get g16Tip1 => 'Đọc to tên màu — âm thanh dễ nhớ hơn hình ảnh.';

  @override
  String get g16Tip2 =>
      'Chia chuỗi dài thành từng cặp thay vì học thuộc cả danh sách.';

  @override
  String get g16PressStart => 'Nhấn Bắt đầu để chơi';

  @override
  String get g16Watch => 'Hãy xem chuỗi màu…';

  @override
  String g16YourTurn(Object count) {
    return 'Lượt bạn — còn $count';
  }

  @override
  String g16Reached(Object level) {
    return 'Bạn đã đạt màn $level';
  }

  @override
  String g16Lit(Object color) {
    return '$color, đang sáng';
  }

  @override
  String get g17Objective =>
      'Tìm hết các cặp giống nhau với càng ít nước đi càng tốt.';

  @override
  String get g17Rule1 => 'Chạm vào thẻ để lật ngửa.';

  @override
  String get g17Rule2 => 'Lật hai thẻ: nếu giống nhau thì để ngửa.';

  @override
  String get g17Rule3 => 'Nếu không giống, cả hai úp lại.';

  @override
  String get g17Rule4 => 'Một nước đi là một lần lật một cặp thẻ.';

  @override
  String get g17Tip1 => 'Làm từng góc một — nhớ vị trí dễ hơn nhớ hình.';

  @override
  String get g17Tip2 => 'Khi lật thẻ mới, hãy gọi tên hình và vị trí của nó.';

  @override
  String g17Won(num count, Object time) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tìm đủ cặp sau $count nước · $time',
    );
    return '$_temp0';
  }

  @override
  String get g17NewDeal => 'Chia thẻ mới';

  @override
  String get g17Hint => 'Chạm vào hai thẻ để tìm một cặp.';

  @override
  String get g17Matched => 'đã ghép';

  @override
  String get g17FaceUp => 'đang ngửa';

  @override
  String get g17FaceDown => 'đang úp';

  @override
  String g17Card(Object number, Object state) {
    return 'Thẻ $number, $state';
  }

  @override
  String g17CardSymbol(Object number, Object state, Object symbol) {
    return 'Thẻ $number, $state, hình $symbol';
  }

  @override
  String get g18Objective =>
      'Đánh chìm cả năm tàu địch trước khi máy đánh chìm tàu của bạn.';

  @override
  String get g18Rule1 => 'Chạm vào một ô trên lưới địch để bắn.';

  @override
  String get g18Rule2 => 'Ô đỏ là trúng, chấm nhạt là trượt.';

  @override
  String get g18Rule3 => 'Các tàu dài 5, 4, 3, 3 và 2 ô.';

  @override
  String get g18Rule4 =>
      'Máy bắn trả sau mỗi phát của bạn. Chọn độ chính xác của máy trong menu: Dễ bắn ngẫu nhiên, Thường lùng quanh chỗ trúng, Khó nhắm vào nơi tàu bạn còn có thể ở.';

  @override
  String get g18Tip1 => 'Bắn theo lưới chéo — không tàu nào trốn được.';

  @override
  String get g18Tip2 =>
      'Khi đã trúng, dò dọc theo hàng và cột để tìm phần còn lại.';

  @override
  String get g18FirstShot => 'Bắn phát đầu tiên đi.';

  @override
  String get g18YouSank => 'Bạn đã đánh chìm một tàu địch!';

  @override
  String get g18Hit => 'Trúng đích!';

  @override
  String get g18Miss => 'Trượt rồi.';

  @override
  String g18TheySank(Object event) {
    return '$event Địch đánh chìm một tàu của bạn.';
  }

  @override
  String get g18Opponent => 'Đối thủ';

  @override
  String get g18AiEasy => 'Dễ — bắn ngẫu nhiên';

  @override
  String get g18AiNormal => 'Thường — lùng sau khi trúng';

  @override
  String get g18AiHard => 'Khó — nhắm nơi tàu vừa khít';

  @override
  String get g18Shots => 'Phát bắn';

  @override
  String get g18Enemy => 'Địch';

  @override
  String get g18Yours => 'Của bạn';

  @override
  String g18Won(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tiêu diệt hạm đội địch sau $count phát',
    );
    return '$_temp0';
  }

  @override
  String get g18Lost => 'Hạm đội của bạn đã chìm';

  @override
  String get g18NewBattle => 'Trận mới';

  @override
  String get g18EnemyWaters => 'Vùng biển địch';

  @override
  String get g18TapToFire => 'Chạm để bắn';

  @override
  String get g18YourFleet => 'Hạm đội bạn';

  @override
  String get g18IncomingFire => 'Địch đang bắn';

  @override
  String get g18HitCell => 'trúng';

  @override
  String g18HitSunk(Object ship) {
    return 'trúng, $ship đã chìm';
  }

  @override
  String get g18MissCell => 'trượt';

  @override
  String get g18Unknown => 'chưa rõ';

  @override
  String get g18Carrier => 'Tàu sân bay';

  @override
  String get g18Battleship => 'Thiết giáp hạm';

  @override
  String get g18Cruiser => 'Tuần dương hạm';

  @override
  String get g18Submarine => 'Tàu ngầm';

  @override
  String get g18Destroyer => 'Khu trục hạm';

  @override
  String get g19Objective => 'Đoán từ ẩn, mỗi lần một chữ cái.';

  @override
  String get g19Rule1 => 'Chạm vào một chữ cái để đoán.';

  @override
  String get g19Rule2 => 'Chữ đoán đúng hiện ra ở mọi vị trí của nó.';

  @override
  String get g19Rule3 => 'Mỗi chữ sai vẽ thêm một phần của hình người.';

  @override
  String get g19Rule4 => 'Đoán sai sáu lần là thua ván.';

  @override
  String get g19Tip1 => 'Bắt đầu với nguyên âm — từ nào cũng có ít nhất một.';

  @override
  String get g19Tip2 =>
      'Chủ đề là một gợi ý thật sự; dùng nó để thu hẹp phạm vi.';

  @override
  String get g19WordLength => 'Độ dài của từ';

  @override
  String get g19AnyLength => 'Độ dài bất kỳ';

  @override
  String get g19Easy => 'Dễ — từ 8 chữ cái trở lên';

  @override
  String get g19Medium => 'Vừa — 7 chữ cái';

  @override
  String get g19Hard => 'Khó — 6 chữ cái trở xuống';

  @override
  String get g19Lives => 'Mạng';

  @override
  String g19YouGot(Object word) {
    return 'Bạn đã đoán được \"$word\"';
  }

  @override
  String g19WordWas(Object word) {
    return 'Từ đó là \"$word\"';
  }

  @override
  String get g19NextWord => 'Từ tiếp theo';

  @override
  String g19WordLabel(Object letters) {
    return 'Từ: $letters';
  }

  @override
  String get g19Blank => 'trống';

  @override
  String get g19NotTried => 'chưa đoán';

  @override
  String get g19Correct => 'đúng';

  @override
  String get g19Wrong => 'sai';

  @override
  String g19WrongGuesses(Object count, Object max) {
    return '$count/$max lần đoán sai';
  }

  @override
  String get g19TopicAnimals => 'Con vật';

  @override
  String get g19TopicFood => 'Đồ ăn và thức uống';

  @override
  String get g19TopicPlaces => 'Địa lý';

  @override
  String get g19TopicScience => 'Khoa học';

  @override
  String get g19TopicSport => 'Thể thao và trò chơi';

  @override
  String get g19TopicArt => 'Âm nhạc, mỹ thuật';

  @override
  String get g19TopicEveryday => 'Đời thường';

  @override
  String get g20Objective => 'Tìm hết các từ ẩn trong bảng chữ cái.';

  @override
  String get g20Rule1 =>
      'Từ có thể chạy theo mọi hướng, kể cả ngược và chéo — trừ mức Dễ, chỉ chạy từ trái sang phải hoặc từ trên xuống.';

  @override
  String get g20Rule2 =>
      'Chọn Dễ (10×10), Thường (12×12) hoặc Khó (14×14) trong menu.';

  @override
  String get g20Rule3 => 'Kéo từ chữ đầu đến chữ cuối để chọn từ.';

  @override
  String get g20Rule4 => 'Từ đã tìm được tô nổi và gạch khỏi danh sách.';

  @override
  String get g20Rule5 => 'Câu đố hoàn thành khi tìm đủ mọi từ.';

  @override
  String get g20Tip1 =>
      'Dò các chữ cái hiếm trước — chúng thu hẹp phạm vi rất nhanh.';

  @override
  String get g20Tip2 => 'Nhớ kiểm tra đường chéo; chúng dễ bị bỏ sót nhất.';

  @override
  String g20LevelOption(Object level, Object size, Object count) {
    return '$level — $size×$size, $count từ';
  }

  @override
  String g20LevelOptionForwards(Object level, Object size, Object count) {
    return '$level — $size×$size, $count từ, chỉ xuôi';
  }

  @override
  String g20Won(Object time) {
    return 'Tìm đủ mọi từ trong $time';
  }

  @override
  String g20LetterFound(Object letter) {
    return '$letter, đã tìm';
  }

  @override
  String get commonConflict => 'xung đột';

  @override
  String commonDigit(Object digit) {
    return 'Chữ số $digit';
  }

  @override
  String get commonNewBoard => 'Bàn mới';

  @override
  String get commonNeeded => 'Cần';

  @override
  String get commonFilled => 'Đã tô';

  @override
  String get commonUndecided => 'chưa rõ';

  @override
  String get commonCrossed => 'đã gạch';

  @override
  String get commonTarget => 'Đích';

  @override
  String get g22Objective =>
      'Trượt các ô cho đến khi xếp từ 1 đến 8, ô trống ở cuối.';

  @override
  String get g22Rule1 => 'Chạm vào ô cạnh ô trống để trượt nó vào.';

  @override
  String get g22Rule2 => 'Các ô xa hơn trên cùng hàng hoặc cột trượt cả nhóm.';

  @override
  String get g22Rule3 => 'Mọi bàn được chia đều giải được.';

  @override
  String get g22Tip1 =>
      'Hoàn thành hàng trên cùng trước, rồi cột trái — phần còn lại là câu đố 2×2.';

  @override
  String get g22Tip2 =>
      'Mức mục tiêu cho biết số nước ít nhất có thể từ bàn ban đầu.';

  @override
  String get g22Perfect => 'Hoàn hảo — giải với số nước ít nhất có thể';

  @override
  String g22Solved(num count, Object best) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Giải xong sau $count nước (ít nhất có thể là $best)',
    );
    return '$_temp0';
  }

  @override
  String get g22Hint => 'Chạm vào ô cạnh ô trống để trượt nó.';

  @override
  String get g22Gap => 'Ô trống';

  @override
  String g22Tile(Object value, Object row, Object col) {
    return 'Ô $value, hàng $row, cột $col';
  }

  @override
  String get g22InPlace => 'đúng chỗ';

  @override
  String get g22CanMove => 'di chuyển được';

  @override
  String get g23Objective =>
      'Điền mọi ô trắng bằng số 1–9 sao cho mỗi dãy cộng lại bằng gợi ý.';

  @override
  String get g23Rule1 =>
      'Gợi ý phía trên đường chéo là tổng của dãy bên phải nó.';

  @override
  String get g23Rule2 =>
      'Gợi ý phía dưới đường chéo là tổng của dãy bên dưới nó.';

  @override
  String get g23Rule3 => 'Không được lặp chữ số trong cùng một dãy.';

  @override
  String get g23Rule4 => 'Chạm vào ô, rồi chạm vào chữ số để điền.';

  @override
  String get g23Tip1 =>
      'Dãy ngắn có tổng cực trị là chỗ mở đầu: 3 trên hai ô chỉ có thể là 1 và 2.';

  @override
  String get g23Tip2 =>
      'Ô chung của hai dãy bị ràng buộc hai lần — bắt đầu từ đó.';

  @override
  String get g23Reveal => 'Xem đáp án';

  @override
  String get g23Boards => 'Số bàn';

  @override
  String get g23Won => 'Mọi dãy đều đúng tổng';

  @override
  String get g23Block => 'Ô chặn';

  @override
  String g23Clue(Object parts) {
    return 'Gợi ý: $parts';
  }

  @override
  String g23ClueDown(Object sum) {
    return 'dọc $sum';
  }

  @override
  String g23ClueAcross(Object sum) {
    return 'ngang $sum';
  }

  @override
  String get g24Objective =>
      'Tô các ô sao cho không số nào lặp lại trong hàng hoặc cột.';

  @override
  String get g24Rule1 =>
      'Chạm một lần để tô, lần nữa để khoanh, lần nữa để xóa.';

  @override
  String get g24Rule2 => 'Hai ô đã tô không bao giờ được chung cạnh.';

  @override
  String get g24Rule3 => 'Mọi ô chưa tô phải liền thành một vùng.';

  @override
  String get g24Rule4 => 'Chỉ số bị lặp mới đáng để tô.';

  @override
  String get g24Tip1 =>
      'Ba số giống nhau liên tiếp thì số ở giữa được giữ lại.';

  @override
  String get g24Tip2 =>
      'Khoanh tròn là ghi chú cho bạn — dùng cho ô đã chắc phải giữ.';

  @override
  String get g24Repeats => 'Vẫn còn số lặp trong hàng hoặc cột.';

  @override
  String get g24Touching => 'Có hai ô đã tô kề nhau.';

  @override
  String get g24NotRepeat => 'Một ô đã tô không phải là số lặp.';

  @override
  String get g24Split => 'Các ô chưa tô bị chia thành nhiều vùng rời nhau.';

  @override
  String get g24ShadeOne => 'Tô đúng một ô';

  @override
  String get g24Shaded => 'Đã tô';

  @override
  String get g24Won => 'Mọi hàng và cột đều sạch';

  @override
  String get g24Hint => 'Chạm vào ô để tô.';

  @override
  String get commonShaded => 'tô đậm';

  @override
  String get g24CircledState => 'đã khoanh';

  @override
  String get g25Objective =>
      'Tô lưới sao cho mỗi số nằm trên một đảo đúng kích thước đó, phần còn lại là một biển liền.';

  @override
  String get g25Rule1 =>
      'Chạm vào ô để đổi lần lượt: trống → biển → đảo → trống.';

  @override
  String get g25Rule2 => 'Mỗi đảo chứa đúng một số, bằng kích thước của nó.';

  @override
  String get g25Rule3 => 'Các đảo không bao giờ kề cạnh nhau.';

  @override
  String get g25Rule4 => 'Biển liền một khối và không có khối 2×2 nào.';

  @override
  String get g25Tip1 =>
      'Ô nằm giữa hai số phải là biển — nó không thể thuộc cả hai.';

  @override
  String get g25Tip2 => 'Bắt đầu với số 1: mọi ô kề số 1 đều là biển.';

  @override
  String get g25Pool => 'Có khối 2×2 toàn biển.';

  @override
  String get g25SeaSplit => 'Biển bị chia thành nhiều phần rời.';

  @override
  String get g25BadIsland => 'Có đảo sai kích thước.';

  @override
  String g25Undecided(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Còn $count ô chưa xác định.',
    );
    return '$_temp0';
  }

  @override
  String get g25PaintOne => 'Tô đúng một ô';

  @override
  String get g25Sea => 'Biển';

  @override
  String get g25Left => 'Còn lại';

  @override
  String get g25Won => 'Mọi đảo đều đúng kích thước';

  @override
  String g25IslandOf(Object size) {
    return 'đảo cỡ $size';
  }

  @override
  String get g25SeaState => 'biển';

  @override
  String get g25IslandState => 'đảo';

  @override
  String get g26Objective => 'Vẽ một vòng kín duy nhất dọc theo các chấm.';

  @override
  String get g26Rule1 =>
      'Chạm giữa hai chấm để đổi: trống → đường → dấu chéo → trống.';

  @override
  String get g26Rule2 =>
      'Con số cho biết vòng dùng bao nhiêu trong bốn cạnh của ô đó.';

  @override
  String get g26Rule3 => 'Vòng không bao giờ rẽ nhánh hay tự cắt.';

  @override
  String get g26Rule4 =>
      'Mọi đường phải tạo thành một vòng, không phải nhiều vòng.';

  @override
  String get g26Tip1 =>
      'Số 0 nghĩa là không cạnh nào được dùng — gạch ngay cả bốn.';

  @override
  String get g26Tip2 =>
      'Dấu chéo hữu ích như đường vẽ: loại một cạnh sẽ thu hẹp phần còn lại.';

  @override
  String get g26Start => 'Chạm giữa hai chấm để vẽ đường.';

  @override
  String get g26Branch => 'Có chấm nối hơn hai đường.';

  @override
  String get g26WrongClue => 'Có số không khớp với số cạnh.';

  @override
  String get g26LooseEnd => 'Đường còn đầu bị hở.';

  @override
  String get g26TwoLoops => 'Đang có hơn một vòng.';

  @override
  String get g26DrawOne => 'Vẽ một đường';

  @override
  String get g26Lines => 'Đường';

  @override
  String get g26Won => 'Một vòng gọn gàng';

  @override
  String g26EdgeAcross(Object row, Object col, Object state) {
    return 'Cạnh ngang từ hàng $row, cột $col, $state';
  }

  @override
  String g26EdgeDown(Object row, Object col, Object state) {
    return 'Cạnh dọc từ hàng $row, cột $col, $state';
  }

  @override
  String get commonBlank => 'trống';

  @override
  String get g26Line => 'đường';

  @override
  String get g27Objective =>
      'Chiếu sáng mọi ô trắng mà không để hai bóng đèn chiếu vào nhau.';

  @override
  String get g27Rule1 =>
      'Chạm vào ô trắng để đổi: trống → bóng đèn → dấu chéo → trống.';

  @override
  String get g27Rule2 =>
      'Bóng đèn chiếu sáng ô của nó và dọc theo hàng, cột cho đến khi gặp tường.';

  @override
  String get g27Rule3 => 'Không bóng đèn nào được chiếu vào bóng đèn khác.';

  @override
  String get g27Rule4 => 'Tường có số phải kề đúng bấy nhiêu bóng đèn.';

  @override
  String get g27Tip1 => 'Số 0 loại cả bốn ô bên cạnh — gạch chúng ngay.';

  @override
  String get g27Tip2 => 'Số 4 lấp cả bốn ô; số 3 ở góc cũng gần như chắc chắn.';

  @override
  String get g27SeeEachOther => 'Có hai bóng đèn đang chiếu vào nhau.';

  @override
  String get g27WrongClue => 'Có tường số sai số bóng đèn.';

  @override
  String g27Dark(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Còn $count ô tối.',
    );
    return '$_temp0';
  }

  @override
  String get g27PlaceOne => 'Đặt một bóng đèn';

  @override
  String get g27Bulbs => 'Bóng đèn';

  @override
  String get g27DarkPill => 'Ô tối';

  @override
  String get g27Won => 'Mọi ô đều sáng';

  @override
  String get commonWall => 'tường';

  @override
  String g27WallNeeding(Object count) {
    return 'tường cần $count';
  }

  @override
  String get g27Lit => 'sáng';

  @override
  String get g27DarkState => 'tối';

  @override
  String get g27Bulb => 'bóng đèn';

  @override
  String get g28Objective =>
      'Dựng một lều cạnh mỗi cây, khớp với số của hàng và cột.';

  @override
  String get g28Rule1 => 'Chạm vào ô để đổi: trống → lều → cỏ → trống.';

  @override
  String get g28Rule2 =>
      'Mỗi lều đi cặp với một cây ngay trên, dưới, trái hoặc phải.';

  @override
  String get g28Rule3 => 'Không hai lều nào được chạm nhau, kể cả ở góc.';

  @override
  String get g28Rule4 => 'Các số cho biết hàng hoặc cột đó có bao nhiêu lều.';

  @override
  String get g28Tip1 => 'Hàng hoặc cột ghi 0 có thể phủ cỏ ngay.';

  @override
  String get g28Tip2 =>
      'Cây chỉ còn một ô trống bên cạnh thì lều phải dựng ở đó.';

  @override
  String get g28Touching => 'Có hai lều chạm nhau.';

  @override
  String get g28NoPairing => 'Lều và cây chưa ghép được thành cặp.';

  @override
  String get g28WrongCount => 'Số lều của hàng hoặc cột chưa khớp.';

  @override
  String g28Left(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Còn $count lều cần dựng.',
    );
    return '$_temp0';
  }

  @override
  String get g28PitchOne => 'Dựng một lều';

  @override
  String get g28Tents => 'Lều';

  @override
  String get g28Trees => 'Cây';

  @override
  String get g28Won => 'Cây nào cũng có lều';

  @override
  String g28ColumnNeeds(num count, Object column) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cột $column cần $count lều',
    );
    return '$_temp0';
  }

  @override
  String g28RowNeeds(num count, Object row) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hàng $row cần $count lều',
    );
    return '$_temp0';
  }

  @override
  String get g28Tree => 'cây';

  @override
  String get g28Tent => 'lều';

  @override
  String get g28Grass => 'cỏ';

  @override
  String get g29Objective => 'Tô các ô sao cho mọi hàng và cột khớp với gợi ý.';

  @override
  String get g29Rule1 => 'Chạm vào ô để đổi: chưa rõ → tô → đục bỏ → chưa rõ.';

  @override
  String get g29Rule2 =>
      'Gợi ý liệt kê độ dài các đoạn ô tô trên đường đó, theo thứ tự.';

  @override
  String get g29Rule3 => 'Các đoạn cách nhau ít nhất một ô đục bỏ.';

  @override
  String get g29Rule4 => 'Hình được tìm ra khi mọi hàng và cột đều đúng.';

  @override
  String get g29Tip1 => 'Gợi ý bằng độ dài đường thì tô cả đường.';

  @override
  String get g29Tip2 =>
      'Đục bỏ một ô cũng hữu ích như tô — nó tách các đoạn ra.';

  @override
  String get g29SettleOne => 'Xác định một ô';

  @override
  String get g29Lines => 'Đường';

  @override
  String get g29Won => 'Hình đã đọc đúng';

  @override
  String get g29NewShape => 'Hình mới';

  @override
  String g29ToMatch(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Còn $count đường chưa khớp.',
    );
    return '$_temp0';
  }

  @override
  String g29ColumnClue(Object column, Object runs) {
    return 'Cột $column, gợi ý $runs';
  }

  @override
  String g29RowClue(Object row, Object runs) {
    return 'Hàng $row, gợi ý $runs';
  }

  @override
  String get g29Zero => '0';

  @override
  String get g29FilledState => 'đã tô';

  @override
  String get g29Carved => 'đã đục bỏ';

  @override
  String get g30Objective =>
      'Điền lưới sao cho mỗi hàng, cột chứa mỗi chữ số một lần và mỗi lồng đạt đúng kết quả.';

  @override
  String get g30Rule1 => 'Chạm vào ô, rồi chạm vào chữ số để điền.';

  @override
  String get g30Rule2 =>
      'Lồng là nhóm ô viền đậm; nhãn cho biết kết quả và phép tính.';

  @override
  String get g30Rule3 => 'Phép trừ và chia tính theo thứ tự nào cũng được.';

  @override
  String get g30Rule4 => 'Lồng chỉ ghi một số thì chứa đúng chữ số đó.';

  @override
  String get g30Tip1 => 'Lồng một ô là quà tặng — điền chúng trước.';

  @override
  String get g30Tip2 => 'Lồng hai ô có tích lớn thường ít phương án.';

  @override
  String get g30FillOne => 'Điền một ô';

  @override
  String get g30Cages => 'Lồng';

  @override
  String get g30Won => 'Mọi lồng đều đúng';

  @override
  String g30Holds(Object target) {
    return 'Ô này chứa $target.';
  }

  @override
  String g30Makes(Object target, Object count) {
    return 'Lồng này tạo ra $target từ $count ô.';
  }

  @override
  String g30CageAnchor(Object label) {
    return 'lồng $label';
  }

  @override
  String get commonCpu => 'Máy';

  @override
  String get commonComputerWins => 'Máy thắng.';

  @override
  String get commonComputerThinking => 'Máy đang nghĩ…';

  @override
  String get commonDraw => 'Hòa.';

  @override
  String get commonYourTurnBlack => 'Lượt bạn — bạn cầm quân đen.';

  @override
  String get commonWinningLine => 'hàng thắng';

  @override
  String get commonSelected => 'đã chọn';

  @override
  String get commonCanMoveHere => 'đi được tới đây';

  @override
  String get commonPuzzle => 'Câu đố';

  @override
  String get g31Objective =>
      'Tìm chữ số ứng với mỗi chữ cái để phép tính đúng.';

  @override
  String get g31Rule1 => 'Chạm vào chữ cái, rồi chạm vào chữ số để gán.';

  @override
  String get g31Rule2 => 'Mỗi chữ cái ứng với một chữ số khác nhau.';

  @override
  String get g31Rule3 => 'Không từ nào được bắt đầu bằng số 0.';

  @override
  String get g31Rule4 => 'Câu đố hoàn thành khi phép cộng đúng.';

  @override
  String get g31Tip1 => 'Chữ đầu của đáp án dài hơn gần như luôn là 1.';

  @override
  String get g31Tip2 =>
      'Giải cột ngoài cùng bên phải trước — nó không có số nhớ.';

  @override
  String get g31ChoosePuzzle => 'Chọn câu đố';

  @override
  String get g31RevealLetter => 'Mở một chữ cái';

  @override
  String get g31Letters => 'Chữ cái';

  @override
  String g31Solved(Object puzzle) {
    return '$puzzle — đã giải';
  }

  @override
  String g31PuzzleLabel(Object puzzle) {
    return 'Câu đố: $puzzle';
  }

  @override
  String get g31AssignAll => 'Gán hết các chữ cái để kiểm tra tổng.';

  @override
  String g31Correct(Object total) {
    return '$total — đúng';
  }

  @override
  String g31Wrong(Object total, Object target) {
    return '$total, nhưng đáp án là $target';
  }

  @override
  String g31Letter(Object letter) {
    return 'Chữ $letter';
  }

  @override
  String get g31Unassigned => 'chưa gán';

  @override
  String get g31InUse => 'đã dùng';

  @override
  String get g32Objective =>
      'Xếp các số sao cho mọi hàng, cột và cả hai đường chéo có cùng một tổng.';

  @override
  String get g32Rule1 => 'Chạm vào ô, rồi chạm vào số để đặt.';

  @override
  String get g32Rule2 => 'Mỗi số được dùng đúng một lần.';

  @override
  String get g32Rule3 => 'Ô tối là số cho sẵn và không di chuyển được.';

  @override
  String get g32Rule4 => 'Số đã có trên bàn sẽ chuyển chỗ khi bạn đặt lại nó.';

  @override
  String get g32Tip1 => 'Ô giữa của ma phương 3×3 luôn là số ở giữa, số 5.';

  @override
  String get g32Tip2 => 'Đường đã đầy mà sai tổng sẽ hiện màu đỏ.';

  @override
  String g32LevelOption(Object rows, Object cols, Object total) {
    return '$rows×$cols · tổng $total';
  }

  @override
  String get g32FillOne => 'Điền đúng một ô';

  @override
  String get commonPlaced => 'Đã đặt';

  @override
  String get g32Lines => 'Đường';

  @override
  String g32Won(Object total) {
    return 'Mọi đường đều có tổng $total';
  }

  @override
  String g32MustSum(Object total) {
    return 'Mọi đường phải có tổng $total.';
  }

  @override
  String get g32Given => 'cho sẵn';

  @override
  String get g32LineWrong => 'đường sai';

  @override
  String g32Number(Object number) {
    return 'Số $number';
  }

  @override
  String get g32PlacedState => 'đã đặt';

  @override
  String get g33Objective => 'Tìm đầu ra của mạch với các đầu vào được cho.';

  @override
  String get g33Rule1 => 'Mỗi vòng cho các bit đầu vào. Dò chúng qua các cổng.';

  @override
  String get g33Rule2 => 'Sau đó đoán đầu ra: chạm 0 hoặc 1.';

  @override
  String get g33Rule3 =>
      'Khi bạn trả lời, dây sáng lên và cho thấy kết quả thật.';

  @override
  String g33Rule4(Object count) {
    return 'Trả lời đúng liên tiếp tạo thành chuỗi. Sau $count mạch thiết kế sẵn là Mạch ngẫu nhiên: mỗi vòng một mạch mới.';
  }

  @override
  String get g33Tip1 =>
      'Làm từ trên xuống, ghi lại giá trị từng dây khi đi qua.';

  @override
  String get g33Tip2 => 'NAND và NOR chỉ là AND và OR với kết quả đảo ngược.';

  @override
  String get g33ChooseCircuit => 'Chọn mạch';

  @override
  String get g33RandomOption => 'Mạch ngẫu nhiên (mỗi vòng một mạch)';

  @override
  String get g33RandomCircuit => 'Mạch ngẫu nhiên';

  @override
  String g33HalfAdder(Object formula) {
    return 'Số nhớ bộ cộng bán phần: $formula';
  }

  @override
  String get g33Majority => 'Đa số: từ hai đầu vào trở lên bằng 1';

  @override
  String g33Correct(Object value) {
    return 'Đúng — đầu ra là $value';
  }

  @override
  String g33WrongOutput(Object value, Object guess) {
    return 'Đầu ra là $value, không phải $guess';
  }

  @override
  String get g33NextCircuit => 'Mạch tiếp theo';

  @override
  String g33Depth(num count, Object depth) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Độ sâu $depth · $count cổng',
    );
    return '$_temp0';
  }

  @override
  String get g33Another => 'Mạch khác';

  @override
  String get g33NewInputs => 'Đầu vào mới, mạch cũ';

  @override
  String g33Input(Object name, Object value) {
    return 'Đầu vào $name, $value';
  }

  @override
  String g33Step(Object wire, Object gate, Object inputs) {
    return '$wire: $gate của $inputs';
  }

  @override
  String g33TwoInputs(Object a, Object b) {
    return '$a và $b';
  }

  @override
  String get g33Question => 'Mạch cho đầu ra gì?';

  @override
  String g33Answer(Object value) {
    return 'Trả lời $value';
  }

  @override
  String get g33HintAnd => 'Đầu ra là 1 chỉ khi cả hai đầu vào đều là 1.';

  @override
  String get g33HintOr => 'Đầu ra là 1 khi ít nhất một đầu vào là 1.';

  @override
  String get g33HintNot => 'Đầu ra là nghịch đảo của A. B không được nối.';

  @override
  String get g33HintXor => 'Đầu ra là 1 khi hai đầu vào khác nhau.';

  @override
  String get g33HintNand => 'Đầu ra là 0 chỉ khi cả hai đầu vào đều là 1.';

  @override
  String get g33HintAndOr => 'AND hai cái đầu, rồi OR kết quả với C.';

  @override
  String get g33HintAndBOrC => 'OR hai cái cuối, rồi AND kết quả với A.';

  @override
  String get g33HintNotXor => 'Đảo A trước, rồi XOR kết quả với B.';

  @override
  String get g33HintXorNotC => 'A và B phải khác nhau, và C phải là 0.';

  @override
  String get g33HintNor => 'NOR là 1 chỉ khi cả hai đầu vào đều là 0.';

  @override
  String get g33HintHalfAdder =>
      'A phải là 1, và đúng một trong B hoặc C là 1.';

  @override
  String get g33HintMajority =>
      'Đầu ra là 1 khi ít nhất hai trong ba đầu vào là 1.';

  @override
  String get g33HintRandom => 'Làm từng cổng một, ghi lại giá trị từng dây.';

  @override
  String get g34Objective =>
      'Bốc vật từ các đống. Người bốc cái cuối cùng thắng hay thua tùy luật bạn chọn.';

  @override
  String get g34Rule1 =>
      'Đến lượt, bốc bao nhiêu vật tùy ý từ một đống duy nhất.';

  @override
  String get g34Rule2 => 'Bạn phải bốc ít nhất một vật.';

  @override
  String get g34Rule3 =>
      'Máy chơi Nim hoàn hảo — không bao giờ bỏ lỡ cơ hội thắng.';

  @override
  String get g34Rule4 =>
      'Đổi giữa “bốc cuối thắng” và “bốc cuối thua” trong menu.';

  @override
  String get g34Tip1 =>
      'Bạn đang ở thế thua khi XOR số vật của mọi đống bằng 0.';

  @override
  String get g34Tip2 =>
      'Hãy trả cho máy một thế cân bằng thay vì bốc thật nhiều.';

  @override
  String g34TakeFrom(Object pile) {
    return 'Bốc từ đống $pile.';
  }

  @override
  String g34ComputerTook(Object count, Object pile) {
    return 'Máy bốc $count từ đống $pile.';
  }

  @override
  String get g34TapPile => 'Chạm vào một đống để bốc.';

  @override
  String get g34ScoringRule => 'Luật thắng';

  @override
  String get g34Left => 'Còn lại';

  @override
  String get g34WonBanner => 'Bạn đã thắng đối thủ hoàn hảo';

  @override
  String get g34LostNormal => 'Máy đã bốc vật cuối cùng';

  @override
  String get g34LostMisere => 'Bạn phải bốc vật cuối cùng';

  @override
  String g34Pile(num count, Object pile) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đống $pile, $count vật',
    );
    return '$_temp0';
  }

  @override
  String g34Take(Object count) {
    return 'Bốc $count';
  }

  @override
  String get g34RuleNormal => 'Bốc cuối thắng';

  @override
  String get g34RuleNormalDesc => 'Bốc vật cuối cùng để thắng.';

  @override
  String get g34RuleMisere => 'Bốc cuối thua';

  @override
  String get g34RuleMisereDesc => 'Ai buộc phải bốc vật cuối cùng thì thua.';

  @override
  String get g35Objective => 'Khép được nhiều ô hơn máy.';

  @override
  String get g35Rule1 => 'Chạm giữa hai chấm để vẽ cạnh gần ngón tay nhất.';

  @override
  String get g35Rule2 =>
      'Vẽ cạnh thứ tư của một ô là chiếm ô đó — và bạn đi tiếp.';

  @override
  String get g35Rule3 => 'Ván kết thúc khi mọi cạnh đã được vẽ.';

  @override
  String get g35Rule4 => 'Ai nhiều ô hơn thì thắng.';

  @override
  String get g35Tip1 =>
      'Tránh vẽ cạnh thứ ba của một ô: bạn sẽ dâng ô đó cho đối thủ.';

  @override
  String get g35Tip2 => 'Về cuối, hãy mở chuỗi ngắn nhất để mất ít ô nhất.';

  @override
  String get g35YourTurn => 'Lượt bạn — chạm giữa hai chấm.';

  @override
  String g35Level(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đang hòa, mỗi bên $count ô',
    );
    return '$_temp0';
  }

  @override
  String g35EdgeAcross(Object row, Object col) {
    return 'Cạnh ngang từ hàng $row, cột $col';
  }

  @override
  String g35EdgeDown(Object row, Object col) {
    return 'Cạnh dọc từ hàng $row, cột $col';
  }

  @override
  String get g35Drawn => 'đã vẽ';

  @override
  String get g35Open => 'còn trống';

  @override
  String get g36Objective => 'Xếp các ký hiệu của bạn thành hàng trước máy.';

  @override
  String get g36Rule1 => 'Bạn là X và luôn đi trước.';

  @override
  String get g36Rule2 => 'Chạm vào ô trống để đánh dấu.';

  @override
  String get g36Rule3 =>
      'Kiểu cổ điển cần ba thẳng hàng; Gomoku cần bốn trên bàn 5×5.';

  @override
  String get g36Rule4 => 'Hàng có thể ngang, dọc hoặc chéo.';

  @override
  String get g36Tip1 =>
      'Ở bàn 3×3 máy chơi hoàn hảo — bạn chỉ có thể ép hòa là tốt nhất.';

  @override
  String get g36Tip2 => 'Ở bàn 3×3, chiếm ô giữa trước là khai cuộc mạnh nhất.';

  @override
  String get g36YourTurn => 'Lượt bạn — bạn là X.';

  @override
  String get g36Variant => 'Biến thể';

  @override
  String get g36WinDrawLoss => 'T/H/B';

  @override
  String get g36DrawBanner => 'Không ai xếp được hàng';

  @override
  String get g36Won => 'Bạn đã về trước';

  @override
  String get g36Lost => 'Máy đã về trước';

  @override
  String get g36Gomoku => 'Caro 5×5';

  @override
  String get g37Objective => 'Xếp năm quân của bạn thẳng hàng trước máy.';

  @override
  String get g37Rule1 => 'Bạn cầm quân đen (●) và luôn đi trước.';

  @override
  String get g37Rule2 => 'Chạm vào giao điểm để đặt quân.';

  @override
  String get g37Rule3 => 'Hàng năm quân có thể ngang, dọc hoặc chéo.';

  @override
  String get g37Rule4 => 'Quân không bao giờ bị ăn hay bị bỏ.';

  @override
  String get g37Tip1 =>
      'Ba quân mở — hai đầu còn trống — sẽ thành bốn không thể chặn nếu bị phớt lờ.';

  @override
  String get g37Tip2 =>
      'Để ý cả hai đầu mỗi hàng bạn xây; hàng bị chặn hai đầu không bao giờ đạt năm.';

  @override
  String get g37Tip3 =>
      'Hoàn tác sẽ rút lại cả nước của bạn lẫn nước đáp của máy.';

  @override
  String get g37Full => 'Bàn đã đầy — hòa.';

  @override
  String get g37WinLoss => 'T/B';

  @override
  String get g37DrawBanner => 'Không bên nào xếp được năm';

  @override
  String get g37Won => 'Năm quân thẳng hàng';

  @override
  String get g37Lost => 'Máy đã xếp được năm trước';

  @override
  String get g37BlackStone => 'quân đen';

  @override
  String get g37WhiteStone => 'quân trắng';

  @override
  String get g38Objective => 'Kết thúc với nhiều đĩa trên bàn hơn máy.';

  @override
  String get g38Rule1 => 'Bạn cầm quân đen (●) và luôn đi trước.';

  @override
  String get g38Rule2 =>
      'Mỗi nước phải kẹp một hàng đĩa của máy giữa đĩa bạn đặt và một đĩa khác của bạn.';

  @override
  String get g38Rule3 =>
      'Mọi đĩa bị kẹp lật sang màu của bạn, theo mọi hướng cùng lúc.';

  @override
  String get g38Rule4 =>
      'Không có nước hợp lệ thì bạn bỏ lượt, bên kia đi tiếp.';

  @override
  String get g38Rule5 => 'Ván kết thúc khi không bên nào đi được.';

  @override
  String get g38Tip1 =>
      'Ô góc không bao giờ bị lật lại — đó là những ô mạnh nhất trên bàn.';

  @override
  String get g38Tip2 =>
      'Tránh các ô cạnh góc còn trống; chúng thường dâng góc cho đối thủ.';

  @override
  String get g38Tip3 =>
      'Dẫn trước nhiều từ sớm là cái bẫy. Ít đĩa giữa ván thường nghĩa là nhiều lựa chọn hơn về sau.';

  @override
  String g38DrawEach(Object count) {
    return 'Hòa — mỗi bên $count.';
  }

  @override
  String g38YouWin(Object you, Object cpu) {
    return 'Bạn thắng $you–$cpu.';
  }

  @override
  String g38ComputerWins(Object cpu, Object you) {
    return 'Máy thắng $cpu–$you.';
  }

  @override
  String get g38Passed => 'Máy không có nước đi — bạn đi tiếp.';

  @override
  String get g38DrawBanner => 'Bàn cờ chia đều';

  @override
  String get g38Won => 'Bạn kết thúc với nhiều đĩa hơn';

  @override
  String get g38Lost => 'Máy kết thúc với nhiều đĩa hơn';

  @override
  String get g38BlackDisc => 'đĩa đen';

  @override
  String get g38WhiteDisc => 'đĩa trắng';

  @override
  String get g38Playable => 'đi được';

  @override
  String get g39Objective => 'Tìm nước đi ép chiếu hết. Trắng luôn đi trước.';

  @override
  String get g39Rule1 => 'Chạm vào một quân của bạn, rồi chạm vào ô muốn đến.';

  @override
  String get g39Rule2 => 'Các ô đi được hợp lệ được đánh dấu.';

  @override
  String get g39Rule3 =>
      'Chiếu hết 1 nước cần một nước đi; chiếu hết 2 nước cần thêm nước thứ hai sau khi Đen đáp lại.';

  @override
  String get g39Rule4 =>
      'Mọi nước chiếu hết thật đều được chấp nhận, không chỉ một đáp án lưu sẵn.';

  @override
  String get g39Tip1 =>
      'Tìm các nước chiếu trước, rồi xem vua không đỡ được nước nào.';

  @override
  String get g39Tip2 =>
      'Vua không còn ô thoát thường bị chiếu hết vì bị chính quân mình chặn.';

  @override
  String get g39Tip3 => 'Nút Xem lời giải sẽ diễn lại đáp án nếu bạn muốn.';

  @override
  String get g39Solved => 'Chiếu hết — hay lắm.';

  @override
  String get g39FinishIt => 'Giờ kết liễu đi.';

  @override
  String g39Replied(Object move) {
    return 'Đen đáp $move. Giờ kết liễu đi.';
  }

  @override
  String get g39Wrong => 'Chưa đúng — thử lại nhé.';

  @override
  String get g39Puzzles => 'Câu đố';

  @override
  String g39AllOption(Object count) {
    return 'Tất cả câu đố ($count)';
  }

  @override
  String g39MateIn1Option(Object count) {
    return 'Chiếu hết 1 nước ($count)';
  }

  @override
  String g39MateIn2Option(Object count) {
    return 'Chiếu hết 2 nước — khó hơn ($count)';
  }

  @override
  String get g39Reveal => 'Xem lời giải';

  @override
  String get g39MateIn1 => 'Chiếu hết 1 nước';

  @override
  String get g39MateIn2 => 'Chiếu hết 2 nước';

  @override
  String get commonPuzzlePrevious => 'Câu đố trước';

  @override
  String get commonPuzzleNext => 'Câu đố sau';

  @override
  String g39Title1(Object piece) {
    return 'Chiếu hết 1 nước — $piece';
  }

  @override
  String g39Title2(Object piece) {
    return 'Chiếu hết 2 nước — $piece';
  }

  @override
  String g39Hint1(Object piece, Object square) {
    return 'Quân then chốt: $piece ở $square. Một nước của nó kết thúc ngay.';
  }

  @override
  String g39Hint2(Object piece, Object square) {
    return 'Quân then chốt: $piece ở $square. Đi nó trước — mọi nước đáp của Đen đều dẫn đến chiếu hết.';
  }

  @override
  String get g39King => 'Vua';

  @override
  String get g39Queen => 'Hậu';

  @override
  String get g39Rook => 'Xe';

  @override
  String get g39Bishop => 'Tượng';

  @override
  String get g39Knight => 'Mã';

  @override
  String get g39Pawn => 'Tốt';

  @override
  String get g39WhiteKing => 'vua trắng';

  @override
  String get g39WhiteQueen => 'hậu trắng';

  @override
  String get g39WhiteRook => 'xe trắng';

  @override
  String get g39WhiteBishop => 'tượng trắng';

  @override
  String get g39WhiteKnight => 'mã trắng';

  @override
  String get g39WhitePawn => 'tốt trắng';

  @override
  String get g39BlackKing => 'vua đen';

  @override
  String get g39BlackQueen => 'hậu đen';

  @override
  String get g39BlackRook => 'xe đen';

  @override
  String get g39BlackBishop => 'tượng đen';

  @override
  String get g39BlackKnight => 'mã đen';

  @override
  String get g39BlackPawn => 'tốt đen';

  @override
  String get g40Objective =>
      'Ăn hết quân của máy, hoặc khiến máy không còn nước đi.';

  @override
  String get g40Rule1 => 'Bạn cầm quân đỏ, đi trước, tiến lên phía trên.';

  @override
  String get g40Rule2 => 'Quân đi chéo một ô vào ô tối.';

  @override
  String get g40Rule3 => 'Nhảy qua quân địch kề bên để ăn nó.';

  @override
  String get g40Rule4 => 'Ăn quân là bắt buộc — nếu có nước nhảy thì phải ăn.';

  @override
  String get g40Rule5 =>
      'Nhảy còn tiếp được thì phải nhảy tiếp trong cùng lượt.';

  @override
  String get g40Rule6 =>
      'Tới hàng cuối, quân được phong vua và vua đi được cả hai chiều.';

  @override
  String get g40Tip1 =>
      'Vì buộc phải ăn, thí một quân có thể kéo máy đến nơi nó không muốn.';

  @override
  String get g40Tip2 => 'Giữ hàng cuối của bạn để máy không phong vua được.';

  @override
  String get g40Tip3 =>
      'Sau 80 lượt không ăn quân hay đi quân thường, ván hòa.';

  @override
  String get g40DrawStatus => 'Hòa — lâu không có tiến triển.';

  @override
  String get g40KeepJumping => 'Nhảy tiếp — bắt buộc.';

  @override
  String get g40MustCapture => 'Bạn phải ăn quân.';

  @override
  String get g40YourTurn => 'Lượt bạn — bạn cầm quân đỏ.';

  @override
  String get g40DrawBanner => 'Không bên nào tiến triển được';

  @override
  String get g40Won => 'Bạn đã quét sạch bàn cờ';

  @override
  String get g40Lost => 'Máy đã quét sạch bàn cờ';

  @override
  String get g40RedPiece => 'quân đỏ';

  @override
  String get g40RedKing => 'vua đỏ';

  @override
  String get g40BlackPiece => 'quân đen';

  @override
  String get g40BlackKing => 'vua đen';

  @override
  String get g40Movable => 'đi được';

  @override
  String commonColumn(Object column) {
    return 'Cột $column';
  }

  @override
  String commonColumnCard(Object column, Object position) {
    return 'Cột $column, lá $position';
  }

  @override
  String get commonFaceDown => 'úp';

  @override
  String commonFoundation(Object suit) {
    return 'Ô đích $suit';
  }

  @override
  String commonCardName(Object rank, Object suit) {
    return '$rank $suit';
  }

  @override
  String get commonRankAce => 'Át';

  @override
  String get commonRankJack => 'Bồi';

  @override
  String get commonRankQueen => 'Đầm';

  @override
  String get commonRankKing => 'Già';

  @override
  String get commonSuitSpades => 'bích';

  @override
  String get commonSuitHearts => 'cơ';

  @override
  String get commonSuitDiamonds => 'rô';

  @override
  String get commonSuitClubs => 'chuồn';

  @override
  String get commonHome => 'Đã xếp';

  @override
  String get commonNewDeal => 'Chia bài mới';

  @override
  String get commonAllFoundations => 'Cả bốn ô đích đã hoàn thành.';

  @override
  String get commonTapDestination => 'Chạm vào nơi muốn đặt lá bài.';

  @override
  String get commonHint => 'Gợi ý';

  @override
  String get commonOpponent => 'Đối thủ';

  @override
  String commonPlayingLevel(Object level) {
    return 'Đang chơi $level';
  }

  @override
  String get commonNotRecordedHint => 'Không tính kỷ lục — bạn đã dùng gợi ý';

  @override
  String get commonLeft => 'Còn lại';

  @override
  String get commonGiven => 'cho sẵn';

  @override
  String get commonPlayable => 'đi được';

  @override
  String get g41Objective =>
      'Gỡ hết 144 quân bằng cách lấy từng cặp giống nhau.';

  @override
  String get g41Rule1 =>
      'Quân tự do khi không có gì đè lên và cạnh trái hoặc phải còn trống.';

  @override
  String get g41Rule2 => 'Chạm hai quân tự do cùng loại để lấy chúng.';

  @override
  String get g41Rule3 =>
      'Hoa nào cũng ghép với hoa khác, mùa nào cũng ghép với mùa khác.';

  @override
  String get g41Rule4 =>
      'Khi hết nước, Xáo bài sẽ chia lại các quân còn trên bàn.';

  @override
  String get g41Tip1 =>
      'Bàn nào cũng giải được, nhưng không phải nước hợp lệ nào cũng dẫn đến thắng.';

  @override
  String get g41Tip2 =>
      'Lấy quân ở trên cùng và ở hai đầu trước — chúng mở khóa nhiều nhất.';

  @override
  String get g41Tip3 =>
      'Hoàn tác để lùi lại nếu bị kẹt; gợi ý chỉ ra một cặp vẫn giúp bạn về đích.';

  @override
  String get g41Cleared => 'Đã dọn sạch bàn.';

  @override
  String get g41NoMovesUndo => 'Hết nước đi — hoàn tác hoặc xáo bài.';

  @override
  String get g41NoMovesShuffle => 'Hết nước đi — xáo bài để chơi tiếp.';

  @override
  String g41TilesLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Còn $count quân.',
    );
    return '$_temp0';
  }

  @override
  String get g41Shuffle => 'Xáo bài';

  @override
  String get g41Shuffles => 'Lần xáo';

  @override
  String get g41NoShuffle => 'Dọn sạch không cần xáo';

  @override
  String g41ClearedShuffles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dọn sạch với $count lần xáo',
    );
    return '$_temp0';
  }

  @override
  String g41Tile(Object slot) {
    return 'Quân $slot';
  }

  @override
  String get g41Free => 'tự do';

  @override
  String get g41Blocked => 'bị chặn';

  @override
  String get g41Hinted => 'được gợi ý';

  @override
  String g41Circles(Object number) {
    return 'Bánh $number';
  }

  @override
  String g41Bamboo(Object number) {
    return 'Sách $number';
  }

  @override
  String g41Characters(Object number) {
    return 'Vạn $number';
  }

  @override
  String get g41WindEast => 'Gió đông';

  @override
  String get g41WindSouth => 'Gió nam';

  @override
  String get g41WindWest => 'Gió tây';

  @override
  String get g41WindNorth => 'Gió bắc';

  @override
  String get g41DragonRed => 'Rồng đỏ';

  @override
  String get g41DragonGreen => 'Rồng xanh';

  @override
  String get g41DragonWhite => 'Rồng trắng';

  @override
  String g41Flower(Object number) {
    return 'Hoa $number';
  }

  @override
  String g41Season(Object number) {
    return 'Mùa $number';
  }

  @override
  String get g42Objective => 'Xếp đủ bốn ô đích từ Át lên đến Già.';

  @override
  String get g42Rule1 =>
      'Chạm vào lá bài để nhấc, rồi chạm nơi muốn đặt. Hoàn tác rút lại một nước; nó cũng tính là một nước đi.';

  @override
  String get g42Rule2 => 'Trên bàn, bài xếp giảm dần và xen kẽ màu.';

  @override
  String get g42Rule3 => 'Chỉ lá Già mới được mở một cột trống.';

  @override
  String get g42Rule4 =>
      'Một dãy bài chỉ di chuyển cùng nhau khi đã đúng thứ tự.';

  @override
  String get g42Rule5 =>
      'Chạm nọc bài để lật một lá — hoặc ba lá, chỉ lá trên cùng dùng được, nếu chọn Rút ba lá trong menu. Hết nọc thì xoay vòng lại.';

  @override
  String get g42Tip1 => 'Lật các lá úp sớm — cột bị chôn là gánh nặng.';

  @override
  String get g42Tip2 =>
      'Đưa bài lên ô đích quá sớm có thể làm kẹt lá đang cần nó. Bạn luôn có thể lấy xuống lại.';

  @override
  String get g42Tip3 =>
      'Khi mọi lá đã ngửa, chức năng hoàn thành sẽ lo phần còn lại.';

  @override
  String get g42EveryCardUp => 'Bài đã ngửa hết — hoàn thành đi.';

  @override
  String g42HomeCount(Object count) {
    return 'Đã xếp $count/52.';
  }

  @override
  String get g42Draw => 'Rút';

  @override
  String get g42DrawOne => 'Rút một lá';

  @override
  String get g42DrawThree => 'Rút ba lá — khó hơn';

  @override
  String get g42Finish => 'Hoàn thành';

  @override
  String get g42StockRecycle => 'Nọc trống, chạm để xoay vòng';

  @override
  String g42Stock(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nọc bài, $count lá',
    );
    return '$_temp0';
  }

  @override
  String get g42Waste => 'Bài bỏ';

  @override
  String get g43Objective => 'Xếp đủ bốn ô đích từ Át lên đến Già.';

  @override
  String get g43Rule1 => 'Mọi lá đều ngửa từ đầu — không có gì bị giấu.';

  @override
  String get g43Rule2 =>
      'Hoàn tác rút lại một nước; nó cũng tính là một nước đi.';

  @override
  String get g43Rule3 => 'Trên bàn, bài xếp giảm dần và xen kẽ màu.';

  @override
  String get g43Rule4 => 'Lá nào cũng được mở một cột trống.';

  @override
  String get g43Rule5 => 'Mỗi ô chứa tạm giữ được một lá.';

  @override
  String get g43Rule6 =>
      'Một dãy chỉ di chuyển được nếu các ô tạm đủ chuyển từng lá một.';

  @override
  String get g43Tip1 =>
      'Giới hạn là (số ô tạm + 1) × 2 cho mỗi cột trống, nên giữ ô tạm trống mới giúp bạn di chuyển được.';

  @override
  String get g43Tip2 =>
      'Dọn trống một cột đáng giá hơn vẻ ngoài — nó nhân đôi số bài bạn chuyển được.';

  @override
  String get g43Tip3 =>
      'Gần như ván nào cũng thắng được, nên bế tắc thường do đi sai chứ không phải xui.';

  @override
  String get g43NoMoves => 'Hết nước đi — chia lại.';

  @override
  String g43Holding(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đang cầm $count lá — chạm nơi muốn đặt.',
    );
    return '$_temp0';
  }

  @override
  String g43CanMove(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Chuyển được $count lá cùng lúc.',
    );
    return '$_temp0';
  }

  @override
  String g43FreeCell(Object number) {
    return 'Ô tạm $number';
  }

  @override
  String get g44Objective =>
      'Xếp tám dãy từ Già xuống Át. Mỗi dãy hoàn chỉnh rời khỏi bàn.';

  @override
  String get g44Rule1 =>
      'Đặt lá lên lá cao hơn đúng một bậc — lá 7 đặt lên lá 8.';

  @override
  String get g44Rule2 =>
      'Một dãy giảm dần đi cùng nhau nếu không có gì đè lên.';

  @override
  String get g44Rule3 => 'Lá nào cũng được mở một cột trống.';

  @override
  String get g44Rule4 =>
      'Chia bài thêm một lá vào mỗi cột, chỉ khi không có cột trống.';

  @override
  String get g44Rule5 => 'Lá úp được mở ra sẽ tự lật ngửa.';

  @override
  String get g44Tip1 =>
      'Dọn trống một cột khi có thể — đó là nơi duy nhất lá Già đặt được.';

  @override
  String get g44Tip2 =>
      'Trước khi chia, xem mọi cột có nhận được lá sắp đến không; lượt chia vô dụng rất khó gỡ.';

  @override
  String get g44Tip3 =>
      'Hoàn tác không giới hạn đến lượt chia gần nhất, nên thử một hướng chẳng mất gì.';

  @override
  String get g44AllRuns => 'Đã đủ cả tám dãy.';

  @override
  String get g44HoldingOne => 'Đang cầm một lá — chạm nơi muốn đặt.';

  @override
  String g44Holding(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đang cầm $count lá — chạm nơi muốn đặt.',
    );
    return '$_temp0';
  }

  @override
  String get g44Stuck => 'Hết nước đi và không còn gì để hoàn tác.';

  @override
  String get g44FillEmpty => 'Hãy lấp cột trống trước khi chia.';

  @override
  String get g44NoMoves => 'Hết nước đi — hoàn tác hoặc chia lại.';

  @override
  String g44DealsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Còn $count lượt chia',
    );
    return '$_temp0';
  }

  @override
  String g44FaceDownCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lá đang úp.',
    );
    return '$_temp0';
  }

  @override
  String get g44Runs => 'Dãy';

  @override
  String g44RunsCompleted(Object done, Object total) {
    return 'Đã xong $done/$total dãy';
  }

  @override
  String g44Deal(Object count) {
    return 'Chia ($count)';
  }

  @override
  String get g44CanDrop => 'đặt được ở đây';

  @override
  String get g45Objective => 'Kết thúc với nhiều sỏi trong kho hơn đối thủ.';

  @override
  String get g45Rule1 => 'Chạm vào một trong sáu lỗ của bạn để bốc sỏi.';

  @override
  String get g45Rule2 =>
      'Sỏi được rải mỗi lỗ một viên theo ngược chiều kim đồng hồ, vào cả kho bạn nhưng không vào kho đối thủ.';

  @override
  String get g45Rule3 => 'Nếu viên cuối rơi vào kho bạn, bạn đi tiếp.';

  @override
  String get g45Rule4 =>
      'Nếu viên cuối rơi vào lỗ trống bên bạn, bạn ăn viên đó và toàn bộ lỗ đối diện.';

  @override
  String get g45Rule5 => 'Khi một bên hết sỏi, bên kia giữ số còn lại.';

  @override
  String get g45Tip1 =>
      'Lượt thưởng có thể nối nhau — tìm lỗ có số sỏi vừa đúng tới kho, rồi tìm tiếp.';

  @override
  String get g45Tip2 => 'Lỗ trống bên bạn là cái bẫy chờ ăn quân.';

  @override
  String get g45Tip3 =>
      'Để ý nước đi để lại gì đối diện các lỗ trống của đối thủ.';

  @override
  String g45YouWin(Object you, Object opponent) {
    return 'Bạn thắng $you–$opponent.';
  }

  @override
  String g45OpponentWins(Object opponent, Object you) {
    return 'Đối thủ thắng $opponent–$you.';
  }

  @override
  String g45Draw(Object count) {
    return 'Hòa, mỗi bên $count.';
  }

  @override
  String get g45Thinking => 'Đối thủ đang nghĩ…';

  @override
  String g45Captured(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ăn được $count viên sỏi.',
    );
    return '$_temp0';
  }

  @override
  String get g45FreeTurn => 'Được đi thêm lượt nữa.';

  @override
  String get g45OpponentFreeTurn => 'Đối thủ được thêm một lượt.';

  @override
  String get g45YourTurn => 'Lượt bạn — chạm vào một lỗ của bạn.';

  @override
  String g45OpponentPit(Object number) {
    return 'Lỗ đối thủ $number';
  }

  @override
  String g45YourPit(Object number) {
    return 'Lỗ của bạn $number';
  }

  @override
  String g45Stones(num count, Object place) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$place, $count viên sỏi',
    );
    return '$_temp0';
  }

  @override
  String get g45YourStore => 'Kho của bạn';

  @override
  String get g45OpponentStore => 'Kho đối thủ';

  @override
  String get g46Objective => 'Chuyển cả chồng đĩa sang cọc khác.';

  @override
  String get g46Rule1 =>
      'Chạm vào cọc để nhấc đĩa trên cùng, rồi chạm nơi muốn đặt.';

  @override
  String get g46Rule2 => 'Mỗi lần chỉ chuyển một đĩa.';

  @override
  String get g46Rule3 => 'Đĩa lớn không được đặt lên đĩa nhỏ hơn.';

  @override
  String get g46Rule4 => 'Chuyển sang cọc nào trong hai cọc còn lại cũng được.';

  @override
  String get g46Tip1 =>
      'N đĩa cần ít nhất 2^N − 1 nước: 7 với ba đĩa, 63 với sáu đĩa.';

  @override
  String get g46Tip2 =>
      'Muốn chuyển N đĩa, trước hết phải dời N−1 đĩa sang chỗ khác — đó là toàn bộ câu đố trong một câu.';

  @override
  String get g46Tip3 => 'Hoàn tác miễn phí — nó cũng trừ nước đó khỏi số đếm.';

  @override
  String g46SolvedPerfect(Object count) {
    return 'Giải xong sau $count nước — ít nhất có thể.';
  }

  @override
  String g46SolvedWasted(Object moves, Object wasted) {
    return 'Giải xong sau $moves, thừa $wasted nước.';
  }

  @override
  String g46TryDisc(Object disc, Object from, Object to) {
    return 'Thử đĩa $disc: $from → $to.';
  }

  @override
  String get g46TapPeg => 'Chạm vào cọc để đặt đĩa.';

  @override
  String g46MovesLeft(Object count) {
    return 'Ít nhất còn $count nước nữa.';
  }

  @override
  String get g46BestPossible => 'Tối ưu';

  @override
  String g46PerfectBanner(Object count) {
    return 'Hoàn hảo — $count nước';
  }

  @override
  String g46FewestFor(Object count) {
    return 'Số nước ít nhất cho $count đĩa';
  }

  @override
  String g46FewestIs(Object count) {
    return '$count là ít nhất có thể';
  }

  @override
  String get g46Discs => 'Đĩa';

  @override
  String g46Peg(Object name) {
    return 'Cọc $name';
  }

  @override
  String g46PegDiscs(Object list) {
    return 'các đĩa $list';
  }

  @override
  String get g46HintTarget => 'đích gợi ý';

  @override
  String get g47Objective =>
      'Đi từ góc trên bên trái đến ngôi sao ở góc dưới bên phải.';

  @override
  String get g47Rule1 => 'Vuốt trên mê cung hoặc dùng nút mũi tên để đi một ô.';

  @override
  String get g47Rule2 => 'Tường chặn đường — bạn chỉ đi qua được chỗ hở.';

  @override
  String get g47Rule3 =>
      'Mê cung nào cũng chỉ có đúng một đường giữa hai ô bất kỳ.';

  @override
  String get g47Rule4 =>
      'Bước đi lùi cũng được tính, nên rẽ sai là thiệt gấp đôi.';

  @override
  String get g47Tip1 =>
      'Gợi ý chỉ bước tiếp theo trên đường ngắn nhất từ chỗ bạn đứng, không phải từ điểm đầu.';

  @override
  String get g47Tip2 => 'Lượt đã dùng gợi ý không được tính kỷ lục.';

  @override
  String get g47Tip3 =>
      'Cứ men theo một bên tường sẽ luôn thoát được mê cung hoàn hảo, nhưng hiếm khi là đường ngắn nhất.';

  @override
  String g47SolvedPerfect(Object count) {
    return 'Giải xong sau $count bước — ít nhất có thể.';
  }

  @override
  String g47SolvedOptimal(Object steps, Object optimal) {
    return 'Giải xong sau $steps bước — tối ưu là $optimal.';
  }

  @override
  String get g47RouteShown => 'Đường đi đã hiện.';

  @override
  String get g47KeepGoing => 'Đi tiếp nào.';

  @override
  String g47TryMoving(Object direction) {
    return 'Thử đi $direction.';
  }

  @override
  String g47StepsLeft(Object count) {
    return 'Ít nhất còn $count bước nữa.';
  }

  @override
  String get g47BackToStart => 'Về điểm đầu';

  @override
  String get g47Steps => 'Bước';

  @override
  String get g47Shortest => 'Ngắn nhất';

  @override
  String g47PerfectBanner(Object count) {
    return 'Đường hoàn hảo — $count bước';
  }

  @override
  String g47SolvedBanner(Object count) {
    return 'Giải xong sau $count bước';
  }

  @override
  String g47ShortestWas(Object count) {
    return 'Đường ngắn nhất là $count bước';
  }

  @override
  String get g47NewMaze => 'Mê cung mới';

  @override
  String g47Semantics(Object size, Object row, Object col, Object steps) {
    return 'Mê cung $size×$size. Bạn ở hàng $row, cột $col. Còn $steps bước đến đích.';
  }

  @override
  String get g47Solve => 'Giải';

  @override
  String g47Move(Object direction) {
    return 'Đi $direction';
  }

  @override
  String get g47Blocked => 'bị chặn';

  @override
  String get g48Objective =>
      'Xem hai thuật toán tìm kiếm tìm đường ngắn nhất trên cùng một lưới, và chúng làm khác nhau thế nào.';

  @override
  String get g48Rule1 =>
      'Kéo trên lưới để vẽ tường, hoặc chạm vào tường để xóa.';

  @override
  String get g48Rule2 => 'Góc xanh lá là điểm đầu, góc đỏ là đích.';

  @override
  String get g48Rule3 => 'Tìm kiếm theo chiều rộng lan đều ra mọi hướng.';

  @override
  String get g48Rule4 =>
      'A* dùng khoảng cách còn lại làm định hướng nên nhắm thẳng tới đích.';

  @override
  String get g48Rule5 =>
      'Cả hai luôn cho đường ngắn nhất — khác nhau ở công sức bỏ ra để tìm.';

  @override
  String get g48Tip1 =>
      'Chạy cả hai trên một lưới để thấy khác biệt: A* thường chỉ xét hơn nửa số ô một chút.';

  @override
  String get g48Tip2 =>
      'Chắn một hành lang thì A* mất lợi thế — phỏng đoán chỉ giúp khi đường thẳng gần đúng.';

  @override
  String get g48Tip3 =>
      'Lưới ngẫu nhiên luôn chừa một đường, nên tìm kiếm không bao giờ thất bại trừ khi bạn tự bịt lối.';

  @override
  String get g48Searching => 'Đang tìm…';

  @override
  String g48DrawWalls(Object algorithm) {
    return 'Vẽ tường, rồi chạy $algorithm.';
  }

  @override
  String get g48NoRouteRemove =>
      'Không có đường — xóa bớt tường hoặc tạo ngẫu nhiên.';

  @override
  String get g48NoRoute => 'Không có đường tới đích.';

  @override
  String g48Fewer(Object algorithm, Object count, Object other) {
    return '$algorithm xét ít hơn $other $count ô.';
  }

  @override
  String g48More(Object algorithm, Object count, Object other) {
    return '$algorithm xét nhiều hơn $other $count ô.';
  }

  @override
  String get g48Same => 'Cả hai xét cùng số ô.';

  @override
  String g48Found(Object steps, Object cells) {
    return 'Tìm thấy đường $steps bước, sau khi xét $cells ô.';
  }

  @override
  String get g48LookedAt => 'Đã xét';

  @override
  String get g48Route => 'Đường';

  @override
  String get g48BestAStar => 'A* tốt nhất';

  @override
  String g48Run(Object algorithm) {
    return 'Chạy $algorithm';
  }

  @override
  String get g48Random => 'Ngẫu nhiên';

  @override
  String get g48Clear => 'Xóa hết';

  @override
  String g48Summary(Object algorithm, Object cells, Object steps) {
    return '$algorithm xét $cells ô, đường $steps bước';
  }

  @override
  String g48Line(Object algorithm, Object cells, Object steps) {
    return '$algorithm: $cells ô · $steps bước';
  }

  @override
  String g48Grid(Object walls, Object cells) {
    return 'Lưới, $walls tường. Đã xét $cells ô.';
  }

  @override
  String get g48NoRouteShown => 'Chưa hiện đường nào.';

  @override
  String g48RouteOf(Object steps) {
    return 'Đường $steps bước.';
  }

  @override
  String get g48BfsDesc => 'Dò đều ra mọi hướng.';

  @override
  String get g48AStarDesc => 'Nhắm tới đích bằng khoảng cách Manhattan.';

  @override
  String get g49Objective =>
      'Nối mọi đảo bằng cầu sao cho mỗi đảo có đúng số cầu của nó và tất cả liền thành một nhóm.';

  @override
  String get g49Rule1 =>
      'Chạm một đảo, rồi chạm đảo khác để xây cầu giữa chúng.';

  @override
  String get g49Rule2 =>
      'Chạm lại cùng cặp để thành cầu đôi, chạm lần nữa để xóa.';

  @override
  String get g49Rule3 => 'Cầu chạy ngang hoặc dọc thẳng — không bao giờ chéo.';

  @override
  String get g49Rule4 => 'Cầu không được cắt nhau hay đi qua đảo.';

  @override
  String get g49Rule5 => 'Đảo hoàn thành khi số cầu bằng con số của nó.';

  @override
  String get g49Tip1 =>
      'Đảo ghi 8 phải có hai cầu ở cả bốn hướng, nên vẽ chúng trước luôn an toàn.';

  @override
  String get g49Tip2 =>
      'Đảo 1 cạnh đảo 1 không bao giờ được nối — cặp đó sẽ bị cô lập.';

  @override
  String get g49Tip3 => 'Đủ số thôi chưa đủ: mọi đảo phải liền thành một nhóm.';

  @override
  String get g49Building => 'Đang tạo câu đố…';

  @override
  String get g49Connected => 'Mọi đảo đã nối liền.';

  @override
  String g49NeedsMore(Object count) {
    return 'Chạm đảo khác — đảo này còn cần $count cầu.';
  }

  @override
  String get g49IslandDone => 'Đảo này đã đủ. Chạm đảo khác để nối chỗ khác.';

  @override
  String get g49NotConnected => 'Các số đã đủ, nhưng các đảo chưa liền nhau.';

  @override
  String g49IslandsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Còn $count đảo cần thêm cầu.',
    );
    return '$_temp0';
  }

  @override
  String get g49ClearBridges => 'Xóa hết cầu';

  @override
  String g49Island(Object row, Object col, Object needed, Object built) {
    return 'Đảo ở hàng $row, cột $col, cần $needed, đã có $built';
  }

  @override
  String get g49Done => 'xong';

  @override
  String get g50Objective =>
      'Điền mọi ô trống bằng 0 hoặc 1 mà không phạm luật.';

  @override
  String get g50Rule1 => 'Chạm vào ô để đổi: trống, 0, 1, rồi trống.';

  @override
  String get g50Rule2 =>
      'Không được có ba chữ số giống nhau liền nhau, ngang hay dọc.';

  @override
  String get g50Rule3 => 'Mỗi hàng và mỗi cột có số 0 bằng số 1.';

  @override
  String get g50Rule4 => 'Không hai hàng nào giống hệt nhau, hai cột cũng vậy.';

  @override
  String get g50Rule5 => 'Chữ số cho sẵn được tô đậm và không thể đổi.';

  @override
  String get g50Tip1 =>
      'Cặp 0 0 ép hai bên phải là 1 — đó là nước cần tìm trước.';

  @override
  String get g50Tip2 =>
      'Khoảng trống giữa hai số giống nhau, 1 _ 1, phải điền số kia.';

  @override
  String get g50Tip3 => 'Khi hàng đã đủ số 1, mọi ô còn lại là 0.';

  @override
  String get g50AllRules => 'Đúng mọi luật.';

  @override
  String g50Breaking(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ô đang phạm luật.',
    );
    return '$_temp0';
  }

  @override
  String get g50FullWrong => 'Lưới đã đầy nhưng có chỗ sai.';

  @override
  String commonCellsLeftToFill(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Còn $count ô cần điền.',
    );
    return '$_temp0';
  }

  @override
  String get commonHideMistakes => 'Ẩn lỗi sai';

  @override
  String get commonShowMistakes => 'Hiện lỗi sai';

  @override
  String get commonClearEntries => 'Xóa phần tôi điền';

  @override
  String get commonRevealCell => 'Mở một ô';

  @override
  String get commonBreaksRule => 'phạm luật';

  @override
  String get g51Objective =>
      'Tìm xem mỗi ngôi nhà có giá trị nào ở từng hạng mục — rồi trả lời câu hỏi.';

  @override
  String get g51Rule1 => 'Các ngôi nhà đứng thành hàng, đánh số từ 1 bên trái.';

  @override
  String get g51Rule2 =>
      'Cổ điển là câu đố năm ngôi nhà nổi tiếng. Dễ, Vừa, Khó tạo câu đố mới 3, 4 hoặc 5 nhà mỗi lần.';

  @override
  String get g51Rule3 =>
      'Mỗi giá trị chỉ có ở đúng một nhà, nên không lặp trong một hàng của lưới.';

  @override
  String get g51Rule4 =>
      'Chạm vào ô để đổi lần lượt các giá trị của hạng mục đó.';

  @override
  String get g51Rule5 => 'Các manh mối đủ để xác định đúng một cách sắp xếp.';

  @override
  String get g51Tip1 =>
      '\"Người Na Uy sống ở nhà đầu tiên\" và \"nhà giữa uống sữa\" mỗi câu cố định ngay một ô — bắt đầu từ đó.';

  @override
  String get g51Tip2 =>
      '\"Bên cạnh\" là một trong hai bên; \"ngay bên trái\" thì không.';

  @override
  String get g51Tip3 =>
      'Danh sách manh mối luôn chỉ cách một chạm, và tô nổi các câu mà lưới của bạn đang mâu thuẫn.';

  @override
  String g51Solved(Object question, Object answer) {
    return '$question $answer.';
  }

  @override
  String g51CluesBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count manh mối bị mâu thuẫn.',
    );
    return '$_temp0';
  }

  @override
  String get g51ValueTwice => 'Một giá trị bị dùng hai lần trong cùng hàng.';

  @override
  String g51CellsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Còn $count ô cần suy ra.',
    );
    return '$_temp0';
  }

  @override
  String get g51RiddleMenu => 'Câu đố';

  @override
  String get g51ClassicOption => 'Cổ điển (5 nhà)';

  @override
  String g51SizeOption(Object level, Object houses) {
    return '$level ($houses nhà, mỗi lần một đề mới)';
  }

  @override
  String get g51ClearGrid => 'Xóa lưới';

  @override
  String get g51StopChecking => 'Ngừng kiểm tra';

  @override
  String get g51CheckWork => 'Kiểm tra bài làm';

  @override
  String get g51StartOver => 'Làm lại';

  @override
  String get g51NewRiddle => 'Câu đố mới';

  @override
  String get g51ClassicLine => 'Câu đố cổ điển · 5 nhà';

  @override
  String g51SizeLine(Object level, Object houses) {
    return 'Câu đố $level · $houses nhà';
  }

  @override
  String get g51Grid => 'Lưới';

  @override
  String get g51Clues => 'Manh mối';

  @override
  String g51ClueLabel(Object number, Object clue) {
    return 'Manh mối $number. $clue';
  }

  @override
  String get g51Contradicts => 'Lưới của bạn mâu thuẫn với câu này.';

  @override
  String g51House(Object number) {
    return 'Nhà $number';
  }

  @override
  String g51CellLabel(Object category, Object house) {
    return '$category, nhà $house';
  }

  @override
  String get g51UsedTwice => 'dùng hai lần';

  @override
  String get g51Wrong => 'sai';

  @override
  String g51ClueAtHouse(Object who, Object house) {
    return '$who sống ở nhà số $house.';
  }

  @override
  String g51ClueSame(Object a, Object b) {
    return '$a chính là $b.';
  }

  @override
  String g51ClueLeftOf(Object a, Object b) {
    return '$a sống ngay bên trái $b.';
  }

  @override
  String g51ClueNextTo(Object a, Object b) {
    return '$a sống cạnh $b.';
  }

  @override
  String g51Question(Object who) {
    return 'Ai là $who?';
  }

  @override
  String get g51ClassicQuestion => 'Ai nuôi cá?';

  @override
  String get g51Classic1 => 'Người Anh sống ở nhà đỏ.';

  @override
  String get g51Classic2 => 'Người Thụy Điển nuôi chó.';

  @override
  String get g51Classic3 => 'Người Đan Mạch uống trà.';

  @override
  String get g51Classic4 => 'Nhà xanh lá ở ngay bên trái nhà trắng.';

  @override
  String get g51Classic5 => 'Chủ nhà xanh lá uống cà phê.';

  @override
  String get g51Classic6 => 'Người hút Marlboro nuôi chim.';

  @override
  String get g51Classic7 => 'Chủ nhà vàng hút Dunhill.';

  @override
  String get g51Classic8 => 'Người ở nhà giữa uống sữa.';

  @override
  String get g51Classic9 => 'Người Na Uy sống ở nhà đầu tiên.';

  @override
  String get g51Classic10 => 'Người hút Blend sống cạnh người nuôi mèo.';

  @override
  String get g51Classic11 => 'Người nuôi ngựa sống cạnh người hút Dunhill.';

  @override
  String get g51Classic12 => 'Người hút BlueMaster uống bia.';

  @override
  String get g51Classic13 => 'Người Đức hút Prince.';

  @override
  String get g51Classic14 => 'Người Na Uy sống cạnh nhà màu lam.';

  @override
  String get g51Classic15 => 'Người hút Blend có hàng xóm uống nước lọc.';

  @override
  String get g51CatNationality => 'Quốc tịch';

  @override
  String get g51CatColour => 'Màu nhà';

  @override
  String get g51CatPet => 'Thú nuôi';

  @override
  String get g51CatDrink => 'Đồ uống';

  @override
  String get g51CatHobby => 'Sở thích';

  @override
  String get g51CatSmoke => 'Thuốc lá';

  @override
  String get g51VBrit => 'Anh';

  @override
  String get g51VSwede => 'Thụy Điển';

  @override
  String get g51VDane => 'Đan Mạch';

  @override
  String get g51VNorwegian => 'Na Uy';

  @override
  String get g51VGerman => 'Đức';

  @override
  String get g51VItalian => 'Ý';

  @override
  String get g51VRed => 'Đỏ';

  @override
  String get g51VGreen => 'Xanh lá';

  @override
  String get g51VWhite => 'Trắng';

  @override
  String get g51VYellow => 'Vàng';

  @override
  String get g51VBlue => 'Lam';

  @override
  String get g51VOrange => 'Cam';

  @override
  String get g51VDog => 'Chó';

  @override
  String get g51VCat => 'Mèo';

  @override
  String get g51VBird => 'Chim';

  @override
  String get g51VHorse => 'Ngựa';

  @override
  String get g51VFish => 'Cá';

  @override
  String get g51VRabbit => 'Thỏ';

  @override
  String get g51VTea => 'Trà';

  @override
  String get g51VCoffee => 'Cà phê';

  @override
  String get g51VMilk => 'Sữa';

  @override
  String get g51VJuice => 'Nước ép';

  @override
  String get g51VWater => 'Nước';

  @override
  String get g51VCocoa => 'Cacao';

  @override
  String get g51VBeer => 'Bia';

  @override
  String get g51VChess => 'Cờ vua';

  @override
  String get g51VPainting => 'Vẽ';

  @override
  String get g51VGardening => 'Làm vườn';

  @override
  String get g51VCycling => 'Đạp xe';

  @override
  String get g51VMusic => 'Âm nhạc';

  @override
  String get g51VReading => 'Đọc sách';

  @override
  String get g51PBrit => 'người Anh';

  @override
  String get g51PSwede => 'người Thụy Điển';

  @override
  String get g51PDane => 'người Đan Mạch';

  @override
  String get g51PNorwegian => 'người Na Uy';

  @override
  String get g51PGerman => 'người Đức';

  @override
  String get g51PItalian => 'người Ý';

  @override
  String get g51PRed => 'người ở nhà đỏ';

  @override
  String get g51PGreen => 'người ở nhà xanh lá';

  @override
  String get g51PWhite => 'người ở nhà trắng';

  @override
  String get g51PYellow => 'người ở nhà vàng';

  @override
  String get g51PBlue => 'người ở nhà màu lam';

  @override
  String get g51POrange => 'người ở nhà màu cam';

  @override
  String get g51PDog => 'người nuôi chó';

  @override
  String get g51PCat => 'người nuôi mèo';

  @override
  String get g51PBird => 'người nuôi chim';

  @override
  String get g51PHorse => 'người nuôi ngựa';

  @override
  String get g51PFish => 'người nuôi cá';

  @override
  String get g51PRabbit => 'người nuôi thỏ';

  @override
  String get g51PTea => 'người uống trà';

  @override
  String get g51PCoffee => 'người uống cà phê';

  @override
  String get g51PMilk => 'người uống sữa';

  @override
  String get g51PJuice => 'người uống nước ép';

  @override
  String get g51PWater => 'người uống nước lọc';

  @override
  String get g51PCocoa => 'người uống cacao';

  @override
  String get g51PChess => 'người chơi cờ vua';

  @override
  String get g51PPainting => 'họa sĩ';

  @override
  String get g51PGardening => 'người làm vườn';

  @override
  String get g51PCycling => 'người đạp xe';

  @override
  String get g51PMusic => 'nhạc sĩ';

  @override
  String get g51PReading => 'người đọc sách';

  @override
  String get commonClearCell => 'Xóa ô này';

  @override
  String get commonPickCellFirst => 'hãy chọn một ô trước';

  @override
  String get commonRepeated => 'bị trùng';

  @override
  String commonNumberButton(Object number) {
    return 'Số $number';
  }

  @override
  String commonNumberCell(Object number) {
    return 'số $number';
  }

  @override
  String get g52Objective =>
      'Đặt hai ngôi sao vào mỗi hàng, mỗi cột và mỗi vùng viền đậm.';

  @override
  String get g52Rule1 =>
      'Chạm một lần để đặt sao, lần nữa để đánh dấu loại trừ, lần nữa để xóa.';

  @override
  String get g52Rule2 =>
      'Không hai sao nào được chạm nhau — kể cả theo đường chéo.';

  @override
  String get g52Rule3 => 'Mỗi hàng, cột và vùng nhận đúng hai sao, không hơn.';

  @override
  String get g52Rule4 =>
      'Dấu chấm chỉ là ghi chú của bạn; không ảnh hưởng đến luật.';

  @override
  String get g52Tip1 =>
      'Vùng nằm gọn trong hai hàng phải dùng cả hai, nên mọi ô khác trong hai hàng đó bị loại.';

  @override
  String get g52Tip2 =>
      'Hàng đã đủ hai sao thì loại phần còn lại — thường giải được luôn một vùng bên cạnh.';

  @override
  String get g52Tip3 =>
      'Một ngôi sao loại cả tám ô xung quanh — suy luận mạnh nhất trên bàn.';

  @override
  String get g52AllStars => 'Mọi hàng, cột và vùng đều có hai sao.';

  @override
  String g52StarsBreaking(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sao đang phạm luật.',
    );
    return '$_temp0';
  }

  @override
  String get g52AllPlacedWrong => 'Đã đặt đủ sao, nhưng có chỗ sai.';

  @override
  String g52StarsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Còn $count sao cần đặt.',
    );
    return '$_temp0';
  }

  @override
  String get commonClearMarks => 'Xóa các đánh dấu';

  @override
  String get g52Stars => 'Sao';

  @override
  String g52Summary(num count, Object size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$size×$size, $count sao',
    );
    return '$_temp0';
  }

  @override
  String get g52RevealStar => 'Mở một ngôi sao';

  @override
  String g52Region(Object region) {
    return 'vùng $region';
  }

  @override
  String get g52Star => 'sao';

  @override
  String get g52RuledOut => 'đã loại';

  @override
  String get g53Objective =>
      'Đổ các nhiệt kế sao cho số bên mỗi hàng và cột bằng số ô chứa thủy ngân.';

  @override
  String get g53Rule1 =>
      'Thủy ngân dâng từ đầu bầu tròn và không bao giờ có khoảng trống.';

  @override
  String get g53Rule2 =>
      'Chạm vào ô để đổ đầy đến đó; chạm lại để rút xuống dưới ô đó.';

  @override
  String get g53Rule3 => 'Nhiệt kế có thể trống, đầy tới đỉnh hoặc ở giữa.';

  @override
  String get g53Rule4 => 'Mỗi ô trên bàn thuộc đúng một nhiệt kế.';

  @override
  String get g53Tip1 =>
      'Hàng có số bằng bề rộng phải đầy hết, nhờ đó biết phần dưới của mọi nhiệt kế cắt qua nó.';

  @override
  String get g53Tip2 =>
      'Số 0 làm trống mọi bầu trên đường đó — bầu không đổ được thì phía trên cũng không.';

  @override
  String get g53Tip3 =>
      'Làm từ bầu lên: thủy ngân phải tới được một ô trước khi ô sau nó được đổ.';

  @override
  String get g53AllMatch => 'Mọi hàng và cột đều khớp.';

  @override
  String g53TooMuch(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count đường có quá nhiều thủy ngân.',
    );
    return '$_temp0';
  }

  @override
  String g53NotMatching(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count đường chưa khớp.',
    );
    return '$_temp0';
  }

  @override
  String get g53DrainAll => 'Rút cạn mọi nhiệt kế';

  @override
  String get g53LinesLeft => 'Đường còn lại';

  @override
  String get g53FillOne => 'Đổ một nhiệt kế';

  @override
  String g53ColumnClue(Object column, Object needed, Object has) {
    return 'Cột $column cần $needed, đang có $has';
  }

  @override
  String g53RowClue(Object row, Object needed, Object has) {
    return 'Hàng $row cần $needed, đang có $has';
  }

  @override
  String g53Thermometer(Object number) {
    return 'nhiệt kế $number';
  }

  @override
  String get g53Bulb => 'bầu';

  @override
  String get g53Tip => 'đỉnh';

  @override
  String get g53Middle => 'giữa';

  @override
  String get g53Filled => 'đã đổ';

  @override
  String get g54Rule2 =>
      'Không được có ba chữ số giống nhau liền nhau, ngang hay dọc.';

  @override
  String get g54Rule5 => 'Chữ số tô đậm là cho sẵn và không thể đổi.';

  @override
  String get g54Tip1 => 'Cặp 1 1 ép hai bên phải là 0 — tìm chúng trước.';

  @override
  String get g54Tip2 =>
      'Khoảng trống giữa hai số giống nhau, 0 _ 0, phải điền số kia.';

  @override
  String get g54Tip3 =>
      'Mọi người nhận cùng câu đố mỗi ngày, nên câu đã giải vẫn đã giải đến mai.';

  @override
  String get g54DailyDone => 'Câu đố hôm nay đã xong. Mai có câu mới.';

  @override
  String get g54Today => 'Hôm nay';

  @override
  String get g54Daily => 'Hằng ngày';

  @override
  String get g54Practice => 'Luyện tập';

  @override
  String g54DailyNumber(Object day) {
    return 'Ngày #$day';
  }

  @override
  String get g55Objective =>
      'Điền chiều cao các tòa nhà sao cho mỗi số ở rìa bằng số tòa nhìn thấy từ phía đó.';

  @override
  String get g55Rule1 =>
      'Mỗi hàng và cột dùng mỗi chiều cao từ 1 đến cỡ lưới đúng một lần.';

  @override
  String get g55Rule2 =>
      'Tòa nhà được nhìn thấy trừ khi có tòa cao hơn đứng trước.';

  @override
  String get g55Rule3 =>
      'Chạm vào ô, rồi chọn chiều cao. Chạm lại chiều cao đó để xóa.';

  @override
  String get g55Rule4 => 'Số bên ngoài lưới đếm số tòa nhìn thấy khi nhìn vào.';

  @override
  String get g55Tip1 => 'Số 1 nghĩa là tòa cao nhất nằm ngay ở rìa đó.';

  @override
  String get g55Tip2 =>
      'Số bằng cỡ lưới nghĩa là đường đó tăng dần đều: 1, 2, 3, v.v.';

  @override
  String get g55Tip3 =>
      'Số 2 trên lưới 4×4 loại tòa cao nhất khỏi hai ô gần rìa đó nhất.';

  @override
  String get g55AllClues => 'Mọi gợi ý đều khớp.';

  @override
  String get g55HeightRepeated => 'Có chiều cao bị lặp trong hàng hoặc cột.';

  @override
  String g55LinesWrong(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count đường chưa khớp với gợi ý.',
    );
    return '$_temp0';
  }

  @override
  String get g55ChooseHeight => 'Chọn chiều cao cho ô đó.';

  @override
  String g55HeightButton(Object height) {
    return 'Chiều cao $height';
  }

  @override
  String g55HeightCell(Object height) {
    return 'cao $height';
  }

  @override
  String g55ClueTop(Object number, Object clue, Object visible) {
    return 'Gợi ý trên $number: thấy $clue, hiện $visible';
  }

  @override
  String g55ClueBottom(Object number, Object clue, Object visible) {
    return 'Gợi ý dưới $number: thấy $clue, hiện $visible';
  }

  @override
  String g55ClueLeft(Object number, Object clue, Object visible) {
    return 'Gợi ý trái $number: thấy $clue, hiện $visible';
  }

  @override
  String g55ClueRight(Object number, Object clue, Object visible) {
    return 'Gợi ý phải $number: thấy $clue, hiện $visible';
  }

  @override
  String get g55NoMatch => 'không khớp';

  @override
  String get g56Objective =>
      'Điền lưới sao cho mỗi hàng, cột dùng mỗi giá trị một lần, và mọi dấu giữa hai ô đều đúng.';

  @override
  String get g56Rule1 =>
      'Một hàng hoặc cột của lưới N×N dùng mỗi giá trị từ 1 đến N một lần.';

  @override
  String get g56Rule2 => 'Dấu giữa các ô chỉ về giá trị nhỏ hơn.';

  @override
  String get g56Rule3 =>
      'Chạm vào ô, rồi chọn giá trị. Chạm lại giá trị đó để xóa.';

  @override
  String get g56Rule4 =>
      'Chỉ một số ô cho sẵn — phần lớn câu đố nằm ở các dấu.';

  @override
  String get g56Tip1 =>
      'Chuỗi dấu cùng hướng cố định cả dãy: trên 5×5, a < b < c < d < e chỉ có thể là 1 2 3 4 5.';

  @override
  String get g56Tip2 =>
      'Ô ở phía lớn của dấu không bao giờ là 1, ô phía nhỏ không bao giờ là N.';

  @override
  String get g56Tip3 =>
      'Dấu nào cũng cần thiết — nếu bạn bỏ qua được một dấu, hẳn bạn đã sai đâu đó.';

  @override
  String get g56AllSigns => 'Mọi dấu đều đúng.';

  @override
  String get g56ValueRepeated => 'Có giá trị bị lặp trong hàng hoặc cột.';

  @override
  String g56SignsBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dấu bị mâu thuẫn.',
    );
    return '$_temp0';
  }

  @override
  String get g56ChooseValue => 'Chọn giá trị cho ô đó.';

  @override
  String g56ValueButton(Object value) {
    return 'Giá trị $value';
  }

  @override
  String g56ValueCell(Object value) {
    return 'giá trị $value';
  }

  @override
  String g56Sign(Object row1, Object col1, Object row2, Object col2) {
    return 'Dấu giữa hàng $row1 cột $col1 và hàng $row2 cột $col2: ô đầu nhỏ hơn';
  }

  @override
  String get g56Contradicted => 'mâu thuẫn';

  @override
  String get g57Objective =>
      'Điền lưới bằng các số từ 1 trở lên sao cho mỗi số chạm số kế tiếp.';

  @override
  String get g57Rule1 =>
      'Chạm tính cả đường chéo, nên một số có tối đa tám ô kề.';

  @override
  String get g57Rule2 => 'Mỗi ô dùng đúng một lần, mỗi số xuất hiện một lần.';

  @override
  String get g57Rule3 => 'Chạm vào ô, rồi chạm số. Chạm lại số đó để xóa.';

  @override
  String get g57Rule4 => 'Số đầu và số cuối luôn được cho sẵn.';

  @override
  String get g57Tip1 =>
      'Đi ra từ số cho sẵn — các ô kề là chỗ duy nhất cho số tiếp theo.';

  @override
  String get g57Tip2 =>
      'Khi hai số cho sẵn cách nhau vài đơn vị, hãy đếm ô giữa chúng: khoảng cách phải vừa khít.';

  @override
  String get g57Tip3 =>
      'Ô góc chỉ có ba ô kề, nên chuỗi thường phải đi xuyên qua nó.';

  @override
  String get g57ChainDone => 'Chuỗi đã liền từ đầu đến cuối.';

  @override
  String get g57NumberTwice => 'Có số bị dùng hơn một lần.';

  @override
  String g57NotTouching(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count số chưa chạm số kế tiếp.',
    );
    return '$_temp0';
  }

  @override
  String get g57ChooseNumber => 'Chọn một số cho ô đó.';

  @override
  String g57LeftNext(num count, Object next) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Còn $count ô — số tiếp theo là $next.',
    );
    return '$_temp0';
  }

  @override
  String get g57AlreadyPlaced => 'đã đặt';

  @override
  String get g57NextNeeded => 'số cần tiếp';

  @override
  String get g57NotTouchingNext => 'chưa chạm số kế tiếp';

  @override
  String get g58Objective =>
      'Điền lưới bằng các số từ 1 trở lên sao cho mỗi số nằm cạnh số kế tiếp.';

  @override
  String get g58Rule1 => 'Cạnh nhau chỉ tính ngang hoặc dọc — không tính chéo.';

  @override
  String get g58Tip1 =>
      'Chỉ có bốn hướng nên ô góc có hai ô kề — chuỗi phải rẽ ở đó.';

  @override
  String get g58Tip2 =>
      'Hai số cho sẵn hơn nhau 2 có đúng một ô ở giữa, và ô đó phải kề cả hai.';

  @override
  String get g58Tip3 =>
      'Đây là Hidato không có đường chéo, nên mỗi bước bị ép chặt hơn nhiều.';

  @override
  String get g59Objective =>
      'Điền lưới sao cho mỗi hàng, cột chứa mỗi chữ số một lần và mỗi lồng đạt đúng kết quả.';

  @override
  String get g59Rule1 => 'Chạm vào ô, rồi chạm vào chữ số để điền.';

  @override
  String get g59Rule2 =>
      'Lồng là nhóm ô viền đậm; nhãn ghi phép tính trước, như +12 hoặc ×24.';

  @override
  String get g59Rule3 => 'Phép trừ và chia tính theo thứ tự nào cũng được.';

  @override
  String get g59Rule4 => 'Lồng chỉ ghi một số thì chứa đúng chữ số đó.';

  @override
  String get g59Tip1 => 'Lồng hai ô có tích lớn thường chỉ có một cặp số vừa.';

  @override
  String get g59Tip2 =>
      'Bắt đầu ở nơi lồng giao với hàng gần đầy — lồng thu hẹp chữ số, hàng loại phần còn lại.';

  @override
  String get g59Tip3 =>
      'Calcudoku giống câu đố Lồng số, chỉ khác là phép tính ghi trước.';

  @override
  String get g60Objective =>
      'Điền mỗi vùng bằng các số từ 1 đến cỡ của vùng, sao cho không hai ô chạm nhau nào cùng số.';

  @override
  String get g60Rule1 => 'Vùng ba ô chứa 1, 2 và 3 — mỗi số đúng một lần.';

  @override
  String get g60Rule2 =>
      'Chạm tính cả đường chéo, nên một số có tối đa tám ô kề không được trùng.';

  @override
  String get g60Rule4 => 'Số cho sẵn in đậm và không thể đổi.';

  @override
  String get g60Tip1 =>
      'Bắt đầu với vùng nhỏ nhất. Vùng hai ô chỉ có hai cách xếp.';

  @override
  String get g60Tip2 =>
      'Số 1 loại số 1 ở cả tám ô xung quanh, thường giải ngay một vùng bên cạnh.';

  @override
  String get g60Tip3 =>
      'Khi vùng lớn bao quanh vùng nhỏ, vùng nhỏ thường giải được trước.';

  @override
  String get g60AllRegions => 'Mọi vùng đều điền đúng.';

  @override
  String get g60RepeatedInRegion => 'Có số bị lặp trong một vùng.';

  @override
  String g60PairsTouching(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cặp ô chạm nhau đang trùng số.',
    );
    return '$_temp0';
  }

  @override
  String g60RegionHolds(Object highest) {
    return 'Vùng đó chứa 1 đến $highest — chọn một số.';
  }

  @override
  String g60CellsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Còn $count ô.',
    );
    return '$_temp0';
  }

  @override
  String get g60TooLarge => 'quá lớn so với vùng này';

  @override
  String g60Region(Object region, Object size) {
    return 'vùng $region gồm $size ô';
  }

  @override
  String get g61Objective =>
      'Chia cả lưới thành các vùng, mỗi vùng quanh một chấm, sao cho vùng nào cũng giữ nguyên hình sau khi xoay nửa vòng quanh chấm của nó.';

  @override
  String get g61Rule1 =>
      'Mỗi ô thuộc đúng một vùng, và mỗi vùng có đúng một chấm.';

  @override
  String get g61Rule2 => 'Vùng phải không đổi khi xoay 180° quanh chấm của nó.';

  @override
  String get g61Rule3 =>
      'Vùng phải liền — các ô chỉ chạm ở góc không tính là nối.';

  @override
  String get g61Rule4 =>
      'Chạm vào ô để giao cho thiên hà gần nhất nhận được nó. Chạm lại để đổi qua các thiên hà khác, nhấn giữ để xóa.';

  @override
  String get g61Tip1 =>
      'Mỗi lần chạm chiếm cả ô đó và ô đối xứng, nên bạn luôn đặt một cặp đối xứng.';

  @override
  String get g61Tip2 =>
      'Bắt đầu từ góc và viền. Ô gần mép chỉ thuộc được chấm gần mép đó, nên thường chỉ có một lựa chọn.';

  @override
  String get g61Tip3 =>
      'Chấm giữa một ô có thể chỉ giữ riêng ô đó; chấm trên cạnh hay góc luôn giữ ít nhất hai hoặc bốn ô.';

  @override
  String get g61AllWhole => 'Mọi thiên hà đều liền và đối xứng.';

  @override
  String g61NotJoined(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count thiên hà chưa liền.',
    );
    return '$_temp0';
  }

  @override
  String g61NoMirror(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ô chưa có ô đối xứng trong thiên hà.',
    );
    return '$_temp0';
  }

  @override
  String get g61AllClaimed => 'Mọi ô đã được chiếm — hãy kiểm tra hình dạng.';

  @override
  String g61LeftClaim(num count, Object galaxy) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Còn $count ô cần chiếm. Đang tô thiên hà $galaxy.',
    );
    return '$_temp0';
  }

  @override
  String get g61ClearClaims => 'Xóa các ô đã giao';

  @override
  String g61Detail(num count, Object size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$size×$size · $count thiên hà',
    );
    return '$_temp0';
  }

  @override
  String g61Galaxy(Object number) {
    return 'Thiên hà $number';
  }

  @override
  String g61GalaxyCell(Object number) {
    return 'thiên hà $number';
  }

  @override
  String get g61Unclaimed => 'chưa thuộc';

  @override
  String get g61Dot => 'chấm';

  @override
  String g61OutOfReach(Object number) {
    return 'ngoài tầm thiên hà $number';
  }

  @override
  String g61Options(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lựa chọn',
    );
    return '$_temp0';
  }

  @override
  String get g62Objective =>
      'Tô mỗi ô sáng hoặc tối sao cho mỗi màu tạo thành một vùng liền, và không có khối 2×2 nào cùng một màu.';

  @override
  String get g62Rule1 =>
      'Liền nghĩa là nối cạnh với cạnh — chỉ chạm góc không tính.';

  @override
  String get g62Rule2 =>
      'Ô nào cũng phải là một trong hai màu; không để trống ô nào.';

  @override
  String get g62Rule3 => 'Chạm vào ô để đổi: trống, sáng, tối, trống.';

  @override
  String get g62Rule4 => 'Ô cho sẵn được đánh dấu và không thể đổi.';

  @override
  String get g62Tip1 =>
      'Tìm ô mà tô một màu sẽ tạo khối 2×2. Khi đó ô buộc phải là màu kia.';

  @override
  String get g62Tip2 =>
      'Không màu nào được bị cô lập. Nếu tô ô làm vùng bị cắt đôi thì nó phải là màu kia.';

  @override
  String get g62Tip3 =>
      'Góc là chỗ mở đầu tốt: ô góc và hai ô kề thường quyết định lẫn nhau.';

  @override
  String get g62AllWhole => 'Cả hai vùng đều liền, không có khối 2×2.';

  @override
  String g62Blocks(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count khối 2×2 đang cùng một màu.',
    );
    return '$_temp0';
  }

  @override
  String get g62LightSplit => 'Vùng sáng đang bị chia nhiều mảnh.';

  @override
  String get g62DarkSplit => 'Vùng tối đang bị chia nhiều mảnh.';

  @override
  String get g62BothSplit => 'Cả hai vùng đang bị chia nhiều mảnh.';

  @override
  String g62CellsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Còn $count ô cần tô.',
    );
    return '$_temp0';
  }

  @override
  String get commonClearColours => 'Xóa màu đã tô';

  @override
  String get g62Light => 'sáng';

  @override
  String get g62Dark => 'tối';

  @override
  String get g62InBlock => 'trong khối 2×2 cùng màu';

  @override
  String get g63Objective =>
      'Trọn bộ domino được bày ngửa nhưng thiếu đường ranh giữa chúng. Ghép các ô kề nhau để tìm ra từng quân.';

  @override
  String get g63Rule1 => 'Mỗi quân domino phủ hai ô chung cạnh.';

  @override
  String get g63Rule2 =>
      'Mỗi quân trong bộ xuất hiện đúng một lần, nên không hai cặp nào đọc giống nhau.';

  @override
  String get g63Rule3 => 'Mỗi ô thuộc đúng một quân domino.';

  @override
  String get g63Rule4 =>
      'Chạm một ô rồi ô kề để ghép; chạm hai lần vào ô đã ghép để tách.';

  @override
  String get g63Tip1 =>
      'Bắt đầu với cặp số chỉ xuất hiện một lần trên cả lưới — quân đó chỉ có một chỗ.';

  @override
  String get g63Tip2 =>
      'Bảng đếm bên dưới cho biết còn thiếu quân nào. Số xuất hiện ở ít chỗ rất đáng xem.';

  @override
  String get g63Tip3 => 'Ô góc chỉ có hai ô kề, nên thường được xác định sớm.';

  @override
  String get g63AllFound => 'Đã tìm đủ mọi quân domino.';

  @override
  String g63UsedTwice(Object dominoes) {
    return 'Bạn đã dùng $dominoes hơn một lần.';
  }

  @override
  String get g63TapNeighbour => 'Giờ chạm một ô kề bên.';

  @override
  String g63StillToFind(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Còn $count quân cần tìm.',
    );
    return '$_temp0';
  }

  @override
  String get g63ClearPairings => 'Xóa các cặp đã ghép';

  @override
  String g63Set(Object range) {
    return 'Bộ $range';
  }

  @override
  String get g63RevealDomino => 'Mở một quân';

  @override
  String g63Domino(Object low, Object high) {
    return 'Domino $low $high';
  }

  @override
  String get g63ToFind => 'chưa tìm ra';

  @override
  String get g63Found => 'đã tìm';

  @override
  String get g63Paired => 'đã ghép';

  @override
  String get g63Unpaired => 'chưa ghép';

  @override
  String get g63Duplicate => 'quân bị trùng';

  @override
  String get g64Objective =>
      'Vẽ một vòng kín đi qua các vòng tròn. Vòng đi giữa các ô kề, không tự cắt và không cần đi qua mọi ô.';

  @override
  String get g64Rule1 =>
      'Vòng tròn trắng: đường đi thẳng qua, và phải rẽ ở ít nhất một trong hai ô hai bên.';

  @override
  String get g64Rule2 =>
      'Vòng tròn đen: đường rẽ tại đó, và phải đi thẳng qua cả hai ô ở hai phía.';

  @override
  String get g64Rule3 => 'Chạm giữa hai ô kề để vẽ hoặc xóa đoạn đó.';

  @override
  String get g64Rule4 => 'Mọi vòng tròn đều phải nằm trên đường vòng.';

  @override
  String get g64Tip1 =>
      'Vòng tròn đen ở viền lưới chỉ có một hướng rẽ, nên hãy bắt đầu ở đó.';

  @override
  String get g64Tip2 =>
      'Hai vòng trắng cạnh nhau đều phải đi thẳng, nên đường chạy thẳng qua cả hai rồi phải rẽ ngay sau đó.';

  @override
  String get g64Tip3 =>
      'Vòng đen cần hai ô đi thẳng mỗi phía, nên theo hướng đang đi nó không thể nằm sát biên.';

  @override
  String get g64AllDone => 'Một vòng, đúng mọi vòng tròn.';

  @override
  String get g64TapBetween => 'Chạm giữa hai ô để vẽ một đoạn.';

  @override
  String g64Branches(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ô có hơn hai đoạn.',
    );
    return '$_temp0';
  }

  @override
  String g64LooseEnds(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count đầu hở — vòng phải khép kín.',
    );
    return '$_temp0';
  }

  @override
  String g64CirclesBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vòng tròn chưa đúng.',
    );
    return '$_temp0';
  }

  @override
  String g64SegmentsDrawn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã vẽ $count đoạn.',
    );
    return '$_temp0';
  }

  @override
  String get g64EraseLoop => 'Xóa đường vòng';

  @override
  String get g64Circles => 'Vòng tròn';

  @override
  String get g64RevealSegment => 'Hiện một đoạn';

  @override
  String g64Segment(Object row1, Object col1, Object row2, Object col2) {
    return 'Đoạn giữa hàng $row1 cột $col1 và hàng $row2 cột $col2';
  }

  @override
  String get g64Drawn => 'đã vẽ';

  @override
  String get g65Objective =>
      'Tô một số ô sao cho mỗi góc có số chạm đúng bấy nhiêu ô tô, và mọi ô không tô vẫn liền nhau.';

  @override
  String get g65Rule1 =>
      'Số nằm ở góc, không nằm trong ô, và đếm các ô quanh góc đó — bốn ô ở trong lưới, hai ở cạnh, một ở góc lưới.';

  @override
  String get g65Rule2 =>
      'Các ô không tô tạo thành con lạch, phải liền một khối: nối cạnh với cạnh, không chỉ ở góc.';

  @override
  String get g65Rule3 => 'Chạm vào ô để đổi: trống, tô, để trống, trống.';

  @override
  String get g65Rule4 =>
      'Đánh dấu ô để trống là ghi chú cho bạn, và con lạch được xét theo các ô đó.';

  @override
  String get g65Tip1 =>
      'Số 0 quyết định ngay mọi ô quanh nó, và số 4 cũng vậy.';

  @override
  String get g65Tip2 =>
      'Góc của lưới chỉ chạm một ô, nên số đó chính là đáp án cho ô đó.';

  @override
  String get g65Tip3 =>
      'Coi chừng các ô tô chéo: hai ô chỉ gặp nhau ở góc không nối được con lạch, nên đường chéo cắt nó làm đôi.';

  @override
  String get g65AllDone => 'Mọi góc đều khớp và con lạch liền một khối.';

  @override
  String g65CornersBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count góc không thể thỏa mãn được nữa.',
    );
    return '$_temp0';
  }

  @override
  String get g65Split => 'Con lạch đang bị chia nhiều mảnh.';

  @override
  String get g65AllDecided => 'Mọi ô đã quyết định — hãy kiểm tra các góc.';

  @override
  String get g65ClearShading => 'Xóa các ô đã tô';

  @override
  String g65Corner(Object row, Object col, Object value) {
    return 'Góc $row, $col: $value';
  }

  @override
  String get g65CannotSatisfy => 'không thể thỏa mãn';

  @override
  String get g65Clear => 'để trống';

  @override
  String get g65BesideBroken => 'cạnh góc không thể thỏa mãn';

  @override
  String get commonTurn => 'Xoay';

  @override
  String get commonFlip => 'Lật';

  @override
  String get commonPickPieceFirst => 'Hãy chọn một mảnh trước.';

  @override
  String get commonPieceNoFit => 'Mảnh đó không vừa chỗ này.';

  @override
  String commonPiece(Object name) {
    return 'Mảnh $name';
  }

  @override
  String get commonInTray => 'trong khay';

  @override
  String commonOnBoardAt(Object row, Object col) {
    return 'trên bàn tại hàng $row, cột $col';
  }

  @override
  String commonTurnNumber(Object turn) {
    return 'lượt $turn';
  }

  @override
  String commonPiecesPlaced(Object placed, Object total) {
    return 'Đã đặt $placed/$total mảnh.';
  }

  @override
  String get g66Objective =>
      'Tô một hình chữ nhật quanh mỗi số, rộng đúng bằng số đó, chừa phần nước không tô liền một khối.';

  @override
  String get g66Rule1 =>
      'Mỗi khối tô là hình chữ nhật chứa đúng một số, và diện tích bằng số đó.';

  @override
  String get g66Rule2 =>
      'Hai hình chữ nhật tô không bao giờ chạm nhau, kể cả ở góc.';

  @override
  String get g66Rule3 => 'Các ô không tô phải liền nhau theo cạnh.';

  @override
  String get g66Rule4 => 'Không khối 2×2 nào được hoàn toàn không tô.';

  @override
  String get g66Rule5 => 'Chạm vào ô để đổi: trống, nước, tô, trống.';

  @override
  String get g66Tip1 =>
      'Số 1 tự là hình chữ nhật của nó, nên mọi ô quanh nó là nước.';

  @override
  String get g66Tip2 =>
      'Luật không 2×2 mới là luật quyết định: khối 2×2 toàn nước nghĩa là phải có hình chữ nhật lấn vào.';

  @override
  String get g66Tip3 =>
      'Số gần mép có ít hình để chọn — số 6 cách cạnh một ô chỉ có thể là 2×3.';

  @override
  String get g66AllDone => 'Mọi hình chữ nhật đều khớp và nước liền một khối.';

  @override
  String g66WaterBlocks(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count khối 2×2 toàn nước.',
    );
    return '$_temp0';
  }

  @override
  String get g66NotRectangle => 'Có khối tô không phải hình chữ nhật.';

  @override
  String get g66WrongNumber => 'Có khối tô không khớp số của nó.';

  @override
  String get g66CornerTouch => 'Hai khối tô chạm nhau ở góc.';

  @override
  String get g66WaterSplit => 'Nước đang bị chia nhiều mảnh.';

  @override
  String get g66AllDecided => 'Mọi ô đã quyết định — hãy kiểm tra các hình.';

  @override
  String commonCellsLeftToDecide(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Còn $count ô cần xác định.',
    );
    return '$_temp0';
  }

  @override
  String get g66Water => 'nước';

  @override
  String get g67Objective =>
      'Đặt tam giác đen vào các ô trắng sao cho mọi vùng trắng còn lại là hình chữ nhật — thẳng, hoặc nghiêng 45°.';

  @override
  String get g67Rule1 =>
      'Tam giác lấp nửa ô, cắt từ góc đến góc. Mỗi ô tối đa một.';

  @override
  String get g67Rule2 =>
      'Số trên tường đen đếm số tam giác trong các ô kề trực tiếp.';

  @override
  String get g67Rule3 =>
      'Chạm gần góc ô để đặt tam giác ở góc đó; chạm lại góc đó để bỏ.';

  @override
  String get g67Rule4 =>
      'Chạm giữa ô để chấm, ghi chú rằng ô đó không có tam giác.';

  @override
  String get g67Tip1 => 'Số 0 nghĩa là mọi ô cạnh nó giữ trắng hoàn toàn.';

  @override
  String get g67Tip2 =>
      'Hình chữ nhật nghiêng được viền toàn tam giác — bốn tam giác tạo hình thoi nhỏ nhất.';

  @override
  String get g67Tip3 =>
      'Góc trắng không bao giờ nhọn: nếu một vùng kết thúc bằng mũi 45° thì quanh đó có chỗ sai.';

  @override
  String get g67AllDone => 'Mọi vùng trắng đều là hình chữ nhật.';

  @override
  String g67NumbersBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count số không thể đạt được nữa.',
    );
    return '$_temp0';
  }

  @override
  String get g67NotRectangle =>
      'Có vùng trắng không còn thành hình chữ nhật được.';

  @override
  String get g67TapCorner => 'Chạm vào góc ô để đặt tam giác.';

  @override
  String g67TrianglesPlaced(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã đặt $count tam giác.',
    );
    return '$_temp0';
  }

  @override
  String get g67ClearTriangles => 'Xóa các tam giác';

  @override
  String get g67Triangles => 'Tam giác';

  @override
  String g67WallNumbered(Object number) {
    return 'tường ghi số $number';
  }

  @override
  String get g67CannotMeet => 'không thể đạt';

  @override
  String get commonSatisfied => 'đã đúng';

  @override
  String get g67TriNE => 'tam giác ở góc đông bắc';

  @override
  String get g67TriSE => 'tam giác ở góc đông nam';

  @override
  String get g67TriSW => 'tam giác ở góc tây nam';

  @override
  String get g67TriNW => 'tam giác ở góc tây bắc';

  @override
  String get g67Dotted => 'đã chấm';

  @override
  String get g67BreaksRectangle => 'phá hình chữ nhật';

  @override
  String get g68Objective =>
      'Xếp các khối lên bàn và xóa hàng càng lâu càng tốt.';

  @override
  String get g68Rule1 =>
      'Kéo khối từ khay lên bàn. Hoặc chạm vào khối, rồi chạm nơi đặt phần giữa của nó.';

  @override
  String get g68Rule2 => 'Hàng hoặc cột đầy ô sẽ được xóa ngay.';

  @override
  String get g68Rule3 =>
      'Khối không xoay được. Đặt đủ ba khối sẽ có bộ ba mới.';

  @override
  String get g68Rule4 => 'Ván kết thúc khi không khối còn lại nào vừa.';

  @override
  String get g68Rule5 =>
      'Mỗi ô đặt được 1 điểm. Một hàng 10 điểm, xóa nhiều hàng cùng lúc được nhiều hơn: 30 cho hai, 60 cho ba.';

  @override
  String get g68Tip1 =>
      'Chừa chỗ cho khối vuông 3×3 lớn và thanh năm ô — chúng cần nhiều chỗ nhất.';

  @override
  String get g68Tip2 => 'Xóa một hàng và một cột cùng lúc tính là hai hàng.';

  @override
  String get g68NoRoom => 'Không còn chỗ cho khối nào.';

  @override
  String get g68TapMiddle => 'Chạm nơi đặt phần giữa của khối.';

  @override
  String get g68DragHint =>
      'Kéo khối lên bàn, hoặc chạm vào nó rồi chạm một ô.';

  @override
  String get g68Lines => 'Hàng';

  @override
  String get g68NoRoomBanner => 'Hết chỗ rồi';

  @override
  String g68FinalScore(num count, Object score) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Điểm cuối: $score · $count hàng',
    );
    return '$_temp0';
  }

  @override
  String get g68Filled => 'đã lấp';

  @override
  String g68PieceOf(Object number) {
    return 'Khối $number/3';
  }

  @override
  String get g68Placed => 'đã đặt';

  @override
  String g68Squares(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ô',
    );
    return '$_temp0';
  }

  @override
  String g68Size(Object width, Object height) {
    return 'rộng $width, cao $height';
  }

  @override
  String get g68FitsNowhere => 'không vừa chỗ nào';

  @override
  String get g69Objective =>
      'Lấp đúng hình bóng tối bằng cả bảy mảnh: hai tam giác lớn, một tam giác vừa, hai tam giác nhỏ, một hình vuông và một hình bình hành.';

  @override
  String get g69Rule1 =>
      'Kéo mảnh từ khay lên bàn, hoặc chạm vào nó rồi chạm lên bàn.';

  @override
  String get g69Rule2 => 'Kéo mảnh trên bàn để di chuyển. Chạm để chọn.';

  @override
  String get g69Rule3 =>
      'Dùng các nút dưới bàn để xoay mảnh đã chọn một phần tư vòng, lật nó, hoặc đưa về khay.';

  @override
  String get g69Rule4 =>
      'Các mảnh không được chồng lên nhau hay thò ra ngoài. Cách xếp nào lấp kín hình đều được tính.';

  @override
  String get g69Tip1 =>
      'Đặt hai tam giác lớn trước — chúng định hình phần lớn.';

  @override
  String get g69Tip2 => 'Chỉ hình bình hành thay đổi khi lật.';

  @override
  String get g69Tip3 =>
      'Hình được vẽ xoay 45° so với tranh quen thuộc, nên hình vuông cổ điển đứng trên một góc.';

  @override
  String get g69Filled => 'Đã lấp kín hình bóng.';

  @override
  String get g69Overlap => 'Hai mảnh chồng lên nhau.';

  @override
  String get g69Spill => 'Có mảnh thò ra ngoài hình.';

  @override
  String get g69DragHint => 'Kéo một mảnh lên hình bóng.';

  @override
  String get g69BackToTray => 'Đưa về khay';

  @override
  String g69Board(Object name, Object covered) {
    return 'Bàn, hình bóng $name, đã phủ $covered/32 phần';
  }

  @override
  String get g69PieceLarge => 'tam giác lớn';

  @override
  String get g69PieceMedium => 'tam giác vừa';

  @override
  String get g69PieceSmall => 'tam giác nhỏ';

  @override
  String get g69PieceSquare => 'vuông';

  @override
  String get g69PieceParallelogram => 'bình hành';

  @override
  String get g69Square => 'Vuông';

  @override
  String get g69Rectangle => 'Chữ nhật';

  @override
  String get g69Triangle => 'Tam giác';

  @override
  String get g69Parallelogram => 'Bình hành';

  @override
  String get g69Trapezoid => 'Hình thang';

  @override
  String get g69House => 'Nhà';

  @override
  String get g69Arrow => 'Mũi tên';

  @override
  String get g69Hexagon => 'Lục giác';

  @override
  String get g69Sailboat => 'Thuyền buồm';

  @override
  String get g69Tent => 'Lều';

  @override
  String get g69Steps => 'Bậc thang';

  @override
  String get g69Bridge => 'Cây cầu';

  @override
  String get g69LetterT => 'Chữ T';

  @override
  String get g69Boot => 'Chiếc ủng';

  @override
  String get g69Rocket => 'Tên lửa';

  @override
  String get g69Hourglass => 'Đồng hồ cát';

  @override
  String get g69Lamp => 'Cái đèn';

  @override
  String get g69Chevron => 'Chữ V';

  @override
  String get g69Signpost => 'Biển chỉ đường';

  @override
  String get g69Turtle => 'Con rùa';

  @override
  String get g70Objective =>
      'Xếp cả mười hai pentomino vào hình chữ nhật, không hở và không chồng.';

  @override
  String get g70Rule1 =>
      'Chọn mảnh trong khay. Xoay hoặc lật bằng nút, rồi kéo lên bàn hoặc chạm nơi đặt phần giữa của nó.';

  @override
  String get g70Rule2 => 'Chạm vào mảnh trên bàn để nhấc lại.';

  @override
  String get g70Rule3 =>
      'Bàn nào cũng có đúng 60 ô — mười hai mảnh, mỗi mảnh năm ô.';

  @override
  String get g70Rule4 =>
      'Đồng hồ chạy từ mảnh đầu tiên. Thời gian tốt nhất được lưu cho từng bàn.';

  @override
  String get g70Tip1 =>
      'Lấp góc và viền trước; chữ X và chữ U rất khó đặt ở đó.';

  @override
  String get g70Tip2 =>
      'Khoảng hở bị bao kín có số ô không chia hết cho năm sẽ không bao giờ lấp được — gợi ý sẽ báo khi không thể hoàn thành.';

  @override
  String get g70Tip3 => '3×20 chỉ có hai đáp án. 6×10 có 2.339.';

  @override
  String get g70NoAnswer =>
      'Không thể giữ cả các mảnh này — không đáp án nào chứa chúng.';

  @override
  String get commonHintTimeout => 'Chưa tìm được gợi ý kịp lúc. Hãy thử lại.';

  @override
  String get g70AllFit => 'Cả mười hai mảnh đã vừa.';

  @override
  String get g70TurnHint =>
      'Xoay hoặc lật, rồi kéo vào hoặc chạm nơi muốn đặt.';

  @override
  String commonLevelNumber(Object number) {
    return 'Màn $number';
  }

  @override
  String get commonLevelPrevious => 'Màn trước';

  @override
  String get commonLevelNext => 'Màn sau';

  @override
  String get commonRestartDeal => 'Chơi lại ván bài này';

  @override
  String get commonPar => 'Chuẩn';

  @override
  String commonParIs(Object par) {
    return 'Mức chuẩn là $par.';
  }

  @override
  String commonPerfectPar(Object par) {
    return 'Lời giải hoàn hảo — mức chuẩn là $par.';
  }

  @override
  String get commonColorTeal => 'Xanh mòng két';

  @override
  String get commonColorIndigo => 'Chàm';

  @override
  String get commonColorBrown => 'Nâu';

  @override
  String get commonColorSilver => 'Bạc';

  @override
  String get g71Objective => 'Rót cho đến khi mỗi ống chỉ có một màu.';

  @override
  String get g71Rule1 =>
      'Chạm một ống, rồi chạm ống muốn rót vào. Lớp màu trên cùng được rót, nhiều nhất có thể.';

  @override
  String get g71Rule2 => 'Bạn có thể rót lên cùng màu hoặc vào ống trống.';

  @override
  String get g71Rule3 => 'Hoàn tác rút lại một nước. Ván nào cũng giải được.';

  @override
  String get g71Tip1 => 'Giữ một ống dự phòng trống càng lâu càng tốt.';

  @override
  String get g71Tip2 => 'Nếu bí, gợi ý cho biết thế này còn giải được không.';

  @override
  String get g71BallNoFit => 'Bóng đó không đặt vào đó được.';

  @override
  String get g71PourNoFit => 'Không rót vào đó được.';

  @override
  String get g71DeadEnd => 'Thế này không giải được — hãy hoàn tác vài nước.';

  @override
  String get g71AllSorted => 'Mọi ống đã đúng màu.';

  @override
  String get g71NoMoves => 'Hết nước đi — hoàn tác hoặc chơi lại.';

  @override
  String get g71TapBallTarget => 'Giờ chạm nơi muốn chuyển bóng trên cùng.';

  @override
  String get g71TapPourTarget => 'Giờ chạm nơi muốn rót.';

  @override
  String get g71TapTube =>
      'Chạm một ống, rồi ống muốn chuyển màu trên cùng tới.';

  @override
  String g71SortedIn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sắp xong sau $count nước',
    );
    return '$_temp0';
  }

  @override
  String g71Tube(Object number, Object count) {
    return 'Ống $number/$count';
  }

  @override
  String g71BottomToTop(Object colours) {
    return 'từ dưới lên: $colours';
  }

  @override
  String get g71Complete => 'xong';

  @override
  String get g72Objective =>
      'Rót cho đến khi mỗi ống chỉ một màu, qua từng màn.';

  @override
  String get g72Rule3 =>
      'Mỗi màn là một câu đố cố định — sáu màu lúc đầu, mười hai lúc cuối. Màn nào cũng giải được.';

  @override
  String get g72Tip1 =>
      'Lấp đầy một ống cùng màu sớm: nó giải phóng chỗ cho phần còn lại.';

  @override
  String get g72Tip2 => 'Dùng gợi ý để kiểm tra thế này còn giải được không.';

  @override
  String get g73Objective => 'Chuyển bóng cho đến khi mỗi ống chỉ một màu.';

  @override
  String get g73Rule1 =>
      'Chạm một ống, rồi chạm nơi chuyển quả bóng trên cùng. Mỗi lần một quả.';

  @override
  String get g73Rule2 => 'Bóng được đặt lên bóng cùng màu hoặc vào ống trống.';

  @override
  String get g73Tip1 =>
      'Chuyển từng quả tốn nhiều nước hơn rót — hãy tính thứ tự trước khi lấp ống dự phòng.';

  @override
  String get g74Objective => 'Nhảy chốt cho đến khi còn một — ở lỗ giữa.';

  @override
  String get g74Rule1 =>
      'Chạm một chốt, rồi chạm lỗ trống cách hai bước theo trên, dưới, trái hoặc phải. Chốt bị nhảy qua được bỏ đi.';

  @override
  String get g74Rule2 =>
      'Ván kết thúc khi hết nước nhảy. Còn một chốt ở giữa là hoàn hảo; còn càng ít chốt càng tốt.';

  @override
  String get g74Rule3 => 'Hoàn tác rút lại một nước nhảy.';

  @override
  String get g74Tip1 => 'Dọn các nhánh của chữ thập trước khi vào giữa.';

  @override
  String get g74Tip2 =>
      'Chốt bị bỏ lại ở góc nhánh sẽ không bao giờ tiếp cận lại được.';

  @override
  String get g74NoJump => 'Chốt đó không nhảy được.';

  @override
  String get g74BadJump => 'Chốt nhảy qua một chốt kề vào lỗ trống.';

  @override
  String get g74DeadEnd =>
      'Thế này không thể hoàn thành — hãy hoàn tác vài nước.';

  @override
  String get g74HintTimeout =>
      'Chưa tìm được gợi ý kịp lúc. Hãy hoàn tác và thử lại.';

  @override
  String get g74Solved => 'Còn một chốt, ở đúng lỗ đích.';

  @override
  String get g74NotOnFinish => 'Còn một chốt — nhưng không ở lỗ đích.';

  @override
  String g74Stuck(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hết nước nhảy. Còn $count chốt.',
    );
    return '$_temp0';
  }

  @override
  String get g74TapHole => 'Chạm lỗ được tô sáng để nhảy tới.';

  @override
  String get g74TapPeg => 'Chạm một chốt, rồi lỗ nó sẽ nhảy tới.';

  @override
  String get g74Pegs => 'Chốt';

  @override
  String get g74Jumps => 'Lần nhảy';

  @override
  String g74LeftCount(Object count) {
    return 'còn $count';
  }

  @override
  String get g74SolvedBang => 'Giải được!';

  @override
  String g74PegsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'còn $count chốt',
    );
    return '$_temp0';
  }

  @override
  String get g74LastPegFinish => 'Chốt cuối đứng đúng lỗ đích.';

  @override
  String get g74UndoTryAnother => 'Hoàn tác để thử cách khác.';

  @override
  String get g74NextPattern => 'Mẫu tiếp theo';

  @override
  String get g74PatternPrevious => 'Mẫu trước';

  @override
  String get g74PatternNext => 'Mẫu sau';

  @override
  String get g74Peg => 'chốt';

  @override
  String get g74FinishHole => 'lỗ đích';

  @override
  String get g74CanLand => 'nhảy tới được';

  @override
  String get g75Objective => 'Dọn mỗi mẫu còn một chốt, ở giữa hình thoi.';

  @override
  String get g75Rule2 =>
      'Mỗi màn bắt đầu từ một mẫu khác. Lỗ có vòng ở giữa là nơi chốt cuối phải đứng.';

  @override
  String get g75Rule3 =>
      'Hoàn tác rút lại một nước nhảy. Mẫu nào cũng giải được.';

  @override
  String get g75Tip1 =>
      'Làm từ ngoài vào: chốt xa tâm cần nhiều giúp đỡ nhất để quay về.';

  @override
  String get g75Tip2 =>
      'Gợi ý cũng cho biết khi thế cờ không còn hoàn thành được.';

  @override
  String get g75Cross => 'Thập tự';

  @override
  String get g75LowCross => 'Thập tự thấp';

  @override
  String get g75LongCross => 'Thập tự dài';

  @override
  String get g75Plus => 'Cộng';

  @override
  String get g75Tee => 'Chữ T';

  @override
  String get g75Arrow => 'Mũi tên';

  @override
  String get g75Fountain => 'Đài phun';

  @override
  String get g75Ring => 'Vòng';

  @override
  String get g75Pyramid => 'Tháp';

  @override
  String get g75Hourglass => 'Đồng hồ cát';

  @override
  String get g75Window => 'Cửa sổ';

  @override
  String get g75Diamond => 'Hình thoi';

  @override
  String get g75Square => 'Vuông';

  @override
  String get g76Objective =>
      'Trượt các xe khác sang để xe đỏ chạy ra qua lối bên phải.';

  @override
  String get g76Rule1 => 'Xe chỉ trượt tới lui theo làn của mình.';

  @override
  String get g76Rule2 =>
      'Kéo xe để trượt, hoặc chạm vào nó rồi chạm một ô trên làn.';

  @override
  String get g76Rule3 =>
      'Mỗi lần trượt là một nước, dù xa đến đâu. Mức chuẩn là số nước ít nhất của màn.';

  @override
  String get g76Tip1 =>
      'Suy ngược: xe nào phải đi trước khi xe đang chặn xe đỏ đi được?';

  @override
  String get g76Tip2 => 'Gợi ý luôn cho nước đầu của một lời giải ngắn nhất.';

  @override
  String get g76CarBlocked =>
      'Xe đó bị chặn phía trước. Lùi lại, hoặc dọn đường.';

  @override
  String get g76BlockNoSlide => 'Khối đó không trượt tới đó được.';

  @override
  String get g76WayOut => 'Đường ra đã thông!';

  @override
  String get g76LotEmpty => 'Bãi xe đã trống!';

  @override
  String get g76DragCar => 'Kéo xe theo làn, hoặc chạm vào xe rồi chạm một ô.';

  @override
  String get g76DragBlock =>
      'Kéo khối theo làn, hoặc chạm vào khối rồi chạm một ô.';

  @override
  String get g76TapLane => 'Chạm một ô trên làn để trượt tới đó.';

  @override
  String g76TapCar(Object count) {
    return 'Chạm xe để chạy tới, hoặc kéo nó. Còn $count.';
  }

  @override
  String get g76FacingRight => 'quay sang phải';

  @override
  String get g76FacingLeft => 'quay sang trái';

  @override
  String get g76FacingDown => 'quay xuống dưới';

  @override
  String get g76FacingUp => 'quay lên trên';

  @override
  String get g76LyingAcross => 'nằm ngang';

  @override
  String get g76StandingUp => 'nằm dọc';

  @override
  String g76Target(Object letter) {
    return 'Mục tiêu $letter';
  }

  @override
  String g76Vehicle(Object letter) {
    return 'Xe $letter';
  }

  @override
  String g76FromTo(Object row1, Object col1, Object row2, Object col2) {
    return 'từ hàng $row1 cột $col1 đến hàng $row2 cột $col2';
  }

  @override
  String get g77Objective =>
      'Trượt các khối gỗ cho đến khi khối đỏ trượt ra được qua khe bên phải.';

  @override
  String get g77Rule1 => 'Khối dài trượt trái phải; khối cao trượt lên xuống.';

  @override
  String get g77Rule2 =>
      'Kéo khối để trượt, hoặc chạm vào nó rồi chạm một ô trên làn.';

  @override
  String get g77Rule3 =>
      'Mỗi lần trượt là một nước, dù xa đến đâu. Mức chuẩn là số nước ít nhất của màn.';

  @override
  String get g77Tip1 =>
      'Tìm khối đang chắn đường khối đỏ, rồi xem cái gì đang chắn khối đó.';

  @override
  String get g77Tip2 => 'Ba mươi màn, từ hai nước đến hai mươi lăm nước.';

  @override
  String get g78Objective => 'Đưa mọi xe ra khỏi bãi.';

  @override
  String get g78Rule1 =>
      'Xe chạy ra theo hướng đầu xe — hướng đèn pha chiếu — khi không có gì chắn đến mép bãi.';

  @override
  String get g78Rule2 =>
      'Chạm xe để chạy tới xa nhất có thể, ra ngoài nếu đường thông. Kéo xe để lùi hoặc dịch theo làn.';

  @override
  String get g78Rule3 =>
      'Mỗi lần chạy hoặc trượt là một nước. Mức chuẩn là số nước ít nhất của màn.';

  @override
  String get g78Tip1 =>
      'Xe bị chặn phía trước có thể phải lùi để xe ngang đi qua.';

  @override
  String get g78Tip2 => 'Xe quay mặt vào làn trống luôn đi được trước.';

  @override
  String get g79Objective =>
      'Đặt và xoay các mảnh sao cho mọi cặp cạnh chạm nhau đều khớp, các cạnh phẳng nằm vòng ngoài.';

  @override
  String get g79Rule1 =>
      'Chạm vào mảnh để xoay một phần tư vòng theo chiều kim đồng hồ.';

  @override
  String get g79Rule2 =>
      'Kéo một mảnh lên mảnh khác để đổi chỗ — hoặc nhấn giữ một mảnh rồi chạm nơi muốn đặt.';

  @override
  String get g79Rule3 => 'Hai cạnh khớp khi cùng màu và cùng ký hiệu.';

  @override
  String get g79Tip1 =>
      'Mảnh có hai cạnh phẳng là mảnh góc; một cạnh phẳng là mảnh viền.';

  @override
  String get g79Tip2 => 'Ghép viền trước, rồi làm vào trong.';

  @override
  String get g79RedCircle => 'hình tròn đỏ';

  @override
  String get g79BlueTriangle => 'tam giác lam';

  @override
  String get g79YellowSquare => 'hình vuông vàng';

  @override
  String get g79GreenDiamond => 'hình thoi xanh lá';

  @override
  String get g79Flat => 'phẳng';

  @override
  String get g79AllMatch => 'Mọi cạnh đều khớp.';

  @override
  String get g79TapWhere => 'Chạm nơi muốn đặt mảnh này.';

  @override
  String g79EdgesWrong(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cạnh chưa khớp.',
    );
    return '$_temp0';
  }

  @override
  String g79RoughBorder(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cạnh có hình đang nằm ngoài viền.',
    );
    return '$_temp0';
  }

  @override
  String get g79TapTurn => 'Chạm để xoay, kéo để đổi chỗ.';

  @override
  String get g79HideMismatches => 'Ẩn chỗ không khớp';

  @override
  String get g79ShowMismatches => 'Hiện chỗ không khớp';

  @override
  String get g79PlacePiece => 'Đặt một mảnh';

  @override
  String g79PieceEdges(Object north, Object east, Object south, Object west) {
    return 'mảnh với bắc $north, đông $east, nam $south, tây $west';
  }

  @override
  String get g79PickedUp => 'đã nhấc';

  @override
  String get g80Objective => 'Đặt gương sao cho tia laser đi qua mọi đích.';

  @override
  String get g80Rule1 =>
      'Chạm ô trống để đặt gương; chạm lại để xoay, lần thứ ba để bỏ.';

  @override
  String get g80Rule2 => 'Mỗi màn cho đúng số gương cần dùng — không hơn.';

  @override
  String get g80Rule3 =>
      'Tường chặn tia. Gương xám cố định. Đích để tia đi xuyên qua.';

  @override
  String get g80Tip1 => 'Lần tia ngược từ đích cuối cùng.';

  @override
  String get g80Tip2 =>
      'Gương cố định có thể giúp bạn tiết kiệm một gương của mình.';

  @override
  String get g80NoMirrors => 'Hết gương — hãy di chuyển một gương đã đặt.';

  @override
  String get g80AllLit => 'Mọi đích đã sáng.';

  @override
  String g80TargetsLit(num all, Object lit) {
    String _temp0 = intl.Intl.pluralLogic(
      all,
      locale: localeName,
      other: 'Đã sáng $lit/$all đích.',
    );
    return '$_temp0';
  }

  @override
  String get g80Mirrors => 'Gương';

  @override
  String get g80Lit => 'Đã sáng';

  @override
  String get g80Target => 'đích';

  @override
  String get g80TargetLit => 'đã sáng';

  @override
  String get g80YourMirror => 'gương của bạn';

  @override
  String get g80FixedMirror => 'gương cố định';

  @override
  String get commonRestartPuzzle => 'Giải lại từ đầu';

  @override
  String commonRowNumber(Object number) {
    return 'Hàng $number';
  }

  @override
  String get commonColorAmber => 'Hổ phách';

  @override
  String get g81Objective =>
      'Tìm các gương giấu trong hộp, dùng càng ít tia laser càng tốt.';

  @override
  String get g81Rule1 =>
      'Chạm vào cổng ở viền để bắn tia vào. Cổng vào và cổng ra được đánh cùng một số.';

  @override
  String get g81Rule2 => 'Chạm ô để đánh dấu gương ở đó: / rồi \\ rồi trống.';

  @override
  String get g81Rule3 =>
      'Nhấn Kiểm tra khi bạn nghĩ đã tìm đúng. Bạn đúng khi mọi tia đi ra khỏi hộp của bạn y như hộp thật. Kiểm tra sai bị cộng 5.';

  @override
  String get g81Tip1 =>
      'Tia đi ra đối diện nơi đi vào thì không gặp gương nào.';

  @override
  String get g81Tip2 =>
      'Điểm là số tia đã bắn cộng số lần kiểm tra sai — càng thấp càng tốt.';

  @override
  String get g81Top => 'trên';

  @override
  String get g81Right => 'phải';

  @override
  String get g81Bottom => 'dưới';

  @override
  String get g81Left => 'trái';

  @override
  String get g81AlreadyFired => 'Đã bắn rồi — tia đó đã cho bạn biết hết.';

  @override
  String g81NotYet(num count, Object cost) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Chưa đúng: $count tia sẽ đi ra khác. Bị cộng $cost.',
    );
    return '$_temp0';
  }

  @override
  String get g81FoundThem => 'Bạn đã tìm ra.';

  @override
  String get g81TapPort => 'Chạm cổng ở viền để bắn tia laser.';

  @override
  String g81MirrorsMarked(Object marked, Object total) {
    return 'Đã đánh dấu $marked/$total gương.';
  }

  @override
  String get g81RestartBox => 'Làm lại hộp này';

  @override
  String get g81Lasers => 'Tia bắn';

  @override
  String g81FoundScore(Object score) {
    return 'Tìm ra với số điểm $score';
  }

  @override
  String g81LasersCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tia laser',
    );
    return '$_temp0';
  }

  @override
  String g81WrongChecks(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lần kiểm tra sai',
    );
    return '$_temp0';
  }

  @override
  String get g81NewBox => 'Hộp mới';

  @override
  String get commonCheck => 'Kiểm tra';

  @override
  String get g81ShowMirror => 'Hiện một gương';

  @override
  String g81Port(Object side, Object number) {
    return 'Cổng $side $number';
  }

  @override
  String get g81Fire => 'bắn';

  @override
  String g81Shot(Object label) {
    return 'đã bắn $label';
  }

  @override
  String get g81Mirror => 'gương';

  @override
  String get g81Marked => 'có dấu';

  @override
  String get g82Objective =>
      'Gạch bớt số sao cho số còn lại trong mỗi hàng, cột cộng bằng gợi ý bên cạnh — không chữ số nào lặp trong hàng hoặc cột.';

  @override
  String get g82Rule1 => 'Chạm số để gạch; chạm lại để khôi phục.';

  @override
  String get g82Rule2 =>
      'Nhấn giữ một số để khoanh, đánh dấu chắc chắn giữ lại.';

  @override
  String get g82Rule3 =>
      'Gợi ý bên phải là tổng của hàng; bên dưới là của cột. Mỗi câu đố có đúng một đáp án.';

  @override
  String get g82Tip1 =>
      'Hai chữ số giống nhau trong một hàng: phải bỏ ít nhất một.';

  @override
  String get g82Tip2 => 'Hàng có tổng các số đã bằng gợi ý thì giữ tất cả.';

  @override
  String get g82AllMet => 'Mọi tổng đều đạt, không trùng.';

  @override
  String g82Repeats(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count số bị lặp trong hàng hoặc cột đã đủ.',
    );
    return '$_temp0';
  }

  @override
  String g82SumsMet(Object met, Object total) {
    return 'Đạt $met/$total tổng.';
  }

  @override
  String get g82HideRepeats => 'Ẩn số trùng';

  @override
  String get g82ShowRepeats => 'Hiện số trùng';

  @override
  String g82Clue(Object what, Object target, Object sum) {
    return '$what, đích $target, hiện $sum';
  }

  @override
  String get g82CrossedOut => 'đã gạch';

  @override
  String get g82Circled => 'đã khoanh';

  @override
  String get g82RepeatsLine => 'trùng trong hàng đã đủ';

  @override
  String get g83Objective =>
      'Điền lưới sao cho mỗi hàng, cột và vùng viền đậm chứa mỗi chữ số một lần.';

  @override
  String get g83Rule1 =>
      'Các vùng có hình bất kỳ: viền đậm, mỗi vùng có số ô bằng bề rộng lưới.';

  @override
  String get g83Rule2 =>
      'Chạm vào ô, rồi chọn chữ số. Chữ số phạm luật sẽ chuyển đỏ.';

  @override
  String get g83Rule3 => 'Mỗi câu đố có đúng một đáp án.';

  @override
  String get g83Tip1 =>
      'Vùng lồi ra một hàng hay cột có thể buộc chữ số vào phần hàng nằm ngoài vùng.';

  @override
  String get g83ClearDigits => 'Xóa số tôi điền';

  @override
  String get g83Empty => 'Trống';

  @override
  String get g83Dealing => 'Đang tạo câu đố…';

  @override
  String g83InCage(Object count, Object sum) {
    return 'trong lồng $count ô có tổng $sum';
  }

  @override
  String g83ArrowCircle(Object count) {
    return 'vòng tròn của mũi tên $count ô';
  }

  @override
  String get g83OnArrow => 'trên mũi tên';

  @override
  String get g84Objective =>
      'Điền lưới sao cho mỗi hàng, cột và khối chứa mỗi chữ số một lần — và tổng chữ số dọc mỗi mũi tên bằng số trong vòng tròn của nó.';

  @override
  String get g84Rule1 =>
      'Mũi tên bắt đầu từ vòng tròn. Các ô trên thân cộng lại bằng chữ số trong vòng; chúng được lặp nếu không chung hàng, cột hay khối.';

  @override
  String get g84Tip1 =>
      'Số trong vòng tròn luôn lớn hơn mọi chữ số trên mũi tên của nó.';

  @override
  String get g84Tip2 =>
      'Mũi tên hai ô trên lưới 1–9 không bao giờ có vòng tròn là 1 hoặc 2.';

  @override
  String get g85Objective =>
      'Điền lưới sao cho mỗi hàng, cột và khối chứa mỗi chữ số một lần — và tổng chữ số trong mỗi lồng viền đứt bằng số nhỏ ở góc.';

  @override
  String get g85Rule1 => 'Không chữ số nào lặp trong một lồng.';

  @override
  String get g85Rule3 =>
      'Mỗi câu đố có đúng một đáp án, thường không cho sẵn chữ số nào.';

  @override
  String get g85Tip1 =>
      'Mỗi hàng, cột, khối có cùng tổng: 21 trên lưới 6×6, 45 trên lưới 9×9.';

  @override
  String get g85Tip2 => 'Lồng hai ô có tổng 3 chỉ có thể là 1 và 2.';

  @override
  String get g86Objective =>
      'Đặt N quân hậu trên bàn N×N sao cho không hai quân nào chung hàng, cột hay đường chéo — rồi tìm mọi cách khác.';

  @override
  String get g86Rule1 => 'Chạm ô để đặt hậu; chạm lại để bỏ.';

  @override
  String get g86Rule2 =>
      'Các hậu ăn nhau chuyển đỏ. Ô tô đậm đang bị tấn công.';

  @override
  String get g86Rule3 =>
      'Mỗi cỡ có số đáp án cố định: 2 trên 4×4, 92 trên 8×8. Đáp án tìm được đều được lưu.';

  @override
  String get g86Tip1 =>
      'Mỗi hàng và mỗi cột một hậu — bắt đầu từ hàng trên cùng rồi đi xuống.';

  @override
  String get g86Tip2 => 'Hậu ở góc chặn cả một đường chéo.';

  @override
  String get g86HintSolved => 'Giải nhờ gợi ý — không thêm vào bộ sưu tập.';

  @override
  String get g86FoundBefore =>
      'Bạn đã tìm ra cách này rồi. Xóa bàn và thử cách khác.';

  @override
  String get g86NoAnswer =>
      'Không đáp án nào giữ các hậu này — hãy bỏ bớt một quân.';

  @override
  String get g86NoAttack => 'Không hậu nào ăn hậu nào.';

  @override
  String g86UnderAttack(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count quân hậu đang bị tấn công.',
    );
    return '$_temp0';
  }

  @override
  String g86LeftToPlace(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Còn $count hậu cần đặt.',
    );
    return '$_temp0';
  }

  @override
  String get g86HideAttacked => 'Ẩn ô bị tấn công';

  @override
  String get g86ShowAttacked => 'Hiện ô bị tấn công';

  @override
  String get g86Queens => 'Hậu';

  @override
  String get g86NewAnswer => 'Đáp án mới!';

  @override
  String g86AllFound(Object total, Object size) {
    return 'Bạn đã tìm đủ $total đáp án cho $size×$size.';
  }

  @override
  String g86FoundOf(Object found, Object total, Object size) {
    return 'Đã tìm $found/$total đáp án cho $size×$size.';
  }

  @override
  String get g86FindAnother => 'Tìm cách khác';

  @override
  String get g86Clear => 'Xóa hết';

  @override
  String get g86Queen => 'hậu';

  @override
  String get g86UnderAttackState => 'bị tấn công';

  @override
  String get g86Attacked => 'bị ăn';

  @override
  String get g87Objective =>
      'Di chuyển quân mã sao cho nó đặt chân lên mỗi ô trên bàn đúng một lần.';

  @override
  String get g87Rule1 =>
      'Chạm một ô để đặt mã làm điểm đầu. Trên bàn 5×5 chỉ các ô được đánh dấu mới bắt đầu được hành trình.';

  @override
  String get g87Rule2 =>
      'Sau đó chạm ô được tô sáng: mã đi hai ô theo một hướng và một ô theo hướng kia.';

  @override
  String get g87Rule3 =>
      'Hoàn tác rút lại một nước. Con số cho biết mỗi ô được ghé lúc nào.';

  @override
  String get g87Tip1 => 'Ghé trước những ô ít đường ra — góc và viền.';

  @override
  String get g87Tip2 =>
      'Luôn đi tới ô có ít nước tiếp theo nhất gần như luôn tìm ra hành trình.';

  @override
  String get g87NoStart =>
      'Không hành trình nào bắt đầu từ đó — hãy chọn ô được đánh dấu.';

  @override
  String get g87BadMove =>
      'Mã đi hai ô một hướng và một ô hướng kia, tới ô chưa ghé.';

  @override
  String get g87TapMarked => 'Chạm ô được đánh dấu để bắt đầu.';

  @override
  String get g87NoTourQuick =>
      'Chưa tìm nhanh được hành trình từ đây — thử hoàn tác.';

  @override
  String get g87NoTourFinish =>
      'Không thể hoàn thành hành trình từ đây — hãy hoàn tác vài nước.';

  @override
  String get g87AllVisited => 'Đã ghé mọi ô!';

  @override
  String get g87TapPlace => 'Chạm một ô để đặt quân mã.';

  @override
  String g87StuckAfter(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hết nước sau $count ô — hoàn tác để thử cách khác.',
    );
    return '$_temp0';
  }

  @override
  String g87SquaresLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Còn $count ô.',
    );
    return '$_temp0';
  }

  @override
  String get g87Visited => 'Đã ghé';

  @override
  String get g87FullTour => 'Trọn hành trình!';

  @override
  String g87StuckBanner(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bị kẹt sau $count ô',
    );
    return '$_temp0';
  }

  @override
  String g87AllSquares(Object count) {
    return 'Đủ $count ô, mỗi ô một lần.';
  }

  @override
  String get g87UndoAnother => 'Hoàn tác để tìm đường khác.';

  @override
  String g87Knight(Object move) {
    return 'quân mã, nước $move';
  }

  @override
  String g87VisitedOn(Object move) {
    return 'ghé ở nước $move';
  }

  @override
  String get g87NotVisited => 'chưa ghé';

  @override
  String get g87CanJump => 'mã nhảy tới được';

  @override
  String get g87CanStart => 'bắt đầu được từ đây';

  @override
  String get g88Objective =>
      'Tô mọi quốc gia sao cho hai nước chung biên giới không trùng màu.';

  @override
  String get g88Rule1 =>
      'Chọn màu bên dưới, rồi chạm vào nước để tô. Chạm lại với cùng màu, hoặc dùng tẩy, để xóa.';

  @override
  String get g88Rule2 =>
      'Các nước chỉ gặp nhau ở góc không coi là chung biên giới.';

  @override
  String get g88Rule3 =>
      'Nước có chấm đã được tô sẵn và không đổi được. Chúng chỉ cho đúng một đáp án.';

  @override
  String get g88Rule4 => 'Biên giới giữa hai nước cùng màu sẽ chuyển đỏ.';

  @override
  String get g88Tip1 =>
      'Tìm nước có các hàng xóm đã dùng ba màu: nó phải nhận màu thứ tư.';

  @override
  String get g88Tip2 =>
      'Mỗi màu có ký hiệu riêng, nên phân biệt được mà không cần nhìn màu.';

  @override
  String g88ColouredIn(Object time) {
    return 'Tô xong trong $time';
  }

  @override
  String g88Countries(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nước',
    );
    return '$_temp0';
  }

  @override
  String get g88NewMap => 'Bản đồ mới';

  @override
  String get g88AllColoured => 'Mọi nước đã được tô!';

  @override
  String g88Clashes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nước trùng màu với hàng xóm.',
    );
    return '$_temp0';
  }

  @override
  String get g88PickColour => 'Chọn màu, rồi chạm vào một nước.';

  @override
  String g88Paint(Object colour) {
    return 'Tô $colour';
  }

  @override
  String get g88Eraser => 'Tẩy';

  @override
  String g88Country(Object number) {
    return 'Nước $number';
  }

  @override
  String get g88Uncoloured => 'chưa tô';

  @override
  String g88Borders(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'giáp $count nước',
    );
    return '$_temp0';
  }

  @override
  String get g88Clash => 'trùng màu hàng xóm';

  @override
  String get g89Objective => 'Vẽ qua mọi đường đúng một lần mà không nhấc bút.';

  @override
  String get g89Rule1 =>
      'Chạm một chấm để đặt bút, rồi kéo theo các đường — hoặc chạm lần lượt các chấm có vòng.';

  @override
  String get g89Rule2 =>
      'Mỗi đường chỉ vẽ một lần. Hoàn tác rút lại đường vừa vẽ.';

  @override
  String get g89Rule3 =>
      'Nếu các đường còn lại không thể vẽ hết được nữa, bạn được báo ngay.';

  @override
  String get g89Tip1 =>
      'Đếm số đường ở mỗi chấm. Nếu hai chấm có số lẻ, bắt đầu ở một trong hai — nét vẽ kết thúc ở chấm kia.';

  @override
  String get g89Tip2 =>
      'Tránh đi qua đường là lối duy nhất trở lại những đường chưa vẽ.';

  @override
  String get g89AllDrawn => 'Đã vẽ mọi đường!';

  @override
  String get g89TouchDot => 'Chạm một chấm để đặt bút.';

  @override
  String get g89Stuck => 'Chấm này hết đường — hãy hoàn tác.';

  @override
  String get g89CannotFinish =>
      'Không thể vẽ hết các đường còn lại — hãy hoàn tác.';

  @override
  String g89LinesLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Còn $count đường.',
    );
    return '$_temp0';
  }

  @override
  String get g89RestartDrawing => 'Vẽ lại hình này';

  @override
  String get g89Lines => 'Đường';

  @override
  String g89DrawnIn(Object time) {
    return 'Vẽ xong trong $time';
  }

  @override
  String get g89NewDrawing => 'Hình mới';

  @override
  String g89LinesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count đường',
    );
    return '$_temp0';
  }

  @override
  String commonDot(Object number) {
    return 'Chấm $number';
  }

  @override
  String g89LinesLeftOf(num total, Object left) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'còn $left/$total đường',
    );
    return '$_temp0';
  }

  @override
  String get g89PenHere => 'bút ở đây';

  @override
  String get g89CanDraw => 'vẽ tới được';

  @override
  String get g90Objective =>
      'Tìm các bộ ba cho đến hết bài, càng nhanh càng tốt.';

  @override
  String get g90Rule1 =>
      'Mỗi lá có bốn đặc điểm: số ký hiệu, màu, hình và kiểu tô.';

  @override
  String get g90Rule2 =>
      'Ba lá là một bộ ba khi mỗi đặc điểm giống nhau ở cả ba, hoặc khác nhau ở cả ba.';

  @override
  String get g90Rule3 =>
      'Chạm ba lá. Đúng bộ thì chúng được lấy đi và thay mới; sai thì bạn được biết đặc điểm nào làm hỏng.';

  @override
  String get g90Rule4 =>
      'Khi trên bàn không còn bộ ba, ba lá nữa được chia thêm.';

  @override
  String get g90Tip1 =>
      'Hai lá bất kỳ có đúng một lá hoàn thành bộ. Chọn hai lá, tính ra lá thứ ba rồi tìm nó.';

  @override
  String get g90Tip2 =>
      'Gợi ý chọn hai lá của một bộ, nhưng khi đó thời gian không được tính.';

  @override
  String g90Circles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hình tròn',
    );
    return '$_temp0';
  }

  @override
  String g90Triangles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tam giác',
    );
    return '$_temp0';
  }

  @override
  String g90Squares(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hình vuông',
    );
    return '$_temp0';
  }

  @override
  String get g90Blue => 'lam';

  @override
  String get g90Amber => 'hổ phách';

  @override
  String get g90Pink => 'hồng';

  @override
  String get g90Solid => 'tô đặc';

  @override
  String get g90Striped => 'kẻ sọc';

  @override
  String get g90Outlined => 'chỉ viền';

  @override
  String get g90FeatCount => 'số lượng';

  @override
  String get g90FeatColour => 'màu';

  @override
  String get g90FeatShape => 'hình';

  @override
  String get g90FeatFill => 'kiểu tô';

  @override
  String g90NotTriple(Object features) {
    return 'Không phải bộ ba — không giống hết cũng không khác hết: $features.';
  }

  @override
  String get g90Triple => 'Trúng bộ!';

  @override
  String get g90CardsAdded => 'Không có bộ ba trên bàn — thêm 3 lá.';

  @override
  String get g90HintPicked => 'Đã chọn hai lá của một bộ — hãy tìm lá thứ ba.';

  @override
  String g90DeckCleared(Object time) {
    return 'Hết bài trong $time';
  }

  @override
  String g90TriplesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bộ ba',
    );
    return '$_temp0';
  }

  @override
  String g90MissesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lần sai',
    );
    return '$_temp0';
  }

  @override
  String g90DeckLine(Object deck, Object misses) {
    return 'Nọc: $deck  ·  Sai: $misses';
  }

  @override
  String get g90TapThree => 'Chạm ba lá tạo thành một bộ ba.';

  @override
  String g90Card(Object number) {
    return 'Lá $number';
  }

  @override
  String get commonPicked => 'đã chọn';

  @override
  String get g93Objective => 'Tìm quy luật của năm số và đưa ra số thứ sáu.';

  @override
  String get g93Rule1 =>
      'Gõ đáp án trên bàn phím số rồi nhấn Kiểm tra. Bạn có hai lần thử.';

  @override
  String get g93Rule2 =>
      'Mỗi câu chỉ có một đáp án trong 50 loại dãy trò chơi biết; quy luật được hiện sau đó.';

  @override
  String get g93Rule3 =>
      'Trả lời đúng liên tiếp tạo chuỗi. Sai, bỏ cuộc hoặc bỏ qua làm mất chuỗi; đúng sau gợi ý thì giữ chuỗi nhưng không cộng thêm.';

  @override
  String get g93Tip1 =>
      'Xem khoảng cách giữa các số. Nếu khoảng cách thay đổi, xem khoảng cách của các khoảng cách.';

  @override
  String get g93Tip2 =>
      'Nếu số tăng rất nhanh, thử chia mỗi số cho số trước nó.';

  @override
  String get g93Tip3 => 'Gợi ý sẽ hiện các khoảng cách.';

  @override
  String g93NotValue(Object value) {
    return 'Không phải $value — còn một lần thử.';
  }

  @override
  String get g93Tries => 'Lần thử';

  @override
  String g93SeqLabel(Object terms) {
    return 'Dãy $terms, rồi đến gì?';
  }

  @override
  String g93YourAnswer(Object answer) {
    return 'Đáp án của bạn $answer';
  }

  @override
  String g93Gaps(Object gaps) {
    return 'Khoảng cách: $gaps';
  }

  @override
  String get g93NextSequence => 'Dãy tiếp theo';

  @override
  String get g93GiveUp => 'Bỏ cuộc';

  @override
  String get g93RightHint => 'Đúng — có gợi ý.';

  @override
  String g93AnswerIs(Object answer) {
    return 'Đáp án là $answer.';
  }

  @override
  String g93SeqAdd(Object a) {
    return 'Mỗi lần cộng $a.';
  }

  @override
  String g93SeqTakeAway(Object a) {
    return 'Mỗi lần trừ $a.';
  }

  @override
  String get g93SeqDoubleEach => 'Mỗi lần nhân đôi.';

  @override
  String get g93SeqTriple => 'Mỗi lần nhân 3.';

  @override
  String get g93SeqTimesTen => 'Mỗi lần nhân 10.';

  @override
  String get g93SeqHalve => 'Mỗi lần chia đôi.';

  @override
  String get g93SeqSquares => 'Số chính phương: n × n.';

  @override
  String g93SeqTwoSteps(Object a, Object b) {
    return 'Lần lượt cộng $a, rồi $b.';
  }

  @override
  String get g93SeqEachTwice => 'Mỗi số hai lần, đếm tăng dần.';

  @override
  String get g93SeqTriangles => 'Số tam giác: mỗi lần cộng thêm một đơn vị.';

  @override
  String get g93SeqCubes => 'Số lập phương: n × n × n.';

  @override
  String get g93SeqAddTwoBefore => 'Cộng hai số đứng trước.';

  @override
  String get g93SeqTimesFour => 'Mỗi lần nhân 4.';

  @override
  String get g93SeqTimesFive => 'Mỗi lần nhân 5.';

  @override
  String g93SeqStepGrowsOne(Object a, Object b, Object c) {
    return 'Cộng $a, rồi $b, rồi $c: bước tăng 1.';
  }

  @override
  String g93SeqStepGrowsMore(Object a, Object b, Object c, Object k) {
    return 'Cộng $a, rồi $b, rồi $c: bước tăng $k.';
  }

  @override
  String g93SeqSquaresPlus(Object a) {
    return 'Số chính phương cộng $a.';
  }

  @override
  String get g93SeqSquaresMinusOne => 'Số chính phương trừ 1.';

  @override
  String g93SeqDoubleAdd(Object a) {
    return 'Nhân đôi, rồi cộng $a.';
  }

  @override
  String g93SeqDoubleTakeAway(Object a) {
    return 'Nhân đôi, rồi trừ $a.';
  }

  @override
  String g93SeqTripleTakeAway(Object a) {
    return 'Nhân 3, rồi trừ $a.';
  }

  @override
  String get g93SeqPrimes => 'Số nguyên tố.';

  @override
  String get g93SeqOblong => 'n × (n + 1): 1 × 2, 2 × 3, 3 × 4, v.v.';

  @override
  String g93SeqStepDoubles(Object a, Object b, Object c) {
    return 'Cộng $a, rồi $b, rồi $c: bước gấp đôi.';
  }

  @override
  String get g93SeqOddSquares => 'Bình phương các số lẻ.';

  @override
  String get g93SeqSquaresDown => 'Số chính phương, đếm giảm dần.';

  @override
  String g93SeqUpDown(Object a, Object b) {
    return 'Lần lượt cộng $a, rồi trừ $b.';
  }

  @override
  String g93SeqTwoSequences(Object a, Object b) {
    return 'Hai dãy xen kẽ: một dãy cộng $a, dãy kia cộng $b.';
  }

  @override
  String get g93SeqPowersMinusOne => 'Nhỏ hơn 2, 4, 8, 16, v.v. đúng 1 đơn vị.';

  @override
  String g93SeqDoubleAddTurn(Object a) {
    return 'Lần lượt nhân đôi, rồi cộng $a.';
  }

  @override
  String get g93SeqTimesOneMore => 'Nhân 2, rồi 3, rồi 4, v.v.';

  @override
  String get g93SeqAddThreeBefore => 'Cộng ba số đứng trước.';

  @override
  String get g93SeqDoubleAddBefore =>
      'Nhân đôi số cuối rồi cộng số đứng trước nó.';

  @override
  String get g93SeqStepsSquares =>
      'Cộng 1, rồi 4, rồi 9, rồi 16: các số chính phương.';

  @override
  String get g93SeqStepsPrimes =>
      'Cộng 2, rồi 3, rồi 5, rồi 7: các số nguyên tố.';

  @override
  String get g93SeqTetrahedral => 'Lần lượt cộng các số tam giác 1, 3, 6, 10 …';

  @override
  String get g93SeqCubesPlusOne => 'Số lập phương cộng 1.';

  @override
  String get g93SeqCentredSquares => 'Cộng 4, rồi 8, rồi 12: bước tăng 4.';

  @override
  String get g93SeqPowersPlusN =>
      '2ⁿ + n: lũy thừa của hai cộng vị trí của nó.';

  @override
  String get g93SeqCollatz => 'Số chẵn thì chia đôi; số lẻ thì nhân 3 cộng 1.';

  @override
  String get g93SeqAddDigits => 'Cộng vào số đó các chữ số của chính nó.';

  @override
  String g93SeqOneMoreDigit(Object a) {
    return 'Viết thêm một chữ số $a vào cuối.';
  }

  @override
  String get g93SeqNextDigit => 'Viết chữ số tiếp theo vào cuối.';

  @override
  String get g93SeqTimesMinusTwo => 'Mỗi lần nhân −2.';

  @override
  String g93SeqTakeAwayMore(Object a, Object b, Object c) {
    return 'Trừ $a, rồi $b, rồi $c: mỗi lần thêm một.';
  }

  @override
  String get g93SeqDivideThree => 'Mỗi lần chia 3.';

  @override
  String get g93SeqTimesTwoThree => 'Lần lượt nhân 2, rồi nhân 3.';

  @override
  String get g93SeqPrimeSquares => 'Bình phương các số nguyên tố.';

  @override
  String get g93SeqSumBefore => 'Mỗi số là tổng của mọi số đứng trước.';

  @override
  String g93SeqAddDouble(Object a) {
    return 'Lần lượt cộng $a, rồi nhân đôi.';
  }

  @override
  String get commonOpAdd => 'Cộng';

  @override
  String get commonOpSubtract => 'Trừ';

  @override
  String get commonOpMultiply => 'Nhân';

  @override
  String get commonOpDivide => 'Chia';

  @override
  String commonPlace(Object number) {
    return 'Đặt số $number';
  }

  @override
  String get commonUsed => 'đã dùng';

  @override
  String commonMadeFrom(Object expression) {
    return 'tạo từ $expression';
  }

  @override
  String get commonRound => 'Vòng';

  @override
  String commonPoints(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count điểm',
    );
    return '$_temp0';
  }

  @override
  String get commonNextRound => 'Vòng tiếp theo';

  @override
  String get commonRight => 'Đúng rồi!';

  @override
  String get commonMinus => 'Trừ';

  @override
  String get commonLives => 'Mạng';

  @override
  String get commonOutOfLives => 'Hết mạng';

  @override
  String commonRightCount(Object count) {
    return '$count câu đúng';
  }

  @override
  String get commonNewRun => 'Lượt mới';

  @override
  String get commonYourPick => 'bạn chọn';

  @override
  String commonSecondsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count giây',
    );
    return '$_temp0';
  }

  @override
  String get g91Objective =>
      'Dùng cả bốn số, mỗi số một lần, với + − × ÷ để được 24.';

  @override
  String get g91Rule1 =>
      'Chạm một số, một phép tính, rồi một số khác: hai số thành kết quả, ở vị trí của số thứ hai.';

  @override
  String get g91Rule2 => 'Làm tiếp đến khi còn một số. Nếu là 24, bạn thắng.';

  @override
  String get g91Rule3 => 'Phép chia chính xác — phân số như 8/3 được giữ lại.';

  @override
  String get g91Rule4 => 'Hoàn tác lùi một bước. Ván nào cũng giải được.';

  @override
  String get g91Rule5 =>
      'Giải liên tiếp để tạo chuỗi. Dùng gợi ý, xem đáp án hoặc bỏ qua sẽ mất chuỗi.';

  @override
  String get g91Tip1 =>
      'Tìm hai số ghép ra 24 — 3 và 8, 4 và 6, 2 và 12 — rồi dựng một số trong đó từ các số còn lại.';

  @override
  String get g91Tip2 => 'Ván khó cần qua phân số, hoặc có rất ít đáp án.';

  @override
  String get g91DivZero => 'Không thể chia cho 0.';

  @override
  String g91NotTwentyFour(Object value) {
    return 'Ra $value, không phải 24 — hoàn tác và thử lại.';
  }

  @override
  String get g91NoLonger => 'Không thể ra 24 từ các số này nữa — hoàn tác.';

  @override
  String g91NextStep(Object step) {
    return 'Bước tiếp: $step';
  }

  @override
  String g91WithHelp(Object expression) {
    return '$expression — có trợ giúp';
  }

  @override
  String get g91NextDeal => 'Ván tiếp';

  @override
  String get g91OneAnswer => 'Một đáp án';

  @override
  String get g91TapNumber => 'Chạm một số.';

  @override
  String get g91NowOperation => 'Giờ chọn phép tính — hoặc số khác.';

  @override
  String get g91NowSecond => 'Giờ chọn số thứ hai.';

  @override
  String get g91Answer => 'Đáp án';

  @override
  String get g92Objective =>
      'Kết hợp sáu số bằng + − × ÷ để tiến gần số mục tiêu nhất.';

  @override
  String get g92Rule2 =>
      'Mỗi bước phải cho số nguyên lớn hơn 0. Không bắt buộc dùng hết số.';

  @override
  String get g92Rule3 =>
      'Trúng đích thì vòng kết thúc. Nếu không, nhấn Xong: số gần nhất của bạn được tính.';

  @override
  String get g92Rule4 =>
      'Đúng chính xác được 10 điểm, lệch trong 5 được 7, trong 10 được 5. Một ván năm vòng; số nào cũng đạt chính xác được.';

  @override
  String get g92Tip1 =>
      'Dùng số lớn để đến gần đích trước, rồi chỉnh phần lệch bằng số nhỏ.';

  @override
  String get g92Tip2 =>
      'Nhân với số nhỏ rồi cộng hoặc trừ một số khác là cách quen thuộc.';

  @override
  String get g92SubOrder => 'Lấy số lớn trừ số nhỏ — kết quả phải lớn hơn 0.';

  @override
  String get g92NotExact => 'Phép chia này không hết.';

  @override
  String g92Exact(Object expression, Object target) {
    return 'Chính xác! $expression = $target. +10';
  }

  @override
  String g92ClosestPts(Object value, Object off, Object points) {
    return 'Gần nhất: $value, lệch $off. +$points';
  }

  @override
  String g92OneWay(Object answer, Object target) {
    return 'Một cách: $answer = $target';
  }

  @override
  String g92RoundsDetail(Object scores, Object max) {
    return 'Các vòng: $scores (tối đa $max)';
  }

  @override
  String get g92Dealing => 'Đang chia…';

  @override
  String g92TargetLabel(Object target) {
    return 'Đích $target';
  }

  @override
  String g92ClosestSoFar(Object value, Object off) {
    return 'Gần nhất hiện tại: $value (lệch $off).';
  }

  @override
  String g92DonePoints(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Xong — $count điểm',
    );
    return '$_temp0';
  }

  @override
  String get g94Objective => 'Tìm món không cùng nhóm trong năm món.';

  @override
  String get g94Rule1 =>
      'Bốn món có điểm chung — hình, màu, loại số, nhóm từ. Chạm món thứ năm.';

  @override
  String get g94Rule2 =>
      'Mỗi vòng có đúng một đáp án; lý do được hiện sau khi bạn chọn.';

  @override
  String get g94Rule3 =>
      'Một lượt gồm 100 vòng với 3 mạng. Chọn sai mất một mạng.';

  @override
  String get g94Rule4 =>
      'Càng về sau càng khó: hình khác nhau theo nhiều cách hơn, số theo quy luật tinh vi hơn, từ thuộc nhóm gần nhau hơn.';

  @override
  String get g94Tip1 =>
      'Kiểm tra lần lượt từng đặc điểm: với hình là hình dạng, màu, kiểu tô và kích cỡ.';

  @override
  String get g94Tip2 =>
      'Với số, thử chẵn lẻ, bội số, số chính phương và số nguyên tố.';

  @override
  String g94AllRounds(Object count) {
    return 'Đủ cả $count vòng!';
  }

  @override
  String g94OutOfLivesAt(Object round) {
    return 'Hết mạng ở vòng $round';
  }

  @override
  String g94RoundOf(Object round, Object total) {
    return 'Vòng $round/$total: món nào không cùng nhóm?';
  }

  @override
  String get g94TapOdd => 'Chạm vào món khác loại.';

  @override
  String g94RightReason(Object reason) {
    return 'Đúng! $reason';
  }

  @override
  String g94WrongReason(Object reason) {
    return 'Chưa đúng. $reason';
  }

  @override
  String g94Item(Object number) {
    return 'Món $number';
  }

  @override
  String get g94TheOdd => 'món khác loại';

  @override
  String get g95Objective => 'Xem mẫu được vẽ trên các chấm, rồi vẽ lại.';

  @override
  String get g95Rule1 => 'Mẫu được vẽ từng đoạn, rồi ẩn đi.';

  @override
  String get g95Rule2 =>
      'Vẽ bằng một lần vuốt — hoặc chạm các chấm theo thứ tự. Đường đi qua chấm chưa dùng sẽ nối luôn chấm đó, như khóa điện thoại.';

  @override
  String get g95Rule3 =>
      'Nhấc ngón tay để kiểm tra. Mẫu bắt đầu từ 4 chấm, cứ đúng hai lần thì thêm một, tối đa 9.';

  @override
  String get g95Rule4 =>
      'Bạn có 3 mạng. Vẽ sai mất một mạng và mẫu đúng được hiện ra.';

  @override
  String get g95Tip1 => 'Tự đọc hình trong đầu: \"xuống, ngang, chéo lên\".';

  @override
  String get g95Tip2 =>
      'Xem nó bắt đầu ở đâu — chấm đầu tiên được khoanh vòng.';

  @override
  String get g95Watch => 'Xem này…';

  @override
  String g95DrawNow(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Giờ vẽ đi — $count chấm.',
    );
    return '$_temp0';
  }

  @override
  String g95DotsOf(Object drawn, Object total) {
    return '$drawn/$total chấm.';
  }

  @override
  String get g95NotQuite => 'Chưa đúng — mẫu đúng màu xanh lá.';

  @override
  String get g95ClearDrawing => 'Xóa hình tôi vẽ';

  @override
  String g95PatternsRight(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mẫu đúng',
    );
    return '$_temp0';
  }

  @override
  String g95DotPattern(Object count) {
    return 'Mẫu $count chấm';
  }

  @override
  String get g95NextPattern => 'Mẫu tiếp theo';

  @override
  String g95Drawn(Object order) {
    return 'đã vẽ thứ $order';
  }

  @override
  String g95PatternOrder(Object order) {
    return 'trong mẫu thứ $order';
  }

  @override
  String get g96Objective => 'Tìm lựa chọn là hình được xoay — không bị lật.';

  @override
  String get g96Rule1 =>
      'Một lựa chọn là hình xoay một phần tư, nửa hoặc ba phần tư vòng. Các lựa chọn khác là ảnh gương, hoặc hình bị dời một ô vuông.';

  @override
  String g96Rule2(Object seconds) {
    return 'Mỗi vòng có $seconds giây. Chọn đúng được 10 điểm cộng một điểm cho mỗi giây còn lại.';
  }

  @override
  String g96Rule3(Object rounds) {
    return 'Một lượt có $rounds vòng; hình to dần theo lượt.';
  }

  @override
  String get g96Tip1 => 'Chọn một đầu của hình rồi lần theo nó.';

  @override
  String get g96Tip2 =>
      'Ảnh gương không bao giờ xoay cho khớp được — xem phần lồi nằm bên nào.';

  @override
  String get g96QuarterCw => 'một phần tư vòng theo kim đồng hồ';

  @override
  String get g96HalfTurn => 'nửa vòng';

  @override
  String get g96QuarterCcw => 'một phần tư vòng ngược kim đồng hồ';

  @override
  String g96TimeUp(Object option, Object turn) {
    return 'Hết giờ! Lựa chọn $option là $turn.';
  }

  @override
  String g96RightTurn(Object turn, Object points) {
    return 'Đúng — $turn. +$points';
  }

  @override
  String g96NotThat(Object option, Object turn) {
    return 'Chưa đúng. Lựa chọn $option là $turn.';
  }

  @override
  String g96RightOf(Object right, Object total) {
    return 'Đúng $right/$total';
  }

  @override
  String g96Shape(Object shape) {
    return 'Hình: $shape';
  }

  @override
  String get g96Which => 'Hình nào là xoay, không lật?';

  @override
  String g96TimeLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Còn $count giây',
    );
    return '$_temp0';
  }

  @override
  String g96Option(Object number) {
    return 'Lựa chọn $number';
  }

  @override
  String get g96TheTurned => 'hình đã xoay';

  @override
  String get g97Objective =>
      'Chạm tên màu mà chữ được in — không phải bản thân từ đó.';

  @override
  String get g97Rule1 => 'Chữ LAM in bằng mực đỏ: chạm ĐỎ.';

  @override
  String get g97Rule2 =>
      'Đôi khi từ trùng với màu mực, nên bạn không thể cứ tránh nó.';

  @override
  String g97Rule3(Object seconds, Object penalty) {
    return 'Bạn có $seconds giây. Mỗi câu sai mất $penalty giây và đứt chuỗi.';
  }

  @override
  String get g97Rule4 =>
      'Cuối ván bạn thấy hiệu ứng Stroop của riêng mình: bạn chậm thêm bao lâu khi từ và mực không khớp.';

  @override
  String get g97Tip1 => 'Nhìn màu, đừng nhìn chữ — hơi làm nhòe mắt đi.';

  @override
  String get g97Tip2 =>
      'Chính xác là quan trọng: một lỗi tốn thời gian hơn một câu trả lời cẩn thận.';

  @override
  String g97Summary(num mistakes, Object streak) {
    String _temp0 = intl.Intl.pluralLogic(
      mistakes,
      locale: localeName,
      other: '$mistakes lỗi, chuỗi tốt nhất $streak.',
    );
    return '$_temp0';
  }

  @override
  String g97Slowed(Object ms) {
    return 'Từ không khớp làm bạn chậm $ms ms';
  }

  @override
  String g97Faster(Object ms) {
    return 'Bạn nhanh hơn $ms ms với từ không khớp';
  }

  @override
  String g97Effect(Object effect, Object summary) {
    return '$effect. $summary';
  }

  @override
  String g97SecondsShort(Object count) {
    return '${count}s';
  }

  @override
  String get g97NameInk => 'Gọi màu MỰC,\nkhông phải từ.';

  @override
  String g97WordInInk(Object word, Object ink) {
    return 'Từ $word, màu mực: $ink';
  }

  @override
  String g97RightStreak(Object streak) {
    return 'Đúng — chuỗi $streak';
  }

  @override
  String g97WrongPenalty(Object penalty) {
    return 'Sai — −${penalty}s';
  }

  @override
  String get g98Objective => 'Chạm ngay khi bảng chuyển xanh lá.';

  @override
  String get g98Rule1 =>
      'Chạm bảng để bắt đầu. Chờ khi bảng còn tối — thời gian chờ là ngẫu nhiên.';

  @override
  String get g98Rule2 => 'Khi bảng chuyển xanh, chạm nhanh nhất có thể.';

  @override
  String g98Rule3(Object ms) {
    return 'Chạm trước khi xanh, hoặc trong $ms ms sau đó (nhanh hơn mức phản xạ con người, tức là đoán), bị tính là xuất phát sớm: vòng đó làm lại.';
  }

  @override
  String get g98Rule4 => 'Mười vòng; điểm của bạn là trung bình.';

  @override
  String get g98Tip1 => 'Đặt sẵn một ngón tay ngay trên bảng.';

  @override
  String get g98Tip2 => 'Nhìn bảng, đừng nhìn ngón tay.';

  @override
  String get g98TapToStart => 'Chạm để bắt đầu';

  @override
  String g98RoundsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vòng',
    );
    return '$_temp0';
  }

  @override
  String get g98Tap => 'CHẠM!';

  @override
  String get g98WaitGreen => 'Chờ màu xanh…';

  @override
  String g98RoundOf(Object round, Object total) {
    return 'Vòng $round/$total';
  }

  @override
  String get g98TooSoon => 'Sớm quá!';

  @override
  String g98TryAgain(Object round) {
    return 'Chạm để thử lại vòng $round';
  }

  @override
  String g98Ms(Object ms) {
    return '$ms ms';
  }

  @override
  String g98TapForRound(Object round) {
    return 'Chạm để vào vòng $round';
  }

  @override
  String g98AverageOf(Object count) {
    return 'Trung bình của $count';
  }

  @override
  String get g98AvgMs => 'TB ms';

  @override
  String get g98BestMs => 'Kỷ lục ms';

  @override
  String g98AverageMs(Object ms) {
    return 'Trung bình $ms ms';
  }

  @override
  String g98FastSlow(Object fastest, Object slowest) {
    return 'Nhanh nhất $fastest ms, chậm nhất $slowest ms';
  }

  @override
  String g98FalseStarts(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lần xuất phát sớm',
    );
    return '$_temp0';
  }

  @override
  String get g100Objective => 'Lăn bi tới đích mà không rơi xuống hố.';

  @override
  String get g100Rule1 =>
      'Vuốt, dùng nút mũi tên hoặc phím mũi tên để nghiêng bàn. Bi lăn đến khi gặp tường.';

  @override
  String get g100Rule2 => 'Lăn qua đích thì bi rơi vào: qua màn.';

  @override
  String get g100Rule3 => 'Lăn qua hố thì bi cũng rơi — và quay về điểm đầu.';

  @override
  String g100Rule4(Object levels) {
    return 'Mỗi màn có mức chuẩn, số nước ít nhất để hoàn thành. Qua màn để mở màn kế; có tất cả $levels màn.';
  }

  @override
  String get g100Tip1 =>
      'Suy ngược: tường nào có thể chặn bi ngay thẳng hàng với đích?';

  @override
  String get g100Tip2 =>
      'Gợi ý hiện nước đầu của đường ngắn nhất từ chỗ bi đang đứng.';

  @override
  String get g100IntoHole => 'Rơi xuống hố — về điểm đầu.';

  @override
  String g100LevelIn(num moves, Object level) {
    String _temp0 = intl.Intl.pluralLogic(
      moves,
      locale: localeName,
      other: 'Màn $level trong $moves nước',
    );
    return '$_temp0';
  }

  @override
  String get g100ThatIsPar => 'Đạt chuẩn!';

  @override
  String g100LevelInfo(Object level, Object total, Object size) {
    return 'Màn $level/$total · $size×$size';
  }

  @override
  String g100Holes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hố',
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
    return 'Bi ở hàng $ballRow, cột $ballCol; đích ở hàng $goalRow, cột $goalCol';
  }

  @override
  String g100Try(Object direction) {
    return 'Thử $direction.';
  }

  @override
  String get g100Swipe => 'Vuốt để nghiêng bàn.';

  @override
  String g100Tilt(Object direction) {
    return 'Nghiêng $direction';
  }

  @override
  String get g94OthersCircles => 'Các món còn lại đều là hình tròn.';

  @override
  String get g94OthersTriangles => 'Các món còn lại đều là tam giác.';

  @override
  String get g94OthersSquares => 'Các món còn lại đều là hình vuông.';

  @override
  String get g94OthersPentagons => 'Các món còn lại đều là ngũ giác.';

  @override
  String get g94OthersStars => 'Các món còn lại đều là ngôi sao.';

  @override
  String get g94OthersBlue => 'Các món còn lại đều màu lam.';

  @override
  String get g94OthersAmber => 'Các món còn lại đều màu hổ phách.';

  @override
  String get g94OthersGreen => 'Các món còn lại đều màu xanh lá.';

  @override
  String get g94OthersRed => 'Các món còn lại đều màu đỏ.';

  @override
  String get g94OthersSolid => 'Các món còn lại đều tô đặc.';

  @override
  String get g94OthersOutlined => 'Các món còn lại đều chỉ có viền.';

  @override
  String get g94OthersLarge => 'Các món còn lại đều lớn.';

  @override
  String get g94OthersSmall => 'Các món còn lại đều nhỏ.';

  @override
  String get g94OthersEven => 'Các số còn lại đều chẵn.';

  @override
  String get g94OthersOdd => 'Các số còn lại đều lẻ.';

  @override
  String g94OthersMultiple(Object n) {
    return 'Các số còn lại đều là bội của $n.';
  }

  @override
  String get g94OthersTwoDigit => 'Các số còn lại đều có hai chữ số.';

  @override
  String get g94OthersSquareNumbers => 'Các số còn lại đều là số chính phương.';

  @override
  String get g94OthersPrime => 'Các số còn lại đều là số nguyên tố.';

  @override
  String g94OthersDigitSum(Object n) {
    return 'Các số còn lại đều có tổng chữ số bằng $n.';
  }

  @override
  String g94WordsFruits(Object word) {
    return 'Các từ còn lại đều là trái cây — $word thì không.';
  }

  @override
  String g94WordsVegetables(Object word) {
    return 'Các từ còn lại đều là rau củ — $word thì không.';
  }

  @override
  String g94WordsColours(Object word) {
    return 'Các từ còn lại đều là màu sắc — $word thì không.';
  }

  @override
  String g94WordsMammals(Object word) {
    return 'Các từ còn lại đều là thú có vú — $word thì không.';
  }

  @override
  String g94WordsBirds(Object word) {
    return 'Các từ còn lại đều là loài chim — $word thì không.';
  }

  @override
  String g94WordsFish(Object word) {
    return 'Các từ còn lại đều là loài cá — $word thì không.';
  }

  @override
  String g94WordsPlanets(Object word) {
    return 'Các từ còn lại đều là hành tinh — $word thì không.';
  }

  @override
  String g94WordsMetals(Object word) {
    return 'Các từ còn lại đều là kim loại — $word thì không.';
  }

  @override
  String g94WordsInstruments(Object word) {
    return 'Các từ còn lại đều là nhạc cụ — $word thì không.';
  }

  @override
  String g94WordsDays(Object word) {
    return 'Các từ còn lại đều là thứ trong tuần — $word thì không.';
  }

  @override
  String g94WordsMonths(Object word) {
    return 'Các từ còn lại đều là tháng — $word thì không.';
  }

  @override
  String g94WordsBody(Object word) {
    return 'Các từ còn lại đều là bộ phận cơ thể — $word thì không.';
  }

  @override
  String g94WordsFurniture(Object word) {
    return 'Các từ còn lại đều là đồ nội thất — $word thì không.';
  }

  @override
  String g94WordsTools(Object word) {
    return 'Các từ còn lại đều là dụng cụ — $word thì không.';
  }

  @override
  String g94WordsVehicles(Object word) {
    return 'Các từ còn lại đều là phương tiện — $word thì không.';
  }

  @override
  String g94WordsTrees(Object word) {
    return 'Các từ còn lại đều là loài cây — $word thì không.';
  }

  @override
  String g94WordsSports(Object word) {
    return 'Các từ còn lại đều là môn thể thao — $word thì không.';
  }

  @override
  String g94WordsWeather(Object word) {
    return 'Các từ còn lại đều chỉ thời tiết — $word thì không.';
  }

  @override
  String g94ShapeDescription(
    Object size,
    Object fill,
    Object colour,
    Object shape,
  ) {
    return '$shape $size $colour $fill';
  }

  @override
  String get g94Circle => 'hình tròn';

  @override
  String get g94Triangle => 'tam giác';

  @override
  String get g94Square => 'hình vuông';

  @override
  String get g94Pentagon => 'ngũ giác';

  @override
  String get g94Star => 'ngôi sao';

  @override
  String get g94DescBlue => 'màu lam';

  @override
  String get g94DescAmber => 'màu hổ phách';

  @override
  String get g94DescGreen => 'màu xanh lá';

  @override
  String get g94DescRed => 'màu đỏ';

  @override
  String get g94DescSolid => 'tô đặc';

  @override
  String get g94DescOutlined => 'chỉ viền';

  @override
  String get g94DescLarge => 'lớn';

  @override
  String get g94DescSmall => 'nhỏ';

  @override
  String get g99Objective =>
      'Mỗi chữ cái trong câu tục ngữ đã bị đổi thành chữ khác. Tìm xem chữ nào là chữ nào.';

  @override
  String get g99Rule1 =>
      'Mỗi chữ đại diện cho một chữ khác, giống nhau từ đầu đến cuối, và không bao giờ là chính nó.';

  @override
  String get g99Rule2 =>
      'Chạm một chữ trong câu đố, rồi chọn chữ bạn nghĩ nó đại diện. Mọi chỗ giống nhau đổi cùng lúc.';

  @override
  String get g99Rule3 =>
      'Chữ xanh lá là manh mối và không đổi được. Chữ bạn dùng hai lần chuyển đỏ.';

  @override
  String get g99Rule4 => 'Giải không dùng gợi ý để lập thời gian kỷ lục.';

  @override
  String get g99Tip1 =>
      'Trong tiếng Anh, từ một chữ cái là A hoặc I. THE là từ ba chữ phổ biến nhất.';

  @override
  String get g99Tip2 => 'Chữ xuất hiện nhiều nhất thường là E, T hoặc A.';

  @override
  String get g99ClearLetters => 'Xóa chữ tôi điền';

  @override
  String g99CrackedIn(Object time) {
    return 'Giải mã trong $time';
  }

  @override
  String get g99NewCipher => 'Mật mã mới';

  @override
  String get g99AllPlacedWrong => 'Đã điền đủ chữ, nhưng có chữ sai.';

  @override
  String get g99RedTwice => 'Chữ đỏ đang được dùng cho hai chữ khác nhau.';

  @override
  String get g99TapLetter => 'Chạm một chữ trong câu đố.';

  @override
  String g99PickFor(Object letter) {
    return 'Giờ chọn chữ mà $letter đại diện.';
  }

  @override
  String g99Cipher(Object letter) {
    return 'Chữ mã $letter';
  }

  @override
  String g99Reads(Object letter) {
    return 'đọc là $letter';
  }

  @override
  String get g99Unknown => 'chưa rõ';

  @override
  String get g99Clue => 'manh mối';

  @override
  String get g99UsedTwice => 'dùng hai lần';

  @override
  String get g21Objective =>
      'Điền mọi ô trắng sao cho các đáp án ngang và dọc khớp với gợi ý.';

  @override
  String get g21Rule1 =>
      'Chạm vào ô để chọn; chạm lại để đổi giữa ngang và dọc.';

  @override
  String get g21Rule2 => 'Gõ bằng bàn phím bên dưới.';

  @override
  String get g21Rule3 => 'Gợi ý được tô nổi là câu bạn đang trả lời.';

  @override
  String get g21Rule4 => 'Nút Kiểm tra đánh dấu chữ sai bằng màu đỏ.';

  @override
  String get g21Tip1 =>
      'Bắt đầu với đáp án chắc chắn; các ô giao nhau sẽ giúp phần còn lại.';

  @override
  String get g21Tip2 =>
      'Một chữ giao nhau đáng tin loại được hầu hết phương án khác.';

  @override
  String get g21ChoosePuzzle => 'Chọn câu đố';

  @override
  String get g21CheckLetters => 'Kiểm tra chữ';

  @override
  String get g21RevealAnswer => 'Hiện đáp án này';

  @override
  String g21PuzzleComplete(Object name) {
    return 'Đã giải xong “$name”';
  }

  @override
  String get g21Across => 'Ngang';

  @override
  String get g21Down => 'Dọc';

  @override
  String g21ClueLine(Object number, Object direction, Object clue) {
    return '$number $direction — $clue';
  }

  @override
  String get g21Blocked => 'ô đen';

  @override
  String g21ClueNumber(Object number) {
    return 'gợi ý $number';
  }

  @override
  String get g21Wrong => 'sai';

  @override
  String g21Key(Object letter) {
    return 'Phím $letter';
  }

  @override
  String get settingsRate => 'Đánh giá Gamez';

  @override
  String get settingsRateSubtitle =>
      'Chấm điểm hoặc viết nhận xét trên cửa hàng.';

  @override
  String get storeCouldNotOpen => 'Hiện không mở được trang cửa hàng.';

  @override
  String get updateTitle => 'Có bản cập nhật';

  @override
  String get updateBody =>
      'Đã có phiên bản Gamez mới. Điểm số và tiến trình của bạn được giữ nguyên.';

  @override
  String get updateNow => 'Cập nhật ngay';

  @override
  String get updateLater => 'Để sau';

  @override
  String get updateRequiredTitle => 'Cần cập nhật';

  @override
  String get updateRequiredBody =>
      'Phiên bản Gamez này không còn được hỗ trợ. Hãy cập nhật để chơi tiếp. Điểm số và tiến trình của bạn được giữ nguyên.';
}
