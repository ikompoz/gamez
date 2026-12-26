// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get appTitle => 'Gamez';

  @override
  String get homeTagline => '논리 게임 100가지. 하나 골라 최고 기록에 도전해 보세요!';

  @override
  String get homeSearchHint => '게임 검색…';

  @override
  String get homeNoResults => '게임을 찾을 수 없어요.';

  @override
  String get homeCategoryAll => '전체';

  @override
  String get settingsTitle => '설정';

  @override
  String get settingsSectionLook => '화면 스타일';

  @override
  String get settingsColors => '색상';

  @override
  String get paletteNamePow => '팡';

  @override
  String get paletteNameJungle => '정글';

  @override
  String get paletteNamePopArt => '팝아트';

  @override
  String get settingsTheme => '테마';

  @override
  String get settingsThemeLight => '라이트';

  @override
  String get settingsThemeDark => '다크';

  @override
  String get settingsThemeSystem => '시스템';

  @override
  String get settingsTextSize => '글자 크기';

  @override
  String get settingsTextSizeStandard => '표준';

  @override
  String get settingsTextSizeLarge => '크게';

  @override
  String get settingsTextSizeLarger => '더 크게';

  @override
  String get settingsLanguage => '언어';

  @override
  String get settingsLanguageDevice => '기기 언어';

  @override
  String get settingsSectionSound => '소리 및 진동';

  @override
  String get settingsSounds => '소리';

  @override
  String get settingsSoundsSubtitle => '이동, 승리, 실수할 때 만화풍 효과음이 나요.';

  @override
  String get settingsVibration => '진동';

  @override
  String get settingsVibrationSubtitle => '이동, 승리, 실수할 때 가볍게 진동해요.';

  @override
  String get settingsMotion => '모션';

  @override
  String get settingsMotionOff => '기기의 동작 줄이기 설정에 따라 애니메이션이 꺼져 있어요.';

  @override
  String get settingsMotionOn => '게임에 애니메이션이 적용돼요. 끄려면 기기 설정에서 동작 줄이기를 켜세요.';

  @override
  String get settingsSectionSupport => '지원 및 정보';

  @override
  String get settingsAbout => '앱 정보';

  @override
  String get settingsLicenses => '라이선스';

  @override
  String get settingsAboutBlurb => '만화책처럼 그린 논리 게임 100가지.';

  @override
  String get feedbackProblemTitle => '문제 신고';

  @override
  String get feedbackIdeaTitle => '기능 제안';

  @override
  String get feedbackOtherTitle => '의견 보내기';

  @override
  String get feedbackProblemSubtitle => '고장, 오류 또는 헷갈리는 점';

  @override
  String get feedbackIdeaSubtitle => 'Gamez를 더 재미있게 만들 아이디어';

  @override
  String get feedbackOtherSubtitle => '그 밖에 알려 주고 싶은 내용';

  @override
  String get feedbackProblemChip => '문제';

  @override
  String get feedbackIdeaChip => '제안';

  @override
  String get feedbackOtherChip => '의견';

  @override
  String get feedbackCouldNotOpen =>
      '웹사이트를 열 수 없어요. 메시지를 복사해서 ikompoz.com/contact에 붙여넣어 주세요.';

  @override
  String get feedbackCopiedPasteIt => '복사했어요. ikompoz.com/contact에 붙여넣어 주세요.';

  @override
  String get feedbackCopyMessage => '내 메시지 복사';

  @override
  String get feedbackContinue => 'ikompoz.com에서 계속';

  @override
  String get feedbackProblemIntro =>
      '어떤 문제가 있었는지 알려 주세요. 모든 신고를 읽고 있으며, 자세히 설명해 주시면 더 빨리 고칠 수 있어요.';

  @override
  String get feedbackIdeaIntro =>
      '어떻게 하면 Gamez가 더 좋아질까요? 새 게임, 새 레벨, 작은 변화까지 모든 아이디어를 읽어요.';

  @override
  String get feedbackOtherIntro =>
      '좋은 점, 아쉬운 점, 바라는 점을 알려 주세요. 모든 메시지를 읽고 있어요.';

  @override
  String get feedbackProblemHint =>
      '어떤 게임을 하고 있었고, 무슨 일이 있었고, 원래 어떻게 되길 기대하셨나요?';

  @override
  String get feedbackIdeaHint => '지금은 할 수 없지만 해 보고 싶은 것은 무엇인가요?';

  @override
  String get feedbackOtherHint => '메시지 입력';

  @override
  String feedbackMinLength(int count) {
    return '$count자 이상 입력해 주세요.';
  }

  @override
  String get feedbackPrivacyNote =>
      '메시지는 저희 웹사이트에서 열려요. 답장을 받을 수 있게 거기에 이름과 이메일을 입력해 주세요. 메시지 본문에는 개인정보를 넣지 마세요.';

  @override
  String get feedbackIncludeDetails => '기술 정보 포함';

  @override
  String get feedbackIncludeDetailsSubtitle =>
      '원인을 더 빨리 찾는 데 도움이 돼요. 사용자를 식별하는 정보는 없어요.';

  @override
  String get feedbackHideDetails => '상세 정보 숨기기';

  @override
  String get feedbackSeeDetails => '전송 내용 보기';

  @override
  String get feedbackProblemThanks =>
      '신고 내용이 웹사이트에 입력되었어요. 이름과 이메일을 적고 보내기를 눌러 주세요. 모두 읽고, 고칠 수 있는 것은 최대한 빨리 고칠게요.';

  @override
  String get feedbackIdeaThanks =>
      '아이디어가 웹사이트에 입력되었어요. 이름과 이메일을 적고 보내기를 눌러 주세요. 모든 제안을 읽고 다음에 만들 것을 정할 때 검토해요.';

  @override
  String get feedbackOtherThanks =>
      '메시지가 웹사이트에 입력되었어요. 이름과 이메일을 적고 보내기를 눌러 주세요. 모두 읽고 있어요.';

  @override
  String get feedbackAlmostThere => '거의 다 됐어요';

  @override
  String get feedbackYourReference => '접수 번호';

  @override
  String get feedbackReferenceNote => '제목에 적혀 있어요. 이 메시지에 관해 문의할 때 함께 알려 주세요.';

  @override
  String get commonCopy => '복사';

  @override
  String get commonCopied => '복사됨';

  @override
  String get commonDone => '완료';

  @override
  String get commonCancel => '취소';

  @override
  String get commonNewGame => '새 게임';

  @override
  String get gameRestartTitle => '새 게임을 시작할까요?';

  @override
  String get gameRestartBody => '지금까지 진행한 내용이 사라져요.';

  @override
  String get gameHowToPlay => '게임 방법';

  @override
  String get gameNewGameTooltip => '새 게임';

  @override
  String get gameNewPersonalBest => '개인 최고 기록 달성!';

  @override
  String get howToPlayObjective => '목표';

  @override
  String get howToPlayTips => '팁';

  @override
  String get game01Name => '2048';

  @override
  String get game02Name => '스도쿠';

  @override
  String get game03Name => '지뢰찾기';

  @override
  String get game04Name => '스네이크';

  @override
  String get game05Name => '블록 쌓기';

  @override
  String get game06Name => '15 퍼즐';

  @override
  String get game07Name => '사목';

  @override
  String get game08Name => '노노그램';

  @override
  String get game09Name => '단어 맞히기';

  @override
  String get game10Name => '라이트 아웃';

  @override
  String get game11Name => '코드 브레이커';

  @override
  String get game12Name => '색 채우기';

  @override
  String get game13Name => '색 잇기';

  @override
  String get game14Name => '소코반';

  @override
  String get game15Name => '파이프';

  @override
  String get game16Name => '컬러 에코';

  @override
  String get game17Name => '카드 짝 맞추기';

  @override
  String get game18Name => '해전 게임';

  @override
  String get game19Name => '행맨';

  @override
  String get game20Name => '단어 찾기';

  @override
  String get game21Name => '미니 십자말풀이';

  @override
  String get game22Name => '8 퍼즐';

  @override
  String get game23Name => '카쿠로';

  @override
  String get game24Name => '히토리';

  @override
  String get game25Name => '누리카베';

  @override
  String get game26Name => '슬리더링크';

  @override
  String get game27Name => '아카리';

  @override
  String get game28Name => '텐트';

  @override
  String get game29Name => '노노그램 슬라이스';

  @override
  String get game30Name => '케이지 산수';

  @override
  String get game31Name => '복면산';

  @override
  String get game32Name => '마방진';

  @override
  String get game33Name => '논리 게이트';

  @override
  String get game34Name => '님';

  @override
  String get game35Name => '점과 상자';

  @override
  String get game36Name => '틱택토';

  @override
  String get game37Name => '오목';

  @override
  String get game38Name => '리버시';

  @override
  String get game39Name => '체스 퍼즐';

  @override
  String get game40Name => '체커';

  @override
  String get game41Name => '마작 솔리테어';

  @override
  String get game42Name => '클론다이크';

  @override
  String get game43Name => '프리셀';

  @override
  String get game44Name => '스파이더 솔리테어';

  @override
  String get game45Name => '만칼라';

  @override
  String get game46Name => '하노이의 탑';

  @override
  String get game47Name => '미로';

  @override
  String get game48Name => '최단 경로';

  @override
  String get game49Name => '다리 놓기';

  @override
  String get game50Name => '이진 퍼즐';

  @override
  String get game51Name => '아인슈타인 퍼즐';

  @override
  String get game52Name => '스타 배틀';

  @override
  String get game53Name => '온도계';

  @override
  String get game54Name => '비나이로';

  @override
  String get game55Name => '빌딩 퍼즐';

  @override
  String get game56Name => '부등호 퍼즐';

  @override
  String get game57Name => '히다토';

  @override
  String get game58Name => '넘브릭스';

  @override
  String get game59Name => '캘큐도쿠';

  @override
  String get game60Name => '스구루';

  @override
  String get game61Name => '갤럭시';

  @override
  String get game62Name => '음양';

  @override
  String get game63Name => '도미노사';

  @override
  String get game64Name => '마슈';

  @override
  String get game65Name => '크릭';

  @override
  String get game66Name => '모치코로';

  @override
  String get game67Name => '샤카샤카';

  @override
  String get game68Name => '블록 퍼즐';

  @override
  String get game69Name => '칠교놀이';

  @override
  String get game70Name => '펜토미노 맞추기';

  @override
  String get game71Name => '색깔 정렬';

  @override
  String get game72Name => '물 정렬';

  @override
  String get game73Name => '공 정렬';

  @override
  String get game74Name => '페그 솔리테어';

  @override
  String get game75Name => '다이아몬드 페그';

  @override
  String get game76Name => '교통 체증';

  @override
  String get game77Name => '블록 탈출';

  @override
  String get game78Name => '주차장 탈출';

  @override
  String get game79Name => '논리 직소';

  @override
  String get game80Name => '거울 미로';

  @override
  String get game81Name => '레이저 박스';

  @override
  String get game82Name => '숫자 지우기';

  @override
  String get game83Name => '직소 스도쿠';

  @override
  String get game84Name => '화살표 스도쿠';

  @override
  String get game85Name => '킬러 스도쿠';

  @override
  String get game86Name => 'N퀸';

  @override
  String get game87Name => '나이트의 여행';

  @override
  String get game88Name => '지도 색칠';

  @override
  String get game89Name => '한붓그리기';

  @override
  String get game90Name => '트리플';

  @override
  String get game91Name => '24 만들기';

  @override
  String get game92Name => '목표 숫자';

  @override
  String get game93Name => '수열 맞히기';

  @override
  String get game94Name => '다른 하나 찾기';

  @override
  String get game95Name => '패턴 잠금';

  @override
  String get game96Name => '도형 회전';

  @override
  String get game97Name => '스트룹 챌린지';

  @override
  String get game98Name => '반응 속도';

  @override
  String get game99Name => '암호 해독';

  @override
  String get game100Name => '구슬 미로';

  @override
  String get categoryArcade => '아케이드';

  @override
  String get categoryCard => '카드';

  @override
  String get categoryChess => '체스';

  @override
  String get categoryCognitive => '인지';

  @override
  String get categoryDeduction => '추리';

  @override
  String get categoryFitting => '맞춰 넣기';

  @override
  String get categoryGraph => '그래프';

  @override
  String get categoryJumping => '뛰어넘기';

  @override
  String get categoryLogic => '논리';

  @override
  String get categoryMatching => '짝 맞추기';

  @override
  String get categoryMath => '수학';

  @override
  String get categoryMemory => '기억력';

  @override
  String get categoryNavigation => '길 탐색';

  @override
  String get categoryNumber => '숫자';

  @override
  String get categoryOptics => '광학';

  @override
  String get categoryPath => '경로';

  @override
  String get categoryPattern => '패턴';

  @override
  String get categoryPuzzle => '퍼즐';

  @override
  String get categoryRotation => '회전';

  @override
  String get categorySliding => '슬라이드';

  @override
  String get categorySorting => '정렬';

  @override
  String get categorySpatial => '공간';

  @override
  String get categoryStrategy => '전략';

  @override
  String get categoryToggle => '켜고 끄기';

  @override
  String get categoryTwoPlayer => '2인용';

  @override
  String get categoryWord => '단어';

  @override
  String get game01Description => '타일을 합쳐 2048을 만드세요.';

  @override
  String get game02Description => '행, 열, 상자에 겹치지 않게 1–9를 채우세요.';

  @override
  String get game03Description => '칸을 열고 지뢰에 깃발을 꽂으세요.';

  @override
  String get game04Description => '먹이를 먹고 길어지되 몸에 부딪히지 마세요.';

  @override
  String get game05Description => '떨어지는 블록을 쌓아 줄을 없애세요.';

  @override
  String get game06Description => '1–15 타일을 밀어 순서대로 맞추세요.';

  @override
  String get game07Description => '돌을 떨어뜨려 4개를 연결하세요.';

  @override
  String get game08Description => '행과 열의 숫자 단서대로 칸을 채우세요.';

  @override
  String get game09Description => '6번 안에 다섯 글자 단어를 맞히세요.';

  @override
  String get game10Description => '불빛을 눌러 모두 끄세요.';

  @override
  String get game11Description => '4색 비밀 코드를 맞히세요.';

  @override
  String get game12Description => '색을 골라 판 전체를 차지하세요.';

  @override
  String get game13Description => '같은 색 점을 이어 모든 칸을 채우세요.';

  @override
  String get game14Description => '상자를 목표 칸으로 밀어 넣으세요.';

  @override
  String get game15Description => '파이프를 돌려 물길을 연결하세요.';

  @override
  String get game16Description => '점점 길어지는 색 순서를 따라 하세요.';

  @override
  String get game17Description => '카드를 뒤집어 짝을 찾으세요.';

  @override
  String get game18Description => '적 함대를 침몰시키세요.';

  @override
  String get game19Description => '교수대 그림이 완성되기 전에 단어를 맞히세요.';

  @override
  String get game20Description => '글자판에서 숨은 단어를 찾으세요.';

  @override
  String get game21Description => '5×5 십자말풀이를 풀어 보세요.';

  @override
  String get game22Description => '타일 8개를 밀어 순서대로 맞추세요.';

  @override
  String get game23Description => '줄의 합이 단서와 같도록 숫자를 채우세요.';

  @override
  String get game24Description => '칸을 칠해 겹치는 숫자를 없애세요.';

  @override
  String get game25Description => '판을 섬과 바다로 나누세요.';

  @override
  String get game26Description => '숫자 단서에 맞게 하나의 닫힌 고리를 그리세요.';

  @override
  String get game27Description => '전구를 놓아 모든 흰 칸을 밝히세요.';

  @override
  String get game28Description => '서로 닿지 않게 나무 옆에 텐트를 치세요.';

  @override
  String get game29Description => '띠 퍼즐 3개로 모양을 복원하세요.';

  @override
  String get game30Description => '케이지의 계산에 맞게 판을 채우세요.';

  @override
  String get game31Description => '글자가 나타내는 숫자를 알아내세요.';

  @override
  String get game32Description => '모든 줄의 합이 같도록 숫자를 배치하세요.';

  @override
  String get game33Description => 'AND/OR/NOT 게이트의 신호를 따라가세요.';

  @override
  String get game34Description => '전략적으로 물건을 가져가 승리하세요.';

  @override
  String get game35Description => '상자를 완성해 점수를 얻으세요.';

  @override
  String get game36Description => '세 개를 한 줄로 놓으세요.';

  @override
  String get game37Description => '15×15 판에서 먼저 5개를 이으세요.';

  @override
  String get game38Description => '상대 돌을 뒤집어 판을 차지하세요.';

  @override
  String get game39Description => '1수, 2수 외통수 퍼즐을 푸세요.';

  @override
  String get game40Description => '상대의 말을 모두 잡으세요.';

  @override
  String get game41Description => '열린 같은 패 두 개씩 없애세요.';

  @override
  String get game42Description => '에이스부터 킹까지 무늬별로 쌓으세요.';

  @override
  String get game43Description => '빈칸 네 개를 이용해 카드를 모두 옮기세요.';

  @override
  String get game44Description => '같은 무늬 순서를 완성해 없애세요.';

  @override
  String get game45Description => '돌을 뿌려 내 저장고를 채우세요.';

  @override
  String get game46Description => '원반 탑을 다른 기둥으로 옮기세요.';

  @override
  String get game47Description => '자동으로 만든 미로를 빠져나가세요.';

  @override
  String get game48Description => 'BFS/A*가 최단 경로를 찾는 과정을 보세요.';

  @override
  String get game49Description => '섬을 알맞은 수의 다리로 연결하세요.';

  @override
  String get game50Description => '균형과 중복 규칙에 맞게 0과 1을 채우세요.';

  @override
  String get game51Description => '단서로 물고기 주인을 추리하세요.';

  @override
  String get game52Description => '행, 열, 구역마다 별 2개를 놓으세요.';

  @override
  String get game53Description => '행과 열의 숫자에 맞게 온도계를 채우세요.';

  @override
  String get game54Description => '균형 규칙이 있는 6×6 이진 퍼즐.';

  @override
  String get game55Description => '가장자리 단서에 맞게 높이를 채우세요.';

  @override
  String get game56Description => '부등호 조건에 맞게 숫자를 채우세요.';

  @override
  String get game57Description => '대각선까지 이어지게 숫자를 순서대로 놓으세요.';

  @override
  String get game58Description => '상하좌우로 이어지게 숫자를 놓으세요.';

  @override
  String get game59Description => '중복 없이 케이지 계산을 맞추세요.';

  @override
  String get game60Description => '구역을 1–N으로 채우되 같은 숫자는 닿지 않게.';

  @override
  String get game61Description => '점을 중심으로 회전 대칭 구역을 만드세요.';

  @override
  String get game62Description => '흑백으로 칠하되 같은 색은 이어지게.';

  @override
  String get game63Description => '숫자판에 숨은 도미노 배치를 찾으세요.';

  @override
  String get game64Description => '흰 원과 검은 원 규칙에 맞게 고리를 그리세요.';

  @override
  String get game65Description => '모서리 단서에 맞게 칠해 물길을 이으세요.';

  @override
  String get game66Description => '숫자 크기의 직사각형 섬을 칠하세요.';

  @override
  String get game67Description => '삼각형을 놓아 흰 직사각형을 만드세요.';

  @override
  String get game68Description => '블록을 끌어 10×10 판의 줄을 채우세요.';

  @override
  String get game69Description => '조각 7개로 그림자 모양을 채우세요.';

  @override
  String get game70Description => '펜토미노 12개를 직사각형에 채우세요.';

  @override
  String get game71Description => '액체를 부어 시험관을 색별로 정렬하세요.';

  @override
  String get game72Description => '4칸 시험관의 색 액체를 정렬하세요.';

  @override
  String get game73Description => '공을 옮겨 시험관을 색별로 정렬하세요.';

  @override
  String get game74Description => '말뚝을 뛰어넘어 가운데에 하나만 남기세요.';

  @override
  String get game75Description => '다이아몬드 판의 페그 솔리테어.';

  @override
  String get game76Description => '차를 밀어 빨간 차를 체증에서 빼내세요.';

  @override
  String get game77Description => '블록을 밀어 출구 블록을 빼내세요.';

  @override
  String get game78Description => '주차장에서 차를 빼내세요.';

  @override
  String get game79Description => '조각을 돌려 맞닿는 변을 모두 맞추세요.';

  @override
  String get game80Description => '거울을 놓아 레이저를 목표로 보내세요.';

  @override
  String get game81Description => '레이저 입구와 출구로 숨은 거울을 추리하세요.';

  @override
  String get game82Description => '숫자를 지워 중복 없이 합을 맞추세요.';

  @override
  String get game83Description => '불규칙한 모양의 구역이 있는 스도쿠.';

  @override
  String get game84Description => '화살표 숫자의 합이 원과 같은 스도쿠.';

  @override
  String get game85Description => '케이지 합 조건이 있는 스도쿠.';

  @override
  String get game86Description => '서로 공격하지 않게 퀸 N개를 놓으세요.';

  @override
  String get game87Description => '나이트로 모든 칸을 한 번씩 방문하세요.';

  @override
  String get game88Description => '4색으로 이웃이 겹치지 않게 지도를 칠하세요.';

  @override
  String get game89Description => '펜을 떼지 않고 모든 선을 한 번씩 그리세요.';

  @override
  String get game90Description => '속성이 모두 같거나 모두 다른 카드 3장 찾기.';

  @override
  String get game91Description => '숫자 4개를 계산해 24를 만드세요.';

  @override
  String get game92Description => '숫자 6개로 세 자리 목표를 만드세요.';

  @override
  String get game93Description => '수열의 다음 항을 맞히세요.';

  @override
  String get game94Description => '어울리지 않는 항목을 누르세요.';

  @override
  String get game95Description => '점 격자의 패턴을 외워 그리세요.';

  @override
  String get game96Description => '올바르게 회전한 도형을 찾으세요.';

  @override
  String get game97Description => '단어 뜻은 무시하고 글자색을 누르세요.';

  @override
  String get game98Description => '불빛이 바뀌면 최대한 빨리 누르세요.';

  @override
  String get game99Description => '치환 암호 문장을 풀어 보세요.';

  @override
  String get game100Description => '밀어서 구슬을 굴려 미로를 통과하세요.';

  @override
  String get commonScore => '점수';

  @override
  String get commonBest => '최고';

  @override
  String get commonKeepPlaying => '계속하기';

  @override
  String get commonNoMovesLeft => '더 이상 둘 곳이 없어요';

  @override
  String commonFinalScore(Object score) {
    return '최종 점수: $score';
  }

  @override
  String get commonBoardSize => '판 크기';

  @override
  String get commonDifficulty => '난이도';

  @override
  String get commonEasy => '쉬움';

  @override
  String get commonMedium => '보통';

  @override
  String get commonHard => '어려움';

  @override
  String get commonTime => '시간';

  @override
  String get commonMoves => '이동';

  @override
  String get commonLevel => '레벨';

  @override
  String get commonPause => '정지';

  @override
  String get commonPlay => '플레이';

  @override
  String get commonStart => '시작';

  @override
  String get commonGameOver => '게임 오버';

  @override
  String get commonYouWin => '승리!';

  @override
  String get commonDrawBoardFull => '무승부 — 판이 가득 찼어요';

  @override
  String commonCellAt(Object row, Object col) {
    return '$row행 $col열';
  }

  @override
  String commonCellState(Object cell, Object state) {
    return '$cell, $state';
  }

  @override
  String get commonEmpty => '빈칸';

  @override
  String commonSolvedInTime(Object time) {
    return '$time 만에 해결';
  }

  @override
  String commonSolvedInMoves(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count번 이동으로 해결',
    );
    return '$_temp0';
  }

  @override
  String get commonShowHint => '힌트 보기';

  @override
  String get commonRetryPuzzle => '이 퍼즐 다시 풀기';

  @override
  String get commonErase => '지우기';

  @override
  String get commonDelete => '삭제';

  @override
  String get commonYou => '나';

  @override
  String get commonAi => 'AI';

  @override
  String get commonAiDifficulty => 'AI 난이도';

  @override
  String get commonAiThinking => 'AI가 생각 중…';

  @override
  String get commonTapNewGame => '새 게임을 눌러 다시 시작하세요.';

  @override
  String get commonMistakes => '실수';

  @override
  String get commonSolved => '해결';

  @override
  String get commonStreak => '연속';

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
    return '$size×$size — 더 쉬움';
  }

  @override
  String commonGridSizeHarder(Object size) {
    return '$size×$size — 더 어려움';
  }

  @override
  String get g01Objective => '타일을 합쳐 2048 타일을 만드세요.';

  @override
  String get g01Rule1 => '밀거나 방향키를 눌러 모든 타일을 한 방향으로 움직여요.';

  @override
  String get g01Rule2 => '숫자가 같은 타일 두 개는 두 배 값의 타일 하나로 합쳐져요.';

  @override
  String get g01Rule3 => '판이 바뀌는 이동을 할 때마다 새 2 또는 4가 나타나요.';

  @override
  String get g01Rule4 => '판이 가득 차고 더 합칠 수 없으면 게임이 끝나요.';

  @override
  String get g01Tip1 => '가장 큰 타일은 구석에 두고 그쪽으로 줄을 쌓아 가세요.';

  @override
  String get g01Tip2 => '가장 큰 타일이 구석에서 벗어나는 방향으로는 밀지 마세요.';

  @override
  String g01Reached(Object tile) {
    return '$tile 타일 달성!';
  }

  @override
  String get g01KeepGoing => '계속해서 더 높은 점수에 도전하세요.';

  @override
  String g01Board(Object size, Object target) {
    return '$size×$size, 목표 $target';
  }

  @override
  String g01BoardHarder(Object size, Object target) {
    return '$size×$size, 목표 $target — 더 어려움';
  }

  @override
  String g01BoardRoomier(Object size, Object target) {
    return '$size×$size, 목표 $target — 더 넓음';
  }

  @override
  String get g01Footer => '밀어서 타일을 움직이세요.';

  @override
  String get g02Objective => '모든 행, 열, 3×3 상자에 1부터 9까지 한 번씩만 들어가도록 빈칸을 채우세요.';

  @override
  String get g02Rule1 => '칸을 눌러 선택한 다음 숫자를 눌러 채워요.';

  @override
  String get g02Rule2 => '같은 숫자를 다시 누르거나 지우기 키를 쓰면 칸이 비워져요.';

  @override
  String get g02Rule3 => '처음에 주어진 숫자는 굵게 표시되며 바꿀 수 없어요.';

  @override
  String get g02Rule4 => '겹치는 숫자는 강조 표시되어 실수를 쉽게 찾을 수 있어요.';

  @override
  String get g02Tip1 => '숫자가 이미 여덟 개 들어간 행, 열, 상자를 찾아보세요.';

  @override
  String get g02Tip2 => '막히면 힌트를 쓰세요. 한 칸을 정확히 채워 줘요.';

  @override
  String get g02RevealCell => '한 칸 공개';

  @override
  String g02CellsLeft(Object count) {
    return '$count칸 남음';
  }

  @override
  String g02HintsUsed(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '힌트를 $count번 썼어요 — 기록을 세우려면 힌트 없이 풀어야 해요.',
    );
    return '$_temp0';
  }

  @override
  String get g03Objective => '지뢰가 없는 칸을 모두 여세요.';

  @override
  String get g03Rule1 => '칸을 누르면 열려요. 첫 번째 칸은 항상 안전해요.';

  @override
  String get g03Rule2 => '숫자는 그 칸에 닿아 있는 지뢰의 개수예요.';

  @override
  String get g03Rule3 => '지뢰 같은 칸은 길게 눌러 깃발을 꽂아요.';

  @override
  String get g03Rule4 => '주변 지뢰에 모두 깃발을 꽂은 숫자를 누르면 나머지 칸이 열려요.';

  @override
  String get g03Rule5 => '지뢰를 열면 게임이 끝나요.';

  @override
  String get g03Tip1 => '가운데에서 시작하세요. 첫 번째로 누르면 항상 넓은 구역이 열려요.';

  @override
  String get g03Tip2 => '숫자 \"1\"이 숨은 칸 하나에만 닿아 있으면 그 칸이 지뢰예요.';

  @override
  String g03ClearedIn(Object time) {
    return '$time 만에 성공';
  }

  @override
  String get g03HitMine => '지뢰를 밟았어요';

  @override
  String get g03MinesShown => '남은 지뢰는 빨간색으로 표시돼요.';

  @override
  String get g03Mines => '지뢰';

  @override
  String get g03Reveal => '열기';

  @override
  String get g03Flag => '깃발';

  @override
  String get g03Flagged => '깃발 표시';

  @override
  String get g03Hidden => '가려짐';

  @override
  String get g03Mine => '지뢰';

  @override
  String get g04Objective => '부딪히지 않고 먹이를 최대한 많이 먹으세요.';

  @override
  String get g04Rule1 => '밀거나 방향키를 눌러 뱀을 조종해요.';

  @override
  String get g04Rule2 => '먹이 하나당 10점을 얻고 뱀이 길어져요.';

  @override
  String get g04Rule3 => '뱀은 길어질수록 빨라져요.';

  @override
  String get g04Rule4 => '벽이나 자기 몸에 부딪히면 끝나요.';

  @override
  String get g04Tip1 => '자기 꼬리는 비켜 가므로 안심하고 따라가도 돼요.';

  @override
  String get g04Tip2 => '초반에는 가장자리를 따라 움직이고 가운데를 비워 두세요.';

  @override
  String get g04Perfect => '완벽해요 — 판을 가득 채웠어요!';

  @override
  String g04LengthScore(Object length, Object score) {
    return '길이 $length · 점수 $score';
  }

  @override
  String get g04Length => '길이';

  @override
  String get g04FooterRunning => '밀어서 방향 전환.';

  @override
  String get g04FooterIdle => '밀거나 플레이를 눌러 시작하세요.';

  @override
  String get g05Objective => '블록이 꼭대기에 닿기 전에 최대한 많은 줄을 없애세요.';

  @override
  String get g05Rule1 => '좌우로 밀면 떨어지는 블록이 움직이고, 누르면 회전해요.';

  @override
  String get g05Rule2 => '아래로 밀면 블록이 바로 떨어져요.';

  @override
  String get g05Rule3 => '한 줄을 가득 채우면 줄이 사라지고 점수를 얻어요.';

  @override
  String get g05Rule4 => '여러 줄을 한 번에 없애면 훨씬 많은 점수를 얻어요.';

  @override
  String get g05Rule5 => '10줄마다 레벨이 오르고 블록이 더 빨리 떨어져요.';

  @override
  String get g05Tip1 => '희미한 윤곽선은 블록이 내려앉을 위치예요.';

  @override
  String get g05Tip2 => '당장 놓기 어려운 블록은 보관했다가 나중에 꺼내세요.';

  @override
  String get g05Tip3 => '긴 블록용으로 한 열을 비워 두면 네 줄을 한 번에 없앨 수 있어요.';

  @override
  String get g05Lines => '줄';

  @override
  String get g05ToppedOut => '블록이 꼭대기에 닿았어요';

  @override
  String g05LinesLevel(Object lines, Object level) {
    return '줄: $lines · 레벨: $level';
  }

  @override
  String get g05FieldRunning => '게임판. 눌러서 회전하고, 밀어서 이동하거나 떨어뜨려요.';

  @override
  String get g05FieldIdle => '게임판. 눌러서 시작하세요.';

  @override
  String get g05Hold => '보관';

  @override
  String get g05Next => '다음';

  @override
  String g05SlotEmpty(Object slot) {
    return '$slot: 비어 있음';
  }

  @override
  String g05SlotPiece(Object slot, Object piece) {
    return '$slot: $piece 블록';
  }

  @override
  String get g05MoveLeft => '왼쪽으로';

  @override
  String get g05Rotate => '회전';

  @override
  String get g05HardDrop => '바로 내리기';

  @override
  String get g05MoveRight => '오른쪽으로';

  @override
  String get g06Objective => '빈칸이 맨 끝에 오도록 타일을 1부터 15까지 순서대로 맞추세요.';

  @override
  String get g06Rule1 => '빈칸과 같은 행이나 열에 있는 타일을 누르세요.';

  @override
  String get g06Rule2 => '그 타일과 빈칸 사이의 타일이 한꺼번에 밀려요.';

  @override
  String get g06Rule3 => '제자리에 있는 타일은 강조 표시돼요.';

  @override
  String get g06Tip1 => '맨 윗줄을 먼저 맞추고 왼쪽 열을 맞춘 다음 안쪽으로 진행하세요.';

  @override
  String get g06Tip2 => '주어지는 판은 모두 반드시 풀 수 있어요.';

  @override
  String get g06Placed => '제자리';

  @override
  String get g06Footer => '튀어나온 타일을 눌러 밀어요.';

  @override
  String g06Tile(Object value, Object row, Object col) {
    return '타일 $value, $row행 $col열';
  }

  @override
  String g06TileMovable(Object value, Object row, Object col) {
    return '타일 $value, $row행 $col열, 이동 가능';
  }

  @override
  String get g07Objective => 'AI보다 먼저 내 돌 네 개를 한 줄로 놓으세요.';

  @override
  String get g07Rule1 => '열을 누르면 그 열에 돌이 떨어져요.';

  @override
  String get g07Rule2 => '돌은 아래부터 쌓여요.';

  @override
  String get g07Rule3 => '가로, 세로, 대각선으로 4개를 이으면 이겨요.';

  @override
  String get g07Rule4 => '줄을 잇지 못한 채 판이 가득 차면 무승부예요.';

  @override
  String get g07Tip1 => '가운데 열은 가장 많은 승리 줄에 포함돼요.';

  @override
  String get g07Tip2 => '한 번에 두 곳을 위협하는 수를 노려 보세요.';

  @override
  String get g07FourInRow => '4개를 이었어요.';

  @override
  String get g07AiWins => 'AI 승리';

  @override
  String get g07TryCentre => '다음에는 가운데 열을 노려 보세요.';

  @override
  String get g07YourTurn => '내 차례 — 열을 눌러 돌을 떨어뜨리세요.';

  @override
  String g07ColumnDrop(Object col) {
    return '$col열, 눌러서 놓기';
  }

  @override
  String g07ColumnFull(Object col) {
    return '$col열, 가득 참';
  }

  @override
  String get g08Objective => '숨은 그림을 이루는 칸을 채우세요.';

  @override
  String get g08Rule1 => '행과 열 옆의 숫자는 연속으로 칠해진 칸의 길이를 순서대로 알려 줘요.';

  @override
  String get g08Rule2 => '단서 \"3 1\"은 3칸 칠하고, 한 칸 이상 띄운 뒤, 1칸 칠한다는 뜻이에요.';

  @override
  String get g08Rule3 => '칸을 누르면 칠해지고, 다시 누르면 지워져요.';

  @override
  String get g08Rule4 => 'X 모드로 빈칸이 확실한 곳을 표시하세요.';

  @override
  String get g08Rule5 => '줄이 단서와 일치하면 단서가 흐려져요.';

  @override
  String get g08Tip1 => '가장 긴 단서부터 시작하세요. 가능한 위치가 가장 적어요.';

  @override
  String get g08Tip2 => '모든 퍼즐은 추리로 풀 수 있어서 찍을 필요가 없어요.';

  @override
  String get g08ClearMarks => '표시 지우기';

  @override
  String get g08Left => '남음';

  @override
  String get g08Complete => '그림 완성!';

  @override
  String get g08NoMistakes => '실수 한 번 없이 풀었어요.';

  @override
  String g08MistakesAlongTheWay(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '도중에 $count번 실수했어요.',
    );
    return '$_temp0';
  }

  @override
  String get g08Fill => '칠하기';

  @override
  String get g08Cross => 'X 표시';

  @override
  String get g08Filled => '칠함';

  @override
  String get g08Crossed => 'X 표시됨';

  @override
  String get g09Objective => '여섯 번 안에 숨겨진 다섯 글자 단어를 맞히세요.';

  @override
  String get g09Rule1 => '다섯 글자 단어를 치고 입력 키를 눌러 제출하세요.';

  @override
  String get g09Rule2 => '초록 타일은 글자도 맞고 위치도 맞다는 뜻이에요.';

  @override
  String get g09Rule3 => '노랑 타일은 단어에 있는 글자지만 위치가 다르다는 뜻이에요.';

  @override
  String get g09Rule4 => '회색 타일은 단어에 없는 글자예요.';

  @override
  String get g09Rule5 => '글자에 대해 알게 되면 키보드에도 색이 표시돼요.';

  @override
  String get g09Rule6 =>
      '어려움 모드(첫 시도 전의 불꽃 버튼): 지금까지 나온 힌트를 모두 써야 해요. 초록 글자는 그 자리에 두고, 노랑 글자는 꼭 넣어야 해요.';

  @override
  String get g09Tip1 => '모음과 자주 쓰는 자음이 많은 단어로 시작하세요.';

  @override
  String get g09Tip2 => '같은 글자를 여러 번 써도 정답에 있는 개수만큼만 표시돼요.';

  @override
  String get g09HardOn => '어려움 모드: 공개된 힌트를 써야 해요';

  @override
  String get g09HardOff => '어려움 모드 꺼짐';

  @override
  String get g09TooShort => '글자 수가 부족해요';

  @override
  String get g09NotAWord => '단어 목록에 없어요';

  @override
  String get g09RoundOver => '라운드가 끝났어요';

  @override
  String get g09UseHints => '힌트를 활용하세요';

  @override
  String g09MustPlace(Object position, Object letter) {
    return '$position번째 자리에는 $letter 글자가 와야 해요.';
  }

  @override
  String g09MustContain(Object letter) {
    return '추측에 글자 $letter 포함이 필요해요.';
  }

  @override
  String g09SolvedIn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count번 만에 해결',
    );
    return '$_temp0';
  }

  @override
  String g09StreakValue(Object count) {
    return '연속: $count';
  }

  @override
  String get g09NextWord => '다음 단어';

  @override
  String g09WordWas(Object word) {
    return '정답 단어: $word';
  }

  @override
  String get g09StreakReset => '연속 기록이 초기화됐어요.';

  @override
  String get g09TryAnother => '다른 단어 도전';

  @override
  String get g09HardModeOnTooltip => '어려움 모드 켜짐';

  @override
  String get g09HardModeTooltip => '어려움 모드(첫 시도 전)';

  @override
  String get g09Tries => '시도';

  @override
  String get g09Correct => '정확';

  @override
  String get g09WrongPlace => '위치 틀림';

  @override
  String get g09NotInWord => '단어에 없음';

  @override
  String get g09NotSubmitted => '미제출';

  @override
  String get g09Enter => '입력';

  @override
  String get g10Objective => '모든 불을 끄세요.';

  @override
  String get g10Rule1 => '불빛을 누르면 그 불과 상하좌우 네 개의 불이 바뀌어요.';

  @override
  String get g10Rule2 => '대각선에 있는 불은 영향을 받지 않아요.';

  @override
  String get g10Rule3 => '같은 불을 두 번 누르면 원래대로 돌아가요.';

  @override
  String get g10Rule4 => '주어지는 퍼즐은 모두 풀 수 있어요.';

  @override
  String get g10Tip1 => '위에서부터 내려가세요. 윗줄을 끄고 그 아랫줄을 눌러 처리해요.';

  @override
  String get g10Tip2 => '순서는 상관없어요. 어떤 불을 몇 번 누르는지만 중요해요.';

  @override
  String get g10Lit => '켜짐';

  @override
  String g10AllOut(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count번 이동으로 모두 껐어요',
    );
    return '$_temp0';
  }

  @override
  String get g10Footer => '불빛을 누르면 그 불과 주변 불이 바뀌어요.';

  @override
  String get g10On => '켜짐';

  @override
  String get g10Off => '꺼짐';

  @override
  String get commonColorBlue => '파랑';

  @override
  String get commonColorYellow => '노랑';

  @override
  String get commonColorGreen => '초록';

  @override
  String get commonColorRed => '빨강';

  @override
  String get commonColorPurple => '보라';

  @override
  String get commonColorCyan => '하늘';

  @override
  String get commonColorPink => '분홍';

  @override
  String get commonColorOrange => '주황';

  @override
  String get commonColorLime => '연두';

  @override
  String get commonColorNavy => '네이비';

  @override
  String get commonNormal => '보통';

  @override
  String get commonUndo => '되돌리기';

  @override
  String get commonRestart => '다시 시작';

  @override
  String get commonNewPuzzle => '새 퍼즐';

  @override
  String get commonNextPuzzle => '다음 퍼즐';

  @override
  String get commonNextLevel => '다음 레벨';

  @override
  String get commonPlayAgain => '다시 하기';

  @override
  String get commonChooseLevel => '레벨 선택';

  @override
  String get commonPairs => '짝';

  @override
  String get commonFound => '찾음';

  @override
  String get commonWins => '승리';

  @override
  String commonBestTime(Object time) {
    return '최고 기록: $time';
  }

  @override
  String get commonOutOfMoves => '이동 횟수 소진';

  @override
  String get commonDirUp => '위';

  @override
  String get commonDirDown => '아래';

  @override
  String get commonDirLeft => '왼쪽';

  @override
  String get commonDirRight => '오른쪽';

  @override
  String get g11Objective => '열 번 안에 숨겨진 네 가지 색 코드를 알아내세요.';

  @override
  String get g11Rule1 => '자리를 눌러 선택한 다음 색을 눌러 놓아요.';

  @override
  String get g11Rule2 => '네 자리를 모두 채우면 제출하세요.';

  @override
  String get g11Rule3 => '채워진 핀은 색과 위치가 모두 맞다는 뜻이에요.';

  @override
  String get g11Rule4 => '빈 핀은 색은 맞지만 위치가 틀렸다는 뜻이에요.';

  @override
  String get g11Rule5 => '핀의 위치는 어느 자리를 가리키는지 알려 주지 않아요.';

  @override
  String get g11Tip1 => '먼저 어떤 색이 있는지 시험한 뒤에 위치를 찾으세요.';

  @override
  String get g11Tip2 => '힌트는 지금까지 알아낸 모든 것에 맞는 조합을 채워 줘요.';

  @override
  String g11LevelOption(Object level, Object colors) {
    return '$level · $colors색';
  }

  @override
  String get g11SuggestGuess => '추천 조합';

  @override
  String get g11Tries => '시도';

  @override
  String g11Cracked(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count번 만에 해독',
    );
    return '$_temp0';
  }

  @override
  String get g11OutOfGuesses => '시도 횟수 소진';

  @override
  String g11CodeWas(Object code) {
    return '정답 코드: $code';
  }

  @override
  String get g11EmptySlot => '빈 자리';

  @override
  String get g11FilledSlot => '채운 자리';

  @override
  String g11Feedback(Object exact, Object misplaced) {
    return '정확 $exact개, 위치 틀림 $misplaced개';
  }

  @override
  String get g11Submit => '제출';

  @override
  String get g12Objective => '이동 횟수가 다 떨어지기 전에 판 전체를 한 색으로 채우세요.';

  @override
  String get g12Rule1 => '내 영역은 왼쪽 위 모서리에서 시작해요.';

  @override
  String get g12Rule2 => '색을 고르면 내 영역 전체가 그 색으로 바뀌어요.';

  @override
  String get g12Rule3 => '맞닿은 같은 색 칸은 내 영역에 합쳐져요.';

  @override
  String get g12Rule4 => '칸은 상하좌우로만 연결되고 대각선은 안 돼요.';

  @override
  String get g12Tip1 => '색 버튼마다 새로 얻게 될 칸 수가 표시돼요.';

  @override
  String get g12Tip2 => '당장 가장 많이 얻는 수가 항상 최선은 아니에요.';

  @override
  String get g12PlayBestMove => '최선의 수 두기';

  @override
  String get g12Claimed => '점령';

  @override
  String g12Flooded(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count번 이동으로 채움',
    );
    return '$_temp0';
  }

  @override
  String g12ToSpare(Object count) {
    return '$count번 남음.';
  }

  @override
  String g12ClaimedPercent(Object percent) {
    return '$percent% 점령.';
  }

  @override
  String get g12CurrentColour => '현재 색';

  @override
  String g12Gains(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count칸 획득',
    );
    return '$_temp0';
  }

  @override
  String get g13Objective => '같은 색 점끼리 모두 잇고 모든 칸을 채우세요.';

  @override
  String get g13Rule1 => '한 점에서 짝이 되는 점까지 끌어서 관을 그려요.';

  @override
  String get g13Rule2 => '관은 서로 교차할 수 없어요. 다른 관 위에 그리면 그 관이 잘려요.';

  @override
  String get g13Rule3 => '관을 따라 뒤로 끌면 일부가 지워져요.';

  @override
  String get g13Rule4 => '모든 칸이 덮여야 퍼즐이 풀려요.';

  @override
  String get g13Tip1 => '구석이나 가장자리의 점부터 시작하세요. 갈 수 있는 길이 적어요.';

  @override
  String get g13Tip2 => '어떤 칸에 한 색만 닿을 수 있다면 그 색이 지나가야 해요.';

  @override
  String get g13ClearAll => '모든 관 지우기';

  @override
  String get g13Filled => '채움';

  @override
  String get g13Won => '모든 관을 연결했어요';

  @override
  String g13WonDetail(Object count) {
    return '$count가지 색으로 판을 채웠어요.';
  }

  @override
  String get g13Hint => '점에서 짝이 되는 점까지 끌어 주세요.';

  @override
  String get g14Objective => '모든 상자를 표시된 목표 칸에 밀어 넣으세요.';

  @override
  String get g14Rule1 => '밀거나 방향키를 눌러 걸어요.';

  @override
  String get g14Rule2 => '상자 쪽으로 걸어가면 상자가 한 칸 밀려요.';

  @override
  String get g14Rule3 => '밀 수만 있고 당길 수는 없으며, 한 번에 상자 하나만 밀 수 있어요.';

  @override
  String get g14Rule4 => '서로 붙은 두 면이 벽인 상자는 다시 움직일 수 없어요.';

  @override
  String get g14Tip1 => '구석에 밀려 들어간 상자는 움직일 수 없어요. 게임이 알려 줘요.';

  @override
  String get g14Tip2 => '되돌리기를 마음껏 쓰세요. 미리 생각하는 것이 찍기보다 나아요.';

  @override
  String g14Complete(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count번 이동으로 레벨 클리어',
    );
    return '$_temp0';
  }

  @override
  String g14Pushes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count번 밀었어요.',
    );
    return '$_temp0';
  }

  @override
  String get g14Stuck => '상자가 구석에 끼었어요';

  @override
  String get g14StuckDetail => '되돌리거나 레벨을 다시 시작하세요.';

  @override
  String get g14Boxes => '상자';

  @override
  String get g14Done => '완료';

  @override
  String get g14Wall => '벽';

  @override
  String get g14You => '나';

  @override
  String get g14YouOnGoal => '목표 칸 위의 나';

  @override
  String get g14Box => '상자';

  @override
  String get g14BoxOnGoal => '목표 칸 위의 상자';

  @override
  String get g14Goal => '목표';

  @override
  String get g14Floor => '바닥';

  @override
  String get g14LevelFirstSteps => '첫걸음';

  @override
  String get g14LevelTwoBoxes => '상자 두 개';

  @override
  String get g14LevelCornerStore => '모퉁이 가게';

  @override
  String get g14LevelSideBySide => '나란히';

  @override
  String get g14LevelCorridor => '복도';

  @override
  String get g14LevelCrossing => '교차로';

  @override
  String get g14LevelThreeInARow => '세 개 나란히';

  @override
  String get g14LevelAroundTheBlock => '블록 한 바퀴';

  @override
  String get g14LevelPantry => '식료품 창고';

  @override
  String get g14LevelZigZag => '지그재그';

  @override
  String get g14LevelFourCorners => '네 모퉁이';

  @override
  String get g14LevelWarehouse => '물류 창고';

  @override
  String get g15Objective => '파이프를 돌려 모든 타일을 물의 시작점과 연결하세요.';

  @override
  String get g15Rule1 => '타일을 누르면 시계 방향으로 90도 돌아가요.';

  @override
  String get g15Rule2 => '물은 왼쪽 위 모서리에서 흘러나와요.';

  @override
  String get g15Rule3 => '물이 찬 파이프는 밝게, 마른 파이프는 어둡게 보여요.';

  @override
  String get g15Rule4 => '모든 타일에 물이 닿고 열린 끝이 없으면 풀려요.';

  @override
  String get g15Tip1 => '시작점에서 바깥쪽으로 진행하세요. 물이 닿은 타일은 확정된 거예요.';

  @override
  String get g15Tip2 => '모서리와 가장자리 타일은 가능한 방향이 더 적어요.';

  @override
  String get g15FixTile => '타일 하나 맞추기';

  @override
  String get g15Turns => '회전';

  @override
  String get g15Fed => '급수';

  @override
  String g15Won(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count번 회전으로 연결 완성',
    );
    return '$_temp0';
  }

  @override
  String get g15Hint => '타일을 눌러 돌리세요.';

  @override
  String g15Tile(Object sides, Object state) {
    return '열린 방향 $sides, $state';
  }

  @override
  String g15SourceTile(Object sides, Object state) {
    return '시작점, 열린 방향 $sides, $state';
  }

  @override
  String get g15Flowing => '물 흐름';

  @override
  String get g15Dry => '마름';

  @override
  String get g16Objective => '색 순서를 따라 하세요. 라운드마다 하나씩 길어져요.';

  @override
  String get g16Rule1 => '패드에 불이 들어오는 순서를 잘 보세요.';

  @override
  String get g16Rule2 => '같은 순서로 다시 누르세요.';

  @override
  String get g16Rule3 => '한 번이라도 틀리면 끝나요.';

  @override
  String get g16Rule4 => '다섯 라운드마다 속도가 빨라져요.';

  @override
  String get g16Tip1 => '색 이름을 소리 내어 말하세요. 눈보다 소리가 기억하기 쉬워요.';

  @override
  String get g16Tip2 => '긴 순서는 통째로 외우지 말고 두 개씩 묶어 보세요.';

  @override
  String get g16PressStart => '시작을 눌러 플레이하세요';

  @override
  String get g16Watch => '순서를 잘 보세요…';

  @override
  String g16YourTurn(Object count) {
    return '내 차례 — $count개 남음';
  }

  @override
  String g16Reached(Object level) {
    return '레벨 $level 달성';
  }

  @override
  String g16Lit(Object color) {
    return '$color, 켜짐';
  }

  @override
  String get g17Objective => '최대한 적은 횟수로 모든 짝을 찾으세요.';

  @override
  String get g17Rule1 => '카드를 누르면 앞면이 보여요.';

  @override
  String get g17Rule2 => '두 장을 뒤집어 짝이 맞으면 그대로 남아요.';

  @override
  String get g17Rule3 => '짝이 아니면 두 장 모두 다시 뒤집혀요.';

  @override
  String get g17Rule4 => '카드 두 장을 뒤집으면 이동 한 번이에요.';

  @override
  String get g17Tip1 => '한쪽 구석부터 공략하세요. 그림보다 위치를 기억하기가 쉬워요.';

  @override
  String get g17Tip2 => '새 카드를 뒤집을 때 무엇이 어디에 있는지 말로 해 보세요.';

  @override
  String g17Won(num count, Object time) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count번 만에 모든 짝 발견 · $time',
    );
    return '$_temp0';
  }

  @override
  String get g17NewDeal => '새로 돌리기';

  @override
  String get g17Hint => '카드 두 장을 눌러 짝을 찾으세요.';

  @override
  String get g17Matched => '짝 맞춤';

  @override
  String get g17FaceUp => '앞면';

  @override
  String get g17FaceDown => '뒷면';

  @override
  String g17Card(Object number, Object state) {
    return '카드 $number, $state';
  }

  @override
  String g17CardSymbol(Object number, Object state, Object symbol) {
    return '카드 $number, $state, 그림 $symbol';
  }

  @override
  String get g18Objective => '컴퓨터가 내 배를 모두 가라앉히기 전에 적의 배 다섯 척을 침몰시키세요.';

  @override
  String get g18Rule1 => '적 진영의 칸을 눌러 발사하세요.';

  @override
  String get g18Rule2 => '빨간 칸은 명중, 옅은 점은 빗나감이에요.';

  @override
  String get g18Rule3 => '배의 길이는 5, 4, 3, 3, 2칸이에요.';

  @override
  String get g18Rule4 =>
      '내가 한 번 쏠 때마다 컴퓨터도 반격해요. 조준 실력은 메뉴에서 고르세요. 쉬움은 무작위로 쏘고, 보통은 명중한 주변을 노리고, 어려움은 내 배가 있을 만한 곳을 노려요.';

  @override
  String get g18Tip1 => '대각선 격자 모양으로 훑으면 어떤 배도 숨을 수 없어요.';

  @override
  String get g18Tip2 => '명중하면 그 행과 열을 따라가며 나머지를 찾으세요.';

  @override
  String get g18FirstShot => '첫 발을 쏘세요.';

  @override
  String get g18YouSank => '적의 배를 침몰시켰어요!';

  @override
  String get g18Hit => '명중!';

  @override
  String get g18Miss => '빗나감.';

  @override
  String g18TheySank(Object event) {
    return '$event 상대가 내 배 한 척을 침몰시켰어요.';
  }

  @override
  String get g18Opponent => '상대';

  @override
  String get g18AiEasy => '쉬움 — 무작위 발사';

  @override
  String get g18AiNormal => '보통 — 명중 후 주변 탐색';

  @override
  String get g18AiHard => '어려움 — 배 위치 추정 조준';

  @override
  String get g18Shots => '발사';

  @override
  String get g18Enemy => '적';

  @override
  String get g18Yours => '아군';

  @override
  String g18Won(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count발 만에 적 함대 격파',
    );
    return '$_temp0';
  }

  @override
  String get g18Lost => '내 함대가 침몰했어요';

  @override
  String get g18NewBattle => '새 전투';

  @override
  String get g18EnemyWaters => '적 해역';

  @override
  String get g18TapToFire => '눌러서 발사';

  @override
  String get g18YourFleet => '내 함대';

  @override
  String get g18IncomingFire => '적의 포격';

  @override
  String get g18HitCell => '명중';

  @override
  String g18HitSunk(Object ship) {
    return '명중, $ship 침몰';
  }

  @override
  String get g18MissCell => '빗나감';

  @override
  String get g18Unknown => '미확인';

  @override
  String get g18Carrier => '항공모함';

  @override
  String get g18Battleship => '전함';

  @override
  String get g18Cruiser => '순양함';

  @override
  String get g18Submarine => '잠수함';

  @override
  String get g18Destroyer => '구축함';

  @override
  String get g19Objective => '한 글자씩 추측해 숨은 단어를 맞히세요.';

  @override
  String get g19Rule1 => '글자를 눌러 추측하세요.';

  @override
  String get g19Rule2 => '맞힌 글자는 단어의 모든 위치에 나타나요.';

  @override
  String get g19Rule3 => '틀린 글자를 고를 때마다 그림이 한 부분씩 그려져요.';

  @override
  String get g19Rule4 => '여섯 번 틀리면 라운드에서 져요.';

  @override
  String get g19Tip1 => '모음부터 시도하세요. 모든 단어에 하나는 있어요.';

  @override
  String get g19Tip2 => '주제는 진짜 힌트예요. 후보를 좁히는 데 쓰세요.';

  @override
  String get g19WordLength => '단어 길이';

  @override
  String get g19AnyLength => '길이 제한 없음';

  @override
  String get g19Easy => '쉬움 — 8글자 이상';

  @override
  String get g19Medium => '보통 — 7글자';

  @override
  String get g19Hard => '어려움 — 6글자 이하';

  @override
  String get g19Lives => '목숨';

  @override
  String g19YouGot(Object word) {
    return '“$word” 정답이에요';
  }

  @override
  String g19WordWas(Object word) {
    return '정답 단어: “$word”';
  }

  @override
  String get g19NextWord => '다음 단어';

  @override
  String g19WordLabel(Object letters) {
    return '단어: $letters';
  }

  @override
  String get g19Blank => '빈칸';

  @override
  String get g19NotTried => '미시도';

  @override
  String get g19Correct => '정답';

  @override
  String get g19Wrong => '오답';

  @override
  String g19WrongGuesses(Object count, Object max) {
    return '오답 $count/$max';
  }

  @override
  String get g19TopicAnimals => '동물';

  @override
  String get g19TopicFood => '음식과 음료';

  @override
  String get g19TopicPlaces => '장소';

  @override
  String get g19TopicScience => '과학';

  @override
  String get g19TopicSport => '스포츠와 게임';

  @override
  String get g19TopicArt => '음악과 미술';

  @override
  String get g19TopicEveryday => '일상';

  @override
  String get g20Objective => '글자판에 숨은 단어를 모두 찾으세요.';

  @override
  String get g20Rule1 =>
      '단어는 거꾸로나 대각선을 포함해 어느 방향으로든 놓여요. 단, 쉬움에서는 왼쪽에서 오른쪽 또는 위에서 아래로만 놓여요.';

  @override
  String get g20Rule2 => '메뉴에서 쉬움(10×10), 보통(12×12), 어려움(14×14)을 고르세요.';

  @override
  String get g20Rule3 => '첫 글자에서 마지막 글자까지 끌어서 단어를 선택하세요.';

  @override
  String get g20Rule4 => '찾은 단어는 강조 표시되고 목록에서 지워져요.';

  @override
  String get g20Rule5 => '모든 단어를 찾으면 퍼즐이 끝나요.';

  @override
  String get g20Tip1 => '드문 글자부터 찾아보세요. 범위가 빨리 좁혀져요.';

  @override
  String get g20Tip2 => '대각선을 꼭 확인하세요. 가장 놓치기 쉬워요.';

  @override
  String g20LevelOption(Object level, Object size, Object count) {
    return '$level — $size×$size, 단어 $count개';
  }

  @override
  String g20LevelOptionForwards(Object level, Object size, Object count) {
    return '$level — $size×$size, 단어 $count개, 정방향만';
  }

  @override
  String g20Won(Object time) {
    return '$time 만에 모든 단어 발견';
  }

  @override
  String g20LetterFound(Object letter) {
    return '$letter, 찾음';
  }

  @override
  String get commonConflict => '충돌';

  @override
  String commonDigit(Object digit) {
    return '숫자 $digit';
  }

  @override
  String get commonNewBoard => '새 판';

  @override
  String get commonNeeded => '필요';

  @override
  String get commonFilled => '채움';

  @override
  String get commonUndecided => '미정';

  @override
  String get commonCrossed => 'X 표시';

  @override
  String get commonTarget => '목표';

  @override
  String get g22Objective => '빈칸이 맨 끝에 오도록 타일을 1부터 8까지 순서대로 맞추세요.';

  @override
  String get g22Rule1 => '빈칸 옆의 타일을 누르면 밀려 들어가요.';

  @override
  String get g22Rule2 => '같은 행이나 열의 더 먼 타일은 묶음으로 함께 밀려요.';

  @override
  String get g22Rule3 => '모든 판은 반드시 풀 수 있어요.';

  @override
  String get g22Tip1 => '윗줄을 먼저, 그다음 왼쪽 열을 맞추면 나머지는 2×2 퍼즐이에요.';

  @override
  String get g22Tip2 => '목표 값은 시작 상태에서 가능한 최소 이동 횟수예요.';

  @override
  String get g22Perfect => '완벽해요 — 최소 이동 횟수로 풀었어요';

  @override
  String g22Solved(num count, Object best) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count번 이동으로 해결 (최소 $best번)',
    );
    return '$_temp0';
  }

  @override
  String get g22Hint => '빈칸 옆의 타일을 눌러 미세요.';

  @override
  String get g22Gap => '빈칸';

  @override
  String g22Tile(Object value, Object row, Object col) {
    return '타일 $value, $row행 $col열';
  }

  @override
  String get g22InPlace => '제자리';

  @override
  String get g22CanMove => '이동 가능';

  @override
  String get g23Objective => '각 줄의 합이 단서와 같도록 흰 칸을 1–9로 채우세요.';

  @override
  String get g23Rule1 => '대각선 위의 단서는 오른쪽 줄의 합이에요.';

  @override
  String get g23Rule2 => '대각선 아래의 단서는 아래쪽 줄의 합이에요.';

  @override
  String get g23Rule3 => '한 줄 안에서는 같은 숫자를 쓸 수 없어요.';

  @override
  String get g23Rule4 => '칸을 누른 다음 숫자를 눌러 넣으세요.';

  @override
  String get g23Tip1 => '합이 아주 작거나 큰 짧은 줄이 실마리예요. 두 칸의 합이 3이면 1과 2뿐이에요.';

  @override
  String get g23Tip2 => '두 줄이 만나는 칸은 조건이 두 개예요. 거기서 시작하세요.';

  @override
  String get g23Reveal => '정답 공개';

  @override
  String get g23Boards => '판';

  @override
  String get g23Won => '모든 줄의 합이 맞아요';

  @override
  String get g23Block => '막힌 칸';

  @override
  String g23Clue(Object parts) {
    return '단서: $parts';
  }

  @override
  String g23ClueDown(Object sum) {
    return '세로 $sum';
  }

  @override
  String g23ClueAcross(Object sum) {
    return '가로 $sum';
  }

  @override
  String get g24Objective => '어느 행과 열에도 숫자가 겹치지 않도록 칸을 칠하세요.';

  @override
  String get g24Rule1 => '한 번 누르면 칠하고, 또 누르면 동그라미, 한 번 더 누르면 지워져요.';

  @override
  String get g24Rule2 => '칠한 칸끼리는 변이 맞닿을 수 없어요.';

  @override
  String get g24Rule3 => '칠하지 않은 칸은 모두 하나로 이어져 있어야 해요.';

  @override
  String get g24Rule4 => '겹치는 숫자만 칠할 가치가 있어요.';

  @override
  String get g24Tip1 => '한 줄에 같은 숫자 세 개가 연달아 있으면 가운데 것은 남아요.';

  @override
  String get g24Tip2 => '동그라미는 메모예요. 반드시 남아야 한다고 확인한 칸에 쓰세요.';

  @override
  String get g24Repeats => '행이나 열에 아직 겹치는 숫자가 있어요.';

  @override
  String get g24Touching => '칠한 칸 두 개가 맞닿아 있어요.';

  @override
  String get g24NotRepeat => '겹치지 않는 숫자를 칠했어요.';

  @override
  String get g24Split => '칠하지 않은 칸이 여러 구역으로 나뉘었어요.';

  @override
  String get g24ShadeOne => '한 칸 칠하기';

  @override
  String get g24Shaded => '칠함';

  @override
  String get g24Won => '모든 행과 열이 깔끔해요';

  @override
  String get g24Hint => '칸을 눌러 칠하세요.';

  @override
  String get commonShaded => '칠함';

  @override
  String get g24CircledState => '동그라미';

  @override
  String get g25Objective => '각 숫자가 그 크기의 섬에 있고, 나머지는 하나로 이어진 바다가 되도록 칠하세요.';

  @override
  String get g25Rule1 => '칸을 누를 때마다 빈칸 → 바다 → 섬 → 빈칸으로 바뀌어요.';

  @override
  String get g25Rule2 => '섬마다 숫자가 정확히 하나 있고, 그 숫자가 섬의 크기예요.';

  @override
  String get g25Rule3 => '섬끼리는 변이 맞닿지 않아요.';

  @override
  String get g25Rule4 => '바다는 하나로 이어지며 2×2 덩어리가 없어야 해요.';

  @override
  String get g25Tip1 => '두 숫자 사이의 칸은 바다예요. 두 섬에 모두 속할 수는 없어요.';

  @override
  String get g25Tip2 => '1부터 시작하세요. 1의 이웃은 모두 바다예요.';

  @override
  String get g25Pool => '2×2 덩어리가 모두 바다예요.';

  @override
  String get g25SeaSplit => '바다가 여러 조각으로 나뉘었어요.';

  @override
  String get g25BadIsland => '크기가 틀린 섬이 있어요.';

  @override
  String g25Undecided(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '아직 정하지 않은 칸이 $count개 있어요.',
    );
    return '$_temp0';
  }

  @override
  String get g25PaintOne => '한 칸 칠하기';

  @override
  String get g25Sea => '바다';

  @override
  String get g25Left => '남음';

  @override
  String get g25Won => '모든 섬의 크기가 맞아요';

  @override
  String g25IslandOf(Object size) {
    return '크기 $size의 섬';
  }

  @override
  String get g25SeaState => '바다';

  @override
  String get g25IslandState => '섬';

  @override
  String get g26Objective => '점을 따라 하나의 닫힌 고리를 그리세요.';

  @override
  String get g26Rule1 => '점 사이를 누를 때마다 없음 → 선 → X → 없음으로 바뀌어요.';

  @override
  String get g26Rule2 => '숫자는 그 칸의 네 변 중 고리가 지나는 변의 수예요.';

  @override
  String get g26Rule3 => '고리는 갈라지거나 교차하지 않아요.';

  @override
  String get g26Rule4 => '모든 선은 여러 개가 아닌 하나의 고리를 이뤄야 해요.';

  @override
  String get g26Tip1 => '0은 어느 변도 쓰지 않아요. 네 변에 바로 X를 표시하세요.';

  @override
  String get g26Tip2 => 'X는 선만큼 유용해요. 변 하나를 제외하면 나머지가 좁혀져요.';

  @override
  String get g26Start => '점 사이를 눌러 선을 그리세요.';

  @override
  String get g26Branch => '선이 세 개 이상 모인 점이 있어요.';

  @override
  String get g26WrongClue => '변의 수가 숫자와 맞지 않아요.';

  @override
  String get g26LooseEnd => '선의 끝이 끊겨 있어요.';

  @override
  String get g26TwoLoops => '고리가 두 개 이상이에요.';

  @override
  String get g26DrawOne => '선 하나 긋기';

  @override
  String get g26Lines => '선';

  @override
  String get g26Won => '깔끔한 고리 완성';

  @override
  String g26EdgeAcross(Object row, Object col, Object state) {
    return '$row행 $col열의 가로 변, $state';
  }

  @override
  String g26EdgeDown(Object row, Object col, Object state) {
    return '$row행 $col열의 세로 변, $state';
  }

  @override
  String get commonBlank => '빈칸';

  @override
  String get g26Line => '선';

  @override
  String get g27Objective => '전구끼리 서로 비추지 않으면서 모든 흰 칸을 밝히세요.';

  @override
  String get g27Rule1 => '흰 칸을 누를 때마다 빈칸 → 전구 → X → 빈칸으로 바뀌어요.';

  @override
  String get g27Rule2 => '전구는 자기 칸을 밝히고, 벽에 막힐 때까지 행과 열을 따라 비춰요.';

  @override
  String get g27Rule3 => '전구가 다른 전구를 비출 수 없어요.';

  @override
  String get g27Rule4 => '숫자가 있는 벽에는 그 숫자만큼의 전구가 맞닿아야 해요.';

  @override
  String get g27Tip1 => '0 옆의 네 칸에는 전구를 놓을 수 없어요. 바로 X를 표시하세요.';

  @override
  String get g27Tip2 => '4는 네 칸 모두 전구예요. 구석에 가까운 3도 거의 정해져 있어요.';

  @override
  String get g27SeeEachOther => '전구 두 개가 서로 비추고 있어요.';

  @override
  String get g27WrongClue => '벽의 숫자와 전구 개수가 달라요.';

  @override
  String g27Dark(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '아직 어두운 칸이 $count개 있어요.',
    );
    return '$_temp0';
  }

  @override
  String get g27PlaceOne => '전구 하나 놓기';

  @override
  String get g27Bulbs => '전구';

  @override
  String get g27DarkPill => '어둠';

  @override
  String get g27Won => '모든 칸이 밝아졌어요';

  @override
  String get commonWall => '벽';

  @override
  String g27WallNeeding(Object count) {
    return '전구 $count개가 필요한 벽';
  }

  @override
  String get g27Lit => '밝음';

  @override
  String get g27DarkState => '어두움';

  @override
  String get g27Bulb => '전구';

  @override
  String get g28Objective => '행과 열의 개수에 맞게 나무마다 옆에 텐트 하나를 치세요.';

  @override
  String get g28Rule1 => '칸을 누를 때마다 빈칸 → 텐트 → 풀밭 → 빈칸으로 바뀌어요.';

  @override
  String get g28Rule2 => '텐트는 상하좌우로 바로 붙은 나무 한 그루와 짝이 돼요.';

  @override
  String get g28Rule3 => '텐트끼리는 모서리도 닿으면 안 돼요.';

  @override
  String get g28Rule4 => '숫자는 그 행이나 열에 있어야 할 텐트의 수예요.';

  @override
  String get g28Tip1 => '0이 표시된 행이나 열은 바로 풀밭으로 채워도 돼요.';

  @override
  String get g28Tip2 => '빈 이웃 칸이 하나뿐인 나무는 거기에 텐트가 있어야 해요.';

  @override
  String get g28Touching => '텐트 두 개가 맞닿아 있어요.';

  @override
  String get g28NoPairing => '텐트와 나무가 짝이 맞지 않아요.';

  @override
  String get g28WrongCount => '행이나 열의 개수가 맞지 않아요.';

  @override
  String g28Left(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '텐트를 $count개 더 쳐야 해요.',
    );
    return '$_temp0';
  }

  @override
  String get g28PitchOne => '텐트 하나 치기';

  @override
  String get g28Tents => '텐트';

  @override
  String get g28Trees => '나무';

  @override
  String get g28Won => '모든 나무에 텐트가 생겼어요';

  @override
  String g28ColumnNeeds(num count, Object column) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$column열에 텐트 $count개 필요',
    );
    return '$_temp0';
  }

  @override
  String g28RowNeeds(num count, Object row) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$row행에 텐트 $count개 필요',
    );
    return '$_temp0';
  }

  @override
  String get g28Tree => '나무';

  @override
  String get g28Tent => '텐트';

  @override
  String get g28Grass => '풀밭';

  @override
  String get g29Objective => '모든 행과 열이 단서와 맞도록 칸을 채우세요.';

  @override
  String get g29Rule1 => '칸을 누를 때마다 미정 → 채움 → 깎음 → 미정으로 바뀌어요.';

  @override
  String get g29Rule2 => '단서는 그 줄에서 연속으로 채운 칸의 길이를 순서대로 알려 줘요.';

  @override
  String get g29Rule3 => '채운 묶음 사이에는 깎은 칸이 한 칸 이상 있어요.';

  @override
  String get g29Rule4 => '모든 행과 열이 단서와 맞으면 모양이 완성돼요.';

  @override
  String get g29Tip1 => '단서가 줄 길이와 같으면 줄 전체를 채우세요.';

  @override
  String get g29Tip2 => '칸을 깎는 것도 채우는 것만큼 유용해요. 묶음을 나눠 줘요.';

  @override
  String get g29SettleOne => '한 칸 확정하기';

  @override
  String get g29Lines => '줄';

  @override
  String get g29Won => '모양이 정확해요';

  @override
  String get g29NewShape => '새 모양';

  @override
  String g29ToMatch(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '맞춰야 할 줄이 $count개 남았어요.',
    );
    return '$_temp0';
  }

  @override
  String g29ColumnClue(Object column, Object runs) {
    return '$column열 단서 $runs';
  }

  @override
  String g29RowClue(Object row, Object runs) {
    return '$row행 단서 $runs';
  }

  @override
  String get g29Zero => '0';

  @override
  String get g29FilledState => '채움';

  @override
  String get g29Carved => '깎음';

  @override
  String get g30Objective =>
      '모든 행과 열에 각 숫자가 한 번씩 들어가고, 모든 케이지가 목표 값이 되도록 채우세요.';

  @override
  String get g30Rule1 => '칸을 누른 다음 숫자를 눌러 넣으세요.';

  @override
  String get g30Rule2 => '케이지는 굵은 선으로 둘러싼 묶음이며, 표시에 목표 값과 연산 기호가 있어요.';

  @override
  String get g30Rule3 => '뺄셈과 나눗셈은 순서에 상관없이 계산해요.';

  @override
  String get g30Rule4 => '숫자만 적힌 케이지는 그 숫자를 그대로 넣어요.';

  @override
  String get g30Tip1 => '한 칸짜리 케이지는 공짜예요. 먼저 채우세요.';

  @override
  String get g30Tip2 => '곱이 큰 두 칸짜리 케이지는 보통 가능한 조합이 적어요.';

  @override
  String get g30FillOne => '한 칸 채우기';

  @override
  String get g30Cages => '케이지';

  @override
  String get g30Won => '모든 케이지가 맞아요';

  @override
  String g30Holds(Object target) {
    return '이 칸의 숫자: $target';
  }

  @override
  String g30Makes(Object target, Object count) {
    return '이 케이지의 목표: $target (칸 수: $count)';
  }

  @override
  String g30CageAnchor(Object label) {
    return '케이지 $label';
  }

  @override
  String get commonCpu => 'CPU';

  @override
  String get commonComputerWins => '컴퓨터가 이겼어요.';

  @override
  String get commonComputerThinking => '컴퓨터가 생각 중…';

  @override
  String get commonDraw => '무승부예요.';

  @override
  String get commonYourTurnBlack => '내 차례 — 흑이에요.';

  @override
  String get commonWinningLine => '승리한 줄';

  @override
  String get commonSelected => '선택됨';

  @override
  String get commonCanMoveHere => '여기로 이동 가능';

  @override
  String get commonPuzzle => '퍼즐';

  @override
  String get g31Objective => '덧셈식이 성립하도록 각 글자가 어떤 숫자인지 알아내세요.';

  @override
  String get g31Rule1 => '글자를 누른 다음 숫자를 눌러 지정하세요.';

  @override
  String get g31Rule2 => '글자마다 서로 다른 숫자예요.';

  @override
  String get g31Rule3 => '어떤 단어도 0으로 시작할 수 없어요.';

  @override
  String get g31Rule4 => '덧셈이 맞으면 퍼즐이 풀려요.';

  @override
  String get g31Tip1 => '더 긴 답의 맨 앞 글자는 거의 항상 1이에요.';

  @override
  String get g31Tip2 => '맨 오른쪽 열부터 푸세요. 받아올림이 들어오지 않아요.';

  @override
  String get g31ChoosePuzzle => '퍼즐 선택';

  @override
  String get g31RevealLetter => '글자 하나 공개';

  @override
  String get g31Letters => '글자';

  @override
  String g31Solved(Object puzzle) {
    return '$puzzle — 해결';
  }

  @override
  String g31PuzzleLabel(Object puzzle) {
    return '퍼즐: $puzzle';
  }

  @override
  String get g31AssignAll => '모든 글자를 지정하면 합을 확인해요.';

  @override
  String g31Correct(Object total) {
    return '$total — 정답';
  }

  @override
  String g31Wrong(Object total, Object target) {
    return '계산한 합: $total, 답의 값: $target';
  }

  @override
  String g31Letter(Object letter) {
    return '글자 $letter';
  }

  @override
  String get g31Unassigned => '미지정';

  @override
  String get g31InUse => '사용 중';

  @override
  String get g32Objective => '모든 행, 열, 두 대각선의 합이 같도록 숫자를 배치하세요.';

  @override
  String get g32Rule1 => '칸을 누른 다음 숫자를 눌러 놓으세요.';

  @override
  String get g32Rule2 => '각 숫자는 정확히 한 번씩 써요.';

  @override
  String get g32Rule3 => '어두운 칸은 미리 주어진 것이라 옮길 수 없어요.';

  @override
  String get g32Rule4 => '이미 판에 있는 숫자를 다시 놓으면 그 숫자가 옮겨져요.';

  @override
  String get g32Tip1 => '3×3의 가운데 칸은 항상 가운데 숫자 5예요.';

  @override
  String get g32Tip2 => '가득 찼는데 합이 틀린 줄은 빨간색으로 표시돼요.';

  @override
  String g32LevelOption(Object rows, Object cols, Object total) {
    return '$rows×$cols · 합 $total';
  }

  @override
  String get g32FillOne => '한 칸 채우기';

  @override
  String get commonPlaced => '배치';

  @override
  String get g32Lines => '줄';

  @override
  String g32Won(Object total) {
    return '모든 줄의 합이 $total';
  }

  @override
  String g32MustSum(Object total) {
    return '모든 줄은 합이 같아야 해요: $total';
  }

  @override
  String get g32Given => '제시됨';

  @override
  String get g32LineWrong => '줄 합 틀림';

  @override
  String g32Number(Object number) {
    return '숫자 $number';
  }

  @override
  String get g32PlacedState => '배치됨';

  @override
  String get g33Objective => '주어진 입력에 대해 회로의 출력이 무엇인지 알아내세요.';

  @override
  String get g33Rule1 => '라운드마다 입력 비트가 주어져요. 게이트를 따라 추적하세요.';

  @override
  String get g33Rule2 => '그런 다음 0이나 1을 눌러 출력을 예측하세요.';

  @override
  String get g33Rule3 => '답하면 전선에 불이 들어와 실제 결과를 보여 줘요.';

  @override
  String g33Rule4(Object count) {
    return '연속으로 맞히면 연속 기록이 쌓여요. 직접 만든 회로 $count개 다음에는 랜덤 회로가 나와요. 라운드마다 새로 만들어져요.';
  }

  @override
  String get g33Tip1 => '위에서 아래로, 전선마다 값을 적어 가며 푸세요.';

  @override
  String get g33Tip2 => 'NAND와 NOR는 AND와 OR의 결과를 뒤집은 것뿐이에요.';

  @override
  String get g33ChooseCircuit => '회로 선택';

  @override
  String get g33RandomOption => '랜덤 회로 (라운드마다 새로)';

  @override
  String get g33RandomCircuit => '랜덤 회로';

  @override
  String g33HalfAdder(Object formula) {
    return '반가산기 자리올림: $formula';
  }

  @override
  String get g33Majority => '다수결: 1인 입력이 두 개 이상';

  @override
  String g33Correct(Object value) {
    return '정답 — 출력은 $value';
  }

  @override
  String g33WrongOutput(Object value, Object guess) {
    return '출력은 $guess 아닌 $value';
  }

  @override
  String get g33NextCircuit => '다음 회로';

  @override
  String g33Depth(num count, Object depth) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '깊이 $depth · 게이트 $count개',
    );
    return '$_temp0';
  }

  @override
  String get g33Another => '다른 회로';

  @override
  String get g33NewInputs => '같은 회로, 새 입력';

  @override
  String g33Input(Object name, Object value) {
    return '입력 $name, $value';
  }

  @override
  String g33Step(Object wire, Object gate, Object inputs) {
    return '$wire: $inputs의 $gate';
  }

  @override
  String g33TwoInputs(Object a, Object b) {
    return '$a, $b';
  }

  @override
  String get g33Question => '회로의 출력은?';

  @override
  String g33Answer(Object value) {
    return '답 $value';
  }

  @override
  String get g33HintAnd => '두 입력이 모두 1일 때만 출력이 1이에요.';

  @override
  String get g33HintOr => '입력이 하나라도 1이면 출력이 1이에요.';

  @override
  String get g33HintNot => '출력은 A의 반대예요. B는 연결되어 있지 않아요.';

  @override
  String get g33HintXor => '두 입력이 서로 다르면 출력이 1이에요.';

  @override
  String get g33HintNand => '두 입력이 모두 1일 때만 출력이 0이에요.';

  @override
  String get g33HintAndOr => '앞의 두 입력을 AND한 뒤, C와 OR하세요.';

  @override
  String get g33HintAndBOrC => '뒤의 두 입력을 OR한 뒤, A와 AND하세요.';

  @override
  String get g33HintNotXor => '먼저 A를 뒤집고, 그 결과를 B와 XOR하세요.';

  @override
  String get g33HintXorNotC => 'A와 B는 달라야 하고 C는 0이어야 해요.';

  @override
  String get g33HintNor => 'NOR는 두 입력이 모두 0일 때만 1이에요.';

  @override
  String get g33HintHalfAdder => 'A는 1이어야 하고 B와 C 중 정확히 하나가 1이어야 해요.';

  @override
  String get g33HintMajority => '세 입력 중 두 개 이상이 1이면 출력이 1이에요.';

  @override
  String get g33HintRandom => '게이트를 하나씩 풀며 전선마다 값을 적으세요.';

  @override
  String get g34Objective =>
      '더미에서 물건을 가져가세요. 마지막 것을 가져가는 사람의 승패는 선택한 규칙에 따라 정해져요.';

  @override
  String get g34Rule1 => '내 차례에는 한 더미에서 원하는 만큼 가져가요.';

  @override
  String get g34Rule2 => '적어도 하나는 가져가야 해요.';

  @override
  String get g34Rule3 => '컴퓨터는 님을 완벽하게 해서 이길 기회를 놓치지 않아요.';

  @override
  String get g34Rule4 => '메뉴에서 “마지막이 승리”와 “마지막이 패배”를 바꿀 수 있어요.';

  @override
  String get g34Tip1 => '모든 더미를 XOR한 값이 0이면 내가 불리한 형세예요.';

  @override
  String get g34Tip2 => '욕심내어 가져가기보다 균형 잡힌 형세를 컴퓨터에게 넘기세요.';

  @override
  String g34TakeFrom(Object pile) {
    return '더미 $pile에서 가져가세요.';
  }

  @override
  String g34ComputerTook(Object count, Object pile) {
    return '컴퓨터가 더미 $pile에서 $count개를 가져갔어요.';
  }

  @override
  String get g34TapPile => '더미를 눌러 가져가세요.';

  @override
  String get g34ScoringRule => '승패 규칙';

  @override
  String get g34Left => '남음';

  @override
  String get g34WonBanner => '완벽한 상대를 이겼어요';

  @override
  String get g34LostNormal => '컴퓨터가 마지막 것을 가져갔어요';

  @override
  String get g34LostMisere => '마지막 것이 나에게 남았어요';

  @override
  String g34Pile(num count, Object pile) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '더미 $pile, $count개',
    );
    return '$_temp0';
  }

  @override
  String g34Take(Object count) {
    return '$count개 가져가기';
  }

  @override
  String get g34RuleNormal => '마지막이 승리';

  @override
  String get g34RuleNormalDesc => '마지막 것을 가져가면 이겨요.';

  @override
  String get g34RuleMisere => '마지막이 패배';

  @override
  String get g34RuleMisereDesc => '마지막 것을 어쩔 수 없이 가져가는 사람이 져요.';

  @override
  String get g35Objective => '컴퓨터보다 상자를 더 많이 완성하세요.';

  @override
  String get g35Rule1 => '두 점 사이를 누르면 손가락에 가장 가까운 선이 그어져요.';

  @override
  String get g35Rule2 => '상자의 네 번째 변을 그으면 내 것이 되고 한 번 더 해요.';

  @override
  String get g35Rule3 => '모든 선이 그어지면 게임이 끝나요.';

  @override
  String get g35Rule4 => '상자가 더 많은 쪽이 이겨요.';

  @override
  String get g35Tip1 => '상자의 세 번째 변은 긋지 마세요. 상자를 넘겨주게 돼요.';

  @override
  String get g35Tip2 => '후반에는 가장 짧은 사슬을 열어야 가장 적게 내줘요.';

  @override
  String get g35YourTurn => '내 차례 — 두 점 사이를 누르세요.';

  @override
  String g35Level(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '각자 상자 $count개로 동점',
    );
    return '$_temp0';
  }

  @override
  String g35EdgeAcross(Object row, Object col) {
    return '$row행 $col열의 가로 선';
  }

  @override
  String g35EdgeDown(Object row, Object col) {
    return '$row행 $col열의 세로 선';
  }

  @override
  String get g35Drawn => '그어짐';

  @override
  String get g35Open => '비어 있음';

  @override
  String get g36Objective => '컴퓨터보다 먼저 내 표시를 한 줄로 놓으세요.';

  @override
  String get g36Rule1 => '나는 X이고 항상 먼저 둬요.';

  @override
  String get g36Rule2 => '빈칸을 눌러 표시를 놓으세요.';

  @override
  String get g36Rule3 => '기본은 3개, 오목 모드는 5×5 판에서 4개를 이어야 해요.';

  @override
  String get g36Rule4 => '줄은 가로, 세로, 대각선 어느 방향이든 돼요.';

  @override
  String get g36Tip1 => '3×3에서 컴퓨터는 완벽해서 무승부가 최선이에요.';

  @override
  String get g36Tip2 => '3×3에서는 가운데를 먼저 차지하는 것이 가장 강해요.';

  @override
  String get g36YourTurn => '내 차례 — 나는 X예요.';

  @override
  String get g36Variant => '방식';

  @override
  String get g36WinDrawLoss => '승/무/패';

  @override
  String get g36DrawBanner => '아무도 줄을 만들지 못했어요';

  @override
  String get g36Won => '내가 먼저 완성했어요';

  @override
  String get g36Lost => '컴퓨터가 먼저 완성했어요';

  @override
  String get g36Gomoku => '오목 5×5';

  @override
  String get g37Objective => '컴퓨터보다 먼저 내 돌 다섯 개를 한 줄로 놓으세요.';

  @override
  String get g37Rule1 => '나는 흑(●)이고 항상 먼저 둬요.';

  @override
  String get g37Rule2 => '교차점을 눌러 돌을 놓으세요.';

  @override
  String get g37Rule3 => '다섯 개 줄은 가로, 세로, 대각선 어느 방향이든 돼요.';

  @override
  String get g37Rule4 => '돌은 잡히거나 치워지지 않아요.';

  @override
  String get g37Tip1 => '열린 삼(양끝이 빈 돌 세 개)은 막지 않으면 막을 수 없는 사가 돼요.';

  @override
  String get g37Tip2 => '내가 만드는 줄의 양끝을 살피세요. 양쪽이 막히면 다섯이 될 수 없어요.';

  @override
  String get g37Tip3 => '되돌리기는 내 수와 컴퓨터의 응수를 함께 물러요.';

  @override
  String get g37Full => '판이 가득 찼어요 — 무승부.';

  @override
  String get g37WinLoss => '승/패';

  @override
  String get g37DrawBanner => '아무도 오목을 만들지 못했어요';

  @override
  String get g37Won => '오목 완성';

  @override
  String get g37Lost => '컴퓨터가 먼저 오목을 만들었어요';

  @override
  String get g37BlackStone => '흑돌';

  @override
  String get g37WhiteStone => '백돌';

  @override
  String get g38Objective => '컴퓨터보다 더 많은 돌을 남기고 끝내세요.';

  @override
  String get g38Rule1 => '나는 흑(●)이고 항상 먼저 둬요.';

  @override
  String get g38Rule2 => '놓는 돌과 내 다른 돌 사이에 컴퓨터의 돌이 한 줄로 끼어야 해요.';

  @override
  String get g38Rule3 => '끼인 돌은 모든 방향에서 한꺼번에 내 색으로 뒤집혀요.';

  @override
  String get g38Rule4 => '둘 곳이 없으면 차례를 넘기고 상대가 다시 둬요.';

  @override
  String get g38Rule5 => '양쪽 모두 둘 수 없으면 게임이 끝나요.';

  @override
  String get g38Tip1 => '모서리는 다시 뒤집히지 않아요. 판에서 가장 강한 자리예요.';

  @override
  String get g38Tip2 => '빈 모서리 옆 칸은 피하세요. 대개 모서리를 내주게 돼요.';

  @override
  String get g38Tip3 => '초반에 크게 앞서는 것은 함정이에요. 중반에 돌이 적을수록 나중에 선택지가 많아지곤 해요.';

  @override
  String g38DrawEach(Object count) {
    return '무승부 — 각각 $count개.';
  }

  @override
  String g38YouWin(Object you, Object cpu) {
    return '$you–$cpu, 내가 이겼어요.';
  }

  @override
  String g38ComputerWins(Object cpu, Object you) {
    return '$cpu–$you, 컴퓨터가 이겼어요.';
  }

  @override
  String get g38Passed => '컴퓨터가 둘 곳이 없어 다시 내 차례예요.';

  @override
  String get g38DrawBanner => '판을 똑같이 나눠 가졌어요';

  @override
  String get g38Won => '내 돌이 더 많이 남았어요';

  @override
  String get g38Lost => '컴퓨터의 돌이 더 많이 남았어요';

  @override
  String get g38BlackDisc => '흑돌';

  @override
  String get g38WhiteDisc => '백돌';

  @override
  String get g38Playable => '둘 수 있음';

  @override
  String get g39Objective => '외통수를 강제하는 수를 찾으세요. 항상 백이 먼저 둬요.';

  @override
  String get g39Rule1 => '내 기물을 누른 다음 옮길 곳을 누르세요.';

  @override
  String get g39Rule2 => '합법적으로 갈 수 있는 칸이 표시돼요.';

  @override
  String get g39Rule3 => '1수 외통은 한 수면 되고, 2수 외통은 흑의 응수 뒤에 한 수 더 둬야 해요.';

  @override
  String get g39Rule4 => '저장된 정답 하나뿐 아니라 실제로 외통인 수는 모두 인정돼요.';

  @override
  String get g39Tip1 => '먼저 체크를 찾고, 그중 킹이 피할 수 없는 것을 골라 보세요.';

  @override
  String get g39Tip2 => '도망갈 칸이 없는 킹은 자기 기물에 갇혀 외통당하는 경우가 많아요.';

  @override
  String get g39Tip3 => '보고 싶다면 정답 보기로 풀이를 재생할 수 있어요.';

  @override
  String get g39Solved => '외통수 — 잘하셨어요.';

  @override
  String get g39FinishIt => '이제 끝내세요.';

  @override
  String g39Replied(Object move) {
    return '흑이 $move 수를 뒀어요. 이제 끝내세요.';
  }

  @override
  String get g39Wrong => '그 수는 아니에요 — 다시 해 보세요.';

  @override
  String get g39Puzzles => '퍼즐';

  @override
  String g39AllOption(Object count) {
    return '모든 퍼즐 ($count)';
  }

  @override
  String g39MateIn1Option(Object count) {
    return '1수 외통 ($count)';
  }

  @override
  String g39MateIn2Option(Object count) {
    return '2수 외통 — 더 어려움 ($count)';
  }

  @override
  String get g39Reveal => '정답 보기';

  @override
  String get g39MateIn1 => '1수 외통';

  @override
  String get g39MateIn2 => '2수 외통';

  @override
  String get commonPuzzlePrevious => '이전 퍼즐';

  @override
  String get commonPuzzleNext => '다음 퍼즐';

  @override
  String g39Title1(Object piece) {
    return '1수 외통 — $piece';
  }

  @override
  String g39Title2(Object piece) {
    return '2수 외통 — $piece';
  }

  @override
  String g39Hint1(Object piece, Object square) {
    return '핵심 기물: $square의 $piece. 이 기물의 한 수로 바로 끝나요.';
  }

  @override
  String g39Hint2(Object piece, Object square) {
    return '핵심 기물: $square의 $piece. 이것부터 두면 흑이 어떻게 응수해도 외통이에요.';
  }

  @override
  String get g39King => '킹';

  @override
  String get g39Queen => '퀸';

  @override
  String get g39Rook => '룩';

  @override
  String get g39Bishop => '비숍';

  @override
  String get g39Knight => '나이트';

  @override
  String get g39Pawn => '폰';

  @override
  String get g39WhiteKing => '백 킹';

  @override
  String get g39WhiteQueen => '백 퀸';

  @override
  String get g39WhiteRook => '백 룩';

  @override
  String get g39WhiteBishop => '백 비숍';

  @override
  String get g39WhiteKnight => '백 나이트';

  @override
  String get g39WhitePawn => '백 폰';

  @override
  String get g39BlackKing => '흑 킹';

  @override
  String get g39BlackQueen => '흑 퀸';

  @override
  String get g39BlackRook => '흑 룩';

  @override
  String get g39BlackBishop => '흑 비숍';

  @override
  String get g39BlackKnight => '흑 나이트';

  @override
  String get g39BlackPawn => '흑 폰';

  @override
  String get g40Objective => '컴퓨터의 말을 모두 잡거나 움직일 수 없게 만드세요.';

  @override
  String get g40Rule1 => '나는 빨간색이고 위쪽을 향해 먼저 움직여요.';

  @override
  String get g40Rule2 => '말은 어두운 칸으로 대각선 한 칸씩 움직여요.';

  @override
  String get g40Rule3 => '바로 옆의 상대 말을 뛰어넘어 잡아요.';

  @override
  String get g40Rule4 => '잡기는 의무예요. 뛰어넘을 수 있으면 반드시 잡아야 해요.';

  @override
  String get g40Rule5 => '연속으로 뛰어넘을 수 있으면 같은 차례에 이어서 해야 해요.';

  @override
  String get g40Rule6 => '끝 줄에 도달한 말은 왕이 되며, 왕은 앞뒤로 움직여요.';

  @override
  String get g40Tip1 => '잡기가 의무이므로 말을 내주면 컴퓨터를 원치 않는 곳으로 끌어낼 수 있어요.';

  @override
  String get g40Tip2 => '뒷줄을 지키면 컴퓨터가 왕을 만들지 못해요.';

  @override
  String get g40Tip3 => '80턴 동안 잡기나 일반 말의 이동이 없으면 무승부예요.';

  @override
  String get g40DrawStatus => '한동안 진전이 없어 무승부예요.';

  @override
  String get g40KeepJumping => '계속 뛰어넘어야 해요.';

  @override
  String get g40MustCapture => '반드시 잡아야 해요.';

  @override
  String get g40YourTurn => '내 차례 — 나는 빨간색이에요.';

  @override
  String get g40DrawBanner => '양쪽 모두 진전이 없었어요';

  @override
  String get g40Won => '판의 상대 말을 모두 없앴어요';

  @override
  String get g40Lost => '컴퓨터가 내 말을 모두 없앴어요';

  @override
  String get g40RedPiece => '빨간 말';

  @override
  String get g40RedKing => '빨간 왕';

  @override
  String get g40BlackPiece => '검은 말';

  @override
  String get g40BlackKing => '검은 왕';

  @override
  String get g40Movable => '이동 가능';

  @override
  String commonColumn(Object column) {
    return '$column열';
  }

  @override
  String commonColumnCard(Object column, Object position) {
    return '$column열 $position번째 카드';
  }

  @override
  String get commonFaceDown => '뒤집힌 상태';

  @override
  String commonFoundation(Object suit) {
    return '$suit 파운데이션';
  }

  @override
  String commonCardName(Object rank, Object suit) {
    return '$suit $rank';
  }

  @override
  String get commonRankAce => '에이스';

  @override
  String get commonRankJack => '잭';

  @override
  String get commonRankQueen => '퀸';

  @override
  String get commonRankKing => '킹';

  @override
  String get commonSuitSpades => '스페이드';

  @override
  String get commonSuitHearts => '하트';

  @override
  String get commonSuitDiamonds => '다이아';

  @override
  String get commonSuitClubs => '클럽';

  @override
  String get commonHome => '완성';

  @override
  String get commonNewDeal => '새로 돌리기';

  @override
  String get commonAllFoundations => '파운데이션 네 곳을 모두 완성했어요.';

  @override
  String get commonTapDestination => '카드를 옮길 곳을 누르세요.';

  @override
  String get commonHint => '힌트';

  @override
  String get commonOpponent => '상대';

  @override
  String commonPlayingLevel(Object level) {
    return '난이도: $level';
  }

  @override
  String get commonNotRecordedHint => '힌트를 써서 기록되지 않아요';

  @override
  String get commonLeft => '남음';

  @override
  String get commonGiven => '제시됨';

  @override
  String get commonPlayable => '둘 수 있음';

  @override
  String get g41Objective => '같은 패를 짝지어 144개를 모두 없애세요.';

  @override
  String get g41Rule1 => '위에 아무것도 없고 왼쪽이나 오른쪽이 비어 있는 패는 고를 수 있어요.';

  @override
  String get g41Rule2 => '같은 종류의 열린 패 두 개를 눌러 가져가세요.';

  @override
  String get g41Rule3 => '꽃 패는 아무 꽃 패와, 계절 패는 아무 계절 패와 짝이 돼요.';

  @override
  String get g41Rule4 => '더 뺄 수 없으면 섞기로 남은 패를 다시 배치해요.';

  @override
  String get g41Tip1 => '모든 판은 없앨 수 있지만, 가능한 수가 모두 승리로 이어지지는 않아요.';

  @override
  String get g41Tip2 => '위와 끝쪽 패부터 빼세요. 가장 많은 패가 풀려요.';

  @override
  String get g41Tip3 => '막히면 되돌리기로 돌아가세요. 힌트는 끝까지 갈 수 있는 짝을 보여 줘요.';

  @override
  String get g41Cleared => '모두 없앴어요.';

  @override
  String get g41NoMovesUndo => '더 뺄 패가 없어요 — 되돌리거나 섞으세요.';

  @override
  String get g41NoMovesShuffle => '더 뺄 패가 없어요 — 섞어서 계속하세요.';

  @override
  String g41TilesLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '패 $count개 남았어요.',
    );
    return '$_temp0';
  }

  @override
  String get g41Shuffle => '섞기';

  @override
  String get g41Shuffles => '섞은 횟수';

  @override
  String get g41NoShuffle => '섞지 않고 클리어';

  @override
  String g41ClearedShuffles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count번 섞어 클리어',
    );
    return '$_temp0';
  }

  @override
  String g41Tile(Object slot) {
    return '패 $slot';
  }

  @override
  String get g41Free => '열림';

  @override
  String get g41Blocked => '막힘';

  @override
  String get g41Hinted => '추천';

  @override
  String g41Circles(Object number) {
    return '통수패 $number';
  }

  @override
  String g41Bamboo(Object number) {
    return '삭수패 $number';
  }

  @override
  String g41Characters(Object number) {
    return '만수패 $number';
  }

  @override
  String get g41WindEast => '동풍';

  @override
  String get g41WindSouth => '남풍';

  @override
  String get g41WindWest => '서풍';

  @override
  String get g41WindNorth => '북풍';

  @override
  String get g41DragonRed => '홍중';

  @override
  String get g41DragonGreen => '녹발';

  @override
  String get g41DragonWhite => '백판';

  @override
  String g41Flower(Object number) {
    return '꽃 $number';
  }

  @override
  String g41Season(Object number) {
    return '계절 $number';
  }

  @override
  String get g42Objective => '파운데이션 네 곳을 에이스부터 킹까지 쌓으세요.';

  @override
  String get g42Rule1 => '카드를 눌러 집고 옮길 곳을 누르세요. 되돌리기도 한 번의 이동으로 쳐요.';

  @override
  String get g42Rule2 => '아래 열에서는 색을 번갈아 가며 내림차순으로 쌓아요.';

  @override
  String get g42Rule3 => '빈 열에는 킹만 놓을 수 있어요.';

  @override
  String get g42Rule4 => '이미 순서대로 놓인 카드 묶음만 함께 옮길 수 있어요.';

  @override
  String get g42Rule5 =>
      '덱을 누르면 카드를 한 장 뒤집어요. 메뉴에서 3장 뽑기를 고르면 3장씩 뒤집고 맨 위 카드만 쓸 수 있어요. 덱이 다 떨어지면 다시 사용해요.';

  @override
  String get g42Tip1 => '뒤집힌 카드를 일찍 열어 주세요. 묻힌 열은 짐이 돼요.';

  @override
  String get g42Tip2 =>
      '카드를 너무 일찍 올리면 그 카드가 필요한 카드가 묶일 수 있어요. 언제든 다시 내려놓을 수 있어요.';

  @override
  String get g42Tip3 => '모든 카드가 앞면이 되면 자동 완성으로 끝낼 수 있어요.';

  @override
  String get g42EveryCardUp => '모든 카드가 열렸어요 — 마무리하세요.';

  @override
  String g42HomeCount(Object count) {
    return '52장 중 $count장 완성.';
  }

  @override
  String get g42Draw => '뽑기';

  @override
  String get g42DrawOne => '1장 뽑기';

  @override
  String get g42DrawThree => '3장 뽑기 — 더 어려움';

  @override
  String get g42Finish => '마무리';

  @override
  String get g42StockRecycle => '빈 덱, 눌러서 다시 사용';

  @override
  String g42Stock(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '덱, 카드 $count장',
    );
    return '$_temp0';
  }

  @override
  String get g42Waste => '버린 패';

  @override
  String get g43Objective => '파운데이션 네 곳을 에이스부터 킹까지 쌓으세요.';

  @override
  String get g43Rule1 => '처음부터 모든 카드가 앞면이라 숨겨진 것이 없어요.';

  @override
  String get g43Rule2 => '되돌리기도 한 번의 이동으로 쳐요.';

  @override
  String get g43Rule3 => '아래 열에서는 색을 번갈아 가며 내림차순으로 쌓아요.';

  @override
  String get g43Rule4 => '빈 열에는 어떤 카드든 놓을 수 있어요.';

  @override
  String get g43Rule5 => '프리셀 한 칸에는 카드 한 장을 둬요.';

  @override
  String get g43Rule6 => '프리셀로 한 장씩 옮길 수 있는 만큼의 묶음만 한 번에 옮겨져요.';

  @override
  String get g43Tip1 =>
      '옮길 수 있는 한도는 (빈 프리셀 + 1)이며 빈 열마다 × 2가 돼요. 그러니 프리셀을 비워 두어야 카드를 움직일 수 있어요.';

  @override
  String get g43Tip2 => '열 하나를 비우는 것은 생각보다 가치가 커요. 옮길 수 있는 양이 두 배가 돼요.';

  @override
  String get g43Tip3 => '거의 모든 판은 이길 수 있어요. 막혔다면 운보다는 어느 수를 잘못 둔 거예요.';

  @override
  String get g43NoMoves => '더 둘 수가 없어요 — 다시 돌리세요.';

  @override
  String g43Holding(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '카드 $count장을 들고 있어요 — 옮길 곳을 누르세요.',
    );
    return '$_temp0';
  }

  @override
  String g43CanMove(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '한 번에 $count장 옮길 수 있어요.',
    );
    return '$_temp0';
  }

  @override
  String g43FreeCell(Object number) {
    return '프리셀 $number';
  }

  @override
  String get g44Objective => '킹부터 에이스까지의 묶음 여덟 개를 만드세요. 완성된 묶음은 판에서 사라져요.';

  @override
  String get g44Rule1 => '카드는 한 단계 높은 카드 위로 옮겨요. 7은 8 위에 놓아요.';

  @override
  String get g44Rule2 => '내림차순 묶음 위에 다른 카드가 없으면 통째로 움직여요.';

  @override
  String get g44Rule3 => '빈 열에는 어떤 카드든 놓을 수 있어요.';

  @override
  String get g44Rule4 => '돌리면 모든 열에 카드가 한 장씩 놓여요. 단, 빈 열이 없어야 해요.';

  @override
  String get g44Rule5 => '뒤집힌 카드가 드러나면 앞면이 돼요.';

  @override
  String get g44Tip1 => '가능하면 열을 비우세요. 킹이 갈 수 있는 유일한 곳이에요.';

  @override
  String get g44Tip2 =>
      '돌리기 전에 모든 열이 새 카드를 받을 수 있는지 확인하세요. 못 쓰는 카드가 오면 회복하기 어려워요.';

  @override
  String get g44Tip3 => '마지막으로 돌린 시점까지는 되돌리기가 무제한이라 마음껏 시험해도 돼요.';

  @override
  String get g44AllRuns => '묶음 여덟 개를 모두 완성했어요.';

  @override
  String get g44HoldingOne => '카드를 들고 있어요 — 놓을 곳을 누르세요.';

  @override
  String g44Holding(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '카드 $count장을 들고 있어요 — 놓을 곳을 누르세요.',
    );
    return '$_temp0';
  }

  @override
  String get g44Stuck => '둘 수도, 되돌릴 수도 없어요.';

  @override
  String get g44FillEmpty => '돌리기 전에 빈 열을 채우세요.';

  @override
  String get g44NoMoves => '둘 수가 없어요 — 되돌리거나 다시 돌리세요.';

  @override
  String g44DealsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '돌리기 $count번 남음',
    );
    return '$_temp0';
  }

  @override
  String g44FaceDownCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '뒤집힌 카드 $count장.',
    );
    return '$_temp0';
  }

  @override
  String get g44Runs => '묶음';

  @override
  String g44RunsCompleted(Object done, Object total) {
    return '묶음 $total개 중 $done개 완성';
  }

  @override
  String g44Deal(Object count) {
    return '돌리기 ($count)';
  }

  @override
  String get g44CanDrop => '여기에 놓을 수 있음';

  @override
  String get g45Objective => '상대보다 내 저장고에 돌을 더 많이 모으세요.';

  @override
  String get g45Rule1 => '내 여섯 구덩이 중 하나를 눌러 돌을 집으세요.';

  @override
  String get g45Rule2 =>
      '돌은 시계 반대 방향으로 구덩이마다 하나씩 놓아요. 내 저장고에는 넣지만 상대 저장고에는 넣지 않아요.';

  @override
  String get g45Rule3 => '마지막 돌이 내 저장고에 들어가면 한 번 더 해요.';

  @override
  String get g45Rule4 => '마지막 돌이 내 쪽의 빈 구덩이에 들어가면 그 돌과 맞은편 구덩이의 돌을 모두 가져가요.';

  @override
  String get g45Rule5 => '한쪽의 돌이 모두 없어지면 남은 돌은 다른 쪽이 가져요.';

  @override
  String get g45Tip1 => '연속 차례를 노리세요. 돌 수가 저장고까지 딱 맞는 구덩이를 찾고, 또 찾아보세요.';

  @override
  String get g45Tip2 => '내 쪽의 빈 구덩이는 돌을 잡기 위한 함정이에요.';

  @override
  String get g45Tip3 => '상대의 빈 구덩이 맞은편에 무엇이 남는지 살피세요.';

  @override
  String g45YouWin(Object you, Object opponent) {
    return '$you–$opponent, 내가 이겼어요.';
  }

  @override
  String g45OpponentWins(Object opponent, Object you) {
    return '$opponent–$you, 상대가 이겼어요.';
  }

  @override
  String g45Draw(Object count) {
    return '각각 $count개로 무승부예요.';
  }

  @override
  String get g45Thinking => '상대가 생각 중…';

  @override
  String g45Captured(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '돌 $count개를 잡았어요.',
    );
    return '$_temp0';
  }

  @override
  String get g45FreeTurn => '한 번 더 — 다시 두세요.';

  @override
  String get g45OpponentFreeTurn => '상대가 한 번 더 둬요.';

  @override
  String get g45YourTurn => '내 차례 — 내 구덩이를 누르세요.';

  @override
  String g45OpponentPit(Object number) {
    return '상대 구덩이 $number';
  }

  @override
  String g45YourPit(Object number) {
    return '내 구덩이 $number';
  }

  @override
  String g45Stones(num count, Object place) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$place, 돌 $count개',
    );
    return '$_temp0';
  }

  @override
  String get g45YourStore => '내 저장고';

  @override
  String get g45OpponentStore => '상대 저장고';

  @override
  String get g46Objective => '탑 전체를 다른 기둥으로 옮기세요.';

  @override
  String get g46Rule1 => '기둥을 눌러 맨 위 원반을 들고, 놓을 곳을 누르세요.';

  @override
  String get g46Rule2 => '한 번에 원반 하나만 옮겨요.';

  @override
  String get g46Rule3 => '원반을 더 작은 원반 위에 놓을 수 없어요.';

  @override
  String get g46Rule4 => '나머지 두 기둥 중 어느 쪽에 완성해도 돼요.';

  @override
  String get g46Tip1 => '원반 N개는 최소 2^N − 1번이 필요해요. 3개면 7번, 6개면 63번이에요.';

  @override
  String get g46Tip2 => '원반 N개를 옮기려면 먼저 N−1개를 비켜야 해요. 이것이 퍼즐의 전부예요.';

  @override
  String get g46Tip3 => '되돌리기는 공짜예요. 이동 횟수도 함께 줄어요.';

  @override
  String g46SolvedPerfect(Object count) {
    return '$count번 만에 해결 — 가능한 최소예요.';
  }

  @override
  String g46SolvedWasted(Object moves, Object wasted) {
    return '$moves번 만에 해결, 필요보다 $wasted번 더 썼어요.';
  }

  @override
  String g46TryDisc(Object disc, Object from, Object to) {
    return '원반 $disc 옮기기: $from → $to.';
  }

  @override
  String get g46TapPeg => '놓을 기둥을 누르세요.';

  @override
  String g46MovesLeft(Object count) {
    return '여기서부터 최소 $count번 남았어요.';
  }

  @override
  String get g46BestPossible => '최소 횟수';

  @override
  String g46PerfectBanner(Object count) {
    return '완벽해요 — $count번';
  }

  @override
  String g46FewestFor(Object count) {
    return '원반 $count개의 최소 횟수';
  }

  @override
  String g46FewestIs(Object count) {
    return '최소 횟수는 $count번';
  }

  @override
  String get g46Discs => '원반';

  @override
  String g46Peg(Object name) {
    return '기둥 $name';
  }

  @override
  String g46PegDiscs(Object list) {
    return '원반 $list';
  }

  @override
  String get g46HintTarget => '힌트 목표';

  @override
  String get g47Objective => '왼쪽 위 모서리에서 오른쪽 아래의 별까지 걸어가세요.';

  @override
  String get g47Rule1 => '미로를 밀거나 방향 패드를 눌러 한 칸씩 움직여요.';

  @override
  String get g47Rule2 => '벽은 지나갈 수 없어요. 뚫린 곳으로만 이동할 수 있어요.';

  @override
  String get g47Rule3 => '모든 미로는 두 칸을 잇는 길이 정확히 하나예요.';

  @override
  String get g47Rule4 => '뒤로 가도 걸음 수에 들어가서, 길을 잘못 들면 두 배로 손해예요.';

  @override
  String get g47Tip1 => '힌트는 출발점이 아니라 현재 위치에서 가장 짧은 길의 다음 이동을 보여 줘요.';

  @override
  String get g47Tip2 => '힌트를 쓴 판은 최고 기록에 남지 않아요.';

  @override
  String get g47Tip3 => '한쪽 벽을 따라가면 완전한 미로에서는 언제나 나갈 수 있지만, 가장 짧은 길인 경우는 드물어요.';

  @override
  String g47SolvedPerfect(Object count) {
    return '$count걸음 만에 해결 — 가능한 최소예요.';
  }

  @override
  String g47SolvedOptimal(Object steps, Object optimal) {
    return '$steps걸음 만에 해결 — $optimal걸음이 가능했어요.';
  }

  @override
  String get g47RouteShown => '경로가 표시됐어요.';

  @override
  String get g47KeepGoing => '계속 가세요.';

  @override
  String g47TryMoving(Object direction) {
    return '이동해 볼 방향: $direction';
  }

  @override
  String g47StepsLeft(Object count) {
    return '여기서부터 최소 $count걸음 남았어요.';
  }

  @override
  String get g47BackToStart => '처음으로';

  @override
  String get g47Steps => '걸음';

  @override
  String get g47Shortest => '최단';

  @override
  String g47PerfectBanner(Object count) {
    return '완벽한 경로 — $count걸음';
  }

  @override
  String g47SolvedBanner(Object count) {
    return '$count걸음 만에 해결';
  }

  @override
  String g47ShortestWas(Object count) {
    return '최단 경로는 $count걸음이었어요';
  }

  @override
  String get g47NewMaze => '새 미로';

  @override
  String g47Semantics(Object size, Object row, Object col, Object steps) {
    return '$size×$size 미로. 현재 위치는 $row행 $col열. 목표까지 $steps걸음.';
  }

  @override
  String get g47Solve => '풀이';

  @override
  String g47Move(Object direction) {
    return '$direction 이동';
  }

  @override
  String get g47Blocked => '막힘';

  @override
  String get g48Objective =>
      '같은 격자에서 두 탐색 알고리즘이 최단 경로를 찾는 것을 보고, 얼마나 다르게 작동하는지 확인하세요.';

  @override
  String get g48Rule1 => '격자를 끌어 벽을 그리고, 벽을 누르면 없어져요.';

  @override
  String get g48Rule2 => '초록 모서리가 출발점, 빨간 모서리가 목표예요.';

  @override
  String get g48Rule3 => '너비 우선 탐색은 모든 방향으로 고르게 퍼져 나가요.';

  @override
  String get g48Rule4 => 'A*는 남은 거리를 길잡이로 삼아 목표를 향해 나아가요.';

  @override
  String get g48Rule5 => '둘 다 항상 최단 경로를 찾아요. 차이는 찾기까지의 작업량이에요.';

  @override
  String get g48Tip1 => '같은 격자에서 둘 다 실행해 차이를 보세요. A*는 보통 절반 남짓한 칸만 살펴요.';

  @override
  String get g48Tip2 => '통로를 막으면 A*의 이점이 사라져요. 직선 방향이 대체로 맞을 때만 추정이 도움이 돼요.';

  @override
  String get g48Tip3 => '무작위 격자에는 항상 길이 있어서, 직접 막지 않는 한 탐색은 실패하지 않아요.';

  @override
  String get g48Searching => '탐색 중…';

  @override
  String g48DrawWalls(Object algorithm) {
    return '벽을 그린 뒤 $algorithm 실행.';
  }

  @override
  String get g48NoRouteRemove => '길이 없어요 — 벽을 지우거나 무작위로 만드세요.';

  @override
  String get g48NoRoute => '목표로 가는 길이 없어요.';

  @override
  String g48Fewer(Object algorithm, Object count, Object other) {
    return '$algorithm: $other보다 $count칸 적게 살폈어요.';
  }

  @override
  String g48More(Object algorithm, Object count, Object other) {
    return '$algorithm: $other보다 $count칸 더 살폈어요.';
  }

  @override
  String get g48Same => '둘 다 같은 수의 칸을 살폈어요.';

  @override
  String g48Found(Object steps, Object cells) {
    return '$cells칸을 살펴 $steps걸음 경로를 찾았어요.';
  }

  @override
  String get g48LookedAt => '살핀 칸';

  @override
  String get g48Route => '경로';

  @override
  String get g48BestAStar => '최고 A*';

  @override
  String g48Run(Object algorithm) {
    return '$algorithm 실행';
  }

  @override
  String get g48Random => '무작위';

  @override
  String get g48Clear => '지우기';

  @override
  String g48Summary(Object algorithm, Object cells, Object steps) {
    return '$algorithm: $cells칸 탐색, 경로 $steps걸음';
  }

  @override
  String g48Line(Object algorithm, Object cells, Object steps) {
    return '$algorithm: $cells칸 · $steps걸음';
  }

  @override
  String g48Grid(Object walls, Object cells) {
    return '격자, 벽 $walls개. $cells칸 탐색.';
  }

  @override
  String get g48NoRouteShown => '표시된 경로가 없어요.';

  @override
  String g48RouteOf(Object steps) {
    return '$steps걸음 경로.';
  }

  @override
  String get g48BfsDesc => '모든 방향으로 고르게 탐색해요.';

  @override
  String get g48AStarDesc => '맨해튼 거리로 목표를 향해 가요.';

  @override
  String get g49Objective => '섬마다 숫자만큼 다리를 놓고, 모든 섬이 하나로 이어지게 하세요.';

  @override
  String get g49Rule1 => '섬 하나를 누르고 다른 섬을 누르면 다리가 놓여요.';

  @override
  String get g49Rule2 => '같은 두 섬을 다시 누르면 두 겹 다리, 한 번 더 누르면 지워져요.';

  @override
  String get g49Rule3 => '다리는 가로나 세로로 곧게 놓이며 대각선은 안 돼요.';

  @override
  String get g49Rule4 => '다리끼리 교차하거나 섬 위를 지날 수 없어요.';

  @override
  String get g49Rule5 => '다리 수가 숫자와 같으면 그 섬은 완성이에요.';

  @override
  String get g49Tip1 => '8인 섬은 네 방향 모두 두 겹 다리여야 하니, 그것부터 놓으면 안전해요.';

  @override
  String get g49Tip2 => '1과 1은 절대 연결할 수 없어요. 둘만 다른 섬들과 떨어지게 돼요.';

  @override
  String get g49Tip3 => '숫자를 모두 맞춰도 부족해요. 섬이 모두 하나로 이어져야 해요.';

  @override
  String get g49Building => '퍼즐을 만드는 중…';

  @override
  String get g49Connected => '모든 섬이 연결됐어요.';

  @override
  String g49NeedsMore(Object count) {
    return '다른 섬을 누르세요. 이 섬에는 $count개가 더 필요해요.';
  }

  @override
  String get g49IslandDone => '이 섬은 완성됐어요. 다른 섬을 눌러 연결하세요.';

  @override
  String get g49NotConnected => '숫자는 모두 맞지만 섬이 모두 이어지지 않았어요.';

  @override
  String g49IslandsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '아직 다리가 필요한 섬이 $count개 있어요.',
    );
    return '$_temp0';
  }

  @override
  String get g49ClearBridges => '다리 지우기';

  @override
  String g49Island(Object row, Object col, Object needed, Object built) {
    return '$row행 $col열의 섬, 필요 $needed개, 현재 $built개';
  }

  @override
  String get g49Done => '완성';

  @override
  String get g50Objective => '규칙을 어기지 않고 모든 빈칸을 0이나 1로 채우세요.';

  @override
  String get g50Rule1 => '칸을 누를 때마다 빈칸, 0, 1, 다시 빈칸으로 바뀌어요.';

  @override
  String get g50Rule2 => '같은 숫자 세 개가 가로나 세로로 연달아 올 수 없어요.';

  @override
  String get g50Rule3 => '각 행과 열에는 0과 1의 개수가 같아요.';

  @override
  String get g50Rule4 => '똑같은 두 행이나 똑같은 두 열이 있으면 안 돼요.';

  @override
  String get g50Rule5 => '주어진 숫자는 음영 처리되며 바꿀 수 없어요.';

  @override
  String get g50Tip1 => '0 0 같은 쌍은 양옆이 1이어야 해요. 가장 먼저 찾아보세요.';

  @override
  String get g50Tip2 => '같은 숫자 사이의 빈칸 1 _ 1에는 다른 숫자가 들어가요.';

  @override
  String get g50Tip3 => '행에 1이 이미 다 있으면 남은 칸은 모두 0이에요.';

  @override
  String get g50AllRules => '모든 규칙을 지켰어요.';

  @override
  String g50Breaking(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '칸 $count개가 규칙을 어겨요.',
    );
    return '$_temp0';
  }

  @override
  String get g50FullWrong => '판이 가득 찼지만 어딘가 틀렸어요.';

  @override
  String commonCellsLeftToFill(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '채울 칸이 $count개 남았어요.',
    );
    return '$_temp0';
  }

  @override
  String get commonHideMistakes => '실수 숨기기';

  @override
  String get commonShowMistakes => '실수 표시';

  @override
  String get commonClearEntries => '내 입력 지우기';

  @override
  String get commonRevealCell => '한 칸 공개';

  @override
  String get commonBreaksRule => '규칙 위반';

  @override
  String get g51Objective => '항목마다 어느 집이 어떤 값을 가지는지 알아낸 뒤 질문에 답하세요.';

  @override
  String get g51Rule1 => '집들은 한 줄로 서 있고 왼쪽부터 1번이에요.';

  @override
  String get g51Rule2 =>
      '클래식은 유명한 다섯 집 수수께끼예요. 쉬움, 보통, 어려움은 매번 3, 4, 5채의 새 수수께끼가 나와요.';

  @override
  String get g51Rule3 => '모든 값은 정확히 한 집에만 있어서, 격자의 한 행에 같은 값이 두 번 나오지 않아요.';

  @override
  String get g51Rule4 => '칸을 누를 때마다 그 항목의 값이 차례로 바뀌어요.';

  @override
  String get g51Rule5 => '단서만으로 배치가 단 하나로 정해져요.';

  @override
  String get g51Tip1 =>
      '“노르웨이 사람은 첫 번째 집에 산다”와 “가운데 집은 우유를 마신다”는 칸 하나를 바로 확정해요. 거기서 시작하세요.';

  @override
  String get g51Tip2 => '“옆에 산다”는 양쪽 어느 쪽이든 되지만, “바로 왼쪽”은 아니에요.';

  @override
  String get g51Tip3 => '단서 목록은 언제든 한 번 눌러 볼 수 있고, 지금 격자와 모순되는 단서를 강조해 줘요.';

  @override
  String g51Solved(Object question, Object answer) {
    return '$question $answer.';
  }

  @override
  String g51CluesBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '모순되는 단서가 $count개 있어요.',
    );
    return '$_temp0';
  }

  @override
  String get g51ValueTwice => '같은 행에 값이 두 번 쓰였어요.';

  @override
  String g51CellsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '알아낼 칸이 $count개 남았어요.',
    );
    return '$_temp0';
  }

  @override
  String get g51RiddleMenu => '수수께끼';

  @override
  String get g51ClassicOption => '클래식 (집 5채)';

  @override
  String g51SizeOption(Object level, Object houses) {
    return '$level (집 $houses채, 매번 새로)';
  }

  @override
  String get g51ClearGrid => '격자 비우기';

  @override
  String get g51StopChecking => '확인 끄기';

  @override
  String get g51CheckWork => '내 답 확인';

  @override
  String get g51StartOver => '처음부터';

  @override
  String get g51NewRiddle => '새 수수께끼';

  @override
  String get g51ClassicLine => '클래식 수수께끼 · 집 5채';

  @override
  String g51SizeLine(Object level, Object houses) {
    return '$level 수수께끼 · 집 $houses채';
  }

  @override
  String get g51Grid => '격자';

  @override
  String get g51Clues => '단서';

  @override
  String g51ClueLabel(Object number, Object clue) {
    return '단서 $number. $clue';
  }

  @override
  String get g51Contradicts => '지금 격자와 모순돼요.';

  @override
  String g51House(Object number) {
    return '$number번 집';
  }

  @override
  String g51CellLabel(Object category, Object house) {
    return '$category, $house번 집';
  }

  @override
  String get g51UsedTwice => '두 번 사용';

  @override
  String get g51Wrong => '틀림';

  @override
  String g51ClueAtHouse(Object who, Object house) {
    return '$who의 집은 $house번이에요.';
  }

  @override
  String g51ClueSame(Object a, Object b) {
    return '같은 사람: $a = $b';
  }

  @override
  String g51ClueLeftOf(Object a, Object b) {
    return '$a의 집은 $b의 집 바로 왼쪽이에요.';
  }

  @override
  String g51ClueNextTo(Object a, Object b) {
    return '$a의 집은 $b의 집 바로 옆이에요.';
  }

  @override
  String g51Question(Object who) {
    return '$who, 누구일까요?';
  }

  @override
  String get g51ClassicQuestion => '물고기 주인은 누구일까요?';

  @override
  String get g51Classic1 => '영국인은 빨간 집에 살아요.';

  @override
  String get g51Classic2 => '스웨덴인은 개를 키워요.';

  @override
  String get g51Classic3 => '덴마크인은 차를 마셔요.';

  @override
  String get g51Classic4 => '초록 집은 흰 집의 바로 왼쪽에 있어요.';

  @override
  String get g51Classic5 => '초록 집 주인은 커피를 마셔요.';

  @override
  String get g51Classic6 => '말보로를 피우는 사람은 새를 키워요.';

  @override
  String get g51Classic7 => '노란 집 주인은 던힐을 피워요.';

  @override
  String get g51Classic8 => '가운데 집 남자는 우유를 마셔요.';

  @override
  String get g51Classic9 => '노르웨이인은 첫 번째 집에 살아요.';

  @override
  String get g51Classic10 => '블렌드를 피우는 남자는 고양이 주인의 옆집에 살아요.';

  @override
  String get g51Classic11 => '말을 키우는 남자는 던힐을 피우는 사람의 옆집에 살아요.';

  @override
  String get g51Classic12 => '블루마스터를 피우는 사람은 맥주를 마셔요.';

  @override
  String get g51Classic13 => '독일인은 프린스를 피워요.';

  @override
  String get g51Classic14 => '노르웨이인은 파란 집 옆에 살아요.';

  @override
  String get g51Classic15 => '블렌드를 피우는 사람에게는 물을 마시는 이웃이 있어요.';

  @override
  String get g51CatNationality => '국적';

  @override
  String get g51CatColour => '색';

  @override
  String get g51CatPet => '반려동물';

  @override
  String get g51CatDrink => '음료';

  @override
  String get g51CatHobby => '취미';

  @override
  String get g51CatSmoke => '담배';

  @override
  String get g51VBrit => '영국인';

  @override
  String get g51VSwede => '스웨덴인';

  @override
  String get g51VDane => '덴마크인';

  @override
  String get g51VNorwegian => '노르웨이인';

  @override
  String get g51VGerman => '독일인';

  @override
  String get g51VItalian => '이탈리아인';

  @override
  String get g51VRed => '빨강';

  @override
  String get g51VGreen => '초록';

  @override
  String get g51VWhite => '하양';

  @override
  String get g51VYellow => '노랑';

  @override
  String get g51VBlue => '파랑';

  @override
  String get g51VOrange => '주황';

  @override
  String get g51VDog => '개';

  @override
  String get g51VCat => '고양이';

  @override
  String get g51VBird => '새';

  @override
  String get g51VHorse => '말';

  @override
  String get g51VFish => '물고기';

  @override
  String get g51VRabbit => '토끼';

  @override
  String get g51VTea => '차';

  @override
  String get g51VCoffee => '커피';

  @override
  String get g51VMilk => '우유';

  @override
  String get g51VJuice => '주스';

  @override
  String get g51VWater => '물';

  @override
  String get g51VCocoa => '코코아';

  @override
  String get g51VBeer => '맥주';

  @override
  String get g51VChess => '체스';

  @override
  String get g51VPainting => '그림';

  @override
  String get g51VGardening => '원예';

  @override
  String get g51VCycling => '자전거';

  @override
  String get g51VMusic => '음악';

  @override
  String get g51VReading => '독서';

  @override
  String get g51PBrit => '영국인';

  @override
  String get g51PSwede => '스웨덴인';

  @override
  String get g51PDane => '덴마크인';

  @override
  String get g51PNorwegian => '노르웨이인';

  @override
  String get g51PGerman => '독일인';

  @override
  String get g51PItalian => '이탈리아인';

  @override
  String get g51PRed => '빨간 집 사람';

  @override
  String get g51PGreen => '초록 집 사람';

  @override
  String get g51PWhite => '흰 집 사람';

  @override
  String get g51PYellow => '노란 집 사람';

  @override
  String get g51PBlue => '파란 집 사람';

  @override
  String get g51POrange => '주황 집 사람';

  @override
  String get g51PDog => '개 주인';

  @override
  String get g51PCat => '고양이 주인';

  @override
  String get g51PBird => '새 주인';

  @override
  String get g51PHorse => '말 주인';

  @override
  String get g51PFish => '물고기 주인';

  @override
  String get g51PRabbit => '토끼 주인';

  @override
  String get g51PTea => '차를 마시는 사람';

  @override
  String get g51PCoffee => '커피를 마시는 사람';

  @override
  String get g51PMilk => '우유를 마시는 사람';

  @override
  String get g51PJuice => '주스를 마시는 사람';

  @override
  String get g51PWater => '물을 마시는 사람';

  @override
  String get g51PCocoa => '코코아를 마시는 사람';

  @override
  String get g51PChess => '체스 두는 사람';

  @override
  String get g51PPainting => '화가';

  @override
  String get g51PGardening => '정원사';

  @override
  String get g51PCycling => '자전거 타는 사람';

  @override
  String get g51PMusic => '음악가';

  @override
  String get g51PReading => '독서가';

  @override
  String get commonClearCell => '칸 비우기';

  @override
  String get commonPickCellFirst => '먼저 칸을 선택하세요';

  @override
  String get commonRepeated => '중복';

  @override
  String commonNumberButton(Object number) {
    return '숫자 $number';
  }

  @override
  String commonNumberCell(Object number) {
    return '숫자 $number';
  }

  @override
  String get g52Objective => '모든 행, 열, 굵은 선 구역에 별을 두 개씩 놓으세요.';

  @override
  String get g52Rule1 => '칸을 한 번 누르면 별, 또 누르면 제외 표시, 다시 누르면 지워져요.';

  @override
  String get g52Rule2 => '별끼리는 대각선으로도 닿을 수 없어요.';

  @override
  String get g52Rule3 => '모든 행, 열, 구역에는 별이 정확히 두 개예요.';

  @override
  String get g52Rule4 => '점은 나만의 메모라 규칙에는 영향이 없어요.';

  @override
  String get g52Tip1 => '두 행 안에 갇힌 구역은 그 두 행을 모두 써야 하므로, 그 행의 다른 칸은 모두 제외돼요.';

  @override
  String get g52Tip2 => '행에 별 두 개가 생기면 나머지를 제외하세요. 보통 이웃 구역이 정해져요.';

  @override
  String get g52Tip3 => '별 하나는 주변 여덟 칸을 모두 제외해요. 판에서 가장 강력한 추리예요.';

  @override
  String get g52AllStars => '모든 행, 열, 구역에 별이 두 개예요.';

  @override
  String g52StarsBreaking(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '별 $count개가 규칙을 어겨요.',
    );
    return '$_temp0';
  }

  @override
  String get g52AllPlacedWrong => '별을 모두 놓았지만 어딘가 틀렸어요.';

  @override
  String g52StarsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '놓을 별이 $count개 남았어요.',
    );
    return '$_temp0';
  }

  @override
  String get commonClearMarks => '내 표시 지우기';

  @override
  String get g52Stars => '별';

  @override
  String g52Summary(num count, Object size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$size×$size, 별 $count개',
    );
    return '$_temp0';
  }

  @override
  String get g52RevealStar => '별 하나 공개';

  @override
  String g52Region(Object region) {
    return '구역 $region';
  }

  @override
  String get g52Star => '별';

  @override
  String get g52RuledOut => '제외';

  @override
  String get g53Objective => '행과 열 옆의 숫자와 수은이 찬 칸 수가 같도록 온도계를 채우세요.';

  @override
  String get g53Rule1 => '수은은 둥근 밑부분에서 올라오며 중간이 비지 않아요.';

  @override
  String get g53Rule2 => '칸을 누르면 거기까지 차고, 다시 누르면 그 아래로 빠져요.';

  @override
  String get g53Rule3 => '온도계는 비우거나 끝까지 채우거나 중간까지 채울 수 있어요.';

  @override
  String get g53Rule4 => '판의 모든 칸은 온도계 하나에 속해요.';

  @override
  String get g53Tip1 => '단서가 가로 길이와 같은 행은 가득 차야 해요. 그 행을 지나는 온도계의 아래쪽이 확정돼요.';

  @override
  String get g53Tip2 => '단서가 0이면 그 줄의 밑부분은 모두 비어요. 밑부분을 못 채우면 그 위도 못 채워요.';

  @override
  String get g53Tip3 => '밑부분부터 풀어 가세요. 수은이 그 칸에 닿아야 그다음을 채울 수 있어요.';

  @override
  String get g53AllMatch => '모든 행과 열이 맞아요.';

  @override
  String g53TooMuch(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '줄 $count개에 수은이 너무 많아요.',
    );
    return '$_temp0';
  }

  @override
  String g53NotMatching(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '줄 $count개가 아직 맞지 않아요.',
    );
    return '$_temp0';
  }

  @override
  String get g53DrainAll => '모든 온도계 비우기';

  @override
  String get g53LinesLeft => '남은 줄';

  @override
  String get g53FillOne => '온도계 하나 채우기';

  @override
  String g53ColumnClue(Object column, Object needed, Object has) {
    return '$column열 필요 $needed, 현재 $has';
  }

  @override
  String g53RowClue(Object row, Object needed, Object has) {
    return '$row행 필요 $needed, 현재 $has';
  }

  @override
  String g53Thermometer(Object number) {
    return '온도계 $number';
  }

  @override
  String get g53Bulb => '밑부분';

  @override
  String get g53Tip => '끝';

  @override
  String get g53Middle => '중간';

  @override
  String get g53Filled => '채움';

  @override
  String get g54Rule2 => '같은 숫자 세 개가 가로나 세로로 연달아 올 수 없어요.';

  @override
  String get g54Rule5 => '음영 칸의 숫자는 주어진 것이라 바꿀 수 없어요.';

  @override
  String get g54Tip1 => '1 1 같은 쌍은 양옆이 0이어야 해요. 먼저 찾아보세요.';

  @override
  String get g54Tip2 => '같은 숫자 사이의 빈칸 0 _ 0에는 다른 숫자가 들어가요.';

  @override
  String get g54Tip3 => '매일 모두에게 같은 퍼즐이 주어져서, 한 번 풀면 내일까지 풀린 상태예요.';

  @override
  String get g54DailyDone => '오늘의 퍼즐 완료. 새 퍼즐은 내일이에요.';

  @override
  String get g54Today => '오늘';

  @override
  String get g54Daily => '데일리';

  @override
  String get g54Practice => '연습';

  @override
  String g54DailyNumber(Object day) {
    return '데일리 #$day';
  }

  @override
  String get g55Objective => '가장자리 숫자만큼 그 방향에서 건물이 보이도록 판에 높이를 채우세요.';

  @override
  String get g55Rule1 => '각 행과 열에는 1부터 판 크기까지의 높이를 한 번씩 써요.';

  @override
  String get g55Rule2 => '건물은 앞에 더 높은 건물이 없으면 보여요.';

  @override
  String get g55Rule3 => '칸을 누른 뒤 높이를 고르세요. 같은 높이를 다시 누르면 지워져요.';

  @override
  String get g55Rule4 => '판 밖의 숫자는 안쪽을 바라볼 때 보이는 건물 수예요.';

  @override
  String get g55Tip1 => '단서가 1이면 가장 높은 건물이 바로 그 가장자리에 있어요.';

  @override
  String get g55Tip2 => '단서가 판 크기와 같으면 1, 2, 3 순서로 점점 높아져요.';

  @override
  String get g55Tip3 => '4×4에서 단서 2는 가장자리에 가까운 두 칸에 가장 높은 건물이 올 수 없게 해요.';

  @override
  String get g55AllClues => '모든 단서가 맞아요.';

  @override
  String get g55HeightRepeated => '행이나 열에 높이가 겹쳐요.';

  @override
  String g55LinesWrong(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '줄 $count개가 단서와 맞지 않아요.',
    );
    return '$_temp0';
  }

  @override
  String get g55ChooseHeight => '그 칸의 높이를 고르세요.';

  @override
  String g55HeightButton(Object height) {
    return '높이 $height';
  }

  @override
  String g55HeightCell(Object height) {
    return '높이 $height';
  }

  @override
  String g55ClueTop(Object number, Object clue, Object visible) {
    return '위 단서 $number: $clue개 보임, 현재 $visible개';
  }

  @override
  String g55ClueBottom(Object number, Object clue, Object visible) {
    return '아래 단서 $number: $clue개 보임, 현재 $visible개';
  }

  @override
  String g55ClueLeft(Object number, Object clue, Object visible) {
    return '왼쪽 단서 $number: $clue개 보임, 현재 $visible개';
  }

  @override
  String g55ClueRight(Object number, Object clue, Object visible) {
    return '오른쪽 단서 $number: $clue개 보임, 현재 $visible개';
  }

  @override
  String get g55NoMatch => '맞지 않음';

  @override
  String get g56Objective => '각 행과 열에 모든 값이 한 번씩 들어가고 칸 사이의 부등호가 모두 맞도록 채우세요.';

  @override
  String get g56Rule1 => 'N×N 판의 각 행과 열에는 1부터 N까지의 값을 한 번씩 써요.';

  @override
  String get g56Rule2 => '칸 사이의 부등호는 뾰족한 쪽이 작은 값이에요.';

  @override
  String get g56Rule3 => '칸을 누른 뒤 값을 누르세요. 같은 값을 다시 누르면 지워져요.';

  @override
  String get g56Rule4 => '일부 칸만 주어지며, 퍼즐의 대부분은 부등호가 알려 줘요.';

  @override
  String get g56Tip1 =>
      '같은 방향으로 이어진 부등호는 전체를 확정해요. 5×5에서 a < b < c < d < e는 1 2 3 4 5뿐이에요.';

  @override
  String get g56Tip2 => '부등호의 큰 쪽 칸은 1이 될 수 없고, 작은 쪽 칸은 N이 될 수 없어요.';

  @override
  String get g56Tip3 => '모든 부등호가 필요해요. 하나를 무시할 수 있다면 어딘가에서 실수한 거예요.';

  @override
  String get g56AllSigns => '모든 부등호가 맞아요.';

  @override
  String get g56ValueRepeated => '행이나 열에 값이 겹쳐요.';

  @override
  String g56SignsBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '어긋나는 부등호가 $count개 있어요.',
    );
    return '$_temp0';
  }

  @override
  String get g56ChooseValue => '그 칸의 값을 고르세요.';

  @override
  String g56ValueButton(Object value) {
    return '값 $value';
  }

  @override
  String g56ValueCell(Object value) {
    return '값 $value';
  }

  @override
  String g56Sign(Object row1, Object col1, Object row2, Object col2) {
    return '$row1행 $col1열과 $row2행 $col2열 사이의 부등호: 앞 칸이 더 작음';
  }

  @override
  String get g56Contradicted => '어긋남';

  @override
  String get g57Objective => '각 숫자가 다음 숫자와 맞닿도록 1부터 판을 채우세요.';

  @override
  String get g57Rule1 => '대각선도 맞닿은 것이라 숫자의 이웃은 최대 여덟 개예요.';

  @override
  String get g57Rule2 => '모든 칸을 정확히 한 번씩 쓰고, 모든 숫자는 한 번씩 나와요.';

  @override
  String get g57Rule3 => '칸을 누른 뒤 숫자를 누르세요. 같은 숫자를 다시 누르면 지워져요.';

  @override
  String get g57Rule4 => '첫 숫자와 마지막 숫자는 항상 주어져요.';

  @override
  String get g57Tip1 => '주어진 숫자에서 바깥으로 풀어 가세요. 다음 숫자는 그 이웃에만 놓을 수 있어요.';

  @override
  String get g57Tip2 => '주어진 두 숫자가 몇 칸 차이라면 사이의 칸 수를 세세요. 간격을 정확히 이어야 해요.';

  @override
  String get g57Tip3 => '모서리 칸은 이웃이 셋뿐이라 보통 사슬이 그대로 지나가야 해요.';

  @override
  String get g57ChainDone => '사슬이 처음부터 끝까지 이어졌어요.';

  @override
  String get g57NumberTwice => '숫자가 두 번 이상 쓰였어요.';

  @override
  String g57NotTouching(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '다음 숫자와 닿지 않는 숫자가 $count개 있어요.',
    );
    return '$_temp0';
  }

  @override
  String get g57ChooseNumber => '그 칸의 숫자를 고르세요.';

  @override
  String g57LeftNext(num count, Object next) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count칸 남았어요 — 다음 숫자: $next',
    );
    return '$_temp0';
  }

  @override
  String get g57AlreadyPlaced => '이미 놓음';

  @override
  String get g57NextNeeded => '다음에 놓을 숫자';

  @override
  String get g57NotTouchingNext => '다음 숫자와 닿지 않음';

  @override
  String get g58Objective => '각 숫자가 다음 숫자 옆에 오도록 1부터 판을 채우세요.';

  @override
  String get g58Rule1 => '옆이란 가로나 세로만 뜻해요. 대각선은 안 돼요.';

  @override
  String get g58Tip1 => '방향이 넷뿐이라 모서리 칸은 이웃이 둘이에요. 사슬은 거기서 꺾여야 해요.';

  @override
  String get g58Tip2 =>
      '2만큼 차이 나는 주어진 두 숫자 사이에는 칸이 정확히 하나 있고, 그 칸은 둘 다에 닿아야 해요.';

  @override
  String get g58Tip3 => '대각선이 없는 히다토라서 매 단계가 훨씬 더 정해져 있어요.';

  @override
  String get g59Objective =>
      '모든 행과 열에 각 숫자가 한 번씩 들어가고, 모든 케이지가 목표 값이 되도록 채우세요.';

  @override
  String get g59Rule1 => '칸을 누른 다음 숫자를 눌러 넣으세요.';

  @override
  String get g59Rule2 => '케이지는 굵은 선으로 둘러싼 묶음이며, +12나 ×24처럼 연산 기호가 먼저 표시돼요.';

  @override
  String get g59Rule3 => '뺄셈과 나눗셈은 순서에 상관없이 계산해요.';

  @override
  String get g59Rule4 => '숫자만 적힌 케이지는 그 숫자를 그대로 넣어요.';

  @override
  String get g59Tip1 => '곱이 큰 두 칸짜리 케이지는 보통 맞는 쌍이 하나뿐이에요.';

  @override
  String get g59Tip2 =>
      '케이지와 거의 다 찬 행이 만나는 곳에서 시작하세요. 케이지가 숫자를 좁히고 행이 나머지를 지워요.';

  @override
  String get g59Tip3 => '캘큐도쿠는 연산 기호를 먼저 쓰는 것만 다른 케이지 산수예요.';

  @override
  String get g60Objective =>
      '모든 구역을 1부터 구역 크기까지의 숫자로 채우되, 맞닿은 칸에 같은 숫자가 없어야 해요.';

  @override
  String get g60Rule1 => '세 칸짜리 구역에는 1, 2, 3이 정확히 한 번씩 들어가요.';

  @override
  String get g60Rule2 => '대각선도 맞닿은 것이라 숫자가 겹치면 안 되는 이웃은 최대 여덟 칸이에요.';

  @override
  String get g60Rule4 => '주어진 숫자는 굵게 표시되며 바꿀 수 없어요.';

  @override
  String get g60Tip1 => '가장 작은 구역부터 시작하세요. 두 칸 구역은 배치가 두 가지뿐이에요.';

  @override
  String get g60Tip2 => '1은 주변 여덟 칸의 1을 모두 제외해서, 이웃 구역이 바로 정해지곤 해요.';

  @override
  String get g60Tip3 => '큰 구역이 작은 구역을 감싸면 보통 작은 쪽이 먼저 풀려요.';

  @override
  String get g60AllRegions => '모든 구역이 올바르게 채워졌어요.';

  @override
  String get g60RepeatedInRegion => '구역 안에 숫자가 겹쳐요.';

  @override
  String g60PairsTouching(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '같은 숫자인 맞닿은 칸이 $count쌍 있어요.',
    );
    return '$_temp0';
  }

  @override
  String g60RegionHolds(Object highest) {
    return '이 구역에는 1부터 $highest까지 들어가요. 하나를 고르세요.';
  }

  @override
  String g60CellsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count칸 남았어요.',
    );
    return '$_temp0';
  }

  @override
  String get g60TooLarge => '이 구역에는 너무 큰 숫자';

  @override
  String g60Region(Object region, Object size) {
    return '$size칸짜리 구역 $region';
  }

  @override
  String get g61Objective =>
      '점마다 하나씩 구역을 만들어 판 전체를 나누되, 점을 중심으로 반 바퀴 돌려도 모양이 같아야 해요.';

  @override
  String get g61Rule1 => '모든 칸은 구역 하나에 속하고, 모든 구역에는 점이 정확히 하나예요.';

  @override
  String get g61Rule2 => '구역은 자기 점을 중심으로 180° 돌려도 그대로여야 해요.';

  @override
  String get g61Rule3 => '구역은 이어져 있어야 해요. 모서리만 닿은 칸은 연결된 것이 아니에요.';

  @override
  String get g61Rule4 =>
      '칸을 누르면 그 칸을 가질 수 있는 가장 가까운 은하에 넣어요. 다시 누르면 다른 은하로 바뀌고, 길게 누르면 지워져요.';

  @override
  String get g61Tip1 => '누를 때마다 그 칸과 대칭 칸이 함께 배정되므로 항상 대칭 쌍을 놓게 돼요.';

  @override
  String get g61Tip2 =>
      '모서리와 가장자리부터 시작하세요. 테두리 근처 칸은 같은 테두리 근처의 점에만 속할 수 있어서 선택이 하나뿐일 때가 많아요.';

  @override
  String get g61Tip3 =>
      '칸 가운데의 점은 그 칸 하나만 가질 수 있고, 변이나 모서리의 점은 항상 둘 또는 넷 이상을 가져요.';

  @override
  String get g61AllWhole => '모든 은하가 온전하고 대칭이에요.';

  @override
  String g61NotJoined(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '끊어진 은하가 $count개 있어요.',
    );
    return '$_temp0';
  }

  @override
  String g61NoMirror(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '은하 안에 대칭 칸이 없는 칸이 $count개 있어요.',
    );
    return '$_temp0';
  }

  @override
  String get g61AllClaimed => '모든 칸을 배정했어요 — 모양을 확인하세요.';

  @override
  String g61LeftClaim(num count, Object galaxy) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '배정할 칸 $count개 남음. 은하 $galaxy 채우는 중.',
    );
    return '$_temp0';
  }

  @override
  String get g61ClearClaims => '내 배정 지우기';

  @override
  String g61Detail(num count, Object size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$size×$size · 은하 $count개',
    );
    return '$_temp0';
  }

  @override
  String g61Galaxy(Object number) {
    return '은하 $number';
  }

  @override
  String g61GalaxyCell(Object number) {
    return '은하 $number';
  }

  @override
  String get g61Unclaimed => '미배정';

  @override
  String get g61Dot => '점';

  @override
  String g61OutOfReach(Object number) {
    return '은하 $number에 넣을 수 없음';
  }

  @override
  String g61Options(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '선택지 $count개',
    );
    return '$_temp0';
  }

  @override
  String get g62Objective =>
      '모든 칸을 밝게 또는 어둡게 칠해 각 색이 하나로 이어지고, 2×2가 한 색으로만 되지 않게 하세요.';

  @override
  String get g62Rule1 => '연결은 변끼리 맞닿는 것이며 모서리만 닿는 것은 아니에요.';

  @override
  String get g62Rule2 => '모든 칸은 둘 중 한 색이 되고 빈칸은 남지 않아요.';

  @override
  String get g62Rule3 => '칸을 누를 때마다 빈칸, 밝게, 어둡게, 빈칸으로 바뀌어요.';

  @override
  String get g62Rule4 => '주어진 칸은 표시되어 있으며 바꿀 수 없어요.';

  @override
  String get g62Tip1 => '한 색을 칠하면 2×2 덩어리가 되는 칸을 찾으세요. 그러면 다른 색이 확정돼요.';

  @override
  String get g62Tip2 => '색은 막혀 고립되면 안 돼요. 칠해서 구역이 둘로 끊긴다면 다른 색이어야 해요.';

  @override
  String get g62Tip3 => '모서리에서 시작하면 좋아요. 모서리와 두 이웃은 서로를 정해 주곤 해요.';

  @override
  String get g62AllWhole => '두 구역 모두 온전하고 2×2 덩어리가 없어요.';

  @override
  String g62Blocks(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '한 색으로만 된 2×2가 $count개 있어요.',
    );
    return '$_temp0';
  }

  @override
  String get g62LightSplit => '밝은 구역이 여러 조각이에요.';

  @override
  String get g62DarkSplit => '어두운 구역이 여러 조각이에요.';

  @override
  String get g62BothSplit => '두 구역 모두 여러 조각이에요.';

  @override
  String g62CellsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '칠할 칸이 $count개 남았어요.',
    );
    return '$_temp0';
  }

  @override
  String get commonClearColours => '내 색칠 지우기';

  @override
  String get g62Light => '밝음';

  @override
  String get g62Dark => '어두움';

  @override
  String get g62InBlock => '한 색 2×2 덩어리 안';

  @override
  String get g63Objective =>
      '도미노 한 벌이 펼쳐져 있지만 경계선이 없어요. 이웃한 칸을 짝지어 모든 도미노를 찾으세요.';

  @override
  String get g63Rule1 => '도미노 하나는 변이 맞닿은 두 칸을 차지해요.';

  @override
  String get g63Rule2 => '한 벌의 도미노는 각각 한 번씩만 나오므로, 같은 숫자 쌍이 둘일 수 없어요.';

  @override
  String get g63Rule3 => '모든 칸은 도미노 하나에 속해요.';

  @override
  String get g63Rule4 => '칸을 누르고 이웃 칸을 누르면 짝이 되고, 짝지은 칸을 두 번 누르면 풀려요.';

  @override
  String get g63Tip1 => '판 전체에 한 번만 나오는 숫자 쌍부터 시작하세요. 그 도미노는 놓일 자리가 하나뿐이에요.';

  @override
  String get g63Tip2 => '아래 목록은 아직 못 찾은 도미노를 보여 줘요. 몇 곳에만 나오는 숫자를 살펴보세요.';

  @override
  String get g63Tip3 => '모서리 칸은 이웃이 둘뿐이라 일찍 정해지곤 해요.';

  @override
  String get g63AllFound => '모든 도미노를 찾았어요.';

  @override
  String g63UsedTwice(Object dominoes) {
    return '두 번 이상 쓴 도미노: $dominoes';
  }

  @override
  String get g63TapNeighbour => '이제 이웃 칸을 누르세요.';

  @override
  String g63StillToFind(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '찾아야 할 도미노가 $count개 남았어요.',
    );
    return '$_temp0';
  }

  @override
  String get g63ClearPairings => '내 짝 지우기';

  @override
  String g63Set(Object range) {
    return '$range 도미노 한 벌';
  }

  @override
  String get g63RevealDomino => '도미노 하나 공개';

  @override
  String g63Domino(Object low, Object high) {
    return '도미노 $low $high';
  }

  @override
  String get g63ToFind => '아직 못 찾음';

  @override
  String get g63Found => '찾음';

  @override
  String get g63Paired => '짝지음';

  @override
  String get g63Unpaired => '짝 없음';

  @override
  String get g63Duplicate => '중복 도미노';

  @override
  String get g64Objective =>
      '원들을 지나는 하나의 닫힌 고리를 그리세요. 고리는 이웃한 칸을 잇고, 교차하지 않으며, 모든 칸을 지나지 않아도 돼요.';

  @override
  String get g64Rule1 => '흰 원: 고리가 곧게 지나가고, 양옆 칸 중 적어도 한 곳에서 꺾여야 해요.';

  @override
  String get g64Rule2 => '검은 원: 고리가 원에서 꺾이고, 양쪽 두 칸은 모두 곧게 지나가야 해요.';

  @override
  String get g64Rule3 => '이웃한 두 칸 사이를 눌러 선을 긋거나 지워요.';

  @override
  String get g64Rule4 => '모든 원은 고리 위에 있어야 해요.';

  @override
  String get g64Tip1 => '판 가장자리의 검은 원은 꺾는 방법이 하나뿐이니 거기서 시작하세요.';

  @override
  String get g64Tip2 =>
      '나란한 흰 원 두 개는 둘 다 곧게 지나가야 하므로, 고리는 둘을 곧게 지난 바로 뒤에서 꺾여요.';

  @override
  String get g64Tip3 => '검은 원은 양쪽에 곧은 두 칸이 필요해서, 뻗는 방향의 테두리 바로 옆에는 있을 수 없어요.';

  @override
  String get g64AllDone => '고리 하나, 모든 원의 규칙 충족.';

  @override
  String get g64TapBetween => '두 칸 사이를 눌러 선을 그으세요.';

  @override
  String g64Branches(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '선이 세 개 이상인 칸이 $count개 있어요.',
    );
    return '$_temp0';
  }

  @override
  String g64LooseEnds(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '끊긴 끝 $count개 — 고리는 닫혀야 해요.',
    );
    return '$_temp0';
  }

  @override
  String g64CirclesBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '규칙에 안 맞는 원이 $count개 있어요.',
    );
    return '$_temp0';
  }

  @override
  String g64SegmentsDrawn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '선 $count개를 그었어요.',
    );
    return '$_temp0';
  }

  @override
  String get g64EraseLoop => '내 고리 지우기';

  @override
  String get g64Circles => '원';

  @override
  String get g64RevealSegment => '선 하나 공개';

  @override
  String g64Segment(Object row1, Object col1, Object row2, Object col2) {
    return '$row1행 $col1열과 $row2행 $col2열 사이의 선';
  }

  @override
  String get g64Drawn => '그어짐';

  @override
  String get g65Objective =>
      '숫자가 적힌 모서리마다 그 수만큼 칠한 칸이 닿고, 칠하지 않은 칸은 모두 이어지도록 칠하세요.';

  @override
  String get g65Rule1 =>
      '숫자는 칸 안이 아니라 모서리에 있으며, 그 모서리를 둘러싼 칸을 세요. 판 안쪽은 네 칸, 가장자리는 두 칸, 판 모퉁이는 한 칸이에요.';

  @override
  String get g65Rule2 =>
      '칠하지 않은 칸이 개울이며, 하나로 이어져야 해요. 모서리만 닿으면 안 되고 변끼리 이어져야 해요.';

  @override
  String get g65Rule3 => '칸을 누를 때마다 빈칸, 칠함, 물, 빈칸으로 바뀌어요.';

  @override
  String get g65Rule4 => '물 표시는 나만의 메모이며, 개울은 그 칸들로 판정해요.';

  @override
  String get g65Tip1 => '0은 주변 모든 칸을 한 번에 정해 주고, 4도 마찬가지예요.';

  @override
  String get g65Tip2 => '판 모퉁이는 칸 하나에만 닿으므로 그 숫자가 곧 그 칸의 답이에요.';

  @override
  String get g65Tip3 =>
      '칠한 칸의 대각선에 주의하세요. 모서리만 만나는 두 칸은 개울로 이어지지 않아 대각선이 개울을 둘로 끊어요.';

  @override
  String get g65AllDone => '모든 모서리가 맞고 개울이 하나예요.';

  @override
  String g65CornersBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '이제 맞출 수 없는 모서리가 $count개 있어요.',
    );
    return '$_temp0';
  }

  @override
  String get g65Split => '개울이 여러 조각이에요.';

  @override
  String get g65AllDecided => '모든 칸을 정했어요 — 모서리를 확인하세요.';

  @override
  String get g65ClearShading => '내 색칠 지우기';

  @override
  String g65Corner(Object row, Object col, Object value) {
    return '모서리 $row, $col: $value';
  }

  @override
  String get g65CannotSatisfy => '맞출 수 없음';

  @override
  String get g65Clear => '물';

  @override
  String get g65BesideBroken => '맞출 수 없는 모서리 옆';

  @override
  String get commonTurn => '회전';

  @override
  String get commonFlip => '뒤집기';

  @override
  String get commonPickPieceFirst => '먼저 조각을 선택하세요.';

  @override
  String get commonPieceNoFit => '그 조각은 거기에 안 맞아요.';

  @override
  String commonPiece(Object name) {
    return '조각 $name';
  }

  @override
  String get commonInTray => '보관함에 있음';

  @override
  String commonOnBoardAt(Object row, Object col) {
    return '판의 $row행 $col열에 있음';
  }

  @override
  String commonTurnNumber(Object turn) {
    return '회전 $turn';
  }

  @override
  String commonPiecesPlaced(Object placed, Object total) {
    return '조각 $total개 중 $placed개를 놓았어요.';
  }

  @override
  String get g66Objective => '각 숫자 주위에 그 수만큼의 직사각형을 칠하되, 칠하지 않은 물은 하나로 남게 하세요.';

  @override
  String get g66Rule1 => '칠한 덩어리는 숫자 하나를 담은 직사각형이고, 넓이가 그 숫자와 같아야 해요.';

  @override
  String get g66Rule2 => '칠한 직사각형끼리는 모서리도 닿지 않아요.';

  @override
  String get g66Rule3 => '칠하지 않은 칸은 변끼리 모두 이어져야 해요.';

  @override
  String get g66Rule4 => '2×2 덩어리가 모두 칠하지 않은 칸일 수는 없어요.';

  @override
  String get g66Rule5 => '칸을 누를 때마다 빈칸, 물, 칠함, 빈칸으로 바뀌어요.';

  @override
  String get g66Tip1 => '1은 그 자체가 직사각형이라 주변 칸이 모두 물이에요.';

  @override
  String get g66Tip2 => '2×2 금지 규칙이 핵심이에요. 2×2 물 자리에는 직사각형이 반드시 닿아야 해요.';

  @override
  String get g66Tip3 => '가장자리 근처의 숫자는 가능한 모양이 적어요. 옆에서 한 칸 떨어진 6은 2×3만 돼요.';

  @override
  String get g66AllDone => '모든 직사각형이 맞고 물이 하나예요.';

  @override
  String g66WaterBlocks(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '모두 물인 2×2 덩어리가 $count개 있어요.',
    );
    return '$_temp0';
  }

  @override
  String get g66NotRectangle => '직사각형이 아닌 칠한 덩어리가 있어요.';

  @override
  String get g66WrongNumber => '숫자와 맞지 않는 칠한 덩어리가 있어요.';

  @override
  String get g66CornerTouch => '칠한 덩어리 두 개가 모서리에서 만나요.';

  @override
  String get g66WaterSplit => '물이 여러 조각이에요.';

  @override
  String get g66AllDecided => '모든 칸을 정했어요 — 직사각형을 확인하세요.';

  @override
  String commonCellsLeftToDecide(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '정해야 할 칸이 $count개 남았어요.',
    );
    return '$_temp0';
  }

  @override
  String get g66Water => '물';

  @override
  String get g67Objective =>
      '흰 칸에 검은 삼각형을 놓아, 남는 흰 영역이 모두 똑바른 또는 45° 기울어진 직사각형이 되게 하세요.';

  @override
  String get g67Rule1 => '삼각형은 칸을 대각선으로 자른 절반이에요. 칸마다 최대 하나예요.';

  @override
  String get g67Rule2 => '검은 벽의 숫자는 바로 옆 칸에 있는 삼각형의 수예요.';

  @override
  String get g67Rule3 => '칸의 모서리 근처를 누르면 그쪽에 삼각형이 생기고, 같은 모서리를 다시 누르면 없어져요.';

  @override
  String get g67Rule4 => '칸 가운데를 누르면 점이 찍혀요. 삼각형이 없다는 나만의 메모예요.';

  @override
  String get g67Tip1 => '0이면 옆 칸이 모두 완전히 흰색이에요.';

  @override
  String get g67Tip2 => '기울어진 직사각형은 테두리 전체가 삼각형이에요. 네 개면 가장 작은 마름모가 돼요.';

  @override
  String get g67Tip3 => '흰 모서리는 뾰족할 수 없어요. 영역이 45° 쐐기로 끝난다면 근처 어딘가가 틀린 거예요.';

  @override
  String get g67AllDone => '모든 흰 영역이 직사각형이에요.';

  @override
  String g67NumbersBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '이제 맞출 수 없는 숫자가 $count개 있어요.',
    );
    return '$_temp0';
  }

  @override
  String get g67NotRectangle => '직사각형이 될 수 없는 흰 영역이 있어요.';

  @override
  String get g67TapCorner => '칸의 모서리를 눌러 삼각형을 놓으세요.';

  @override
  String g67TrianglesPlaced(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '삼각형 $count개를 놓았어요.',
    );
    return '$_temp0';
  }

  @override
  String get g67ClearTriangles => '내 삼각형 지우기';

  @override
  String get g67Triangles => '삼각형';

  @override
  String g67WallNumbered(Object number) {
    return '숫자 $number 벽';
  }

  @override
  String get g67CannotMeet => '맞출 수 없음';

  @override
  String get commonSatisfied => '충족';

  @override
  String get g67TriNE => '북동쪽 모서리의 삼각형';

  @override
  String get g67TriSE => '남동쪽 모서리의 삼각형';

  @override
  String get g67TriSW => '남서쪽 모서리의 삼각형';

  @override
  String get g67TriNW => '북서쪽 모서리의 삼각형';

  @override
  String get g67Dotted => '점 표시';

  @override
  String get g67BreaksRectangle => '직사각형이 깨짐';

  @override
  String get g68Objective => '판에 조각을 맞춰 넣고 최대한 오래 줄을 없애세요.';

  @override
  String get g68Rule1 => '보관함의 조각을 판으로 끌어오세요. 또는 조각을 누른 뒤 가운데가 놓일 곳을 누르세요.';

  @override
  String get g68Rule2 => '모든 칸이 채워진 행이나 열은 한 번에 사라져요.';

  @override
  String get g68Rule3 => '조각은 돌릴 수 없어요. 세 개를 모두 놓으면 새 세 개가 나와요.';

  @override
  String get g68Rule4 => '남은 조각이 하나도 들어가지 않으면 게임이 끝나요.';

  @override
  String get g68Rule5 =>
      '놓은 칸마다 1점이에요. 줄은 10점이고, 여러 줄을 한 번에 없애면 더 많아져요. 두 줄은 30점, 세 줄은 60점이에요.';

  @override
  String get g68Tip1 => '큰 3×3 조각과 일자 5칸 조각이 들어갈 자리를 남겨 두세요. 가장 넓은 공간이 필요해요.';

  @override
  String get g68Tip2 => '행과 열을 동시에 없애면 두 줄로 쳐요.';

  @override
  String get g68NoRoom => '조각을 놓을 자리가 없어요.';

  @override
  String get g68TapMiddle => '조각의 가운데가 갈 곳을 누르세요.';

  @override
  String get g68DragHint => '조각을 판으로 끌거나, 조각을 누른 뒤 칸을 누르세요.';

  @override
  String get g68Lines => '줄';

  @override
  String get g68NoRoomBanner => '놓을 자리 없음';

  @override
  String g68FinalScore(num count, Object score) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '최종 점수: $score · $count줄',
    );
    return '$_temp0';
  }

  @override
  String get g68Filled => '채워짐';

  @override
  String g68PieceOf(Object number) {
    return '3개 중 $number번 조각';
  }

  @override
  String get g68Placed => '놓음';

  @override
  String g68Squares(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count칸',
    );
    return '$_temp0';
  }

  @override
  String g68Size(Object width, Object height) {
    return '가로 $width, 세로 $height';
  }

  @override
  String get g68FitsNowhere => '놓을 곳이 없음';

  @override
  String get g69Objective =>
      '일곱 조각으로 어두운 그림자를 꼭 맞게 채우세요. 큰 삼각형 둘, 중간 삼각형 하나, 작은 삼각형 둘, 정사각형 하나, 평행사변형 하나예요.';

  @override
  String get g69Rule1 => '보관함의 조각을 판으로 끌어오거나, 조각을 누른 뒤 판을 누르세요.';

  @override
  String get g69Rule2 => '판 위의 조각을 끌어 옮기고, 눌러서 선택해요.';

  @override
  String get g69Rule3 => '선택한 조각은 판 아래 버튼으로 90도 돌리거나, 뒤집거나, 보관함으로 돌려보내요.';

  @override
  String get g69Rule4 => '조각은 겹치거나 밖으로 튀어나오면 안 돼요. 모양을 채우는 배치는 모두 인정돼요.';

  @override
  String get g69Tip1 => '큰 삼각형 두 개를 먼저 놓으세요. 모양의 대부분이 정해져요.';

  @override
  String get g69Tip2 => '뒤집었을 때 달라지는 것은 평행사변형뿐이에요.';

  @override
  String get g69Tip3 => '그림은 보통 그림에서 45° 돌려 그려져서, 익숙한 정사각형이 꼭짓점으로 서 있어요.';

  @override
  String get g69Filled => '그림자를 모두 채웠어요.';

  @override
  String get g69Overlap => '조각 두 개가 겹쳐요.';

  @override
  String get g69Spill => '모양 밖으로 나온 조각이 있어요.';

  @override
  String get g69DragHint => '조각을 그림자 위로 끌어오세요.';

  @override
  String get g69BackToTray => '보관함으로';

  @override
  String g69Board(Object name, Object covered) {
    return '판, $name 그림자, 32칸 중 $covered칸 덮음';
  }

  @override
  String get g69PieceLarge => '큰 삼각형';

  @override
  String get g69PieceMedium => '중간 삼각형';

  @override
  String get g69PieceSmall => '작은 삼각형';

  @override
  String get g69PieceSquare => '정사각형';

  @override
  String get g69PieceParallelogram => '평행사변형';

  @override
  String get g69Square => '정사각형';

  @override
  String get g69Rectangle => '직사각형';

  @override
  String get g69Triangle => '삼각형';

  @override
  String get g69Parallelogram => '평행사변형';

  @override
  String get g69Trapezoid => '사다리꼴';

  @override
  String get g69House => '집';

  @override
  String get g69Arrow => '화살표';

  @override
  String get g69Hexagon => '육각형';

  @override
  String get g69Sailboat => '돛단배';

  @override
  String get g69Tent => '텐트';

  @override
  String get g69Steps => '계단';

  @override
  String get g69Bridge => '다리';

  @override
  String get g69LetterT => '글자 T';

  @override
  String get g69Boot => '장화';

  @override
  String get g69Rocket => '로켓';

  @override
  String get g69Hourglass => '모래시계';

  @override
  String get g69Lamp => '램프';

  @override
  String get g69Chevron => '갈매기표';

  @override
  String get g69Signpost => '이정표';

  @override
  String get g69Turtle => '거북';

  @override
  String get g70Objective => '펜토미노 열두 개를 빈틈과 겹침 없이 직사각형에 맞춰 넣으세요.';

  @override
  String get g70Rule1 =>
      '보관함에서 조각을 고르세요. 버튼으로 돌리거나 뒤집은 뒤 판으로 끌어오거나, 가운데가 놓일 곳을 누르세요.';

  @override
  String get g70Rule2 => '판 위의 조각을 누르면 다시 가져와요.';

  @override
  String get g70Rule3 => '모든 판은 정확히 60칸이에요. 5칸 조각 열두 개예요.';

  @override
  String get g70Rule4 => '첫 조각을 놓으면 시계가 시작돼요. 판마다 최고 기록이 저장돼요.';

  @override
  String get g70Tip1 => '모서리와 가장자리부터 채우세요. X와 U는 거기에 놓기 까다로워요.';

  @override
  String get g70Tip2 =>
      '5의 배수가 아닌 칸수로 갇힌 빈틈은 채울 수 없어요. 조각을 완성할 수 없으면 힌트가 알려 줘요.';

  @override
  String get g70Tip3 => '3×20은 답이 두 개뿐이에요. 6×10은 2,339개예요.';

  @override
  String get g70NoAnswer => '지금 놓인 조각으로는 답이 없어요.';

  @override
  String get commonHintTimeout => '시간 안에 힌트를 찾지 못했어요. 다시 시도해 주세요.';

  @override
  String get g70AllFit => '열두 조각이 모두 맞았어요.';

  @override
  String get g70TurnHint => '돌리거나 뒤집은 뒤 끌어다 놓거나 놓을 곳을 누르세요.';

  @override
  String commonLevelNumber(Object number) {
    return '레벨 $number';
  }

  @override
  String get commonLevelPrevious => '이전 레벨';

  @override
  String get commonLevelNext => '다음 레벨';

  @override
  String get commonRestartDeal => '이 패 다시 시작';

  @override
  String get commonPar => '기준';

  @override
  String commonParIs(Object par) {
    return '기준 횟수는 $par회예요.';
  }

  @override
  String commonPerfectPar(Object par) {
    return '완벽한 풀이 — 기준 횟수는 $par회예요.';
  }

  @override
  String get commonColorTeal => '청록';

  @override
  String get commonColorIndigo => '남색';

  @override
  String get commonColorBrown => '갈색';

  @override
  String get commonColorSilver => '은색';

  @override
  String get g71Objective => '모든 시험관이 한 가지 색이 되도록 부으세요.';

  @override
  String get g71Rule1 => '시험관을 누르고 부을 곳을 누르세요. 맨 위 색이 들어가는 만큼 부어져요.';

  @override
  String get g71Rule2 => '같은 색 위나 빈 시험관에 부을 수 있어요.';

  @override
  String get g71Rule3 => '되돌리기로 수를 물릴 수 있어요. 모든 판은 풀 수 있어요.';

  @override
  String get g71Tip1 => '빈 시험관 하나를 최대한 오래 남겨 두세요.';

  @override
  String get g71Tip2 => '막혔다면 힌트가 지금 상태에서 풀 수 있는지 알려 줘요.';

  @override
  String get g71BallNoFit => '그 공은 거기에 놓을 수 없어요.';

  @override
  String get g71PourNoFit => '거기에는 부을 수 없어요.';

  @override
  String get g71DeadEnd => '지금 상태로는 풀 수 없어요 — 몇 수 되돌리세요.';

  @override
  String get g71AllSorted => '모든 시험관이 정렬됐어요.';

  @override
  String get g71NoMoves => '둘 곳이 없어요 — 되돌리거나 다시 시작하세요.';

  @override
  String get g71TapBallTarget => '이제 맨 위 공을 옮길 곳을 누르세요.';

  @override
  String get g71TapPourTarget => '이제 부을 곳을 누르세요.';

  @override
  String get g71TapTube => '시험관을 누른 뒤 맨 위 색을 옮길 시험관을 누르세요.';

  @override
  String g71SortedIn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count번 이동으로 정렬',
    );
    return '$_temp0';
  }

  @override
  String g71Tube(Object number, Object count) {
    return '시험관 $number/$count';
  }

  @override
  String g71BottomToTop(Object colours) {
    return '아래에서 위로: $colours';
  }

  @override
  String get g71Complete => '완성';

  @override
  String get g72Objective => '레벨마다 모든 시험관이 한 가지 색이 되도록 부으세요.';

  @override
  String get g72Rule3 =>
      '레벨마다 정해진 퍼즐이에요. 처음에는 6가지 색, 마지막에는 12가지예요. 모두 풀 수 있어요.';

  @override
  String get g72Tip1 => '시험관 하나를 일찍 한 색으로 채우세요. 나머지에 공간이 생겨요.';

  @override
  String get g72Tip2 => '힌트로 지금 상태에서 풀 수 있는지 확인하세요.';

  @override
  String get g73Objective => '모든 시험관이 한 가지 색이 되도록 공을 옮기세요.';

  @override
  String get g73Rule1 => '시험관을 누르고 맨 위 공을 옮길 곳을 누르세요. 한 번에 공 하나만 움직여요.';

  @override
  String get g73Rule2 => '공은 같은 색 공 위나 빈 시험관에 놓을 수 있어요.';

  @override
  String get g73Tip1 => '공을 하나씩 옮기면 붓는 것보다 수가 많이 들어요. 빈 시험관을 채우기 전에 순서를 계획하세요.';

  @override
  String get g74Objective => '말뚝이 하나 남을 때까지 뛰어넘어 가운데 구멍에 남기세요.';

  @override
  String get g74Rule1 => '말뚝을 누른 뒤 상하좌우로 두 칸 떨어진 빈 구멍을 누르세요. 뛰어넘은 말뚝은 없어져요.';

  @override
  String get g74Rule2 =>
      '뛰어넘을 수 없으면 게임이 끝나요. 가운데에 하나 남으면 완벽하고, 남은 말뚝이 적을수록 좋아요.';

  @override
  String get g74Rule3 => '되돌리기로 뛰어넘기를 물러요.';

  @override
  String get g74Tip1 => '가운데보다 십자 모양의 팔을 먼저 비우세요.';

  @override
  String get g74Tip2 => '팔의 구석에 홀로 남은 말뚝은 다시 닿을 수 없어요.';

  @override
  String get g74NoJump => '그 말뚝은 뛰어넘을 곳이 없어요.';

  @override
  String get g74BadJump => '말뚝은 이웃 하나를 뛰어넘어 빈 구멍으로 가요.';

  @override
  String get g74DeadEnd => '지금 상태로는 끝낼 수 없어요 — 몇 번 되돌리세요.';

  @override
  String get g74HintTimeout => '시간 안에 힌트를 찾지 못했어요. 되돌리고 다시 해 보세요.';

  @override
  String get g74Solved => '목표 구멍에 말뚝 하나만 남았어요.';

  @override
  String get g74NotOnFinish => '하나 남았지만 목표 구멍이 아니에요.';

  @override
  String g74Stuck(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '뛰어넘을 곳이 없어요. 말뚝이 $count개 남았어요.',
    );
    return '$_temp0';
  }

  @override
  String get g74TapHole => '강조된 구멍을 눌러 뛰어넘으세요.';

  @override
  String get g74TapPeg => '말뚝을 누른 뒤 뛰어들 구멍을 누르세요.';

  @override
  String get g74Pegs => '말뚝';

  @override
  String get g74Jumps => '점프';

  @override
  String g74LeftCount(Object count) {
    return '$count개 남음';
  }

  @override
  String get g74SolvedBang => '해결!';

  @override
  String g74PegsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '말뚝 $count개 남음',
    );
    return '$_temp0';
  }

  @override
  String get g74LastPegFinish => '마지막 말뚝이 목표 구멍에 있어요.';

  @override
  String get g74UndoTryAnother => '되돌리고 다른 방법을 써 보세요.';

  @override
  String get g74NextPattern => '다음 모양';

  @override
  String get g74PatternPrevious => '이전 모양';

  @override
  String get g74PatternNext => '다음 모양';

  @override
  String get g74Peg => '말뚝';

  @override
  String get g74FinishHole => '목표 구멍';

  @override
  String get g74CanLand => '여기에 착지 가능';

  @override
  String get g75Objective => '모양마다 말뚝을 하나만 남기되 다이아몬드 가운데에 두세요.';

  @override
  String get g75Rule2 => '레벨마다 다른 모양에서 시작해요. 가운데 고리 표시 구멍에 마지막 말뚝이 있어야 해요.';

  @override
  String get g75Rule3 => '되돌리기로 뛰어넘기를 물러요. 모든 모양은 풀 수 있어요.';

  @override
  String get g75Tip1 => '바깥에서 안쪽으로 풀어 가세요. 가운데에서 먼 말뚝이 돌아오기 가장 어려워요.';

  @override
  String get g75Tip2 => '더는 끝낼 수 없는 상태도 힌트가 알려 줘요.';

  @override
  String get g75Cross => '십자';

  @override
  String get g75LowCross => '낮은 십자';

  @override
  String get g75LongCross => '긴 십자';

  @override
  String get g75Plus => '플러스';

  @override
  String get g75Tee => 'T자';

  @override
  String get g75Arrow => '화살표';

  @override
  String get g75Fountain => '분수';

  @override
  String get g75Ring => '고리';

  @override
  String get g75Pyramid => '피라미드';

  @override
  String get g75Hourglass => '모래시계';

  @override
  String get g75Window => '창문';

  @override
  String get g75Diamond => '다이아몬드';

  @override
  String get g75Square => '정사각형';

  @override
  String get g76Objective => '다른 차를 비켜 빨간 차가 오른쪽 출구로 나가게 하세요.';

  @override
  String get g76Rule1 => '차는 자기 차선을 따라 앞뒤로만 움직여요.';

  @override
  String get g76Rule2 => '차를 끌어 밀거나, 차를 누른 뒤 차선의 칸을 누르세요.';

  @override
  String get g76Rule3 => '거리와 상관없이 한 번 미는 것이 이동 한 번이에요. 기준은 레벨에 필요한 최소 횟수예요.';

  @override
  String get g76Tip1 => '거꾸로 생각하세요. 빨간 차를 막는 차가 움직이려면 먼저 무엇이 움직여야 할까요?';

  @override
  String get g76Tip2 => '힌트는 항상 가장 짧은 풀이의 첫 수를 알려 줘요.';

  @override
  String get g76CarBlocked => '그 차는 앞이 막혔어요. 뒤로 빼거나 길을 비우세요.';

  @override
  String get g76BlockNoSlide => '그 블록은 거기로 밀 수 없어요.';

  @override
  String get g76WayOut => '나가는 길이 뚫렸어요!';

  @override
  String get g76LotEmpty => '주차장이 비었어요!';

  @override
  String get g76DragCar => '차를 차선 따라 끌거나, 누른 뒤 칸을 누르세요.';

  @override
  String get g76DragBlock => '블록을 길 따라 끌거나, 누른 뒤 칸을 누르세요.';

  @override
  String get g76TapLane => '차선의 칸을 눌러 그곳으로 미세요.';

  @override
  String g76TapCar(Object count) {
    return '차를 눌러 앞으로 몰거나 끌어 주세요. $count대 남음.';
  }

  @override
  String get g76FacingRight => '오른쪽을 향함';

  @override
  String get g76FacingLeft => '왼쪽을 향함';

  @override
  String get g76FacingDown => '아래를 향함';

  @override
  String get g76FacingUp => '위를 향함';

  @override
  String get g76LyingAcross => '가로 방향';

  @override
  String get g76StandingUp => '세로 방향';

  @override
  String g76Target(Object letter) {
    return '목표 $letter';
  }

  @override
  String g76Vehicle(Object letter) {
    return '차량 $letter';
  }

  @override
  String g76FromTo(Object row1, Object col1, Object row2, Object col2) {
    return '$row1행 $col1열부터 $row2행 $col2열까지';
  }

  @override
  String get g77Objective => '나무 블록을 밀어 빨간 블록이 오른쪽 틈으로 나가게 하세요.';

  @override
  String get g77Rule1 => '긴 가로 블록은 좌우로, 세로 블록은 위아래로 움직여요.';

  @override
  String get g77Rule2 => '블록을 끌어 밀거나, 누른 뒤 같은 줄의 칸을 누르세요.';

  @override
  String get g77Rule3 => '거리와 상관없이 한 번 미는 것이 이동 한 번이에요. 기준은 레벨에 필요한 최소 횟수예요.';

  @override
  String get g77Tip1 => '빨간 블록을 막는 블록을 찾고, 그것을 막는 것이 무엇인지 살피세요.';

  @override
  String get g77Tip2 => '레벨은 서른 개이며 2수부터 25수까지 있어요.';

  @override
  String get g78Objective => '주차장의 모든 차를 내보내세요.';

  @override
  String get g78Rule1 => '차는 가장자리까지 막힘이 없으면 전조등이 향한 앞쪽으로 나가요.';

  @override
  String get g78Rule2 =>
      '차를 누르면 갈 수 있는 만큼 앞으로 가고, 길이 뚫려 있으면 나가요. 끌면 후진하거나 차선 안에서 옮겨요.';

  @override
  String get g78Rule3 => '한 번 주행하거나 미는 것이 이동 한 번이에요. 기준은 레벨에 필요한 최소 횟수예요.';

  @override
  String get g78Tip1 => '앞이 막힌 차는 교차하는 차가 지나가도록 후진해야 할 수 있어요.';

  @override
  String get g78Tip2 => '빈 차선을 향한 차는 언제든 먼저 내보낼 수 있어요.';

  @override
  String get g79Objective => '맞닿은 변이 모두 일치하고 평평한 변이 바깥을 두르도록 조각을 놓고 돌리세요.';

  @override
  String get g79Rule1 => '조각을 누르면 시계 방향으로 90도 돌아가요.';

  @override
  String get g79Rule2 => '조각을 다른 조각 위로 끌면 자리가 바뀌어요. 또는 길게 누른 뒤 놓을 곳을 누르세요.';

  @override
  String get g79Rule3 => '색과 기호가 같아야 변이 맞아요.';

  @override
  String get g79Tip1 => '평평한 변이 둘인 조각은 모서리, 하나인 조각은 가장자리예요.';

  @override
  String get g79Tip2 => '테두리를 먼저 만들고 안쪽으로 진행하세요.';

  @override
  String get g79RedCircle => '빨간 원';

  @override
  String get g79BlueTriangle => '파란 삼각형';

  @override
  String get g79YellowSquare => '노란 정사각형';

  @override
  String get g79GreenDiamond => '초록 마름모';

  @override
  String get g79Flat => '평평';

  @override
  String get g79AllMatch => '모든 변이 맞아요.';

  @override
  String get g79TapWhere => '이 조각을 놓을 곳을 누르세요.';

  @override
  String g79EdgesWrong(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '맞지 않는 변이 $count개 있어요.',
    );
    return '$_temp0';
  }

  @override
  String g79RoughBorder(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '테두리에 모양 있는 변이 $count개 있어요.',
    );
    return '$_temp0';
  }

  @override
  String get g79TapTurn => '눌러서 회전, 끌어서 교환.';

  @override
  String get g79HideMismatches => '불일치 숨기기';

  @override
  String get g79ShowMismatches => '불일치 표시';

  @override
  String get g79PlacePiece => '조각 하나 놓기';

  @override
  String g79PieceEdges(Object north, Object east, Object south, Object west) {
    return '조각: 북 $north, 동 $east, 남 $south, 서 $west';
  }

  @override
  String get g79PickedUp => '들고 있음';

  @override
  String get g80Objective => '레이저가 모든 목표를 지나도록 거울을 놓으세요.';

  @override
  String get g80Rule1 => '빈칸을 누르면 거울이 놓이고, 다시 누르면 돌아가며, 세 번째에는 치워져요.';

  @override
  String get g80Rule2 => '레벨마다 필요한 만큼의 거울만 주어져요.';

  @override
  String get g80Rule3 => '벽은 빛을 막아요. 회색 거울은 고정되어 있어요. 목표는 빛이 통과해요.';

  @override
  String get g80Tip1 => '마지막 목표에서 거꾸로 빛을 따라가 보세요.';

  @override
  String get g80Tip2 => '고정 거울이 내 거울 하나를 아껴 줄 수 있어요.';

  @override
  String get g80NoMirrors => '거울이 없어요 — 놓은 거울을 옮기세요.';

  @override
  String get g80AllLit => '모든 목표에 불이 켜졌어요.';

  @override
  String g80TargetsLit(num all, Object lit) {
    String _temp0 = intl.Intl.pluralLogic(
      all,
      locale: localeName,
      other: '목표 $all개 중 $lit개에 불이 켜졌어요.',
    );
    return '$_temp0';
  }

  @override
  String get g80Mirrors => '거울';

  @override
  String get g80Lit => '점등';

  @override
  String get g80Target => '목표';

  @override
  String get g80TargetLit => '점등';

  @override
  String get g80YourMirror => '내 거울';

  @override
  String get g80FixedMirror => '고정 거울';

  @override
  String get commonRestartPuzzle => '이 퍼즐 처음부터';

  @override
  String commonRowNumber(Object number) {
    return '$number행';
  }

  @override
  String get commonColorAmber => '호박색';

  @override
  String get g81Objective => '최대한 적은 레이저로 상자에 숨은 거울을 찾으세요.';

  @override
  String get g81Rule1 => '가장자리 포트를 눌러 레이저를 쏘세요. 들어간 곳과 나온 곳에 같은 번호가 표시돼요.';

  @override
  String get g81Rule2 => '칸을 눌러 거울을 표시하세요. / 다음 \\ 다음 없음 순서예요.';

  @override
  String get g81Rule3 =>
      '다 찾았다고 생각하면 확인을 누르세요. 모든 레이저가 실제 상자와 똑같이 나오면 정답이에요. 틀린 확인은 5점이 더해져요.';

  @override
  String get g81Tip1 => '들어간 곳의 반대편으로 나온 레이저는 거울을 지나지 않았어요.';

  @override
  String get g81Tip2 => '점수는 쏜 레이저 수에 틀린 확인을 더한 값이며, 낮을수록 좋아요.';

  @override
  String get g81Top => '위';

  @override
  String get g81Right => '오른쪽';

  @override
  String get g81Bottom => '아래';

  @override
  String get g81Left => '왼쪽';

  @override
  String get g81AlreadyFired => '이미 쐈어요 — 그 레이저는 알려 줄 것을 다 알려 줬어요.';

  @override
  String g81NotYet(num count, Object cost) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '아직 아니에요: 레이저 $count개가 다르게 나와요. 비용 $cost.',
    );
    return '$_temp0';
  }

  @override
  String get g81FoundThem => '모두 찾았어요.';

  @override
  String get g81TapPort => '가장자리 포트를 눌러 레이저를 쏘세요.';

  @override
  String g81MirrorsMarked(Object marked, Object total) {
    return '거울 $total개 중 $marked개 표시.';
  }

  @override
  String get g81RestartBox => '이 상자 다시 시작';

  @override
  String get g81Lasers => '레이저';

  @override
  String g81FoundScore(Object score) {
    return '$score점으로 찾았어요';
  }

  @override
  String g81LasersCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '레이저 $count개',
    );
    return '$_temp0';
  }

  @override
  String g81WrongChecks(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '틀린 확인 $count번',
    );
    return '$_temp0';
  }

  @override
  String get g81NewBox => '새 상자';

  @override
  String get commonCheck => '확인';

  @override
  String get g81ShowMirror => '거울 하나 보기';

  @override
  String g81Port(Object side, Object number) {
    return '포트 $side $number';
  }

  @override
  String get g81Fire => '발사';

  @override
  String g81Shot(Object label) {
    return '발사 $label';
  }

  @override
  String get g81Mirror => '거울';

  @override
  String get g81Marked => '표시함';

  @override
  String get g82Objective =>
      '각 행과 열에 남은 숫자의 합이 옆의 단서와 같고, 같은 숫자가 겹치지 않도록 숫자를 지우세요.';

  @override
  String get g82Rule1 => '숫자를 누르면 지워지고, 다시 누르면 돌아와요.';

  @override
  String get g82Rule2 => '숫자를 길게 누르면 반드시 남길 것으로 동그라미를 쳐요.';

  @override
  String get g82Rule3 => '오른쪽 단서는 행의 목표, 아래 단서는 열의 목표예요. 퍼즐마다 답은 정확히 하나예요.';

  @override
  String get g82Tip1 => '한 행에 같은 숫자 두 개가 있으면 적어도 하나는 지워야 해요.';

  @override
  String get g82Tip2 => '숫자의 합이 이미 단서와 같은 행은 모두 남겨요.';

  @override
  String get g82AllMet => '모든 합이 맞고 중복이 없어요.';

  @override
  String g82Repeats(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '완성한 행이나 열에 겹치는 숫자가 $count개 있어요.',
    );
    return '$_temp0';
  }

  @override
  String g82SumsMet(Object met, Object total) {
    return '합 $total개 중 $met개 충족.';
  }

  @override
  String get g82HideRepeats => '중복 숨기기';

  @override
  String get g82ShowRepeats => '중복 표시';

  @override
  String g82Clue(Object what, Object target, Object sum) {
    return '$what, 목표 $target, 현재 $sum';
  }

  @override
  String get g82CrossedOut => '지움';

  @override
  String get g82Circled => '동그라미';

  @override
  String get g82RepeatsLine => '완성한 줄에서 중복';

  @override
  String get g83Objective => '모든 행, 열, 굵은 선 구역에 각 숫자가 한 번씩 들어가도록 채우세요.';

  @override
  String get g83Rule1 => '구역은 불규칙해요. 각 구역은 굵은 선으로 둘러싸이며 판 너비만큼의 칸이 있어요.';

  @override
  String get g83Rule2 => '칸을 누른 뒤 숫자를 누르세요. 규칙을 어기는 숫자는 빨갛게 변해요.';

  @override
  String get g83Rule3 => '모든 퍼즐의 답은 정확히 하나예요.';

  @override
  String get g83Tip1 => '행이나 열로 삐져나온 구역은 그 밖의 칸에 숫자를 고정해 줄 수 있어요.';

  @override
  String get g83ClearDigits => '내 숫자 지우기';

  @override
  String get g83Empty => '빈칸';

  @override
  String get g83Dealing => '퍼즐 만드는 중…';

  @override
  String g83InCage(Object count, Object sum) {
    return '$count칸 케이지, 합 $sum';
  }

  @override
  String g83ArrowCircle(Object count) {
    return '$count칸 화살표의 원';
  }

  @override
  String get g83OnArrow => '화살표 위';

  @override
  String get g84Objective =>
      '모든 행, 열, 상자에 각 숫자가 한 번씩 들어가고, 화살표를 따라 놓인 숫자의 합이 원 안의 숫자와 같도록 채우세요.';

  @override
  String get g84Rule1 =>
      '화살표는 원에서 시작해요. 몸통의 칸 합이 원 숫자와 같고, 같은 행, 열, 상자가 아니면 숫자가 겹쳐도 돼요.';

  @override
  String get g84Tip1 => '원의 숫자는 화살표의 어떤 한 숫자보다 항상 커요.';

  @override
  String get g84Tip2 => '1–9 판에서 두 칸 화살표의 원은 1이나 2가 될 수 없어요.';

  @override
  String get g85Objective =>
      '모든 행, 열, 상자에 각 숫자가 한 번씩 들어가고, 점선 케이지의 합이 모서리의 작은 숫자와 같도록 채우세요.';

  @override
  String get g85Rule1 => '케이지 안에서는 숫자가 겹치지 않아요.';

  @override
  String get g85Rule3 => '모든 퍼즐의 답은 정확히 하나이며, 주어진 숫자가 없는 경우도 많아요.';

  @override
  String get g85Tip1 => '모든 행, 열, 상자의 합은 같아요. 6×6은 21, 9×9는 45예요.';

  @override
  String get g85Tip2 => '합이 3인 두 칸 케이지에는 1과 2만 들어가요.';

  @override
  String get g86Objective =>
      'N×N 판에 퀸 N개를 행, 열, 대각선이 겹치지 않게 놓고, 다른 모든 방법도 찾아보세요.';

  @override
  String get g86Rule1 => '칸을 누르면 퀸이 놓이고, 다시 누르면 치워져요.';

  @override
  String get g86Rule2 => '서로 공격하는 퀸은 빨갛게 변해요. 음영 칸은 공격받는 칸이에요.';

  @override
  String get g86Rule3 =>
      '크기마다 답의 수가 정해져 있어요. 4×4는 2개, 8×8은 92개예요. 찾은 답은 모두 저장돼요.';

  @override
  String get g86Tip1 => '행과 열마다 퀸 하나예요. 맨 윗줄부터 내려오세요.';

  @override
  String get g86Tip2 => '구석의 퀸은 대각선 전체를 막아요.';

  @override
  String get g86HintSolved => '힌트를 써서 풀었어요 — 모음에는 추가되지 않아요.';

  @override
  String get g86FoundBefore => '이미 찾은 답이에요. 판을 비우고 다른 답을 찾아보세요.';

  @override
  String get g86NoAnswer => '이 퀸들을 두고는 답이 없어요 — 하나를 치우세요.';

  @override
  String get g86NoAttack => '공격하는 퀸이 없어요.';

  @override
  String g86UnderAttack(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '공격받는 퀸이 $count개예요.',
    );
    return '$_temp0';
  }

  @override
  String g86LeftToPlace(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '놓을 퀸이 $count개 남았어요.',
    );
    return '$_temp0';
  }

  @override
  String get g86HideAttacked => '공격받는 칸 숨기기';

  @override
  String get g86ShowAttacked => '공격받는 칸 표시';

  @override
  String get g86Queens => '퀸';

  @override
  String get g86NewAnswer => '새로운 답!';

  @override
  String g86AllFound(Object total, Object size) {
    return '$size×$size의 답 $total개를 모두 찾았어요.';
  }

  @override
  String g86FoundOf(Object found, Object total, Object size) {
    return '$size×$size의 답 $total개 중 $found개 발견.';
  }

  @override
  String get g86FindAnother => '다른 답 찾기';

  @override
  String get g86Clear => '비우기';

  @override
  String get g86Queen => '퀸';

  @override
  String get g86UnderAttackState => '공격받음';

  @override
  String get g86Attacked => '위협';

  @override
  String get g87Objective => '나이트가 판의 모든 칸에 정확히 한 번씩 도착하게 움직이세요.';

  @override
  String get g87Rule1 => '칸을 눌러 나이트를 놓고 시작하세요. 5×5에서는 표시된 칸에서만 여행을 시작할 수 있어요.';

  @override
  String get g87Rule2 => '그다음 강조된 칸을 누르세요. 나이트는 한 방향으로 두 칸, 옆으로 한 칸 움직여요.';

  @override
  String get g87Rule3 => '되돌리기로 수를 물러요. 숫자는 각 칸을 방문한 순서예요.';

  @override
  String get g87Tip1 => '나갈 길이 적은 칸, 즉 모서리와 가장자리부터 방문하세요.';

  @override
  String get g87Tip2 => '다음 갈 곳이 가장 적은 칸으로 항상 가면 거의 언제나 여행이 완성돼요.';

  @override
  String get g87NoStart => '거기서는 여행을 시작할 수 없어요 — 표시된 칸을 고르세요.';

  @override
  String get g87BadMove => '나이트는 한 방향으로 두 칸, 옆으로 한 칸, 아직 방문하지 않은 칸으로 가요.';

  @override
  String get g87TapMarked => '표시된 칸을 눌러 시작하세요.';

  @override
  String get g87NoTourQuick => '여기서는 빠르게 여행을 찾지 못했어요 — 되돌려 보세요.';

  @override
  String get g87NoTourFinish => '여기서는 여행을 끝낼 수 없어요 — 몇 수 되돌리세요.';

  @override
  String get g87AllVisited => '모든 칸을 방문했어요!';

  @override
  String get g87TapPlace => '칸을 눌러 나이트를 놓으세요.';

  @override
  String g87StuckAfter(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count칸을 방문한 뒤 갈 곳이 없어요 — 되돌려 다른 길을 시도하세요.',
    );
    return '$_temp0';
  }

  @override
  String g87SquaresLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count칸 남았어요.',
    );
    return '$_temp0';
  }

  @override
  String get g87Visited => '방문';

  @override
  String get g87FullTour => '완전한 여행!';

  @override
  String g87StuckBanner(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count칸에서 막혔어요',
    );
    return '$_temp0';
  }

  @override
  String g87AllSquares(Object count) {
    return '모두 $count칸을 한 번씩 방문했어요.';
  }

  @override
  String get g87UndoAnother => '되돌려 다른 길을 찾아보세요.';

  @override
  String g87Knight(Object move) {
    return '나이트, $move번째 수';
  }

  @override
  String g87VisitedOn(Object move) {
    return '$move번째 수에 방문';
  }

  @override
  String get g87NotVisited => '미방문';

  @override
  String get g87CanJump => '나이트가 갈 수 있음';

  @override
  String get g87CanStart => '여기서 여행 시작 가능';

  @override
  String get g88Objective => '국경을 맞댄 두 나라가 같은 색이 되지 않도록 모든 나라를 칠하세요.';

  @override
  String get g88Rule1 =>
      '아래에서 색을 고른 뒤 나라를 눌러 칠하세요. 같은 색으로 다시 누르거나 지우개를 쓰면 지워져요.';

  @override
  String get g88Rule2 => '모서리에서만 만나는 나라는 국경을 맞댄 것이 아니에요.';

  @override
  String get g88Rule3 => '점이 있는 나라는 미리 칠해져 있어 바꿀 수 없어요. 답은 정확히 하나예요.';

  @override
  String get g88Rule4 => '같은 색 두 나라 사이의 국경은 빨갛게 변해요.';

  @override
  String get g88Tip1 => '이웃이 이미 세 가지 색인 나라를 찾으세요. 네 번째 색이어야 해요.';

  @override
  String get g88Tip2 => '색마다 고유한 표시가 있어서 색을 못 보아도 구분할 수 있어요.';

  @override
  String g88ColouredIn(Object time) {
    return '$time 만에 색칠 완료';
  }

  @override
  String g88Countries(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '나라 $count개',
    );
    return '$_temp0';
  }

  @override
  String get g88NewMap => '새 지도';

  @override
  String get g88AllColoured => '모든 나라를 칠했어요!';

  @override
  String g88Clashes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '이웃과 색이 겹치는 나라가 $count개 있어요.',
    );
    return '$_temp0';
  }

  @override
  String get g88PickColour => '색을 고른 뒤 나라를 누르세요.';

  @override
  String g88Paint(Object colour) {
    return '$colour 칠하기';
  }

  @override
  String get g88Eraser => '지우개';

  @override
  String g88Country(Object number) {
    return '나라 $number';
  }

  @override
  String get g88Uncoloured => '색 없음';

  @override
  String g88Borders(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '국경 나라 $count개',
    );
    return '$_temp0';
  }

  @override
  String get g88Clash => '이웃과 같은 색';

  @override
  String get g89Objective => '펜을 떼지 않고 모든 선을 정확히 한 번씩 덧그리세요.';

  @override
  String get g89Rule1 => '점을 눌러 펜을 대고 선을 따라 끌거나, 고리 표시 점을 차례로 누르세요.';

  @override
  String get g89Rule2 => '선은 한 번만 그릴 수 있어요. 되돌리기는 마지막 선을 지워요.';

  @override
  String get g89Rule3 => '남은 선을 더는 모두 그릴 수 없게 되면 바로 알려 줘요.';

  @override
  String get g89Tip1 => '점마다 선의 수를 세세요. 홀수인 점이 두 개면 그중 하나에서 시작하세요. 끝은 다른 하나예요.';

  @override
  String get g89Tip2 => '아직 그리지 않은 선으로 돌아가는 유일한 길은 되도록 지나지 마세요.';

  @override
  String get g89AllDrawn => '모든 선을 그렸어요!';

  @override
  String get g89TouchDot => '점을 눌러 펜을 대세요.';

  @override
  String get g89Stuck => '이 점에는 남은 선이 없어요 — 되돌리세요.';

  @override
  String get g89CannotFinish => '남은 선을 모두 그릴 수 없어요 — 되돌리세요.';

  @override
  String g89LinesLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '선 $count개 남았어요.',
    );
    return '$_temp0';
  }

  @override
  String get g89RestartDrawing => '이 그림 다시 시작';

  @override
  String get g89Lines => '선';

  @override
  String g89DrawnIn(Object time) {
    return '$time 만에 완성';
  }

  @override
  String get g89NewDrawing => '새 그림';

  @override
  String g89LinesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '선 $count개',
    );
    return '$_temp0';
  }

  @override
  String commonDot(Object number) {
    return '점 $number';
  }

  @override
  String g89LinesLeftOf(num total, Object left) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '선 $total개 중 $left개 남음',
    );
    return '$_temp0';
  }

  @override
  String get g89PenHere => '펜 위치';

  @override
  String get g89CanDraw => '그릴 수 있음';

  @override
  String get g90Objective => '덱이 다 떨어질 때까지 트리플을 최대한 빨리 찾으세요.';

  @override
  String get g90Rule1 => '카드마다 속성이 네 가지예요. 무늬의 개수, 색, 모양, 채움이에요.';

  @override
  String get g90Rule2 => '각 속성이 세 장 모두 같거나 모두 다르면 트리플이에요.';

  @override
  String get g90Rule3 =>
      '카드 세 장을 누르세요. 트리플이면 치우고 새 카드가 놓여요. 아니면 어긋난 속성을 알려 줘요.';

  @override
  String get g90Rule4 => '판에 트리플이 없으면 카드 세 장이 더 놓여요.';

  @override
  String get g90Tip1 =>
      '어떤 카드 두 장이든 완성하는 카드는 정확히 한 장이에요. 두 장을 고르고 세 번째를 생각한 뒤 찾아보세요.';

  @override
  String get g90Tip2 => '힌트는 트리플의 두 장을 골라 주지만, 그러면 시간은 기록되지 않아요.';

  @override
  String g90Circles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '원 $count개',
    );
    return '$_temp0';
  }

  @override
  String g90Triangles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '삼각형 $count개',
    );
    return '$_temp0';
  }

  @override
  String g90Squares(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '정사각형 $count개',
    );
    return '$_temp0';
  }

  @override
  String get g90Blue => '파랑';

  @override
  String get g90Amber => '호박색';

  @override
  String get g90Pink => '분홍';

  @override
  String get g90Solid => '채움';

  @override
  String get g90Striped => '줄무늬';

  @override
  String get g90Outlined => '테두리만';

  @override
  String get g90FeatCount => '개수';

  @override
  String get g90FeatColour => '색';

  @override
  String get g90FeatShape => '모양';

  @override
  String get g90FeatFill => '채움';

  @override
  String g90NotTriple(Object features) {
    return '트리플이 아니에요 — 모두 같지도, 모두 다르지도 않은 속성: $features.';
  }

  @override
  String get g90Triple => '트리플!';

  @override
  String get g90CardsAdded => '판에 트리플이 없어요 — 카드 3장 추가.';

  @override
  String get g90HintPicked => '트리플의 두 장을 골랐어요 — 세 번째를 찾으세요.';

  @override
  String g90DeckCleared(Object time) {
    return '$time 만에 덱 완료';
  }

  @override
  String g90TriplesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '트리플 $count개',
    );
    return '$_temp0';
  }

  @override
  String g90MissesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '실패 $count번',
    );
    return '$_temp0';
  }

  @override
  String g90DeckLine(Object deck, Object misses) {
    return '덱: $deck  ·  실패: $misses';
  }

  @override
  String get g90TapThree => '트리플이 되는 카드 세 장을 누르세요.';

  @override
  String g90Card(Object number) {
    return '카드 $number';
  }

  @override
  String get commonPicked => '고름';

  @override
  String get g93Objective => '다섯 개의 수에 담긴 규칙을 찾아 여섯 번째 수를 맞히세요.';

  @override
  String get g93Rule1 => '키패드로 답을 입력하고 확인을 누르세요. 기회는 두 번이에요.';

  @override
  String get g93Rule2 => '모든 문제의 답은 게임이 아는 50가지 수열 중 정확히 하나예요. 규칙은 나중에 알려 줘요.';

  @override
  String get g93Rule3 =>
      '연속으로 맞히면 연속 기록이 쌓여요. 틀리거나 포기하거나 건너뛰면 끝나요. 힌트를 쓴 정답은 기록을 유지하지만 늘리지는 않아요.';

  @override
  String get g93Tip1 => '수 사이의 차이를 보세요. 차이가 변하면 차이의 차이를 보세요.';

  @override
  String get g93Tip2 => '수가 아주 빨리 커지면 각 수를 앞 수로 나눠 보세요.';

  @override
  String get g93Tip3 => '힌트는 차이를 보여 줘요.';

  @override
  String g93NotValue(Object value) {
    return '$value, 정답이 아니에요 — 한 번 더 해 보세요.';
  }

  @override
  String get g93Tries => '시도';

  @override
  String g93SeqLabel(Object terms) {
    return '수열 $terms, 다음은?';
  }

  @override
  String g93YourAnswer(Object answer) {
    return '내 답 $answer';
  }

  @override
  String g93Gaps(Object gaps) {
    return '차이: $gaps';
  }

  @override
  String get g93NextSequence => '다음 수열';

  @override
  String get g93GiveUp => '포기';

  @override
  String get g93RightHint => '정답 — 힌트 사용.';

  @override
  String g93AnswerIs(Object answer) {
    return '정답: $answer';
  }

  @override
  String g93SeqAdd(Object a) {
    return '매번 $a씩 더해요.';
  }

  @override
  String g93SeqTakeAway(Object a) {
    return '매번 $a씩 빼요.';
  }

  @override
  String get g93SeqDoubleEach => '매번 두 배예요.';

  @override
  String get g93SeqTriple => '매번 3을 곱해요.';

  @override
  String get g93SeqTimesTen => '매번 10을 곱해요.';

  @override
  String get g93SeqHalve => '매번 절반이 돼요.';

  @override
  String get g93SeqSquares => '제곱수: n × n.';

  @override
  String g93SeqTwoSteps(Object a, Object b) {
    return '+$a, +$b를 번갈아 더해요.';
  }

  @override
  String get g93SeqEachTwice => '각 수가 두 번씩 커지며 나와요.';

  @override
  String get g93SeqTriangles => '삼각수: 매번 하나씩 더 더해요.';

  @override
  String get g93SeqCubes => '세제곱수: n × n × n.';

  @override
  String get g93SeqAddTwoBefore => '앞의 두 수를 더해요.';

  @override
  String get g93SeqTimesFour => '매번 4를 곱해요.';

  @override
  String get g93SeqTimesFive => '매번 5를 곱해요.';

  @override
  String g93SeqStepGrowsOne(Object a, Object b, Object c) {
    return '+$a, +$b, +$c: 더하는 값이 1씩 커져요.';
  }

  @override
  String g93SeqStepGrowsMore(Object a, Object b, Object c, Object k) {
    return '+$a, +$b, +$c: 더하는 값이 $k씩 커져요.';
  }

  @override
  String g93SeqSquaresPlus(Object a) {
    return '제곱수 + $a.';
  }

  @override
  String get g93SeqSquaresMinusOne => '제곱수 − 1.';

  @override
  String g93SeqDoubleAdd(Object a) {
    return '두 배 한 뒤 +$a.';
  }

  @override
  String g93SeqDoubleTakeAway(Object a) {
    return '두 배 한 뒤 −$a.';
  }

  @override
  String g93SeqTripleTakeAway(Object a) {
    return '3을 곱한 뒤 −$a.';
  }

  @override
  String get g93SeqPrimes => '소수.';

  @override
  String get g93SeqOblong => 'n × (n + 1): 1 × 2, 2 × 3, 3 × 4 …';

  @override
  String g93SeqStepDoubles(Object a, Object b, Object c) {
    return '+$a, +$b, +$c: 더하는 값이 두 배가 돼요.';
  }

  @override
  String get g93SeqOddSquares => '홀수의 제곱.';

  @override
  String get g93SeqSquaresDown => '거꾸로 세는 제곱수.';

  @override
  String g93SeqUpDown(Object a, Object b) {
    return '+$a, −$b를 번갈아 해요.';
  }

  @override
  String g93SeqTwoSequences(Object a, Object b) {
    return '두 수열이 번갈아 나와요. 하나는 +$a, 다른 하나는 +$b.';
  }

  @override
  String get g93SeqPowersMinusOne => '2, 4, 8, 16 …에서 1을 뺀 수.';

  @override
  String g93SeqDoubleAddTurn(Object a) {
    return '두 배와 +$a를 번갈아 해요.';
  }

  @override
  String get g93SeqTimesOneMore => '2, 3, 4 …를 차례로 곱해요.';

  @override
  String get g93SeqAddThreeBefore => '앞의 세 수를 더해요.';

  @override
  String get g93SeqDoubleAddBefore => '마지막 수의 두 배에 그 앞 수를 더해요.';

  @override
  String get g93SeqStepsSquares => '1, 4, 9, 16을 차례로 더해요. 제곱수예요.';

  @override
  String get g93SeqStepsPrimes => '2, 3, 5, 7을 차례로 더해요. 소수예요.';

  @override
  String get g93SeqTetrahedral => '삼각수 1, 3, 6, 10 …을 차례로 더해요.';

  @override
  String get g93SeqCubesPlusOne => '세제곱수 + 1.';

  @override
  String get g93SeqCentredSquares => '+4, +8, +12: 더하는 값이 4씩 커져요.';

  @override
  String get g93SeqPowersPlusN => '2ⁿ + n: 2의 거듭제곱에 순서를 더해요.';

  @override
  String get g93SeqCollatz => '짝수는 반으로, 홀수는 3을 곱하고 1을 더해요.';

  @override
  String get g93SeqAddDigits => '수에 그 수의 각 자릿수를 더해요.';

  @override
  String g93SeqOneMoreDigit(Object a) {
    return '끝에 $a 하나를 더 써요.';
  }

  @override
  String get g93SeqNextDigit => '끝에 다음 숫자를 붙여 써요.';

  @override
  String get g93SeqTimesMinusTwo => '매번 −2를 곱해요.';

  @override
  String g93SeqTakeAwayMore(Object a, Object b, Object c) {
    return '−$a, −$b, −$c: 매번 하나씩 더 빼요.';
  }

  @override
  String get g93SeqDivideThree => '매번 3으로 나눠요.';

  @override
  String get g93SeqTimesTwoThree => '2와 3을 번갈아 곱해요.';

  @override
  String get g93SeqPrimeSquares => '소수의 제곱.';

  @override
  String get g93SeqSumBefore => '각 수는 앞의 모든 수의 합이에요.';

  @override
  String g93SeqAddDouble(Object a) {
    return '+$a와 두 배를 번갈아 해요.';
  }

  @override
  String get commonOpAdd => '더하기';

  @override
  String get commonOpSubtract => '빼기';

  @override
  String get commonOpMultiply => '곱하기';

  @override
  String get commonOpDivide => '나누기';

  @override
  String commonPlace(Object number) {
    return '$number 놓기';
  }

  @override
  String get commonUsed => '사용함';

  @override
  String commonMadeFrom(Object expression) {
    return '계산식 $expression';
  }

  @override
  String get commonRound => '라운드';

  @override
  String commonPoints(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count점',
    );
    return '$_temp0';
  }

  @override
  String get commonNextRound => '다음 라운드';

  @override
  String get commonRight => '정답!';

  @override
  String get commonMinus => '마이너스';

  @override
  String get commonLives => '목숨';

  @override
  String get commonOutOfLives => '목숨을 모두 잃음';

  @override
  String commonRightCount(Object count) {
    return '$count개 정답';
  }

  @override
  String get commonNewRun => '새 도전';

  @override
  String get commonYourPick => '내 선택';

  @override
  String commonSecondsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count초',
    );
    return '$_temp0';
  }

  @override
  String get g91Objective => '네 숫자를 한 번씩 모두 써서 + − × ÷로 24를 만드세요.';

  @override
  String get g91Rule1 =>
      '숫자, 연산, 다른 숫자 순으로 누르면 두 숫자가 계산 결과가 되어 두 번째 숫자 자리에 놓여요.';

  @override
  String get g91Rule2 => '숫자가 하나 남을 때까지 계속하세요. 24면 승리예요.';

  @override
  String get g91Rule3 => '나눗셈은 정확하게 계산해서 8/3 같은 분수도 유지돼요.';

  @override
  String get g91Rule4 => '되돌리기로 한 단계 물러요. 모든 문제는 만들 수 있어요.';

  @override
  String get g91Rule5 => '연속으로 풀면 연속 기록이 쌓여요. 힌트, 정답 보기, 건너뛰기는 연속 기록을 끊어요.';

  @override
  String get g91Tip1 =>
      '둘이 24가 되는 조합(3과 8, 4와 6, 2와 12)을 찾고 나머지로 그중 하나를 만들어 보세요.';

  @override
  String get g91Tip2 => '어려운 문제는 도중에 분수가 필요하거나 답이 아주 적어요.';

  @override
  String get g91DivZero => '0으로 나눌 수 없어요.';

  @override
  String g91NotTwentyFour(Object value) {
    return '결과: $value. 24가 아니에요 — 되돌리고 다시 해 보세요.';
  }

  @override
  String get g91NoLonger => '이제 이 숫자로는 24를 만들 수 없어요 — 되돌리세요.';

  @override
  String g91NextStep(Object step) {
    return '다음 단계: $step';
  }

  @override
  String g91WithHelp(Object expression) {
    return '$expression — 도움 받음';
  }

  @override
  String get g91NextDeal => '다음 문제';

  @override
  String get g91OneAnswer => '정답 하나';

  @override
  String get g91TapNumber => '숫자를 누르세요.';

  @override
  String get g91NowOperation => '이제 연산 기호를 누르세요. 다른 숫자도 돼요.';

  @override
  String get g91NowSecond => '이제 두 번째 숫자를 누르세요.';

  @override
  String get g91Answer => '정답';

  @override
  String get g92Objective => '숫자 여섯 개를 + − × ÷로 계산해 목표에 최대한 가깝게 만드세요.';

  @override
  String get g92Rule2 => '모든 단계의 결과는 0보다 큰 정수여야 해요. 숫자를 다 쓰지 않아도 돼요.';

  @override
  String get g92Rule3 => '목표를 맞히면 라운드가 끝나요. 아니면 완료를 누르세요. 가장 가까운 값이 인정돼요.';

  @override
  String get g92Rule4 =>
      '정확하면 10점, 차이 5 이내면 7점, 10 이내면 5점이에요. 게임은 5라운드이며 모든 목표는 정확히 만들 수 있어요.';

  @override
  String get g92Tip1 => '먼저 큰 수로 목표 근처에 간 뒤 작은 수로 차이를 맞추세요.';

  @override
  String get g92Tip2 => '작은 수를 곱한 뒤 다른 수를 더하거나 빼는 방법이 흔한 풀이예요.';

  @override
  String get g92SubOrder => '큰 수에서 작은 수를 빼요 — 결과는 0보다 커야 해요.';

  @override
  String get g92NotExact => '나누어떨어지지 않아요.';

  @override
  String g92Exact(Object expression, Object target) {
    return '정확해요! $expression = $target. +10';
  }

  @override
  String g92ClosestPts(Object value, Object off, Object points) {
    return '가장 가까운 값: $value, 차이 $off. +$points';
  }

  @override
  String g92OneWay(Object answer, Object target) {
    return '한 가지 방법: $answer = $target';
  }

  @override
  String g92RoundsDetail(Object scores, Object max) {
    return '라운드: $scores (최대 $max)';
  }

  @override
  String get g92Dealing => '나눠 주는 중…';

  @override
  String g92TargetLabel(Object target) {
    return '목표 $target';
  }

  @override
  String g92ClosestSoFar(Object value, Object off) {
    return '지금까지 가장 가까운 값: $value (차이 $off).';
  }

  @override
  String g92DonePoints(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '완료 — $count점',
    );
    return '$_temp0';
  }

  @override
  String get g94Objective => '다섯 개 중 어울리지 않는 하나를 찾으세요.';

  @override
  String get g94Rule1 => '네 개는 모양, 색, 수의 종류, 단어 묶음 같은 공통점이 있어요. 나머지 하나를 누르세요.';

  @override
  String get g94Rule2 => '라운드마다 답은 정확히 하나이며, 고른 뒤에 이유를 알려 줘요.';

  @override
  String get g94Rule3 => '한 판은 100라운드, 목숨은 3개예요. 틀리면 목숨을 하나 잃어요.';

  @override
  String get g94Rule4 =>
      '갈수록 어려워져요. 모양의 변화가 많아지고, 수의 규칙이 미묘해지고, 단어는 비슷한 묶음에서 나와요.';

  @override
  String get g94Tip1 => '도형은 모양, 색, 채움, 크기를 차례로 확인하세요.';

  @override
  String get g94Tip2 => '수는 짝수와 홀수, 배수, 제곱수, 소수를 살펴보세요.';

  @override
  String g94AllRounds(Object count) {
    return '$count라운드 모두 완료!';
  }

  @override
  String g94OutOfLivesAt(Object round) {
    return '$round라운드에서 목숨 소진';
  }

  @override
  String g94RoundOf(Object round, Object total) {
    return '$total라운드 중 $round라운드: 어울리지 않는 것은?';
  }

  @override
  String get g94TapOdd => '다른 하나를 누르세요.';

  @override
  String g94RightReason(Object reason) {
    return '정답! $reason';
  }

  @override
  String g94WrongReason(Object reason) {
    return '아니에요. $reason';
  }

  @override
  String g94Item(Object number) {
    return '항목 $number';
  }

  @override
  String get g94TheOdd => '다른 하나';

  @override
  String get g95Objective => '점에 그려지는 패턴을 보고 똑같이 다시 그리세요.';

  @override
  String get g95Rule1 => '패턴이 선 하나씩 그려진 뒤 사라져요.';

  @override
  String get g95Rule2 =>
      '한 번에 밀어서 그리거나 점을 순서대로 누르세요. 선이 쓰지 않은 점을 지나면 휴대폰 잠금처럼 함께 연결돼요.';

  @override
  String get g95Rule3 =>
      '손가락을 떼면 확인해요. 패턴은 점 4개에서 시작해 정답 두 번마다 하나씩 늘어 최대 9개까지예요.';

  @override
  String get g95Rule4 => '목숨은 3개예요. 틀리면 하나 잃고 정답 패턴을 보여 줘요.';

  @override
  String get g95Tip1 => '모양을 말로 따라 해 보세요. “아래, 옆, 대각선 위” 이렇게요.';

  @override
  String get g95Tip2 => '시작점을 잘 보세요. 첫 점에는 고리가 있어요.';

  @override
  String get g95Watch => '보세요…';

  @override
  String g95DrawNow(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '이제 그리세요 — 점 $count개.',
    );
    return '$_temp0';
  }

  @override
  String g95DotsOf(Object drawn, Object total) {
    return '점 $total개 중 $drawn개.';
  }

  @override
  String get g95NotQuite => '아쉬워요 — 정답 패턴은 초록색이에요.';

  @override
  String get g95ClearDrawing => '내 그림 지우기';

  @override
  String g95PatternsRight(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '패턴 $count개 정답',
    );
    return '$_temp0';
  }

  @override
  String g95DotPattern(Object count) {
    return '점 $count개 패턴';
  }

  @override
  String get g95NextPattern => '다음 패턴';

  @override
  String g95Drawn(Object order) {
    return '그린 순서 $order';
  }

  @override
  String g95PatternOrder(Object order) {
    return '패턴 순서 $order';
  }

  @override
  String get g96Objective => '뒤집지 않고 돌린 도형을 찾으세요.';

  @override
  String get g96Rule1 =>
      '선택지 하나는 도형을 90°, 180°, 270° 돌린 것이에요. 나머지는 거울상이거나 한 칸이 옮겨진 도형이에요.';

  @override
  String g96Rule2(Object seconds) {
    return '라운드마다 $seconds초예요. 맞히면 10점에 남은 초마다 1점이 더해져요.';
  }

  @override
  String g96Rule3(Object rounds) {
    return '한 판은 $rounds라운드이며 도형이 점점 커져요.';
  }

  @override
  String get g96Tip1 => '도형의 한쪽 끝을 정하고 따라 돌아보세요.';

  @override
  String get g96Tip2 => '거울상은 아무리 돌려도 맞지 않아요. 튀어나온 부분이 어느 쪽인지 보세요.';

  @override
  String get g96QuarterCw => '시계 방향 90° 회전';

  @override
  String get g96HalfTurn => '180° 회전';

  @override
  String get g96QuarterCcw => '시계 반대 방향 90° 회전';

  @override
  String g96TimeUp(Object option, Object turn) {
    return '시간 초과! $option번의 회전: $turn.';
  }

  @override
  String g96RightTurn(Object turn, Object points) {
    return '정답 — $turn. +$points';
  }

  @override
  String g96NotThat(Object option, Object turn) {
    return '아니에요. $option번의 회전: $turn.';
  }

  @override
  String g96RightOf(Object right, Object total) {
    return '$total개 중 $right개 정답';
  }

  @override
  String g96Shape(Object shape) {
    return '도형: $shape';
  }

  @override
  String get g96Which => '뒤집지 않고 돌린 것은?';

  @override
  String g96TimeLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '남은 시간 $count초',
    );
    return '$_temp0';
  }

  @override
  String g96Option(Object number) {
    return '$number번';
  }

  @override
  String get g96TheTurned => '회전한 도형';

  @override
  String get g97Objective => '단어 자체가 아니라 글자가 칠해진 색의 이름을 누르세요.';

  @override
  String get g97Rule1 => '빨간 잉크로 쓴 “파랑”: 빨강을 누르세요.';

  @override
  String get g97Rule2 => '때로는 단어와 잉크 색이 같아서 단어를 무조건 피할 수는 없어요.';

  @override
  String g97Rule3(Object seconds, Object penalty) {
    return '제한 시간은 $seconds초예요. 틀릴 때마다 $penalty초가 줄고 연속 기록이 끊겨요.';
  }

  @override
  String get g97Rule4 => '끝나면 내 스트룹 효과를 보여 줘요. 단어와 잉크가 다를 때 얼마나 더 걸렸는지예요.';

  @override
  String get g97Tip1 => '글자가 아니라 색을 보세요. 눈을 살짝 흐리게 뜨면 좋아요.';

  @override
  String get g97Tip2 => '정확도가 중요해요. 실수는 신중한 답보다 시간이 더 들어요.';

  @override
  String g97Summary(num mistakes, Object streak) {
    String _temp0 = intl.Intl.pluralLogic(
      mistakes,
      locale: localeName,
      other: '실수 $mistakes번, 최고 연속 $streak.',
    );
    return '$_temp0';
  }

  @override
  String g97Slowed(Object ms) {
    return '단어와 색이 다를 때 $ms ms 느려졌어요';
  }

  @override
  String g97Faster(Object ms) {
    return '단어와 색이 다를 때 $ms ms 빨랐어요';
  }

  @override
  String g97Effect(Object effect, Object summary) {
    return '$effect. $summary';
  }

  @override
  String g97SecondsShort(Object count) {
    return '$count초';
  }

  @override
  String get g97NameInk => '단어가 아니라\n잉크 색을 고르세요.';

  @override
  String g97WordInInk(Object word, Object ink) {
    return '단어 $word, 잉크 색: $ink';
  }

  @override
  String g97RightStreak(Object streak) {
    return '정답 — 연속 $streak';
  }

  @override
  String g97WrongPenalty(Object penalty) {
    return '오답 — −$penalty초';
  }

  @override
  String get g98Objective => '판이 초록색이 되면 바로 누르세요.';

  @override
  String get g98Rule1 => '판을 눌러 시작하세요. 어두운 동안 기다리세요. 대기 시간은 무작위예요.';

  @override
  String get g98Rule2 => '초록색이 되면 최대한 빨리 누르세요.';

  @override
  String g98Rule3(Object ms) {
    return '초록색이 되기 전이나 바뀐 뒤 $ms ms 안에 누르면(사람이 반응할 수 없는 속도라 추측이에요) 부정 출발이며 라운드를 다시 해요.';
  }

  @override
  String get g98Rule4 => '10라운드이며 점수는 평균이에요.';

  @override
  String get g98Tip1 => '손가락을 판 바로 위에 두세요.';

  @override
  String get g98Tip2 => '손가락이 아니라 판을 보세요.';

  @override
  String get g98TapToStart => '눌러서 시작';

  @override
  String g98RoundsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count라운드',
    );
    return '$_temp0';
  }

  @override
  String get g98Tap => '눌러!';

  @override
  String get g98WaitGreen => '초록색 기다리기…';

  @override
  String g98RoundOf(Object round, Object total) {
    return '라운드 $round/$total';
  }

  @override
  String get g98TooSoon => '너무 빨라요!';

  @override
  String g98TryAgain(Object round) {
    return '눌러서 $round라운드 다시 하기';
  }

  @override
  String g98Ms(Object ms) {
    return '$ms ms';
  }

  @override
  String g98TapForRound(Object round) {
    return '눌러서 $round라운드 시작';
  }

  @override
  String g98AverageOf(Object count) {
    return '$count회 평균';
  }

  @override
  String get g98AvgMs => '평균 ms';

  @override
  String get g98BestMs => '최고 ms';

  @override
  String g98AverageMs(Object ms) {
    return '평균 $ms ms';
  }

  @override
  String g98FastSlow(Object fastest, Object slowest) {
    return '최고 $fastest ms, 최저 $slowest ms';
  }

  @override
  String g98FalseStarts(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '부정 출발 $count번',
    );
    return '$_temp0';
  }

  @override
  String get g100Objective => '구멍에 빠지지 않고 구슬을 목표까지 굴리세요.';

  @override
  String get g100Rule1 => '밀거나 화살표 버튼, 방향키로 판을 기울여요. 구슬은 벽에 막힐 때까지 굴러가요.';

  @override
  String get g100Rule2 => '구슬이 목표 위를 지나면 쏙 들어가서 레벨을 클리어해요.';

  @override
  String get g100Rule3 => '구멍 위를 지나면 구멍에 빠지고 처음 위치로 돌아가요.';

  @override
  String g100Rule4(Object levels) {
    return '레벨마다 기준 횟수(최소 이동 수)가 표시돼요. 레벨을 깨면 다음이 열리며, 모두 $levels개예요.';
  }

  @override
  String get g100Tip1 => '거꾸로 생각하세요. 목표와 같은 줄에서 구슬을 멈춰 줄 벽은 어디일까요?';

  @override
  String get g100Tip2 => '힌트는 지금 위치에서 가장 짧은 길의 첫 이동을 보여 줘요.';

  @override
  String get g100IntoHole => '구멍에 빠졌어요 — 처음으로.';

  @override
  String g100LevelIn(num moves, Object level) {
    String _temp0 = intl.Intl.pluralLogic(
      moves,
      locale: localeName,
      other: '레벨 $level: $moves번 이동',
    );
    return '$_temp0';
  }

  @override
  String get g100ThatIsPar => '기준 달성!';

  @override
  String g100LevelInfo(Object level, Object total, Object size) {
    return '레벨 $level/$total · $size×$size';
  }

  @override
  String g100Holes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '구멍 $count개',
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
    return '구슬 $ballRow행 $ballCol열, 목표 $goalRow행 $goalCol열';
  }

  @override
  String g100Try(Object direction) {
    return '시도할 방향: $direction';
  }

  @override
  String get g100Swipe => '밀어서 판을 기울이세요.';

  @override
  String g100Tilt(Object direction) {
    return '$direction 기울이기';
  }

  @override
  String get g94OthersCircles => '나머지는 모두 원이에요.';

  @override
  String get g94OthersTriangles => '나머지는 모두 삼각형이에요.';

  @override
  String get g94OthersSquares => '나머지는 모두 정사각형이에요.';

  @override
  String get g94OthersPentagons => '나머지는 모두 오각형이에요.';

  @override
  String get g94OthersStars => '나머지는 모두 별이에요.';

  @override
  String get g94OthersBlue => '나머지는 모두 파란색이에요.';

  @override
  String get g94OthersAmber => '나머지는 모두 호박색이에요.';

  @override
  String get g94OthersGreen => '나머지는 모두 초록색이에요.';

  @override
  String get g94OthersRed => '나머지는 모두 빨간색이에요.';

  @override
  String get g94OthersSolid => '나머지는 모두 채워졌어요.';

  @override
  String get g94OthersOutlined => '나머지는 모두 테두리만 있어요.';

  @override
  String get g94OthersLarge => '나머지는 모두 커요.';

  @override
  String get g94OthersSmall => '나머지는 모두 작아요.';

  @override
  String get g94OthersEven => '나머지는 모두 짝수예요.';

  @override
  String get g94OthersOdd => '나머지는 모두 홀수예요.';

  @override
  String g94OthersMultiple(Object n) {
    return '나머지는 모두 $n의 배수예요.';
  }

  @override
  String get g94OthersTwoDigit => '나머지는 모두 두 자리 수예요.';

  @override
  String get g94OthersSquareNumbers => '나머지는 모두 제곱수예요.';

  @override
  String get g94OthersPrime => '나머지는 모두 소수예요.';

  @override
  String g94OthersDigitSum(Object n) {
    return '나머지는 모두 자릿수의 합이 $n인 수예요.';
  }

  @override
  String g94WordsFruits(Object word) {
    return '나머지는 모두 과일이에요 — $word만 아니에요.';
  }

  @override
  String g94WordsVegetables(Object word) {
    return '나머지는 모두 채소예요 — $word만 아니에요.';
  }

  @override
  String g94WordsColours(Object word) {
    return '나머지는 모두 색이에요 — $word만 아니에요.';
  }

  @override
  String g94WordsMammals(Object word) {
    return '나머지는 모두 포유류예요 — $word만 아니에요.';
  }

  @override
  String g94WordsBirds(Object word) {
    return '나머지는 모두 새예요 — $word만 아니에요.';
  }

  @override
  String g94WordsFish(Object word) {
    return '나머지는 모두 물고기예요 — $word만 아니에요.';
  }

  @override
  String g94WordsPlanets(Object word) {
    return '나머지는 모두 행성이에요 — $word만 아니에요.';
  }

  @override
  String g94WordsMetals(Object word) {
    return '나머지는 모두 금속이에요 — $word만 아니에요.';
  }

  @override
  String g94WordsInstruments(Object word) {
    return '나머지는 모두 악기예요 — $word만 아니에요.';
  }

  @override
  String g94WordsDays(Object word) {
    return '나머지는 모두 요일이에요 — $word만 아니에요.';
  }

  @override
  String g94WordsMonths(Object word) {
    return '나머지는 모두 달 이름이에요 — $word만 아니에요.';
  }

  @override
  String g94WordsBody(Object word) {
    return '나머지는 모두 신체 부위예요 — $word만 아니에요.';
  }

  @override
  String g94WordsFurniture(Object word) {
    return '나머지는 모두 가구예요 — $word만 아니에요.';
  }

  @override
  String g94WordsTools(Object word) {
    return '나머지는 모두 도구예요 — $word만 아니에요.';
  }

  @override
  String g94WordsVehicles(Object word) {
    return '나머지는 모두 탈것이에요 — $word만 아니에요.';
  }

  @override
  String g94WordsTrees(Object word) {
    return '나머지는 모두 나무예요 — $word만 아니에요.';
  }

  @override
  String g94WordsSports(Object word) {
    return '나머지는 모두 스포츠예요 — $word만 아니에요.';
  }

  @override
  String g94WordsWeather(Object word) {
    return '나머지는 모두 날씨예요 — $word만 아니에요.';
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
  String get g94Circle => '원';

  @override
  String get g94Triangle => '삼각형';

  @override
  String get g94Square => '정사각형';

  @override
  String get g94Pentagon => '오각형';

  @override
  String get g94Star => '별';

  @override
  String get g94DescBlue => '파란';

  @override
  String get g94DescAmber => '호박색';

  @override
  String get g94DescGreen => '초록';

  @override
  String get g94DescRed => '빨간';

  @override
  String get g94DescSolid => '채워진';

  @override
  String get g94DescOutlined => '테두리만 있는';

  @override
  String get g94DescLarge => '큰';

  @override
  String get g94DescSmall => '작은';

  @override
  String get g99Objective => '속담의 각 글자가 다른 글자로 바뀌어 있어요. 어느 것이 어느 것인지 알아내세요.';

  @override
  String get g99Rule1 => '각 글자는 끝까지 똑같이 다른 한 글자를 나타내며, 자기 자신은 아니에요.';

  @override
  String get g99Rule2 =>
      '퍼즐의 글자를 누른 뒤 그 글자가 나타낸다고 생각하는 글자를 누르세요. 같은 글자는 모두 함께 바뀌어요.';

  @override
  String get g99Rule3 => '초록 글자는 단서라 바꿀 수 없어요. 두 번 쓴 글자는 빨갛게 변해요.';

  @override
  String get g99Rule4 => '힌트 없이 풀면 최고 기록이 돼요.';

  @override
  String get g99Tip1 => '한 글자 단어는 A나 I예요. 가장 흔한 세 글자 단어는 THE예요.';

  @override
  String get g99Tip2 => '가장 많이 나오는 글자는 흔히 E, T, A예요.';

  @override
  String get g99ClearLetters => '내 글자 지우기';

  @override
  String g99CrackedIn(Object time) {
    return '$time 만에 해독';
  }

  @override
  String get g99NewCipher => '새 암호';

  @override
  String get g99AllPlacedWrong => '모든 글자를 넣었지만 틀린 것이 있어요.';

  @override
  String get g99RedTwice => '빨간 글자는 서로 다른 두 글자에 쓰였어요.';

  @override
  String get g99TapLetter => '퍼즐의 글자를 누르세요.';

  @override
  String g99PickFor(Object letter) {
    return '이제 $letter의 원래 글자를 고르세요.';
  }

  @override
  String g99Cipher(Object letter) {
    return '암호 $letter';
  }

  @override
  String g99Reads(Object letter) {
    return '해독: $letter';
  }

  @override
  String get g99Unknown => '미확인';

  @override
  String get g99Clue => '단서';

  @override
  String get g99UsedTwice => '두 번 사용';

  @override
  String get g21Objective => '가로와 세로의 정답이 열쇠에 맞도록 흰 칸을 모두 채우세요.';

  @override
  String get g21Rule1 => '칸을 눌러 선택하고, 다시 누르면 가로/세로가 바뀌어요.';

  @override
  String get g21Rule2 => '아래 키보드로 입력하세요.';

  @override
  String get g21Rule3 => '강조된 열쇠가 지금 풀고 있는 문제예요.';

  @override
  String get g21Rule4 => '확인을 누르면 틀린 글자가 빨간색으로 표시돼요.';

  @override
  String get g21Tip1 => '확실한 정답부터 채우세요. 나머지는 교차 글자가 도와줘요.';

  @override
  String get g21Tip2 => '믿을 만한 교차 글자 하나가 대부분의 후보를 지워 줘요.';

  @override
  String get g21ChoosePuzzle => '퍼즐 선택';

  @override
  String get g21CheckLetters => '글자 확인';

  @override
  String get g21RevealAnswer => '이 정답 공개';

  @override
  String g21PuzzleComplete(Object name) {
    return '“$name” 완성';
  }

  @override
  String get g21Across => '가로';

  @override
  String get g21Down => '세로';

  @override
  String g21ClueLine(Object number, Object direction, Object clue) {
    return '$number $direction — $clue';
  }

  @override
  String get g21Blocked => '막힌 칸';

  @override
  String g21ClueNumber(Object number) {
    return '열쇠 $number';
  }

  @override
  String get g21Wrong => '틀림';

  @override
  String g21Key(Object letter) {
    return '$letter 키';
  }

  @override
  String get settingsRate => 'Gamez 평가하기';

  @override
  String get settingsRateSubtitle => '스토어에 별점이나 리뷰를 남겨 주세요.';

  @override
  String get storeCouldNotOpen => '지금은 스토어 페이지를 열 수 없어요.';

  @override
  String get updateTitle => '업데이트 가능';

  @override
  String get updateBody => 'Gamez 새 버전이 나왔어요. 점수와 진행 상황은 그대로 유지돼요.';

  @override
  String get updateNow => '지금 업데이트';

  @override
  String get updateLater => '나중에';

  @override
  String get updateRequiredTitle => '업데이트 필요';

  @override
  String get updateRequiredBody =>
      '이 버전의 Gamez는 더 이상 지원되지 않아요. 계속 하려면 업데이트해 주세요. 점수와 진행 상황은 그대로 유지돼요.';
}
