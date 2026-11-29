// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get atmosphereNone => 'None';

  @override
  String get atmosphereEmber => 'Ember';

  @override
  String get atmosphereDusk => 'Dusk';

  @override
  String get atmosphereMoss => 'Moss';

  @override
  String get atmosphereRose => 'Rose';

  @override
  String get atmosphereDots => 'Dots';

  @override
  String get atmosphereGrid => 'Grid';

  @override
  String get atmosphereWaves => 'Waves';

  @override
  String get atmosphereDoodle => 'Doodle';

  @override
  String get atmosphereRain => 'Rain';

  @override
  String get atmosphereLateNight => 'Late night';

  @override
  String get atmosphereWarmAfternoon => 'Warm afternoon';

  @override
  String get atmosphereSnow => 'Snow';

  @override
  String get atmosphereDesert => 'Desert';

  @override
  String get atmospherePaper => 'Paper';

  @override
  String get accentYellow => 'Yellow';

  @override
  String get accentGrey => 'Grey';

  @override
  String get accentPurple => 'Purple';

  @override
  String get accentLime => 'Lime';

  @override
  String get accentVelvet => 'Velvet';

  @override
  String get accentBlue => 'Blue';

  @override
  String get appearancePreview => 'Preview of your chats in this colour';

  @override
  String get appearanceSampleIn => 'Still on for tonight?';

  @override
  String get appearanceSampleOut => 'Yes. Eight, the usual place.';

  @override
  String get appearanceSampleButton => 'Reply';

  @override
  String get appearanceAccentHint => 'Buttons, your own messages and links wear it. The app icon stays yellow.';

  @override
  String get appearanceChatWallpaper => 'Chat wallpaper';

  @override
  String get appearanceEveryChat => 'Every chat';

  @override
  String get appearanceWallpaperHint => 'A chat\'s own wallpaper, set from its menu, comes first. Photos stay on this phone, encrypted with your chats.';

  @override
  String get appearanceWallpaperHintDesk => 'A chat\'s own wallpaper, set from its menu, comes first. Photos stay on this computer, encrypted with your chats.';

  @override
  String get backupThatPassphraseDoesNot => 'That passphrase does not open this file';

  @override
  String get backupThatFileIsNot => 'That file is not a Kryfo backup';

  @override
  String get backupThisBackupIsFrom => 'This backup is from a newer Kryfo. Update the app, then try again';

  @override
  String get backupThisFileIsDamaged => 'This file is damaged and cannot be read';

  @override
  String get backupTheRestoreStoppedPartway => 'The restore stopped partway';

  @override
  String get backupCouldNotMakeThe => 'Could not make the key';

  @override
  String get contactCardMessageMeOn => 'Message me on';

  @override
  String get contactCardScanToAdd => 'Scan it with Kryfo to add me.\nThis card knows nothing about you beyond that.';

  @override
  String contactCardMessageMeOnKryfo(Object haloId) {
    return 'Message me on Kryfo · $haloId';
  }

  @override
  String get contactStatusBlocked => 'Blocked';

  @override
  String get contactStatusKeysVerifiedInPerson => 'Keys verified in person';

  @override
  String get contactStatusWaitingInRequests => 'Waiting in requests';

  @override
  String get deliveryModeAlwaysOn => 'Always on';

  @override
  String get deliveryModeCheckIns => 'Check-ins';

  @override
  String get deliveryModeThroughAHelperApp => 'Through a helper app';

  @override
  String get deliveryModeNotYet => 'not yet';

  @override
  String get deliveryModeJustNow => 'just now';

  @override
  String deliveryModeMinAgo(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString min ago',
    );
    return '$_temp0';
  }

  @override
  String deliveryMode1HourAgo(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString hours ago',
      one: '$countString hour ago',
    );
    return '$_temp0';
  }

  @override
  String get deliveryModeYesterday => 'yesterday';

  @override
  String deliveryModeDaysAgo(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString days ago',
      one: '$countString day ago',
    );
    return '$_temp0';
  }

  @override
  String get deliveryModeConnected => 'Connected';

  @override
  String get deliveryModeConnecting => 'Connecting';

  @override
  String get deliveryModeNotConnected => 'Not connected';

  @override
  String get deliveryModeCheckingNow => 'Checking now';

  @override
  String deliveryModeLastCheckIn(Object agoLine) {
    return 'last check-in $agoLine';
  }

  @override
  String get deliveryModeNoCheckInYet => 'no check-in yet';

  @override
  String deliveryModeConnectedNow(Object last) {
    return 'Connected now · $last';
  }

  @override
  String deliveryModeConnecting2(Object last) {
    return 'Connecting · $last';
  }

  @override
  String get deliveryModeNoCheckInYet2 => 'No check-in yet';

  @override
  String deliveryModeLastChecked(Object agoLine) {
    return 'Last checked $agoLine';
  }

  @override
  String get deliveryModeAHelperApp => 'a helper app';

  @override
  String deliveryModeWokenByNoWake(Object who) {
    return 'Woken by $who · no wake-up yet';
  }

  @override
  String deliveryModeWokenByLastWake(Object who, Object agoLine) {
    return 'Woken by $who · last wake-up $agoLine';
  }

  @override
  String get introBudgetTomorrow => 'tomorrow';

  @override
  String introBudgetInDays(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'in $countString days',
      one: 'in $countString day',
    );
    return '$_temp0';
  }

  @override
  String get introBudgetInAnHour => 'in an hour';

  @override
  String introBudgetInHours(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'in $countString hours',
      one: 'in $countString hour',
    );
    return '$_temp0';
  }

  @override
  String get introBudgetInAFewMinutes => 'in a few minutes';

  @override
  String get lockStateUnlockKryfo => 'Unlock Kryfo';

  @override
  String get appInvalidUri => 'Invalid uri';

  @override
  String appBundleError(Object e) {
    return 'Bundle error: $e';
  }

  @override
  String appAlreadySaved(Object parsed) {
    return 'Already saved: $parsed';
  }

  @override
  String appLongWindow(Object line) {
    return '$line long window';
  }

  @override
  String appOf(Object line, int held, int subs, Object c, int p, int e) {
    final intl.NumberFormat heldNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String heldString = heldNumberFormat.format(held);
    final intl.NumberFormat subsNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String subsString = subsNumberFormat.format(subs);
    final intl.NumberFormat pNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String pString = pNumberFormat.format(p);
    final intl.NumberFormat eNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String eString = eNumberFormat.format(e);

    String _temp0 = intl.Intl.pluralLogic(
      p,
      locale: localeName,
      other: '$pString pages',
      one: '$pString page',
    );
    String _temp1 = intl.Intl.pluralLogic(
      e,
      locale: localeName,
      other: '$eString events',
      one: '$eString event',
    );
    return '$line ($heldString of $subsString, connect ${c}s, $_temp0, $_temp1)';
  }

  @override
  String appConnectSPagesEvents(Object line, Object c, int p, int e) {
    final intl.NumberFormat pNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String pString = pNumberFormat.format(p);
    final intl.NumberFormat eNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String eString = eNumberFormat.format(e);

    String _temp0 = intl.Intl.pluralLogic(
      p,
      locale: localeName,
      other: '$pString pages',
      one: '$pString page',
    );
    String _temp1 = intl.Intl.pluralLogic(
      e,
      locale: localeName,
      other: '$eString events',
      one: '$eString event',
    );
    return '$line (connect ${c}s, $_temp0, $_temp1)';
  }

  @override
  String appSDropped(Object host, Object secs) {
    return '$host ${secs}s dropped';
  }

  @override
  String appS(Object host, Object secs) {
    return '$host ${secs}s';
  }

  @override
  String get appTorWouldNotWake => 'Tor would not wake';

  @override
  String get appCheckStarted => 'Started';

  @override
  String get appTorNotReadyIn => 'Tor not ready in 75s';

  @override
  String get appOk => 'OK';

  @override
  String get appOkNoRelayBegan => 'OK, no relay began';

  @override
  String get appNoRelayReached => 'No relay reached';

  @override
  String get appOkCapped => 'OK, capped';

  @override
  String appSBy(Object how, int secs, String why) {
    final intl.NumberFormat secsNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String secsString = secsNumberFormat.format(secs);

    String _temp0 = intl.Intl.selectLogic(
      why,
      {
        'push': '$how, ${secsString}s, by push',
        'other': '$how, ${secsString}s, by job',
      },
    );
    return '$_temp0';
  }

  @override
  String get appAnAttachmentCouldNot => 'An attachment could not be saved on this phone';

  @override
  String get appAnAttachmentCouldNotDesk => 'An attachment could not be saved on this computer';

  @override
  String get appGroup2 => 'Group';

  @override
  String get appVoiceMessage => 'Voice message';

  @override
  String get appPhoto => 'Photo';

  @override
  String get appNewRequest => 'New request';

  @override
  String get appSomeoneYouHaveNot => 'Someone you have not added wrote to you';

  @override
  String appRequestFrom(String name) {
    return '$name wrote to you';
  }

  @override
  String get appSettingUpYourKeys => 'Setting up your keys';

  @override
  String get appOpeningYourChats => 'Opening your chats';

  @override
  String get appStartingTor => 'Starting Tor';

  @override
  String get appTimedMessagesAreNot => 'Timed messages are not clearing. Restart Kryfo';

  @override
  String get appVoiceMessage2 => 'Voice message';

  @override
  String appYou(Object body) {
    return 'You: $body';
  }

  @override
  String get appThisRoomHasAlready => 'This room has already expired';

  @override
  String get appYouAreAlreadyIn => 'You are already in this room';

  @override
  String get appCouldNotMakeA => 'Could not make a room key';

  @override
  String appJoined(Object linkName) {
    return 'Joined $linkName';
  }

  @override
  String get roomJoinWaitingToJoin => 'Waiting to join';

  @override
  String get roomJoinNotAnswering => 'Not answering';

  @override
  String roomJoinWaitingFor(Object room) {
    return 'Waiting for $room to let you in…';
  }

  @override
  String get roomJoinWaitingLine => 'You can write here once you are in.';

  @override
  String get roomJoinNoAnswer => 'This room isn\'t answering.';

  @override
  String get roomJoinMayHaveEnded => 'It may have ended.';

  @override
  String get roomJoinFullShort => 'Room full';

  @override
  String get roomJoinFull => 'This room is full.';

  @override
  String get roomJoinFullLine => 'No seat is free right now. Try again later, or ask whoever shared the link.';

  @override
  String get appBooting => 'Booting...';

  @override
  String get appSettingUpYourIdentity => 'Setting up your identity...';

  @override
  String get appAddSomeone => 'Add someone';

  @override
  String get appScanTheirCodeOr => 'Scan their code, or paste what they gave you: a link, an @name, or a room link.';

  @override
  String get appScanTheirCodeOrDesk => 'Paste what they gave you: a link, an @name, or a room link.';

  @override
  String get appScanTheirCode => 'Scan their code';

  @override
  String get appAKryfoLinkA => 'A Kryfo link, a room link or @name';

  @override
  String get appAddThem => 'Add them';

  @override
  String get appEveryWayToAdd => 'Every way to add someone';

  @override
  String get appShowYourCodeSend => 'Show your code, send a link, claim an @name';

  @override
  String get appHelloFromTheOther => 'Hello from the other side';

  @override
  String get appIdentityRestored => 'Identity restored';

  @override
  String get appIdentityCreated => 'Identity created';

  @override
  String get appStartingTor30s => 'Starting Tor (~30s)...';

  @override
  String get appScanOrImportA => 'Scan or import a peer first';

  @override
  String get appEncryptingSending30s => 'Encrypting + sending (~30s)...';

  @override
  String get appTapStartListeningFirst => 'Tap start listening first';

  @override
  String get appYourKryfo => 'Your Kryfo';

  @override
  String get appUriCopied => 'Uri copied';

  @override
  String get appCopyUri => 'Copy uri';

  @override
  String get appAddAKryfo => 'Add a Kryfo';

  @override
  String get appScanQr => 'Scan qr';

  @override
  String get appPairingCode => 'Pairing code';

  @override
  String get appOrPaste => '- Or paste -';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get appImport => 'Import';

  @override
  String get appDev => 'Dev';

  @override
  String get appYourKryfo2 => 'Your Kryfo:';

  @override
  String get appRestoredFromDisk => 'Restored from disk';

  @override
  String get appStartListening => 'Start listening';

  @override
  String get appListening => 'Listening';

  @override
  String get appShowMyQr => 'Show my qr';

  @override
  String get appImportPeer => 'Import peer';

  @override
  String get appPeer => 'Peer:';

  @override
  String get appMessageWillBeEncrypted => 'Message (will be encrypted)';

  @override
  String get appEncryptSend => 'Encrypt + send';

  @override
  String appStatus(Object status) {
    return 'Status: $status';
  }

  @override
  String get appSpeedPrivacy => 'Speed & privacy →';

  @override
  String get appDisableAppLock => 'Disable app lock?';

  @override
  String get appThePinWillBe => 'The PIN will be removed. Anyone with your phone will see Kryfo when they open it.';

  @override
  String get appDisable => 'Disable';

  @override
  String get appAppLockOn => 'App lock · on →';

  @override
  String get appAppLockOff => 'App lock · off →';

  @override
  String get appTorIsOff => 'Tor is off';

  @override
  String get appConnectedRoutedThrough3 => 'Connected · routed through 3 relays';

  @override
  String get appReadyToChatAddressFinishing => 'Ready to chat · address finishing';

  @override
  String get appTor => 'Tor';

  @override
  String get appTorIsOffTurn => 'Tor is off. Turn it on to connect privately.';

  @override
  String get appTheFirstConnectionTakes => 'The first connection takes a minute or two while Tor builds a private route. After that it is cached, so opening Kryfo later is much faster.';

  @override
  String get appTorNoRelayYet => 'Tor is up, but no relay is answering yet. Kryfo keeps trying, and messages wait here until one does.';

  @override
  String get appRelayAndFastModes => 'Fast skips Tor and is quicker. It is in settings, under speed & privacy, and says what it costs.';

  @override
  String get appOffline => 'Offline';

  @override
  String get appTorOff => 'Tor off';

  @override
  String get appTorReady => 'Tor ready';

  @override
  String get appConnecting2 => 'Connecting';

  @override
  String get appWaitingForARelay => 'Waiting for a relay';

  @override
  String appStartingTorPct(Object pct) {
    return 'Starting Tor · $pct';
  }

  @override
  String get appGettingNewMessages => 'Getting new messages';

  @override
  String mediaProgressPausedOfWaitingFor(Object count, Object count2) {
    return 'Paused · $count of $count2 · waiting for the rest';
  }

  @override
  String mediaProgressReceivingMedia(Object v) {
    return 'Receiving media · $v';
  }

  @override
  String get mediaProgressCancelSending => 'Cancel sending';

  @override
  String get metaReaderEndsBeforeItShould => 'ends before it should';

  @override
  String get metaReaderCouldNotBeRead => 'could not be read';

  @override
  String get metaReaderExifThatCannotBe => 'exif that cannot be read';

  @override
  String get metaReaderSamsungTrailer => 'samsung trailer';

  @override
  String metaReaderChunk(Object type) {
    return 'chunk $type';
  }

  @override
  String get metaReaderExifFlagSet => 'exif flag set';

  @override
  String get metaReaderXmpFlagSet => 'xmp flag set';

  @override
  String metaReaderAppBlock(Object id) {
    return 'app block $id';
  }

  @override
  String get metaReaderUuidBox => 'uuid box';

  @override
  String metaReaderBox(Object printable) {
    return '$printable box';
  }

  @override
  String get metaReaderAttachedData => 'attached data';

  @override
  String metaReaderItem(Object printable) {
    return '$printable item';
  }

  @override
  String get miuiAutostartAlreadyAllowedToRun => 'Already allowed to run in the background';

  @override
  String get miuiAutostartLetKryfoRunIn => 'Let Kryfo run in the background';

  @override
  String get miuiAutostartYourPhonePausesApps => 'Your phone pauses apps to save battery. Without an exception, Kryfo cannot receive messages while it is closed.';

  @override
  String get commonAllow => 'Allow';

  @override
  String get commonSkip => 'Skip';

  @override
  String get miuiAutostartOpenSettings => 'Open settings';

  @override
  String get miuiAutostartCouldnTOpenIt => 'Couldn\'t open it. Look for autostart in phone settings';

  @override
  String get batteryGuideHuawei => 'Huawei and Honor close apps they manage themselves. On the next screen, find Kryfo, turn off Manage automatically, and leave Auto-launch, Secondary launch and Run in background on.';

  @override
  String get batteryGuideOppo => 'Oppo and Realme stop apps in the background. On the next screen, find Kryfo and allow Auto launch. Under Battery, allow background activity for it too.';

  @override
  String get batteryGuideVivo => 'Vivo stops apps in the background. On the next screen, find Kryfo and allow it to start in the background. Under Battery, allow high background power use for it too.';

  @override
  String get batteryGuideSamsung => 'Samsung puts apps it thinks are unused to sleep. On the next screen, open Background usage limits and add Kryfo to Never sleeping apps.';

  @override
  String get batteryGuideOnePlus => 'OnePlus stops apps in the background. On the next screen, find Kryfo and allow Auto launch. Under Battery, set it to Don\'t optimize.';

  @override
  String get batteryGuideXiaomiTitle => 'Keep Kryfo running';

  @override
  String get batteryGuideXiaomi => 'Xiaomi stops apps in the background, even with autostart on. To keep messages coming:';

  @override
  String get batteryGuideXiaomiStep1 => 'Autostart: turn it on for Kryfo.';

  @override
  String get batteryGuideXiaomiStep2 => 'Battery saver: set Kryfo to No restrictions.';

  @override
  String get batteryGuideXiaomiStep3 => 'Recent apps: press and hold Kryfo and tap the lock, so Clear all and the phone\'s cleanup leave it running.';

  @override
  String get batteryGuideXiaomiAfter => 'If your phone stops Kryfo anyway, nothing arrives until you open it again.';

  @override
  String get notificationsNewEncryptedMessagesFrom => 'New encrypted messages from your contacts';

  @override
  String get notificationsNewMessage => 'New message';

  @override
  String get notificationsNewEncryptedMessagesFromYourContacts => 'New encrypted messages from your contacts';

  @override
  String get notificationsNewMessage2 => 'New message';

  @override
  String get notificationsSomeone => 'Someone';

  @override
  String get notificationsEncrypted => 'Encrypted';

  @override
  String get rooms24h => '24h';

  @override
  String roomsD(Object inDays) {
    return '${inDays}d';
  }

  @override
  String roomsH(Object inHours) {
    return '${inHours}h';
  }

  @override
  String get rooms24Hours => '24 hours';

  @override
  String roomsDays(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString days',
      one: '$countString day',
    );
    return '$_temp0';
  }

  @override
  String get roomsAnHour => 'an hour';

  @override
  String get roomsAboutAnHour => 'about an hour';

  @override
  String roomsHours(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString hours',
      one: '$countString hour',
    );
    return '$_temp0';
  }

  @override
  String roomsAboutHours(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'about $countString hours',
      one: 'about $countString hour',
    );
    return '$_temp0';
  }

  @override
  String roomsMinutes(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString minutes',
      one: '$countString minute',
    );
    return '$_temp0';
  }

  @override
  String get roomsAMinute => 'a minute';

  @override
  String get roomsExpired => 'Expired';

  @override
  String roomsDH(Object inDays, Object h) {
    return '${inDays}d ${h}h';
  }

  @override
  String roomsHM(Object inHours, Object m) {
    return '${inHours}h ${m}m';
  }

  @override
  String roomsM(Object inMinutes) {
    return '${inMinutes}m';
  }

  @override
  String scamShieldGivesUsedName(Object shown) {
    return 'Says it is $shown, a name someone here already goes by';
  }

  @override
  String scamShieldWarning(Object noticed) {
    return '$noticed. Don\'t send money or codes to people you haven\'t met.';
  }

  @override
  String get scamShieldAsksForSecret => 'Asks for a code, PIN or recovery words';

  @override
  String get scamShieldAsksForMoneyFast => 'Asks for money in a hurry';

  @override
  String get scamShieldPromisesProfit => 'Promises easy profit';

  @override
  String get scamShieldClaimsSupport => 'Says it is from Kryfo or a support team';

  @override
  String get scamShieldDismiss => 'Dismiss';

  @override
  String scamShieldNameMatchesYourContact(Object shown) {
    return 'Name matches your contact $shown';
  }

  @override
  String get scamShieldLinksToALookalike => 'Links to a lookalike of a well-known site';

  @override
  String get commonBack => 'Back';

  @override
  String get archivedArchived => 'Archived';

  @override
  String get archivedCount0 => 'No';

  @override
  String get archivedCount1 => 'One';

  @override
  String get archivedCount2 => 'Two';

  @override
  String get archivedCount3 => 'Three';

  @override
  String get archivedCount4 => 'Four';

  @override
  String get archivedCount5 => 'Five';

  @override
  String get archivedCount6 => 'Six';

  @override
  String get archivedCount7 => 'Seven';

  @override
  String get archivedCount8 => 'Eight';

  @override
  String get archivedCount9 => 'Nine';

  @override
  String get archivedCount10 => 'Ten';

  @override
  String get archivedChatRestingHereIt => 'Chat resting here. It stays quiet until they write, then comes back to the top.';

  @override
  String get archivedChatsRestingHere => 'Chats resting here. They stay quiet until someone writes, then come back to the top.';

  @override
  String get archivedNothingArchived => 'Nothing archived';

  @override
  String get archivedArchivedChatsAreStill => 'Archived chats are still end-to-end encrypted';

  @override
  String get archivedUnarchive => 'Unarchive';

  @override
  String get avatarPickerThePeopleYouMessage => 'The people you message see this too';

  @override
  String get avatarPickerBackToYourInitial => 'Back to your initial';

  @override
  String get avatarPickerThatOneIsYours => 'That one is yours';

  @override
  String get avatarPickerPickAFace => 'Pick a face';

  @override
  String get commonSave => 'Save';

  @override
  String get backupPassphraseMustBeAt => 'Passphrase must be at least 12 characters';

  @override
  String backupPassphraseAtLeast(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'At least $countString characters';
  }

  @override
  String get backupPassphrasesDonTMatch => 'Passphrases don\'t match';

  @override
  String get backupBackupSavedKeepThe => 'Backup saved · keep the passphrase safe';

  @override
  String get backupKryfoBackup => 'Kryfo backup';

  @override
  String get backupYourEncryptedKryfoBackup => 'Your encrypted Kryfo backup. Keep this file and your passphrase safe. You need both to restore.';

  @override
  String get backupBackUpKryfo => 'Back up Kryfo';

  @override
  String get backupBackUp => 'Back up';

  @override
  String get backupACopyToKeep => 'A copy to keep. This phone carries on as it is.';

  @override
  String get backupACopyToKeepDesk => 'A copy to keep. This computer carries on as it is.';

  @override
  String get backupMoveToAnotherDevice => 'Move to another device';

  @override
  String get backupTheFileTakesThis => 'The file takes this identity with it. Once it is made, this phone stops: nothing new arrives here, and nothing sent from here reaches anyone.';

  @override
  String get backupTheFileTakesThisDesk => 'The file takes this identity with it. Once it is made, this computer stops: nothing new arrives here, and nothing sent from here reaches anyone.';

  @override
  String get backupOneEncryptedFileYour => 'One encrypted file: your identity, your contacts, every message, and every photo, voice note and file. Import it on the other device with the passphrase. Until you do, you can still change your mind and stay on this phone.';

  @override
  String get backupOneEncryptedFileYourIdentityYour => 'One encrypted file: your identity, your contacts, every message, and every photo, voice note and file on this phone right now. Anything said after today is not in it, so make another when it matters. To restore you need the file and the passphrase, both.';

  @override
  String get backupOneEncryptedFileYourIdentityYourDesk => 'One encrypted file: your identity, your contacts, every message, and every photo, voice note and file on this computer right now. Anything said after today is not in it, so make another when it matters. To restore you need the file and the passphrase, both.';

  @override
  String get backupPassphrase => 'Passphrase';

  @override
  String get backupConfirmPassphrase => 'Confirm passphrase';

  @override
  String backupWriting(Object progress) {
    return 'Writing… $progress';
  }

  @override
  String get backupSaveComesAfter => 'When it\'s ready, you\'ll choose where to save it.';

  @override
  String get backupSaving => 'Saving…';

  @override
  String backupSavedIn(String place) {
    return 'Backup saved in $place · keep the passphrase safe';
  }

  @override
  String get backupNotSaved => 'The backup wasn\'t saved. The file is still here.';

  @override
  String get backupNotSavedNoSpace => 'There wasn\'t enough space where you chose to save it. The file is still here, so pick another place or free up space.';

  @override
  String get backupShareInstead => 'Share instead';

  @override
  String get backupSavedUnchecked => 'Backup saved, but Kryfo couldn\'t check the copy';

  @override
  String get backupHandedOver => 'Backup handed to the app you picked · check that it arrived';

  @override
  String get backupMoveReachedTitle => 'Did the file reach your new phone?';

  @override
  String get backupMoveReachedTitleDesk => 'Did the file reach your new device?';

  @override
  String get backupMoveReachedLine => 'Keep this phone until you\'ve opened it there.';

  @override
  String get backupMoveReachedLineDesk => 'Keep this computer until you\'ve opened it there.';

  @override
  String get backupFinishTheMove => 'Finish the move';

  @override
  String get backupNotYet => 'Not yet';

  @override
  String get backupCreating => 'Creating…';

  @override
  String get backupMakeTheFileAnd => 'Make the file and move';

  @override
  String get backupCreateBackup => 'Create backup';

  @override
  String get backupNotMade => 'The backup could not be made. Try again.';

  @override
  String get backupNoSpace => 'There isn\'t enough free space on this phone to make the backup. Free up some space and try again.';

  @override
  String get backupNoSpaceDesk => 'There isn\'t enough free space on this computer to make the backup. Free up some space and try again.';

  @override
  String get commonPhoneFull => 'Your phone is full. Free up some space, then try again.';

  @override
  String get commonPhoneFullDesk => 'This computer is out of space. Free up some space, then try again.';

  @override
  String get backupHiddenNotIn => 'Hidden chats are not in it.';

  @override
  String get backupHiddenIncluded => 'Your hidden chats are in it too.';

  @override
  String get backupMoveHiddenStay => 'Hidden chats stay on this phone and are wiped with it.';

  @override
  String get backupMoveHiddenStayDesk => 'Hidden chats stay on this computer and are wiped with it.';

  @override
  String get backupHiddenGone => 'Your hidden chats closed when Kryfo locked. Open them with their PIN and back up from there.';

  @override
  String get blockedBlocked => 'Blocked';

  @override
  String get blockedNoOneIsBlocked => 'No one is blocked';

  @override
  String get commonUnblock => 'Unblock';

  @override
  String get bridgesConnected => 'Connected';

  @override
  String get bridgesFromTheTorProject => 'From the Tor Project';

  @override
  String get bridgesPasteFromClipboard => 'Paste from clipboard';

  @override
  String bridges1LineSaved(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString lines saved',
      one: '$countString line saved',
    );
    return '$_temp0';
  }

  @override
  String get bridgesWhenYouAskFor => 'When you ask for bridges, the Tor Project sees your address. That\'s normal: it\'s how Tor Browser and every Tor app get bridges, and all it tells them is that someone asked for bridges. Nothing about your chats.';

  @override
  String get cameraNoCameraOnThis => 'No camera on this phone';

  @override
  String get cameraCameraNotAvailable => 'Camera not available';

  @override
  String get cameraCameraPermissionIsOff => 'Camera permission is off';

  @override
  String get cameraOpenSettings => 'Open settings';

  @override
  String get cameraCouldNotStripThat => 'Could not strip that photo, dropped it';

  @override
  String get cameraNoPhotoCameOut => 'No photo came out';

  @override
  String get cameraCouldNotStartRecording => 'Could not start recording';

  @override
  String get cameraTheRecordingWasLost => 'The recording was lost';

  @override
  String get cameraACopyIsIn => 'A copy is in your photos';

  @override
  String get cameraCouldNotSaveA => 'Could not save a copy on this phone';

  @override
  String get cameraTooLongForA => 'Too long for a message · 50 MB max';

  @override
  String get cameraNeverSavedToYour => 'Never saved to your photos';

  @override
  String get cameraNoExifNeverSaved => 'No EXIF, never saved to your photos';

  @override
  String get cameraRec => 'Rec';

  @override
  String get cameraSwitchCamera => 'Switch camera';

  @override
  String get cameraStopRecording => 'Stop recording';

  @override
  String get cameraStartRecording => 'Start recording';

  @override
  String get cameraTakeAPhoto => 'Take a photo';

  @override
  String get cameraKeepACopy => 'Keep a copy';

  @override
  String get cameraUseThis => 'Use this';

  @override
  String get chatYouAreOfflineThis => 'You are offline · this sends itself when you reconnect';

  @override
  String get chatStillConnectingToTor => 'Still connecting to Tor · it\'ll go out on its own';

  @override
  String chatS(Object seconds) {
    return '${seconds}s';
  }

  @override
  String chatM(Object seconds) {
    return '${seconds}m';
  }

  @override
  String chatH(Object seconds) {
    return '${seconds}h';
  }

  @override
  String chatD(Object seconds) {
    return '${seconds}d';
  }

  @override
  String get chat0s => '0s';

  @override
  String chatHM(Object h, Object m) {
    return '${h}h ${m}m';
  }

  @override
  String chatMS(Object m, Object s) {
    return '${m}m ${s}s';
  }

  @override
  String chatS2(Object s) {
    return '${s}s';
  }

  @override
  String get chatNewMessages => 'New messages';

  @override
  String chatEarlierMessagesArrived(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString earlier messages arrived',
      one: '$countString earlier message arrived',
    );
    return '$_temp0';
  }

  @override
  String get chatUnsave => 'Unsave';

  @override
  String get chatForward => 'Forward';

  @override
  String get commonShare => 'Share';

  @override
  String get commonCopied => 'Copied';

  @override
  String get commonCopy => 'Copy';

  @override
  String get chatUnpin => 'Unpin';

  @override
  String get chatPin => 'Pin';

  @override
  String get chatStopSending => 'Stop sending';

  @override
  String get chatUnsend => 'Unsend';

  @override
  String get commonEdit => 'Edit';

  @override
  String get chatYou => 'You';

  @override
  String get chatUnsendMessage => 'Unsend message';

  @override
  String get chatItDisappearsWithNo => 'Deleted for everyone.';

  @override
  String chatThisChatHasPins(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'This chat has $countString pins already',
      one: 'This chat has $countString pin already',
    );
    return '$_temp0';
  }

  @override
  String get chatUnpinThisMessage => 'Unpin this message?';

  @override
  String get chatPinThisMessage => 'Pin this message?';

  @override
  String get chatItLeavesThePinned => 'It leaves the pinned list for both of you.';

  @override
  String get chatItGoesUnderThe => 'It goes under the pin at the top of the chat, for both of you.';

  @override
  String get chatPinIt => 'Pin it';

  @override
  String get chatNotNow => 'Not now';

  @override
  String get chatEditMessage => 'Edit message';

  @override
  String get chat30Seconds => '30 seconds';

  @override
  String get chat1Minute => '1 minute';

  @override
  String get chat5Minutes => '5 minutes';

  @override
  String get chat1Hour => '1 hour';

  @override
  String get chat24Hours => '24 hours';

  @override
  String get chatGhostTimer => 'Timed messages';

  @override
  String get chatHowLongAfterReading => 'How long after they\'re read do messages burn? Yours count from when you send them.';

  @override
  String get chatCamera => 'Camera';

  @override
  String get chatNoExifNeverSaved => 'No exif, never saved to your photos';

  @override
  String get chatGallery => 'Gallery';

  @override
  String get chatVideo => 'Video';

  @override
  String get chatGifFromPhone => 'Gif from phone';

  @override
  String get chatGifFromPhoneDesk => 'Gif from computer';

  @override
  String get chatFile2 => 'File';

  @override
  String chatSendThis(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Send these files?',
      one: 'Send this file?',
    );
    return '$_temp0';
  }

  @override
  String get chatSendIt => 'Send it';

  @override
  String get chatCouldNotReadThat => 'Could not read that file';

  @override
  String get chatFileEmpty => 'That file is empty';

  @override
  String get chatCouldNotCleanThat => 'Could not clean that video';

  @override
  String get chatGifTooBig8 => 'Gif too big · 8 mb max';

  @override
  String get chatCouldNotCleanThatGif => 'Could not clean that gif';

  @override
  String get chatTorIsNotUp => 'Tor isn\'t connected yet · no link preview';

  @override
  String get chatCouldnTReachIt => 'Couldn\'t reach the page · no link preview';

  @override
  String get chatNoTitleCameBack => 'That page has no title · no link preview';

  @override
  String get chatCouldnTFetchIt => 'Couldn\'t load a preview';

  @override
  String get chatNoSignalSessionRe => 'No signal session: pair again';

  @override
  String get chatMessageUnavailable => 'Message unavailable';

  @override
  String get chatYou2 => 'You';

  @override
  String get chatThem => 'Them';

  @override
  String get chatVoiceMessage => 'Voice message';

  @override
  String get chatQuotedPhoto => 'Photo';

  @override
  String get chatViewContact => 'View contact';

  @override
  String get chatUnmuteNotifications => 'Unmute notifications';

  @override
  String get chatMuteNotifications => 'Mute notifications';

  @override
  String get chatArchiveChat => 'Archive chat';

  @override
  String get chatWallpaper => 'Wallpaper';

  @override
  String get chatNoteOnThisContact => 'Note on this contact';

  @override
  String get chatPinToTop => 'Pin to top';

  @override
  String get chatBlockContact => 'Block contact';

  @override
  String get chatUnpinned => 'Unpinned';

  @override
  String get chatPinnedToTop => 'Pinned to top';

  @override
  String get chatJustForYouNever => 'Just for you. Never sent, never leaves this phone.';

  @override
  String get chatJustForYouNeverDesk => 'Just for you. Never sent, never leaves this computer.';

  @override
  String get chatAQuietReminder => 'A quiet reminder…';

  @override
  String get chatNoteSaved => 'Note saved';

  @override
  String get chatEveryMessageHereIs => 'Every message here is erased from this phone. This only clears your copy. It does not touch their device.';

  @override
  String get chatEveryMessageHereIsDesk => 'Every message here is erased from this computer. This only clears your copy. It does not touch their device.';

  @override
  String get chatClear => 'Clear';

  @override
  String get chatClearChatTitle => 'Clear chat';

  @override
  String chatClearAlsoFor(String name) {
    return 'Also clear for $name';
  }

  @override
  String get chatClearOnlyYou => 'Clear only for you?';

  @override
  String get chatClearForBoth => 'Clear for both of you?';

  @override
  String get chatClearNeedsLatest => 'Needs the latest Kryfo on their side';

  @override
  String get chatBlockThisContact => 'Block this contact?';

  @override
  String get chatTheirMessagesStopArriving => 'Their messages stop arriving and they disappear from your chats. They\'re never told. You can unblock anytime from settings.';

  @override
  String get commonBlock => 'Block';

  @override
  String get chatSaved => 'Saved';

  @override
  String get chatRemovedFromSaved => 'Removed from saved';

  @override
  String get chatForwardTo => 'Forward to';

  @override
  String get chatNoContactsToForward => 'No contacts to forward to';

  @override
  String get chatToday => 'Today';

  @override
  String get chatYesterday => 'Yesterday';

  @override
  String get chatThisMessageCanT => 'This message can\'t be shown';

  @override
  String get chatJumpToTheNewest => 'Jump to the newest';

  @override
  String get chatBuildingAPrivateRoute => 'Building a private route · first connect is the slow one, later ones are quick. Anything you send now is queued and delivers itself.';

  @override
  String get chatTheNextPhotoYou => 'The next photo you send opens protected · Kryfo blocks screenshots of it';

  @override
  String get chatPhotoProtectionOff => 'Photo protection off';

  @override
  String get chatAcceptToReplyThey => 'Accept to reply. Until you do, they can send one more message.';

  @override
  String chatIntroducedYouAcceptTo(Object introducer) {
    return '$introducer introduced you. Accept to reply.';
  }

  @override
  String chatIntroducedYouSayHello(Object vouchNames) {
    return '$vouchNames introduced you. Say hello. They got your card too.';
  }

  @override
  String get chatIntroduceTo => 'Introduce to...';

  @override
  String get chatAcceptThemFirst => 'Accept them first';

  @override
  String get chatMessageRequest => 'Message request';

  @override
  String get chatSeesInRequests => 'They see it in their requests and can accept.';

  @override
  String get chatWaitingForThemTo => 'Waiting for them to accept your request';

  @override
  String get chatWaitsToSend => 'Waiting to send';

  @override
  String get chatSendsWhenAccepted => 'Sends when they accept';

  @override
  String get chatTheyMayNotKnow => 'They may not know you accepted';

  @override
  String get chatYouBlockedThisContact => 'You blocked this contact';

  @override
  String get chatSupporter => 'Supporter';

  @override
  String get chatEncryptedDirect => 'Encrypted · direct';

  @override
  String get chatEncryptedOverTor => 'Encrypted · over Tor';

  @override
  String get chatSearchThisChat => 'Search this chat';

  @override
  String get chatContactOptions => 'Contact options';

  @override
  String get commonClose => 'Close';

  @override
  String get chatFindInConversation => 'Find in conversation';

  @override
  String get chatNoMatches => 'No matches';

  @override
  String chatOf(int count, int pos) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);
    final intl.NumberFormat posNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String posString = posNumberFormat.format(pos);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '*$posString* of $countString matches',
      one: '*$posString* of $countString match',
    );
    return '$_temp0';
  }

  @override
  String get chatPreviousMatch => 'Previous match';

  @override
  String get chatNextMatch => 'Next match';

  @override
  String get chatPhotoUnavailable => 'Photo unavailable';

  @override
  String get chatDelivered => 'Delivered';

  @override
  String get chatEdited => 'Edited';

  @override
  String get chatFailedTapToRetry => 'Failed · tap to retry';

  @override
  String get chatReplyingTo => 'Replying to them';

  @override
  String get chatReplyingToYourself => 'Replying to yourself';

  @override
  String get chatReply => 'Reply';

  @override
  String get chatSayHi => 'Say hi.';

  @override
  String get chatTheirWordsComing => 'Their messages are on the way…';

  @override
  String get chatJustTheTwoOf => 'Just the two of you, end-to-end encrypted.';

  @override
  String get chatSealLine => 'End-to-end encrypted';

  @override
  String get chatSayHiSoThey => 'Say hi so they see you';

  @override
  String get chatTheyWonTKnow => 'They won\'t know you added them until your first message arrives.';

  @override
  String get chatWave => 'Wave';

  @override
  String get chatMicPermissionNeeded => 'Mic permission needed';

  @override
  String get chatTheMicWouldNot => 'The mic would not start. Try again';

  @override
  String get chatReleaseToCancel => 'Release to cancel';

  @override
  String get chatVoiceHiddenSlideTo => 'Voice hidden · slide to cancel';

  @override
  String get chatSlideToCancel => 'Slide to cancel';

  @override
  String get chatGhostMode => 'Timed messages';

  @override
  String chatMessagesBurnAfter(Object humanBurn) {
    return 'burn after $humanBurn';
  }

  @override
  String get chatTimedMessages => 'Timed messages';

  @override
  String get chatOpenTheCamera => 'Open the camera';

  @override
  String get chatMessage => 'Message';

  @override
  String get commonSend => 'Send';

  @override
  String get chatHoldToRecord => 'Hold to record a voice note';

  @override
  String get chatSecurityCodeChanged => 'Security code changed';

  @override
  String get chatCompareTitle => 'Compare the safety number';

  @override
  String chatCompareLine(Object peerName) {
    return 'Three words can be copied. To know this chat is really with $peerName, compare the safety number with them, in person or on a call.';
  }

  @override
  String get chatCompareLater => 'Later';

  @override
  String get chatCompareNow => 'Compare';

  @override
  String chatKeyHeldLine(Object peerName) {
    return 'You verified $peerName before. Nothing is sent until you check the new number or accept the new key. Their messages still arrive.';
  }

  @override
  String get chatCheckTheNumber => 'Check the number';

  @override
  String get chatAcceptNewKey => 'Accept new key';

  @override
  String get chatAcceptNewKeyTitle => 'Accept their new key?';

  @override
  String chatAcceptNewKeyLine(Object peerName) {
    return 'Kryfo then sends to the new key without a check, and $peerName is no longer marked verified. You can verify them again any time.';
  }

  @override
  String chatMayHaveReinstalledOr(Object peerName) {
    return '$peerName may have reinstalled, or someone could be impersonating them. Compare safety numbers to be sure.';
  }

  @override
  String get chatOk => 'Ok';

  @override
  String get chatVerify => 'Verify';

  @override
  String get cleanKryfoCanTClean => 'Kryfo can’t clean this kind of file yet.';

  @override
  String get cleanThisIsAMotion => 'This is a motion photo.';

  @override
  String get cleanThisPictureIsToo => 'This picture is too large to clean here.';

  @override
  String get cleanThisFileIsDamaged => 'This file is damaged or cut short.';

  @override
  String get cleanKryfoCouldNotMake => 'Kryfo could not make this one clean.';

  @override
  String get cleanNotEnoughRoomOn => 'Not enough room on the phone.';

  @override
  String get cleanNotEnoughRoomOnDesk => 'Not enough room on the computer.';

  @override
  String get cleanKryfoCouldNotOpen => 'Kryfo could not open that file.';

  @override
  String get cleanItCleansJpegPng => 'It cleans JPEG, PNG, WebP, HEIC, AVIF, GIF, MP4 and MOV. Nothing was changed.';

  @override
  String get cleanItHoldsAShort => 'It holds a short video beside the picture, and Kryfo can’t clean that part yet. Turn motion off in your camera, or send a screenshot of it.';

  @override
  String get cleanPicturesOver64Mb => 'Pictures over 64 MB are not cleaned on the phone. Nothing was changed.';

  @override
  String get cleanPicturesOver64MbDesk => 'Pictures over 64 MB are not cleaned on a computer. Nothing was changed.';

  @override
  String get cleanKryfoCouldNotRead => 'Kryfo could not read it to the end, so it won’t call it clean. No copy was made.';

  @override
  String get cleanSomethingInsideIsOf => 'Something inside is of a kind it does not know how to remove, so no copy was made.';

  @override
  String get cleanFreeSomeSpaceAnd => 'Free some space and try again. Nothing was changed.';

  @override
  String get cleanTheAppThatShared => 'The app that shared it may have taken it back. Try sharing it again.';

  @override
  String get cleanTheAppThatSharedDesk => 'It may have moved, or another app may hold it. Try picking it again.';

  @override
  String get cleanNoAppOnThis => 'No app on this phone took the file.';

  @override
  String get cleanCouldNotSaveIt => 'Could not save it. Check the phone has room.';

  @override
  String get cleanCouldNotSaveItDesk => 'Could not save it. Check the computer has room.';

  @override
  String get cleanTheOriginalIsGone => 'The original is gone. The clean copy stays.';

  @override
  String get cleanAndroidWouldNotDelete => 'Android would not delete it. Remove it from the gallery by hand.';

  @override
  String get cleanCleanCopy => 'Clean copy';

  @override
  String get cleanShareCleanCopy => 'Share clean copy';

  @override
  String get cleanSaveToGallery => 'Save to gallery';

  @override
  String get cleanSaveToGalleryDesk => 'Save clean copy';

  @override
  String get commonStop => 'Stop';

  @override
  String get cleanReadingTheFile => 'Reading the file';

  @override
  String get cleanCleaning => 'Cleaning';

  @override
  String cleanOf(Object prettySize, Object prettySize2) {
    return '$prettySize of $prettySize2';
  }

  @override
  String get cleanEverythingStaysOnThis => 'Everything stays on this phone.';

  @override
  String get cleanEverythingStaysOnThisDesk => 'Everything stays on this computer.';

  @override
  String get cleanAlreadyClean => 'Already clean.';

  @override
  String get cleanClean => 'Clean.';

  @override
  String get cleanThereWasNothingTo => 'There was nothing to find.';

  @override
  String get cleanNothingLeftToFind => 'Nothing left to find.';

  @override
  String get cleanSameVideoSameQuality => 'Same video, same quality';

  @override
  String get cleanSamePictureSameQuality => 'Same picture, same quality';

  @override
  String get cleanSamePicture => 'Same picture';

  @override
  String cleanRemoved(Object label) {
    return '$label, removed';
  }

  @override
  String get cleanRemoved2 => 'REMOVED';

  @override
  String get cleanWithTheLocationInside => 'with the location inside. Anyone who gets that one gets your street.';

  @override
  String get cleanWithEverythingItKnew => 'with everything it knew still inside.';

  @override
  String get cleanOriginal => 'ORIGINAL';

  @override
  String get cleanClean2 => 'CLEAN';

  @override
  String get cleanSavedToYourGallery => 'Saved to your gallery.';

  @override
  String get cleanSavedToYourGalleryDesk => 'Saved where you picked.';

  @override
  String cleanTheOriginalIsStill(Object what) {
    return 'The original is still there too, $what';
  }

  @override
  String cleanTheOriginalIsStillWhereIt(Object what) {
    return 'The original is still where it was, $what Kryfo can’t remove it from here, so delete it in the app it came from.';
  }

  @override
  String get cleanDeleteTheOriginal => 'Delete the original';

  @override
  String get cleanKeepBoth => 'Keep both';

  @override
  String get commonDone => 'Done';

  @override
  String get cleanAndroidWillAskYou => 'ANDROID WILL ASK YOU TO CONFIRM';

  @override
  String get contactYourNameForThem => 'Your name for them';

  @override
  String get contactStaysOnThisPhone => 'Stays on this phone. They never see it.';

  @override
  String get contactStaysOnThisPhoneDesk => 'Stays on this computer. They never see it.';

  @override
  String get contactClear => 'Clear';

  @override
  String get contactMessage => 'Message';

  @override
  String get contactKeysVerified => 'Keys verified';

  @override
  String get contactVerifyKeys => 'Verify keys';

  @override
  String get contactVouches => 'Vouches';

  @override
  String get contactUnmute => 'Unmute';

  @override
  String get contactMute => 'Mute';

  @override
  String get contactUnpin => 'Unpin';

  @override
  String get contactPinToTop => 'Pin to top';

  @override
  String get contactArchive => 'Archive';

  @override
  String get contactOutOfTheList => 'Out of the list until they write again';

  @override
  String contactBlock(Object name) {
    return 'Block $name?';
  }

  @override
  String get contactTheirMessagesStopArriving => 'Their messages stop arriving. They are not told.';

  @override
  String get contactDeleteChat => 'Delete chat';

  @override
  String get contactMessagesAndContactGone => 'Messages and contact, gone from this phone';

  @override
  String get contactMessagesAndContactGoneDesk => 'Messages and contact, gone from this computer';

  @override
  String get contactDeleteThisChat => 'Delete this chat?';

  @override
  String get contactEveryMessageAndThe => 'Every message and the contact, gone from this phone. Nothing is sent to them.';

  @override
  String get contactEveryMessageAndTheDesk => 'Every message and the contact, gone from this computer. Nothing is sent to them.';

  @override
  String get commonDelete => 'Delete';

  @override
  String get contactDeleted => 'Deleted';

  @override
  String get contactToday => 'Today';

  @override
  String contactD(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '${count}d',
    );
    return '$_temp0';
  }

  @override
  String contactMo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '${count}mo',
    );
    return '$_temp0';
  }

  @override
  String contactY(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '${count}y',
    );
    return '$_temp0';
  }

  @override
  String get contactVerified => 'Verified';

  @override
  String get contactChatting => 'Chatting';

  @override
  String get contactNothingSharedYet => 'Nothing shared yet';

  @override
  String contactSharedMedia(Object count) {
    return 'Shared media · $count';
  }

  @override
  String get donateBitcoin => 'Bitcoin';

  @override
  String get donateText => '₿';

  @override
  String get donateBadgeUnlocks => 'Badge unlocks';

  @override
  String get donateMonero => 'Monero';

  @override
  String get donateManualNoBadge => 'Manual · no badge';

  @override
  String get donateSolana => 'Solana';

  @override
  String get donateEthereum => 'Ethereum';

  @override
  String get donateText2 => 'Ξ';

  @override
  String donateYourEarlierBitcoinPayment(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'Your earlier bitcoin payment was seen · supporter badge unlocked',
        'patron': 'Your earlier bitcoin payment was seen · patron badge unlocked',
        'guardian': 'Your earlier bitcoin payment was seen · guardian badge unlocked',
        'other': 'Your earlier bitcoin payment was seen · supporter badge unlocked',
      },
    );
    return '$_temp0';
  }

  @override
  String get donateSupport => 'Support';

  @override
  String get donateKeepKryfo => 'Keep Kryfo *independent*';

  @override
  String get donateNoAdsNoInvestors => 'No ads, no investors, nothing to sell. It runs on what backers give.';

  @override
  String get donateBackItAnonymouslyBadge => 'Back it anonymously. Badge opt-in.\n*Every privacy feature is free.*';

  @override
  String get donateAuditTitle => 'Help fund a security audit';

  @override
  String get donateAuditLine => 'Donations here count toward an independent audit. The full report will be public.';

  @override
  String get donateCard => 'Card';

  @override
  String get donateCardOneTime => 'A one-time donation in your browser. You choose the amount.';

  @override
  String get donateCardMarios => 'Card payments go to Marios directly until our fiscal host is set up.';

  @override
  String get donateCardSeesName => 'The payment company sees your name. Crypto is the private way.';

  @override
  String get donateCardPay => 'Pay by card';

  @override
  String get donateNoBitcoinCard => 'No bitcoin? Pay by card';

  @override
  String get donateCardNoBadge => 'Card donations don\'t unlock a badge.';

  @override
  String donateAddressCheckItAgainst(Object coinName) {
    return '$coinName address · check it against your wallet';
  }

  @override
  String get donateAddressCopiedClearsIn => 'Address copied · clears in 60s';

  @override
  String get donateCopyAddress => 'Copy address';

  @override
  String get donateBitcoinIsVerifiedBy => 'Bitcoin is verified by our own node, so your badge unlocks by itself once the payment lands.';

  @override
  String get donateWeCanTVerify => 'We can\'t verify this chain without asking an outside service about you, so we don\'t. Send it if you like. It won\'t unlock a badge.';

  @override
  String get donateBitcoinBadgesNeedOnion => 'Bitcoin badges need Private';

  @override
  String get donateSwitchToOnion => 'Switch to Private';

  @override
  String get donatePayWithBitcoin => 'Pay with bitcoin  →';

  @override
  String get donateBadgesStartAt20 => 'Badges start at \$20';

  @override
  String get donateShowTheAddress => 'Show the address';

  @override
  String donateReviewAmount(String amount) {
    return '$amount in bitcoin';
  }

  @override
  String get donateWhatTheBadgeGives => 'What the badge gives';

  @override
  String get donateGivesMark => 'A mark by your name. You choose who sees it, if anyone.';

  @override
  String get donateGivesReceipt => 'A signed receipt kept on this phone. It proves the badge with no account.';

  @override
  String get donateGivesReceiptDesk => 'A signed receipt kept on this computer. It proves the badge with no account.';

  @override
  String get donateGivesFree => 'Every privacy feature stays free, badge or not.';

  @override
  String get donateAddressOnTap => 'The address is made when you tap below. It stays yours for an hour, so coming back gives you the same one.';

  @override
  String get donateBitcoinBusy => 'Bitcoin is busy right now. Try again later or pay by card.';

  @override
  String get donateBusyPlainAddress => 'You can still send bitcoin to the address below. It gives no badge.';

  @override
  String get donateSameAddressAgain => 'This is the address you opened earlier. If you already sent, wait here.';

  @override
  String get donateReachingThePaymentService => 'Reaching the payment service over Tor…';

  @override
  String get donateThisCanTakeUp => 'This can take a minute or two';

  @override
  String donateSThisCanTake(Object waited) {
    return '${waited}s · this can take a minute or two';
  }

  @override
  String get donateUseTheAddressInstead => 'Use the address instead';

  @override
  String get donateThePaymentServiceIs => 'The payment service is an onion, and only Private can reach it. Nothing was sent.';

  @override
  String get donateTorWasSlowTo => 'Tor was slow to reach the payment service. You can donate to the address below, but your badge won\'t unlock automatically. Try again later for the badge.';

  @override
  String get donateThePaymentServiceIsHavingTrouble => 'The payment service is having trouble right now. You can still donate to the address below, but your badge won\'t unlock automatically. Try again later for the badge.';

  @override
  String get commonTryAgain => 'Try again';

  @override
  String donateBtc(Object btc) {
    return '$btc BTC';
  }

  @override
  String donateSendExactlyThisAmount(Object fmtLeft) {
    return 'Send exactly this amount · expires in $fmtLeft';
  }

  @override
  String get donateOpenWallet => 'Open wallet';

  @override
  String get donateThisScreenUpdatesItself => 'This screen updates itself the moment your payment is seen.\nKeep it open. Nothing is stored and nothing identifies you.';

  @override
  String get donateWatchingTheChainFor => 'Watching the chain for your payment';

  @override
  String get donateThisInvoiceExpired => 'This invoice expired';

  @override
  String get donateInvoicesTimeOutIf => 'Invoices time out. If you already sent the payment, keep this open: we ask the service again every minute for a while, and the next time you open support. Start a fresh one whenever you like.';

  @override
  String get donateNewInvoice => 'New invoice';

  @override
  String get donateIPaidCheckAgain => 'I paid, check again';

  @override
  String get donateNoWallet => 'No wallet app here opens bitcoin links. Copy the address instead.';

  @override
  String get donateChecking => 'Checking…';

  @override
  String get donateNotSeenYet => 'Not seen yet. A payment can take a few minutes to show.';

  @override
  String get donatePaymentConfirmed => 'Payment confirmed';

  @override
  String get donateThankYouForKeeping => 'Thank you for keeping Kryfo independent.';

  @override
  String donateVerifiedOnChainYou(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'Verified on-chain. You\'re a supporter now. No one can take that off you.',
        'patron': 'Verified on-chain. You\'re a patron now. No one can take that off you.',
        'guardian': 'Verified on-chain. You\'re a guardian now. No one can take that off you.',
        'other': 'Verified on-chain. You\'re a supporter now. No one can take that off you.',
      },
    );
    return '$_temp0';
  }

  @override
  String donateVerifiedBadgeStays(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'Verified on-chain. Thank you for giving again. You keep your supporter badge.',
        'patron': 'Verified on-chain. Thank you for giving again. You keep your patron badge.',
        'guardian': 'Verified on-chain. Thank you for giving again. You keep your guardian badge.',
        'other': 'Verified on-chain. Thank you for giving again. You keep your supporter badge.',
      },
    );
    return '$_temp0';
  }

  @override
  String get donateWearMyBadge => 'Wear my badge';

  @override
  String get donateJustGladToHelp => 'Just glad to help';

  @override
  String get gettingMessagesAlwaysOn => 'Always on';

  @override
  String get gettingMessagesMostPrivate => 'Most private';

  @override
  String get gettingMessagesMessagesArriveInstantlyNothing => 'Uses the most battery.\nInstant, and nothing leaves Tor.';

  @override
  String get gettingMessagesArriveInstantlyFast => 'Uses the most battery.\nInstant on Fast.';

  @override
  String get gettingMessagesCheckIns => 'Check-ins';

  @override
  String get gettingMessagesLightest => 'Lightest';

  @override
  String get gettingMessagesKryfoLooksForMessages => 'Kryfo checks every 15 minutes, so messages can be late.\nEasy on battery.';

  @override
  String get gettingMessagesAGenericAlertWith => 'A generic alert, with no sender and no message text';

  @override
  String get gettingMessagesShowsMessageTextIn => 'Shows message text in notifications, even while Kryfo is locked.';

  @override
  String get gettingMessagesWhenThePhoneSits => 'When the phone sits still, Android spaces check-ins further apart. The line above shows the real last one. While Kryfo is open it stays connected.';

  @override
  String get groupChatJumpToTheNewest => 'Jump to the newest';

  @override
  String get groupChatYou => 'You';

  @override
  String get groupChatVoiceMessage => 'Voice message';

  @override
  String get groupChatQuotedPhoto => 'Photo';

  @override
  String get groupChatMessageUnavailable => 'Message unavailable';

  @override
  String get groupChatTorIsNotUp => 'Tor isn\'t connected yet · no link preview';

  @override
  String get groupChatCouldnTReachIt => 'Couldn\'t reach the page · no link preview';

  @override
  String get groupChatNoTitleCameBack => 'That page has no title · no link preview';

  @override
  String get groupChatCouldnTFetchIt => 'Couldn\'t load a preview';

  @override
  String get groupChatCamera => 'Camera';

  @override
  String get groupChatGallery => 'Gallery';

  @override
  String get groupChatVideo => 'Video';

  @override
  String get groupChatGifFromPhone => 'Gif from phone';

  @override
  String get groupChatGifFromPhoneDesk => 'Gif from computer';

  @override
  String get groupChatCouldNotReadThat => 'Could not read that file';

  @override
  String get groupChatGifTooBig8 => 'Gif too big · 8 mb max';

  @override
  String get groupChatCouldNotCleanThat => 'Could not clean that gif';

  @override
  String get groupChatCouldNotCleanThatVideo => 'Could not clean that video';

  @override
  String get groupChatToday => 'Today';

  @override
  String get groupChatYesterday => 'Yesterday';

  @override
  String get groupChatYou2 => 'You';

  @override
  String groupChatThisChatHasPins(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'This chat has $countString pins already',
      one: 'This chat has $countString pin already',
    );
    return '$_temp0';
  }

  @override
  String get groupChatUnpinThisMessage => 'Unpin this message?';

  @override
  String get groupChatPinThisMessage => 'Pin this message?';

  @override
  String get groupChatItLeavesThePinned => 'It leaves the pinned list for everyone here.';

  @override
  String get groupChatItGoesUnderThe => 'It goes under the pin at the top of the chat, for everyone here.';

  @override
  String get groupChatUnpin => 'Unpin';

  @override
  String get groupChatPinIt => 'Pin it';

  @override
  String get groupChatNotNow => 'Not now';

  @override
  String get groupChatSaved => 'Saved';

  @override
  String get groupChatRemovedFromSaved => 'Removed from saved';

  @override
  String get groupChatForwardTo => 'Forward to';

  @override
  String get groupChatNoContactsToForward => 'No contacts to forward to';

  @override
  String get groupChatEditMessage => 'Edit message';

  @override
  String get groupChatUnsendMessage => 'Unsend message';

  @override
  String get groupChatItDisappearsWithNo => 'Deleted for everyone.';

  @override
  String get groupChatUnsend => 'Unsend';

  @override
  String groupChatThisRoomAndEverything(Object expiryWords) {
    return 'This room and everything in it disappears in $expiryWords';
  }

  @override
  String groupChatGhostModeOnBurns(Object fmtBurn) {
    return 'Timed messages · burn after $fmtBurn';
  }

  @override
  String get groupChatGroupCreatedSayHi => 'Group created. Say hi.';

  @override
  String get groupChatNoMessagesYet => 'No messages yet.';

  @override
  String get groupChatEveryoneHereReads => 'Everyone here reads what you write.';

  @override
  String get groupChatNobodyHereYet => 'Nobody is here yet.';

  @override
  String get groupChatShareTheRoomLink => 'Share the room link. Whoever joins reads what is written from then on.';

  @override
  String get groupChatNobodyToReadIt => 'Nobody else is here to read it.';

  @override
  String get groupChatThisMessageCanT => 'This message can\'t be shown';

  @override
  String groupChatS(Object s) {
    return '${s}s';
  }

  @override
  String groupChatM(Object s) {
    return '${s}m';
  }

  @override
  String groupChatH(Object s) {
    return '${s}h';
  }

  @override
  String groupChatD(Object s) {
    return '${s}d';
  }

  @override
  String groupChatHere(int count, Object time) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$time · $countString here',
    );
    return '$_temp0';
  }

  @override
  String groupChatMembers(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString members',
      one: '$countString member',
    );
    return '$_temp0';
  }

  @override
  String get groupChatSearchThisChat => 'Search this chat';

  @override
  String groupChatReplyingTo(Object name) {
    return 'Replying to $name';
  }

  @override
  String get groupChatReplyingToYou => 'Replying to you';

  @override
  String get groupChatOpenTheCamera => 'Open the camera';

  @override
  String get groupChatMessage => 'Message';

  @override
  String get groupChatSupporter => 'Supporter';

  @override
  String get groupChatEdited => 'Edited';

  @override
  String get groupChatTapToRetry => '! Tap to retry';

  @override
  String groupChatFileReach(int have, int count) {
    final intl.NumberFormat haveNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String haveString = haveNumberFormat.format(have);
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      have,
      locale: localeName,
      other: 'Sent · $haveString of $countString have it',
      one: 'Sent · $haveString of $countString has it',
      zero: 'Sent · on its way',
    );
    return '$_temp0';
  }

  @override
  String groupChatFileGaveUp(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sent · $countString didn\'t get it',
      one: 'Sent · $countString didn\'t get it',
    );
    return '$_temp0';
  }

  @override
  String get groupChatReply => 'Reply';

  @override
  String get groupChatPin => 'Pin';

  @override
  String get groupChatUnsave => 'Unsave';

  @override
  String get groupChatForward => 'Forward';

  @override
  String get groupInfoGroup => 'Group';

  @override
  String get groupInfoRenameGroup => 'Rename group';

  @override
  String get groupInfoRename => 'Rename';

  @override
  String get groupInfoNoContactsToAdd => 'No contacts to add';

  @override
  String get groupInfoCouldNotAdd => 'Could not add';

  @override
  String groupInfoRemove(Object haloId) {
    return 'Remove $haloId?';
  }

  @override
  String get groupInfoTheyWillStopReceiving => 'They will stop receiving messages from this group.';

  @override
  String get groupInfoResetLink => 'Reset link';

  @override
  String get groupInfoResetTheRoomLink => 'Reset the room link?';

  @override
  String get groupInfoResetLinkLine => 'The old link stops working. People in the room stay and get the new link.';

  @override
  String get groupInfoRemoveRoomLine => 'They can join again with the room link. Reset the link to keep them out. People still in the room get the new one.';

  @override
  String get groupInfoRemoveAndResetLink => 'Remove and reset link';

  @override
  String get groupInfoCouldNotResetLink => 'Could not reset the link';

  @override
  String get roomLinkNewLinkTheOld => 'New link. The old one no longer works.';

  @override
  String appGroupHoldsUpTo(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'A group holds up to $countString people',
      one: 'A group holds up to $countString person',
    );
    return '$_temp0';
  }

  @override
  String get commonRemove => 'Remove';

  @override
  String get groupInfoClearChat => 'Clear chat?';

  @override
  String get groupInfoEveryMessageHereIs => 'Every message here is erased from this phone. This only clears your copy, other members keep theirs.';

  @override
  String get groupInfoEveryMessageHereIsDesk => 'Every message here is erased from this computer. This only clears your copy, other members keep theirs.';

  @override
  String get groupInfoClear => 'Clear';

  @override
  String get groupInfoChatCleared => 'Chat cleared';

  @override
  String get groupInfoLeaveRoom => 'Leave room?';

  @override
  String get groupInfoLeaveGroup => 'Leave group?';

  @override
  String get groupInfoEverythingInItIs => 'Everything in it is wiped from this phone now, and the key you used here is gone for good.';

  @override
  String get groupInfoEverythingInItIsDesk => 'Everything in it is wiped from this computer now, and the key you used here is gone for good.';

  @override
  String groupChatYouWereRemovedFrom(Object name) {
    return 'You were removed from $name';
  }

  @override
  String get groupInfoLeaveGroupLine => 'You will stop receiving its messages, and everything in it is wiped from this phone.';

  @override
  String get groupInfoLeaveGroupLineDesk => 'You will stop receiving its messages, and everything in it is wiped from this computer.';

  @override
  String get groupInfoLeaveGroupAdmin => 'You will stop receiving its messages, and everything in it is wiped from this phone. You are its admin, so once you leave no one can change who is in it or rename it.';

  @override
  String get groupInfoLeaveGroupAdminDesk => 'You will stop receiving its messages, and everything in it is wiped from this computer. You are its admin, so once you leave no one can change who is in it or rename it.';

  @override
  String get groupInfoLeaveRoomMaker => 'Everything in it is wiped from this phone now, and the key you used here is gone for good. You made this room, so its link stops letting anyone in.';

  @override
  String get groupInfoLeaveRoomMakerDesk => 'Everything in it is wiped from this computer now, and the key you used here is gone for good. You made this room, so its link stops letting anyone in.';

  @override
  String get groupInfoLeave => 'Leave';

  @override
  String get groupInfoGroupInfo => 'Group info';

  @override
  String groupInfo1Member(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString members',
      one: '$countString member',
    );
    return '$_temp0';
  }

  @override
  String get groupInfoAdmin => 'Admin';

  @override
  String get groupInfoMembers2 => 'Members';

  @override
  String get groupInfoInvite => 'Invite';

  @override
  String get commonAdd => 'Add';

  @override
  String get groupInfoYou => 'You';

  @override
  String get groupInfoRemoveFromGroup => 'Remove from group';

  @override
  String get groupInfoWallpaper => 'Wallpaper';

  @override
  String get groupInfoSharedMedia => 'Shared media';

  @override
  String get groupInfoLeaveRoom2 => 'Leave room';

  @override
  String get groupInfoLeaveGroup2 => 'Leave group';

  @override
  String get groupInfoAddMembers => 'Add members';

  @override
  String groupInfoAdd(Object pickedLength) {
    return 'Add $pickedLength';
  }

  @override
  String handleYouAre(Object h) {
    return 'You are @$h';
  }

  @override
  String get handlePublicHandle => 'Public handle';

  @override
  String get handleOptionalYourThreeWords => 'Optional. Your three words keep working either way.';

  @override
  String get handleHintName => 'name';

  @override
  String get handleALineAboutYou => 'A line about you · optional';

  @override
  String get handleClaiming => 'Claiming…';

  @override
  String get handleClaimThisHandle => 'Claim this handle';

  @override
  String get handleAnyoneWithThisLink => 'Anyone with this link can start a private chat with you. It carries your invite and nothing else.';

  @override
  String get handleLinkCopied => 'Link copied';

  @override
  String get handleDeleteThisHandle => 'Remove my @name';

  @override
  String handleDeleteTitle(Object handle) {
    return 'Remove @$handle?';
  }

  @override
  String get handleDeleteLine => 'Kryfo stops sending it. Your contacts see the name they gave you, or your three words, once their phone checks.';

  @override
  String get handleDeleteYes => 'Remove my @name';

  @override
  String get handleDeleting => 'Removing…';

  @override
  String get handleChecking => 'Checking…';

  @override
  String get handleAvailable => 'Available';

  @override
  String get handleAlreadyTaken => 'Already taken';

  @override
  String get handleNameRule => '5 to 20 characters: a-z, 0-9 or _';

  @override
  String get handleWhatAHandleDoes => 'What a handle does';

  @override
  String get handleAnyoneWhoKnowsIt => 'Anyone who knows it can ask to message you. The page holds your invite and the line you wrote, nothing else, and keeps no record of who reads it. You can delete it whenever you like.';

  @override
  String handleIsNotYoursOn(Object handle) {
    return '@$handle is not yours on this phone';
  }

  @override
  String handleIsNotYoursOnDesk(Object handle) {
    return '@$handle is not yours on this computer';
  }

  @override
  String handleTheRegistryHoldsIt(Object handle) {
    return 'The registry holds it under a different key, most likely an identity this phone had before a restore. People who add @$handle are not reaching you. It cannot be released or updated from here. Pick another name.';
  }

  @override
  String handleTheRegistryHoldsItDesk(Object handle) {
    return 'The registry holds it under a different key, most likely an identity this computer had before a restore. People who add @$handle are not reaching you. It cannot be released or updated from here. Pick another name.';
  }

  @override
  String get handleForgetItOnThis => 'Forget it on this phone';

  @override
  String get handleForgetItOnThisDesk => 'Forget it on this computer';

  @override
  String get homeAddAContact => 'Add a contact';

  @override
  String get commonSettings => 'Settings';

  @override
  String get homeYourKryfo => 'Your Kryfo';

  @override
  String homeDateWeekday(Object weekday) {
    return '$weekday,';
  }

  @override
  String get homeAnHour => 'an hour';

  @override
  String homeHours(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString hours',
      one: '$countString hour',
    );
    return '$_temp0';
  }

  @override
  String homeMinutes(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString minutes',
      one: '$countString minute',
    );
    return '$_temp0';
  }

  @override
  String get homeKryfoIsOffline => 'Kryfo is offline';

  @override
  String homeTorHasNotBeen(Object howLong) {
    return 'Tor has not been able to connect for $howLong. Nothing can arrive or leave until it does.';
  }

  @override
  String get homeReconnecting => 'Reconnecting';

  @override
  String get homeReconnect => 'Reconnect';

  @override
  String get homeWhatIsWrong => 'What is wrong';

  @override
  String get homeKryfoWillCheckIn => 'Kryfo will check in every 15 minutes';

  @override
  String get homeYourPhoneKeepsStopping => 'Your phone keeps stopping Kryfo';

  @override
  String get homeItHasClosedKryfo => 'It has closed Kryfo three times today, so messages were late or waited. Check-ins survive that: Kryfo wakes every 15 minutes instead of staying connected.';

  @override
  String get homeSwitchToCheckIns => 'Switch to check-ins';

  @override
  String get homeNotNow => 'Not now';

  @override
  String get homeNotificationsAreOff => 'Notifications are off';

  @override
  String get homeAndroidIsBlockingThem => 'Android is blocking them, so nothing reaches you while Kryfo is closed. Messages still arrive when you open it.';

  @override
  String get homeCouldnTOpenIt => 'Couldn\'t open it. Look for Kryfo in phone settings';

  @override
  String get homeTurnThemOn => 'Turn them on';

  @override
  String get homeLeaveThemOff => 'Leave them off';

  @override
  String get homeKeepWaiting => 'Keep waiting';

  @override
  String get homeFirstRunBridgeHint => 'Still connecting? Connect once through a VPN, or paste bridges.';

  @override
  String get homeOffline => 'Offline';

  @override
  String get homeWaiting => 'Waiting';

  @override
  String get homeNothingWaitingToSend => 'Nothing waiting to send';

  @override
  String homeWaitingSendsWhenYou(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString waiting · sends when you\'re back',
    );
    return '$_temp0';
  }

  @override
  String get homeNoKryfosYet => 'Your chats will appear here';

  @override
  String get homeScanTheirCodeSend => 'Scan their code, send them a link, or type the @name they gave you.';

  @override
  String get homeScanTheirCodeSendDesk => 'Send them a link, or type the @name they gave you.';

  @override
  String get homeAddSomeone => 'Add someone';

  @override
  String get homeArchived => 'Archived';

  @override
  String home1Chat(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString chats',
      one: '$countString chat',
    );
    return '$_temp0';
  }

  @override
  String get homeGroups => 'Groups';

  @override
  String get homeRoom => 'Room';

  @override
  String get homeNew => 'New';

  @override
  String homeRoomExpired(Object expiredRoomName) {
    return '$expiredRoomName · room expired';
  }

  @override
  String get homeMentionedYou => 'Mentioned you';

  @override
  String homeMembers(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString members',
      one: '$countString member',
    );
    return '$_temp0';
  }

  @override
  String get homeSupporter => 'Supporter';

  @override
  String get homeUnmute => 'Unmute';

  @override
  String get homeMute => 'Mute';

  @override
  String get homeArchive => 'Archive';

  @override
  String get homeDeleteChat => 'Delete chat';

  @override
  String get homeMessagesAndContactGone => 'Messages and contact, gone from this phone';

  @override
  String get homeMessagesAndContactGoneDesk => 'Messages and contact, gone from this computer';

  @override
  String get homeDeleteThisChat => 'Delete this chat?';

  @override
  String homeEveryMessageWithGoes(Object c) {
    return 'Every message with $c goes, and they stop being a contact. It only clears this phone. Their copy stays with them. If they message again it lands in requests.';
  }

  @override
  String homeEveryMessageWithGoesDesk(Object c) {
    return 'Every message with $c goes, and they stop being a contact. It only clears this computer. Their copy stays with them. If they message again it lands in requests.';
  }

  @override
  String get homeQueued => 'Queued';

  @override
  String get homeBlocked => 'Blocked';

  @override
  String get homeRoomInvite => 'Room invite';

  @override
  String get homeNow => 'Now';

  @override
  String homeM(Object inMinutes) {
    return '${inMinutes}m';
  }

  @override
  String homeH(Object inHours) {
    return '${inHours}h';
  }

  @override
  String get homeYesterday => 'Yesterday';

  @override
  String homeD(Object inDays) {
    return '${inDays}d';
  }

  @override
  String get homeNoteToSelf => 'Note to self';

  @override
  String get homeOnlyOnThisPhone => 'Only on this phone';

  @override
  String get homeOnlyOnThisPhoneDesk => 'Only on this computer';

  @override
  String get homeSaved => 'Saved';

  @override
  String get homeKeptFromEveryChat => 'Kept from every chat';

  @override
  String get homeRequests => 'Requests';

  @override
  String home1PersonWantsTo(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString people want to reach you',
      one: '$countString person wants to reach you',
    );
    return '$_temp0';
  }

  @override
  String introduceGotItButCould(Object b, Object c) {
    return '$b got it, but $c could not be reached';
  }

  @override
  String introduceGotItButCouldNotBe(Object c, Object b) {
    return '$c got it, but $b could not be reached';
  }

  @override
  String introduceIntroduced(Object b, Object c) {
    return '$b and $c now have each other\'s card';
  }

  @override
  String get introduceCouldNotReachEither => 'Could not reach either of them. Try again later';

  @override
  String introduceIntroduceTo(Object peerName) {
    return 'Introduce $peerName to...';
  }

  @override
  String get introduceBothOfThemGet => 'Both of them get the other\'s card. Neither sees your name for the other.';

  @override
  String get introduceNoOneElseTo => 'No one else to introduce yet. Add another contact first.';

  @override
  String get introduceANoteLikeMy => 'A note, like \"my cousin\" (optional)';

  @override
  String introduceOfIntroductionsLeftThis(int max, int left) {
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String maxString = maxNumberFormat.format(max);
    final intl.NumberFormat leftNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String leftString = leftNumberFormat.format(left);

    String _temp0 = intl.Intl.pluralLogic(
      max,
      locale: localeName,
      other: '$leftString of $maxString introductions left this week',
      one: '$leftString of $maxString introduction left this week',
    );
    return '$_temp0';
  }

  @override
  String introduceNoIntroductionsLeftNext(Object refillPhrase) {
    return 'No introductions left. Next one frees up $refillPhrase';
  }

  @override
  String get introduceIntroduce => 'Introduce';

  @override
  String get keyVerificationSafetyNumber => 'Safety number';

  @override
  String get keyVerificationNewNumber => 'Their security code changed while this was open. This is the new number: compare it again.';

  @override
  String get keyVerificationKeyMoved => 'Their security code just changed. Compare the new number.';

  @override
  String keyVerificationNoKeyYet(Object peerName) {
    return 'No key from $peerName yet. Their number shows here once they have written to you.';
  }

  @override
  String keyVerificationWith(Object peerName) {
    return 'With $peerName';
  }

  @override
  String keyVerificationCompareAll(Object peerName) {
    return 'Compare all 12 groups with $peerName, in person or on a call you trust. If every group matches, no one is in between and your messages are for the two of you alone.';
  }

  @override
  String get keyVerificationOtherChannel => 'Comparing in writing works too: send it through a channel other than Kryfo, such as email or another messenger.';

  @override
  String get keyVerificationVerified => 'Verified';

  @override
  String get keyVerificationMarkAsVerified => 'Mark as verified';

  @override
  String get lockFileThatPasswordDoesNot => 'That password does not open it.';

  @override
  String get lockFileThisFileIsDamaged => 'This file is damaged.';

  @override
  String get lockFileThisFileWasLocked => 'This file was locked to a key, not a password.';

  @override
  String get lockFileThisIsNotA => 'This is not a locked file.';

  @override
  String get lockFileNotEnoughFreeMemory => 'Not enough free memory right now.';

  @override
  String get lockFileStopped => 'Stopped.';

  @override
  String get lockFileItNeedsAPassword => 'It needs a password.';

  @override
  String get lockFileKryfoCouldNotRead => 'Kryfo could not read or write the file.';

  @override
  String get lockFileCheckCapitalsAndSpaces => 'Check capitals and spaces. Nobody can reset it.';

  @override
  String get lockFileItMayHaveBeen => 'It may have been cut short on the way. Ask for it to be sent again. Nothing was saved.';

  @override
  String get lockFileItOpensWithThe => 'It opens with the key file of the person it was made for, in the age tool on a computer. Kryfo opens the password kind.';

  @override
  String get lockFileKryfoOpensFilesLocked => 'Kryfo opens files locked with age. Those usually end in .age.';

  @override
  String get lockFileCloseAFewApps => 'Close a few apps and try again. The password check needs a few hundred megabytes for a moment.';

  @override
  String get lockFileNothingWasSaved => 'Nothing was saved.';

  @override
  String get lockFileTypeOneOrLet => 'Type one, or let Kryfo suggest four words.';

  @override
  String get lockFileTheAppThatHolds => 'The app that holds it may have taken it back. Pick it again.';

  @override
  String get lockFileHidePassword => 'Hide password';

  @override
  String get lockFileShowPassword => 'Show password';

  @override
  String get lockFileChangeFile => 'Change file';

  @override
  String get lockFileChange => 'Change';

  @override
  String lockFileOf(Object prettySize, Object prettySize2) {
    return '$prettySize of $prettySize2';
  }

  @override
  String get lockFileEverythingStaysOnThis => 'Everything stays on this phone.';

  @override
  String get lockFileEverythingStaysOnThisDesk => 'Everything stays on this computer.';

  @override
  String get lockFileCouldNotMakeOne => 'Could not make one. Type your own.';

  @override
  String get lockFileWriteItDownBefore => 'Write it down before you lock the file';

  @override
  String get lockFileNoAppOnThis => 'No app on this phone took the file.';

  @override
  String get linkNoAppOpens => 'No app on this phone opens this link.';

  @override
  String get linkNoAppOpensDesk => 'No app on this computer opens this link.';

  @override
  String get placeStubLocation => 'Location';

  @override
  String get lockFileSaved => 'Saved';

  @override
  String get lockFileCouldNotSaveIt => 'Could not save it there. Try another folder.';

  @override
  String get lockFileLocked => 'Locked';

  @override
  String get lockFileLockAFile => 'Lock a file';

  @override
  String get lockFileMixingThePassword => 'Mixing the password';

  @override
  String get lockFileLocking => 'Locking';

  @override
  String get lockFileSaveToFiles => 'Save to Files';

  @override
  String get lockFileSaveToFilesDesk => 'Save file';

  @override
  String get lockFileLockFile => 'Lock file';

  @override
  String get lockFileOnePassword => 'One password.';

  @override
  String get lockFileNothingElseOpensIt => 'Nothing else opens it.';

  @override
  String get lockFileFile => 'File';

  @override
  String lockFileFromFiles(Object prettySize) {
    return '$prettySize · from Files';
  }

  @override
  String get lockFileFromFiles2 => 'From Files';

  @override
  String get lockFilePassword => 'Password';

  @override
  String get lockFileSuggestFourWords => 'Suggest four words';

  @override
  String get lockFileTypeItAgain => 'Type it again';

  @override
  String get lockFileTheTwoDoNot => 'The two do not match yet.';

  @override
  String get lockFileHideTheFileName => 'Hide the file name';

  @override
  String lockFileItWillBeCalled(Object name) {
    return 'It will be called “$name”. Tell them what kind of file it is.';
  }

  @override
  String get lockFileTheNameAloneCan => 'The name alone can say what is inside.';

  @override
  String get lockFileAnyoneWithThePassword => 'Anyone with the password can open it, in Kryfo or on any computer with the free tool age. Forget it and the file is gone for good. Nobody can reset it.';

  @override
  String get lockFileLocked2 => 'Locked.';

  @override
  String get lockFileOnlyThePasswordOpens => 'Only the password opens it.';

  @override
  String lockFileSafeToEmailOr(Object prettySize) {
    return '$prettySize · safe to email or put on a USB stick';
  }

  @override
  String get lockFileNoKryfoOnThe => 'No Kryfo on the other side? On a computer:';

  @override
  String get lockFileItAsksForThe => 'It asks for the password. age is free at age-encryption.org';

  @override
  String lockTooManyTriesS(Object lockState) {
    return 'Too many tries · ${lockState}s';
  }

  @override
  String get lockNotIt => 'Not it';

  @override
  String get lockYourPin => 'Your PIN';

  @override
  String get lockUseFingerprint => 'Use fingerprint';

  @override
  String get lockSetupUnlockWithFingerprint => 'Unlock with fingerprint?';

  @override
  String get lockSetupThePinStillWorks => 'The PIN still works whenever you want it. This is just faster.';

  @override
  String get lockSetupUseFingerprint => 'Use fingerprint';

  @override
  String get lockSetupTurningOn => 'Turning on…';

  @override
  String get lockSetupPinOnly => 'PIN only';

  @override
  String get lockSetupOnceMore => 'Once more';

  @override
  String get lockSetupSetAPin => 'Set a PIN';

  @override
  String get lockSetupThoseWereDifferentFrom => 'Those were different. From the top.';

  @override
  String get lockSetupTheSameFourDigits => 'The same digits again';

  @override
  String get lockSetupFourDigitsAnythingYou => 'Four digits or more, anything you will remember';

  @override
  String get modesFast => 'Fast';

  @override
  String get modesNotChanged => 'The mode didn\'t change. Try again.';

  @override
  String get modesSwitching => 'Switching…';

  @override
  String get modesSpeed => 'Speed';

  @override
  String get modesPrivacy => '& privacy';

  @override
  String get movedWipeThisPhone => 'Wipe Kryfo from this phone?';

  @override
  String get movedWipeThisPhoneDesk => 'Wipe Kryfo from this computer?';

  @override
  String get movedEverythingKryfoHoldsHere => 'Everything Kryfo holds here goes: the messages, the contacts, the keys. The other device keeps all of it. This cannot be undone.';

  @override
  String get movedWipeIt => 'Wipe it';

  @override
  String get movedNotMovingAfterAll => 'Not moving after all?';

  @override
  String get movedOnlyDoThisIf => 'Only do this if the backup was never imported anywhere. If it was, two devices now hold one identity, and messages will start going missing on both.';

  @override
  String get movedIMStayingHere => 'I\'m staying here';

  @override
  String get movedStayingHere => 'Staying here';

  @override
  String movedKryfoWillCloseNow(Object myId) {
    return 'Kryfo will close now. Tap the icon to reopen as $myId.';
  }

  @override
  String movedKryfoWillCloseNowDesk(Object myId) {
    return 'Kryfo will close now. Start it again to open as $myId.';
  }

  @override
  String get movedReopenKryfo => 'Reopen Kryfo';

  @override
  String get movedThisKryfoHasMoved => 'This Kryfo has moved';

  @override
  String movedIsNowOnAnother(Object myId) {
    return '$myId is now on another device. This phone can still show what was here, but nothing new will arrive on it, and anything you send from here won\'t reach anyone.';
  }

  @override
  String movedIsNowOnAnotherDesk(Object myId) {
    return '$myId is now on another device. This computer can still show what was here, but nothing new will arrive on it, and anything you send from here won\'t reach anyone.';
  }

  @override
  String get movedKeepItToRead => 'Keep it to read';

  @override
  String get movedWipeThisPhone2 => 'Wipe Kryfo from this phone';

  @override
  String get movedWipeThisPhone2Desk => 'Wipe Kryfo from this computer';

  @override
  String get movedIMNotMoving => 'I\'m not moving after all';

  @override
  String get myKryfoAHandleIs3 => 'A handle is 3 to 20 letters, digits or _';

  @override
  String get myKryfoInviteCopiedClearsIn => 'Invite copied · clears in 60s';

  @override
  String get myKryfoAddMeOnKryfo2 => 'Add me on Kryfo';

  @override
  String get myKryfoAddSomeone => 'Add someone';

  @override
  String get myKryfoKryfoDoesnTScan => 'Kryfo doesn\'t scan your contacts, that\'s the point.';

  @override
  String get myKryfoIfThisLinkEnds => 'If this link ends up somewhere you did not mean, reset it in settings. Everyone who has it needs a new one then.';

  @override
  String get myKryfoWayQr => 'Show a QR code';

  @override
  String get myKryfoWayQrLine => 'Best when you\'re together';

  @override
  String get myKryfoWayCode => 'Read out a code';

  @override
  String get myKryfoWayCodeLine => 'Eight digits, ten minutes';

  @override
  String get myKryfoWayLink => 'Send a link';

  @override
  String get myKryfoWayLinkLine => 'In any messenger';

  @override
  String get myKryfoWayIntro => 'Get introduced';

  @override
  String get myKryfoWayIntroLine => 'A friend you both know';

  @override
  String get myKryfoWayName => 'Type their @name';

  @override
  String get myKryfoWayNameLine => 'Works if they claimed one';

  @override
  String get myKryfoMakeACode => 'Make a code';

  @override
  String get myKryfoAlreadyShareAFriend => 'Already share a friend on Kryfo? They can introduce you both from their chat, and you skip the request.';

  @override
  String get myKryfoHandleCopied => 'Handle copied';

  @override
  String get myKryfoPointYourPhonesAt => 'Point your phones at each other. Nothing goes through a server.';

  @override
  String get myKryfoPointYourPhonesAtDesk => 'They scan this code with their phone. Nothing goes through a server.';

  @override
  String get myKryfoScanTheirsInstead => 'Scan theirs instead';

  @override
  String get myKryfoTheyReadYouA => 'They read you a code';

  @override
  String get myKryfoYourLinkAppearsOnce => 'Your link appears once you are connected';

  @override
  String get myKryfoTheLinkCarriesYour => 'The link carries your three words, your address and the keys to start a chat. It works until you reset it in settings.';

  @override
  String get myKryfoSendTheLink => 'Send the link';

  @override
  String get myKryfoAsACard => 'As a card';

  @override
  String get myKryfoAnImageWithThe => 'An image with the qr';

  @override
  String get myKryfoAsAFile => 'As a file';

  @override
  String get myKryfoContactFile => 'Contact file';

  @override
  String get myKryfoTheLookupAsksFor => 'The lookup sends that one name and nothing about you. Your first message to them still arrives as a request.';

  @override
  String get myKryfoLooking => 'Looking…';

  @override
  String get myKryfoFindThem => 'Find them';

  @override
  String get myKryfoYourAddressAppearsOnce => 'Your address appears once you are connected';

  @override
  String get myKryfoAPublicHandle => 'A public @name';

  @override
  String get myKryfoPutItInA => 'Put it in a bio. Anyone who knows it can find you.';

  @override
  String get myKryfoANamePeopleCan => 'A name people can find you by. Off until you claim one.';

  @override
  String get newGroupCouldNotCreate => 'Could not create';

  @override
  String get newGroupNewGroup => 'New group';

  @override
  String get newGroupCreating => 'Creating…';

  @override
  String get newGroupCreate => 'Create';

  @override
  String get newGroupGroupName => 'Group name';

  @override
  String get newGroupMembers => 'Members';

  @override
  String get newGroupPickAtLeastOne => 'Pick at least one';

  @override
  String newGroupSelected(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString selected',
    );
    return '$_temp0';
  }

  @override
  String get newGroupAddAtLeastOne => 'Add at least one contact first before creating a group.';

  @override
  String get newGroupNeedsContacts => 'Groups are made with your contacts';

  @override
  String get newGroupAddSomeoneFirst => 'Add someone first. A room needs no contacts: anyone with its link can join.';

  @override
  String get notesDeleteThisNote => 'Delete this note?';

  @override
  String get notesHoldHint => 'Hold a note to copy or delete it.';

  @override
  String get notesMenu => 'Notes menu';

  @override
  String get notesDeleteAll => 'Delete all notes';

  @override
  String get notesDeleteAllTitle => 'Delete all notes?';

  @override
  String get notesDeleteAllLine => 'Every note on this phone goes, for good.';

  @override
  String get notesDeleteAllLineDesk => 'Every note on this computer goes, for good.';

  @override
  String get notesDeleteAllYes => 'Delete all';

  @override
  String get notesThisWeek => 'This week';

  @override
  String get notesShowMore => 'Show more';

  @override
  String get notesShowLess => 'Show less';

  @override
  String get notesGoneFromThisPhone => 'It is gone from this phone for good.';

  @override
  String get notesGoneFromThisPhoneDesk => 'It is gone from this computer for good.';

  @override
  String get notesNoteToSelf => 'Note to self';

  @override
  String get notesOnlyOnThisPhone => 'Only on this phone';

  @override
  String get notesOnlyOnThisPhoneDesk => 'Only on this computer';

  @override
  String get notesAQuietPlace => 'A quiet place';

  @override
  String get notesJotAnythingDownIt => 'Jot anything down. It stays on this phone and never leaves.';

  @override
  String get notesJotAnythingDownItDesk => 'Jot anything down. It stays on this computer and never leaves.';

  @override
  String get notesJotSomethingDown => 'Jot something down…';

  @override
  String get notesExportNotes => 'Export notes';

  @override
  String get notesExport => 'Export';

  @override
  String get notesExportWorking => 'Exporting…';

  @override
  String notesExportCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString notes, oldest first.',
      one: 'One note, oldest first.',
    );
    return '$_temp0';
  }

  @override
  String get notesExportZip => 'Photos and voice notes go in a zip with them.';

  @override
  String get notesExportText => 'Plain text';

  @override
  String get notesExportTextLine => 'A .txt file that opens anywhere';

  @override
  String get notesExportMarkdown => 'Markdown';

  @override
  String get notesExportMarkdownLine => 'A .md file with headings, for note apps';

  @override
  String get notesExportLock => 'Lock with a passphrase';

  @override
  String get notesExportLockLine => 'Open it in Tools with “Open a locked file”, or with age on a computer';

  @override
  String get notesExportPlainTitle => 'Export without a passphrase?';

  @override
  String get notesExportPlainLine => 'Anyone who gets this file can read it.';

  @override
  String get notesExportPlainYes => 'Export without one';

  @override
  String get notesExportKeepLock => 'Keep the passphrase';

  @override
  String get notesExportNotSaved => 'The notes weren\'t saved. The file is still here.';

  @override
  String get notesExportGone => 'The file was cleared when Kryfo locked. Export again to make a new one.';

  @override
  String get notesExportHoldsInstaller => 'This export holds an app installer, so it can\'t be shared. Save it to your phone instead.';

  @override
  String get notesExportHoldsInstallerDesk => 'This export holds an app installer, so it can\'t be shared. Save it to this computer instead.';

  @override
  String get notesExportSaved => 'Notes saved';

  @override
  String notesExportSavedIn(String place) {
    return 'Notes saved in $place';
  }

  @override
  String get notesExportSavedUnchecked => 'Notes saved, but Kryfo couldn\'t check the copy';

  @override
  String get notesExportFailed => 'Couldn\'t export the notes. Nothing was saved.';

  @override
  String get notesExportTooLarge => 'Too large to export. The photos and voice notes come to 4 GB or more.';

  @override
  String get notesExportSubject => 'Kryfo notes';

  @override
  String get onboardingPrivateByDefault => 'Private by default';

  @override
  String get onboardingPrivateMessaging => 'Private messaging,\n*without the catch*.';

  @override
  String get onboardingYourNameIsThree => '*Your name is three words.*\nNo phone, no email, no address book.';

  @override
  String get onboardingNobodyGetsInUnless => '*Nobody gets in unless you let them.*\nWithout a public @name, nobody can look you up.\nStrangers can only knock.';

  @override
  String get onboardingTheFirstConnectionTakes => '*The first connection takes a minute.*\nKryfo builds a private route first. Then it\'s quick.';

  @override
  String get onboardingBegin => 'Begin';

  @override
  String get onboardingHaveABackupRestore => 'Have a backup? Restore →';

  @override
  String get onboardingKryfoIsOpenSource => 'Kryfo is open source';

  @override
  String get onboardingYourKryfoId => 'Your name';

  @override
  String get onboardingGeneratedFromAKey => 'Made from a key only this phone holds.\n*No one else has these words.*';

  @override
  String get onboardingGeneratedFromAKeyDesk => 'Made from a key only this computer holds.\n*No one else has these words.*';

  @override
  String get onboardingTryAnother => 'Try another';

  @override
  String get onboardingUseThisName => 'Use this name →';

  @override
  String get onboardingThreeWords => 'Three words. *Yours alone.*';

  @override
  String get onboardingContinue => 'Continue →';

  @override
  String get onboardingKryfoBuildsAPrivateRouteBefore => 'Kryfo builds a private route before it sends anything. While you are offline, messages wait and arrive when you are back.';

  @override
  String get onboardingYourIdentityLivesOn => 'Your identity lives on this phone.\nBack it up in Settings when you\'re ready.';

  @override
  String get onboardingYourIdentityLivesOnDesk => 'Your identity lives on this computer.\nBack it up in Settings when you\'re ready.';

  @override
  String get onboardingSilentAndAtThe => 'Silent, at the bottom of the shade';

  @override
  String get onboardingItNeverBuzzesTurn => 'It never buzzes.\nTurn it off and messages wait until you open Kryfo.';

  @override
  String get onboardingGotIt => 'Got it →';

  @override
  String get onboardingEveryWayToAdd => 'Every way to add someone';

  @override
  String get onboardingShowYourCodeSend => 'Show your code, share a link, or type their @name.';

  @override
  String get onboardingScanTheirs => 'Scan theirs';

  @override
  String get onboardingPointTheCameraAt => 'Point the camera at their code';

  @override
  String get onboardingNotNowAddPeople => 'Not now · add people later';

  @override
  String get openLockedOpened => 'Opened';

  @override
  String get openLockedOpenALockedFile => 'Open a locked file';

  @override
  String get openLockedCheckingThePassword => 'Checking the password';

  @override
  String get openLockedOpening => 'Opening';

  @override
  String get openLockedFile => 'File';

  @override
  String get openLockedOpenFile => 'Open file';

  @override
  String get openLockedTypeThePassword => 'Type the password.';

  @override
  String get openLockedItOpensOnThis => 'It opens on this phone.';

  @override
  String get openLockedItOpensOnThisDesk => 'It opens on this computer.';

  @override
  String get openLockedLockedFile => 'Locked file';

  @override
  String openLockedFromFiles(Object prettySize) {
    return '$prettySize · from Files';
  }

  @override
  String get openLockedFromFiles2 => 'From Files';

  @override
  String get openLockedPassword => 'Password';

  @override
  String get openLockedThePasswordIsChecked => 'The password is checked first. Only then does Kryfo ask where to put the opened file, and it goes straight there.';

  @override
  String get openLockedOpened2 => 'Opened.';

  @override
  String get openLockedSavedWhereYouChose => 'Saved where you chose.';

  @override
  String get pairCodePairingCode => 'Pairing code';

  @override
  String get pairCodeShowACode => 'Show a code';

  @override
  String get pairCodeEnterOne => 'Enter one';

  @override
  String get pairCodeLooking => 'Looking…';

  @override
  String get pairCodeNothingThereYetTrying => 'Nothing there yet · trying again';

  @override
  String get pairCodeNothingAtThatCode => 'Nothing at that code. It may have burned, or they have not shared it yet.';

  @override
  String get pairCodeUnreached => 'Couldn\'t reach the relays. Try again in a moment.';

  @override
  String get pairCodeFailed => 'That didn\'t work. Try again.';

  @override
  String get pairCodeAddThem => 'Add them';

  @override
  String get pairCodeKeyNumber => 'Key number';

  @override
  String get pairCodeNotAdded => 'Not added. Ask them for a new code.';

  @override
  String get pairCodeEightDigits => 'Eight digits';

  @override
  String get pairCodeTypeTheEightDigits => 'Type the eight digits they read out.';

  @override
  String get pairCodeOldCode => 'That code is from an older Kryfo. Both phones need Kryfo 0.6 or newer.';

  @override
  String get pairCodeOldCodeDesk => 'That code is from an older Kryfo. Both devices need Kryfo 0.6 or newer.';

  @override
  String get pairCodeBothNeed06 => 'Both phones need Kryfo 0.6 or newer.';

  @override
  String get pairCodeBothNeed06Desk => 'Both devices need Kryfo 0.6 or newer.';

  @override
  String get pairCodeWaitingForThem => 'Waiting for them…';

  @override
  String get pairCodeStillWaiting => 'Still waiting. If their screen says a wrong code was typed, check the digits together.';

  @override
  String get pairCodeUnanswered => 'No answer came. Check the code with them and type it again.';

  @override
  String get pairCodeTooManyTries => 'This code was tried three times. Ask them for a new one.';

  @override
  String get pairCodeRanOut => 'That code ran out. Ask them for a new one.';

  @override
  String get pairCodeMatched => 'The code matched. Add each other?';

  @override
  String get pairCodeNotThem => 'Not them';

  @override
  String get pairCodePanelReadEightDigitsOut => 'Read eight digits out loud and you add each other. Nothing else needs to change hands.';

  @override
  String get pairCodePanelOrMakeACode => 'Or make a code to read out';

  @override
  String get pairCodePanelTheyOpenKryfoEight => 'They open Kryfo, tap add, choose pairing code and type these eight digits. Make a new one for the next person.';

  @override
  String get pairCodePanelWrongTyped => 'A wrong code was typed. Read it out again, slowly.';

  @override
  String get pairCodePanelThreeWrong => 'A wrong code was typed three times, so this one stopped. Make a new one.';

  @override
  String get pairCodePanelNotAdded => 'Not added. Make a new code when they\'re ready.';

  @override
  String get panicSetupThoseWereDifferentFrom => 'Those were different. From the top.';

  @override
  String get panicSetupOnceMore => 'Once more';

  @override
  String get panicSetupTheSameFourDigits => 'The same digits again';

  @override
  String get photoKnowsEverythingInside => 'Everything inside';

  @override
  String get photoKnowsVideo => 'Video';

  @override
  String get photoKnowsPhoto => 'Photo';

  @override
  String get photoKnowsVideoCleaner => 'Video cleaner';

  @override
  String get photoKnowsPhotoCleaner => 'Photo cleaner';

  @override
  String get photoKnowsRemoveAllOfIt => 'Remove all of it';

  @override
  String get photoKnowsKeepItAsIt => 'Keep it as it is';

  @override
  String get photoKnowsReadingTheFile => 'Reading the file';

  @override
  String photoKnowsOf(Object prettySize, Object prettySize2) {
    return '$prettySize of $prettySize2';
  }

  @override
  String get photoKnowsEverythingStaysOnThis => 'Everything stays on this phone.';

  @override
  String get photoKnowsEverythingStaysOnThisDesk => 'Everything stays on this computer.';

  @override
  String photoKnowsMapWithAPin(Object place) {
    return 'Map with a pin. $place';
  }

  @override
  String get photoKnowsDrawnOffline => 'DRAWN OFFLINE';

  @override
  String photoKnowsShowEverything(Object title) {
    return '$title. Show everything';
  }

  @override
  String get pinsAppLock => 'App lock';

  @override
  String get pinsYourPin => 'Your PIN';

  @override
  String get commonOn => 'On';

  @override
  String get commonOff => 'Off';

  @override
  String get pinsOpensKryfoFourDigits => 'Opens Kryfo. Asked for when it comes to the front.';

  @override
  String get pinsChangePin => 'Change PIN';

  @override
  String get pinsSetAPin => 'Set a PIN';

  @override
  String get pinsTurnOff => 'Turn off';

  @override
  String get pinsTurnOffTheApp => 'Turn off the app lock?';

  @override
  String get pinsThePinGoesAnd => 'The PIN goes, and the wipe PIN and any hidden chats with it. Anyone holding your phone opens Kryfo as you.';

  @override
  String get pinsThePinGoesAndDesk => 'The PIN goes, and the wipe PIN and any hidden chats with it. Anyone at your computer opens Kryfo as you.';

  @override
  String get pinsUnlockWithFingerprint => 'Unlock with fingerprint';

  @override
  String get pinsFingerOpensDecoy => 'Off while a decoy PIN is set: a finger opens only the decoy.';

  @override
  String get pinsWipePin => 'Wipe PIN';

  @override
  String get pinsNeedsAPinFirst => 'Needs a PIN first';

  @override
  String get pinsSet => 'Set';

  @override
  String get pinsChangeWipePin => 'Change wipe PIN';

  @override
  String get pinsRemove => 'Remove';

  @override
  String get pinsRemoveTheWipePin => 'Remove the wipe PIN?';

  @override
  String get pinsTheLockScreenKeeps => 'The lock screen keeps your PIN. The wipe PIN stops doing anything.';

  @override
  String profileCopied(Object what) {
    return '$what copied';
  }

  @override
  String get profileProfile => 'Profile';

  @override
  String get profileKryfoId => 'Your name';

  @override
  String get profileOnionAddress => 'Onion address';

  @override
  String get profileSupporterBadge => 'Supporter badge';

  @override
  String profileYouAreAThank(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'You are a supporter. Thank you.',
        'patron': 'You are a patron. Thank you.',
        'guardian': 'You are a guardian. Thank you.',
        'other': 'You are a supporter. Thank you.',
      },
    );
    return '$_temp0';
  }

  @override
  String get profileShowMyBadge => 'Show my badge';

  @override
  String get profileOnMyOwnScreens => 'On my own screens';

  @override
  String get profileLetContactsSeeIt => 'Let contacts see it';

  @override
  String get profileOffByDefault => 'Off by default';

  @override
  String get profileShareConnect => 'Share & connect';

  @override
  String get profileMyKryfoCode => 'My Kryfo code';

  @override
  String get profileAddContact => 'Add contact';

  @override
  String get profileGiveAgain => 'Give again';

  @override
  String get profileSupportKryfo => 'Support Kryfo';

  @override
  String get profileKryfoRunsOnWhat => 'Kryfo runs on what people give';

  @override
  String get profileKeepKryfoIndependent => 'Keep Kryfo independent';

  @override
  String get qrLink => 'Link';

  @override
  String get qrYourLinkAsTyped => 'Your link as typed · no tracking redirect';

  @override
  String get qrText => 'Text';

  @override
  String get qrStaysInTheCode => 'Stays in the code · no server holds it';

  @override
  String get qrWiFi => 'Wi-Fi';

  @override
  String get qrMadeOnThisPhone => 'Made on this phone · no website saw the password';

  @override
  String get qrMadeOnThisPhoneDesk => 'Made on this computer · no website saw the password';

  @override
  String get qrNetworkName => 'Network name';

  @override
  String get qrPassword => 'Password';

  @override
  String get qrContact => 'Contact';

  @override
  String get qrOnlyWhatYouType => 'Only what you type · nothing from your contacts';

  @override
  String get qrName => 'Name';

  @override
  String get qrPhone => 'Phone';

  @override
  String get qrEmail => 'Email';

  @override
  String get qrOpensTheirMailApp => 'Opens their mail app · nothing sent from here';

  @override
  String get qrTo => 'To';

  @override
  String get qrSubject => 'Subject';

  @override
  String get qrANumberNothingElse => 'A number · nothing else';

  @override
  String get qrNumber => 'Number';

  @override
  String get qrSms => 'SMS';

  @override
  String get qrOpensTheirMessagesApp => 'Opens their messages app · nothing sent from here';

  @override
  String get qrMessage => 'Message';

  @override
  String get qrLocation => 'Location';

  @override
  String get qrCoordinatesOnlyNoMap => 'Coordinates only · no map service asked';

  @override
  String get qrLatitude => 'Latitude';

  @override
  String get qrLongitude => 'Longitude';

  @override
  String get qrBitcoin => 'Bitcoin';

  @override
  String get qrAddressAndAmountNo => 'Address and amount · no payment site in between';

  @override
  String get qrAddress => 'Address';

  @override
  String get qrAmountInBtc => 'Amount in BTC';

  @override
  String get qrInk => 'Ink';

  @override
  String get qrAmber => 'Amber';

  @override
  String get qrViolet => 'Violet';

  @override
  String get qrCouldNotDrawThe => 'Could not draw the image.';

  @override
  String get qrSavedToYourGallery => 'Saved to your gallery';

  @override
  String get qrCouldNotSaveIt => 'Could not save it. Check the phone has room.';

  @override
  String get qrCouldNotSaveItDesk => 'Could not save it. Check the computer has room.';

  @override
  String get qrNoAppOnThis => 'No app on this phone took the image.';

  @override
  String get qrTooMuchForOne => 'Too much for one code. Make it shorter.';

  @override
  String get qrThisIsALot => 'This is a lot for one code. Older cameras may not read it.';

  @override
  String get qrPrivateQrCode => 'Private QR code';

  @override
  String get qrColour => 'Colour';

  @override
  String get qrCopiedItLeavesThe => 'Copied. It leaves the clipboard in a minute';

  @override
  String get qrSecurity => 'Security';

  @override
  String get qrNone => 'None';

  @override
  String get qrSaveImage => 'Save image';

  @override
  String qrColour2(Object name) {
    return '$name colour';
  }

  @override
  String get qrTypeBelowAndThe => 'Type below and the\ncode draws itself';

  @override
  String get qrQrCode => 'QR code';

  @override
  String get qrHidePassword => 'Hide password';

  @override
  String get qrShowPassword => 'Show password';

  @override
  String get qrCopyPassword => 'Copy password';

  @override
  String get requestsSentAnAttachment => 'Sent an attachment';

  @override
  String get requestsWantsToConnect => 'Wants to connect';

  @override
  String get requestsAccepted => 'Accepted';

  @override
  String get requestsDeclinedNotKept => 'Declined. Their new messages won\'t be kept.';

  @override
  String requestsBlock(Object id) {
    return 'Block $id?';
  }

  @override
  String get requestsNothingMoreFromThem => 'Nothing more from them reaches you. Their request and its messages go.';

  @override
  String get requestsRequests => 'Requests';

  @override
  String get requestsNoRequests => 'No requests';

  @override
  String get requestsMessagesFromPeopleYou => 'Messages from people you have not added show up here first.';

  @override
  String get commonAccept => 'Accept';

  @override
  String get requestsDecline => 'Decline';

  @override
  String get restoreThatFileIsNot => 'That file is not a Kryfo backup';

  @override
  String get restoreThisFileIsDamaged => 'This file is damaged and cannot be read';

  @override
  String get restoreTypeThePassphraseThe => 'Type the passphrase the file was made with';

  @override
  String get restoreReplaceTheAccountOn => 'Replace the account on this phone?';

  @override
  String get restoreReplaceTheAccountOnDesk => 'Replace the account on this computer?';

  @override
  String get restoreWhatIsHereNow => 'What is here now, its identity, contacts and messages, goes. The file takes its place. This cannot be undone.';

  @override
  String get restoreReplaceIt => 'Replace it';

  @override
  String restoreCouldNotBeReleased(Object mine) {
    return '@$mine could not be released';
  }

  @override
  String restoreTheRegistryDidNot(Object mine) {
    return 'The registry did not answer. If you go on, @$mine stays pointed at the identity this phone is about to lose. Anyone who adds it will be writing to nobody, and the name cannot be claimed again. Better to get online and try once more.';
  }

  @override
  String restoreTheRegistryDidNotDesk(Object mine) {
    return 'The registry did not answer. If you go on, @$mine stays pointed at the identity this computer is about to lose. Anyone who adds it will be writing to nobody, and the name cannot be claimed again. Better to get online and try once more.';
  }

  @override
  String get restoreRestoreAnyway => 'Restore anyway';

  @override
  String get restoreNotYet => 'Not yet';

  @override
  String get restoreRestored => 'Restored';

  @override
  String restoreKryfoWillCloseNow(Object haloId) {
    return 'Kryfo will close now. Tap the icon to reopen as $haloId.';
  }

  @override
  String restoreKryfoWillCloseNowDesk(Object haloId) {
    return 'Kryfo will close now. Start it again to open as $haloId.';
  }

  @override
  String get restorePrivacyKept => 'Your privacy settings come back with it. PINs never travel: set them again in Settings.';

  @override
  String get restoreCheckProtections => 'Settings aren\'t kept in a backup. Once Kryfo reopens, check Your protections in Settings.';

  @override
  String get restoreReopenKryfo => 'Reopen Kryfo';

  @override
  String get restoreTheRestoreDidNot => 'The restore did not finish. Nothing was changed';

  @override
  String get restoreKryfoClosesRestoreAgain => 'Part of what was here is already replaced. Kryfo will close now. Open it again and restore the file once more.';

  @override
  String get restoreThisIdentity => 'this identity';

  @override
  String get restoreMoveYourKryfoHere => 'Move your Kryfo here';

  @override
  String restoreThisBackupIsRestoring(Object name) {
    return 'This backup is $name. Restoring it moves that identity to this device.';
  }

  @override
  String restoreThisBackupMadeOn(Object name, Object date, Object time) {
    return 'This backup is $name, made on $date at $time. Restoring it moves that identity to this device.';
  }

  @override
  String restoreItHoldsOfPhotos(Object mb) {
    return 'It holds $mb of photos, voice notes and files. This may take a few minutes. Keep the app open.';
  }

  @override
  String get restoreWhatFollows => 'What follows';

  @override
  String get restoreYourNameYourCode => 'Your name, your code, and every contact.';

  @override
  String get restoreEveryConversationBackTo => 'Every conversation, back to the start.';

  @override
  String get restoreYourPhotosVoiceNotes => 'Your photos, voice notes and files.';

  @override
  String restoreYourPhotosVoiceNotesCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Your photos, voice notes and files · $countString.',
    );
    return '$_temp0';
  }

  @override
  String get restoreYourOnionAddressSo => 'Your onion address, so people who reach you directly keep reaching you.';

  @override
  String get restoreAnythingSentToYou => 'Anything sent to you while the old phone was off, for fourteen days after it was sent.';

  @override
  String get restoreAnythingSentToYouDesk => 'Anything sent to you while the old device was off, for fourteen days after it was sent.';

  @override
  String get restoreYourSupporterBadgeIf => 'Your supporter badge, if you have one.';

  @override
  String get restoreWhatDoesnT => 'What doesn\'t';

  @override
  String get restoreTheOldPhoneStops => 'The old phone stops receiving the moment you send anything from here. The first message you send from this device is the last one the old phone can follow, and anything that reaches it after that is unreadable there and isn\'t waiting for you here either.';

  @override
  String get restoreTheOldPhoneStopsDesk => 'The old device stops receiving the moment you send anything from here. The first message you send from this computer is the last one the old device can follow, and anything that reaches it after that is unreadable there and isn\'t waiting for you here either.';

  @override
  String get restoreIfThePhoneThis => 'If the phone this file came from is still in use, stop using Kryfo on it before you carry on. Two phones on one Kryfo lose messages on both.';

  @override
  String get restoreIfThePhoneThisDesk => 'If the device this file came from is still in use, stop using Kryfo on it before you carry on. Two devices on one Kryfo lose messages on both.';

  @override
  String get restoreNotificationsNeedSettingUp => 'Notifications need setting up again on this device.';

  @override
  String get restoreDeletedComeBack => 'Chats you deleted after this backup was made come back with it, and those contacts may see that you set up Kryfo again.';

  @override
  String get restoreRoomsMayShow => 'Burner rooms may show messages that were removed, for a few days.';

  @override
  String get restoreMoveItHere => 'Move it here';

  @override
  String get restoreNotNow => 'Not now';

  @override
  String get restoreRestore => 'Restore';

  @override
  String get restoreFromABackupFile => 'From a backup file';

  @override
  String get restoreABackupBringsBack => 'A backup brings back your identity and your contacts, and the messages that were on the phone when the file was made. Anything said since is not in it.';

  @override
  String get restoreABackupBringsBackDesk => 'A backup brings back your identity and your contacts, and the messages that were on the device when the file was made. Anything said since is not in it.';

  @override
  String get restoreTheFile => 'The file';

  @override
  String get restorePickTheBackupFile => 'Pick the backup file';

  @override
  String get restoreThePassphrase => 'The passphrase';

  @override
  String get restoreTheOneTheFile => 'The one the file was made with';

  @override
  String get restoreWhatComesBack => 'What comes back';

  @override
  String get restoreChecking => 'Checking…';

  @override
  String get restoreCheckTheFile => 'Check the file';

  @override
  String get restoreReleasingYourHandle => 'Releasing your handle…';

  @override
  String restoreMoving(Object progress) {
    return 'Moving… $progress';
  }

  @override
  String get restoreRestoring => 'Restoring…';

  @override
  String get restoreNotThisOne => 'Not this one';

  @override
  String get restoreStopRestore => 'Stop the restore';

  @override
  String get restoreDateUnknown => 'Date unknown';

  @override
  String get restoreAnIdentity => 'An identity';

  @override
  String get restoreMessagesSentOrReceived => 'Messages sent or received after that date are not in this file.';

  @override
  String restoreGb(Object bytes) {
    return '$bytes GB';
  }

  @override
  String restoreMb(Object bytes) {
    return '$bytes MB';
  }

  @override
  String get roomCreateCouldNotCreateThe => 'Could not create the room';

  @override
  String get roomCreateBurnerRoom => 'Burner room';

  @override
  String get roomCreateARoomThatEnds => 'A room that ends. Everyone joins under a key made for it, and when it ends nothing is left on any phone.';

  @override
  String get roomCreateARoomThatEndsDesk => 'A room that ends. Everyone joins under a key made for it, and when it ends nothing is left on any device.';

  @override
  String get roomCreateRoomName => 'Room name';

  @override
  String get roomCreateEndsAfter => 'Ends after';

  @override
  String get roomCreateMemberCap => 'Member cap';

  @override
  String roomCreateNoOnePastThe(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'No one past the first $countString',
    );
    return '$_temp0';
  }

  @override
  String roomCreateOffUpTo(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Off. Anyone with the link, up to $countString',
    );
    return '$_temp0';
  }

  @override
  String roomCreateThisRoomAndEverything(Object expiryWords) {
    return 'This room and everything in it disappears in $expiryWords';
  }

  @override
  String get roomCreateCreating => 'Creating...';

  @override
  String get roomCreateCreateRoom => 'Create room';

  @override
  String get roomLinkSendTheRoomTo => 'Send the room to';

  @override
  String get roomLinkTheyWillKnowThis => 'They will know this room came from you. Inside it they are a key like everyone else.';

  @override
  String get roomLinkNoContactsYet => 'No contacts yet';

  @override
  String roomLinkEndsIn(Object time) {
    return 'Ends in $time';
  }

  @override
  String get roomLinkAnyoneWithThisCan => 'Anyone with this can join until the room ends. They come in under a key made for this room, and see nothing sent before they arrived.';

  @override
  String get roomLinkRoomLinkCopied => 'Room link copied';

  @override
  String get roomLinkSendToAContact => 'Send to a contact';

  @override
  String get roomLinkCopyRoomLink => 'Copy room link';

  @override
  String get savedVoiceNote => 'Voice note';

  @override
  String get savedPhoto => 'Photo';

  @override
  String get savedSaved => 'Saved';

  @override
  String get savedNothingSavedYet => 'Nothing saved yet';

  @override
  String get savedChatGone => 'That chat is no longer on this phone';

  @override
  String get savedChatGoneDesk => 'That chat is no longer on this computer';

  @override
  String get savedLongPressAnyMessage => 'Long-press any message and tap save to keep it here.';

  @override
  String get savedViewInChat => 'View in chat';

  @override
  String get savedPhoto2 => 'Photo';

  @override
  String get scanThatSNotA => 'That\'s not a Kryfo QR · keep pointing';

  @override
  String get scanScanAKryfoQr => 'Scan a Kryfo QR';

  @override
  String get scanFlash => 'Flash';

  @override
  String get scanPointAtAKryfo => 'Point at a Kryfo QR · nothing leaves your phone';

  @override
  String get scanFromGallery => 'Choose from gallery';

  @override
  String get scanChoosePicture => 'Choose a picture';

  @override
  String get scanQrFound => 'QR code found';

  @override
  String get scanPictureNoCode => 'No QR code in this picture. Try another one';

  @override
  String get scanPictureNotKryfo => 'That\'s a QR code, but not a Kryfo one';

  @override
  String get seenWhatWeCanSee => 'What we can see';

  @override
  String get seenEveryMessengerClaimsPrivacy => 'Here is the list, by route, including the weak spots. Tap a row for the why.';

  @override
  String get seenHonestAboutTheLast => 'The last rows are what the app lock, the wipe PIN and encrypted storage are for, and no tool saves you from someone holding your open phone. The full threat model is in THREAT_MODEL.md in the repo, written against LINDDUN. The code is open, so you can check all of this yourself.';

  @override
  String get seenHonestAboutTheLastDesk => 'The last rows are what the app lock, the wipe PIN and encrypted storage are for, and no tool saves you from someone sitting at your unlocked computer. The full threat model is in THREAT_MODEL.md in the repo, written against LINDDUN. The code is open, so you can check all of this yourself.';

  @override
  String get seenHidden => 'Hidden';

  @override
  String get seenNever => 'Never';

  @override
  String get seenOnDevice => 'On device';

  @override
  String get seenYours => 'Yours';

  @override
  String get seenUnaudited => 'Unaudited';

  @override
  String get seenWhoYouTalkTo => 'Who you talk to';

  @override
  String get seenEachConversationGetsIts => 'Each conversation gets its own address, derived from both keys. A relay sees unrelated drop boxes, not a pair of people. On Fast our servers see your IP address on the drop boxes you use, and when both people in a chat use Fast, that two IP addresses share one.';

  @override
  String get seenWhatYouSay => 'What you say';

  @override
  String get seenEndToEndEncrypted => 'End to end encrypted with the signal double ratchet, then sealed again inside a gift wrap. We cannot read it.';

  @override
  String get seenYourIpAddress => 'Your ip address';

  @override
  String get seenYourContactGraph => 'Your contact graph';

  @override
  String get seenKryfoDoesNotScan => 'Kryfo does not scan your contacts. No phone number exists here to leak. On Fast our servers could piece some of it together from which IP addresses share drop boxes. They keep no record of it.';

  @override
  String get seenIntroducer => 'Introducer';

  @override
  String get seenWhenAContactIntroduces => 'When a contact introduces you to someone, that contact learns the two of you are now connected. Nobody else does. The relay sees ciphertext, and no server ever sees the graph.';

  @override
  String get seenTheScamShield => 'The scam shield';

  @override
  String get seenScamShieldRequestsOnly => 'Runs on your phone with rules that ship in the app. No network, no list downloads. It reads only message requests from strangers, never what a contact or a group sends you.';

  @override
  String get seenScamShieldRequestsOnlyDesk => 'Runs on your computer with rules that ship in the app. No network, no list downloads. It reads only message requests from strangers, never what a contact or a group sends you.';

  @override
  String get seenBurnerRooms => 'Burner rooms';

  @override
  String get seenRoomKeys => 'Room keys';

  @override
  String get seenYouJoinARoom => 'You join a room under a key made for it, so the people inside learn nothing that works elsewhere. Late joiners get no history. At expiry the keys, the messages and the media are destroyed.';

  @override
  String get seenLinkPreviews => 'Link previews';

  @override
  String get seenOverTor => 'Over Tor';

  @override
  String get seenAPreviewIsFetched => 'A preview is fetched by the sender, over Tor, and travels inside the encrypted message. The receiving phone makes no request. The website learns that someone using Tor asked for a page, and nothing else. No image is ever loaded, and a stranger\'s link stays plain text.';

  @override
  String get seenAPreviewIsFetchedDesk => 'A preview is fetched by the sender, over Tor, and travels inside the encrypted message. The receiving device makes no request. The website learns that someone using Tor asked for a page, and nothing else. No image is ever loaded, and a stranger\'s link stays plain text.';

  @override
  String get seenASeizedUnlockedPhone => 'A seized unlocked phone';

  @override
  String get seenASeizedUnlockedPhoneDesk => 'A seized unlocked computer';

  @override
  String get seenIfSomeoneHoldsYour => 'If someone holds your phone open, they read your messages. The app lock, wipe PIN and encrypted storage help before that point, not after it.';

  @override
  String get seenIfSomeoneHoldsYourDesk => 'If someone sits at your unlocked computer, they read your messages. The app lock, wipe PIN and encrypted storage help before that point, not after it.';

  @override
  String get seenTheCryptoItself => 'The crypto itself';

  @override
  String get seenTheRatchetAndStorage => 'The ratchet and storage layers are standard. The layer joining them is ours and no one independent has reviewed it. It is alpha software.';

  @override
  String get seenFast => 'Fast';

  @override
  String get settingsWipeKryfo => 'Wipe Kryfo?';

  @override
  String get settingsIdentityMessagesContactsAnd => 'Identity, messages, contacts and settings on this phone. Gone for good unless you have a backup.';

  @override
  String get settingsIdentityMessagesContactsAndDesk => 'Identity, messages, contacts and settings on this computer. Gone for good unless you have a backup.';

  @override
  String get commonContinue => 'Continue';

  @override
  String settingsTypeWipeToConfirm(Object word) {
    return 'Type \'$word\' to confirm';
  }

  @override
  String get settingsTheLastStepNothing => 'The last step. Nothing survives it.';

  @override
  String get settingsWipeWord => 'wipe';

  @override
  String get settingsWipeKryfo2 => 'Wipe Kryfo';

  @override
  String get settingsYourProtections => 'Your protections';

  @override
  String get settingsTorRouting => 'Tor routing';

  @override
  String get settingsOffFastMode => 'Off · fast mode';

  @override
  String get settingsAppLock => 'App lock';

  @override
  String get settingsCoverTraffic => 'Light cover traffic';

  @override
  String get settingsCoverTrafficLine => 'Sends small dummy messages to your own inbox while Kryfo is in use.';

  @override
  String get settingsBlockedByAndroid => 'Blocked by Android';

  @override
  String get settingsSpeedPrivacy => 'Speed & privacy';

  @override
  String get settingsFast => 'Fast';

  @override
  String get settingsOnion3Hops => 'Onion · 3 hops';

  @override
  String settingsPreviewHidden(Object deliveryModeName) {
    return '$deliveryModeName · preview hidden';
  }

  @override
  String settingsPreviewShown(Object deliveryModeName) {
    return '$deliveryModeName · preview shown';
  }

  @override
  String get settingsRunInBackground => 'Run in background';

  @override
  String get settingsSoMessagesArrive => 'So messages arrive';

  @override
  String get settingsTransport => 'Transport';

  @override
  String get settingsWhatTheNetworkIs => 'What the network is doing';

  @override
  String get settingsBlocked => 'Blocked';

  @override
  String get settingsAcceptIntroductions => 'Accept introductions';

  @override
  String get settingsFriendsCanIntroduceYou => 'Friends can introduce you to theirs';

  @override
  String get settingsScamShield => 'Scam shield';

  @override
  String get settingsScamShieldHint => 'Checked only on your phone, nothing leaves it';

  @override
  String get settingsScamShieldHintDesk => 'Checked only on your computer, nothing leaves it';

  @override
  String get typingNow => 'Typing';

  @override
  String get recordingVoiceNow => 'Recording voice message';

  @override
  String get recordingVoiceShort => 'Recording';

  @override
  String get settingsTypingIndicator => 'Typing indicator';

  @override
  String get settingsTypingIndicatorHint => 'You both see when the other is typing or recording a voice message. It goes straight to them over Tor, never through a relay.';

  @override
  String get settingsTypingOnionOnly => 'Available on Private';

  @override
  String get settingsTypingBridgesOff => 'Off while bridges are in use: someone watching your connection could match the typing signals. It comes back by itself when bridges are off.';

  @override
  String get contactTypingPhoneOnly => 'Typing shows on your phone only.';

  @override
  String get settingsLightTheme => 'Light theme';

  @override
  String get settingsSameProtectionBrighter => 'Same protection, brighter';

  @override
  String get settingsAppearance => 'Appearance';

  @override
  String get settingsAccentColour => 'Accent colour';

  @override
  String get settingsColoursAndWallpaper => 'Colours and wallpaper';

  @override
  String get settingsAppLock2 => 'App lock';

  @override
  String get settingsYourPinAndA => 'Your PIN and Advanced protection';

  @override
  String get settingsPinWipePin => 'PIN · wipe PIN';

  @override
  String get settingsBackUpIdentity => 'Back up identity';

  @override
  String get settingsEncryptedFile => 'Encrypted file';

  @override
  String get settingsRestoreFromBackup => 'Restore from backup';

  @override
  String get settingsReplaceCurrent => 'Replace current';

  @override
  String get settingsWhyKryfo => 'Why Kryfo';

  @override
  String get settingsHowItProtectsYou => 'How it protects you';

  @override
  String get settingsResetMyInviteLink => 'Reset my invite link';

  @override
  String get settingsOldLinksAndCodes => 'Old links and codes stop working, for everyone';

  @override
  String get settingsResetInviteLink => 'Reset invite link?';

  @override
  String get settingsAnyoneWithAnOld => 'Anyone with an old code or link stops being able to reach you, on every route. People who have it but never used it will need a new one from you. Contacts, chats and history stay.';

  @override
  String get settingsReset => 'Reset';

  @override
  String get settingsInviteResetShareThe => 'Invite reset · share the new code';

  @override
  String get settingsWhatWeCanSee => 'What we can see';

  @override
  String get settingsTheHonestList => 'The honest list';

  @override
  String get settingsVersion => 'Version';

  @override
  String get settingsReportAnIssue => 'Report an issue';

  @override
  String get settingsReportInKryfo => 'Write in Kryfo';

  @override
  String get settingsReportInKryfoSub => 'The chat with Marios. You can write anonymously.';

  @override
  String get settingsReportByEmail => 'Send an email';

  @override
  String get settingsReportByEmailSub => 'gnosiworks@proton.me, from your mail app';

  @override
  String get settingsBugOrSecurityFlaw => 'Bug or security flaw';

  @override
  String get settingsOpenSource => 'Open source';

  @override
  String get settingsLinkCopied => 'Link copied';

  @override
  String get settingsTheOfflineMapIn => 'The offline map in Tools is drawn from Natural Earth (public domain). Town names are from GeoNames, geonames.org, under CC BY 4.0.';

  @override
  String get settingsNotIndependentlyAuditedPre => 'Not independently audited. Alpha: good for testing, not yet for high-stakes use.';

  @override
  String get settingsFollowTitle => 'Follow GnosiWorks (developer)';

  @override
  String get settingsFollowBrowserNote => 'Opens in your browser, outside Kryfo.';

  @override
  String get settingsFollowOpen => 'Open';

  @override
  String settingsFollowOn(Object name) {
    return 'Follow on $name, outside Kryfo';
  }

  @override
  String get settingsDangerZone => 'Danger zone';

  @override
  String get settingsWipeKryfoFromThis => 'Wipe Kryfo from this phone';

  @override
  String get settingsWipeKryfoFromThisDesk => 'Wipe Kryfo from this computer';

  @override
  String get toolsMoreTools => 'More tools';

  @override
  String get toolsMakeAPrivateQr => 'Make a private QR code';

  @override
  String get toolsLinksWiFiContacts => 'Links, Wi-Fi, contacts and more. Made offline';

  @override
  String get toolsLockAFile => 'Lock a file';

  @override
  String get toolsWithAPasswordOpens => 'With a password. Opens anywhere with age';

  @override
  String get toolsOpenALockedFile => 'Open a locked file';

  @override
  String get toolsAnyAgeFileSomeone => 'Any .age file someone sent you';

  @override
  String get toolsWorksOfflineNoContacts => 'Works offline · no contacts needed';

  @override
  String get toolsUsefulFrom => 'Useful from';

  @override
  String get toolsTheFirstMinute => 'the first minute.';

  @override
  String get toolsEverythingHereHappensOn => 'Everything here happens on this phone. Nothing is uploaded, and nobody else has to be on Kryfo.';

  @override
  String get toolsEverythingHereHappensOnDesk => 'Everything here happens on this computer. Nothing is uploaded, and nobody else has to be on Kryfo.';

  @override
  String get toolsPhotoCleaner => 'Photo cleaner';

  @override
  String get toolsRemovesHiddenInfo => 'Removes hidden info (metadata) like place, time and phone model';

  @override
  String get toolsPickAPhotoAnd => 'Pick a photo or video to see what it gives away, then remove all of it with one tap. You can also share one to Kryfo from your gallery.';

  @override
  String get toolsPickAPhotoAndDesk => 'Pick a photo or video to see what it gives away, then remove all of it with one click. You can also drop one here, or paste it.';

  @override
  String get toolsPickAPhoto => 'Pick a photo';

  @override
  String get toolsVideo => 'Video';

  @override
  String get transportTransport => 'Transport';

  @override
  String get transportNothingHereLeavesThe => 'Nothing here leaves the phone. It is the same state the engine uses to decide what to do.';

  @override
  String get transportNothingHereLeavesTheDesk => 'Nothing here leaves the computer. It is the same state the engine uses to decide what to do.';

  @override
  String get transportStayingAlive => 'Staying alive';

  @override
  String get transportCanSend => 'Can send';

  @override
  String get commonYes => 'Yes';

  @override
  String get transportNotYet => 'Not yet';

  @override
  String get transportOnline => 'Online';

  @override
  String get transportOffline => 'Offline';

  @override
  String get transportQueuedToSend => 'Queued to send';

  @override
  String get transportOnionPublished => 'Onion published';

  @override
  String transportYes(Object uploads) {
    return 'Yes ($uploads)';
  }

  @override
  String transportTryingS(Object pubFor) {
    return 'Trying ${pubFor}s';
  }

  @override
  String transportBenchedS(Object r) {
    return 'Benched ${r}s';
  }

  @override
  String transportFails(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString fails',
      one: '$countString fail',
    );
    return '$_temp0';
  }

  @override
  String get transportOk => 'OK';

  @override
  String get transportRelaySubscriptions => 'Relay subscriptions';

  @override
  String get transportLastSent => 'Last sent';

  @override
  String get transportNever => 'Never';

  @override
  String transportSAgo(Object sx) {
    return '${sx}s ago';
  }

  @override
  String get transportLastReceived => 'Last received';

  @override
  String transportSAgo2(Object rx) {
    return '${rx}s ago';
  }

  @override
  String get transportWithNoContactsThe => 'With no contacts the app subscribes to no relay addresses, so no message can reach you. Scan someone to fix it.';

  @override
  String get transportWithNoContactsTheDesk => 'With no contacts the app subscribes to no relay addresses, so no message can reach you. Add someone to fix it.';

  @override
  String get transportSendAnythingWaitingNow => 'Send anything waiting, now';

  @override
  String get transportSending => 'Sending…';

  @override
  String get transportNothingLeftWaiting => 'Nothing left waiting';

  @override
  String transportStillWaiting(Object count) {
    return 'Still waiting: $count';
  }

  @override
  String get transportOff => 'Off';

  @override
  String get transportStarting => 'Starting';

  @override
  String get transportBootstrapped => 'Bootstrapped';

  @override
  String get transportPublishingAddress => 'Publishing address';

  @override
  String get transportReachable => 'Reachable';

  @override
  String get transportOurRelayOnion => 'Our relay (onion)';

  @override
  String get transportNever2 => 'never';

  @override
  String get transportJustNow => 'Just now';

  @override
  String transportMAgo(Object inMinutes) {
    return '${inMinutes}m ago';
  }

  @override
  String transportHAgo(Object inHours) {
    return '${inHours}h ago';
  }

  @override
  String transportDAgo(Object inDays) {
    return '${inDays}d ago';
  }

  @override
  String transportM(Object inMinutes) {
    return '${inMinutes}m';
  }

  @override
  String transportHM(Object inHours, Object d) {
    return '${inHours}h ${d}m';
  }

  @override
  String transportD(Object inDays) {
    return '${inDays}d';
  }

  @override
  String transportMb(Object b) {
    return '$b MB';
  }

  @override
  String get transportYesCheckedJustNow => 'Yes · checked just now';

  @override
  String transportNoLast(Object ago) {
    return 'No · last $ago';
  }

  @override
  String get transportLastMessageIn => 'Last message in';

  @override
  String get transportBatteryExemption => 'Battery exemption';

  @override
  String get transportUnknown => 'Unknown';

  @override
  String get transportExempt => 'Exempt';

  @override
  String get transportNotExemptTapTo => 'Not exempt · tap to fix';

  @override
  String get transportProcessUp => 'Process up';

  @override
  String get transportLastStop => 'Last stop';

  @override
  String get transportStopKilled => 'Killed by the system';

  @override
  String get transportStopLowMemory => 'Low memory';

  @override
  String get transportStopCrashed => 'Crashed';

  @override
  String get transportStopNotResponding => 'Not responding';

  @override
  String get transportStopByYou => 'Stopped by you';

  @override
  String get transportStopByPhone => 'Stopped by the phone';

  @override
  String get transportStopBySecurityApp => 'Stopped by the security app';

  @override
  String get transportStopUpdated => 'Updated';

  @override
  String get transportStopBySystem => 'Stopped by the system';

  @override
  String get transportStopTooMuch => 'Used too much';

  @override
  String get transportStopPermission => 'Permission changed';

  @override
  String get transportStopClosedItself => 'Closed itself';

  @override
  String get transportStopOther => 'Stopped';

  @override
  String transportEngine(Object mb, Object mb2) {
    return '$mb · engine $mb2';
  }

  @override
  String get transportLastRelayArrival => 'Last relay arrival';

  @override
  String get transportLastCheckIn => 'Last check-in';

  @override
  String get transportNoneYet => 'None yet';

  @override
  String get transportLastTorReconnect => 'Last Tor reconnect';

  @override
  String get transportCatchUpByRelay => 'Catch-up by relay';

  @override
  String get transportControlPort => 'Control port';

  @override
  String get transportReconnects => 'Reconnects';

  @override
  String get transportWhyNetwork => 'Network change';

  @override
  String get transportWhyHand => 'By hand';

  @override
  String get transportWhyRelays => 'No relay answered';

  @override
  String get transportWhyStall => 'Start stalled';

  @override
  String get transportWhyTorOff => 'Tor was off';

  @override
  String get transportWhyDialer => 'No relay for 3 minutes';

  @override
  String get transportWhyOnion => 'Back on onion';

  @override
  String get transportWhyBridges => 'Bridge change';

  @override
  String get transportWhyAuto => 'Automatic';

  @override
  String get transportWhyOffline => 'No network';

  @override
  String get transportWhyCircuits => 'New circuits';

  @override
  String get transportWhyOther => 'Other';

  @override
  String transportDialsTimeouts(int dials, int timeouts) {
    final intl.NumberFormat dialsNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String dialsString = dialsNumberFormat.format(dials);
    final intl.NumberFormat timeoutsNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String timeoutsString = timeoutsNumberFormat.format(timeouts);

    String _temp0 = intl.Intl.pluralLogic(
      dials,
      locale: localeName,
      other: '$dialsString dials',
      one: '$dialsString dial',
    );
    String _temp1 = intl.Intl.pluralLogic(
      timeouts,
      locale: localeName,
      other: '$timeoutsString timeouts',
      one: '$timeoutsString timeout',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get transportJobRuns => 'Job runs';

  @override
  String transportLast(Object jobRuns, Object ago) {
    return '$jobRuns · last $ago';
  }

  @override
  String get transportQuietStretches => 'Quiet stretches';

  @override
  String get transportNone => 'None';

  @override
  String get transportClearThisRecord => 'Clear this record';

  @override
  String get transportNothingYetThisProcess => 'Nothing yet this process';

  @override
  String transportM2(Object mins) {
    return '${mins}m';
  }

  @override
  String transportHM2(Object mins, Object mins2) {
    return '${mins}h ${mins2}m';
  }

  @override
  String transportTo(Object t, Object t2) {
    return '$t to $t2';
  }

  @override
  String vouchersVouchedBy(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vouched by $countString',
      one: 'Vouched by',
    );
    return '$_temp0';
  }

  @override
  String get wallpaperAtmosphere => 'Atmosphere';

  @override
  String get wallpaperJustForYouThey => 'Just for you. They see their own.';

  @override
  String get wallpaperYourPhoto => 'Your photo';

  @override
  String get wallpaperDefault => 'Default';

  @override
  String get wallpaperDim => 'Dim wallpaper';

  @override
  String get wallpaperNotSet => 'The wallpaper was not set. Try again.';

  @override
  String get wallpaperFromYourPhotos => 'From your photos';

  @override
  String get wallpaperKeepIt => 'Keep it';

  @override
  String get whyKryfoWhyKryfo => 'Why Kryfo';

  @override
  String get whyKryfoKryfoKreeFoGreek => 'Kryfo · KREE-fo · greek for hidden.\nA quiet place to talk, built so no one is watching.';

  @override
  String get whyKryfoRoutedThroughTor => 'Routed through Tor';

  @override
  String get whyKryfoByDefaultEveryMessage => 'By default every message travels through Tor, a chain of relays. No one, not us and not your network, can see who you talk to or where you are.';

  @override
  String get whyKryfoEndToEndEncrypted => 'End-to-end encrypted';

  @override
  String get whyKryfoMessagesAreSealedWith => 'Messages are sealed with keys only you and the person you are talking to hold. We cannot read them.';

  @override
  String get whyKryfoNoServersHoldingYour => 'No servers holding your life';

  @override
  String get whyKryfoNoAccountNoPhone => 'No account, no phone number, no central server storing your chats. They live on this phone, encrypted at rest.';

  @override
  String get whyKryfoNoAccountNoPhoneDesk => 'No account, no phone number, no central server storing your chats. They live on this computer, encrypted at rest.';

  @override
  String get whyKryfoNothingLeaks => 'Nothing leaks';

  @override
  String get whyKryfoNoReceiptsTyping => 'No read receipts, no contact list uploaded. Typing shows only to the person you write to, straight over Tor, never through a server. Most apps leak metadata. Kryfo is built not to.';

  @override
  String get whyKryfoVerifyItIsReally => 'Verify it is really them';

  @override
  String get whyKryfoCompareASafetyNumber => 'Compare a safety number in person or over a channel you trust, so you know no one is impersonating your contact.';

  @override
  String get whyKryfoTheHonestPart => 'The honest part';

  @override
  String get whyKryfoKryfoIsPreAlpha => 'Kryfo is in alpha and has not been audited. The crypto is real but no outside expert has checked it yet, so do not rely on it yet where your safety depends on it.';

  @override
  String get cleanerLocation => 'Location';

  @override
  String get cleanerAlreadyBlankedByAndroid => 'already blanked by Android';

  @override
  String get cleanerPhoneModel => 'Phone model';

  @override
  String get cleanerTimeTaken => 'Time taken';

  @override
  String get cleanerSerialNumber => 'Serial number';

  @override
  String get cleanerOwnerName => 'Owner name';

  @override
  String get cleanerHiddenThumbnail => 'Hidden thumbnail';

  @override
  String get cleanerContentCredentials => 'Content credentials';

  @override
  String get cleanerHdrLayer => 'HDR layer';

  @override
  String get cleanerDataAfterThePicture => 'Data after the picture';

  @override
  String cleaner1OtherField(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString other fields',
      one: '$countString other field',
    );
    return '$_temp0';
  }

  @override
  String get lockWordsFourRandomWordsBeat => 'Four random words beat one clever one.';

  @override
  String lockWordsTooShortAtLeast(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Too short. At least $countString characters.',
      one: 'Too short. At least $countString character.',
    );
    return '$_temp0';
  }

  @override
  String get lockWordsWeakWhoeverGetsThe => 'Weak. Whoever gets the file can guess as fast as they like.';

  @override
  String get lockWordsFairLongerIsStronger => 'Fair. Longer is stronger.';

  @override
  String get lockWordsStrongFourRandomWords => 'Strong. Four random words beat one clever one.';

  @override
  String photoStoryKm(Object m) {
    return '$m km';
  }

  @override
  String photoStory1Metre(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString metres',
      one: '$countString metre',
    );
    return '$_temp0';
  }

  @override
  String get photoStoryFarFromAnyTown => 'Far from any town';

  @override
  String photoStoryNear(Object where) {
    return 'Near $where';
  }

  @override
  String photoStoryAboutKmFrom(Object near, Object where) {
    return 'About $near km from $where';
  }

  @override
  String photoStoryS(Object s) {
    return '$s s';
  }

  @override
  String photoStory1S(Object s) {
    return '1/$s s';
  }

  @override
  String get photoStoryNotAKindKryfo => 'Not a kind Kryfo can read.';

  @override
  String get photoStorySoItWillNot => 'So it will not guess.';

  @override
  String get photoStoryThisFileIsDamaged => 'This file is damaged or cut short.';

  @override
  String get photoStoryKryfoCouldNotRead => 'Kryfo could not read it to the end.';

  @override
  String get photoStoryWhereItWasRecorded => 'Where it was recorded';

  @override
  String get photoStoryWhereItWasTaken => 'Where it was taken';

  @override
  String photoStoryLocation(Object coordsLine) {
    return 'Location: $coordsLine';
  }

  @override
  String photoStoryHeightAboveTheSea(Object fix) {
    return 'Height above the sea: $fix m';
  }

  @override
  String get photoStoryLocationHiddenByAndroid => 'Location hidden by Android';

  @override
  String get photoStoryAndroidBlanksItWhen => 'Android blanks it when a photo is picked this way. Sharing it to Kryfo from your gallery often keeps it. The one in your gallery may still have it.';

  @override
  String get photoStoryLocationBlankedByAndroid => 'Location: blanked by Android before Kryfo saw it';

  @override
  String photoStoryF(Object r) {
    return 'f/$r';
  }

  @override
  String get photoStoryWhatTookIt => 'What took it';

  @override
  String photoStoryPhoneOrCamera(Object phone) {
    return 'Phone or camera: $phone';
  }

  @override
  String get photoStoryWhenItWasRecorded => 'When it was recorded';

  @override
  String get photoStoryToTheSecondWith => 'To the second, with the time zone';

  @override
  String get photoStoryToTheSecond => 'To the second';

  @override
  String photoStoryTime(Object dateFormat) {
    return 'Time: $dateFormat';
  }

  @override
  String get photoStoryLens => 'Lens';

  @override
  String photoStoryLens2(Object lens) {
    return 'Lens: $lens';
  }

  @override
  String get photoStorySoftware => 'Software';

  @override
  String photoStorySoftware2(Object software) {
    return 'Software: $software';
  }

  @override
  String get photoStorySerialNumber => 'Serial number';

  @override
  String photoStorySerialNumber2(Object serial) {
    return 'Serial number: $serial';
  }

  @override
  String get photoStoryOwnerName => 'Owner name';

  @override
  String photoStoryOwner(Object r) {
    return 'Owner: $r';
  }

  @override
  String get photoStoryHiddenThumbnail => 'Hidden thumbnail';

  @override
  String get photoStoryASmallCopyOf => 'A small copy of the picture inside the file. It can show what a crop removed';

  @override
  String get photoStoryMakerNotes => 'Maker notes';

  @override
  String get photoStoryMakerNotesABlock => 'Maker notes: a block only the maker can read';

  @override
  String get photoStoryEditingHistory => 'Editing history';

  @override
  String get photoStoryXmpEditingHistoryAnd => 'XMP: editing history and tags';

  @override
  String get photoStoryCaptions => 'Captions';

  @override
  String get photoStoryIptcCaptionsAndCredits => 'IPTC: captions and credits';

  @override
  String get photoStoryComment => 'Comment';

  @override
  String get photoStoryAWrittenComment => 'A written comment';

  @override
  String get photoStoryContentCredentials => 'Content credentials';

  @override
  String get photoStorySecondPicture => 'Second picture';

  @override
  String get photoStoryASecondPictureInside => 'A second picture inside the file';

  @override
  String get photoStoryMotionVideo => 'Motion video';

  @override
  String get photoStoryAShortVideoInside => 'A short video inside the file';

  @override
  String get photoStorySaveTime => 'Save time';

  @override
  String get photoStoryTheTimeItWas => 'The time it was last saved';

  @override
  String get photoStoryTimeStamps => 'Time stamps';

  @override
  String get photoStoryCreationTimeStamps => 'Creation time stamps';

  @override
  String get photoStoryDataAfterThePicture => 'Data after the picture';

  @override
  String photoStoryDataAfterTheEnd(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Data after the end of the picture: $countString bytes',
      one: 'Data after the end of the picture: $countString byte',
    );
    return '$_temp0';
  }

  @override
  String photoStoryTextField(Object k) {
    return 'Text field: $k';
  }

  @override
  String photoStoryVideoTag(Object k) {
    return 'Video tag: $k';
  }

  @override
  String photoStoryAlso(Object k) {
    return 'Also: $k';
  }

  @override
  String photoStoryCameraSettingsFlashFocus(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString camera settings (flash, focus, exposure)',
      one: '$countString camera setting (flash, focus, exposure)',
    );
    return '$_temp0';
  }

  @override
  String photoStory1MoreField(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString more fields',
      one: '$countString more field',
    );
    return '$_temp0';
  }

  @override
  String get photoStoryCameraSettings => 'Camera settings';

  @override
  String photoStoryAccurateToAbout(Object metres) {
    return 'Accurate to about $metres.';
  }

  @override
  String get photoStoryEnoughToFindThe => 'Enough to find the door.';

  @override
  String get photoStoryEnoughToFindTheStreet => 'Enough to find the street.';

  @override
  String get photoStoryEnoughToFindTheArea => 'Enough to find the area.';

  @override
  String get photoStoryItKnowsWhereYou => 'It knows where you were.';

  @override
  String get photoStoryDownToTheBuilding => 'Down to the building.';

  @override
  String get photoStoryAndroidHidTheLocation => 'Android hid the location.';

  @override
  String get photoStoryTheOriginalMayStill => 'The original may still carry it.';

  @override
  String get photoStoryNoLocationInThis => 'No location in this one.';

  @override
  String get photoStoryItStillSaysPlenty => 'It still says plenty.';

  @override
  String get photoStoryThisOneKnowsNothing => 'This one knows nothing.';

  @override
  String get photoStoryNothingToRemove => 'Nothing to remove.';

  @override
  String get qrPayloadOpensALink => 'OPENS A LINK';

  @override
  String qrPayloadOpens(Object host) {
    return 'OPENS $host';
  }

  @override
  String get qrPayloadShowsANote => 'SHOWS A NOTE';

  @override
  String get qrPayloadScanToJoin => 'SCAN TO JOIN';

  @override
  String qrPayloadScanToJoin2(Object oneLine) {
    return 'SCAN TO JOIN · $oneLine';
  }

  @override
  String get qrPayloadANetworkNameIs => 'A network name is 32 characters at most.';

  @override
  String get qrPayloadAWiFiPassword => 'A Wi-Fi password has at least 8 characters.';

  @override
  String get qrPayloadSavesAContact => 'SAVES A CONTACT';

  @override
  String get qrPayloadWritesAnEmail => 'WRITES AN EMAIL';

  @override
  String get qrPayloadThatDoesNotLook => 'That does not look like an email address.';

  @override
  String get qrPayloadCallsANumber => 'CALLS A NUMBER';

  @override
  String get qrPayloadWritesAText => 'WRITES A TEXT';

  @override
  String get qrPayloadOpensAMap => 'OPENS A MAP';

  @override
  String get qrPayloadLatitudeRunsFrom90 => 'Latitude runs from -90 to 90, longitude from -180 to 180.';

  @override
  String get qrPayloadPayThisAddress => 'PAY THIS ADDRESS';

  @override
  String get qrPayloadABitcoinAddressIs => 'A bitcoin address is letters and digits only.';

  @override
  String get qrPayloadTheAmountIsIn => 'The amount is in BTC, with up to 8 decimals.';

  @override
  String vouchTextAnd(Object names, Object names2) {
    return '$names and $names2';
  }

  @override
  String vouchTextAndOtherYouKnow(Object names, Object names2, int rest) {
    final intl.NumberFormat restNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String restString = restNumberFormat.format(rest);

    String _temp0 = intl.Intl.pluralLogic(
      rest,
      locale: localeName,
      other: '$restString others',
      one: '$restString other',
    );
    return '$names, $names2 and $_temp0 you know';
  }

  @override
  String vouchTextVouchedBy(Object vouchNames) {
    return 'Vouched by $vouchNames';
  }

  @override
  String vouchTextIntroducedBy(Object vouchNames) {
    return 'Introduced by $vouchNames';
  }

  @override
  String vouchTextThisSharesSAddress(Object a, Object b) {
    return 'This shares $a\'s address with $b';
  }

  @override
  String get bootFailedKryfoCouldNotStart => 'Kryfo could not start';

  @override
  String get bootFailedThisIsAFault => 'This is a fault on this device, not the network. Tor is not involved.';

  @override
  String get bootFailedKeysDidNotAnswer => 'Your phone\'s key storage stopped answering. Closing and reopening Kryfo usually fixes this.';

  @override
  String get bootFailedKeysDidNotAnswerDesk => 'This computer\'s key storage stopped answering. Closing and reopening Kryfo usually fixes this.';

  @override
  String get bootFailedCloseAndReopen => 'Close and reopen Kryfo';

  @override
  String get bootFailedStillStuck => 'If trying again does not help';

  @override
  String get bootFailedRestoreBackup => 'Restore a backup';

  @override
  String get bootFailedStartFresh => 'Start fresh';

  @override
  String get bootFailedStartFreshTitle => 'Start fresh?';

  @override
  String get bootFailedStartFreshLine => 'This deletes everything Kryfo keeps on this phone: chats, contacts, media, hidden chats and your three words. A backup file saved somewhere else is not touched.';

  @override
  String get bootFailedStartFreshLineDesk => 'This deletes everything Kryfo keeps on this computer: chats, contacts, media, hidden chats and your three words. A backup file saved somewhere else is not touched.';

  @override
  String get bootFailedStartFreshNext => 'Continue';

  @override
  String get bootFailedStartFreshSure => 'Delete everything on this phone?';

  @override
  String get bootFailedStartFreshSureDesk => 'Delete everything on this computer?';

  @override
  String get bootFailedStartFreshSureLine => 'This cannot be undone. Kryfo closes and opens again as a new install.';

  @override
  String get bootFailedStartFreshYes => 'Delete and start fresh';

  @override
  String get kryfoLinkTextThatLinkIsNot => 'That link is not one Kryfo can read';

  @override
  String kryfoLinkTextAdd(Object who) {
    return 'Add $who?';
  }

  @override
  String kryfoLinkTextThisIsAnInvite(Object who) {
    return 'This is an invite to talk to $who. Add them only if you know where the link came from.';
  }

  @override
  String get kryfoLinkTextAddThem => 'Add them';

  @override
  String get kryfoLinkTextNotNow => 'Not now';

  @override
  String kryfoLinkTextYouAlreadyHave(Object who) {
    return 'You already have $who';
  }

  @override
  String kryfoLinkTextSomeoneElse(Object who) {
    return 'You call someone in your chats $who. This link is from someone else. Add them only if you know where it came from.';
  }

  @override
  String kryfoLinkTextJoin(Object roomName) {
    return 'Join $roomName';
  }

  @override
  String get kryfoLinkTextKryfoLink => 'Kryfo link';

  @override
  String kryfoLinkTextAdd2(Object who) {
    return 'Add $who';
  }

  @override
  String get kryfoLinkTextBurnerRoom => 'Burner room';

  @override
  String get kryfoLinkTextThisRoomHasClosed => 'This room has closed';

  @override
  String kryfoLinkTextClosesIn(Object time) {
    return 'Closes in $time';
  }

  @override
  String kryfoLinkTextClosesInUpTo(int cap, Object time) {
    final intl.NumberFormat capNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String capString = capNumberFormat.format(cap);

    String _temp0 = intl.Intl.pluralLogic(
      cap,
      locale: localeName,
      other: 'Closes in $time · up to $capString',
    );
    return '$_temp0';
  }

  @override
  String get kryfoLinkTextJoin2 => 'Join';

  @override
  String get kryfoLinkTextYouJoinUnderA => 'You join under a key made for this room. Nobody in it sees your three words.';

  @override
  String get linkStubFetchedOverTorBy => 'Fetched over Tor · by your device';

  @override
  String get linkStubFetchedOverTorByTheirDevice => 'Fetched over Tor · by their device';

  @override
  String mediaBubblesB(Object bytes) {
    return '$bytes B';
  }

  @override
  String mediaBubblesKb(Object bytes) {
    return '$bytes KB';
  }

  @override
  String mediaBubblesMb(Object bytes) {
    return '$bytes MB';
  }

  @override
  String get mediaBubblesFile => 'FILE';

  @override
  String get mediaBubblesAudioUnavailable => 'Audio unavailable';

  @override
  String get mediaBubblesHidden => 'Hidden';

  @override
  String get mediaBubblesPlaying => 'Playing';

  @override
  String get mediaBubblesSendPhoto => 'Send photo';

  @override
  String get mediaBubblesAddACaption => 'Add a caption…';

  @override
  String get motionStandby => 'STANDBY';

  @override
  String get motionConnecting => 'CONNECTING';

  @override
  String get motionBuilding => 'BUILDING';

  @override
  String get motionPublishing => 'PUBLISHING';

  @override
  String get motionReady => 'READY';

  @override
  String get motionPreparingToConnect => 'Preparing to connect';

  @override
  String get motionFindingAPrivatePath => 'Finding a private path';

  @override
  String get motionCarvingThePath => 'Carving the path';

  @override
  String get motionAnnouncingYourArrival => 'Announcing your arrival';

  @override
  String get motionYouReAnonymous => 'You\'re anonymous';

  @override
  String get motionReadyToChat => 'Ready to chat';

  @override
  String get motionTorIsStartingIn => 'Tor is starting in the background. This graph lights up as the connection forms.';

  @override
  String get motionMakingAFreshRoute => 'Making a fresh route through anonymous relays.';

  @override
  String get motionBouncingThroughRelaysSo => 'Bouncing through relays so no one can trace this back to you.';

  @override
  String get motionTellingTheNetworkYou => 'Telling the network you\'re online, without revealing where.';

  @override
  String get motionYourIpIsHidden => 'Your ip is hidden. Only people with your Kryfo can reach you.';

  @override
  String get motionAddressFinishing => 'Messages already go out through Tor. Your private address finishes in the background.';

  @override
  String get motionBuilding2 => 'building';

  @override
  String get motionOpen => 'open';

  @override
  String get motionLive => 'live';

  @override
  String motionCircuit(Object circuit) {
    return 'Circuit · *$circuit*';
  }

  @override
  String get motionDelivered => 'Delivered';

  @override
  String get motionSent => 'Sent';

  @override
  String get motion1Hop => '1 hop';

  @override
  String get motion3Hops => '3 hops';

  @override
  String get movedStripThisKryfoHasMoved => 'This Kryfo has moved to another device. Nothing sent from here reaches anyone.';

  @override
  String get navBarChats => 'Chats';

  @override
  String get navBarTools => 'Tools';

  @override
  String get navBarSupport => 'Support';

  @override
  String get navBarMe => 'Me';

  @override
  String get pairCodePanelPuttingYourInviteIn => 'Putting your invite in place';

  @override
  String get pairCodePanelYourInviteIsNot => 'Your invite is not ready yet';

  @override
  String get pairCodePanelWorking => 'Working';

  @override
  String get pairCodePanelBurned => 'That code burned. Make a new one when they\'re ready.';

  @override
  String get pairCodePanelCodeCopied => 'Code copied';

  @override
  String pairCodePanelBurnsIn(Object mm, Object ss) {
    return 'Burns in $mm:$ss';
  }

  @override
  String get pairCodePanelTheyTapAddChoose => 'They tap add, choose code, and type these.';

  @override
  String pinsPinnedMessages(Object count) {
    return 'Pinned messages · $count';
  }

  @override
  String get pinsPinnedMessages2 => 'Pinned messages';

  @override
  String get pinsPhoto => 'Photo';

  @override
  String get pinsVoiceMessage => 'Voice message';

  @override
  String get pinsMessage => 'Message';

  @override
  String pinsToday(Object hm) {
    return 'Today · $hm';
  }

  @override
  String get pinsPinned => 'Pinned';

  @override
  String pinsOf(Object pinsLength, Object kMaxPins) {
    return '$pinsLength of $kMaxPins';
  }

  @override
  String get pinsNothingPinnedHereYet => 'Nothing pinned here yet. Hold a message and choose Pin, and it waits here for everyone in the chat.';

  @override
  String get pinsJump => 'Jump';

  @override
  String get pinsUnpin => 'Unpin';

  @override
  String previewStripFetchedOverTor(Object domainOf) {
    return '$domainOf · fetched over Tor';
  }

  @override
  String get previewStripDropThePreview => 'Drop the preview';

  @override
  String get previewStripAddPreview => 'Add preview';

  @override
  String get previewStripFetchingOverTor => 'Fetching over Tor…';

  @override
  String toolPartsB(Object bytes) {
    return '$bytes B';
  }

  @override
  String toolPartsKb(Object bytes) {
    return '$bytes KB';
  }

  @override
  String toolPartsMb(Object mb) {
    return '$mb MB';
  }

  @override
  String get torBootSplashNoShortcutsNoTraces => 'No shortcuts, no traces';

  @override
  String get torBootSplashTheNetworkThatKeeps => 'The network that keeps you private is warming up';

  @override
  String get torBootSplashMadeOnThisPhone => 'Made on this phone. Nothing is sent anywhere.';

  @override
  String get torBootSplashMadeOnThisPhoneDesk => 'Made on this computer. Nothing is sent anywhere.';

  @override
  String get torBootSplashFirstLaunchTakesA => 'First launch takes a moment · only on startup';

  @override
  String get torBootSplashTakingLonger => 'This is taking longer than usual';

  @override
  String get torBootSplashHopEntry => 'Entry';

  @override
  String get torBootSplashHopMiddle => 'Middle';

  @override
  String get torBootSplashHopExit => 'Exit';

  @override
  String get videoBubbleNothingHereOpensThat => 'Nothing here opens that · sharing instead';

  @override
  String videoBubbleMb(Object b) {
    return '$b MB';
  }

  @override
  String videoBubbleKb(Object b) {
    return '$b KB';
  }

  @override
  String get videoBubbleVideo => 'Video';

  @override
  String get notificationsChannelName => 'Messages';

  @override
  String get cameraClose => 'Close';

  @override
  String get cameraFlash => 'Flash';

  @override
  String get cameraPhoto => 'Photo';

  @override
  String get cameraVideo => 'Video';

  @override
  String get cameraRetake => 'Retake';

  @override
  String get seenIntroductions => 'Introductions';

  @override
  String get donateAddress => 'Address';

  @override
  String get donateCopy => 'Copy';

  @override
  String get donateDone => 'Done';

  @override
  String get donateTierSupporter => 'Supporter';

  @override
  String get donateTierPatron => 'Patron';

  @override
  String get donateTierGuardian => 'Guardian';

  @override
  String get chatBlock => 'Block';

  @override
  String get chatDecline => 'Decline';

  @override
  String get chatAccept => 'Accept';

  @override
  String get bridgesConnecting => 'Connecting';

  @override
  String get restoreMade => 'Made';

  @override
  String get restoreContacts => 'Contacts';

  @override
  String get restoreMessages => 'Messages';

  @override
  String get restoreAttachments => 'Attachments';

  @override
  String get restoreHiddenChats => 'Hidden chats';

  @override
  String get restoreHiddenFollow => 'Your hidden chats, under a new hidden chats PIN you choose at the end.';

  @override
  String get restoreChooseHiddenPin => 'This backup holds hidden chats. Choose a hidden chats PIN for them.';

  @override
  String get restoreHiddenLockFirst => 'Hidden chats need the app lock, so Kryfo gets a PIN of its own first.';

  @override
  String get profileIdentity => 'Identity';

  @override
  String get avatarPickerShape => 'Shape';

  @override
  String get avatarPickerColour => 'Colour';

  @override
  String get avatarPickerTurn => 'Turn';

  @override
  String avatarPickerOption(String what, int n, int count) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String nString = nNumberFormat.format(n);
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$what, $nString of $countString';
  }

  @override
  String get avatarPickerYourInitial => 'Your initial';

  @override
  String get transportStatus => 'Status';

  @override
  String get transportBootstrap => 'Bootstrap';

  @override
  String get transportNetwork => 'Network';

  @override
  String get transportConnectivity => 'Connectivity';

  @override
  String get transportRelays => 'Relays';

  @override
  String get transportTraffic => 'Traffic';

  @override
  String get transportContacts => 'Contacts';

  @override
  String get transportKnown => 'Known';

  @override
  String get transportListening => 'Listening';

  @override
  String get transportMemory => 'Memory';

  @override
  String get settingsConnected => 'Connected';

  @override
  String get settingsOn => 'On';

  @override
  String get settingsOff => 'Off';

  @override
  String get settingsPaused => 'Paused';

  @override
  String get settingsCoverFast => 'Paused in Fast mode';

  @override
  String get settingsCoverAlwaysOn => 'Needs Always on';

  @override
  String get settingsCoverSaver => 'Paused while data saver is on';

  @override
  String get settingsCoverPush => 'Paused for a while after push';

  @override
  String get settingsCoverOffline => 'Paused while offline';

  @override
  String get settingsCoverStarting => 'Starting…';

  @override
  String get settingsCoverStartingLine => 'Waiting for our servers to be ready';

  @override
  String get coverInfoLabel => 'About light cover traffic';

  @override
  String get coverInfoBody => 'Sends small dummy messages to your own inbox while Kryfo is in use, so your real messages are harder to spot.';

  @override
  String get coverInfoRunsWhen => 'It runs when:';

  @override
  String get coverInfoPrivate => 'Private mode is on';

  @override
  String get coverInfoSaverOff => 'Data saver is off';

  @override
  String get coverInfoOpen => 'Kryfo is open (or in the tray on PC)';

  @override
  String get coverInfoGotIt => 'Got it';

  @override
  String get coverInfoMet => 'Yes';

  @override
  String get coverInfoNotMet => 'Not now';

  @override
  String get settingsNotifications => 'Notifications';

  @override
  String get settingsPrivacy => 'Privacy';

  @override
  String get settingsSecurity => 'Security';

  @override
  String get settingsBackup => 'Backup';

  @override
  String get settingsProtectBackup => 'Backup';

  @override
  String get settingsBackupNotYet => 'Not yet';

  @override
  String get settingsBackupToday => 'Today';

  @override
  String get settingsBackupYesterday => 'Yesterday';

  @override
  String settingsBackupDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days ago',
      one: '$count day ago',
    );
    return '$_temp0';
  }

  @override
  String get settingsVoice => 'Voice';

  @override
  String get settingsAbout => 'About';

  @override
  String get wallpaperGradients => 'Gradients';

  @override
  String get wallpaperPatterns => 'Patterns';

  @override
  String get wallpaperMoods => 'Moods';

  @override
  String get confirmSheetKeep => 'Keep';

  @override
  String get confirmSheetSave => 'Save';

  @override
  String get confirmSheetCancel => 'Cancel';

  @override
  String get bridgesFoundAVolunteer => 'Found a volunteer, connecting';

  @override
  String get bridgesScanABridgeCode => 'Scan a bridge code';

  @override
  String get settingsBridgesForNetworksThat => 'Bridges, for networks that block Tor';

  @override
  String get bridgesCouldNotReachTheTor => 'Couldn\'t reach the Tor Project';

  @override
  String get torBootSplashConnect => 'Connect';

  @override
  String get bridgesOffline => 'Offline';

  @override
  String get bridgesNothingGotThrough => 'Nothing got through';

  @override
  String get bridgesPasteABridge => 'Paste a bridge';

  @override
  String get bridgesKryfoCanAskThe => 'Kryfo can ask the Tor Project for a bridge to get around it.';

  @override
  String get bridgesNotNeededRightNow => 'Not needed right now';

  @override
  String get bridgesBuiltInBridges => 'Built-in bridges';

  @override
  String get bridgesKryfoCanGetAround => 'Kryfo can get around Tor blocks now';

  @override
  String get bridgesThatSNotABridge => 'That\'s not a bridge line';

  @override
  String get transportBridgeError => 'Last error';

  @override
  String get bridgesDirect => 'Direct';

  @override
  String get bridgesAskingTheTorProject => 'Asking the Tor Project what works here…';

  @override
  String get bridgesNoneOfTheseAre => 'None of these are bridge lines Kryfo understands.';

  @override
  String get bridgesAutomatic => 'Automatic';

  @override
  String get bridgesStraightToTor => 'Straight to Tor, no bridge needed';

  @override
  String get bridgesKryfoConnectsAsSoon => 'Kryfo connects as soon as you\'re back online.';

  @override
  String get bridgesMore => 'More';

  @override
  String bridgesTryingAnotherWayOf(String attempt, String attempts) {
    return 'Trying another way… ($attempt of $attempts)';
  }

  @override
  String get bridgesLookingForAVolunteer => 'Looking for a volunteer';

  @override
  String get bridgesFastestWhereTorIsnt => 'Fastest where Tor isn\'t blocked. Kryfo never connects outside Tor.';

  @override
  String get transportBridgePhase => 'Phase';

  @override
  String get bridgesAsleepBetweenCheckIns => 'Asleep between check-ins';

  @override
  String get bridgesThroughABridge => 'Through a bridge';

  @override
  String get bridgesAskingForAFreshBridge => 'Asking the Tor Project for a fresh bridge';

  @override
  String get bridgesBuiltIn => 'built-in';

  @override
  String get bridgesPasteOrScanALineDesk => 'Paste a line from the Tor Project or someone you trust.';

  @override
  String get bridgesDetails => 'Details';

  @override
  String get transportBridgeMode => 'Bridges';

  @override
  String get bridgesYourBridgeCouldNot => 'Your bridge couldn\'t start';

  @override
  String get bridgesKryfoStaysOfflineRather => 'Kryfo stays offline rather than connect without it.';

  @override
  String get bridgesSignInToThisWifi => 'Sign in to this Wi-Fi';

  @override
  String get bridgesThisNetworkWantsA => 'This network wants a sign-in first. Once you\'re in, Kryfo connects.';

  @override
  String get bridgesThisNetworkWantsADesk => 'This network wants a sign-in first. Sign in from your browser, or check the computer\'s network connection. Once you\'re in, Kryfo connects.';

  @override
  String get bridgesWaitingForWifiSignIn => 'Waiting for Wi-Fi sign-in';

  @override
  String get bridgesOpenWifiSettings => 'Open Wi-Fi settings';

  @override
  String get bridgesUsingBuiltIn => 'Using built-in bridges';

  @override
  String get bridgesUsingSnowflake => 'Using Snowflake';

  @override
  String get bridgesUsingTorProject => 'Using bridges from the Tor Project';

  @override
  String get bridgesBridgeRemoved => 'Bridge removed';

  @override
  String get bridgesUndo => 'Undo';

  @override
  String bridgesRemoveBridgeN(String n) {
    return 'Remove bridge $n';
  }

  @override
  String get bridgesTurnOnAutomatic => 'Turn on automatic';

  @override
  String get bridgesPasteABridgeLine => 'Paste a bridge line';

  @override
  String get bridgesInUse => 'In use';

  @override
  String get bridgesPasteTheLineThey => 'Paste a bridge line, or scan its code. Take lines from the Tor Project or from people you know.';

  @override
  String get bridgesYouReOnAMode => 'Your mode doesn\'t use Tor. These choices apply when you switch back.';

  @override
  String get bridgesPasteOrScanALine => 'Paste or scan a line from the Tor Project or someone you trust.';

  @override
  String get bridgesNothingYet => 'Nothing yet';

  @override
  String get torBootSplashIfTorIsBlocked => 'If Tor is blocked or watched where you are, Kryfo can start through a bridge instead.';

  @override
  String get bridgesScanACode => 'Scan a code';

  @override
  String get bridgesSwitchToAutomatic => 'Switch to automatic';

  @override
  String get bridgesClockWrong => 'Your phone\'s date or time looks wrong';

  @override
  String get bridgesClockWrongDesk => 'Your computer\'s date or time looks wrong';

  @override
  String get bridgesClockWrongFix => 'Fix it in your phone\'s settings.';

  @override
  String get bridgesClockWrongFixDesk => 'Fix it in your computer\'s settings.';

  @override
  String get torBootSplashTorIsBlockedHere => 'Tor is blocked or watched here';

  @override
  String get torBootSplashStartThroughABridge => 'Start through a bridge';

  @override
  String get torBootSplashNeverTriesTorPlainly => 'Kryfo never tries Tor plainly here. It finds a bridge that works, or you can pick your own next.';

  @override
  String get bridgesTryingAnotherWay => 'Trying another way…';

  @override
  String get bridgesFindingAWayIn => 'Finding a way in…';

  @override
  String get bridgesGoesThroughAVolunteer => 'Goes through a volunteer\'s computer. Hard to block, slow to start.';

  @override
  String get bridgesTorSeemsBlocked => 'Tor seems blocked on this network';

  @override
  String get bridgesTorIsBlockedOnThis => 'Tor is blocked on this network';

  @override
  String bridgesKryfoCouldNotRead(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kryfo couldn\'t read $countString of these lines',
      one: 'Kryfo couldn\'t read $countString of these lines',
    );
    return '$_temp0';
  }

  @override
  String get bridgesTorNoBridge => 'Tor, no bridge';

  @override
  String get bridgesKryfoFindsAWay => 'Kryfo finds a way that works where you are.';

  @override
  String get bridgesTorVpnLine => 'Inside a Tor VPN like Orbot, Kryfo starts on a bridge.';

  @override
  String get bridgesThisBridgeIsnTGetting => 'This bridge isn\'t getting through';

  @override
  String get bridgesBridgesTheTorProject => 'Bridges the Tor Project gave you earlier.';

  @override
  String get bridgesConnectingDots => 'Connecting…';

  @override
  String get bridgesNotNow => 'Not now';

  @override
  String get bridgesObfs4BridgesThatCome => 'Bridges that come with Kryfo (obfs4). Quick to try, often blocked.';

  @override
  String get bridgesYourNetworkMayBe => 'Your network may be limited';

  @override
  String get bridgesCheckingForMessages => 'Checking for messages…';

  @override
  String get bridgesSavedLines => 'Saved lines';

  @override
  String get bridgesPasteTheLineTheyDesk => 'Paste a bridge line. Take lines from the Tor Project or from people you know.';

  @override
  String get bridgesPastedLower => 'pasted';

  @override
  String get bridgesAlmostThere => 'Almost there';

  @override
  String get bridgesUseThisBridge => 'Use this bridge';

  @override
  String bridgesUseTheseBridges(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Use these $countString bridges',
    );
    return '$_temp0';
  }

  @override
  String get transportBridgeMethod => 'Method';

  @override
  String get bridgesPointAtTheBridge => 'Point at the bridge\'s QR code';

  @override
  String get bridgesConnectingThroughYourBridge => 'Connecting through your bridge…';

  @override
  String get bridgesThisLineIsTooLong => 'This line is too long for Tor to use.';

  @override
  String get bridgesAutomaticFindsAWay => 'Automatic finds a way by itself when Tor is blocked. To find a bridge, Kryfo may ask the Tor Project, if you agree.';

  @override
  String get bridgesFromTheTorProjectLower => 'from the Tor Project';

  @override
  String get bridgesBridgesGoDeadWithout => 'Bridges can stop working without warning. Automatic can find another way.';

  @override
  String get bridgesWhenTorIsBlockedAutomatic => 'When Tor is blocked, Automatic asks the Tor Project what works in your country.';

  @override
  String get bridgesPlainAdvice => 'Kryfo picks bridges automatically. Snowflake and WebTunnel work in most places. If one doesn\'t connect, try another, get a private bridge from the Tor Project, or ask a friend for a bridge line.';

  @override
  String get bridgesPrivateHint => 'Can\'t connect automatically? Get a private bridge from the Tor Project, then paste it below.';

  @override
  String get bridgesPrivateWebsite => 'Website';

  @override
  String get bridgesPrivateEmail => 'Email';

  @override
  String get bridgesPrivateEmailFrom => 'Send it from Gmail or Riseup';

  @override
  String bridgesPrivateCopy(Object what) {
    return 'Copy $what';
  }

  @override
  String bridgesPrivateCopied(Object what) {
    return '$what copied';
  }

  @override
  String bridgesPrivateOpen(Object what) {
    return 'Open $what';
  }

  @override
  String get bridgesWatchedTitle => 'My network is watched';

  @override
  String get bridgesWatchedLine => 'Kryfo never tries Tor without a bridge.';

  @override
  String get bridgesWatchedFastCost => 'Your network can see you use Kryfo.';

  @override
  String get bridgesWatchedDirectCost => 'Your network can see you use Tor.';

  @override
  String get bridgesWatchedNowAuto => 'Now on Automatic, so Tor always starts on a bridge';

  @override
  String get bridgesAskTorProject => 'Ask the Tor Project';

  @override
  String get bridgesTooLongForTor => 'Too long for Tor to use';

  @override
  String bridgesMethodFrom(String method, String from) {
    return '$method, $from';
  }

  @override
  String get bridgesKryfoCanTUseThis => 'Kryfo can\'t use this line';

  @override
  String get bridgesTryAutomatic => 'Try automatic';

  @override
  String get bridgesNoInternet => 'No internet';

  @override
  String get bridgesConnection => 'Connection';

  @override
  String get bridgesGetABridge => 'Get a bridge';

  @override
  String get languageTitle => 'Language';

  @override
  String get languageMatchPhone => 'Match phone';

  @override
  String get languageMatchPhoneDesk => 'Match system';

  @override
  String languageMatchPhoneValue(Object language) {
    return 'Match phone ($language)';
  }

  @override
  String languageMatchPhoneValueDesk(Object language) {
    return 'Match system ($language)';
  }

  @override
  String get languageRedrawLine => 'Kryfo redraws in the new language and opens on your chats.';

  @override
  String languageButton(Object language) {
    return 'Language: $language';
  }

  @override
  String get androidServiceTitle => 'Kryfo is on';

  @override
  String get androidServiceText => 'Your encrypted line stays open so messages arrive';

  @override
  String get androidChannelName => 'Staying connected';

  @override
  String get androidChannelDescription => 'Keeps Kryfo connected so encrypted messages arrive while it is closed. Turning this off stops delivery.';

  @override
  String get videoViewerPlay => 'Play';

  @override
  String get videoViewerPause => 'Pause';

  @override
  String get videoViewerPlayAgain => 'Play again';

  @override
  String get videoViewerCannotPlay => 'This phone can\'t play this video here.';

  @override
  String get videoViewerCannotPlayDesk => 'This computer can\'t play this video here.';

  @override
  String get videoViewerOpenElsewhere => 'Open in another app';

  @override
  String get photoKnowsLookedFor => 'Looked for';

  @override
  String get photoKnowsNotInIt => 'Not in it';

  @override
  String get languageNameEn => 'English';

  @override
  String get languageNameDe => 'German';

  @override
  String get languageNameFr => 'French';

  @override
  String get languageNameEs => 'Spanish';

  @override
  String get languageNamePt => 'Portuguese (Brazil)';

  @override
  String get languageNameIt => 'Italian';

  @override
  String get languageNameRu => 'Russian';

  @override
  String get languageNameUk => 'Ukrainian';

  @override
  String get languageNameTr => 'Turkish';

  @override
  String get languageNameZh => 'Chinese (Simplified)';

  @override
  String get languageNameZhHant => 'Chinese (Traditional)';

  @override
  String get languageNameVi => 'Vietnamese';

  @override
  String get languageNameId => 'Indonesian';

  @override
  String get languageNameFa => 'Persian';

  @override
  String get languageNameAr => 'Arabic';

  @override
  String get languageNameHi => 'Hindi';

  @override
  String get languageNamePl => 'Polish';

  @override
  String get languageNameJa => 'Japanese';

  @override
  String get languageNameKo => 'Korean';

  @override
  String get languageNameBn => 'Bengali';

  @override
  String get languageNameMy => 'Burmese';

  @override
  String get languageNameUr => 'Urdu';

  @override
  String get languageNameAm => 'Amharic';

  @override
  String get languageLaterLine => 'You can change this any time in settings.';

  @override
  String get plusAdd => 'Add to the chat';

  @override
  String get plusPhotos => 'Photos & videos';

  @override
  String get plusFile => 'File';

  @override
  String get plusIntroduce => 'Introduce someone';

  @override
  String get plusSendFile => 'Send a file';

  @override
  String get pollAttach => 'Poll';

  @override
  String get pollNewTitle => 'New poll';

  @override
  String get pollQuestionHint => 'Ask the group something';

  @override
  String get pollOptionsLabel => 'Options';

  @override
  String pollOptionHint(Object n) {
    return 'Option $n';
  }

  @override
  String get pollAddOption => 'Add an option';

  @override
  String get pollMaxLine => 'Twelve options at most.';

  @override
  String get pollMultiple => 'Several answers';

  @override
  String get pollMultipleLine => 'People can pick more than one.';

  @override
  String get pollSend => 'Send poll';

  @override
  String get pollKind => 'Poll';

  @override
  String get pollKindMulti => 'Poll · several answers';

  @override
  String get pollKindClosed => 'Final result';

  @override
  String pollVotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count votes',
      one: '$count vote',
      zero: 'No votes yet',
    );
    return '$_temp0';
  }

  @override
  String get pollVote => 'Vote';

  @override
  String get pollTakeBack => 'Take my vote back';

  @override
  String get pollClose => 'Close poll';

  @override
  String get pollCloseTitle => 'Close this poll?';

  @override
  String get pollCloseLine => 'Everyone sees the final result, and nobody can vote after this.';

  @override
  String get pollCloseYes => 'Close it';

  @override
  String pollPreview(Object question) {
    return 'Poll: $question';
  }

  @override
  String get pollWhoVoted => 'Who voted';

  @override
  String get pollNobody => 'Nobody yet';

  @override
  String get pollYou => 'You';

  @override
  String pollOptionA11y(Object option, Object share) {
    return '$option, $share';
  }

  @override
  String get pollPickOne => 'Pick one';

  @override
  String get pollPickSeveral => 'Pick one or more';

  @override
  String get searchHint => 'Search chats and messages';

  @override
  String get searchFilterAll => 'All';

  @override
  String get searchFilterPhotos => 'Photos';

  @override
  String get searchFilterVideos => 'Videos';

  @override
  String get searchFilterFiles => 'Files';

  @override
  String get searchFilterLinks => 'Links';

  @override
  String get searchChats => 'Chats';

  @override
  String get searchMessages => 'Messages';

  @override
  String get searchIntroTitle => 'Search your chats';

  @override
  String get searchIntroLine => 'Names, words, photos, files and links. The search runs on this phone and sends nothing anywhere.';

  @override
  String get searchIntroLineDesk => 'Names, words, photos, files and links. The search runs on this computer and sends nothing anywhere.';

  @override
  String get searchNothing => 'Nothing found';

  @override
  String get searchNothingLine => 'Try another word, or another filter.';

  @override
  String searchMatches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count matches',
      one: '$count match',
    );
    return '$_temp0';
  }

  @override
  String searchMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count more',
      one: '$count more',
    );
    return '$_temp0';
  }

  @override
  String searchFilling(Object share) {
    return 'Adding older messages · $share';
  }

  @override
  String get searchClear => 'Clear';

  @override
  String get handleShowInSearch => 'Show me in search';

  @override
  String handleShownAs(Object name) {
    return 'Shown as $name';
  }

  @override
  String get handleNameInSearch => 'Name in search';

  @override
  String get handleNameInSearchLine => 'Optional. It shows next to your handle when someone searches. Anyone can find this handle and message you.';

  @override
  String get handleNameHint => 'Your name, or leave it empty';

  @override
  String get handleShowMe => 'Show me';

  @override
  String get handleSearchOff => 'You\'re out of search';

  @override
  String handleSearchOn(Object handle) {
    return 'You\'re in search as @$handle';
  }

  @override
  String get handleRegistryFailed => 'Couldn\'t reach the registry.\nTry again in a minute.';

  @override
  String get handleStillReaching => 'Still reaching the registry.\nOver Tor this can take a while.';

  @override
  String get handleSearchNeedsTor => 'Handle search needs Tor. Add by QR or link meanwhile.';

  @override
  String get handleNeedsTor => 'Handles go over Tor.\nThey work once Tor connects.';

  @override
  String get handleRegistryBusy => 'The registry is busy.\nTry again in a minute.';

  @override
  String get handleRefusedFull => 'The registry said no: it\'s full right now.';

  @override
  String get handleRefusedOlder => 'The registry said no: it already has a newer change.\nCheck the clock and try again.';

  @override
  String get handleRefusedBadInvite => 'The registry said no: it couldn\'t read your invite.';

  @override
  String get handleRefusedNotYourInvite => 'The registry said no: the invite isn\'t from your key.';

  @override
  String get handleRefusedUpdate => 'The registry said no: this version of Kryfo is too old.\nUpdate Kryfo to use handles.';

  @override
  String get handleRefused => 'The registry said no.';

  @override
  String get handleGetABridge => 'Get a bridge';

  @override
  String get handleCheckClock => 'Check the phone\'s date and time, then try again.';

  @override
  String get handleCheckClockDesk => 'Check the computer\'s date and time, then try again.';

  @override
  String get searchPeople => 'People';

  @override
  String searchPeopleAsk(Object query) {
    return 'Look for “$query” among public handles';
  }

  @override
  String get searchPeopleLine => 'Asked over Tor. The registry keeps no record of it.';

  @override
  String get searchPeopleNone => 'No public handle matches';

  @override
  String get searchPeopleOffline => 'Tor isn\'t ready yet';

  @override
  String get searchPeopleBusy => 'Too many searches right now. Try again in a moment.';

  @override
  String get searchPeopleUnreachable => 'Couldn\'t reach the registry';

  @override
  String get peopleVerified => 'Verified handle';

  @override
  String get peopleAdd => 'Add';

  @override
  String peopleFingerprint(Object fp) {
    return 'Key fingerprint · $fp';
  }

  @override
  String get peopleFingerprintLine => 'Check it matches what they see in their app.';

  @override
  String get peopleAdding => 'Adding…';

  @override
  String handleNobodyHasClaimed(Object handle) {
    return 'Nobody has claimed $handle';
  }

  @override
  String get handleThatHandleIsTaken => 'That handle is taken';

  @override
  String get pinPickDifferent => 'Pick a different PIN';

  @override
  String get lockFingerAfterPin => 'Type your PIN once to use your fingerprint again.';

  @override
  String get lockFingerLockedOut => 'Too many tries with your fingerprint. Use your PIN, or unlock your phone once with its own screen lock to use the fingerprint again.';

  @override
  String get lockFingerRefused => 'Your phone would not keep fingerprint unlock for Kryfo, so it is off. Your PIN still works.';

  @override
  String get lockFingerTryAgain => 'Your phone was busy just then. Try your fingerprint again, or use your PIN.';

  @override
  String get pinsFingerRefused => 'Your phone would not turn on fingerprint unlock for Kryfo. Your PIN still works.';

  @override
  String get pinsAdvanced => 'Advanced protection';

  @override
  String get pinsAdvancedLine => 'For when someone makes you unlock your phone.';

  @override
  String get pinsAdvancedLineDesk => 'For when someone makes you unlock your computer.';

  @override
  String get pinsWipeLine => 'Typed on the lock screen, it wipes Kryfo from this phone.';

  @override
  String get pinsWipeLineDesk => 'Typed on the lock screen, it wipes Kryfo from this computer.';

  @override
  String get pinsDecoyPin => 'Decoy PIN';

  @override
  String get pinsDecoyLine => 'Opens an empty Kryfo, as if just installed.';

  @override
  String get pinsChangeDecoyPin => 'Change decoy PIN';

  @override
  String get pinsRemoveTheDecoyPin => 'Remove the decoy PIN?';

  @override
  String get pinsTheDecoyGoes => 'The empty Kryfo it opens goes with it.';

  @override
  String get pinsTurnOffWithDecoy => 'Every PIN goes, the decoy and its Kryfo and any hidden chats with them. Anyone holding your phone opens Kryfo as you.';

  @override
  String get pinsTurnOffWithDecoyDesk => 'Every PIN goes, the decoy and its Kryfo and any hidden chats with them. Anyone at your computer opens Kryfo as you.';

  @override
  String get pinsHowThisWorks => 'How this works';

  @override
  String get flowEnterYourPin => 'Enter your PIN';

  @override
  String get flowEnterYourPinLine => 'The one that opens Kryfo.';

  @override
  String get flowWipeTitle => 'A wipe PIN';

  @override
  String get flowWipe1 => 'Typed on the lock screen instead of your PIN, it wipes Kryfo from this phone and closes it. To whoever is watching, the app just stopped.';

  @override
  String get flowWipe1Desk => 'Typed on the lock screen instead of your PIN, it wipes Kryfo from this computer and closes it. To whoever is watching, the app just stopped.';

  @override
  String get flowWipe2 => 'It takes every chat and your identity with it, and the decoy if you have one.';

  @override
  String get flowWipeChoose => 'Choose a wipe PIN';

  @override
  String get flowWipeDone => 'Wipe PIN set';

  @override
  String get flowWipeDoneLine => 'Nothing on the lock screen shows it is there.';

  @override
  String get flowDecoyTitle => 'A decoy PIN';

  @override
  String get flowDecoy1 => 'Opens an empty Kryfo, as if just installed.';

  @override
  String get flowDecoyFinger => 'While a decoy PIN is set, this app opens with your PIN only. If fingerprint is on in the decoy, a finger opens the decoy, never this app.';

  @override
  String get flowDecoyDigits => 'Use the same number of digits as your PIN, because anyone watching can count the dots.';

  @override
  String get flowDecoyShade => 'Notifications already in the shade were already seen. While the decoy is open, no new ones show.';

  @override
  String get flowDecoyShadeDesk => 'Notifications already on the screen were already seen. While the decoy is open, no new ones show.';

  @override
  String get flowDecoyChoose => 'Choose a decoy PIN';

  @override
  String get flowDecoyDone => 'Decoy PIN set';

  @override
  String get flowDecoyDoneLine => 'Type it on the lock screen to open the empty Kryfo. To leave it, switch away and enter your PIN.';

  @override
  String get flowLaw => 'In some countries, refusing to unlock a phone or hiding data from officials is an offence in itself. Know the law where you travel.';

  @override
  String get flowLawDesk => 'In some countries, refusing to unlock a device or hiding data from officials is an offence in itself. Know the law where you travel.';

  @override
  String get howWipe => 'Typed on the lock screen, the wipe PIN wipes every chat, your identity and any decoy, then closes Kryfo. It works even while the pad is held after wrong tries.';

  @override
  String get howDecoy => 'The decoy PIN opens a second, empty Kryfo with three words of its own. Messages to your real Kryfo keep arriving underneath, silently. To leave the decoy, switch away and enter your PIN.';

  @override
  String get flowNotSet => 'Could not set it. Try again.';

  @override
  String get pinsHiddenChats => 'Hidden chats';

  @override
  String get pinsHiddenLine => 'Chosen chats stay out of sight until you enter your hidden chats PIN: not in the list, not in search, no notifications.';

  @override
  String get pinsSetUp => 'Set up';

  @override
  String get pinsChangeHiddenPin => 'Change hidden chats PIN';

  @override
  String get pinsHideMoreChats => 'Hide more chats';

  @override
  String get pinsRemoveHiddenChats => 'Remove hidden chats';

  @override
  String get pinsRemoveHiddenTitle => 'Remove hidden chats?';

  @override
  String get pinsRemoveHiddenLine => 'They come back to your chat list, and the hidden chats PIN stops opening anything.';

  @override
  String get pinsTurnOffHiddenFirst => 'Hidden chats need the app lock. Remove them first, and they come back to your chat list.';

  @override
  String get flowVaultTitle => 'Hidden chats';

  @override
  String get flowVault1 => 'Pick chats and groups to hide. Your PIN opens Kryfo without them. A hidden chats PIN opens everything, hidden chats included.';

  @override
  String get flowVault2 => 'While out of sight, they never notify or show a badge. Their messages keep arriving and wait, sealed, for your hidden chats PIN.';

  @override
  String get flowVaultFinger => 'Your fingerprint opens Kryfo without hidden chats.';

  @override
  String get flowVaultDigits => 'Give your PIN six digits or more too, because anyone watching can count the dots.';

  @override
  String get flowVaultReplace => 'Already set up? Open Kryfo with your hidden chats PIN and choose Hide chat in any chat\'s menu. Setting up again replaces them.';

  @override
  String get flowVaultReplaceDesk => 'Already set up? Open Kryfo with your hidden chats PIN and choose Hide chat in any chat\'s menu. Setting up again replaces the ones this computer holds.';

  @override
  String get flowVaultChoose => 'Choose a hidden chats PIN';

  @override
  String get flowVaultChooseLine => 'Six digits or more.';

  @override
  String get flowEnterHiddenPinLine => 'The one that opens your hidden chats.';

  @override
  String get flowVaultForgetTitle => 'Remember this PIN';

  @override
  String get flowVaultForget => 'If you forget this PIN, your hidden chats are gone for good. Nobody can get them back.';

  @override
  String get flowVaultForgetOk => 'I understand';

  @override
  String get flowVaultPickTitle => 'Choose chats to hide';

  @override
  String get flowVaultPickLine => 'They leave your chat list now. Your hidden chats PIN brings them back into view.';

  @override
  String flowVaultPickButton(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hide $countString chats',
      one: 'Hide 1 chat',
      zero: 'Hide nothing yet',
    );
    return '$_temp0';
  }

  @override
  String get flowVaultPickEmpty => 'No chats to hide yet.';

  @override
  String get flowVaultBackupTitle => 'Make a backup now?';

  @override
  String get flowBackupFirst => 'Make a backup first?';

  @override
  String get flowVaultBackupLine => 'A backup made now holds your hidden chats too, under a passphrase of its own. If you forget the hidden chats PIN, it is the only way back to them.';

  @override
  String get flowVaultBackupNow => 'Make a backup';

  @override
  String get flowVaultNotNow => 'Not now';

  @override
  String get flowVaultDone => 'Hidden chats set up';

  @override
  String get flowVaultDoneLine => 'Type your hidden chats PIN on the lock screen to see them. Switch away and they are out of sight again. To hide another chat later, open Kryfo with that PIN and choose Hide chat in its menu.';

  @override
  String get flowVaultChanged => 'Hidden chats PIN changed';

  @override
  String get flowVaultChangedLine => 'Your hidden chats open with the new one. The old one opens nothing now.';

  @override
  String get howVault => 'Your hidden chats PIN opens Kryfo with your hidden chats, your PIN and your fingerprint without them. To hide more chats, open Kryfo with it and choose Hide chat. Setting hidden chats up again replaces the ones this phone holds. Forget the hidden chats PIN and they are gone for good.';

  @override
  String get howVaultDesk => 'Your hidden chats PIN opens Kryfo with your hidden chats, your PIN without them. To hide more chats, open Kryfo with it and choose Hide chat. Setting hidden chats up again replaces the ones this computer holds. Forget the hidden chats PIN and they are gone for good.';

  @override
  String get chatHide => 'Hide chat';

  @override
  String get groupHide => 'Hide group';

  @override
  String get chatHidden => 'Hidden';

  @override
  String get chatHiddenToast => 'Hidden from your chat list';

  @override
  String get chatShowInList => 'Show in chat list';

  @override
  String get stickerOpen => 'Stickers';

  @override
  String get stickerRecent => 'Recent';

  @override
  String stickerA11y(String emoji) {
    return 'Sticker $emoji';
  }

  @override
  String get stickerRemoveRecent => 'Remove from recent';

  @override
  String get stickerCouldNotLoad => 'Stickers could not be loaded';

  @override
  String get stickerLabel => 'Sticker';

  @override
  String get timedMessageLabel => 'Timed message';

  @override
  String get stickerNewer => 'From a newer Kryfo';

  @override
  String get devLinkMismatch => 'This link says it is Marios, but its key does not match. It was not added.';

  @override
  String get devName => 'Marios';

  @override
  String get devRowTitle => 'Marios · built Kryfo';

  @override
  String get devWelcome => 'Hi, I\'m Marios, I build Kryfo. Tell me anything: bugs, ideas, questions. I read everything.';

  @override
  String get devPinned => 'Pinned in Kryfo';

  @override
  String get devAnonymous => 'Anonymous';

  @override
  String get devAboutLine => 'Marios\'s key is built into Kryfo. Every message from him is checked against it, so nobody else can write as him.';

  @override
  String get devKeyLabel => 'His key';

  @override
  String get devDeleteLine => 'Every message goes, and the chat will not come back.';

  @override
  String get devDeleteLineAnon => 'Every message and the name made for this chat go, and the chat will not come back.';

  @override
  String get devDeleteLineBack => 'Every message goes, and the chat will not come back. What you sent is taken back from Marios\'s phone too.';

  @override
  String get devDeleteLineAnonBack => 'Every message and the name made for this chat go, and the chat will not come back. What you sent is taken back from Marios\'s phone too.';

  @override
  String devDeleteNotTakenBack(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count messages could not be taken back from Marios\'s phone',
      one: '$count message could not be taken back from Marios\'s phone',
    );
    return '$_temp0';
  }

  @override
  String get devDeleteFailed => 'The chat could not be deleted. Try again.';

  @override
  String get supportTitle => 'Inbox';

  @override
  String supportWaiting(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString waiting',
      one: '$countString waiting',
      zero: 'No one waiting',
    );
    return '$_temp0';
  }

  @override
  String get supportSectionWaiting => 'Waiting';

  @override
  String get supportSectionAnswered => 'Answered';

  @override
  String get supportSectionDone => 'Done';

  @override
  String get supportEmpty => 'No one has written yet';

  @override
  String get supportEmptyLine => 'Chats people start from the Marios row land here, not in requests.';

  @override
  String get supportMarkDone => 'Done';

  @override
  String get supportReopen => 'Reopen';

  @override
  String get supportMarkAllDone => 'Mark all waiting as done';

  @override
  String get supportMenu => 'Inbox options';

  @override
  String get supportDeleteLine => 'Every message in this chat goes from this phone. If they write again, it comes back here.';

  @override
  String supportNotifNewChats(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString new chats',
      one: '$countString new chat',
    );
    return '$_temp0';
  }

  @override
  String supportNotifNewMessages(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString new messages',
      one: '$countString new message',
    );
    return '$_temp0';
  }

  @override
  String get supportChannelName => 'Inbox';

  @override
  String get supportChannelLine => 'Chats people start from the Marios row';

  @override
  String get supportResetPinned => 'This identity is pinned in Kryfo. A new link would cut off every chat with it.';

  @override
  String get supportViaDev => 'Via developer chat';

  @override
  String get supportMoveAsk => 'Move your inbox chat with them into this chat?';

  @override
  String get supportMoveLine => 'It leaves the inbox and shows in Chats. Keep apart leaves both as they are.';

  @override
  String get supportMove => 'Move';

  @override
  String get supportKeepApart => 'Keep apart';

  @override
  String get supportMoveToChats => 'Move to Chats';

  @override
  String get supportMovedToChats => 'Moved to Chats';

  @override
  String get supportMoveToInbox => 'Move to inbox';

  @override
  String get supportMovedToInbox => 'Moved to inbox';

  @override
  String get supportCopyDevCard => 'Copy my developer card';

  @override
  String get supportDevCardOff => 'This card does not match the pinned one. Nothing was copied.';

  @override
  String get settingsWriteToMarios => 'Write to Marios';

  @override
  String get settingsWriteToMariosHint => 'Bugs, ideas, questions';

  @override
  String get seenDevChat => 'The Marios chat';

  @override
  String get seenDevChatCell => 'If you write';

  @override
  String get seenDevChatLine => 'Nothing until you write. Then what you send, and your three words unless you write anonymously.';

  @override
  String get devWriteAnonymously => 'Write anonymously';

  @override
  String get devUseMyWords => 'Use my three words';

  @override
  String get devWhoSeesWhat => 'How this works';

  @override
  String get devWhoWords => 'With your three words, it is a chat like any other: Marios can write back, and your face and supporter badge stay with you.';

  @override
  String get devWhoAnon => 'Anonymously, Kryfo makes a new name and keys for this chat only. They stay on this phone and are never used anywhere else.';

  @override
  String get devWhoAnonDesk => 'Anonymously, Kryfo makes a new name and keys for this chat only. They stay on this computer and are never used anywhere else.';

  @override
  String get devWhoNothingYet => 'Nothing leaves your phone until you send your first message.';

  @override
  String get devWhoNothingYetDesk => 'Nothing leaves your computer until you send your first message.';

  @override
  String get devWhoChoiceStays => 'Your choice stays with this chat.';

  @override
  String get devUpdateToWrite => 'Update Kryfo to message Marios.';

  @override
  String get devKeyCheckFailed => 'Could not check Marios\'s key. Nothing was sent.';

  @override
  String get devLockLine => 'Marios will read these. You can write more once he replies.';

  @override
  String get devNewKey => 'Marios has a new key';

  @override
  String get devStartNewChat => 'Start a new chat';

  @override
  String get devKeyRetired => 'This key was retired. Nothing more can be sent or received here.';

  @override
  String get devNamelessLine => 'The name made for this chat stays on the phone it was made on, so here it can only be read.';

  @override
  String get devNamelessLineDesk => 'The name made for this chat stays on the device it was made on, so here it can only be read.';

  @override
  String get devStartNewLine => 'Every message here goes, and a fresh chat opens.';

  @override
  String get devVoiceDisguised => 'Your voice is disguised in this chat';

  @override
  String get devChatOptions => 'Chat options';

  @override
  String get requestsSomeoneNew => 'Someone new';

  @override
  String get nameTakenTitle => 'Someone else uses these words';

  @override
  String get nameTakenLine => 'Someone here got these words from a request, an introduction or a group, with a different key, and nobody checked them. Words can be copied. If this link came from the person you know, use it, then compare the safety number with them.';

  @override
  String get nameTakenChatLine => 'Your chat under these words came from a request, an introduction or a group, with a different key, and nobody checked it. Words can be copied. If this link came from the person you know, use it: that chat is deleted, and you compare the safety number in the new one. Not sure where the link came from? Keep the one you have.';

  @override
  String get nameTakenDeletedLine => 'You deleted a chat under these words, which ran on a different key. If this link came from the person you know, use it, then compare the safety number with them.';

  @override
  String get nameTakenTombLine => 'You took someone off this phone under these words because they were not who they said. If this link came from the person you know, use it, then compare the safety number with them.';

  @override
  String get nameTakenTombLineDesk => 'You took someone off this computer under these words because they were not who they said. If this link came from the person you know, use it, then compare the safety number with them.';

  @override
  String get nameTakenUse => 'Use this link';

  @override
  String get nameTakenKeep => 'Keep the one I have';

  @override
  String get appYourOwnInvite => 'This is your own invite. Share it with someone else to connect.';

  @override
  String appLinkNeedsUpdate(Object id) {
    return '$id needs to update Kryfo before you can add each other.';
  }

  @override
  String appLinkWordsTaken(Object id) {
    return 'Someone here already goes by $id, with a different key. Compare the safety number with them to know who is who. Nothing was added.';
  }

  @override
  String appLinkWordsVerified(Object id) {
    return 'You verified $id with a different key. Nothing was added.';
  }

  @override
  String appTheyAreBlocked(Object id) {
    return 'You blocked $id. Unblock them under Blocked in Settings to add them again.';
  }

  @override
  String get notThemNumbersDiffer => 'The numbers are different';

  @override
  String get notThemLine => 'If the numbers really differ, someone else may be using their name or sitting between you.';

  @override
  String get notThemButton => 'This isn\'t them';

  @override
  String get notThemSheetTitle => 'Remove this contact and block its key?';

  @override
  String get notThemSheetLine => 'The chat, its messages and its files go from this phone. Only a link or code you add takes their three words again. Compare the safety number with whoever you add.';

  @override
  String get notThemSheetLineDesk => 'The chat, its messages and its files go from this computer. Only a link or code you add takes their three words again. Compare the safety number with whoever you add.';

  @override
  String get notThemRemove => 'Remove and block';

  @override
  String get notThemDone => 'Removed, and their key is blocked';

  @override
  String get groupAdminGoneLine => 'Its admin was removed from this phone. Group changes no longer reach you.';

  @override
  String get groupAdminGoneLineDesk => 'Its admin was removed from this computer. Group changes no longer reach you.';

  @override
  String get blockedKey => 'Blocked key';

  @override
  String get appKeyBlocked => 'You blocked this key. Unblock it under Blocked in Settings to add it.';

  @override
  String get devLinkGone => 'You deleted the chat with Marios. To start a new one, tap Write to Marios in Settings.';

  @override
  String lockTooManyTriesFor(Object left) {
    return 'Too many tries · $left';
  }

  @override
  String get gifBadge => 'GIF';

  @override
  String get gifPlay => 'Play GIF';

  @override
  String get gifSentInside => 'Sent inside your message';

  @override
  String get gifOptInTitle => 'Search GIFs, privately';

  @override
  String get gifOptInLead => 'GIF search needs the internet, so it stays off until you want it.';

  @override
  String get gifOptInOverTor => 'Searched over Tor';

  @override
  String get gifOptInThroughKryfo => 'Searched through Kryfo';

  @override
  String get gifOptInAsksForYou => 'Kryfo\'s server asks the GIF service for you. The service never sees you, and the server keeps no record of what you searched.';

  @override
  String get gifOptInAsksForYouFast => 'Kryfo\'s server asks the GIF service for you, so the service never sees you. On Fast our server sees your IP address while you search, and keeps no record of it or of what you searched.';

  @override
  String get gifOptInLikeAPhoto => 'The GIF travels encrypted, like a photo. Your friend\'s phone fetches nothing.';

  @override
  String get gifOptInOffWhenever => 'Off whenever you like';

  @override
  String get gifOptInWhereToTurnOff => 'Settings, Privacy, GIF search. GIFs on your phone always work without it.';

  @override
  String get gifOptInWhereToTurnOffDesk => 'Settings, Privacy, GIF search. GIFs on your computer always work without it.';

  @override
  String get gifTurnOn => 'Turn on GIF search';

  @override
  String get gifNotNow => 'Not now';

  @override
  String gifAskOverTor(String brand) {
    return 'GIF search goes through Kryfo\'s server over Tor. $brand never sees you. Turn it on?';
  }

  @override
  String gifAskThroughKryfo(String brand) {
    return 'GIF search goes straight to Kryfo\'s server, which sees your IP address on Fast. $brand never sees you. Turn it on?';
  }

  @override
  String get gifAskTurnOn => 'Turn on';

  @override
  String get gifSearchOff => 'GIF search is off';

  @override
  String get gifSavedOnPhone => 'GIFs saved on your phone are in *On this phone*.';

  @override
  String get gifSavedOnPhoneDesk => 'GIFs saved on your computer are in *On this computer*.';

  @override
  String get gifTab => 'GIFs';

  @override
  String get gifPhoneTab => 'On this phone';

  @override
  String get gifPhoneTabDesk => 'On this computer';

  @override
  String get gifSearchHint => 'Search GIFs';

  @override
  String get gifClear => 'Clear search';

  @override
  String get gifServiceNeverSeesYou => 'The GIF service never sees you';

  @override
  String get gifTrending => 'Trending';

  @override
  String get gifOffline => 'Tor is still connecting. GIFs come once it is up.';

  @override
  String get gifBusy => 'A lot of searches right now. Try again in a moment.';

  @override
  String get gifUnreachable => 'Couldn\'t reach Kryfo\'s GIF service.';

  @override
  String get gifNothingFound => 'No GIFs found. Try other words.';

  @override
  String get gifCouldNotLoadMore => 'Couldn\'t load more';

  @override
  String get gifLoading => 'Loading GIFs';

  @override
  String get gifCouldNotGet => 'Couldn\'t get that GIF. Try again.';

  @override
  String gifPoweredBy(String brand) {
    return 'Powered by $brand';
  }

  @override
  String gifNeverSeesYou(String brand) {
    return 'Searched through Kryfo, $brand never sees you.';
  }

  @override
  String gifTileA11y(String number) {
    return 'GIF $number';
  }

  @override
  String get gifPhoneLine => 'GIFs saved on this phone. Nothing goes online.';

  @override
  String get gifPhoneLineDesk => 'GIFs saved on this computer. Nothing goes online.';

  @override
  String get gifPhoneChoose => 'Choose a GIF';

  @override
  String get settingsGifSearch => 'GIF search';

  @override
  String get settingsGifSearchHint => 'Off until you turn it on. Kryfo\'s server searches for you, so the GIF service never sees you.';

  @override
  String get shareChooseChat => 'Choose a chat';

  @override
  String get shareNoChats => 'No chats yet';

  @override
  String get shareNoOne => 'No one to share with';

  @override
  String get shareCheckPhoto => 'Check this photo';

  @override
  String get shareCheckVideo => 'Check this video';

  @override
  String get shareSendCleanLine => 'Its hidden details come off first';

  @override
  String get shareCheckLine => 'See what it carries, right on this phone';

  @override
  String shareFileOverLimit(String max) {
    return 'Files can be up to $max. This one is bigger.';
  }

  @override
  String get shareSendFile => 'Send this file?';

  @override
  String shareSendFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Send these $count files?',
    );
    return '$_temp0';
  }

  @override
  String sharePhotoTooBig(String size, String max) {
    return 'This photo is $size. Kryfo makes photos ready up to $max.';
  }

  @override
  String sharePhotoOverLimit(String size, String max) {
    return 'This photo is still $size made smaller. Files in this chat can be up to $max.';
  }

  @override
  String get valveStillConnecting => 'Still connecting… Your messages go out as soon as the connection is back.';

  @override
  String get valveCouldNotReconnect => 'Kryfo could not reconnect. Restarting it fixes this and keeps your messages.';

  @override
  String get valveRestartKryfo => 'Restart Kryfo';

  @override
  String get updateAvailable => 'Update available';

  @override
  String updateReady(String version) {
    return 'Kryfo $version is ready to download';
  }

  @override
  String get settingsCheckForUpdates => 'Check for updates';

  @override
  String get settingsCheckForUpdatesHint => 'Once a day over Tor. Asks kryfo.app for the newest version and sends nothing about you.';

  @override
  String get settingsCheckNow => 'Check now';

  @override
  String get settingsCheckNowBusy => 'Checking…';

  @override
  String get updateOpenPage => 'Open the download page';

  @override
  String get updateNewest => 'You have the newest Kryfo';

  @override
  String get updateCouldNotCheck => 'Couldn\'t check. Try again later.';

  @override
  String get voiceDisguiseHere => 'Disguise my voice here';

  @override
  String get chatBlockScreenshots => 'Block screenshots';

  @override
  String get chatShotsWhenTheyUpdate => 'Available when they use the latest Kryfo on a phone';

  @override
  String get chatShotsWhenTheyUpdateDesk => 'Available in Kryfo for Android';

  @override
  String get chatShotsBothPhones => 'Kryfo blocks screenshots and screen recording of this chat on both phones, and copying, forwarding or saving each other’s messages.';

  @override
  String get chatShotsBlocksBoth => 'Blocks screenshots and screen recording on both phones, and copying, forwarding or saving each other’s messages.';

  @override
  String get chatShotsBlockedHere => 'Kryfo blocks screenshots in this chat';

  @override
  String get chatShotsMenuNote => 'Copying, forwarding and saving their messages is off in this chat';

  @override
  String get chatShotsKeptOpen => 'Opening their files in other apps is off in this chat';

  @override
  String searchKeptMatches(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString matches · open the chat to see them',
      one: '$countString match · open the chat to see it',
    );
    return '$_temp0';
  }

  @override
  String get savedKeptInChat => 'Saved from a chat that blocks screenshots · open the chat to see it';

  @override
  String get roomShotsMenuNote => 'Copying, forwarding and saving others’ messages is off in this room';

  @override
  String get roomShotsKeptOpen => 'Opening others’ files in other apps is off in this room';

  @override
  String get chatShotsYouTurnedOn => 'You turned on screenshot blocking. Copying, forwarding and saving each other’s messages is off too.';

  @override
  String get chatShotsYouTurnedOff => 'You turned off screenshot blocking';

  @override
  String get chatNowPostQuantum => 'Messages in this chat now use post-quantum encryption';

  @override
  String chatShotsTheyTurnedOn(String name) {
    return '$name turned on screenshot blocking. Copying, forwarding and saving each other’s messages is off too.';
  }

  @override
  String chatShotsTheyTurnedOff(String name) {
    return '$name turned off screenshot blocking';
  }

  @override
  String get roomShotsBlocked => 'Kryfo blocks screenshots and screen recording of this room on every phone in it, and copying, forwarding or saving each other’s messages.';

  @override
  String get roomShotsBlockedDesk => 'Copying, forwarding and saving each other’s messages is off in this room. Kryfo for Android also blocks screenshots and screen recording of it.';

  @override
  String get roomShotsAlwaysOn => 'Always on in a room, on every phone in it';

  @override
  String get roomShotsAlwaysOnDesk => 'Always on in a room, in Kryfo for Android';

  @override
  String get homeShotsPerChat => 'Screenshot blocking is now per chat.';

  @override
  String get homeShotsTurnOnForAll => 'Turn it on for all your chats?';

  @override
  String get homeShotsTurnOn => 'Turn on for all';

  @override
  String get homeShotsLeaveOff => 'Leave them off';

  @override
  String get homeShotsTheySeeIt => 'Kryfo blocks them on the other phone too, and copying, forwarding and saving each other’s messages turns off. They’ll see that you turned it on.';

  @override
  String homeShotsTurnedOn(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kryfo now blocks screenshots in $countString chats',
      one: 'Kryfo now blocks screenshots in $countString chat',
    );
    return '$_temp0';
  }

  @override
  String get voiceDisguisedHere => 'Your voice is disguised in this chat';

  @override
  String get voiceSlideUpToLock => 'Slide up to lock';

  @override
  String get voiceStopRecording => 'Stop recording';

  @override
  String get voiceDeleteNote => 'Delete voice note';

  @override
  String get voiceDisguised => 'Disguised';

  @override
  String get voiceYourVoice => 'Your voice';

  @override
  String get voiceDisguiseThisNote => 'Disguise this note';

  @override
  String get voiceNotDisguised => 'This note could not be disguised, so it was not sent';

  @override
  String get voiceNoRoom => 'Not enough free space on this phone. Free up some space and try again.';

  @override
  String get voiceNoRoomDesk => 'Not enough free space on this computer. Free up some space and try again.';

  @override
  String get voiceNoRoomNotSent => 'There was not enough free space to disguise this note, so it was not sent';

  @override
  String get voiceDisguising => 'Disguising';

  @override
  String get voiceLockedNotSent => 'Kryfo locked before your voice note went out, so it was not sent';

  @override
  String get voiceNotSent => 'Your voice note was not sent';

  @override
  String get settingsDisguiseByDefault => 'Disguise my voice by default';

  @override
  String get settingsDisguiseByDefaultHint => 'Each chat can change it in its menu';

  @override
  String get fileInstallerLine => 'This is an app installer. Only install apps from people you trust.';

  @override
  String get fileAppInstaller => 'App installer';

  @override
  String get fileSaveToDevice => 'Save to device';

  @override
  String get fileOpenHint => 'Opens in another app';

  @override
  String get fileSaved => 'Saved';

  @override
  String fileSavedIn(String place) {
    return 'Saved in $place';
  }

  @override
  String get fileSavedUnchecked => 'Saved, but Kryfo couldn\'t check the copy';

  @override
  String get fileNotSaved => 'Could not save the file';

  @override
  String get fileNotSavedNoSpace => 'Not saved: there isn\'t enough space there';

  @override
  String fileTooBig(String size, String max) {
    return 'This file is $size. Files can be up to $max.';
  }

  @override
  String get fileGoesAsItIs => 'This file goes exactly as it is. Kryfo cleans photos, videos, PDF, Office and OpenDocument files, and audio.';

  @override
  String get fileSomeGoAsTheyAre => 'Photos, videos, documents and audio are cleaned. Other files go as they are.';

  @override
  String get voiceStoppedAtLimit => 'Voice notes stop at 30 minutes. Listen to it, then send it.';

  @override
  String get gettingMessagesHelperBody => 'Its server sees your IP address and when messages come.\nNever what they say. Instant and light.';

  @override
  String get gettingMessagesHelperUseOnion => 'Switch to Private';

  @override
  String get gettingMessagesHelperSetUp => 'Set up';

  @override
  String get gettingMessagesHelperNote => 'Fake wake-ups are mixed in, which makes it harder for the helper\'s server to tell when real messages arrive. A helper server of your own tells our relay its address. Hidden chats, rooms past the first few, and now and then an ordinary contact, about one month in five, wait for the check-in Kryfo still makes every 15 minutes.';

  @override
  String get gettingMessagesHelperOnionOnly => 'Needs Private';

  @override
  String get gettingMessagesHelperChecking => 'Checking…';

  @override
  String get gettingMessagesHelperRelayNotYet => 'Our relay does not offer this yet';

  @override
  String get helperSheetNeedTitle => 'You need a helper app';

  @override
  String get helperSheetNeedLine => 'A helper app keeps one light connection for all your apps and wakes Kryfo when something arrives. Any UnifiedPush helper works, ntfy is a good start.';

  @override
  String get helperSheetGetNtfy => 'Get ntfy';

  @override
  String get helperSheetOtherApps => 'Other helper apps';

  @override
  String get helperSheetPickTitle => 'Choose a helper app';

  @override
  String get helperSheetPickLine => 'Kryfo only asks it to wake the app. Your messages never pass through it.';

  @override
  String helperSheetSetUp(Object name) {
    return '$name is set up';
  }

  @override
  String helperSheetNoAnswer(Object name) {
    return '$name did not answer. Try again.';
  }

  @override
  String get homeHelperGoneTitle => 'Your helper app is gone';

  @override
  String get homeHelperGoneLine => 'Kryfo checks in every 15 minutes until you choose another way.';

  @override
  String get homeHelperGoneChoose => 'Choose another way';

  @override
  String get homeHelperRelayTitle => 'The relay stopped waking Kryfo';

  @override
  String get gettingMessagesHelperRefused => 'Our relay is not taking some of this phone\'s registrations at the moment. Those chats arrive with the check-in every 15 minutes, and Kryfo keeps trying. Choosing another helper app or server can help too.';

  @override
  String albumLabel(Object count) {
    return 'Album, $count items';
  }

  @override
  String albumCounter(Object at, Object total) {
    return '$at of $total';
  }

  @override
  String albumMore(Object count) {
    return '$count more';
  }

  @override
  String get albumOnItsWay => 'On its way';

  @override
  String get albumQuoted => 'Album';

  @override
  String get albumUnsendTitle => 'Unsend this album?';

  @override
  String get mediaSendAddMore => 'Add more';

  @override
  String get mediaSendRemove => 'Remove';

  @override
  String get mediaSendProtect => 'Protect from screenshots';

  @override
  String get mediaSendProtectedOn => 'Protected · screenshots are blocked';

  @override
  String mediaSendUpTo(Object count) {
    return 'Up to $count at a time';
  }

  @override
  String get mediaSendVideo => 'Send video';

  @override
  String get requestSenderMediaLater => 'Photos and files unlock after they accept you, to keep you both safe.';

  @override
  String get requestReceiverMediaLater => 'Photos and files unlock after you accept them, to keep you safe.';

  @override
  String get groupEndedYou => 'You ended this group';

  @override
  String groupEndedBy(Object name) {
    return '$name ended this group';
  }

  @override
  String get groupEndedBar => 'This group has ended';

  @override
  String get groupInfoEndGroup => 'End group';

  @override
  String get groupInfoEndThisGroup => 'End this group for everyone?';

  @override
  String get groupInfoEndGroupLine => 'It\'s deleted for everyone: its messages and media are removed from every updated member\'s phone.';

  @override
  String get groupInfoEndGroupLineDesk => 'It\'s deleted for everyone: its messages and media are removed from every updated member\'s device.';

  @override
  String get groupInfoDeleteGroup => 'Delete group';

  @override
  String get groupInfoDeleteThisGroup => 'Delete this group?';

  @override
  String get groupInfoDeleteGroupLine => 'The ended group goes from your chat list.';

  @override
  String get groupEndedOldNotice => 'I ended this group, so no one can send in it anymore. Update Kryfo to see it as ended.';

  @override
  String get groupInfoEndGroupDetail => 'Kryfo removes it from every member\'s phone that has the update.';

  @override
  String get groupInfoEndGroupDetailDesk => 'Kryfo removes it from every member\'s device that has the update.';

  @override
  String get translateAction => 'Translate';

  @override
  String get translateShowOriginal => 'Show original';

  @override
  String translateBarTo(Object language) {
    return 'Translate to $language';
  }

  @override
  String get translateBarMore => 'Translation options';

  @override
  String translateBarNever(Object language) {
    return 'Never offer for $language';
  }

  @override
  String get translateBarHide => 'Hide in this chat';

  @override
  String get translateWorking => 'Translating…';

  @override
  String get translateFailed => 'Couldn\'t translate';

  @override
  String translateNotAvailable(String language) {
    return 'Translation not available for $language yet';
  }

  @override
  String translateFrom(Object language) {
    return 'Translated from $language';
  }

  @override
  String get translateViaEnglish => 'Translated via English';

  @override
  String get translateLangZh => 'Chinese';

  @override
  String translatePackTitle(Object language) {
    return 'Translate $language on this phone';
  }

  @override
  String translatePackTitleDesk(Object language) {
    return 'Translate $language on this computer';
  }

  @override
  String translatePackLine(Object language, Object size) {
    return 'Messages are translated on this phone and never leave it. That needs the $language language pack, about $size, downloaded once over Tor.';
  }

  @override
  String translatePackLineDesk(Object language, Object size) {
    return 'Messages are translated on this computer and never leave it. That needs the $language language pack, about $size, downloaded once over Tor.';
  }

  @override
  String translatePackLineFast(Object language, Object size) {
    return 'Messages are translated on this phone and never leave it. That needs the $language language pack, about $size, downloaded once from our server.';
  }

  @override
  String translatePackLineFastDesk(Object language, Object size) {
    return 'Messages are translated on this computer and never leave it. That needs the $language language pack, about $size, downloaded once from our server.';
  }

  @override
  String get translatePackNoLib => 'Translation doesn\'t work on this phone.';

  @override
  String get translatePackNoLibDesk => 'Translation doesn\'t work on this computer.';

  @override
  String translateDownload(Object size) {
    return 'Download · about $size';
  }

  @override
  String get translateDownloadAnyway => 'Download now anyway';

  @override
  String get translateResume => 'Resume download';

  @override
  String translateProgress(Object done, Object total) {
    return '$done of $total';
  }

  @override
  String get translateFinishing => 'Checking the files…';

  @override
  String translateInstalled(Object size) {
    return 'On this phone · $size';
  }

  @override
  String translateInstalledDesk(Object size) {
    return 'On this computer · $size';
  }

  @override
  String get translateNeedsWifi => 'Wi-Fi only is on, and this phone isn\'t on Wi-Fi.';

  @override
  String get translateNeedsWifiDesk => 'Wi-Fi only is on, and this computer isn\'t on Wi-Fi.';

  @override
  String get translateFailNoTor => 'Tor isn\'t connected yet. Try again once it is.';

  @override
  String get translateFailNetwork => 'The download stopped. Try again and it picks up where it left off.';

  @override
  String get translateFailBadFile => 'A file didn\'t match what Kryfo expects, so it was thrown away. Try again.';

  @override
  String get translateFailNoEngine => 'Language packs can\'t be downloaded on this phone.';

  @override
  String get translateFailNoEngineDesk => 'Language packs can\'t be downloaded on this computer.';

  @override
  String translatePaused(Object size) {
    return 'Paused · $size so far';
  }

  @override
  String get translateSettingsTitle => 'Translation';

  @override
  String get translateSettingsRow => 'Translate messages';

  @override
  String get translateSettingsHint => 'On this phone, never on a server';

  @override
  String get translateSettingsHintDesk => 'On this computer, never on a server';

  @override
  String get translatePacksSection => 'Language packs';

  @override
  String translateNotDownloaded(Object size) {
    return 'Not downloaded · about $size';
  }

  @override
  String get translateDownloading => 'Downloading over Tor';

  @override
  String get translateDownloadingFast => 'Downloading...';

  @override
  String get translateLanguagesSection => 'Languages';

  @override
  String get translateMyLanguages => 'Languages I read';

  @override
  String get translateMyLanguagesHint => 'Messages in these aren\'t offered for translation.';

  @override
  String get translateInto => 'Translate into';

  @override
  String get translateAppLanguage => 'The app\'s language';

  @override
  String get translateBehaviourSection => 'Downloads and chats';

  @override
  String get translateAutoDefault => 'Translate chats automatically';

  @override
  String get translateAutoDefaultHint => 'For chats you haven\'t set yourself. Each chat can turn it on or off.';

  @override
  String get translateWifiOnly => 'Download packs on Wi-Fi only';

  @override
  String get translatePrivacyTitle => 'What stays private';

  @override
  String get translatePrivacyNote => 'Translation happens on this phone. No message is ever sent anywhere to be translated. Downloading a pack tells the host which pack it is. It comes over Tor, so the host doesn\'t learn who asked.';

  @override
  String get translatePrivacyNoteDesk => 'Translation happens on this computer. No message is ever sent anywhere to be translated. Downloading a pack tells the host which pack it is. It comes over Tor, so the host doesn\'t learn who asked.';

  @override
  String get translatePrivacyNoteFast => 'Translation happens on this phone. No message is ever sent anywhere to be translated. Downloading a pack tells the host which pack it is. On Fast, it comes straight from our server. We see which pack, and keep no record.';

  @override
  String get translatePrivacyNoteFastDesk => 'Translation happens on this computer. No message is ever sent anywhere to be translated. Downloading a pack tells the host which pack it is. On Fast, it comes straight from our server. We see which pack, and keep no record.';

  @override
  String get translateAutoInChat => 'Translate automatically';

  @override
  String get translateAutoInChatHint => 'Messages in other languages show translated. The original is one tap away.';

  @override
  String get translateAlwaysChat => 'Always translate this chat';

  @override
  String translateNeverDone(Object language) {
    return 'Messages in $language stay as they are';
  }

  @override
  String get translateUndo => 'Undo';

  @override
  String get translateNeverSection => 'Never offered';

  @override
  String get translateOfferAllAgain => 'Offer all again';

  @override
  String get translateOfferAgain => 'Offer again';

  @override
  String get translateOnHint => 'Offered under messages in other languages';

  @override
  String get translatePrivacyKept => 'Translations are kept with their chat, encrypted on this phone, and deleted with it.';

  @override
  String get translatePrivacyKeptDesk => 'Translations are kept with their chat, encrypted on this computer, and deleted with it.';

  @override
  String get translateOffDeletes => 'Turning this off deletes saved translations.';

  @override
  String get bridgesNoneUntilOnion => 'None until onion is on';

  @override
  String get bridgesRelayThisNetworkSees => 'Fast gets through where Tor is blocked, but this network can see you connect to Kryfo.';

  @override
  String get settingsLicences => 'Licences';

  @override
  String get settingsLicencesValue => 'What Kryfo is built on';

  @override
  String get licencesKryfoLine => 'Kryfo is free software under the GNU General Public License, version 3 or later. Anyone can read, change and share its code.';

  @override
  String get licencesSourceCode => 'Source code';

  @override
  String get licencesSignalTitle => 'Signal protocol';

  @override
  String licencesSignalLine(String version) {
    return 'Kryfo includes libsignal $version, made by Signal, under the GNU Affero General Public License, version 3. Its source code is at github.com/signalapp/libsignal and beside every Kryfo release.';
  }

  @override
  String get licencesAgplText => 'GNU AGPL 3.0, full text';

  @override
  String get licencesSignalSource => 'libsignal source code';

  @override
  String get licencesParts => 'Open source parts';

  @override
  String get licencesInSignal => 'In the Signal library';

  @override
  String get licencesInApp => 'In the app';

  @override
  String licencesPartCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString parts',
      one: '$countString part',
    );
    return '$_temp0';
  }

  @override
  String get licencesGplText => 'GNU GPL 3.0, full text';

  @override
  String get licencesInEngine => 'In the network engine';

  @override
  String get licencesLoadFailed => 'Could not load';

  @override
  String get licencesInVoice => 'In voice transcription';

  @override
  String get licencesInTranslation => 'In message translation';

  @override
  String get settingsCopyLinkHint => 'Copy link';

  @override
  String get motionNoRelayYet => 'NO RELAY YET';

  @override
  String get motionTheRouteIsUp => 'The route is up';

  @override
  String get motionMessagesGoOnceARelay => 'Messages go out as soon as a relay answers through this route.';

  @override
  String get motionOffline => 'OFFLINE';

  @override
  String get motionNoNetwork => 'No network';

  @override
  String get motionTorPicksUpAgain => 'Nothing goes out without a network. Tor picks up again when one is back.';

  @override
  String deliveryModeStateLast(String state, Object last) {
    return '$state · $last';
  }

  @override
  String homeWaitingState(int count, String state) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count waiting · $state',
    );
    return '$_temp0';
  }

  @override
  String get settingsIconAndNotifications => 'Icon and notifications';

  @override
  String iconSettingsValue(String icon) {
    return '$icon, plain notifications';
  }

  @override
  String get iconSectionTitle => 'App icon';

  @override
  String get iconHint => 'Your home screen and app list show this icon and name instead of Kryfo.';

  @override
  String get iconHintKryfo => 'Pick an everyday icon and name for your home screen and app list.';

  @override
  String get iconWhatChanges => 'What this changes';

  @override
  String iconConfirmTitle(String name) {
    return 'Change the icon to $name?';
  }

  @override
  String iconConfirmLine(String name) {
    return 'Kryfo closes and opens again. If the icon leaves your home screen, find $name in your apps and place it again.';
  }

  @override
  String get iconConfirmButton => 'Change icon';

  @override
  String get iconNoPinLine => 'Anyone who taps it sees Kryfo. Set an app PIN so they see a PIN pad instead.';

  @override
  String get iconSetPin => 'Set a PIN';

  @override
  String iconChanged(String name) {
    return 'Icon changed to $name';
  }

  @override
  String iconPreviewLabel(String name) {
    return 'Your home screen will show $name';
  }

  @override
  String iconButtonLabel(String name) {
    return '$name, app icon';
  }

  @override
  String get notifShowAll => 'Name and message';

  @override
  String get notifShowNew => 'Only “New message”';

  @override
  String get notifShowPlain => 'Plain';

  @override
  String get notifPlainHint => 'No name, no message, no Kryfo colours. A neutral icon and one line.';

  @override
  String get notifPlainLine => 'Something new';

  @override
  String get notifPlainChannel => 'Alerts';

  @override
  String get notifHeaderLimit => 'The top of each notification still says Kryfo. Android does not let an app change that.';

  @override
  String get gettingMessagesWhatShows => 'What notifications show';

  @override
  String get iconSheetChangesTitle => 'What changes';

  @override
  String get iconSheetChanges => 'The icon and name on your home screen and in your app list, the share menu and the app switcher. With Plain, what notifications show.';

  @override
  String get iconSheetStaysTitle => 'What stays Kryfo';

  @override
  String get iconSheetStays => 'The top line of every notification, your phone’s settings and battery pages, the app store, and Kryfo itself when someone opens it.';

  @override
  String get iconSheetGlance => 'It holds up to a glance at your home screen. It does not hide Kryfo from someone who looks through your phone’s settings.';

  @override
  String get iconSheetPrivateSpace => 'Your phone may have its own way to hide apps: private space, in its settings.';

  @override
  String get iconSheetSecureFolder => 'Your phone may have its own way to hide apps: Secure Folder, in its settings.';

  @override
  String get iconSheetXiaomi => 'Your phone may have its own way to hide apps: hidden apps, in its settings.';

  @override
  String get androidIconNotes => 'Notes';

  @override
  String get androidIconWeather => 'Weather';

  @override
  String get androidIconTasks => 'Tasks';

  @override
  String get androidIconNews => 'News';

  @override
  String get androidServiceTitlePlain => 'Active';

  @override
  String get lockStateUnlockPlain => 'Unlock';

  @override
  String get iconSheetSaves => 'While a plain icon is on, new photos, videos and files are saved with ordinary names in your phone’s usual folders. What was saved before stays where it is.';

  @override
  String get deliveryModeGooglePush => 'Google push';

  @override
  String get deliveryModeGoogle => 'Google';

  @override
  String get notificationsLead => 'How new messages reach this phone, how they sound and what they show. You can change it whenever you like.';

  @override
  String get notificationsLeadDesk => 'How new messages reach this computer, how they sound and what they show. You can change it whenever you like.';

  @override
  String get notificationsHowTheyReachYou => 'How messages reach you';

  @override
  String get notificationsRecommended => 'Recommended';

  @override
  String get notificationsGoogleBody => 'Google sees when your phone wakes up.\nNever who wrote or what was said.\nInstant and light on battery.';

  @override
  String get notificationsGoogleOnFast => 'On Fast, our servers see your IP while they wake your phone, but we never keep it.';

  @override
  String get notificationsGoogleStarting => 'Turning on…';

  @override
  String get notificationsGoogleNoStart => 'Google push could not start. Check the connection and try again.';

  @override
  String get notificationsGoogleNote => 'Fake wake-ups are mixed in, which makes it harder for Google to tell when real messages arrive. Our relay only stores addresses it cannot link together. The push service runs on our second server. The two servers together could link them, and with Google\'s help to your Google account. Seizing one is not enough, but we run both, so we could. If that matters to you, pick another way. Hidden chats, rooms past the first few, and now and then an ordinary contact, about one month in five, wait for the check-in Kryfo still makes every 15 minutes.';

  @override
  String get notificationsGoogleRefused => 'Our relay is not taking some of this phone\'s registrations at the moment. Those chats arrive with the check-in every 15 minutes, and Kryfo keeps trying.';

  @override
  String get notificationsSoundAndVibration => 'Sound and vibration';

  @override
  String get notificationsSoundHint => 'Set in Android’s own settings';

  @override
  String get notificationsEachShows => 'Each notification shows';

  @override
  String get notificationsBatteryTips => 'Battery tips';

  @override
  String get notificationsBatteryAllowed => 'Allowed';

  @override
  String get notificationsBatteryNotYet => 'Not allowed';

  @override
  String get notificationsMakerSwitch => 'Your phone maker’s switch';

  @override
  String get onboardingHowYourMessages => 'How your messages *travel*.';

  @override
  String get onboardingRouteLead => 'You can change it any time in Settings.';

  @override
  String get onboardingRoutePrivateCost => 'Over Tor. A message takes a few seconds.';

  @override
  String get onboardingRoutePrivateGain => 'Nobody learns your IP address, not even our servers.';

  @override
  String get onboardingRouteFastCost => 'Our servers see your IP address while you\'re connected.\nYour network can see you use Kryfo.';

  @override
  String get onboardingRouteFastGain => 'Skips Tor: quicker and easier on battery.';

  @override
  String get onboardingRouteBlockedLead => 'Kryfo stays on Tor, through a bridge when needed.\nFast is in Settings if you need it.';

  @override
  String get onboardingRouteBlockedGain => 'Finds a way around blocks by itself.';

  @override
  String get onboardingDeliveryHeadline => 'When messages *arrive*.';

  @override
  String get onboardingDeliveryLead => 'You can change this any time in Notifications.';

  @override
  String get homeGoogleTitle => 'Google push is here';

  @override
  String get homeGoogleLine => 'Instant and easy on the battery. Google can see when your phone is woken, never who wrote or what was said.';

  @override
  String get homeGoogleUse => 'Use it';

  @override
  String get homeGoogleOn => 'Google push is on';

  @override
  String get homeGoogleGoneTitle => 'Google push is not available';

  @override
  String get appNotificationsLink => 'Notifications →';

  @override
  String devGooglePushes(int got, int low) {
    return 'Google pushes $got · lowered $low';
  }

  @override
  String get passFieldLabel => 'Passphrase';

  @override
  String get padUseLetters => 'Use letters';

  @override
  String get padUseDigits => 'Use digits';

  @override
  String get passWeak => 'Weak';

  @override
  String get passFair => 'Fair';

  @override
  String get passStrong => 'Strong';

  @override
  String passStrengthIs(Object level) {
    return 'Strength: $level';
  }

  @override
  String get lockKeyBusy => 'The phone\'s security chip is busy. Try again in a moment.';

  @override
  String get lockKeyLocked => 'Unlock your phone with its own PIN once, then try again.';

  @override
  String get lockKeyWaiting => 'Still checking with the phone\'s security chip';

  @override
  String get lockKeyLost => 'This phone lost the key that checks your PINs, so some PINs may not open. Kryfo can be reset and a backup restored.';

  @override
  String get lockKeyReset => 'Reset Kryfo';

  @override
  String get lockKeyResetTitle => 'Reset Kryfo?';

  @override
  String get lockKeyResetLine => 'Everything in Kryfo on this phone is deleted and Kryfo closes. Then you can restore a backup. Hidden chats come back only from a backup made while they were open.';

  @override
  String get lockKeyResetSureTitle => 'This cannot be undone';

  @override
  String get lockKeyResetSureLine => 'All chats, keys and settings in Kryfo on this phone go now.';

  @override
  String get lockKeyResetSure => 'Delete everything';

  @override
  String get flowVaultPassLine => 'At least 12 characters. The phone\'s keyboard sees what you type, so use one that does not learn or sync words.';

  @override
  String get flowVaultPassLineDesk => 'At least 12 characters. Pick one you use nowhere else.';

  @override
  String get flowVaultPassAgain => 'The same passphrase again';

  @override
  String get cardTitle => 'Finish the security update';

  @override
  String get cardLine => 'If you use other PINs, type them once here.';

  @override
  String get cardType => 'Type a PIN';

  @override
  String get cardAnswer => 'Done. Type another, or tap Done when you are finished.';

  @override
  String get keyLine => 'Your PINs only work on this phone. If the phone ever loses the key that checks them, you will have to reset Kryfo and restore a backup. Hidden chats come back only from a backup made while they were open.';

  @override
  String get keyLineUnlocked => 'Your PINs only work on this phone, and only while it is unlocked. If the phone ever loses the key that checks them, you will have to reset Kryfo and restore a backup. Hidden chats come back only from a backup made while they were open.';

  @override
  String get keyLineScreenLock => 'Set a screen lock on your phone so this protection holds when it is locked.';

  @override
  String get fileServerTryLater => 'The file server is full for now. Try again a little later.';

  @override
  String fileTooBigUntilUpdate(String size, String max) {
    return 'This file is $size. This chat takes files up to $max until everyone in it updates Kryfo.';
  }

  @override
  String fileOverUntilUpdate(String max) {
    return 'This chat takes files up to $max until everyone in it updates Kryfo. This one is bigger.';
  }

  @override
  String get fileDayLimit => 'You have sent a lot of big files today. Try again tomorrow.';

  @override
  String get groupShotsBlocksAll => 'Blocks screenshots and screen recording on every phone in this group, and copying, forwarding or saving each other’s messages.';

  @override
  String get groupShotsBlocksAllDesk => 'Turns off copying, forwarding and saving each other’s messages here. Kryfo for Android also blocks screenshots and screen recording.';

  @override
  String get groupShotsStartsWhenAll => 'Waiting until everyone here can block screenshots on their device';

  @override
  String get groupShotsOnForAll => 'On for everyone here';

  @override
  String get groupShotsOnForAllDesk => 'On in Kryfo for Android';

  @override
  String get groupShotsOffAdminOnly => 'Off. Only the admin can change this';

  @override
  String get groupShotsWaitAdminOnly => 'Waiting until everyone here can block screenshots on their device. Only the admin can change this';

  @override
  String get groupShotsOnAdminOnly => 'On for everyone here. Only the admin can change this';

  @override
  String get groupShotsOnAdminOnlyDesk => 'On in Kryfo for Android. Only the admin can change this';

  @override
  String groupShotsWaitingFor(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Waiting for $countString people',
      one: 'Waiting for $countString person',
    );
    return '$_temp0';
  }

  @override
  String get groupShotsWaitingTitle => 'Not covered yet';

  @override
  String get groupShotsWaitingHint => 'Screenshot blocking covers everyone once these people’s devices can block screenshots. Tap someone to remove them from the group.';

  @override
  String get groupShotsNeedsUpdate => 'Can’t block screenshots on their device yet, or hasn’t been online since';

  @override
  String get groupShotsBlockedByYou => 'Blocked by you';

  @override
  String get groupShotsYouTurnedOnWait => 'You turned on screenshot blocking. It covers everyone once all here can block screenshots on their device.';

  @override
  String groupShotsTheyTurnedOnWait(String name) {
    return '$name turned on screenshot blocking. It covers everyone once all here can block screenshots on their device.';
  }

  @override
  String get groupShotsStarted => 'Screenshot blocking is on for everyone here. Copying, forwarding and saving each other’s messages is off too.';

  @override
  String get groupShotsStartedDesk => 'Screenshot blocking is on in Kryfo for Android. Copying, forwarding and saving each other’s messages is off too.';

  @override
  String get groupShotsPaused => 'Someone here can’t block screenshots on their device yet. It covers everyone again once they can.';

  @override
  String get groupShotsCantYet => 'Can’t block screenshots yet';

  @override
  String get groupShotsAddTitle => 'Add anyway?';

  @override
  String get groupShotsAddPauses => 'Screenshot blocking won’t cover everyone here until they can block screenshots on their device.';

  @override
  String get groupShotsLeaveStays => 'Screenshot blocking stays as it is.';

  @override
  String get groupShotsBlockedHere => 'Kryfo blocks screenshots in this group';

  @override
  String get groupShotsBlockedHereDesk => 'Copying, forwarding and saving is off in this group';

  @override
  String get groupShotsMenuNote => 'Copying, forwarding and saving others’ messages is off in this group';

  @override
  String get groupShotsKeptOpen => 'Opening others’ files in other apps is off in this group';

  @override
  String get groupShotsOldNotice => 'I turned on screenshot blocking in this group. Your Kryfo can’t do it yet, so please update.';

  @override
  String get captureShotTaken => 'Screenshot taken. Nobody else was told.';

  @override
  String get captureRecording => 'This screen is being recorded. Nobody else was told.';

  @override
  String get settingsDevices => 'Devices';

  @override
  String get devicesLinkedDevices => 'Linked devices';

  @override
  String get devicesThisPhoneOnly => 'This phone only';

  @override
  String get devicesThisPhoneOnlyDesk => 'This computer only';

  @override
  String get devicesNameSeparator => ', ';

  @override
  String get devicesThisPhone => 'This phone';

  @override
  String get devicesThisPhoneDesk => 'This computer';

  @override
  String get devicesOnlyThisPhone => 'Only this phone can link or remove devices';

  @override
  String get devicesOnlyThisPhoneDesk => 'Only this computer can link or remove devices';

  @override
  String devicesLinkedOn(Object date) {
    return 'Linked $date';
  }

  @override
  String get devicesUsedToday => 'Used today';

  @override
  String get devicesUsedThisWeek => 'Used this week';

  @override
  String get devicesUsedThisMonth => 'Used this month';

  @override
  String get devicesNotUsedYet => 'Not used yet';

  @override
  String get devicesUnlinksToday => 'Unlinks today unless you open it';

  @override
  String get devicesUnlinksTomorrow => 'Unlinks tomorrow unless you open it';

  @override
  String devicesUnlinksSoon(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String daysString = daysNumberFormat.format(days);

    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Unlinks in $daysString days unless you open it',
    );
    return '$_temp0';
  }

  @override
  String get devicesEmptyTitle => 'Kryfo on your computer';

  @override
  String get devicesEmptyLine => 'Link a computer to read and send your messages there.';

  @override
  String get devicesContactsSeeNothing => 'Your contacts\' apps don\'t show your devices.';

  @override
  String get devicesUnusedRule => 'A device you don\'t open for 30 days unlinks itself and wipes your chats from it.';

  @override
  String get devicesFull => 'All your device spots are in use. Remove one to link another.';

  @override
  String get devicesLinkADevice => 'Link a device';

  @override
  String get devicesRemoveAll => 'Remove all other devices';

  @override
  String get devicesRemoveAllTitle => 'Remove all other devices?';

  @override
  String get devicesRemoveAllLine => 'Once your contacts\' apps get the change, they stop getting new messages and can\'t send as you. This phone keeps everything.';

  @override
  String get devicesRemoveAllYes => 'Remove all';

  @override
  String get devicesRemovedAll => 'Only this phone now';

  @override
  String devicesRemoveTitle(Object name) {
    return 'Remove $name?';
  }

  @override
  String get devicesRemoveLine => 'Once your contacts\' apps get the change, it stops getting new messages and can\'t send as you. It wipes your chats from itself the next time it\'s online.';

  @override
  String get devicesRemove => 'Remove';

  @override
  String devicesRemoved(Object name) {
    return '$name removed';
  }

  @override
  String get devicesRename => 'Rename';

  @override
  String devicesRenameTitle(Object name) {
    return 'Rename $name';
  }

  @override
  String get devicesRenameLine => 'Only you see this name. Your contacts never do.';

  @override
  String get devicesNameComputer => 'Computer';

  @override
  String get devicesDeviceCode => 'Device code';

  @override
  String get devicesDeviceCodeLine => 'The same code shows on the device itself, in Settings.';

  @override
  String get devicesLinkStep1 => 'Open Kryfo on your computer. It shows a code.';

  @override
  String get devicesLinkStep2 => 'Scan the code with this phone.';

  @override
  String get devicesLinkStep3 => 'Check that both screens show the same six numbers.';

  @override
  String get devicesHistory => 'History';

  @override
  String get devicesHistoryCopy => 'Copy my chats';

  @override
  String get devicesHistoryCopyHint => 'Your messages, with photos, videos and voice notes from the last 30 days.';

  @override
  String get devicesHistoryNone => 'Contacts and groups only';

  @override
  String get devicesHistoryNoneHint => 'They come over without any messages.';

  @override
  String get devicesSkipMedia => 'Skip photos and videos';

  @override
  String get devicesSkipMediaHint => 'Only the text comes over. Quicker, and less to keep on the device.';

  @override
  String get devicesHiddenStay => 'Hidden chats and the decoy stay on this phone.';

  @override
  String get devicesHiddenStayDesk => 'Hidden chats and the decoy stay on this computer.';

  @override
  String get devicesScanCode => 'Scan the code';

  @override
  String get devicesLinkReaching => 'Reaching the device';

  @override
  String get devicesLinkReachingLine => 'Keep Kryfo open on both. Over Tor this can take a minute.';

  @override
  String get devicesLinkCompare => 'Do the numbers match?';

  @override
  String get devicesLinkCompareLine => 'The new device shows six numbers too. Link it only if they are the same.';

  @override
  String get devicesLinkMatch => 'They match';

  @override
  String get devicesLinkNoMatch => 'They don\'t match';

  @override
  String get devicesLinkLinking => 'Linking';

  @override
  String get devicesLinkLinkingLine => 'Setting up the new device. Keep both open.';

  @override
  String get devicesLinkDone => 'Device linked';

  @override
  String get devicesLinkDoneLine => 'It shows in Linked devices, where you can rename or remove it.';

  @override
  String get devicesLinkUnreached => 'Couldn\'t reach the device';

  @override
  String get devicesLinkUnreachedLine => 'Check that Kryfo is open on the new device and shows its code, then try again.';

  @override
  String get devicesLinkStopped => 'Nothing was linked';

  @override
  String get devicesLinkStoppedLine => 'The numbers have to match. Start again with a new code.';

  @override
  String get devicesLinkInterruptedLine => 'Something interrupted the link. Start again with a new code.';

  @override
  String get devicesLinkAlreadyLine => 'This computer is linked already. Remove it in Linked devices, then link it again.';

  @override
  String get scanLinkTitle => 'Scan the device\'s code';

  @override
  String get scanLinkPoint => 'Point at the code on the new device';

  @override
  String get scanLinkNotOne => 'That\'s not a link code';

  @override
  String get onboardingLinkToMyPhone => 'Link to my phone';

  @override
  String get joinTitle => 'Link to your phone';

  @override
  String get joinStep1 => 'Open Kryfo on your phone.';

  @override
  String get joinStep2 => 'Go to Settings, then Linked devices, then Link a device.';

  @override
  String get joinStep3 => 'Scan this code with your phone.';

  @override
  String get joinWaiting => 'Waiting for your phone';

  @override
  String get joinPreparing => 'Getting your code ready';

  @override
  String get joinPreparingLine => 'Kryfo is connecting. Your code shows as soon as this computer is online.';

  @override
  String get joinPreparingSlow => 'The first start can take a minute or two while Tor connects.';

  @override
  String get homeLinkedChatsComing => 'Your chats are still coming from your phone.';

  @override
  String get joinCodeLife => 'The code works for ten minutes.';

  @override
  String get joinCompareLine => 'Your phone shows six numbers too. Go on only if they are the same.';

  @override
  String get joinLinking => 'Linking to your phone';

  @override
  String get joinLinkingLine => 'Keep Kryfo open on your phone until this is done.';

  @override
  String get joinDone => 'Linked to your phone';

  @override
  String get joinDoneLine => 'New messages reach this device too. Your account\'s key number:';

  @override
  String get joinOpen => 'Open Kryfo';

  @override
  String get joinUnreached => 'Couldn\'t reach your phone';

  @override
  String get joinUnreachedLine => 'Check that your phone is online with Kryfo open, then try a new code.';

  @override
  String get devicesNewNotice => 'New device linked';

  @override
  String devicesNewNoticeLine(Object name, Object date) {
    return '$name was linked to your account on $date. Open Linked devices to see it.';
  }

  @override
  String get devicesNewNoticeMany => 'New devices linked';

  @override
  String devicesNewNoticeManyLine(Object names) {
    return '$names were linked to your account. Open Linked devices to see them.';
  }

  @override
  String get devicesNewNoticeOpen => 'Open';

  @override
  String get settingsLinkedToLine => 'Linked to your phone. Backups and invites stay on the phone.';

  @override
  String get devicesYourPhone => 'Your phone';

  @override
  String get desktopLockTitle => 'Kryfo is locked';

  @override
  String get desktopLockBody => 'Type the passphrase for this computer.';

  @override
  String get desktopLockNewTitle => 'Lock Kryfo on this computer';

  @override
  String get desktopLockNewBody => 'Kryfo asks for this passphrase every time it starts. It locks your messages, photos, voice notes, files, contacts and keys on this computer.';

  @override
  String get desktopLockHonest => 'Someone who copies Kryfo\'s folder can try passphrases on their own computer, as fast as it allows. Four or more random words hold up. A short passphrase does not.';

  @override
  String get desktopLockForgot => 'Without the passphrase none of your messages, files or keys here can be opened, not even by us.';

  @override
  String get desktopLockField => 'Passphrase';

  @override
  String get desktopLockRepeat => 'The same passphrase again';

  @override
  String get desktopLockSet => 'Lock with this passphrase';

  @override
  String get desktopLockOpen => 'Open Kryfo';

  @override
  String desktopLockShort(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'At least $countString characters';
  }

  @override
  String get desktopLockMismatch => 'The two passphrases are not the same';

  @override
  String get desktopLockWrong => 'That is not the passphrase';

  @override
  String get desktopLockFailed => 'Kryfo could not open its lock here. Try starting it again.';

  @override
  String get desktopTrayQuit => 'Quit Kryfo';

  @override
  String get desktopTrayTip => 'Kryfo is running and receiving messages';

  @override
  String get desktopTrayLockedTip => 'Open Kryfo to start receiving messages';

  @override
  String get desktopTrayStillRunning => 'Kryfo is still running in the tray. Quit from the tray icon.';

  @override
  String get desktopRunSection => 'On this computer';

  @override
  String get desktopTrayHint => 'Messages keep arriving with the window closed.';

  @override
  String get desktopTrayOffLine => 'Closing the window quits Kryfo.\nMessages arrive when you open it again.';

  @override
  String get desktopTrayNoneLine => 'This desktop has no tray icon.\nClosing the window quits Kryfo.';

  @override
  String get desktopStartRow => 'Start with my computer';

  @override
  String get desktopStartHint => 'Kryfo starts in the tray when you sign in to this computer.';

  @override
  String get desktopStartRefused => 'This computer didn\'t let Kryfo start with it.\nKryfo opens when you start it yourself.';

  @override
  String get desktopStartHeldOff => 'Windows has Kryfo off in its startup apps.\nTurn it on in Windows Settings, Apps, Startup.';

  @override
  String get desktopMicBlocked => 'Kryfo can record once Windows lets desktop apps use the microphone, in Settings, Privacy and security, Microphone.';

  @override
  String get desktopMicNone => 'Connect a microphone to record a voice note.';

  @override
  String get desktopNoCamera => 'Kryfo cannot use a camera on this computer yet. Use the link or the code instead.';

  @override
  String get desktopAlreadyOpen => 'Kryfo is already open on this computer.';

  @override
  String get desktopFolderNotYours => 'Kryfo\'s folder belongs to another account on this computer, so Kryfo will not open it.';

  @override
  String get desktopFolderNotPrivate => 'Kryfo could not make its folder private to you, so it will not open.';

  @override
  String get desktopLockOtherVersion => 'This lock was made by another version of Kryfo, which this one cannot read.';

  @override
  String get desktopNoMemoryFolder => 'Kryfo needs a private folder in memory while it runs, and this computer offers none, so it will not open.';

  @override
  String get inviteNotYet => 'This invite isn\'t valid yet. Check the time on your phone.';

  @override
  String get inviteNotYetDesk => 'This invite isn\'t valid yet. Check the time on your computer.';

  @override
  String get inviteExpired => 'This invite has expired. Ask for a new one.';

  @override
  String get inviteDamaged => 'This invite is damaged. Ask for a new one.';

  @override
  String get helloSent => 'Request sent. They\'ll see it when they\'re online.';

  @override
  String get inviteNeeds06 => 'Needs Kryfo 0.6 or newer.';

  @override
  String get helloSentOld => 'Request sent. If they use an older Kryfo, they\'ll need to update first.';

  @override
  String get modesPickHow => 'Pick how your messages travel. You can change it any time.';

  @override
  String get modesPrivate => 'Private';

  @override
  String get modesPrivateTag => 'Tor · bridges when needed';

  @override
  String get modesPrivateLine => 'Nobody learns your IP address or who you are, not even our servers. Finds a way around blocks by itself.';

  @override
  String get modesDefault => 'Default';

  @override
  String get modesFastTag => 'Straight to our servers';

  @override
  String get modesFastLine => 'Skips Tor, so messages arrive quicker and use less battery. Our servers see your IP address only while you\'re connected, and never log or keep it. Your contacts never see it. Your network can see that you connect to Kryfo.';

  @override
  String get modesFastConnected => 'Fast · connected';

  @override
  String get modesFastConnecting => 'Fast · connecting';

  @override
  String get modesFastDown => 'Fast · our servers aren\'t answering';

  @override
  String get modesBackupReady => 'A backup is always ready, so you stay connected even if one goes down.';

  @override
  String get modesDetails => 'Details';

  @override
  String get modesBothLine => 'Both keep every message end-to-end encrypted. Only who can see your IP address changes.';

  @override
  String get modesConnectionBridges => 'Connection and bridges';

  @override
  String get modesWhatServersSee => 'What our servers can see';

  @override
  String get serversTitle => 'Fast servers';

  @override
  String get serversLine => 'Every message goes to both servers at once. Whichever answers first carries it, and the other takes over if one stops.';

  @override
  String get serversOne => 'Server 1';

  @override
  String get serversTwo => 'Server 2 · second provider';

  @override
  String get serversConnected => 'Connected';

  @override
  String get serversConnecting => 'Connecting';

  @override
  String get serversNotAnswering => 'Not answering';

  @override
  String serversMs(int ms) {
    return '$ms ms';
  }

  @override
  String get serversQuicker => 'Quicker';

  @override
  String get serversBackups => 'Public relays';

  @override
  String get serversBackupsLine => 'Used while Server 1 is down, and only through Tor, so they never see your IP address.';

  @override
  String get serversStandingBy => 'Standing by';

  @override
  String get serversInUse => 'In use';

  @override
  String get homeMergedTitle => 'Relay and Fast are one now';

  @override
  String get homeMergedLine => 'You\'re on Fast. A backup server is always ready, so you stay connected even if one goes down. Our servers see your IP address, never what you say.';

  @override
  String get homeMergedGotIt => 'Got it';

  @override
  String get homeMergedUsePrivate => 'Use Private instead';

  @override
  String get homeOursDownTitle => 'Our servers aren\'t answering';

  @override
  String get homeOursDownLine => 'After a few minutes, when Tor gets through, messages also go through public relays, and back through our servers as soon as one answers.';

  @override
  String get homeUsePrivate => 'Use Private';

  @override
  String get homeSwitchedToPrivate => 'Switched to Private';

  @override
  String get homeUseFast => 'Use Fast';

  @override
  String get homeSwitchedToFastRoute => 'Switched to Fast';

  @override
  String get bridgesBridgeFirstFastSeen => 'Let Kryfo find a bridge that gets through. Fast works too, but this network can see you connect to Kryfo.';

  @override
  String get appServersNotAnswering => 'Servers not answering';

  @override
  String get settingsPrivateTor => 'Private · Tor';

  @override
  String get seenOurServers => 'Our servers';

  @override
  String get seenOurServersCould => 'Our servers could';

  @override
  String get seenIpWhy => 'On Private everything leaves through Tor and our servers see an exit node, never you. On Fast the connection goes straight to our two servers: they see your IP address while you\'re connected and keep no record of it. While the first one is down, Fast also uses public relays, only through Tor.';

  @override
  String get chatAlbumItDisappearsWithNo => 'Deleted for everyone.';

  @override
  String get groupChatAlbumItDisappearsWithNo => 'Deleted for everyone.';

  @override
  String get homeInviteSomeone => 'Invite a friend to Kryfo';

  @override
  String get onboardingInviteHeadline => 'Now, *invite someone*.';

  @override
  String get onboardingInviteLead => 'Send a link in any messenger.\nIt opens Kryfo, or shows where to get it.';

  @override
  String get onboardingInviteSomeone => 'Invite someone →';

  @override
  String get onboardingInviteGettingReady => 'Getting your link ready…';

  @override
  String inviteShareText(Object myId, Object link, Object download) {
    return 'Add me on Kryfo. My name there is $myId\n\nTap to add me:\n$link\n\nNo Kryfo yet? Get it here:\n$download\n\nKryfo is a private messenger. No phone number, no email.';
  }

  @override
  String get inviteNotReady => 'Your link is almost ready. Try again in a moment.';

  @override
  String get photoCropTitle => 'Move and scale';

  @override
  String get photoCropUse => 'Use photo';

  @override
  String get photoCropLabel => 'Your photo in the circle. Pinch to zoom, drag to move';

  @override
  String get photoCouldNotUse => 'Try another photo. This one could not be read.';

  @override
  String get photoTake => 'Take a photo';

  @override
  String get photoChoose => 'Choose from gallery';

  @override
  String get photoPickFace => 'Pick a face';

  @override
  String get photoView => 'View photo';

  @override
  String get photoRemove => 'Remove photo';

  @override
  String get photoYourPhoto => 'Your photo';

  @override
  String get photoYourPhotoLine => 'Only your contacts see it, end to end encrypted.';

  @override
  String get photoSetTheirs => 'Set a photo';

  @override
  String get photoChangeTheirs => 'Change photo';

  @override
  String get photoOnlyHere => 'Only on this phone';

  @override
  String get photoOnlyHereDesk => 'Only on this computer';

  @override
  String photoForThem(Object name) {
    return 'A photo for $name';
  }

  @override
  String get photoOnlyHereLine => 'Only you see it. It stays on this phone.';

  @override
  String get photoOnlyHereLineDesk => 'Only you see it. It stays on this computer.';

  @override
  String photoOf(Object name) {
    return 'Photo of $name';
  }

  @override
  String get groupPhotoTitle => 'Group photo';

  @override
  String get groupPhotoLine => 'Everyone in the group sees it, end to end encrypted.';

  @override
  String get historyChatStaysShots => 'This chat stays on your phone because screenshots are blocked in it.';

  @override
  String chatDeviceOlderKryfo(String name) {
    return '$name uses an older Kryfo. Reply from your phone until they update.';
  }

  @override
  String chatDeviceNotYet(String name) {
    return '$name can\'t get messages from this computer yet. Reply from your phone.';
  }

  @override
  String chatDeviceWaitingForApp(String name) {
    return 'Waiting for $name\'s app to see this computer. Reply from your phone for now.';
  }

  @override
  String chatDeviceQuietAWhile(String name) {
    return '$name hasn\'t written in a while. Reply from your phone for now.';
  }

  @override
  String get linkedClearHereOnly => 'Every message here is erased from this computer only. Your phone keeps them.';

  @override
  String get linkedDeleteHereOnly => 'Every message and the contact go from this computer only. Your phone keeps the chat.';

  @override
  String get linkedBlockHereOnly => 'Their messages stop arriving on this computer. They are not told. Block them on your phone to stop them there too.';

  @override
  String get historyCopyTitle => 'Chat history';

  @override
  String get historyCopyMaking => 'Getting your chats ready';

  @override
  String get historyCopyMakingLine => 'Your phone gathers what to copy. It starts in a moment.';

  @override
  String get historyCopyGoing => 'Copying your chats';

  @override
  String get historyCopyGoingLine => 'Keep both devices online until it\'s done.';

  @override
  String historyCopySize(Object size) {
    return '$size in all';
  }

  @override
  String get historyCopyWaiting => 'Waiting for the other device';

  @override
  String get historyCopyWaitingLine => 'The copy goes on by itself when both devices are online.';

  @override
  String get historyCopyPaused => 'The copy takes a short break';

  @override
  String get historyCopyPausedLine => 'It goes on in a minute.';

  @override
  String get historyCopyWhole => 'Every message and file came over';

  @override
  String get historyCopyWholeLine => 'Nothing is missing.';

  @override
  String get historyCopyRows => 'Your contacts and groups came over';

  @override
  String get historyCopyRowsLine => 'They came without any messages. New messages show on the device from now on.';

  @override
  String get historyCopyGaps => 'Most of your chats came over';

  @override
  String get historyCopyGapsLine => 'These chats have less on the new device than on your phone.';

  @override
  String historyCopyGapMessages(Object got, Object want) {
    return 'Messages: $got of $want';
  }

  @override
  String historyCopyGapFiles(Object got, Object want) {
    return 'Files: $got of $want';
  }

  @override
  String historyCopyLeft(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString items stayed on your phone',
      one: '1 item stayed on your phone',
    );
    return '$_temp0';
  }

  @override
  String get historyCopyLeftWhy => 'Too big or unreadable to copy.';

  @override
  String historyCopyLeftChats(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString chats stayed on your phone',
      one: '1 chat stayed on your phone',
    );
    return '$_temp0';
  }

  @override
  String get historyCopyEnded => 'The copy stopped';

  @override
  String get historyCopyEndedLine => 'Nothing more comes over. Link the device again for a fresh copy.';

  @override
  String get historyCopyFailed => 'The copy couldn\'t finish';

  @override
  String get historyCopyFailedLine => 'Link the device again for a fresh copy.';

  @override
  String get historyCopyStays => 'Stayed on your phone';

  @override
  String get historyCopySee => 'See the copy';

  @override
  String a11yPinDigits(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString digits',
      one: '1 digit',
      zero: 'No digits',
    );
    return '$_temp0';
  }

  @override
  String a11yPassChars(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString characters',
      one: '1 character',
      zero: 'No characters',
    );
    return '$_temp0';
  }

  @override
  String get a11yBackupProgress => 'Backup progress';

  @override
  String get a11yRestoreProgress => 'Restore progress';

  @override
  String get a11yExportProgress => 'Export progress';

  @override
  String get a11yLockFileProgress => 'Locking progress';

  @override
  String get a11yCleanProgress => 'Cleaning progress';

  @override
  String get a11yMessageActions => 'Message actions';

  @override
  String get a11yRecordVoiceNote => 'Record a voice note';

  @override
  String get a11yRecording => 'Recording';

  @override
  String a11yPhotoOn(String date) {
    return 'Photo, $date';
  }

  @override
  String a11yPhotoFrom(String name, String date) {
    return 'Photo from $name, $date';
  }

  @override
  String a11yVideoOn(String date) {
    return 'Video, $date';
  }

  @override
  String a11yVideoFrom(String name, String date) {
    return 'Video from $name, $date';
  }

  @override
  String a11yNewMessages(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString new messages',
      one: 'New message',
    );
    return '$_temp0';
  }

  @override
  String get wideSelectChat => 'Select a chat';

  @override
  String get wideSelectChatLine => 'Pick a chat from the list to start writing.';

  @override
  String get wideListWidth => 'Chat list width';

  @override
  String transferDoneOf(String done, String total) {
    return '$done of $total';
  }

  @override
  String transferDoneLeft(String done, String left) {
    return '$done · $left';
  }

  @override
  String get transferLeftSoon => 'less than a minute left';

  @override
  String transferLeftMinutes(String n) {
    return 'about $n min left';
  }

  @override
  String transferLeftHours(String n) {
    return 'about $n h left';
  }

  @override
  String transferSending(String detail) {
    return 'Sending · $detail';
  }

  @override
  String transferReceiving(String detail) {
    return 'Receiving · $detail';
  }

  @override
  String transferBoth(String detail) {
    return 'Sending and receiving · $detail';
  }

  @override
  String get transferPause => 'Pause';

  @override
  String get transferPauseDownload => 'Pause the download';

  @override
  String get transferDownload => 'Download';

  @override
  String get transferResume => 'Resume';

  @override
  String get transferOnWifi => 'Downloads on Wi-Fi';

  @override
  String transferPausedAt(String detail) {
    return 'Paused · $detail';
  }

  @override
  String transferWaitsWifiAt(String detail) {
    return 'Waiting for Wi-Fi · $detail';
  }

  @override
  String get transferTapToDownload => 'Tap to get it';

  @override
  String transferSizeLine(String size, String state) {
    return '$size · $state';
  }

  @override
  String get transferNoteTitle => 'File transfer';

  @override
  String get transferChannel => 'File transfers';

  @override
  String get transferChannelLine => 'Shows while files send or download. It never names a chat or a file.';

  @override
  String get autoGetTitle => 'Automatic download';

  @override
  String get autoGetLine => 'Files come without a tap as set here. One that waits stays on the file server for you, a week at most.';

  @override
  String get autoGetPhotos => 'Photos';

  @override
  String get autoGetVideos => 'Videos';

  @override
  String get autoGetFiles => 'Files';

  @override
  String get autoGetAlways => 'On Wi-Fi and mobile data';

  @override
  String get autoGetWifi => 'On Wi-Fi only';

  @override
  String get autoGetNever => 'Never, I tap to download';

  @override
  String get autoGetVoice => 'Voice notes always download.';

  @override
  String get settingsFiles => 'Files';

  @override
  String get desktopLockAccountBody => 'Everything Kryfo keeps on this computer is encrypted. It opens with your computer account.';

  @override
  String get desktopLockAddPassphrase => 'Add a passphrase';

  @override
  String get desktopLockWithoutPassphrase => 'Without it, anyone using your computer account can open Kryfo.';

  @override
  String get desktopLockKeyringRefused => 'Kryfo could not keep its key in this computer\'s keyring. Add a passphrase instead.';

  @override
  String get desktopKeyMissing => 'This computer account does not have the key to Kryfo\'s data. A Kryfo backup brings everything back. If you moved Kryfo\'s folder, add a passphrase on the computer account it came from, then copy it again.';

  @override
  String get desktopKeyUnreachable => 'Kryfo cannot reach its key on this computer right now. Unlock your keyring if your computer asks, then try again.';

  @override
  String get desktopPassRow => 'Passphrase on this computer';

  @override
  String get desktopPassWindowsAccount => 'Locked by your Windows account';

  @override
  String get desktopPassKeyring => 'Locked by your keyring';

  @override
  String get desktopPassOffBody => 'Kryfo opens with your computer account.';

  @override
  String get desktopPassOnBody => 'Kryfo asks for this passphrase every time it starts.';

  @override
  String get desktopPassChange => 'Change the passphrase';

  @override
  String get desktopPassRemove => 'Remove the passphrase';

  @override
  String get desktopPassCurrent => 'Current passphrase';

  @override
  String get desktopPassNew => 'New passphrase';

  @override
  String get desktopPassStays => 'This computer has no keyring Kryfo can use, so the passphrase stays.';

  @override
  String get desktopPassAdded => 'Passphrase added';

  @override
  String get desktopPassRemoved => 'Passphrase removed';

  @override
  String get desktopPassChanged => 'Passphrase changed';

  @override
  String get desktopPassRemoveBody => 'Type your passphrase to remove it. Kryfo then opens with your computer account.';

  @override
  String get desktopKeyUnreachableWindows => 'Kryfo cannot reach its key in this computer\'s security chip right now. Try again in a moment.';

  @override
  String get desktopLockAccountRefused => 'Kryfo could not keep its key with your Windows account. Add a passphrase instead.';

  @override
  String get desktopPassStaysWindows => 'Kryfo could not keep its key with your Windows account, so the passphrase stays.';

  @override
  String get desktopBackupCardTitle => 'Make a backup now and then';

  @override
  String get desktopBackupCardLine => 'In case anything happens, a backup brings everything back.';

  @override
  String get desktopBackupHint => 'Brings everything back if this computer is ever reset.';

  @override
  String chatHealRestored(Object name) {
    return '$name set up Kryfo again';
  }

  @override
  String chatHealNewSession(Object name) {
    return '$name\'s device started a new secure session';
  }

  @override
  String chatHealHeldLine(Object name) {
    return 'You verified $name before. Nothing is sent until you check the number or keep chatting. Their messages still arrive.';
  }

  @override
  String get chatKeepChatting => 'Keep chatting';

  @override
  String chatNeedsUpdateToChat(Object name) {
    return '$name needs to update Kryfo to keep chatting';
  }

  @override
  String get restoreOlderTitle => 'Some chats will pause';

  @override
  String restoreOlderOne(Object name) {
    return '$name uses an older Kryfo. Your chat with them will pause until they update.';
  }

  @override
  String restoreOlderTwo(Object first, Object second) {
    return '$first and $second use an older Kryfo. Your chats with them will pause until they update.';
  }

  @override
  String restoreOlderMany(Object first, Object second, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count others',
      one: '1 other',
    );
    return '$first, $second and $_temp0 use an older Kryfo. Your chats with them will pause until they update.';
  }

  @override
  String settingsVersionAlpha(String version) {
    return '$version · alpha';
  }

  @override
  String get settingsDeskInTray => 'Running in the tray';

  @override
  String get settingsDeskWhileOpen => 'While Kryfo is open';

  @override
  String get onboardingDeskRunTitle => 'Kryfo keeps *running*.';

  @override
  String get onboardingDeskRunLead => 'Close the window and Kryfo waits in the tray.\nMessages keep arriving.\nYou can change both in Settings, Notifications.';

  @override
  String get savedLongPressAnyMessageDesk => 'Right-click any message and choose save to keep it here.';

  @override
  String get chatFailedTapToRetryDesk => 'Failed · click to retry';

  @override
  String get groupChatTapToRetryDesk => '! Click to retry';

  @override
  String get chatDropHereToSend => 'Drop here to send';

  @override
  String get chatDropHereToAdd => 'Drop here to add';

  @override
  String trayRemove(String name) {
    return 'Remove $name';
  }

  @override
  String trayReadyToSend(Object count) {
    return 'Ready to send: $count';
  }

  @override
  String get trayPastedPicture => 'Pasted picture';

  @override
  String get voiceSeeTranscription => 'See transcription';

  @override
  String get voiceTranscribing => 'Transcribing…';

  @override
  String get voiceHideTranscription => 'Hide';

  @override
  String get voiceShowOriginalOnly => 'Show original only';

  @override
  String get voiceCouldNotTranscribe => 'Couldn\'t make out the words';

  @override
  String get voiceNoSpeech => 'No speech in this message';

  @override
  String get voiceTxNoMemory => 'Not enough free memory right now';

  @override
  String get voiceTranscriptLabel => 'Transcription';

  @override
  String get voiceSettingsTitle => 'Voice transcription';

  @override
  String get voiceOnRow => 'Transcribe voice messages';

  @override
  String get voiceOnHint => 'Offered under every voice message';

  @override
  String get voiceOffDeletes => 'Turning this off deletes saved transcripts.';

  @override
  String get voiceModelTitle => 'Speech model';

  @override
  String voiceModelLine(Object size) {
    return 'One download of about $size, for every language.';
  }

  @override
  String get voiceModelPrivacy => 'Downloaded over Tor and kept on this phone. Your voice messages never leave it.';

  @override
  String get voiceModelPrivacyDesk => 'Downloaded over Tor and kept on this computer. Your voice messages never leave it.';

  @override
  String get voiceModelFailNoTor => 'Tor isn\'t connected yet. The model downloads over Tor only, so try again once it is.';

  @override
  String get voiceModelRemoveTitle => 'Remove the speech model?';

  @override
  String get voiceModelRemoveLine => 'Transcripts already made stay. New ones need the model again.';

  @override
  String get voiceKeptNote => 'Transcripts are kept with their chat, encrypted on this phone, and deleted with it.';

  @override
  String get voiceKeptNoteDesk => 'Transcripts are kept with their chat, encrypted on this computer, and deleted with it.';

  @override
  String get voiceNotNow => 'Not now';

  @override
  String get linkCheckWaitLine => 'Sending waits until this computer is confirmed as linked.';

  @override
  String get unlinkedTitle => 'This device is unlinked';

  @override
  String get unlinkedRemovedLine => 'Your phone removed it from your account, so Kryfo erased everything it kept here.';

  @override
  String get unlinkedUnusedLine => 'It wasn\'t opened for 30 days, so Kryfo erased everything it kept here.';

  @override
  String get unlinkedSilentLine => 'It heard nothing from your phone for 30 days, so Kryfo erased everything it kept here.';

  @override
  String get unlinkedClockLine => 'Its clock was set back, so Kryfo erased everything it kept here to keep your chats safe.';

  @override
  String get unlinkedBrokenLine => 'Kryfo couldn\'t tell when it was last opened, so it erased everything it kept here to keep your chats safe.';

  @override
  String get unlinkedSelfLine => 'You unlinked it, so Kryfo erased everything it kept here.';

  @override
  String get unlinkedAgainLine => 'Your phone keeps your chats. To use Kryfo here again, link this device to your phone.';

  @override
  String get unlinkedClose => 'Close Kryfo';

  @override
  String get devicesLeave => 'Unlink this device';

  @override
  String get devicesLeaveTitle => 'Unlink this device?';

  @override
  String get devicesLeaveLine => 'Kryfo tells your phone and erases everything it keeps here. Your phone keeps your chats.';

  @override
  String get devicesLeaveYes => 'Unlink and erase';

  @override
  String get devicesGoneNotice => 'Device removed';

  @override
  String devicesGoneRemovedLine(Object name, Object date) {
    return '$name was removed from your account on $date.';
  }

  @override
  String devicesGoneUnusedLine(Object name, Object date) {
    return '$name wasn\'t used for 30 days, so it was removed from your account on $date.';
  }

  @override
  String devicesGoneItselfLine(Object name, Object date) {
    return '$name unlinked itself on $date and erased what it kept.';
  }

  @override
  String get devicesChangedNotice => 'Your devices changed';

  @override
  String get devicesChangedLine => 'Open Linked devices to see what changed.';

  @override
  String get devicesUnknownNotice => 'Device linked elsewhere';

  @override
  String get devicesUnknownLine => 'Another copy of Kryfo linked a device to your account. This phone took it off your list.';

  @override
  String get albumPrevious => 'Previous';

  @override
  String get albumNext => 'Next';

  @override
  String get notesHoldHintDesk => 'Right-click a note to copy or delete it.';

  @override
  String get pinsNothingPinnedHereYetDesk => 'Nothing pinned here yet. Right-click a message and choose Pin, and it waits here for everyone in the chat.';

  @override
  String get chatGalleryDesk => 'Pictures';

  @override
  String get groupChatGalleryDesk => 'Pictures';

  @override
  String get photoChooseDesk => 'Choose a picture file';

  @override
  String get wallpaperFromYourPhotosDesk => 'From a picture file';

  @override
  String get notificationsSoundAndVibrationDesk => 'Sound';

  @override
  String get notificationsDeskSound => 'Notification sound';

  @override
  String get notificationsDeskSoundKryfo => 'Kryfo sounds';

  @override
  String get notificationsDeskSoundSystem => 'System sound';

  @override
  String get notificationsPlaySoundHint => 'With each notification on this computer';

  @override
  String bridgesShareBridgeN(String n) {
    return 'Share bridge $n';
  }

  @override
  String get bridgesShareThisBridge => 'Share this bridge';

  @override
  String get bridgesShareItPrivately => 'Share it privately, with people you trust. A bridge kept off public pages keeps working for longer.';

  @override
  String get bridgesCopyBridge => 'Copy bridge';

  @override
  String get bridgesBridgeCopied => 'Bridge copied';

  @override
  String get bridgesSendBridgeTo => 'Send the bridge to';

  @override
  String get linkedAddOnPhone => 'Add people on your phone. They show up here too.';

  @override
  String get linkedGroupOnPhone => 'Create groups on your phone. They show up here too.';

  @override
  String get linkedLinkOnPhone => 'Open this link on your phone.';

  @override
  String get linkedDoOnPhone => 'Do this on your phone.';

  @override
  String get linkedAskSent => 'Sent to your phone. They show up here once it adds them.';

  @override
  String linkedAskAdded(String name) {
    return '$name is in your contacts now.';
  }

  @override
  String get linkedGroupAskSent => 'Sent to your phone. The group shows up here once your phone makes it.';

  @override
  String get linkedChangeAskSent => 'Sent to your phone. The change shows up here once your phone makes it.';

  @override
  String linkedGroupMade(String name) {
    return '$name is in your groups now.';
  }

  @override
  String get linkedRemoveOnPhone => 'Remove people on your phone.';

  @override
  String get groupMadeFromComputer => 'Made from your computer.';

  @override
  String groupMadeFromNamed(String name) {
    return 'Made from $name.';
  }

  @override
  String get tipsTitle => 'Support Kryfo';

  @override
  String get tipsHeadline => 'Keep Kryfo *free for everyone*';

  @override
  String get tipsLine => 'No ads, no investors, no accounts. A tip helps pay for the servers and the work on Kryfo.';

  @override
  String get tipsLeave => 'Leave a tip';

  @override
  String get tipsYours => 'Yours';

  @override
  String get tipsAsking => 'Asking Google Play for the prices';

  @override
  String get tipsBadgeOnly => 'A tip gives you a supporter badge and nothing else. Everything in Kryfo stays free for everyone, with or without one.';

  @override
  String get tipsThroughPlay => 'Payment goes through Google Play. We never see your card details or your name.';

  @override
  String get tipsBadgeStays => 'The badge lives on this phone. In Me you choose whether it shows and whether your contacts see it.';

  @override
  String get tipsRestore => 'Restore my badge';

  @override
  String get tipsRestoreLine => 'Tipped before? Your badge comes back on any phone signed in to the same Google account.';

  @override
  String tipsRestored(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'Your supporter badge is back',
        'patron': 'Your patron badge is back',
        'guardian': 'Your guardian badge is back',
        'other': 'Your supporter badge is back',
      },
    );
    return '$_temp0';
  }

  @override
  String get tipsNothingToRestore => 'No tip on this Google account yet';

  @override
  String get tipsUnavailable => 'Tips go through Google Play. They show here once Google Play works on this phone.';

  @override
  String get tipsSoon => 'Tips open here soon.';

  @override
  String get tipsPending => 'Google Play is still finishing your payment. Your badge comes as soon as it goes through.';

  @override
  String get tipsFailed => 'Google Play did not finish the payment. Try again in a moment.';

  @override
  String get tipsThanks => 'Thank you';

  @override
  String tipsGranted(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'You now have the supporter badge. It unlocks nothing else: everything in Kryfo stays free for everyone.',
        'patron': 'You now have the patron badge. It unlocks nothing else: everything in Kryfo stays free for everyone.',
        'guardian': 'You now have the guardian badge. It unlocks nothing else: everything in Kryfo stays free for everyone.',
        'other': 'You now have the supporter badge. It unlocks nothing else: everything in Kryfo stays free for everyone.',
      },
    );
    return '$_temp0';
  }

  @override
  String tipsKept(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'Thank you for the tip. You keep your supporter badge, the higher one.',
        'patron': 'Thank you for the tip. You keep your patron badge, the higher one.',
        'guardian': 'Thank you for the tip. You keep your guardian badge, the higher one.',
        'other': 'Thank you for the tip. You keep your supporter badge, the higher one.',
      },
    );
    return '$_temp0';
  }

  @override
  String get tipsProfileCard => 'Leave a tip to keep Kryfo independent';

  @override
  String chatDeviceLinked(Object name) {
    return '$name linked a new device';
  }

  @override
  String chatDeviceRemoved(Object name) {
    return '$name removed a device';
  }

  @override
  String chatDeviceListUnchecked(Object name) {
    return '$name\'s device list could not be checked';
  }

  @override
  String get notesDropToKeep => 'Drop here to keep it';

  @override
  String get notesKeepAnything => 'Keep words, photos and files here. They show on all your devices.';

  @override
  String get notesGoneEverywhere => 'It goes from all your devices, for good.';

  @override
  String get notesDeleteAllEverywhere => 'Every note goes from all your devices, for good.';

  @override
  String get notesDeleteAllHereOnly => 'Every note goes from this device only. Your phone keeps them.';

  @override
  String get notesAddItem => 'Add a photo or a file';

  @override
  String get notesVoiceNotKept => 'Your voice note was not kept';

  @override
  String get handleOlderKryfo => 'They use an older Kryfo. Ask them to update, then add them.';

  @override
  String groupMemberNeedsUpdate(Object name) {
    return '$name uses an older Kryfo. They\'ll need to update to get messages here.';
  }

  @override
  String get groupMembersNeedUpdate => 'Some members use an older Kryfo. They\'ll need to update to get messages here.';

  @override
  String get onboardingAlwaysOnNotice => 'Android needs one silent notification that stays, so messages arrive when Kryfo is closed.';

  @override
  String get toolsSendToAChat => 'Send to a chat';

  @override
  String get toolsOneFileAtATime => 'One file at a time';

  @override
  String get toolsLockThisFile => 'Lock this file';

  @override
  String get toolsLockThisFileLine => 'Kryfo can lock it with a password, so only someone who knows it can open it.';

  @override
  String get toolsDropHere => 'Drop a file here to open it in a tool';

  @override
  String get toolsCopyPicture => 'Copy picture';

  @override
  String get toolsPictureCopied => 'Picture copied';

  @override
  String get toolsCouldNotCopy => 'Could not copy the picture';

  @override
  String get cleanNotYetHere => 'This picture can\'t be cleaned here yet';

  @override
  String get cleanNotYetHereLine => 'A coming update cleans pictures like this one on a computer. Your picture is just as it was.';

  @override
  String get deskLinkRowHint => 'Use the Kryfo on your phone here';

  @override
  String get deskLinkHead => 'Use your phone\'s Kryfo here';

  @override
  String get deskLinkLine => 'This computer then shows the chats and contacts on your phone and sends as you.';

  @override
  String get deskLinkGoesTitle => 'First, this computer is erased';

  @override
  String get deskLinkGoesLine => 'Its own identity, its chats and its contacts on this computer are removed. Hidden chats, the decoy and Note to self go too. Files you saved to your own folders stay.';

  @override
  String get deskLinkBackupRow => 'Back up first';

  @override
  String get deskLinkBackupHint => 'Keeps this computer\'s chats in a file, under a passphrase of 12 characters or more';

  @override
  String get deskLinkConfirmLine => 'This computer\'s identity and chats are erased. Then Kryfo opens again with the code to scan.';

  @override
  String get deskLinkConfirmYes => 'Erase and link';

  @override
  String get deskLinkReplace => 'Replace this computer\'s identity';

  @override
  String get deskLinkErasing => 'Erasing this computer';

  @override
  String get deskLinkErasingLine => 'Kryfo opens again in a moment with the code to scan.';

  @override
  String get deskLinkNotStarted => 'Couldn\'t start the link. Try again later.';

  @override
  String get settingsLinkedToYourPhone => 'Linked to your phone';

  @override
  String get settingsLinkedPhoneHint => 'Backups and invites stay on the phone';

  @override
  String get settingsUnlinkComputer => 'Unlink this computer';

  @override
  String get settingsUnlinkComputerTitle => 'Unlink this computer?';

  @override
  String get settingsUnlinkComputerLine => 'The chats on this computer are removed. Your phone keeps everything.';

  @override
  String get metaReaderColourProfileName => 'colour profile name';

  @override
  String get cleanPixelMarksStay => 'Marks hidden in the pixels themselves, like the watermarks image generators hide there, and anything you can see in the picture stay as they are.';

  @override
  String translateOfferDownload(Object language, Object size) {
    return 'Download $language ($size)?';
  }

  @override
  String translateLineDownloading(Object language) {
    return 'Downloading $language…';
  }

  @override
  String translateLineWaitsWifi(Object language) {
    return 'Waiting for Wi-Fi to download $language';
  }

  @override
  String translateLineNotYet(Object language) {
    return 'Message translation not available yet for $language';
  }

  @override
  String get translateWaitsWifi => 'Waiting for Wi-Fi. The download starts by itself once this phone is on Wi-Fi.';

  @override
  String get translateWaitsWifiDesk => 'Waiting for Wi-Fi. The download starts by itself once this computer is on Wi-Fi.';

  @override
  String get translateWaitsWifiShort => 'Waiting for Wi-Fi';

  @override
  String get translateWaitingTor => 'Waiting for Tor';

  @override
  String get translateStalled => 'Nothing came in for a minute. Still trying.';

  @override
  String translatePackLineTwo(Object language, Object other, Object size) {
    return 'Messages are translated on this phone and never leave it. That needs the $language and $other language packs, about $size together, downloaded once over Tor.';
  }

  @override
  String translatePackLineTwoDesk(Object language, Object other, Object size) {
    return 'Messages are translated on this computer and never leave it. That needs the $language and $other language packs, about $size together, downloaded once over Tor.';
  }

  @override
  String translatePackLineTwoFast(Object language, Object other, Object size) {
    return 'Messages are translated on this phone and never leave it. That needs the $language and $other language packs, about $size together, downloaded once from our server.';
  }

  @override
  String translatePackLineTwoFastDesk(Object language, Object other, Object size) {
    return 'Messages are translated on this computer and never leave it. That needs the $language and $other language packs, about $size together, downloaded once from our server.';
  }

  @override
  String get translateLanguagesHint => 'Each one downloads once, then translates on this phone';

  @override
  String get translateLanguagesHintDesk => 'Each one downloads once, then translates on this computer';

  @override
  String get translateSuggested => 'Suggested';

  @override
  String get translateMoreLanguages => 'More languages';

  @override
  String get translateWaysBoth => 'To and from English';

  @override
  String get translateWaysInto => 'Translates into English only';

  @override
  String get translateWaysFrom => 'Translates from English only';

  @override
  String get translateGet => 'Download';

  @override
  String get translateRemove => 'Remove';

  @override
  String translateRemoveTitle(Object language) {
    return 'Remove $language?';
  }

  @override
  String translateRemoveLine(Object size) {
    return 'This frees $size. Translations saved with it are deleted too. You can download it again any time.';
  }

  @override
  String get translateResumeShort => 'Resume';

  @override
  String get translateTagApp => 'App language';

  @override
  String get translateTagRead => 'You read it';

  @override
  String get chatInboxAnswerFromPhone => 'Answer this chat from your phone.';

  @override
  String get chatInboxSendsWhenPhoneOnline => 'Sends when your phone is online.';

  @override
  String get chatInboxFilesFromPhone => 'Send files from your phone.';

  @override
  String get devicesManyAnswersNotice => 'Check your computer';

  @override
  String devicesManyAnswersLine(String name, String count) {
    return '$name tried to send more than $count answers in an hour. If that wasn\'t you, remove it.';
  }

  @override
  String devicesManyDeletesLine(String name, String count) {
    return '$name tried to delete more than $count of your messages in an hour. If that wasn\'t you, remove it.';
  }

  @override
  String get fileViewInKryfo => 'View in Kryfo';

  @override
  String get fileOpenWith => 'Open with…';

  @override
  String get fileOpenWithNote => 'The other app can see this file. Kryfo keeps it encrypted until then.';

  @override
  String get fileOtherAppKeepsCopy => 'The other app keeps a copy.';

  @override
  String fileFrom(String name) {
    return 'From $name';
  }

  @override
  String fileLines(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n lines',
      one: '$n line',
    );
    return '$_temp0';
  }

  @override
  String get fileNotWords => 'This file isn\'t text. You can save it or open it with another app.';

  @override
  String fileShowsFirst(String size) {
    return 'This shows the first $size. Save the file to read all of it.';
  }

  @override
  String filePages(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n pages',
      one: '$n page',
    );
    return '$_temp0';
  }

  @override
  String filePageOf(String page, String total) {
    return '$page / $total';
  }

  @override
  String filePage(String page) {
    return 'Page $page';
  }

  @override
  String get fileSearchIn => 'Search in file';

  @override
  String get fileSearchHint => 'Find words in this PDF';

  @override
  String get fileCopyOutside => 'A copy is saved outside Kryfo.';

  @override
  String fileSheets(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n sheets',
      one: '$n sheet',
    );
    return '$_temp0';
  }

  @override
  String fileSlides(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n slides',
      one: '$n slide',
    );
    return '$_temp0';
  }

  @override
  String get fileFindHint => 'Find in this file';

  @override
  String fileTableRows(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n rows',
      one: '$n row',
    );
    return '$_temp0';
  }

  @override
  String get fileShowTable => 'Show as table';

  @override
  String get fileShowText => 'Show as text';

  @override
  String fileTableRow(String n) {
    return 'Row $n';
  }

  @override
  String fileTableShowsRows(String n) {
    return 'This shows the first $n rows. Another app can open all of them.';
  }

  @override
  String fileTableShowsColumns(String n) {
    return 'This shows the first $n columns. Another app can open all of them.';
  }

  @override
  String get filePictureNotHere => 'Kryfo can\'t draw this picture here. You can save it or open it with another app.';

  @override
  String get fileSvgSimple => 'Shown in a simple form. Another app can show every detail.';

  @override
  String get fileZoomIn => 'Zoom in';

  @override
  String get fileZoomOut => 'Zoom out';

  @override
  String get filePdfLocked => 'This PDF has a password. Open it with another app to read it.';

  @override
  String get filePdfUnreadable => 'Kryfo can\'t draw this PDF. You can save it or open it with another app.';

  @override
  String get soundOpenPlayer => 'Opens the player';

  @override
  String get soundSpeed => 'Playback speed';

  @override
  String get soundClosePlayer => 'Close player';

  @override
  String get soundPlayingInKryfo => 'Playing in Kryfo';

  @override
  String get soundBack15 => 'Back 15 seconds';

  @override
  String get soundForward15 => 'Forward 15 seconds';

  @override
  String get soundRepeat => 'Repeat';

  @override
  String get soundUpNext => 'Up next';

  @override
  String soundVoiceFrom(String name) {
    return 'Voice message from $name';
  }

  @override
  String get sendSheetTo => 'Send to';

  @override
  String get sendSheetCleaned => 'Cleaned before sending';

  @override
  String get sendSheetCleanedSome => 'Photos and videos are cleaned';

  @override
  String get sendSheetFiles => 'Files';

  @override
  String get sendSheetRecent => 'Recent';

  @override
  String get sendSheetChoosePhotos => 'Choose photos and videos';

  @override
  String get sendSheetBrowseFiles => 'Browse all files on this phone';

  @override
  String get sendSheetNoRecent => 'Files you send and get in your chats show up here.';

  @override
  String sendSheetChosen(String n) {
    return 'Chosen, number $n';
  }

  @override
  String get sendSheetAsFile => 'Send as file';

  @override
  String get sendSheetAsFileLine => 'Original quality, no compression';

  @override
  String sendSheetSend(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Send $n',
      one: 'Send $n',
    );
    return '$_temp0';
  }

  @override
  String sharedWith(String name) {
    return 'Shared with $name';
  }

  @override
  String sharedIn(String name) {
    return 'Shared in $name';
  }

  @override
  String get sharedTabMedia => 'Media';

  @override
  String get sharedTabFiles => 'Files';

  @override
  String get sharedTabVoice => 'Voice';

  @override
  String get sharedTabLinks => 'Links';

  @override
  String get sharedNoPhotos => 'Photos sent in this chat show up here.';

  @override
  String get sharedNoFiles => 'Files sent in this chat show up here.';

  @override
  String get sharedNoVoice => 'Voice messages sent in this chat show up here.';

  @override
  String get sharedNoLinks => 'Links sent in this chat show up here.';

  @override
  String get sharedYourVoice => 'Your voice message';

  @override
  String get sharedOpensLink => 'Opens the link in another app';

  @override
  String voiceSpeedLabel(String speed) {
    return '${speed}x';
  }

  @override
  String voiceSpeedA11y(String speed) {
    return 'Playback speed $speed';
  }

  @override
  String voiceSeekValue(String at, String total) {
    return '$at of $total';
  }

  @override
  String get chatReactHeart => 'React with a heart';

  @override
  String get homeDraftLabel => 'Draft:';

  @override
  String homeDraftA11y(String text) {
    return 'Draft: $text';
  }

  @override
  String handleSuggestFree(String handle) {
    return '@$handle is free, use it';
  }

  @override
  String get notifRequestsChannel => 'Message requests';

  @override
  String get notifRequestsChannelLine => 'First messages from people you have not added yet';

  @override
  String get notifRequestPopups => 'Pop-ups for message requests';

  @override
  String get notifRequestPopupsHint => 'On, a new request pops up with a sound. Off, it waits quietly in your notifications.';

  @override
  String homeGroupLine(String name, String preview) {
    return '$name: $preview';
  }

  @override
  String get bannerOpen => 'Open the chat';

  @override
  String bannerOpenWith(String name) {
    return 'Open the chat with $name';
  }

  @override
  String bannerNewMessages(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString new messages',
      one: '$countString new message',
    );
    return '$_temp0';
  }

  @override
  String get composerSendSilent => 'Send without sound';

  @override
  String get composerSendHoldHint => 'Hold for more options';

  @override
  String get homeGroupShotsLine => 'Message';

  @override
  String get autoGetFilesWait => 'Files download when you tap them.';

  @override
  String fileSetGetAll(String size) {
    return 'Get all · $size';
  }

  @override
  String fileSetGetting(String done, String total) {
    return 'Getting $done of $total';
  }

  @override
  String fileUntil(String date) {
    return 'until $date';
  }

  @override
  String trayToSend(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n to send',
    );
    return '$_temp0';
  }

  @override
  String get trayHint => 'Hold a file to rename it. Every file is cleaned before sending.';

  @override
  String get trayHintSome => 'Hold a file to rename it. Photos and videos are cleaned. Other files go as they are.';

  @override
  String get trayTimeSoon => 'Under a minute over Tor';

  @override
  String trayTimeMinutes(String n) {
    return 'About $n min over Tor';
  }

  @override
  String get trayTimeSoonDirect => 'Under a minute';

  @override
  String trayTimeMinutesDirect(String n) {
    return 'About $n min';
  }

  @override
  String get torNeedsTrying => 'Needs a Tor connection, trying…';

  @override
  String trayMost(String size) {
    return 'up to $size per file';
  }

  @override
  String get trayRenameHint => 'Hold to rename';

  @override
  String get trayRenameTitle => 'Rename file';

  @override
  String get traySpoiler => 'Spoiler';

  @override
  String get filesSearchHint => 'Search files by name';

  @override
  String get filesClearSearch => 'Clear search';

  @override
  String get filesAllTypes => 'All types';

  @override
  String get filesTypeTitle => 'Show files of type';

  @override
  String get filesTypeDocs => 'Documents';

  @override
  String get filesTypeCode => 'Code and text';

  @override
  String get filesTypeAudio => 'Audio';

  @override
  String get filesTypeVideo => 'Videos';

  @override
  String get filesTypeArchives => 'Archives';

  @override
  String get filesTypeOther => 'Other files';

  @override
  String get filesFromAnyone => 'From anyone';

  @override
  String filesFrom(String name) {
    return 'From: $name';
  }

  @override
  String get filesFromTitle => 'Show files from';

  @override
  String get filesSomeone => 'A member';

  @override
  String get filesNewest => 'Newest';

  @override
  String get filesOldest => 'Oldest';

  @override
  String get filesLargest => 'Largest';

  @override
  String get filesOrderTitle => 'Order files by';

  @override
  String get filesOnPhone => 'On this phone';

  @override
  String filesCount(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n files',
      one: '$n file',
    );
    return '$_temp0';
  }

  @override
  String get filesNoMatch => 'Try another name or filter.';

  @override
  String get filesOpen => 'Open';

  @override
  String get filesShowInChat => 'Show in chat';

  @override
  String get spoilerLabel => 'Spoiler photo';

  @override
  String get spoilerTapToSee => 'Tap to see';

  @override
  String get selectStart => 'Select';

  @override
  String get selectDone => 'Stop selecting';

  @override
  String selectCount(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n selected',
    );
    return '$_temp0';
  }

  @override
  String get filesRemoveDownload => 'Remove download';

  @override
  String get filesRemoveDownloadLine => 'This frees its space on this phone. The message stays. The file can\'t be downloaded again: ask for it to be sent again if you need it.';

  @override
  String get filesRemoveDownloadYes => 'Remove';

  @override
  String get fileNotHere => 'Removed from this phone';

  @override
  String sendSheetDiscardTitle(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Discard $n files?',
      one: 'Discard 1 file?',
    );
    return '$_temp0';
  }

  @override
  String get sendSheetDiscardLine => 'Nothing has been sent yet.';

  @override
  String get sendSheetDiscard => 'Discard';

  @override
  String get sendSheetKeep => 'Keep them';

  @override
  String get fileDocUnreadable => 'This document can\'t be shown here. You can save it or open it with another app.';

  @override
  String get fileDocCut => 'The rest of this document is too long to show here.';

  @override
  String get mediaProgressPreparingNow => 'Preparing';

  @override
  String get mediaProgressFinishing => 'Finishing';

  @override
  String archiveMore(String n) {
    return '+ $n more';
  }

  @override
  String archiveUnpacked(String size) {
    return '$size unpacked';
  }

  @override
  String get archiveProtected => 'Protected';

  @override
  String get settingsShareMenu => 'Show chats in the share menu';

  @override
  String get settingsShareMenuHint => 'Your latest chats appear by name when you share from another app.';

  @override
  String get settingsShareMenuHintLocked => 'Your latest chats appear by name in other apps\' share menus only while Kryfo is unlocked.';

  @override
  String get settingsShareMenuDisguised => 'Your chats stay out of the share menu while Kryfo wears another icon.';

  @override
  String get connCheckTitle => 'Check my connection';

  @override
  String get connCheckLine => 'This is everything that would be shared: how Tor gets out here, how long it took and what did not get through. No IP address, no location, no bridge lines, nothing that names your device. Nothing leaves until you copy or send it.';

  @override
  String get connCheckEnglish => 'The check is in English, so it reads the same everywhere.';

  @override
  String get connCheckAgain => 'Check again';

  @override
  String get connCheckSend => 'Send to Marios';

  @override
  String get storyRow => 'Share your story';

  @override
  String get storyHint => 'Why you use Kryfo, in your own words. Stories are shared only with your consent.';

  @override
  String get storyHintAnon => 'Why you use Kryfo, in your own words. You can write anonymously, and stories are shared only with your consent.';

  @override
  String get storyTemplate => 'Why I use Kryfo:\n\nWhat is blocked where I live:\n\nRegion (optional):\n';

  @override
  String get chatFindingMessage => 'Finding the message';

  @override
  String get chatMessageGone => 'That message is gone.';

  @override
  String get gifFavTab => 'Favourites';

  @override
  String get gifFavAdd => 'Add to favourites';

  @override
  String get gifFavAdded => 'Added to favourites';

  @override
  String get gifFavCouldNotAdd => 'Couldn\'t add it to favourites. Try again.';

  @override
  String get gifFavRemove => 'Remove from favourites';

  @override
  String get gifFavRemoved => 'Removed from favourites';

  @override
  String get gifFavEdit => 'Edit favourites';

  @override
  String get gifFavEditTitle => 'Your *favourites*';

  @override
  String get gifFavEditHint => 'Hold and drag to reorder. Tap the cross to remove.';

  @override
  String get gifFavKept => 'Kept on this phone, encrypted. Works without GIF search.';

  @override
  String get gifFavKeptDesk => 'Kept on this computer, encrypted. Works without GIF search.';

  @override
  String get gifFavEmptyTitle => 'No favourites yet';

  @override
  String get gifFavEmptyLine => 'Hold a GIF in a chat or in GIFs to add it here.';

  @override
  String get gifFavMoveEarlier => 'Move earlier';

  @override
  String get gifFavMoveLater => 'Move later';

  @override
  String gifFavTileA11y(String number) {
    return 'Favourite GIF $number';
  }

  @override
  String get groupPhotoRowHint => 'Everyone in the group sees it';

  @override
  String get groupPhotoYouChanged => 'You changed the group photo';

  @override
  String groupPhotoTheyChanged(String name) {
    return '$name changed the group photo';
  }

  @override
  String get groupPhotoYouRemoved => 'You removed the group photo';

  @override
  String groupPhotoTheyRemoved(String name) {
    return '$name removed the group photo';
  }

  @override
  String get docTraceNames => 'author names';

  @override
  String get docTraceDates => 'dates';

  @override
  String get docTraceApp => 'app and device names';

  @override
  String get docTraceHistory => 'edit history';

  @override
  String get docTracePaths => 'folder paths';

  @override
  String get docTracePreview => 'preview picture';

  @override
  String get docTraceTags => 'song details';

  @override
  String get docTracePhotoDetails => 'photo details';

  @override
  String get docTraceOther => 'other hidden details';

  @override
  String get docListSep => ', ';

  @override
  String docCleanedLine(String list) {
    return 'Cleaned before sending: $list';
  }

  @override
  String get docSendAsItIsTitle => 'Send it as it is?';

  @override
  String get docCantCleanLine => 'Kryfo can\'t clean this file. It goes exactly as it is.';

  @override
  String get docCantCleanLocked => 'It\'s protected with a password, so Kryfo can\'t clean it. It goes exactly as it is.';

  @override
  String get docCantCleanSigned => 'It\'s signed, and cleaning it would break the signature. It goes exactly as it is.';

  @override
  String get docCantCleanPhoto => 'Kryfo can\'t clean this photo. It goes exactly as it is.';

  @override
  String get docSendAsItIs => 'Send as it is';

  @override
  String get deskBarMinimize => 'Minimize';

  @override
  String get deskBarMaximize => 'Maximize';

  @override
  String get deskBarRestore => 'Restore down';

  @override
  String get appearanceSystemBar => 'Use the system title bar';

  @override
  String get appearanceSystemBarHint => 'Takes effect the next time Kryfo starts';

  @override
  String get reactHeart => 'Heart';

  @override
  String get reactThumbsUp => 'Thumbs up';

  @override
  String get reactLaughing => 'Laughing';

  @override
  String get reactSurprised => 'Surprised';

  @override
  String get reactSad => 'Sad';

  @override
  String get reactFire => 'Fire';

  @override
  String get reactFokia => 'Fokia';

  @override
  String reactYours(String name) {
    return '$name, yours';
  }

  @override
  String get reactHoldHint => 'Play the big effect';

  @override
  String reactChipYours(String name, String count) {
    return '$name, $count, yours. Tap to take it back';
  }

  @override
  String reactChipTheirs(String name, String count) {
    return '$name, $count. Tap to add yours';
  }

  @override
  String get fmtBarLabel => 'Formatting';

  @override
  String get fmtBold => 'Bold';

  @override
  String get fmtItalic => 'Italic';

  @override
  String get fmtUnderline => 'Underline';

  @override
  String get fmtStrike => 'Strikethrough';

  @override
  String get fmtCode => 'Code';

  @override
  String get fmtSpoiler => 'Spoiler';

  @override
  String get fmtLink => 'Link';

  @override
  String get fmtQuote => 'Quote';

  @override
  String get fmtList => 'List';

  @override
  String get fmtLinkHint => 'Paste or type a link';

  @override
  String get fmtLinkAdd => 'Add link';

  @override
  String get fmtLinkCancel => 'Keep the words as they are';

  @override
  String get fmtLinkSheetTitle => 'Open this link?';

  @override
  String fmtLinkSheetLine(String words) {
    return 'The text says “$words”. This is where it really goes:';
  }

  @override
  String get fmtLinkOpen => 'Open';

  @override
  String get fmtLinkCopy => 'Copy the address';

  @override
  String get fmtLinkCopied => 'Address copied';

  @override
  String get fmtSpoilerHidden => 'Hidden words, tap to show';

  @override
  String get fmtCodeLabel => 'Code';

  @override
  String get fmtCopy => 'Copy';

  @override
  String get fmtCopied => 'Copied';

  @override
  String get fmtCopyCode => 'Copy code';

  @override
  String get reactHoldPill => 'Hold ❤️ 🔥 😂 or Fokia for the big effect';

  @override
  String get fmtTipLead => 'Select text to format it, or type';

  @override
  String get fmtTipSamples => '**bold** _italic_ ||spoiler||';

  @override
  String get backupTipPill => 'Make a backup every now and then, in case anything happens';

  @override
  String get linkCheckPillChecking => 'Checking link…';

  @override
  String get linkCheckPillRetrying => 'Couldn\'t check, retrying';

  @override
  String get sendSheetOpenInGallery => 'Open in Gallery';

  @override
  String get pickNotOnPhone => 'No photo came through. If it\'s only in the cloud, open it in Google Photos first.';

  @override
  String get settingsBlockAi => 'Block AI and screenshots';

  @override
  String get settingsBlockAiLine => 'Stops screenshots, and stops Gemini and other assistants from reading Kryfo.';

  @override
  String get settingsBlockAiLineDesk => 'Stops screenshots and screen recording of Kryfo\'s window, and keeps it out of Windows Recall.';

  @override
  String get shareOfflineRow => 'Share Kryfo offline';

  @override
  String get shareOfflineRowHint => 'No internet needed';

  @override
  String get shareNoKryfoYet => 'They don\'t have Kryfo yet?';

  @override
  String get shareGiveOffline => 'Give it to them offline, phone to phone';

  @override
  String get sharePickTitle => 'Share Kryfo';

  @override
  String get sharePickHead => 'No internet?\n*Pass it on.*';

  @override
  String get sharePickLine => 'Give Kryfo to someone next to you. No app store, no internet, nobody in between.';

  @override
  String get shareHow => 'How';

  @override
  String get sharePhoneToPhone => 'Phone to phone';

  @override
  String get shareBest => 'Best';

  @override
  String get sharePhoneHint => 'Your phone makes a small Wi-Fi. They scan, then download.';

  @override
  String get sharePhoneHintOwn => 'Turn on your hotspot. They scan, then download.';

  @override
  String get shareSendFileHint => 'Quick Share, Bluetooth or any app';

  @override
  String get shareUsb => 'Save to a USB stick or SD card';

  @override
  String get shareUsbHint => 'For someone you meet later';

  @override
  String get shareYourWords => 'Your Kryfo\'s 4 words';

  @override
  String get shareTheirsShowSame => 'Their Kryfo shows the same 4 words once it\'s installed.';

  @override
  String sharePickFoot(String version, String size) {
    return 'Kryfo $version · $size · for Android phones. iPhones can only install from the App Store.';
  }

  @override
  String shareMb(int mb) {
    final intl.NumberFormat mbNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String mbString = mbNumberFormat.format(mb);

    return '$mbString MB';
  }

  @override
  String get shareStepOneTheirs => 'Step 1 of 2 · their phone';

  @override
  String get shareMakingWifi => 'Making a small Wi-Fi';

  @override
  String get shareMakingWifiLine => 'Just for this phone and theirs. A few seconds.';

  @override
  String get shareScanToJoin => 'Scan to join my Wi-Fi';

  @override
  String get shareQrJoinLabel => 'QR code to join the Wi-Fi';

  @override
  String get shareNetwork => 'Network';

  @override
  String get sharePassword => 'Password';

  @override
  String get shareOnlyTheseTwo => 'Only for this phone and theirs. It isn\'t connected to the internet.';

  @override
  String get shareLeftWifi => 'Your phone left its own Wi-Fi for this. Kryfo uses mobile data until you stop sharing.';

  @override
  String get shareTheyreConnected => 'They\'re connected';

  @override
  String get shareStepOneHotspot => 'Step 1 of 2 · your hotspot';

  @override
  String get shareTurnOnHotspot => 'Turn on your hotspot';

  @override
  String get shareOwnLine => 'On this Android version Kryfo can\'t make the Wi-Fi itself. It\'s one switch in settings.';

  @override
  String get shareOpenHotspotSettings => 'Open hotspot settings';

  @override
  String get shareOwnStep2 => 'Turn on Wi-Fi hotspot';

  @override
  String get shareOwnStep3 => 'Come back to Kryfo';

  @override
  String get shareHotspotOn => 'Your hotspot is on';

  @override
  String get shareWaitingHotspot => 'Waiting for your hotspot';

  @override
  String get shareOwnJoinLine => 'They join it from their Wi-Fi settings, with the name and password your settings show. If your mobile data is on, they can use it while they\'re joined.';

  @override
  String get shareStepTwo => 'Step 2 of 2 · their camera';

  @override
  String get shareScanToDownload => 'Scan to download';

  @override
  String get shareQrPageLabel => 'QR code to download Kryfo';

  @override
  String shareOrOpen(String link) {
    return 'Or open $link';
  }

  @override
  String get shareWhileOpen => 'This code works while this screen is open.';

  @override
  String shareDownloadsDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'downloads done',
      one: 'download done',
    );
    return '$_temp0';
  }

  @override
  String shareDownloading(int done, int total) {
    final intl.NumberFormat doneNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String doneString = doneNumberFormat.format(done);
    final intl.NumberFormat totalNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Downloading · $doneString of $totalString MB';
  }

  @override
  String get shareReadyNext => 'Ready for the next person';

  @override
  String get shareWaitingThem => 'Waiting for them';

  @override
  String get shareTheirsWillShow => 'Their Kryfo will show';

  @override
  String get shareCheckTogether => 'Check together';

  @override
  String get shareKeepOpen => 'Keep this screen open until they\'re done.';

  @override
  String get shareStop => 'Stop sharing';

  @override
  String get shareCheckTitle => 'Check the 4 words';

  @override
  String get shareSameWords => 'Same *4 words?*';

  @override
  String get shareSameOk => 'The 4 words help you spot a mix-up. To be sure it\'s genuine, share it over your own Wi-Fi or a cable.';

  @override
  String get shareSameBad => 'Different words: tell them not to use it, and to delete it.';

  @override
  String get shareBackToSharing => 'Back to sharing';

  @override
  String get shareDoneHead => 'Kryfo *passed on*';

  @override
  String shareDoneLine(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString people got it from you.',
      one: '1 person got it from you.',
    );
    return '$_temp0 Ask them to check the 4 words before they use it.';
  }

  @override
  String get shareDoneOwn => 'Sharing is off. Your hotspot is still on, so turn it off when you\'re done.';

  @override
  String get shareNothingKept => 'Nothing about who downloaded is kept.';

  @override
  String get shareWifiOffKept => 'The small Wi-Fi is off again. Nothing about who downloaded is kept.';

  @override
  String shareCheckVersionLine(String version) {
    return 'Theirs should also say Kryfo $version. An older version? Ask them to delete it.';
  }

  @override
  String shareRxVersionLine(String version) {
    return 'This copy is Kryfo $version. Your friend\'s screen should show the same version.';
  }

  @override
  String sharePageVersion(String version) {
    return 'This is Kryfo $version. It shows the same version when it first opens.';
  }

  @override
  String get sharePageAfter => 'After installing, delete the downloaded file and forget this Wi-Fi.';

  @override
  String get shareDeskOwnUnchecked => 'Not checked against the release yet. Kryfo checks it once Tor is connected.';

  @override
  String get shareDeskOwnOther => 'Doesn\'t match the release, so Kryfo won\'t hand it out.';

  @override
  String get shareDeskOwnCheckHead => 'Kryfo hands out only installers it has checked';

  @override
  String get shareWifiOffKryfoKept => 'The small Wi-Fi is off again. Kryfo keeps nothing about who downloaded.';

  @override
  String get shareShowMyQr => 'Show my QR to add me';

  @override
  String get shareStopped => 'Sharing stopped';

  @override
  String get shareStoppedZero => 'Nobody downloaded this time. The small Wi-Fi is off again.';

  @override
  String get shareStoppedZeroOwn => 'Nobody downloaded this time. Your hotspot is still on, turn it off in settings when you like.';

  @override
  String get shareStoppedLeft => 'You left the share screen, so Kryfo stopped sharing. A download that was running got 2 minutes to finish.';

  @override
  String get shareStoppedLock => 'Kryfo locked, so sharing stopped. A download that was running got 2 minutes to finish.';

  @override
  String get shareStoppedGuess => 'Someone tried too many wrong links, so Kryfo stopped to be safe. Start again for a new code.';

  @override
  String get shareStartAgain => 'Start again';

  @override
  String get shareFailedHead => 'Your phone didn\'t start the Wi-Fi';

  @override
  String get shareFailedLine => 'This happens when your hotspot or another Wi-Fi share is already on. Turn it off, then try again.';

  @override
  String get shareFileInstead => 'Send the app file instead';

  @override
  String shareSignedSize(String size) {
    return '$size · signed by Kryfo';
  }

  @override
  String get shareFileLine => 'Quick Share and Bluetooth work without internet. After they install it, check the 4 words together.';

  @override
  String get shareChooseApp => 'Choose an app';

  @override
  String get shareUsbLine => 'Plug in the stick or put in the card, then pick it. Kryfo saves the app file and a short note with the 4 words.';

  @override
  String get shareUsbNoteHint => 'The 4 words and how to check them';

  @override
  String get shareChooseWhere => 'Choose where';

  @override
  String get shareUsbPlace => 'the stick or card';

  @override
  String get shareSaveToUsb => 'Save to USB';

  @override
  String shareCopyingTo(String place) {
    return 'Copying Kryfo to $place';
  }

  @override
  String get shareKeepPlugged => 'Keep it plugged in until it\'s done.';

  @override
  String shareSavedTo(String place) {
    return 'Saved to *$place*';
  }

  @override
  String get shareSavedLater => 'Whoever gets it later: install the app, then check that its 4 words match the note.';

  @override
  String shareNoSpace(String place) {
    return 'Not enough space on $place';
  }

  @override
  String shareNoSpaceLine(String need, String free) {
    return 'Kryfo needs $need there. $free is free.';
  }

  @override
  String get shareSaveFailed => 'Kryfo couldn\'t save there';

  @override
  String get shareSaveFailedLine => 'The stick or card may have come out. Try again, or choose another place.';

  @override
  String get shareChooseAnother => 'Choose another place';

  @override
  String shareNoteTitle(String version) {
    return 'Kryfo $version for Android';
  }

  @override
  String shareNoteHow(String file) {
    return 'Install $file, then open it. Kryfo shows 4 words when it first opens. They must be:';
  }

  @override
  String get shareNoteSame => 'Every copy from F-Droid, GitHub and kryfo.app shows these same words. Different words? Don\'t use it. Delete it.';

  @override
  String shareWordsSaid(String words) {
    return 'The 4 words: $words';
  }

  @override
  String get sharePageFriend => 'A friend is sharing Kryfo with you. No internet needed.';

  @override
  String sharePageDownload(String size) {
    return 'Download Kryfo · $size';
  }

  @override
  String get sharePageForAndroid => 'For Android phones';

  @override
  String get sharePageForAndroidNewer => 'For Android phones. This file is for newer phones. If an older phone says \"App not installed\", get Kryfo from kryfo.app or F-Droid later.';

  @override
  String get sharePageThen => 'Then';

  @override
  String get sharePageStep1 => 'If your browser asks, tap Keep';

  @override
  String get sharePageStep2 => 'Open the file and allow installs from this browser';

  @override
  String get sharePageStep3 => 'Open Kryfo and check the 4 words with your friend';

  @override
  String get sharePageWordsLabel => 'Your friend\'s Kryfo shows these 4 words';

  @override
  String get sharePageWordsLine => 'Kryfo shows them when you first open it. Different words? Don\'t use it. Delete it.';

  @override
  String sharePageVerifier(String start, String end) {
    return 'Have AppVerifier? The fingerprint starts $start and ends $end.';
  }

  @override
  String get sharePageIosA => 'This page has Kryfo for Android phones.';

  @override
  String get sharePageIosB => 'iPhones can only install apps from the App Store.';

  @override
  String get shareRxIsReal => 'Is this the real Kryfo?';

  @override
  String get shareRxCompare => 'Compare these *4 words*';

  @override
  String get shareRxLine => 'Your friend sees the same 4 words. They help you spot a mix-up. To be sure it\'s genuine, get it over your friend\'s own Wi-Fi or a cable.';

  @override
  String get shareRxSigned => 'Same words on every Android copy from F-Droid, GitHub and kryfo.app';

  @override
  String get shareRxDifferent => 'Different words? Don\'t use it. Delete it and get Kryfo again.';

  @override
  String get shareRxTheyDont => 'They don\'t';

  @override
  String get shareRxTheyMatch => 'They match';

  @override
  String get shareRxWelcome => 'Welcome to *Kryfo*';

  @override
  String get shareRxWelcomeLine => 'The words match. Let\'s set it up.';

  @override
  String get shareRxSetUp => 'Set up Kryfo';

  @override
  String get shareGiveOfflinePc => 'Give it to them offline, from this computer';

  @override
  String get shareKryfoWindows => 'Kryfo for Windows';

  @override
  String get shareKryfoLinux => 'Kryfo for Linux';

  @override
  String get shareKryfoAndroid => 'Kryfo for Android phones';

  @override
  String get shareDeskPickLine => 'Give Kryfo to people near you, straight from this computer. No app store, nobody in between.';

  @override
  String get shareDeskSmallWifi => 'Make a small Wi-Fi';

  @override
  String get shareDeskSmallHintWin => 'Just for this computer and theirs, the safest way in public places. If Windows can\'t make it, we open its hotspot settings.';

  @override
  String get shareDeskSmallHintLinux => 'Just for this computer and theirs, the safest way in public places.';

  @override
  String get shareDeskLan => 'On this Wi-Fi or network';

  @override
  String get shareDeskLanHint => 'For other computers. They open a link, then download.';

  @override
  String get shareDeskLanPhones => 'Android phones get it from a small Wi-Fi or a USB stick, so nobody on this network can swap the file.';

  @override
  String get shareDeskLanPhonesUsb => 'Android phones get it from a USB stick, so nobody on this network can swap the file.';

  @override
  String get sharePageAndroidLan => 'This computer gives out Kryfo for Android only on its own Wi-Fi or a USB stick, so nobody on a shared network can swap the file. Ask your friend for one of those.';

  @override
  String get shareDeskReplaceHead => 'Replace files with the same name?';

  @override
  String get shareDeskReplaceLine => 'This folder already has files with these names. Kryfo\'s copies take their place.';

  @override
  String get shareDeskReplace => 'Replace';

  @override
  String get shareDeskUsb => 'Save to a USB stick or folder';

  @override
  String get shareDeskWhat => 'What this computer shares';

  @override
  String get shareDeskReady => 'Ready';

  @override
  String get shareDeskNoCopy => 'No copy of its installer on this computer yet';

  @override
  String get shareDeskAndroidRow => 'Android phones';

  @override
  String get shareDeskAndroidGet => 'Not on this computer yet. Get it once, over Tor.';

  @override
  String get shareDeskMakingLine => 'Just for this computer and their phone. A few seconds.';

  @override
  String get shareDeskOnlyTwo => 'Only for this computer and their phone. It isn\'t connected to the internet.';

  @override
  String get shareDeskOnlineLine => 'Only for this computer and their phone. While they\'re joined, they can use this computer\'s internet.';

  @override
  String get shareDeskLeftWifi => 'This computer left its own Wi-Fi for this. It joins it again when you stop sharing.';

  @override
  String get shareDeskStepWin => 'Step 1 of 2 · Windows hotspot';

  @override
  String get shareDeskTurnOnWin => 'Turn on Mobile hotspot in Windows';

  @override
  String get shareDeskWinLine => 'This computer\'s Wi-Fi can\'t make one for Kryfo. Windows can, with one switch.';

  @override
  String get shareDeskWinStep2 => 'Turn on Mobile hotspot';

  @override
  String get shareDeskWinOn => 'Mobile hotspot is on';

  @override
  String get shareDeskWinWaiting => 'Waiting for Mobile hotspot';

  @override
  String get shareDeskWinJoin => 'They join it with the name and password Windows shows there. If this computer is online, they can use its internet while joined.';

  @override
  String get shareDeskOnWifi => 'On this Wi-Fi';

  @override
  String get shareDeskFirewall => 'Windows asks to let Kryfo reach this network. Choose private networks.';

  @override
  String get shareDeskOnlyNetwork => 'Only on this network. Not reachable from the internet.';

  @override
  String get shareDeskOnlySmall => 'Only on this small Wi-Fi.';

  @override
  String get shareDeskNewLink => 'The link is new every time you open this.';

  @override
  String get shareDeskPublicHint => 'In a café or other public Wi-Fi, make a small Wi-Fi or use a USB stick instead.';

  @override
  String get shareDeskPublicHintUsb => 'In a café or other public Wi-Fi, use a USB stick instead.';

  @override
  String get shareDeskCanGet => 'What they can get · check the 4 words';

  @override
  String shareDeskStartsWith(String command, String hex) {
    return '$command starts with $hex';
  }

  @override
  String get shareDeskSameAndroid => 'Same words on every Android copy from F-Droid, GitHub and kryfo.app';

  @override
  String shareDeskPhonesSee(String name) {
    return 'Phones that open the link see \"This computer has $name only\".';
  }

  @override
  String get shareDeskKeepOpen => 'Keep this window open until they\'re done.';

  @override
  String get shareDeskBlockedHead => 'The other device can\'t reach this computer';

  @override
  String get shareDeskBlockedWin => 'Check you\'re both on the same Wi-Fi. If Windows asked about Kryfo, allow it on private networks.';

  @override
  String get shareDeskBlockedLinux => 'A firewall on this computer may be blocking Kryfo. Allow it, or use a USB stick.';

  @override
  String get shareDeskUseUsb => 'Use a USB stick instead';

  @override
  String get shareDeskUseUsbShort => 'Use a USB stick';

  @override
  String get shareDeskPublicHead => 'This network can\'t be used for sharing';

  @override
  String get shareDeskPublicLine => 'Here this computer can be reached from the internet, so Kryfo won\'t open a page on it. Make a small Wi-Fi or use a USB stick instead.';

  @override
  String get shareDeskPublicLineUsb => 'Here this computer can be reached from the internet, so Kryfo won\'t open a page on it. Use a USB stick instead.';

  @override
  String get shareDeskOfflineHead => 'This computer isn\'t on a network';

  @override
  String get shareDeskOfflineLine => 'Join a Wi-Fi, make a small Wi-Fi, or use a USB stick.';

  @override
  String get shareDeskOfflineLineUsb => 'Join a Wi-Fi or a network, or use a USB stick.';

  @override
  String get shareDeskFailedHead => 'This computer didn\'t start the Wi-Fi';

  @override
  String get shareDeskFailedLine => 'Its Wi-Fi may be busy or switched off. Try again, or share on this Wi-Fi instead.';

  @override
  String get shareDeskNoPageHead => 'Kryfo couldn\'t open its page';

  @override
  String get shareDeskNoPageLine => 'Try again. If it keeps happening, use a USB stick.';

  @override
  String get shareDeskPageOff => 'The page is off and its port is closed.';

  @override
  String get shareDeskWinOffLine => 'Kryfo\'s page is off. Turn off Mobile hotspot in Windows settings when you\'re done.';

  @override
  String get shareDeskStoppedZero => 'Nobody downloaded this time. The page is off and its port is closed.';

  @override
  String get shareDeskUsbLine => 'Pick what to save, then the stick or folder. A short note with the 4 words goes with it.';

  @override
  String get shareDeskNoteHint => 'The 4 words and the hash commands';

  @override
  String get shareDeskTotal => 'Total';

  @override
  String get shareDeskChooseFolder => 'Choose a folder';

  @override
  String get shareDeskOpenFolder => 'Open folder';

  @override
  String get shareDeskSavedLater => 'Whoever gets it later: check the file\'s 4 words or hash against the note before they run it.';

  @override
  String get shareDeskSpaceFewer => 'Untick a file or pick another place.';

  @override
  String get shareDeskSpaceOther => 'Pick another place.';

  @override
  String get shareDeskPickFewer => 'Pick fewer files';

  @override
  String shareDeskNoteTitle(String version) {
    return 'Kryfo $version, passed on offline';
  }

  @override
  String get shareDeskNoteCheck => 'Check a file before you run or install it. A computer file\'s SHA-256 hash starts with the same letters as below. An Android file shows its 4 words when Kryfo first opens.';

  @override
  String get shareDeskNoCopyHead => 'This computer has no copy of its installer yet';

  @override
  String get shareDeskNoCopyWin => 'Kryfo keeps one when it\'s installed with the setup file. Zip and older installs have none.';

  @override
  String get shareDeskNoCopyLinux => 'Kryfo keeps one when install.sh is given the tar.gz it came from.';

  @override
  String get shareDeskStillAndroid => 'It can still hand out Kryfo for Android phones.';

  @override
  String get shareDeskGetAndroidLine => 'It can hand out Kryfo for Android phones once you get it, over Tor.';

  @override
  String get shareDeskGetAndroid => 'Get the Android version';

  @override
  String get shareDeskOtherTitle => 'Get the other versions';

  @override
  String get shareDeskOtherHead => 'Get them *over Tor*';

  @override
  String get shareDeskOtherHeadRunning => 'Getting them *over Tor*';

  @override
  String get shareDeskOtherLine => 'From Kryfo\'s release page. Each file is checked against Kryfo\'s checksums and signing key before it\'s kept.';

  @override
  String get shareDeskOtherKeep => 'You can keep using Kryfo meanwhile.';

  @override
  String get shareDeskOtherTor => 'Only the files of this Kryfo version. Nothing starts by itself.';

  @override
  String shareDeskAlready(String size) {
    return 'Already on this computer · $size';
  }

  @override
  String get shareDeskAndroidMost => 'Android · most phones';

  @override
  String get shareDeskAndroidOlder => 'Android · older phones';

  @override
  String get shareDeskMostHint => 'The smaller file, for most phones';

  @override
  String get shareDeskChecked => 'Checked';

  @override
  String get shareDeskNext => 'Next';

  @override
  String get shareDeskNotKept => 'Not kept';

  @override
  String get shareDeskConnecting => 'Connecting over Tor';

  @override
  String shareDeskOf(int done, String total) {
    return '$done of $total';
  }

  @override
  String get shareDeskFetchSig => 'Not signed by Kryfo, so it was deleted';

  @override
  String get shareDeskFetchHash => 'Didn\'t match Kryfo\'s checksums, so it was deleted';

  @override
  String get shareDeskFetchSpace => 'Not enough space on this computer';

  @override
  String get shareDeskFetchNet => 'The connection dropped. Try again to go on from where it stopped.';

  @override
  String get shareDeskStoppedGetting => 'Stopped. Try again to go on from where it stopped.';

  @override
  String get shareDeskGetThem => 'Get them';

  @override
  String get shareDeskStopGetting => 'Stop getting them';

  @override
  String sharePageDownloadNamed(String name, String size) {
    return 'Download $name · $size';
  }

  @override
  String get sharePageAlsoHere => 'Also here:';

  @override
  String get sharePageBeforeRun => 'Before you run it';

  @override
  String get sharePageCheckPs => 'Check the file in PowerShell:';

  @override
  String get sharePageCheckTerm => 'Check the file in a terminal:';

  @override
  String sharePageHashStarts(String hex) {
    return 'The hash starts with $hex. Your friend\'s screen shows the same, with these 4 words:';
  }

  @override
  String get sharePageSmartScreen => 'Windows may say it protected your PC. Choose More info, then Run anyway.';

  @override
  String get sharePageDiffStart => 'Different start? Don\'t run it. Delete it.';

  @override
  String sharePageOnlyComputer(String name) {
    return 'This computer has $name only.';
  }

  @override
  String get sharePageAskAndroid => 'Ask your friend to get the Android version first, or to send you the app file another way.';

  @override
  String get shareRxBadHead => 'Don\'t use this copy';

  @override
  String get shareRxBadLine => 'Delete it now. Then get Kryfo from kryfo.app, F-Droid, or a friend you trust.';

  @override
  String get shareRxDelete => 'Delete this app';

  @override
  String get shareRxCompareAgain => 'Compare again';

  @override
  String get shareRxRedHead => 'This copy isn\'t signed by Kryfo';

  @override
  String get shareRxRedLine => 'Its 4 words aren\'t Kryfo\'s. Don\'t use it. Delete it and get Kryfo again.';

  @override
  String shareRxRedCard(String words) {
    return 'Kryfo\'s own words are $words, on every copy from F-Droid, GitHub and kryfo.app.';
  }

  @override
  String get shareAppFile => 'Send the app file';

  @override
  String get shareWordsAskLine => 'Ask them to read out the 4 words their Kryfo shows. These are yours.';

  @override
  String mediaSetPhotosSaved(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n photos saved',
      one: '$n photo saved',
    );
    return '$_temp0';
  }

  @override
  String mediaSetVideosSaved(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n videos saved',
      one: '$n video saved',
    );
    return '$_temp0';
  }

  @override
  String mediaSetItemsSaved(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n photos and videos saved',
    );
    return '$_temp0';
  }

  @override
  String mediaSetSavedSome(String saved, String total) {
    return 'Saved $saved of $total. Open the others in the viewer to save them.';
  }

  @override
  String photoQualityAbout(String size) {
    return 'about $size';
  }

  @override
  String get voiceHowTitle => 'How it works';

  @override
  String get voiceHowWhat => 'Voice messages turn into text you can read, right under each one.';

  @override
  String get voiceHowHere => 'It all runs on this phone, even with no internet. Nothing you hear is sent anywhere.';

  @override
  String get voiceHowHereDesk => 'It all runs on this computer, even with no internet. Nothing you hear is sent anywhere.';

  @override
  String voiceHowSize(String size) {
    return 'The speech model, Whisper, is about $size. That is what lets it understand many languages offline. It downloads once, on Wi-Fi only unless you change that.';
  }

  @override
  String voiceHowDelete(String model) {
    return 'To delete it, tap the bin next to $model. Transcripts already made stay.';
  }

  @override
  String deskCatchUpOne(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n new messages',
      one: '$n new message',
    );
    return '$_temp0';
  }

  @override
  String deskCatchUpMany(int count, String m, String c) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$m new messages in $c chats',
    );
    return '$_temp0';
  }

  @override
  String get desktopCloseRow => 'When I close the window';

  @override
  String get desktopCloseKeep => 'Keep running';

  @override
  String get desktopCloseQuit => 'Quit Kryfo';

  @override
  String get desktopCloseKeepLine => 'Kryfo stays in the tray and messages keep arriving.';

  @override
  String get desktopCloseQuitLine => 'Kryfo closes. Messages arrive when you open it again.';

  @override
  String get desktopStartRowWindows => 'Start Kryfo with Windows';

  @override
  String get shareInChat => 'Send in a Kryfo chat';

  @override
  String get shareInChatHint => 'To a contact on the latest Kryfo, who can pass it on';

  @override
  String get shareChatLimit => 'Files stop at 50 MB. Kryfo\'s own app file is the one that may go past it.';

  @override
  String shareChatAppTitle(String version) {
    return 'Kryfo $version for Android';
  }

  @override
  String get shareChatAppPlain => 'Kryfo for Android';

  @override
  String get shareChatNeedsLatest => 'Needs the latest Kryfo';

  @override
  String shareChatNeedsLatestLine(String name) {
    return '$name needs the latest Kryfo to get this. Once they update, try again.';
  }

  @override
  String get shareChatUnknown => 'Kryfo sees their version once they write to you';

  @override
  String shareChatUnknownLine(String name) {
    return 'Kryfo sees which version $name has once they write to you. Then try again.';
  }

  @override
  String get shareChatCantTake => 'Their Kryfo can\'t take app files';

  @override
  String get shareChatOnPhone => 'Open it on your phone';

  @override
  String get shareChatNotSent => 'Kryfo couldn\'t confirm this copy\'s signature, so it stays here.';

  @override
  String shareChatSending(int done, int total) {
    return 'Sending · $done of $total MB';
  }

  @override
  String shareChatDownload(String size) {
    return 'Download · $size';
  }

  @override
  String shareChatProgress(int done, int total) {
    return '$done of $total MB';
  }

  @override
  String shareChatNoSpace(String need, String free) {
    return 'Not enough space. It needs $need, $free is free.';
  }

  @override
  String shareChatWords(String words) {
    return 'Its 4 words: $words';
  }

  @override
  String get shareChatSave => 'Save';

  @override
  String get shareChatPass => 'Pass it on';

  @override
  String get shareChatInstallLine => 'Saved files install from your Files app.';

  @override
  String get shareChatRefused => 'This file wasn\'t signed by Kryfo, so Kryfo deleted it.';

  @override
  String get linkConfirmTitle => 'Confirm on your phone';

  @override
  String get linkConfirmLine => 'Open Kryfo on your phone. Once it confirms this computer is still linked, your messages send from here.';

  @override
  String get devicesLinkOwnWarning => 'Only link a computer you own and have in front of you. Anyone you link can read and send all your messages.';

  @override
  String get devicesNewComputerNotice => 'New computer linked';

  @override
  String get devicesNewComputerShade => 'It can read and send your messages. If it isn\'t yours, open Kryfo and remove it.';

  @override
  String get notesSyncedWithDevices => 'Synced with your devices';

  @override
  String pcUpdateReadyTitle(String version) {
    return 'Kryfo $version is ready';
  }

  @override
  String get pcUpdateReadyLine => 'Downloaded and checked. Kryfo restarts to update.';

  @override
  String get pcUpdateNow => 'Update';

  @override
  String get pcUpdateLater => 'Later';

  @override
  String get pcUpdateRefused => 'This download didn\'t match the signed release, so nothing was installed. Get Kryfo from the download page.';

  @override
  String get pcUpdateNoFolder => 'Kryfo can\'t update its own folder here. The download page has the new version.';

  @override
  String get pcUpdateCouldNotStart => 'Couldn\'t start the update. Try again in a moment.';

  @override
  String get findNameRow => 'Find by @name';

  @override
  String get findNameRowLine => 'Look someone up by their public name';

  @override
  String get findNameHint => 'name';

  @override
  String get findNameShort => 'Type at least 3 letters or digits';

  @override
  String get settingsCantStop => 'What Kryfo can\'t stop';

  @override
  String get cantStopLede => 'Every feature in Kryfo does what it says. This is where each one ends.';

  @override
  String get cantStopShotsHead => 'Screenshot blocking in chats, groups and rooms';

  @override
  String get cantStopShotsA11y => 'Apps you allowed to read the screen (accessibility apps) can still read the chat.';

  @override
  String get cantStopShotsMod => 'A rooted or modified phone, or a copy of Kryfo changed to ignore the block.';

  @override
  String get cantStopShotsDesk => 'On Linux computers screenshots can\'t be blocked. On Windows, Block AI and screenshots covers it.';

  @override
  String get cantStopAiHead => 'Block AI and screenshots';

  @override
  String get cantStopAiA11y => 'On Android 8 to 13, apps you gave screen access to (accessibility) can still read Kryfo. From Android 14, only real accessibility tools like TalkBack can.';

  @override
  String get cantStopAiGemini => 'Gemini\'s newer screen automation (Android 16, some Pixel and Galaxy phones) only works in apps you pick, and Kryfo isn\'t one of them. We haven\'t been able to test it yet.';

  @override
  String get cantStopAiKeyboard => 'Your keyboard app sees what you type, in Kryfo as in every app. Use a keyboard you trust.';

  @override
  String get cantStopAiDesk => 'On Windows, Recall and screen capture are blocked. Linux can\'t block them.';

  @override
  String get cantStopIconHead => 'Hiding the app icon';

  @override
  String get cantStopIconApps => 'Other apps on your phone can still see that Kryfo is installed.';

  @override
  String get cantStopIconAndroid => 'Android\'s own dialogs and prompts may show its name.';

  @override
  String get cantStopDeviceHead => 'Removing a linked device';

  @override
  String get cantStopDeviceKept => 'A device someone has tampered with may keep the messages it already has.';

  @override
  String get cantStopCleanHead => 'Cleaning photos and videos';

  @override
  String get cantStopCleanMarks => 'Invisible watermarks and the camera sensor\'s own fingerprint stay in the picture.';

  @override
  String get cantStopCleanShown => 'What the picture shows (faces, places, reflections) stays too.';

  @override
  String get cantStopPassHead => 'Passphrase on a computer';

  @override
  String get cantStopPassGuess => 'Someone who copies Kryfo\'s folder can try passphrases on their own computer. Four or more random words hold up; a short passphrase doesn\'t.';

  @override
  String get cantStopOnSite => 'Read it on kryfo.app';

  @override
  String get trayVideoDeskLine => 'Videos go in full quality from a computer.';

  @override
  String get fileNeedsTor => 'Big files go over Tor. Tap it to send once Tor is connected.';

  @override
  String get shareKryfoOlder => 'Kryfo for older phones';

  @override
  String get sharePickFirst => 'Pick the first one. If it won\'t install, try the other.';

  @override
  String shareNameSize(String name, String size) {
    return '$name · $size';
  }

  @override
  String shareGetFirst(String size) {
    return 'Get it first · $size';
  }

  @override
  String get shareOlderHint => 'For phones the first one won\'t install on';

  @override
  String get shareFetchSpacePhone => 'Not enough space on this phone';

  @override
  String shareGetFirstAbout(String size) {
    return 'Get it first · about $size';
  }

  @override
  String get nameOfferTitle => 'Get an @name';

  @override
  String get nameOfferLine => 'So people can add you by name';

  @override
  String get nameOfferYours => 'Your @name';

  @override
  String handleRemoveLock(Object handle) {
    return 'Nobody can claim @$handle for 30 days.';
  }

  @override
  String handleRemoved(Object handle) {
    return '@$handle removed';
  }

  @override
  String get handleListOff => 'Off: people can still add you by typing your exact @name.';

  @override
  String get handleListOn => 'On: your @name shows up when people type part of it in search.';

  @override
  String get handleTakeBack => 'You let this go lately. Only you can take it back.';

  @override
  String get contactWhoTheyAre => 'Who they are';

  @override
  String get contactWordsAreTheirs => 'Their three words. The safety number proves it is them.';
}
