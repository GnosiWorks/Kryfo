// SPDX-License-Identifier: GPL-3.0-or-later
// words that name the phone, with a computer's own where the meaning differs.
// the phone's words never change: each pair is <key> and <key>Desk
import '../desktop/desktop_mode.dart' show onDesktop;
import 'app_localizations.dart';

/// the keys that have a computer's wording, for the tests
const deskWordKeys = [
  'appearanceWallpaperHint',
  'appAnAttachmentCouldNot',
  'appScanTheirCodeOr',
  'backupACopyToKeep',
  'backupTheFileTakesThis',
  'backupOneEncryptedFileYourIdentityYour',
  'backupMoveReachedTitle',
  'backupMoveReachedLine',
  'backupNoSpace',
  'commonPhoneFull',
  'bridgesClockWrong',
  'bridgesClockWrongFix',
  'backupMoveHiddenStay',
  'chatGifFromPhone',
  'chatJustForYouNever',
  'chatEveryMessageHereIs',
  'chatShotsWhenTheyUpdate',
  'roomShotsBlocked',
  'roomShotsAlwaysOn',
  'groupShotsBlocksAll',
  'groupShotsOnForAll',
  'groupShotsOnAdminOnly',
  'groupShotsBlockedHere',
  'groupShotsStarted',
  'contactStaysOnThisPhone',
  'contactMessagesAndContactGone',
  'contactEveryMessageAndThe',
  'donateGivesReceipt',
  'groupChatGifFromPhone',
  'groupInfoEveryMessageHereIs',
  'groupInfoEverythingInItIs',
  'groupInfoLeaveGroupLine',
  'groupInfoLeaveGroupAdmin',
  'groupInfoLeaveRoomMaker',
  'groupInfoEndGroupLine',
  'groupInfoEndGroupDetail',
  'groupAdminGoneLine',
  'handleIsNotYoursOn',
  'handleTheRegistryHoldsIt',
  'handleForgetItOnThis',
  'handleCheckClock',
  'homeScanTheirCodeSend',
  'homeMessagesAndContactGone',
  'homeEveryMessageWithGoes',
  'homeOnlyOnThisPhone',
  'linkNoAppOpens',
  'movedWipeThisPhone',
  'movedKryfoWillCloseNow',
  'movedIsNowOnAnother',
  'movedWipeThisPhone2',
  'notesDeleteAllLine',
  'notesGoneFromThisPhone',
  'notesOnlyOnThisPhone',
  'notesJotAnythingDownIt',
  'notesExportHoldsInstaller',
  'onboardingGeneratedFromAKey',
  'onboardingYourIdentityLivesOn',
  'pairCodeOldCode',
  'pairCodeBothNeed06',
  'restoreReplaceTheAccountOn',
  'restoreTheRegistryDidNot',
  'restoreKryfoWillCloseNow',
  'restoreAnythingSentToYou',
  'restoreTheOldPhoneStops',
  'restoreIfThePhoneThis',
  'restoreABackupBringsBack',
  'roomCreateARoomThatEnds',
  'savedChatGone',
  'seenScamShieldRequestsOnly',
  'seenAPreviewIsFetched',
  'seenASeizedUnlockedPhone',
  'seenIfSomeoneHoldsYour',
  'seenHonestAboutTheLast',
  'settingsIdentityMessagesContactsAnd',
  'settingsWipeKryfoFromThis',
  'settingsScamShieldHint',
  'transportNothingHereLeavesThe',
  'transportWithNoContactsThe',
  'whyKryfoNoAccountNoPhone',
  'bootFailedKeysDidNotAnswer',
  'bootFailedStartFreshLine',
  'bootFailedStartFreshSure',
  'torBootSplashMadeOnThisPhone',
  'bridgesPasteTheLineThey',
  'bridgesPasteOrScanALine',
  'languageMatchPhone',
  'languageMatchPhoneValue',
  'videoViewerCannotPlay',
  'searchIntroLine',
  'inviteNotYet',
  'devWhoAnon',
  'devWhoNothingYet',
  'devNamelessLine',
  'nameTakenTombLine',
  'notThemSheetLine',
  'gifOptInWhereToTurnOff',
  'gifSavedOnPhone',
  'gifPhoneTab',
  'gifFavKept',
  'gifPhoneLine',
  'voiceNoRoom',
  'translatePackTitle',
  'translatePackLine',
  'translatePackLineTwo',
  'translatePackLineFast',
  'translatePackLineTwoFast',
  'translateWaitsWifi',
  'translateLanguagesHint',
  'translatePackNoLib',
  'translateInstalled',
  'translateNeedsWifi',
  'translateFailNoEngine',
  'translateSettingsHint',
  'translatePrivacyNote',
  'translatePrivacyNoteFast',
  'translatePrivacyKept',
  'voiceModelPrivacy',
  'voiceKeptNote',
  'notificationsLead',
  'photoOnlyHere',
  'photoOnlyHereLine',
  'myKryfoPointYourPhonesAt',
  'pinsThePinGoesAnd',
  'pinsTurnOffWithDecoy',
  'pinsAdvancedLine',
  'pinsWipeLine',
  'flowWipe1',
  'flowLaw',
  'flowVaultReplace',
  'howVault',
  'flowVaultPassLine',
  'flowDecoyShade',
  'bridgesThisNetworkWantsA',
  'devicesThisPhone',
  'devicesThisPhoneOnly',
  'devicesOnlyThisPhone',
  'devicesHiddenStay',
  'savedLongPressAnyMessage',
  'chatFailedTapToRetry',
  'groupChatTapToRetry',
  'notesHoldHint',
  'pinsNothingPinnedHereYet',
  'chatGallery',
  'groupChatGallery',
  'photoChoose',
  'wallpaperFromYourPhotos',
  'notificationsSoundAndVibration',
  'cleanCouldNotSaveIt',
  'cleanEverythingStaysOnThis',
  'cleanNotEnoughRoomOn',
  'cleanPicturesOver64Mb',
  'cleanSaveToGallery',
  'cleanSavedToYourGallery',
  'cleanTheAppThatShared',
  'lockFileEverythingStaysOnThis',
  'lockFileSaveToFiles',
  'openLockedItOpensOnThis',
  'photoKnowsEverythingStaysOnThis',
  'qrCouldNotSaveIt',
  'qrMadeOnThisPhone',
  'toolsEverythingHereHappensOn',
  'toolsPickAPhotoAnd',
];

extension DeskWords on AppLocalizations {
  String get appearanceWallpaperHintShown =>
      onDesktop ? appearanceWallpaperHintDesk : appearanceWallpaperHint;
  String get appAnAttachmentCouldNotShown =>
      onDesktop ? appAnAttachmentCouldNotDesk : appAnAttachmentCouldNot;
  String get appScanTheirCodeOrShown =>
      onDesktop ? appScanTheirCodeOrDesk : appScanTheirCodeOr;
  String get backupACopyToKeepShown =>
      onDesktop ? backupACopyToKeepDesk : backupACopyToKeep;
  String get backupTheFileTakesThisShown =>
      onDesktop ? backupTheFileTakesThisDesk : backupTheFileTakesThis;
  String get backupOneEncryptedFileYourIdentityYourShown => onDesktop
      ? backupOneEncryptedFileYourIdentityYourDesk
      : backupOneEncryptedFileYourIdentityYour;
  String get backupMoveReachedTitleShown =>
      onDesktop ? backupMoveReachedTitleDesk : backupMoveReachedTitle;
  String get backupMoveReachedLineShown =>
      onDesktop ? backupMoveReachedLineDesk : backupMoveReachedLine;
  String get backupNoSpaceShown =>
      onDesktop ? backupNoSpaceDesk : backupNoSpace;
  String get backupMoveHiddenStayShown =>
      onDesktop ? backupMoveHiddenStayDesk : backupMoveHiddenStay;
  String get chatGifFromPhoneShown =>
      onDesktop ? chatGifFromPhoneDesk : chatGifFromPhone;
  String get chatJustForYouNeverShown =>
      onDesktop ? chatJustForYouNeverDesk : chatJustForYouNever;
  String get chatEveryMessageHereIsShown =>
      onDesktop ? chatEveryMessageHereIsDesk : chatEveryMessageHereIs;
  String get roomShotsBlockedShown =>
      onDesktop ? roomShotsBlockedDesk : roomShotsBlocked;
  String get roomShotsAlwaysOnShown =>
      onDesktop ? roomShotsAlwaysOnDesk : roomShotsAlwaysOn;
  String get groupShotsBlocksAllShown =>
      onDesktop ? groupShotsBlocksAllDesk : groupShotsBlocksAll;
  String get groupShotsOnForAllShown =>
      onDesktop ? groupShotsOnForAllDesk : groupShotsOnForAll;
  String get groupShotsOnAdminOnlyShown =>
      onDesktop ? groupShotsOnAdminOnlyDesk : groupShotsOnAdminOnly;
  String get groupShotsBlockedHereShown =>
      onDesktop ? groupShotsBlockedHereDesk : groupShotsBlockedHere;
  String get groupShotsStartedShown =>
      onDesktop ? groupShotsStartedDesk : groupShotsStarted;
  String get chatShotsWhenTheyUpdateShown =>
      onDesktop ? chatShotsWhenTheyUpdateDesk : chatShotsWhenTheyUpdate;
  String get contactStaysOnThisPhoneShown =>
      onDesktop ? contactStaysOnThisPhoneDesk : contactStaysOnThisPhone;
  String get contactMessagesAndContactGoneShown => onDesktop
      ? contactMessagesAndContactGoneDesk
      : contactMessagesAndContactGone;
  String get contactEveryMessageAndTheShown =>
      onDesktop ? contactEveryMessageAndTheDesk : contactEveryMessageAndThe;
  String get donateGivesReceiptShown =>
      onDesktop ? donateGivesReceiptDesk : donateGivesReceipt;
  String get groupChatGifFromPhoneShown =>
      onDesktop ? groupChatGifFromPhoneDesk : groupChatGifFromPhone;
  String get groupInfoEveryMessageHereIsShown =>
      onDesktop ? groupInfoEveryMessageHereIsDesk : groupInfoEveryMessageHereIs;
  String get groupInfoEverythingInItIsShown =>
      onDesktop ? groupInfoEverythingInItIsDesk : groupInfoEverythingInItIs;
  String get groupInfoLeaveGroupLineShown =>
      onDesktop ? groupInfoLeaveGroupLineDesk : groupInfoLeaveGroupLine;
  String get groupInfoLeaveGroupAdminShown =>
      onDesktop ? groupInfoLeaveGroupAdminDesk : groupInfoLeaveGroupAdmin;
  String get groupInfoLeaveRoomMakerShown =>
      onDesktop ? groupInfoLeaveRoomMakerDesk : groupInfoLeaveRoomMaker;
  String get groupInfoEndGroupLineShown =>
      onDesktop ? groupInfoEndGroupLineDesk : groupInfoEndGroupLine;
  String get groupInfoEndGroupDetailShown =>
      onDesktop ? groupInfoEndGroupDetailDesk : groupInfoEndGroupDetail;
  String get groupAdminGoneLineShown =>
      onDesktop ? groupAdminGoneLineDesk : groupAdminGoneLine;
  String handleIsNotYoursOnShown(Object handle) =>
      onDesktop ? handleIsNotYoursOnDesk(handle) : handleIsNotYoursOn(handle);
  String handleTheRegistryHoldsItShown(Object handle) => onDesktop
      ? handleTheRegistryHoldsItDesk(handle)
      : handleTheRegistryHoldsIt(handle);
  String get handleForgetItOnThisShown =>
      onDesktop ? handleForgetItOnThisDesk : handleForgetItOnThis;
  String get handleCheckClockShown =>
      onDesktop ? handleCheckClockDesk : handleCheckClock;
  String get homeScanTheirCodeSendShown =>
      onDesktop ? homeScanTheirCodeSendDesk : homeScanTheirCodeSend;
  String get homeMessagesAndContactGoneShown =>
      onDesktop ? homeMessagesAndContactGoneDesk : homeMessagesAndContactGone;
  String homeEveryMessageWithGoesShown(Object c) =>
      onDesktop ? homeEveryMessageWithGoesDesk(c) : homeEveryMessageWithGoes(c);
  String get homeOnlyOnThisPhoneShown =>
      onDesktop ? homeOnlyOnThisPhoneDesk : homeOnlyOnThisPhone;
  String get linkNoAppOpensShown =>
      onDesktop ? linkNoAppOpensDesk : linkNoAppOpens;
  String get movedWipeThisPhoneShown =>
      onDesktop ? movedWipeThisPhoneDesk : movedWipeThisPhone;
  String movedKryfoWillCloseNowShown(Object myId) => onDesktop
      ? movedKryfoWillCloseNowDesk(myId)
      : movedKryfoWillCloseNow(myId);
  String movedIsNowOnAnotherShown(Object myId) =>
      onDesktop ? movedIsNowOnAnotherDesk(myId) : movedIsNowOnAnother(myId);
  String get movedWipeThisPhone2Shown =>
      onDesktop ? movedWipeThisPhone2Desk : movedWipeThisPhone2;
  String get notesDeleteAllLineShown =>
      onDesktop ? notesDeleteAllLineDesk : notesDeleteAllLine;
  String get notesGoneFromThisPhoneShown =>
      onDesktop ? notesGoneFromThisPhoneDesk : notesGoneFromThisPhone;
  String get notesOnlyOnThisPhoneShown =>
      onDesktop ? notesOnlyOnThisPhoneDesk : notesOnlyOnThisPhone;
  String get notesJotAnythingDownItShown =>
      onDesktop ? notesJotAnythingDownItDesk : notesJotAnythingDownIt;
  String get notesExportHoldsInstallerShown =>
      onDesktop ? notesExportHoldsInstallerDesk : notesExportHoldsInstaller;
  String get onboardingGeneratedFromAKeyShown =>
      onDesktop ? onboardingGeneratedFromAKeyDesk : onboardingGeneratedFromAKey;
  String get onboardingYourIdentityLivesOnShown => onDesktop
      ? onboardingYourIdentityLivesOnDesk
      : onboardingYourIdentityLivesOn;
  String get pairCodeOldCodeShown =>
      onDesktop ? pairCodeOldCodeDesk : pairCodeOldCode;
  String get pairCodeBothNeed06Shown =>
      onDesktop ? pairCodeBothNeed06Desk : pairCodeBothNeed06;
  String get restoreReplaceTheAccountOnShown =>
      onDesktop ? restoreReplaceTheAccountOnDesk : restoreReplaceTheAccountOn;
  String restoreTheRegistryDidNotShown(Object mine) => onDesktop
      ? restoreTheRegistryDidNotDesk(mine)
      : restoreTheRegistryDidNot(mine);
  String restoreKryfoWillCloseNowShown(Object haloId) => onDesktop
      ? restoreKryfoWillCloseNowDesk(haloId)
      : restoreKryfoWillCloseNow(haloId);
  String get restoreAnythingSentToYouShown =>
      onDesktop ? restoreAnythingSentToYouDesk : restoreAnythingSentToYou;
  String get restoreTheOldPhoneStopsShown =>
      onDesktop ? restoreTheOldPhoneStopsDesk : restoreTheOldPhoneStops;
  String get restoreIfThePhoneThisShown =>
      onDesktop ? restoreIfThePhoneThisDesk : restoreIfThePhoneThis;
  String get restoreABackupBringsBackShown =>
      onDesktop ? restoreABackupBringsBackDesk : restoreABackupBringsBack;
  String get roomCreateARoomThatEndsShown =>
      onDesktop ? roomCreateARoomThatEndsDesk : roomCreateARoomThatEnds;
  String get savedChatGoneShown =>
      onDesktop ? savedChatGoneDesk : savedChatGone;
  String get seenScamShieldRequestsOnlyShown =>
      onDesktop ? seenScamShieldRequestsOnlyDesk : seenScamShieldRequestsOnly;
  String get seenAPreviewIsFetchedShown =>
      onDesktop ? seenAPreviewIsFetchedDesk : seenAPreviewIsFetched;
  String get seenASeizedUnlockedPhoneShown =>
      onDesktop ? seenASeizedUnlockedPhoneDesk : seenASeizedUnlockedPhone;
  String get seenIfSomeoneHoldsYourShown =>
      onDesktop ? seenIfSomeoneHoldsYourDesk : seenIfSomeoneHoldsYour;
  String get seenHonestAboutTheLastShown =>
      onDesktop ? seenHonestAboutTheLastDesk : seenHonestAboutTheLast;
  String get settingsIdentityMessagesContactsAndShown => onDesktop
      ? settingsIdentityMessagesContactsAndDesk
      : settingsIdentityMessagesContactsAnd;
  String get settingsWipeKryfoFromThisShown =>
      onDesktop ? settingsWipeKryfoFromThisDesk : settingsWipeKryfoFromThis;
  String get settingsScamShieldHintShown =>
      onDesktop ? settingsScamShieldHintDesk : settingsScamShieldHint;
  String get transportNothingHereLeavesTheShown => onDesktop
      ? transportNothingHereLeavesTheDesk
      : transportNothingHereLeavesThe;
  String get transportWithNoContactsTheShown =>
      onDesktop ? transportWithNoContactsTheDesk : transportWithNoContactsThe;
  String get whyKryfoNoAccountNoPhoneShown =>
      onDesktop ? whyKryfoNoAccountNoPhoneDesk : whyKryfoNoAccountNoPhone;
  String get bootFailedKeysDidNotAnswerShown =>
      onDesktop ? bootFailedKeysDidNotAnswerDesk : bootFailedKeysDidNotAnswer;
  String get bootFailedStartFreshLineShown =>
      onDesktop ? bootFailedStartFreshLineDesk : bootFailedStartFreshLine;
  String get bootFailedStartFreshSureShown =>
      onDesktop ? bootFailedStartFreshSureDesk : bootFailedStartFreshSure;
  String get torBootSplashMadeOnThisPhoneShown => onDesktop
      ? torBootSplashMadeOnThisPhoneDesk
      : torBootSplashMadeOnThisPhone;
  String get bridgesPasteTheLineTheyShown =>
      onDesktop ? bridgesPasteTheLineTheyDesk : bridgesPasteTheLineThey;
  String get bridgesPasteOrScanALineShown =>
      onDesktop ? bridgesPasteOrScanALineDesk : bridgesPasteOrScanALine;
  String get languageMatchPhoneShown =>
      onDesktop ? languageMatchPhoneDesk : languageMatchPhone;
  String languageMatchPhoneValueShown(Object language) => onDesktop
      ? languageMatchPhoneValueDesk(language)
      : languageMatchPhoneValue(language);
  String get videoViewerCannotPlayShown =>
      onDesktop ? videoViewerCannotPlayDesk : videoViewerCannotPlay;
  String get searchIntroLineShown =>
      onDesktop ? searchIntroLineDesk : searchIntroLine;
  String get inviteNotYetShown => onDesktop ? inviteNotYetDesk : inviteNotYet;
  String get devWhoAnonShown => onDesktop ? devWhoAnonDesk : devWhoAnon;
  String get devWhoNothingYetShown =>
      onDesktop ? devWhoNothingYetDesk : devWhoNothingYet;
  String get devNamelessLineShown =>
      onDesktop ? devNamelessLineDesk : devNamelessLine;
  String get nameTakenTombLineShown =>
      onDesktop ? nameTakenTombLineDesk : nameTakenTombLine;
  String get notThemSheetLineShown =>
      onDesktop ? notThemSheetLineDesk : notThemSheetLine;
  String get gifOptInWhereToTurnOffShown =>
      onDesktop ? gifOptInWhereToTurnOffDesk : gifOptInWhereToTurnOff;
  String get gifSavedOnPhoneShown =>
      onDesktop ? gifSavedOnPhoneDesk : gifSavedOnPhone;
  String get gifPhoneTabShown => onDesktop ? gifPhoneTabDesk : gifPhoneTab;
  String get gifFavKeptShown => onDesktop ? gifFavKeptDesk : gifFavKept;
  String get gifPhoneLineShown => onDesktop ? gifPhoneLineDesk : gifPhoneLine;
  String get voiceNoRoomShown => onDesktop ? voiceNoRoomDesk : voiceNoRoom;
  String translatePackTitleShown(Object language) => onDesktop
      ? translatePackTitleDesk(language)
      : translatePackTitle(language);
  String translatePackLineShown(Object language, Object size) => onDesktop
      ? translatePackLineDesk(language, size)
      : translatePackLine(language, size);
  String get translatePackNoLibShown =>
      onDesktop ? translatePackNoLibDesk : translatePackNoLib;
  String translateInstalledShown(Object size) =>
      onDesktop ? translateInstalledDesk(size) : translateInstalled(size);
  String translatePackLineTwoShown(
    Object language,
    Object other,
    Object size,
  ) => onDesktop
      ? translatePackLineTwoDesk(language, other, size)
      : translatePackLineTwo(language, other, size);
  String translatePackLineFastShown(Object language, Object size) => onDesktop
      ? translatePackLineFastDesk(language, size)
      : translatePackLineFast(language, size);
  String translatePackLineTwoFastShown(
    Object language,
    Object other,
    Object size,
  ) => onDesktop
      ? translatePackLineTwoFastDesk(language, other, size)
      : translatePackLineTwoFast(language, other, size);
  String get translateWaitsWifiShown =>
      onDesktop ? translateWaitsWifiDesk : translateWaitsWifi;
  String get translateLanguagesHintShown =>
      onDesktop ? translateLanguagesHintDesk : translateLanguagesHint;
  String get translateNeedsWifiShown =>
      onDesktop ? translateNeedsWifiDesk : translateNeedsWifi;
  String get translateFailNoEngineShown =>
      onDesktop ? translateFailNoEngineDesk : translateFailNoEngine;
  String get translateSettingsHintShown =>
      onDesktop ? translateSettingsHintDesk : translateSettingsHint;
  String get translatePrivacyNoteShown =>
      onDesktop ? translatePrivacyNoteDesk : translatePrivacyNote;
  String get translatePrivacyNoteFastShown =>
      onDesktop ? translatePrivacyNoteFastDesk : translatePrivacyNoteFast;
  String get translatePrivacyKeptShown =>
      onDesktop ? translatePrivacyKeptDesk : translatePrivacyKept;
  String get voiceModelPrivacyShown =>
      onDesktop ? voiceModelPrivacyDesk : voiceModelPrivacy;
  String get voiceKeptNoteShown =>
      onDesktop ? voiceKeptNoteDesk : voiceKeptNote;
  String get voiceHowHereShown => onDesktop ? voiceHowHereDesk : voiceHowHere;
  String get notificationsLeadShown =>
      onDesktop ? notificationsLeadDesk : notificationsLead;
  String get photoOnlyHereShown =>
      onDesktop ? photoOnlyHereDesk : photoOnlyHere;
  String get photoOnlyHereLineShown =>
      onDesktop ? photoOnlyHereLineDesk : photoOnlyHereLine;
  String get myKryfoPointYourPhonesAtShown =>
      onDesktop ? myKryfoPointYourPhonesAtDesk : myKryfoPointYourPhonesAt;
  // the lock, pins, decoy and wipe: the same in the decoy as in the real app
  String get pinsThePinGoesAndShown =>
      onDesktop ? pinsThePinGoesAndDesk : pinsThePinGoesAnd;
  String get pinsTurnOffWithDecoyShown =>
      onDesktop ? pinsTurnOffWithDecoyDesk : pinsTurnOffWithDecoy;
  String get pinsAdvancedLineShown =>
      onDesktop ? pinsAdvancedLineDesk : pinsAdvancedLine;
  String get pinsWipeLineShown => onDesktop ? pinsWipeLineDesk : pinsWipeLine;
  String get flowWipe1Shown => onDesktop ? flowWipe1Desk : flowWipe1;
  String get flowLawShown => onDesktop ? flowLawDesk : flowLaw;
  String get flowVaultReplaceShown =>
      onDesktop ? flowVaultReplaceDesk : flowVaultReplace;
  String get howVaultShown => onDesktop ? howVaultDesk : howVault;
  String get flowVaultPassLineShown =>
      onDesktop ? flowVaultPassLineDesk : flowVaultPassLine;
  String get flowDecoyShadeShown =>
      onDesktop ? flowDecoyShadeDesk : flowDecoyShade;
  String get bridgesThisNetworkWantsAShown =>
      onDesktop ? bridgesThisNetworkWantsADesk : bridgesThisNetworkWantsA;
  String get devicesThisPhoneShown =>
      onDesktop ? devicesThisPhoneDesk : devicesThisPhone;
  String get devicesThisPhoneOnlyShown =>
      onDesktop ? devicesThisPhoneOnlyDesk : devicesThisPhoneOnly;
  String get devicesOnlyThisPhoneShown =>
      onDesktop ? devicesOnlyThisPhoneDesk : devicesOnlyThisPhone;
  String get devicesHiddenStayShown =>
      onDesktop ? devicesHiddenStayDesk : devicesHiddenStay;
  String get savedLongPressAnyMessageShown =>
      onDesktop ? savedLongPressAnyMessageDesk : savedLongPressAnyMessage;
  String get chatFailedTapToRetryShown =>
      onDesktop ? chatFailedTapToRetryDesk : chatFailedTapToRetry;
  String get groupChatTapToRetryShown =>
      onDesktop ? groupChatTapToRetryDesk : groupChatTapToRetry;
  String get notesHoldHintShown =>
      onDesktop ? notesHoldHintDesk : notesHoldHint;
  String get pinsNothingPinnedHereYetShown =>
      onDesktop ? pinsNothingPinnedHereYetDesk : pinsNothingPinnedHereYet;
  String get chatGalleryShown => onDesktop ? chatGalleryDesk : chatGallery;
  String get groupChatGalleryShown =>
      onDesktop ? groupChatGalleryDesk : groupChatGallery;
  String get photoChooseShown => onDesktop ? photoChooseDesk : photoChoose;
  String get wallpaperFromYourPhotosShown =>
      onDesktop ? wallpaperFromYourPhotosDesk : wallpaperFromYourPhotos;
  String get notificationsSoundAndVibrationShown => onDesktop
      ? notificationsSoundAndVibrationDesk
      : notificationsSoundAndVibration;
  String get cleanCouldNotSaveItShown =>
      onDesktop ? cleanCouldNotSaveItDesk : cleanCouldNotSaveIt;
  String get cleanEverythingStaysOnThisShown =>
      onDesktop ? cleanEverythingStaysOnThisDesk : cleanEverythingStaysOnThis;
  String get cleanNotEnoughRoomOnShown =>
      onDesktop ? cleanNotEnoughRoomOnDesk : cleanNotEnoughRoomOn;
  String get cleanPicturesOver64MbShown =>
      onDesktop ? cleanPicturesOver64MbDesk : cleanPicturesOver64Mb;
  String get cleanSaveToGalleryShown =>
      onDesktop ? cleanSaveToGalleryDesk : cleanSaveToGallery;
  String get cleanSavedToYourGalleryShown =>
      onDesktop ? cleanSavedToYourGalleryDesk : cleanSavedToYourGallery;
  String get cleanTheAppThatSharedShown =>
      onDesktop ? cleanTheAppThatSharedDesk : cleanTheAppThatShared;
  String get lockFileEverythingStaysOnThisShown => onDesktop
      ? lockFileEverythingStaysOnThisDesk
      : lockFileEverythingStaysOnThis;
  String get lockFileSaveToFilesShown =>
      onDesktop ? lockFileSaveToFilesDesk : lockFileSaveToFiles;
  String get openLockedItOpensOnThisShown =>
      onDesktop ? openLockedItOpensOnThisDesk : openLockedItOpensOnThis;
  String get photoKnowsEverythingStaysOnThisShown => onDesktop
      ? photoKnowsEverythingStaysOnThisDesk
      : photoKnowsEverythingStaysOnThis;
  String get qrCouldNotSaveItShown =>
      onDesktop ? qrCouldNotSaveItDesk : qrCouldNotSaveIt;
  String get qrMadeOnThisPhoneShown =>
      onDesktop ? qrMadeOnThisPhoneDesk : qrMadeOnThisPhone;
  String get toolsEverythingHereHappensOnShown => onDesktop
      ? toolsEverythingHereHappensOnDesk
      : toolsEverythingHereHappensOn;
  String get toolsPickAPhotoAndShown =>
      onDesktop ? toolsPickAPhotoAndDesk : toolsPickAPhotoAnd;
  String get commonPhoneFullShown =>
      onDesktop ? commonPhoneFullDesk : commonPhoneFull;
  String get bridgesClockWrongShown =>
      onDesktop ? bridgesClockWrongDesk : bridgesClockWrong;
  String get bridgesClockWrongFixShown =>
      onDesktop ? bridgesClockWrongFixDesk : bridgesClockWrongFix;
}
