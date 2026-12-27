// ignore_for_file: text_direction_code_point_in_literal, text_direction_code_point_in_comment

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get qualityLabel => 'Qualidade';

  @override
  String get quality2160pHigh => '2160p Alta';

  @override
  String get quality2160pMedium => '2160p Média';

  @override
  String get quality2160pLow => '2160p Baixa';

  @override
  String get quality2160pVeryLow => '2160p Muito Baixa';

  @override
  String get quality1440pHigh => '1440p Alta';

  @override
  String get quality1440pMedium => '1440p Média';

  @override
  String get quality1440pLow => '1440p Baixa';

  @override
  String get quality1440pVeryLow => '1440p Muito Baixa';

  @override
  String get quality1080pHigh => '1080p Alta';

  @override
  String get quality1080pMedium => '1080p Média';

  @override
  String get quality1080pLow => '1080p Baixa';

  @override
  String get quality1080pVeryLow => '1080p Muito Baixa';

  @override
  String get quality720pHigh => '720p Alta';

  @override
  String get quality720pMedium => '720p Média';

  @override
  String get quality720pLow => '720p Baixa';

  @override
  String get quality720pVeryLow => '720p Muito Baixa';

  @override
  String get quality480pHigh => '480p Alta';

  @override
  String get quality480pMedium => '480p Média';

  @override
  String get quality480pLow => '480p Baixa';

  @override
  String get quality480pVeryLow => '480p Muito Baixa';

  @override
  String get quality360pHigh => '360p Alta';

  @override
  String get quality360pMedium => '360p Média';

  @override
  String get quality360pLow => '360p Baixa';

  @override
  String get quality360pVeryLow => '360p Muito Baixa';

  @override
  String get mute => 'Silenciar';

  @override
  String get ok => 'OK';

  @override
  String get selectVideo => 'Selecionar vídeo';

  @override
  String get videoLoading => 'A carregar vídeo…';

  @override
  String get modeNormal => 'Normal';

  @override
  String get modeExpert => 'Especialista';

  @override
  String get invalidVideoFile => 'Selecione um ficheiro de vídeo válido.';

  @override
  String sharedVideoReadError(String button) {
    return 'Não foi possível ler o vídeo partilhado. Abra-o na aplicação através de «$button».';
  }

  @override
  String get fileLoadError =>
      'Não foi possível ler o vídeo. Copie-o para o armazenamento interno e tente novamente.';

  @override
  String get errorDetails => 'Detalhes';

  @override
  String get previewNotAvailable =>
      'Pré-visualização indisponível. O vídeo pode, no entanto, ser convertido.';

  @override
  String get previewNotAvailableLabel =>
      'Pré-visualização indisponível\n(Resolução demasiado alta para este dispositivo)';

  @override
  String get noVideoLoaded => 'Por favor, carregue primeiro um vídeo.';

  @override
  String get cancelConversionTitle => 'Cancelar conversão?';

  @override
  String get cancelConversionContent =>
      'O processamento realizado até agora será perdido.';

  @override
  String get continueConversion => 'Continuar';

  @override
  String get cancel => 'Cancelar';

  @override
  String get discardVideoTitle => 'Descartar vídeo?';

  @override
  String get discardVideoContent =>
      'O vídeo convertido será eliminado e não guardado.';

  @override
  String get keep => 'Manter';

  @override
  String get discard => 'Descartar';

  @override
  String get save => 'Guardar';

  @override
  String get saveVideoDialogTitle => 'Guardar vídeo';

  @override
  String get savedSuccess => 'Guardado!';

  @override
  String get open => 'Abrir';

  @override
  String get openGallery => 'Abrir galeria';

  @override
  String get openVideo => 'Abrir vídeo';

  @override
  String get autoSaveTitle => 'Guardar automaticamente os vídeos na galeria';

  @override
  String get autoSaveSubtitle =>
      'Os vídeos são guardados automaticamente após a conversão.';

  @override
  String get videoCodecTitle => 'Codec de vídeo';

  @override
  String get videoCodecSubtitle =>
      'Codec de vídeo para conversões no modo normal';

  @override
  String get videoCodecInfoTitle => 'H.264, H.265/HEVC ou AV1?';

  @override
  String get videoCodecInfoContent =>
      'O H.264 oferece a melhor compatibilidade e, normalmente, uma conversão mais rápida.\n\nO H.265/HEVC pode produzir ficheiros mais pequenos com uma qualidade de imagem comparável, mas a conversão demora mais. Dispositivos ou aplicações mais antigos poderão não reproduzir o resultado.\n\nO AV1 é um codec moderno concebido para ficheiros pequenos. Dispositivos e aplicações mais antigos muitas vezes não conseguem reproduzir o resultado.\n\nTodos os codificadores estão incluídos na aplicação e não dependem dos codecs instalados no dispositivo.';

  @override
  String get saveError =>
      'Erro ao guardar. Talvez não haja espaço de armazenamento suficiente.';

  @override
  String get saveErrorOutOfMemory =>
      'Não há memória suficiente para guardar este ficheiro. Tente um vídeo mais curto ou com qualidade inferior.';

  @override
  String get conversionDone => 'Concluído!';

  @override
  String conversionProgress(String percent) {
    return 'Conversão: $percent%';
  }

  @override
  String conversionFailed(String error) {
    return 'Falha na conversão: $error';
  }

  @override
  String get settingsTitle => 'Definições';

  @override
  String get licensesTitle => 'Licenças';

  @override
  String get licensesSubtitle => 'Licenças de código aberto desta aplicação';

  @override
  String get gplLicenseTitle => 'Texto da licença GPL-3.0';

  @override
  String get sourceCodeTitle => 'Código-fonte (GitHub)';

  @override
  String get privacyPolicyTitle => 'Política de Privacidade';

  @override
  String get adConsentTitle => 'Definições de privacidade';

  @override
  String get imprintTitle => 'Notas legais';

  @override
  String get linkOpenError => 'Não foi possível abrir o link.';

  @override
  String get muteTooltip => 'Explicação sobre silenciar';

  @override
  String get muteInfoContent =>
      'Remove completamente o som do vídeo convertido.\n\nÚtil, por exemplo, para remover ruídos de fundo ou reduzir o tamanho do ficheiro.';

  @override
  String estimatedSize(String size) {
    return 'Tamanho estimado: $size MB';
  }

  @override
  String get convertButton => 'Converter';

  @override
  String get crfLabel => 'Qualidade do vídeo (CRF)';

  @override
  String get crfInfoTitle => 'CRF — Qualidade do vídeo';

  @override
  String get crfInfoContent =>
      '18 → visualmente quase sem perdas\n23 → Padrão (bom equilíbrio)\n28 → perdas de qualidade visíveis\n51 → qualidade mais baixa\n\nRecomendação: 18–28\n\nH.265: 28 produz ficheiros muito mais pequenos com qualidade ligeiramente inferior à do H.264 a 23.';

  @override
  String get crfInfoContentWideScale =>
      '25 → visualmente quase sem perdas\n30 → Padrão (bom equilíbrio)\n38 → perdas de qualidade visíveis\n63 → qualidade mais baixa\n\nRecomendação: 25–38\n\nO VP9 e o AV1 usam uma escala de 0–63: o mesmo número significa uma qualidade diferente da do H.264/H.265.';

  @override
  String get resolutionLabel => 'Resolução';

  @override
  String get resolutionInfoTitle => 'Resoluções comuns';

  @override
  String get resolutionInfoContent =>
      '3840 × 2160 — 4K UHD\n2560 × 1440 — 2K QHD\n1920 × 1080 — Full HD\n1280 × 720 — HD\n 854 × 480 — 480p\n 640 × 360 — 360p\n 426 × 240 — 240p\n\nDica: Deixe um campo em branco = o outro será calculado proporcionalmente.';

  @override
  String get widthLabel => 'Largura';

  @override
  String get heightLabel => 'Altura';

  @override
  String get emptyEqualsOriginal => 'Vazio = Original';

  @override
  String get fpsLabel => 'FPS';

  @override
  String get fpsInfoTitle => 'Fotogramas por segundo';

  @override
  String get fpsInfoContent =>
      'Orig → Manter FPS do vídeo original\n24 → Padrão de cinema\n25 → Padrão PAL/TV (Europa)\n30 → NTSC/TV, redes sociais\n60 → Fluido, jogos, desporto';

  @override
  String get audioBitrateLabel => 'Taxa de bits de áudio';

  @override
  String get silent => 'Silêncio';

  @override
  String get audioBitrateInfoContent =>
      'Silêncio → sem áudio\n64 kbps → voz, podcasts\n96 kbps → boa qualidade de voz\n128 kbps → música padrão\n192 kbps → alta qualidade de áudio\n320 kbps → qualidade máxima de MP3';

  @override
  String get audioCodecLabel => 'Codec de áudio';

  @override
  String get expertVideoCodecInfoContent =>
      'H.264 → melhor compatibilidade e codificação geralmente mais rápida\nH.265 → ficheiros menores com qualidade comparável, codificação mais lenta\nVP9 → codec aberto e eficiente para WebM e MKV, codificação por software mais lenta\nAV1 → codec moderno para ficheiros pequenos, codificação apenas por software\nXvid → codec MPEG-4 legado para AVI e leitores antigos\n\nOs formatos de saída disponíveis dependem dos codecs de vídeo e áudio selecionados.';

  @override
  String get xvidLegacyLabel => 'Xvid (legado)';

  @override
  String get av1SlowHint =>
      'O AV1 é codificado apenas por software e é muito mais lento do que H.264/H.265.';

  @override
  String get av1HighResHint =>
      'Acima de 720p compensa reduzir primeiro a resolução.';

  @override
  String get audioCodecInfoContent =>
      'AAC → padrão para MP4, melhor compatibilidade\nMP3 → codec legado amplamente utilizado\nOpus → moderno e eficiente, ideal para WebM e MKV\nAC3 → Dolby Digital, apenas para fontes surround (≥ 3 canais)\nVorbis → codec aberto para WebM e MKV\n\nOs formatos de saída incompatíveis são desativados automaticamente.';

  @override
  String get outputFormatLabel => 'Formato de saída';

  @override
  String get outputFormatInfoContent =>
      'MP4 → universal, melhor compatibilidade\nMKV → contentor flexível para todos os codecs oferecidos\nMOV → fluxos de trabalho Apple/QuickTime\nAVI → formato legado com Xvid\nMPEG-TS → fluxo de transporte para TV e streaming\nWebM → formato web moderno com VP9 e Opus ou Vorbis\n\nOs formatos incompatíveis aparecem esbatidos. Ao selecionar um, são aplicados automaticamente o codec de vídeo predefinido e, se necessário, um codec de áudio compatível.';

  @override
  String compatibleFormatsHint(
    String videoCodec,
    String audioCodec,
    String formats,
  ) {
    return '$videoCodec + $audioCodec é suportado por: $formats';
  }

  @override
  String outputFormatAdjusted(String format) {
    return 'O formato de saída foi alterado para $format.';
  }

  @override
  String get orig => 'Orig';

  @override
  String get resolutionExplainTitle => 'O que significam as resoluções?';

  @override
  String get resolutionExplainContent =>
      '360p (640×360) → ficheiro muito pequeno,\n por exemplo, para o WhatsApp\n\n480p (854×480) → Definição Padrão (SD)\n\n720p (1280×720) → HD, adequado para dispositivos móveis\n\n1080p (1920×1080) → Full HD, padrão para\n YouTube e TV\n\nAlta/Média/Baixa descreve a qualidade com a mesma resolução — mais alta = ficheiro maior.';

  @override
  String get resolutionTooltip => 'Resoluções explicadas';

  @override
  String get trimArea => 'Área de corte';

  @override
  String trimStartLabel(String time) {
    return 'Início: $time';
  }

  @override
  String trimEndLabel(String time) {
    return 'Fim: $time';
  }

  @override
  String get trimStartHere => 'Início aqui';

  @override
  String get trimEndHere => 'Fim aqui';

  @override
  String get trimNudgeEarlier => '0,1 s antes';

  @override
  String get trimNudgeLater => '0,1 s depois';

  @override
  String get adLoading => 'A carregar anúncios…';

  @override
  String get convertedPrefix => 'convertido_';

  @override
  String get removeAdsTitle => 'Remover anúncios';

  @override
  String removeAdsSubtitle(String price) {
    return 'Compra única – $price';
  }

  @override
  String get removeAdsActiveTitle => 'Sem anúncios ✓';

  @override
  String get removeAdsActiveSubtitle => 'Obrigado pelo seu apoio!';

  @override
  String get restorePurchasesTitle => 'Restaurar compra';

  @override
  String get purchaseButton => 'Comprar';

  @override
  String get purchaseError => 'Falha na compra. Por favor, tente novamente.';

  @override
  String get purchaseSuccess => 'Obrigado! A publicidade foi desativada.';

  @override
  String get appName => 'Conversor de Vídeo';

  @override
  String get audioOnly => 'Apenas áudio';

  @override
  String get audioOnlyTooltip => 'Explicação sobre apenas áudio';

  @override
  String get audioOnlyInfoContent =>
      'Extraia apenas a faixa de áudio do vídeo – sem imagem.\n\nModo Normal: MP3 a 192 kbps.\nModo Especialista: Codec e taxa de bits a partir das definições de áudio.\n\nÚtil, por exemplo, para guardar música ou podcasts a partir de vídeos.';

  @override
  String get aspectLocked => 'Proporção da imagem bloqueada';

  @override
  String get aspectUnlocked => 'Proporção da imagem livre';

  @override
  String get cpuWarningTitle => 'Ficheiro grande';

  @override
  String get cpuWarningContent =>
      'Este vídeo tem mais de 5 minutos. Em dispositivos mais antigos, a conversão pode causar uma elevada utilização do processador – isto é normal.\n\nPode simplesmente deixar o telemóvel ao lado, a aplicação continua a funcionar em segundo plano.';

  @override
  String get cpuWarningCheckbox => 'Não mostrar mais';

  @override
  String get storageWarningTitle => 'Espaço de armazenamento insuficiente';

  @override
  String storageWarningContent(String available, String required) {
    return 'O seu dispositivo tem apenas $available MB de espaço livre. São necessários aproximadamente $required MB para a conversão. Por favor, liberte espaço primeiro.';
  }

  @override
  String get feedbackTitle => 'Feedback e Suporte';

  @override
  String get feedbackSubtitle =>
      'Enviar bugs, sugestões de melhorias ou feedback';

  @override
  String get feedbackCategoryLabel => 'Categoria';

  @override
  String get feedbackCategoryBug => 'Reportar bug';

  @override
  String get feedbackCategoryFeature => 'Sugestão de melhoria';

  @override
  String get feedbackCategoryFeedback => 'Feedback geral';

  @override
  String get feedbackMessageHint => 'Descreva o seu problema…';

  @override
  String get feedbackSendButton => 'Enviar';

  @override
  String get notificationPermissionTitle => 'Conversão em segundo plano';

  @override
  String get notificationPermissionContent =>
      'Permita notificações para que a conversão possa continuar enquanto utiliza outras aplicações. Sem esta autorização, a aplicação tem de permanecer aberta.';

  @override
  String get notificationPermissionNotNow => 'Não agora';

  @override
  String get notificationPermissionAllow => 'Permitir';

  @override
  String get notificationPermissionDenied =>
      'Ative as notificações nas Definições para converter em segundo plano.';

  @override
  String get notificationPermissionOpenSettings => 'Definições';

  @override
  String get backButton => 'Voltar';

  @override
  String get appSettingsTitle => 'Definições da aplicação';

  @override
  String get appSettingsSubtitle =>
      'Definições de gravação automática e privacidade';

  @override
  String get openSourceTitle => 'Código aberto';

  @override
  String get openSourceSubtitle => 'Licenças e código-fonte';

  @override
  String get openSourceLicensesTitle => 'Licenças de código aberto';

  @override
  String get legalSectionTitle => 'Legal';

  @override
  String get proSectionTitle => 'Pro';

  @override
  String get encodingModeLabel => 'Modo de codificação';

  @override
  String get encodingModeCrf => 'Qualidade (CRF)';

  @override
  String get encodingModeBitrate => 'Taxa de bits';

  @override
  String get audioTrackLabel => 'Faixa de áudio';

  @override
  String get audioTrackAll => 'Todas as faixas de áudio';

  @override
  String get audioTrackDefault => 'Faixa padrão';

  @override
  String get audioTrackInfoContent =>
      'Alguns vídeos contêm várias faixas de áudio, por exemplo em idiomas diferentes. Escolha qual pretende manter.\n\nSe mantiver todas as faixas de áudio, o ficheiro fica maior. Só pode alternar entre elas em leitores que o suportem.\n\nA pré-visualização pode reproduzir outra faixa de áudio.';

  @override
  String get audioChannelsLabel => 'Canais de áudio';

  @override
  String get audioChannelsInfoContent =>
      'Original → mantém a disposição dos canais da fonte\nEstéreo → 2.0 (downmix, se necessário)\nMono → 1 canal (ficheiro mais pequeno)\n5.1 → som surround de 6 canais (apenas para fontes surround)\n\nO downmix (por exemplo, 5.1 → Estéreo) é suportado. O upmix não está disponível.';

  @override
  String get audioChannelOriginal => 'Original';

  @override
  String get audioChannelStereo => 'Estéreo';

  @override
  String get audioChannelMono => 'Mono';

  @override
  String get targetBitrateLabel => 'Taxa de bits de destino';

  @override
  String get targetBitrateInfoTitle => 'Taxa de bits de destino';

  @override
  String get targetBitrateInfoContent =>
      '500 kbps–2 Mbps → compressão elevada, aplicações de mensagens\n4–8 Mbps → qualidade normal/boa a 1080p\n12 Mbps → qualidade alta a 1080p / baixa a 4K\n20 Mbps → qualidade de streaming 4K\n\nValor personalizado: através do ícone do lápis (500–100000 kbps)\n\nAo contrário do CRF, a qualidade pode variar entre cenas. Use o CRF para obter melhores resultados com o mesmo tamanho de ficheiro.';

  @override
  String get targetBitrateWideScaleHint =>
      'O VP9 e o AV1 atingem a mesma qualidade com cerca de metade destas taxas de bits.';

  @override
  String get rateAppTitle => 'Avaliar a aplicação';

  @override
  String get proHintTitle => 'Utilizar sem anúncios';

  @override
  String get proHintBody =>
      'Com uma compra única, pode remover os anúncios da aplicação de forma permanente.';

  @override
  String get proHintLater => 'Mais tarde';

  @override
  String get restoreError =>
      'Não foi possível recuperar as compras. A Play Store está indisponível neste momento — por favor, tente novamente.';

  @override
  String get restoreNoPurchases => 'Não foram encontradas compras anteriores.';

  @override
  String get hdrCodecSwitched =>
      'Vídeo HDR detetado — será usado H.265 neste vídeo para preservar as cores.';

  @override
  String get themeTitle => 'Aparência';

  @override
  String get themeSubtitle => 'Definição do sistema ou tema claro/escuro';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get themeLight => 'Claro';

  @override
  String get themeDark => 'Escuro';

  @override
  String get targetBitrateEditTooltip => 'Introduzir taxa de bits';

  @override
  String targetBitrateRangeHint(String range) {
    return 'Intervalo permitido: $range';
  }

  @override
  String get hwEncoderTitle => 'Codificador por hardware (rápido)';

  @override
  String get hwEncoderSubtitle =>
      'Muito mais rápido, mas precisa de cerca do dobro da taxa de bits para a mesma qualidade. Apenas no modo de taxa de bits.';

  @override
  String get hwEncoderHdrHint =>
      'Vídeo HDR — será convertido com o codificador por software para preservar o HDR.';

  @override
  String get hwEncoderFallback =>
      'O codificador por hardware falhou — a converter com o codificador por software.';

  @override
  String hwEncoderContainerHint(String format) {
    return 'O codificador por hardware não suporta $format — este formato será convertido com o codificador por software.';
  }

  @override
  String get hwEncoderDisabledForCrf =>
      'Codificador por hardware desativado — só suporta o modo de taxa de bits.';

  @override
  String get resolutionPresetLabel => 'Predefinição';

  @override
  String get resolutionOriginal => 'Original';

  @override
  String get resolutionCustom => 'Personalizada';

  @override
  String get aspectRatioLabel => 'Proporção';

  @override
  String get aspectOriginal => 'Original';

  @override
  String get aspectCustom => 'Personalizada';

  @override
  String get fitModeLabel => 'Ajuste';

  @override
  String get fitPad => 'Barras';

  @override
  String get fitCrop => 'Recortar';

  @override
  String get fitStretch => 'Esticar';

  @override
  String get fitModeInfoContent =>
      'O destino tem uma proporção diferente da do vídeo.\n\nBarras → a imagem inteira fica visível, barras pretas preenchem o resto\nRecortar → o centro é recortado, as margens perdem-se\nEsticar → a imagem é deformada até preencher o enquadramento';

  @override
  String get deleteOriginal => 'Eliminar original';

  @override
  String get originalTrashed =>
      'Original movido para o lixo — pode restaurá-lo a partir daí.';

  @override
  String get originalTrashFailed => 'Não foi possível eliminar o original.';

  @override
  String get burnInSubtitlesLabel => 'Adicionar legendas';

  @override
  String get burnInSubtitlesInfoContent =>
      'Permanentes: as legendas são desenhadas na imagem do vídeo. Ficam visíveis em qualquer leitor e não podem ser desativadas mais tarde. Em vídeos que permanecem em HDR, podem parecer muito brilhantes.\n\nAtiváveis: as legendas são adicionadas como uma faixa separada, que pode ser ativada ou desativada no leitor. Nem todos os leitores as mostram e costumam perder-se ao partilhar o vídeo. Não disponível para AVI e MPEG-TS.\n\nSuporta ficheiros SRT e ASS. A formatação e as posições ASS são totalmente mantidas com «Permanentes» e em ficheiros MKV. Os outros formatos mantêm apenas parte da formatação e nenhuma posição.';

  @override
  String get subtitleModeBurnIn => 'Permanentes';

  @override
  String get subtitleModeTrack => 'Ativáveis';

  @override
  String get subtitleTrackEmpty =>
      'Não existem legendas na parte selecionada do vídeo.';

  @override
  String get sharedVideoBusy =>
      'Conclua primeiro a conversão atual e depois volte a partilhar o vídeo.';

  @override
  String get burnInSubtitlesSelect => 'Selecionar ficheiro SRT ou ASS';

  @override
  String get burnInSubtitlesRemove => 'Remover ficheiro de legendas';

  @override
  String get burnInSubtitlesUnsupported =>
      'Selecione um ficheiro .srt ou .ass.';

  @override
  String get burnInSubtitlesInvalid =>
      'Não foi possível ler este ficheiro de legendas ou não contém legendas válidas.';

  @override
  String get burnInSubtitlesMissing =>
      'O ficheiro de legendas já não está disponível. Selecione-o novamente.';

  @override
  String get subtitleTextSizeLabel => 'Tamanho do texto';

  @override
  String get subtitleTextSizeSmall => 'Pequeno';

  @override
  String get subtitleTextSizeMedium => 'Médio';

  @override
  String get subtitleTextSizeLarge => 'Grande';

  @override
  String get subtitlePositionLabel => 'Posição';

  @override
  String get subtitlePositionBottom => 'Em baixo';

  @override
  String get subtitlePositionTop => 'Em cima';

  @override
  String get subtitleBackgroundTitle => 'Fundo cinzento';

  @override
  String batchSummary(int count, String duration) {
    return '$count vídeos · $duration';
  }

  @override
  String get batchOnlySingleHint =>
      'O corte e as legendas só estão disponíveis para um único vídeo.';

  @override
  String batchUnreadable(int count) {
    return 'Alguns vídeos não puderam ser lidos e foram excluídos ($count).';
  }

  @override
  String batchTruncated(int max) {
    return 'Só foram adicionados os primeiros $max vídeos.';
  }

  @override
  String get batchRemoveVideo => 'Remover';

  @override
  String get batchAudioFolderTitle => 'Guardar ficheiros de áudio';

  @override
  String get batchAudioFolderContent =>
      'Escolha uma pasta para os ficheiros de áudio. Todos os ficheiros deste lote serão guardados lá.';

  @override
  String get batchChooseFolder => 'Escolher pasta';

  @override
  String batchProgressTitle(int current, int total) {
    return 'Vídeo $current de $total';
  }

  @override
  String get batchSkipVideo => 'Saltar vídeo';

  @override
  String get batchCancelContent =>
      'Os vídeos já concluídos continuam guardados.';

  @override
  String get batchStatusWaiting => 'Em espera';

  @override
  String get batchStatusSaved => 'Guardado';

  @override
  String get batchStatusFailed => 'Falhou';

  @override
  String get batchStatusSkipped => 'Ignorado';

  @override
  String batchResult(int saved, int total) {
    return '$saved de $total guardados';
  }

  @override
  String get batchDeleteOriginals => 'Eliminar originais';

  @override
  String get batchOriginalsTrashed =>
      'Originais movidos para o lixo — pode restaurá-los a partir daí.';

  @override
  String get batchStatusNoAudio => 'Sem áudio';

  @override
  String get noAudioTrack => 'Este vídeo não tem faixa de áudio.';

  @override
  String get batchNoAudioTracks => 'Nenhum destes vídeos tem faixa de áudio.';

  @override
  String get welcomeTitle => 'Boas-vindas ao Conversor de Vídeo';

  @override
  String welcomeIntro(String selectButton, String convertButton) {
    return 'Toque em «$selectButton», escolha uma qualidade e depois toque em «$convertButton». Tudo acontece diretamente no seu telemóvel e os seus vídeos não são carregados para lado nenhum.';
  }

  @override
  String get welcomeDiscover => 'Descubra mais possibilidades';

  @override
  String get welcomeBatchTitle => 'Vários vídeos de uma vez';

  @override
  String get welcomeBatchDescription =>
      'Selecione vários vídeos no seletor. São convertidos um a seguir ao outro com as mesmas definições.';

  @override
  String get welcomeShareTitle => 'Diretamente da galeria';

  @override
  String get welcomeShareDescription =>
      'Na galeria, toque em «Partilhar» num vídeo e escolha «Conversor de Vídeo».';

  @override
  String get welcomeExpertTitle => 'Modo Especialista';

  @override
  String get welcomeExpertDescription =>
      'Escolha o codec, o formato, a resolução e a taxa de bits e adicione legendas.';

  @override
  String get welcomeOutro => 'Boas conversões!';

  @override
  String get welcomeStart => 'Começar';

  @override
  String get presetLabel => 'Predefinição';

  @override
  String get presetDefault => 'Padrão';

  @override
  String get presetModified => 'Predefinição (alterada)';

  @override
  String get presetNew => 'Nova predefinição';

  @override
  String get presetSave => 'Guardar predefinição';

  @override
  String get presetName => 'Nome';

  @override
  String get presetSaveHint =>
      'O ficheiro de legendas e a área de corte não são guardados.';

  @override
  String get presetNameTaken => 'Este nome já está a ser utilizado.';

  @override
  String presetOverwriteContent(String name) {
    return '«$name» já existe. Substituir?';
  }

  @override
  String get presetOverwrite => 'Substituir';

  @override
  String get presetRename => 'Mudar o nome da predefinição';

  @override
  String get presetDelete => 'Eliminar predefinição';

  @override
  String presetDeleteContent(String name) {
    return 'Eliminar a predefinição «$name»?';
  }

  @override
  String presetSaved(String name) {
    return 'Predefinição «$name» guardada.';
  }

  @override
  String get normalSubtitlesInfoContent =>
      'As legendas são gravadas permanentemente na imagem. São visíveis em qualquer leitor e não podem ser desativadas depois.\n\nSuporta ficheiros SRT e ASS. O tamanho do texto, a posição e as legendas ativáveis estão disponíveis no modo Especialista.';

  @override
  String get streamCopyLabel => 'Original (copiar)';

  @override
  String get streamCopyInfoContent =>
      'Original (copiar) mantém a faixa tal como está, sem a recodificar. É muito rápido e sem perda de qualidade, mas o ficheiro também não fica mais pequeno. Os formatos que não suportam o codec estão desativados.';

  @override
  String get streamCopyVideoUse =>
      'Útil se quiser converter apenas o som e manter a imagem inalterada.';

  @override
  String get streamCopyAudioUse =>
      'Recomendado se quiser converter apenas o vídeo e manter o som inalterado.';

  @override
  String get streamCopyVideoHint =>
      'O vídeo é copiado sem alterações. A qualidade, a resolução e a taxa de fotogramas mantêm-se como no original.';

  @override
  String streamCopyStartHint(String time) {
    return 'Um vídeo copiado só pode começar num fotograma-chave. Vai começar em $time.';
  }

  @override
  String streamCopySubtitlesHint(String format) {
    return '$format não pode conter legendas quando o vídeo é copiado. Escolha outro formato ou remova as legendas.';
  }

  @override
  String streamCopyBatchHint(int count) {
    return 'Vídeos que não podem ser copiados e serão recodificados: $count';
  }
}

/// The translations for Portuguese, as used in Brazil (`pt_BR`).
class AppLocalizationsPtBr extends AppLocalizationsPt {
  AppLocalizationsPtBr() : super('pt_BR');

  @override
  String get qualityLabel => 'Qualidade';

  @override
  String get quality2160pHigh => '2160p Alta';

  @override
  String get quality2160pMedium => '2160p Média';

  @override
  String get quality2160pLow => '2160p Baixa';

  @override
  String get quality2160pVeryLow => '2160p Muito Baixa';

  @override
  String get quality1440pHigh => '1440p Alta';

  @override
  String get quality1440pMedium => '1440p Média';

  @override
  String get quality1440pLow => '1440p Baixa';

  @override
  String get quality1440pVeryLow => '1440p Muito Baixa';

  @override
  String get quality1080pHigh => '1080p Alta';

  @override
  String get quality1080pMedium => '1080p Média';

  @override
  String get quality1080pLow => '1080p Baixa';

  @override
  String get quality1080pVeryLow => '1080p Muito Baixa';

  @override
  String get quality720pHigh => '720p Alta';

  @override
  String get quality720pMedium => '720p Média';

  @override
  String get quality720pLow => '720p Baixa';

  @override
  String get quality720pVeryLow => '720p Muito Baixa';

  @override
  String get quality480pHigh => '480p Alta';

  @override
  String get quality480pMedium => '480p Média';

  @override
  String get quality480pLow => '480p Baixa';

  @override
  String get quality480pVeryLow => '480p Muito Baixa';

  @override
  String get quality360pHigh => '360p Alta';

  @override
  String get quality360pMedium => '360p Média';

  @override
  String get quality360pLow => '360p Baixa';

  @override
  String get quality360pVeryLow => '360p Muito Baixa';

  @override
  String get mute => 'Silenciar';

  @override
  String get ok => 'OK';

  @override
  String get selectVideo => 'Selecionar vídeo';

  @override
  String get videoLoading => 'Carregando vídeo…';

  @override
  String get modeNormal => 'Normal';

  @override
  String get modeExpert => 'Avançado';

  @override
  String get invalidVideoFile => 'Selecione um arquivo de vídeo válido.';

  @override
  String sharedVideoReadError(String button) {
    return 'Não foi possível ler o vídeo compartilhado. Abra-o no app em “$button”.';
  }

  @override
  String get fileLoadError =>
      'Não foi possível ler o vídeo. Copie-o para o armazenamento interno e tente novamente.';

  @override
  String get errorDetails => 'Detalhes';

  @override
  String get previewNotAvailable =>
      'Pré-visualização indisponível. O vídeo ainda pode ser convertido.';

  @override
  String get previewNotAvailableLabel =>
      'Pré-visualização indisponível\n(Resolução muito alta para este dispositivo)';

  @override
  String get noVideoLoaded => 'Carregue um vídeo primeiro.';

  @override
  String get cancelConversionTitle => 'Cancelar conversão?';

  @override
  String get cancelConversionContent =>
      'O processamento realizado até agora será perdido.';

  @override
  String get continueConversion => 'Continuar';

  @override
  String get cancel => 'Cancelar';

  @override
  String get discardVideoTitle => 'Descartar vídeo?';

  @override
  String get discardVideoContent =>
      'O vídeo convertido será excluído e não será salvo.';

  @override
  String get keep => 'Manter';

  @override
  String get discard => 'Descartar';

  @override
  String get save => 'Salvar';

  @override
  String get saveVideoDialogTitle => 'Salvar vídeo';

  @override
  String get savedSuccess => 'Salvo!';

  @override
  String get open => 'Abrir';

  @override
  String get openGallery => 'Abrir galeria';

  @override
  String get openVideo => 'Abrir vídeo';

  @override
  String get autoSaveTitle => 'Salvar vídeos automaticamente na galeria';

  @override
  String get autoSaveSubtitle =>
      'Os vídeos são salvos automaticamente após a conversão.';

  @override
  String get videoCodecTitle => 'Codec de vídeo';

  @override
  String get videoCodecSubtitle =>
      'Codec de vídeo para conversões no modo normal';

  @override
  String get videoCodecInfoTitle => 'H.264, H.265/HEVC ou AV1?';

  @override
  String get videoCodecInfoContent =>
      'O H.264 oferece a melhor compatibilidade e geralmente converte mais rápido.\n\nO H.265/HEVC pode gerar arquivos menores com qualidade de imagem comparável, mas a conversão demora mais. Dispositivos ou aplicativos antigos talvez não consigam reproduzir o resultado.\n\nO AV1 é um codec moderno criado para arquivos pequenos. Dispositivos e aplicativos antigos muitas vezes não conseguem reproduzir o resultado.\n\nTodos os codificadores estão incluídos no aplicativo e não dependem dos codecs instalados no dispositivo.';

  @override
  String get saveError =>
      'Erro ao salvar. Talvez não haja espaço de armazenamento suficiente.';

  @override
  String get saveErrorOutOfMemory =>
      'Não há memória suficiente para salvar este arquivo. Tente usar um clipe mais curto ou reduzir a qualidade.';

  @override
  String get conversionDone => 'Concluído!';

  @override
  String conversionProgress(String percent) {
    return 'Conversão: $percent%';
  }

  @override
  String conversionFailed(String error) {
    return 'Falha na conversão: $error';
  }

  @override
  String get settingsTitle => 'Configurações';

  @override
  String get licensesTitle => 'Licenças';

  @override
  String get licensesSubtitle => 'Licenças de código aberto deste aplicativo';

  @override
  String get gplLicenseTitle => 'Texto da licença GPL 3.0';

  @override
  String get sourceCodeTitle => 'Código-fonte (GitHub)';

  @override
  String get privacyPolicyTitle => 'Política de Privacidade';

  @override
  String get adConsentTitle => 'Configurações de privacidade';

  @override
  String get imprintTitle => 'Notas legais';

  @override
  String get linkOpenError => 'Não foi possível abrir o link.';

  @override
  String get muteTooltip => 'Explicação sobre silenciar';

  @override
  String get muteInfoContent =>
      'Remove completamente o áudio do vídeo convertido.\n\nÚtil, por exemplo, para remover ruídos de fundo ou reduzir o tamanho do arquivo.';

  @override
  String estimatedSize(String size) {
    return 'Tamanho estimado: $size MB';
  }

  @override
  String get convertButton => 'Converter';

  @override
  String get crfLabel => 'Qualidade do vídeo (CRF)';

  @override
  String get crfInfoTitle => 'CRF — Qualidade do vídeo';

  @override
  String get crfInfoContent =>
      '18 → visualmente quase sem perdas\n23 → Padrão (bom equilíbrio)\n28 → perdas visíveis de qualidade\n51 → qualidade mais baixa\n\nRecomendação: 18–28\n\nH.265: 28 gera arquivos muito menores com qualidade um pouco inferior à do H.264 em 23.';

  @override
  String get crfInfoContentWideScale =>
      '25 → visualmente quase sem perdas\n30 → Padrão (bom equilíbrio)\n38 → perdas visíveis de qualidade\n63 → qualidade mais baixa\n\nRecomendação: 25–38\n\nO VP9 e o AV1 usam uma escala de 0–63: o mesmo número significa uma qualidade diferente da do H.264/H.265.';

  @override
  String get resolutionLabel => 'Resolução';

  @override
  String get resolutionInfoTitle => 'Resoluções comuns';

  @override
  String get resolutionInfoContent =>
      '3840 × 2160 — 4K UHD\n2560 × 1440 — 2K QHD\n1920 × 1080 — Full HD\n1280 × 720 — HD\n 854 × 480 — 480p\n 640 × 360 — 360p\n 426 × 240 — 240p\n\nDica: Deixe um campo em branco = o outro será calculado proporcionalmente.';

  @override
  String get widthLabel => 'Largura';

  @override
  String get heightLabel => 'Altura';

  @override
  String get emptyEqualsOriginal => 'Vazio = Original';

  @override
  String get fpsLabel => 'FPS';

  @override
  String get fpsInfoTitle => 'Quadros por segundo';

  @override
  String get fpsInfoContent =>
      'Orig → Manter FPS do vídeo original\n24 → Padrão de cinema\n25 → Padrão PAL/TV (Europa)\n30 → NTSC/TV, redes sociais\n60 → Fluidez, jogos, esportes';

  @override
  String get audioBitrateLabel => 'Taxa de bits de áudio';

  @override
  String get silent => 'Silêncio';

  @override
  String get audioBitrateInfoContent =>
      'Silêncio → sem áudio\n64 kbps → voz, podcasts\n96 kbps → boa qualidade de voz\n128 kbps → música padrão\n192 kbps → alta qualidade de áudio\n320 kbps → qualidade máxima de MP3';

  @override
  String get audioCodecLabel => 'Codec de áudio';

  @override
  String get expertVideoCodecInfoContent =>
      'H.264 → melhor compatibilidade e codificação geralmente mais rápida\nH.265 → arquivos menores com qualidade comparável, codificação mais lenta\nVP9 → codec aberto e eficiente para WebM e MKV, codificação por software mais lenta\nAV1 → codec moderno para arquivos pequenos, codificação apenas por software\nXvid → codec MPEG-4 legado para AVI e players antigos\n\nOs formatos de saída disponíveis dependem dos codecs de vídeo e áudio selecionados.';

  @override
  String get xvidLegacyLabel => 'Xvid (legado)';

  @override
  String get av1SlowHint =>
      'O AV1 é codificado apenas por software e é muito mais lento que H.264/H.265.';

  @override
  String get av1HighResHint =>
      'Acima de 720p vale a pena reduzir a resolução primeiro.';

  @override
  String get audioCodecInfoContent =>
      'AAC → padrão para MP4, melhor compatibilidade\nMP3 → codec legado amplamente utilizado\nOpus → moderno e eficiente, ideal para WebM e MKV\nAC3 → Dolby Digital, apenas para fontes surround (≥ 3 canais)\nVorbis → codec aberto para WebM e MKV\n\nOs formatos de saída incompatíveis são desativados automaticamente.';

  @override
  String get outputFormatLabel => 'Formato de saída';

  @override
  String get outputFormatInfoContent =>
      'MP4 → universal, melhor compatibilidade\nMKV → contêiner flexível para todos os codecs oferecidos\nMOV → fluxos de trabalho Apple/QuickTime\nAVI → formato legado com Xvid\nMPEG-TS → fluxo de transporte para TV e streaming\nWebM → formato web moderno com VP9 e Opus ou Vorbis\n\nOs formatos incompatíveis aparecem esmaecidos. Ao selecionar um, o codec de vídeo padrão e, se necessário, um codec de áudio compatível são aplicados automaticamente.';

  @override
  String compatibleFormatsHint(
    String videoCodec,
    String audioCodec,
    String formats,
  ) {
    return '$videoCodec + $audioCodec é compatível com: $formats';
  }

  @override
  String outputFormatAdjusted(String format) {
    return 'O formato de saída foi alterado para $format.';
  }

  @override
  String get orig => 'Orig';

  @override
  String get resolutionExplainTitle => 'O que significam as resoluções?';

  @override
  String get resolutionExplainContent =>
      '360p (640×360) → arquivo muito pequeno,\n por exemplo, para o WhatsApp\n\n480p (854×480) → Definição Padrão (SD)\n\n720p (1280×720) → HD, bom para dispositivos móveis\n\n1080p (1920×1080) → Full HD, padrão para\n YouTube e TV\n\nAlta/Média/Baixa descreve a qualidade na mesma resolução — quanto maior = arquivo maior.';

  @override
  String get resolutionTooltip => 'Resoluções explicadas';

  @override
  String get trimArea => 'Área de corte';

  @override
  String trimStartLabel(String time) {
    return 'Início: $time';
  }

  @override
  String trimEndLabel(String time) {
    return 'Fim: $time';
  }

  @override
  String get trimStartHere => 'Início aqui';

  @override
  String get trimEndHere => 'Fim aqui';

  @override
  String get trimNudgeEarlier => '0,1 s antes';

  @override
  String get trimNudgeLater => '0,1 s depois';

  @override
  String get adLoading => 'Carregando anúncios…';

  @override
  String get convertedPrefix => 'convertido_';

  @override
  String get removeAdsTitle => 'Remover anúncios';

  @override
  String removeAdsSubtitle(String price) {
    return 'Compra única – $price';
  }

  @override
  String get removeAdsActiveTitle => 'Sem anúncios ✓';

  @override
  String get removeAdsActiveSubtitle => 'Obrigado pelo seu apoio!';

  @override
  String get restorePurchasesTitle => 'Restaurar compra';

  @override
  String get purchaseButton => 'Comprar';

  @override
  String get purchaseError => 'Falha na compra. Tente novamente.';

  @override
  String get purchaseSuccess => 'Obrigado! Os anúncios foram desativados.';

  @override
  String get appName => 'Conversor de Vídeo';

  @override
  String get audioOnly => 'Somente áudio';

  @override
  String get audioOnlyTooltip => 'Explicação sobre Somente Áudio';

  @override
  String get audioOnlyInfoContent =>
      'Extrai apenas a faixa de áudio do vídeo – sem imagem.\n\nModo Normal: MP3 a 192 kbps.\nModo Avançado: Codec e taxa de bits definidos nas configurações de áudio.\n\nÚtil, por exemplo, para salvar músicas ou podcasts de vídeos.';

  @override
  String get aspectLocked => 'Proporção da tela bloqueada';

  @override
  String get aspectUnlocked => 'Proporção da tela livre';

  @override
  String get cpuWarningTitle => 'Arquivo grande';

  @override
  String get cpuWarningContent =>
      'Este vídeo tem mais de 5 minutos. Em aparelhos mais antigos, a conversão pode causar alta utilização do processador – isso é normal.\n\nVocê pode simplesmente deixar o celular ao lado, o aplicativo continuará rodando em segundo plano.';

  @override
  String get cpuWarningCheckbox => 'Não mostrar mais';

  @override
  String get storageWarningTitle => 'Espaço de armazenamento insuficiente';

  @override
  String storageWarningContent(String available, String required) {
    return 'Seu dispositivo tem apenas $available MB de espaço livre. A conversão requer aproximadamente $required MB. Por favor, libere espaço primeiro.';
  }

  @override
  String get feedbackTitle => 'Feedback e suporte';

  @override
  String get feedbackSubtitle =>
      'Enviar bugs, sugestões de melhorias ou feedback';

  @override
  String get feedbackCategoryLabel => 'Categoria';

  @override
  String get feedbackCategoryBug => 'Relatar bug';

  @override
  String get feedbackCategoryFeature => 'Sugestão de melhoria';

  @override
  String get feedbackCategoryFeedback => 'Feedback geral';

  @override
  String get feedbackMessageHint => 'Descreva sua solicitação…';

  @override
  String get feedbackSendButton => 'Enviar';

  @override
  String get notificationPermissionTitle => 'Conversão em segundo plano';

  @override
  String get notificationPermissionContent =>
      'Permita notificações para que a conversão continue enquanto você usa outros aplicativos. Sem essa permissão, o aplicativo precisa permanecer aberto.';

  @override
  String get notificationPermissionNotNow => 'Não agora';

  @override
  String get notificationPermissionAllow => 'Permitir';

  @override
  String get notificationPermissionDenied =>
      'Ative as notificações nas Configurações para converter em segundo plano.';

  @override
  String get notificationPermissionOpenSettings => 'Configurações';

  @override
  String get backButton => 'Voltar';

  @override
  String get appSettingsTitle => 'Configurações do aplicativo';

  @override
  String get appSettingsSubtitle =>
      'Configurações de salvamento automático e privacidade';

  @override
  String get openSourceTitle => 'Código aberto';

  @override
  String get openSourceSubtitle => 'Licenças e código-fonte';

  @override
  String get openSourceLicensesTitle => 'Licenças de código aberto';

  @override
  String get legalSectionTitle => 'Legal';

  @override
  String get proSectionTitle => 'Pro';

  @override
  String get encodingModeLabel => 'Modo de codificação';

  @override
  String get encodingModeCrf => 'Qualidade (CRF)';

  @override
  String get encodingModeBitrate => 'Taxa de bits';

  @override
  String get audioTrackLabel => 'Faixa de áudio';

  @override
  String get audioTrackAll => 'Todas as faixas de áudio';

  @override
  String get audioTrackDefault => 'Faixa padrão';

  @override
  String get audioTrackInfoContent =>
      'Alguns vídeos contêm várias faixas de áudio, por exemplo em idiomas diferentes. Escolha qual manter.\n\nSe você mantiver todas as faixas de áudio, o arquivo ficará maior. Só é possível alternar entre elas em players compatíveis.\n\nA pré-visualização pode reproduzir outra faixa de áudio.';

  @override
  String get audioChannelsLabel => 'Canais de áudio';

  @override
  String get audioChannelsInfoContent =>
      'Original → mantém a configuração dos canais da fonte\nEstéreo → 2.0 (downmix se necessário)\nMono → 1 canal (arquivo menor)\n5.1 → surround de 6 canais (apenas para fontes surround)\n\nO downmix (por exemplo, 5.1 → Estéreo) é compatível. O upmix não é oferecido.';

  @override
  String get audioChannelOriginal => 'Original';

  @override
  String get audioChannelStereo => 'Estéreo';

  @override
  String get audioChannelMono => 'Mono';

  @override
  String get targetBitrateLabel => 'Taxa de bits alvo';

  @override
  String get targetBitrateInfoTitle => 'Taxa de bits alvo';

  @override
  String get targetBitrateInfoContent =>
      '500 kbps–2 Mbps → alta compressão, aplicativos de mensagens\n4–8 Mbps → qualidade normal/boa em 1080p\n12 Mbps → qualidade alta em 1080p / baixa em 4K\n20 Mbps → qualidade de streaming 4K\n\nValor personalizado: pelo ícone de lápis (500–100000 kbps)\n\nAo contrário do CRF, a qualidade pode variar entre as cenas. Use o CRF para obter melhores resultados com o mesmo tamanho de arquivo.';

  @override
  String get targetBitrateWideScaleHint =>
      'O VP9 e o AV1 atingem a mesma qualidade com cerca de metade dessas taxas de bits.';

  @override
  String get rateAppTitle => 'Avalie o aplicativo';

  @override
  String get proHintTitle => 'Use sem anúncios';

  @override
  String get proHintBody =>
      'Com uma compra única, você remove os anúncios do aplicativo para sempre.';

  @override
  String get proHintLater => 'Mais tarde';

  @override
  String get restoreError =>
      'Não foi possível restaurar as compras. A Play Store está indisponível no momento — tente novamente.';

  @override
  String get restoreNoPurchases => 'Não foram encontradas compras anteriores.';

  @override
  String get hdrCodecSwitched =>
      'Vídeo HDR detectado — o H.265 será usado neste vídeo para preservar as cores.';

  @override
  String get themeTitle => 'Aparência';

  @override
  String get themeSubtitle => 'Configuração do sistema ou tema claro/escuro';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get themeLight => 'Claro';

  @override
  String get themeDark => 'Escuro';

  @override
  String get targetBitrateEditTooltip => 'Inserir taxa de bits';

  @override
  String targetBitrateRangeHint(String range) {
    return 'Intervalo permitido: $range';
  }

  @override
  String get hwEncoderTitle => 'Codificador por hardware (rápido)';

  @override
  String get hwEncoderSubtitle =>
      'Muito mais rápido, mas precisa de cerca do dobro da taxa de bits para a mesma qualidade. Somente no modo de taxa de bits.';

  @override
  String get hwEncoderHdrHint =>
      'Vídeo HDR — ele será convertido com o codificador por software para preservar o HDR.';

  @override
  String get hwEncoderFallback =>
      'O codificador por hardware falhou — convertendo com o codificador por software.';

  @override
  String hwEncoderContainerHint(String format) {
    return 'O codificador por hardware não é compatível com $format — este formato será convertido com o codificador por software.';
  }

  @override
  String get hwEncoderDisabledForCrf =>
      'Codificador por hardware desativado — ele só é compatível com o modo de taxa de bits.';

  @override
  String get resolutionPresetLabel => 'Predefinição';

  @override
  String get resolutionOriginal => 'Original';

  @override
  String get resolutionCustom => 'Personalizada';

  @override
  String get aspectRatioLabel => 'Proporção';

  @override
  String get aspectOriginal => 'Original';

  @override
  String get aspectCustom => 'Personalizada';

  @override
  String get fitModeLabel => 'Ajuste';

  @override
  String get fitPad => 'Barras';

  @override
  String get fitCrop => 'Recortar';

  @override
  String get fitStretch => 'Esticar';

  @override
  String get fitModeInfoContent =>
      'O destino tem uma proporção diferente da do vídeo.\n\nBarras → a imagem inteira continua visível e barras pretas preenchem o resto\nRecortar → o centro é recortado e as bordas são perdidas\nEsticar → a imagem é distorcida até preencher o quadro';

  @override
  String get deleteOriginal => 'Excluir original';

  @override
  String get originalTrashed =>
      'Original movido para a lixeira — você pode restaurá-lo por lá.';

  @override
  String get originalTrashFailed => 'Não foi possível excluir o original.';

  @override
  String get burnInSubtitlesLabel => 'Adicionar legendas';

  @override
  String get burnInSubtitlesInfoContent =>
      'Permanentes: as legendas são desenhadas na imagem do vídeo. Elas ficam visíveis em qualquer player e não podem ser desativadas depois. Em vídeos que permanecem em HDR, podem parecer muito brilhantes.\n\nAtiváveis: as legendas são adicionadas como uma faixa separada, que pode ser ativada ou desativada no player. Nem todo player as exibe, e elas costumam se perder ao compartilhar o vídeo. Não disponível para AVI e MPEG-TS.\n\nCompatível com arquivos SRT e ASS. A formatação e as posições do ASS são totalmente mantidas em “Permanentes” e em arquivos MKV. Outros formatos mantêm apenas parte da formatação e nenhuma posição.';

  @override
  String get subtitleModeBurnIn => 'Permanentes';

  @override
  String get subtitleModeTrack => 'Ativáveis';

  @override
  String get subtitleTrackEmpty =>
      'Não há legendas na parte selecionada do vídeo.';

  @override
  String get sharedVideoBusy =>
      'Conclua primeiro a conversão atual e depois compartilhe o vídeo novamente.';

  @override
  String get burnInSubtitlesSelect => 'Selecionar arquivo SRT ou ASS';

  @override
  String get burnInSubtitlesRemove => 'Remover arquivo de legendas';

  @override
  String get burnInSubtitlesUnsupported => 'Selecione um arquivo .srt ou .ass.';

  @override
  String get burnInSubtitlesInvalid =>
      'Não foi possível ler este arquivo de legendas ou ele não contém legendas válidas.';

  @override
  String get burnInSubtitlesMissing =>
      'O arquivo de legendas não está mais disponível. Selecione-o novamente.';

  @override
  String get subtitleTextSizeLabel => 'Tamanho do texto';

  @override
  String get subtitleTextSizeSmall => 'Pequeno';

  @override
  String get subtitleTextSizeMedium => 'Médio';

  @override
  String get subtitleTextSizeLarge => 'Grande';

  @override
  String get subtitlePositionLabel => 'Posição';

  @override
  String get subtitlePositionBottom => 'Embaixo';

  @override
  String get subtitlePositionTop => 'Em cima';

  @override
  String get subtitleBackgroundTitle => 'Fundo cinza';

  @override
  String batchSummary(int count, String duration) {
    return '$count vídeos · $duration';
  }

  @override
  String get batchOnlySingleHint =>
      'O corte e as legendas só estão disponíveis para um único vídeo.';

  @override
  String batchUnreadable(int count) {
    return 'Alguns vídeos não puderam ser lidos e foram deixados de fora ($count).';
  }

  @override
  String batchTruncated(int max) {
    return 'Apenas os primeiros $max vídeos foram adicionados.';
  }

  @override
  String get batchRemoveVideo => 'Remover';

  @override
  String get batchAudioFolderTitle => 'Salvar arquivos de áudio';

  @override
  String get batchAudioFolderContent =>
      'Escolha uma pasta para os arquivos de áudio. Todos os arquivos deste lote serão salvos nela.';

  @override
  String get batchChooseFolder => 'Escolher pasta';

  @override
  String batchProgressTitle(int current, int total) {
    return 'Vídeo $current de $total';
  }

  @override
  String get batchSkipVideo => 'Pular vídeo';

  @override
  String get batchCancelContent => 'Os vídeos já concluídos continuam salvos.';

  @override
  String get batchStatusWaiting => 'Aguardando';

  @override
  String get batchStatusSaved => 'Salvo';

  @override
  String get batchStatusFailed => 'Falhou';

  @override
  String get batchStatusSkipped => 'Pulado';

  @override
  String batchResult(int saved, int total) {
    return '$saved de $total salvos';
  }

  @override
  String get batchDeleteOriginals => 'Excluir originais';

  @override
  String get batchOriginalsTrashed =>
      'Originais movidos para a lixeira — você pode restaurá-los por lá.';

  @override
  String get batchStatusNoAudio => 'Sem áudio';

  @override
  String get noAudioTrack => 'Este vídeo não tem faixa de áudio.';

  @override
  String get batchNoAudioTracks => 'Nenhum destes vídeos tem faixa de áudio.';

  @override
  String get welcomeTitle => 'Boas-vindas ao Conversor de Vídeo';

  @override
  String welcomeIntro(String selectButton, String convertButton) {
    return 'Toque em “$selectButton”, escolha uma qualidade e depois toque em “$convertButton”. Tudo acontece direto no seu celular, e seus vídeos não são enviados para lugar nenhum.';
  }

  @override
  String get welcomeDiscover => 'Descubra mais recursos';

  @override
  String get welcomeBatchTitle => 'Vários vídeos de uma vez';

  @override
  String get welcomeBatchDescription =>
      'Selecione vários vídeos no seletor. Eles são convertidos um após o outro com as mesmas configurações.';

  @override
  String get welcomeShareTitle => 'Direto da galeria';

  @override
  String get welcomeShareDescription =>
      'Na galeria, toque em “Compartilhar” em um vídeo e escolha “Conversor de Vídeo”.';

  @override
  String get welcomeExpertTitle => 'Modo Avançado';

  @override
  String get welcomeExpertDescription =>
      'Defina codec, formato, resolução e taxa de bits do seu jeito e adicione legendas.';

  @override
  String get welcomeOutro => 'Boas conversões!';

  @override
  String get welcomeStart => 'Começar';

  @override
  String get presetLabel => 'Predefinição';

  @override
  String get presetDefault => 'Padrão';

  @override
  String get presetModified => 'Predefinição (alterada)';

  @override
  String get presetNew => 'Nova predefinição';

  @override
  String get presetSave => 'Salvar predefinição';

  @override
  String get presetName => 'Nome';

  @override
  String get presetSaveHint =>
      'O arquivo de legendas e a área de corte não são salvos.';

  @override
  String get presetNameTaken => 'Este nome já está em uso.';

  @override
  String presetOverwriteContent(String name) {
    return '“$name” já existe. Substituir?';
  }

  @override
  String get presetOverwrite => 'Substituir';

  @override
  String get presetRename => 'Renomear predefinição';

  @override
  String get presetDelete => 'Excluir predefinição';

  @override
  String presetDeleteContent(String name) {
    return 'Excluir a predefinição “$name”?';
  }

  @override
  String presetSaved(String name) {
    return 'Predefinição “$name” salva.';
  }

  @override
  String get normalSubtitlesInfoContent =>
      'As legendas são gravadas permanentemente na imagem. Elas aparecem em qualquer player e não podem ser desativadas depois.\n\nCompatível com arquivos SRT e ASS. O tamanho do texto, a posição e as legendas ativáveis estão disponíveis no modo Avançado.';

  @override
  String get streamCopyLabel => 'Original (copiar)';

  @override
  String get streamCopyInfoContent =>
      'Original (copiar) mantém a faixa como está, sem recodificar. É muito rápido e sem perda de qualidade, mas o arquivo também não fica menor. Os formatos que não aceitam o codec ficam desativados.';

  @override
  String get streamCopyVideoUse =>
      'Útil se você quiser converter apenas o som e manter a imagem inalterada.';

  @override
  String get streamCopyAudioUse =>
      'Recomendado se você quiser converter apenas o vídeo e manter o som inalterado.';

  @override
  String get streamCopyVideoHint =>
      'O vídeo é copiado sem alterações. A qualidade, a resolução e a taxa de quadros continuam como no original.';

  @override
  String streamCopyStartHint(String time) {
    return 'Um vídeo copiado só pode começar em um quadro-chave. Ele vai começar em $time.';
  }

  @override
  String streamCopySubtitlesHint(String format) {
    return '$format não aceita legendas quando o vídeo é copiado. Escolha outro formato ou remova as legendas.';
  }

  @override
  String streamCopyBatchHint(int count) {
    return 'Vídeos que não podem ser copiados e serão recodificados: $count';
  }
}
