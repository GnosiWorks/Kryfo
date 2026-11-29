// SPDX-License-Identifier: GPL-3.0-or-later
// generated from lib/l10n/app_en.arb by the l10n tools: every english key
// renders exactly as the arb says, plurals at 0, 1, 2 and 5.
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/l10n/l10n.dart';

void main() {
  test('english keys render as app_en.arb says', () {
    final l = l10n;
    expect(
      l.modesPickHow,
      "Pick how your messages travel. You can change it any time.",
    );
    expect(l.modesPrivate, "Private");
    expect(l.modesPrivateTag, "Tor · bridges when needed");
    expect(
      l.modesPrivateLine,
      "Nobody learns your IP address or who you are, not even our servers. Finds a way around blocks by itself.",
    );
    expect(l.modesDefault, "Default");
    expect(l.modesFastTag, "Straight to our servers");
    expect(
      l.modesFastLine,
      "Skips Tor, so messages arrive quicker and use less battery. Our servers see your IP address only while you're connected, and never log or keep it. Your contacts never see it. Your network can see that you connect to Kryfo.",
    );
    expect(l.modesFastConnected, "Fast · connected");
    expect(l.modesFastConnecting, "Fast · connecting");
    expect(l.modesFastDown, "Fast · our servers aren't answering");
    expect(
      l.modesBackupReady,
      "A backup is always ready, so you stay connected even if one goes down.",
    );
    expect(l.modesDetails, "Details");
    expect(
      l.modesBothLine,
      "Both keep every message end-to-end encrypted. Only who can see your IP address changes.",
    );
    expect(l.modesConnectionBridges, "Connection and bridges");
    expect(l.modesWhatServersSee, "What our servers can see");
    expect(l.serversTitle, "Fast servers");
    expect(
      l.serversLine,
      "Every message goes to both servers at once. Whichever answers first carries it, and the other takes over if one stops.",
    );
    expect(l.serversOne, "Server 1");
    expect(l.serversTwo, "Server 2 · second provider");
    expect(l.serversConnected, "Connected");
    expect(l.serversConnecting, "Connecting");
    expect(l.serversNotAnswering, "Not answering");
    expect(l.serversMs(42), "42 ms");
    expect(l.serversQuicker, "Quicker");
    expect(l.serversBackups, "Public relays");
    expect(
      l.serversBackupsLine,
      "Used while Server 1 is down, and only through Tor, so they never see your IP address.",
    );
    expect(l.serversStandingBy, "Standing by");
    expect(l.serversInUse, "In use");
    expect(l.homeMergedTitle, "Relay and Fast are one now");
    expect(
      l.homeMergedLine,
      "You're on Fast. A backup server is always ready, so you stay connected even if one goes down. Our servers see your IP address, never what you say.",
    );
    expect(l.homeMergedGotIt, "Got it");
    expect(l.homeMergedUsePrivate, "Use Private instead");
    expect(l.homeOursDownTitle, "Our servers aren't answering");
    expect(
      l.homeOursDownLine,
      "After a few minutes, when Tor gets through, messages also go through public relays, and back through our servers as soon as one answers.",
    );
    expect(l.homeUsePrivate, "Use Private");
    expect(l.homeSwitchedToPrivate, "Switched to Private");
    expect(l.homeUseFast, "Use Fast");
    expect(l.homeSwitchedToFastRoute, "Switched to Fast");
    expect(
      l.bridgesBridgeFirstFastSeen,
      "Let Kryfo find a bridge that gets through. Fast works too, but this network can see you connect to Kryfo.",
    );
    expect(l.appServersNotAnswering, "Servers not answering");
    expect(l.settingsPrivateTor, "Private · Tor");
    expect(l.seenOurServers, "Our servers");
    expect(l.seenOurServersCould, "Our servers could");
    expect(
      l.seenIpWhy,
      "On Private everything leaves through Tor and our servers see an exit node, never you. On Fast the connection goes straight to our two servers: they see your IP address while you're connected and keep no record of it. While the first one is down, Fast also uses public relays, only through Tor.",
    );
    expect(l.atmosphereNone, "None");
    expect(l.atmosphereEmber, "Ember");
    expect(l.atmosphereDusk, "Dusk");
    expect(l.atmosphereMoss, "Moss");
    expect(l.atmosphereRose, "Rose");
    expect(l.atmosphereDots, "Dots");
    expect(l.atmosphereGrid, "Grid");
    expect(l.atmosphereWaves, "Waves");
    expect(l.atmosphereRain, "Rain");
    expect(l.atmosphereLateNight, "Late night");
    expect(l.atmosphereWarmAfternoon, "Warm afternoon");
    expect(l.atmosphereSnow, "Snow");
    expect(l.atmosphereDesert, "Desert");
    expect(l.atmospherePaper, "Paper");
    expect(
      l.backupThatPassphraseDoesNot,
      "That passphrase does not open this file",
    );
    expect(l.backupThatFileIsNot, "That file is not a Kryfo backup");
    expect(
      l.backupThisBackupIsFrom,
      "This backup is from a newer Kryfo. Update the app, then try again",
    );
    expect(
      l.backupThisFileIsDamaged,
      "This file is damaged and cannot be read",
    );
    expect(l.backupCouldNotMakeThe, "Could not make the key");
    expect(l.contactCardMessageMeOn, "Message me on");
    expect(
      l.contactCardMessageMeOnKryfo("<haloId>"),
      "Message me on Kryfo · <haloId>",
    );
    expect(l.contactStatusBlocked, "Blocked");
    expect(l.contactStatusKeysVerifiedInPerson, "Keys verified in person");
    expect(l.contactStatusWaitingInRequests, "Waiting in requests");
    expect(l.deliveryModeAlwaysOn, "Always on");
    expect(l.deliveryModeCheckIns, "Check-ins");
    expect(l.deliveryModeThroughAHelperApp, "Through a helper app");
    expect(l.deliveryModeNotYet, "not yet");
    expect(l.deliveryModeJustNow, "just now");
    expect(l.deliveryModeMinAgo(0), "0 min ago");
    expect(l.deliveryModeMinAgo(1), "1 min ago");
    expect(l.deliveryModeMinAgo(2), "2 min ago");
    expect(l.deliveryModeMinAgo(5), "5 min ago");
    expect(l.deliveryMode1HourAgo(0), "0 hours ago");
    expect(l.deliveryMode1HourAgo(1), "1 hour ago");
    expect(l.deliveryMode1HourAgo(2), "2 hours ago");
    expect(l.deliveryMode1HourAgo(5), "5 hours ago");
    expect(l.deliveryModeYesterday, "yesterday");
    expect(l.deliveryModeDaysAgo(0), "0 days ago");
    expect(l.deliveryModeDaysAgo(1), "1 day ago");
    expect(l.deliveryModeDaysAgo(2), "2 days ago");
    expect(l.deliveryModeDaysAgo(5), "5 days ago");
    expect(l.deliveryModeConnected, "Connected");
    expect(l.deliveryModeConnecting, "Connecting");
    expect(l.deliveryModeNotConnected, "Not connected");
    expect(l.deliveryModeCheckingNow, "Checking now");
    expect(l.deliveryModeLastCheckIn("<agoLine>"), "last check-in <agoLine>");
    expect(l.deliveryModeNoCheckInYet, "no check-in yet");
    expect(l.deliveryModeConnectedNow("<last>"), "Connected now · <last>");
    expect(l.deliveryModeConnecting2("<last>"), "Connecting · <last>");
    expect(l.deliveryModeNoCheckInYet2, "No check-in yet");
    expect(l.deliveryModeLastChecked("<agoLine>"), "Last checked <agoLine>");
    expect(l.deliveryModeAHelperApp, "a helper app");
    expect(
      l.deliveryModeWokenByNoWake("<who>"),
      "Woken by <who> · no wake-up yet",
    );
    expect(
      l.deliveryModeWokenByLastWake("<who>", "<agoLine>"),
      "Woken by <who> · last wake-up <agoLine>",
    );
    expect(l.introBudgetTomorrow, "tomorrow");
    expect(l.introBudgetInDays(0), "in 0 days");
    expect(l.introBudgetInDays(1), "in 1 day");
    expect(l.introBudgetInDays(2), "in 2 days");
    expect(l.introBudgetInDays(5), "in 5 days");
    expect(l.introBudgetInAnHour, "in an hour");
    expect(l.introBudgetInHours(0), "in 0 hours");
    expect(l.introBudgetInHours(1), "in 1 hour");
    expect(l.introBudgetInHours(2), "in 2 hours");
    expect(l.introBudgetInHours(5), "in 5 hours");
    expect(l.introBudgetInAFewMinutes, "in a few minutes");
    expect(l.lockStateUnlockKryfo, "Unlock Kryfo");
    expect(l.appInvalidUri, "Invalid uri");
    expect(l.appBundleError("<e>"), "Bundle error: <e>");
    expect(l.appAlreadySaved("<parsed>"), "Already saved: <parsed>");
    expect(l.appLongWindow("<line>"), "<line> long window");
    expect(
      l.appOf("<line>", 0, 0, "<c>", 0, 0),
      "<line> (0 of 0, connect <c>s, 0 pages, 0 events)",
    );
    expect(
      l.appOf("<line>", 0, 0, "<c>", 0, 1),
      "<line> (0 of 0, connect <c>s, 0 pages, 1 event)",
    );
    expect(
      l.appOf("<line>", 0, 0, "<c>", 0, 2),
      "<line> (0 of 0, connect <c>s, 0 pages, 2 events)",
    );
    expect(
      l.appOf("<line>", 0, 0, "<c>", 0, 5),
      "<line> (0 of 0, connect <c>s, 0 pages, 5 events)",
    );
    expect(
      l.appOf("<line>", 0, 0, "<c>", 1, 0),
      "<line> (0 of 0, connect <c>s, 1 page, 0 events)",
    );
    expect(
      l.appOf("<line>", 0, 0, "<c>", 1, 1),
      "<line> (0 of 0, connect <c>s, 1 page, 1 event)",
    );
    expect(
      l.appOf("<line>", 0, 0, "<c>", 1, 2),
      "<line> (0 of 0, connect <c>s, 1 page, 2 events)",
    );
    expect(
      l.appOf("<line>", 0, 0, "<c>", 1, 5),
      "<line> (0 of 0, connect <c>s, 1 page, 5 events)",
    );
    expect(
      l.appOf("<line>", 0, 0, "<c>", 2, 0),
      "<line> (0 of 0, connect <c>s, 2 pages, 0 events)",
    );
    expect(
      l.appOf("<line>", 0, 0, "<c>", 2, 1),
      "<line> (0 of 0, connect <c>s, 2 pages, 1 event)",
    );
    expect(
      l.appOf("<line>", 0, 0, "<c>", 2, 2),
      "<line> (0 of 0, connect <c>s, 2 pages, 2 events)",
    );
    expect(
      l.appOf("<line>", 0, 0, "<c>", 2, 5),
      "<line> (0 of 0, connect <c>s, 2 pages, 5 events)",
    );
    expect(
      l.appOf("<line>", 0, 0, "<c>", 5, 0),
      "<line> (0 of 0, connect <c>s, 5 pages, 0 events)",
    );
    expect(
      l.appOf("<line>", 0, 0, "<c>", 5, 1),
      "<line> (0 of 0, connect <c>s, 5 pages, 1 event)",
    );
    expect(
      l.appOf("<line>", 0, 0, "<c>", 5, 2),
      "<line> (0 of 0, connect <c>s, 5 pages, 2 events)",
    );
    expect(
      l.appOf("<line>", 0, 0, "<c>", 5, 5),
      "<line> (0 of 0, connect <c>s, 5 pages, 5 events)",
    );
    expect(
      l.appConnectSPagesEvents("<line>", "<c>", 0, 0),
      "<line> (connect <c>s, 0 pages, 0 events)",
    );
    expect(
      l.appConnectSPagesEvents("<line>", "<c>", 0, 1),
      "<line> (connect <c>s, 0 pages, 1 event)",
    );
    expect(
      l.appConnectSPagesEvents("<line>", "<c>", 0, 2),
      "<line> (connect <c>s, 0 pages, 2 events)",
    );
    expect(
      l.appConnectSPagesEvents("<line>", "<c>", 0, 5),
      "<line> (connect <c>s, 0 pages, 5 events)",
    );
    expect(
      l.appConnectSPagesEvents("<line>", "<c>", 1, 0),
      "<line> (connect <c>s, 1 page, 0 events)",
    );
    expect(
      l.appConnectSPagesEvents("<line>", "<c>", 1, 1),
      "<line> (connect <c>s, 1 page, 1 event)",
    );
    expect(
      l.appConnectSPagesEvents("<line>", "<c>", 1, 2),
      "<line> (connect <c>s, 1 page, 2 events)",
    );
    expect(
      l.appConnectSPagesEvents("<line>", "<c>", 1, 5),
      "<line> (connect <c>s, 1 page, 5 events)",
    );
    expect(
      l.appConnectSPagesEvents("<line>", "<c>", 2, 0),
      "<line> (connect <c>s, 2 pages, 0 events)",
    );
    expect(
      l.appConnectSPagesEvents("<line>", "<c>", 2, 1),
      "<line> (connect <c>s, 2 pages, 1 event)",
    );
    expect(
      l.appConnectSPagesEvents("<line>", "<c>", 2, 2),
      "<line> (connect <c>s, 2 pages, 2 events)",
    );
    expect(
      l.appConnectSPagesEvents("<line>", "<c>", 2, 5),
      "<line> (connect <c>s, 2 pages, 5 events)",
    );
    expect(
      l.appConnectSPagesEvents("<line>", "<c>", 5, 0),
      "<line> (connect <c>s, 5 pages, 0 events)",
    );
    expect(
      l.appConnectSPagesEvents("<line>", "<c>", 5, 1),
      "<line> (connect <c>s, 5 pages, 1 event)",
    );
    expect(
      l.appConnectSPagesEvents("<line>", "<c>", 5, 2),
      "<line> (connect <c>s, 5 pages, 2 events)",
    );
    expect(
      l.appConnectSPagesEvents("<line>", "<c>", 5, 5),
      "<line> (connect <c>s, 5 pages, 5 events)",
    );
    expect(l.appSDropped("<host>", "<secs>"), "<host> <secs>s dropped");
    expect(l.appS("<host>", "<secs>"), "<host> <secs>s");
    expect(l.appTorWouldNotWake, "Tor would not wake");
    expect(l.appCheckStarted, "Started");
    expect(l.appTorNotReadyIn, "Tor not ready in 75s");
    expect(l.appOk, "OK");
    expect(l.appOkNoRelayBegan, "OK, no relay began");
    expect(l.appOkCapped, "OK, capped");
    expect(l.appSBy("<how>", 0, "push"), "<how>, 0s, by push");
    expect(l.appSBy("<how>", 0, "other"), "<how>, 0s, by job");
    expect(l.appSBy("<how>", 1, "push"), "<how>, 1s, by push");
    expect(l.appSBy("<how>", 1, "other"), "<how>, 1s, by job");
    expect(l.appSBy("<how>", 2, "push"), "<how>, 2s, by push");
    expect(l.appSBy("<how>", 2, "other"), "<how>, 2s, by job");
    expect(l.appSBy("<how>", 5, "push"), "<how>, 5s, by push");
    expect(l.appSBy("<how>", 5, "other"), "<how>, 5s, by job");
    expect(
      l.appAnAttachmentCouldNot,
      "An attachment could not be saved on this phone",
    );
    expect(l.appGroup2, "Group");
    expect(l.appVoiceMessage, "Voice message");
    expect(l.appPhoto, "Photo");
    expect(l.appNewRequest, "New request");
    expect(l.appSomeoneYouHaveNot, "Someone you have not added wrote to you");
    expect(l.appSettingUpYourKeys, "Setting up your keys");
    expect(l.appOpeningYourChats, "Opening your chats");
    expect(l.appStartingTor, "Starting Tor");
    expect(
      l.appTimedMessagesAreNot,
      "Timed messages are not clearing. Restart Kryfo",
    );
    expect(l.appVoiceMessage2, "Voice message");
    expect(l.appYou("<body>"), "You: <body>");
    expect(l.appThisRoomHasAlready, "This room has already expired");
    expect(l.appYouAreAlreadyIn, "You are already in this room");
    expect(l.appCouldNotMakeA, "Could not make a room key");
    expect(l.appJoined("<linkName>"), "Joined <linkName>");
    expect(l.roomJoinWaitingToJoin, "Waiting to join");
    expect(l.roomJoinNotAnswering, "Not answering");
    expect(l.roomJoinWaitingFor("<room>"), "Waiting for <room> to let you in…");
    expect(l.roomJoinWaitingLine, "You can write here once you are in.");
    expect(l.roomJoinNoAnswer, "This room isn't answering.");
    expect(l.roomJoinMayHaveEnded, "It may have ended.");
    expect(l.appBooting, "Booting...");
    expect(l.appSettingUpYourIdentity, "Setting up your identity...");
    expect(l.appAddSomeone, "Add someone");
    expect(
      l.appScanTheirCodeOr,
      "Scan their code, or paste what they gave you: a link, an @name, or a room link.",
    );
    expect(l.appScanTheirCode, "Scan their code");
    expect(l.appAKryfoLinkA, "A Kryfo link, a room link or @name");
    expect(l.appAddThem, "Add them");
    expect(l.appEveryWayToAdd, "Every way to add someone");
    expect(
      l.appShowYourCodeSend,
      "Show your code, send a link, claim an @name",
    );
    expect(l.appHelloFromTheOther, "Hello from the other side");
    expect(l.appIdentityRestored, "Identity restored");
    expect(l.appIdentityCreated, "Identity created");
    expect(l.appStartingTor30s, "Starting Tor (~30s)...");
    expect(l.appScanOrImportA, "Scan or import a peer first");
    expect(l.appEncryptingSending30s, "Encrypting + sending (~30s)...");
    expect(l.appTapStartListeningFirst, "Tap start listening first");
    expect(l.appYourKryfo, "Your Kryfo");
    expect(l.appUriCopied, "Uri copied");
    expect(l.appCopyUri, "Copy uri");
    expect(l.appAddAKryfo, "Add a Kryfo");
    expect(l.appScanQr, "Scan qr");
    expect(l.appPairingCode, "Pairing code");
    expect(l.appOrPaste, "- Or paste -");
    expect(l.commonCancel, "Cancel");
    expect(l.appImport, "Import");
    expect(l.appDev, "Dev");
    expect(l.appYourKryfo2, "Your Kryfo:");
    expect(l.appRestoredFromDisk, "Restored from disk");
    expect(l.appStartListening, "Start listening");
    expect(l.appListening, "Listening");
    expect(l.appShowMyQr, "Show my qr");
    expect(l.appImportPeer, "Import peer");
    expect(l.appPeer, "Peer:");
    expect(l.appMessageWillBeEncrypted, "Message (will be encrypted)");
    expect(l.appEncryptSend, "Encrypt + send");
    expect(l.appStatus("<status>"), "Status: <status>");
    expect(l.appSpeedPrivacy, "Speed & privacy →");
    expect(l.appDisableAppLock, "Disable app lock?");
    expect(
      l.appThePinWillBe,
      "The PIN will be removed. Anyone with your phone will see Kryfo when they open it.",
    );
    expect(l.appDisable, "Disable");
    expect(l.appAppLockOn, "App lock · on →");
    expect(l.appAppLockOff, "App lock · off →");
    expect(l.appTorIsOff, "Tor is off");
    expect(l.appConnectedRoutedThrough3, "Connected · routed through 3 relays");
    expect(
      l.appReadyToChatAddressFinishing,
      "Ready to chat · address finishing",
    );
    expect(l.appStartingTorPct("<pct>"), "Starting Tor · <pct>");
    expect(l.appTor, "Tor");
    expect(l.appTorIsOffTurn, "Tor is off. Turn it on to connect privately.");
    expect(
      l.appTheFirstConnectionTakes,
      "The first connection takes a minute or two while Tor builds a private route. After that it is cached, so opening Kryfo later is much faster.",
    );
    expect(
      l.appTorNoRelayYet,
      "Tor is up, but no relay is answering yet. Kryfo keeps trying, and messages wait here until one does.",
    );
    expect(
      l.appRelayAndFastModes,
      "Fast skips Tor and is quicker. It is in settings, under speed & privacy, and says what it costs.",
    );
    expect(l.appOffline, "Offline");
    expect(l.appTorOff, "Tor off");
    expect(l.appTorReady, "Tor ready");
    expect(l.appConnecting2, "Connecting");
    expect(
      l.mediaProgressPausedOfWaitingFor("<count>", "<count2>"),
      "Paused · <count> of <count2> · waiting for the rest",
    );
    expect(l.mediaProgressReceivingMedia("<v>"), "Receiving media · <v>");
    expect(l.mediaProgressCancelSending, "Cancel sending");
    expect(l.metaReaderEndsBeforeItShould, "ends before it should");
    expect(l.metaReaderCouldNotBeRead, "could not be read");
    expect(l.metaReaderExifThatCannotBe, "exif that cannot be read");
    expect(l.metaReaderSamsungTrailer, "samsung trailer");
    expect(l.metaReaderChunk("<type>"), "chunk <type>");
    expect(l.metaReaderExifFlagSet, "exif flag set");
    expect(l.metaReaderXmpFlagSet, "xmp flag set");
    expect(l.metaReaderAppBlock("<id>"), "app block <id>");
    expect(l.metaReaderUuidBox, "uuid box");
    expect(l.metaReaderBox("<printable>"), "<printable> box");
    expect(l.metaReaderAttachedData, "attached data");
    expect(l.metaReaderItem("<printable>"), "<printable> item");
    expect(
      l.miuiAutostartAlreadyAllowedToRun,
      "Already allowed to run in the background",
    );
    expect(l.miuiAutostartLetKryfoRunIn, "Let Kryfo run in the background");
    expect(
      l.miuiAutostartYourPhonePausesApps,
      "Your phone pauses apps to save battery. Without an exception, Kryfo cannot receive messages while it is closed.",
    );
    expect(l.commonAllow, "Allow");
    expect(l.commonSkip, "Skip");
    expect(l.batteryGuideXiaomiTitle, "Keep Kryfo running");
    expect(
      l.batteryGuideXiaomi,
      "Xiaomi stops apps in the background, even with autostart on. To keep messages coming:",
    );
    expect(l.batteryGuideXiaomiStep1, "Autostart: turn it on for Kryfo.");
    expect(
      l.batteryGuideXiaomiStep2,
      "Battery saver: set Kryfo to No restrictions.",
    );
    expect(
      l.batteryGuideXiaomiStep3,
      "Recent apps: press and hold Kryfo and tap the lock, so Clear all and the phone's cleanup leave it running.",
    );
    expect(
      l.batteryGuideXiaomiAfter,
      "If your phone stops Kryfo anyway, nothing arrives until you open it again.",
    );
    expect(l.miuiAutostartOpenSettings, "Open settings");
    expect(
      l.miuiAutostartCouldnTOpenIt,
      "Couldn't open it. Look for autostart in phone settings",
    );
    expect(
      l.notificationsNewEncryptedMessagesFrom,
      "New encrypted messages from your contacts",
    );
    expect(l.notificationsNewMessage, "New message");
    expect(
      l.notificationsNewEncryptedMessagesFromYourContacts,
      "New encrypted messages from your contacts",
    );
    expect(l.notificationsNewMessage2, "New message");
    expect(l.notificationsEncrypted, "Encrypted");
    expect(l.rooms24h, "24h");
    expect(l.roomsD("<inDays>"), "<inDays>d");
    expect(l.roomsH("<inHours>"), "<inHours>h");
    expect(l.rooms24Hours, "24 hours");
    expect(l.roomsDays(0), "0 days");
    expect(l.roomsDays(1), "1 day");
    expect(l.roomsDays(2), "2 days");
    expect(l.roomsDays(5), "5 days");
    expect(l.roomsAnHour, "an hour");
    expect(l.roomsAboutAnHour, "about an hour");
    expect(l.roomsHours(0), "0 hours");
    expect(l.roomsHours(1), "1 hour");
    expect(l.roomsHours(2), "2 hours");
    expect(l.roomsHours(5), "5 hours");
    expect(l.roomsAboutHours(0), "about 0 hours");
    expect(l.roomsAboutHours(1), "about 1 hour");
    expect(l.roomsAboutHours(2), "about 2 hours");
    expect(l.roomsAboutHours(5), "about 5 hours");
    expect(l.roomsMinutes(0), "0 minutes");
    expect(l.roomsMinutes(1), "1 minute");
    expect(l.roomsMinutes(2), "2 minutes");
    expect(l.roomsMinutes(5), "5 minutes");
    expect(l.roomsAMinute, "a minute");
    expect(l.roomsExpired, "Expired");
    expect(l.roomsDH("<inDays>", "<h>"), "<inDays>d <h>h");
    expect(l.roomsHM("<inHours>", "<m>"), "<inHours>h <m>m");
    expect(l.roomsM("<inMinutes>"), "<inMinutes>m");
    expect(
      l.scamShieldNameMatchesYourContact("<shown>"),
      "Name matches your contact <shown>",
    );
    expect(
      l.scamShieldLinksToALookalike,
      "Links to a lookalike of a well-known site",
    );
    expect(l.commonBack, "Back");
    expect(l.archivedArchived, "Archived");
    expect(l.archivedCount0, "No");
    expect(l.archivedCount1, "One");
    expect(l.archivedCount2, "Two");
    expect(l.archivedCount3, "Three");
    expect(l.archivedCount4, "Four");
    expect(l.archivedCount5, "Five");
    expect(l.archivedCount6, "Six");
    expect(l.archivedCount7, "Seven");
    expect(l.archivedCount8, "Eight");
    expect(l.archivedCount9, "Nine");
    expect(l.archivedCount10, "Ten");
    expect(
      l.archivedChatRestingHereIt,
      "Chat resting here. It stays quiet until they write, then comes back to the top.",
    );
    expect(
      l.archivedChatsRestingHere,
      "Chats resting here. They stay quiet until someone writes, then come back to the top.",
    );
    expect(l.archivedNothingArchived, "Nothing archived");
    expect(
      l.archivedArchivedChatsAreStill,
      "Archived chats are still end-to-end encrypted",
    );
    expect(l.archivedUnarchive, "Unarchive");
    expect(
      l.avatarPickerThePeopleYouMessage,
      "The people you message see this too",
    );
    expect(l.avatarPickerBackToYourInitial, "Back to your initial");
    expect(l.avatarPickerThatOneIsYours, "That one is yours");
    expect(l.avatarPickerPickAFace, "Pick a face");
    expect(l.commonSave, "Save");
    expect(
      l.backupPassphraseMustBeAt,
      "Passphrase must be at least 12 characters",
    );
    expect(l.backupPassphrasesDonTMatch, "Passphrases don't match");
    expect(
      l.backupBackupSavedKeepThe,
      "Backup saved · keep the passphrase safe",
    );
    expect(l.backupKryfoBackup, "Kryfo backup");
    expect(
      l.backupYourEncryptedKryfoBackup,
      "Your encrypted Kryfo backup. Keep this file and your passphrase safe. You need both to restore.",
    );
    expect(l.backupBackUpKryfo, "Back up Kryfo");
    expect(l.backupBackUp, "Back up");
    expect(
      l.backupACopyToKeep,
      "A copy to keep. This phone carries on as it is.",
    );
    expect(l.backupMoveToAnotherDevice, "Move to another device");
    expect(
      l.backupTheFileTakesThis,
      "The file takes this identity with it. Once it is made, this phone stops: nothing new arrives here, and nothing sent from here reaches anyone.",
    );
    expect(
      l.backupOneEncryptedFileYour,
      "One encrypted file: your identity, your contacts, every message, and every photo, voice note and file. Import it on the other device with the passphrase. Until you do, you can still change your mind and stay on this phone.",
    );
    expect(
      l.backupOneEncryptedFileYourIdentityYour,
      "One encrypted file: your identity, your contacts, every message, and every photo, voice note and file on this phone right now. Anything said after today is not in it, so make another when it matters. To restore you need the file and the passphrase, both.",
    );
    expect(l.backupPassphrase, "Passphrase");
    expect(l.backupConfirmPassphrase, "Confirm passphrase");
    expect(l.backupWriting("<progress>"), "Writing… <progress>");
    expect(l.backupCreating, "Creating…");
    expect(l.backupMakeTheFileAnd, "Make the file and move");
    expect(l.backupCreateBackup, "Create backup");
    expect(l.backupNotMade, "The backup could not be made. Try again.");
    expect(l.blockedBlocked, "Blocked");
    expect(l.blockedNoOneIsBlocked, "No one is blocked");
    expect(l.commonUnblock, "Unblock");
    expect(l.bridgesConnected, "Connected");
    expect(l.bridgesPasteFromClipboard, "Paste from clipboard");
    expect(l.bridges1LineSaved(0), "0 lines saved");
    expect(l.bridges1LineSaved(1), "1 line saved");
    expect(l.bridges1LineSaved(2), "2 lines saved");
    expect(l.bridges1LineSaved(5), "5 lines saved");
    expect(l.cameraNoCameraOnThis, "No camera on this phone");
    expect(l.cameraCameraNotAvailable, "Camera not available");
    expect(l.cameraCameraPermissionIsOff, "Camera permission is off");
    expect(l.cameraOpenSettings, "Open settings");
    expect(l.cameraCouldNotStripThat, "Could not strip that photo, dropped it");
    expect(l.cameraNoPhotoCameOut, "No photo came out");
    expect(l.cameraCouldNotStartRecording, "Could not start recording");
    expect(l.cameraTheRecordingWasLost, "The recording was lost");
    expect(l.cameraACopyIsIn, "A copy is in your photos");
    expect(l.cameraCouldNotSaveA, "Could not save a copy on this phone");
    expect(l.cameraTooLongForA, "Too long for a message · 50 MB max");
    expect(l.cameraNeverSavedToYour, "Never saved to your photos");
    expect(l.cameraNoExifNeverSaved, "No EXIF, never saved to your photos");
    expect(l.cameraRec, "Rec");
    expect(l.cameraSwitchCamera, "Switch camera");
    expect(l.cameraStopRecording, "Stop recording");
    expect(l.cameraStartRecording, "Start recording");
    expect(l.cameraTakeAPhoto, "Take a photo");
    expect(l.cameraKeepACopy, "Keep a copy");
    expect(l.cameraUseThis, "Use this");
    expect(
      l.chatYouAreOfflineThis,
      "You are offline · this sends itself when you reconnect",
    );
    expect(
      l.chatStillConnectingToTor,
      "Still connecting to Tor · it'll go out on its own",
    );
    expect(l.chatS("<seconds>"), "<seconds>s");
    expect(l.chatM("<seconds>"), "<seconds>m");
    expect(l.chatH("<seconds>"), "<seconds>h");
    expect(l.chatD("<seconds>"), "<seconds>d");
    expect(l.chat0s, "0s");
    expect(l.chatHM("<h>", "<m>"), "<h>h <m>m");
    expect(l.chatMS("<m>", "<s>"), "<m>m <s>s");
    expect(l.chatS2("<s>"), "<s>s");
    expect(l.chatNewMessages, "New messages");
    expect(l.chatEarlierMessagesArrived(0), "0 earlier messages arrived");
    expect(l.chatEarlierMessagesArrived(1), "1 earlier message arrived");
    expect(l.chatEarlierMessagesArrived(2), "2 earlier messages arrived");
    expect(l.chatEarlierMessagesArrived(5), "5 earlier messages arrived");
    expect(l.chatUnsave, "Unsave");
    expect(l.chatForward, "Forward");
    expect(l.commonShare, "Share");
    expect(l.commonCopied, "Copied");
    expect(l.commonCopy, "Copy");
    expect(l.chatUnpin, "Unpin");
    expect(l.chatPin, "Pin");
    expect(l.chatStopSending, "Stop sending");
    expect(l.chatUnsend, "Unsend");
    expect(l.commonEdit, "Edit");
    expect(l.chatYou, "You");
    expect(l.chatUnsendMessage, "Unsend message");
    expect(l.chatItDisappearsWithNo, "Deleted for everyone.");
    expect(l.chatAlbumItDisappearsWithNo, "Deleted for everyone.");
    expect(l.chatThisChatHasPins(0), "This chat has 0 pins already");
    expect(l.chatThisChatHasPins(1), "This chat has 1 pin already");
    expect(l.chatThisChatHasPins(2), "This chat has 2 pins already");
    expect(l.chatThisChatHasPins(5), "This chat has 5 pins already");
    expect(l.chatUnpinThisMessage, "Unpin this message?");
    expect(l.chatPinThisMessage, "Pin this message?");
    expect(
      l.chatItLeavesThePinned,
      "It leaves the pinned list for both of you.",
    );
    expect(
      l.chatItGoesUnderThe,
      "It goes under the pin at the top of the chat, for both of you.",
    );
    expect(l.chatPinIt, "Pin it");
    expect(l.chatNotNow, "Not now");
    expect(l.chatEditMessage, "Edit message");
    expect(l.chat30Seconds, "30 seconds");
    expect(l.chat1Minute, "1 minute");
    expect(l.chat5Minutes, "5 minutes");
    expect(l.chat1Hour, "1 hour");
    expect(l.chat24Hours, "24 hours");
    expect(l.chatGhostTimer, "Timed messages");
    expect(
      l.chatHowLongAfterReading,
      "How long after they're read do messages burn? Yours count from when you send them.",
    );
    expect(l.chatCamera, "Camera");
    expect(l.chatNoExifNeverSaved, "No exif, never saved to your photos");
    expect(l.chatGallery, "Gallery");
    expect(l.chatVideo, "Video");
    expect(l.chatGifFromPhone, "Gif from phone");
    expect(l.chatFile2, "File");
    expect(l.chatSendThis(1), "Send this file?");
    expect(l.chatSendThis(2), "Send these files?");
    expect(l.chatSendIt, "Send it");
    expect(l.chatCouldNotReadThat, "Could not read that file");
    expect(l.chatCouldNotCleanThat, "Could not clean that video");
    expect(l.chatGifTooBig8, "Gif too big · 8 mb max");
    expect(l.chatCouldNotCleanThatGif, "Could not clean that gif");
    expect(l.chatTorIsNotUp, "Tor isn't connected yet · no link preview");
    expect(l.chatCouldnTReachIt, "Couldn't reach the page · no link preview");
    expect(l.chatNoTitleCameBack, "That page has no title · no link preview");
    expect(l.chatCouldnTFetchIt, "Couldn't load a preview");
    expect(l.chatNoSignalSessionRe, "No signal session: pair again");
    expect(l.chatMessageUnavailable, "Message unavailable");
    expect(l.chatYou2, "You");
    expect(l.chatThem, "Them");
    expect(l.chatVoiceMessage, "Voice message");
    expect(l.chatQuotedPhoto, "Photo");
    expect(l.chatViewContact, "View contact");
    expect(l.chatUnmuteNotifications, "Unmute notifications");
    expect(l.chatMuteNotifications, "Mute notifications");
    expect(l.chatArchiveChat, "Archive chat");
    expect(l.chatWallpaper, "Wallpaper");
    expect(l.chatClearChatTitle, "Clear chat");
    expect(l.chatNoteOnThisContact, "Note on this contact");
    expect(l.chatPinToTop, "Pin to top");
    expect(l.chatBlockContact, "Block contact");
    expect(l.chatUnpinned, "Unpinned");
    expect(l.chatPinnedToTop, "Pinned to top");
    expect(
      l.chatJustForYouNever,
      "Just for you. Never sent, never leaves this phone.",
    );
    expect(l.chatAQuietReminder, "A quiet reminder…");
    expect(l.chatNoteSaved, "Note saved");
    expect(
      l.chatEveryMessageHereIs,
      "Every message here is erased from this phone. This only clears your copy. It does not touch their device.",
    );
    expect(l.chatClear, "Clear");
    expect(l.chatBlockThisContact, "Block this contact?");
    expect(
      l.chatTheirMessagesStopArriving,
      "Their messages stop arriving and they disappear from your chats. They're never told. You can unblock anytime from settings.",
    );
    expect(l.commonBlock, "Block");
    expect(l.chatSaved, "Saved");
    expect(l.chatRemovedFromSaved, "Removed from saved");
    expect(l.chatForwardTo, "Forward to");
    expect(l.chatNoContactsToForward, "No contacts to forward to");
    expect(l.chatToday, "Today");
    expect(l.chatYesterday, "Yesterday");
    expect(l.chatThisMessageCanT, "This message can't be shown");
    expect(l.chatJumpToTheNewest, "Jump to the newest");
    expect(
      l.chatBuildingAPrivateRoute,
      "Building a private route · first connect is the slow one, later ones are quick. Anything you send now is queued and delivers itself.",
    );
    expect(
      l.chatTheNextPhotoYou,
      "The next photo you send opens protected · Kryfo blocks screenshots of it",
    );
    expect(l.chatPhotoProtectionOff, "Photo protection off");
    expect(
      l.chatAcceptToReplyThey,
      "Accept to reply. Until you do, they can send one more message.",
    );
    expect(
      l.chatIntroducedYouAcceptTo("<introducer>"),
      "<introducer> introduced you. Accept to reply.",
    );
    expect(
      l.chatIntroducedYouSayHello("<vouchNames>"),
      "<vouchNames> introduced you. Say hello. They got your card too.",
    );
    expect(l.chatIntroduceTo, "Introduce to...");
    expect(l.chatAcceptThemFirst, "Accept them first");
    expect(l.chatMessageRequest, "Message request");
    expect(
      l.chatSeesInRequests,
      "They see it in their requests and can accept.",
    );
    expect(l.chatWaitingForThemTo, "Waiting for them to accept your request");
    expect(l.chatTheyMayNotKnow, "They may not know you accepted");
    expect(l.chatYouBlockedThisContact, "You blocked this contact");
    expect(l.chatSupporter, "Supporter");
    expect(l.chatEncryptedDirect, "Encrypted · direct");
    expect(l.chatEncryptedOverTor, "Encrypted · over Tor");
    expect(l.chatSearchThisChat, "Search this chat");
    expect(l.chatContactOptions, "Contact options");
    expect(l.commonClose, "Close");
    expect(l.chatFindInConversation, "Find in conversation");
    expect(l.chatNoMatches, "No matches");
    expect(l.chatOf(0, 0), "*0* of 0 matches");
    expect(l.chatOf(0, 1), "*1* of 0 matches");
    expect(l.chatOf(0, 2), "*2* of 0 matches");
    expect(l.chatOf(0, 5), "*5* of 0 matches");
    expect(l.chatOf(1, 0), "*0* of 1 match");
    expect(l.chatOf(1, 1), "*1* of 1 match");
    expect(l.chatOf(1, 2), "*2* of 1 match");
    expect(l.chatOf(1, 5), "*5* of 1 match");
    expect(l.chatOf(2, 0), "*0* of 2 matches");
    expect(l.chatOf(2, 1), "*1* of 2 matches");
    expect(l.chatOf(2, 2), "*2* of 2 matches");
    expect(l.chatOf(2, 5), "*5* of 2 matches");
    expect(l.chatOf(5, 0), "*0* of 5 matches");
    expect(l.chatOf(5, 1), "*1* of 5 matches");
    expect(l.chatOf(5, 2), "*2* of 5 matches");
    expect(l.chatOf(5, 5), "*5* of 5 matches");
    expect(l.chatPreviousMatch, "Previous match");
    expect(l.chatNextMatch, "Next match");
    expect(l.chatPhotoUnavailable, "Photo unavailable");
    expect(l.chatDelivered, "Delivered");
    expect(l.chatEdited, "Edited");
    expect(l.chatFailedTapToRetry, "Failed · tap to retry");
    expect(l.chatReplyingTo, "Replying to them");
    expect(l.chatReplyingToYourself, "Replying to yourself");
    expect(l.chatReply, "Reply");
    expect(l.chatSayHi, "Say hi.");
    expect(l.chatJustTheTwoOf, "Just the two of you, end-to-end encrypted.");
    expect(l.chatSayHiSoThey, "Say hi so they see you");
    expect(
      l.chatTheyWonTKnow,
      "They won't know you added them until your first message arrives.",
    );
    expect(l.chatWave, "Wave");
    expect(l.chatMicPermissionNeeded, "Mic permission needed");
    expect(l.chatTheMicWouldNot, "The mic would not start. Try again");
    expect(l.chatReleaseToCancel, "Release to cancel");
    expect(l.chatVoiceHiddenSlideTo, "Voice hidden · slide to cancel");
    expect(l.chatSlideToCancel, "Slide to cancel");
    expect(l.chatGhostMode, "Timed messages");
    expect(l.chatMessagesBurnAfter("<humanBurn>"), "burn after <humanBurn>");
    expect(l.chatTimedMessages, "Timed messages");
    expect(l.chatOpenTheCamera, "Open the camera");
    expect(l.plusAdd, "Add to the chat");
    expect(l.plusPhotos, "Photos & videos");
    expect(l.plusFile, "File");
    expect(l.plusIntroduce, "Introduce someone");
    expect(l.plusSendFile, "Send a file");
    expect(l.chatMessage, "Message");
    expect(l.commonSend, "Send");
    expect(l.chatSecurityCodeChanged, "Security code changed");
    expect(
      l.chatMayHaveReinstalledOr("<peerName>"),
      "<peerName> may have reinstalled, or someone could be impersonating them. Compare safety numbers to be sure.",
    );
    expect(l.chatOk, "Ok");
    expect(l.chatVerify, "Verify");
    expect(l.cleanKryfoCanTClean, "Kryfo can’t clean this kind of file yet.");
    expect(l.cleanThisIsAMotion, "This is a motion photo.");
    expect(l.cleanThisPictureIsToo, "This picture is too large to clean here.");
    expect(l.cleanThisFileIsDamaged, "This file is damaged or cut short.");
    expect(l.cleanKryfoCouldNotMake, "Kryfo could not make this one clean.");
    expect(l.cleanNotEnoughRoomOn, "Not enough room on the phone.");
    expect(l.cleanKryfoCouldNotOpen, "Kryfo could not open that file.");
    expect(
      l.cleanItCleansJpegPng,
      "It cleans JPEG, PNG, WebP, HEIC, AVIF, GIF, MP4 and MOV. Nothing was changed.",
    );
    expect(
      l.cleanItHoldsAShort,
      "It holds a short video beside the picture, and Kryfo can’t clean that part yet. Turn motion off in your camera, or send a screenshot of it.",
    );
    expect(
      l.cleanPicturesOver64Mb,
      "Pictures over 64 MB are not cleaned on the phone. Nothing was changed.",
    );
    expect(
      l.cleanKryfoCouldNotRead,
      "Kryfo could not read it to the end, so it won’t call it clean. No copy was made.",
    );
    expect(
      l.cleanSomethingInsideIsOf,
      "Something inside is of a kind it does not know how to remove, so no copy was made.",
    );
    expect(
      l.cleanFreeSomeSpaceAnd,
      "Free some space and try again. Nothing was changed.",
    );
    expect(
      l.cleanTheAppThatShared,
      "The app that shared it may have taken it back. Try sharing it again.",
    );
    expect(l.cleanNoAppOnThis, "No app on this phone took the file.");
    expect(
      l.cleanCouldNotSaveIt,
      "Could not save it. Check the phone has room.",
    );
    expect(
      l.cleanTheOriginalIsGone,
      "The original is gone. The clean copy stays.",
    );
    expect(
      l.cleanAndroidWouldNotDelete,
      "Android would not delete it. Remove it from the gallery by hand.",
    );
    expect(l.cleanCleanCopy, "Clean copy");
    expect(l.cleanShareCleanCopy, "Share clean copy");
    expect(l.cleanSaveToGallery, "Save to gallery");
    expect(l.commonStop, "Stop");
    expect(l.cleanReadingTheFile, "Reading the file");
    expect(l.cleanCleaning, "Cleaning");
    expect(
      l.cleanOf("<prettySize>", "<prettySize2>"),
      "<prettySize> of <prettySize2>",
    );
    expect(l.cleanEverythingStaysOnThis, "Everything stays on this phone.");
    expect(l.cleanAlreadyClean, "Already clean.");
    expect(l.cleanClean, "Clean.");
    expect(l.cleanThereWasNothingTo, "There was nothing to find.");
    expect(l.cleanNothingLeftToFind, "Nothing left to find.");
    expect(l.cleanSameVideoSameQuality, "Same video, same quality");
    expect(l.cleanSamePictureSameQuality, "Same picture, same quality");
    expect(l.cleanRemoved("<label>"), "<label>, removed");
    expect(l.cleanRemoved2, "REMOVED");
    expect(
      l.cleanWithTheLocationInside,
      "with the location inside. Anyone who gets that one gets your street.",
    );
    expect(
      l.cleanWithEverythingItKnew,
      "with everything it knew still inside.",
    );
    expect(l.cleanOriginal, "ORIGINAL");
    expect(l.cleanClean2, "CLEAN");
    expect(l.cleanSavedToYourGallery, "Saved to your gallery.");
    expect(
      l.cleanTheOriginalIsStill("<what>"),
      "The original is still there too, <what>",
    );
    expect(
      l.cleanTheOriginalIsStillWhereIt("<what>"),
      "The original is still where it was, <what> Kryfo can’t remove it from here, so delete it in the app it came from.",
    );
    expect(l.cleanDeleteTheOriginal, "Delete the original");
    expect(l.cleanKeepBoth, "Keep both");
    expect(l.commonDone, "Done");
    expect(l.cleanAndroidWillAskYou, "ANDROID WILL ASK YOU TO CONFIRM");
    expect(l.contactYourNameForThem, "Your name for them");
    expect(
      l.contactStaysOnThisPhone,
      "Stays on this phone. They never see it.",
    );
    expect(l.contactClear, "Clear");
    expect(l.contactMessage, "Message");
    expect(l.contactKeysVerified, "Keys verified");
    expect(l.contactVerifyKeys, "Verify keys");
    expect(l.contactVouches, "Vouches");
    expect(l.contactUnmute, "Unmute");
    expect(l.contactMute, "Mute");
    expect(l.contactUnpin, "Unpin");
    expect(l.contactPinToTop, "Pin to top");
    expect(l.contactArchive, "Archive");
    expect(l.contactOutOfTheList, "Out of the list until they write again");
    expect(l.contactBlock("<name>"), "Block <name>?");
    expect(
      l.contactTheirMessagesStopArriving,
      "Their messages stop arriving. They are not told.",
    );
    expect(l.contactDeleteChat, "Delete chat");
    expect(
      l.contactMessagesAndContactGone,
      "Messages and contact, gone from this phone",
    );
    expect(l.contactDeleteThisChat, "Delete this chat?");
    expect(
      l.contactEveryMessageAndThe,
      "Every message and the contact, gone from this phone. Nothing is sent to them.",
    );
    expect(l.commonDelete, "Delete");
    expect(l.contactDeleted, "Deleted");
    expect(l.contactToday, "Today");
    expect(l.contactD(0), "0d");
    expect(l.contactD(1), "1d");
    expect(l.contactD(2), "2d");
    expect(l.contactD(5), "5d");
    expect(l.contactMo(0), "0mo");
    expect(l.contactMo(1), "1mo");
    expect(l.contactMo(2), "2mo");
    expect(l.contactMo(5), "5mo");
    expect(l.contactY(0), "0y");
    expect(l.contactY(1), "1y");
    expect(l.contactY(2), "2y");
    expect(l.contactY(5), "5y");
    expect(l.contactVerified, "Verified");
    expect(l.contactChatting, "Chatting");
    expect(l.contactNothingSharedYet, "Nothing shared yet");
    expect(l.contactSharedMedia("<count>"), "Shared media · <count>");
    expect(l.donateBitcoin, "Bitcoin");
    expect(l.donateText, "₿");
    expect(l.donateBadgeUnlocks, "Badge unlocks");
    expect(l.donateMonero, "Monero");
    expect(l.donateManualNoBadge, "Manual · no badge");
    expect(l.donateSolana, "Solana");
    expect(l.donateEthereum, "Ethereum");
    expect(l.donateText2, "Ξ");
    expect(
      l.donateYourEarlierBitcoinPayment("supporter"),
      "Your earlier bitcoin payment was seen · supporter badge unlocked",
    );
    expect(
      l.donateYourEarlierBitcoinPayment("patron"),
      "Your earlier bitcoin payment was seen · patron badge unlocked",
    );
    expect(
      l.donateYourEarlierBitcoinPayment("guardian"),
      "Your earlier bitcoin payment was seen · guardian badge unlocked",
    );
    expect(
      l.donateYourEarlierBitcoinPayment("other"),
      "Your earlier bitcoin payment was seen · supporter badge unlocked",
    );
    expect(l.donateSupport, "Support");
    expect(l.donateKeepKryfo, "Keep Kryfo *independent*");
    expect(
      l.donateNoAdsNoInvestors,
      "No ads, no investors, nothing to sell. It runs on what backers give.",
    );
    expect(
      l.donateBackItAnonymouslyBadge,
      "Back it anonymously. Badge opt-in.\n*Every privacy feature is free.*",
    );
    expect(l.donateAuditTitle, "Help fund a security audit");
    expect(
      l.donateAuditLine,
      "Donations here count toward an independent audit. The full report will be public.",
    );
    expect(
      l.donateAddressCheckItAgainst("<coinName>"),
      "<coinName> address · check it against your wallet",
    );
    expect(l.donateAddressCopiedClearsIn, "Address copied · clears in 60s");
    expect(l.donateCopyAddress, "Copy address");
    expect(
      l.donateBitcoinIsVerifiedBy,
      "Bitcoin is verified by our own node, so your badge unlocks by itself once the payment lands.",
    );
    expect(
      l.donateWeCanTVerify,
      "We can't verify this chain without asking an outside service about you, so we don't. Send it if you like. It won't unlock a badge.",
    );
    expect(l.donateBitcoinBadgesNeedOnion, "Bitcoin badges need Private");
    expect(l.donateSwitchToOnion, "Switch to Private");
    expect(l.donatePayWithBitcoin, "Pay with bitcoin  →");
    expect(l.donateBadgesStartAt20, "Badges start at \$20");
    expect(
      l.donateReachingThePaymentService,
      "Reaching the payment service over Tor…",
    );
    expect(l.donateThisCanTakeUp, "This can take a minute or two");
    expect(
      l.donateSThisCanTake("<waited>"),
      "<waited>s · this can take a minute or two",
    );
    expect(l.donateUseTheAddressInstead, "Use the address instead");
    expect(
      l.donateThePaymentServiceIs,
      "The payment service is an onion, and only Private can reach it. Nothing was sent.",
    );
    expect(
      l.donateTorWasSlowTo,
      "Tor was slow to reach the payment service. You can donate to the address below, but your badge won't unlock automatically. Try again later for the badge.",
    );
    expect(
      l.donateThePaymentServiceIsHavingTrouble,
      "The payment service is having trouble right now. You can still donate to the address below, but your badge won't unlock automatically. Try again later for the badge.",
    );
    expect(l.commonTryAgain, "Try again");
    expect(l.donateBtc("<btc>"), "<btc> BTC");
    expect(
      l.donateSendExactlyThisAmount("<fmtLeft>"),
      "Send exactly this amount · expires in <fmtLeft>",
    );
    expect(l.donateOpenWallet, "Open wallet");
    expect(
      l.donateThisScreenUpdatesItself,
      "This screen updates itself the moment your payment is seen.\nKeep it open. Nothing is stored and nothing identifies you.",
    );
    expect(l.donateWatchingTheChainFor, "Watching the chain for your payment");
    expect(l.donateThisInvoiceExpired, "This invoice expired");
    expect(
      l.donateInvoicesTimeOutIf,
      "Invoices time out. If you already sent the payment, keep this open: we ask the service again every minute for a while, and the next time you open support. Start a fresh one whenever you like.",
    );
    expect(l.donateNewInvoice, "New invoice");
    expect(l.donateIPaidCheckAgain, "I paid, check again");
    expect(
      l.donateNoWallet,
      "No wallet app here opens bitcoin links. Copy the address instead.",
    );
    expect(l.donateChecking, "Checking…");
    expect(
      l.donateNotSeenYet,
      "Not seen yet. A payment can take a few minutes to show.",
    );
    expect(l.donatePaymentConfirmed, "Payment confirmed");
    expect(
      l.donateThankYouForKeeping,
      "Thank you for keeping Kryfo independent.",
    );
    expect(
      l.donateVerifiedOnChainYou("supporter"),
      "Verified on-chain. You're a supporter now. No one can take that off you.",
    );
    expect(
      l.donateVerifiedOnChainYou("patron"),
      "Verified on-chain. You're a patron now. No one can take that off you.",
    );
    expect(
      l.donateVerifiedOnChainYou("guardian"),
      "Verified on-chain. You're a guardian now. No one can take that off you.",
    );
    expect(
      l.donateVerifiedOnChainYou("other"),
      "Verified on-chain. You're a supporter now. No one can take that off you.",
    );
    expect(l.donateWearMyBadge, "Wear my badge");
    expect(l.donateJustGladToHelp, "Just glad to help");
    expect(l.gettingMessagesAlwaysOn, "Always on");
    expect(l.gettingMessagesMostPrivate, "Most private");
    expect(
      l.gettingMessagesMessagesArriveInstantlyNothing,
      "Uses the most battery.\nInstant, and nothing leaves Tor.",
    );
    expect(l.gettingMessagesCheckIns, "Check-ins");
    expect(l.gettingMessagesLightest, "Lightest");
    expect(
      l.gettingMessagesKryfoLooksForMessages,
      "Kryfo checks every 15 minutes, so messages can be late.\nEasy on battery.",
    );
    expect(
      l.gettingMessagesAGenericAlertWith,
      "A generic alert, with no sender and no message text",
    );
    expect(
      l.gettingMessagesShowsMessageTextIn,
      "Shows message text in notifications, even while Kryfo is locked.",
    );
    expect(
      l.gettingMessagesWhenThePhoneSits,
      "When the phone sits still, Android spaces check-ins further apart. The line above shows the real last one. While Kryfo is open it stays connected.",
    );
    expect(l.groupChatJumpToTheNewest, "Jump to the newest");
    expect(l.groupChatYou, "You");
    expect(l.groupChatVoiceMessage, "Voice message");
    expect(l.groupChatQuotedPhoto, "Photo");
    expect(l.groupChatMessageUnavailable, "Message unavailable");
    expect(l.groupChatTorIsNotUp, "Tor isn't connected yet · no link preview");
    expect(
      l.groupChatCouldnTReachIt,
      "Couldn't reach the page · no link preview",
    );
    expect(
      l.groupChatNoTitleCameBack,
      "That page has no title · no link preview",
    );
    expect(l.groupChatCouldnTFetchIt, "Couldn't load a preview");
    expect(l.groupChatCamera, "Camera");
    expect(l.groupChatGallery, "Gallery");
    expect(l.groupChatVideo, "Video");
    expect(l.groupChatGifFromPhone, "Gif from phone");
    expect(l.groupChatCouldNotReadThat, "Could not read that file");
    expect(l.groupChatGifTooBig8, "Gif too big · 8 mb max");
    expect(l.groupChatCouldNotCleanThat, "Could not clean that gif");
    expect(l.groupChatCouldNotCleanThatVideo, "Could not clean that video");
    expect(l.groupChatToday, "Today");
    expect(l.groupChatYesterday, "Yesterday");
    expect(l.groupChatYou2, "You");
    expect(l.groupChatThisChatHasPins(0), "This chat has 0 pins already");
    expect(l.groupChatThisChatHasPins(1), "This chat has 1 pin already");
    expect(l.groupChatThisChatHasPins(2), "This chat has 2 pins already");
    expect(l.groupChatThisChatHasPins(5), "This chat has 5 pins already");
    expect(l.groupChatUnpinThisMessage, "Unpin this message?");
    expect(l.groupChatPinThisMessage, "Pin this message?");
    expect(
      l.groupChatItLeavesThePinned,
      "It leaves the pinned list for everyone here.",
    );
    expect(
      l.groupChatItGoesUnderThe,
      "It goes under the pin at the top of the chat, for everyone here.",
    );
    expect(l.groupChatUnpin, "Unpin");
    expect(l.groupChatPinIt, "Pin it");
    expect(l.groupChatNotNow, "Not now");
    expect(l.groupChatSaved, "Saved");
    expect(l.groupChatRemovedFromSaved, "Removed from saved");
    expect(l.groupChatForwardTo, "Forward to");
    expect(l.groupChatNoContactsToForward, "No contacts to forward to");
    expect(l.groupChatEditMessage, "Edit message");
    expect(l.groupChatUnsendMessage, "Unsend message");
    expect(l.groupChatItDisappearsWithNo, "Deleted for everyone.");
    expect(l.groupChatAlbumItDisappearsWithNo, "Deleted for everyone.");
    expect(l.groupChatUnsend, "Unsend");
    expect(
      l.groupChatThisRoomAndEverything("<expiryWords>"),
      "This room and everything in it disappears in <expiryWords>",
    );
    expect(
      l.groupChatGhostModeOnBurns("<fmtBurn>"),
      "Timed messages · burn after <fmtBurn>",
    );
    expect(l.groupChatGroupCreatedSayHi, "Group created. Say hi.");
    expect(l.groupChatNoMessagesYet, "No messages yet.");
    expect(l.groupChatThisMessageCanT, "This message can't be shown");
    expect(l.groupChatS("<s>"), "<s>s");
    expect(l.groupChatM("<s>"), "<s>m");
    expect(l.groupChatH("<s>"), "<s>h");
    expect(l.groupChatD("<s>"), "<s>d");
    expect(l.groupChatHere(0, "<time>"), "<time> · 0 here");
    expect(l.groupChatHere(1, "<time>"), "<time> · 1 here");
    expect(l.groupChatHere(2, "<time>"), "<time> · 2 here");
    expect(l.groupChatHere(5, "<time>"), "<time> · 5 here");
    expect(l.groupChatMembers(0), "0 members");
    expect(l.groupChatMembers(1), "1 member");
    expect(l.groupChatMembers(2), "2 members");
    expect(l.groupChatMembers(5), "5 members");
    expect(l.groupChatSearchThisChat, "Search this chat");
    expect(l.groupChatReplyingTo("<name>"), "Replying to <name>");
    expect(l.groupChatReplyingToYou, "Replying to you");
    expect(l.groupChatOpenTheCamera, "Open the camera");
    expect(l.groupChatMessage, "Message");
    expect(l.groupChatSupporter, "Supporter");
    expect(l.groupChatEdited, "Edited");
    expect(l.groupChatTapToRetry, "! Tap to retry");
    expect(l.groupChatReply, "Reply");
    expect(l.groupChatPin, "Pin");
    expect(l.groupChatUnsave, "Unsave");
    expect(l.groupChatForward, "Forward");
    expect(l.groupInfoGroup, "Group");
    expect(l.groupInfoRenameGroup, "Rename group");
    expect(l.groupInfoRename, "Rename");
    expect(l.groupInfoNoContactsToAdd, "No contacts to add");
    expect(l.groupInfoCouldNotAdd, "Could not add");
    expect(l.groupInfoRemove("<haloId>"), "Remove <haloId>?");
    expect(
      l.groupInfoTheyWillStopReceiving,
      "They will stop receiving messages from this group.",
    );
    expect(l.groupInfoResetLink, "Reset link");
    expect(l.groupInfoResetTheRoomLink, "Reset the room link?");
    expect(
      l.groupInfoResetLinkLine,
      "The old link stops working. People in the room stay and get the new link.",
    );
    expect(
      l.groupInfoRemoveRoomLine,
      "They can join again with the room link. Reset the link to keep them out. People still in the room get the new one.",
    );
    expect(l.groupInfoRemoveAndResetLink, "Remove and reset link");
    expect(l.groupInfoCouldNotResetLink, "Could not reset the link");
    expect(l.roomLinkNewLinkTheOld, "New link. The old one no longer works.");
    expect(l.appGroupHoldsUpTo(0), "A group holds up to 0 people");
    expect(l.appGroupHoldsUpTo(1), "A group holds up to 1 person");
    expect(l.appGroupHoldsUpTo(2), "A group holds up to 2 people");
    expect(l.appGroupHoldsUpTo(5), "A group holds up to 5 people");
    expect(l.commonRemove, "Remove");
    expect(l.groupInfoClearChat, "Clear chat?");
    expect(
      l.groupInfoEveryMessageHereIs,
      "Every message here is erased from this phone. This only clears your copy, other members keep theirs.",
    );
    expect(l.groupInfoClear, "Clear");
    expect(l.groupInfoChatCleared, "Chat cleared");
    expect(l.groupInfoLeaveRoom, "Leave room?");
    expect(l.groupInfoLeaveGroup, "Leave group?");
    expect(
      l.groupInfoEverythingInItIs,
      "Everything in it is wiped from this phone now, and the key you used here is gone for good.",
    );
    expect(
      l.groupChatYouWereRemovedFrom("<name>"),
      "You were removed from <name>",
    );
    expect(
      l.groupInfoLeaveGroupLine,
      "You will stop receiving its messages, and everything in it is wiped from this phone.",
    );
    expect(
      l.groupInfoLeaveGroupAdmin,
      "You will stop receiving its messages, and everything in it is wiped from this phone. You are its admin, so once you leave no one can change who is in it or rename it.",
    );
    expect(
      l.groupInfoLeaveRoomMaker,
      "Everything in it is wiped from this phone now, and the key you used here is gone for good. You made this room, so its link stops letting anyone in.",
    );
    expect(l.groupInfoLeave, "Leave");
    expect(l.groupInfoGroupInfo, "Group info");
    expect(l.groupInfo1Member(0), "0 members");
    expect(l.groupInfo1Member(1), "1 member");
    expect(l.groupInfo1Member(2), "2 members");
    expect(l.groupInfo1Member(5), "5 members");
    expect(l.groupInfoAdmin, "Admin");
    expect(l.groupInfoMembers2, "Members");
    expect(l.groupInfoInvite, "Invite");
    expect(l.commonAdd, "Add");
    expect(l.groupInfoYou, "You");
    expect(l.groupInfoRemoveFromGroup, "Remove from group");
    expect(l.groupInfoWallpaper, "Wallpaper");
    expect(l.groupInfoSharedMedia, "Shared media");
    expect(l.groupInfoLeaveRoom2, "Leave room");
    expect(l.groupInfoLeaveGroup2, "Leave group");
    expect(l.groupInfoAddMembers, "Add members");
    expect(l.groupInfoAdd("<pickedLength>"), "Add <pickedLength>");
    expect(l.handleYouAre("<h>"), "You are @<h>");
    expect(l.handleRemoved("<x>"), "@<x> removed");
    expect(l.handlePublicHandle, "Public handle");
    expect(
      l.handleOptionalYourThreeWords,
      "Optional. Your three words keep working either way.",
    );
    expect(l.handleHintName, "name");
    expect(l.handleALineAboutYou, "A line about you · optional");
    expect(l.handleClaiming, "Claiming…");
    expect(l.handleClaimThisHandle, "Claim this handle");
    expect(
      l.handleAnyoneWithThisLink,
      "Anyone with this link can start a private chat with you. It carries your invite and nothing else.",
    );
    expect(l.handleLinkCopied, "Link copied");
    expect(l.handleDeleteThisHandle, "Remove my @name");
    expect(l.handleDeleteTitle("<x>"), "Remove @<x>?");
    expect(
      l.handleDeleteLine,
      "Kryfo stops sending it. Your contacts see the name they gave you, or your three words, once their phone checks.",
    );
    expect(l.handleRemoveLock("<x>"), "Nobody can claim @<x> for 30 days.");
    expect(l.handleDeleteYes, "Remove my @name");
    expect(l.handleDeleting, "Removing…");
    expect(
      l.handleListOff,
      "Off: people can still add you by typing your exact @name.",
    );
    expect(
      l.handleListOn,
      "On: your @name shows up when people type part of it in search.",
    );
    expect(
      l.handleTakeBack,
      "You let this go lately. Only you can take it back.",
    );
    expect(l.nameOfferTitle, "Get an @name");
    expect(l.nameOfferLine, "So people can add you by name");
    expect(l.nameOfferYours, "Your @name");
    expect(l.handleChecking, "Checking…");
    expect(l.handleAvailable, "Available");
    expect(l.handleAlreadyTaken, "Already taken");
    expect(l.handleWhatAHandleDoes, "What a handle does");
    expect(
      l.handleAnyoneWhoKnowsIt,
      "Anyone who knows it can ask to message you. The page holds your invite and the line you wrote, nothing else, and keeps no record of who reads it. You can delete it whenever you like.",
    );
    expect(
      l.handleIsNotYoursOn("<handle>"),
      "@<handle> is not yours on this phone",
    );
    expect(
      l.handleTheRegistryHoldsIt("<handle>"),
      "The registry holds it under a different key, most likely an identity this phone had before a restore. People who add @<handle> are not reaching you. It cannot be released or updated from here. Pick another name.",
    );
    expect(l.handleForgetItOnThis, "Forget it on this phone");
    expect(l.homeAddAContact, "Add a contact");
    expect(l.commonSettings, "Settings");
    expect(l.homeYourKryfo, "Your Kryfo");
    expect(l.homeDateWeekday("<weekday>"), "<weekday>,");
    expect(l.homeAnHour, "an hour");
    expect(l.homeHours(0), "0 hours");
    expect(l.homeHours(1), "1 hour");
    expect(l.homeHours(2), "2 hours");
    expect(l.homeHours(5), "5 hours");
    expect(l.homeMinutes(0), "0 minutes");
    expect(l.homeMinutes(1), "1 minute");
    expect(l.homeMinutes(2), "2 minutes");
    expect(l.homeMinutes(5), "5 minutes");
    expect(l.homeKryfoIsOffline, "Kryfo is offline");
    expect(
      l.homeTorHasNotBeen("<howLong>"),
      "Tor has not been able to connect for <howLong>. Nothing can arrive or leave until it does.",
    );
    expect(l.homeReconnecting, "Reconnecting");
    expect(l.homeReconnect, "Reconnect");
    expect(l.homeWhatIsWrong, "What is wrong");
    expect(l.homeKryfoWillCheckIn, "Kryfo will check in every 15 minutes");
    expect(l.homeYourPhoneKeepsStopping, "Your phone keeps stopping Kryfo");
    expect(
      l.homeItHasClosedKryfo,
      "It has closed Kryfo three times today, so messages were late or waited. Check-ins survive that: Kryfo wakes every 15 minutes instead of staying connected.",
    );
    expect(l.homeSwitchToCheckIns, "Switch to check-ins");
    expect(l.homeNotNow, "Not now");
    expect(l.homeNotificationsAreOff, "Notifications are off");
    expect(
      l.homeAndroidIsBlockingThem,
      "Android is blocking them, so nothing reaches you while Kryfo is closed. Messages still arrive when you open it.",
    );
    expect(
      l.homeCouldnTOpenIt,
      "Couldn't open it. Look for Kryfo in phone settings",
    );
    expect(l.homeTurnThemOn, "Turn them on");
    expect(l.homeLeaveThemOff, "Leave them off");
    expect(l.homeKeepWaiting, "Keep waiting");
    expect(
      l.homeFirstRunBridgeHint,
      "Still connecting? Connect once through a VPN, or paste bridges.",
    );
    expect(l.homeOffline, "Offline");
    expect(l.homeWaiting, "Waiting");
    expect(l.homeNothingWaitingToSend, "Nothing waiting to send");
    expect(l.homeWaitingSendsWhenYou(0), "0 waiting · sends when you're back");
    expect(l.homeWaitingSendsWhenYou(1), "1 waiting · sends when you're back");
    expect(l.homeWaitingSendsWhenYou(2), "2 waiting · sends when you're back");
    expect(l.homeWaitingSendsWhenYou(5), "5 waiting · sends when you're back");
    expect(l.homeWaitingState(0, "<state>"), "0 waiting · <state>");
    expect(l.homeWaitingState(1, "<state>"), "1 waiting · <state>");
    expect(l.homeWaitingState(2, "<state>"), "2 waiting · <state>");
    expect(l.homeWaitingState(5, "<state>"), "5 waiting · <state>");
    expect(l.homeNoKryfosYet, "Your chats will appear here");
    expect(
      l.homeScanTheirCodeSend,
      "Scan their code, send them a link, or type the @name they gave you.",
    );
    expect(l.homeAddSomeone, "Add someone");
    expect(l.homeInviteSomeone, "Invite a friend to Kryfo");
    expect(l.homeArchived, "Archived");
    expect(l.home1Chat(0), "0 chats");
    expect(l.home1Chat(1), "1 chat");
    expect(l.home1Chat(2), "2 chats");
    expect(l.home1Chat(5), "5 chats");
    expect(l.homeGroups, "Groups");
    expect(l.homeRoom, "Room");
    expect(l.homeNew, "New");
    expect(
      l.homeRoomExpired("<expiredRoomName>"),
      "<expiredRoomName> · room expired",
    );
    expect(l.homeMentionedYou, "Mentioned you");
    expect(l.homeMembers(0), "0 members");
    expect(l.homeMembers(1), "1 member");
    expect(l.homeMembers(2), "2 members");
    expect(l.homeMembers(5), "5 members");
    expect(l.homeSupporter, "Supporter");
    expect(l.homeUnmute, "Unmute");
    expect(l.homeMute, "Mute");
    expect(l.homeArchive, "Archive");
    expect(l.homeDeleteChat, "Delete chat");
    expect(
      l.homeMessagesAndContactGone,
      "Messages and contact, gone from this phone",
    );
    expect(l.homeDeleteThisChat, "Delete this chat?");
    expect(
      l.homeEveryMessageWithGoes("<c>"),
      "Every message with <c> goes, and they stop being a contact. It only clears this phone. Their copy stays with them. If they message again it lands in requests.",
    );
    expect(l.homeQueued, "Queued");
    expect(l.homeBlocked, "Blocked");
    expect(l.homeRoomInvite, "Room invite");
    expect(l.homeNow, "Now");
    expect(l.homeM("<inMinutes>"), "<inMinutes>m");
    expect(l.homeH("<inHours>"), "<inHours>h");
    expect(l.homeYesterday, "Yesterday");
    expect(l.homeD("<inDays>"), "<inDays>d");
    expect(l.homeNoteToSelf, "Note to self");
    expect(l.homeOnlyOnThisPhone, "Only on this phone");
    expect(l.homeSaved, "Saved");
    expect(l.homeKeptFromEveryChat, "Kept from every chat");
    expect(l.homeRequests, "Requests");
    expect(l.home1PersonWantsTo(0), "0 people want to reach you");
    expect(l.home1PersonWantsTo(1), "1 person wants to reach you");
    expect(l.home1PersonWantsTo(2), "2 people want to reach you");
    expect(l.home1PersonWantsTo(5), "5 people want to reach you");
    expect(
      l.introduceGotItButCould("<b>", "<c>"),
      "<b> got it, but <c> could not be reached",
    );
    expect(
      l.introduceGotItButCouldNotBe("<c>", "<b>"),
      "<c> got it, but <b> could not be reached",
    );
    expect(
      l.introduceIntroduced("<b>", "<c>"),
      "<b> and <c> now have each other's card",
    );
    expect(
      l.introduceCouldNotReachEither,
      "Could not reach either of them. Try again later",
    );
    expect(l.introduceIntroduceTo("<peerName>"), "Introduce <peerName> to...");
    expect(
      l.introduceBothOfThemGet,
      "Both of them get the other's card. Neither sees your name for the other.",
    );
    expect(
      l.introduceNoOneElseTo,
      "No one else to introduce yet. Add another contact first.",
    );
    expect(l.introduceANoteLikeMy, "A note, like \"my cousin\" (optional)");
    expect(
      l.introduceOfIntroductionsLeftThis(0, 0),
      "0 of 0 introductions left this week",
    );
    expect(
      l.introduceOfIntroductionsLeftThis(0, 1),
      "1 of 0 introductions left this week",
    );
    expect(
      l.introduceOfIntroductionsLeftThis(0, 2),
      "2 of 0 introductions left this week",
    );
    expect(
      l.introduceOfIntroductionsLeftThis(0, 5),
      "5 of 0 introductions left this week",
    );
    expect(
      l.introduceOfIntroductionsLeftThis(1, 0),
      "0 of 1 introduction left this week",
    );
    expect(
      l.introduceOfIntroductionsLeftThis(1, 1),
      "1 of 1 introduction left this week",
    );
    expect(
      l.introduceOfIntroductionsLeftThis(1, 2),
      "2 of 1 introduction left this week",
    );
    expect(
      l.introduceOfIntroductionsLeftThis(1, 5),
      "5 of 1 introduction left this week",
    );
    expect(
      l.introduceOfIntroductionsLeftThis(2, 0),
      "0 of 2 introductions left this week",
    );
    expect(
      l.introduceOfIntroductionsLeftThis(2, 1),
      "1 of 2 introductions left this week",
    );
    expect(
      l.introduceOfIntroductionsLeftThis(2, 2),
      "2 of 2 introductions left this week",
    );
    expect(
      l.introduceOfIntroductionsLeftThis(2, 5),
      "5 of 2 introductions left this week",
    );
    expect(
      l.introduceOfIntroductionsLeftThis(5, 0),
      "0 of 5 introductions left this week",
    );
    expect(
      l.introduceOfIntroductionsLeftThis(5, 1),
      "1 of 5 introductions left this week",
    );
    expect(
      l.introduceOfIntroductionsLeftThis(5, 2),
      "2 of 5 introductions left this week",
    );
    expect(
      l.introduceOfIntroductionsLeftThis(5, 5),
      "5 of 5 introductions left this week",
    );
    expect(
      l.introduceNoIntroductionsLeftNext("<refillPhrase>"),
      "No introductions left. Next one frees up <refillPhrase>",
    );
    expect(l.introduceIntroduce, "Introduce");
    expect(l.keyVerificationSafetyNumber, "Safety number");
    expect(l.keyVerificationWith("<peerName>"), "With <peerName>");
    expect(l.keyVerificationVerified, "Verified");
    expect(l.keyVerificationMarkAsVerified, "Mark as verified");
    expect(l.lockFileThatPasswordDoesNot, "That password does not open it.");
    expect(l.lockFileThisFileIsDamaged, "This file is damaged.");
    expect(
      l.lockFileThisFileWasLocked,
      "This file was locked to a key, not a password.",
    );
    expect(l.lockFileThisIsNotA, "This is not a locked file.");
    expect(l.lockFileNotEnoughFreeMemory, "Not enough free memory right now.");
    expect(l.lockFileStopped, "Stopped.");
    expect(l.lockFileItNeedsAPassword, "It needs a password.");
    expect(
      l.lockFileKryfoCouldNotRead,
      "Kryfo could not read or write the file.",
    );
    expect(
      l.lockFileCheckCapitalsAndSpaces,
      "Check capitals and spaces. Nobody can reset it.",
    );
    expect(
      l.lockFileItMayHaveBeen,
      "It may have been cut short on the way. Ask for it to be sent again. Nothing was saved.",
    );
    expect(
      l.lockFileItOpensWithThe,
      "It opens with the key file of the person it was made for, in the age tool on a computer. Kryfo opens the password kind.",
    );
    expect(
      l.lockFileKryfoOpensFilesLocked,
      "Kryfo opens files locked with age. Those usually end in .age.",
    );
    expect(
      l.lockFileCloseAFewApps,
      "Close a few apps and try again. The password check needs a few hundred megabytes for a moment.",
    );
    expect(l.lockFileNothingWasSaved, "Nothing was saved.");
    expect(
      l.lockFileTypeOneOrLet,
      "Type one, or let Kryfo suggest four words.",
    );
    expect(
      l.lockFileTheAppThatHolds,
      "The app that holds it may have taken it back. Pick it again.",
    );
    expect(l.lockFileHidePassword, "Hide password");
    expect(l.lockFileShowPassword, "Show password");
    expect(l.lockFileChangeFile, "Change file");
    expect(l.lockFileChange, "Change");
    expect(
      l.lockFileOf("<prettySize>", "<prettySize2>"),
      "<prettySize> of <prettySize2>",
    );
    expect(l.lockFileEverythingStaysOnThis, "Everything stays on this phone.");
    expect(l.lockFileCouldNotMakeOne, "Could not make one. Type your own.");
    expect(
      l.lockFileWriteItDownBefore,
      "Write it down before you lock the file",
    );
    expect(l.lockFileNoAppOnThis, "No app on this phone took the file.");
    expect(l.lockFileSaved, "Saved");
    expect(
      l.lockFileCouldNotSaveIt,
      "Could not save it there. Try another folder.",
    );
    expect(l.lockFileLocked, "Locked");
    expect(l.lockFileLockAFile, "Lock a file");
    expect(l.lockFileMixingThePassword, "Mixing the password");
    expect(l.lockFileLocking, "Locking");
    expect(l.lockFileSaveToFiles, "Save to Files");
    expect(l.lockFileLockFile, "Lock file");
    expect(l.lockFileOnePassword, "One password.");
    expect(l.lockFileNothingElseOpensIt, "Nothing else opens it.");
    expect(l.lockFileFile, "File");
    expect(l.lockFileFromFiles("<prettySize>"), "<prettySize> · from Files");
    expect(l.lockFileFromFiles2, "From Files");
    expect(l.lockFilePassword, "Password");
    expect(l.lockFileSuggestFourWords, "Suggest four words");
    expect(l.lockFileTypeItAgain, "Type it again");
    expect(l.lockFileTheTwoDoNot, "The two do not match yet.");
    expect(l.lockFileHideTheFileName, "Hide the file name");
    expect(
      l.lockFileItWillBeCalled("<name>"),
      "It will be called “<name>”. Tell them what kind of file it is.",
    );
    expect(l.lockFileTheNameAloneCan, "The name alone can say what is inside.");
    expect(
      l.lockFileAnyoneWithThePassword,
      "Anyone with the password can open it, in Kryfo or on any computer with the free tool age. Forget it and the file is gone for good. Nobody can reset it.",
    );
    expect(l.lockFileLocked2, "Locked.");
    expect(l.lockFileOnlyThePasswordOpens, "Only the password opens it.");
    expect(
      l.lockFileSafeToEmailOr("<prettySize>"),
      "<prettySize> · safe to email or put on a USB stick",
    );
    expect(
      l.lockFileNoKryfoOnThe,
      "No Kryfo on the other side? On a computer:",
    );
    expect(
      l.lockFileItAsksForThe,
      "It asks for the password. age is free at age-encryption.org",
    );
    expect(l.lockTooManyTriesS("<lockState>"), "Too many tries · <lockState>s");
    expect(l.lockNotIt, "Not it");
    expect(l.lockYourPin, "Your PIN");
    expect(l.lockUseFingerprint, "Use fingerprint");
    expect(l.lockSetupUnlockWithFingerprint, "Unlock with fingerprint?");
    expect(
      l.lockSetupThePinStillWorks,
      "The PIN still works whenever you want it. This is just faster.",
    );
    expect(l.lockSetupUseFingerprint, "Use fingerprint");
    expect(l.lockSetupTurningOn, "Turning on…");
    expect(l.lockSetupPinOnly, "PIN only");
    expect(l.lockSetupOnceMore, "Once more");
    expect(l.lockSetupSetAPin, "Set a PIN");
    expect(
      l.lockSetupThoseWereDifferentFrom,
      "Those were different. From the top.",
    );
    expect(l.lockSetupTheSameFourDigits, "The same digits again");
    expect(
      l.lockSetupFourDigitsAnythingYou,
      "Four digits or more, anything you will remember",
    );
    expect(l.modesFast, "Fast");
    expect(l.modesSpeed, "Speed");
    expect(l.modesPrivacy, "& privacy");
    expect(l.movedWipeThisPhone, "Wipe Kryfo from this phone?");
    expect(
      l.movedEverythingKryfoHoldsHere,
      "Everything Kryfo holds here goes: the messages, the contacts, the keys. The other device keeps all of it. This cannot be undone.",
    );
    expect(l.movedWipeIt, "Wipe it");
    expect(l.movedNotMovingAfterAll, "Not moving after all?");
    expect(
      l.movedOnlyDoThisIf,
      "Only do this if the backup was never imported anywhere. If it was, two devices now hold one identity, and messages will start going missing on both.",
    );
    expect(l.movedIMStayingHere, "I'm staying here");
    expect(l.movedStayingHere, "Staying here");
    expect(
      l.movedKryfoWillCloseNow("<myId>"),
      "Kryfo will close now. Tap the icon to reopen as <myId>.",
    );
    expect(l.movedReopenKryfo, "Reopen Kryfo");
    expect(l.movedThisKryfoHasMoved, "This Kryfo has moved");
    expect(
      l.movedIsNowOnAnother("<myId>"),
      "<myId> is now on another device. This phone can still show what was here, but nothing new will arrive on it, and anything you send from here won't reach anyone.",
    );
    expect(l.movedKeepItToRead, "Keep it to read");
    expect(l.movedWipeThisPhone2, "Wipe Kryfo from this phone");
    expect(l.movedIMNotMoving, "I'm not moving after all");
    expect(l.myKryfoAHandleIs3, "A handle is 3 to 20 letters, digits or _");
    expect(l.myKryfoInviteCopiedClearsIn, "Invite copied · clears in 60s");
    expect(l.myKryfoAddMeOnKryfo2, "Add me on Kryfo");
    expect(l.myKryfoAddSomeone, "Add someone");
    expect(
      l.myKryfoKryfoDoesnTScan,
      "Kryfo doesn't scan your contacts, that's the point.",
    );
    expect(
      l.myKryfoIfThisLinkEnds,
      "If this link ends up somewhere you did not mean, reset it in settings. Everyone who has it needs a new one then.",
    );
    expect(
      l.myKryfoAlreadyShareAFriend,
      "Already share a friend on Kryfo? They can introduce you both from their chat, and you skip the request.",
    );
    expect(l.myKryfoWayQr, "Show a QR code");
    expect(l.myKryfoWayQrLine, "Best when you're together");
    expect(l.myKryfoWayCode, "Read out a code");
    expect(l.myKryfoWayCodeLine, "Eight digits, ten minutes");
    expect(l.myKryfoWayLink, "Send a link");
    expect(l.myKryfoWayLinkLine, "In any messenger");
    expect(l.myKryfoWayIntro, "Get introduced");
    expect(l.myKryfoWayIntroLine, "A friend you both know");
    expect(l.myKryfoWayName, "Type their @name");
    expect(l.myKryfoWayNameLine, "Works if they claimed one");
    expect(l.myKryfoMakeACode, "Make a code");
    expect(l.myKryfoHandleCopied, "Handle copied");
    expect(
      l.myKryfoPointYourPhonesAt,
      "Point your phones at each other. Nothing goes through a server.",
    );
    expect(l.myKryfoScanTheirsInstead, "Scan theirs instead");
    expect(l.myKryfoTheyReadYouA, "They read you a code");
    expect(
      l.myKryfoYourLinkAppearsOnce,
      "Your link appears once you are connected",
    );
    expect(
      l.myKryfoTheLinkCarriesYour,
      "The link carries your three words, your address and the keys to start a chat. It works until you reset it in settings.",
    );
    expect(l.myKryfoSendTheLink, "Send the link");
    expect(l.myKryfoAsACard, "As a card");
    expect(l.myKryfoAnImageWithThe, "An image with the qr");
    expect(l.myKryfoAsAFile, "As a file");
    expect(l.myKryfoContactFile, "Contact file");
    expect(
      l.myKryfoTheLookupAsksFor,
      "The lookup sends that one name and nothing about you. Your first message to them still arrives as a request.",
    );
    expect(l.myKryfoLooking, "Looking…");
    expect(l.myKryfoFindThem, "Find them");
    expect(
      l.myKryfoYourAddressAppearsOnce,
      "Your address appears once you are connected",
    );
    expect(l.myKryfoAPublicHandle, "A public @name");
    expect(
      l.myKryfoPutItInA,
      "Put it in a bio. Anyone who knows it can find you.",
    );
    expect(
      l.myKryfoANamePeopleCan,
      "A name people can find you by. Off until you claim one.",
    );
    expect(l.newGroupCouldNotCreate, "Could not create");
    expect(l.newGroupNewGroup, "New group");
    expect(l.newGroupCreating, "Creating…");
    expect(l.newGroupCreate, "Create");
    expect(l.newGroupGroupName, "Group name");
    expect(l.newGroupMembers, "Members");
    expect(l.newGroupPickAtLeastOne, "Pick at least one");
    expect(l.newGroupSelected(0), "0 selected");
    expect(l.newGroupSelected(1), "1 selected");
    expect(l.newGroupSelected(2), "2 selected");
    expect(l.newGroupSelected(5), "5 selected");
    expect(
      l.newGroupAddAtLeastOne,
      "Add at least one contact first before creating a group.",
    );
    expect(l.notesDeleteThisNote, "Delete this note?");
    expect(l.notesGoneFromThisPhone, "It is gone from this phone for good.");
    expect(l.notesNoteToSelf, "Note to self");
    expect(l.notesOnlyOnThisPhone, "Only on this phone");
    expect(l.notesAQuietPlace, "A quiet place");
    expect(
      l.notesJotAnythingDownIt,
      "Jot anything down. It stays on this phone and never leaves.",
    );
    expect(l.notesJotSomethingDown, "Jot something down…");
    expect(l.onboardingPrivateByDefault, "Private by default");
    expect(
      l.onboardingPrivateMessaging,
      "Private messaging,\n*without the catch*.",
    );
    expect(
      l.onboardingYourNameIsThree,
      "*Your name is three words.*\nNo phone, no email, no address book.",
    );
    expect(
      l.onboardingNobodyGetsInUnless,
      "*Nobody gets in unless you let them.*\nWithout a public @name, nobody can look you up.\nStrangers can only knock.",
    );
    expect(
      l.onboardingTheFirstConnectionTakes,
      "*The first connection takes a minute.*\nKryfo builds a private route first. Then it's quick.",
    );
    expect(l.onboardingBegin, "Begin");
    expect(l.onboardingHaveABackupRestore, "Have a backup? Restore →");
    expect(l.onboardingKryfoIsOpenSource, "Kryfo is open source");
    expect(l.onboardingYourKryfoId, "Your name");
    expect(
      l.onboardingGeneratedFromAKey,
      "Made from a key only this phone holds.\n*No one else has these words.*",
    );
    expect(l.onboardingTryAnother, "Try another");
    expect(l.onboardingUseThisName, "Use this name →");
    expect(l.onboardingThreeWords, "Three words. *Yours alone.*");
    expect(l.onboardingContinue, "Continue →");
    expect(l.onboardingInviteHeadline, "Now, *invite someone*.");
    expect(
      l.onboardingInviteLead,
      "Send a link in any messenger.\nIt opens Kryfo, or shows where to get it.",
    );
    expect(l.onboardingInviteSomeone, "Invite someone →");
    expect(l.onboardingInviteGettingReady, "Getting your link ready…");
    expect(
      l.inviteShareText("<myId>", "<link>", "<download>"),
      "Add me on Kryfo. My name there is <myId>\n\nTap to add me:\n<link>\n\nNo Kryfo yet? Get it here:\n<download>\n\nKryfo is a private messenger. No phone number, no email.",
    );
    expect(
      l.inviteNotReady,
      "Your link is almost ready. Try again in a moment.",
    );
    expect(
      l.onboardingKryfoBuildsAPrivateRouteBefore,
      "Kryfo builds a private route before it sends anything. While you are offline, messages wait and arrive when you are back.",
    );
    expect(
      l.onboardingYourIdentityLivesOn,
      "Your identity lives on this phone.\nBack it up in Settings when you're ready.",
    );
    expect(l.onboardingSilentAndAtThe, "Silent, at the bottom of the shade");
    expect(
      l.onboardingItNeverBuzzesTurn,
      "It never buzzes.\nTurn it off and messages wait until you open Kryfo.",
    );
    expect(l.onboardingGotIt, "Got it →");
    expect(l.onboardingEveryWayToAdd, "Every way to add someone");
    expect(
      l.onboardingShowYourCodeSend,
      "Show your code, share a link, or type their @name.",
    );
    expect(l.onboardingScanTheirs, "Scan theirs");
    expect(l.onboardingPointTheCameraAt, "Point the camera at their code");
    expect(l.onboardingNotNowAddPeople, "Not now · add people later");
    expect(l.openLockedOpened, "Opened");
    expect(l.openLockedOpenALockedFile, "Open a locked file");
    expect(l.openLockedCheckingThePassword, "Checking the password");
    expect(l.openLockedOpening, "Opening");
    expect(l.openLockedFile, "File");
    expect(l.openLockedOpenFile, "Open file");
    expect(l.openLockedTypeThePassword, "Type the password.");
    expect(l.openLockedItOpensOnThis, "It opens on this phone.");
    expect(l.openLockedLockedFile, "Locked file");
    expect(l.openLockedFromFiles("<prettySize>"), "<prettySize> · from Files");
    expect(l.openLockedFromFiles2, "From Files");
    expect(l.openLockedPassword, "Password");
    expect(
      l.openLockedThePasswordIsChecked,
      "The password is checked first. Only then does Kryfo ask where to put the opened file, and it goes straight there.",
    );
    expect(l.openLockedOpened2, "Opened.");
    expect(l.openLockedSavedWhereYouChose, "Saved where you chose.");
    expect(l.pairCodePairingCode, "Pairing code");
    expect(l.pairCodeShowACode, "Show a code");
    expect(l.pairCodeEnterOne, "Enter one");
    expect(l.pairCodeLooking, "Looking…");
    expect(l.pairCodeNothingThereYetTrying, "Nothing there yet · trying again");
    expect(
      l.pairCodeNothingAtThatCode,
      "Nothing at that code. It may have burned, or they have not shared it yet.",
    );
    expect(l.pairCodeAddThem, "Add them");
    expect(l.pairCodeEightDigits, "Eight digits");
    expect(
      l.pairCodeTypeTheEightDigits,
      "Type the eight digits they read out.",
    );
    expect(
      l.pairCodeOldCode,
      "That code is from an older Kryfo. Both phones need Kryfo 0.6 or newer.",
    );
    expect(
      l.pairCodeOldCodeDesk,
      "That code is from an older Kryfo. Both devices need Kryfo 0.6 or newer.",
    );
    expect(l.pairCodeBothNeed06, "Both phones need Kryfo 0.6 or newer.");
    expect(l.pairCodeBothNeed06Desk, "Both devices need Kryfo 0.6 or newer.");
    expect(l.pairCodeWaitingForThem, "Waiting for them…");
    expect(
      l.pairCodeStillWaiting,
      "Still waiting. If their screen says a wrong code was typed, check the digits together.",
    );
    expect(
      l.pairCodeUnanswered,
      "No answer came. Check the code with them and type it again.",
    );
    expect(
      l.pairCodeTooManyTries,
      "This code was tried three times. Ask them for a new one.",
    );
    expect(l.pairCodeRanOut, "That code ran out. Ask them for a new one.");
    expect(l.pairCodeMatched, "The code matched. Add each other?");
    expect(l.pairCodeNotThem, "Not them");
    expect(
      l.pairCodePanelReadEightDigitsOut,
      "Read eight digits out loud and you add each other. Nothing else needs to change hands.",
    );
    expect(l.pairCodePanelOrMakeACode, "Or make a code to read out");
    expect(
      l.pairCodePanelTheyOpenKryfoEight,
      "They open Kryfo, tap add, choose pairing code and type these eight digits. Make a new one for the next person.",
    );
    expect(
      l.pairCodePanelWrongTyped,
      "A wrong code was typed. Read it out again, slowly.",
    );
    expect(
      l.pairCodePanelThreeWrong,
      "A wrong code was typed three times, so this one stopped. Make a new one.",
    );
    expect(
      l.pairCodePanelNotAdded,
      "Not added. Make a new code when they're ready.",
    );
    expect(
      l.panicSetupThoseWereDifferentFrom,
      "Those were different. From the top.",
    );
    expect(l.panicSetupOnceMore, "Once more");
    expect(l.panicSetupTheSameFourDigits, "The same digits again");
    expect(l.photoKnowsEverythingInside, "Everything inside");
    expect(l.photoKnowsVideo, "Video");
    expect(l.photoKnowsPhoto, "Photo");
    expect(l.photoKnowsVideoCleaner, "Video cleaner");
    expect(l.photoKnowsPhotoCleaner, "Photo cleaner");
    expect(l.photoKnowsRemoveAllOfIt, "Remove all of it");
    expect(l.photoKnowsKeepItAsIt, "Keep it as it is");
    expect(l.photoKnowsReadingTheFile, "Reading the file");
    expect(
      l.photoKnowsOf("<prettySize>", "<prettySize2>"),
      "<prettySize> of <prettySize2>",
    );
    expect(
      l.photoKnowsEverythingStaysOnThis,
      "Everything stays on this phone.",
    );
    expect(l.photoKnowsMapWithAPin("<place>"), "Map with a pin. <place>");
    expect(l.photoKnowsDrawnOffline, "DRAWN OFFLINE");
    expect(l.photoKnowsShowEverything("<title>"), "<title>. Show everything");
    expect(l.pinsAppLock, "App lock");
    expect(l.pinsYourPin, "Your PIN");
    expect(l.commonOn, "On");
    expect(l.commonOff, "Off");
    expect(
      l.pinsOpensKryfoFourDigits,
      "Opens Kryfo. Asked for when it comes to the front.",
    );
    expect(l.pinsChangePin, "Change PIN");
    expect(l.pinsSetAPin, "Set a PIN");
    expect(l.pinsTurnOff, "Turn off");
    expect(l.pinsTurnOffTheApp, "Turn off the app lock?");
    expect(
      l.pinsThePinGoesAnd,
      "The PIN goes, and the wipe PIN and any hidden chats with it. Anyone holding your phone opens Kryfo as you.",
    );
    expect(l.pinsUnlockWithFingerprint, "Unlock with fingerprint");
    expect(
      l.flowDecoyFinger,
      "While a decoy PIN is set, this app opens with your PIN only. If fingerprint is on in the decoy, a finger opens the decoy, never this app.",
    );
    expect(l.pinsWipePin, "Wipe PIN");
    expect(l.pinsNeedsAPinFirst, "Needs a PIN first");
    expect(l.pinsSet, "Set");
    expect(l.pinsChangeWipePin, "Change wipe PIN");
    expect(l.pinsRemove, "Remove");
    expect(l.pinsRemoveTheWipePin, "Remove the wipe PIN?");
    expect(
      l.pinsTheLockScreenKeeps,
      "The lock screen keeps your PIN. The wipe PIN stops doing anything.",
    );
    expect(l.profileCopied("<what>"), "<what> copied");
    expect(l.profileProfile, "Profile");
    expect(l.profileKryfoId, "Your name");
    expect(l.profileOnionAddress, "Onion address");
    expect(l.profileSupporterBadge, "Supporter badge");
    expect(
      l.profileYouAreAThank("supporter"),
      "You are a supporter. Thank you.",
    );
    expect(l.profileYouAreAThank("patron"), "You are a patron. Thank you.");
    expect(l.profileYouAreAThank("guardian"), "You are a guardian. Thank you.");
    expect(l.profileYouAreAThank("other"), "You are a supporter. Thank you.");
    expect(l.profileShowMyBadge, "Show my badge");
    expect(l.profileOnMyOwnScreens, "On my own screens");
    expect(l.profileLetContactsSeeIt, "Let contacts see it");
    expect(l.profileOffByDefault, "Off by default");
    expect(l.profileShareConnect, "Share & connect");
    expect(l.profileMyKryfoCode, "My Kryfo code");
    expect(l.profileAddContact, "Add contact");
    expect(l.profileGiveAgain, "Give again");
    expect(l.profileSupportKryfo, "Support Kryfo");
    expect(l.profileKryfoRunsOnWhat, "Kryfo runs on what people give");
    expect(l.profileKeepKryfoIndependent, "Keep Kryfo independent");
    expect(l.qrLink, "Link");
    expect(l.qrYourLinkAsTyped, "Your link as typed · no tracking redirect");
    expect(l.qrText, "Text");
    expect(l.qrStaysInTheCode, "Stays in the code · no server holds it");
    expect(l.qrWiFi, "Wi-Fi");
    expect(
      l.qrMadeOnThisPhone,
      "Made on this phone · no website saw the password",
    );
    expect(l.qrNetworkName, "Network name");
    expect(l.qrPassword, "Password");
    expect(l.qrContact, "Contact");
    expect(
      l.qrOnlyWhatYouType,
      "Only what you type · nothing from your contacts",
    );
    expect(l.qrName, "Name");
    expect(l.qrPhone, "Phone");
    expect(l.qrEmail, "Email");
    expect(
      l.qrOpensTheirMailApp,
      "Opens their mail app · nothing sent from here",
    );
    expect(l.qrTo, "To");
    expect(l.qrSubject, "Subject");
    expect(l.qrANumberNothingElse, "A number · nothing else");
    expect(l.qrNumber, "Number");
    expect(l.qrSms, "SMS");
    expect(
      l.qrOpensTheirMessagesApp,
      "Opens their messages app · nothing sent from here",
    );
    expect(l.qrMessage, "Message");
    expect(l.qrLocation, "Location");
    expect(l.qrCoordinatesOnlyNoMap, "Coordinates only · no map service asked");
    expect(l.qrLatitude, "Latitude");
    expect(l.qrLongitude, "Longitude");
    expect(l.qrBitcoin, "Bitcoin");
    expect(
      l.qrAddressAndAmountNo,
      "Address and amount · no payment site in between",
    );
    expect(l.qrAddress, "Address");
    expect(l.qrAmountInBtc, "Amount in BTC");
    expect(l.qrInk, "Ink");
    expect(l.qrAmber, "Amber");
    expect(l.qrViolet, "Violet");
    expect(l.qrCouldNotDrawThe, "Could not draw the image.");
    expect(l.qrSavedToYourGallery, "Saved to your gallery");
    expect(l.qrCouldNotSaveIt, "Could not save it. Check the phone has room.");
    expect(l.qrNoAppOnThis, "No app on this phone took the image.");
    expect(l.qrTooMuchForOne, "Too much for one code. Make it shorter.");
    expect(
      l.qrThisIsALot,
      "This is a lot for one code. Older cameras may not read it.",
    );
    expect(l.qrPrivateQrCode, "Private QR code");
    expect(l.qrColour, "Colour");
    expect(
      l.qrCopiedItLeavesThe,
      "Copied. It leaves the clipboard in a minute",
    );
    expect(l.qrSecurity, "Security");
    expect(l.qrNone, "None");
    expect(l.qrSaveImage, "Save image");
    expect(l.qrColour2("<name>"), "<name> colour");
    expect(l.qrTypeBelowAndThe, "Type below and the\ncode draws itself");
    expect(l.qrQrCode, "QR code");
    expect(l.qrHidePassword, "Hide password");
    expect(l.qrShowPassword, "Show password");
    expect(l.qrCopyPassword, "Copy password");
    expect(l.requestsSentAnAttachment, "Sent an attachment");
    expect(l.requestsWantsToConnect, "Wants to connect");
    expect(l.requestsAccepted, "Accepted");
    expect(
      l.requestsDeclinedNotKept,
      "Declined. Their new messages won't be kept.",
    );
    expect(l.requestsBlock("<id>"), "Block <id>?");
    expect(
      l.requestsNothingMoreFromThem,
      "Nothing more from them reaches you. Their request and its messages go.",
    );
    expect(l.requestsRequests, "Requests");
    expect(l.requestsNoRequests, "No requests");
    expect(
      l.requestsMessagesFromPeopleYou,
      "Messages from people you have not added show up here first.",
    );
    expect(l.commonAccept, "Accept");
    expect(l.requestsDecline, "Decline");
    expect(l.restoreThatFileIsNot, "That file is not a Kryfo backup");
    expect(
      l.restoreThisFileIsDamaged,
      "This file is damaged and cannot be read",
    );
    expect(
      l.restoreTypeThePassphraseThe,
      "Type the passphrase the file was made with",
    );
    expect(l.restoreReplaceTheAccountOn, "Replace the account on this phone?");
    expect(
      l.restoreWhatIsHereNow,
      "What is here now, its identity, contacts and messages, goes. The file takes its place. This cannot be undone.",
    );
    expect(l.restoreReplaceIt, "Replace it");
    expect(
      l.restoreCouldNotBeReleased("<mine>"),
      "@<mine> could not be released",
    );
    expect(
      l.restoreTheRegistryDidNot("<mine>"),
      "The registry did not answer. If you go on, @<mine> stays pointed at the identity this phone is about to lose. Anyone who adds it will be writing to nobody, and the name cannot be claimed again. Better to get online and try once more.",
    );
    expect(l.restoreRestoreAnyway, "Restore anyway");
    expect(l.restoreNotYet, "Not yet");
    expect(l.restoreRestored, "Restored");
    expect(
      l.restoreKryfoWillCloseNow("<haloId>"),
      "Kryfo will close now. Tap the icon to reopen as <haloId>.",
    );
    expect(l.restoreReopenKryfo, "Reopen Kryfo");
    expect(
      l.restoreTheRestoreDidNot,
      "The restore did not finish. Nothing was changed",
    );
    expect(l.restoreThisIdentity, "this identity");
    expect(l.restoreMoveYourKryfoHere, "Move your Kryfo here");
    expect(
      l.restoreThisBackupIsRestoring("<name>"),
      "This backup is <name>. Restoring it moves that identity to this device.",
    );
    expect(
      l.restoreThisBackupMadeOn("<name>", "<date>", "<time>"),
      "This backup is <name>, made on <date> at <time>. Restoring it moves that identity to this device.",
    );
    expect(
      l.restoreItHoldsOfPhotos("<mb>"),
      "It holds <mb> of photos, voice notes and files. This may take a few minutes. Keep the app open.",
    );
    expect(l.restoreWhatFollows, "What follows");
    expect(
      l.restoreYourNameYourCode,
      "Your name, your code, and every contact.",
    );
    expect(
      l.restoreEveryConversationBackTo,
      "Every conversation, back to the start.",
    );
    expect(
      l.restoreYourPhotosVoiceNotes,
      "Your photos, voice notes and files.",
    );
    expect(
      l.restoreYourPhotosVoiceNotesCount(0),
      "Your photos, voice notes and files · 0.",
    );
    expect(
      l.restoreYourPhotosVoiceNotesCount(1),
      "Your photos, voice notes and files · 1.",
    );
    expect(
      l.restoreYourPhotosVoiceNotesCount(2),
      "Your photos, voice notes and files · 2.",
    );
    expect(
      l.restoreYourPhotosVoiceNotesCount(5),
      "Your photos, voice notes and files · 5.",
    );
    expect(
      l.restoreYourOnionAddressSo,
      "Your onion address, so people who reach you directly keep reaching you.",
    );
    expect(
      l.restoreAnythingSentToYou,
      "Anything sent to you while the old phone was off, for fourteen days after it was sent.",
    );
    expect(
      l.restoreYourSupporterBadgeIf,
      "Your supporter badge, if you have one.",
    );
    expect(l.restoreWhatDoesnT, "What doesn't");
    expect(
      l.restoreTheOldPhoneStops,
      "The old phone stops receiving the moment you send anything from here. The first message you send from this device is the last one the old phone can follow, and anything that reaches it after that is unreadable there and isn't waiting for you here either.",
    );
    expect(
      l.restoreIfThePhoneThis,
      "If the phone this file came from is still in use, stop using Kryfo on it before you carry on. Two phones on one Kryfo lose messages on both.",
    );
    expect(
      l.restoreNotificationsNeedSettingUp,
      "Notifications need setting up again on this device.",
    );
    expect(l.restoreMoveItHere, "Move it here");
    expect(l.restoreNotNow, "Not now");
    expect(l.restoreRestore, "Restore");
    expect(l.restoreFromABackupFile, "From a backup file");
    expect(
      l.restoreABackupBringsBack,
      "A backup brings back your identity and your contacts, and the messages that were on the phone when the file was made. Anything said since is not in it.",
    );
    expect(l.restoreTheFile, "The file");
    expect(l.restorePickTheBackupFile, "Pick the backup file");
    expect(l.restoreThePassphrase, "The passphrase");
    expect(l.restoreTheOneTheFile, "The one the file was made with");
    expect(l.restoreWhatComesBack, "What comes back");
    expect(l.restoreChecking, "Checking…");
    expect(l.restoreCheckTheFile, "Check the file");
    expect(l.restoreReleasingYourHandle, "Releasing your handle…");
    expect(l.restoreMoving("<progress>"), "Moving… <progress>");
    expect(l.restoreRestoring, "Restoring…");
    expect(l.restoreNotThisOne, "Not this one");
    expect(l.restoreDateUnknown, "Date unknown");
    expect(l.restoreAnIdentity, "An identity");
    expect(
      l.restoreMessagesSentOrReceived,
      "Messages sent or received after that date are not in this file.",
    );
    expect(l.restoreGb("<bytes>"), "<bytes> GB");
    expect(l.restoreMb("<bytes>"), "<bytes> MB");
    expect(l.roomCreateCouldNotCreateThe, "Could not create the room");
    expect(l.roomCreateBurnerRoom, "Burner room");
    expect(
      l.roomCreateARoomThatEnds,
      "A room that ends. Everyone joins under a key made for it, and when it ends nothing is left on any phone.",
    );
    expect(l.roomCreateRoomName, "Room name");
    expect(l.roomCreateEndsAfter, "Ends after");
    expect(l.roomCreateMemberCap, "Member cap");
    expect(l.roomCreateNoOnePastThe(0), "No one past the first 0");
    expect(l.roomCreateNoOnePastThe(1), "No one past the first 1");
    expect(l.roomCreateNoOnePastThe(2), "No one past the first 2");
    expect(l.roomCreateNoOnePastThe(5), "No one past the first 5");
    expect(l.roomCreateOffUpTo(0), "Off. Anyone with the link, up to 0");
    expect(l.roomCreateOffUpTo(1), "Off. Anyone with the link, up to 1");
    expect(l.roomCreateOffUpTo(2), "Off. Anyone with the link, up to 2");
    expect(l.roomCreateOffUpTo(5), "Off. Anyone with the link, up to 5");
    expect(
      l.roomCreateThisRoomAndEverything("<expiryWords>"),
      "This room and everything in it disappears in <expiryWords>",
    );
    expect(l.roomCreateCreating, "Creating...");
    expect(l.roomCreateCreateRoom, "Create room");
    expect(l.roomLinkSendTheRoomTo, "Send the room to");
    expect(
      l.roomLinkTheyWillKnowThis,
      "They will know this room came from you. Inside it they are a key like everyone else.",
    );
    expect(l.roomLinkNoContactsYet, "No contacts yet");
    expect(l.roomLinkEndsIn("<time>"), "Ends in <time>");
    expect(
      l.roomLinkAnyoneWithThisCan,
      "Anyone with this can join until the room ends. They come in under a key made for this room, and see nothing sent before they arrived.",
    );
    expect(l.roomLinkRoomLinkCopied, "Room link copied");
    expect(l.roomLinkSendToAContact, "Send to a contact");
    expect(l.roomLinkCopyRoomLink, "Copy room link");
    expect(l.savedVoiceNote, "Voice note");
    expect(l.savedPhoto, "Photo");
    expect(l.savedSaved, "Saved");
    expect(l.savedNothingSavedYet, "Nothing saved yet");
    expect(l.savedChatGone, "That chat is no longer on this phone");
    expect(
      l.savedLongPressAnyMessage,
      "Long-press any message and tap save to keep it here.",
    );
    expect(l.savedViewInChat, "View in chat");
    expect(l.savedPhoto2, "Photo");
    expect(l.scanThatSNotA, "That's not a Kryfo QR · keep pointing");
    expect(l.scanScanAKryfoQr, "Scan a Kryfo QR");
    expect(l.scanFlash, "Flash");
    expect(
      l.scanPointAtAKryfo,
      "Point at a Kryfo QR · nothing leaves your phone",
    );
    expect(l.seenWhatWeCanSee, "What we can see");
    expect(
      l.seenEveryMessengerClaimsPrivacy,
      "Here is the list, by route, including the weak spots. Tap a row for the why.",
    );
    expect(
      l.seenHonestAboutTheLast,
      "The last rows are what the app lock, the wipe PIN and encrypted storage are for, and no tool saves you from someone holding your open phone. The full threat model is in THREAT_MODEL.md in the repo, written against LINDDUN. The code is open, so you can check all of this yourself.",
    );
    expect(l.seenHidden, "Hidden");
    expect(l.seenNever, "Never");
    expect(l.seenOnDevice, "On device");
    expect(l.seenYours, "Yours");
    expect(l.seenUnaudited, "Unaudited");
    expect(l.seenWhoYouTalkTo, "Who you talk to");
    expect(
      l.seenEachConversationGetsIts,
      "Each conversation gets its own address, derived from both keys. A relay sees unrelated drop boxes, not a pair of people. On Fast our servers see your IP address on the drop boxes you use, and when both people in a chat use Fast, that two IP addresses share one.",
    );
    expect(l.seenWhatYouSay, "What you say");
    expect(
      l.seenEndToEndEncrypted,
      "End to end encrypted with the signal double ratchet, then sealed again inside a gift wrap. We cannot read it.",
    );
    expect(l.seenYourIpAddress, "Your ip address");
    expect(l.seenYourContactGraph, "Your contact graph");
    expect(
      l.seenKryfoDoesNotScan,
      "Kryfo does not scan your contacts. No phone number exists here to leak. On Fast our servers could piece some of it together from which IP addresses share drop boxes. They keep no record of it.",
    );
    expect(l.seenIntroducer, "Introducer");
    expect(
      l.seenWhenAContactIntroduces,
      "When a contact introduces you to someone, that contact learns the two of you are now connected. Nobody else does. The relay sees ciphertext, and no server ever sees the graph.",
    );
    expect(l.seenTheScamShield, "The scam shield");
    expect(l.seenBurnerRooms, "Burner rooms");
    expect(l.seenRoomKeys, "Room keys");
    expect(l.groupChatNobodyHereYet, "Nobody is here yet.");
    expect(
      l.groupChatShareTheRoomLink,
      "Share the room link. Whoever joins reads what is written from then on.",
    );
    expect(l.groupChatNobodyToReadIt, "Nobody else is here to read it.");
    expect(
      l.seenYouJoinARoom,
      "You join a room under a key made for it, so the people inside learn nothing that works elsewhere. Late joiners get no history. At expiry the keys, the messages and the media are destroyed.",
    );
    expect(l.seenLinkPreviews, "Link previews");
    expect(l.seenOverTor, "Over Tor");
    expect(
      l.seenAPreviewIsFetched,
      "A preview is fetched by the sender, over Tor, and travels inside the encrypted message. The receiving phone makes no request. The website learns that someone using Tor asked for a page, and nothing else. No image is ever loaded, and a stranger's link stays plain text.",
    );
    expect(l.seenASeizedUnlockedPhone, "A seized unlocked phone");
    expect(
      l.seenIfSomeoneHoldsYour,
      "If someone holds your phone open, they read your messages. The app lock, wipe PIN and encrypted storage help before that point, not after it.",
    );
    expect(l.seenTheCryptoItself, "The crypto itself");
    expect(
      l.seenTheRatchetAndStorage,
      "The ratchet and storage layers are standard. The layer joining them is ours and no one independent has reviewed it. It is alpha software.",
    );
    expect(l.seenFast, "Fast");
    expect(l.settingsWipeKryfo, "Wipe Kryfo?");
    expect(
      l.settingsIdentityMessagesContactsAnd,
      "Identity, messages, contacts and settings on this phone. Gone for good unless you have a backup.",
    );
    expect(l.commonContinue, "Continue");
    expect(l.settingsTypeWipeToConfirm("<word>"), "Type '<word>' to confirm");
    expect(l.settingsTheLastStepNothing, "The last step. Nothing survives it.");
    expect(l.settingsWipeWord, "wipe");
    expect(l.settingsWipeKryfo2, "Wipe Kryfo");
    expect(l.settingsYourProtections, "Your protections");
    expect(l.settingsTorRouting, "Tor routing");
    expect(l.settingsOffFastMode, "Off · fast mode");
    expect(l.settingsCoverFast, "Paused in Fast mode");
    expect(l.settingsCoverAlwaysOn, "Needs Always on");
    expect(l.settingsCoverSaver, "Paused while data saver is on");
    expect(l.settingsCoverPush, "Paused for a while after push");
    expect(l.settingsCoverOffline, "Paused while offline");
    expect(l.settingsCoverPublic, "Paused on public relays");
    expect(l.settingsCoverStarting, "Starting…");
    expect(l.settingsCoverStartingLine, "Waiting for our servers to be ready");
    expect(l.coverInfoLabel, "About light cover traffic");
    expect(l.coverInfoBody, "Sends small dummy messages to your own inbox while Kryfo is in use, so your real messages are harder to spot.");
    expect(l.coverInfoRunsWhen, "It runs when:");
    expect(l.coverInfoPrivate, "Private mode is on");
    expect(l.coverInfoSaverOff, "Data saver is off");
    expect(l.coverInfoOpen, "Kryfo is open (or in the tray on PC)");
    expect(l.coverInfoGotIt, "Got it");
    expect(l.coverInfoMet, "Yes");
    expect(l.coverInfoNotMet, "Not now");
    expect(l.settingsAppLock, "App lock");
    expect(l.settingsBlockedByAndroid, "Blocked by Android");
    expect(l.settingsSpeedPrivacy, "Speed & privacy");
    expect(l.settingsFast, "Fast");
    expect(l.settingsOnion3Hops, "Onion · 3 hops");
    expect(
      l.settingsPreviewHidden("<deliveryModeName>"),
      "<deliveryModeName> · preview hidden",
    );
    expect(
      l.settingsPreviewShown("<deliveryModeName>"),
      "<deliveryModeName> · preview shown",
    );
    expect(l.settingsRunInBackground, "Run in background");
    expect(l.settingsSoMessagesArrive, "So messages arrive");
    expect(l.settingsTransport, "Transport");
    expect(l.settingsWhatTheNetworkIs, "What the network is doing");
    expect(l.settingsBlocked, "Blocked");
    expect(l.settingsAcceptIntroductions, "Accept introductions");
    expect(
      l.settingsFriendsCanIntroduceYou,
      "Friends can introduce you to theirs",
    );
    expect(l.settingsScamShield, "Scam shield");
    expect(l.settingsLightTheme, "Light theme");
    expect(l.settingsSameProtectionBrighter, "Same protection, brighter");
    expect(l.settingsAppLock2, "App lock");
    expect(l.settingsYourPinAndA, "Your PIN and Advanced protection");
    expect(l.settingsPinWipePin, "PIN · wipe PIN");
    expect(l.settingsBackUpIdentity, "Back up identity");
    expect(l.settingsEncryptedFile, "Encrypted file");
    expect(l.settingsRestoreFromBackup, "Restore from backup");
    expect(l.settingsReplaceCurrent, "Replace current");
    expect(l.settingsWhyKryfo, "Why Kryfo");
    expect(l.settingsHowItProtectsYou, "How it protects you");
    expect(l.settingsResetMyInviteLink, "Reset my invite link");
    expect(
      l.settingsOldLinksAndCodes,
      "Old links and codes stop working, for everyone",
    );
    expect(l.settingsResetInviteLink, "Reset invite link?");
    expect(
      l.settingsAnyoneWithAnOld,
      "Anyone with an old code or link stops being able to reach you, on every route. People who have it but never used it will need a new one from you. Contacts, chats and history stay.",
    );
    expect(l.settingsReset, "Reset");
    expect(l.settingsInviteResetShareThe, "Invite reset · share the new code");
    expect(l.settingsWhatWeCanSee, "What we can see");
    expect(l.settingsTheHonestList, "The honest list");
    expect(l.settingsVersion, "Version");
    expect(l.settingsVersionAlpha("0.6.0"), "0.6.0 · alpha");
    expect(l.settingsReportAnIssue, "Report an issue");
    expect(l.settingsBugOrSecurityFlaw, "Bug or security flaw");
    expect(l.settingsOpenSource, "Open source");
    expect(l.settingsLinkCopied, "Link copied");
    expect(
      l.settingsTheOfflineMapIn,
      "The offline map in Tools is drawn from Natural Earth (public domain). Town names are from GeoNames, geonames.org, under CC BY 4.0.",
    );
    expect(
      l.settingsNotIndependentlyAuditedPre,
      "Not independently audited. Alpha: good for testing, not yet for high-stakes use.",
    );
    expect(l.settingsDangerZone, "Danger zone");
    expect(l.settingsWipeKryfoFromThis, "Wipe Kryfo from this phone");
    expect(l.toolsMoreTools, "More tools");
    expect(l.toolsMakeAPrivateQr, "Make a private QR code");
    expect(
      l.toolsLinksWiFiContacts,
      "Links, Wi-Fi, contacts and more. Made offline",
    );
    expect(l.toolsLockAFile, "Lock a file");
    expect(
      l.toolsWithAPasswordOpens,
      "With a password. Opens anywhere with age",
    );
    expect(l.toolsOpenALockedFile, "Open a locked file");
    expect(l.toolsAnyAgeFileSomeone, "Any .age file someone sent you");
    expect(l.toolsWorksOfflineNoContacts, "Works offline · no contacts needed");
    expect(l.toolsUsefulFrom, "Useful from");
    expect(l.toolsTheFirstMinute, "the first minute.");
    expect(
      l.toolsEverythingHereHappensOn,
      "Everything here happens on this phone. Nothing is uploaded, and nobody else has to be on Kryfo.",
    );
    expect(l.toolsPhotoCleaner, "Photo cleaner");
    expect(
      l.toolsRemovesHiddenInfo,
      "Removes hidden info (metadata) like place, time and phone model",
    );
    expect(
      l.toolsPickAPhotoAnd,
      "Pick a photo or video to see what it gives away, then remove all of it with one tap. You can also share one to Kryfo from your gallery.",
    );
    expect(l.toolsPickAPhoto, "Pick a photo");
    expect(l.toolsVideo, "Video");
    expect(l.transportTransport, "Transport");
    expect(
      l.transportNothingHereLeavesThe,
      "Nothing here leaves the phone. It is the same state the engine uses to decide what to do.",
    );
    expect(l.transportStayingAlive, "Staying alive");
    expect(l.transportCanSend, "Can send");
    expect(l.commonYes, "Yes");
    expect(l.transportNotYet, "Not yet");
    expect(l.transportOnline, "Online");
    expect(l.transportOffline, "Offline");
    expect(l.transportQueuedToSend, "Queued to send");
    expect(l.transportOnionPublished, "Onion published");
    expect(l.transportYes("<uploads>"), "Yes (<uploads>)");
    expect(l.transportTryingS("<pubFor>"), "Trying <pubFor>s");
    expect(l.transportBenchedS("<r>"), "Benched <r>s");
    expect(l.transportFails(0), "0 fails");
    expect(l.transportFails(1), "1 fail");
    expect(l.transportFails(2), "2 fails");
    expect(l.transportFails(5), "5 fails");
    expect(l.transportOk, "OK");
    expect(l.transportRelaySubscriptions, "Relay subscriptions");
    expect(l.transportLastSent, "Last sent");
    expect(l.transportNever, "Never");
    expect(l.transportSAgo("<sx>"), "<sx>s ago");
    expect(l.transportLastReceived, "Last received");
    expect(l.transportSAgo2("<rx>"), "<rx>s ago");
    expect(
      l.transportWithNoContactsThe,
      "With no contacts the app subscribes to no relay addresses, so no message can reach you. Scan someone to fix it.",
    );
    expect(l.transportSendAnythingWaitingNow, "Send anything waiting, now");
    expect(l.transportSending, "Sending…");
    expect(l.transportNothingLeftWaiting, "Nothing left waiting");
    expect(l.transportStillWaiting("<x>"), "Still waiting: <x>");
    expect(l.transportOff, "Off");
    expect(l.transportStarting, "Starting");
    expect(l.transportBootstrapped, "Bootstrapped");
    expect(l.transportPublishingAddress, "Publishing address");
    expect(l.transportReachable, "Reachable");
    expect(l.transportOurRelayOnion, "Our relay (onion)");
    expect(l.transportNever2, "never");
    expect(l.transportJustNow, "Just now");
    expect(l.transportMAgo("<inMinutes>"), "<inMinutes>m ago");
    expect(l.transportHAgo("<inHours>"), "<inHours>h ago");
    expect(l.transportDAgo("<inDays>"), "<inDays>d ago");
    expect(l.transportM("<inMinutes>"), "<inMinutes>m");
    expect(l.transportHM("<inHours>", "<d>"), "<inHours>h <d>m");
    expect(l.transportD("<inDays>"), "<inDays>d");
    expect(l.transportMb("<b>"), "<b> MB");
    expect(l.transportYesCheckedJustNow, "Yes · checked just now");
    expect(l.transportNoLast("<ago>"), "No · last <ago>");
    expect(l.transportLastMessageIn, "Last message in");
    expect(l.transportBatteryExemption, "Battery exemption");
    expect(l.transportUnknown, "Unknown");
    expect(l.transportExempt, "Exempt");
    expect(l.transportNotExemptTapTo, "Not exempt · tap to fix");
    expect(l.transportProcessUp, "Process up");
    expect(l.transportLastStop, "Last stop");
    expect(l.transportEngine("<mb>", "<mb2>"), "<mb> · engine <mb2>");
    expect(l.transportLastRelayArrival, "Last relay arrival");
    expect(l.transportLastCheckIn, "Last check-in");
    expect(l.transportNoneYet, "None yet");
    expect(l.transportLastTorReconnect, "Last Tor reconnect");
    expect(l.transportCatchUpByRelay, "Catch-up by relay");
    expect(l.transportControlPort, "Control port");
    expect(l.transportDialsTimeouts(0, 0), "0 dials · 0 timeouts");
    expect(l.transportDialsTimeouts(0, 1), "0 dials · 1 timeout");
    expect(l.transportDialsTimeouts(0, 2), "0 dials · 2 timeouts");
    expect(l.transportDialsTimeouts(0, 5), "0 dials · 5 timeouts");
    expect(l.transportDialsTimeouts(1, 0), "1 dial · 0 timeouts");
    expect(l.transportDialsTimeouts(1, 1), "1 dial · 1 timeout");
    expect(l.transportDialsTimeouts(1, 2), "1 dial · 2 timeouts");
    expect(l.transportDialsTimeouts(1, 5), "1 dial · 5 timeouts");
    expect(l.transportDialsTimeouts(2, 0), "2 dials · 0 timeouts");
    expect(l.transportDialsTimeouts(2, 1), "2 dials · 1 timeout");
    expect(l.transportDialsTimeouts(2, 2), "2 dials · 2 timeouts");
    expect(l.transportDialsTimeouts(2, 5), "2 dials · 5 timeouts");
    expect(l.transportDialsTimeouts(5, 0), "5 dials · 0 timeouts");
    expect(l.transportDialsTimeouts(5, 1), "5 dials · 1 timeout");
    expect(l.transportDialsTimeouts(5, 2), "5 dials · 2 timeouts");
    expect(l.transportDialsTimeouts(5, 5), "5 dials · 5 timeouts");
    expect(l.transportJobRuns, "Job runs");
    expect(l.transportLast("<jobRuns>", "<ago>"), "<jobRuns> · last <ago>");
    expect(l.transportQuietStretches, "Quiet stretches");
    expect(l.transportNone, "None");
    expect(l.transportClearThisRecord, "Clear this record");
    expect(l.transportNothingYetThisProcess, "Nothing yet this process");
    expect(l.transportM2("<mins>"), "<mins>m");
    expect(l.transportHM2("<mins>", "<mins2>"), "<mins>h <mins2>m");
    expect(l.transportTo("<t>", "<t2>"), "<t> to <t2>");
    expect(l.vouchersVouchedBy(0), "Vouched by 0");
    expect(l.vouchersVouchedBy(1), "Vouched by");
    expect(l.vouchersVouchedBy(2), "Vouched by 2");
    expect(l.vouchersVouchedBy(5), "Vouched by 5");
    expect(l.wallpaperAtmosphere, "Atmosphere");
    expect(l.wallpaperJustForYouThey, "Just for you. They see their own.");
    expect(l.wallpaperYourPhoto, "Your photo");
    expect(l.wallpaperFromYourPhotos, "From your photos");
    expect(l.wallpaperKeepIt, "Keep it");
    expect(l.whyKryfoWhyKryfo, "Why Kryfo");
    expect(
      l.whyKryfoKryfoKreeFoGreek,
      "Kryfo · KREE-fo · greek for hidden.\nA quiet place to talk, built so no one is watching.",
    );
    expect(l.whyKryfoRoutedThroughTor, "Routed through Tor");
    expect(
      l.whyKryfoByDefaultEveryMessage,
      "By default every message travels through Tor, a chain of relays. No one, not us and not your network, can see who you talk to or where you are.",
    );
    expect(l.whyKryfoEndToEndEncrypted, "End-to-end encrypted");
    expect(
      l.whyKryfoMessagesAreSealedWith,
      "Messages are sealed with keys only you and the person you are talking to hold. We cannot read them.",
    );
    expect(l.whyKryfoNoServersHoldingYour, "No servers holding your life");
    expect(
      l.whyKryfoNoAccountNoPhone,
      "No account, no phone number, no central server storing your chats. They live on this phone, encrypted at rest.",
    );
    expect(l.whyKryfoNothingLeaks, "Nothing leaks");
    expect(
      l.whyKryfoNoReceiptsTyping,
      "No read receipts, no contact list uploaded. Typing shows only to the person you write to, straight over Tor, never through a server. Most apps leak metadata. Kryfo is built not to.",
    );
    expect(l.whyKryfoVerifyItIsReally, "Verify it is really them");
    expect(
      l.whyKryfoCompareASafetyNumber,
      "Compare a safety number in person or over a channel you trust, so you know no one is impersonating your contact.",
    );
    expect(l.whyKryfoTheHonestPart, "The honest part");
    expect(
      l.whyKryfoKryfoIsPreAlpha,
      "Kryfo is in alpha and has not been audited. The crypto is real but no outside expert has checked it yet, so do not rely on it yet where your safety depends on it.",
    );
    expect(l.cleanerLocation, "Location");
    expect(l.cleanerAlreadyBlankedByAndroid, "already blanked by Android");
    expect(l.cleanerPhoneModel, "Phone model");
    expect(l.cleanerTimeTaken, "Time taken");
    expect(l.cleanerSerialNumber, "Serial number");
    expect(l.cleanerOwnerName, "Owner name");
    expect(l.cleanerHiddenThumbnail, "Hidden thumbnail");
    expect(l.cleanerContentCredentials, "Content credentials");
    expect(l.cleanerDataAfterThePicture, "Data after the picture");
    expect(l.cleaner1OtherField(0), "0 other fields");
    expect(l.cleaner1OtherField(1), "1 other field");
    expect(l.cleaner1OtherField(2), "2 other fields");
    expect(l.cleaner1OtherField(5), "5 other fields");
    expect(
      l.lockWordsFourRandomWordsBeat,
      "Four random words beat one clever one.",
    );
    expect(l.lockWordsTooShortAtLeast(0), "Too short. At least 0 characters.");
    expect(l.lockWordsTooShortAtLeast(1), "Too short. At least 1 character.");
    expect(l.lockWordsTooShortAtLeast(2), "Too short. At least 2 characters.");
    expect(l.lockWordsTooShortAtLeast(5), "Too short. At least 5 characters.");
    expect(
      l.lockWordsWeakWhoeverGetsThe,
      "Weak. Whoever gets the file can guess as fast as they like.",
    );
    expect(l.lockWordsFairLongerIsStronger, "Fair. Longer is stronger.");
    expect(
      l.lockWordsStrongFourRandomWords,
      "Strong. Four random words beat one clever one.",
    );
    expect(l.photoStoryKm("<m>"), "<m> km");
    expect(l.photoStory1Metre(0), "0 metres");
    expect(l.photoStory1Metre(1), "1 metre");
    expect(l.photoStory1Metre(2), "2 metres");
    expect(l.photoStory1Metre(5), "5 metres");
    expect(l.photoStoryFarFromAnyTown, "Far from any town");
    expect(l.photoStoryNear("<where>"), "Near <where>");
    expect(
      l.photoStoryAboutKmFrom("<near>", "<where>"),
      "About <near> km from <where>",
    );
    expect(l.photoStoryS("<s>"), "<s> s");
    expect(l.photoStory1S("<s>"), "1/<s> s");
    expect(l.photoStoryNotAKindKryfo, "Not a kind Kryfo can read.");
    expect(l.photoStorySoItWillNot, "So it will not guess.");
    expect(l.photoStoryThisFileIsDamaged, "This file is damaged or cut short.");
    expect(
      l.photoStoryKryfoCouldNotRead,
      "Kryfo could not read it to the end.",
    );
    expect(l.photoStoryWhereItWasRecorded, "Where it was recorded");
    expect(l.photoStoryWhereItWasTaken, "Where it was taken");
    expect(l.photoStoryLocation("<coordsLine>"), "Location: <coordsLine>");
    expect(
      l.photoStoryHeightAboveTheSea("<fix>"),
      "Height above the sea: <fix> m",
    );
    expect(l.photoStoryLocationHiddenByAndroid, "Location hidden by Android");
    expect(
      l.photoStoryAndroidBlanksItWhen,
      "Android blanks it when a photo is picked this way. Sharing it to Kryfo from your gallery often keeps it. The one in your gallery may still have it.",
    );
    expect(
      l.photoStoryLocationBlankedByAndroid,
      "Location: blanked by Android before Kryfo saw it",
    );
    expect(l.photoStoryF("<r>"), "f/<r>");
    expect(l.photoStoryWhatTookIt, "What took it");
    expect(l.photoStoryPhoneOrCamera("<phone>"), "Phone or camera: <phone>");
    expect(l.photoStoryWhenItWasRecorded, "When it was recorded");
    expect(l.photoStoryToTheSecondWith, "To the second, with the time zone");
    expect(l.photoStoryToTheSecond, "To the second");
    expect(l.photoStoryTime("<dateFormat>"), "Time: <dateFormat>");
    expect(l.photoStoryLens, "Lens");
    expect(l.photoStoryLens2("<lens>"), "Lens: <lens>");
    expect(l.photoStorySoftware, "Software");
    expect(l.photoStorySoftware2("<software>"), "Software: <software>");
    expect(l.photoStorySerialNumber, "Serial number");
    expect(l.photoStorySerialNumber2("<serial>"), "Serial number: <serial>");
    expect(l.photoStoryOwnerName, "Owner name");
    expect(l.photoStoryOwner("<r>"), "Owner: <r>");
    expect(l.photoStoryHiddenThumbnail, "Hidden thumbnail");
    expect(
      l.photoStoryASmallCopyOf,
      "A small copy of the picture inside the file. It can show what a crop removed",
    );
    expect(l.photoStoryMakerNotes, "Maker notes");
    expect(
      l.photoStoryMakerNotesABlock,
      "Maker notes: a block only the maker can read",
    );
    expect(l.photoStoryEditingHistory, "Editing history");
    expect(l.photoStoryXmpEditingHistoryAnd, "XMP: editing history and tags");
    expect(l.photoStoryCaptions, "Captions");
    expect(l.photoStoryIptcCaptionsAndCredits, "IPTC: captions and credits");
    expect(l.photoStoryComment, "Comment");
    expect(l.photoStoryAWrittenComment, "A written comment");
    expect(l.photoStoryContentCredentials, "Content credentials");
    expect(l.photoStorySecondPicture, "Second picture");
    expect(
      l.photoStoryASecondPictureInside,
      "A second picture inside the file",
    );
    expect(l.photoStoryMotionVideo, "Motion video");
    expect(l.photoStoryAShortVideoInside, "A short video inside the file");
    expect(l.photoStorySaveTime, "Save time");
    expect(l.photoStoryTheTimeItWas, "The time it was last saved");
    expect(l.photoStoryTimeStamps, "Time stamps");
    expect(l.photoStoryCreationTimeStamps, "Creation time stamps");
    expect(l.photoStoryDataAfterThePicture, "Data after the picture");
    expect(
      l.photoStoryDataAfterTheEnd(0),
      "Data after the end of the picture: 0 bytes",
    );
    expect(
      l.photoStoryDataAfterTheEnd(1),
      "Data after the end of the picture: 1 byte",
    );
    expect(
      l.photoStoryDataAfterTheEnd(2),
      "Data after the end of the picture: 2 bytes",
    );
    expect(
      l.photoStoryDataAfterTheEnd(5),
      "Data after the end of the picture: 5 bytes",
    );
    expect(l.photoStoryTextField("<k>"), "Text field: <k>");
    expect(l.photoStoryVideoTag("<k>"), "Video tag: <k>");
    expect(l.photoStoryAlso("<k>"), "Also: <k>");
    expect(
      l.photoStoryCameraSettingsFlashFocus(0),
      "0 camera settings (flash, focus, exposure)",
    );
    expect(
      l.photoStoryCameraSettingsFlashFocus(1),
      "1 camera setting (flash, focus, exposure)",
    );
    expect(
      l.photoStoryCameraSettingsFlashFocus(2),
      "2 camera settings (flash, focus, exposure)",
    );
    expect(
      l.photoStoryCameraSettingsFlashFocus(5),
      "5 camera settings (flash, focus, exposure)",
    );
    expect(l.photoStory1MoreField(0), "0 more fields");
    expect(l.photoStory1MoreField(1), "1 more field");
    expect(l.photoStory1MoreField(2), "2 more fields");
    expect(l.photoStory1MoreField(5), "5 more fields");
    expect(l.photoStoryCameraSettings, "Camera settings");
    expect(
      l.photoStoryAccurateToAbout("<metres>"),
      "Accurate to about <metres>.",
    );
    expect(l.photoStoryEnoughToFindThe, "Enough to find the door.");
    expect(l.photoStoryEnoughToFindTheStreet, "Enough to find the street.");
    expect(l.photoStoryEnoughToFindTheArea, "Enough to find the area.");
    expect(l.photoStoryItKnowsWhereYou, "It knows where you were.");
    expect(l.photoStoryDownToTheBuilding, "Down to the building.");
    expect(l.photoStoryAndroidHidTheLocation, "Android hid the location.");
    expect(l.photoStoryTheOriginalMayStill, "The original may still carry it.");
    expect(l.photoStoryNoLocationInThis, "No location in this one.");
    expect(l.photoStoryItStillSaysPlenty, "It still says plenty.");
    expect(l.photoStoryThisOneKnowsNothing, "This one knows nothing.");
    expect(l.photoStoryNothingToRemove, "Nothing to remove.");
    expect(l.qrPayloadOpensALink, "OPENS A LINK");
    expect(l.qrPayloadOpens("<host>"), "OPENS <host>");
    expect(l.qrPayloadShowsANote, "SHOWS A NOTE");
    expect(l.qrPayloadScanToJoin, "SCAN TO JOIN");
    expect(l.qrPayloadScanToJoin2("<oneLine>"), "SCAN TO JOIN · <oneLine>");
    expect(
      l.qrPayloadANetworkNameIs,
      "A network name is 32 characters at most.",
    );
    expect(
      l.qrPayloadAWiFiPassword,
      "A Wi-Fi password has at least 8 characters.",
    );
    expect(l.qrPayloadSavesAContact, "SAVES A CONTACT");
    expect(l.qrPayloadWritesAnEmail, "WRITES AN EMAIL");
    expect(
      l.qrPayloadThatDoesNotLook,
      "That does not look like an email address.",
    );
    expect(l.qrPayloadCallsANumber, "CALLS A NUMBER");
    expect(l.qrPayloadWritesAText, "WRITES A TEXT");
    expect(l.qrPayloadOpensAMap, "OPENS A MAP");
    expect(
      l.qrPayloadLatitudeRunsFrom90,
      "Latitude runs from -90 to 90, longitude from -180 to 180.",
    );
    expect(l.qrPayloadPayThisAddress, "PAY THIS ADDRESS");
    expect(
      l.qrPayloadABitcoinAddressIs,
      "A bitcoin address is letters and digits only.",
    );
    expect(
      l.qrPayloadTheAmountIsIn,
      "The amount is in BTC, with up to 8 decimals.",
    );
    expect(l.vouchTextAnd("<names>", "<names2>"), "<names> and <names2>");
    expect(
      l.vouchTextAndOtherYouKnow("<names>", "<names2>", 0),
      "<names>, <names2> and 0 others you know",
    );
    expect(
      l.vouchTextAndOtherYouKnow("<names>", "<names2>", 1),
      "<names>, <names2> and 1 other you know",
    );
    expect(
      l.vouchTextAndOtherYouKnow("<names>", "<names2>", 2),
      "<names>, <names2> and 2 others you know",
    );
    expect(
      l.vouchTextAndOtherYouKnow("<names>", "<names2>", 5),
      "<names>, <names2> and 5 others you know",
    );
    expect(l.vouchTextVouchedBy("<vouchNames>"), "Vouched by <vouchNames>");
    expect(
      l.vouchTextIntroducedBy("<vouchNames>"),
      "Introduced by <vouchNames>",
    );
    expect(
      l.vouchTextThisSharesSAddress("<a>", "<b>"),
      "This shares <a>'s address with <b>",
    );
    expect(l.bootFailedKryfoCouldNotStart, "Kryfo could not start");
    expect(
      l.bootFailedThisIsAFault,
      "This is a fault on this device, not the network. Tor is not involved.",
    );
    expect(
      l.bootFailedKeysDidNotAnswer,
      "Your phone's key storage stopped answering. Closing and reopening Kryfo usually fixes this.",
    );
    expect(l.bootFailedCloseAndReopen, "Close and reopen Kryfo");
    expect(l.torBootSplashTakingLonger, "This is taking longer than usual");
    expect(l.torBootSplashHopEntry, "Entry");
    expect(l.torBootSplashHopMiddle, "Middle");
    expect(l.torBootSplashHopExit, "Exit");
    expect(l.kryfoLinkTextThatLinkIsNot, "That link is not one Kryfo can read");
    expect(l.kryfoLinkTextAdd("<who>"), "Add <who>?");
    expect(
      l.kryfoLinkTextThisIsAnInvite("<who>"),
      "This is an invite to talk to <who>. Add them only if you know where the link came from.",
    );
    expect(l.kryfoLinkTextAddThem, "Add them");
    expect(l.kryfoLinkTextNotNow, "Not now");
    expect(l.kryfoLinkTextJoin("<roomName>"), "Join <roomName>");
    expect(l.kryfoLinkTextKryfoLink, "Kryfo link");
    expect(l.kryfoLinkTextAdd2("<who>"), "Add <who>");
    expect(l.kryfoLinkTextBurnerRoom, "Burner room");
    expect(l.kryfoLinkTextThisRoomHasClosed, "This room has closed");
    expect(l.kryfoLinkTextClosesIn("<time>"), "Closes in <time>");
    expect(
      l.kryfoLinkTextClosesInUpTo(0, "<time>"),
      "Closes in <time> · up to 0",
    );
    expect(
      l.kryfoLinkTextClosesInUpTo(1, "<time>"),
      "Closes in <time> · up to 1",
    );
    expect(
      l.kryfoLinkTextClosesInUpTo(2, "<time>"),
      "Closes in <time> · up to 2",
    );
    expect(
      l.kryfoLinkTextClosesInUpTo(5, "<time>"),
      "Closes in <time> · up to 5",
    );
    expect(l.kryfoLinkTextJoin2, "Join");
    expect(
      l.kryfoLinkTextYouJoinUnderA,
      "You join under a key made for this room. Nobody in it sees your three words.",
    );
    expect(l.linkStubFetchedOverTorBy, "Fetched over Tor · by your device");
    expect(
      l.linkStubFetchedOverTorByTheirDevice,
      "Fetched over Tor · by their device",
    );
    expect(l.placeStubLocation, "Location");
    expect(l.mediaBubblesB("<bytes>"), "<bytes> B");
    expect(l.mediaBubblesKb("<bytes>"), "<bytes> KB");
    expect(l.mediaBubblesMb("<bytes>"), "<bytes> MB");
    expect(l.mediaBubblesFile, "FILE");
    expect(l.mediaBubblesAudioUnavailable, "Audio unavailable");
    expect(l.mediaBubblesHidden, "Hidden");
    expect(l.mediaBubblesSendPhoto, "Send photo");
    expect(l.mediaBubblesAddACaption, "Add a caption…");
    expect(l.motionStandby, "STANDBY");
    expect(l.motionConnecting, "CONNECTING");
    expect(l.motionBuilding, "BUILDING");
    expect(l.motionPublishing, "PUBLISHING");
    expect(l.motionReady, "READY");
    expect(l.motionPreparingToConnect, "Preparing to connect");
    expect(l.motionFindingAPrivatePath, "Finding a private path");
    expect(l.motionCarvingThePath, "Carving the path");
    expect(l.motionAnnouncingYourArrival, "Announcing your arrival");
    expect(l.motionReadyToChat, "Ready to chat");
    expect(
      l.motionAddressFinishing,
      "Messages already go out through Tor. Your private address finishes in the background.",
    );
    expect(l.motionYouReAnonymous, "You're anonymous");
    expect(
      l.motionTorIsStartingIn,
      "Tor is starting in the background. This graph lights up as the connection forms.",
    );
    expect(
      l.motionMakingAFreshRoute,
      "Making a fresh route through anonymous relays.",
    );
    expect(
      l.motionBouncingThroughRelaysSo,
      "Bouncing through relays so no one can trace this back to you.",
    );
    expect(
      l.motionTellingTheNetworkYou,
      "Telling the network you're online, without revealing where.",
    );
    expect(
      l.motionYourIpIsHidden,
      "Your ip is hidden. Only people with your Kryfo can reach you.",
    );
    expect(l.motionBuilding2, "building");
    expect(l.motionOpen, "open");
    expect(l.motionLive, "live");
    expect(l.motionCircuit("<circuit>"), "Circuit · *<circuit>*");
    expect(l.motionDelivered, "Delivered");
    expect(l.motionSent, "Sent");
    expect(l.motion1Hop, "1 hop");
    expect(l.motion3Hops, "3 hops");
    expect(
      l.movedStripThisKryfoHasMoved,
      "This Kryfo has moved to another device. Nothing sent from here reaches anyone.",
    );
    expect(l.navBarChats, "Chats");
    expect(l.navBarTools, "Tools");
    expect(l.navBarSupport, "Support");
    expect(l.navBarMe, "Me");
    expect(l.pairCodePanelPuttingYourInviteIn, "Putting your invite in place");
    expect(l.pairCodePanelYourInviteIsNot, "Your invite is not ready yet");
    expect(l.pairCodePanelWorking, "Working");
    expect(l.pairCodePanelCodeCopied, "Code copied");
    expect(l.pairCodePanelBurnsIn("<mm>", "<ss>"), "Burns in <mm>:<ss>");
    expect(
      l.pairCodePanelTheyTapAddChoose,
      "They tap add, choose code, and type these.",
    );
    expect(l.pinsPinnedMessages("<count>"), "Pinned messages · <count>");
    expect(l.pinsPinnedMessages2, "Pinned messages");
    expect(l.pinsPhoto, "Photo");
    expect(l.pinsVoiceMessage, "Voice message");
    expect(l.pinsMessage, "Message");
    expect(l.pinsToday("<hm>"), "Today · <hm>");
    expect(l.pinsPinned, "Pinned");
    expect(
      l.pinsOf("<pinsLength>", "<kMaxPins>"),
      "<pinsLength> of <kMaxPins>",
    );
    expect(
      l.pinsNothingPinnedHereYet,
      "Nothing pinned here yet. Hold a message and choose Pin, and it waits here for everyone in the chat.",
    );
    expect(l.pinsJump, "Jump");
    expect(l.pinsUnpin, "Unpin");
    expect(
      l.previewStripFetchedOverTor("<domainOf>"),
      "<domainOf> · fetched over Tor",
    );
    expect(l.previewStripDropThePreview, "Drop the preview");
    expect(l.previewStripAddPreview, "Add preview");
    expect(l.previewStripFetchingOverTor, "Fetching over Tor…");
    expect(l.toolPartsB("<bytes>"), "<bytes> B");
    expect(l.toolPartsKb("<bytes>"), "<bytes> KB");
    expect(l.toolPartsMb("<mb>"), "<mb> MB");
    expect(l.torBootSplashNoShortcutsNoTraces, "No shortcuts, no traces");
    expect(
      l.torBootSplashTheNetworkThatKeeps,
      "The network that keeps you private is warming up",
    );
    expect(
      l.torBootSplashMadeOnThisPhone,
      "Made on this phone. Nothing is sent anywhere.",
    );
    expect(
      l.torBootSplashFirstLaunchTakesA,
      "First launch takes a moment · only on startup",
    );
    expect(
      l.videoBubbleNothingHereOpensThat,
      "Nothing here opens that · sharing instead",
    );
    expect(l.videoBubbleMb("<b>"), "<b> MB");
    expect(l.videoBubbleKb("<b>"), "<b> KB");
    expect(l.videoBubbleVideo, "Video");
    expect(l.notificationsChannelName, "Messages");
    expect(l.cameraClose, "Close");
    expect(l.cameraFlash, "Flash");
    expect(l.cameraPhoto, "Photo");
    expect(l.cameraVideo, "Video");
    expect(l.cameraRetake, "Retake");
    expect(l.seenIntroductions, "Introductions");
    expect(l.donateAddress, "Address");
    expect(l.donateCopy, "Copy");
    expect(l.donateDone, "Done");
    expect(l.donateTierSupporter, "Supporter");
    expect(l.donateTierPatron, "Patron");
    expect(l.donateTierGuardian, "Guardian");
    expect(l.chatBlock, "Block");
    expect(l.chatDecline, "Decline");
    expect(l.chatAccept, "Accept");
    expect(l.bridgesConnecting, "Connecting");
    expect(l.restoreMade, "Made");
    expect(l.restoreContacts, "Contacts");
    expect(l.restoreMessages, "Messages");
    expect(l.restoreAttachments, "Attachments");
    expect(l.profileIdentity, "Identity");
    expect(l.avatarPickerShape, "Shape");
    expect(l.avatarPickerColour, "Colour");
    expect(l.avatarPickerTurn, "Turn");
    expect(l.transportStatus, "Status");
    expect(l.transportBootstrap, "Bootstrap");
    expect(l.transportNetwork, "Network");
    expect(l.transportConnectivity, "Connectivity");
    expect(l.transportRelays, "Relays");
    expect(l.transportTraffic, "Traffic");
    expect(l.transportContacts, "Contacts");
    expect(l.transportKnown, "Known");
    expect(l.transportListening, "Listening");
    expect(l.transportMemory, "Memory");
    expect(l.settingsConnected, "Connected");
    expect(l.settingsOn, "On");
    expect(l.settingsOff, "Off");
    expect(l.settingsNotifications, "Notifications");
    expect(l.settingsPrivacy, "Privacy");
    expect(l.settingsSecurity, "Security");
    expect(l.settingsBackup, "Backup");
    expect(l.settingsVoice, "Voice");
    expect(l.settingsAbout, "About");
    expect(l.wallpaperGradients, "Gradients");
    expect(l.wallpaperPatterns, "Patterns");
    expect(l.wallpaperMoods, "Moods");
    expect(l.confirmSheetKeep, "Keep");
    expect(l.confirmSheetSave, "Save");
    expect(l.confirmSheetCancel, "Cancel");
    expect(l.languageTitle, "Language");
    expect(l.languageMatchPhone, "Match phone");
    expect(l.languageMatchPhoneValue("<language>"), "Match phone (<language>)");
    expect(
      l.languageRedrawLine,
      "Kryfo redraws in the new language and opens on your chats.",
    );
    expect(l.languageButton("<language>"), "Language: <language>");
    expect(l.androidServiceTitle, "Kryfo is on");
    expect(
      l.androidServiceText,
      "Your encrypted line stays open so messages arrive",
    );
    expect(l.androidChannelName, "Staying connected");
    expect(
      l.androidChannelDescription,
      "Keeps Kryfo connected so encrypted messages arrive while it is closed. Turning this off stops delivery.",
    );
    expect(l.videoViewerPlay, "Play");
    expect(l.videoViewerPause, "Pause");
    expect(l.videoViewerPlayAgain, "Play again");
    expect(l.videoViewerCannotPlay, "This phone can't play this video here.");
    expect(l.videoViewerOpenElsewhere, "Open in another app");
    expect(l.photoKnowsLookedFor, "Looked for");
    expect(l.photoKnowsNotInIt, "Not in it");
    expect(l.stickerOpen, "Stickers");
    expect(l.stickerRecent, "Recent");
    expect(l.stickerA11y("<emoji>"), "Sticker <emoji>");
    expect(l.stickerRemoveRecent, "Remove from recent");
    expect(l.stickerCouldNotLoad, "Stickers could not be loaded");
    expect(l.stickerLabel, "Sticker");
    expect(l.timedMessageLabel, "Timed message");
    expect(l.stickerNewer, "From a newer Kryfo");
    expect(l.groupChatFileReach(0, 4), "Sent · on its way");
    expect(l.groupChatFileReach(1, 4), "Sent · 1 of 4 has it");
    expect(l.groupChatFileReach(2, 4), "Sent · 2 of 4 have it");
    expect(l.groupChatFileReach(5, 6), "Sent · 5 of 6 have it");
    expect(l.groupChatFileGaveUp(1), "Sent · 1 didn't get it");
    expect(l.groupChatFileGaveUp(3), "Sent · 3 didn't get it");
    expect(l.gifBadge, "GIF");
    expect(l.gifPlay, "Play GIF");
    expect(l.gifSentInside, "Sent inside your message");
    expect(l.gifOptInTitle, "Search GIFs, privately");
    expect(
      l.gifOptInLead,
      "GIF search needs the internet, so it stays off until you want it.",
    );
    expect(l.gifOptInOverTor, "Searched over Tor");
    expect(l.gifOptInThroughKryfo, "Searched through Kryfo");
    expect(
      l.gifOptInAsksForYou,
      "Kryfo's server asks the GIF service for you. The service never sees you, and the server keeps no record of what you searched.",
    );
    expect(
      l.gifOptInLikeAPhoto,
      "The GIF travels encrypted, like a photo. Your friend's phone fetches nothing.",
    );
    expect(l.gifOptInOffWhenever, "Off whenever you like");
    expect(
      l.gifOptInWhereToTurnOff,
      "Settings, Privacy, GIF search. GIFs on your phone always work without it.",
    );
    expect(l.gifTurnOn, "Turn on GIF search");
    expect(l.gifNotNow, "Not now");
    expect(l.gifTab, "GIFs");
    expect(l.gifPhoneTab, "On this phone");
    expect(l.gifSearchHint, "Search GIFs");
    expect(l.gifClear, "Clear search");
    expect(l.gifServiceNeverSeesYou, "The GIF service never sees you");
    expect(l.gifTrending, "Trending");
    expect(l.gifOffline, "Tor is still connecting. GIFs come once it is up.");
    expect(l.gifBusy, "A lot of searches right now. Try again in a moment.");
    expect(l.gifUnreachable, "Couldn't reach Kryfo's GIF service.");
    expect(l.gifNothingFound, "No GIFs found. Try other words.");
    expect(l.gifCouldNotLoadMore, "Couldn't load more");
    expect(l.gifLoading, "Loading GIFs");
    expect(l.gifCouldNotGet, "Couldn't get that GIF. Try again.");
    expect(l.gifPoweredBy("<brand>"), "Powered by <brand>");
    expect(
      l.gifNeverSeesYou("<brand>"),
      "Searched through Kryfo, <brand> never sees you.",
    );
    expect(l.gifTileA11y("<number>"), "GIF <number>");
    expect(l.gifPhoneLine, "GIFs saved on this phone. Nothing goes online.");
    expect(l.gifPhoneChoose, "Choose a GIF");
    expect(l.settingsGifSearch, "GIF search");
    expect(
      l.settingsGifSearchHint,
      "Off until you turn it on. Kryfo's server searches for you, so the GIF service never sees you.",
    );
    expect(l.shareChooseChat, "Choose a chat");
    expect(l.shareNoChats, "No chats yet");
    expect(l.shareNoOne, "No one to share with");
    expect(
      l.valveStillConnecting,
      "Still connecting… Your messages go out as soon as the connection is back.",
    );
    expect(
      l.valveCouldNotReconnect,
      "Kryfo could not reconnect. Restarting it fixes this and keeps your messages.",
    );
    expect(l.valveRestartKryfo, "Restart Kryfo");
    expect(l.updateAvailable, "Update available");
    expect(l.updateReady("<version>"), "Kryfo <version> is ready to download");
    expect(l.settingsCheckForUpdates, "Check for updates");
    expect(
      l.settingsCheckForUpdatesHint,
      "Once a day over Tor. Asks kryfo.app for the newest version and sends nothing about you.",
    );
    expect(l.bridgesConnection, "Connection");
    expect(l.bridgesAutomatic, "Automatic");
    expect(
      l.bridgesKryfoFindsAWay,
      "Kryfo finds a way that works where you are.",
    );
    expect(
      l.bridgesTorVpnLine,
      "Inside a Tor VPN like Orbot, Kryfo starts on a bridge.",
    );
    expect(l.bridgesDirect, "Direct");
    expect(
      l.bridgesFastestWhereTorIsnt,
      "Fastest where Tor isn't blocked. Kryfo never connects outside Tor.",
    );
    expect(l.bridgesPasteABridge, "Paste a bridge");
    expect(
      l.bridgesPasteOrScanALine,
      "Paste or scan a line from the Tor Project or someone you trust.",
    );
    expect(l.bridgesMore, "More");
    expect(l.bridgesConnectingDots, "Connecting…");
    expect(l.bridgesAlmostThere, "Almost there");
    expect(l.bridgesStraightToTor, "Straight to Tor, no bridge needed");
    expect(l.bridgesThroughABridge, "Through a bridge");
    expect(l.bridgesTorSeemsBlocked, "Tor seems blocked on this network");
    expect(l.bridgesYourNetworkMayBe, "Your network may be limited");
    expect(l.bridgesTryingAnotherWay, "Trying another way…");
    expect(
      l.bridgesTryingAnotherWayOf("<attempt>", "<attempts>"),
      "Trying another way… (<attempt> of <attempts>)",
    );
    expect(
      l.bridgesAskingTheTorProject,
      "Asking the Tor Project what works here…",
    );
    expect(l.bridgesLookingForAVolunteer, "Looking for a volunteer");
    expect(l.bridgesFoundAVolunteer, "Found a volunteer, connecting");
    expect(l.bridgesCouldNotReachTheTor, "Couldn't reach the Tor Project");
    expect(
      l.bridgesConnectingThroughYourBridge,
      "Connecting through your bridge…",
    );
    expect(l.bridgesNothingGotThrough, "Nothing got through");
    expect(l.bridgesNoInternet, "No internet");
    expect(
      l.bridgesKryfoConnectsAsSoon,
      "Kryfo connects as soon as you're back online.",
    );
    expect(l.bridgesAsleepBetweenCheckIns, "Asleep between check-ins");
    expect(l.bridgesCheckingForMessages, "Checking for messages…");
    expect(l.bridgesNotNeededRightNow, "Not needed right now");
    expect(
      l.bridgesYouReOnAMode,
      "Your mode doesn't use Tor. These choices apply when you switch back.",
    );
    expect(l.bridgesOffline, "Offline");
    expect(l.bridgesGetABridge, "Get a bridge");
    expect(l.bridgesNotNow, "Not now");
    expect(l.bridgesTorIsBlockedOnThis, "Tor is blocked on this network");
    expect(
      l.bridgesKryfoCanAskThe,
      "Kryfo can ask the Tor Project for a bridge to get around it.",
    );
    expect(l.bridgesKryfoCanGetAround, "Kryfo can get around Tor blocks now");
    expect(l.bridgesTurnOnAutomatic, "Turn on automatic");
    expect(l.bridgesInUse, "In use");
    expect(l.bridgesNothingYet, "Nothing yet");
    expect(l.bridgesTorNoBridge, "Tor, no bridge");
    expect(l.bridgesBuiltIn, "built-in");
    expect(l.bridgesFromTheTorProjectLower, "from the Tor Project");
    expect(l.bridgesPastedLower, "pasted");
    expect(l.bridgesMethodFrom("<method>", "<from>"), "<method>, <from>");
    expect(l.bridgesBuiltInBridges, "Built-in bridges");
    expect(
      l.bridgesObfs4BridgesThatCome,
      "Bridges that come with Kryfo (obfs4). Quick to try, often blocked.",
    );
    expect(
      l.bridgesGoesThroughAVolunteer,
      "Goes through a volunteer's computer. Hard to block, slow to start.",
    );
    expect(
      l.bridgesBridgesTheTorProject,
      "Bridges the Tor Project gave you earlier.",
    );
    expect(l.bridgesAskTorProject, "Ask the Tor Project");
    expect(
      l.bridgesPlainAdvice,
      "Kryfo picks bridges automatically. Snowflake and WebTunnel work in "
      "most places. If one doesn't connect, try another, get a private bridge "
      "from the Tor Project, or ask a friend for a bridge line.",
    );
    expect(
      l.bridgesWhenTorIsBlockedAutomatic,
      "When Tor is blocked, Automatic asks the Tor Project what works in your country.",
    );
    expect(l.bridgesSavedLines, "Saved lines");
    expect(l.bridgesKryfoCanTUseThis, "Kryfo can't use this line");
    expect(l.bridgesTooLongForTor, "Too long for Tor to use");
    expect(l.bridgesPasteABridgeLine, "Paste a bridge line");
    expect(l.bridgesScanACode, "Scan a code");
    expect(l.bridgesUseThisBridge, "Use this bridge");
    expect(l.bridgesUseTheseBridges(2), "Use these 2 bridges");
    expect(l.bridgesUseTheseBridges(5), "Use these 5 bridges");
    expect(l.bridgesUseTheseBridges(21), "Use these 21 bridges");
    expect(
      l.bridgesNoneOfTheseAre,
      "None of these are bridge lines Kryfo understands.",
    );
    expect(l.bridgesThisLineIsTooLong, "This line is too long for Tor to use.");
    expect(
      l.bridgesKryfoCouldNotRead(5),
      "Kryfo couldn't read 5 of these lines",
    );
    expect(l.bridgesScanABridgeCode, "Scan a bridge code");
    expect(l.bridgesPointAtTheBridge, "Point at the bridge's QR code");
    expect(l.bridgesThatSNotABridge, "That's not a bridge line");
    expect(l.bridgesDetails, "Details");
    expect(l.bridgesThisBridgeIsnTGetting, "This bridge isn't getting through");
    expect(
      l.bridgesBridgesGoDeadWithout,
      "Bridges can stop working without warning. Automatic can find another way.",
    );
    expect(l.bridgesSwitchToAutomatic, "Switch to automatic");
    expect(l.bridgesTryAutomatic, "Try automatic");
    expect(
      l.settingsBridgesForNetworksThat,
      "Bridges, for networks that block Tor",
    );
    expect(l.torBootSplashConnect, "Connect");
    expect(l.transportBridgeMode, "Bridges");
    expect(l.transportBridgePhase, "Phase");
    expect(l.transportBridgeMethod, "Method");
    expect(l.transportBridgeError, "Last error");
    expect(
      l.bridgesWhenYouAskFor,
      "When you ask for bridges, the Tor Project sees your address. That's normal: it's how Tor Browser and every Tor app get bridges, and all it tells them is that someone asked for bridges. Nothing about your chats.",
    );
    expect(l.bridgesFromTheTorProject, "From the Tor Project");
    expect(l.bridgesSignInToThisWifi, "Sign in to this Wi-Fi");
    expect(l.bridgesUsingBuiltIn, "Using built-in bridges");
    expect(l.bridgesUsingSnowflake, "Using Snowflake");
    expect(l.bridgesUsingTorProject, "Using bridges from the Tor Project");
    expect(l.bridgesBridgeRemoved, "Bridge removed");
    expect(l.bridgesUndo, "Undo");
    expect(l.bridgesRemoveBridgeN("<n>"), "Remove bridge <n>");
    expect(
      l.torBootSplashIfTorIsBlocked,
      "If Tor is blocked or watched where you are, Kryfo can start through a bridge instead.",
    );
    expect(
      l.bridgesPasteTheLineThey,
      "Paste a bridge line, or scan its code. Take lines from the Tor Project or from people you know.",
    );
    expect(l.bridgesYourBridgeCouldNot, "Your bridge couldn't start");
    expect(
      l.bridgesKryfoStaysOfflineRather,
      "Kryfo stays offline rather than connect without it.",
    );
    expect(
      l.bridgesAutomaticFindsAWay,
      "Automatic finds a way by itself when Tor is blocked. To find a bridge, Kryfo may ask the Tor Project, if you agree.",
    );
    expect(
      l.bridgesThisNetworkWantsA,
      "This network wants a sign-in first. Once you're in, Kryfo connects.",
    );
    expect(l.bridgesWaitingForWifiSignIn, "Waiting for Wi-Fi sign-in");
    expect(l.bridgesOpenWifiSettings, "Open Wi-Fi settings");
    expect(l.torBootSplashTorIsBlockedHere, "Tor is blocked or watched here");
    expect(l.notesThisWeek, "This week");
    expect(l.notesShowMore, "Show more");
    expect(l.notesShowLess, "Show less");
    expect(l.voiceDisguiseHere, "Disguise my voice here");
    expect(l.chatBlockScreenshots, "Block screenshots");
    expect(
      l.chatShotsWhenTheyUpdate,
      "Available when they use the latest Kryfo on a phone",
    );
    expect(l.chatShotsWhenTheyUpdateDesk, "Available in Kryfo for Android");
    expect(
      l.chatShotsBothPhones,
      "Kryfo blocks screenshots and screen recording of this chat on both phones, and copying, forwarding or saving each other’s messages.",
    );
    expect(
      l.chatShotsBlocksBoth,
      "Blocks screenshots and screen recording on both phones, and copying, forwarding or saving each other’s messages.",
    );
    expect(l.chatShotsBlockedHere, "Kryfo blocks screenshots in this chat");
    expect(
      l.chatShotsMenuNote,
      "Copying, forwarding and saving their messages is off in this chat",
    );
    expect(
      l.chatShotsKeptOpen,
      "Opening their files in other apps is off in this chat",
    );
    expect(l.searchKeptMatches(1), "1 match · open the chat to see it");
    expect(l.searchKeptMatches(4), "4 matches · open the chat to see them");
    expect(
      l.savedKeptInChat,
      "Saved from a chat that blocks screenshots · open the chat to see it",
    );
    expect(
      l.roomShotsMenuNote,
      "Copying, forwarding and saving others’ messages is off in this room",
    );
    expect(
      l.roomShotsKeptOpen,
      "Opening others’ files in other apps is off in this room",
    );
    expect(
      l.chatShotsYouTurnedOn,
      "You turned on screenshot blocking. Copying, forwarding and saving each other’s messages is off too.",
    );
    expect(l.chatShotsYouTurnedOff, "You turned off screenshot blocking");
    expect(
      l.chatShotsTheyTurnedOn("<name>"),
      "<name> turned on screenshot blocking. Copying, forwarding and saving each other’s messages is off too.",
    );
    expect(
      l.chatShotsTheyTurnedOff("<name>"),
      "<name> turned off screenshot blocking",
    );
    expect(
      l.roomShotsBlocked,
      "Kryfo blocks screenshots and screen recording of this room on every phone in it, and copying, forwarding or saving each other’s messages.",
    );
    expect(l.roomShotsAlwaysOn, "Always on in a room, on every phone in it");
    expect(l.homeShotsPerChat, "Screenshot blocking is now per chat.");
    expect(l.homeShotsTurnOnForAll, "Turn it on for all your chats?");
    expect(
      l.homeShotsTheySeeIt,
      "Kryfo blocks them on the other phone too, and copying, forwarding and saving each other’s messages turns off. They’ll see that you turned it on.",
    );
    expect(l.homeShotsTurnOn, "Turn on for all");
    expect(l.homeShotsLeaveOff, "Leave them off");
    expect(l.homeShotsTurnedOn(1), "Kryfo now blocks screenshots in 1 chat");
    expect(l.homeShotsTurnedOn(3), "Kryfo now blocks screenshots in 3 chats");
    expect(l.voiceDisguisedHere, "Your voice is disguised in this chat");
    expect(l.voiceSlideUpToLock, "Slide up to lock");
    expect(l.voiceStopRecording, "Stop recording");
    expect(l.voiceDeleteNote, "Delete voice note");
    expect(l.voiceDisguised, "Disguised");
    expect(l.voiceYourVoice, "Your voice");
    expect(l.voiceDisguiseThisNote, "Disguise this note");
    expect(
      l.voiceNotDisguised,
      "This note could not be disguised, so it was not sent",
    );
    expect(
      l.voiceNoRoom,
      "Not enough free space on this phone. Free up some space and try again.",
    );
    expect(
      l.voiceNoRoomNotSent,
      "There was not enough free space to disguise this note, so it was not sent",
    );
    expect(l.voiceDisguising, "Disguising");
    expect(
      l.voiceLockedNotSent,
      "Kryfo locked before your voice note went out, so it was not sent",
    );
    expect(l.voiceNotSent, "Your voice note was not sent");
    expect(l.settingsDisguiseByDefault, "Disguise my voice by default");
    expect(
      l.settingsDisguiseByDefaultHint,
      "Each chat can change it in its menu",
    );
    expect(l.modesNotChanged, "The mode didn't change. Try again.");
    expect(l.modesSwitching, "Switching…");
    expect(l.appNoRelayReached, "No relay reached");
    expect(l.appWaitingForARelay, "Waiting for a relay");
    expect(
      l.handleStillReaching,
      "Still reaching the registry.\nOver Tor this can take a while.",
    );
    expect(l.supportTitle, "Inbox");
    expect(l.supportWaiting(0), "No one waiting");
    expect(l.supportWaiting(1), "1 waiting");
    expect(l.supportWaiting(2), "2 waiting");
    expect(l.supportWaiting(5), "5 waiting");
    expect(l.supportSectionWaiting, "Waiting");
    expect(l.supportSectionAnswered, "Answered");
    expect(l.supportSectionDone, "Done");
    expect(l.supportEmpty, "No one has written yet");
    expect(
      l.supportEmptyLine,
      "Chats people start from the Marios row land here, not in requests.",
    );
    expect(l.supportMarkDone, "Done");
    expect(l.supportReopen, "Reopen");
    expect(l.supportMarkAllDone, "Mark all waiting as done");
    expect(l.supportMenu, "Inbox options");
    expect(
      l.supportDeleteLine,
      "Every message in this chat goes from this phone. If they write again, it comes back here.",
    );
    expect(l.supportNotifNewChats(0), "0 new chats");
    expect(l.supportNotifNewChats(1), "1 new chat");
    expect(l.supportNotifNewChats(2), "2 new chats");
    expect(l.supportNotifNewChats(5), "5 new chats");
    expect(l.supportNotifNewMessages(0), "0 new messages");
    expect(l.supportNotifNewMessages(1), "1 new message");
    expect(l.supportNotifNewMessages(2), "2 new messages");
    expect(l.supportNotifNewMessages(5), "5 new messages");
    expect(l.supportChannelName, "Inbox");
    expect(l.supportChannelLine, "Chats people start from the Marios row");
    expect(
      l.supportResetPinned,
      "This identity is pinned in Kryfo. A new link would cut off every chat with it.",
    );
    expect(l.supportViaDev, "Via developer chat");
    expect(l.supportMoveAsk, "Move your inbox chat with them into this chat?");
    expect(
      l.supportMoveLine,
      "It leaves the inbox and shows in Chats. Keep apart leaves both as they are.",
    );
    expect(l.supportMove, "Move");
    expect(l.supportKeepApart, "Keep apart");
    expect(l.supportMoveToChats, "Move to Chats");
    expect(l.supportMovedToChats, "Moved to Chats");
    expect(l.supportMoveToInbox, "Move to inbox");
    expect(l.supportMovedToInbox, "Moved to inbox");
    expect(l.supportCopyDevCard, "Copy my developer card");
    expect(
      l.supportDevCardOff,
      "This card does not match the pinned one. Nothing was copied.",
    );
    expect(l.bridgesFindingAWayIn, "Finding a way in…");
    expect(l.torBootSplashStartThroughABridge, "Start through a bridge");
    expect(
      l.torBootSplashNeverTriesTorPlainly,
      "Kryfo never tries Tor plainly here. It finds a bridge that works, or you can pick your own next.",
    );
    expect(l.pairCodeKeyNumber, "Key number");
    expect(
      l.contactCardScanToAdd,
      "Scan it with Kryfo to add me.\nThis card knows nothing about you beyond that.",
    );
    expect(
      l.keyVerificationCompareAll("<peerName>"),
      "Compare all 12 groups with <peerName>, in person or on a call you trust. If every group matches, no one is in between and your messages are for the two of you alone.",
    );
    expect(
      l.appLinkWordsTaken("<id>"),
      "Someone here already goes by <id>, with a different key. Compare the safety number with them to know who is who. Nothing was added.",
    );
    expect(
      l.appLinkWordsVerified("<id>"),
      "You verified <id> with a different key. Nothing was added.",
    );
    expect(
      l.scamShieldGivesUsedName("<shown>"),
      "Says it is <shown>, a name someone here already goes by",
    );
    expect(
      l.scamShieldWarning("<noticed>"),
      "<noticed>. Don't send money or codes to people you haven't met.",
    );
    expect(l.scamShieldAsksForSecret, "Asks for a code, PIN or recovery words");
    expect(l.scamShieldAsksForMoneyFast, "Asks for money in a hurry");
    expect(l.scamShieldPromisesProfit, "Promises easy profit");
    expect(
      l.scamShieldClaimsSupport,
      "Says it is from Kryfo or a support team",
    );
    expect(l.scamShieldDismiss, "Dismiss");
    expect(
      l.settingsScamShieldHint,
      "Checked only on your phone, nothing leaves it",
    );
    expect(
      l.seenScamShieldRequestsOnly,
      "Runs on your phone with rules that ship in the app. No network, no list downloads. It reads only message requests from strangers, never what a contact or a group sends you.",
    );
    expect(l.nameTakenTitle, "Someone else uses these words");
    expect(
      l.nameTakenLine,
      "Someone here got these words from a request, an introduction or a group, with a different key, and nobody checked them. Words can be copied. If this link came from the person you know, use it, then compare the safety number with them.",
    );
    expect(l.nameTakenUse, "Use this link");
    expect(l.nameTakenKeep, "Keep the one I have");
    expect(l.chatCompareTitle, "Compare the safety number");
    expect(
      l.chatCompareLine("<peerName>"),
      "Three words can be copied. To know this chat is really with <peerName>, compare the safety number with them, in person or on a call.",
    );
    expect(l.chatCompareLater, "Later");
    expect(
      l.nameTakenChatLine,
      "Your chat under these words came from a request, an introduction or a group, with a different key, and nobody checked it. Words can be copied. If this link came from the person you know, use it: that chat is deleted, and you compare the safety number in the new one. Not sure where the link came from? Keep the one you have.",
    );
    expect(l.albumLabel("<count>"), "Album, <count> items");
    expect(l.albumCounter("<at>", "<total>"), "<at> of <total>");
    expect(l.albumMore("<count>"), "<count> more");
    expect(l.albumOnItsWay, "On its way");
    expect(l.albumQuoted, "Album");
    expect(l.albumUnsendTitle, "Unsend this album?");
    expect(l.mediaSendAddMore, "Add more");
    expect(l.mediaSendRemove, "Remove");
    expect(l.mediaSendProtect, "Protect from screenshots");
    expect(l.mediaSendProtectedOn, "Protected · screenshots are blocked");
    expect(l.mediaSendUpTo("<count>"), "Up to <count> at a time");
    expect(l.mediaSendVideo, "Send video");
    expect(
      l.requestSenderMediaLater,
      "Photos and files unlock after they accept you, to keep you both safe.",
    );
    expect(
      l.requestReceiverMediaLater,
      "Photos and files unlock after you accept them, to keep you safe.",
    );
    expect(
      l.fileInstallerLine,
      "This is an app installer. Only install apps from people you trust.",
    );
    expect(l.fileAppInstaller, "App installer");
    expect(
      l.notesExportHoldsInstaller,
      "This export holds an app installer, so it can't be shared. Save it to your phone instead.",
    );
    expect(l.fileSaveToDevice, "Save to device");
    expect(l.fileOpenHint, "Opens in another app");
    expect(l.fileSaved, "Saved");
    expect(l.fileSavedIn("<place>"), "Saved in <place>");
    expect(l.fileSavedUnchecked, "Saved, but Kryfo couldn't check the copy");
    expect(l.fileNotSaved, "Could not save the file");
    expect(
      l.fileTooBig("<size>", "<max>"),
      "This file is <size>. Files can be up to <max>.",
    );
    expect(
      l.fileGoesAsItIs,
      "This file goes exactly as it is. Kryfo cleans photos, videos, PDF, Office and OpenDocument files, and audio.",
    );
    expect(
      l.voiceStoppedAtLimit,
      "Voice notes stop at 30 minutes. Listen to it, then send it.",
    );
    expect(
      l.gettingMessagesHelperBody,
      "Its server sees your IP address and when messages come.\nNever what they say. Instant and light.",
    );
    expect(l.gettingMessagesHelperOnionOnly, "Needs Private");
    expect(
      l.gettingMessagesHelperRelayNotYet,
      "Our relay does not offer this yet",
    );
    expect(l.gettingMessagesHelperUseOnion, "Switch to Private");
    expect(l.gettingMessagesHelperSetUp, "Set up");
    expect(l.gettingMessagesHelperChecking, "Checking…");
    expect(l.translateAction, "Translate");
    expect(l.translateShowOriginal, "Show original");
    expect(l.translateBarTo("<language>"), "Translate to <language>");
    expect(l.translateBarMore, "Translation options");
    expect(l.translateBarNever("<language>"), "Never offer for <language>");
    expect(l.translateBarHide, "Hide in this chat");
    expect(l.translateWorking, "Translating…");
    expect(l.translateFailed, "Couldn't translate");
    expect(l.translateFrom("<language>"), "Translated from <language>");
    expect(l.translateLangZh, "Chinese");
    expect(
      l.translatePackTitle("<language>"),
      "Translate <language> on this phone",
    );
    expect(
      l.translatePackLine("<language>", "<size>"),
      "Messages are translated on this phone and never leave it. That needs the <language> language pack, about <size>, downloaded once over Tor.",
    );
    expect(l.translatePackNoLib, "Translation doesn't work on this phone.");
    expect(l.translateDownload("<size>"), "Download · about <size>");
    expect(l.translateDownloadAnyway, "Download now anyway");
    expect(l.translateResume, "Resume download");
    expect(l.translateProgress("<done>", "<total>"), "<done> of <total>");
    expect(l.translateFinishing, "Checking the files…");
    expect(l.translateInstalled("<size>"), "On this phone · <size>");
    expect(
      l.translateNeedsWifi,
      "Wi-Fi only is on, and this phone isn't on Wi-Fi.",
    );
    expect(
      l.translateFailNoTor,
      "Tor isn't connected yet. Try again once it is.",
    );
    expect(
      l.translateFailNetwork,
      "The download stopped. Try again and it picks up where it left off.",
    );
    expect(
      l.translateFailBadFile,
      "A file didn't match what Kryfo expects, so it was thrown away. Try again.",
    );
    expect(
      l.translateFailNoEngine,
      "Language packs can't be downloaded on this phone.",
    );
    expect(l.translatePaused("<size>"), "Paused · <size> so far");
    expect(l.translateSettingsTitle, "Translation");
    expect(l.translateSettingsRow, "Translate messages");
    expect(l.translateSettingsHint, "On this phone, never on a server");
    expect(l.translatePacksSection, "Language packs");
    expect(l.translateNotDownloaded("<size>"), "Not downloaded · about <size>");
    expect(l.translateDownloading, "Downloading over Tor");
    expect(l.translateDownloadingFast, "Downloading...");
    expect(l.translateWaitingTor, "Waiting for Tor");
    expect(l.translateStalled, "Nothing came in for a minute. Still trying.");
    expect(l.translateLanguagesSection, "Languages");
    expect(l.translateMyLanguages, "Languages I read");
    expect(
      l.translateMyLanguagesHint,
      "Messages in these aren't offered for translation.",
    );
    expect(l.translateInto, "Translate into");
    expect(l.translateAppLanguage, "The app's language");
    expect(l.translateBehaviourSection, "Downloads and chats");
    expect(l.translateAutoDefault, "Translate chats automatically");
    expect(
      l.translateAutoDefaultHint,
      "For chats you haven't set yourself. Each chat can turn it on or off.",
    );
    expect(l.translateWifiOnly, "Download packs on Wi-Fi only");
    expect(l.translatePrivacyTitle, "What stays private");
    expect(
      l.translatePrivacyNote,
      "Translation happens on this phone. No message is ever sent anywhere to be translated. Downloading a pack tells the host which pack it is. It comes over Tor, so the host doesn't learn who asked.",
    );
    expect(
      l.translatePrivacyNoteFast,
      "Translation happens on this phone. No message is ever sent anywhere to be translated. Downloading a pack tells the host which pack it is. On Fast, it comes straight from our server. We see which pack, and keep no record.",
    );
    expect(
      l.translatePrivacyNoteFastDesk,
      "Translation happens on this computer. No message is ever sent anywhere to be translated. Downloading a pack tells the host which pack it is. On Fast, it comes straight from our server. We see which pack, and keep no record.",
    );
    expect(l.translateAutoInChat, "Translate automatically");
    expect(
      l.translateAutoInChatHint,
      "Messages in other languages show translated. The original is one tap away.",
    );
    expect(l.translateAlwaysChat, "Always translate this chat");
    expect(
      l.translateNeverDone("<language>"),
      "Messages in <language> stay as they are",
    );
    expect(l.translateUndo, "Undo");
    expect(l.translateNeverSection, "Never offered");
    expect(l.translateOfferAgain, "Offer again");
    expect(l.translateOnHint, "Offered under messages in other languages");
    expect(
      l.translatePrivacyKept,
      "Translations are kept with their chat, encrypted on this phone, and deleted with it.",
    );
    expect(
      l.translateOffDeletes,
      "Turning this off deletes saved translations.",
    );
    expect(
      l.translateOfferDownload("<language>", "<size>"),
      "Download <language> (<size>)?",
    );
    expect(l.translateLineDownloading("<language>"), "Downloading <language>…");
    expect(
      l.translateLineWaitsWifi("<language>"),
      "Waiting for Wi-Fi to download <language>",
    );
    expect(
      l.translateLineNotYet("<language>"),
      "Message translation not available yet for <language>",
    );
    expect(
      l.translateWaitsWifi,
      "Waiting for Wi-Fi. The download starts by itself once this phone is on Wi-Fi.",
    );
    expect(
      l.translateWaitsWifiDesk,
      "Waiting for Wi-Fi. The download starts by itself once this computer is on Wi-Fi.",
    );
    expect(l.translateWaitsWifiShort, "Waiting for Wi-Fi");
    expect(
      l.translatePackLineTwo("<language>", "<other>", "<size>"),
      "Messages are translated on this phone and never leave it. That needs the <language> and <other> language packs, about <size> together, downloaded once over Tor.",
    );
    expect(
      l.translatePackLineTwoDesk("<language>", "<other>", "<size>"),
      "Messages are translated on this computer and never leave it. That needs the <language> and <other> language packs, about <size> together, downloaded once over Tor.",
    );
    expect(
      l.translatePackLineFast("<language>", "<size>"),
      "Messages are translated on this phone and never leave it. That needs the <language> language pack, about <size>, downloaded once from our server.",
    );
    expect(
      l.translatePackLineFastDesk("<language>", "<size>"),
      "Messages are translated on this computer and never leave it. That needs the <language> language pack, about <size>, downloaded once from our server.",
    );
    expect(
      l.translatePackLineTwoFast("<language>", "<other>", "<size>"),
      "Messages are translated on this phone and never leave it. That needs the <language> and <other> language packs, about <size> together, downloaded once from our server.",
    );
    expect(
      l.translatePackLineTwoFastDesk("<language>", "<other>", "<size>"),
      "Messages are translated on this computer and never leave it. That needs the <language> and <other> language packs, about <size> together, downloaded once from our server.",
    );
    expect(
      l.translateLanguagesHint,
      "Each one downloads once, then translates on this phone",
    );
    expect(
      l.translateLanguagesHintDesk,
      "Each one downloads once, then translates on this computer",
    );
    expect(l.translateSuggested, "Suggested");
    expect(l.translateMoreLanguages, "More languages");
    expect(l.translateWaysBoth, "To and from English");
    expect(l.translateWaysInto, "Translates into English only");
    expect(l.translateWaysFrom, "Translates from English only");
    expect(l.translateGet, "Download");
    expect(l.translateRemove, "Remove");
    expect(l.translateRemoveTitle("<language>"), "Remove <language>?");
    expect(
      l.translateRemoveLine("<size>"),
      "This frees <size>. Translations saved with it are deleted too. You can download it again any time.",
    );
    expect(l.translateResumeShort, "Resume");
    expect(l.translateTagApp, "App language");
    expect(l.translateTagRead, "You read it");
    expect(l.voiceSeeTranscription, "See transcription");
    expect(l.voiceTranscribing, "Transcribing…");
    expect(l.voiceHideTranscription, "Hide");
    expect(l.voiceShowOriginalOnly, "Show original only");
    expect(l.voiceCouldNotTranscribe, "Couldn't make out the words");
    expect(l.voiceTranscriptLabel, "Transcription");
    expect(l.voiceSettingsTitle, "Voice transcription");
    expect(l.voiceOnRow, "Transcribe voice messages");
    expect(l.voiceOnHint, "Offered under every voice message");
    expect(l.voiceOffDeletes, "Turning this off deletes saved transcripts.");
    expect(l.voiceModelTitle, "Speech model");
    expect(
      l.voiceModelLine("<size>"),
      "One download of about <size>, for every language.",
    );
    expect(
      l.voiceModelPrivacy,
      "Downloaded over Tor and kept on this phone. Your voice messages never leave it.",
    );
    expect(
      l.voiceModelPrivacyDesk,
      "Downloaded over Tor and kept on this computer. Your voice messages never leave it.",
    );
    expect(
      l.voiceModelFailNoTor,
      "Tor isn't connected yet. The model downloads over Tor only, so try again once it is.",
    );
    expect(l.voiceModelRemoveTitle, "Remove the speech model?");
    expect(
      l.voiceModelRemoveLine,
      "Transcripts already made stay. New ones need the model again.",
    );
    expect(
      l.voiceKeptNote,
      "Transcripts are kept with their chat, encrypted on this phone, and deleted with it.",
    );
    expect(
      l.voiceKeptNoteDesk,
      "Transcripts are kept with their chat, encrypted on this computer, and deleted with it.",
    );
    expect(l.voiceNotNow, "Not now");
    expect(l.bridgesNoneUntilOnion, "None until onion is on");
    expect(
      l.bridgesRelayThisNetworkSees,
      "Fast gets through where Tor is blocked, but this network can see you connect to Kryfo.",
    );
    expect(l.settingsIconAndNotifications, "Icon and notifications");
    expect(l.iconSettingsValue("<icon>"), "<icon>, plain notifications");
    expect(l.iconSectionTitle, "App icon");
    expect(
      l.iconHint,
      "Your home screen and app list show this icon and name instead of Kryfo.",
    );
    expect(
      l.iconHintKryfo,
      "Pick an everyday icon and name for your home screen and app list.",
    );
    expect(l.iconWhatChanges, "What this changes");
    expect(l.iconConfirmTitle("<name>"), "Change the icon to <name>?");
    expect(
      l.iconConfirmLine("<name>"),
      "Kryfo closes and opens again. If the icon leaves your home screen, find <name> in your apps and place it again.",
    );
    expect(l.iconConfirmButton, "Change icon");
    expect(
      l.iconNoPinLine,
      "Anyone who taps it sees Kryfo. Set an app PIN so they see a PIN pad instead.",
    );
    expect(l.iconSetPin, "Set a PIN");
    expect(l.iconChanged("<name>"), "Icon changed to <name>");
    expect(l.iconPreviewLabel("<name>"), "Your home screen will show <name>");
    expect(l.iconButtonLabel("<name>"), "<name>, app icon");
    expect(l.notifShowAll, "Name and message");
    expect(l.notifShowNew, "Only “New message”");
    expect(l.notifShowPlain, "Plain");
    expect(
      l.notifPlainHint,
      "No name, no message, no Kryfo colours. A neutral icon and one line.",
    );
    expect(l.notifPlainLine, "Something new");
    expect(l.notifPlainChannel, "Alerts");
    expect(
      l.notifHeaderLimit,
      "The top of each notification still says Kryfo. Android does not let an app change that.",
    );
    expect(l.gettingMessagesWhatShows, "What notifications show");
    expect(l.iconSheetChangesTitle, "What changes");
    expect(
      l.iconSheetChanges,
      "The icon and name on your home screen and in your app list, the share menu and the app switcher. With Plain, what notifications show.",
    );
    expect(l.iconSheetStaysTitle, "What stays Kryfo");
    expect(
      l.iconSheetStays,
      "The top line of every notification, your phone’s settings and battery pages, the app store, and Kryfo itself when someone opens it.",
    );
    expect(
      l.iconSheetGlance,
      "It holds up to a glance at your home screen. It does not hide Kryfo from someone who looks through your phone’s settings.",
    );
    expect(
      l.iconSheetPrivateSpace,
      "Your phone may have its own way to hide apps: private space, in its settings.",
    );
    expect(
      l.iconSheetSecureFolder,
      "Your phone may have its own way to hide apps: Secure Folder, in its settings.",
    );
    expect(
      l.iconSheetXiaomi,
      "Your phone may have its own way to hide apps: hidden apps, in its settings.",
    );
    expect(l.androidIconNotes, "Notes");
    expect(l.androidIconWeather, "Weather");
    expect(l.androidIconTasks, "Tasks");
    expect(l.androidIconNews, "News");
    expect(l.androidServiceTitlePlain, "Active");
    expect(l.settingsLicences, "Licences");
    expect(l.settingsLicencesValue, "What Kryfo is built on");
    expect(
      l.licencesKryfoLine,
      "Kryfo is free software under the GNU General Public License, version 3 or later. Anyone can read, change and share its code.",
    );
    expect(l.licencesSourceCode, "Source code");
    expect(l.licencesSignalTitle, "Signal protocol");
    expect(l.licencesAgplText, "GNU AGPL 3.0, full text");
    expect(l.licencesSignalSource, "libsignal source code");
    expect(l.licencesParts, "Open source parts");
    expect(l.licencesInSignal, "In the Signal library");
    expect(l.licencesInApp, "In the app");
    expect(l.motionNoRelayYet, "NO RELAY YET");
    expect(l.motionTheRouteIsUp, "The route is up");
    expect(
      l.motionMessagesGoOnceARelay,
      "Messages go out as soon as a relay answers through this route.",
    );
    expect(l.motionOffline, "OFFLINE");
    expect(l.motionNoNetwork, "No network");
    expect(
      l.motionTorPicksUpAgain,
      "Nothing goes out without a network. Tor picks up again when one is back.",
    );
    expect(l.deliveryModeStateLast("<state>", "<last>"), "<state> · <last>");
    expect(l.lockStateUnlockPlain, "Unlock");
    expect(
      l.iconSheetSaves,
      "While a plain icon is on, new photos, videos and files are saved with ordinary names in your phone’s usual folders. What was saved before stays where it is.",
    );
    expect(l.deliveryModeGooglePush, "Google push");
    expect(l.deliveryModeGoogle, "Google");
    expect(
      l.notificationsLead,
      "How new messages reach this phone, how they sound and what they show. You can change it whenever you like.",
    );
    expect(l.notificationsHowTheyReachYou, "How messages reach you");
    expect(l.notificationsRecommended, "Recommended");
    expect(
      l.notificationsGoogleBody,
      "Google sees when your phone wakes up.\nNever who wrote or what was said.\nInstant and light on battery.",
    );
    expect(
      l.notificationsGoogleOnFast,
      "On Fast, our servers see your IP while they wake your phone, but we never keep it.",
    );
    expect(l.notificationsGoogleStarting, "Turning on…");
    expect(
      l.notificationsGoogleNoStart,
      "Google push could not start. Check the connection and try again.",
    );
    expect(
      l.notificationsGoogleNote,
      "Fake wake-ups are mixed in, which makes it harder for Google to tell when real messages arrive. Our relay only stores addresses it cannot link together. The push service runs on our second server. The two servers together could link them, and with Google's help to your Google account. Seizing one is not enough, but we run both, so we could. If that matters to you, pick another way. Hidden chats, rooms past the first few, and now and then an ordinary contact, about one month in five, wait for the check-in Kryfo still makes every 15 minutes.",
    );
    expect(
      l.notificationsGoogleRefused,
      "Our relay is not taking some of this phone's registrations at the moment. Those chats arrive with the check-in every 15 minutes, and Kryfo keeps trying.",
    );
    expect(l.notificationsSoundAndVibration, "Sound and vibration");
    expect(l.notificationsSoundHint, "Set in Android’s own settings");
    expect(l.notificationsEachShows, "Each notification shows");
    expect(l.notificationsBatteryTips, "Battery tips");
    expect(l.notificationsBatteryAllowed, "Allowed");
    expect(l.notificationsBatteryNotYet, "Not allowed");
    expect(l.notificationsMakerSwitch, "Your phone maker’s switch");
    expect(l.onboardingDeliveryHeadline, "When messages *arrive*.");
    expect(
      l.onboardingDeliveryLead,
      "You can change this any time in Notifications.",
    );
    expect(l.homeGoogleTitle, "Google push is here");
    expect(
      l.homeGoogleLine,
      "Instant and easy on the battery. Google can see when your phone is woken, never who wrote or what was said.",
    );
    expect(l.homeGoogleUse, "Use it");
    expect(l.homeGoogleOn, "Google push is on");
    expect(l.homeGoogleGoneTitle, "Google push is not available");
    expect(l.appNotificationsLink, "Notifications →");
    expect(l.devGooglePushes(3, 1), "Google pushes 3 · lowered 1");
    expect(l.bridgesShareBridgeN("2"), "Share bridge 2");
    expect(l.bridgesShareThisBridge, "Share this bridge");
    expect(
      l.bridgesShareItPrivately,
      "Share it privately, with people you trust. A bridge kept off public pages keeps working for longer.",
    );
    expect(l.bridgesCopyBridge, "Copy bridge");
    expect(l.bridgesBridgeCopied, "Bridge copied");
    expect(l.bridgesSendBridgeTo, "Send the bridge to");
    expect(l.deskBarMinimize, "Minimize");
    expect(l.deskBarMaximize, "Maximize");
    expect(l.deskBarRestore, "Restore down");
    expect(l.appearanceSystemBar, "Use the system title bar");
    expect(
      l.appearanceSystemBarHint,
      "Takes effect the next time Kryfo starts",
    );
    expect(
      l.commonPhoneFull,
      "Your phone is full. Free up some space, then try again.",
    );
    expect(
      l.commonPhoneFullDesk,
      "This computer is out of space. Free up some space, then try again.",
    );
    expect(l.bridgesClockWrong, "Your phone's date or time looks wrong");
    expect(l.bridgesClockWrongDesk, "Your computer's date or time looks wrong");
    expect(l.bridgesClockWrongFix, "Fix it in your phone's settings.");
    expect(l.bridgesClockWrongFixDesk, "Fix it in your computer's settings.");
    expect(l.settingsBlockAi, "Block AI and screenshots");
    expect(
      l.settingsBlockAiLine,
      "Stops screenshots, and stops Gemini and other assistants from reading Kryfo.",
    );
    expect(
      l.settingsBlockAiLineDesk,
      "Stops screenshots and screen recording of Kryfo's window, and keeps it out of Windows Recall.",
    );
  });
}
