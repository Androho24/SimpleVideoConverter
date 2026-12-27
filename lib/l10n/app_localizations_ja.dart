// ignore_for_file: text_direction_code_point_in_literal, text_direction_code_point_in_comment

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get qualityLabel => '画質';

  @override
  String get quality2160pHigh => '2160p 高画質';

  @override
  String get quality2160pMedium => '2160p 中画質';

  @override
  String get quality2160pLow => '2160p 低画質';

  @override
  String get quality2160pVeryLow => '2160p 非常に低画質';

  @override
  String get quality1440pHigh => '1440p 高画質';

  @override
  String get quality1440pMedium => '1440p 中画質';

  @override
  String get quality1440pLow => '1440p 低画質';

  @override
  String get quality1440pVeryLow => '1440p 非常に低画質';

  @override
  String get quality1080pHigh => '1080p 高画質';

  @override
  String get quality1080pMedium => '1080p 中画質';

  @override
  String get quality1080pLow => '1080p 低画質';

  @override
  String get quality1080pVeryLow => '1080p 非常に低画質';

  @override
  String get quality720pHigh => '720p 高画質';

  @override
  String get quality720pMedium => '720p 中画質';

  @override
  String get quality720pLow => '720p 低画質';

  @override
  String get quality720pVeryLow => '720p 非常に低画質';

  @override
  String get quality480pHigh => '480p 高画質';

  @override
  String get quality480pMedium => '480p 中画質';

  @override
  String get quality480pLow => '480p 低画質';

  @override
  String get quality480pVeryLow => '480p 非常に低画質';

  @override
  String get quality360pHigh => '360p 高画質';

  @override
  String get quality360pMedium => '360p 中画質';

  @override
  String get quality360pLow => '360p 低画質';

  @override
  String get quality360pVeryLow => '360p 非常に低画質';

  @override
  String get mute => 'ミュート';

  @override
  String get ok => 'OK';

  @override
  String get selectVideo => '動画を選択する';

  @override
  String get videoLoading => '動画を読み込み中…';

  @override
  String get modeNormal => '通常';

  @override
  String get modeExpert => 'エキスパート';

  @override
  String get invalidVideoFile => '有効な動画ファイルを選択してください。';

  @override
  String sharedVideoReadError(String button) {
    return '共有された動画を読み込めませんでした。アプリの「$button」から開いてください。';
  }

  @override
  String get fileLoadError => '動画を読み込めませんでした。内部ストレージにコピーしてから、もう一度お試しください。';

  @override
  String get errorDetails => '詳細';

  @override
  String get previewNotAvailable => 'プレビューは利用できません。ただし、動画は変換可能です。';

  @override
  String get previewNotAvailableLabel => 'プレビューは利用できません\n（このデバイスでは解像度が高すぎます）';

  @override
  String get noVideoLoaded => 'まず動画を読み込んでください。';

  @override
  String get cancelConversionTitle => '変換を中止しますか？';

  @override
  String get cancelConversionContent => 'これまでの処理内容は失われます。';

  @override
  String get continueConversion => '続行';

  @override
  String get cancel => 'キャンセル';

  @override
  String get discardVideoTitle => 'この動画を破棄しますか？';

  @override
  String get discardVideoContent => '変換された動画は削除され、保存されません。';

  @override
  String get keep => '残す';

  @override
  String get discard => '破棄する';

  @override
  String get save => '保存';

  @override
  String get saveVideoDialogTitle => '動画を保存する';

  @override
  String get savedSuccess => '保存しました！';

  @override
  String get open => '開く';

  @override
  String get openGallery => 'ギャラリーを開く';

  @override
  String get openVideo => '動画を開く';

  @override
  String get autoSaveTitle => '動画を自動的にギャラリーに保存する';

  @override
  String get autoSaveSubtitle => '動画は変換後に自動的に保存されます。';

  @override
  String get videoCodecTitle => '映像コーデック';

  @override
  String get videoCodecSubtitle => '通常モードの動画変換に使用するコーデック';

  @override
  String get videoCodecInfoTitle => 'H.264、H.265/HEVC、AV1 の違い';

  @override
  String get videoCodecInfoContent =>
      'H.264 は互換性が最も高く、通常はより速く変換できます。\n\nH.265/HEVC は同等の画質でファイルを小さくできますが、変換に時間がかかります。古い端末やアプリでは変換後の動画を再生できない場合があります。\n\nAV1 はファイルを小さくするために設計された新しいコーデックです。古い端末やアプリでは変換後の動画を再生できないことがよくあります。\n\nすべてのエンコーダーがアプリに含まれているため、端末にインストールされているコーデックには依存しません。';

  @override
  String get saveError => '保存中にエラーが発生しました。空き容量が不足している可能性があります。';

  @override
  String get saveErrorOutOfMemory =>
      '保存するのに十分なメモリがありません。より短いクリップを使うか、品質を下げてみてください。';

  @override
  String get conversionDone => '完了！';

  @override
  String conversionProgress(String percent) {
    return '変換中: $percent%';
  }

  @override
  String conversionFailed(String error) {
    return '変換に失敗しました：$error';
  }

  @override
  String get settingsTitle => '設定';

  @override
  String get licensesTitle => 'ライセンス';

  @override
  String get licensesSubtitle => 'このアプリのオープンソースライセンス';

  @override
  String get gplLicenseTitle => 'GPL-3.0 ライセンス条文';

  @override
  String get sourceCodeTitle => 'ソースコード（GitHub）';

  @override
  String get privacyPolicyTitle => 'プライバシーポリシー';

  @override
  String get adConsentTitle => 'プライバシー設定';

  @override
  String get imprintTitle => 'サイト運営者情報';

  @override
  String get linkOpenError => 'リンクを開くことができませんでした。';

  @override
  String get muteTooltip => 'ミュート機能の解説';

  @override
  String get muteInfoContent =>
      '変換後の動画から音声を完全に削除します。\n\n例えば、バックグラウンドノイズを除去したり、ファイルサイズを縮小したりするのに便利です。';

  @override
  String estimatedSize(String size) {
    return '推定サイズ：${size}MB';
  }

  @override
  String get convertButton => '変換';

  @override
  String get crfLabel => '動画の画質（CRF）';

  @override
  String get crfInfoTitle => 'CRF — 動画の画質';

  @override
  String get crfInfoContent =>
      '18 → 視覚的にはほぼロスレス\n23 → 標準（バランスが良い）\n28 → 画質の低下が目立つ\n51 → 最低画質\n\n推奨：18～28\n\nH.265：28にすると、H.264の23より画質はやや下がりますが、ファイルは大幅に小さくなります。';

  @override
  String get crfInfoContentWideScale =>
      '25 → 視覚的にはほぼロスレス\n30 → 標準（バランスが良い）\n38 → 画質の低下が目立つ\n63 → 最低画質\n\n推奨：25～38\n\nVP9とAV1は0～63のスケールを使用します。同じ数値でもH.264/H.265とは画質が異なります。';

  @override
  String get resolutionLabel => '解像度';

  @override
  String get resolutionInfoTitle => '一般的な解像度';

  @override
  String get resolutionInfoContent =>
      '3840 × 2160 — 4K UHD\n2560 × 1440 — 2K QHD\n1920 × 1080 — Full HD\n1280 ×  720 — HD\n 854 ×  480 — 480p\n 640 ×  360 — 360p\n 426 ×  240 — 240p\n\nヒント：一方の欄を空白にすると、もう一方の値が比例して計算されます。';

  @override
  String get widthLabel => '幅';

  @override
  String get heightLabel => '高さ';

  @override
  String get emptyEqualsOriginal => '空欄 = オリジナル';

  @override
  String get fpsLabel => 'FPS';

  @override
  String get fpsInfoTitle => '1秒あたりのフレーム数';

  @override
  String get fpsInfoContent =>
      'オリジナル  → ソース動画のFPSを維持\n24    → 映画用標準\n25    → PAL/テレビ用標準（ヨーロッパ）\n30    → NTSC/テレビ、ソーシャルメディア\n60    → 滑らかな映像、ゲーム、スポーツ';

  @override
  String get audioBitrateLabel => 'オーディオのビットレート';

  @override
  String get silent => '無音';

  @override
  String get audioBitrateInfoContent =>
      '無音    → 音声なし\n64 kbps  → 話し声、ポッドキャスト\n96 kbps  → 話し声向けの良好な音質\n128 kbps → 標準的な音楽\n192 kbps → 高音質\n320 kbps → MP3の最高音質';

  @override
  String get audioCodecLabel => '音声コーデック';

  @override
  String get expertVideoCodecInfoContent =>
      'H.264 → 互換性が最も高く、通常は高速\nH.265 → 同等の画質でファイルが小さいが低速\nVP9 → WebMとMKV向けの高効率なオープンコーデック。ソフトウェアエンコードは低速\nAV1 → 小さなファイル向けの新しいコーデック、ソフトウェアエンコードのみ\nXvid → AVIや古いプレーヤー向けの旧式MPEG-4コーデック\n\n利用できる出力形式は、選択した映像・音声コーデックに応じて変わります。';

  @override
  String get xvidLegacyLabel => 'Xvid（レガシー）';

  @override
  String get av1SlowHint => 'AV1はソフトウェアのみでエンコードされ、H.264/H.265より大幅に低速です。';

  @override
  String get av1HighResHint => '720pを超える場合は、先に解像度を下げることをおすすめします。';

  @override
  String get audioCodecInfoContent =>
      'AAC → MP4の標準、最高の互換性\nMP3 → 広く使われる旧式コーデック\nOpus → 新しく高効率、WebMとMKVに最適\nAC3 → Dolby Digital、サラウンド音源（3チャンネル以上）のみ\nVorbis → WebMとMKV向けのオープンコーデック\n\n互換性のない出力形式は自動的に無効になります。';

  @override
  String get outputFormatLabel => '出力形式';

  @override
  String get outputFormatInfoContent =>
      'MP4 → 汎用、最高の互換性\nMKV → 提供する全コーデックに対応する柔軟なコンテナ\nMOV → Apple/QuickTimeワークフロー\nAVI → Xvidを使うレガシー形式\nMPEG-TS → テレビ・配信用トランスポートストリーム\nWebM → VP9にOpusまたはVorbisを組み合わせる新しいWeb形式\n\n互換性のない形式は薄く表示されます。選択すると、既定の映像コーデックと、必要に応じて対応する音声コーデックが自動的に設定されます。';

  @override
  String compatibleFormatsHint(
    String videoCodec,
    String audioCodec,
    String formats,
  ) {
    return '$videoCodec + $audioCodec の対応形式: $formats';
  }

  @override
  String outputFormatAdjusted(String format) {
    return '出力形式を$formatに変更しました。';
  }

  @override
  String get orig => 'オリジナル';

  @override
  String get resolutionExplainTitle => '解像度にはどのような意味があるのでしょうか？';

  @override
  String get resolutionExplainContent =>
      '360p  (640×360)   → ファイルサイズが非常に小さい、\n（例：WhatsApp用） \n \n 480p  (854×480)   → 標準画質（SD）\n \n 720p  (1280×720)  → HD、モバイル端末に適しています \n \n 1080p (1920×1080) → Full HD、\n                          YouTubeやテレビの標準画質 \n \n 「高画質」「中画質」「低画質」は、同じ解像度における画質レベルを表します。画質が高いほどファイルサイズが大きくなります。';

  @override
  String get resolutionTooltip => '解像度の解説';

  @override
  String get trimArea => 'トリミング範囲';

  @override
  String trimStartLabel(String time) {
    return '冒頭：$time';
  }

  @override
  String trimEndLabel(String time) {
    return '終わり：$time';
  }

  @override
  String get trimStartHere => 'ここを冒頭に';

  @override
  String get trimEndHere => 'ここを終わりに';

  @override
  String get trimNudgeEarlier => '0.1秒前へ';

  @override
  String get trimNudgeLater => '0.1秒後へ';

  @override
  String get adLoading => '広告を読み込んでいます…';

  @override
  String get convertedPrefix => '変換済み_';

  @override
  String get removeAdsTitle => '広告を非表示にする';

  @override
  String removeAdsSubtitle(String price) {
    return '1回限りの購入 – $price';
  }

  @override
  String get removeAdsActiveTitle => '広告なし ✓';

  @override
  String get removeAdsActiveSubtitle => 'ご支援ありがとうございます！';

  @override
  String get restorePurchasesTitle => '購入を復元する';

  @override
  String get purchaseButton => '購入する';

  @override
  String get purchaseError => '購入に失敗しました。もう一度お試しください。';

  @override
  String get purchaseSuccess => 'ありがとうございます！広告は非表示になりました。';

  @override
  String get appName => '動画コンバーター';

  @override
  String get audioOnly => '音声のみ';

  @override
  String get audioOnlyTooltip => '音声のみの解説';

  @override
  String get audioOnlyInfoContent =>
      '動画から音声トラックのみを抽出します（映像は含まれません）。\n\n通常モード：192 kbpsのMP3。\nエキスパートモード：オーディオ設定からコーデックとビットレートを指定。\n\n例えば、動画から音楽やポッドキャストを保存するのに便利です。';

  @override
  String get aspectLocked => 'アスペクト比がロックされています';

  @override
  String get aspectUnlocked => 'アスペクト比はロックされていません';

  @override
  String get cpuWarningTitle => '大規模なファイル';

  @override
  String get cpuWarningContent =>
      'この動画は5分を超えています。古い端末では、変換中にプロセッサの使用率が上昇することがありますが、これは正常な現象です。\n \n スマートフォンを横に置いておけば、アプリはバックグラウンドで動作し続けます。';

  @override
  String get cpuWarningCheckbox => '表示しない';

  @override
  String get storageWarningTitle => 'ストレージ容量が不足しています';

  @override
  String storageWarningContent(String available, String required) {
    return 'お使いのデバイスには、${available}MBの空き容量しかありません。変換には約${required}MBの容量が必要です。まず、空き容量を確保してください。';
  }

  @override
  String get feedbackTitle => 'ご意見・サポート';

  @override
  String get feedbackSubtitle => 'バグ、改善点、またはフィードバックを送信する';

  @override
  String get feedbackCategoryLabel => 'カテゴリー';

  @override
  String get feedbackCategoryBug => 'バグを報告する';

  @override
  String get feedbackCategoryFeature => '改善案';

  @override
  String get feedbackCategoryFeedback => '一般的なフィードバック';

  @override
  String get feedbackMessageHint => 'ご用件についてご説明ください…';

  @override
  String get feedbackSendButton => '送信';

  @override
  String get notificationPermissionTitle => 'バックグラウンド変換';

  @override
  String get notificationPermissionContent =>
      '他のアプリを使用している間も変換が継続されるよう、通知を許可してください。この権限がない場合、アプリを開いたままにしておく必要があります。';

  @override
  String get notificationPermissionNotNow => '今はしない';

  @override
  String get notificationPermissionAllow => '許可する';

  @override
  String get notificationPermissionDenied => 'バックグラウンド変換を行うには、設定で通知を有効にしてください。';

  @override
  String get notificationPermissionOpenSettings => '設定';

  @override
  String get backButton => '戻る';

  @override
  String get appSettingsTitle => 'アプリの設定';

  @override
  String get appSettingsSubtitle => '自動保存とプライバシー';

  @override
  String get openSourceTitle => 'オープンソース';

  @override
  String get openSourceSubtitle => 'ライセンスとソースコード';

  @override
  String get openSourceLicensesTitle => 'オープンソースライセンス';

  @override
  String get legalSectionTitle => '法的情報';

  @override
  String get proSectionTitle => 'Pro';

  @override
  String get encodingModeLabel => 'エンコーディングモード';

  @override
  String get encodingModeCrf => '画質（CRF）';

  @override
  String get encodingModeBitrate => 'ビットレート';

  @override
  String get audioTrackLabel => '音声トラック';

  @override
  String get audioTrackAll => 'すべての音声トラック';

  @override
  String get audioTrackDefault => 'デフォルトのトラック';

  @override
  String get audioTrackInfoContent =>
      '動画によっては、異なる言語など複数の音声トラックが含まれています。残すトラックを選択してください。\n\nすべての音声トラックを残すと、ファイルサイズが大きくなります。トラックの切り替えは、対応しているプレーヤーでのみ可能です。\n\nプレビューでは別の音声トラックが再生されることがあります。';

  @override
  String get audioChannelsLabel => 'オーディオチャンネル';

  @override
  String get audioChannelsInfoContent =>
      'オリジナル → ソースのチャンネル構成を維持 \n ステレオ → 2.0（必要に応じてダウンミックス）\n モノラル → 1チャンネル (最小ファイルサイズ)\n 5.1 → 6チャンネルサラウンド (サラウンド音源の場合のみ)\n \n ダウンミックス (例: 5.1 → ステレオ) はサポートされています。アップミックスは提供されていません。';

  @override
  String get audioChannelOriginal => 'オリジナル';

  @override
  String get audioChannelStereo => 'ステレオ';

  @override
  String get audioChannelMono => 'モノラル';

  @override
  String get targetBitrateLabel => '目標ビットレート';

  @override
  String get targetBitrateInfoTitle => '目標ビットレート';

  @override
  String get targetBitrateInfoContent =>
      '500 kbps–2 Mbps → 高圧縮、メッセージ送信向け\n4–8 Mbps → 1080pで標準～良好な画質\n12 Mbps → 1080pで高画質 / 4Kで低画質\n20 Mbps → 4Kストリーミング品質\n\n任意の値：鉛筆アイコンから（500〜100000 kbps）\n\nCRFとは異なり、画質はシーンによって変動する可能性があります。同じファイルサイズでより良い結果を得るには、CRFを使用してください。';

  @override
  String get targetBitrateWideScaleHint =>
      'VP9とAV1は、これらの約半分のビットレートで同等の画質になります。';

  @override
  String get rateAppTitle => 'アプリを評価する';

  @override
  String get proHintTitle => '広告なしで利用する';

  @override
  String get proHintBody => '一度の購入で広告を永久に削除できます。ご支援ありがとうございます。';

  @override
  String get proHintLater => '後で';

  @override
  String get restoreError =>
      '購入を復元できませんでした。現在、Play Storeに接続できません。しばらくしてからもう一度お試しください。';

  @override
  String get restoreNoPurchases => '過去の購入は見つかりませんでした。';

  @override
  String get hdrCodecSwitched => 'HDR動画を検出しました。色を維持するため、この動画ではH.265を使用します。';

  @override
  String get themeTitle => '外観';

  @override
  String get themeSubtitle => 'システム設定、ライト、ダークから選択';

  @override
  String get themeSystem => 'システム';

  @override
  String get themeLight => 'ライト';

  @override
  String get themeDark => 'ダーク';

  @override
  String get targetBitrateEditTooltip => 'ビットレートを入力';

  @override
  String targetBitrateRangeHint(String range) {
    return '入力可能な範囲：$range';
  }

  @override
  String get hwEncoderTitle => 'ハードウェアエンコーダー（高速）';

  @override
  String get hwEncoderSubtitle => '大幅に高速ですが、同じ画質には約2倍のビットレートが必要です。ビットレートモードのみ。';

  @override
  String get hwEncoderHdrHint => 'HDR動画です。HDRを維持するため、ソフトウェアエンコーダーで変換します。';

  @override
  String get hwEncoderFallback => 'ハードウェアエンコーダーが失敗しました。ソフトウェアエンコーダーで変換します。';

  @override
  String hwEncoderContainerHint(String format) {
    return 'ハードウェアエンコーダーは$formatに対応していません。この形式はソフトウェアエンコーダーで変換します。';
  }

  @override
  String get hwEncoderDisabledForCrf =>
      'ハードウェアエンコーダーをオフにしました。ビットレートモードのみに対応しています。';

  @override
  String get resolutionPresetLabel => 'プリセット';

  @override
  String get resolutionOriginal => '元の解像度';

  @override
  String get resolutionCustom => 'カスタム';

  @override
  String get aspectRatioLabel => 'アスペクト比';

  @override
  String get aspectOriginal => '元の比率';

  @override
  String get aspectCustom => 'カスタム';

  @override
  String get fitModeLabel => '合わせ方';

  @override
  String get fitPad => '黒帯';

  @override
  String get fitCrop => '切り抜き';

  @override
  String get fitStretch => '引き伸ばし';

  @override
  String get fitModeInfoContent =>
      '出力のアスペクト比が動画と異なります。\n\n黒帯 → 映像全体が表示され、余白は黒帯になります\n切り抜き → 中央を切り抜き、端は失われます\n引き伸ばし → 枠に合わせて映像を変形します';

  @override
  String get deleteOriginal => '元の動画を削除';

  @override
  String get originalTrashed => '元の動画をゴミ箱に移動しました。ゴミ箱から復元できます。';

  @override
  String get originalTrashFailed => '元の動画を削除できませんでした。';

  @override
  String get burnInSubtitlesLabel => '字幕を追加';

  @override
  String get burnInSubtitlesInfoContent =>
      '常時表示: 字幕を動画の映像に描き込みます。どのプレーヤーでも表示され、後からオフにすることはできません。HDRのまま出力する動画では、非常に明るく見えることがあります。\n\n切替可能: 字幕を別のトラックとして追加し、プレーヤーでオン・オフを切り替えられます。表示に対応していないプレーヤーもあり、動画を共有すると失われることがよくあります。AVIとMPEG-TSでは使用できません。\n\nSRTファイルとASSファイルに対応しています。ASSの書式と位置は、「常時表示」とMKVファイルでは完全に維持されます。その他の形式では書式の一部のみが維持され、位置は維持されません。';

  @override
  String get subtitleModeBurnIn => '常時表示';

  @override
  String get subtitleModeTrack => '切替可能';

  @override
  String get subtitleTrackEmpty => '動画の選択範囲に字幕はありません。';

  @override
  String get sharedVideoBusy => '現在の変換が終わってから、もう一度動画を共有してください。';

  @override
  String get burnInSubtitlesSelect => 'SRTまたはASSファイルを選択';

  @override
  String get burnInSubtitlesRemove => '字幕ファイルの選択を解除';

  @override
  String get burnInSubtitlesUnsupported => '.srtまたは.assファイルを選択してください。';

  @override
  String get burnInSubtitlesInvalid => 'この字幕ファイルは読み取れないか、有効な字幕が含まれていません。';

  @override
  String get burnInSubtitlesMissing => '字幕ファイルを利用できなくなりました。もう一度選択してください。';

  @override
  String get subtitleTextSizeLabel => '文字サイズ';

  @override
  String get subtitleTextSizeSmall => '小';

  @override
  String get subtitleTextSizeMedium => '中';

  @override
  String get subtitleTextSizeLarge => '大';

  @override
  String get subtitlePositionLabel => '位置';

  @override
  String get subtitlePositionBottom => '下';

  @override
  String get subtitlePositionTop => '上';

  @override
  String get subtitleBackgroundTitle => 'グレーの背景';

  @override
  String batchSummary(int count, String duration) {
    return '$count本の動画 · $duration';
  }

  @override
  String get batchOnlySingleHint => 'トリミングと字幕は動画1本のときだけ使えます。';

  @override
  String batchUnreadable(int count) {
    return '読み込めなかった動画があり、除外しました（$count本）。';
  }

  @override
  String batchTruncated(int max) {
    return '最初の$max本だけを追加しました。';
  }

  @override
  String get batchRemoveVideo => '一覧から外す';

  @override
  String get batchAudioFolderTitle => '音声ファイルを保存';

  @override
  String get batchAudioFolderContent =>
      '音声ファイルの保存先フォルダを選んでください。この一括変換のファイルはすべてそこに保存されます。';

  @override
  String get batchChooseFolder => 'フォルダを選択';

  @override
  String batchProgressTitle(int current, int total) {
    return '動画 $current/$total';
  }

  @override
  String get batchSkipVideo => 'この動画をスキップ';

  @override
  String get batchCancelContent => '完了した動画は保存されたままです。';

  @override
  String get batchStatusWaiting => '待機中';

  @override
  String get batchStatusSaved => '保存済み';

  @override
  String get batchStatusFailed => '失敗';

  @override
  String get batchStatusSkipped => 'スキップ';

  @override
  String batchResult(int saved, int total) {
    return '$total本中$saved本を保存';
  }

  @override
  String get batchDeleteOriginals => '元の動画を削除';

  @override
  String get batchOriginalsTrashed => '元の動画をゴミ箱に移動しました。ゴミ箱から復元できます。';

  @override
  String get batchStatusNoAudio => '音声なし';

  @override
  String get noAudioTrack => 'この動画には音声トラックがありません。';

  @override
  String get batchNoAudioTracks => 'どの動画にも音声トラックがありません。';

  @override
  String get welcomeTitle => '動画コンバーターへようこそ';

  @override
  String welcomeIntro(String selectButton, String convertButton) {
    return '「$selectButton」をタップし、画質を選んでから「$convertButton」をタップします。処理はすべてスマートフォン上で行われ、動画がアップロードされることはありません。';
  }

  @override
  String get welcomeDiscover => 'ほかにもできること';

  @override
  String get welcomeBatchTitle => '複数の動画を一括変換';

  @override
  String get welcomeBatchDescription => '選択画面で複数の動画を選ぶと、同じ設定で順番に変換されます。';

  @override
  String get welcomeShareTitle => 'ギャラリーから直接';

  @override
  String get welcomeShareDescription => 'ギャラリーで動画の「共有」をタップし、「動画コンバーター」を選びます。';

  @override
  String get welcomeExpertTitle => 'エキスパートモード';

  @override
  String get welcomeExpertDescription =>
      'コーデック、形式、解像度、ビットレートを自分で設定し、字幕を追加できます。';

  @override
  String get welcomeOutro => '変換をお楽しみください！';

  @override
  String get welcomeStart => 'はじめる';

  @override
  String get presetLabel => 'プリセット';

  @override
  String get presetDefault => 'デフォルト';

  @override
  String get presetModified => 'プリセット（変更あり）';

  @override
  String get presetNew => '新しいプリセット';

  @override
  String get presetSave => 'プリセットを保存';

  @override
  String get presetName => '名前';

  @override
  String get presetSaveHint => '字幕ファイルとトリミング範囲は保存されません。';

  @override
  String get presetNameTaken => 'この名前はすでに使われています。';

  @override
  String presetOverwriteContent(String name) {
    return '「$name」はすでに存在します。上書きしますか？';
  }

  @override
  String get presetOverwrite => '上書き';

  @override
  String get presetRename => 'プリセットの名前を変更';

  @override
  String get presetDelete => 'プリセットを削除';

  @override
  String presetDeleteContent(String name) {
    return 'プリセット「$name」を削除しますか？';
  }

  @override
  String presetSaved(String name) {
    return 'プリセット「$name」を保存しました。';
  }

  @override
  String get normalSubtitlesInfoContent =>
      '字幕は映像に直接焼き込まれます。どのプレーヤーでも表示されますが、後からオフにすることはできません。\n\nSRTとASSファイルに対応しています。文字サイズ、位置、切替可能な字幕はエキスパートモードで利用できます。';

  @override
  String get streamCopyLabel => 'オリジナル（コピー）';

  @override
  String get streamCopyInfoContent =>
      '「オリジナル（コピー）」は再エンコードせずにトラックをそのまま引き継ぎます。非常に高速で画質や音質も落ちませんが、ファイルも小さくなりません。このコーデックに対応しない形式は選択できません。';

  @override
  String get streamCopyVideoUse => '音声だけを変換し、映像はそのままにしたい場合に便利です。';

  @override
  String get streamCopyAudioUse => '映像だけを変換し、音声はそのままにしたい場合におすすめです。';

  @override
  String get streamCopyVideoHint => '動画はそのままコピーされます。画質、解像度、フレームレートは元の動画と同じです。';

  @override
  String streamCopyStartHint(String time) {
    return 'コピーした動画はキーフレームからしか開始できません。開始位置: $time';
  }

  @override
  String streamCopySubtitlesHint(String format) {
    return '動画をコピーする場合、$formatには字幕を入れられません。別の形式を選ぶか、字幕を削除してください。';
  }

  @override
  String streamCopyBatchHint(int count) {
    return 'コピーできず再エンコードされる動画: $count';
  }
}
