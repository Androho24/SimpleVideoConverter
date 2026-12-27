// ignore_for_file: text_direction_code_point_in_literal, text_direction_code_point_in_comment

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get qualityLabel => 'Qualité';

  @override
  String get quality2160pHigh => '2160p Haute';

  @override
  String get quality2160pMedium => '2160p Moyenne';

  @override
  String get quality2160pLow => '2160p Faible';

  @override
  String get quality2160pVeryLow => '2160p Très faible';

  @override
  String get quality1440pHigh => '1440p Haute';

  @override
  String get quality1440pMedium => '1440p Moyenne';

  @override
  String get quality1440pLow => '1440p Faible';

  @override
  String get quality1440pVeryLow => '1440p Très faible';

  @override
  String get quality1080pHigh => '1080p Haute';

  @override
  String get quality1080pMedium => '1080p Moyenne';

  @override
  String get quality1080pLow => '1080p Faible';

  @override
  String get quality1080pVeryLow => '1080p Très faible';

  @override
  String get quality720pHigh => '720p Haute';

  @override
  String get quality720pMedium => '720p Moyenne';

  @override
  String get quality720pLow => '720p Faible';

  @override
  String get quality720pVeryLow => '720p Très faible';

  @override
  String get quality480pHigh => '480p Haute';

  @override
  String get quality480pMedium => '480p Moyenne';

  @override
  String get quality480pLow => '480p Faible';

  @override
  String get quality480pVeryLow => '480p Très faible';

  @override
  String get quality360pHigh => '360p Haute';

  @override
  String get quality360pMedium => '360p Moyenne';

  @override
  String get quality360pLow => '360p Faible';

  @override
  String get quality360pVeryLow => '360p Très faible';

  @override
  String get mute => 'Couper le son';

  @override
  String get ok => 'OK';

  @override
  String get selectVideo => 'Sélectionner une vidéo';

  @override
  String get videoLoading => 'Chargement de la vidéo…';

  @override
  String get modeNormal => 'Normal';

  @override
  String get modeExpert => 'Expert';

  @override
  String get invalidVideoFile =>
      'Veuillez sélectionner un fichier vidéo valide.';

  @override
  String sharedVideoReadError(String button) {
    return 'Impossible de lire la vidéo partagée. Ouvrez-la dans l\'application via « $button ».';
  }

  @override
  String get fileLoadError =>
      'Impossible de lire la vidéo. Copiez-la dans la mémoire interne et réessayez.';

  @override
  String get errorDetails => 'Détails';

  @override
  String get previewNotAvailable =>
      'Aperçu indisponible. La vidéo peut tout de même être convertie.';

  @override
  String get previewNotAvailableLabel =>
      'Aperçu indisponible\n(Résolution trop élevée pour cet appareil)';

  @override
  String get noVideoLoaded => 'Veuillez d\'abord charger une vidéo.';

  @override
  String get cancelConversionTitle => 'Annuler la conversion ?';

  @override
  String get cancelConversionContent =>
      'Le traitement effectué jusqu\'à présent sera perdu.';

  @override
  String get continueConversion => 'Continuer';

  @override
  String get cancel => 'Annuler';

  @override
  String get discardVideoTitle => 'Supprimer la vidéo ?';

  @override
  String get discardVideoContent =>
      'La vidéo convertie sera supprimée et ne sera pas enregistrée.';

  @override
  String get keep => 'Conserver';

  @override
  String get discard => 'Supprimer';

  @override
  String get save => 'Enregistrer';

  @override
  String get saveVideoDialogTitle => 'Enregistrer la vidéo';

  @override
  String get savedSuccess => 'Enregistré !';

  @override
  String get open => 'Ouvrir';

  @override
  String get openGallery => 'Ouvrir la galerie';

  @override
  String get openVideo => 'Ouvrir la vidéo';

  @override
  String get autoSaveTitle =>
      'Enregistrer automatiquement les vidéos dans la galerie';

  @override
  String get autoSaveSubtitle =>
      'Les vidéos sont enregistrées automatiquement après la conversion.';

  @override
  String get videoCodecTitle => 'Codec vidéo';

  @override
  String get videoCodecSubtitle =>
      'Codec vidéo pour les conversions en mode normal';

  @override
  String get videoCodecInfoTitle => 'H.264, H.265/HEVC ou AV1 ?';

  @override
  String get videoCodecInfoContent =>
      'H.264 offre la meilleure compatibilité et une conversion généralement plus rapide.\n\nH.265/HEVC peut produire des fichiers plus petits avec une qualité d’image comparable, mais la conversion prend plus de temps. Les appareils ou applications plus anciens peuvent ne pas lire le résultat.\n\nAV1 est un codec moderne conçu pour produire de petits fichiers. Les appareils et applications plus anciens ne peuvent souvent pas lire le résultat.\n\nTous les encodeurs sont inclus dans l’application et ne dépendent pas des codecs installés sur l’appareil.';

  @override
  String get saveError =>
      'Erreur lors de l\'enregistrement. L\'espace de stockage est peut-être insuffisant.';

  @override
  String get saveErrorOutOfMemory =>
      'Il n\'y a pas assez de mémoire pour enregistrer ce fichier. Essayez avec un clip plus court ou une qualité inférieure.';

  @override
  String get conversionDone => 'Terminé !';

  @override
  String conversionProgress(String percent) {
    return 'Conversion : $percent%';
  }

  @override
  String conversionFailed(String error) {
    return 'Échec de la conversion : $error';
  }

  @override
  String get settingsTitle => 'Paramètres';

  @override
  String get licensesTitle => 'Licences';

  @override
  String get licensesSubtitle => 'Licences open source de cette application';

  @override
  String get gplLicenseTitle => 'Texte de la licence GPL-3.0';

  @override
  String get sourceCodeTitle => 'Code source (GitHub)';

  @override
  String get privacyPolicyTitle => 'Politique de confidentialité';

  @override
  String get adConsentTitle => 'Paramètres de confidentialité';

  @override
  String get imprintTitle => 'Mentions légales';

  @override
  String get linkOpenError => 'Impossible d\'ouvrir le lien.';

  @override
  String get muteTooltip => 'Explication de l\'option « Couper le son »';

  @override
  String get muteInfoContent =>
      'Supprime complètement le son de la vidéo convertie.\n\nUtile, par exemple, pour supprimer les bruits de fond ou réduire la taille du fichier.';

  @override
  String estimatedSize(String size) {
    return 'Taille estimée : $size Mo';
  }

  @override
  String get convertButton => 'Convertir';

  @override
  String get crfLabel => 'Qualité vidéo (CRF)';

  @override
  String get crfInfoTitle => 'CRF — Qualité vidéo';

  @override
  String get crfInfoContent =>
      '18 → pratiquement sans perte visuelle\n23 → standard (bon équilibre)\n28 → perte de qualité visible\n51 → qualité la plus basse\n\nRecommandation : 18–28\n\nH.265 : 28 donne des fichiers beaucoup plus petits, avec une qualité légèrement inférieure à celle de H.264 à 23.';

  @override
  String get crfInfoContentWideScale =>
      '25 → pratiquement sans perte visuelle\n30 → standard (bon équilibre)\n38 → perte de qualité visible\n63 → qualité la plus basse\n\nRecommandation : 25–38\n\nVP9 et AV1 utilisent une échelle de 0 à 63 : à valeur égale, la qualité obtenue diffère de celle obtenue avec H.264/H.265.';

  @override
  String get resolutionLabel => 'Résolution';

  @override
  String get resolutionInfoTitle => 'Résolutions courantes';

  @override
  String get resolutionInfoContent =>
      '3840 × 2160 — 4K UHD\n2560 × 1440 — 2K QHD\n1920 × 1080 — Full HD\n1280 × 720 — HD\n 854 × 480 — 480p\n 640 × 360 — 360p\n 426 × 240 — 240p\n\nAstuce : laisser un champ vide = l\'autre est calculé proportionnellement.';

  @override
  String get widthLabel => 'Largeur';

  @override
  String get heightLabel => 'Hauteur';

  @override
  String get emptyEqualsOriginal => 'Vide = Original';

  @override
  String get fpsLabel => 'FPS';

  @override
  String get fpsInfoTitle => 'Images par seconde';

  @override
  String get fpsInfoContent =>
      'Orig → Conserver le nombre d\'images par seconde de la vidéo source\n24 → Norme cinéma\n25 → Norme PAL/TV (Europe)\n30 → NTSC/TV, réseaux sociaux\n60 → Fluide, jeux vidéo, sport';

  @override
  String get audioBitrateLabel => 'Débit audio';

  @override
  String get silent => 'Silence';

  @override
  String get audioBitrateInfoContent =>
      'Silence → pas d\'audio\n64 kbps → voix, podcasts\n96 kbps → bonne qualité vocale\n128 kbps → musique standard\n192 kbps → haute qualité audio\n320 kbps → qualité MP3 maximale';

  @override
  String get audioCodecLabel => 'Codec audio';

  @override
  String get expertVideoCodecInfoContent =>
      'H.264 → meilleure compatibilité et encodage généralement plus rapide\nH.265 → fichiers plus petits à qualité comparable, encodage plus lent\nVP9 → codec ouvert efficace pour WebM et MKV, encodage logiciel plus lent\nAV1 → codec moderne pour petits fichiers, encodage uniquement logiciel\nXvid → ancien codec MPEG-4 pour AVI et lecteurs anciens\n\nLes formats de sortie disponibles dépendent des codecs vidéo et audio sélectionnés.';

  @override
  String get xvidLegacyLabel => 'Xvid (ancien)';

  @override
  String get av1SlowHint =>
      'L\'AV1 est encodé uniquement en logiciel et est nettement plus lent que H.264/H.265.';

  @override
  String get av1HighResHint =>
      'Au-delà de 720p, il vaut mieux réduire la résolution au préalable.';

  @override
  String get audioCodecInfoContent =>
      'AAC → standard pour MP4, meilleure compatibilité\nMP3 → codec ancien très répandu\nOpus → moderne et efficace, idéal pour WebM et MKV\nAC3 → Dolby Digital, uniquement pour les sources surround (≥ 3 canaux)\nVorbis → codec ouvert pour WebM et MKV\n\nLes formats de sortie incompatibles sont automatiquement désactivés.';

  @override
  String get outputFormatLabel => 'Format de sortie';

  @override
  String get outputFormatInfoContent =>
      'MP4 → universel, meilleure compatibilité\nMKV → conteneur flexible pour tous les codecs proposés\nMOV → flux de travail Apple/QuickTime\nAVI → ancien format avec Xvid\nMPEG-TS → flux de transport pour la TV et le streaming\nWebM → format web moderne avec VP9 et Opus ou Vorbis\n\nLes formats incompatibles apparaissent estompés. Leur sélection applique automatiquement le codec vidéo par défaut et, si nécessaire, un codec audio compatible.';

  @override
  String compatibleFormatsHint(
    String videoCodec,
    String audioCodec,
    String formats,
  ) {
    return '$videoCodec + $audioCodec est pris en charge par : $formats';
  }

  @override
  String outputFormatAdjusted(String format) {
    return 'Le format de sortie a été remplacé par $format.';
  }

  @override
  String get orig => 'Orig';

  @override
  String get resolutionExplainTitle => 'Que signifient les résolutions ?';

  @override
  String get resolutionExplainContent =>
      '360p (640×360) → fichier très petit,\n par exemple pour WhatsApp\n\n480p (854×480) → définition standard (SD)\n\n720p (1280×720) → HD, adapté aux appareils mobiles\n\n1080p (1920×1080) → Full HD, standard pour\n YouTube et la télévision\n\n« Haute », « Moyenne » et « Faible » indiquent la qualité pour une même résolution — plus la qualité est élevée, plus le fichier est volumineux.';

  @override
  String get resolutionTooltip => 'Explication des résolutions';

  @override
  String get trimArea => 'Zone de découpe';

  @override
  String trimStartLabel(String time) {
    return 'Début : $time';
  }

  @override
  String trimEndLabel(String time) {
    return 'Fin : $time';
  }

  @override
  String get trimStartHere => 'Début ici';

  @override
  String get trimEndHere => 'Fin ici';

  @override
  String get trimNudgeEarlier => '0,1 s plus tôt';

  @override
  String get trimNudgeLater => '0,1 s plus tard';

  @override
  String get adLoading => 'Chargement de la publicité…';

  @override
  String get convertedPrefix => 'converti_';

  @override
  String get removeAdsTitle => 'Supprimer les publicités';

  @override
  String removeAdsSubtitle(String price) {
    return 'Achat unique – $price';
  }

  @override
  String get removeAdsActiveTitle => 'Sans publicité ✓';

  @override
  String get removeAdsActiveSubtitle => 'Merci pour votre soutien !';

  @override
  String get restorePurchasesTitle => 'Restaurer l\'achat';

  @override
  String get purchaseButton => 'Acheter';

  @override
  String get purchaseError => 'Échec de l\'achat. Veuillez réessayer.';

  @override
  String get purchaseSuccess => 'Merci ! Les publicités ont été désactivées.';

  @override
  String get appName => 'Convertisseur Vidéo';

  @override
  String get audioOnly => 'Audio uniquement';

  @override
  String get audioOnlyTooltip => 'Explication de l\'option Audio uniquement';

  @override
  String get audioOnlyInfoContent =>
      'Extrait uniquement la piste audio de la vidéo – pas d\'image.\n\nMode Normal : MP3 à 192 kbps.\nMode Expert : codec et débit binaire définis dans les paramètres audio.\n\nUtile pour enregistrer, par exemple, de la musique ou des podcasts à partir de vidéos.';

  @override
  String get aspectLocked => 'Format d\'image verrouillé';

  @override
  String get aspectUnlocked => 'Format d\'image libre';

  @override
  String get cpuWarningTitle => 'Fichier volumineux';

  @override
  String get cpuWarningContent =>
      'Cette vidéo dépasse 5 minutes. Sur les appareils plus anciens, la conversion peut entraîner une utilisation élevée du processeur – c\'est normal.\n\nVous pouvez simplement poser votre téléphone. L\'application continue de fonctionner en arrière-plan.';

  @override
  String get cpuWarningCheckbox => 'Ne plus afficher';

  @override
  String get storageWarningTitle => 'Espace de stockage insuffisant';

  @override
  String storageWarningContent(String available, String required) {
    return 'Il ne reste plus que $available Mo d\'espace libre sur votre appareil. La conversion nécessite environ $required Mo. Veuillez libérer de l\'espace au préalable.';
  }

  @override
  String get feedbackTitle => 'Commentaires et assistance';

  @override
  String get feedbackSubtitle =>
      'Signaler des bugs, proposer des améliorations ou envoyer des commentaires';

  @override
  String get feedbackCategoryLabel => 'Catégorie';

  @override
  String get feedbackCategoryBug => 'Signaler un bug';

  @override
  String get feedbackCategoryFeature => 'Suggestion d\'amélioration';

  @override
  String get feedbackCategoryFeedback => 'Commentaires généraux';

  @override
  String get feedbackMessageHint => 'Décrivez votre demande…';

  @override
  String get feedbackSendButton => 'Envoyer';

  @override
  String get notificationPermissionTitle => 'Conversion en arrière-plan';

  @override
  String get notificationPermissionContent =>
      'Autorisez les notifications pour que la conversion puisse se poursuivre pendant que vous utilisez d\'autres applications. Sans cette autorisation, l\'application doit rester ouverte.';

  @override
  String get notificationPermissionNotNow => 'Pas maintenant';

  @override
  String get notificationPermissionAllow => 'Autoriser';

  @override
  String get notificationPermissionDenied =>
      'Pour convertir en arrière-plan, activez les notifications dans « Paramètres ».';

  @override
  String get notificationPermissionOpenSettings => 'Paramètres';

  @override
  String get backButton => 'Retour';

  @override
  String get appSettingsTitle => 'Paramètres de l\'application';

  @override
  String get appSettingsSubtitle =>
      'Enregistrement automatique et paramètres de confidentialité';

  @override
  String get openSourceTitle => 'Open Source';

  @override
  String get openSourceSubtitle => 'Licences et code source';

  @override
  String get openSourceLicensesTitle => 'Licences Open Source';

  @override
  String get legalSectionTitle => 'Mentions légales';

  @override
  String get proSectionTitle => 'Pro';

  @override
  String get encodingModeLabel => 'Mode d\'encodage';

  @override
  String get encodingModeCrf => 'Qualité (CRF)';

  @override
  String get encodingModeBitrate => 'Débit binaire';

  @override
  String get audioTrackLabel => 'Piste audio';

  @override
  String get audioTrackAll => 'Toutes les pistes audio';

  @override
  String get audioTrackDefault => 'Piste par défaut';

  @override
  String get audioTrackInfoContent =>
      'Certaines vidéos contiennent plusieurs pistes audio, par exemple dans différentes langues. Choisissez celle à conserver.\n\nSi vous conservez toutes les pistes audio, le fichier sera plus volumineux. Vous ne pourrez passer de l\'une à l\'autre que dans les lecteurs compatibles.\n\nL\'aperçu peut lire une autre piste audio.';

  @override
  String get audioChannelsLabel => 'Canaux audio';

  @override
  String get audioChannelsInfoContent =>
      'Original → conserver la configuration des canaux source\nStéréo → 2.0 (mixage vers le bas si nécessaire)\nMono → 1 canal (fichier le plus petit)\n5.1 → son surround 6 canaux (uniquement pour les sources surround)\n\nLe mixage vers le bas (par ex. 5.1 → Stéréo) est pris en charge. Le mixage vers le haut n\'est pas proposé.';

  @override
  String get audioChannelOriginal => 'Original';

  @override
  String get audioChannelStereo => 'Stéréo';

  @override
  String get audioChannelMono => 'Mono';

  @override
  String get targetBitrateLabel => 'Débit binaire cible';

  @override
  String get targetBitrateInfoTitle => 'Débit binaire cible';

  @override
  String get targetBitrateInfoContent =>
      '500 kbps–2 Mbps → forte compression, pour la messagerie\n4–8 Mbps → qualité normale/bonne en 1080p\n12 Mbps → qualité élevée en 1080p / faible en 4K\n20 Mbps → qualité de streaming en 4K\n\nValeur personnalisée : utilisez l\'icône en forme de crayon (500–100000 kbps)\n\nContrairement au CRF, la qualité peut varier d\'une scène à l\'autre. Utilisez le CRF pour obtenir de meilleurs résultats avec une taille de fichier identique.';

  @override
  String get targetBitrateWideScaleHint =>
      'VP9 et AV1 atteignent la même qualité avec environ la moitié de ces débits.';

  @override
  String get rateAppTitle => 'Évaluer l\'application';

  @override
  String get proHintTitle => 'Utiliser sans publicité';

  @override
  String get proHintBody =>
      'Un achat unique vous permet de supprimer définitivement les publicités de l\'application.';

  @override
  String get proHintLater => 'Plus tard';

  @override
  String get restoreError =>
      'Impossible de restaurer les achats. Le Play Store est actuellement indisponible. Veuillez réessayer.';

  @override
  String get restoreNoPurchases => 'Aucun achat antérieur n\'a été trouvé.';

  @override
  String get hdrCodecSwitched =>
      'Vidéo HDR détectée — H.265 sera utilisé pour cette vidéo afin de préserver les couleurs.';

  @override
  String get themeTitle => 'Apparence';

  @override
  String get themeSubtitle => 'Réglage système ou thème clair/sombre';

  @override
  String get themeSystem => 'Système';

  @override
  String get themeLight => 'Clair';

  @override
  String get themeDark => 'Sombre';

  @override
  String get targetBitrateEditTooltip => 'Saisir le débit';

  @override
  String targetBitrateRangeHint(String range) {
    return 'Plage autorisée : $range';
  }

  @override
  String get hwEncoderTitle => 'Encodeur matériel (rapide)';

  @override
  String get hwEncoderSubtitle =>
      'Beaucoup plus rapide, mais nécessite environ le double du débit binaire pour la même qualité. Mode débit binaire uniquement.';

  @override
  String get hwEncoderHdrHint =>
      'Vidéo HDR — elle sera convertie avec l\'encodeur logiciel afin de préserver le HDR.';

  @override
  String get hwEncoderFallback =>
      'Échec de l\'encodeur matériel — conversion avec l\'encodeur logiciel.';

  @override
  String hwEncoderContainerHint(String format) {
    return 'L\'encodeur matériel ne prend pas en charge $format — ce format sera converti avec l\'encodeur logiciel.';
  }

  @override
  String get hwEncoderDisabledForCrf =>
      'Encodeur matériel désactivé — il ne prend en charge que le mode débit binaire.';

  @override
  String get resolutionPresetLabel => 'Préréglage';

  @override
  String get resolutionOriginal => 'Originale';

  @override
  String get resolutionCustom => 'Personnalisée';

  @override
  String get aspectRatioLabel => 'Format d\'image';

  @override
  String get aspectOriginal => 'Original';

  @override
  String get aspectCustom => 'Personnalisé';

  @override
  String get fitModeLabel => 'Ajustement';

  @override
  String get fitPad => 'Bandes';

  @override
  String get fitCrop => 'Recadrer';

  @override
  String get fitStretch => 'Étirer';

  @override
  String get fitModeInfoContent =>
      'La cible a un format d\'image différent de celui de la vidéo.\n\nBandes → toute l\'image reste visible, des bandes noires comblent le reste\nRecadrer → le centre est découpé, les bords sont perdus\nÉtirer → l\'image est déformée pour remplir le cadre';

  @override
  String get deleteOriginal => 'Supprimer l\'original';

  @override
  String get originalTrashed =>
      'Original déplacé dans la corbeille — vous pouvez l\'y restaurer.';

  @override
  String get originalTrashFailed => 'Impossible de supprimer l\'original.';

  @override
  String get burnInSubtitlesLabel => 'Ajouter des sous-titres';

  @override
  String get burnInSubtitlesInfoContent =>
      'Permanents : les sous-titres sont inscrits dans l\'image de la vidéo. Ils sont visibles dans tous les lecteurs et ne peuvent plus être désactivés. Sur les vidéos qui restent en HDR, ils peuvent paraître très lumineux.\n\nActivables : les sous-titres sont ajoutés sous forme de piste distincte, à activer ou désactiver dans le lecteur. Tous les lecteurs ne les affichent pas et ils sont souvent perdus lors du partage de la vidéo. Non disponible pour AVI et MPEG-TS.\n\nPrend en charge les fichiers SRT et ASS. La mise en forme et les positions ASS sont entièrement conservées avec « Permanents » et dans les fichiers MKV. Les autres formats ne conservent qu\'une partie de la mise en forme et aucune position.';

  @override
  String get subtitleModeBurnIn => 'Permanents';

  @override
  String get subtitleModeTrack => 'Activables';

  @override
  String get subtitleTrackEmpty =>
      'Il n\'y a aucun sous-titre dans la partie sélectionnée de la vidéo.';

  @override
  String get sharedVideoBusy =>
      'Terminez d\'abord la conversion en cours, puis partagez à nouveau la vidéo.';

  @override
  String get burnInSubtitlesSelect => 'Sélectionner un fichier SRT ou ASS';

  @override
  String get burnInSubtitlesRemove => 'Retirer le fichier de sous-titres';

  @override
  String get burnInSubtitlesUnsupported =>
      'Veuillez sélectionner un fichier .srt ou .ass.';

  @override
  String get burnInSubtitlesInvalid =>
      'Ce fichier de sous-titres est illisible ou ne contient aucun sous-titre valide.';

  @override
  String get burnInSubtitlesMissing =>
      'Le fichier de sous-titres n\'est plus disponible. Veuillez le sélectionner à nouveau.';

  @override
  String get subtitleTextSizeLabel => 'Taille du texte';

  @override
  String get subtitleTextSizeSmall => 'Petite';

  @override
  String get subtitleTextSizeMedium => 'Moyenne';

  @override
  String get subtitleTextSizeLarge => 'Grande';

  @override
  String get subtitlePositionLabel => 'Position';

  @override
  String get subtitlePositionBottom => 'En bas';

  @override
  String get subtitlePositionTop => 'En haut';

  @override
  String get subtitleBackgroundTitle => 'Fond gris';

  @override
  String batchSummary(int count, String duration) {
    return '$count vidéos · $duration';
  }

  @override
  String get batchOnlySingleHint =>
      'Le découpage et les sous-titres ne sont disponibles que pour une seule vidéo.';

  @override
  String batchUnreadable(int count) {
    return 'Certaines vidéos n\'ont pas pu être lues et ont été ignorées ($count).';
  }

  @override
  String batchTruncated(int max) {
    return 'Seules les $max premières vidéos ont été ajoutées.';
  }

  @override
  String get batchRemoveVideo => 'Retirer';

  @override
  String get batchAudioFolderTitle => 'Enregistrer les fichiers audio';

  @override
  String get batchAudioFolderContent =>
      'Choisissez un dossier pour les fichiers audio. Tous les fichiers de ce lot y seront enregistrés.';

  @override
  String get batchChooseFolder => 'Choisir un dossier';

  @override
  String batchProgressTitle(int current, int total) {
    return 'Vidéo $current sur $total';
  }

  @override
  String get batchSkipVideo => 'Passer la vidéo';

  @override
  String get batchCancelContent =>
      'Les vidéos déjà terminées restent enregistrées.';

  @override
  String get batchStatusWaiting => 'En attente';

  @override
  String get batchStatusSaved => 'Enregistrée';

  @override
  String get batchStatusFailed => 'Échec';

  @override
  String get batchStatusSkipped => 'Ignorée';

  @override
  String batchResult(int saved, int total) {
    return '$saved sur $total enregistrées';
  }

  @override
  String get batchDeleteOriginals => 'Supprimer les originaux';

  @override
  String get batchOriginalsTrashed =>
      'Originaux déplacés dans la corbeille — vous pouvez les y restaurer.';

  @override
  String get batchStatusNoAudio => 'Sans son';

  @override
  String get noAudioTrack => 'Cette vidéo n\'a pas de piste audio.';

  @override
  String get batchNoAudioTracks => 'Aucune de ces vidéos n\'a de piste audio.';

  @override
  String get welcomeTitle => 'Bienvenue dans Convertisseur Vidéo';

  @override
  String welcomeIntro(String selectButton, String convertButton) {
    return 'Appuyez sur « $selectButton », choisissez une qualité, puis appuyez sur « $convertButton ». Tout se passe directement sur votre téléphone, vos vidéos ne sont envoyées nulle part.';
  }

  @override
  String get welcomeDiscover => 'Découvrez d\'autres possibilités';

  @override
  String get welcomeBatchTitle => 'Plusieurs vidéos à la fois';

  @override
  String get welcomeBatchDescription =>
      'Sélectionnez plusieurs vidéos dans le sélecteur. Elles sont converties l\'une après l\'autre avec les mêmes réglages.';

  @override
  String get welcomeShareTitle => 'Directement depuis la galerie';

  @override
  String get welcomeShareDescription =>
      'Dans la galerie, appuyez sur « Partager » sur une vidéo et choisissez « Convertisseur Vidéo ».';

  @override
  String get welcomeExpertTitle => 'Mode Expert';

  @override
  String get welcomeExpertDescription =>
      'Choisissez vous-même le codec, le format, la résolution et le débit binaire, et ajoutez des sous-titres.';

  @override
  String get welcomeOutro => 'Bonnes conversions !';

  @override
  String get welcomeStart => 'C\'est parti';

  @override
  String get presetLabel => 'Préréglage';

  @override
  String get presetDefault => 'Par défaut';

  @override
  String get presetModified => 'Préréglage (modifié)';

  @override
  String get presetNew => 'Nouveau préréglage';

  @override
  String get presetSave => 'Enregistrer le préréglage';

  @override
  String get presetName => 'Nom';

  @override
  String get presetSaveHint =>
      'Le fichier de sous-titres et la zone de découpe ne sont pas enregistrés.';

  @override
  String get presetNameTaken => 'Ce nom est déjà utilisé.';

  @override
  String presetOverwriteContent(String name) {
    return '« $name » existe déjà. Le remplacer ?';
  }

  @override
  String get presetOverwrite => 'Remplacer';

  @override
  String get presetRename => 'Renommer le préréglage';

  @override
  String get presetDelete => 'Supprimer le préréglage';

  @override
  String presetDeleteContent(String name) {
    return 'Supprimer le préréglage « $name » ?';
  }

  @override
  String presetSaved(String name) {
    return 'Préréglage « $name » enregistré.';
  }

  @override
  String get normalSubtitlesInfoContent =>
      'Les sous-titres sont incrustés définitivement dans l\'image. Ils sont visibles dans tous les lecteurs et ne peuvent plus être désactivés.\n\nFichiers SRT et ASS pris en charge. La taille du texte, la position et les sous-titres activables sont disponibles en mode Expert.';

  @override
  String get streamCopyLabel => 'Original (copier)';

  @override
  String get streamCopyInfoContent =>
      'Original (copier) conserve la piste telle quelle, sans réencodage. C\'est très rapide et sans perte de qualité, mais le fichier ne devient pas plus petit. Les formats incompatibles avec le codec sont désactivés.';

  @override
  String get streamCopyVideoUse =>
      'Pratique si vous voulez convertir uniquement le son et garder l\'image inchangée.';

  @override
  String get streamCopyAudioUse =>
      'Recommandé si vous voulez convertir uniquement la vidéo et garder le son inchangé.';

  @override
  String get streamCopyVideoHint =>
      'La vidéo est copiée sans modification. La qualité, la résolution et la fréquence d\'images restent celles de l\'original.';

  @override
  String streamCopyStartHint(String time) {
    return 'Une vidéo copiée ne peut commencer que sur une image clé. Elle commencera à $time.';
  }

  @override
  String streamCopySubtitlesHint(String format) {
    return '$format ne peut pas contenir de sous-titres lorsque la vidéo est copiée. Choisissez un autre format ou supprimez les sous-titres.';
  }

  @override
  String streamCopyBatchHint(int count) {
    return 'Vidéos impossibles à copier qui seront réencodées : $count';
  }
}
