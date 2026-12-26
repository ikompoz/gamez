// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appTitle => 'Gamez';

  @override
  String get homeTagline => 'ロジックゲーム100本。選んで自己ベストに挑戦！';

  @override
  String get homeSearchHint => 'ゲームを検索…';

  @override
  String get homeNoResults => 'ゲームが見つかりません。';

  @override
  String get homeCategoryAll => '全て';

  @override
  String get settingsTitle => '設定';

  @override
  String get settingsSectionLook => '外観';

  @override
  String get settingsColors => '配色';

  @override
  String get paletteNamePow => 'Pow';

  @override
  String get paletteNameJungle => '密林';

  @override
  String get paletteNamePopArt => 'ポップ';

  @override
  String get settingsTheme => 'テーマ';

  @override
  String get settingsThemeLight => 'ライト';

  @override
  String get settingsThemeDark => 'ダーク';

  @override
  String get settingsThemeSystem => 'システム';

  @override
  String get settingsTextSize => '文字サイズ';

  @override
  String get settingsTextSizeStandard => '標準';

  @override
  String get settingsTextSizeLarge => '大';

  @override
  String get settingsTextSizeLarger => '特大';

  @override
  String get settingsLanguage => '言語';

  @override
  String get settingsLanguageDevice => '端末の言語';

  @override
  String get settingsSectionSound => 'サウンドと振動';

  @override
  String get settingsSounds => '効果音';

  @override
  String get settingsSoundsSubtitle => '操作や勝利、ミスでコミック風の効果音が鳴ります。';

  @override
  String get settingsVibration => '振動';

  @override
  String get settingsVibrationSubtitle => '操作や勝利、ミスで軽く振動します。';

  @override
  String get settingsMotion => '動き';

  @override
  String get settingsMotionOff => '端末の「視差効果を減らす」設定に合わせて、アニメーションはオフです。';

  @override
  String get settingsMotionOn =>
      'ゲームはアニメーションします。オフにするには端末の設定で「視差効果を減らす」を有効にしてください。';

  @override
  String get settingsSectionSupport => 'サポートと情報';

  @override
  String get settingsAbout => 'このアプリ';

  @override
  String get settingsLicenses => 'ライセンス';

  @override
  String get settingsAboutBlurb => 'コミック風に描かれた100本のロジックゲーム。';

  @override
  String get feedbackProblemTitle => '問題を報告';

  @override
  String get feedbackIdeaTitle => '機能を提案';

  @override
  String get feedbackOtherTitle => '感想を送る';

  @override
  String get feedbackProblemSubtitle => '不具合、間違い、わかりにくい点';

  @override
  String get feedbackIdeaSubtitle => 'Gamezをもっと楽しくするアイデア';

  @override
  String get feedbackOtherSubtitle => 'その他、お伝えしたいこと';

  @override
  String get feedbackProblemChip => '不具合';

  @override
  String get feedbackIdeaChip => '提案';

  @override
  String get feedbackOtherChip => '感想';

  @override
  String get feedbackCouldNotOpen =>
      'ウェブサイトを開けませんでした。メッセージをコピーして、ikompoz.com/contact に貼り付けてください。';

  @override
  String get feedbackCopiedPasteIt => 'コピーしました。ikompoz.com/contact に貼り付けてください。';

  @override
  String get feedbackCopyMessage => 'メッセージをコピー';

  @override
  String get feedbackContinue => 'ikompoz.com で続ける';

  @override
  String get feedbackProblemIntro =>
      '何が起きたか教えてください。すべての報告に目を通します。詳しい説明があるほど早く直せます。';

  @override
  String get feedbackIdeaIntro =>
      'Gamezがどうなればもっと良くなりますか？新しいゲームやレベル、小さな変更まで、すべてのアイデアを読みます。';

  @override
  String get feedbackOtherIntro =>
      '好きなところ、気になるところ、こうだったらいいのにと思うこと。すべてのメッセージを読みます。';

  @override
  String get feedbackProblemHint => 'どのゲームで何が起きましたか？どうなると思っていましたか？';

  @override
  String get feedbackIdeaHint => '今はできないけれど、遊びたいこと・やりたいことは何ですか？';

  @override
  String get feedbackOtherHint => 'メッセージ';

  @override
  String feedbackMinLength(int count) {
    return '$count文字以上で入力してください。';
  }

  @override
  String get feedbackPrivacyNote =>
      'メッセージは当社のウェブサイトで開きます。返信できるよう、そこでお名前とメールアドレスを入力してください。本文には個人情報を書かないでください。';

  @override
  String get feedbackIncludeDetails => '技術情報を含める';

  @override
  String get feedbackIncludeDetailsSubtitle =>
      '原因を早く見つけるのに役立ちます。個人を特定する情報は含まれません。';

  @override
  String get feedbackHideDetails => '詳細を隠す';

  @override
  String get feedbackSeeDetails => '送信内容を見る';

  @override
  String get feedbackProblemThanks =>
      '報告内容はウェブサイトに入力済みです。お名前とメールアドレスを入力して送信を押してください。すべて読み、できるだけ早く直します。';

  @override
  String get feedbackIdeaThanks =>
      'アイデアはウェブサイトに入力済みです。お名前とメールアドレスを入力して送信を押してください。すべての提案を読み、今後の開発の参考にします。';

  @override
  String get feedbackOtherThanks =>
      'メッセージはウェブサイトに入力済みです。お名前とメールアドレスを入力して送信を押してください。すべて読みます。';

  @override
  String get feedbackAlmostThere => 'あと少しです';

  @override
  String get feedbackYourReference => '受付番号';

  @override
  String get feedbackReferenceNote =>
      '件名に記載されています。このメッセージについてお問い合わせの際はお伝えください。';

  @override
  String get commonCopy => 'コピー';

  @override
  String get commonCopied => 'コピー済み';

  @override
  String get commonDone => '完了';

  @override
  String get commonCancel => '中止';

  @override
  String get commonNewGame => '新規ゲーム';

  @override
  String get gameRestartTitle => '新しいゲームを始めますか？';

  @override
  String get gameRestartBody => '現在の進行状況は失われます。';

  @override
  String get gameHowToPlay => '遊び方';

  @override
  String get gameNewGameTooltip => '新規ゲーム';

  @override
  String get gameNewPersonalBest => '自己ベスト更新！';

  @override
  String get howToPlayObjective => '目的';

  @override
  String get howToPlayTips => 'コツ';

  @override
  String get game01Name => '2048';

  @override
  String get game02Name => 'ナンプレ';

  @override
  String get game03Name => 'マインスイーパー';

  @override
  String get game04Name => 'スネーク';

  @override
  String get game05Name => '落ちものブロック';

  @override
  String get game06Name => '15パズル';

  @override
  String get game07Name => '四目並べ';

  @override
  String get game08Name => 'お絵かきロジック';

  @override
  String get game09Name => '単語当て';

  @override
  String get game10Name => 'ライツアウト';

  @override
  String get game11Name => 'コードブレイカー';

  @override
  String get game12Name => '色塗り広げ';

  @override
  String get game13Name => '色つなぎ';

  @override
  String get game14Name => '箱押し';

  @override
  String get game15Name => 'パイプ';

  @override
  String get game16Name => 'カラーエコー';

  @override
  String get game17Name => '神経衰弱';

  @override
  String get game18Name => '海戦ゲーム';

  @override
  String get game19Name => 'ハングマン';

  @override
  String get game20Name => '単語探し';

  @override
  String get game21Name => 'ミニクロスワード';

  @override
  String get game22Name => '8パズル';

  @override
  String get game23Name => 'カックロ';

  @override
  String get game24Name => 'ひとり';

  @override
  String get game25Name => 'ぬりかべ';

  @override
  String get game26Name => 'スリザーリンク';

  @override
  String get game27Name => '美術館';

  @override
  String get game28Name => 'テント';

  @override
  String get game29Name => 'ノノグラム・スライス';

  @override
  String get game30Name => '計算ブロック';

  @override
  String get game31Name => '覆面算';

  @override
  String get game32Name => '魔方陣';

  @override
  String get game33Name => '論理ゲート';

  @override
  String get game34Name => 'ニム';

  @override
  String get game35Name => 'ドット＆ボックス';

  @override
  String get game36Name => '三目並べ';

  @override
  String get game37Name => '五目並べ';

  @override
  String get game38Name => 'リバーシ';

  @override
  String get game39Name => '詰めチェス';

  @override
  String get game40Name => 'チェッカー';

  @override
  String get game41Name => '麻雀ソリティア';

  @override
  String get game42Name => 'ソリティア';

  @override
  String get game43Name => 'フリーセル';

  @override
  String get game44Name => 'スパイダー';

  @override
  String get game45Name => 'マンカラ';

  @override
  String get game46Name => 'ハノイの塔';

  @override
  String get game47Name => '迷路';

  @override
  String get game48Name => '最短経路';

  @override
  String get game49Name => '橋をかけろ';

  @override
  String get game50Name => 'バイナリーパズル';

  @override
  String get game51Name => 'アインシュタインの謎';

  @override
  String get game52Name => 'スターバトル';

  @override
  String get game53Name => '温度計パズル';

  @override
  String get game54Name => 'ビナイロ';

  @override
  String get game55Name => 'ビルディング';

  @override
  String get game56Name => '不等式';

  @override
  String get game57Name => 'ヒダト';

  @override
  String get game58Name => '数つなぎ';

  @override
  String get game59Name => '計算ナンプレ';

  @override
  String get game60Name => 'スグル';

  @override
  String get game61Name => '天体ショー';

  @override
  String get game62Name => '陰陽';

  @override
  String get game63Name => 'ドミノサ';

  @override
  String get game64Name => 'ましゅ';

  @override
  String get game65Name => 'クリーク';

  @override
  String get game66Name => 'もちころ';

  @override
  String get game67Name => 'シャカシャカ';

  @override
  String get game68Name => 'ブロックパズル';

  @override
  String get game69Name => 'タングラム';

  @override
  String get game70Name => 'ペントミノ';

  @override
  String get game71Name => 'カラーソート';

  @override
  String get game72Name => 'ウォーターソート';

  @override
  String get game73Name => 'ボールソート';

  @override
  String get game74Name => 'ペグソリティア';

  @override
  String get game75Name => 'ダイヤモンドペグ';

  @override
  String get game76Name => '渋滞脱出';

  @override
  String get game77Name => 'ブロック脱出';

  @override
  String get game78Name => '駐車場パニック';

  @override
  String get game79Name => '絵合わせパズル';

  @override
  String get game80Name => '鏡の迷路';

  @override
  String get game81Name => 'レーザー箱';

  @override
  String get game82Name => '数字けし';

  @override
  String get game83Name => 'ジグソーナンプレ';

  @override
  String get game84Name => 'アローナンプレ';

  @override
  String get game85Name => 'キラーナンプレ';

  @override
  String get game86Name => 'Nクイーン';

  @override
  String get game87Name => 'ナイトツアー';

  @override
  String get game88Name => '地図の色分け';

  @override
  String get game89Name => '一筆書き';

  @override
  String get game90Name => 'トリプル';

  @override
  String get game91Name => '24ゲーム';

  @override
  String get game92Name => '目標数';

  @override
  String get game93Name => '数列当て';

  @override
  String get game94Name => '仲間はずれ';

  @override
  String get game95Name => 'パターン記憶';

  @override
  String get game96Name => '回転パズル';

  @override
  String get game97Name => 'ストループ';

  @override
  String get game98Name => '反応速度テスト';

  @override
  String get game99Name => '暗号解読';

  @override
  String get game100Name => '玉ころがし迷路';

  @override
  String get categoryArcade => '反射';

  @override
  String get categoryCard => 'カード';

  @override
  String get categoryChess => 'チェス';

  @override
  String get categoryCognitive => '認知力';

  @override
  String get categoryDeduction => '推理';

  @override
  String get categoryFitting => 'はめ込み';

  @override
  String get categoryGraph => 'グラフ';

  @override
  String get categoryJumping => 'ジャンプ';

  @override
  String get categoryLogic => '論理';

  @override
  String get categoryMatching => '絵合わせ';

  @override
  String get categoryMath => '計算';

  @override
  String get categoryMemory => '記憶';

  @override
  String get categoryNavigation => '経路探索';

  @override
  String get categoryNumber => '数字';

  @override
  String get categoryOptics => '光学';

  @override
  String get categoryPath => '道づくり';

  @override
  String get categoryPattern => 'パターン';

  @override
  String get categoryPuzzle => 'パズル';

  @override
  String get categoryRotation => '回転';

  @override
  String get categorySliding => 'スライド';

  @override
  String get categorySorting => '仕分け';

  @override
  String get categorySpatial => '空間認識';

  @override
  String get categoryStrategy => '戦略';

  @override
  String get categoryToggle => 'スイッチ';

  @override
  String get categoryTwoPlayer => '2人対戦';

  @override
  String get categoryWord => '言葉';

  @override
  String get game01Description => 'タイルを合体させて2048を目指そう。';

  @override
  String get game02Description => '各行・列・ブロックに1～9を重複なく入れよう。';

  @override
  String get game03Description => 'マスを開いて地雷に旗を立てよう。';

  @override
  String get game04Description => 'えさを食べて長くなろう。自分にぶつからないように。';

  @override
  String get game05Description => '落ちてくるブロックを積んで、ラインを消そう。';

  @override
  String get game06Description => '1～15のタイルを順番に並べよう。';

  @override
  String get game07Description => 'コマを落として4つ並べよう。';

  @override
  String get game08Description => '行と列の数字を手がかりにマスを塗ろう。';

  @override
  String get game09Description => '5文字の英単語を6回で当てよう。';

  @override
  String get game10Description => 'ライトを切り替えて、全部消そう。';

  @override
  String get game11Description => '秘密の4色コードを当てよう。';

  @override
  String get game12Description => '色を選んで盤面全体を制覇しよう。';

  @override
  String get game13Description => '同じ色の点をつないで全マスを埋めよう。';

  @override
  String get game14Description => '箱を押してゴールに運ぼう。';

  @override
  String get game15Description => 'パイプを回して水源から出口までつなごう。';

  @override
  String get game16Description => '伸びていく色の順番を繰り返そう。';

  @override
  String get game17Description => 'カードをめくってペアを見つけよう。';

  @override
  String get game18Description => '敵の艦隊を沈めよう。';

  @override
  String get game19Description => '絞首台の絵が完成する前に単語を当てよう。';

  @override
  String get game20Description => '文字の盤面に隠れた単語を探そう。';

  @override
  String get game21Description => '5×5のクロスワードを解こう。';

  @override
  String get game22Description => '8枚のタイルを順番に並べよう。';

  @override
  String get game23Description => '合計がヒントになるように数字を入れよう。';

  @override
  String get game24Description => 'マスを塗って数字の重複をなくそう。';

  @override
  String get game25Description => '盤面を島と海に分けよう。';

  @override
  String get game26Description => '数字に合う1つの輪を描こう。';

  @override
  String get game27Description => '照明を置いて白マスをすべて照らそう。';

  @override
  String get game28Description => '木の隣に、接しないようにテントを置こう。';

  @override
  String get game29Description => '3つの帯パズルから形を復元しよう。';

  @override
  String get game30Description => 'ブロックの計算に合うように盤面を埋めよう。';

  @override
  String get game31Description => '文字を数字に置き換える計算を解こう。';

  @override
  String get game32Description => 'すべての列の合計が同じになるように並べよう。';

  @override
  String get game33Description => 'AND/OR/NOTゲートの信号をたどろう。';

  @override
  String get game34Description => '戦略的に石を取って勝とう。';

  @override
  String get game35Description => '四角を完成させて得点しよう。';

  @override
  String get game36Description => '3つ並べよう。';

  @override
  String get game37Description => '15×15の盤で先に5つ並べよう。';

  @override
  String get game38Description => '相手の石を裏返して盤面を制しよう。';

  @override
  String get game39Description => '1手詰めと2手詰めの問題を解こう。';

  @override
  String get game40Description => '相手の駒をすべて取ろう。';

  @override
  String get game41Description => '取れる牌の同じ組を取り除こう。';

  @override
  String get game42Description => 'AからKまで4つの組札を作ろう。';

  @override
  String get game43Description => '4つの空きセルを使って全カードを片付けよう。';

  @override
  String get game44Description => '同じスートの並びを完成させて取り除こう。';

  @override
  String get game45Description => '石をまいて自分の陣地を満たそう。';

  @override
  String get game46Description => '円盤の塔を別の杭に移そう。';

  @override
  String get game47Description => '自動生成の迷路を抜けよう。';

  @override
  String get game48Description => 'BFS/A*が最短経路を探す様子を見よう。';

  @override
  String get game49Description => '正しい本数の橋で島をつなごう。';

  @override
  String get game50Description => '0と1を均等かつ重複なく入れよう。';

  @override
  String get game51Description => 'ヒントから魚の飼い主を推理しよう。';

  @override
  String get game52Description => '行・列・エリアに星を2つずつ置こう。';

  @override
  String get game53Description => '行と列の数に合わせて温度計を満たそう。';

  @override
  String get game54Description => '均等ルール付きの6×6二進数パズル。';

  @override
  String get game55Description => '端の「見える数」に合うように高さを入れよう。';

  @override
  String get game56Description => '不等号を満たすように数字を入れよう。';

  @override
  String get game57Description => '斜めも含めて数字を順につなごう。';

  @override
  String get game58Description => '縦横に隣り合うように数字を順に置こう。';

  @override
  String get game59Description => '数字の重複なしでブロック計算を解こう。';

  @override
  String get game60Description => '同じ数字が接しないように領域を埋めよう。';

  @override
  String get game61Description => '点を中心に回転対称な領域を作ろう。';

  @override
  String get game62Description => '白黒に塗り、各色をひとつながりにしよう。';

  @override
  String get game63Description => '数字の盤に隠れたドミノの配置を見つけよう。';

  @override
  String get game64Description => '白丸と黒丸のルールで輪を描こう。';

  @override
  String get game65Description => '角の数字に従って塗り、水路をつなごう。';

  @override
  String get game66Description => '数字1つを含む長方形を塗ろう。';

  @override
  String get game67Description => '三角形を置いて白い長方形を作ろう。';

  @override
  String get game68Description => 'ブロックをドラッグして10×10の列を埋めよう。';

  @override
  String get game69Description => '7つのピースで影の形を埋めよう。';

  @override
  String get game70Description => '12個のペントミノを長方形に詰めよう。';

  @override
  String get game71Description => '液体を注いで色ごとに分けよう。';

  @override
  String get game72Description => '4段の試験管の液体を色分けしよう。';

  @override
  String get game73Description => 'ボールを移して色ごとに分けよう。';

  @override
  String get game74Description => 'ペグを飛び越えて、中央に1本だけ残そう。';

  @override
  String get game75Description => 'ひし形の盤のペグソリティア。';

  @override
  String get game76Description => '車を動かして赤い車を脱出させよう。';

  @override
  String get game77Description => 'ブロックを動かして出口の道を開けよう。';

  @override
  String get game78Description => '駐車場から車を出そう。';

  @override
  String get game79Description => 'ピースを回して隣の辺を全部合わせよう。';

  @override
  String get game80Description => '鏡を置いてレーザーを的に当てよう。';

  @override
  String get game81Description => 'レーザーの出入り口から隠れた鏡を推理しよう。';

  @override
  String get game82Description => '数字を消して重複なく合計を合わせよう。';

  @override
  String get game83Description => '不規則な形の領域を持つナンプレ。';

  @override
  String get game84Description => '矢の数字の合計が丸の数字になるナンプレ。';

  @override
  String get game85Description => '枠の合計が条件のナンプレ。';

  @override
  String get game86Description => '互いに攻撃しないようにN個のクイーンを置こう。';

  @override
  String get game87Description => 'ナイトで全マスを1回ずつ回ろう。';

  @override
  String get game88Description => '隣が同じ色にならないように4色で塗ろう。';

  @override
  String get game89Description => 'ペンを離さず全部の線を1回ずつなぞろう。';

  @override
  String get game90Description => '特徴がすべて同じか全部違う3枚を見つけよう。';

  @override
  String get game91Description => '4つの数の計算で24を作ろう。';

  @override
  String get game92Description => '6つの数で3桁の目標を作ろう。';

  @override
  String get game93Description => '数列の次の数を予想しよう。';

  @override
  String get game94Description => '仲間はずれをタップしよう。';

  @override
  String get game95Description => '点の模様を覚えて再現しよう。';

  @override
  String get game96Description => '正しく回転した形を見分けよう。';

  @override
  String get game97Description => '文字の意味を無視して色をタップ。';

  @override
  String get game98Description => '色が変わったらすぐタップ。';

  @override
  String get game99Description => '換字式暗号の文を解読しよう。';

  @override
  String get game100Description => 'スワイプで玉を転がして迷路を抜けよう。';

  @override
  String get commonScore => '得点';

  @override
  String get commonBest => 'ベスト';

  @override
  String get commonKeepPlaying => '続ける';

  @override
  String get commonNoMovesLeft => '打てる手がありません';

  @override
  String commonFinalScore(Object score) {
    return '最終得点: $score';
  }

  @override
  String get commonBoardSize => '盤面サイズ';

  @override
  String get commonDifficulty => '難易度';

  @override
  String get commonEasy => '初級';

  @override
  String get commonMedium => '中級';

  @override
  String get commonHard => '上級';

  @override
  String get commonTime => '時間';

  @override
  String get commonMoves => '手数';

  @override
  String get commonLevel => 'レベル';

  @override
  String get commonPause => '停止';

  @override
  String get commonPlay => 'プレイ';

  @override
  String get commonStart => 'スタート';

  @override
  String get commonGameOver => 'ゲームオーバー';

  @override
  String get commonYouWin => '勝利です！';

  @override
  String get commonDrawBoardFull => '引き分け（盤面が埋まりました）';

  @override
  String commonCellAt(Object row, Object col) {
    return '$row行、$col列';
  }

  @override
  String commonCellState(Object cell, Object state) {
    return '$cell、$state';
  }

  @override
  String get commonEmpty => '空き';

  @override
  String commonSolvedInTime(Object time) {
    return 'クリアタイム $time';
  }

  @override
  String commonSolvedInMoves(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count手でクリア',
    );
    return '$_temp0';
  }

  @override
  String get commonShowHint => 'ヒントを見る';

  @override
  String get commonRetryPuzzle => 'この問題に再挑戦';

  @override
  String get commonErase => '消す';

  @override
  String get commonDelete => '削除';

  @override
  String get commonYou => '自分';

  @override
  String get commonAi => 'AI';

  @override
  String get commonAiDifficulty => 'AIの強さ';

  @override
  String get commonAiThinking => 'AIが考え中…';

  @override
  String get commonTapNewGame => '「新規ゲーム」をタップでもう一度。';

  @override
  String get commonMistakes => 'ミス';

  @override
  String get commonSolved => 'クリア';

  @override
  String get commonStreak => '連勝';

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
    return '$size×$size（やさしめ）';
  }

  @override
  String commonGridSizeHarder(Object size) {
    return '$size×$size（難しめ）';
  }

  @override
  String get g01Objective => 'タイルを合体させて、2048のタイルを作りましょう。';

  @override
  String get g01Rule1 => 'スワイプ（または矢印キー）で全タイルを一方向にスライドします。';

  @override
  String get g01Rule2 => '同じ数字のタイル2枚は合体して、2倍の数字になります。';

  @override
  String get g01Rule3 => '盤面が変わる手のたびに、新しい2か4が現れます。';

  @override
  String get g01Rule4 => '盤面が埋まり、合体できなくなるとゲーム終了です。';

  @override
  String get g01Tip1 => '一番大きいタイルは角に置き、そこに向かって列を作りましょう。';

  @override
  String get g01Tip2 => '一番大きいタイルが角から離れる方向へのスワイプは避けましょう。';

  @override
  String g01Reached(Object tile) {
    return '$tileに到達しました！';
  }

  @override
  String get g01KeepGoing => '続けて高得点を目指しましょう。';

  @override
  String g01Board(Object size, Object target) {
    return '$size×$sizeで$targetを目指す';
  }

  @override
  String g01BoardHarder(Object size, Object target) {
    return '$size×$sizeで$target（難しめ）';
  }

  @override
  String g01BoardRoomier(Object size, Object target) {
    return '$size×$sizeで$target（広め）';
  }

  @override
  String get g01Footer => 'スワイプでタイルを動かします。';

  @override
  String get g02Objective => 'すべての空きマスを埋め、各行・各列・各3×3ブロックに1から9が1つずつ入るようにします。';

  @override
  String get g02Rule1 => 'マスをタップして選び、数字をタップして入力します。';

  @override
  String get g02Rule2 => '同じ数字をもう一度タップするか、消去キーでマスを消せます。';

  @override
  String get g02Rule3 => '最初のヒント数字は太字で、変更できません。';

  @override
  String get g02Rule4 => '重複した数字は強調表示され、ミスがすぐわかります。';

  @override
  String get g02Tip1 => '数字がすでに8つ入っている行・列・ブロックを探しましょう。';

  @override
  String get g02Tip2 => '行き詰まったらヒントを使いましょう。1マスを正しく埋めます。';

  @override
  String get g02RevealCell => '1マス開示';

  @override
  String g02CellsLeft(Object count) {
    return '残り$count';
  }

  @override
  String g02HintsUsed(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ヒントを$count回使用しました。記録を残すにはヒントなしで解いてください。',
    );
    return '$_temp0';
  }

  @override
  String get g03Objective => '地雷のないマスをすべて開きます。';

  @override
  String get g03Rule1 => 'マスをタップして開きます。最初の1回は必ず安全です。';

  @override
  String get g03Rule2 => '数字は、そのマスに接している地雷の数です。';

  @override
  String get g03Rule3 => 'マスを長押しすると、地雷と思う場所に旗を立てられます。';

  @override
  String get g03Rule4 => '開いた数字の周りの地雷すべてに旗があるとき、その数字をタップすると残りが開きます。';

  @override
  String get g03Rule5 => '地雷を開くとゲーム終了です。';

  @override
  String get g03Tip1 => '中央から始めましょう。最初のタップは必ず広い範囲が開きます。';

  @override
  String get g03Tip2 => '「1」が隠れたマス1つだけに接していれば、そのマスは地雷です。';

  @override
  String g03ClearedIn(Object time) {
    return 'クリアタイム $time';
  }

  @override
  String get g03HitMine => '地雷を踏みました';

  @override
  String get g03MinesShown => '残りの地雷は赤で表示されます。';

  @override
  String get g03Mines => '地雷';

  @override
  String get g03Reveal => '開く';

  @override
  String get g03Flag => '旗';

  @override
  String get g03Flagged => '旗あり';

  @override
  String get g03Hidden => '未開放';

  @override
  String get g03Mine => '地雷';

  @override
  String get g04Objective => 'ぶつからずに、できるだけ多くのえさを食べましょう。';

  @override
  String get g04Rule1 => 'スワイプか矢印キーでヘビを操作します。';

  @override
  String get g04Rule2 => 'えさを1つ食べると10点獲得し、ヘビが長くなります。';

  @override
  String get g04Rule3 => 'ヘビは長くなるほど速くなります。';

  @override
  String get g04Rule4 => '壁や自分の体にぶつかると終了です。';

  @override
  String get g04Tip1 => '自分のしっぽは追いかけても安全です。先に移動してくれます。';

  @override
  String get g04Tip2 => '序盤は端を回り、中央を空けておきましょう。';

  @override
  String get g04Perfect => '完璧です！盤面を埋め尽くしました！';

  @override
  String g04LengthScore(Object length, Object score) {
    return '長さ $length · 得点 $score';
  }

  @override
  String get g04Length => '長さ';

  @override
  String get g04FooterRunning => 'スワイプで操作。';

  @override
  String get g04FooterIdle => 'スワイプかプレイを押してスタート。';

  @override
  String get g05Objective => '積み上がりが上端に届く前に、できるだけ多くのラインを消しましょう。';

  @override
  String get g05Rule1 => '左右にスワイプして移動、タップして回転します。';

  @override
  String get g05Rule2 => '下にスワイプすると一気に落とせます。';

  @override
  String get g05Rule3 => '横1列を埋めると消えて得点になります。';

  @override
  String get g05Rule4 => '複数の列を一度に消すと、得点が大きく増えます。';

  @override
  String get g05Rule5 => '10ライン消すごとにレベルが上がり、落下が速くなります。';

  @override
  String get g05Tip1 => '薄い輪郭が着地する場所を示します。';

  @override
  String get g05Tip2 => 'まだ置けないピースは保留して、あとで使いましょう。';

  @override
  String get g05Tip3 => '長いピース用に1列を空けておけば、4ライン消しを狙えます。';

  @override
  String get g05Lines => 'ライン';

  @override
  String get g05ToppedOut => '上まで積み上がりました';

  @override
  String g05LinesLevel(Object lines, Object level) {
    return 'ライン: $lines · レベル: $level';
  }

  @override
  String get g05FieldRunning => 'プレイフィールド。タップで回転、スワイプで移動・落下。';

  @override
  String get g05FieldIdle => 'プレイフィールド。タップで開始。';

  @override
  String get g05Hold => '保留';

  @override
  String get g05Next => '次';

  @override
  String g05SlotEmpty(Object slot) {
    return '$slot: なし';
  }

  @override
  String g05SlotPiece(Object slot, Object piece) {
    return '$slot: $pieceピース';
  }

  @override
  String get g05MoveLeft => '左へ移動';

  @override
  String get g05Rotate => '回転';

  @override
  String get g05HardDrop => '一気に落とす';

  @override
  String get g05MoveRight => '右へ移動';

  @override
  String get g06Objective => 'タイルをスライドして1から15の順に並べ、空きを最後にします。';

  @override
  String get g06Rule1 => '空きマスと同じ行か列にあるタイルをタップします。';

  @override
  String get g06Rule2 => 'タイルと空きの間の列がまとめてスライドします。';

  @override
  String get g06Rule3 => '正しい位置にあるタイルは強調表示されます。';

  @override
  String get g06Tip1 => 'まず一番上の行、次に左の列をそろえて、内側へ進みましょう。';

  @override
  String get g06Tip2 => '出題される盤面は必ず解けます。';

  @override
  String get g06Placed => '正位置';

  @override
  String get g06Footer => '浮き出たタイルをタップするとスライドします。';

  @override
  String g06Tile(Object value, Object row, Object col) {
    return 'タイル$value、$row行$col列';
  }

  @override
  String g06TileMovable(Object value, Object row, Object col) {
    return 'タイル$value、$row行$col列、移動可';
  }

  @override
  String get g07Objective => 'AIより先に、自分のコマを4つ並べます。';

  @override
  String get g07Rule1 => '列をタップしてコマを落とします。';

  @override
  String get g07Rule2 => 'コマは下から順に積み上がります。';

  @override
  String get g07Rule3 => '縦・横・斜めのいずれかに4つ並ぶと勝ちです。';

  @override
  String get g07Rule4 => '列がそろわないまま盤面が埋まると引き分けです。';

  @override
  String get g07Tip1 => '中央の列は最も多くの勝ちラインに関わります。';

  @override
  String get g07Tip2 => '一度に2つのリーチを作れる手を狙いましょう。';

  @override
  String get g07FourInRow => '4つ並びました。';

  @override
  String get g07AiWins => 'AIの勝ち';

  @override
  String get g07TryCentre => '次は中央の列を試してみましょう。';

  @override
  String get g07YourTurn => 'あなたの番です。列をタップしてコマを落としてください。';

  @override
  String g07ColumnDrop(Object col) {
    return '$col列目、タップで落とす';
  }

  @override
  String g07ColumnFull(Object col) {
    return '$col列目、満杯';
  }

  @override
  String get g08Objective => '隠れた絵になるマスを塗りつぶします。';

  @override
  String get g08Rule1 => '行や列の横の数字は、塗るマスの連続数を順に示します。';

  @override
  String get g08Rule2 => '「3 1」は、3マス塗り、1マス以上空けて、1マス塗るという意味です。';

  @override
  String get g08Rule3 => 'タップで塗り、もう一度タップで消します。';

  @override
  String get g08Rule4 => '×モードで、空白とわかったマスに印を付けられます。';

  @override
  String get g08Rule5 => '条件を満たした列の数字は薄くなります。';

  @override
  String get g08Tip1 => '大きい数字から始めましょう。置ける場所が少なくなります。';

  @override
  String get g08Tip2 => 'どの問題も推理だけで解けます。当て推量は不要です。';

  @override
  String get g08ClearMarks => '印を消す';

  @override
  String get g08Left => '残り';

  @override
  String get g08Complete => '絵が完成！';

  @override
  String get g08NoMistakes => 'ノーミスでクリアしました。';

  @override
  String g08MistakesAlongTheWay(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '途中のミスは$count回でした。',
    );
    return '$_temp0';
  }

  @override
  String get g08Fill => '塗る';

  @override
  String get g08Cross => '×印';

  @override
  String get g08Filled => '塗り済み';

  @override
  String get g08Crossed => '×印あり';

  @override
  String get g09Objective => '隠された5文字の単語を6回以内に当てます。';

  @override
  String get g09Rule1 => '5文字の単語を入力し、Enterで送信します。';

  @override
  String get g09Rule2 => '緑のタイルは、文字も位置も正しいことを示します。';

  @override
  String get g09Rule3 => '黄色のタイルは、文字は含まれるが位置が違うことを示します。';

  @override
  String get g09Rule4 => '灰色のタイルは、その文字が含まれないことを示します。';

  @override
  String get g09Rule5 => 'キーボードにも、わかった情報が色で表示されます。';

  @override
  String get g09Rule6 =>
      'ハードモード（最初の回答前に炎のボタン）: 示されたヒントは必ず使います。緑の文字は同じ位置に、黄色の文字は必ず含めます。';

  @override
  String get g09Tip1 => '最初は母音とよく使う子音が多い単語を入れましょう。';

  @override
  String get g09Tip2 => '同じ文字を重ねても、答えに含まれる数しか色は付きません。';

  @override
  String get g09HardOn => 'ハードモード: 示されたヒントは必ず使う';

  @override
  String get g09HardOff => 'ハードモードはオフ';

  @override
  String get g09TooShort => '文字が足りません';

  @override
  String get g09NotAWord => '単語リストにありません';

  @override
  String get g09RoundOver => 'このラウンドは終了です';

  @override
  String get g09UseHints => 'ヒントを使いましょう';

  @override
  String g09MustPlace(Object position, Object letter) {
    return '$position文字目は$letterにしてください。';
  }

  @override
  String g09MustContain(Object letter) {
    return '$letterを含めてください。';
  }

  @override
  String g09SolvedIn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count回でクリア',
    );
    return '$_temp0';
  }

  @override
  String g09StreakValue(Object count) {
    return '連勝: $count';
  }

  @override
  String get g09NextWord => '次の単語';

  @override
  String g09WordWas(Object word) {
    return '正解は $word でした';
  }

  @override
  String get g09StreakReset => '連勝記録がリセットされました。';

  @override
  String get g09TryAnother => '別の単語';

  @override
  String get g09HardModeOnTooltip => 'ハードモードはオンです';

  @override
  String get g09HardModeTooltip => 'ハードモード（最初の回答前のみ）';

  @override
  String get g09Tries => '回答数';

  @override
  String get g09Correct => '正解';

  @override
  String get g09WrongPlace => '位置違い';

  @override
  String get g09NotInWord => '含まれない';

  @override
  String get g09NotSubmitted => '未送信';

  @override
  String get g09Enter => 'ENTER';

  @override
  String get g10Objective => 'すべてのライトを消します。';

  @override
  String get g10Rule1 => 'ライトをタップすると、それと隣の4つが切り替わります。';

  @override
  String get g10Rule2 => '斜めのライトは変わりません。';

  @override
  String get g10Rule3 => '同じライトを2回押すと元に戻ります。';

  @override
  String get g10Rule4 => '出題される問題は必ず解けます。';

  @override
  String get g10Tip1 => '上の行から順に、すぐ下の行を押して消していきましょう。';

  @override
  String get g10Tip2 => '順番は関係ありません。どのライトを何回押すかだけが重要です。';

  @override
  String get g10Lit => '点灯';

  @override
  String g10AllOut(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count手ですべて消灯',
    );
    return '$_temp0';
  }

  @override
  String get g10Footer => 'タップすると、そのライトと隣が切り替わります。';

  @override
  String get g10On => '点灯';

  @override
  String get g10Off => '消灯';

  @override
  String get commonColorBlue => '青';

  @override
  String get commonColorYellow => '黄';

  @override
  String get commonColorGreen => '緑';

  @override
  String get commonColorRed => '赤';

  @override
  String get commonColorPurple => '紫';

  @override
  String get commonColorCyan => '水色';

  @override
  String get commonColorPink => 'ピンク';

  @override
  String get commonColorOrange => 'オレンジ';

  @override
  String get commonColorLime => '黄緑';

  @override
  String get commonColorNavy => '紺';

  @override
  String get commonNormal => '普通';

  @override
  String get commonUndo => '元に戻す';

  @override
  String get commonRestart => 'やり直す';

  @override
  String get commonNewPuzzle => '新しい問題';

  @override
  String get commonNextPuzzle => '次の問題';

  @override
  String get commonNextLevel => '次のレベル';

  @override
  String get commonPlayAgain => 'もう一度';

  @override
  String get commonChooseLevel => 'レベル選択';

  @override
  String get commonPairs => 'ペア';

  @override
  String get commonFound => '発見';

  @override
  String get commonWins => '勝利数';

  @override
  String commonBestTime(Object time) {
    return 'ベストタイム: $time';
  }

  @override
  String get commonOutOfMoves => '手数切れ';

  @override
  String get commonDirUp => '上';

  @override
  String get commonDirDown => '下';

  @override
  String get commonDirLeft => '左';

  @override
  String get commonDirRight => '右';

  @override
  String get g11Objective => '隠された4色のコードを10回以内に見破ります。';

  @override
  String get g11Rule1 => '枠をタップして選び、色をタップして置きます。';

  @override
  String get g11Rule2 => '4つの枠がすべて埋まったら送信します。';

  @override
  String get g11Rule3 => '塗りつぶしのピンは、色も位置も正しいことを示します。';

  @override
  String get g11Rule4 => '白抜きのピンは、色は正しいが位置が違うことを示します。';

  @override
  String get g11Rule5 => 'ピンの並び順は、どの枠に対応するかを示しません。';

  @override
  String get g11Tip1 => 'まずどの色が含まれるかを調べ、それから位置を決めましょう。';

  @override
  String get g11Tip2 => 'ヒントは、これまでの結果すべてに合う回答を入力します。';

  @override
  String g11LevelOption(Object level, Object colors) {
    return '$level · $colors色';
  }

  @override
  String get g11SuggestGuess => '回答を提案';

  @override
  String get g11Tries => '回答数';

  @override
  String g11Cracked(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count回で解読成功',
    );
    return '$_temp0';
  }

  @override
  String get g11OutOfGuesses => '回答回数がなくなりました';

  @override
  String g11CodeWas(Object code) {
    return '正解は $code でした。';
  }

  @override
  String get g11EmptySlot => '空の枠';

  @override
  String get g11FilledSlot => '入力済みの枠';

  @override
  String g11Feedback(Object exact, Object misplaced) {
    return '完全一致 $exact、位置違い $misplaced';
  }

  @override
  String get g11Submit => '回答を送信';

  @override
  String get g12Objective => '手数がなくなる前に、盤面全体を1色に塗りつぶします。';

  @override
  String get g12Rule1 => '自分の領域は左上の角から始まります。';

  @override
  String get g12Rule2 => '色を選ぶと、自分の領域全体が塗り替わります。';

  @override
  String get g12Rule3 => 'その色の隣接するマスが領域に加わります。';

  @override
  String get g12Rule4 => 'マスは上下左右のみつながります。斜めはつながりません。';

  @override
  String get g12Tip1 => '各色の見本には、獲得できるマスの数が表示されます。';

  @override
  String get g12Tip2 => '今一番多く取れる手が、最善の手とは限りません。';

  @override
  String get g12PlayBestMove => '最善手を打つ';

  @override
  String get g12Claimed => '獲得';

  @override
  String g12Flooded(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count手で制覇',
    );
    return '$_temp0';
  }

  @override
  String g12ToSpare(Object count) {
    return '残り$count手。';
  }

  @override
  String g12ClaimedPercent(Object percent) {
    return '$percent%を獲得。';
  }

  @override
  String get g12CurrentColour => '現在の色';

  @override
  String g12Gains(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countマス獲得',
    );
    return '$_temp0';
  }

  @override
  String get g13Objective => '同じ色の点の組をすべてつなぎ、全マスを埋めます。';

  @override
  String get g13Rule1 => '点から相手の点までドラッグしてパイプを描きます。';

  @override
  String get g13Rule2 => 'パイプは交差できません。別のパイプの上を通ると、そのパイプは途切れます。';

  @override
  String get g13Rule3 => 'パイプをドラッグで戻ると、その部分を消せます。';

  @override
  String get g13Rule4 => 'すべてのマスが埋まって初めてクリアです。';

  @override
  String get g13Tip1 => '角や端の点から始めましょう。道の選択肢が少なくなります。';

  @override
  String get g13Tip2 => 'ある色しか届かないマスは、その色が使う必要があります。';

  @override
  String get g13ClearAll => 'パイプを全部消す';

  @override
  String get g13Filled => '塗り済み';

  @override
  String get g13Won => 'すべてのパイプがつながりました';

  @override
  String g13WonDetail(Object count) {
    return '$count色で盤面を埋めました。';
  }

  @override
  String get g13Hint => '点から同じ色の点へドラッグします。';

  @override
  String get g14Objective => 'すべての箱を印の付いたゴールに押し込みます。';

  @override
  String get g14Rule1 => 'スワイプか矢印キーで歩きます。';

  @override
  String get g14Rule2 => '箱に向かって歩くと、1マス押せます。';

  @override
  String get g14Rule3 => '箱は押すことしかできず、引けません。一度に1個だけです。';

  @override
  String get g14Rule4 => '隣り合う2辺が壁の箱は、二度と動かせません。';

  @override
  String get g14Tip1 => '角に押し込んだ箱は動かせません。そのときはお知らせします。';

  @override
  String get g14Tip2 => '気軽に元に戻しましょう。当て推量より先読みが大切です。';

  @override
  String g14Complete(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count手でレベルクリア',
    );
    return '$_temp0';
  }

  @override
  String g14Pushes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '押した回数$count回。',
    );
    return '$_temp0';
  }

  @override
  String get g14Stuck => '箱が角にはまりました';

  @override
  String get g14StuckDetail => '元に戻すか、レベルをやり直してください。';

  @override
  String get g14Boxes => '箱';

  @override
  String get g14Done => '完了';

  @override
  String get g14Wall => '壁';

  @override
  String get g14You => '自分';

  @override
  String get g14YouOnGoal => 'ゴール上の自分';

  @override
  String get g14Box => '箱';

  @override
  String get g14BoxOnGoal => 'ゴール上の箱';

  @override
  String get g14Goal => 'ゴール';

  @override
  String get g14Floor => '床';

  @override
  String get g14LevelFirstSteps => 'はじめの一歩';

  @override
  String get g14LevelTwoBoxes => '2つの箱';

  @override
  String get g14LevelCornerStore => '街角の店';

  @override
  String get g14LevelSideBySide => '横並び';

  @override
  String get g14LevelCorridor => '廊下';

  @override
  String get g14LevelCrossing => '交差点';

  @override
  String get g14LevelThreeInARow => '3つ並び';

  @override
  String get g14LevelAroundTheBlock => '町内一周';

  @override
  String get g14LevelPantry => '食料庫';

  @override
  String get g14LevelZigZag => 'ジグザグ';

  @override
  String get g14LevelFourCorners => '四隅';

  @override
  String get g14LevelWarehouse => '大倉庫';

  @override
  String get g15Objective => 'パイプを回して、すべてのタイルを水源とつなぎます。';

  @override
  String get g15Rule1 => 'タイルをタップすると右に90度回ります。';

  @override
  String get g15Rule2 => '水は左上の角から流れます。';

  @override
  String get g15Rule3 => '水が通ったパイプは明るく、通っていないパイプは暗く表示されます。';

  @override
  String get g15Rule4 => 'すべてのタイルに水が届き、開いた口がなければクリアです。';

  @override
  String get g15Tip1 => '水源から外へ進めましょう。水が届いたタイルは確定しやすいです。';

  @override
  String get g15Tip2 => '角や端のタイルは、正しい向きの候補が少ないです。';

  @override
  String get g15FixTile => '1枚を直す';

  @override
  String get g15Turns => '回転数';

  @override
  String get g15Fed => '通水';

  @override
  String g15Won(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count回転で配管完成',
    );
    return '$_temp0';
  }

  @override
  String get g15Hint => 'タイルをタップして回します。';

  @override
  String g15Tile(Object sides, Object state) {
    return '$sidesが開口、$state';
  }

  @override
  String g15SourceTile(Object sides, Object state) {
    return '水源、$sidesが開口、$state';
  }

  @override
  String get g15Flowing => '通水中';

  @override
  String get g15Dry => '水なし';

  @override
  String get g16Objective => '色の順番を繰り返します。ラウンドごとに1つずつ増えます。';

  @override
  String get g16Rule1 => 'パッドが光る順番を見ます。';

  @override
  String get g16Rule2 => '同じ順にタップします。';

  @override
  String get g16Rule3 => '一度間違えると終了です。';

  @override
  String get g16Rule4 => '5ラウンドごとに速くなります。';

  @override
  String get g16Tip1 => '色の名前を声に出しましょう。見た目より音のほうが覚えやすいです。';

  @override
  String get g16Tip2 => '長い順番は丸暗記せず、2つずつに区切りましょう。';

  @override
  String get g16PressStart => 'スタートを押して開始';

  @override
  String get g16Watch => '順番をよく見て…';

  @override
  String g16YourTurn(Object count) {
    return 'あなたの番です。残り$count';
  }

  @override
  String g16Reached(Object level) {
    return 'レベル$levelに到達しました';
  }

  @override
  String g16Lit(Object color) {
    return '$colorが点灯';
  }

  @override
  String get g17Objective => 'できるだけ少ない手数で、すべてのペアを見つけます。';

  @override
  String get g17Rule1 => 'カードをタップして表にします。';

  @override
  String get g17Rule2 => '2枚めくり、同じならそのまま残ります。';

  @override
  String get g17Rule3 => '違っていれば、2枚とも裏に戻ります。';

  @override
  String get g17Rule4 => '2枚めくると1手です。';

  @override
  String get g17Tip1 => '角から順に覚えましょう。絵柄より位置のほうが思い出しやすいです。';

  @override
  String get g17Tip2 => '新しいカードをめくったら、何がどこにあるかを言葉にしましょう。';

  @override
  String g17Won(num count, Object time) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count手で全ペア発見 · $time',
    );
    return '$_temp0';
  }

  @override
  String get g17NewDeal => '配り直し';

  @override
  String get g17Hint => '2枚タップしてペアを探します。';

  @override
  String get g17Matched => 'ペア成立';

  @override
  String get g17FaceUp => '表向き';

  @override
  String get g17FaceDown => '裏向き';

  @override
  String g17Card(Object number, Object state) {
    return 'カード$number、$state';
  }

  @override
  String g17CardSymbol(Object number, Object state, Object symbol) {
    return 'カード$number、$state、絵柄 $symbol';
  }

  @override
  String get g18Objective => 'コンピュータに沈められる前に、敵の5隻すべてを沈めます。';

  @override
  String get g18Rule1 => '敵の盤面のマスをタップして砲撃します。';

  @override
  String get g18Rule2 => '赤いマスは命中、薄い点は外れです。';

  @override
  String get g18Rule3 => '船の長さは5、4、3、3、2マスです。';

  @override
  String get g18Rule4 =>
      '1発撃つごとにコンピュータが撃ち返します。狙いの強さはメニューで選べます。初級はランダム、普通は命中の周りを探り、上級は自分の船がまだいられる場所を狙います。';

  @override
  String get g18Tip1 => '斜めの市松模様に撃てば、どの船も逃れられません。';

  @override
  String get g18Tip2 => '命中したら、行と列を調べて残りを探しましょう。';

  @override
  String get g18FirstShot => '最初の一発をどうぞ。';

  @override
  String get g18YouSank => '敵の船を沈めました！';

  @override
  String get g18Hit => '命中！';

  @override
  String get g18Miss => '外れ。';

  @override
  String g18TheySank(Object event) {
    return '$event こちらの1隻が沈められました。';
  }

  @override
  String get g18Opponent => '相手';

  @override
  String get g18AiEasy => '初級（ランダムに撃つ）';

  @override
  String get g18AiNormal => '普通（命中後は周りを探る）';

  @override
  String get g18AiHard => '上級（船がいそうな所を狙う）';

  @override
  String get g18Shots => '発射数';

  @override
  String get g18Enemy => '敵';

  @override
  String get g18Yours => '自軍';

  @override
  String g18Won(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count発で敵艦隊を全滅',
    );
    return '$_temp0';
  }

  @override
  String get g18Lost => '自軍の艦隊が沈みました';

  @override
  String get g18NewBattle => '新しい海戦';

  @override
  String get g18EnemyWaters => '敵の海域';

  @override
  String get g18TapToFire => 'タップで砲撃';

  @override
  String get g18YourFleet => '自軍の艦隊';

  @override
  String get g18IncomingFire => '敵の砲撃';

  @override
  String get g18HitCell => '命中';

  @override
  String g18HitSunk(Object ship) {
    return '命中、$shipを撃沈';
  }

  @override
  String get g18MissCell => '外れ';

  @override
  String get g18Unknown => '未確認';

  @override
  String get g18Carrier => '空母';

  @override
  String get g18Battleship => '戦艦';

  @override
  String get g18Cruiser => '巡洋艦';

  @override
  String get g18Submarine => '潜水艦';

  @override
  String get g18Destroyer => '駆逐艦';

  @override
  String get g19Objective => '隠された単語を1文字ずつ当てます。';

  @override
  String get g19Rule1 => '文字をタップして推測します。';

  @override
  String get g19Rule2 => '正しい文字は、含まれる場所すべてに表示されます。';

  @override
  String get g19Rule3 => '間違えるたびに、人の絵が1部分ずつ描かれます。';

  @override
  String get g19Rule4 => '6回間違えるとラウンド終了です。';

  @override
  String get g19Tip1 => '母音から始めましょう。どの単語にも必ず1つはあります。';

  @override
  String get g19Tip2 => 'カテゴリは大きなヒントです。候補を絞るのに使いましょう。';

  @override
  String get g19WordLength => '単語の長さ';

  @override
  String get g19AnyLength => '指定なし';

  @override
  String get g19Easy => '初級（8文字以上）';

  @override
  String get g19Medium => '中級（7文字）';

  @override
  String get g19Hard => '上級（6文字以下）';

  @override
  String get g19Lives => 'ライフ';

  @override
  String g19YouGot(Object word) {
    return '「$word」正解です';
  }

  @override
  String g19WordWas(Object word) {
    return '正解は「$word」でした';
  }

  @override
  String get g19NextWord => '次の単語';

  @override
  String g19WordLabel(Object letters) {
    return '単語: $letters';
  }

  @override
  String get g19Blank => '空欄';

  @override
  String get g19NotTried => '未使用';

  @override
  String get g19Correct => '正解';

  @override
  String get g19Wrong => '不正解';

  @override
  String g19WrongGuesses(Object count, Object max) {
    return '間違い $count/$max回';
  }

  @override
  String get g19TopicAnimals => '動物';

  @override
  String get g19TopicFood => '食べ物・飲み物';

  @override
  String get g19TopicPlaces => '場所';

  @override
  String get g19TopicScience => '科学';

  @override
  String get g19TopicSport => 'スポーツ・遊び';

  @override
  String get g19TopicArt => '音楽・美術';

  @override
  String get g19TopicEveryday => '日常';

  @override
  String get g20Objective => '文字の盤面に隠れた単語をすべて見つけます。';

  @override
  String get g20Rule1 => '単語は逆向きや斜めを含むあらゆる方向に並びます。ただし初級では、左から右か上から下のみです。';

  @override
  String get g20Rule2 => 'メニューで初級（10×10）、普通（12×12）、上級（14×14）を選べます。';

  @override
  String get g20Rule3 => '最初の文字から最後の文字までドラッグして単語を取ります。';

  @override
  String get g20Rule4 => '見つけた単語は強調表示され、一覧から消されます。';

  @override
  String get g20Rule5 => 'すべての単語を見つけるとクリアです。';

  @override
  String get g20Tip1 => '珍しい文字から探すと、早く絞り込めます。';

  @override
  String get g20Tip2 => '斜めも確認しましょう。最も見落としやすい方向です。';

  @override
  String g20LevelOption(Object level, Object size, Object count) {
    return '$level（$size×$size、$count語）';
  }

  @override
  String g20LevelOptionForwards(Object level, Object size, Object count) {
    return '$level（$size×$size、$count語、順方向のみ）';
  }

  @override
  String g20Won(Object time) {
    return '$timeで全単語を発見';
  }

  @override
  String g20LetterFound(Object letter) {
    return '$letter、発見済み';
  }

  @override
  String get commonConflict => '重複';

  @override
  String commonDigit(Object digit) {
    return '数字 $digit';
  }

  @override
  String get commonNewBoard => '新しい盤面';

  @override
  String get commonNeeded => '必要';

  @override
  String get commonFilled => '塗り済み';

  @override
  String get commonUndecided => '未定';

  @override
  String get commonCrossed => '×印';

  @override
  String get commonTarget => '目標';

  @override
  String get g22Objective => 'タイルをスライドして1から8の順に並べ、空きを最後にします。';

  @override
  String get g22Rule1 => '空きの隣のタイルをタップすると、空きに移動します。';

  @override
  String get g22Rule2 => '同じ行や列の離れたタイルは、まとめてスライドします。';

  @override
  String get g22Rule3 => 'どの配置も必ず解けます。';

  @override
  String get g22Tip1 => 'まず一番上の行、次に左の列をそろえると、残りは2×2のパズルになります。';

  @override
  String get g22Tip2 => '目標は、最初の配置から解ける最少手数です。';

  @override
  String get g22Perfect => '完璧！最少手数でクリアしました';

  @override
  String g22Solved(num count, Object best) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count手でクリア（最少は$best手）',
    );
    return '$_temp0';
  }

  @override
  String get g22Hint => '空きの隣のタイルをタップします。';

  @override
  String get g22Gap => '空き';

  @override
  String g22Tile(Object value, Object row, Object col) {
    return 'タイル$value、$row行$col列';
  }

  @override
  String get g22InPlace => '正位置';

  @override
  String get g22CanMove => '移動可';

  @override
  String get g23Objective => '白マスに1～9を入れ、各ブロックの合計をヒントに合わせます。';

  @override
  String get g23Rule1 => '斜線の上の数字は、右に続くマスの合計です。';

  @override
  String get g23Rule2 => '斜線の下の数字は、下に続くマスの合計です。';

  @override
  String get g23Rule3 => '同じ連なりの中で数字は重複できません。';

  @override
  String get g23Rule4 => 'マスをタップしてから、数字をタップして入れます。';

  @override
  String get g23Tip1 => '短くて極端な合計が手がかりです。2マスで3なら、1と2しかありません。';

  @override
  String get g23Tip2 => '2つの連なりが交わるマスは条件が2つあります。そこから始めましょう。';

  @override
  String get g23Reveal => '答えを表示';

  @override
  String get g23Boards => '盤面数';

  @override
  String get g23Won => 'すべての合計が合いました';

  @override
  String get g23Block => '黒マス';

  @override
  String g23Clue(Object parts) {
    return 'ヒント: $parts';
  }

  @override
  String g23ClueDown(Object sum) {
    return '下に$sum';
  }

  @override
  String g23ClueAcross(Object sum) {
    return '右に$sum';
  }

  @override
  String get g24Objective => 'どの行と列にも同じ数字が残らないように、マスを塗ります。';

  @override
  String get g24Rule1 => '1回タップで塗り、もう1回で丸囲み、さらにもう1回で解除します。';

  @override
  String get g24Rule2 => '塗ったマス同士は辺で接してはいけません。';

  @override
  String get g24Rule3 => '塗っていないマスは、すべてひとつながりにします。';

  @override
  String get g24Rule4 => '塗る意味があるのは、重複している数字だけです。';

  @override
  String get g24Tip1 => '同じ数字が3つ並んでいたら、真ん中は残ります。';

  @override
  String get g24Tip2 => '丸囲みは自分用のメモです。必ず残ると確定したマスに使いましょう。';

  @override
  String get g24Repeats => '行か列にまだ重複があります。';

  @override
  String get g24Touching => '塗ったマスが接しています。';

  @override
  String get g24NotRepeat => '塗ったマスの中に、重複でない数字があります。';

  @override
  String get g24Split => '白マスが分断されています。';

  @override
  String get g24ShadeOne => '1マス塗る';

  @override
  String get g24Shaded => '黒マス';

  @override
  String get g24Won => 'すべての行と列がきれいです';

  @override
  String get g24Hint => 'マスをタップして塗ります。';

  @override
  String get commonShaded => '黒マス';

  @override
  String get g24CircledState => '丸囲み';

  @override
  String get g25Objective => '各数字がその大きさの島にあり、残りがひとつながりの海になるように塗ります。';

  @override
  String get g25Rule1 => 'タップするたびに、空白 → 海 → 島 → 空白と切り替わります。';

  @override
  String get g25Rule2 => 'どの島にも数字が1つだけあり、島の大きさを表します。';

  @override
  String get g25Rule3 => '島同士は縦横で接しません。';

  @override
  String get g25Rule4 => '海はひとつながりで、2×2の塊はありません。';

  @override
  String get g25Tip1 => '2つの数字の間のマスは海です。両方の島には入れません。';

  @override
  String get g25Tip2 => '1から始めましょう。1の周りはすべて海です。';

  @override
  String get g25Pool => '2×2がすべて海になっています。';

  @override
  String get g25SeaSplit => '海が分断されています。';

  @override
  String get g25BadIsland => '大きさが違う島があります。';

  @override
  String g25Undecided(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '未定のマスが$count個あります。',
    );
    return '$_temp0';
  }

  @override
  String get g25PaintOne => '1マス塗る';

  @override
  String get g25Sea => '海';

  @override
  String get g25Left => '残り';

  @override
  String get g25Won => 'すべての島が正しい大きさです';

  @override
  String g25IslandOf(Object size) {
    return '大きさ$sizeの島';
  }

  @override
  String get g25SeaState => '海';

  @override
  String get g25IslandState => '島';

  @override
  String get g26Objective => '点をつないで1つの輪を描きます。';

  @override
  String get g26Rule1 => '点と点の間をタップすると、なし → 線 → × → なしと切り替わります。';

  @override
  String get g26Rule2 => '数字は、そのマスの4辺のうち輪が通る本数です。';

  @override
  String get g26Rule3 => '輪は枝分かれも交差もしません。';

  @override
  String get g26Rule4 => 'すべての線で1つの輪にします。複数はできません。';

  @override
  String get g26Tip1 => '0は1辺も使いません。最初に4辺すべてに×を付けましょう。';

  @override
  String get g26Tip2 => '×は線と同じくらい役立ちます。辺を除くと残りが絞れます。';

  @override
  String get g26Start => '点と点の間をタップして線を引きます。';

  @override
  String get g26Branch => '3本以上の線が出ている点があります。';

  @override
  String get g26WrongClue => '辺の数が数字と合いません。';

  @override
  String get g26LooseEnd => '線の端が途切れています。';

  @override
  String get g26TwoLoops => '輪が2つ以上あります。';

  @override
  String get g26DrawOne => '線を1本引く';

  @override
  String get g26Lines => '線';

  @override
  String get g26Won => '1つの輪が完成';

  @override
  String g26EdgeAcross(Object row, Object col, Object state) {
    return '$row行$col列からの横の辺、$state';
  }

  @override
  String g26EdgeDown(Object row, Object col, Object state) {
    return '$row行$col列からの縦の辺、$state';
  }

  @override
  String get commonBlank => '空白';

  @override
  String get g26Line => '線';

  @override
  String get g27Objective => '照明同士が照らし合わないように、白マスをすべて照らします。';

  @override
  String get g27Rule1 => '白マスをタップすると、空白 → 照明 → × → 空白と切り替わります。';

  @override
  String get g27Rule2 => '照明は自分のマスと、壁に当たるまでの行と列を照らします。';

  @override
  String get g27Rule3 => '照明は別の照明を照らしてはいけません。';

  @override
  String get g27Rule4 => '数字の壁には、その数だけ照明が接します。';

  @override
  String get g27Tip1 => '0の隣の4マスには置けません。先に×を付けましょう。';

  @override
  String get g27Tip2 => '4は周り全部に置きます。角の3もほぼ確定です。';

  @override
  String get g27SeeEachOther => '2つの照明が照らし合っています。';

  @override
  String get g27WrongClue => '数字の壁に接する照明の数が違います。';

  @override
  String g27Dark(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'まだ暗いマスが$count個あります。',
    );
    return '$_temp0';
  }

  @override
  String get g27PlaceOne => '照明を1つ置く';

  @override
  String get g27Bulbs => '照明';

  @override
  String get g27DarkPill => '暗い';

  @override
  String get g27Won => 'すべてのマスが明るくなりました';

  @override
  String get commonWall => '壁';

  @override
  String g27WallNeeding(Object count) {
    return '数字$countの壁';
  }

  @override
  String get g27Lit => '明るい';

  @override
  String get g27DarkState => '暗い';

  @override
  String get g27Bulb => '照明';

  @override
  String get g28Objective => '行と列の数に合わせて、すべての木の隣にテントを1つ張ります。';

  @override
  String get g28Rule1 => 'マスをタップすると、空白 → テント → 草 → 空白と切り替わります。';

  @override
  String get g28Rule2 => 'テントは上下左右に隣接する木1本と組になります。';

  @override
  String get g28Rule3 => 'テント同士は角でも接してはいけません。';

  @override
  String get g28Rule4 => '数字は、その行や列に置くテントの数です。';

  @override
  String get g28Tip1 => '0の行や列は、すぐに草で埋められます。';

  @override
  String get g28Tip2 => '空いた隣が1つしかない木は、そこがテントになります。';

  @override
  String get g28Touching => '2つのテントが接しています。';

  @override
  String get g28NoPairing => 'テントと木がうまく組になりません。';

  @override
  String get g28WrongCount => '行か列の数が合いません。';

  @override
  String g28Left(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'テントは残り$count張りです。',
    );
    return '$_temp0';
  }

  @override
  String get g28PitchOne => 'テントを1つ張る';

  @override
  String get g28Tents => 'テント';

  @override
  String get g28Trees => '木';

  @override
  String get g28Won => 'すべての木にテントがあります';

  @override
  String g28ColumnNeeds(num count, Object column) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$column列目はテント$count張り',
    );
    return '$_temp0';
  }

  @override
  String g28RowNeeds(num count, Object row) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$row行目はテント$count張り',
    );
    return '$_temp0';
  }

  @override
  String get g28Tree => '木';

  @override
  String get g28Tent => 'テント';

  @override
  String get g28Grass => '草';

  @override
  String get g29Objective => 'すべての行と列がヒントに合うようにマスを塗ります。';

  @override
  String get g29Rule1 => 'マスをタップすると、不明 → 塗り → 削り → 不明と切り替わります。';

  @override
  String get g29Rule2 => 'ヒントは、その列の塗りの連続数を順に示します。';

  @override
  String get g29Rule3 => '連続の間には削りマスが1つ以上あります。';

  @override
  String get g29Rule4 => 'すべての行と列が正しく読めれば、形の完成です。';

  @override
  String get g29Tip1 => 'ヒントが列の長さと同じなら、列全体を塗れます。';

  @override
  String get g29Tip2 => 'マスを削るのは塗るのと同じくらい有効です。連続が区切れます。';

  @override
  String get g29SettleOne => '1マス確定';

  @override
  String get g29Lines => '列数';

  @override
  String get g29Won => '形が正しく読めました';

  @override
  String get g29NewShape => '新しい形';

  @override
  String g29ToMatch(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '未完成の列は残り$count本です。',
    );
    return '$_temp0';
  }

  @override
  String g29ColumnClue(Object column, Object runs) {
    return '$column列目のヒント $runs';
  }

  @override
  String g29RowClue(Object row, Object runs) {
    return '$row行目のヒント $runs';
  }

  @override
  String get g29Zero => 'ゼロ';

  @override
  String get g29FilledState => '塗り';

  @override
  String get g29Carved => '削り';

  @override
  String get g30Objective => '各行と列に各数字が1回ずつ入り、すべてのブロックが目標の値になるように埋めます。';

  @override
  String get g30Rule1 => 'マスをタップしてから、数字をタップして入れます。';

  @override
  String get g30Rule2 => '太線で囲まれた部分がブロックで、目標の値と演算記号が書かれています。';

  @override
  String get g30Rule3 => '引き算と割り算は、どちらの順でもかまいません。';

  @override
  String get g30Rule4 => '数字だけのブロックは、その数字が入ります。';

  @override
  String get g30Tip1 => '1マスのブロックはすぐ埋められます。先に入れましょう。';

  @override
  String get g30Tip2 => '積が大きい2マスのブロックは、候補が少ないことが多いです。';

  @override
  String get g30FillOne => '1マス埋める';

  @override
  String get g30Cages => 'ブロック';

  @override
  String get g30Won => 'すべての計算が合いました';

  @override
  String g30Holds(Object target) {
    return 'このマスは$targetです。';
  }

  @override
  String g30Makes(Object target, Object count) {
    return 'このブロックは$countマスで$targetを作ります。';
  }

  @override
  String g30CageAnchor(Object label) {
    return 'ブロック $label';
  }

  @override
  String get commonCpu => 'CPU';

  @override
  String get commonComputerWins => 'コンピュータの勝ち。';

  @override
  String get commonComputerThinking => 'コンピュータが考え中…';

  @override
  String get commonDraw => '引き分け。';

  @override
  String get commonYourTurnBlack => 'あなたの番です（黒）。';

  @override
  String get commonWinningLine => '勝利ライン';

  @override
  String get commonSelected => '選択中';

  @override
  String get commonCanMoveHere => 'ここに移動できます';

  @override
  String get commonPuzzle => '問題';

  @override
  String get g31Objective => '計算が成り立つように、各文字が表す数字を解き明かします。';

  @override
  String get g31Rule1 => '文字をタップしてから、数字をタップして割り当てます。';

  @override
  String get g31Rule2 => '文字ごとに異なる数字が入ります。';

  @override
  String get g31Rule3 => 'どの単語も0では始まりません。';

  @override
  String get g31Rule4 => '足し算が正しければクリアです。';

  @override
  String get g31Tip1 => '桁が増える答えの先頭の文字は、ほぼ必ず1です。';

  @override
  String get g31Tip2 => '一番右の列から考えましょう。繰り上がりがありません。';

  @override
  String get g31ChoosePuzzle => '問題を選ぶ';

  @override
  String get g31RevealLetter => '1文字を開示';

  @override
  String get g31Letters => '文字数';

  @override
  String g31Solved(Object puzzle) {
    return '$puzzle — クリア';
  }

  @override
  String g31PuzzleLabel(Object puzzle) {
    return '問題: $puzzle';
  }

  @override
  String get g31AssignAll => 'すべての文字に数字を割り当てると答え合わせします。';

  @override
  String g31Correct(Object total) {
    return '$total — 正解';
  }

  @override
  String g31Wrong(Object total, Object target) {
    return '$totalになりますが、正しい答えは$targetです';
  }

  @override
  String g31Letter(Object letter) {
    return '文字 $letter';
  }

  @override
  String get g31Unassigned => '未割り当て';

  @override
  String get g31InUse => '使用中';

  @override
  String get g32Objective => 'すべての行・列・両対角線の合計が同じになるように数字を並べます。';

  @override
  String get g32Rule1 => 'マスをタップしてから、数字をタップして置きます。';

  @override
  String get g32Rule2 => '各数字は1回だけ使います。';

  @override
  String get g32Rule3 => '濃い色のマスは最初から置かれていて、動かせません。';

  @override
  String get g32Rule4 => '盤面にある数字をもう一度置くと、移動します。';

  @override
  String get g32Tip1 => '3×3の中央は、必ず真ん中の数の5です。';

  @override
  String get g32Tip2 => '埋まっていて合計が違う列は赤で表示されます。';

  @override
  String g32LevelOption(Object rows, Object cols, Object total) {
    return '$rows×$cols · 合計$total';
  }

  @override
  String get g32FillOne => '1マス埋める';

  @override
  String get commonPlaced => '配置';

  @override
  String get g32Lines => '列数';

  @override
  String g32Won(Object total) {
    return 'すべての列の合計が$totalです';
  }

  @override
  String g32MustSum(Object total) {
    return 'すべての列の合計を$totalにします。';
  }

  @override
  String get g32Given => '初期値';

  @override
  String get g32LineWrong => '合計が違う';

  @override
  String g32Number(Object number) {
    return '数字 $number';
  }

  @override
  String get g32PlacedState => '配置済み';

  @override
  String get g33Objective => '与えられた入力に対する回路の出力を考えます。';

  @override
  String get g33Rule1 => '毎回、入力ビットが与えられます。ゲートを順にたどります。';

  @override
  String get g33Rule2 => '次に出力を予想して、0か1をタップします。';

  @override
  String get g33Rule3 => '回答すると配線が光り、実際の結果がわかります。';

  @override
  String g33Rule4(Object count) {
    return '連続正解で連勝になります。手作りの回路$count問の後は、毎回新しいランダム回路です。';
  }

  @override
  String get g33Tip1 => '上から下へ、各配線の値を書き出しながら進めましょう。';

  @override
  String get g33Tip2 => 'NANDとNORは、ANDとORの結果を反転したものです。';

  @override
  String get g33ChooseCircuit => '回路を選ぶ';

  @override
  String get g33RandomOption => 'ランダム回路（毎回新しい）';

  @override
  String get g33RandomCircuit => 'ランダム回路';

  @override
  String g33HalfAdder(Object formula) {
    return '半加算器の繰り上がり: $formula';
  }

  @override
  String get g33Majority => '多数決: 2つ以上の入力が1';

  @override
  String g33Correct(Object value) {
    return '正解です。出力は$value';
  }

  @override
  String g33WrongOutput(Object value, Object guess) {
    return '出力は$valueです。$guessではありません';
  }

  @override
  String get g33NextCircuit => '次の回路';

  @override
  String g33Depth(num count, Object depth) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '深さ$depth · ゲート$count個',
    );
    return '$_temp0';
  }

  @override
  String get g33Another => '別の回路';

  @override
  String get g33NewInputs => '同じ回路で新しい入力';

  @override
  String g33Input(Object name, Object value) {
    return '入力$name、$value';
  }

  @override
  String g33Step(Object wire, Object gate, Object inputs) {
    return '$wire: $inputsの$gate';
  }

  @override
  String g33TwoInputs(Object a, Object b) {
    return '$aと$b';
  }

  @override
  String get g33Question => '回路の出力は？';

  @override
  String g33Answer(Object value) {
    return '回答 $value';
  }

  @override
  String get g33HintAnd => '出力が1になるのは、両方の入力が1のときだけです。';

  @override
  String get g33HintOr => '出力は、入力が1つでも1なら1です。';

  @override
  String get g33HintNot => '出力はAの反転です。Bはつながっていません。';

  @override
  String get g33HintXor => '出力は、2つの入力が異なると1です。';

  @override
  String get g33HintNand => '出力が0になるのは、両方の入力が1のときだけです。';

  @override
  String get g33HintAndOr => '最初の2つをANDし、それとCをORします。';

  @override
  String get g33HintAndBOrC => '後ろの2つをORし、それとAをANDします。';

  @override
  String get g33HintNotXor => 'まずAを反転し、その結果とBをXORします。';

  @override
  String get g33HintXorNotC => 'AとBが異なり、Cが0である必要があります。';

  @override
  String get g33HintNor => 'NORは、両方の入力が0のときだけ1です。';

  @override
  String get g33HintHalfAdder => 'Aが1で、BかCのどちらか一方が1である必要があります。';

  @override
  String get g33HintMajority => '3つの入力のうち2つ以上が1なら、出力は1です。';

  @override
  String get g33HintRandom => 'ゲートを1つずつたどり、配線の値を書き出しましょう。';

  @override
  String get g34Objective => '山から物を取り合います。最後の1個を取った人の勝敗は、選んだルールで決まります。';

  @override
  String get g34Rule1 => '自分の番では、1つの山から好きな数を取ります。';

  @override
  String get g34Rule2 => '最低1個は取る必要があります。';

  @override
  String get g34Rule3 => 'コンピュータはニムを完璧に指し、勝ちを逃しません。';

  @override
  String get g34Rule4 => '「最後を取ると勝ち」と「最後を取ると負け」はメニューで切り替えます。';

  @override
  String get g34Tip1 => '全部の山のXORが0の局面は、手番側が不利です。';

  @override
  String get g34Tip2 => '欲張って取らず、釣り合った局面をコンピュータに渡しましょう。';

  @override
  String g34TakeFrom(Object pile) {
    return '山$pileから取ります。';
  }

  @override
  String g34ComputerTook(Object count, Object pile) {
    return 'コンピュータは山$pileから$count個取りました。';
  }

  @override
  String get g34TapPile => '山をタップして取ります。';

  @override
  String get g34ScoringRule => '勝敗ルール';

  @override
  String get g34Left => '残り';

  @override
  String get g34WonBanner => '完璧な相手に勝ちました';

  @override
  String get g34LostNormal => '最後の1個をコンピュータに取られました';

  @override
  String get g34LostMisere => '最後の1個が残されました';

  @override
  String g34Pile(num count, Object pile) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '山$pile、$count個',
    );
    return '$_temp0';
  }

  @override
  String g34Take(Object count) {
    return '$count個取る';
  }

  @override
  String get g34RuleNormal => '最後を取ると勝ち';

  @override
  String get g34RuleNormalDesc => '最後の1個を取れば勝ちです。';

  @override
  String get g34RuleMisere => '最後を取ると負け';

  @override
  String get g34RuleMisereDesc => '最後の1個を取らされた人の負けです。';

  @override
  String get g35Objective => 'コンピュータより多くの四角を完成させます。';

  @override
  String get g35Rule1 => '点と点の間をタップすると、指に近い辺が引かれます。';

  @override
  String get g35Rule2 => '四角の4辺目を引くと自分のものになり、もう一度打てます。';

  @override
  String get g35Rule3 => 'すべての辺が引かれるとゲーム終了です。';

  @override
  String get g35Rule4 => '四角が多い方の勝ちです。';

  @override
  String get g35Tip1 => '3辺目を引かないようにしましょう。四角を相手に渡してしまいます。';

  @override
  String get g35Tip2 => '終盤は、一番短い連なりを渡すと失う四角が最少です。';

  @override
  String get g35YourTurn => 'あなたの番です。点と点の間をタップします。';

  @override
  String g35Level(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '四角$count個ずつで同点',
    );
    return '$_temp0';
  }

  @override
  String g35EdgeAcross(Object row, Object col) {
    return '$row行$col列からの横の辺';
  }

  @override
  String g35EdgeDown(Object row, Object col) {
    return '$row行$col列からの縦の辺';
  }

  @override
  String get g35Drawn => '引き済み';

  @override
  String get g35Open => '未記入';

  @override
  String get g36Objective => 'コンピュータより先に自分の印を並べます。';

  @override
  String get g36Rule1 => 'あなたは×で、常に先手です。';

  @override
  String get g36Rule2 => '空きマスをタップして印を置きます。';

  @override
  String get g36Rule3 => '通常は3つ、五目モードは5×5盤で4つ並べます。';

  @override
  String get g36Rule4 => '縦・横・斜めのいずれに並べてもかまいません。';

  @override
  String get g36Tip1 => '3×3のコンピュータは完璧です。引き分けが最善です。';

  @override
  String get g36Tip2 => '3×3では、最初に中央を取るのが一番強い手です。';

  @override
  String get g36YourTurn => 'あなたの番です（×）。';

  @override
  String get g36Variant => '種類';

  @override
  String get g36WinDrawLoss => '勝分敗';

  @override
  String get g36DrawBanner => 'どちらも並べられませんでした';

  @override
  String get g36Won => '先に並べました';

  @override
  String get g36Lost => 'コンピュータが先に並べました';

  @override
  String get g36Gomoku => '五目 5×5';

  @override
  String get g37Objective => 'コンピュータより先に、自分の石を5つ並べます。';

  @override
  String get g37Rule1 => 'あなたは黒（●）で、常に先手です。';

  @override
  String get g37Rule2 => '交点をタップして石を置きます。';

  @override
  String get g37Rule3 => '5つの並びは、縦・横・斜めのいずれでも有効です。';

  @override
  String get g37Rule4 => '石は取られたり除かれたりしません。';

  @override
  String get g37Tip1 => '両端が空いた3つ並び（活三）は、放置されると止められない4になります。';

  @override
  String get g37Tip2 => '作る列の両端を確認しましょう。両側を塞がれた列は5になりません。';

  @override
  String get g37Tip3 => '「元に戻す」は、自分の手とコンピュータの返し手をまとめて戻します。';

  @override
  String get g37Full => '盤面が埋まりました。引き分けです。';

  @override
  String get g37WinLoss => '勝敗';

  @override
  String get g37DrawBanner => 'どちらも5つ並びませんでした';

  @override
  String get g37Won => '5つ並びました';

  @override
  String get g37Lost => 'コンピュータが先に5つ並べました';

  @override
  String get g37BlackStone => '黒石';

  @override
  String get g37WhiteStone => '白石';

  @override
  String get g38Objective => '終了時にコンピュータより多くの石を残します。';

  @override
  String get g38Rule1 => 'あなたは黒（●）で、常に先手です。';

  @override
  String get g38Rule2 => '置く石と自分の石で、コンピュータの石を挟める場所にしか打てません。';

  @override
  String get g38Rule3 => '挟まれた石は、すべての方向で一度に自分の色になります。';

  @override
  String get g38Rule4 => '打てる場所がないとパスになり、相手がもう一度打ちます。';

  @override
  String get g38Rule5 => 'どちらも打てなくなるとゲーム終了です。';

  @override
  String get g38Tip1 => '角の石は裏返されません。盤上で最も強い場所です。';

  @override
  String get g38Tip2 => '空いた角の隣は避けましょう。たいてい角を取られます。';

  @override
  String get g38Tip3 => '序盤の大量リードは罠です。中盤は石が少ないほど選択肢が増えます。';

  @override
  String g38DrawEach(Object count) {
    return '引き分け（各$count個）。';
  }

  @override
  String g38YouWin(Object you, Object cpu) {
    return '$you対$cpuで勝ちです。';
  }

  @override
  String g38ComputerWins(Object cpu, Object you) {
    return '$cpu対$youでコンピュータの勝ちです。';
  }

  @override
  String get g38Passed => 'コンピュータは打てません。もう一度あなたの番です。';

  @override
  String get g38DrawBanner => '盤面は同数に分かれました';

  @override
  String get g38Won => 'あなたの石が多くなりました';

  @override
  String get g38Lost => 'コンピュータの石が多くなりました';

  @override
  String get g38BlackDisc => '黒石';

  @override
  String get g38WhiteDisc => '白石';

  @override
  String get g38Playable => '着手可';

  @override
  String get g39Objective => 'チェックメイトを強制する手を見つけます。常に白が先手です。';

  @override
  String get g39Rule1 => '自分の駒をタップし、移動先をタップします。';

  @override
  String get g39Rule2 => '合法的に移動できるマスには印が付きます。';

  @override
  String get g39Rule3 => '1手詰めは1手、2手詰めは黒の応手の後にもう1手必要です。';

  @override
  String get g39Rule4 => '用意された答えだけでなく、実際に詰む手はすべて正解です。';

  @override
  String get g39Tip1 => 'まずチェックを探し、キングが受けられないものを考えましょう。';

  @override
  String get g39Tip2 => '逃げ場のないキングは、味方の駒に囲まれて詰まされることがよくあります。';

  @override
  String get g39Tip3 => '答えを見たいときは、表示ボタンで手順を再生できます。';

  @override
  String get g39Solved => 'チェックメイト！お見事。';

  @override
  String get g39FinishIt => 'さあ、仕留めましょう。';

  @override
  String g39Replied(Object move) {
    return '黒は$moveと指しました。仕留めましょう。';
  }

  @override
  String get g39Wrong => 'その手ではありません。もう一度。';

  @override
  String get g39Puzzles => '問題';

  @override
  String g39AllOption(Object count) {
    return 'すべての問題（$count）';
  }

  @override
  String g39MateIn1Option(Object count) {
    return '1手詰め（$count）';
  }

  @override
  String g39MateIn2Option(Object count) {
    return '2手詰め・難しめ（$count）';
  }

  @override
  String get g39Reveal => '解答を表示';

  @override
  String get g39MateIn1 => '1手詰め';

  @override
  String get g39MateIn2 => '2手詰め';

  @override
  String get commonPuzzlePrevious => '前の問題';

  @override
  String get commonPuzzleNext => '次の問題';

  @override
  String g39Title1(Object piece) {
    return '1手詰め — $piece';
  }

  @override
  String g39Title2(Object piece) {
    return '2手詰め — $piece';
  }

  @override
  String g39Hint1(Object piece, Object square) {
    return '鍵の駒: $squareの$piece。その一手ですぐ詰みます。';
  }

  @override
  String g39Hint2(Object piece, Object square) {
    return '鍵の駒: $squareの$piece。これから指せば、黒がどう応じても詰みます。';
  }

  @override
  String get g39King => 'キング';

  @override
  String get g39Queen => 'クイーン';

  @override
  String get g39Rook => 'ルーク';

  @override
  String get g39Bishop => 'ビショップ';

  @override
  String get g39Knight => 'ナイト';

  @override
  String get g39Pawn => 'ポーン';

  @override
  String get g39WhiteKing => '白キング';

  @override
  String get g39WhiteQueen => '白クイーン';

  @override
  String get g39WhiteRook => '白ルーク';

  @override
  String get g39WhiteBishop => '白ビショップ';

  @override
  String get g39WhiteKnight => '白ナイト';

  @override
  String get g39WhitePawn => '白ポーン';

  @override
  String get g39BlackKing => '黒キング';

  @override
  String get g39BlackQueen => '黒クイーン';

  @override
  String get g39BlackRook => '黒ルーク';

  @override
  String get g39BlackBishop => '黒ビショップ';

  @override
  String get g39BlackKnight => '黒ナイト';

  @override
  String get g39BlackPawn => '黒ポーン';

  @override
  String get g40Objective => 'コンピュータの駒をすべて取るか、動けなくします。';

  @override
  String get g40Rule1 => 'あなたは赤で先手、盤の上方向へ進みます。';

  @override
  String get g40Rule2 => '駒は斜めに1マス、濃いマスへ進みます。';

  @override
  String get g40Rule3 => '隣の相手の駒を飛び越えて取ります。';

  @override
  String get g40Rule4 => '取りは強制です。飛べるときは必ず取ります。';

  @override
  String get g40Rule5 => '続けて飛べる場合は、同じ手番で飛び続けます。';

  @override
  String get g40Rule6 => '一番奥の段に達した駒はキングになり、前後に動けます。';

  @override
  String get g40Tip1 => '取りは強制なので、駒を差し出せばコンピュータを望まない場所へ誘えます。';

  @override
  String get g40Tip2 => '自陣の最後列を守れば、相手は成れません。';

  @override
  String get g40Tip3 => '80手の間、取りも通常の駒の移動もなければ引き分けです。';

  @override
  String get g40DrawStatus => '進展がないため引き分けです。';

  @override
  String get g40KeepJumping => '続けて飛ぶ必要があります。';

  @override
  String get g40MustCapture => '必ず取ってください。';

  @override
  String get g40YourTurn => 'あなたの番です（赤）。';

  @override
  String get g40DrawBanner => 'どちらも進展できませんでした';

  @override
  String get g40Won => '盤上の相手駒を全部取りました';

  @override
  String get g40Lost => 'コンピュータに全部取られました';

  @override
  String get g40RedPiece => '赤の駒';

  @override
  String get g40RedKing => '赤のキング';

  @override
  String get g40BlackPiece => '黒の駒';

  @override
  String get g40BlackKing => '黒のキング';

  @override
  String get g40Movable => '移動可';

  @override
  String commonColumn(Object column) {
    return '$column列目';
  }

  @override
  String commonColumnCard(Object column, Object position) {
    return '$column列目の$position枚目';
  }

  @override
  String get commonFaceDown => '裏向き';

  @override
  String commonFoundation(Object suit) {
    return '組札（$suit）';
  }

  @override
  String commonCardName(Object rank, Object suit) {
    return '$suitの$rank';
  }

  @override
  String get commonRankAce => 'A';

  @override
  String get commonRankJack => 'J';

  @override
  String get commonRankQueen => 'Q';

  @override
  String get commonRankKing => 'K';

  @override
  String get commonSuitSpades => 'スペード';

  @override
  String get commonSuitHearts => 'ハート';

  @override
  String get commonSuitDiamonds => 'ダイヤ';

  @override
  String get commonSuitClubs => 'クラブ';

  @override
  String get commonHome => '組札';

  @override
  String get commonNewDeal => '配り直し';

  @override
  String get commonAllFoundations => '4つの組札がすべて完成しました。';

  @override
  String get commonTapDestination => 'カードの移動先をタップしてください。';

  @override
  String get commonHint => 'ヒント';

  @override
  String get commonOpponent => '相手';

  @override
  String commonPlayingLevel(Object level) {
    return '$levelでプレイ中';
  }

  @override
  String get commonNotRecordedHint => 'ヒント使用のため記録されません';

  @override
  String get commonLeft => '残り';

  @override
  String get commonGiven => '初期値';

  @override
  String get commonPlayable => '出せる';

  @override
  String get g41Objective => '同じ牌の組を取って、144枚すべてを消します。';

  @override
  String get g41Rule1 => '上に何も載らず、左右の片側が空いている牌が取れます。';

  @override
  String get g41Rule2 => '同じ種類の取れる牌を2枚タップして取ります。';

  @override
  String get g41Rule3 => '花牌同士、季節牌同士はどれでも組になります。';

  @override
  String get g41Rule4 => '手詰まりになったら、シャッフルで残りの牌を並べ直せます。';

  @override
  String get g41Tip1 => 'どの配牌も全部消せますが、取れる手がすべて正解とは限りません。';

  @override
  String get g41Tip2 => '上と端の牌から取りましょう。多くの牌が開放されます。';

  @override
  String get g41Tip3 => '行き詰まったら元に戻せます。ヒントは、まだ完走できる組を示します。';

  @override
  String get g41Cleared => '全部消しました。';

  @override
  String get g41NoMovesUndo => '取れる組がありません。戻すかシャッフルを。';

  @override
  String get g41NoMovesShuffle => '取れる組がありません。シャッフルして続けましょう。';

  @override
  String g41TilesLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '残り$count枚。',
    );
    return '$_temp0';
  }

  @override
  String get g41Shuffle => 'シャッフル';

  @override
  String get g41Shuffles => '並べ直し';

  @override
  String get g41NoShuffle => 'シャッフルなしでクリア';

  @override
  String g41ClearedShuffles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'シャッフル$count回でクリア',
    );
    return '$_temp0';
  }

  @override
  String g41Tile(Object slot) {
    return '牌$slot';
  }

  @override
  String get g41Free => '取れる';

  @override
  String get g41Blocked => '取れない';

  @override
  String get g41Hinted => 'ヒント';

  @override
  String g41Circles(Object number) {
    return '筒子の$number';
  }

  @override
  String g41Bamboo(Object number) {
    return '索子の$number';
  }

  @override
  String g41Characters(Object number) {
    return '萬子の$number';
  }

  @override
  String get g41WindEast => '東';

  @override
  String get g41WindSouth => '南';

  @override
  String get g41WindWest => '西';

  @override
  String get g41WindNorth => '北';

  @override
  String get g41DragonRed => '中';

  @override
  String get g41DragonGreen => '發';

  @override
  String get g41DragonWhite => '白';

  @override
  String g41Flower(Object number) {
    return '花牌$number';
  }

  @override
  String g41Season(Object number) {
    return '季節牌$number';
  }

  @override
  String get g42Objective => '4つの組札をすべてAからKまで積み上げます。';

  @override
  String get g42Rule1 => 'カードをタップして持ち、移動先をタップします。元に戻すと1手戻せますが、それも1手に数えます。';

  @override
  String get g42Rule2 => '場札では、色が交互になるように小さい順に重ねます。';

  @override
  String get g42Rule3 => '空いた列に置けるのはKだけです。';

  @override
  String get g42Rule4 => '順に並んだカードの束は、まとめて移動できます。';

  @override
  String get g42Rule5 =>
      '山札をタップすると1枚めくります。メニューで「3枚めくり」を選ぶと3枚ずつになり、使えるのは一番上だけです。山札がなくなると繰り返します。';

  @override
  String get g42Tip1 => '裏向きのカードは早めにめくりましょう。埋もれた列はお荷物です。';

  @override
  String get g42Tip2 => '組札に早く送りすぎると、必要なカードが行き場を失います。いつでも戻せます。';

  @override
  String get g42Tip3 => 'すべて表になれば、仕上げを自動で行えます。';

  @override
  String get g42EveryCardUp => '全カードが表です。仕上げましょう。';

  @override
  String g42HomeCount(Object count) {
    return '52枚中$count枚が組札。';
  }

  @override
  String get g42Draw => 'めくり';

  @override
  String get g42DrawOne => '1枚めくり';

  @override
  String get g42DrawThree => '3枚めくり（難しめ）';

  @override
  String get g42Finish => '仕上げる';

  @override
  String get g42StockRecycle => '山札は空、タップで戻す';

  @override
  String g42Stock(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '山札、$count枚',
    );
    return '$_temp0';
  }

  @override
  String get g42Waste => '捨て札';

  @override
  String get g43Objective => '4つの組札をすべてAからKまで積み上げます。';

  @override
  String get g43Rule1 => '最初からすべてのカードが表向きで、隠れた情報はありません。';

  @override
  String get g43Rule2 => '元に戻すと1手戻せますが、それも1手に数えます。';

  @override
  String get g43Rule3 => '場札では、色が交互になるように小さい順に重ねます。';

  @override
  String get g43Rule4 => '空いた列にはどのカードでも置けます。';

  @override
  String get g43Rule5 => 'フリーセルには1枚だけ置けます。';

  @override
  String get g43Rule6 => '束は、フリーセルで1枚ずつ運べる場合にだけ移動できます。';

  @override
  String get g43Tip1 => '移動できる枚数は（空きセル数＋1）で、空き列ごとに×2です。セルを空けておくことが大切です。';

  @override
  String get g43Tip2 => '列を空にする価値は見た目以上です。動かせる枚数が倍になります。';

  @override
  String get g43Tip3 => 'ほぼすべての配札はクリアできます。行き詰まりは運より手順のミスです。';

  @override
  String get g43NoMoves => '打てる手がありません。配り直しましょう。';

  @override
  String g43Holding(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count枚を持っています。移動先をタップしてください。',
    );
    return '$_temp0';
  }

  @override
  String g43CanMove(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '一度に$count枚移動できます。',
    );
    return '$_temp0';
  }

  @override
  String g43FreeCell(Object number) {
    return 'フリーセル$number';
  }

  @override
  String get g44Objective => 'KからAまでの並びを8組作ります。完成した組は場から消えます。';

  @override
  String get g44Rule1 => '1つ大きい数字のカードの上に移動します。7は8の上です。';

  @override
  String get g44Rule2 => '降順の並びは、上に何もなければまとめて動きます。';

  @override
  String get g44Rule3 => '空いた列にはどのカードでも置けます。';

  @override
  String get g44Rule4 => '配ると全列に1枚ずつ追加されます。空き列があると配れません。';

  @override
  String get g44Rule5 => '裏向きのカードは、上がなくなると表になります。';

  @override
  String get g44Tip1 => 'できるだけ列を空けましょう。Kを置けるのはそこだけです。';

  @override
  String get g44Tip2 => '配る前に、各列が新しいカードを受けられるか確認しましょう。使えない配りは立て直しが困難です。';

  @override
  String get g44Tip3 => '最後に配った時点までは何度でも戻せるので、手順を気軽に試せます。';

  @override
  String get g44AllRuns => '8組すべて完成しました。';

  @override
  String get g44HoldingOne => 'カードを持っています。移動先をタップ。';

  @override
  String g44Holding(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count枚を持っています。移動先をタップ。',
    );
    return '$_temp0';
  }

  @override
  String get g44Stuck => '打てる手も戻せる手もありません。';

  @override
  String get g44FillEmpty => '配る前に空き列を埋めてください。';

  @override
  String get g44NoMoves => '打てる手がありません。戻すか配ってください。';

  @override
  String g44DealsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '残り配り$count回',
    );
    return '$_temp0';
  }

  @override
  String g44FaceDownCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '裏向き$count枚。',
    );
    return '$_temp0';
  }

  @override
  String get g44Runs => '完成組';

  @override
  String g44RunsCompleted(Object done, Object total) {
    return '$total組中$done組完成';
  }

  @override
  String g44Deal(Object count) {
    return '配る（$count）';
  }

  @override
  String get g44CanDrop => 'ここに置けます';

  @override
  String get g45Objective => '終了時に、相手より多くの石を自分のストアに集めます。';

  @override
  String get g45Rule1 => '自分の6つの穴から1つをタップして石を取ります。';

  @override
  String get g45Rule2 => '石を反時計回りに1個ずつ置きます。自分のストアには入れますが、相手のストアには入れません。';

  @override
  String get g45Rule3 => '最後の石が自分のストアに入ると、もう一度打てます。';

  @override
  String get g45Rule4 => '自分側の空の穴で終わると、その石と向かいの穴の石を全部取ります。';

  @override
  String get g45Rule5 => '片側の石がなくなると、残りは相手のものになります。';

  @override
  String get g45Tip1 => '連続手番はつながります。石の数がちょうどストアに届く穴を探し、また探しましょう。';

  @override
  String get g45Tip2 => '自分側の空の穴は、取りを狙える仕掛けです。';

  @override
  String get g45Tip3 => '相手の空の穴の向かいに、何が残るかに注意しましょう。';

  @override
  String g45YouWin(Object you, Object opponent) {
    return '$you対$opponentで勝ちです。';
  }

  @override
  String g45OpponentWins(Object opponent, Object you) {
    return '$opponent対$youで相手の勝ちです。';
  }

  @override
  String g45Draw(Object count) {
    return '各$count個で引き分けです。';
  }

  @override
  String get g45Thinking => '相手が考え中…';

  @override
  String g45Captured(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '石を$count個取りました。',
    );
    return '$_temp0';
  }

  @override
  String get g45FreeTurn => 'もう一度打てます。';

  @override
  String get g45OpponentFreeTurn => '相手がもう一度打ちます。';

  @override
  String get g45YourTurn => 'あなたの番です。自分の穴をタップします。';

  @override
  String g45OpponentPit(Object number) {
    return '相手の穴$number';
  }

  @override
  String g45YourPit(Object number) {
    return '自分の穴$number';
  }

  @override
  String g45Stones(num count, Object place) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$place、石$count個',
    );
    return '$_temp0';
  }

  @override
  String get g45YourStore => '自分のストア';

  @override
  String get g45OpponentStore => '相手のストア';

  @override
  String get g46Objective => '塔全体を別の杭に移します。';

  @override
  String get g46Rule1 => '杭をタップして一番上の円盤を持ち、移動先をタップします。';

  @override
  String get g46Rule2 => '一度に動かせるのは1枚だけです。';

  @override
  String get g46Rule3 => '大きい円盤を小さい円盤の上には置けません。';

  @override
  String get g46Rule4 => '残り2本のどちらの杭に移してもクリアです。';

  @override
  String get g46Tip1 => '円盤N枚の最少手数は 2^N − 1 手です。3枚なら7手、6枚なら63手です。';

  @override
  String get g46Tip2 => 'N枚を動かすには、まずN−1枚をどける必要があります。これがパズルの核心です。';

  @override
  String get g46Tip3 => '「元に戻す」は自由で、手数からも引かれます。';

  @override
  String g46SolvedPerfect(Object count) {
    return '$count手でクリア。最少手数です。';
  }

  @override
  String g46SolvedWasted(Object moves, Object wasted) {
    return '$moves手でクリア。$wasted手多いです。';
  }

  @override
  String g46TryDisc(Object disc, Object from, Object to) {
    return '円盤$discを$from → $toへ。';
  }

  @override
  String get g46TapPeg => '杭をタップして置きます。';

  @override
  String g46MovesLeft(Object count) {
    return 'ここからの最少は$count手です。';
  }

  @override
  String get g46BestPossible => '最少手数';

  @override
  String g46PerfectBanner(Object count) {
    return '完璧！$count手';
  }

  @override
  String g46FewestFor(Object count) {
    return '円盤$count枚の最少手数';
  }

  @override
  String g46FewestIs(Object count) {
    return '$count手が最少です';
  }

  @override
  String get g46Discs => '円盤';

  @override
  String g46Peg(Object name) {
    return '杭$name';
  }

  @override
  String g46PegDiscs(Object list) {
    return '円盤 $list';
  }

  @override
  String get g46HintTarget => 'ヒントの移動先';

  @override
  String get g47Objective => '左上の角から右下の星まで歩きます。';

  @override
  String get g47Rule1 => '迷路をスワイプするか、矢印パッドで1マス移動します。';

  @override
  String get g47Rule2 => '壁は通れません。開いた所だけ通れます。';

  @override
  String get g47Rule3 => 'どの迷路も、2つのマスを結ぶ道は1本だけです。';

  @override
  String get g47Rule4 => '戻る歩数も数えるので、道を間違えると2倍の損です。';

  @override
  String get g47Tip1 => 'ヒントは、スタートではなく今いる場所からの最短ルートの次の一歩を示します。';

  @override
  String get g47Tip2 => 'ヒントを使った回はベスト記録になりません。';

  @override
  String get g47Tip3 => '片側の壁に沿って進めば必ず出られますが、最短とは限りません。';

  @override
  String g47SolvedPerfect(Object count) {
    return '$count歩でクリア。最少歩数です。';
  }

  @override
  String g47SolvedOptimal(Object steps, Object optimal) {
    return '$steps歩でクリア。最少は$optimal歩でした。';
  }

  @override
  String get g47RouteShown => 'ルートを表示中です。';

  @override
  String get g47KeepGoing => 'その調子。';

  @override
  String g47TryMoving(Object direction) {
    return '$directionに進んでみましょう。';
  }

  @override
  String g47StepsLeft(Object count) {
    return 'ここからの最少は$count歩です。';
  }

  @override
  String get g47BackToStart => 'スタートに戻る';

  @override
  String get g47Steps => '歩数';

  @override
  String get g47Shortest => '最短';

  @override
  String g47PerfectBanner(Object count) {
    return '完璧なルート！$count歩';
  }

  @override
  String g47SolvedBanner(Object count) {
    return '$count歩でクリア';
  }

  @override
  String g47ShortestWas(Object count) {
    return '最短ルートは$count歩でした';
  }

  @override
  String get g47NewMaze => '新しい迷路';

  @override
  String g47Semantics(Object size, Object row, Object col, Object steps) {
    return '迷路、$size×$size。現在地は$row行$col列。ゴールまで$steps歩。';
  }

  @override
  String get g47Solve => '解く';

  @override
  String g47Move(Object direction) {
    return '$directionへ移動';
  }

  @override
  String get g47Blocked => '通れない';

  @override
  String get g48Objective => '同じ盤面で2つの探索アルゴリズムが最短経路を見つける様子と、その違いを観察します。';

  @override
  String get g48Rule1 => '盤面をドラッグして壁を描き、タップで消せます。';

  @override
  String get g48Rule2 => '緑の角がスタート、赤の角がゴールです。';

  @override
  String get g48Rule3 => '幅優先探索（BFS）は全方向へ均等に広がります。';

  @override
  String get g48Rule4 => 'A*はゴールまでの残り距離を手がかりに、ゴールを目指します。';

  @override
  String get g48Rule5 => 'どちらも必ず最短経路を返します。違いは見つけるまでの作業量です。';

  @override
  String get g48Tip1 => '同じ盤面で両方を実行すると、A*はたいてい半分強のマスしか調べないことがわかります。';

  @override
  String get g48Tip2 => '通路を壁で塞ぐとA*の強みは消えます。推定は直線がほぼ正しい場合にだけ役立ちます。';

  @override
  String get g48Tip3 => 'ランダムな盤面には必ず道があるので、自分で塞がない限り探索は失敗しません。';

  @override
  String get g48Searching => '探索中…';

  @override
  String g48DrawWalls(Object algorithm) {
    return '壁を描いて、$algorithmを実行してください。';
  }

  @override
  String get g48NoRouteRemove => '道がありません。壁を消すか作り直してください。';

  @override
  String get g48NoRoute => 'ゴールへの道がありません。';

  @override
  String g48Fewer(Object algorithm, Object count, Object other) {
    return '$algorithmは$otherより$countマス少なく調べました。';
  }

  @override
  String g48More(Object algorithm, Object count, Object other) {
    return '$algorithmは$otherより$countマス多く調べました。';
  }

  @override
  String get g48Same => '調べたマス数は同じでした。';

  @override
  String g48Found(Object steps, Object cells) {
    return '$cellsマスを調べて、$steps歩の経路を見つけました。';
  }

  @override
  String get g48LookedAt => '調査数';

  @override
  String get g48Route => '経路';

  @override
  String get g48BestAStar => 'A*最高';

  @override
  String g48Run(Object algorithm) {
    return '$algorithmを実行';
  }

  @override
  String get g48Random => 'ランダム';

  @override
  String get g48Clear => '消去';

  @override
  String g48Summary(Object algorithm, Object cells, Object steps) {
    return '$algorithmは$cellsマスを調査、経路$steps歩';
  }

  @override
  String g48Line(Object algorithm, Object cells, Object steps) {
    return '$algorithm: $cellsマス · $steps歩';
  }

  @override
  String g48Grid(Object walls, Object cells) {
    return '盤面、壁$walls個。調査済み$cellsマス。';
  }

  @override
  String get g48NoRouteShown => '経路は未表示です。';

  @override
  String g48RouteOf(Object steps) {
    return '$steps歩の経路。';
  }

  @override
  String get g48BfsDesc => '全方向へ均等に探索します。';

  @override
  String get g48AStarDesc => 'マンハッタン距離でゴールを目指します。';

  @override
  String get g49Objective => '各島の数字どおりに橋をかけ、すべての島をひとつにつなぎます。';

  @override
  String get g49Rule1 => '島をタップし、別の島をタップして橋をかけます。';

  @override
  String get g49Rule2 => '同じ組をもう一度タップすると2本に、さらにもう一度で消えます。';

  @override
  String get g49Rule3 => '橋は縦か横にまっすぐかけます。斜めは不可です。';

  @override
  String get g49Rule4 => '橋は交差したり、島の上を通ったりできません。';

  @override
  String get g49Rule5 => '橋の本数が数字と合うと、その島は完成です。';

  @override
  String get g49Tip1 => '8の島は4方向すべてに2本ずつ必要なので、安心して最初にかけられます。';

  @override
  String get g49Tip2 => '1同士はつなげません。2島だけが孤立してしまいます。';

  @override
  String get g49Tip3 => '数字がすべて合うだけでは不十分です。島は全部ひとつにつながる必要があります。';

  @override
  String get g49Building => '問題を作成中…';

  @override
  String get g49Connected => 'すべての島がつながりました。';

  @override
  String g49NeedsMore(Object count) {
    return '別の島をタップしてください。この島はあと$count本必要です。';
  }

  @override
  String get g49IslandDone => 'この島は完成です。別の所をつなぐには他の島をタップします。';

  @override
  String get g49NotConnected => '数字は合いましたが、島が全部つながっていません。';

  @override
  String g49IslandsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '橋が足りない島が$count個あります。',
    );
    return '$_temp0';
  }

  @override
  String get g49ClearBridges => '橋を全部消す';

  @override
  String g49Island(Object row, Object col, Object needed, Object built) {
    return '$row行$col列の島、必要$needed本、現在$built本';
  }

  @override
  String get g49Done => '完成';

  @override
  String get g50Objective => 'ルールを守りながら、すべての空きマスに0か1を入れます。';

  @override
  String get g50Rule1 => 'マスをタップすると、空白、0、1、空白の順に切り替わります。';

  @override
  String get g50Rule2 => '同じ数字は縦横に3つ連続できません。';

  @override
  String get g50Rule3 => '各行と各列の0と1は同じ数です。';

  @override
  String get g50Rule4 => '同じ並びの行や列は2つあってはいけません。';

  @override
  String get g50Rule5 => '最初の数字は色付きで、変更できません。';

  @override
  String get g50Tip1 => '0 0のような並びは両側が1になります。まずこれを探しましょう。';

  @override
  String get g50Tip2 => '1 _ 1のように同じ数字に挟まれた空きは、もう一方の数字です。';

  @override
  String get g50Tip3 => '行の1がすべてそろったら、残りはすべて0です。';

  @override
  String get g50AllRules => 'すべてのルールを満たしています。';

  @override
  String g50Breaking(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countマスがルール違反です。',
    );
    return '$_temp0';
  }

  @override
  String get g50FullWrong => '全部埋まりましたが、どこかが違います。';

  @override
  String commonCellsLeftToFill(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '残り$countマス。',
    );
    return '$_temp0';
  }

  @override
  String get commonHideMistakes => 'ミスを隠す';

  @override
  String get commonShowMistakes => 'ミスを表示';

  @override
  String get commonClearEntries => '入力を消去';

  @override
  String get commonRevealCell => '1マス開示';

  @override
  String get commonBreaksRule => 'ルール違反';

  @override
  String get g51Objective => '各項目の値がどの家のものかを突き止め、質問に答えます。';

  @override
  String get g51Rule1 => '家は一列に並び、左から1番と数えます。';

  @override
  String get g51Rule2 => '定番は有名な5軒の謎です。初級・中級・上級は、毎回3～5軒の新しい謎が出ます。';

  @override
  String get g51Rule3 => 'どの値もちょうど1軒にあるので、表の同じ行で値は重複しません。';

  @override
  String get g51Rule4 => 'マスをタップすると、その項目の値が順に切り替わります。';

  @override
  String get g51Rule5 => 'ヒントだけで、答えは1通りに決まります。';

  @override
  String get g51Tip1 => '「ノルウェー人は1番目の家に住む」「中央の家は牛乳を飲む」はマスが直接決まります。そこから始めましょう。';

  @override
  String get g51Tip2 => '「隣」は左右どちらでもかまいませんが、「すぐ左」は違います。';

  @override
  String get g51Tip3 => 'ヒント一覧はいつでも見られ、今の表と矛盾するものが強調されます。';

  @override
  String g51Solved(Object question, Object answer) {
    return '$question $answer。';
  }

  @override
  String g51CluesBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count個のヒントと矛盾しています。',
    );
    return '$_temp0';
  }

  @override
  String get g51ValueTwice => '同じ行に同じ値が2回使われています。';

  @override
  String g51CellsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '未確定のマスは残り$count個です。',
    );
    return '$_temp0';
  }

  @override
  String get g51RiddleMenu => '問題';

  @override
  String get g51ClassicOption => '定番（5軒）';

  @override
  String g51SizeOption(Object level, Object houses) {
    return '$level（$houses軒、毎回新規）';
  }

  @override
  String get g51ClearGrid => '表を消す';

  @override
  String get g51StopChecking => 'チェックをやめる';

  @override
  String get g51CheckWork => '答え合わせ';

  @override
  String get g51StartOver => '最初から';

  @override
  String get g51NewRiddle => '新しい謎';

  @override
  String get g51ClassicLine => '定番の謎 · 5軒';

  @override
  String g51SizeLine(Object level, Object houses) {
    return '$levelの謎 · $houses軒';
  }

  @override
  String get g51Grid => '表';

  @override
  String get g51Clues => 'ヒント';

  @override
  String g51ClueLabel(Object number, Object clue) {
    return 'ヒント$number。$clue';
  }

  @override
  String get g51Contradicts => '今の表はこれと矛盾しています。';

  @override
  String g51House(Object number) {
    return '家$number';
  }

  @override
  String g51CellLabel(Object category, Object house) {
    return '$category、家$house';
  }

  @override
  String get g51UsedTwice => '重複使用';

  @override
  String get g51Wrong => '違う';

  @override
  String g51ClueAtHouse(Object who, Object house) {
    return '$whoは$house番の家に住んでいます。';
  }

  @override
  String g51ClueSame(Object a, Object b) {
    return '$aは$bです。';
  }

  @override
  String g51ClueLeftOf(Object a, Object b) {
    return '$aは$bのすぐ左に住んでいます。';
  }

  @override
  String g51ClueNextTo(Object a, Object b) {
    return '$aは$bの隣に住んでいます。';
  }

  @override
  String g51Question(Object who) {
    return '$whoは誰ですか？';
  }

  @override
  String get g51ClassicQuestion => '魚を飼っているのは誰？';

  @override
  String get g51Classic1 => 'イギリス人は赤い家に住んでいます。';

  @override
  String get g51Classic2 => 'スウェーデン人は犬を飼っています。';

  @override
  String get g51Classic3 => 'デンマーク人は紅茶を飲みます。';

  @override
  String get g51Classic4 => '緑の家は白い家のすぐ左です。';

  @override
  String get g51Classic5 => '緑の家の主人はコーヒーを飲みます。';

  @override
  String get g51Classic6 => 'マールボロを吸う人は鳥を飼っています。';

  @override
  String get g51Classic7 => '黄色い家の主人はダンヒルを吸います。';

  @override
  String get g51Classic8 => '中央の家の人は牛乳を飲みます。';

  @override
  String get g51Classic9 => 'ノルウェー人は1番目の家に住んでいます。';

  @override
  String get g51Classic10 => 'ブレンドを吸う人は猫の飼い主の隣です。';

  @override
  String get g51Classic11 => '馬を飼う人はダンヒルを吸う人の隣です。';

  @override
  String get g51Classic12 => 'ブルーマスターを吸う人はビールを飲みます。';

  @override
  String get g51Classic13 => 'ドイツ人はプリンスを吸います。';

  @override
  String get g51Classic14 => 'ノルウェー人は青い家の隣に住んでいます。';

  @override
  String get g51Classic15 => 'ブレンドを吸う人の隣人は水を飲みます。';

  @override
  String get g51CatNationality => '国籍';

  @override
  String get g51CatColour => '色';

  @override
  String get g51CatPet => 'ペット';

  @override
  String get g51CatDrink => '飲み物';

  @override
  String get g51CatHobby => '趣味';

  @override
  String get g51CatSmoke => 'タバコ';

  @override
  String get g51VBrit => 'イギリス人';

  @override
  String get g51VSwede => 'スウェーデン人';

  @override
  String get g51VDane => 'デンマーク人';

  @override
  String get g51VNorwegian => 'ノルウェー人';

  @override
  String get g51VGerman => 'ドイツ人';

  @override
  String get g51VItalian => 'イタリア人';

  @override
  String get g51VRed => '赤';

  @override
  String get g51VGreen => '緑';

  @override
  String get g51VWhite => '白';

  @override
  String get g51VYellow => '黄';

  @override
  String get g51VBlue => '青';

  @override
  String get g51VOrange => 'オレンジ';

  @override
  String get g51VDog => '犬';

  @override
  String get g51VCat => '猫';

  @override
  String get g51VBird => '鳥';

  @override
  String get g51VHorse => '馬';

  @override
  String get g51VFish => '魚';

  @override
  String get g51VRabbit => 'うさぎ';

  @override
  String get g51VTea => '紅茶';

  @override
  String get g51VCoffee => 'コーヒー';

  @override
  String get g51VMilk => '牛乳';

  @override
  String get g51VJuice => 'ジュース';

  @override
  String get g51VWater => '水';

  @override
  String get g51VCocoa => 'ココア';

  @override
  String get g51VBeer => 'ビール';

  @override
  String get g51VChess => 'チェス';

  @override
  String get g51VPainting => '絵画';

  @override
  String get g51VGardening => '園芸';

  @override
  String get g51VCycling => '自転車';

  @override
  String get g51VMusic => '音楽';

  @override
  String get g51VReading => '読書';

  @override
  String get g51PBrit => 'イギリス人';

  @override
  String get g51PSwede => 'スウェーデン人';

  @override
  String get g51PDane => 'デンマーク人';

  @override
  String get g51PNorwegian => 'ノルウェー人';

  @override
  String get g51PGerman => 'ドイツ人';

  @override
  String get g51PItalian => 'イタリア人';

  @override
  String get g51PRed => '赤い家の人';

  @override
  String get g51PGreen => '緑の家の人';

  @override
  String get g51PWhite => '白い家の人';

  @override
  String get g51PYellow => '黄色い家の人';

  @override
  String get g51PBlue => '青い家の人';

  @override
  String get g51POrange => 'オレンジの家の人';

  @override
  String get g51PDog => '犬の飼い主';

  @override
  String get g51PCat => '猫の飼い主';

  @override
  String get g51PBird => '鳥の飼い主';

  @override
  String get g51PHorse => '馬の飼い主';

  @override
  String get g51PFish => '魚の飼い主';

  @override
  String get g51PRabbit => 'うさぎの飼い主';

  @override
  String get g51PTea => '紅茶を飲む人';

  @override
  String get g51PCoffee => 'コーヒーを飲む人';

  @override
  String get g51PMilk => '牛乳を飲む人';

  @override
  String get g51PJuice => 'ジュースを飲む人';

  @override
  String get g51PWater => '水を飲む人';

  @override
  String get g51PCocoa => 'ココアを飲む人';

  @override
  String get g51PChess => 'チェスをする人';

  @override
  String get g51PPainting => '画家';

  @override
  String get g51PGardening => '庭師';

  @override
  String get g51PCycling => '自転車乗り';

  @override
  String get g51PMusic => '音楽家';

  @override
  String get g51PReading => '読書家';

  @override
  String get commonClearCell => 'マスを消す';

  @override
  String get commonPickCellFirst => '先にマスを選んでください';

  @override
  String get commonRepeated => '重複';

  @override
  String commonNumberButton(Object number) {
    return '数字 $number';
  }

  @override
  String commonNumberCell(Object number) {
    return '数字 $number';
  }

  @override
  String get g52Objective => 'すべての行・列・太枠エリアに星を2つずつ置きます。';

  @override
  String get g52Rule1 => 'マスを1回タップで星、もう1回で除外印、さらに1回で消去します。';

  @override
  String get g52Rule2 => '星同士は斜めでも接してはいけません。';

  @override
  String get g52Rule3 => 'どの行・列・エリアにも、星はちょうど2つです。';

  @override
  String get g52Rule4 => '点は自分用のメモで、ルールには影響しません。';

  @override
  String get g52Tip1 => '2行に収まるエリアはその2行を使い切るので、その行の他のマスは除外できます。';

  @override
  String get g52Tip2 => '行に星が2つそろったら、残りを除外しましょう。隣のエリアが決まることが多いです。';

  @override
  String get g52Tip3 => '星は周りの8マスをすべて除外します。盤面で最も強い手がかりです。';

  @override
  String get g52AllStars => 'すべての行・列・エリアに星が2つあります。';

  @override
  String g52StarsBreaking(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count個の星がルール違反です。',
    );
    return '$_temp0';
  }

  @override
  String get g52AllPlacedWrong => '星はすべて置きましたが、どこかが違います。';

  @override
  String g52StarsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '置く星は残り$count個です。',
    );
    return '$_temp0';
  }

  @override
  String get commonClearMarks => '印をすべて消す';

  @override
  String get g52Stars => '星';

  @override
  String g52Summary(num count, Object size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$size×$size、星$count個',
    );
    return '$_temp0';
  }

  @override
  String get g52RevealStar => '星を1つ開示';

  @override
  String g52Region(Object region) {
    return 'エリア$region';
  }

  @override
  String get g52Star => '星';

  @override
  String get g52RuledOut => '除外';

  @override
  String get g53Objective => '各行・列の横の数と水銀の入ったマス数が合うように、温度計を満たします。';

  @override
  String get g53Rule1 => '水銀は丸い球部から上がり、すき間はできません。';

  @override
  String get g53Rule2 => 'マスをタップするとそこまで満たし、もう一度タップするとその手前まで下がります。';

  @override
  String get g53Rule3 => '温度計は空でも、満タンでも、途中でもかまいません。';

  @override
  String get g53Rule4 => '盤面のすべてのマスは、どれか1本の温度計に属します。';

  @override
  String get g53Tip1 => '幅と同じ数の行は全部埋まります。交差する温度計の下側が決まります。';

  @override
  String get g53Tip2 => '0の行は球部もすべて空です。球部が満たせなければ、その先も満たせません。';

  @override
  String get g53Tip3 => '球部から考えましょう。水銀はそのマスに届かないと、その先は満たせません。';

  @override
  String get g53AllMatch => 'すべての行と列が合っています。';

  @override
  String g53TooMuch(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count本の列で水銀が多すぎます。',
    );
    return '$_temp0';
  }

  @override
  String g53NotMatching(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count本の列がまだ合いません。',
    );
    return '$_temp0';
  }

  @override
  String get g53DrainAll => '全部の温度計を空にする';

  @override
  String get g53LinesLeft => '残りの列';

  @override
  String get g53FillOne => '温度計を1本満たす';

  @override
  String g53ColumnClue(Object column, Object needed, Object has) {
    return '$column列目は$needed必要、現在$has';
  }

  @override
  String g53RowClue(Object row, Object needed, Object has) {
    return '$row行目は$needed必要、現在$has';
  }

  @override
  String g53Thermometer(Object number) {
    return '温度計$number';
  }

  @override
  String get g53Bulb => '球部';

  @override
  String get g53Tip => '先端';

  @override
  String get g53Middle => '中間';

  @override
  String get g53Filled => '水銀あり';

  @override
  String get g54Rule2 => '同じ数字は縦横に3つ連続できません。';

  @override
  String get g54Rule5 => '色付きの数字は最初から置かれていて、変更できません。';

  @override
  String get g54Tip1 => '1 1のような並びは両側が0になります。まず探しましょう。';

  @override
  String get g54Tip2 => '0 _ 0のように同じ数字に挟まれた空きは、もう一方の数字です。';

  @override
  String get g54Tip3 => '毎日の問題は全員共通です。解いたら明日まで完了のままです。';

  @override
  String get g54DailyDone => '今日の問題はクリア済みです。明日また新しい問題が出ます。';

  @override
  String get g54Today => '今日';

  @override
  String get g54Daily => '毎日';

  @override
  String get g54Practice => '練習';

  @override
  String g54DailyNumber(Object day) {
    return 'デイリー#$day';
  }

  @override
  String get g55Objective => '端の数字がその方向から見えるビルの数になるように、高さを入れます。';

  @override
  String get g55Rule1 => '各行と列に、1から盤の大きさまでの高さを1回ずつ使います。';

  @override
  String get g55Rule2 => 'ビルは、手前により高いビルがなければ見えます。';

  @override
  String get g55Rule3 => 'マスをタップして高さを選びます。同じ高さをもう一度タップすると消えます。';

  @override
  String get g55Rule4 => '外側の数字は、そこから中を見たときに見えるビルの数です。';

  @override
  String get g55Tip1 => '1のヒントは、一番高いビルがその端にあることを示します。';

  @override
  String get g55Tip2 => 'ヒントが盤の大きさと同じなら、1、2、3…と順に高くなります。';

  @override
  String get g55Tip3 => '4×4で2のヒントなら、端に近い2マスに一番高いビルは入りません。';

  @override
  String get g55AllClues => 'すべてのヒントが合っています。';

  @override
  String get g55HeightRepeated => '行か列に同じ高さがあります。';

  @override
  String g55LinesWrong(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count本の列がヒントと合いません。',
    );
    return '$_temp0';
  }

  @override
  String get g55ChooseHeight => 'そのマスの高さを選んでください。';

  @override
  String g55HeightButton(Object height) {
    return '高さ$height';
  }

  @override
  String g55HeightCell(Object height) {
    return '高さ$height';
  }

  @override
  String g55ClueTop(Object number, Object clue, Object visible) {
    return '上のヒント$number: $clue棟見える、現在$visible';
  }

  @override
  String g55ClueBottom(Object number, Object clue, Object visible) {
    return '下のヒント$number: $clue棟見える、現在$visible';
  }

  @override
  String g55ClueLeft(Object number, Object clue, Object visible) {
    return '左のヒント$number: $clue棟見える、現在$visible';
  }

  @override
  String g55ClueRight(Object number, Object clue, Object visible) {
    return '右のヒント$number: $clue棟見える、現在$visible';
  }

  @override
  String get g55NoMatch => '不一致';

  @override
  String get g56Objective => '各行と列に各値を1回ずつ使い、マス間の不等号がすべて成り立つように埋めます。';

  @override
  String get g56Rule1 => 'N×Nの盤では、各行と列に1からNを1回ずつ使います。';

  @override
  String get g56Rule2 => 'マス間の記号は、小さい方を指します。';

  @override
  String get g56Rule3 => 'マスをタップして値を選びます。同じ値をもう一度タップすると消えます。';

  @override
  String get g56Rule4 => '最初の数字はわずかで、主な手がかりは不等号です。';

  @override
  String get g56Tip1 =>
      '同じ向きの不等号が続くと全体が決まります。5×5で a < b < c < d < e なら 1 2 3 4 5 だけです。';

  @override
  String get g56Tip2 => '不等号の大きい側は1になれず、小さい側はNになれません。';

  @override
  String get g56Tip3 => 'どの記号も必要です。無視できる記号があれば、どこかで間違えています。';

  @override
  String get g56AllSigns => 'すべての不等号が成立しています。';

  @override
  String get g56ValueRepeated => '行か列に同じ値があります。';

  @override
  String g56SignsBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count個の不等号が矛盾しています。',
    );
    return '$_temp0';
  }

  @override
  String get g56ChooseValue => 'そのマスの値を選んでください。';

  @override
  String g56ValueButton(Object value) {
    return '値$value';
  }

  @override
  String g56ValueCell(Object value) {
    return '値$value';
  }

  @override
  String g56Sign(Object row1, Object col1, Object row2, Object col2) {
    return '$row1行$col1列と$row2行$col2列の間の記号: 前者が小さい';
  }

  @override
  String get g56Contradicted => '矛盾';

  @override
  String get g57Objective => '1から順に、次の数字が接するように盤面を埋めます。';

  @override
  String get g57Rule1 => '接するには斜めも含み、隣は最大8マスです。';

  @override
  String get g57Rule2 => 'すべてのマスを1回ずつ使い、各数字は1回だけ現れます。';

  @override
  String get g57Rule3 => 'マスをタップして数字を選びます。同じ数字をもう一度タップすると消えます。';

  @override
  String get g57Rule4 => '最初と最後の数字は必ず示されます。';

  @override
  String get g57Tip1 => '与えられた数字から外へ進めましょう。次の数字は隣にしか置けません。';

  @override
  String get g57Tip2 => '2つの数字の差が小さいときは、間のマスを数えましょう。ぴったりつなぐ必要があります。';

  @override
  String get g57Tip3 => '角のマスは隣が3つだけなので、たいてい鎖はそこを通り抜けます。';

  @override
  String get g57ChainDone => '鎖が最後までつながりました。';

  @override
  String get g57NumberTwice => '同じ数字が2回以上あります。';

  @override
  String g57NotTouching(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '次の数字と接していない数字が$count個あります。',
    );
    return '$_temp0';
  }

  @override
  String get g57ChooseNumber => 'そのマスの数字を選んでください。';

  @override
  String g57LeftNext(num count, Object next) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '残り$countマス。次は$next。',
    );
    return '$_temp0';
  }

  @override
  String get g57AlreadyPlaced => '配置済み';

  @override
  String get g57NextNeeded => '次に必要';

  @override
  String get g57NotTouchingNext => '次の数字と接していない';

  @override
  String get g58Objective => '1から順に、次の数字が隣り合うように盤面を埋めます。';

  @override
  String get g58Rule1 => '隣とは縦横のみです。斜めは含みません。';

  @override
  String get g58Tip1 => '方向は4つだけなので、角のマスの隣は2つです。鎖はそこで必ず曲がります。';

  @override
  String get g58Tip2 => '差が2の数字の間にはマスがちょうど1つあり、両方に接する必要があります。';

  @override
  String get g58Tip3 => '斜めのないヒダトなので、一手一手がぐっと決まりやすくなります。';

  @override
  String get g59Objective => '各行と列に各数字が1回ずつ入り、すべてのブロックが目標の値になるように埋めます。';

  @override
  String get g59Rule1 => 'マスをタップしてから、数字をタップして入れます。';

  @override
  String get g59Rule2 => '太線で囲まれた部分がブロックで、+12や×24のように演算記号が先に書かれています。';

  @override
  String get g59Rule3 => '引き算と割り算は、どちらの順でもかまいません。';

  @override
  String get g59Rule4 => '数字だけのブロックは、その数字が入ります。';

  @override
  String get g59Tip1 => '積が大きい2マスのブロックは、合う組がたいてい1つだけです。';

  @override
  String get g59Tip2 => 'ブロックと埋まりかけた行の交点から始めましょう。ブロックが数字を絞り、行が残りを除きます。';

  @override
  String get g59Tip3 => '計算ナンプレは「計算ブロック」と同じパズルで、記号を先に書くだけです。';

  @override
  String get g60Objective => '各領域に1から大きさまでの数字を入れ、接するマスが同じ数字にならないようにします。';

  @override
  String get g60Rule1 => '3マスの領域には1、2、3が1つずつ入ります。';

  @override
  String get g60Rule2 => '接するには斜めも含み、周りの最大8マスとは同じ数字にできません。';

  @override
  String get g60Rule4 => '最初の数字は太字で、変更できません。';

  @override
  String get g60Tip1 => '小さい領域から始めましょう。2マスの領域は並べ方が2通りだけです。';

  @override
  String get g60Tip2 => '1は周り8マスから1を除くので、隣の領域がすぐ決まることがあります。';

  @override
  String get g60Tip3 => '大きな領域が小さな領域を囲む所は、たいてい小さい方が先に決まります。';

  @override
  String get g60AllRegions => 'すべての領域が正しく埋まりました。';

  @override
  String get g60RepeatedInRegion => '領域内で数字が重複しています。';

  @override
  String g60PairsTouching(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '接するマスが同じ数字の組が$count組あります。',
    );
    return '$_temp0';
  }

  @override
  String g60RegionHolds(Object highest) {
    return 'この領域は1～$highestです。選んでください。';
  }

  @override
  String g60CellsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '残り$countマス。',
    );
    return '$_temp0';
  }

  @override
  String get g60TooLarge => 'この領域には大きすぎます';

  @override
  String g60Region(Object region, Object size) {
    return '領域$region（$sizeマス）';
  }

  @override
  String get g61Objective => '盤面全体を各点を囲む領域に分け、どの領域も点を中心に半回転しても同じ形にします。';

  @override
  String get g61Rule1 => 'すべてのマスは1つの領域に属し、各領域の点は1つだけです。';

  @override
  String get g61Rule2 => '領域は自分の点を中心に180°回転しても変わらない形です。';

  @override
  String get g61Rule3 => '領域はひとつながりにします。角だけで接するマスはつながっていません。';

  @override
  String get g61Rule4 =>
      'マスをタップすると、取れる一番近い銀河に割り当てます。もう一度タップで他の銀河に切り替え、長押しで解除します。';

  @override
  String get g61Tip1 => '1回のタップでマスと対称の位置を同時に取るので、常に対称の組ができます。';

  @override
  String get g61Tip2 => '角や端から始めましょう。端のマスは近くの点にしか属せないため、選択肢は1つのことが多いです。';

  @override
  String get g61Tip3 => 'マスの中央の点は1マスだけでも持てます。辺や角の点は必ず2マス以上か4マス以上を持ちます。';

  @override
  String get g61AllWhole => 'すべての銀河が完成し、対称です。';

  @override
  String g61NotJoined(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'つながっていない銀河が$count個あります。',
    );
    return '$_temp0';
  }

  @override
  String g61NoMirror(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '対称の相手がないマスが$count個あります。',
    );
    return '$_temp0';
  }

  @override
  String get g61AllClaimed => '全マス割り当て済みです。形を確認してください。';

  @override
  String g61LeftClaim(num count, Object galaxy) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '未割り当ては残り$countマス。銀河$galaxyを作成中。',
    );
    return '$_temp0';
  }

  @override
  String get g61ClearClaims => '割り当てを消す';

  @override
  String g61Detail(num count, Object size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$size×$size · 銀河$count個',
    );
    return '$_temp0';
  }

  @override
  String g61Galaxy(Object number) {
    return '銀河$number';
  }

  @override
  String g61GalaxyCell(Object number) {
    return '銀河$number';
  }

  @override
  String get g61Unclaimed => '未割り当て';

  @override
  String get g61Dot => '点';

  @override
  String g61OutOfReach(Object number) {
    return '銀河$numberには届きません';
  }

  @override
  String g61Options(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '候補$count個',
    );
    return '$_temp0';
  }

  @override
  String get g62Objective => 'すべてのマスを白か黒に塗り、各色がひとつながりで、2×2が同じ色にならないようにします。';

  @override
  String get g62Rule1 => 'つながるとは辺で接することです。角だけの接触は含みません。';

  @override
  String get g62Rule2 => 'すべてのマスをどちらかの色にします。空白は残せません。';

  @override
  String get g62Rule3 => 'マスをタップすると、空白、白、黒、空白の順に切り替わります。';

  @override
  String get g62Rule4 => '最初から置かれたマスには印があり、変更できません。';

  @override
  String get g62Tip1 => '一方の色にすると2×2ができるマスを探しましょう。もう一方の色に決まります。';

  @override
  String get g62Tip2 => '色は分断できません。塗ると領域が2つに切れるなら、もう一方の色です。';

  @override
  String get g62Tip3 => '角から始めるのがおすすめです。角と隣の2マスは互いに決まることがよくあります。';

  @override
  String get g62AllWhole => '両方の領域がひとつながりで、2×2もありません。';

  @override
  String g62Blocks(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '同じ色の2×2が$count個あります。',
    );
    return '$_temp0';
  }

  @override
  String get g62LightSplit => '白の領域が分断されています。';

  @override
  String get g62DarkSplit => '黒の領域が分断されています。';

  @override
  String get g62BothSplit => '両方の領域が分断されています。';

  @override
  String g62CellsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '残り$countマスを塗ります。',
    );
    return '$_temp0';
  }

  @override
  String get commonClearColours => '色をすべて消す';

  @override
  String get g62Light => '白';

  @override
  String get g62Dark => '黒';

  @override
  String get g62InBlock => '同じ色の2×2の中';

  @override
  String get g63Objective =>
      'ドミノ一式が表向きに並んでいますが、境目がありません。隣同士のマスを組にして、すべてのドミノを見つけます。';

  @override
  String get g63Rule1 => 'ドミノは辺で接する2マスを占めます。';

  @override
  String get g63Rule2 => '一式の各ドミノは1回だけ現れるので、同じ組は2つできません。';

  @override
  String get g63Rule3 => 'すべてのマスは、ちょうど1枚のドミノに属します。';

  @override
  String get g63Rule4 => 'マスと隣をタップして組にします。組のマスを2回タップすると外れます。';

  @override
  String get g63Tip1 => '盤面に1回しか現れない数字の組から始めましょう。置き場所は1つだけです。';

  @override
  String get g63Tip2 => '下の一覧は残りのドミノを示します。出現が少ない数字は注目です。';

  @override
  String get g63Tip3 => '角のマスは隣が2つだけなので、早めに決まることが多いです。';

  @override
  String get g63AllFound => 'すべてのドミノが揃いました。';

  @override
  String g63UsedTwice(Object dominoes) {
    return '$dominoesを2回以上使っています。';
  }

  @override
  String get g63TapNeighbour => '隣のマスをタップしてください。';

  @override
  String g63StillToFind(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '未発見のドミノは残り$count枚。',
    );
    return '$_temp0';
  }

  @override
  String get g63ClearPairings => '組をすべて消す';

  @override
  String g63Set(Object range) {
    return '$rangeセット';
  }

  @override
  String get g63RevealDomino => 'ドミノを1枚開示';

  @override
  String g63Domino(Object low, Object high) {
    return 'ドミノ $low $high';
  }

  @override
  String get g63ToFind => '未発見';

  @override
  String get g63Found => '発見済み';

  @override
  String get g63Paired => '組あり';

  @override
  String get g63Unpaired => '未組';

  @override
  String get g63Duplicate => 'ドミノ重複';

  @override
  String get g64Objective => '丸を通る1つの輪を描きます。輪は隣のマスを結び、交差せず、全マスを通る必要はありません。';

  @override
  String get g64Rule1 => '白丸: 輪は直進して通り、両隣のマスの少なくとも一方で曲がります。';

  @override
  String get g64Rule2 => '黒丸: 輪は丸で曲がり、両隣のマスではまっすぐ進みます。';

  @override
  String get g64Rule3 => '隣り合うマスの間をタップして、線を引いたり消したりします。';

  @override
  String get g64Rule4 => 'すべての丸を輪が通ります。';

  @override
  String get g64Tip1 => '端の黒丸は曲がる方向が限られるので、そこから始めましょう。';

  @override
  String get g64Tip2 => '隣り合う白丸はどちらも直進するため、輪は2つを通り抜けたすぐ先で曲がります。';

  @override
  String get g64Tip3 => '黒丸は各方向に直線2マスが必要なので、進む方向の端には接せられません。';

  @override
  String get g64AllDone => '1つの輪ですべての丸の条件を満たしました。';

  @override
  String get g64TapBetween => '2マスの間をタップして線を引きます。';

  @override
  String g64Branches(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '線が3本以上あるマスが$count個あります。',
    );
    return '$_temp0';
  }

  @override
  String g64LooseEnds(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '線の端が$count個あります。輪は閉じる必要があります。',
    );
    return '$_temp0';
  }

  @override
  String g64CirclesBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '条件を満たさない丸が$count個あります。',
    );
    return '$_temp0';
  }

  @override
  String g64SegmentsDrawn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '線を$count本引きました。',
    );
    return '$_temp0';
  }

  @override
  String get g64EraseLoop => '輪を消す';

  @override
  String get g64Circles => '丸';

  @override
  String get g64RevealSegment => '線を1本開示';

  @override
  String g64Segment(Object row1, Object col1, Object row2, Object col2) {
    return '$row1行$col1列と$row2行$col2列の間の線';
  }

  @override
  String get g64Drawn => '引き済み';

  @override
  String get g65Objective => '数字の角に接する黒マスがその数になるように塗り、白マスはすべてつなげます。';

  @override
  String get g65Rule1 => '数字はマスではなく角にあり、周りの黒マスの数です。内側は4マス、辺は2マス、隅は1マスです。';

  @override
  String get g65Rule2 => '塗っていないマスが小川で、ひとつながりにします。辺で接する必要があり、角だけは不可です。';

  @override
  String get g65Rule3 => 'マスをタップすると、空白、黒、白、空白の順に切り替わります。';

  @override
  String get g65Rule4 => '白の印は自分用のメモで、小川はその印も含めて判定します。';

  @override
  String get g65Tip1 => '0は周りのマスをすべて決めます。4も同じです。';

  @override
  String get g65Tip2 => '盤の隅の角は1マスだけに接するので、数字がそのままそのマスの答えです。';

  @override
  String get g65Tip3 => '斜めの黒マスに注意しましょう。角だけで接するマスはつながらないので、斜めは小川を分断します。';

  @override
  String get g65AllDone => 'すべての角が合い、小川もつながりました。';

  @override
  String g65CornersBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'もう満たせない角が$count個あります。',
    );
    return '$_temp0';
  }

  @override
  String get g65Split => '小川が分断されています。';

  @override
  String get g65AllDecided => '全マス決定済みです。角を確認してください。';

  @override
  String get g65ClearShading => '塗りをすべて消す';

  @override
  String g65Corner(Object row, Object col, Object value) {
    return '角 $row, $col: $value';
  }

  @override
  String get g65CannotSatisfy => '満たせない';

  @override
  String get g65Clear => '白';

  @override
  String get g65BesideBroken => '満たせない角の隣';

  @override
  String get commonTurn => '回転';

  @override
  String get commonFlip => '反転';

  @override
  String get commonPickPieceFirst => '先にピースを選んでください。';

  @override
  String get commonPieceNoFit => 'そのピースはそこに置けません。';

  @override
  String commonPiece(Object name) {
    return 'ピース $name';
  }

  @override
  String get commonInTray => '手元にあります';

  @override
  String commonOnBoardAt(Object row, Object col) {
    return '盤面の$row行$col列にあります';
  }

  @override
  String commonTurnNumber(Object turn) {
    return '回転 $turn';
  }

  @override
  String commonPiecesPlaced(Object placed, Object total) {
    return '$total個中$placed個のピースを配置しました。';
  }

  @override
  String get g66Objective => '各数字の周りに、数字と同じ大きさの長方形を塗り、塗らない水はひとつながりにします。';

  @override
  String get g66Rule1 => '塗った塊はすべて長方形で、数字を1つだけ含み、面積がその数字です。';

  @override
  String get g66Rule2 => '塗った長方形同士は、角でも接しません。';

  @override
  String get g66Rule3 => '塗っていないマスは、すべて辺でつながります。';

  @override
  String get g66Rule4 => '2×2がすべて水になってはいけません。';

  @override
  String get g66Rule5 => 'マスをタップすると、空白、水、塗り、空白の順に切り替わります。';

  @override
  String get g66Tip1 => '1はそれだけで長方形なので、周りはすべて水です。';

  @override
  String get g66Tip2 => '2×2禁止ルールが鍵です。水の2×2ができそうなら、長方形がそこに伸びる必要があります。';

  @override
  String get g66Tip3 => '端に近い数字は取れる形が減ります。端から1マスの6は2×3だけです。';

  @override
  String get g66AllDone => 'すべての長方形が収まり、水もつながりました。';

  @override
  String g66WaterBlocks(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'すべて水の2×2が$count個あります。',
    );
    return '$_temp0';
  }

  @override
  String get g66NotRectangle => '塗った塊が長方形ではありません。';

  @override
  String get g66WrongNumber => '塗った塊が数字と合いません。';

  @override
  String get g66CornerTouch => '塗った塊が角で接しています。';

  @override
  String get g66WaterSplit => '水が分断されています。';

  @override
  String get g66AllDecided => '全マス決定済みです。長方形を確認してください。';

  @override
  String commonCellsLeftToDecide(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '未定のマスは残り$count個。',
    );
    return '$_temp0';
  }

  @override
  String get g66Water => '水';

  @override
  String get g67Objective => '白マスに黒い三角形を置き、残る白い部分がすべて長方形（まっすぐか45°傾き）になるようにします。';

  @override
  String get g67Rule1 => '三角形はマスを対角線で切った半分です。1マスに最大1つです。';

  @override
  String get g67Rule2 => '黒い壁の数字は、隣接するマスの三角形の数です。';

  @override
  String get g67Rule3 => 'マスの角付近をタップすると、その角に三角形を置きます。同じ角をもう一度タップで消えます。';

  @override
  String get g67Rule4 => 'マスの中央をタップすると、三角形を置かないという点の印が付きます。';

  @override
  String get g67Tip1 => '0の隣のマスは、すべて白のままです。';

  @override
  String get g67Tip2 => '傾いた長方形は縁全体が三角形でできます。最小のひし形は4つです。';

  @override
  String get g67Tip3 => '白い角は尖れません。45°のくさびになりそうなら、近くに誤りがあります。';

  @override
  String get g67AllDone => 'すべての白い部分が長方形です。';

  @override
  String g67NumbersBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'もう満たせない数字が$count個あります。',
    );
    return '$_temp0';
  }

  @override
  String get g67NotRectangle => '長方形になれない白い部分があります。';

  @override
  String get g67TapCorner => 'マスの角をタップして三角形を置きます。';

  @override
  String g67TrianglesPlaced(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '三角形を$count個置きました。',
    );
    return '$_temp0';
  }

  @override
  String get g67ClearTriangles => '三角形をすべて消す';

  @override
  String get g67Triangles => '三角形';

  @override
  String g67WallNumbered(Object number) {
    return '数字$numberの壁';
  }

  @override
  String get g67CannotMeet => '満たせない';

  @override
  String get commonSatisfied => '条件達成';

  @override
  String get g67TriNE => '右上の角に三角形';

  @override
  String get g67TriSE => '右下の角に三角形';

  @override
  String get g67TriSW => '左下の角に三角形';

  @override
  String get g67TriNW => '左上の角に三角形';

  @override
  String get g67Dotted => '点の印';

  @override
  String get g67BreaksRectangle => '長方形を壊す';

  @override
  String get g68Objective => 'ピースを盤面にはめ、できるだけ長くラインを消し続けます。';

  @override
  String get g68Rule1 => '手元のピースを盤面へドラッグします。またはピースをタップしてから、中心を置く場所をタップします。';

  @override
  String get g68Rule2 => '全マス埋まった行や列は、すぐ消えます。';

  @override
  String get g68Rule3 => 'ピースは回転できません。3つすべて置くと次の3つが届きます。';

  @override
  String get g68Rule4 => '残りのピースがどれも置けなくなるとゲーム終了です。';

  @override
  String get g68Rule5 => '置いた1マスは1点。1ラインは10点で、同時消しは高得点です（2本で30点、3本で60点）。';

  @override
  String get g68Tip1 => '大きな3×3の四角と5マスの直線は場所を取るので、空きを残しましょう。';

  @override
  String get g68Tip2 => '行と列を同時に消すと2ラインと数えます。';

  @override
  String get g68NoRoom => 'どのピースも置く場所がありません。';

  @override
  String get g68TapMiddle => 'ピースの中心を置く場所をタップ。';

  @override
  String get g68DragHint => 'ピースをドラッグするか、タップしてからマスをタップ。';

  @override
  String get g68Lines => 'ライン';

  @override
  String get g68NoRoomBanner => '置く場所がありません';

  @override
  String g68FinalScore(num count, Object score) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '最終得点: $score · $countライン',
    );
    return '$_temp0';
  }

  @override
  String get g68Filled => '埋まり';

  @override
  String g68PieceOf(Object number) {
    return '3個中$number個目のピース';
  }

  @override
  String get g68Placed => '配置済み';

  @override
  String g68Squares(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countマス',
    );
    return '$_temp0';
  }

  @override
  String g68Size(Object width, Object height) {
    return '横$width×縦$height';
  }

  @override
  String get g68FitsNowhere => 'どこにも置けません';

  @override
  String get g69Objective =>
      '7つのピース（大三角2、中三角1、小三角2、正方形1、平行四辺形1）で、暗いシルエットをぴったり埋めます。';

  @override
  String get g69Rule1 => '手元のピースを盤面へドラッグするか、タップしてから盤面をタップします。';

  @override
  String get g69Rule2 => '盤上のピースはドラッグで移動し、タップで選択します。';

  @override
  String get g69Rule3 => '盤の下のボタンで、選んだピースを90度回転、裏返し、または手元に戻せます。';

  @override
  String get g69Rule4 => 'ピースは重ねたり、はみ出したりできません。形を埋められればどの並べ方でも正解です。';

  @override
  String get g69Tip1 => '大きな三角2枚を先に置きましょう。形の大部分が決まります。';

  @override
  String get g69Tip2 => '裏返して形が変わるのは平行四辺形だけです。';

  @override
  String get g69Tip3 => '図形は一般的な絵から45°回して描かれるので、定番の正方形は角で立っています。';

  @override
  String get g69Filled => 'シルエットが埋まりました。';

  @override
  String get g69Overlap => 'ピースが重なっています。';

  @override
  String get g69Spill => 'ピースが形からはみ出しています。';

  @override
  String get g69DragHint => 'シルエットにピースをドラッグ。';

  @override
  String get g69BackToTray => '手元に戻す';

  @override
  String g69Board(Object name, Object covered) {
    return '盤面、$nameのシルエット、32区画中$covered区画が埋まっています';
  }

  @override
  String get g69PieceLarge => '大きい三角';

  @override
  String get g69PieceMedium => '中くらいの三角';

  @override
  String get g69PieceSmall => '小さい三角';

  @override
  String get g69PieceSquare => '正方形';

  @override
  String get g69PieceParallelogram => '平行四辺形';

  @override
  String get g69Square => '正方形';

  @override
  String get g69Rectangle => '長方形';

  @override
  String get g69Triangle => '三角形';

  @override
  String get g69Parallelogram => '平行四辺形';

  @override
  String get g69Trapezoid => '台形';

  @override
  String get g69House => '家';

  @override
  String get g69Arrow => '矢印';

  @override
  String get g69Hexagon => '六角形';

  @override
  String get g69Sailboat => 'ヨット';

  @override
  String get g69Tent => 'テント';

  @override
  String get g69Steps => '階段';

  @override
  String get g69Bridge => '橋';

  @override
  String get g69LetterT => 'T字';

  @override
  String get g69Boot => 'ブーツ';

  @override
  String get g69Rocket => 'ロケット';

  @override
  String get g69Hourglass => '砂時計';

  @override
  String get g69Lamp => 'ランプ';

  @override
  String get g69Chevron => '山形';

  @override
  String get g69Signpost => '道しるべ';

  @override
  String get g69Turtle => 'カメ';

  @override
  String get g70Objective => '12個のペントミノを、すき間も重なりもなく長方形に収めます。';

  @override
  String get g70Rule1 => '手元からピースを選び、ボタンで回転や裏返しをして、盤面へドラッグするか中心の位置をタップします。';

  @override
  String get g70Rule2 => '盤上のピースをタップすると取り戻せます。';

  @override
  String get g70Rule3 => 'どの盤もちょうど60マス（5マスのピース12個）です。';

  @override
  String get g70Rule4 => '最初のピースで時計が動きます。盤ごとのベストタイムが残ります。';

  @override
  String get g70Tip1 => '角と端を先に埋めましょう。XとUはそこに置きにくい形です。';

  @override
  String get g70Tip2 => '5の倍数でない閉じた空きは埋められません。完成できなくなるとヒントが教えます。';

  @override
  String get g70Tip3 => '3×20の答えは2通り。6×10は2,339通りあります。';

  @override
  String get g70NoAnswer => 'このままでは完成できません。どれかを外してください。';

  @override
  String get commonHintTimeout => 'ヒントが時間内に見つかりませんでした。もう一度お試しください。';

  @override
  String get g70AllFit => '12個すべて収まりました。';

  @override
  String get g70TurnHint => '回転か反転して、ドラッグするかタップで置きます。';

  @override
  String commonLevelNumber(Object number) {
    return 'レベル $number';
  }

  @override
  String get commonLevelPrevious => '前のレベル';

  @override
  String get commonLevelNext => '次のレベル';

  @override
  String get commonRestartDeal => 'この配札をやり直す';

  @override
  String get commonPar => '規定';

  @override
  String commonParIs(Object par) {
    return '規定手数は$parです。';
  }

  @override
  String commonPerfectPar(Object par) {
    return '完璧なクリアです。規定手数は$parです。';
  }

  @override
  String get commonColorTeal => '青緑';

  @override
  String get commonColorIndigo => '藍';

  @override
  String get commonColorBrown => '茶';

  @override
  String get commonColorSilver => '銀';

  @override
  String get g71Objective => 'すべての試験管が1色になるまで注ぎます。';

  @override
  String get g71Rule1 => '試験管をタップして、注ぎ先をタップします。一番上の色が入る分だけ注がれます。';

  @override
  String get g71Rule2 => '同じ色の上か、空の試験管に注げます。';

  @override
  String get g71Rule3 => '元に戻すと1手戻ります。どの問題も必ず解けます。';

  @override
  String get g71Tip1 => '予備の試験管はできるだけ空にしておきましょう。';

  @override
  String get g71Tip2 => '行き詰まったら、ヒントでまだ解けるか確認できます。';

  @override
  String get g71BallNoFit => 'そのボールはそこに入れられません。';

  @override
  String get g71PourNoFit => 'そこには注げません。';

  @override
  String get g71DeadEnd => 'この状態は解けません。何手か戻してください。';

  @override
  String get g71AllSorted => 'すべて色分けできました。';

  @override
  String get g71NoMoves => '打てる手がありません。戻すかやり直しを。';

  @override
  String get g71TapBallTarget => '一番上のボールの移動先をタップ。';

  @override
  String get g71TapPourTarget => '注ぎ先をタップ。';

  @override
  String get g71TapTube => '試験管をタップし、移す先の試験管をタップします。';

  @override
  String g71SortedIn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count手で仕分け完了',
    );
    return '$_temp0';
  }

  @override
  String g71Tube(Object number, Object count) {
    return '試験管$number/$count';
  }

  @override
  String g71BottomToTop(Object colours) {
    return '下から上: $colours';
  }

  @override
  String get g71Complete => '完成';

  @override
  String get g72Objective => 'すべての試験管が1色になるまで注ぎ、レベルを進めます。';

  @override
  String get g72Rule3 => 'レベルごとに固定の問題です。最初は6色、最後は12色。どれも解けます。';

  @override
  String get g72Tip1 => '早めに1本を1色にそろえると、他の場所が空きます。';

  @override
  String get g72Tip2 => 'ヒントで、まだ解ける状態か確認できます。';

  @override
  String get g73Objective => 'すべての試験管が1色になるまでボールを移します。';

  @override
  String get g73Rule1 => '試験管をタップし、一番上のボールの移動先をタップします。一度に1個です。';

  @override
  String get g73Rule2 => 'ボールは同じ色の上か、空の試験管に置けます。';

  @override
  String get g73Tip1 => '1個ずつ移すと手数がかかります。予備を使う前に順番を考えましょう。';

  @override
  String get g74Objective => 'ペグを飛び越えて、中央の穴に1本だけ残します。';

  @override
  String get g74Rule1 => 'ペグをタップし、上下左右に2つ先の空き穴をタップします。飛び越されたペグは取り除かれます。';

  @override
  String get g74Rule2 => '飛べなくなると終了です。中央に1本が完璧で、残りは少ないほど良い結果です。';

  @override
  String get g74Rule3 => '元に戻すと飛びを1回戻せます。';

  @override
  String get g74Tip1 => '中央より先に、十字の腕を片付けましょう。';

  @override
  String get g74Tip2 => '腕の隅に取り残したペグは、二度と届きません。';

  @override
  String get g74NoJump => 'そのペグは飛べません。';

  @override
  String get g74BadJump => 'ペグは隣を1本飛び越えて空き穴へ移ります。';

  @override
  String get g74DeadEnd => 'この状態は完成できません。何回か戻してください。';

  @override
  String get g74HintTimeout => '時間内にヒントが見つかりません。戻して再挑戦してください。';

  @override
  String get g74Solved => 'ゴールの穴に1本残りました。';

  @override
  String get g74NotOnFinish => '1本になりましたが、ゴールの穴ではありません。';

  @override
  String g74Stuck(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'もう飛べません。ペグが$count本残っています。',
    );
    return '$_temp0';
  }

  @override
  String get g74TapHole => '光っている穴をタップすると飛びます。';

  @override
  String get g74TapPeg => 'ペグをタップしてから、飛び先の穴をタップ。';

  @override
  String get g74Pegs => 'ペグ';

  @override
  String get g74Jumps => 'ジャンプ';

  @override
  String g74LeftCount(Object count) {
    return '残り$count';
  }

  @override
  String get g74SolvedBang => 'クリア！';

  @override
  String g74PegsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '残りペグ$count本',
    );
    return '$_temp0';
  }

  @override
  String get g74LastPegFinish => '最後のペグがゴールの穴にあります。';

  @override
  String get g74UndoTryAnother => '戻して別の手順を試しましょう。';

  @override
  String get g74NextPattern => '次の配置';

  @override
  String get g74PatternPrevious => '前の配置';

  @override
  String get g74PatternNext => '次の配置';

  @override
  String get g74Peg => 'ペグ';

  @override
  String get g74FinishHole => 'ゴールの穴';

  @override
  String get g74CanLand => 'ここに着地できます';

  @override
  String get g75Objective => '各配置を、ひし形の中央に1本だけ残るまで片付けます。';

  @override
  String get g75Rule2 => 'レベルごとに配置が異なります。中央の輪の付いた穴に、最後のペグを残します。';

  @override
  String get g75Rule3 => '元に戻すと飛びを1回戻せます。どの配置も解けます。';

  @override
  String get g75Tip1 => '外側から内側へ。中央から遠いペグほど戻すのに手間がかかります。';

  @override
  String get g75Tip2 => '完成できなくなった状態は、ヒントが教えてくれます。';

  @override
  String get g75Cross => '十字';

  @override
  String get g75LowCross => '低い十字';

  @override
  String get g75LongCross => '長い十字';

  @override
  String get g75Plus => '加号';

  @override
  String get g75Tee => 'T字';

  @override
  String get g75Arrow => '矢印';

  @override
  String get g75Fountain => '噴水';

  @override
  String get g75Ring => '輪';

  @override
  String get g75Pyramid => 'ピラミッド';

  @override
  String get g75Hourglass => '砂時計';

  @override
  String get g75Window => '窓';

  @override
  String get g75Diamond => 'ひし形';

  @override
  String get g75Square => '正方形';

  @override
  String get g76Objective => '他の車をどかして、赤い車が右の出口から出られるようにします。';

  @override
  String get g76Rule1 => '車は自分の列を前後にだけ動きます。';

  @override
  String get g76Rule2 => '車をドラッグするか、タップして列内のマスをタップします。';

  @override
  String get g76Rule3 => '距離に関係なく、1回の移動で1手です。規定はそのレベルの最少手数です。';

  @override
  String get g76Tip1 => '逆算しましょう。赤をふさぐ車を動かすには、何が先に必要ですか？';

  @override
  String get g76Tip2 => 'ヒントは常に最短解の最初の一手を示します。';

  @override
  String get g76CarBlocked => '前がふさがれています。下げるか道を空けてください。';

  @override
  String get g76BlockNoSlide => 'そのブロックはそこへ動かせません。';

  @override
  String get g76WayOut => '出口が開きました！';

  @override
  String get g76LotEmpty => '駐車場が空になりました！';

  @override
  String get g76DragCar => '車を列に沿ってドラッグするか、タップしてマスをタップ。';

  @override
  String get g76DragBlock => 'ブロックを列に沿ってドラッグするか、タップしてマスをタップ。';

  @override
  String get g76TapLane => '列内のマスをタップすると、そこへ移動します。';

  @override
  String g76TapCar(Object count) {
    return '車をタップで前進、またはドラッグ。残り$count台。';
  }

  @override
  String get g76FacingRight => '右向き';

  @override
  String get g76FacingLeft => '左向き';

  @override
  String get g76FacingDown => '下向き';

  @override
  String get g76FacingUp => '上向き';

  @override
  String get g76LyingAcross => '横向き';

  @override
  String get g76StandingUp => '縦向き';

  @override
  String g76Target(Object letter) {
    return '目標の車$letter';
  }

  @override
  String g76Vehicle(Object letter) {
    return '車$letter';
  }

  @override
  String g76FromTo(Object row1, Object col1, Object row2, Object col2) {
    return '$row1行$col1列から$row2行$col2列まで';
  }

  @override
  String get g77Objective => '木のブロックを動かして、赤いブロックを右のすき間から出します。';

  @override
  String get g77Rule1 => '横長のブロックは左右に、縦長のブロックは上下に動きます。';

  @override
  String get g77Rule2 => 'ブロックをドラッグするか、タップして列内のマスをタップします。';

  @override
  String get g77Rule3 => '距離に関係なく、1回の移動で1手です。規定はレベルの最少手数です。';

  @override
  String get g77Tip1 => '赤の邪魔をするブロックを見つけ、何がそれを邪魔するか考えましょう。';

  @override
  String get g77Tip2 => '2手から25手まで、30レベルあります。';

  @override
  String get g78Objective => '駐車場からすべての車を出します。';

  @override
  String get g78Rule1 => '車は、端まで何もなければ前（ヘッドライトの向き）へ出られます。';

  @override
  String get g78Rule2 => '車をタップすると行ける所まで前進し、道が空いていれば出ます。ドラッグで後退や移動ができます。';

  @override
  String get g78Rule3 => '1回の前進かスライドで1手です。規定はレベルの最少手数です。';

  @override
  String get g78Tip1 => '前がふさがれた車は、交差する車を通すために下がる必要があることがあります。';

  @override
  String get g78Tip2 => '空いた列に向いた車は、いつでも先に出せます。';

  @override
  String get g79Objective => '接する辺がすべて合い、外周が平らになるように、ピースを置いて回します。';

  @override
  String get g79Rule1 => 'ピースをタップすると右に90度回ります。';

  @override
  String get g79Rule2 => 'ピースを別のピースにドラッグすると入れ替わります。長押ししてから移動先をタップしても同じです。';

  @override
  String get g79Rule3 => '辺は色と記号が同じなら合います。';

  @override
  String get g79Tip1 => '平らな辺が2つのピースは角、1つは端です。';

  @override
  String get g79Tip2 => 'まず外周を作り、内側へ進みましょう。';

  @override
  String get g79RedCircle => '赤の丸';

  @override
  String get g79BlueTriangle => '青の三角';

  @override
  String get g79YellowSquare => '黄の四角';

  @override
  String get g79GreenDiamond => '緑のひし形';

  @override
  String get g79Flat => '平ら';

  @override
  String get g79AllMatch => 'すべての辺が合いました。';

  @override
  String get g79TapWhere => 'このピースの移動先をタップ。';

  @override
  String g79EdgesWrong(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '合わない辺が$count本あります。',
    );
    return '$_temp0';
  }

  @override
  String g79RoughBorder(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '外周に模様の辺が$count本あります。',
    );
    return '$_temp0';
  }

  @override
  String get g79TapTurn => 'タップで回転、ドラッグで入れ替え。';

  @override
  String get g79HideMismatches => '不一致を隠す';

  @override
  String get g79ShowMismatches => '不一致を表示';

  @override
  String get g79PlacePiece => '1枚置く';

  @override
  String g79PieceEdges(Object north, Object east, Object south, Object west) {
    return '辺は上$north、右$east、下$south、左$west';
  }

  @override
  String get g79PickedUp => '持ち上げ中';

  @override
  String get g80Objective => '鏡を置いて、レーザーがすべての的を通るようにします。';

  @override
  String get g80Rule1 => '空きマスをタップで鏡を置き、もう一度で向きを変え、3回目で外します。';

  @override
  String get g80Rule2 => '各レベルの鏡は、必要な数ちょうどです。';

  @override
  String get g80Rule3 => '壁は光を止めます。灰色の鏡は固定です。的は光を通します。';

  @override
  String get g80Tip1 => '最後の的から光を逆にたどりましょう。';

  @override
  String get g80Tip2 => '固定の鏡を使えば、自分の鏡を節約できます。';

  @override
  String get g80NoMirrors => '鏡がありません。置いた鏡を動かしてください。';

  @override
  String get g80AllLit => 'すべての的が光りました。';

  @override
  String g80TargetsLit(num all, Object lit) {
    String _temp0 = intl.Intl.pluralLogic(
      all,
      locale: localeName,
      other: '$all個中$lit個の的が点灯。',
    );
    return '$_temp0';
  }

  @override
  String get g80Mirrors => '鏡';

  @override
  String get g80Lit => '点灯';

  @override
  String get g80Target => '的';

  @override
  String get g80TargetLit => '点灯中';

  @override
  String get g80YourMirror => '自分の鏡';

  @override
  String get g80FixedMirror => '固定の鏡';

  @override
  String get commonRestartPuzzle => 'この問題をやり直す';

  @override
  String commonRowNumber(Object number) {
    return '$number行目';
  }

  @override
  String get commonColorAmber => '琥珀';

  @override
  String get g81Objective => 'できるだけ少ないレーザーで、箱に隠れた鏡を見つけます。';

  @override
  String get g81Rule1 => '端の口をタップしてレーザーを発射します。入った場所と出た場所に同じ番号が付きます。';

  @override
  String get g81Rule2 => 'マスをタップして鏡の印を付けます。/、\\、なしの順です。';

  @override
  String get g81Rule3 =>
      'すべて見つけたと思ったら「確認」を押します。どのレーザーも本物の箱と同じ出口なら正解です。間違うと5点加算です。';

  @override
  String get g81Tip1 => '入口の真向かいから出たレーザーは、鏡に当たっていません。';

  @override
  String get g81Tip2 => '得点は発射数と失敗した確認の合計で、低いほど良いです。';

  @override
  String get g81Top => '上';

  @override
  String get g81Right => '右';

  @override
  String get g81Bottom => '下';

  @override
  String get g81Left => '左';

  @override
  String get g81AlreadyFired => '発射済みです。もう情報はありません。';

  @override
  String g81NotYet(num count, Object cost) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'まだです。$count本のレーザーが違う出口になります。$cost点加算。',
    );
    return '$_temp0';
  }

  @override
  String get g81FoundThem => '見つけました！';

  @override
  String get g81TapPort => '端の口をタップしてレーザー発射。';

  @override
  String g81MirrorsMarked(Object marked, Object total) {
    return '鏡の印 $marked/$total';
  }

  @override
  String get g81RestartBox => 'この箱をやり直す';

  @override
  String get g81Lasers => '発射数';

  @override
  String g81FoundScore(Object score) {
    return '得点$scoreで発見';
  }

  @override
  String g81LasersCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'レーザー$count本',
    );
    return '$_temp0';
  }

  @override
  String g81WrongChecks(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '確認の失敗$count回',
    );
    return '$_temp0';
  }

  @override
  String get g81NewBox => '新しい箱';

  @override
  String get commonCheck => '確認';

  @override
  String get g81ShowMirror => '鏡を1つ表示';

  @override
  String g81Port(Object side, Object number) {
    return '$sideの口$number';
  }

  @override
  String get g81Fire => '発射';

  @override
  String g81Shot(Object label) {
    return '発射$label';
  }

  @override
  String get g81Mirror => '鏡';

  @override
  String get g81Marked => '印あり';

  @override
  String get g82Objective =>
      '数字を消して、残りが各行・列のヒントの合計になるようにします。行や列に同じ数字が残ってはいけません。';

  @override
  String get g82Rule1 => '数字をタップで消し、もう一度タップで戻します。';

  @override
  String get g82Rule2 => '数字を長押しすると、残すと確定した印の丸が付きます。';

  @override
  String get g82Rule3 => '右のヒントは行、下のヒントは列の目標です。答えは1つだけです。';

  @override
  String get g82Tip1 => '行に同じ数字が2つあれば、少なくとも1つは消します。';

  @override
  String get g82Tip2 => '合計がすでにヒントと同じ行は、全部残します。';

  @override
  String get g82AllMet => 'すべての合計が合い、重複もありません。';

  @override
  String g82Repeats(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '完成した行や列で$count個の数字が重複しています。',
    );
    return '$_temp0';
  }

  @override
  String g82SumsMet(Object met, Object total) {
    return '合計達成 $met/$total';
  }

  @override
  String get g82HideRepeats => '重複を隠す';

  @override
  String get g82ShowRepeats => '重複を表示';

  @override
  String g82Clue(Object what, Object target, Object sum) {
    return '$what、目標$target、現在$sum';
  }

  @override
  String get g82CrossedOut => '消去';

  @override
  String get g82Circled => '丸囲み';

  @override
  String get g82RepeatsLine => '完成した列で重複';

  @override
  String get g83Objective => 'すべての行・列・太枠の領域に各数字が1回ずつ入るように埋めます。';

  @override
  String get g83Rule1 => '領域は不規則な形で太枠で囲まれ、盤の幅と同じ数のマスがあります。';

  @override
  String get g83Rule2 => 'マスをタップして数字をタップします。ルール違反の数字は赤くなります。';

  @override
  String get g83Rule3 => 'どの問題も答えは1つだけです。';

  @override
  String get g83Tip1 => '行や列に張り出した領域は、数字の位置を行の外側の部分に絞れます。';

  @override
  String get g83ClearDigits => '入力を消す';

  @override
  String get g83Empty => '空き';

  @override
  String get g83Dealing => '問題を準備中…';

  @override
  String g83InCage(Object count, Object sum) {
    return '$countマスの枠内、合計$sum';
  }

  @override
  String g83ArrowCircle(Object count) {
    return '$countマスの矢の丸';
  }

  @override
  String get g83OnArrow => '矢の上';

  @override
  String get g84Objective => '各行・列・ブロックに各数字が1回ずつ入り、矢の数字の合計が丸の数字になるように埋めます。';

  @override
  String get g84Rule1 => '矢は丸から始まります。軸のマスの合計が丸の数字です。行・列・ブロックが違えば同じ数字も使えます。';

  @override
  String get g84Tip1 => '丸の数字は、矢のどの1つの数字よりも大きくなります。';

  @override
  String get g84Tip2 => '1～9の盤で2マスの矢なら、丸は1や2にはなりません。';

  @override
  String get g85Objective =>
      '各行・列・ブロックに各数字が1回ずつ入り、点線枠の数字の合計が角の小さな数字になるように埋めます。';

  @override
  String get g85Rule1 => '枠内で数字は重複できません。';

  @override
  String get g85Rule3 => 'どの問題も答えは1つで、数字が1つも与えられないこともあります。';

  @override
  String get g85Tip1 => '各行・列・ブロックの合計は同じです。6×6は21、9×9は45です。';

  @override
  String get g85Tip2 => '合計3の2マス枠は、1と2だけです。';

  @override
  String get g86Objective => 'N×Nの盤にN個のクイーンを、行・列・斜めが重ならないように置き、他の解もすべて探します。';

  @override
  String get g86Rule1 => 'マスをタップしてクイーンを置き、もう一度タップで外します。';

  @override
  String get g86Rule2 => '攻撃し合うクイーンは赤くなります。影のマスは利きの中です。';

  @override
  String get g86Rule3 => '大きさごとに解の数は決まっています。4×4は2、8×8は92。見つけた解はすべて保存されます。';

  @override
  String get g86Tip1 => '行と列に1つずつです。一番上の行から順に置きましょう。';

  @override
  String get g86Tip2 => '隅のクイーンは、斜め1本をまるごとふさぎます。';

  @override
  String get g86HintSolved => 'ヒントで解いたため、コレクションには追加されません。';

  @override
  String get g86FoundBefore => 'この解は発見済みです。盤を消して別の解を探しましょう。';

  @override
  String get g86NoAnswer => 'このままでは解がありません。1つ外してください。';

  @override
  String get g86NoAttack => '攻撃し合うクイーンはありません。';

  @override
  String g86UnderAttack(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count個のクイーンが攻撃されています。',
    );
    return '$_temp0';
  }

  @override
  String g86LeftToPlace(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '置くクイーンは残り$count個。',
    );
    return '$_temp0';
  }

  @override
  String get g86HideAttacked => '利きのマスを隠す';

  @override
  String get g86ShowAttacked => '利きのマスを表示';

  @override
  String get g86Queens => 'クイーン';

  @override
  String get g86NewAnswer => '新しい解を発見！';

  @override
  String g86AllFound(Object total, Object size) {
    return '$size×$sizeの$total通りをすべて発見しました。';
  }

  @override
  String g86FoundOf(Object found, Object total, Object size) {
    return '$size×$sizeで$total通り中$found通り発見。';
  }

  @override
  String get g86FindAnother => '別の解を探す';

  @override
  String get g86Clear => '消去';

  @override
  String get g86Queen => 'クイーン';

  @override
  String get g86UnderAttackState => '攻撃されている';

  @override
  String get g86Attacked => '利き';

  @override
  String get g87Objective => 'ナイトを動かし、盤のすべてのマスに1回ずつ止まります。';

  @override
  String get g87Rule1 => 'マスをタップしてナイトを置いて開始します。5×5では印のマスからしか始められません。';

  @override
  String get g87Rule2 => '次に光るマスをタップします。ナイトは一方向に2マス、直角に1マス動きます。';

  @override
  String get g87Rule3 => '元に戻すと1手戻ります。各マスには訪れた順番が表示されます。';

  @override
  String get g87Tip1 => '出口の少ないマス（角や端）を先に訪れましょう。';

  @override
  String get g87Tip2 => '次の移動先が最も少ないマスへ進むと、ほぼ必ず成功します。';

  @override
  String get g87NoStart => 'そこからは回れません。印のマスを選んでください。';

  @override
  String get g87BadMove => 'ナイトは2マスと1マスの形で、未訪問のマスへ動きます。';

  @override
  String get g87TapMarked => '印のマスをタップして開始。';

  @override
  String get g87NoTourQuick => 'ここからの経路がすぐ見つかりません。戻してみてください。';

  @override
  String get g87NoTourFinish => 'ここからは完走できません。何手か戻してください。';

  @override
  String get g87AllVisited => '全マス制覇！';

  @override
  String get g87TapPlace => 'マスをタップしてナイトを置きます。';

  @override
  String g87StuckAfter(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countマスで行き止まりです。戻して別の道を試しましょう。',
    );
    return '$_temp0';
  }

  @override
  String g87SquaresLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '残り$countマス。',
    );
    return '$_temp0';
  }

  @override
  String get g87Visited => '訪問';

  @override
  String get g87FullTour => '完全制覇！';

  @override
  String g87StuckBanner(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countマスで行き止まり',
    );
    return '$_temp0';
  }

  @override
  String g87AllSquares(Object count) {
    return '全$countマスを1回ずつ訪れました。';
  }

  @override
  String get g87UndoAnother => '戻して別の道を探しましょう。';

  @override
  String g87Knight(Object move) {
    return 'ナイト、$move手目';
  }

  @override
  String g87VisitedOn(Object move) {
    return '$move手目に訪問';
  }

  @override
  String get g87NotVisited => '未訪問';

  @override
  String get g87CanJump => 'ナイトが移動できます';

  @override
  String get g87CanStart => 'ここから開始できます';

  @override
  String get g88Objective => '境界を接する国同士が同じ色にならないように、すべての国を塗ります。';

  @override
  String get g88Rule1 => '下の色を選び、国をタップして塗ります。同じ色でもう一度タップするか、消しゴムで消せます。';

  @override
  String get g88Rule2 => '角だけで接する国は、境界を共有しません。';

  @override
  String get g88Rule3 => '点の付いた国は最初から塗られていて変更できません。答えは1通りになります。';

  @override
  String get g88Rule4 => '同じ色の国の境界は赤くなります。';

  @override
  String get g88Tip1 => '隣国がすでに3色の国を探しましょう。4色目に決まります。';

  @override
  String get g88Tip2 => '色ごとに固有の印があるので、色が見えなくても区別できます。';

  @override
  String g88ColouredIn(Object time) {
    return '塗り終わり $time';
  }

  @override
  String g88Countries(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countか国',
    );
    return '$_temp0';
  }

  @override
  String get g88NewMap => '新しい地図';

  @override
  String get g88AllColoured => 'すべての国を塗りました！';

  @override
  String g88Clashes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '隣と同じ色の国が$countか国あります。',
    );
    return '$_temp0';
  }

  @override
  String get g88PickColour => '色を選んでから、国をタップ。';

  @override
  String g88Paint(Object colour) {
    return '$colourで塗る';
  }

  @override
  String get g88Eraser => '消しゴム';

  @override
  String g88Country(Object number) {
    return '国$number';
  }

  @override
  String get g88Uncoloured => '未着色';

  @override
  String g88Borders(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countか国と接する',
    );
    return '$_temp0';
  }

  @override
  String get g88Clash => '隣と同じ色';

  @override
  String get g89Objective => 'ペンを離さず、すべての線を1回ずつなぞります。';

  @override
  String get g89Rule1 => '点に触れてペンを置き、線に沿ってドラッグします。または輪の付いた点を順にタップします。';

  @override
  String get g89Rule2 => '線は1回だけ引けます。元に戻すと最後の線が消えます。';

  @override
  String get g89Rule3 => '残りの線を引ききれなくなると、すぐにお知らせします。';

  @override
  String get g89Tip1 => '点ごとの線の数を数えましょう。奇数の点が2つあれば、片方から始めるともう一方で終わります。';

  @override
  String get g89Tip2 => '未完の線へ戻る唯一の道になる線は、渡らないようにしましょう。';

  @override
  String get g89AllDrawn => 'すべての線を引きました！';

  @override
  String get g89TouchDot => '点に触れてペンを置きます。';

  @override
  String get g89Stuck => 'この点から引く線がありません。戻しましょう。';

  @override
  String get g89CannotFinish => '残りの線は引ききれません。戻しましょう。';

  @override
  String g89LinesLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '残り$count本。',
    );
    return '$_temp0';
  }

  @override
  String get g89RestartDrawing => 'この図をやり直す';

  @override
  String get g89Lines => '線';

  @override
  String g89DrawnIn(Object time) {
    return '書き終わり $time';
  }

  @override
  String get g89NewDrawing => '新しい図';

  @override
  String g89LinesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count本',
    );
    return '$_temp0';
  }

  @override
  String commonDot(Object number) {
    return '点 $number';
  }

  @override
  String g89LinesLeftOf(num total, Object left) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '残り$left/$total本',
    );
    return '$_temp0';
  }

  @override
  String get g89PenHere => 'ペンの位置';

  @override
  String get g89CanDraw => 'ここへ引けます';

  @override
  String get g90Objective => '山札がなくなるまで、できるだけ速くトリプルを見つけます。';

  @override
  String get g90Rule1 => 'どのカードにも、印の数、色、形、塗り方の4つの特徴があります。';

  @override
  String get g90Rule2 => '各特徴が3枚とも同じか、3枚とも違えばトリプルです。';

  @override
  String get g90Rule3 => '3枚をタップします。トリプルなら入れ替わり、違えば、合わない特徴をお知らせします。';

  @override
  String get g90Rule4 => '場にトリプルがないと、3枚追加されます。';

  @override
  String get g90Tip1 => 'どの2枚にも、完成させる1枚がちょうど1つあります。2枚を選び、3枚目を考えて探しましょう。';

  @override
  String get g90Tip2 => 'ヒントはトリプルの2枚を選びますが、タイムは記録されません。';

  @override
  String g90Circles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '丸$count個',
    );
    return '$_temp0';
  }

  @override
  String g90Triangles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '三角$count個',
    );
    return '$_temp0';
  }

  @override
  String g90Squares(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '四角$count個',
    );
    return '$_temp0';
  }

  @override
  String get g90Blue => '青';

  @override
  String get g90Amber => '琥珀色';

  @override
  String get g90Pink => 'ピンク';

  @override
  String get g90Solid => '塗りつぶし';

  @override
  String get g90Striped => '縞模様';

  @override
  String get g90Outlined => '輪郭のみ';

  @override
  String get g90FeatCount => '数';

  @override
  String get g90FeatColour => '色';

  @override
  String get g90FeatShape => '形';

  @override
  String get g90FeatFill => '塗り方';

  @override
  String g90NotTriple(Object features) {
    return 'トリプルではありません。全部同じでも全部違うでもない特徴: $features';
  }

  @override
  String get g90Triple => 'トリプル！';

  @override
  String get g90CardsAdded => '場にトリプルがないので、3枚追加しました。';

  @override
  String get g90HintPicked => 'トリプルの2枚を選びました。3枚目を探してください。';

  @override
  String g90DeckCleared(Object time) {
    return '山札クリア $time';
  }

  @override
  String g90TriplesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count組',
    );
    return '$_temp0';
  }

  @override
  String g90MissesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ミス$count回',
    );
    return '$_temp0';
  }

  @override
  String g90DeckLine(Object deck, Object misses) {
    return '山札: $deck  ·  ミス: $misses';
  }

  @override
  String get g90TapThree => 'トリプルになる3枚をタップ。';

  @override
  String g90Card(Object number) {
    return 'カード$number';
  }

  @override
  String get commonPicked => '選択済み';

  @override
  String get g93Objective => '5つの数の規則を見抜き、6番目の数を答えます。';

  @override
  String get g93Rule1 => 'キーパッドで答えを入力して「確認」を押します。挑戦は2回です。';

  @override
  String get g93Rule2 => 'どの問題も、ゲームが知る50種類の数列の中で答えは1つだけです。規則は後で表示されます。';

  @override
  String get g93Rule3 =>
      '連続正解で連勝になります。不正解、ギブアップ、スキップで途切れます。ヒント後の正解は連勝を保ちますが増えません。';

  @override
  String get g93Tip1 => '数の差を見ましょう。差が変化するなら、差の差を見ます。';

  @override
  String get g93Tip2 => '急に大きくなるなら、前の数で割ってみましょう。';

  @override
  String get g93Tip3 => 'ヒントは差を表示します。';

  @override
  String g93NotValue(Object value) {
    return '$valueではありません。あと1回。';
  }

  @override
  String get g93Tries => '回答数';

  @override
  String g93SeqLabel(Object terms) {
    return '数列 $terms、次は？';
  }

  @override
  String g93YourAnswer(Object answer) {
    return 'あなたの答え $answer';
  }

  @override
  String g93Gaps(Object gaps) {
    return '差: $gaps';
  }

  @override
  String get g93NextSequence => '次の数列';

  @override
  String get g93GiveUp => '降参';

  @override
  String get g93RightHint => '正解（ヒントあり）。';

  @override
  String g93AnswerIs(Object answer) {
    return '答えは$answerです。';
  }

  @override
  String g93SeqAdd(Object a) {
    return '毎回$aを足します。';
  }

  @override
  String g93SeqTakeAway(Object a) {
    return '毎回$aを引きます。';
  }

  @override
  String get g93SeqDoubleEach => '毎回2倍します。';

  @override
  String get g93SeqTriple => '毎回3倍します。';

  @override
  String get g93SeqTimesTen => '毎回10倍します。';

  @override
  String get g93SeqHalve => '毎回半分にします。';

  @override
  String get g93SeqSquares => '平方数: n × n。';

  @override
  String g93SeqTwoSteps(Object a, Object b) {
    return '$aと$bを交互に足します。';
  }

  @override
  String get g93SeqEachTwice => '各数を2回ずつ、順に増えます。';

  @override
  String get g93SeqTriangles => '三角数: 足す数が1ずつ増えます。';

  @override
  String get g93SeqCubes => '立方数: n × n × n。';

  @override
  String get g93SeqAddTwoBefore => '直前の2つの数を足します。';

  @override
  String get g93SeqTimesFour => '毎回4倍します。';

  @override
  String get g93SeqTimesFive => '毎回5倍します。';

  @override
  String g93SeqStepGrowsOne(Object a, Object b, Object c) {
    return '$a、$b、$cを足し、増分は1ずつ増えます。';
  }

  @override
  String g93SeqStepGrowsMore(Object a, Object b, Object c, Object k) {
    return '$a、$b、$cを足し、増分は$kずつ増えます。';
  }

  @override
  String g93SeqSquaresPlus(Object a) {
    return '平方数に$aを足した数。';
  }

  @override
  String get g93SeqSquaresMinusOne => '平方数から1を引いた数。';

  @override
  String g93SeqDoubleAdd(Object a) {
    return '2倍して$aを足します。';
  }

  @override
  String g93SeqDoubleTakeAway(Object a) {
    return '2倍して$aを引きます。';
  }

  @override
  String g93SeqTripleTakeAway(Object a) {
    return '3倍して$aを引きます。';
  }

  @override
  String get g93SeqPrimes => '素数。';

  @override
  String get g93SeqOblong => 'n × (n + 1): 1 × 2、2 × 3、3 × 4…と続きます。';

  @override
  String g93SeqStepDoubles(Object a, Object b, Object c) {
    return '$a、$b、$cを足し、増分は倍になります。';
  }

  @override
  String get g93SeqOddSquares => '奇数の平方。';

  @override
  String get g93SeqSquaresDown => '平方数を大きい順に。';

  @override
  String g93SeqUpDown(Object a, Object b) {
    return '$aを足し、$bを引くのを交互に。';
  }

  @override
  String g93SeqTwoSequences(Object a, Object b) {
    return '2つの数列が交互: 一方は$a、他方は$bずつ足します。';
  }

  @override
  String get g93SeqPowersMinusOne => '2、4、8、16…より1小さい数。';

  @override
  String g93SeqDoubleAddTurn(Object a) {
    return '2倍と$aを足すのを交互に。';
  }

  @override
  String get g93SeqTimesOneMore => '2倍、3倍、4倍…と掛けていきます。';

  @override
  String get g93SeqAddThreeBefore => '直前の3つの数を足します。';

  @override
  String get g93SeqDoubleAddBefore => '直前の数の2倍に、その前の数を足します。';

  @override
  String get g93SeqStepsSquares => '1、4、9、16を足します。平方数です。';

  @override
  String get g93SeqStepsPrimes => '2、3、5、7を足します。素数です。';

  @override
  String get g93SeqTetrahedral => '三角数1、3、6、10…を順に足します。';

  @override
  String get g93SeqCubesPlusOne => '立方数に1を足した数。';

  @override
  String get g93SeqCentredSquares => '4、8、12を足し、増分は4ずつ増えます。';

  @override
  String get g93SeqPowersPlusN => '2ⁿ + n: 2の累乗にその順番を足します。';

  @override
  String get g93SeqCollatz => '偶数は半分に、奇数は3倍して1を足します。';

  @override
  String get g93SeqAddDigits => 'その数の各桁の数字を足します。';

  @override
  String g93SeqOneMoreDigit(Object a) {
    return '末尾に$aをもう1つ書き足します。';
  }

  @override
  String get g93SeqNextDigit => '末尾に次の数字を書き足します。';

  @override
  String get g93SeqTimesMinusTwo => '毎回−2を掛けます。';

  @override
  String g93SeqTakeAwayMore(Object a, Object b, Object c) {
    return '$a、$b、$cを引き、引く数は1ずつ増えます。';
  }

  @override
  String get g93SeqDivideThree => '毎回3で割ります。';

  @override
  String get g93SeqTimesTwoThree => '2倍と3倍を交互に掛けます。';

  @override
  String get g93SeqPrimeSquares => '素数の平方。';

  @override
  String get g93SeqSumBefore => '各数は、それより前の全部の数の合計です。';

  @override
  String g93SeqAddDouble(Object a) {
    return '$aを足すのと2倍を交互に行います。';
  }

  @override
  String get commonOpAdd => '足す';

  @override
  String get commonOpSubtract => '引く';

  @override
  String get commonOpMultiply => '掛ける';

  @override
  String get commonOpDivide => '割る';

  @override
  String commonPlace(Object number) {
    return '$numberを置く';
  }

  @override
  String get commonUsed => '使用済み';

  @override
  String commonMadeFrom(Object expression) {
    return '$expressionで作成';
  }

  @override
  String get commonRound => '回戦';

  @override
  String commonPoints(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count点',
    );
    return '$_temp0';
  }

  @override
  String get commonNextRound => '次のラウンド';

  @override
  String get commonRight => '正解！';

  @override
  String get commonMinus => 'マイナス';

  @override
  String get commonLives => 'ライフ';

  @override
  String get commonOutOfLives => 'ライフ切れ';

  @override
  String commonRightCount(Object count) {
    return '$count問正解';
  }

  @override
  String get commonNewRun => '最初から';

  @override
  String get commonYourPick => 'あなたの選択';

  @override
  String commonSecondsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count秒',
    );
    return '$_temp0';
  }

  @override
  String get g91Objective => '4つの数字を1回ずつ使い、+ − × ÷で24を作ります。';

  @override
  String get g91Rule1 => '数字、演算記号、もう1つの数字の順にタップすると、2つが計算結果になり、2番目の位置に入ります。';

  @override
  String get g91Rule2 => '数字が1つになるまで続けます。それが24なら勝ちです。';

  @override
  String get g91Rule3 => '割り算は正確に計算し、8/3のような分数も残ります。';

  @override
  String get g91Rule4 => '元に戻すと1段階戻ります。どの問題も作れます。';

  @override
  String get g91Rule5 => '続けて解くと連勝になります。ヒント、答え表示、スキップで途切れます。';

  @override
  String get g91Tip1 => '2つで24になる組（3と8、4と6、2と12）を探し、残りで片方を作りましょう。';

  @override
  String get g91Tip2 => '難問は途中で分数が必要か、解がとても少ない問題です。';

  @override
  String get g91DivZero => '0では割れません。';

  @override
  String g91NotTwentyFour(Object value) {
    return '$valueになりました。24ではないので戻してやり直しましょう。';
  }

  @override
  String get g91NoLonger => 'これではもう24を作れません。戻してください。';

  @override
  String g91NextStep(Object step) {
    return '次の一手: $step';
  }

  @override
  String g91WithHelp(Object expression) {
    return '$expression（ヒントあり）';
  }

  @override
  String get g91NextDeal => '次の問題';

  @override
  String get g91OneAnswer => '解の例';

  @override
  String get g91TapNumber => '数字をタップ。';

  @override
  String get g91NowOperation => '次は演算記号か、別の数字を。';

  @override
  String get g91NowSecond => '2つ目の数字をタップ。';

  @override
  String get g91Answer => '答え';

  @override
  String get g92Objective => '6つの数を+ − × ÷で組み合わせ、できるだけ目標に近づけます。';

  @override
  String get g92Rule2 => '各段階の結果は0より大きい整数にします。全部の数を使わなくてもかまいません。';

  @override
  String get g92Rule3 => '目標ぴったりでラウンド終了です。そうでなければ「完了」を押すと、一番近い数が採用されます。';

  @override
  String get g92Rule4 => 'ぴったりは10点、差が5以内は7点、10以内は5点。1ゲームは5ラウンドで、どの目標も必ず作れます。';

  @override
  String get g92Tip1 => '大きい数で目標の近くまで行き、小さい数で差を調整しましょう。';

  @override
  String get g92Tip2 => '小さい数を掛けてから、別の数を足し引きするのが定番です。';

  @override
  String get g92SubOrder => '大きい数から小さい数を引きます。結果は0より大きくします。';

  @override
  String get g92NotExact => '割り切れません。';

  @override
  String g92Exact(Object expression, Object target) {
    return 'ぴったり！$expression = $target。+10';
  }

  @override
  String g92ClosestPts(Object value, Object off, Object points) {
    return '最接近: $value、差$off。+$points';
  }

  @override
  String g92OneWay(Object answer, Object target) {
    return '解の一例: $answer = $target';
  }

  @override
  String g92RoundsDetail(Object scores, Object max) {
    return '各回: $scores（満点$max）';
  }

  @override
  String get g92Dealing => '準備中…';

  @override
  String g92TargetLabel(Object target) {
    return '目標 $target';
  }

  @override
  String g92ClosestSoFar(Object value, Object off) {
    return 'これまでの最接近: $value（差$off）。';
  }

  @override
  String g92DonePoints(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '完了（$count点）',
    );
    return '$_temp0';
  }

  @override
  String get g94Objective => '5つの中から仲間はずれを1つ見つけます。';

  @override
  String get g94Rule1 => '4つには、形、色、数の種類、言葉のグループなどの共通点があります。残る1つをタップします。';

  @override
  String get g94Rule2 => 'どのラウンドも答えは1つで、選んだ後に理由が表示されます。';

  @override
  String get g94Rule3 => '1回の挑戦は100ラウンド、ライフは3つです。間違えるとライフが減ります。';

  @override
  String get g94Rule4 => '進むほど難しくなり、形の違いが増え、数の規則は細かくなり、言葉は似たグループから出ます。';

  @override
  String get g94Tip1 => '形なら、形・色・塗り方・大きさを順に確認しましょう。';

  @override
  String get g94Tip2 => '数なら、偶数と奇数、倍数、平方数、素数を試しましょう。';

  @override
  String g94AllRounds(Object count) {
    return '全$countラウンド達成！';
  }

  @override
  String g94OutOfLivesAt(Object round) {
    return '$roundラウンドでライフ切れ';
  }

  @override
  String g94RoundOf(Object round, Object total) {
    return '$totalラウンド中$round: 仲間はずれはどれ？';
  }

  @override
  String get g94TapOdd => '仲間はずれをタップ。';

  @override
  String g94RightReason(Object reason) {
    return '正解！$reason';
  }

  @override
  String g94WrongReason(Object reason) {
    return 'それではありません。$reason';
  }

  @override
  String g94Item(Object number) {
    return '項目$number';
  }

  @override
  String get g94TheOdd => '仲間はずれ';

  @override
  String get g95Objective => '点の上に描かれる模様を見て、同じように描きます。';

  @override
  String get g95Rule1 => '模様は線ごとに描かれ、その後隠れます。';

  @override
  String get g95Rule2 => '1回のスワイプか、点を順にタップして描きます。未使用の点を通る線は、スマホのロックと同じく点も含みます。';

  @override
  String get g95Rule3 => '指を離すと判定します。模様は4点から始まり、2回正解するごとに1点増え、最大9点です。';

  @override
  String get g95Rule4 => 'ライフは3つ。間違えると1つ減り、正しい模様が表示されます。';

  @override
  String get g95Tip1 => '形を言葉にしましょう。「下、横、斜め上」のように。';

  @override
  String get g95Tip2 => '始点に注目しましょう。最初の点には輪が付きます。';

  @override
  String get g95Watch => '見てね…';

  @override
  String g95DrawNow(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '描いてください（$count点）。',
    );
    return '$_temp0';
  }

  @override
  String g95DotsOf(Object drawn, Object total) {
    return '$total点中$drawn点。';
  }

  @override
  String get g95NotQuite => '惜しい！正しい模様は緑です。';

  @override
  String get g95ClearDrawing => '描いた線を消す';

  @override
  String g95PatternsRight(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count個の模様に正解',
    );
    return '$_temp0';
  }

  @override
  String g95DotPattern(Object count) {
    return '$count点の模様';
  }

  @override
  String get g95NextPattern => '次の模様';

  @override
  String g95Drawn(Object order) {
    return '$order番目に描画';
  }

  @override
  String g95PatternOrder(Object order) {
    return '模様の$order番目';
  }

  @override
  String get g96Objective => '裏返さずに回しただけの形を選びます。';

  @override
  String get g96Rule1 => '正解は、90°、180°、270°回した形です。他は鏡像か、1マスずれた形です。';

  @override
  String g96Rule2(Object seconds) {
    return '各ラウンドは$seconds秒。正解は10点に残り秒数が加算されます。';
  }

  @override
  String g96Rule3(Object rounds) {
    return '1回の挑戦は$roundsラウンドで、形はだんだん大きくなります。';
  }

  @override
  String get g96Tip1 => '形の端を1つ決め、輪郭を追いましょう。';

  @override
  String get g96Tip2 => '鏡像は回しても一致しません。出っ張りがどちら側にあるかを見ましょう。';

  @override
  String get g96QuarterCw => '時計回りに90°';

  @override
  String get g96HalfTurn => '180°回転';

  @override
  String get g96QuarterCcw => '反時計回りに90°';

  @override
  String g96TimeUp(Object option, Object turn) {
    return '時間切れ！選択肢$optionが$turnでした。';
  }

  @override
  String g96RightTurn(Object turn, Object points) {
    return '正解（$turn）。+$points';
  }

  @override
  String g96NotThat(Object option, Object turn) {
    return '違います。選択肢$optionが$turnでした。';
  }

  @override
  String g96RightOf(Object right, Object total) {
    return '$total問中$right問正解';
  }

  @override
  String g96Shape(Object shape) {
    return '形: $shape';
  }

  @override
  String get g96Which => '回しただけ（反転なし）はどれ？';

  @override
  String g96TimeLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '残り$count秒',
    );
    return '$_temp0';
  }

  @override
  String g96Option(Object number) {
    return '選択肢$number';
  }

  @override
  String get g96TheTurned => '回転した形';

  @override
  String get g97Objective => '単語そのものではなく、印字された色の名前をタップします。';

  @override
  String get g97Rule1 => '赤いインクの「青」なら、「赤」をタップします。';

  @override
  String get g97Rule2 => '単語と色が同じこともあるので、単語を避けるだけではだめです。';

  @override
  String g97Rule3(Object seconds, Object penalty) {
    return '制限時間は$seconds秒。間違えるたびに$penalty秒減り、連続正解が途切れます。';
  }

  @override
  String get g97Rule4 => '最後に自分のストループ効果（単語と色が違うとき、どれだけ遅れたか）がわかります。';

  @override
  String get g97Tip1 => '文字ではなく色を見ましょう。少し目をぼかすと効果的です。';

  @override
  String get g97Tip2 => '正確さが大切です。ミスは慎重に答えるより時間を失います。';

  @override
  String g97Summary(num mistakes, Object streak) {
    String _temp0 = intl.Intl.pluralLogic(
      mistakes,
      locale: localeName,
      other: 'ミス$mistakes回、最高連続$streak。',
    );
    return '$_temp0';
  }

  @override
  String g97Slowed(Object ms) {
    return '不一致の単語で$ms ms遅くなりました';
  }

  @override
  String g97Faster(Object ms) {
    return '不一致の単語で$ms ms速くなりました';
  }

  @override
  String g97Effect(Object effect, Object summary) {
    return '$effect。$summary';
  }

  @override
  String g97SecondsShort(Object count) {
    return '$count秒';
  }

  @override
  String get g97NameInk => '単語ではなく\nインクの色を答える';

  @override
  String g97WordInInk(Object word, Object ink) {
    return '単語「$word」、インクの色: $ink';
  }

  @override
  String g97RightStreak(Object streak) {
    return '正解。連続$streak';
  }

  @override
  String g97WrongPenalty(Object penalty) {
    return '不正解。−$penalty秒';
  }

  @override
  String get g98Objective => 'パネルが緑になったらすぐタップします。';

  @override
  String get g98Rule1 => 'パネルをタップして開始します。暗い間は待ちます。待ち時間はランダムです。';

  @override
  String get g98Rule2 => '緑になったら、できるだけ速くタップします。';

  @override
  String g98Rule3(Object ms) {
    return '緑の前、または$ms ms以内（人の反応より速いので勘）のタップはフライングで、そのラウンドをやり直します。';
  }

  @override
  String get g98Rule4 => '10ラウンドの平均が得点です。';

  @override
  String get g98Tip1 => '指をパネルのすぐ上に構えましょう。';

  @override
  String get g98Tip2 => '指ではなくパネルを見ましょう。';

  @override
  String get g98TapToStart => 'タップで開始';

  @override
  String g98RoundsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countラウンド',
    );
    return '$_temp0';
  }

  @override
  String get g98Tap => 'タップ！';

  @override
  String get g98WaitGreen => '緑を待って…';

  @override
  String g98RoundOf(Object round, Object total) {
    return '$total回中$round回目';
  }

  @override
  String get g98TooSoon => '早すぎ！';

  @override
  String g98TryAgain(Object round) {
    return 'タップして$round回目をやり直す';
  }

  @override
  String g98Ms(Object ms) {
    return '$ms ms';
  }

  @override
  String g98TapForRound(Object round) {
    return 'タップで$round回目';
  }

  @override
  String g98AverageOf(Object count) {
    return '$count回の平均';
  }

  @override
  String get g98AvgMs => '平均ms';

  @override
  String get g98BestMs => '最速ms';

  @override
  String g98AverageMs(Object ms) {
    return '平均 $ms ms';
  }

  @override
  String g98FastSlow(Object fastest, Object slowest) {
    return '最速$fastest ms、最遅$slowest ms';
  }

  @override
  String g98FalseStarts(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'フライング$count回',
    );
    return '$_temp0';
  }

  @override
  String get g100Objective => '穴に落とさず、玉をゴールまで転がします。';

  @override
  String get g100Rule1 => 'スワイプ、矢印ボタン、矢印キーで盤を傾けます。玉は壁に当たるまで転がります。';

  @override
  String get g100Rule2 => 'ゴールの上を通ると玉が落ち、レベルクリアです。';

  @override
  String get g100Rule3 => '穴の上を通っても落ち、スタートに戻ります。';

  @override
  String g100Rule4(Object levels) {
    return '各レベルには、最少手数の規定が表示されます。クリアすると次が開きます。全$levelsレベルです。';
  }

  @override
  String get g100Tip1 => '逆から考えましょう。どの壁なら、ゴールの線上で玉を止められますか？';

  @override
  String get g100Tip2 => 'ヒントは、現在地から最短ルートの最初の一手を示します。';

  @override
  String get g100IntoHole => '穴に落ちました。スタートに戻ります。';

  @override
  String g100LevelIn(num moves, Object level) {
    String _temp0 = intl.Intl.pluralLogic(
      moves,
      locale: localeName,
      other: 'レベル$levelを$moves手でクリア',
    );
    return '$_temp0';
  }

  @override
  String get g100ThatIsPar => '規定どおり！';

  @override
  String g100LevelInfo(Object level, Object total, Object size) {
    return 'レベル$level/$total · $size×$size';
  }

  @override
  String g100Holes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '穴$count個',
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
    return '玉は$ballRow行$ballCol列、ゴールは$goalRow行$goalCol列';
  }

  @override
  String g100Try(Object direction) {
    return '$directionを試しましょう。';
  }

  @override
  String get g100Swipe => 'スワイプで盤を傾けます。';

  @override
  String g100Tilt(Object direction) {
    return '$directionに傾ける';
  }

  @override
  String get g94OthersCircles => 'ほかは全部、丸です。';

  @override
  String get g94OthersTriangles => 'ほかは全部、三角です。';

  @override
  String get g94OthersSquares => 'ほかは全部、四角です。';

  @override
  String get g94OthersPentagons => 'ほかは全部、五角形です。';

  @override
  String get g94OthersStars => 'ほかは全部、星です。';

  @override
  String get g94OthersBlue => 'ほかは全部、青です。';

  @override
  String get g94OthersAmber => 'ほかは全部、琥珀色です。';

  @override
  String get g94OthersGreen => 'ほかは全部、緑です。';

  @override
  String get g94OthersRed => 'ほかは全部、赤です。';

  @override
  String get g94OthersSolid => 'ほかは全部、塗りつぶしです。';

  @override
  String get g94OthersOutlined => 'ほかは全部、輪郭のみです。';

  @override
  String get g94OthersLarge => 'ほかは全部、大きいです。';

  @override
  String get g94OthersSmall => 'ほかは全部、小さいです。';

  @override
  String get g94OthersEven => 'ほかは全部、偶数です。';

  @override
  String get g94OthersOdd => 'ほかは全部、奇数です。';

  @override
  String g94OthersMultiple(Object n) {
    return 'ほかは全部、$nの倍数です。';
  }

  @override
  String get g94OthersTwoDigit => 'ほかは全部、2桁の数です。';

  @override
  String get g94OthersSquareNumbers => 'ほかは全部、平方数です。';

  @override
  String get g94OthersPrime => 'ほかは全部、素数です。';

  @override
  String g94OthersDigitSum(Object n) {
    return 'ほかは全部、各桁の和が$nの数です。';
  }

  @override
  String g94WordsFruits(Object word) {
    return 'ほかは全部果物です。$wordは違います。';
  }

  @override
  String g94WordsVegetables(Object word) {
    return 'ほかは全部野菜です。$wordは違います。';
  }

  @override
  String g94WordsColours(Object word) {
    return 'ほかは全部色です。$wordは違います。';
  }

  @override
  String g94WordsMammals(Object word) {
    return 'ほかは全部哺乳類です。$wordは違います。';
  }

  @override
  String g94WordsBirds(Object word) {
    return 'ほかは全部鳥です。$wordは違います。';
  }

  @override
  String g94WordsFish(Object word) {
    return 'ほかは全部魚です。$wordは違います。';
  }

  @override
  String g94WordsPlanets(Object word) {
    return 'ほかは全部惑星です。$wordは違います。';
  }

  @override
  String g94WordsMetals(Object word) {
    return 'ほかは全部金属です。$wordは違います。';
  }

  @override
  String g94WordsInstruments(Object word) {
    return 'ほかは全部楽器です。$wordは違います。';
  }

  @override
  String g94WordsDays(Object word) {
    return 'ほかは全部曜日です。$wordは違います。';
  }

  @override
  String g94WordsMonths(Object word) {
    return 'ほかは全部月の名前です。$wordは違います。';
  }

  @override
  String g94WordsBody(Object word) {
    return 'ほかは全部体の部分です。$wordは違います。';
  }

  @override
  String g94WordsFurniture(Object word) {
    return 'ほかは全部家具です。$wordは違います。';
  }

  @override
  String g94WordsTools(Object word) {
    return 'ほかは全部道具です。$wordは違います。';
  }

  @override
  String g94WordsVehicles(Object word) {
    return 'ほかは全部乗り物です。$wordは違います。';
  }

  @override
  String g94WordsTrees(Object word) {
    return 'ほかは全部木です。$wordは違います。';
  }

  @override
  String g94WordsSports(Object word) {
    return 'ほかは全部スポーツです。$wordは違います。';
  }

  @override
  String g94WordsWeather(Object word) {
    return 'ほかは全部天気の言葉です。$wordは違います。';
  }

  @override
  String g94ShapeDescription(
    Object size,
    Object fill,
    Object colour,
    Object shape,
  ) {
    return '$size$fill$colour$shape';
  }

  @override
  String get g94Circle => '丸';

  @override
  String get g94Triangle => '三角';

  @override
  String get g94Square => '四角';

  @override
  String get g94Pentagon => '五角形';

  @override
  String get g94Star => '星';

  @override
  String get g94DescBlue => '青の';

  @override
  String get g94DescAmber => '琥珀色の';

  @override
  String get g94DescGreen => '緑の';

  @override
  String get g94DescRed => '赤の';

  @override
  String get g94DescSolid => '塗りつぶしの';

  @override
  String get g94DescOutlined => '輪郭だけの';

  @override
  String get g94DescLarge => '大きい';

  @override
  String get g94DescSmall => '小さい';

  @override
  String get g99Objective => 'ことわざの各文字が別の文字に置き換えられています。対応を解き明かします。';

  @override
  String get g99Rule1 => '各文字は別の1文字を表し、全体で同じ対応です。自分自身を表すことはありません。';

  @override
  String get g99Rule2 => '問題の文字をタップし、表していると思う文字をタップします。同じ文字はまとめて変わります。';

  @override
  String get g99Rule3 => '緑の文字はヒントで変更できません。2回使った文字は赤くなります。';

  @override
  String get g99Rule4 => 'ヒントなしで解くと、ベストタイムが記録されます。';

  @override
  String get g99Tip1 => '1文字の単語はAかIです。3文字で最も多いのはTHEです。';

  @override
  String get g99Tip2 => '最もよく出る文字は、たいていE、T、Aです。';

  @override
  String get g99ClearLetters => '入力した文字を消す';

  @override
  String g99CrackedIn(Object time) {
    return '解読タイム $time';
  }

  @override
  String get g99NewCipher => '新しい暗号';

  @override
  String get g99AllPlacedWrong => 'すべて入力しましたが、間違いがあります。';

  @override
  String get g99RedTwice => '赤い文字は、2つの文字に使われています。';

  @override
  String get g99TapLetter => '問題の文字をタップ。';

  @override
  String g99PickFor(Object letter) {
    return '$letterが表す文字を選んでください。';
  }

  @override
  String g99Cipher(Object letter) {
    return '暗号 $letter';
  }

  @override
  String g99Reads(Object letter) {
    return '読み $letter';
  }

  @override
  String get g99Unknown => '不明';

  @override
  String get g99Clue => 'ヒント';

  @override
  String get g99UsedTwice => '重複使用';

  @override
  String get g21Objective => 'ヨコとタテの答えがカギに合うように、白マスをすべて埋めます。';

  @override
  String get g21Rule1 => 'マスをタップして選び、もう一度タップでヨコとタテが切り替わります。';

  @override
  String get g21Rule2 => '下のキーボードで入力します。';

  @override
  String get g21Rule3 => '強調表示されたカギが、今解いている問題です。';

  @override
  String get g21Rule4 => 'チェックすると、間違った文字が赤くなります。';

  @override
  String get g21Tip1 => '確実な答えから埋めましょう。交差する文字が残りを助けます。';

  @override
  String get g21Tip2 => '確かな交差文字があれば、ほとんどの候補を除けます。';

  @override
  String get g21ChoosePuzzle => '問題を選ぶ';

  @override
  String get g21CheckLetters => '文字をチェック';

  @override
  String get g21RevealAnswer => 'この答えを表示';

  @override
  String g21PuzzleComplete(Object name) {
    return '「$name」クリア';
  }

  @override
  String get g21Across => 'ヨコ';

  @override
  String get g21Down => 'タテ';

  @override
  String g21ClueLine(Object number, Object direction, Object clue) {
    return '$number $direction — $clue';
  }

  @override
  String get g21Blocked => '黒マス';

  @override
  String g21ClueNumber(Object number) {
    return 'カギ$number';
  }

  @override
  String get g21Wrong => '間違い';

  @override
  String g21Key(Object letter) {
    return 'キー $letter';
  }

  @override
  String get settingsRate => 'Gamezを評価';

  @override
  String get settingsRateSubtitle => 'ストアで評価やレビューを投稿します。';

  @override
  String get storeCouldNotOpen => '現在ストアのページを開けません。';

  @override
  String get updateTitle => 'アップデートがあります';

  @override
  String get updateBody => 'Gamezの新しいバージョンが公開されました。得点と進行状況はそのまま残ります。';

  @override
  String get updateNow => '今すぐ更新';

  @override
  String get updateLater => 'あとで';

  @override
  String get updateRequiredTitle => 'アップデートが必要です';

  @override
  String get updateRequiredBody =>
      'このバージョンのGamezはサポートを終了しました。続けて遊ぶには更新してください。得点と進行状況はそのまま残ります。';
}
