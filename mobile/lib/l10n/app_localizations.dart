import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_am.dart';
import 'app_localizations_ar.dart';
import 'app_localizations_bn.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fa.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_id.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_my.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_uk.dart';
import 'app_localizations_ur.dart';
import 'app_localizations_vi.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('am'),
    Locale('ar'),
    Locale('bn'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fa'),
    Locale('fr'),
    Locale('hi'),
    Locale('id'),
    Locale('it'),
    Locale('ja'),
    Locale('ko'),
    Locale('my'),
    Locale('pl'),
    Locale('pt'),
    Locale('ru'),
    Locale('tr'),
    Locale('uk'),
    Locale('ur'),
    Locale('vi'),
    Locale('zh'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant')
  ];

  /// atmosphere.dart
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get atmosphereNone;

  /// atmosphere.dart
  ///
  /// In en, this message translates to:
  /// **'Ember'**
  String get atmosphereEmber;

  /// atmosphere.dart
  ///
  /// In en, this message translates to:
  /// **'Dusk'**
  String get atmosphereDusk;

  /// atmosphere.dart
  ///
  /// In en, this message translates to:
  /// **'Moss'**
  String get atmosphereMoss;

  /// atmosphere.dart
  ///
  /// In en, this message translates to:
  /// **'Rose'**
  String get atmosphereRose;

  /// atmosphere.dart
  ///
  /// In en, this message translates to:
  /// **'Dots'**
  String get atmosphereDots;

  /// atmosphere.dart
  ///
  /// In en, this message translates to:
  /// **'Grid'**
  String get atmosphereGrid;

  /// atmosphere.dart
  ///
  /// In en, this message translates to:
  /// **'Waves'**
  String get atmosphereWaves;

  /// atmosphere.dart
  ///
  /// In en, this message translates to:
  /// **'Doodle'**
  String get atmosphereDoodle;

  /// atmosphere.dart
  ///
  /// In en, this message translates to:
  /// **'Rain'**
  String get atmosphereRain;

  /// atmosphere.dart
  ///
  /// In en, this message translates to:
  /// **'Late night'**
  String get atmosphereLateNight;

  /// atmosphere.dart
  ///
  /// In en, this message translates to:
  /// **'Warm afternoon'**
  String get atmosphereWarmAfternoon;

  /// atmosphere.dart
  ///
  /// In en, this message translates to:
  /// **'Snow'**
  String get atmosphereSnow;

  /// atmosphere.dart
  ///
  /// In en, this message translates to:
  /// **'Desert'**
  String get atmosphereDesert;

  /// atmosphere.dart
  ///
  /// In en, this message translates to:
  /// **'Paper'**
  String get atmospherePaper;

  /// screens/appearance_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Yellow'**
  String get accentYellow;

  /// screens/appearance_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Grey'**
  String get accentGrey;

  /// screens/appearance_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Purple'**
  String get accentPurple;

  /// screens/appearance_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Lime'**
  String get accentLime;

  /// screens/appearance_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Velvet'**
  String get accentVelvet;

  /// screens/appearance_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Blue'**
  String get accentBlue;

  /// screens/appearance_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Preview of your chats in this colour'**
  String get appearancePreview;

  /// screens/appearance_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Still on for tonight?'**
  String get appearanceSampleIn;

  /// screens/appearance_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Yes. Eight, the usual place.'**
  String get appearanceSampleOut;

  /// screens/appearance_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Reply'**
  String get appearanceSampleButton;

  /// screens/appearance_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Buttons, your own messages and links wear it. The app icon stays yellow.'**
  String get appearanceAccentHint;

  /// screens/appearance_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Chat wallpaper'**
  String get appearanceChatWallpaper;

  /// screens/appearance_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Every chat'**
  String get appearanceEveryChat;

  /// screens/appearance_screen.dart
  ///
  /// In en, this message translates to:
  /// **'A chat\'s own wallpaper, set from its menu, comes first. Photos stay on this phone, encrypted with your chats.'**
  String get appearanceWallpaperHint;

  /// appearanceWallpaperHint as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'A chat\'s own wallpaper, set from its menu, comes first. Photos stay on this computer, encrypted with your chats.'**
  String get appearanceWallpaperHintDesk;

  /// backup.dart
  ///
  /// In en, this message translates to:
  /// **'That passphrase does not open this file'**
  String get backupThatPassphraseDoesNot;

  /// backup.dart
  ///
  /// In en, this message translates to:
  /// **'That file is not a Kryfo backup'**
  String get backupThatFileIsNot;

  /// backup.dart
  ///
  /// In en, this message translates to:
  /// **'This backup is from a newer Kryfo. Update the app, then try again'**
  String get backupThisBackupIsFrom;

  /// backup.dart
  ///
  /// In en, this message translates to:
  /// **'This file is damaged and cannot be read'**
  String get backupThisFileIsDamaged;

  /// backup.dart
  ///
  /// In en, this message translates to:
  /// **'The restore stopped partway'**
  String get backupTheRestoreStoppedPartway;

  /// backup.dart
  ///
  /// In en, this message translates to:
  /// **'Could not make the key'**
  String get backupCouldNotMakeThe;

  /// contact_card.dart
  ///
  /// In en, this message translates to:
  /// **'Message me on'**
  String get contactCardMessageMeOn;

  /// contact_card.dart: under the qr on the shared card. the qr is the invite; typing the three words adds no one
  ///
  /// In en, this message translates to:
  /// **'Scan it with Kryfo to add me.\nThis card knows nothing about you beyond that.'**
  String get contactCardScanToAdd;

  /// contact_card.dart
  ///
  /// In en, this message translates to:
  /// **'Message me on Kryfo · {haloId}'**
  String contactCardMessageMeOnKryfo(Object haloId);

  /// contact_status.dart
  ///
  /// In en, this message translates to:
  /// **'Blocked'**
  String get contactStatusBlocked;

  /// contact_status.dart
  ///
  /// In en, this message translates to:
  /// **'Keys verified in person'**
  String get contactStatusKeysVerifiedInPerson;

  /// contact_status.dart
  ///
  /// In en, this message translates to:
  /// **'Waiting in requests'**
  String get contactStatusWaitingInRequests;

  /// delivery_mode.dart
  ///
  /// In en, this message translates to:
  /// **'Always on'**
  String get deliveryModeAlwaysOn;

  /// delivery_mode.dart
  ///
  /// In en, this message translates to:
  /// **'Check-ins'**
  String get deliveryModeCheckIns;

  /// delivery_mode.dart
  ///
  /// In en, this message translates to:
  /// **'Through a helper app'**
  String get deliveryModeThroughAHelperApp;

  /// delivery_mode.dart
  ///
  /// In en, this message translates to:
  /// **'not yet'**
  String get deliveryModeNotYet;

  /// delivery_mode.dart
  ///
  /// In en, this message translates to:
  /// **'just now'**
  String get deliveryModeJustNow;

  /// delivery_mode.dart
  ///
  /// In en, this message translates to:
  /// **'{count, plural, other{{count} min ago}}'**
  String deliveryModeMinAgo(int count);

  /// delivery_mode.dart
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} hour ago} other{{count} hours ago}}'**
  String deliveryMode1HourAgo(int count);

  /// delivery_mode.dart
  ///
  /// In en, this message translates to:
  /// **'yesterday'**
  String get deliveryModeYesterday;

  /// delivery_mode.dart
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} day ago} other{{count} days ago}}'**
  String deliveryModeDaysAgo(int count);

  /// delivery_mode.dart
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get deliveryModeConnected;

  /// delivery_mode.dart
  ///
  /// In en, this message translates to:
  /// **'Connecting'**
  String get deliveryModeConnecting;

  /// delivery_mode.dart
  ///
  /// In en, this message translates to:
  /// **'Not connected'**
  String get deliveryModeNotConnected;

  /// delivery_mode.dart
  ///
  /// In en, this message translates to:
  /// **'Checking now'**
  String get deliveryModeCheckingNow;

  /// delivery_mode.dart
  ///
  /// In en, this message translates to:
  /// **'last check-in {agoLine}'**
  String deliveryModeLastCheckIn(Object agoLine);

  /// delivery_mode.dart
  ///
  /// In en, this message translates to:
  /// **'no check-in yet'**
  String get deliveryModeNoCheckInYet;

  /// delivery_mode.dart
  ///
  /// In en, this message translates to:
  /// **'Connected now · {last}'**
  String deliveryModeConnectedNow(Object last);

  /// delivery_mode.dart
  ///
  /// In en, this message translates to:
  /// **'Connecting · {last}'**
  String deliveryModeConnecting2(Object last);

  /// delivery_mode.dart
  ///
  /// In en, this message translates to:
  /// **'No check-in yet'**
  String get deliveryModeNoCheckInYet2;

  /// delivery_mode.dart
  ///
  /// In en, this message translates to:
  /// **'Last checked {agoLine}'**
  String deliveryModeLastChecked(Object agoLine);

  /// delivery_mode.dart
  ///
  /// In en, this message translates to:
  /// **'a helper app'**
  String get deliveryModeAHelperApp;

  /// delivery_mode.dart
  ///
  /// In en, this message translates to:
  /// **'Woken by {who} · no wake-up yet'**
  String deliveryModeWokenByNoWake(Object who);

  /// delivery_mode.dart
  ///
  /// In en, this message translates to:
  /// **'Woken by {who} · last wake-up {agoLine}'**
  String deliveryModeWokenByLastWake(Object who, Object agoLine);

  /// intro_budget.dart
  ///
  /// In en, this message translates to:
  /// **'tomorrow'**
  String get introBudgetTomorrow;

  /// intro_budget.dart
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{in {count} day} other{in {count} days}}'**
  String introBudgetInDays(int count);

  /// intro_budget.dart
  ///
  /// In en, this message translates to:
  /// **'in an hour'**
  String get introBudgetInAnHour;

  /// intro_budget.dart
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{in {count} hour} other{in {count} hours}}'**
  String introBudgetInHours(int count);

  /// intro_budget.dart
  ///
  /// In en, this message translates to:
  /// **'in a few minutes'**
  String get introBudgetInAFewMinutes;

  /// lock_state.dart
  ///
  /// In en, this message translates to:
  /// **'Unlock Kryfo'**
  String get lockStateUnlockKryfo;

  /// app/links.dart
  ///
  /// In en, this message translates to:
  /// **'Invalid uri'**
  String get appInvalidUri;

  /// app/links.dart
  ///
  /// In en, this message translates to:
  /// **'Bundle error: {e}'**
  String appBundleError(Object e);

  /// app/links.dart
  ///
  /// In en, this message translates to:
  /// **'Already saved: {parsed}'**
  String appAlreadySaved(Object parsed);

  /// delivery_mode.dart: after a relay's catch-up time, when it was asked for a longer stretch than usual
  ///
  /// In en, this message translates to:
  /// **'{line} long window'**
  String appLongWindow(Object line);

  /// delivery_mode.dart
  ///
  /// In en, this message translates to:
  /// **'{line} ({held} of {subs}, connect {c}s, {p, plural, one{{p} page} other{{p} pages}}, {e, plural, one{{e} event} other{{e} events}})'**
  String appOf(Object line, int held, int subs, Object c, int p, int e);

  /// delivery_mode.dart
  ///
  /// In en, this message translates to:
  /// **'{line} (connect {c}s, {p, plural, one{{p} page} other{{p} pages}}, {e, plural, one{{e} event} other{{e} events}})'**
  String appConnectSPagesEvents(Object line, Object c, int p, int e);

  /// delivery_mode.dart
  ///
  /// In en, this message translates to:
  /// **'{host} {secs}s dropped'**
  String appSDropped(Object host, Object secs);

  /// delivery_mode.dart
  ///
  /// In en, this message translates to:
  /// **'{host} {secs}s'**
  String appS(Object host, Object secs);

  /// delivery_mode.dart
  ///
  /// In en, this message translates to:
  /// **'Tor would not wake'**
  String get appTorWouldNotWake;

  /// delivery_mode.dart: a check-in that ended before it got anywhere. shown on the transport screen as the first part of the last check-in line
  ///
  /// In en, this message translates to:
  /// **'Started'**
  String get appCheckStarted;

  /// delivery_mode.dart
  ///
  /// In en, this message translates to:
  /// **'Tor not ready in 75s'**
  String get appTorNotReadyIn;

  /// delivery_mode.dart, widgets/kryfo_link_text.dart, screens/room_preview_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get appOk;

  /// delivery_mode.dart: a check-in that brought tor up but no relay started answering in 45s
  ///
  /// In en, this message translates to:
  /// **'OK, no relay began'**
  String get appOkNoRelayBegan;

  /// delivery_mode.dart. a check-in where no relay could be reached, most often with no network
  ///
  /// In en, this message translates to:
  /// **'No relay reached'**
  String get appNoRelayReached;

  /// delivery_mode.dart: a check-in that was cut off at 90s
  ///
  /// In en, this message translates to:
  /// **'OK, capped'**
  String get appOkCapped;

  /// delivery_mode.dart: the last check-in on the transport screen. push: a unifiedpush helper woke Kryfo. job: the fifteen-minute background job.
  ///
  /// In en, this message translates to:
  /// **'{why, select, push{{how}, {secs}s, by push} other{{how}, {secs}s, by job}}'**
  String appSBy(Object how, int secs, String why);

  /// app/state.dart
  ///
  /// In en, this message translates to:
  /// **'An attachment could not be saved on this phone'**
  String get appAnAttachmentCouldNot;

  /// appAnAttachmentCouldNot as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'An attachment could not be saved on this computer'**
  String get appAnAttachmentCouldNotDesk;

  /// app/state.dart
  ///
  /// In en, this message translates to:
  /// **'Group'**
  String get appGroup2;

  /// app/arrivals.dart
  ///
  /// In en, this message translates to:
  /// **'Voice message'**
  String get appVoiceMessage;

  /// app/state.dart and app/arrivals.dart
  ///
  /// In en, this message translates to:
  /// **'Photo'**
  String get appPhoto;

  /// app/state.dart
  ///
  /// In en, this message translates to:
  /// **'New request'**
  String get appNewRequest;

  /// app/state.dart
  ///
  /// In en, this message translates to:
  /// **'Someone you have not added wrote to you'**
  String get appSomeoneYouHaveNot;

  /// app/state_arrivals.dart: a request's notification, name is the name you gave them or their checked @name
  ///
  /// In en, this message translates to:
  /// **'{name} wrote to you'**
  String appRequestFrom(String name);

  /// app/state.dart
  ///
  /// In en, this message translates to:
  /// **'Setting up your keys'**
  String get appSettingUpYourKeys;

  /// app/state.dart
  ///
  /// In en, this message translates to:
  /// **'Opening your chats'**
  String get appOpeningYourChats;

  /// app/state.dart
  ///
  /// In en, this message translates to:
  /// **'Starting Tor'**
  String get appStartingTor;

  /// app/state.dart
  ///
  /// In en, this message translates to:
  /// **'Timed messages are not clearing. Restart Kryfo'**
  String get appTimedMessagesAreNot;

  /// app/state.dart
  ///
  /// In en, this message translates to:
  /// **'Voice message'**
  String get appVoiceMessage2;

  /// app/state.dart
  ///
  /// In en, this message translates to:
  /// **'You: {body}'**
  String appYou(Object body);

  /// app/state.dart
  ///
  /// In en, this message translates to:
  /// **'This room has already expired'**
  String get appThisRoomHasAlready;

  /// app/state.dart and app/links.dart
  ///
  /// In en, this message translates to:
  /// **'You are already in this room'**
  String get appYouAreAlreadyIn;

  /// app/state.dart
  ///
  /// In en, this message translates to:
  /// **'Could not make a room key'**
  String get appCouldNotMakeA;

  /// app/state.dart
  ///
  /// In en, this message translates to:
  /// **'Joined {linkName}'**
  String appJoined(Object linkName);

  /// widgets/room_join.dart
  ///
  /// In en, this message translates to:
  /// **'Waiting to join'**
  String get roomJoinWaitingToJoin;

  /// widgets/room_join.dart
  ///
  /// In en, this message translates to:
  /// **'Not answering'**
  String get roomJoinNotAnswering;

  /// widgets/room_join.dart
  ///
  /// In en, this message translates to:
  /// **'Waiting for {room} to let you in…'**
  String roomJoinWaitingFor(Object room);

  /// widgets/room_join.dart
  ///
  /// In en, this message translates to:
  /// **'You can write here once you are in.'**
  String get roomJoinWaitingLine;

  /// widgets/room_join.dart
  ///
  /// In en, this message translates to:
  /// **'This room isn\'t answering.'**
  String get roomJoinNoAnswer;

  /// widgets/room_join.dart
  ///
  /// In en, this message translates to:
  /// **'It may have ended.'**
  String get roomJoinMayHaveEnded;

  /// widgets/room_join.dart, screens/search_screen.dart: on the chat list and in the header, a room whose creator said there is no seat for this join. short, like Not answering
  ///
  /// In en, this message translates to:
  /// **'Room full'**
  String get roomJoinFullShort;

  /// widgets/room_join.dart: a room whose creator said there is no seat for this join
  ///
  /// In en, this message translates to:
  /// **'This room is full.'**
  String get roomJoinFull;

  /// widgets/room_join.dart: under This room is full, above Try again and Leave
  ///
  /// In en, this message translates to:
  /// **'No seat is free right now. Try again later, or ask whoever shared the link.'**
  String get roomJoinFullLine;

  /// app/shell.dart
  ///
  /// In en, this message translates to:
  /// **'Booting...'**
  String get appBooting;

  /// app/shell.dart
  ///
  /// In en, this message translates to:
  /// **'Setting up your identity...'**
  String get appSettingUpYourIdentity;

  /// app/shell.dart
  ///
  /// In en, this message translates to:
  /// **'Add someone'**
  String get appAddSomeone;

  /// app/shell.dart
  ///
  /// In en, this message translates to:
  /// **'Scan their code, or paste what they gave you: a link, an @name, or a room link.'**
  String get appScanTheirCodeOr;

  /// appScanTheirCodeOr as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Paste what they gave you: a link, an @name, or a room link.'**
  String get appScanTheirCodeOrDesk;

  /// app/shell.dart
  ///
  /// In en, this message translates to:
  /// **'Scan their code'**
  String get appScanTheirCode;

  /// app/shell.dart
  ///
  /// In en, this message translates to:
  /// **'A Kryfo link, a room link or @name'**
  String get appAKryfoLinkA;

  /// app/shell.dart
  ///
  /// In en, this message translates to:
  /// **'Add them'**
  String get appAddThem;

  /// app/shell.dart
  ///
  /// In en, this message translates to:
  /// **'Every way to add someone'**
  String get appEveryWayToAdd;

  /// app/shell.dart
  ///
  /// In en, this message translates to:
  /// **'Show your code, send a link, claim an @name'**
  String get appShowYourCodeSend;

  /// app/dev_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Hello from the other side'**
  String get appHelloFromTheOther;

  /// app/dev_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Identity restored'**
  String get appIdentityRestored;

  /// app/dev_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Identity created'**
  String get appIdentityCreated;

  /// app/dev_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Starting Tor (~30s)...'**
  String get appStartingTor30s;

  /// app/dev_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Scan or import a peer first'**
  String get appScanOrImportA;

  /// app/dev_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Encrypting + sending (~30s)...'**
  String get appEncryptingSending30s;

  /// app/dev_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Tap start listening first'**
  String get appTapStartListeningFirst;

  /// app/dev_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Your Kryfo'**
  String get appYourKryfo;

  /// app/dev_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Uri copied'**
  String get appUriCopied;

  /// app/dev_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Copy uri'**
  String get appCopyUri;

  /// app/dev_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Add a Kryfo'**
  String get appAddAKryfo;

  /// app/dev_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Scan qr'**
  String get appScanQr;

  /// app/dev_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Pairing code'**
  String get appPairingCode;

  /// app/dev_screen.dart
  ///
  /// In en, this message translates to:
  /// **'- Or paste -'**
  String get appOrPaste;

  /// app/dev_screen.dart, media_progress.dart, screens/chat_screen.dart, screens/group_chat_screen.dart, screens/settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get commonCancel;

  /// app/dev_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Import'**
  String get appImport;

  /// app/dev_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Dev'**
  String get appDev;

  /// app/dev_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Your Kryfo:'**
  String get appYourKryfo2;

  /// app/dev_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Restored from disk'**
  String get appRestoredFromDisk;

  /// app/dev_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Start listening'**
  String get appStartListening;

  /// app/dev_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Listening'**
  String get appListening;

  /// app/dev_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Show my qr'**
  String get appShowMyQr;

  /// app/dev_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Import peer'**
  String get appImportPeer;

  /// app/dev_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Peer:'**
  String get appPeer;

  /// app/dev_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Message (will be encrypted)'**
  String get appMessageWillBeEncrypted;

  /// app/dev_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Encrypt + send'**
  String get appEncryptSend;

  /// app/dev_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Status: {status}'**
  String appStatus(Object status);

  /// app/dev_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Speed & privacy →'**
  String get appSpeedPrivacy;

  /// app/dev_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Disable app lock?'**
  String get appDisableAppLock;

  /// app/dev_screen.dart
  ///
  /// In en, this message translates to:
  /// **'The PIN will be removed. Anyone with your phone will see Kryfo when they open it.'**
  String get appThePinWillBe;

  /// app/dev_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Disable'**
  String get appDisable;

  /// app/dev_screen.dart
  ///
  /// In en, this message translates to:
  /// **'App lock · on →'**
  String get appAppLockOn;

  /// app/dev_screen.dart
  ///
  /// In en, this message translates to:
  /// **'App lock · off →'**
  String get appAppLockOff;

  /// app/gates.dart
  ///
  /// In en, this message translates to:
  /// **'Tor is off'**
  String get appTorIsOff;

  /// app/gates.dart
  ///
  /// In en, this message translates to:
  /// **'Connected · routed through 3 relays'**
  String get appConnectedRoutedThrough3;

  /// app/gates.dart
  ///
  /// In en, this message translates to:
  /// **'Ready to chat · address finishing'**
  String get appReadyToChatAddressFinishing;

  /// app/gates.dart
  ///
  /// In en, this message translates to:
  /// **'Tor'**
  String get appTor;

  /// app/gates.dart
  ///
  /// In en, this message translates to:
  /// **'Tor is off. Turn it on to connect privately.'**
  String get appTorIsOffTurn;

  /// app/gates.dart
  ///
  /// In en, this message translates to:
  /// **'The first connection takes a minute or two while Tor builds a private route. After that it is cached, so opening Kryfo later is much faster.'**
  String get appTheFirstConnectionTakes;

  /// app/gates.dart
  ///
  /// In en, this message translates to:
  /// **'Tor is up, but no relay is answering yet. Kryfo keeps trying, and messages wait here until one does.'**
  String get appTorNoRelayYet;

  /// app/gates.dart
  ///
  /// In en, this message translates to:
  /// **'Fast skips Tor and is quicker. It is in settings, under speed & privacy, and says what it costs.'**
  String get appRelayAndFastModes;

  /// app/gates.dart
  ///
  /// In en, this message translates to:
  /// **'Offline'**
  String get appOffline;

  /// app/gates.dart
  ///
  /// In en, this message translates to:
  /// **'Tor off'**
  String get appTorOff;

  /// app/gates.dart
  ///
  /// In en, this message translates to:
  /// **'Tor ready'**
  String get appTorReady;

  /// app/gates.dart
  ///
  /// In en, this message translates to:
  /// **'Connecting'**
  String get appConnecting2;

  /// app/gates.dart. the home pill, when tor is up but no relay has answered for a while. keep it short
  ///
  /// In en, this message translates to:
  /// **'Waiting for a relay'**
  String get appWaitingForARelay;

  /// link_view.dart. the home pill while tor starts, after a while. the placeholder is a percentage, already written the language's way (42%, 42 %, %42). keep it short
  ///
  /// In en, this message translates to:
  /// **'Starting Tor · {pct}'**
  String appStartingTorPct(Object pct);

  /// link_view.dart. the home pill at a start, once a relay answers, until the messages that came while kryfo was closed are in. keep it short
  ///
  /// In en, this message translates to:
  /// **'Getting new messages'**
  String get appGettingNewMessages;

  /// media_progress.dart
  ///
  /// In en, this message translates to:
  /// **'Paused · {count} of {count2} · waiting for the rest'**
  String mediaProgressPausedOfWaitingFor(Object count, Object count2);

  /// media_progress.dart. the placeholder is a percentage, already written the language's way (42%, 42 %, %42)
  ///
  /// In en, this message translates to:
  /// **'Receiving media · {v}'**
  String mediaProgressReceivingMedia(Object v);

  /// media_progress.dart
  ///
  /// In en, this message translates to:
  /// **'Cancel sending'**
  String get mediaProgressCancelSending;

  /// meta/meta_reader.dart
  ///
  /// In en, this message translates to:
  /// **'ends before it should'**
  String get metaReaderEndsBeforeItShould;

  /// meta/meta_reader.dart
  ///
  /// In en, this message translates to:
  /// **'could not be read'**
  String get metaReaderCouldNotBeRead;

  /// meta/meta_reader.dart
  ///
  /// In en, this message translates to:
  /// **'exif that cannot be read'**
  String get metaReaderExifThatCannotBe;

  /// meta/meta_reader.dart
  ///
  /// In en, this message translates to:
  /// **'samsung trailer'**
  String get metaReaderSamsungTrailer;

  /// meta/meta_reader.dart
  ///
  /// In en, this message translates to:
  /// **'chunk {type}'**
  String metaReaderChunk(Object type);

  /// meta/meta_reader.dart
  ///
  /// In en, this message translates to:
  /// **'exif flag set'**
  String get metaReaderExifFlagSet;

  /// meta/meta_reader.dart
  ///
  /// In en, this message translates to:
  /// **'xmp flag set'**
  String get metaReaderXmpFlagSet;

  /// meta/meta_reader.dart
  ///
  /// In en, this message translates to:
  /// **'app block {id}'**
  String metaReaderAppBlock(Object id);

  /// meta/meta_reader.dart
  ///
  /// In en, this message translates to:
  /// **'uuid box'**
  String get metaReaderUuidBox;

  /// meta/meta_reader.dart
  ///
  /// In en, this message translates to:
  /// **'{printable} box'**
  String metaReaderBox(Object printable);

  /// meta/meta_reader.dart
  ///
  /// In en, this message translates to:
  /// **'attached data'**
  String get metaReaderAttachedData;

  /// meta/meta_reader.dart
  ///
  /// In en, this message translates to:
  /// **'{printable} item'**
  String metaReaderItem(Object printable);

  /// miui_autostart.dart
  ///
  /// In en, this message translates to:
  /// **'Already allowed to run in the background'**
  String get miuiAutostartAlreadyAllowedToRun;

  /// miui_autostart.dart
  ///
  /// In en, this message translates to:
  /// **'Let Kryfo run in the background'**
  String get miuiAutostartLetKryfoRunIn;

  /// miui_autostart.dart
  ///
  /// In en, this message translates to:
  /// **'Your phone pauses apps to save battery. Without an exception, Kryfo cannot receive messages while it is closed.'**
  String get miuiAutostartYourPhonePausesApps;

  /// miui_autostart.dart
  ///
  /// In en, this message translates to:
  /// **'Allow'**
  String get commonAllow;

  /// miui_autostart.dart
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get commonSkip;

  /// miui_autostart.dart
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get miuiAutostartOpenSettings;

  /// miui_autostart.dart
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open it. Look for autostart in phone settings'**
  String get miuiAutostartCouldnTOpenIt;

  /// battery_brand.dart: the battery guide on this maker's phones, above the button that opens its settings page. the setting names are the phone's own
  ///
  /// In en, this message translates to:
  /// **'Huawei and Honor close apps they manage themselves. On the next screen, find Kryfo, turn off Manage automatically, and leave Auto-launch, Secondary launch and Run in background on.'**
  String get batteryGuideHuawei;

  /// battery_brand.dart: the battery guide on this maker's phones, above the button that opens its settings page. the setting names are the phone's own
  ///
  /// In en, this message translates to:
  /// **'Oppo and Realme stop apps in the background. On the next screen, find Kryfo and allow Auto launch. Under Battery, allow background activity for it too.'**
  String get batteryGuideOppo;

  /// battery_brand.dart: the battery guide on this maker's phones, above the button that opens its settings page. the setting names are the phone's own
  ///
  /// In en, this message translates to:
  /// **'Vivo stops apps in the background. On the next screen, find Kryfo and allow it to start in the background. Under Battery, allow high background power use for it too.'**
  String get batteryGuideVivo;

  /// battery_brand.dart: the battery guide on this maker's phones, above the button that opens its settings page. the setting names are the phone's own
  ///
  /// In en, this message translates to:
  /// **'Samsung puts apps it thinks are unused to sleep. On the next screen, open Background usage limits and add Kryfo to Never sleeping apps.'**
  String get batteryGuideSamsung;

  /// battery_brand.dart: the battery guide on this maker's phones, above the button that opens its settings page. the setting names are the phone's own
  ///
  /// In en, this message translates to:
  /// **'OnePlus stops apps in the background. On the next screen, find Kryfo and allow Auto launch. Under Battery, set it to Don\'t optimize.'**
  String get batteryGuideOnePlus;

  /// battery_brand.dart: the title of the battery guide on xiaomi, redmi and poco phones
  ///
  /// In en, this message translates to:
  /// **'Keep Kryfo running'**
  String get batteryGuideXiaomiTitle;

  /// battery_brand.dart: the line under the title of the xiaomi battery guide, above its three numbered steps
  ///
  /// In en, this message translates to:
  /// **'Xiaomi stops apps in the background, even with autostart on. To keep messages coming:'**
  String get batteryGuideXiaomi;

  /// battery_brand.dart: xiaomi battery guide, step 1 of a numbered list (the number is drawn by the app). Autostart is the phone's own setting name
  ///
  /// In en, this message translates to:
  /// **'Autostart: turn it on for Kryfo.'**
  String get batteryGuideXiaomiStep1;

  /// battery_brand.dart: xiaomi battery guide, step 2 of a numbered list. Battery saver and No restrictions are the phone's own setting names
  ///
  /// In en, this message translates to:
  /// **'Battery saver: set Kryfo to No restrictions.'**
  String get batteryGuideXiaomiStep2;

  /// battery_brand.dart: xiaomi battery guide, step 3 of a numbered list. the lock on an app's card in recent apps keeps it from being closed; Clear all is the phone's own button
  ///
  /// In en, this message translates to:
  /// **'Recent apps: press and hold Kryfo and tap the lock, so Clear all and the phone\'s cleanup leave it running.'**
  String get batteryGuideXiaomiStep3;

  /// battery_brand.dart: xiaomi battery guide, the line under the steps
  ///
  /// In en, this message translates to:
  /// **'If your phone stops Kryfo anyway, nothing arrives until you open it again.'**
  String get batteryGuideXiaomiAfter;

  /// notifications.dart
  ///
  /// In en, this message translates to:
  /// **'New encrypted messages from your contacts'**
  String get notificationsNewEncryptedMessagesFrom;

  /// notifications.dart
  ///
  /// In en, this message translates to:
  /// **'New message'**
  String get notificationsNewMessage;

  /// notifications.dart
  ///
  /// In en, this message translates to:
  /// **'New encrypted messages from your contacts'**
  String get notificationsNewEncryptedMessagesFromYourContacts;

  /// notifications.dart
  ///
  /// In en, this message translates to:
  /// **'New message'**
  String get notificationsNewMessage2;

  /// notifications: the name on a notification from someone with no name given here, never their id
  ///
  /// In en, this message translates to:
  /// **'Someone'**
  String get notificationsSomeone;

  /// notifications.dart
  ///
  /// In en, this message translates to:
  /// **'Encrypted'**
  String get notificationsEncrypted;

  /// rooms.dart
  ///
  /// In en, this message translates to:
  /// **'24h'**
  String get rooms24h;

  /// rooms.dart
  ///
  /// In en, this message translates to:
  /// **'{inDays}d'**
  String roomsD(Object inDays);

  /// rooms.dart
  ///
  /// In en, this message translates to:
  /// **'{inHours}h'**
  String roomsH(Object inHours);

  /// rooms.dart
  ///
  /// In en, this message translates to:
  /// **'24 hours'**
  String get rooms24Hours;

  /// rooms.dart
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} day} other{{count} days}}'**
  String roomsDays(int count);

  /// rooms.dart
  ///
  /// In en, this message translates to:
  /// **'an hour'**
  String get roomsAnHour;

  /// rooms.dart
  ///
  /// In en, this message translates to:
  /// **'about an hour'**
  String get roomsAboutAnHour;

  /// rooms.dart
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} hour} other{{count} hours}}'**
  String roomsHours(int count);

  /// rooms.dart
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{about {count} hour} other{about {count} hours}}'**
  String roomsAboutHours(int count);

  /// rooms.dart
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} minute} other{{count} minutes}}'**
  String roomsMinutes(int count);

  /// rooms.dart
  ///
  /// In en, this message translates to:
  /// **'a minute'**
  String get roomsAMinute;

  /// rooms.dart
  ///
  /// In en, this message translates to:
  /// **'Expired'**
  String get roomsExpired;

  /// rooms.dart
  ///
  /// In en, this message translates to:
  /// **'{inDays}d {h}h'**
  String roomsDH(Object inDays, Object h);

  /// rooms.dart
  ///
  /// In en, this message translates to:
  /// **'{inHours}h {m}m'**
  String roomsHM(Object inHours, Object m);

  /// rooms.dart
  ///
  /// In en, this message translates to:
  /// **'{inMinutes}m'**
  String roomsM(Object inMinutes);

  /// scam_shield.dart: the line on a request from someone who gave the name of a person already here, with another key. it says nothing about which of the two is who they say
  ///
  /// In en, this message translates to:
  /// **'Says it is {shown}, a name someone here already goes by'**
  String scamShieldGivesUsedName(Object shown);

  /// scam_shield.dart: the one line on a request the shield flagged: what it noticed (one of the scamShield lines), then what to do. plain, no exclamation mark
  ///
  /// In en, this message translates to:
  /// **'{noticed}. Don\'t send money or codes to people you haven\'t met.'**
  String scamShieldWarning(Object noticed);

  /// scam_shield.dart: what the shield noticed, put in scamShieldWarning
  ///
  /// In en, this message translates to:
  /// **'Asks for a code, PIN or recovery words'**
  String get scamShieldAsksForSecret;

  /// scam_shield.dart: what the shield noticed, put in scamShieldWarning
  ///
  /// In en, this message translates to:
  /// **'Asks for money in a hurry'**
  String get scamShieldAsksForMoneyFast;

  /// scam_shield.dart: what the shield noticed, put in scamShieldWarning
  ///
  /// In en, this message translates to:
  /// **'Promises easy profit'**
  String get scamShieldPromisesProfit;

  /// scam_shield.dart: what the shield noticed, put in scamShieldWarning
  ///
  /// In en, this message translates to:
  /// **'Says it is from Kryfo or a support team'**
  String get scamShieldClaimsSupport;

  /// widgets/shield_note.dart: the cross on the shield line, read out by a screen reader
  ///
  /// In en, this message translates to:
  /// **'Dismiss'**
  String get scamShieldDismiss;

  /// scam_shield.dart
  ///
  /// In en, this message translates to:
  /// **'Name matches your contact {shown}'**
  String scamShieldNameMatchesYourContact(Object shown);

  /// scam_shield.dart
  ///
  /// In en, this message translates to:
  /// **'Links to a lookalike of a well-known site'**
  String get scamShieldLinksToALookalike;

  /// screens/archived_screen.dart, screens/blocked_screen.dart, screens/chat_screen.dart, screens/clean_screen.dart, screens/notifications_screen.dart, screens/group_chat_screen.dart, screens/group_info_screen.dart, screens/key_verification_screen.dart, screens/modes_screen.dart, screens/new_group_screen.dart, screens/pair_code_screen.dart, screens/photo_knows_screen.dart, screens/scan_screen.dart, widgets/media_bubbles.dart, widgets/tool_parts.dart
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get commonBack;

  /// screens/archived_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Archived'**
  String get archivedArchived;

  /// screens/archived_screen.dart: the number of archived chats, spelled out
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get archivedCount0;

  /// screens/archived_screen.dart: the number of archived chats, spelled out
  ///
  /// In en, this message translates to:
  /// **'One'**
  String get archivedCount1;

  /// screens/archived_screen.dart: the number of archived chats, spelled out
  ///
  /// In en, this message translates to:
  /// **'Two'**
  String get archivedCount2;

  /// screens/archived_screen.dart: the number of archived chats, spelled out
  ///
  /// In en, this message translates to:
  /// **'Three'**
  String get archivedCount3;

  /// screens/archived_screen.dart: the number of archived chats, spelled out
  ///
  /// In en, this message translates to:
  /// **'Four'**
  String get archivedCount4;

  /// screens/archived_screen.dart: the number of archived chats, spelled out
  ///
  /// In en, this message translates to:
  /// **'Five'**
  String get archivedCount5;

  /// screens/archived_screen.dart: the number of archived chats, spelled out
  ///
  /// In en, this message translates to:
  /// **'Six'**
  String get archivedCount6;

  /// screens/archived_screen.dart: the number of archived chats, spelled out
  ///
  /// In en, this message translates to:
  /// **'Seven'**
  String get archivedCount7;

  /// screens/archived_screen.dart: the number of archived chats, spelled out
  ///
  /// In en, this message translates to:
  /// **'Eight'**
  String get archivedCount8;

  /// screens/archived_screen.dart: the number of archived chats, spelled out
  ///
  /// In en, this message translates to:
  /// **'Nine'**
  String get archivedCount9;

  /// screens/archived_screen.dart: the number of archived chats, spelled out
  ///
  /// In en, this message translates to:
  /// **'Ten'**
  String get archivedCount10;

  /// screens/archived_screen.dart: under the count when exactly one chat is archived
  ///
  /// In en, this message translates to:
  /// **'Chat resting here. It stays quiet until they write, then comes back to the top.'**
  String get archivedChatRestingHereIt;

  /// screens/archived_screen.dart: under the count when two or more chats are archived
  ///
  /// In en, this message translates to:
  /// **'Chats resting here. They stay quiet until someone writes, then come back to the top.'**
  String get archivedChatsRestingHere;

  /// screens/archived_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Nothing archived'**
  String get archivedNothingArchived;

  /// screens/archived_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Archived chats are still end-to-end encrypted'**
  String get archivedArchivedChatsAreStill;

  /// screens/archived_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Unarchive'**
  String get archivedUnarchive;

  /// screens/avatar_picker_screen.dart
  ///
  /// In en, this message translates to:
  /// **'The people you message see this too'**
  String get avatarPickerThePeopleYouMessage;

  /// screens/avatar_picker_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Back to your initial'**
  String get avatarPickerBackToYourInitial;

  /// screens/avatar_picker_screen.dart
  ///
  /// In en, this message translates to:
  /// **'That one is yours'**
  String get avatarPickerThatOneIsYours;

  /// screens/avatar_picker_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Pick a face'**
  String get avatarPickerPickAFace;

  /// screens/avatar_picker_screen.dart, screens/chat_screen.dart, screens/contact_screen.dart, screens/group_chat_screen.dart, screens/notes_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get commonSave;

  /// screens/backup_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Passphrase must be at least 12 characters'**
  String get backupPassphraseMustBeAt;

  /// screens/backup_screen.dart: under the passphrase field, before anything is typed
  ///
  /// In en, this message translates to:
  /// **'At least {count} characters'**
  String backupPassphraseAtLeast(int count);

  /// screens/backup_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Passphrases don\'t match'**
  String get backupPassphrasesDonTMatch;

  /// screens/backup_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Backup saved · keep the passphrase safe'**
  String get backupBackupSavedKeepThe;

  /// screens/backup_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Kryfo backup'**
  String get backupKryfoBackup;

  /// screens/backup_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Your encrypted Kryfo backup. Keep this file and your passphrase safe. You need both to restore.'**
  String get backupYourEncryptedKryfoBackup;

  /// screens/backup_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Back up Kryfo'**
  String get backupBackUpKryfo;

  /// screens/backup_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Back up'**
  String get backupBackUp;

  /// screens/backup_screen.dart
  ///
  /// In en, this message translates to:
  /// **'A copy to keep. This phone carries on as it is.'**
  String get backupACopyToKeep;

  /// backupACopyToKeep as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'A copy to keep. This computer carries on as it is.'**
  String get backupACopyToKeepDesk;

  /// screens/backup_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Move to another device'**
  String get backupMoveToAnotherDevice;

  /// screens/backup_screen.dart
  ///
  /// In en, this message translates to:
  /// **'The file takes this identity with it. Once it is made, this phone stops: nothing new arrives here, and nothing sent from here reaches anyone.'**
  String get backupTheFileTakesThis;

  /// backupTheFileTakesThis as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'The file takes this identity with it. Once it is made, this computer stops: nothing new arrives here, and nothing sent from here reaches anyone.'**
  String get backupTheFileTakesThisDesk;

  /// screens/backup_screen.dart
  ///
  /// In en, this message translates to:
  /// **'One encrypted file: your identity, your contacts, every message, and every photo, voice note and file. Import it on the other device with the passphrase. Until you do, you can still change your mind and stay on this phone.'**
  String get backupOneEncryptedFileYour;

  /// screens/backup_screen.dart
  ///
  /// In en, this message translates to:
  /// **'One encrypted file: your identity, your contacts, every message, and every photo, voice note and file on this phone right now. Anything said after today is not in it, so make another when it matters. To restore you need the file and the passphrase, both.'**
  String get backupOneEncryptedFileYourIdentityYour;

  /// backupOneEncryptedFileYourIdentityYour as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'One encrypted file: your identity, your contacts, every message, and every photo, voice note and file on this computer right now. Anything said after today is not in it, so make another when it matters. To restore you need the file and the passphrase, both.'**
  String get backupOneEncryptedFileYourIdentityYourDesk;

  /// screens/backup_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Passphrase'**
  String get backupPassphrase;

  /// screens/backup_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Confirm passphrase'**
  String get backupConfirmPassphrase;

  /// screens/backup_screen.dart. the placeholder is a percentage, already written the language's way (42%, 42 %, %42)
  ///
  /// In en, this message translates to:
  /// **'Writing… {progress}'**
  String backupWriting(Object progress);

  /// screens/backup_screen.dart. under the progress while the backup file is written: the system save dialog opens only once it is done
  ///
  /// In en, this message translates to:
  /// **'When it\'s ready, you\'ll choose where to save it.'**
  String get backupSaveComesAfter;

  /// screens/backup_screen.dart. on the button while the system save dialog is up and the file is copied into the folder picked there
  ///
  /// In en, this message translates to:
  /// **'Saving…'**
  String get backupSaving;

  /// screens/backup_screen.dart. toast once the backup is in the picked place. the placeholder is a folder path like Download/Kryfo, or the name of the app that holds it
  ///
  /// In en, this message translates to:
  /// **'Backup saved in {place} · keep the passphrase safe'**
  String backupSavedIn(String place);

  /// screens/backup_screen.dart. above the buttons when the save dialog was answered but the file did not land, or no answer came back: the made file is kept for another try
  ///
  /// In en, this message translates to:
  /// **'The backup wasn\'t saved. The file is still here.'**
  String get backupNotSaved;

  /// backup screen, above Try again: the place picked in the save dialog had no room for the file; the made file is kept
  ///
  /// In en, this message translates to:
  /// **'There wasn\'t enough space where you chose to save it. The file is still here, so pick another place or free up space.'**
  String get backupNotSavedNoSpace;

  /// screens/backup_screen.dart. second button under the not-saved line: opens the share sheet with the made file
  ///
  /// In en, this message translates to:
  /// **'Share instead'**
  String get backupShareInstead;

  /// screens/backup_screen.dart. toast when the backup was written to the picked place but that place would not let Kryfo read it back to compare
  ///
  /// In en, this message translates to:
  /// **'Backup saved, but Kryfo couldn\'t check the copy'**
  String get backupSavedUnchecked;

  /// toast after the backup went to an app picked in the share sheet; Kryfo cannot tell whether that app kept it
  ///
  /// In en, this message translates to:
  /// **'Backup handed to the app you picked · check that it arrived'**
  String get backupHandedOver;

  /// screens/backup_screen.dart. sheet title after a move file went out by the share sheet, or was saved without a check: this phone is only retired once the person says yes
  ///
  /// In en, this message translates to:
  /// **'Did the file reach your new phone?'**
  String get backupMoveReachedTitle;

  /// backupMoveReachedTitle as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Did the file reach your new device?'**
  String get backupMoveReachedTitleDesk;

  /// screens/backup_screen.dart. under backupMoveReachedTitle: the old phone stays usable until the file has been opened on the new one
  ///
  /// In en, this message translates to:
  /// **'Keep this phone until you\'ve opened it there.'**
  String get backupMoveReachedLine;

  /// backupMoveReachedLine as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Keep this computer until you\'ve opened it there.'**
  String get backupMoveReachedLineDesk;

  /// screens/backup_screen.dart. main button of that sheet: retires this phone, the next screen says it moved
  ///
  /// In en, this message translates to:
  /// **'Finish the move'**
  String get backupFinishTheMove;

  /// screens/backup_screen.dart. second button of that sheet: nothing is retired, the phone stays as it is
  ///
  /// In en, this message translates to:
  /// **'Not yet'**
  String get backupNotYet;

  /// screens/backup_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Creating…'**
  String get backupCreating;

  /// screens/backup_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Make the file and move'**
  String get backupMakeTheFileAnd;

  /// screens/backup_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Create backup'**
  String get backupCreateBackup;

  /// screens/backup_screen.dart
  ///
  /// In en, this message translates to:
  /// **'The backup could not be made. Try again.'**
  String get backupNotMade;

  /// backup screen, under the fields: the backup file could not be written because the phone is out of storage
  ///
  /// In en, this message translates to:
  /// **'There isn\'t enough free space on this phone to make the backup. Free up some space and try again.'**
  String get backupNoSpace;

  /// backupNoSpace as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'There isn\'t enough free space on this computer to make the backup. Free up some space and try again.'**
  String get backupNoSpaceDesk;

  /// the phone had no room for a write: the start failure screen (widgets/boot_failed.dart), a text that could not be saved (screens/chat_screen.dart, group_chat_screen.dart), a language or voice pack download (translate/pack_sheet.dart)
  ///
  /// In en, this message translates to:
  /// **'Your phone is full. Free up some space, then try again.'**
  String get commonPhoneFull;

  /// commonPhoneFull as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'This computer is out of space. Free up some space, then try again.'**
  String get commonPhoneFullDesk;

  /// screens/backup_screen.dart: under every backup made outside the hidden chats, whether or not there are any
  ///
  /// In en, this message translates to:
  /// **'Hidden chats are not in it.'**
  String get backupHiddenNotIn;

  /// screens/backup_screen.dart: a backup made with the hidden chats open, or from their setup
  ///
  /// In en, this message translates to:
  /// **'Your hidden chats are in it too.'**
  String get backupHiddenIncluded;

  /// screens/backup_screen.dart: under every move made outside the hidden chats, whether or not there are any
  ///
  /// In en, this message translates to:
  /// **'Hidden chats stay on this phone and are wiped with it.'**
  String get backupMoveHiddenStay;

  /// backupMoveHiddenStay as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Hidden chats stay on this computer and are wiped with it.'**
  String get backupMoveHiddenStayDesk;

  /// screens/backup_screen.dart: a backup that was to hold the hidden chats, which closed with the lock first
  ///
  /// In en, this message translates to:
  /// **'Your hidden chats closed when Kryfo locked. Open them with their PIN and back up from there.'**
  String get backupHiddenGone;

  /// screens/blocked_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Blocked'**
  String get blockedBlocked;

  /// screens/blocked_screen.dart
  ///
  /// In en, this message translates to:
  /// **'No one is blocked'**
  String get blockedNoOneIsBlocked;

  /// screens/blocked_screen.dart, screens/chat_screen.dart, screens/contact_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Unblock'**
  String get commonUnblock;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get bridgesConnected;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'From the Tor Project'**
  String get bridgesFromTheTorProject;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Paste from clipboard'**
  String get bridgesPasteFromClipboard;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} line saved} other{{count} lines saved}}'**
  String bridges1LineSaved(int count);

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'When you ask for bridges, the Tor Project sees your address. That\'s normal: it\'s how Tor Browser and every Tor app get bridges, and all it tells them is that someone asked for bridges. Nothing about your chats.'**
  String get bridgesWhenYouAskFor;

  /// screens/camera_screen.dart
  ///
  /// In en, this message translates to:
  /// **'No camera on this phone'**
  String get cameraNoCameraOnThis;

  /// screens/camera_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Camera not available'**
  String get cameraCameraNotAvailable;

  /// screens/camera_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Camera permission is off'**
  String get cameraCameraPermissionIsOff;

  /// screens/camera_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get cameraOpenSettings;

  /// screens/camera_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Could not strip that photo, dropped it'**
  String get cameraCouldNotStripThat;

  /// screens/camera_screen.dart
  ///
  /// In en, this message translates to:
  /// **'No photo came out'**
  String get cameraNoPhotoCameOut;

  /// screens/camera_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Could not start recording'**
  String get cameraCouldNotStartRecording;

  /// screens/camera_screen.dart
  ///
  /// In en, this message translates to:
  /// **'The recording was lost'**
  String get cameraTheRecordingWasLost;

  /// screens/camera_screen.dart
  ///
  /// In en, this message translates to:
  /// **'A copy is in your photos'**
  String get cameraACopyIsIn;

  /// screens/camera_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Could not save a copy on this phone'**
  String get cameraCouldNotSaveA;

  /// screens/camera_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Too long for a message · 50 MB max'**
  String get cameraTooLongForA;

  /// screens/camera_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Never saved to your photos'**
  String get cameraNeverSavedToYour;

  /// screens/camera_screen.dart
  ///
  /// In en, this message translates to:
  /// **'No EXIF, never saved to your photos'**
  String get cameraNoExifNeverSaved;

  /// screens/camera_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Rec'**
  String get cameraRec;

  /// screens/camera_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Switch camera'**
  String get cameraSwitchCamera;

  /// screens/camera_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Stop recording'**
  String get cameraStopRecording;

  /// screens/camera_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Start recording'**
  String get cameraStartRecording;

  /// screens/camera_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Take a photo'**
  String get cameraTakeAPhoto;

  /// screens/camera_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Keep a copy'**
  String get cameraKeepACopy;

  /// screens/camera_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Use this'**
  String get cameraUseThis;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'You are offline · this sends itself when you reconnect'**
  String get chatYouAreOfflineThis;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Still connecting to Tor · it\'ll go out on its own'**
  String get chatStillConnectingToTor;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{seconds}s'**
  String chatS(Object seconds);

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{seconds}m'**
  String chatM(Object seconds);

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{seconds}h'**
  String chatH(Object seconds);

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{seconds}d'**
  String chatD(Object seconds);

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'0s'**
  String get chat0s;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{h}h {m}m'**
  String chatHM(Object h, Object m);

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{m}m {s}s'**
  String chatMS(Object m, Object s);

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{s}s'**
  String chatS2(Object s);

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'New messages'**
  String get chatNewMessages;

  /// widgets/earlier_chip.dart
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} earlier message arrived} other{{count} earlier messages arrived}}'**
  String chatEarlierMessagesArrived(int count);

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Unsave'**
  String get chatUnsave;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Forward'**
  String get chatForward;

  /// screens/chat_screen.dart, screens/group_chat_screen.dart, screens/lock_file_screen.dart, screens/qr_screen.dart, screens/room_link_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get commonShare;

  /// screens/chat_screen.dart, screens/group_chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Copied'**
  String get commonCopied;

  /// screens/chat_screen.dart, screens/group_chat_screen.dart, screens/my_kryfo_screen.dart, widgets/boot_failed.dart
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get commonCopy;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Unpin'**
  String get chatUnpin;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Pin'**
  String get chatPin;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Stop sending'**
  String get chatStopSending;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Unsend'**
  String get chatUnsend;

  /// screens/chat_screen.dart, screens/group_chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get commonEdit;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get chatYou;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Unsend message'**
  String get chatUnsendMessage;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Deleted for everyone.'**
  String get chatItDisappearsWithNo;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{This chat has {count} pin already} other{This chat has {count} pins already}}'**
  String chatThisChatHasPins(int count);

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Unpin this message?'**
  String get chatUnpinThisMessage;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Pin this message?'**
  String get chatPinThisMessage;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'It leaves the pinned list for both of you.'**
  String get chatItLeavesThePinned;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'It goes under the pin at the top of the chat, for both of you.'**
  String get chatItGoesUnderThe;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Pin it'**
  String get chatPinIt;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get chatNotNow;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Edit message'**
  String get chatEditMessage;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'30 seconds'**
  String get chat30Seconds;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'1 minute'**
  String get chat1Minute;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'5 minutes'**
  String get chat5Minutes;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'1 hour'**
  String get chat1Hour;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'24 hours'**
  String get chat24Hours;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Timed messages'**
  String get chatGhostTimer;

  /// screens/chat_screen.dart: the line under the timer sheet's title. their copy's clock starts when it is read, yours when it is sent
  ///
  /// In en, this message translates to:
  /// **'How long after they\'re read do messages burn? Yours count from when you send them.'**
  String get chatHowLongAfterReading;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get chatCamera;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'No exif, never saved to your photos'**
  String get chatNoExifNeverSaved;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Gallery'**
  String get chatGallery;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Video'**
  String get chatVideo;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Gif from phone'**
  String get chatGifFromPhone;

  /// chatGifFromPhone as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Gif from computer'**
  String get chatGifFromPhoneDesk;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'File'**
  String get chatFile2;

  /// screens/chat_screen.dart: the confirm before a big send, one file or several
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Send this file?} other{Send these files?}}'**
  String chatSendThis(int count);

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Send it'**
  String get chatSendIt;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Could not read that file'**
  String get chatCouldNotReadThat;

  /// chat, group and note to self: toast when a picked file has nothing in it (0 bytes)
  ///
  /// In en, this message translates to:
  /// **'That file is empty'**
  String get chatFileEmpty;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Could not clean that video'**
  String get chatCouldNotCleanThat;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Gif too big · 8 mb max'**
  String get chatGifTooBig8;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Could not clean that gif'**
  String get chatCouldNotCleanThatGif;

  /// Toast when the user taps add preview in the composer and Tor is not running. The page title is fetched over Tor only; on failure no link preview is added. Nothing is sent at this moment, and the message later goes on its normal route. Say only that no link preview is added, never that the message goes without Tor.
  ///
  /// In en, this message translates to:
  /// **'Tor isn\'t connected yet · no link preview'**
  String get chatTorIsNotUp;

  /// Toast when the user taps add preview in the composer and the page cannot be reached over Tor. On failure no link preview is added. Nothing is sent at this moment, and the message later goes on its normal route. Say only that no link preview is added, never that the message goes without Tor.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t reach the page · no link preview'**
  String get chatCouldnTReachIt;

  /// Toast when the user taps add preview in the composer and the page loads over Tor but has no title. No link preview is added. Nothing is sent at this moment, and the message later goes on its normal route. Say only that no link preview is added.
  ///
  /// In en, this message translates to:
  /// **'That page has no title · no link preview'**
  String get chatNoTitleCameBack;

  /// Toast when fetching a link preview in the composer fails for any other reason. No link preview is added. Nothing is sent at this moment, and the message later goes on its normal route.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load a preview'**
  String get chatCouldnTFetchIt;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'No signal session: pair again'**
  String get chatNoSignalSessionRe;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Message unavailable'**
  String get chatMessageUnavailable;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get chatYou2;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Them'**
  String get chatThem;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Voice message'**
  String get chatVoiceMessage;

  /// screens/chat_screen.dart: in the quote above a reply, when the message replied to is a photo with no caption
  ///
  /// In en, this message translates to:
  /// **'Photo'**
  String get chatQuotedPhoto;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'View contact'**
  String get chatViewContact;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Unmute notifications'**
  String get chatUnmuteNotifications;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Mute notifications'**
  String get chatMuteNotifications;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Archive chat'**
  String get chatArchiveChat;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Wallpaper'**
  String get chatWallpaper;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Note on this contact'**
  String get chatNoteOnThisContact;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Pin to top'**
  String get chatPinToTop;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Block contact'**
  String get chatBlockContact;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Unpinned'**
  String get chatUnpinned;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Pinned to top'**
  String get chatPinnedToTop;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Just for you. Never sent, never leaves this phone.'**
  String get chatJustForYouNever;

  /// chatJustForYouNever as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Just for you. Never sent, never leaves this computer.'**
  String get chatJustForYouNeverDesk;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'A quiet reminder…'**
  String get chatAQuietReminder;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Note saved'**
  String get chatNoteSaved;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Every message here is erased from this phone. This only clears your copy. It does not touch their device.'**
  String get chatEveryMessageHereIs;

  /// chatEveryMessageHereIs as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Every message here is erased from this computer. This only clears your copy. It does not touch their device.'**
  String get chatEveryMessageHereIsDesk;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get chatClear;

  /// widgets/confirm_sheet.dart, screens/chat_screen.dart, screens/group_info_screen.dart: clear chat sheet title and menu entry
  ///
  /// In en, this message translates to:
  /// **'Clear chat'**
  String get chatClearChatTitle;

  /// widgets/confirm_sheet.dart: clear chat checkbox, name is the contact's three words
  ///
  /// In en, this message translates to:
  /// **'Also clear for {name}'**
  String chatClearAlsoFor(String name);

  /// widgets/confirm_sheet.dart: clear chat line, box unticked
  ///
  /// In en, this message translates to:
  /// **'Clear only for you?'**
  String get chatClearOnlyYou;

  /// widgets/confirm_sheet.dart: clear chat line, box ticked
  ///
  /// In en, this message translates to:
  /// **'Clear for both of you?'**
  String get chatClearForBoth;

  /// widgets/confirm_sheet.dart: under the disabled clear chat checkbox
  ///
  /// In en, this message translates to:
  /// **'Needs the latest Kryfo on their side'**
  String get chatClearNeedsLatest;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Block this contact?'**
  String get chatBlockThisContact;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Their messages stop arriving and they disappear from your chats. They\'re never told. You can unblock anytime from settings.'**
  String get chatTheirMessagesStopArriving;

  /// screens/chat_screen.dart, screens/contact_screen.dart, screens/requests_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Block'**
  String get commonBlock;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get chatSaved;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Removed from saved'**
  String get chatRemovedFromSaved;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Forward to'**
  String get chatForwardTo;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'No contacts to forward to'**
  String get chatNoContactsToForward;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get chatToday;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get chatYesterday;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'This message can\'t be shown'**
  String get chatThisMessageCanT;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Jump to the newest'**
  String get chatJumpToTheNewest;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Building a private route · first connect is the slow one, later ones are quick. Anything you send now is queued and delivers itself.'**
  String get chatBuildingAPrivateRoute;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'The next photo you send opens protected · Kryfo blocks screenshots of it'**
  String get chatTheNextPhotoYou;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Photo protection off'**
  String get chatPhotoProtectionOff;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Accept to reply. Until you do, they can send one more message.'**
  String get chatAcceptToReplyThey;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{introducer} introduced you. Accept to reply.'**
  String chatIntroducedYouAcceptTo(Object introducer);

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{vouchNames} introduced you. Say hello. They got your card too.'**
  String chatIntroducedYouSayHello(Object vouchNames);

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Introduce to...'**
  String get chatIntroduceTo;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Accept them first'**
  String get chatAcceptThemFirst;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Message request'**
  String get chatMessageRequest;

  /// screens/chat_screen.dart: the line under "Message request" at the top of a chat to someone who has not accepted yet: the message reaches their requests, where they can accept. shown on one line when the room is short, so keep it short
  ///
  /// In en, this message translates to:
  /// **'They see it in their requests and can accept.'**
  String get chatSeesInRequests;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Waiting for them to accept your request'**
  String get chatWaitingForThemTo;

  /// screens/chat_screen.dart: screen reader label of the clock on a message of ours kept until it can go, for example to someone on an older Kryfo
  ///
  /// In en, this message translates to:
  /// **'Waiting to send'**
  String get chatWaitsToSend;

  /// screens/chat_screen.dart: under our message to someone added by their code or link, while it waits on this phone for them to accept (it goes the moment they do)
  ///
  /// In en, this message translates to:
  /// **'Sends when they accept'**
  String get chatSendsWhenAccepted;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'They may not know you accepted'**
  String get chatTheyMayNotKnow;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'You blocked this contact'**
  String get chatYouBlockedThisContact;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Supporter'**
  String get chatSupporter;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Encrypted · direct'**
  String get chatEncryptedDirect;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Encrypted · over Tor'**
  String get chatEncryptedOverTor;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Search this chat'**
  String get chatSearchThisChat;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Contact options'**
  String get chatContactOptions;

  /// screens/chat_screen.dart, screens/group_chat_screen.dart, widgets/media_bubbles.dart
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get commonClose;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Find in conversation'**
  String get chatFindInConversation;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'No matches'**
  String get chatNoMatches;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{*{pos}* of {count} match} other{*{pos}* of {count} matches}}'**
  String chatOf(int count, int pos);

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Previous match'**
  String get chatPreviousMatch;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Next match'**
  String get chatNextMatch;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Photo unavailable'**
  String get chatPhotoUnavailable;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Delivered'**
  String get chatDelivered;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Edited'**
  String get chatEdited;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Failed · tap to retry'**
  String get chatFailedTapToRetry;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Replying to them'**
  String get chatReplyingTo;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Replying to yourself'**
  String get chatReplyingToYourself;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Reply'**
  String get chatReply;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Say hi.'**
  String get chatSayHi;

  /// screens/chat_screen.dart: the empty chat right after accepting a request made by link or code, while their first messages are still on their way (a minute at most); then it says chatSayHi again
  ///
  /// In en, this message translates to:
  /// **'Their messages are on the way…'**
  String get chatTheirWordsComing;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Just the two of you, end-to-end encrypted.'**
  String get chatJustTheTwoOf;

  /// widgets/seal_line.dart
  ///
  /// In en, this message translates to:
  /// **'End-to-end encrypted'**
  String get chatSealLine;

  /// widgets/say_hi_card.dart: the card in a chat with someone just added, while nothing has gone to them
  ///
  /// In en, this message translates to:
  /// **'Say hi so they see you'**
  String get chatSayHiSoThey;

  /// widgets/say_hi_card.dart: under the card's title. nothing reaches them before a first message does
  ///
  /// In en, this message translates to:
  /// **'They won\'t know you added them until your first message arrives.'**
  String get chatTheyWonTKnow;

  /// widgets/say_hi_card.dart: the card's button, sends a waving hand as the first message
  ///
  /// In en, this message translates to:
  /// **'Wave'**
  String get chatWave;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Mic permission needed'**
  String get chatMicPermissionNeeded;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'The mic would not start. Try again'**
  String get chatTheMicWouldNot;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Release to cancel'**
  String get chatReleaseToCancel;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Voice hidden · slide to cancel'**
  String get chatVoiceHiddenSlideTo;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Slide to cancel'**
  String get chatSlideToCancel;

  /// screens/chat_screen.dart: the banner above the composer while timed messages are on; chatMessagesBurnAfter follows it on the same line ("Timed messages  burn after 5m")
  ///
  /// In en, this message translates to:
  /// **'Timed messages'**
  String get chatGhostMode;

  /// screens/chat_screen.dart: follows chatGhostMode on the banner, so it continues that phrase
  ///
  /// In en, this message translates to:
  /// **'burn after {humanBurn}'**
  String chatMessagesBurnAfter(Object humanBurn);

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Timed messages'**
  String get chatTimedMessages;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Open the camera'**
  String get chatOpenTheCamera;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get chatMessage;

  /// screens/chat_screen.dart, screens/group_chat_screen.dart, widgets/media_bubbles.dart
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get commonSend;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Hold to record a voice note'**
  String get chatHoldToRecord;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Security code changed'**
  String get chatSecurityCodeChanged;

  /// screens/contact_screen.dart: card on the first visit to the page of someone added by a pairing code or a link, or taken in from a request, until the safety number is verified
  ///
  /// In en, this message translates to:
  /// **'Compare the safety number'**
  String get chatCompareTitle;

  /// screens/contact_screen.dart: under chatCompareTitle
  ///
  /// In en, this message translates to:
  /// **'Three words can be copied. To know this chat is really with {peerName}, compare the safety number with them, in person or on a call.'**
  String chatCompareLine(Object peerName);

  /// screens/contact_screen.dart: button on the compare card, puts it away; the safety number stays under the page
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get chatCompareLater;

  /// screens/contact_screen.dart: main button on the compare card, opens the safety number
  ///
  /// In en, this message translates to:
  /// **'Compare'**
  String get chatCompareNow;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'You verified {peerName} before. Nothing is sent until you check the new number or accept the new key. Their messages still arrive.'**
  String chatKeyHeldLine(Object peerName);

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Check the number'**
  String get chatCheckTheNumber;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Accept new key'**
  String get chatAcceptNewKey;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Accept their new key?'**
  String get chatAcceptNewKeyTitle;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Kryfo then sends to the new key without a check, and {peerName} is no longer marked verified. You can verify them again any time.'**
  String chatAcceptNewKeyLine(Object peerName);

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{peerName} may have reinstalled, or someone could be impersonating them. Compare safety numbers to be sure.'**
  String chatMayHaveReinstalledOr(Object peerName);

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Ok'**
  String get chatOk;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get chatVerify;

  /// screens/clean_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Kryfo can’t clean this kind of file yet.'**
  String get cleanKryfoCanTClean;

  /// screens/clean_screen.dart
  ///
  /// In en, this message translates to:
  /// **'This is a motion photo.'**
  String get cleanThisIsAMotion;

  /// screens/clean_screen.dart
  ///
  /// In en, this message translates to:
  /// **'This picture is too large to clean here.'**
  String get cleanThisPictureIsToo;

  /// screens/clean_screen.dart
  ///
  /// In en, this message translates to:
  /// **'This file is damaged or cut short.'**
  String get cleanThisFileIsDamaged;

  /// screens/clean_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Kryfo could not make this one clean.'**
  String get cleanKryfoCouldNotMake;

  /// screens/clean_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Not enough room on the phone.'**
  String get cleanNotEnoughRoomOn;

  /// cleanNotEnoughRoomOn as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Not enough room on the computer.'**
  String get cleanNotEnoughRoomOnDesk;

  /// screens/clean_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Kryfo could not open that file.'**
  String get cleanKryfoCouldNotOpen;

  /// screens/clean_screen.dart
  ///
  /// In en, this message translates to:
  /// **'It cleans JPEG, PNG, WebP, HEIC, AVIF, GIF, MP4 and MOV. Nothing was changed.'**
  String get cleanItCleansJpegPng;

  /// screens/clean_screen.dart
  ///
  /// In en, this message translates to:
  /// **'It holds a short video beside the picture, and Kryfo can’t clean that part yet. Turn motion off in your camera, or send a screenshot of it.'**
  String get cleanItHoldsAShort;

  /// screens/clean_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Pictures over 64 MB are not cleaned on the phone. Nothing was changed.'**
  String get cleanPicturesOver64Mb;

  /// cleanPicturesOver64Mb as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Pictures over 64 MB are not cleaned on a computer. Nothing was changed.'**
  String get cleanPicturesOver64MbDesk;

  /// screens/clean_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Kryfo could not read it to the end, so it won’t call it clean. No copy was made.'**
  String get cleanKryfoCouldNotRead;

  /// screens/clean_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Something inside is of a kind it does not know how to remove, so no copy was made.'**
  String get cleanSomethingInsideIsOf;

  /// screens/clean_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Free some space and try again. Nothing was changed.'**
  String get cleanFreeSomeSpaceAnd;

  /// screens/clean_screen.dart
  ///
  /// In en, this message translates to:
  /// **'The app that shared it may have taken it back. Try sharing it again.'**
  String get cleanTheAppThatShared;

  /// cleanTheAppThatShared as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'It may have moved, or another app may hold it. Try picking it again.'**
  String get cleanTheAppThatSharedDesk;

  /// screens/clean_screen.dart
  ///
  /// In en, this message translates to:
  /// **'No app on this phone took the file.'**
  String get cleanNoAppOnThis;

  /// screens/clean_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Could not save it. Check the phone has room.'**
  String get cleanCouldNotSaveIt;

  /// cleanCouldNotSaveIt as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Could not save it. Check the computer has room.'**
  String get cleanCouldNotSaveItDesk;

  /// screens/clean_screen.dart
  ///
  /// In en, this message translates to:
  /// **'The original is gone. The clean copy stays.'**
  String get cleanTheOriginalIsGone;

  /// screens/clean_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Android would not delete it. Remove it from the gallery by hand.'**
  String get cleanAndroidWouldNotDelete;

  /// screens/clean_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Clean copy'**
  String get cleanCleanCopy;

  /// screens/clean_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Share clean copy'**
  String get cleanShareCleanCopy;

  /// screens/clean_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Save to gallery'**
  String get cleanSaveToGallery;

  /// cleanSaveToGallery as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Save clean copy'**
  String get cleanSaveToGalleryDesk;

  /// screens/clean_screen.dart, screens/lock_file_screen.dart, screens/open_locked_screen.dart, screens/photo_knows_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get commonStop;

  /// screens/clean_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Reading the file'**
  String get cleanReadingTheFile;

  /// screens/clean_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Cleaning'**
  String get cleanCleaning;

  /// screens/clean_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{prettySize} of {prettySize2}'**
  String cleanOf(Object prettySize, Object prettySize2);

  /// screens/clean_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Everything stays on this phone.'**
  String get cleanEverythingStaysOnThis;

  /// cleanEverythingStaysOnThis as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Everything stays on this computer.'**
  String get cleanEverythingStaysOnThisDesk;

  /// screens/clean_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Already clean.'**
  String get cleanAlreadyClean;

  /// screens/clean_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Clean.'**
  String get cleanClean;

  /// screens/clean_screen.dart
  ///
  /// In en, this message translates to:
  /// **'There was nothing to find.'**
  String get cleanThereWasNothingTo;

  /// screens/clean_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Nothing left to find.'**
  String get cleanNothingLeftToFind;

  /// screens/clean_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Same video, same quality'**
  String get cleanSameVideoSameQuality;

  /// screens/clean_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Same picture, same quality'**
  String get cleanSamePictureSameQuality;

  /// screens/clean_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Same picture'**
  String get cleanSamePicture;

  /// screens/clean_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{label}, removed'**
  String cleanRemoved(Object label);

  /// screens/clean_screen.dart
  ///
  /// In en, this message translates to:
  /// **'REMOVED'**
  String get cleanRemoved2;

  /// screens/clean_screen.dart
  ///
  /// In en, this message translates to:
  /// **'with the location inside. Anyone who gets that one gets your street.'**
  String get cleanWithTheLocationInside;

  /// screens/clean_screen.dart
  ///
  /// In en, this message translates to:
  /// **'with everything it knew still inside.'**
  String get cleanWithEverythingItKnew;

  /// screens/clean_screen.dart
  ///
  /// In en, this message translates to:
  /// **'ORIGINAL'**
  String get cleanOriginal;

  /// screens/clean_screen.dart
  ///
  /// In en, this message translates to:
  /// **'CLEAN'**
  String get cleanClean2;

  /// screens/clean_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Saved to your gallery.'**
  String get cleanSavedToYourGallery;

  /// cleanSavedToYourGallery as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Saved where you picked.'**
  String get cleanSavedToYourGalleryDesk;

  /// screens/clean_screen.dart
  ///
  /// In en, this message translates to:
  /// **'The original is still there too, {what}'**
  String cleanTheOriginalIsStill(Object what);

  /// screens/clean_screen.dart
  ///
  /// In en, this message translates to:
  /// **'The original is still where it was, {what} Kryfo can’t remove it from here, so delete it in the app it came from.'**
  String cleanTheOriginalIsStillWhereIt(Object what);

  /// screens/clean_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Delete the original'**
  String get cleanDeleteTheOriginal;

  /// screens/clean_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Keep both'**
  String get cleanKeepBoth;

  /// screens/clean_screen.dart, screens/open_locked_screen.dart, screens/photo_knows_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get commonDone;

  /// screens/clean_screen.dart
  ///
  /// In en, this message translates to:
  /// **'ANDROID WILL ASK YOU TO CONFIRM'**
  String get cleanAndroidWillAskYou;

  /// screens/contact_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Your name for them'**
  String get contactYourNameForThem;

  /// screens/contact_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Stays on this phone. They never see it.'**
  String get contactStaysOnThisPhone;

  /// contactStaysOnThisPhone as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Stays on this computer. They never see it.'**
  String get contactStaysOnThisPhoneDesk;

  /// screens/contact_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get contactClear;

  /// screens/contact_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get contactMessage;

  /// screens/contact_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Keys verified'**
  String get contactKeysVerified;

  /// screens/contact_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Verify keys'**
  String get contactVerifyKeys;

  /// screens/contact_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Vouches'**
  String get contactVouches;

  /// screens/contact_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Unmute'**
  String get contactUnmute;

  /// screens/contact_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Mute'**
  String get contactMute;

  /// screens/contact_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Unpin'**
  String get contactUnpin;

  /// screens/contact_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Pin to top'**
  String get contactPinToTop;

  /// screens/contact_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Archive'**
  String get contactArchive;

  /// screens/contact_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Out of the list until they write again'**
  String get contactOutOfTheList;

  /// screens/contact_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Block {name}?'**
  String contactBlock(Object name);

  /// screens/contact_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Their messages stop arriving. They are not told.'**
  String get contactTheirMessagesStopArriving;

  /// screens/contact_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Delete chat'**
  String get contactDeleteChat;

  /// screens/contact_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Messages and contact, gone from this phone'**
  String get contactMessagesAndContactGone;

  /// contactMessagesAndContactGone as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Messages and contact, gone from this computer'**
  String get contactMessagesAndContactGoneDesk;

  /// screens/contact_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Delete this chat?'**
  String get contactDeleteThisChat;

  /// screens/contact_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Every message and the contact, gone from this phone. Nothing is sent to them.'**
  String get contactEveryMessageAndThe;

  /// contactEveryMessageAndThe as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Every message and the contact, gone from this computer. Nothing is sent to them.'**
  String get contactEveryMessageAndTheDesk;

  /// screens/contact_screen.dart, screens/home_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get commonDelete;

  /// screens/contact_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Deleted'**
  String get contactDeleted;

  /// screens/contact_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get contactToday;

  /// screens/contact_screen.dart: how long you have been chatting, in days, in a small stat card (keep it short)
  ///
  /// In en, this message translates to:
  /// **'{count, plural, other{{count}d}}'**
  String contactD(int count);

  /// screens/contact_screen.dart: the same in months
  ///
  /// In en, this message translates to:
  /// **'{count, plural, other{{count}mo}}'**
  String contactMo(int count);

  /// screens/contact_screen.dart: the same in years
  ///
  /// In en, this message translates to:
  /// **'{count, plural, other{{count}y}}'**
  String contactY(int count);

  /// screens/contact_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Verified'**
  String get contactVerified;

  /// screens/contact_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Chatting'**
  String get contactChatting;

  /// screens/contact_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Nothing shared yet'**
  String get contactNothingSharedYet;

  /// screens/contact_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Shared media · {count}'**
  String contactSharedMedia(Object count);

  /// screens/donate_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Bitcoin'**
  String get donateBitcoin;

  /// screens/donate_screen.dart
  ///
  /// In en, this message translates to:
  /// **'₿'**
  String get donateText;

  /// screens/donate_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Badge unlocks'**
  String get donateBadgeUnlocks;

  /// screens/donate_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Monero'**
  String get donateMonero;

  /// screens/donate_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Manual · no badge'**
  String get donateManualNoBadge;

  /// screens/donate_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Solana'**
  String get donateSolana;

  /// screens/donate_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Ethereum'**
  String get donateEthereum;

  /// screens/donate_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Ξ'**
  String get donateText2;

  /// screens/donate_screen.dart. tier is the supporter tier: supporter, patron or guardian (see donateTierSupporter...)
  ///
  /// In en, this message translates to:
  /// **'{tier, select, supporter{Your earlier bitcoin payment was seen · supporter badge unlocked} patron{Your earlier bitcoin payment was seen · patron badge unlocked} guardian{Your earlier bitcoin payment was seen · guardian badge unlocked} other{Your earlier bitcoin payment was seen · supporter badge unlocked}}'**
  String donateYourEarlierBitcoinPayment(String tier);

  /// screens/donate_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get donateSupport;

  /// screens/donate_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Keep Kryfo *independent*'**
  String get donateKeepKryfo;

  /// screens/donate_screen.dart
  ///
  /// In en, this message translates to:
  /// **'No ads, no investors, nothing to sell. It runs on what backers give.'**
  String get donateNoAdsNoInvestors;

  /// screens/donate_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Back it anonymously. Badge opt-in.\n*Every privacy feature is free.*'**
  String get donateBackItAnonymouslyBadge;

  /// screens/donate_screen.dart. the row that links to kryfo.app/audit. never say or imply Kryfo is already audited
  ///
  /// In en, this message translates to:
  /// **'Help fund a security audit'**
  String get donateAuditTitle;

  /// screens/donate_screen.dart. one line under donateAuditTitle. never say or imply Kryfo is already audited
  ///
  /// In en, this message translates to:
  /// **'Donations here count toward an independent audit. The full report will be public.'**
  String get donateAuditLine;

  /// screens/donate_screen.dart. the card choice beside the coins
  ///
  /// In en, this message translates to:
  /// **'Card'**
  String get donateCard;

  /// screens/donate_screen.dart. under the card choice. the amount is picked on the payment page, never name one
  ///
  /// In en, this message translates to:
  /// **'A one-time donation in your browser. You choose the amount.'**
  String get donateCardOneTime;

  /// screens/donate_screen.dart. under the card choice. Marios is a name and stays as it is
  ///
  /// In en, this message translates to:
  /// **'Card payments go to Marios directly until our fiscal host is set up.'**
  String get donateCardMarios;

  /// screens/donate_screen.dart. under the card choice: who sees the name on a card payment
  ///
  /// In en, this message translates to:
  /// **'The payment company sees your name. Crypto is the private way.'**
  String get donateCardSeesName;

  /// screens/donate_screen.dart. the button that opens the card payment page in the browser
  ///
  /// In en, this message translates to:
  /// **'Pay by card'**
  String get donateCardPay;

  /// screens/donate_screen.dart. the card button right under the badge tiers, opens the same card page as donateCardPay
  ///
  /// In en, this message translates to:
  /// **'No bitcoin? Pay by card'**
  String get donateNoBitcoinCard;

  /// screens/donate_screen.dart. under donateNoBitcoinCard: badges come only from bitcoin
  ///
  /// In en, this message translates to:
  /// **'Card donations don\'t unlock a badge.'**
  String get donateCardNoBadge;

  /// screens/donate_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{coinName} address · check it against your wallet'**
  String donateAddressCheckItAgainst(Object coinName);

  /// screens/donate_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Address copied · clears in 60s'**
  String get donateAddressCopiedClearsIn;

  /// screens/donate_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Copy address'**
  String get donateCopyAddress;

  /// screens/donate_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Bitcoin is verified by our own node, so your badge unlocks by itself once the payment lands.'**
  String get donateBitcoinIsVerifiedBy;

  /// screens/donate_screen.dart
  ///
  /// In en, this message translates to:
  /// **'We can\'t verify this chain without asking an outside service about you, so we don\'t. Send it if you like. It won\'t unlock a badge.'**
  String get donateWeCanTVerify;

  /// screens/donate_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Bitcoin badges need Private'**
  String get donateBitcoinBadgesNeedOnion;

  /// screens/donate_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Switch to Private'**
  String get donateSwitchToOnion;

  /// screens/donate_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Pay with bitcoin  →'**
  String get donatePayWithBitcoin;

  /// screens/donate_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Badges start at \$20'**
  String get donateBadgesStartAt20;

  /// screens/donate_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Show the address'**
  String get donateShowTheAddress;

  /// screens/donate_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{amount} in bitcoin'**
  String donateReviewAmount(String amount);

  /// screens/donate_screen.dart
  ///
  /// In en, this message translates to:
  /// **'What the badge gives'**
  String get donateWhatTheBadgeGives;

  /// screens/donate_screen.dart
  ///
  /// In en, this message translates to:
  /// **'A mark by your name. You choose who sees it, if anyone.'**
  String get donateGivesMark;

  /// screens/donate_screen.dart
  ///
  /// In en, this message translates to:
  /// **'A signed receipt kept on this phone. It proves the badge with no account.'**
  String get donateGivesReceipt;

  /// donateGivesReceipt as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'A signed receipt kept on this computer. It proves the badge with no account.'**
  String get donateGivesReceiptDesk;

  /// screens/donate_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Every privacy feature stays free, badge or not.'**
  String get donateGivesFree;

  /// screens/donate_screen.dart
  ///
  /// In en, this message translates to:
  /// **'The address is made when you tap below. It stays yours for an hour, so coming back gives you the same one.'**
  String get donateAddressOnTap;

  /// screens/donate_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Bitcoin is busy right now. Try again later or pay by card.'**
  String get donateBitcoinBusy;

  /// screens/donate_screen.dart
  ///
  /// In en, this message translates to:
  /// **'You can still send bitcoin to the address below. It gives no badge.'**
  String get donateBusyPlainAddress;

  /// screens/donate_screen.dart
  ///
  /// In en, this message translates to:
  /// **'This is the address you opened earlier. If you already sent, wait here.'**
  String get donateSameAddressAgain;

  /// screens/donate_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Reaching the payment service over Tor…'**
  String get donateReachingThePaymentService;

  /// screens/donate_screen.dart
  ///
  /// In en, this message translates to:
  /// **'This can take a minute or two'**
  String get donateThisCanTakeUp;

  /// screens/donate_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{waited}s · this can take a minute or two'**
  String donateSThisCanTake(Object waited);

  /// screens/donate_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Use the address instead'**
  String get donateUseTheAddressInstead;

  /// screens/donate_screen.dart
  ///
  /// In en, this message translates to:
  /// **'The payment service is an onion, and only Private can reach it. Nothing was sent.'**
  String get donateThePaymentServiceIs;

  /// screens/donate_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Tor was slow to reach the payment service. You can donate to the address below, but your badge won\'t unlock automatically. Try again later for the badge.'**
  String get donateTorWasSlowTo;

  /// screens/donate_screen.dart
  ///
  /// In en, this message translates to:
  /// **'The payment service is having trouble right now. You can still donate to the address below, but your badge won\'t unlock automatically. Try again later for the badge.'**
  String get donateThePaymentServiceIsHavingTrouble;

  /// screens/donate_screen.dart, widgets/boot_failed.dart, widgets/room_join.dart
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get commonTryAgain;

  /// screens/donate_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{btc} BTC'**
  String donateBtc(Object btc);

  /// screens/donate_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Send exactly this amount · expires in {fmtLeft}'**
  String donateSendExactlyThisAmount(Object fmtLeft);

  /// screens/donate_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Open wallet'**
  String get donateOpenWallet;

  /// screens/donate_screen.dart
  ///
  /// In en, this message translates to:
  /// **'This screen updates itself the moment your payment is seen.\nKeep it open. Nothing is stored and nothing identifies you.'**
  String get donateThisScreenUpdatesItself;

  /// screens/donate_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Watching the chain for your payment'**
  String get donateWatchingTheChainFor;

  /// screens/donate_screen.dart
  ///
  /// In en, this message translates to:
  /// **'This invoice expired'**
  String get donateThisInvoiceExpired;

  /// screens/donate_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Invoices time out. If you already sent the payment, keep this open: we ask the service again every minute for a while, and the next time you open support. Start a fresh one whenever you like.'**
  String get donateInvoicesTimeOutIf;

  /// screens/donate_screen.dart
  ///
  /// In en, this message translates to:
  /// **'New invoice'**
  String get donateNewInvoice;

  /// screens/donate_screen.dart
  ///
  /// In en, this message translates to:
  /// **'I paid, check again'**
  String get donateIPaidCheckAgain;

  /// screens/donate_screen.dart
  ///
  /// In en, this message translates to:
  /// **'No wallet app here opens bitcoin links. Copy the address instead.'**
  String get donateNoWallet;

  /// screens/donate_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Checking…'**
  String get donateChecking;

  /// screens/donate_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Not seen yet. A payment can take a few minutes to show.'**
  String get donateNotSeenYet;

  /// screens/donate_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Payment confirmed'**
  String get donatePaymentConfirmed;

  /// screens/donate_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Thank you for keeping Kryfo independent.'**
  String get donateThankYouForKeeping;

  /// screens/donate_screen.dart. tier is the supporter tier
  ///
  /// In en, this message translates to:
  /// **'{tier, select, supporter{Verified on-chain. You\'re a supporter now. No one can take that off you.} patron{Verified on-chain. You\'re a patron now. No one can take that off you.} guardian{Verified on-chain. You\'re a guardian now. No one can take that off you.} other{Verified on-chain. You\'re a supporter now. No one can take that off you.}}'**
  String donateVerifiedOnChainYou(String tier);

  /// screens/donate_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{tier, select, supporter{Verified on-chain. Thank you for giving again. You keep your supporter badge.} patron{Verified on-chain. Thank you for giving again. You keep your patron badge.} guardian{Verified on-chain. Thank you for giving again. You keep your guardian badge.} other{Verified on-chain. Thank you for giving again. You keep your supporter badge.}}'**
  String donateVerifiedBadgeStays(String tier);

  /// screens/donate_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Wear my badge'**
  String get donateWearMyBadge;

  /// screens/donate_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Just glad to help'**
  String get donateJustGladToHelp;

  /// screens/notifications_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Always on'**
  String get gettingMessagesAlwaysOn;

  /// screens/notifications_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Most private'**
  String get gettingMessagesMostPrivate;

  /// screens/notifications_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Uses the most battery.\nInstant, and nothing leaves Tor.'**
  String get gettingMessagesMessagesArriveInstantlyNothing;

  /// screens/notifications_screen.dart, screens/onboarding_screen.dart: the always-on card on the Fast route (settingsFast), where messages do not go through Tor
  ///
  /// In en, this message translates to:
  /// **'Uses the most battery.\nInstant on Fast.'**
  String get gettingMessagesArriveInstantlyFast;

  /// screens/notifications_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Check-ins'**
  String get gettingMessagesCheckIns;

  /// screens/notifications_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Lightest'**
  String get gettingMessagesLightest;

  /// screens/notifications_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Kryfo checks every 15 minutes, so messages can be late.\nEasy on battery.'**
  String get gettingMessagesKryfoLooksForMessages;

  /// screens/notifications_screen.dart
  ///
  /// In en, this message translates to:
  /// **'A generic alert, with no sender and no message text'**
  String get gettingMessagesAGenericAlertWith;

  /// screens/notifications_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Shows message text in notifications, even while Kryfo is locked.'**
  String get gettingMessagesShowsMessageTextIn;

  /// screens/notifications_screen.dart
  ///
  /// In en, this message translates to:
  /// **'When the phone sits still, Android spaces check-ins further apart. The line above shows the real last one. While Kryfo is open it stays connected.'**
  String get gettingMessagesWhenThePhoneSits;

  /// screens/group_chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Jump to the newest'**
  String get groupChatJumpToTheNewest;

  /// screens/group_chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get groupChatYou;

  /// screens/group_chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Voice message'**
  String get groupChatVoiceMessage;

  /// screens/group_chat_screen.dart: in the quote above a reply, when the message replied to is a photo with no caption
  ///
  /// In en, this message translates to:
  /// **'Photo'**
  String get groupChatQuotedPhoto;

  /// screens/group_chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Message unavailable'**
  String get groupChatMessageUnavailable;

  /// Toast when the user taps add preview in the group composer and Tor is not running. The page title is fetched over Tor only; on failure no link preview is added. Nothing is sent at this moment, and the message later goes on its normal route. Say only that no link preview is added, never that the message goes without Tor.
  ///
  /// In en, this message translates to:
  /// **'Tor isn\'t connected yet · no link preview'**
  String get groupChatTorIsNotUp;

  /// Toast when the user taps add preview in the group composer and the page cannot be reached over Tor. On failure no link preview is added. Nothing is sent at this moment, and the message later goes on its normal route. Say only that no link preview is added, never that the message goes without Tor.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t reach the page · no link preview'**
  String get groupChatCouldnTReachIt;

  /// Toast when the user taps add preview in the group composer and the page loads over Tor but has no title. No link preview is added. Nothing is sent at this moment, and the message later goes on its normal route. Say only that no link preview is added.
  ///
  /// In en, this message translates to:
  /// **'That page has no title · no link preview'**
  String get groupChatNoTitleCameBack;

  /// Toast when fetching a link preview in the group composer fails for any other reason. No link preview is added. Nothing is sent at this moment, and the message later goes on its normal route.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load a preview'**
  String get groupChatCouldnTFetchIt;

  /// screens/group_chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get groupChatCamera;

  /// screens/group_chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Gallery'**
  String get groupChatGallery;

  /// screens/group_chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Video'**
  String get groupChatVideo;

  /// screens/group_chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Gif from phone'**
  String get groupChatGifFromPhone;

  /// groupChatGifFromPhone as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Gif from computer'**
  String get groupChatGifFromPhoneDesk;

  /// screens/group_chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Could not read that file'**
  String get groupChatCouldNotReadThat;

  /// screens/group_chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Gif too big · 8 mb max'**
  String get groupChatGifTooBig8;

  /// screens/group_chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Could not clean that gif'**
  String get groupChatCouldNotCleanThat;

  /// screens/group_chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Could not clean that video'**
  String get groupChatCouldNotCleanThatVideo;

  /// screens/group_chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get groupChatToday;

  /// screens/group_chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get groupChatYesterday;

  /// screens/group_chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get groupChatYou2;

  /// screens/group_chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{This chat has {count} pin already} other{This chat has {count} pins already}}'**
  String groupChatThisChatHasPins(int count);

  /// screens/group_chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Unpin this message?'**
  String get groupChatUnpinThisMessage;

  /// screens/group_chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Pin this message?'**
  String get groupChatPinThisMessage;

  /// screens/group_chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'It leaves the pinned list for everyone here.'**
  String get groupChatItLeavesThePinned;

  /// screens/group_chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'It goes under the pin at the top of the chat, for everyone here.'**
  String get groupChatItGoesUnderThe;

  /// screens/group_chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Unpin'**
  String get groupChatUnpin;

  /// screens/group_chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Pin it'**
  String get groupChatPinIt;

  /// screens/group_chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get groupChatNotNow;

  /// screens/group_chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get groupChatSaved;

  /// screens/group_chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Removed from saved'**
  String get groupChatRemovedFromSaved;

  /// screens/group_chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Forward to'**
  String get groupChatForwardTo;

  /// screens/group_chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'No contacts to forward to'**
  String get groupChatNoContactsToForward;

  /// screens/group_chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Edit message'**
  String get groupChatEditMessage;

  /// screens/group_chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Unsend message'**
  String get groupChatUnsendMessage;

  /// screens/group_chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Deleted for everyone.'**
  String get groupChatItDisappearsWithNo;

  /// screens/group_chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Unsend'**
  String get groupChatUnsend;

  /// screens/group_chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'This room and everything in it disappears in {expiryWords}'**
  String groupChatThisRoomAndEverything(Object expiryWords);

  /// screens/group_chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Timed messages · burn after {fmtBurn}'**
  String groupChatGhostModeOnBurns(Object fmtBurn);

  /// screens/group_chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Group created. Say hi.'**
  String get groupChatGroupCreatedSayHi;

  /// screens/group_chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'No messages yet.'**
  String get groupChatNoMessagesYet;

  /// screens/group_chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Everyone here reads what you write.'**
  String get groupChatEveryoneHereReads;

  /// screens/group_chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Nobody is here yet.'**
  String get groupChatNobodyHereYet;

  /// screens/group_chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Share the room link. Whoever joins reads what is written from then on.'**
  String get groupChatShareTheRoomLink;

  /// screens/group_chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Nobody else is here to read it.'**
  String get groupChatNobodyToReadIt;

  /// screens/group_chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'This message can\'t be shown'**
  String get groupChatThisMessageCanT;

  /// screens/group_chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{s}s'**
  String groupChatS(Object s);

  /// screens/group_chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{s}m'**
  String groupChatM(Object s);

  /// screens/group_chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{s}h'**
  String groupChatH(Object s);

  /// screens/group_chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{s}d'**
  String groupChatD(Object s);

  /// screens/group_chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{count, plural, other{{time} · {count} here}}'**
  String groupChatHere(int count, Object time);

  /// screens/group_chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} member} other{{count} members}}'**
  String groupChatMembers(int count);

  /// screens/group_chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Search this chat'**
  String get groupChatSearchThisChat;

  /// screens/group_chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Replying to {name}'**
  String groupChatReplyingTo(Object name);

  /// screens/group_chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Replying to you'**
  String get groupChatReplyingToYou;

  /// screens/group_chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Open the camera'**
  String get groupChatOpenTheCamera;

  /// screens/group_chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get groupChatMessage;

  /// screens/group_chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Supporter'**
  String get groupChatSupporter;

  /// screens/group_chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Edited'**
  String get groupChatEdited;

  /// screens/group_chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'! Tap to retry'**
  String get groupChatTapToRetry;

  /// widgets/file_reach.dart
  ///
  /// In en, this message translates to:
  /// **'{have, plural, =0{Sent · on its way} one{Sent · {have} of {count} has it} other{Sent · {have} of {count} have it}}'**
  String groupChatFileReach(int have, int count);

  /// widgets/file_reach.dart
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Sent · {count} didn\'t get it} other{Sent · {count} didn\'t get it}}'**
  String groupChatFileGaveUp(int count);

  /// screens/group_chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Reply'**
  String get groupChatReply;

  /// screens/group_chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Pin'**
  String get groupChatPin;

  /// screens/group_chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Unsave'**
  String get groupChatUnsave;

  /// screens/group_chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Forward'**
  String get groupChatForward;

  /// screens/group_info_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Group'**
  String get groupInfoGroup;

  /// screens/group_info_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Rename group'**
  String get groupInfoRenameGroup;

  /// screens/group_info_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get groupInfoRename;

  /// screens/group_info_screen.dart
  ///
  /// In en, this message translates to:
  /// **'No contacts to add'**
  String get groupInfoNoContactsToAdd;

  /// screens/group_info_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Could not add'**
  String get groupInfoCouldNotAdd;

  /// screens/group_info_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Remove {haloId}?'**
  String groupInfoRemove(Object haloId);

  /// screens/group_info_screen.dart
  ///
  /// In en, this message translates to:
  /// **'They will stop receiving messages from this group.'**
  String get groupInfoTheyWillStopReceiving;

  /// screens/group_info_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Reset link'**
  String get groupInfoResetLink;

  /// screens/group_info_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Reset the room link?'**
  String get groupInfoResetTheRoomLink;

  /// screens/group_info_screen.dart
  ///
  /// In en, this message translates to:
  /// **'The old link stops working. People in the room stay and get the new link.'**
  String get groupInfoResetLinkLine;

  /// screens/group_info_screen.dart
  ///
  /// In en, this message translates to:
  /// **'They can join again with the room link. Reset the link to keep them out. People still in the room get the new one.'**
  String get groupInfoRemoveRoomLine;

  /// screens/group_info_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Remove and reset link'**
  String get groupInfoRemoveAndResetLink;

  /// screens/group_info_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Could not reset the link'**
  String get groupInfoCouldNotResetLink;

  /// screens/room_link_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'New link. The old one no longer works.'**
  String get roomLinkNewLinkTheOld;

  /// app/groups.dart
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{A group holds up to {count} person} other{A group holds up to {count} people}}'**
  String appGroupHoldsUpTo(int count);

  /// screens/group_info_screen.dart, screens/pins_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get commonRemove;

  /// screens/group_info_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Clear chat?'**
  String get groupInfoClearChat;

  /// screens/group_info_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Every message here is erased from this phone. This only clears your copy, other members keep theirs.'**
  String get groupInfoEveryMessageHereIs;

  /// groupInfoEveryMessageHereIs as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Every message here is erased from this computer. This only clears your copy, other members keep theirs.'**
  String get groupInfoEveryMessageHereIsDesk;

  /// screens/group_info_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get groupInfoClear;

  /// screens/group_info_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Chat cleared'**
  String get groupInfoChatCleared;

  /// screens/group_info_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Leave room?'**
  String get groupInfoLeaveRoom;

  /// screens/group_info_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Leave group?'**
  String get groupInfoLeaveGroup;

  /// screens/group_info_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Everything in it is wiped from this phone now, and the key you used here is gone for good.'**
  String get groupInfoEverythingInItIs;

  /// groupInfoEverythingInItIs as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Everything in it is wiped from this computer now, and the key you used here is gone for good.'**
  String get groupInfoEverythingInItIsDesk;

  /// screens/group_chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'You were removed from {name}'**
  String groupChatYouWereRemovedFrom(Object name);

  /// screens/group_info_screen.dart
  ///
  /// In en, this message translates to:
  /// **'You will stop receiving its messages, and everything in it is wiped from this phone.'**
  String get groupInfoLeaveGroupLine;

  /// groupInfoLeaveGroupLine as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'You will stop receiving its messages, and everything in it is wiped from this computer.'**
  String get groupInfoLeaveGroupLineDesk;

  /// screens/group_info_screen.dart
  ///
  /// In en, this message translates to:
  /// **'You will stop receiving its messages, and everything in it is wiped from this phone. You are its admin, so once you leave no one can change who is in it or rename it.'**
  String get groupInfoLeaveGroupAdmin;

  /// groupInfoLeaveGroupAdmin as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'You will stop receiving its messages, and everything in it is wiped from this computer. You are its admin, so once you leave no one can change who is in it or rename it.'**
  String get groupInfoLeaveGroupAdminDesk;

  /// screens/group_info_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Everything in it is wiped from this phone now, and the key you used here is gone for good. You made this room, so its link stops letting anyone in.'**
  String get groupInfoLeaveRoomMaker;

  /// groupInfoLeaveRoomMaker as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Everything in it is wiped from this computer now, and the key you used here is gone for good. You made this room, so its link stops letting anyone in.'**
  String get groupInfoLeaveRoomMakerDesk;

  /// screens/group_info_screen.dart, widgets/room_join.dart
  ///
  /// In en, this message translates to:
  /// **'Leave'**
  String get groupInfoLeave;

  /// screens/group_info_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Group info'**
  String get groupInfoGroupInfo;

  /// screens/group_info_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} member} other{{count} members}}'**
  String groupInfo1Member(int count);

  /// screens/group_info_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Admin'**
  String get groupInfoAdmin;

  /// screens/group_info_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Members'**
  String get groupInfoMembers2;

  /// screens/group_info_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Invite'**
  String get groupInfoInvite;

  /// screens/group_info_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get commonAdd;

  /// screens/group_info_screen.dart
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get groupInfoYou;

  /// screens/group_info_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Remove from group'**
  String get groupInfoRemoveFromGroup;

  /// screens/group_info_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Wallpaper'**
  String get groupInfoWallpaper;

  /// screens/group_info_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Shared media'**
  String get groupInfoSharedMedia;

  /// screens/group_info_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Leave room'**
  String get groupInfoLeaveRoom2;

  /// screens/group_info_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Leave group'**
  String get groupInfoLeaveGroup2;

  /// screens/group_info_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Add members'**
  String get groupInfoAddMembers;

  /// screens/group_info_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Add {pickedLength}'**
  String groupInfoAdd(Object pickedLength);

  /// screens/handle_screen.dart
  ///
  /// In en, this message translates to:
  /// **'You are @{h}'**
  String handleYouAre(Object h);

  /// screens/handle_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Public handle'**
  String get handlePublicHandle;

  /// screens/handle_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Optional. Your three words keep working either way.'**
  String get handleOptionalYourThreeWords;

  /// screens/handle_screen.dart
  ///
  /// In en, this message translates to:
  /// **'name'**
  String get handleHintName;

  /// screens/handle_screen.dart
  ///
  /// In en, this message translates to:
  /// **'A line about you · optional'**
  String get handleALineAboutYou;

  /// screens/handle_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Claiming…'**
  String get handleClaiming;

  /// screens/handle_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Claim this handle'**
  String get handleClaimThisHandle;

  /// screens/handle_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Anyone with this link can start a private chat with you. It carries your invite and nothing else.'**
  String get handleAnyoneWithThisLink;

  /// screens/handle_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Link copied'**
  String get handleLinkCopied;

  /// screens/handle_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Remove my @name'**
  String get handleDeleteThisHandle;

  /// screens/handle_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Remove @{handle}?'**
  String handleDeleteTitle(Object handle);

  /// screens/handle_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Kryfo stops sending it. Your contacts see the name they gave you, or your three words, once their phone checks.'**
  String get handleDeleteLine;

  /// screens/handle_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Remove my @name'**
  String get handleDeleteYes;

  /// screens/handle_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Removing…'**
  String get handleDeleting;

  /// screens/handle_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Checking…'**
  String get handleChecking;

  /// screens/handle_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Available'**
  String get handleAvailable;

  /// screens/handle_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Already taken'**
  String get handleAlreadyTaken;

  /// screens/handle_screen.dart: under the handle field when the typed name cannot be a handle
  ///
  /// In en, this message translates to:
  /// **'5 to 20 characters: a-z, 0-9 or _'**
  String get handleNameRule;

  /// screens/handle_screen.dart
  ///
  /// In en, this message translates to:
  /// **'What a handle does'**
  String get handleWhatAHandleDoes;

  /// screens/handle_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Anyone who knows it can ask to message you. The page holds your invite and the line you wrote, nothing else, and keeps no record of who reads it. You can delete it whenever you like.'**
  String get handleAnyoneWhoKnowsIt;

  /// screens/handle_screen.dart
  ///
  /// In en, this message translates to:
  /// **'@{handle} is not yours on this phone'**
  String handleIsNotYoursOn(Object handle);

  /// handleIsNotYoursOn as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'@{handle} is not yours on this computer'**
  String handleIsNotYoursOnDesk(Object handle);

  /// screens/handle_screen.dart
  ///
  /// In en, this message translates to:
  /// **'The registry holds it under a different key, most likely an identity this phone had before a restore. People who add @{handle} are not reaching you. It cannot be released or updated from here. Pick another name.'**
  String handleTheRegistryHoldsIt(Object handle);

  /// handleTheRegistryHoldsIt as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'The registry holds it under a different key, most likely an identity this computer had before a restore. People who add @{handle} are not reaching you. It cannot be released or updated from here. Pick another name.'**
  String handleTheRegistryHoldsItDesk(Object handle);

  /// screens/handle_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Forget it on this phone'**
  String get handleForgetItOnThis;

  /// handleForgetItOnThis as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Forget it on this computer'**
  String get handleForgetItOnThisDesk;

  /// screens/home_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Add a contact'**
  String get homeAddAContact;

  /// screens/home_screen.dart, screens/profile_screen.dart, screens/settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get commonSettings;

  /// screens/home_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Your Kryfo'**
  String get homeYourKryfo;

  /// screens/home_screen.dart: the first line of the date at the top of home, the weekday. the second line is the day and month.
  ///
  /// In en, this message translates to:
  /// **'{weekday},'**
  String homeDateWeekday(Object weekday);

  /// screens/home_screen.dart
  ///
  /// In en, this message translates to:
  /// **'an hour'**
  String get homeAnHour;

  /// screens/home_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} hour} other{{count} hours}}'**
  String homeHours(int count);

  /// screens/home_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} minute} other{{count} minutes}}'**
  String homeMinutes(int count);

  /// screens/home_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Kryfo is offline'**
  String get homeKryfoIsOffline;

  /// screens/home_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Tor has not been able to connect for {howLong}. Nothing can arrive or leave until it does.'**
  String homeTorHasNotBeen(Object howLong);

  /// screens/home_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Reconnecting'**
  String get homeReconnecting;

  /// screens/home_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Reconnect'**
  String get homeReconnect;

  /// screens/home_screen.dart
  ///
  /// In en, this message translates to:
  /// **'What is wrong'**
  String get homeWhatIsWrong;

  /// screens/home_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Kryfo will check in every 15 minutes'**
  String get homeKryfoWillCheckIn;

  /// screens/home_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Your phone keeps stopping Kryfo'**
  String get homeYourPhoneKeepsStopping;

  /// screens/home_screen.dart
  ///
  /// In en, this message translates to:
  /// **'It has closed Kryfo three times today, so messages were late or waited. Check-ins survive that: Kryfo wakes every 15 minutes instead of staying connected.'**
  String get homeItHasClosedKryfo;

  /// screens/home_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Switch to check-ins'**
  String get homeSwitchToCheckIns;

  /// screens/home_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get homeNotNow;

  /// screens/home_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Notifications are off'**
  String get homeNotificationsAreOff;

  /// screens/home_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Android is blocking them, so nothing reaches you while Kryfo is closed. Messages still arrive when you open it.'**
  String get homeAndroidIsBlockingThem;

  /// screens/home_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open it. Look for Kryfo in phone settings'**
  String get homeCouldnTOpenIt;

  /// screens/home_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Turn them on'**
  String get homeTurnThemOn;

  /// screens/home_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Leave them off'**
  String get homeLeaveThemOff;

  /// screens/home_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Keep waiting'**
  String get homeKeepWaiting;

  /// screens/home_screen.dart: automatic bridges on a first run, nothing through yet
  ///
  /// In en, this message translates to:
  /// **'Still connecting? Connect once through a VPN, or paste bridges.'**
  String get homeFirstRunBridgeHint;

  /// screens/home_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Offline'**
  String get homeOffline;

  /// screens/home_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Waiting'**
  String get homeWaiting;

  /// screens/home_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Nothing waiting to send'**
  String get homeNothingWaitingToSend;

  /// screens/home_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{count, plural, other{{count} waiting · sends when you\'re back}}'**
  String homeWaitingSendsWhenYou(int count);

  /// screens/home_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Your chats will appear here'**
  String get homeNoKryfosYet;

  /// screens/home_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Scan their code, send them a link, or type the @name they gave you.'**
  String get homeScanTheirCodeSend;

  /// homeScanTheirCodeSend as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Send them a link, or type the @name they gave you.'**
  String get homeScanTheirCodeSendDesk;

  /// screens/home_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Add someone'**
  String get homeAddSomeone;

  /// screens/home_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Archived'**
  String get homeArchived;

  /// screens/home_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} chat} other{{count} chats}}'**
  String home1Chat(int count);

  /// screens/home_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Groups'**
  String get homeGroups;

  /// screens/home_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Room'**
  String get homeRoom;

  /// screens/home_screen.dart
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get homeNew;

  /// screens/home_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{expiredRoomName} · room expired'**
  String homeRoomExpired(Object expiredRoomName);

  /// screens/home_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Mentioned you'**
  String get homeMentionedYou;

  /// screens/home_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} member} other{{count} members}}'**
  String homeMembers(int count);

  /// screens/home_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Supporter'**
  String get homeSupporter;

  /// screens/home_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Unmute'**
  String get homeUnmute;

  /// screens/home_screen.dart: in the long-press sheet of a chat row
  ///
  /// In en, this message translates to:
  /// **'Mute'**
  String get homeMute;

  /// screens/home_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Archive'**
  String get homeArchive;

  /// screens/home_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Delete chat'**
  String get homeDeleteChat;

  /// screens/home_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Messages and contact, gone from this phone'**
  String get homeMessagesAndContactGone;

  /// homeMessagesAndContactGone as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Messages and contact, gone from this computer'**
  String get homeMessagesAndContactGoneDesk;

  /// screens/home_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Delete this chat?'**
  String get homeDeleteThisChat;

  /// screens/home_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Every message with {c} goes, and they stop being a contact. It only clears this phone. Their copy stays with them. If they message again it lands in requests.'**
  String homeEveryMessageWithGoes(Object c);

  /// homeEveryMessageWithGoes as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Every message with {c} goes, and they stop being a contact. It only clears this computer. Their copy stays with them. If they message again it lands in requests.'**
  String homeEveryMessageWithGoesDesk(Object c);

  /// screens/home_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Queued'**
  String get homeQueued;

  /// screens/home_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Blocked'**
  String get homeBlocked;

  /// screens/home_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Room invite'**
  String get homeRoomInvite;

  /// screens/home_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Now'**
  String get homeNow;

  /// screens/home_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{inMinutes}m'**
  String homeM(Object inMinutes);

  /// screens/home_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{inHours}h'**
  String homeH(Object inHours);

  /// screens/home_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get homeYesterday;

  /// screens/home_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{inDays}d'**
  String homeD(Object inDays);

  /// screens/home_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Note to self'**
  String get homeNoteToSelf;

  /// screens/home_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Only on this phone'**
  String get homeOnlyOnThisPhone;

  /// homeOnlyOnThisPhone as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Only on this computer'**
  String get homeOnlyOnThisPhoneDesk;

  /// screens/home_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get homeSaved;

  /// screens/home_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Kept from every chat'**
  String get homeKeptFromEveryChat;

  /// screens/home_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Requests'**
  String get homeRequests;

  /// screens/home_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} person wants to reach you} other{{count} people want to reach you}}'**
  String home1PersonWantsTo(int count);

  /// screens/introduce_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'{b} got it, but {c} could not be reached'**
  String introduceGotItButCould(Object b, Object c);

  /// screens/introduce_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'{c} got it, but {b} could not be reached'**
  String introduceGotItButCouldNotBe(Object c, Object b);

  /// screens/introduce_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'{b} and {c} now have each other\'s card'**
  String introduceIntroduced(Object b, Object c);

  /// screens/introduce_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'Could not reach either of them. Try again later'**
  String get introduceCouldNotReachEither;

  /// screens/introduce_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'Introduce {peerName} to...'**
  String introduceIntroduceTo(Object peerName);

  /// screens/introduce_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'Both of them get the other\'s card. Neither sees your name for the other.'**
  String get introduceBothOfThemGet;

  /// screens/introduce_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'No one else to introduce yet. Add another contact first.'**
  String get introduceNoOneElseTo;

  /// screens/introduce_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'A note, like \"my cousin\" (optional)'**
  String get introduceANoteLikeMy;

  /// screens/introduce_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'{max, plural, one{{left} of {max} introduction left this week} other{{left} of {max} introductions left this week}}'**
  String introduceOfIntroductionsLeftThis(int max, int left);

  /// screens/introduce_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'No introductions left. Next one frees up {refillPhrase}'**
  String introduceNoIntroductionsLeftNext(Object refillPhrase);

  /// screens/introduce_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'Introduce'**
  String get introduceIntroduce;

  /// screens/key_verification_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Safety number'**
  String get keyVerificationSafetyNumber;

  /// screens/key_verification_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Their security code changed while this was open. This is the new number: compare it again.'**
  String get keyVerificationNewNumber;

  /// screens/key_verification_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Their security code just changed. Compare the new number.'**
  String get keyVerificationKeyMoved;

  /// screens/key_verification_screen.dart
  ///
  /// In en, this message translates to:
  /// **'No key from {peerName} yet. Their number shows here once they have written to you.'**
  String keyVerificationNoKeyYet(Object peerName);

  /// screens/key_verification_screen.dart
  ///
  /// In en, this message translates to:
  /// **'With {peerName}'**
  String keyVerificationWith(Object peerName);

  /// screens/key_verification_screen.dart: under the safety number. the whole number has to be compared, not its first groups
  ///
  /// In en, this message translates to:
  /// **'Compare all 12 groups with {peerName}, in person or on a call you trust. If every group matches, no one is in between and your messages are for the two of you alone.'**
  String keyVerificationCompareAll(Object peerName);

  /// screens/key_verification_screen.dart: under the compare line. the number may also be compared as text, sent outside Kryfo
  ///
  /// In en, this message translates to:
  /// **'Comparing in writing works too: send it through a channel other than Kryfo, such as email or another messenger.'**
  String get keyVerificationOtherChannel;

  /// screens/key_verification_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Verified'**
  String get keyVerificationVerified;

  /// screens/key_verification_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Mark as verified'**
  String get keyVerificationMarkAsVerified;

  /// screens/lock_file_screen.dart
  ///
  /// In en, this message translates to:
  /// **'That password does not open it.'**
  String get lockFileThatPasswordDoesNot;

  /// screens/lock_file_screen.dart
  ///
  /// In en, this message translates to:
  /// **'This file is damaged.'**
  String get lockFileThisFileIsDamaged;

  /// screens/lock_file_screen.dart
  ///
  /// In en, this message translates to:
  /// **'This file was locked to a key, not a password.'**
  String get lockFileThisFileWasLocked;

  /// screens/lock_file_screen.dart
  ///
  /// In en, this message translates to:
  /// **'This is not a locked file.'**
  String get lockFileThisIsNotA;

  /// screens/lock_file_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Not enough free memory right now.'**
  String get lockFileNotEnoughFreeMemory;

  /// screens/lock_file_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Stopped.'**
  String get lockFileStopped;

  /// screens/lock_file_screen.dart
  ///
  /// In en, this message translates to:
  /// **'It needs a password.'**
  String get lockFileItNeedsAPassword;

  /// screens/lock_file_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Kryfo could not read or write the file.'**
  String get lockFileKryfoCouldNotRead;

  /// screens/lock_file_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Check capitals and spaces. Nobody can reset it.'**
  String get lockFileCheckCapitalsAndSpaces;

  /// screens/lock_file_screen.dart
  ///
  /// In en, this message translates to:
  /// **'It may have been cut short on the way. Ask for it to be sent again. Nothing was saved.'**
  String get lockFileItMayHaveBeen;

  /// screens/lock_file_screen.dart
  ///
  /// In en, this message translates to:
  /// **'It opens with the key file of the person it was made for, in the age tool on a computer. Kryfo opens the password kind.'**
  String get lockFileItOpensWithThe;

  /// screens/lock_file_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Kryfo opens files locked with age. Those usually end in .age.'**
  String get lockFileKryfoOpensFilesLocked;

  /// screens/lock_file_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Close a few apps and try again. The password check needs a few hundred megabytes for a moment.'**
  String get lockFileCloseAFewApps;

  /// screens/lock_file_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Nothing was saved.'**
  String get lockFileNothingWasSaved;

  /// screens/lock_file_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Type one, or let Kryfo suggest four words.'**
  String get lockFileTypeOneOrLet;

  /// screens/lock_file_screen.dart
  ///
  /// In en, this message translates to:
  /// **'The app that holds it may have taken it back. Pick it again.'**
  String get lockFileTheAppThatHolds;

  /// screens/lock_file_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Hide password'**
  String get lockFileHidePassword;

  /// screens/lock_file_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Show password'**
  String get lockFileShowPassword;

  /// screens/lock_file_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Change file'**
  String get lockFileChangeFile;

  /// screens/lock_file_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get lockFileChange;

  /// screens/lock_file_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{prettySize} of {prettySize2}'**
  String lockFileOf(Object prettySize, Object prettySize2);

  /// screens/lock_file_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Everything stays on this phone.'**
  String get lockFileEverythingStaysOnThis;

  /// lockFileEverythingStaysOnThis as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Everything stays on this computer.'**
  String get lockFileEverythingStaysOnThisDesk;

  /// screens/lock_file_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Could not make one. Type your own.'**
  String get lockFileCouldNotMakeOne;

  /// screens/lock_file_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Write it down before you lock the file'**
  String get lockFileWriteItDownBefore;

  /// screens/lock_file_screen.dart
  ///
  /// In en, this message translates to:
  /// **'No app on this phone took the file.'**
  String get lockFileNoAppOnThis;

  /// toast when tapping a link in a message and no app on the phone takes it
  ///
  /// In en, this message translates to:
  /// **'No app on this phone opens this link.'**
  String get linkNoAppOpens;

  /// linkNoAppOpens as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'No app on this computer opens this link.'**
  String get linkNoAppOpensDesk;

  /// widgets/place_stub.dart: title of a shared map location that carries no name
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get placeStubLocation;

  /// screens/lock_file_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get lockFileSaved;

  /// screens/lock_file_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Could not save it there. Try another folder.'**
  String get lockFileCouldNotSaveIt;

  /// screens/lock_file_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Locked'**
  String get lockFileLocked;

  /// screens/lock_file_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Lock a file'**
  String get lockFileLockAFile;

  /// screens/lock_file_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Mixing the password'**
  String get lockFileMixingThePassword;

  /// screens/lock_file_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Locking'**
  String get lockFileLocking;

  /// screens/lock_file_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Save to Files'**
  String get lockFileSaveToFiles;

  /// lockFileSaveToFiles as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Save file'**
  String get lockFileSaveToFilesDesk;

  /// screens/lock_file_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Lock file'**
  String get lockFileLockFile;

  /// screens/lock_file_screen.dart
  ///
  /// In en, this message translates to:
  /// **'One password.'**
  String get lockFileOnePassword;

  /// screens/lock_file_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Nothing else opens it.'**
  String get lockFileNothingElseOpensIt;

  /// screens/lock_file_screen.dart
  ///
  /// In en, this message translates to:
  /// **'File'**
  String get lockFileFile;

  /// screens/lock_file_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{prettySize} · from Files'**
  String lockFileFromFiles(Object prettySize);

  /// screens/lock_file_screen.dart
  ///
  /// In en, this message translates to:
  /// **'From Files'**
  String get lockFileFromFiles2;

  /// screens/lock_file_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get lockFilePassword;

  /// screens/lock_file_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Suggest four words'**
  String get lockFileSuggestFourWords;

  /// screens/lock_file_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Type it again'**
  String get lockFileTypeItAgain;

  /// screens/lock_file_screen.dart
  ///
  /// In en, this message translates to:
  /// **'The two do not match yet.'**
  String get lockFileTheTwoDoNot;

  /// screens/lock_file_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Hide the file name'**
  String get lockFileHideTheFileName;

  /// screens/lock_file_screen.dart: name is the file name, which stays english: locked file.age
  ///
  /// In en, this message translates to:
  /// **'It will be called “{name}”. Tell them what kind of file it is.'**
  String lockFileItWillBeCalled(Object name);

  /// screens/lock_file_screen.dart
  ///
  /// In en, this message translates to:
  /// **'The name alone can say what is inside.'**
  String get lockFileTheNameAloneCan;

  /// screens/lock_file_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Anyone with the password can open it, in Kryfo or on any computer with the free tool age. Forget it and the file is gone for good. Nobody can reset it.'**
  String get lockFileAnyoneWithThePassword;

  /// screens/lock_file_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Locked.'**
  String get lockFileLocked2;

  /// screens/lock_file_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Only the password opens it.'**
  String get lockFileOnlyThePasswordOpens;

  /// screens/lock_file_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{prettySize} · safe to email or put on a USB stick'**
  String lockFileSafeToEmailOr(Object prettySize);

  /// screens/lock_file_screen.dart
  ///
  /// In en, this message translates to:
  /// **'No Kryfo on the other side? On a computer:'**
  String get lockFileNoKryfoOnThe;

  /// screens/lock_file_screen.dart
  ///
  /// In en, this message translates to:
  /// **'It asks for the password. age is free at age-encryption.org'**
  String get lockFileItAsksForThe;

  /// screens/lock_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Too many tries · {lockState}s'**
  String lockTooManyTriesS(Object lockState);

  /// screens/lock_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Not it'**
  String get lockNotIt;

  /// screens/lock_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Your PIN'**
  String get lockYourPin;

  /// screens/lock_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Use fingerprint'**
  String get lockUseFingerprint;

  /// screens/lock_setup_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Unlock with fingerprint?'**
  String get lockSetupUnlockWithFingerprint;

  /// screens/lock_setup_screen.dart
  ///
  /// In en, this message translates to:
  /// **'The PIN still works whenever you want it. This is just faster.'**
  String get lockSetupThePinStillWorks;

  /// screens/lock_setup_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Use fingerprint'**
  String get lockSetupUseFingerprint;

  /// the fingerprint offer after a PIN is set: the button while fingerprint unlock is being turned on
  ///
  /// In en, this message translates to:
  /// **'Turning on…'**
  String get lockSetupTurningOn;

  /// screens/lock_setup_screen.dart
  ///
  /// In en, this message translates to:
  /// **'PIN only'**
  String get lockSetupPinOnly;

  /// screens/lock_setup_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Once more'**
  String get lockSetupOnceMore;

  /// screens/lock_setup_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Set a PIN'**
  String get lockSetupSetAPin;

  /// screens/lock_setup_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Those were different. From the top.'**
  String get lockSetupThoseWereDifferentFrom;

  /// screens/lock_setup_screen.dart
  ///
  /// In en, this message translates to:
  /// **'The same digits again'**
  String get lockSetupTheSameFourDigits;

  /// screens/lock_setup_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Four digits or more, anything you will remember'**
  String get lockSetupFourDigitsAnythingYou;

  /// screens/modes_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Fast'**
  String get modesFast;

  /// toast when a mode could not be saved and nothing changed
  ///
  /// In en, this message translates to:
  /// **'The mode didn\'t change. Try again.'**
  String get modesNotChanged;

  /// the pill on a mode card while the app moves onto it
  ///
  /// In en, this message translates to:
  /// **'Switching…'**
  String get modesSwitching;

  /// screens/modes_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Speed'**
  String get modesSpeed;

  /// screens/modes_screen.dart
  ///
  /// In en, this message translates to:
  /// **'& privacy'**
  String get modesPrivacy;

  /// screens/moved_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Wipe Kryfo from this phone?'**
  String get movedWipeThisPhone;

  /// movedWipeThisPhone as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Wipe Kryfo from this computer?'**
  String get movedWipeThisPhoneDesk;

  /// screens/moved_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Everything Kryfo holds here goes: the messages, the contacts, the keys. The other device keeps all of it. This cannot be undone.'**
  String get movedEverythingKryfoHoldsHere;

  /// screens/moved_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Wipe it'**
  String get movedWipeIt;

  /// screens/moved_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Not moving after all?'**
  String get movedNotMovingAfterAll;

  /// screens/moved_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Only do this if the backup was never imported anywhere. If it was, two devices now hold one identity, and messages will start going missing on both.'**
  String get movedOnlyDoThisIf;

  /// screens/moved_screen.dart
  ///
  /// In en, this message translates to:
  /// **'I\'m staying here'**
  String get movedIMStayingHere;

  /// screens/moved_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Staying here'**
  String get movedStayingHere;

  /// screens/moved_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Kryfo will close now. Tap the icon to reopen as {myId}.'**
  String movedKryfoWillCloseNow(Object myId);

  /// movedKryfoWillCloseNow as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Kryfo will close now. Start it again to open as {myId}.'**
  String movedKryfoWillCloseNowDesk(Object myId);

  /// screens/moved_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Reopen Kryfo'**
  String get movedReopenKryfo;

  /// screens/moved_screen.dart
  ///
  /// In en, this message translates to:
  /// **'This Kryfo has moved'**
  String get movedThisKryfoHasMoved;

  /// screens/moved_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{myId} is now on another device. This phone can still show what was here, but nothing new will arrive on it, and anything you send from here won\'t reach anyone.'**
  String movedIsNowOnAnother(Object myId);

  /// movedIsNowOnAnother as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'{myId} is now on another device. This computer can still show what was here, but nothing new will arrive on it, and anything you send from here won\'t reach anyone.'**
  String movedIsNowOnAnotherDesk(Object myId);

  /// screens/moved_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Keep it to read'**
  String get movedKeepItToRead;

  /// screens/moved_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Wipe Kryfo from this phone'**
  String get movedWipeThisPhone2;

  /// movedWipeThisPhone2 as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Wipe Kryfo from this computer'**
  String get movedWipeThisPhone2Desk;

  /// screens/moved_screen.dart
  ///
  /// In en, this message translates to:
  /// **'I\'m not moving after all'**
  String get movedIMNotMoving;

  /// screens/my_kryfo_screen.dart
  ///
  /// In en, this message translates to:
  /// **'A handle is 3 to 20 letters, digits or _'**
  String get myKryfoAHandleIs3;

  /// screens/my_kryfo_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Invite copied · clears in 60s'**
  String get myKryfoInviteCopiedClearsIn;

  /// screens/my_kryfo_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Add me on Kryfo'**
  String get myKryfoAddMeOnKryfo2;

  /// screens/my_kryfo_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Add someone'**
  String get myKryfoAddSomeone;

  /// screens/my_kryfo_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Kryfo doesn\'t scan your contacts, that\'s the point.'**
  String get myKryfoKryfoDoesnTScan;

  /// screens/my_kryfo_screen.dart
  ///
  /// In en, this message translates to:
  /// **'If this link ends up somewhere you did not mean, reset it in settings. Everyone who has it needs a new one then.'**
  String get myKryfoIfThisLinkEnds;

  /// screens/my_kryfo_screen.dart: title of the first row on the Add someone screen: unfolds your own QR code for the other person to scan
  ///
  /// In en, this message translates to:
  /// **'Show a QR code'**
  String get myKryfoWayQr;

  /// screens/my_kryfo_screen.dart: hint under "Show a QR code" on the Add someone screen: this way suits two people in the same place
  ///
  /// In en, this message translates to:
  /// **'Best when you\'re together'**
  String get myKryfoWayQrLine;

  /// screens/my_kryfo_screen.dart: title of a row on the Add someone screen: make an eight digit code and read it aloud to the other person
  ///
  /// In en, this message translates to:
  /// **'Read out a code'**
  String get myKryfoWayCode;

  /// screens/my_kryfo_screen.dart: hint under "Read out a code" on the Add someone screen: the code has eight digits and lasts ten minutes
  ///
  /// In en, this message translates to:
  /// **'Eight digits, ten minutes'**
  String get myKryfoWayCodeLine;

  /// screens/my_kryfo_screen.dart: title of a row on the Add someone screen: send your invite link
  ///
  /// In en, this message translates to:
  /// **'Send a link'**
  String get myKryfoWayLink;

  /// screens/my_kryfo_screen.dart: hint under "Send a link" on the Add someone screen: the link can go through any messaging app
  ///
  /// In en, this message translates to:
  /// **'In any messenger'**
  String get myKryfoWayLinkLine;

  /// screens/my_kryfo_screen.dart: title of a row on the Add someone screen: a shared friend introduces the two of you
  ///
  /// In en, this message translates to:
  /// **'Get introduced'**
  String get myKryfoWayIntro;

  /// screens/my_kryfo_screen.dart: hint under "Get introduced" on the Add someone screen
  ///
  /// In en, this message translates to:
  /// **'A friend you both know'**
  String get myKryfoWayIntroLine;

  /// screens/my_kryfo_screen.dart: title of a row on the Add someone screen: type the public @name of the other person
  ///
  /// In en, this message translates to:
  /// **'Type their @name'**
  String get myKryfoWayName;

  /// screens/my_kryfo_screen.dart: hint under "Type their @name" on the Add someone screen: it works only when the other person claimed a public name
  ///
  /// In en, this message translates to:
  /// **'Works if they claimed one'**
  String get myKryfoWayNameLine;

  /// screens/my_kryfo_screen.dart: button in the "Read out a code" row of the Add someone screen: makes the eight digit code
  ///
  /// In en, this message translates to:
  /// **'Make a code'**
  String get myKryfoMakeACode;

  /// screens/my_kryfo_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Already share a friend on Kryfo? They can introduce you both from their chat, and you skip the request.'**
  String get myKryfoAlreadyShareAFriend;

  /// screens/my_kryfo_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Handle copied'**
  String get myKryfoHandleCopied;

  /// screens/my_kryfo_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Point your phones at each other. Nothing goes through a server.'**
  String get myKryfoPointYourPhonesAt;

  /// myKryfoPointYourPhonesAt as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'They scan this code with their phone. Nothing goes through a server.'**
  String get myKryfoPointYourPhonesAtDesk;

  /// screens/my_kryfo_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Scan theirs instead'**
  String get myKryfoScanTheirsInstead;

  /// screens/my_kryfo_screen.dart
  ///
  /// In en, this message translates to:
  /// **'They read you a code'**
  String get myKryfoTheyReadYouA;

  /// screens/my_kryfo_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Your link appears once you are connected'**
  String get myKryfoYourLinkAppearsOnce;

  /// screens/my_kryfo_screen.dart
  ///
  /// In en, this message translates to:
  /// **'The link carries your three words, your address and the keys to start a chat. It works until you reset it in settings.'**
  String get myKryfoTheLinkCarriesYour;

  /// screens/my_kryfo_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Send the link'**
  String get myKryfoSendTheLink;

  /// screens/my_kryfo_screen.dart
  ///
  /// In en, this message translates to:
  /// **'As a card'**
  String get myKryfoAsACard;

  /// screens/my_kryfo_screen.dart
  ///
  /// In en, this message translates to:
  /// **'An image with the qr'**
  String get myKryfoAnImageWithThe;

  /// screens/my_kryfo_screen.dart
  ///
  /// In en, this message translates to:
  /// **'As a file'**
  String get myKryfoAsAFile;

  /// screens/my_kryfo_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Contact file'**
  String get myKryfoContactFile;

  /// screens/my_kryfo_screen.dart
  ///
  /// In en, this message translates to:
  /// **'The lookup sends that one name and nothing about you. Your first message to them still arrives as a request.'**
  String get myKryfoTheLookupAsksFor;

  /// screens/my_kryfo_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Looking…'**
  String get myKryfoLooking;

  /// screens/my_kryfo_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Find them'**
  String get myKryfoFindThem;

  /// screens/my_kryfo_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Your address appears once you are connected'**
  String get myKryfoYourAddressAppearsOnce;

  /// screens/my_kryfo_screen.dart
  ///
  /// In en, this message translates to:
  /// **'A public @name'**
  String get myKryfoAPublicHandle;

  /// screens/my_kryfo_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Put it in a bio. Anyone who knows it can find you.'**
  String get myKryfoPutItInA;

  /// screens/my_kryfo_screen.dart
  ///
  /// In en, this message translates to:
  /// **'A name people can find you by. Off until you claim one.'**
  String get myKryfoANamePeopleCan;

  /// screens/new_group_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Could not create'**
  String get newGroupCouldNotCreate;

  /// screens/new_group_screen.dart
  ///
  /// In en, this message translates to:
  /// **'New group'**
  String get newGroupNewGroup;

  /// screens/new_group_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Creating…'**
  String get newGroupCreating;

  /// screens/new_group_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get newGroupCreate;

  /// screens/new_group_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Group name'**
  String get newGroupGroupName;

  /// screens/new_group_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Members'**
  String get newGroupMembers;

  /// screens/new_group_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Pick at least one'**
  String get newGroupPickAtLeastOne;

  /// screens/new_group_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{count, plural, other{{count} selected}}'**
  String newGroupSelected(int count);

  /// screens/new_group_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Add at least one contact first before creating a group.'**
  String get newGroupAddAtLeastOne;

  /// screens/new_group_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Groups are made with your contacts'**
  String get newGroupNeedsContacts;

  /// screens/new_group_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Add someone first. A room needs no contacts: anyone with its link can join.'**
  String get newGroupAddSomeoneFirst;

  /// screens/notes_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Delete this note?'**
  String get notesDeleteThisNote;

  /// screens/notes_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Hold a note to copy or delete it.'**
  String get notesHoldHint;

  /// screens/notes_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Notes menu'**
  String get notesMenu;

  /// screens/notes_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Delete all notes'**
  String get notesDeleteAll;

  /// screens/notes_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Delete all notes?'**
  String get notesDeleteAllTitle;

  /// screens/notes_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Every note on this phone goes, for good.'**
  String get notesDeleteAllLine;

  /// notesDeleteAllLine as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Every note on this computer goes, for good.'**
  String get notesDeleteAllLineDesk;

  /// screens/notes_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Delete all'**
  String get notesDeleteAllYes;

  /// screens/notes_screen.dart
  ///
  /// In en, this message translates to:
  /// **'This week'**
  String get notesThisWeek;

  /// screens/notes_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Show more'**
  String get notesShowMore;

  /// screens/notes_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Show less'**
  String get notesShowLess;

  /// screens/notes_screen.dart
  ///
  /// In en, this message translates to:
  /// **'It is gone from this phone for good.'**
  String get notesGoneFromThisPhone;

  /// notesGoneFromThisPhone as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'It is gone from this computer for good.'**
  String get notesGoneFromThisPhoneDesk;

  /// screens/notes_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Note to self'**
  String get notesNoteToSelf;

  /// screens/notes_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Only on this phone'**
  String get notesOnlyOnThisPhone;

  /// notesOnlyOnThisPhone as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Only on this computer'**
  String get notesOnlyOnThisPhoneDesk;

  /// screens/notes_screen.dart
  ///
  /// In en, this message translates to:
  /// **'A quiet place'**
  String get notesAQuietPlace;

  /// screens/notes_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Jot anything down. It stays on this phone and never leaves.'**
  String get notesJotAnythingDownIt;

  /// notesJotAnythingDownIt as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Jot anything down. It stays on this computer and never leaves.'**
  String get notesJotAnythingDownItDesk;

  /// screens/notes_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Jot something down…'**
  String get notesJotSomethingDown;

  /// screens/notes_screen.dart and notes_export_screen.dart. the notes menu row and the export page's title
  ///
  /// In en, this message translates to:
  /// **'Export notes'**
  String get notesExportNotes;

  /// screens/notes_export_screen.dart. the button that makes the file
  ///
  /// In en, this message translates to:
  /// **'Export'**
  String get notesExport;

  /// screens/notes_export_screen.dart. the button while the file is made
  ///
  /// In en, this message translates to:
  /// **'Exporting…'**
  String get notesExportWorking;

  /// screens/notes_export_screen.dart. how many notes go into the file, oldest at the top
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{One note, oldest first.} other{{count} notes, oldest first.}}'**
  String notesExportCount(int count);

  /// screens/notes_export_screen.dart. after the count, when some notes have a photo or a voice note
  ///
  /// In en, this message translates to:
  /// **'Photos and voice notes go in a zip with them.'**
  String get notesExportZip;

  /// screens/notes_export_screen.dart. format choice
  ///
  /// In en, this message translates to:
  /// **'Plain text'**
  String get notesExportText;

  /// screens/notes_export_screen.dart. under the plain text choice
  ///
  /// In en, this message translates to:
  /// **'A .txt file that opens anywhere'**
  String get notesExportTextLine;

  /// screens/notes_export_screen.dart. format choice, the name of the format
  ///
  /// In en, this message translates to:
  /// **'Markdown'**
  String get notesExportMarkdown;

  /// screens/notes_export_screen.dart. under the markdown choice
  ///
  /// In en, this message translates to:
  /// **'A .md file with headings, for note apps'**
  String get notesExportMarkdownLine;

  /// screens/notes_export_screen.dart. the switch, on by default
  ///
  /// In en, this message translates to:
  /// **'Lock with a passphrase'**
  String get notesExportLock;

  /// screens/notes_export_screen.dart. under the switch. Tools is the tab, Open a locked file the tool in it, age the free desktop tool
  ///
  /// In en, this message translates to:
  /// **'Open it in Tools with “Open a locked file”, or with age on a computer'**
  String get notesExportLockLine;

  /// screens/notes_export_screen.dart. asked when the passphrase switch is turned off
  ///
  /// In en, this message translates to:
  /// **'Export without a passphrase?'**
  String get notesExportPlainTitle;

  /// screens/notes_export_screen.dart. the plain warning for a file without a passphrase
  ///
  /// In en, this message translates to:
  /// **'Anyone who gets this file can read it.'**
  String get notesExportPlainLine;

  /// screens/notes_export_screen.dart. turns the passphrase off
  ///
  /// In en, this message translates to:
  /// **'Export without one'**
  String get notesExportPlainYes;

  /// screens/notes_export_screen.dart. keeps the passphrase on
  ///
  /// In en, this message translates to:
  /// **'Keep the passphrase'**
  String get notesExportKeepLock;

  /// screens/notes_export_screen.dart. the save window was left or failed, the file waits to try again
  ///
  /// In en, this message translates to:
  /// **'The notes weren\'t saved. The file is still here.'**
  String get notesExportNotSaved;

  /// screens/notes_export_screen.dart. a lock stopped the export or cleared the made file
  ///
  /// In en, this message translates to:
  /// **'The file was cleared when Kryfo locked. Export again to make a new one.'**
  String get notesExportGone;

  /// screens/notes_export_screen.dart. a plain export holds an app installer, which is never shared: it can only be saved
  ///
  /// In en, this message translates to:
  /// **'This export holds an app installer, so it can\'t be shared. Save it to your phone instead.'**
  String get notesExportHoldsInstaller;

  /// notesExportHoldsInstaller as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'This export holds an app installer, so it can\'t be shared. Save it to this computer instead.'**
  String get notesExportHoldsInstallerDesk;

  /// screens/notes_export_screen.dart. toast
  ///
  /// In en, this message translates to:
  /// **'Notes saved'**
  String get notesExportSaved;

  /// screens/notes_export_screen.dart. toast. the placeholder is a folder path like Download, or the app that holds it
  ///
  /// In en, this message translates to:
  /// **'Notes saved in {place}'**
  String notesExportSavedIn(String place);

  /// screens/notes_export_screen.dart. toast
  ///
  /// In en, this message translates to:
  /// **'Notes saved, but Kryfo couldn\'t check the copy'**
  String get notesExportSavedUnchecked;

  /// screens/notes_export_screen.dart. the file could not be made
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t export the notes. Nothing was saved.'**
  String get notesExportFailed;

  /// screens/notes_export_screen.dart. the photos and voice notes are more than one zip can hold
  ///
  /// In en, this message translates to:
  /// **'Too large to export. The photos and voice notes come to 4 GB or more.'**
  String get notesExportTooLarge;

  /// screens/notes_export_screen.dart. subject line when the file is shared
  ///
  /// In en, this message translates to:
  /// **'Kryfo notes'**
  String get notesExportSubject;

  /// screens/onboarding_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Private by default'**
  String get onboardingPrivateByDefault;

  /// screens/onboarding_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Private messaging,\n*without the catch*.'**
  String get onboardingPrivateMessaging;

  /// screens/onboarding_screen.dart
  ///
  /// In en, this message translates to:
  /// **'*Your name is three words.*\nNo phone, no email, no address book.'**
  String get onboardingYourNameIsThree;

  /// screens/onboarding_screen.dart
  ///
  /// In en, this message translates to:
  /// **'*Nobody gets in unless you let them.*\nWithout a public @name, nobody can look you up.\nStrangers can only knock.'**
  String get onboardingNobodyGetsInUnless;

  /// screens/onboarding_screen.dart
  ///
  /// In en, this message translates to:
  /// **'*The first connection takes a minute.*\nKryfo builds a private route first. Then it\'s quick.'**
  String get onboardingTheFirstConnectionTakes;

  /// screens/onboarding_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Begin'**
  String get onboardingBegin;

  /// screens/onboarding_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Have a backup? Restore →'**
  String get onboardingHaveABackupRestore;

  /// screens/onboarding_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Kryfo is open source'**
  String get onboardingKryfoIsOpenSource;

  /// screens/onboarding_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Your name'**
  String get onboardingYourKryfoId;

  /// screens/onboarding_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Made from a key only this phone holds.\n*No one else has these words.*'**
  String get onboardingGeneratedFromAKey;

  /// onboardingGeneratedFromAKey as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Made from a key only this computer holds.\n*No one else has these words.*'**
  String get onboardingGeneratedFromAKeyDesk;

  /// screens/onboarding_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Try another'**
  String get onboardingTryAnother;

  /// screens/onboarding_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Use this name →'**
  String get onboardingUseThisName;

  /// screens/onboarding_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Three words. *Yours alone.*'**
  String get onboardingThreeWords;

  /// screens/onboarding_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Continue →'**
  String get onboardingContinue;

  /// screens/onboarding_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Kryfo builds a private route before it sends anything. While you are offline, messages wait and arrive when you are back.'**
  String get onboardingKryfoBuildsAPrivateRouteBefore;

  /// screens/onboarding_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Your identity lives on this phone.\nBack it up in Settings when you\'re ready.'**
  String get onboardingYourIdentityLivesOn;

  /// onboardingYourIdentityLivesOn as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Your identity lives on this computer.\nBack it up in Settings when you\'re ready.'**
  String get onboardingYourIdentityLivesOnDesk;

  /// screens/onboarding_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Silent, at the bottom of the shade'**
  String get onboardingSilentAndAtThe;

  /// screens/onboarding_screen.dart
  ///
  /// In en, this message translates to:
  /// **'It never buzzes.\nTurn it off and messages wait until you open Kryfo.'**
  String get onboardingItNeverBuzzesTurn;

  /// screens/onboarding_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Got it →'**
  String get onboardingGotIt;

  /// screens/onboarding_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Every way to add someone'**
  String get onboardingEveryWayToAdd;

  /// screens/onboarding_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Show your code, share a link, or type their @name.'**
  String get onboardingShowYourCodeSend;

  /// screens/onboarding_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Scan theirs'**
  String get onboardingScanTheirs;

  /// screens/onboarding_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Point the camera at their code'**
  String get onboardingPointTheCameraAt;

  /// screens/onboarding_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Not now · add people later'**
  String get onboardingNotNowAddPeople;

  /// screens/open_locked_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Opened'**
  String get openLockedOpened;

  /// screens/open_locked_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Open a locked file'**
  String get openLockedOpenALockedFile;

  /// screens/open_locked_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Checking the password'**
  String get openLockedCheckingThePassword;

  /// screens/open_locked_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Opening'**
  String get openLockedOpening;

  /// screens/open_locked_screen.dart
  ///
  /// In en, this message translates to:
  /// **'File'**
  String get openLockedFile;

  /// screens/open_locked_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Open file'**
  String get openLockedOpenFile;

  /// screens/open_locked_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Type the password.'**
  String get openLockedTypeThePassword;

  /// screens/open_locked_screen.dart
  ///
  /// In en, this message translates to:
  /// **'It opens on this phone.'**
  String get openLockedItOpensOnThis;

  /// openLockedItOpensOnThis as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'It opens on this computer.'**
  String get openLockedItOpensOnThisDesk;

  /// screens/open_locked_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Locked file'**
  String get openLockedLockedFile;

  /// screens/open_locked_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{prettySize} · from Files'**
  String openLockedFromFiles(Object prettySize);

  /// screens/open_locked_screen.dart
  ///
  /// In en, this message translates to:
  /// **'From Files'**
  String get openLockedFromFiles2;

  /// screens/open_locked_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get openLockedPassword;

  /// screens/open_locked_screen.dart
  ///
  /// In en, this message translates to:
  /// **'The password is checked first. Only then does Kryfo ask where to put the opened file, and it goes straight there.'**
  String get openLockedThePasswordIsChecked;

  /// screens/open_locked_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Opened.'**
  String get openLockedOpened2;

  /// screens/open_locked_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Saved where you chose.'**
  String get openLockedSavedWhereYouChose;

  /// screens/pair_code_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Pairing code'**
  String get pairCodePairingCode;

  /// screens/pair_code_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Show a code'**
  String get pairCodeShowACode;

  /// screens/pair_code_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Enter one'**
  String get pairCodeEnterOne;

  /// screens/pair_code_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Looking…'**
  String get pairCodeLooking;

  /// screens/pair_code_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Nothing there yet · trying again'**
  String get pairCodeNothingThereYetTrying;

  /// screens/pair_code_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Nothing at that code. It may have burned, or they have not shared it yet.'**
  String get pairCodeNothingAtThatCode;

  /// widgets/pair_join.dart, widgets/pair_code_panel.dart: no relay answered the lookup or took the share, so nothing is known about the code
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t reach the relays. Try again in a moment.'**
  String get pairCodeUnreached;

  /// widgets/pair_join.dart, widgets/pair_code_panel.dart: sharing or looking up a pairing code failed for another reason
  ///
  /// In en, this message translates to:
  /// **'That didn\'t work. Try again.'**
  String get pairCodeFailed;

  /// screens/pair_code_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Add them'**
  String get pairCodeAddThem;

  /// widgets/pair_join.dart: the label over the key number on both pair-code screens: 20 digits made from the key the chat will use
  ///
  /// In en, this message translates to:
  /// **'Key number'**
  String get pairCodeKeyNumber;

  /// widgets/pair_join.dart: status line after Not them
  ///
  /// In en, this message translates to:
  /// **'Not added. Ask them for a new code.'**
  String get pairCodeNotAdded;

  /// pair code join field: what was typed is not eight digits
  ///
  /// In en, this message translates to:
  /// **'Eight digits'**
  String get pairCodeEightDigits;

  /// pair code join screen, above the field
  ///
  /// In en, this message translates to:
  /// **'Type the eight digits they read out.'**
  String get pairCodeTypeTheEightDigits;

  /// pair code join: six digits were typed, the code of a Kryfo before 0.6, which cannot pair with this one
  ///
  /// In en, this message translates to:
  /// **'That code is from an older Kryfo. Both phones need Kryfo 0.6 or newer.'**
  String get pairCodeOldCode;

  /// pairCodeOldCode as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'That code is from an older Kryfo. Both devices need Kryfo 0.6 or newer.'**
  String get pairCodeOldCodeDesk;

  /// pair code screens, a small line under the code or the field: a pair code works only between two phones on Kryfo 0.6 or newer
  ///
  /// In en, this message translates to:
  /// **'Both phones need Kryfo 0.6 or newer.'**
  String get pairCodeBothNeed06;

  /// pairCodeBothNeed06 as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Both devices need Kryfo 0.6 or newer.'**
  String get pairCodeBothNeed06Desk;

  /// pair code join: the code was found and answered, waiting for the other side to confirm it
  ///
  /// In en, this message translates to:
  /// **'Waiting for them…'**
  String get pairCodeWaitingForThem;

  /// pair code join: waited a while for the other side; a wrong code shows a warning on their screen
  ///
  /// In en, this message translates to:
  /// **'Still waiting. If their screen says a wrong code was typed, check the digits together.'**
  String get pairCodeStillWaiting;

  /// pair code join: the other side never confirmed the code (a wrong code, or they left the screen)
  ///
  /// In en, this message translates to:
  /// **'No answer came. Check the code with them and type it again.'**
  String get pairCodeUnanswered;

  /// pair code join: this code was used for three tries, the limit; the other side has to make a new one
  ///
  /// In en, this message translates to:
  /// **'This code was tried three times. Ask them for a new one.'**
  String get pairCodeTooManyTries;

  /// pair code join: the code's ten minutes are over
  ///
  /// In en, this message translates to:
  /// **'That code ran out. Ask them for a new one.'**
  String get pairCodeRanOut;

  /// pair code, both sides: the code matched on both phones and the other person's name shows above; nothing is added until Add is tapped
  ///
  /// In en, this message translates to:
  /// **'The code matched. Add each other?'**
  String get pairCodeMatched;

  /// pair code, both sides: under Add, the name shown is not who they expected; nothing is added
  ///
  /// In en, this message translates to:
  /// **'Not them'**
  String get pairCodeNotThem;

  /// pair code share screen, above the button
  ///
  /// In en, this message translates to:
  /// **'Read eight digits out loud and you add each other. Nothing else needs to change hands.'**
  String get pairCodePanelReadEightDigitsOut;

  /// pair code share button, under the qr on the invite page and on the pairing screen
  ///
  /// In en, this message translates to:
  /// **'Or make a code to read out'**
  String get pairCodePanelOrMakeACode;

  /// pair code share screen, under the code
  ///
  /// In en, this message translates to:
  /// **'They open Kryfo, tap add, choose pairing code and type these eight digits. Make a new one for the next person.'**
  String get pairCodePanelTheyOpenKryfoEight;

  /// pair code share screen: the other phone typed a wrong code (one of three tries)
  ///
  /// In en, this message translates to:
  /// **'A wrong code was typed. Read it out again, slowly.'**
  String get pairCodePanelWrongTyped;

  /// pair code share screen: a wrong code was typed three times, the code no longer works
  ///
  /// In en, this message translates to:
  /// **'A wrong code was typed three times, so this one stopped. Make a new one.'**
  String get pairCodePanelThreeWrong;

  /// pair code share screen: the person tapped Not them; nothing was added
  ///
  /// In en, this message translates to:
  /// **'Not added. Make a new code when they\'re ready.'**
  String get pairCodePanelNotAdded;

  /// screens/panic_setup_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Those were different. From the top.'**
  String get panicSetupThoseWereDifferentFrom;

  /// screens/panic_setup_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Once more'**
  String get panicSetupOnceMore;

  /// screens/panic_setup_screen.dart
  ///
  /// In en, this message translates to:
  /// **'The same digits again'**
  String get panicSetupTheSameFourDigits;

  /// screens/photo_knows_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Everything inside'**
  String get photoKnowsEverythingInside;

  /// screens/photo_knows_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Video'**
  String get photoKnowsVideo;

  /// screens/photo_knows_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Photo'**
  String get photoKnowsPhoto;

  /// screens/photo_knows_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Video cleaner'**
  String get photoKnowsVideoCleaner;

  /// screens/photo_knows_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Photo cleaner'**
  String get photoKnowsPhotoCleaner;

  /// screens/photo_knows_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Remove all of it'**
  String get photoKnowsRemoveAllOfIt;

  /// screens/photo_knows_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Keep it as it is'**
  String get photoKnowsKeepItAsIt;

  /// screens/photo_knows_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Reading the file'**
  String get photoKnowsReadingTheFile;

  /// screens/photo_knows_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{prettySize} of {prettySize2}'**
  String photoKnowsOf(Object prettySize, Object prettySize2);

  /// screens/photo_knows_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Everything stays on this phone.'**
  String get photoKnowsEverythingStaysOnThis;

  /// photoKnowsEverythingStaysOnThis as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Everything stays on this computer.'**
  String get photoKnowsEverythingStaysOnThisDesk;

  /// screens/photo_knows_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Map with a pin. {place}'**
  String photoKnowsMapWithAPin(Object place);

  /// screens/photo_knows_screen.dart
  ///
  /// In en, this message translates to:
  /// **'DRAWN OFFLINE'**
  String get photoKnowsDrawnOffline;

  /// screens/photo_knows_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{title}. Show everything'**
  String photoKnowsShowEverything(Object title);

  /// screens/pins_screen.dart
  ///
  /// In en, this message translates to:
  /// **'App lock'**
  String get pinsAppLock;

  /// screens/pins_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Your PIN'**
  String get pinsYourPin;

  /// screens/pins_screen.dart, screens/settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'On'**
  String get commonOn;

  /// screens/pins_screen.dart, screens/settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get commonOff;

  /// screens/pins_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Opens Kryfo. Asked for when it comes to the front.'**
  String get pinsOpensKryfoFourDigits;

  /// screens/pins_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Change PIN'**
  String get pinsChangePin;

  /// screens/pins_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Set a PIN'**
  String get pinsSetAPin;

  /// screens/pins_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Turn off'**
  String get pinsTurnOff;

  /// screens/pins_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Turn off the app lock?'**
  String get pinsTurnOffTheApp;

  /// screens/pins_screen.dart
  ///
  /// In en, this message translates to:
  /// **'The PIN goes, and the wipe PIN and any hidden chats with it. Anyone holding your phone opens Kryfo as you.'**
  String get pinsThePinGoesAnd;

  /// pinsThePinGoesAnd as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'The PIN goes, and the wipe PIN and any hidden chats with it. Anyone at your computer opens Kryfo as you.'**
  String get pinsThePinGoesAndDesk;

  /// screens/pins_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Unlock with fingerprint'**
  String get pinsUnlockWithFingerprint;

  /// screens/pins_screen.dart: under the fingerprint switch, which stays off in the everyday app while a decoy PIN is set
  ///
  /// In en, this message translates to:
  /// **'Off while a decoy PIN is set: a finger opens only the decoy.'**
  String get pinsFingerOpensDecoy;

  /// screens/pins_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Wipe PIN'**
  String get pinsWipePin;

  /// screens/pins_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Needs a PIN first'**
  String get pinsNeedsAPinFirst;

  /// screens/pins_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Set'**
  String get pinsSet;

  /// screens/pins_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Change wipe PIN'**
  String get pinsChangeWipePin;

  /// screens/pins_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get pinsRemove;

  /// screens/pins_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Remove the wipe PIN?'**
  String get pinsRemoveTheWipePin;

  /// screens/pins_screen.dart
  ///
  /// In en, this message translates to:
  /// **'The lock screen keeps your PIN. The wipe PIN stops doing anything.'**
  String get pinsTheLockScreenKeeps;

  /// screens/profile_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{what} copied'**
  String profileCopied(Object what);

  /// screens/profile_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profileProfile;

  /// screens/profile_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Your name'**
  String get profileKryfoId;

  /// screens/profile_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Onion address'**
  String get profileOnionAddress;

  /// screens/profile_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Supporter badge'**
  String get profileSupporterBadge;

  /// screens/profile_screen.dart. tier is the supporter tier
  ///
  /// In en, this message translates to:
  /// **'{tier, select, supporter{You are a supporter. Thank you.} patron{You are a patron. Thank you.} guardian{You are a guardian. Thank you.} other{You are a supporter. Thank you.}}'**
  String profileYouAreAThank(String tier);

  /// screens/profile_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Show my badge'**
  String get profileShowMyBadge;

  /// screens/profile_screen.dart
  ///
  /// In en, this message translates to:
  /// **'On my own screens'**
  String get profileOnMyOwnScreens;

  /// screens/profile_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Let contacts see it'**
  String get profileLetContactsSeeIt;

  /// screens/profile_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Off by default'**
  String get profileOffByDefault;

  /// screens/profile_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Share & connect'**
  String get profileShareConnect;

  /// screens/profile_screen.dart
  ///
  /// In en, this message translates to:
  /// **'My Kryfo code'**
  String get profileMyKryfoCode;

  /// screens/profile_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Add contact'**
  String get profileAddContact;

  /// screens/profile_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Give again'**
  String get profileGiveAgain;

  /// screens/profile_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Support Kryfo'**
  String get profileSupportKryfo;

  /// screens/profile_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Kryfo runs on what people give'**
  String get profileKryfoRunsOnWhat;

  /// screens/profile_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Keep Kryfo independent'**
  String get profileKeepKryfoIndependent;

  /// screens/qr_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Link'**
  String get qrLink;

  /// screens/qr_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Your link as typed · no tracking redirect'**
  String get qrYourLinkAsTyped;

  /// screens/qr_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Text'**
  String get qrText;

  /// screens/qr_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Stays in the code · no server holds it'**
  String get qrStaysInTheCode;

  /// screens/qr_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi'**
  String get qrWiFi;

  /// screens/qr_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Made on this phone · no website saw the password'**
  String get qrMadeOnThisPhone;

  /// qrMadeOnThisPhone as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Made on this computer · no website saw the password'**
  String get qrMadeOnThisPhoneDesk;

  /// screens/qr_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Network name'**
  String get qrNetworkName;

  /// screens/qr_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get qrPassword;

  /// screens/qr_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Contact'**
  String get qrContact;

  /// screens/qr_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Only what you type · nothing from your contacts'**
  String get qrOnlyWhatYouType;

  /// screens/qr_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get qrName;

  /// screens/qr_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get qrPhone;

  /// screens/qr_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get qrEmail;

  /// screens/qr_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Opens their mail app · nothing sent from here'**
  String get qrOpensTheirMailApp;

  /// screens/qr_screen.dart
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get qrTo;

  /// screens/qr_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Subject'**
  String get qrSubject;

  /// screens/qr_screen.dart
  ///
  /// In en, this message translates to:
  /// **'A number · nothing else'**
  String get qrANumberNothingElse;

  /// screens/qr_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Number'**
  String get qrNumber;

  /// screens/qr_screen.dart
  ///
  /// In en, this message translates to:
  /// **'SMS'**
  String get qrSms;

  /// screens/qr_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Opens their messages app · nothing sent from here'**
  String get qrOpensTheirMessagesApp;

  /// screens/qr_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get qrMessage;

  /// screens/qr_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get qrLocation;

  /// screens/qr_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Coordinates only · no map service asked'**
  String get qrCoordinatesOnlyNoMap;

  /// screens/qr_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Latitude'**
  String get qrLatitude;

  /// screens/qr_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Longitude'**
  String get qrLongitude;

  /// screens/qr_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Bitcoin'**
  String get qrBitcoin;

  /// screens/qr_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Address and amount · no payment site in between'**
  String get qrAddressAndAmountNo;

  /// screens/qr_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get qrAddress;

  /// screens/qr_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Amount in BTC'**
  String get qrAmountInBtc;

  /// screens/qr_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Ink'**
  String get qrInk;

  /// screens/qr_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Amber'**
  String get qrAmber;

  /// screens/qr_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Violet'**
  String get qrViolet;

  /// screens/qr_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Could not draw the image.'**
  String get qrCouldNotDrawThe;

  /// screens/qr_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Saved to your gallery'**
  String get qrSavedToYourGallery;

  /// screens/qr_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Could not save it. Check the phone has room.'**
  String get qrCouldNotSaveIt;

  /// qrCouldNotSaveIt as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Could not save it. Check the computer has room.'**
  String get qrCouldNotSaveItDesk;

  /// screens/qr_screen.dart
  ///
  /// In en, this message translates to:
  /// **'No app on this phone took the image.'**
  String get qrNoAppOnThis;

  /// screens/qr_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Too much for one code. Make it shorter.'**
  String get qrTooMuchForOne;

  /// screens/qr_screen.dart
  ///
  /// In en, this message translates to:
  /// **'This is a lot for one code. Older cameras may not read it.'**
  String get qrThisIsALot;

  /// screens/qr_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Private QR code'**
  String get qrPrivateQrCode;

  /// screens/qr_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Colour'**
  String get qrColour;

  /// screens/qr_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Copied. It leaves the clipboard in a minute'**
  String get qrCopiedItLeavesThe;

  /// screens/qr_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Security'**
  String get qrSecurity;

  /// screens/qr_screen.dart
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get qrNone;

  /// screens/qr_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Save image'**
  String get qrSaveImage;

  /// screens/qr_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{name} colour'**
  String qrColour2(Object name);

  /// screens/qr_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Type below and the\ncode draws itself'**
  String get qrTypeBelowAndThe;

  /// screens/qr_screen.dart
  ///
  /// In en, this message translates to:
  /// **'QR code'**
  String get qrQrCode;

  /// screens/qr_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Hide password'**
  String get qrHidePassword;

  /// screens/qr_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Show password'**
  String get qrShowPassword;

  /// screens/qr_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Copy password'**
  String get qrCopyPassword;

  /// screens/requests_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Sent an attachment'**
  String get requestsSentAnAttachment;

  /// screens/requests_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Wants to connect'**
  String get requestsWantsToConnect;

  /// screens/requests_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Accepted'**
  String get requestsAccepted;

  /// screens/requests_screen.dart, screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Declined. Their new messages won\'t be kept.'**
  String get requestsDeclinedNotKept;

  /// screens/requests_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Block {id}?'**
  String requestsBlock(Object id);

  /// screens/requests_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Nothing more from them reaches you. Their request and its messages go.'**
  String get requestsNothingMoreFromThem;

  /// screens/requests_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Requests'**
  String get requestsRequests;

  /// screens/requests_screen.dart
  ///
  /// In en, this message translates to:
  /// **'No requests'**
  String get requestsNoRequests;

  /// screens/requests_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Messages from people you have not added show up here first.'**
  String get requestsMessagesFromPeopleYou;

  /// screens/requests_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get commonAccept;

  /// screens/requests_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Decline'**
  String get requestsDecline;

  /// screens/restore_screen.dart
  ///
  /// In en, this message translates to:
  /// **'That file is not a Kryfo backup'**
  String get restoreThatFileIsNot;

  /// screens/restore_screen.dart
  ///
  /// In en, this message translates to:
  /// **'This file is damaged and cannot be read'**
  String get restoreThisFileIsDamaged;

  /// screens/restore_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Type the passphrase the file was made with'**
  String get restoreTypeThePassphraseThe;

  /// screens/restore_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Replace the account on this phone?'**
  String get restoreReplaceTheAccountOn;

  /// restoreReplaceTheAccountOn as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Replace the account on this computer?'**
  String get restoreReplaceTheAccountOnDesk;

  /// screens/restore_screen.dart
  ///
  /// In en, this message translates to:
  /// **'What is here now, its identity, contacts and messages, goes. The file takes its place. This cannot be undone.'**
  String get restoreWhatIsHereNow;

  /// screens/restore_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Replace it'**
  String get restoreReplaceIt;

  /// screens/restore_screen.dart
  ///
  /// In en, this message translates to:
  /// **'@{mine} could not be released'**
  String restoreCouldNotBeReleased(Object mine);

  /// screens/restore_screen.dart
  ///
  /// In en, this message translates to:
  /// **'The registry did not answer. If you go on, @{mine} stays pointed at the identity this phone is about to lose. Anyone who adds it will be writing to nobody, and the name cannot be claimed again. Better to get online and try once more.'**
  String restoreTheRegistryDidNot(Object mine);

  /// restoreTheRegistryDidNot as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'The registry did not answer. If you go on, @{mine} stays pointed at the identity this computer is about to lose. Anyone who adds it will be writing to nobody, and the name cannot be claimed again. Better to get online and try once more.'**
  String restoreTheRegistryDidNotDesk(Object mine);

  /// screens/restore_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Restore anyway'**
  String get restoreRestoreAnyway;

  /// screens/restore_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Not yet'**
  String get restoreNotYet;

  /// screens/restore_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Restored'**
  String get restoreRestored;

  /// screens/restore_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Kryfo will close now. Tap the icon to reopen as {haloId}.'**
  String restoreKryfoWillCloseNow(Object haloId);

  /// restoreKryfoWillCloseNow as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Kryfo will close now. Start it again to open as {haloId}.'**
  String restoreKryfoWillCloseNowDesk(Object haloId);

  /// screens/restore_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Your privacy settings come back with it. PINs never travel: set them again in Settings.'**
  String get restorePrivacyKept;

  /// screens/restore_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Settings aren\'t kept in a backup. Once Kryfo reopens, check Your protections in Settings.'**
  String get restoreCheckProtections;

  /// screens/restore_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Reopen Kryfo'**
  String get restoreReopenKryfo;

  /// screens/restore_screen.dart
  ///
  /// In en, this message translates to:
  /// **'The restore did not finish. Nothing was changed'**
  String get restoreTheRestoreDidNot;

  /// screens/restore_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Part of what was here is already replaced. Kryfo will close now. Open it again and restore the file once more.'**
  String get restoreKryfoClosesRestoreAgain;

  /// screens/restore_screen.dart
  ///
  /// In en, this message translates to:
  /// **'this identity'**
  String get restoreThisIdentity;

  /// screens/restore_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Move your Kryfo here'**
  String get restoreMoveYourKryfoHere;

  /// screens/restore_screen.dart
  ///
  /// In en, this message translates to:
  /// **'This backup is {name}. Restoring it moves that identity to this device.'**
  String restoreThisBackupIsRestoring(Object name);

  /// screens/restore_screen.dart
  ///
  /// In en, this message translates to:
  /// **'This backup is {name}, made on {date} at {time}. Restoring it moves that identity to this device.'**
  String restoreThisBackupMadeOn(Object name, Object date, Object time);

  /// screens/restore_screen.dart
  ///
  /// In en, this message translates to:
  /// **'It holds {mb} of photos, voice notes and files. This may take a few minutes. Keep the app open.'**
  String restoreItHoldsOfPhotos(Object mb);

  /// screens/restore_screen.dart
  ///
  /// In en, this message translates to:
  /// **'What follows'**
  String get restoreWhatFollows;

  /// screens/restore_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Your name, your code, and every contact.'**
  String get restoreYourNameYourCode;

  /// screens/restore_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Every conversation, back to the start.'**
  String get restoreEveryConversationBackTo;

  /// screens/restore_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Your photos, voice notes and files.'**
  String get restoreYourPhotosVoiceNotes;

  /// screens/restore_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{count, plural, other{Your photos, voice notes and files · {count}.}}'**
  String restoreYourPhotosVoiceNotesCount(int count);

  /// screens/restore_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Your onion address, so people who reach you directly keep reaching you.'**
  String get restoreYourOnionAddressSo;

  /// screens/restore_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Anything sent to you while the old phone was off, for fourteen days after it was sent.'**
  String get restoreAnythingSentToYou;

  /// restoreAnythingSentToYou as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Anything sent to you while the old device was off, for fourteen days after it was sent.'**
  String get restoreAnythingSentToYouDesk;

  /// screens/restore_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Your supporter badge, if you have one.'**
  String get restoreYourSupporterBadgeIf;

  /// screens/restore_screen.dart
  ///
  /// In en, this message translates to:
  /// **'What doesn\'t'**
  String get restoreWhatDoesnT;

  /// screens/restore_screen.dart
  ///
  /// In en, this message translates to:
  /// **'The old phone stops receiving the moment you send anything from here. The first message you send from this device is the last one the old phone can follow, and anything that reaches it after that is unreadable there and isn\'t waiting for you here either.'**
  String get restoreTheOldPhoneStops;

  /// restoreTheOldPhoneStops as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'The old device stops receiving the moment you send anything from here. The first message you send from this computer is the last one the old device can follow, and anything that reaches it after that is unreadable there and isn\'t waiting for you here either.'**
  String get restoreTheOldPhoneStopsDesk;

  /// screens/restore_screen.dart
  ///
  /// In en, this message translates to:
  /// **'If the phone this file came from is still in use, stop using Kryfo on it before you carry on. Two phones on one Kryfo lose messages on both.'**
  String get restoreIfThePhoneThis;

  /// restoreIfThePhoneThis as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'If the device this file came from is still in use, stop using Kryfo on it before you carry on. Two devices on one Kryfo lose messages on both.'**
  String get restoreIfThePhoneThisDesk;

  /// screens/restore_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Notifications need setting up again on this device.'**
  String get restoreNotificationsNeedSettingUp;

  /// screens/restore_screen.dart: a point under "What doesn't": chats deleted after the backup was made come back, and those contacts may see the "set up Kryfo again" line (chatHealRestored)
  ///
  /// In en, this message translates to:
  /// **'Chats you deleted after this backup was made come back with it, and those contacts may see that you set up Kryfo again.'**
  String get restoreDeletedComeBack;

  /// screens/restore_screen.dart: a point under "What doesn't": burner room messages removed after the backup can show again until the room's members send their removals again
  ///
  /// In en, this message translates to:
  /// **'Burner rooms may show messages that were removed, for a few days.'**
  String get restoreRoomsMayShow;

  /// screens/restore_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Move it here'**
  String get restoreMoveItHere;

  /// screens/restore_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get restoreNotNow;

  /// screens/restore_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get restoreRestore;

  /// screens/restore_screen.dart
  ///
  /// In en, this message translates to:
  /// **'From a backup file'**
  String get restoreFromABackupFile;

  /// screens/restore_screen.dart
  ///
  /// In en, this message translates to:
  /// **'A backup brings back your identity and your contacts, and the messages that were on the phone when the file was made. Anything said since is not in it.'**
  String get restoreABackupBringsBack;

  /// restoreABackupBringsBack as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'A backup brings back your identity and your contacts, and the messages that were on the device when the file was made. Anything said since is not in it.'**
  String get restoreABackupBringsBackDesk;

  /// screens/restore_screen.dart
  ///
  /// In en, this message translates to:
  /// **'The file'**
  String get restoreTheFile;

  /// screens/restore_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Pick the backup file'**
  String get restorePickTheBackupFile;

  /// screens/restore_screen.dart
  ///
  /// In en, this message translates to:
  /// **'The passphrase'**
  String get restoreThePassphrase;

  /// screens/restore_screen.dart
  ///
  /// In en, this message translates to:
  /// **'The one the file was made with'**
  String get restoreTheOneTheFile;

  /// screens/restore_screen.dart
  ///
  /// In en, this message translates to:
  /// **'What comes back'**
  String get restoreWhatComesBack;

  /// screens/restore_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Checking…'**
  String get restoreChecking;

  /// screens/restore_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Check the file'**
  String get restoreCheckTheFile;

  /// screens/restore_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Releasing your handle…'**
  String get restoreReleasingYourHandle;

  /// screens/restore_screen.dart. the placeholder is a percentage, already written the language's way (42%, 42 %, %42)
  ///
  /// In en, this message translates to:
  /// **'Moving… {progress}'**
  String restoreMoving(Object progress);

  /// screens/restore_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Restoring…'**
  String get restoreRestoring;

  /// screens/restore_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Not this one'**
  String get restoreNotThisOne;

  /// screens/restore_screen.dart: while the handle is released before a restore, leaves the screen; the release still finishes
  ///
  /// In en, this message translates to:
  /// **'Stop the restore'**
  String get restoreStopRestore;

  /// screens/restore_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Date unknown'**
  String get restoreDateUnknown;

  /// screens/restore_screen.dart
  ///
  /// In en, this message translates to:
  /// **'An identity'**
  String get restoreAnIdentity;

  /// screens/restore_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Messages sent or received after that date are not in this file.'**
  String get restoreMessagesSentOrReceived;

  /// screens/restore_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{bytes} GB'**
  String restoreGb(Object bytes);

  /// screens/restore_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{bytes} MB'**
  String restoreMb(Object bytes);

  /// screens/room_create_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'Could not create the room'**
  String get roomCreateCouldNotCreateThe;

  /// screens/room_create_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'Burner room'**
  String get roomCreateBurnerRoom;

  /// screens/room_create_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'A room that ends. Everyone joins under a key made for it, and when it ends nothing is left on any phone.'**
  String get roomCreateARoomThatEnds;

  /// roomCreateARoomThatEnds as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'A room that ends. Everyone joins under a key made for it, and when it ends nothing is left on any device.'**
  String get roomCreateARoomThatEndsDesk;

  /// screens/room_create_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'Room name'**
  String get roomCreateRoomName;

  /// screens/room_create_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'Ends after'**
  String get roomCreateEndsAfter;

  /// screens/room_create_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'Member cap'**
  String get roomCreateMemberCap;

  /// screens/room_create_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'{count, plural, other{No one past the first {count}}}'**
  String roomCreateNoOnePastThe(int count);

  /// screens/room_create_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'{count, plural, other{Off. Anyone with the link, up to {count}}}'**
  String roomCreateOffUpTo(int count);

  /// screens/room_create_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'This room and everything in it disappears in {expiryWords}'**
  String roomCreateThisRoomAndEverything(Object expiryWords);

  /// screens/room_create_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'Creating...'**
  String get roomCreateCreating;

  /// screens/room_create_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'Create room'**
  String get roomCreateCreateRoom;

  /// screens/room_link_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'Send the room to'**
  String get roomLinkSendTheRoomTo;

  /// screens/room_link_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'They will know this room came from you. Inside it they are a key like everyone else.'**
  String get roomLinkTheyWillKnowThis;

  /// screens/room_link_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'No contacts yet'**
  String get roomLinkNoContactsYet;

  /// screens/room_link_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'Ends in {time}'**
  String roomLinkEndsIn(Object time);

  /// screens/room_link_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'Anyone with this can join until the room ends. They come in under a key made for this room, and see nothing sent before they arrived.'**
  String get roomLinkAnyoneWithThisCan;

  /// screens/room_link_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'Room link copied'**
  String get roomLinkRoomLinkCopied;

  /// screens/room_link_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'Send to a contact'**
  String get roomLinkSendToAContact;

  /// screens/room_link_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'Copy room link'**
  String get roomLinkCopyRoomLink;

  /// screens/saved_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Voice note'**
  String get savedVoiceNote;

  /// screens/saved_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Photo'**
  String get savedPhoto;

  /// screens/saved_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get savedSaved;

  /// screens/saved_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Nothing saved yet'**
  String get savedNothingSavedYet;

  /// screens/saved_screen.dart
  ///
  /// In en, this message translates to:
  /// **'That chat is no longer on this phone'**
  String get savedChatGone;

  /// savedChatGone as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'That chat is no longer on this computer'**
  String get savedChatGoneDesk;

  /// screens/saved_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Long-press any message and tap save to keep it here.'**
  String get savedLongPressAnyMessage;

  /// screens/saved_screen.dart
  ///
  /// In en, this message translates to:
  /// **'View in chat'**
  String get savedViewInChat;

  /// screens/saved_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Photo'**
  String get savedPhoto2;

  /// screens/scan_screen.dart
  ///
  /// In en, this message translates to:
  /// **'That\'s not a Kryfo QR · keep pointing'**
  String get scanThatSNotA;

  /// screens/scan_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Scan a Kryfo QR'**
  String get scanScanAKryfoQr;

  /// screens/scan_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Flash'**
  String get scanFlash;

  /// screens/scan_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Point at a Kryfo QR · nothing leaves your phone'**
  String get scanPointAtAKryfo;

  /// screens/scan_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Choose from gallery'**
  String get scanFromGallery;

  /// screens/scan_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Choose a picture'**
  String get scanChoosePicture;

  /// screens/scan_screen.dart
  ///
  /// In en, this message translates to:
  /// **'QR code found'**
  String get scanQrFound;

  /// screens/scan_screen.dart
  ///
  /// In en, this message translates to:
  /// **'No QR code in this picture. Try another one'**
  String get scanPictureNoCode;

  /// screens/scan_screen.dart
  ///
  /// In en, this message translates to:
  /// **'That\'s a QR code, but not a Kryfo one'**
  String get scanPictureNotKryfo;

  /// screens/seen_screen.dart
  ///
  /// In en, this message translates to:
  /// **'What we can see'**
  String get seenWhatWeCanSee;

  /// screens/seen_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Here is the list, by route, including the weak spots. Tap a row for the why.'**
  String get seenEveryMessengerClaimsPrivacy;

  /// screens/seen_screen.dart
  ///
  /// In en, this message translates to:
  /// **'The last rows are what the app lock, the wipe PIN and encrypted storage are for, and no tool saves you from someone holding your open phone. The full threat model is in THREAT_MODEL.md in the repo, written against LINDDUN. The code is open, so you can check all of this yourself.'**
  String get seenHonestAboutTheLast;

  /// seenHonestAboutTheLast as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'The last rows are what the app lock, the wipe PIN and encrypted storage are for, and no tool saves you from someone sitting at your unlocked computer. The full threat model is in THREAT_MODEL.md in the repo, written against LINDDUN. The code is open, so you can check all of this yourself.'**
  String get seenHonestAboutTheLastDesk;

  /// screens/seen_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Hidden'**
  String get seenHidden;

  /// screens/seen_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Never'**
  String get seenNever;

  /// screens/seen_screen.dart
  ///
  /// In en, this message translates to:
  /// **'On device'**
  String get seenOnDevice;

  /// screens/seen_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Yours'**
  String get seenYours;

  /// screens/seen_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Unaudited'**
  String get seenUnaudited;

  /// screens/seen_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Who you talk to'**
  String get seenWhoYouTalkTo;

  /// screens/seen_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Each conversation gets its own address, derived from both keys. A relay sees unrelated drop boxes, not a pair of people. On Fast our servers see your IP address on the drop boxes you use, and when both people in a chat use Fast, that two IP addresses share one.'**
  String get seenEachConversationGetsIts;

  /// screens/seen_screen.dart
  ///
  /// In en, this message translates to:
  /// **'What you say'**
  String get seenWhatYouSay;

  /// screens/seen_screen.dart
  ///
  /// In en, this message translates to:
  /// **'End to end encrypted with the signal double ratchet, then sealed again inside a gift wrap. We cannot read it.'**
  String get seenEndToEndEncrypted;

  /// screens/seen_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Your ip address'**
  String get seenYourIpAddress;

  /// screens/seen_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Your contact graph'**
  String get seenYourContactGraph;

  /// screens/seen_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Kryfo does not scan your contacts. No phone number exists here to leak. On Fast our servers could piece some of it together from which IP addresses share drop boxes. They keep no record of it.'**
  String get seenKryfoDoesNotScan;

  /// screens/seen_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Introducer'**
  String get seenIntroducer;

  /// screens/seen_screen.dart
  ///
  /// In en, this message translates to:
  /// **'When a contact introduces you to someone, that contact learns the two of you are now connected. Nobody else does. The relay sees ciphertext, and no server ever sees the graph.'**
  String get seenWhenAContactIntroduces;

  /// screens/seen_screen.dart
  ///
  /// In en, this message translates to:
  /// **'The scam shield'**
  String get seenTheScamShield;

  /// screens/seen_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Runs on your phone with rules that ship in the app. No network, no list downloads. It reads only message requests from strangers, never what a contact or a group sends you.'**
  String get seenScamShieldRequestsOnly;

  /// seenScamShieldRequestsOnly as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Runs on your computer with rules that ship in the app. No network, no list downloads. It reads only message requests from strangers, never what a contact or a group sends you.'**
  String get seenScamShieldRequestsOnlyDesk;

  /// screens/seen_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Burner rooms'**
  String get seenBurnerRooms;

  /// screens/seen_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Room keys'**
  String get seenRoomKeys;

  /// screens/seen_screen.dart
  ///
  /// In en, this message translates to:
  /// **'You join a room under a key made for it, so the people inside learn nothing that works elsewhere. Late joiners get no history. At expiry the keys, the messages and the media are destroyed.'**
  String get seenYouJoinARoom;

  /// screens/seen_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Link previews'**
  String get seenLinkPreviews;

  /// screens/seen_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Over Tor'**
  String get seenOverTor;

  /// screens/seen_screen.dart
  ///
  /// In en, this message translates to:
  /// **'A preview is fetched by the sender, over Tor, and travels inside the encrypted message. The receiving phone makes no request. The website learns that someone using Tor asked for a page, and nothing else. No image is ever loaded, and a stranger\'s link stays plain text.'**
  String get seenAPreviewIsFetched;

  /// seenAPreviewIsFetched as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'A preview is fetched by the sender, over Tor, and travels inside the encrypted message. The receiving device makes no request. The website learns that someone using Tor asked for a page, and nothing else. No image is ever loaded, and a stranger\'s link stays plain text.'**
  String get seenAPreviewIsFetchedDesk;

  /// screens/seen_screen.dart
  ///
  /// In en, this message translates to:
  /// **'A seized unlocked phone'**
  String get seenASeizedUnlockedPhone;

  /// seenASeizedUnlockedPhone as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'A seized unlocked computer'**
  String get seenASeizedUnlockedPhoneDesk;

  /// screens/seen_screen.dart
  ///
  /// In en, this message translates to:
  /// **'If someone holds your phone open, they read your messages. The app lock, wipe PIN and encrypted storage help before that point, not after it.'**
  String get seenIfSomeoneHoldsYour;

  /// seenIfSomeoneHoldsYour as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'If someone sits at your unlocked computer, they read your messages. The app lock, wipe PIN and encrypted storage help before that point, not after it.'**
  String get seenIfSomeoneHoldsYourDesk;

  /// screens/seen_screen.dart
  ///
  /// In en, this message translates to:
  /// **'The crypto itself'**
  String get seenTheCryptoItself;

  /// screens/seen_screen.dart
  ///
  /// In en, this message translates to:
  /// **'The ratchet and storage layers are standard. The layer joining them is ours and no one independent has reviewed it. It is alpha software.'**
  String get seenTheRatchetAndStorage;

  /// screens/seen_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Fast'**
  String get seenFast;

  /// screens/settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Wipe Kryfo?'**
  String get settingsWipeKryfo;

  /// screens/settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Identity, messages, contacts and settings on this phone. Gone for good unless you have a backup.'**
  String get settingsIdentityMessagesContactsAnd;

  /// settingsIdentityMessagesContactsAnd as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Identity, messages, contacts and settings on this computer. Gone for good unless you have a backup.'**
  String get settingsIdentityMessagesContactsAndDesk;

  /// screens/settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get commonContinue;

  /// screens/settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Type \'{word}\' to confirm'**
  String settingsTypeWipeToConfirm(Object word);

  /// screens/settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'The last step. Nothing survives it.'**
  String get settingsTheLastStepNothing;

  /// screens/settings_screen.dart: the word typed to confirm wiping Kryfo. one lowercase word, easy to type on a phone keyboard in this language. the english word is accepted too.
  ///
  /// In en, this message translates to:
  /// **'wipe'**
  String get settingsWipeWord;

  /// screens/settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Wipe Kryfo'**
  String get settingsWipeKryfo2;

  /// screens/settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Your protections'**
  String get settingsYourProtections;

  /// screens/settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Tor routing'**
  String get settingsTorRouting;

  /// screens/settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Off · fast mode'**
  String get settingsOffFastMode;

  /// screens/settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'App lock'**
  String get settingsAppLock;

  /// screens/settings_screen.dart: Your protections card, the switch for light cover traffic
  ///
  /// In en, this message translates to:
  /// **'Light cover traffic'**
  String get settingsCoverTraffic;

  /// screens/settings_screen.dart: the line under Light cover traffic
  ///
  /// In en, this message translates to:
  /// **'Sends small dummy messages to your own inbox while Kryfo is in use.'**
  String get settingsCoverTrafficLine;

  /// screens/settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Blocked by Android'**
  String get settingsBlockedByAndroid;

  /// screens/settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Speed & privacy'**
  String get settingsSpeedPrivacy;

  /// screens/settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Fast'**
  String get settingsFast;

  /// screens/settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Onion · 3 hops'**
  String get settingsOnion3Hops;

  /// screens/settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{deliveryModeName} · preview hidden'**
  String settingsPreviewHidden(Object deliveryModeName);

  /// screens/settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{deliveryModeName} · preview shown'**
  String settingsPreviewShown(Object deliveryModeName);

  /// screens/settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Run in background'**
  String get settingsRunInBackground;

  /// screens/settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'So messages arrive'**
  String get settingsSoMessagesArrive;

  /// screens/settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Transport'**
  String get settingsTransport;

  /// screens/settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'What the network is doing'**
  String get settingsWhatTheNetworkIs;

  /// screens/settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Blocked'**
  String get settingsBlocked;

  /// screens/settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Accept introductions'**
  String get settingsAcceptIntroductions;

  /// screens/settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Friends can introduce you to theirs'**
  String get settingsFriendsCanIntroduceYou;

  /// screens/settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Scam shield'**
  String get settingsScamShield;

  /// screens/settings_screen.dart: under the scam shield switch
  ///
  /// In en, this message translates to:
  /// **'Checked only on your phone, nothing leaves it'**
  String get settingsScamShieldHint;

  /// settingsScamShieldHint as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Checked only on your computer, nothing leaves it'**
  String get settingsScamShieldHintDesk;

  /// screens/chat_screen.dart and home_screen.dart: under a contact's name and in their chat list row while they type, three dots follow it. one word, sentence case
  ///
  /// In en, this message translates to:
  /// **'Typing'**
  String get typingNow;

  /// widgets/typing_mark.dart: under a contact's name and in their chat list row while they record a voice note, in place of Typing. a small mic before it, three dots after it. sentence case
  ///
  /// In en, this message translates to:
  /// **'Recording voice message'**
  String get recordingVoiceNow;

  /// screens/chat_screen.dart: under a contact's name in the chat header while they record a voice note, where the long line does not fit. a small mic before it, three dots after it. one or two words, sentence case
  ///
  /// In en, this message translates to:
  /// **'Recording'**
  String get recordingVoiceShort;

  /// screens/settings_screen.dart: the typing indicator switch in privacy
  ///
  /// In en, this message translates to:
  /// **'Typing indicator'**
  String get settingsTypingIndicator;

  /// screens/settings_screen.dart: under the typing indicator switch
  ///
  /// In en, this message translates to:
  /// **'You both see when the other is typing or recording a voice message. It goes straight to them over Tor, never through a relay.'**
  String get settingsTypingIndicatorHint;

  /// screens/settings_screen.dart: under the typing indicator switch, dimmed, while the route is relay or fast. same words as gettingMessagesHelperOnionOnly
  ///
  /// In en, this message translates to:
  /// **'Available on Private'**
  String get settingsTypingOnionOnly;

  /// screens/settings_screen.dart: under the typing indicator switch, dimmed, while tor goes through a bridge. the switch shows off then
  ///
  /// In en, this message translates to:
  /// **'Off while bridges are in use: someone watching your connection could match the typing signals. It comes back by itself when bridges are off.'**
  String get settingsTypingBridgesOff;

  /// screens/contact_screen.dart: on a linked computer, under the chat's settings. typing goes straight between phones, so a computer neither shows nor sends it
  ///
  /// In en, this message translates to:
  /// **'Typing shows on your phone only.'**
  String get contactTypingPhoneOnly;

  /// screens/settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Light theme'**
  String get settingsLightTheme;

  /// screens/settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Same protection, brighter'**
  String get settingsSameProtectionBrighter;

  /// screens/settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get settingsAppearance;

  /// screens/settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Accent colour'**
  String get settingsAccentColour;

  /// screens/settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Colours and wallpaper'**
  String get settingsColoursAndWallpaper;

  /// screens/settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'App lock'**
  String get settingsAppLock2;

  /// screens/settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Your PIN and Advanced protection'**
  String get settingsYourPinAndA;

  /// screens/settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'PIN · wipe PIN'**
  String get settingsPinWipePin;

  /// screens/settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Back up identity'**
  String get settingsBackUpIdentity;

  /// screens/settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Encrypted file'**
  String get settingsEncryptedFile;

  /// screens/settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Restore from backup'**
  String get settingsRestoreFromBackup;

  /// screens/settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Replace current'**
  String get settingsReplaceCurrent;

  /// screens/settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Why Kryfo'**
  String get settingsWhyKryfo;

  /// screens/settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'How it protects you'**
  String get settingsHowItProtectsYou;

  /// screens/settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Reset my invite link'**
  String get settingsResetMyInviteLink;

  /// screens/settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Old links and codes stop working, for everyone'**
  String get settingsOldLinksAndCodes;

  /// screens/settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Reset invite link?'**
  String get settingsResetInviteLink;

  /// screens/settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Anyone with an old code or link stops being able to reach you, on every route. People who have it but never used it will need a new one from you. Contacts, chats and history stay.'**
  String get settingsAnyoneWithAnOld;

  /// screens/settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get settingsReset;

  /// screens/settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Invite reset · share the new code'**
  String get settingsInviteResetShareThe;

  /// screens/settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'What we can see'**
  String get settingsWhatWeCanSee;

  /// screens/settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'The honest list'**
  String get settingsTheHonestList;

  /// screens/settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get settingsVersion;

  /// screens/settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Report an issue'**
  String get settingsReportAnIssue;

  /// screens/settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Write in Kryfo'**
  String get settingsReportInKryfo;

  /// screens/settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'The chat with Marios. You can write anonymously.'**
  String get settingsReportInKryfoSub;

  /// screens/settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Send an email'**
  String get settingsReportByEmail;

  /// screens/settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'gnosiworks@proton.me, from your mail app'**
  String get settingsReportByEmailSub;

  /// screens/settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Bug or security flaw'**
  String get settingsBugOrSecurityFlaw;

  /// screens/settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Open source'**
  String get settingsOpenSource;

  /// screens/settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Link copied'**
  String get settingsLinkCopied;

  /// screens/settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'The offline map in Tools is drawn from Natural Earth (public domain). Town names are from GeoNames, geonames.org, under CC BY 4.0.'**
  String get settingsTheOfflineMapIn;

  /// screens/settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Not independently audited. Alpha: good for testing, not yet for high-stakes use.'**
  String get settingsNotIndependentlyAuditedPre;

  /// screens/follow_section.dart
  ///
  /// In en, this message translates to:
  /// **'Follow GnosiWorks (developer)'**
  String get settingsFollowTitle;

  /// screens/follow_section.dart
  ///
  /// In en, this message translates to:
  /// **'Opens in your browser, outside Kryfo.'**
  String get settingsFollowBrowserNote;

  /// screens/follow_section.dart
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get settingsFollowOpen;

  /// screens/follow_section.dart
  ///
  /// In en, this message translates to:
  /// **'Follow on {name}, outside Kryfo'**
  String settingsFollowOn(Object name);

  /// screens/settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Danger zone'**
  String get settingsDangerZone;

  /// screens/settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Wipe Kryfo from this phone'**
  String get settingsWipeKryfoFromThis;

  /// settingsWipeKryfoFromThis as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Wipe Kryfo from this computer'**
  String get settingsWipeKryfoFromThisDesk;

  /// screens/tools_screen.dart
  ///
  /// In en, this message translates to:
  /// **'More tools'**
  String get toolsMoreTools;

  /// screens/tools_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Make a private QR code'**
  String get toolsMakeAPrivateQr;

  /// screens/tools_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Links, Wi-Fi, contacts and more. Made offline'**
  String get toolsLinksWiFiContacts;

  /// screens/tools_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Lock a file'**
  String get toolsLockAFile;

  /// screens/tools_screen.dart
  ///
  /// In en, this message translates to:
  /// **'With a password. Opens anywhere with age'**
  String get toolsWithAPasswordOpens;

  /// screens/tools_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Open a locked file'**
  String get toolsOpenALockedFile;

  /// screens/tools_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Any .age file someone sent you'**
  String get toolsAnyAgeFileSomeone;

  /// screens/tools_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Works offline · no contacts needed'**
  String get toolsWorksOfflineNoContacts;

  /// screens/tools_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Useful from'**
  String get toolsUsefulFrom;

  /// screens/tools_screen.dart
  ///
  /// In en, this message translates to:
  /// **'the first minute.'**
  String get toolsTheFirstMinute;

  /// screens/tools_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Everything here happens on this phone. Nothing is uploaded, and nobody else has to be on Kryfo.'**
  String get toolsEverythingHereHappensOn;

  /// toolsEverythingHereHappensOn as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Everything here happens on this computer. Nothing is uploaded, and nobody else has to be on Kryfo.'**
  String get toolsEverythingHereHappensOnDesk;

  /// screens/tools_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Photo cleaner'**
  String get toolsPhotoCleaner;

  /// screens/tools_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Removes hidden info (metadata) like place, time and phone model'**
  String get toolsRemovesHiddenInfo;

  /// screens/tools_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Pick a photo or video to see what it gives away, then remove all of it with one tap. You can also share one to Kryfo from your gallery.'**
  String get toolsPickAPhotoAnd;

  /// toolsPickAPhotoAnd as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Pick a photo or video to see what it gives away, then remove all of it with one click. You can also drop one here, or paste it.'**
  String get toolsPickAPhotoAndDesk;

  /// screens/tools_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Pick a photo'**
  String get toolsPickAPhoto;

  /// screens/tools_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Video'**
  String get toolsVideo;

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Transport'**
  String get transportTransport;

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Nothing here leaves the phone. It is the same state the engine uses to decide what to do.'**
  String get transportNothingHereLeavesThe;

  /// transportNothingHereLeavesThe as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Nothing here leaves the computer. It is the same state the engine uses to decide what to do.'**
  String get transportNothingHereLeavesTheDesk;

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Staying alive'**
  String get transportStayingAlive;

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Can send'**
  String get transportCanSend;

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get commonYes;

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Not yet'**
  String get transportNotYet;

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Online'**
  String get transportOnline;

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Offline'**
  String get transportOffline;

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Queued to send'**
  String get transportQueuedToSend;

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Onion published'**
  String get transportOnionPublished;

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Yes ({uploads})'**
  String transportYes(Object uploads);

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Trying {pubFor}s'**
  String transportTryingS(Object pubFor);

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Benched {r}s'**
  String transportBenchedS(Object r);

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} fail} other{{count} fails}}'**
  String transportFails(int count);

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get transportOk;

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Relay subscriptions'**
  String get transportRelaySubscriptions;

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Last sent'**
  String get transportLastSent;

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Never'**
  String get transportNever;

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{sx}s ago'**
  String transportSAgo(Object sx);

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Last received'**
  String get transportLastReceived;

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{rx}s ago'**
  String transportSAgo2(Object rx);

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'With no contacts the app subscribes to no relay addresses, so no message can reach you. Scan someone to fix it.'**
  String get transportWithNoContactsThe;

  /// transportWithNoContactsThe as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'With no contacts the app subscribes to no relay addresses, so no message can reach you. Add someone to fix it.'**
  String get transportWithNoContactsTheDesk;

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Send anything waiting, now'**
  String get transportSendAnythingWaitingNow;

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Sending…'**
  String get transportSending;

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Nothing left waiting'**
  String get transportNothingLeftWaiting;

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Still waiting: {count}'**
  String transportStillWaiting(Object count);

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get transportOff;

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Starting'**
  String get transportStarting;

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Bootstrapped'**
  String get transportBootstrapped;

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Publishing address'**
  String get transportPublishingAddress;

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Reachable'**
  String get transportReachable;

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Our relay (onion)'**
  String get transportOurRelayOnion;

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'never'**
  String get transportNever2;

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Just now'**
  String get transportJustNow;

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{inMinutes}m ago'**
  String transportMAgo(Object inMinutes);

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{inHours}h ago'**
  String transportHAgo(Object inHours);

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{inDays}d ago'**
  String transportDAgo(Object inDays);

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{inMinutes}m'**
  String transportM(Object inMinutes);

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{inHours}h {d}m'**
  String transportHM(Object inHours, Object d);

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{inDays}d'**
  String transportD(Object inDays);

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{b} MB'**
  String transportMb(Object b);

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Yes · checked just now'**
  String get transportYesCheckedJustNow;

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'No · last {ago}'**
  String transportNoLast(Object ago);

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Last message in'**
  String get transportLastMessageIn;

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Battery exemption'**
  String get transportBatteryExemption;

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get transportUnknown;

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Exempt'**
  String get transportExempt;

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Not exempt · tap to fix'**
  String get transportNotExemptTapTo;

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Process up'**
  String get transportProcessUp;

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Last stop'**
  String get transportLastStop;

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Killed by the system'**
  String get transportStopKilled;

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Low memory'**
  String get transportStopLowMemory;

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Crashed'**
  String get transportStopCrashed;

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Not responding'**
  String get transportStopNotResponding;

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Stopped by you'**
  String get transportStopByYou;

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Stopped by the phone'**
  String get transportStopByPhone;

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Stopped by the security app'**
  String get transportStopBySecurityApp;

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Updated'**
  String get transportStopUpdated;

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Stopped by the system'**
  String get transportStopBySystem;

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Used too much'**
  String get transportStopTooMuch;

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Permission changed'**
  String get transportStopPermission;

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Closed itself'**
  String get transportStopClosedItself;

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Stopped'**
  String get transportStopOther;

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{mb} · engine {mb2}'**
  String transportEngine(Object mb, Object mb2);

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Last relay arrival'**
  String get transportLastRelayArrival;

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Last check-in'**
  String get transportLastCheckIn;

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'None yet'**
  String get transportNoneYet;

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Last Tor reconnect'**
  String get transportLastTorReconnect;

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Catch-up by relay'**
  String get transportCatchUpByRelay;

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Control port'**
  String get transportControlPort;

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Reconnects'**
  String get transportReconnects;

  /// screens/transport_screen.dart, why tor reconnected
  ///
  /// In en, this message translates to:
  /// **'Network change'**
  String get transportWhyNetwork;

  /// screens/transport_screen.dart, why tor reconnected
  ///
  /// In en, this message translates to:
  /// **'By hand'**
  String get transportWhyHand;

  /// screens/transport_screen.dart, why tor reconnected
  ///
  /// In en, this message translates to:
  /// **'No relay answered'**
  String get transportWhyRelays;

  /// screens/transport_screen.dart, why tor reconnected
  ///
  /// In en, this message translates to:
  /// **'Start stalled'**
  String get transportWhyStall;

  /// screens/transport_screen.dart, why tor reconnected
  ///
  /// In en, this message translates to:
  /// **'Tor was off'**
  String get transportWhyTorOff;

  /// screens/transport_screen.dart, why tor reconnected
  ///
  /// In en, this message translates to:
  /// **'No relay for 3 minutes'**
  String get transportWhyDialer;

  /// screens/transport_screen.dart, why tor reconnected
  ///
  /// In en, this message translates to:
  /// **'Back on onion'**
  String get transportWhyOnion;

  /// screens/transport_screen.dart, why tor reconnected
  ///
  /// In en, this message translates to:
  /// **'Bridge change'**
  String get transportWhyBridges;

  /// screens/transport_screen.dart, why tor reconnected
  ///
  /// In en, this message translates to:
  /// **'Automatic'**
  String get transportWhyAuto;

  /// screens/transport_screen.dart, why tor reconnected
  ///
  /// In en, this message translates to:
  /// **'No network'**
  String get transportWhyOffline;

  /// screens/transport_screen.dart, why tor reconnected
  ///
  /// In en, this message translates to:
  /// **'New circuits'**
  String get transportWhyCircuits;

  /// screens/transport_screen.dart, why tor reconnected
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get transportWhyOther;

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{dials, plural, one{{dials} dial} other{{dials} dials}} · {timeouts, plural, one{{timeouts} timeout} other{{timeouts} timeouts}}'**
  String transportDialsTimeouts(int dials, int timeouts);

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Job runs'**
  String get transportJobRuns;

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{jobRuns} · last {ago}'**
  String transportLast(Object jobRuns, Object ago);

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Quiet stretches'**
  String get transportQuietStretches;

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get transportNone;

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Clear this record'**
  String get transportClearThisRecord;

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Nothing yet this process'**
  String get transportNothingYetThisProcess;

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{mins}m'**
  String transportM2(Object mins);

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{mins}h {mins2}m'**
  String transportHM2(Object mins, Object mins2);

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{t} to {t2}'**
  String transportTo(Object t, Object t2);

  /// screens/vouchers_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Vouched by} other{Vouched by {count}}}'**
  String vouchersVouchedBy(int count);

  /// screens/wallpaper_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'Atmosphere'**
  String get wallpaperAtmosphere;

  /// screens/wallpaper_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'Just for you. They see their own.'**
  String get wallpaperJustForYouThey;

  /// screens/wallpaper_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'Your photo'**
  String get wallpaperYourPhoto;

  /// screens/wallpaper_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get wallpaperDefault;

  /// screens/wallpaper_sheet.dart; a slider over a photo wallpaper in the dark theme
  ///
  /// In en, this message translates to:
  /// **'Dim wallpaper'**
  String get wallpaperDim;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'The wallpaper was not set. Try again.'**
  String get wallpaperNotSet;

  /// screens/wallpaper_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'From your photos'**
  String get wallpaperFromYourPhotos;

  /// screens/wallpaper_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'Keep it'**
  String get wallpaperKeepIt;

  /// screens/why_kryfo_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Why Kryfo'**
  String get whyKryfoWhyKryfo;

  /// screens/why_kryfo_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Kryfo · KREE-fo · greek for hidden.\nA quiet place to talk, built so no one is watching.'**
  String get whyKryfoKryfoKreeFoGreek;

  /// screens/why_kryfo_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Routed through Tor'**
  String get whyKryfoRoutedThroughTor;

  /// screens/why_kryfo_screen.dart
  ///
  /// In en, this message translates to:
  /// **'By default every message travels through Tor, a chain of relays. No one, not us and not your network, can see who you talk to or where you are.'**
  String get whyKryfoByDefaultEveryMessage;

  /// screens/why_kryfo_screen.dart
  ///
  /// In en, this message translates to:
  /// **'End-to-end encrypted'**
  String get whyKryfoEndToEndEncrypted;

  /// screens/why_kryfo_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Messages are sealed with keys only you and the person you are talking to hold. We cannot read them.'**
  String get whyKryfoMessagesAreSealedWith;

  /// screens/why_kryfo_screen.dart
  ///
  /// In en, this message translates to:
  /// **'No servers holding your life'**
  String get whyKryfoNoServersHoldingYour;

  /// screens/why_kryfo_screen.dart
  ///
  /// In en, this message translates to:
  /// **'No account, no phone number, no central server storing your chats. They live on this phone, encrypted at rest.'**
  String get whyKryfoNoAccountNoPhone;

  /// whyKryfoNoAccountNoPhone as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'No account, no phone number, no central server storing your chats. They live on this computer, encrypted at rest.'**
  String get whyKryfoNoAccountNoPhoneDesk;

  /// screens/why_kryfo_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Nothing leaks'**
  String get whyKryfoNothingLeaks;

  /// screens/why_kryfo_screen.dart
  ///
  /// In en, this message translates to:
  /// **'No read receipts, no contact list uploaded. Typing shows only to the person you write to, straight over Tor, never through a server. Most apps leak metadata. Kryfo is built not to.'**
  String get whyKryfoNoReceiptsTyping;

  /// screens/why_kryfo_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Verify it is really them'**
  String get whyKryfoVerifyItIsReally;

  /// screens/why_kryfo_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Compare a safety number in person or over a channel you trust, so you know no one is impersonating your contact.'**
  String get whyKryfoCompareASafetyNumber;

  /// screens/why_kryfo_screen.dart
  ///
  /// In en, this message translates to:
  /// **'The honest part'**
  String get whyKryfoTheHonestPart;

  /// screens/why_kryfo_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Kryfo is in alpha and has not been audited. The crypto is real but no outside expert has checked it yet, so do not rely on it yet where your safety depends on it.'**
  String get whyKryfoKryfoIsPreAlpha;

  /// tools/cleaner.dart
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get cleanerLocation;

  /// tools/cleaner.dart
  ///
  /// In en, this message translates to:
  /// **'already blanked by Android'**
  String get cleanerAlreadyBlankedByAndroid;

  /// tools/cleaner.dart
  ///
  /// In en, this message translates to:
  /// **'Phone model'**
  String get cleanerPhoneModel;

  /// tools/cleaner.dart
  ///
  /// In en, this message translates to:
  /// **'Time taken'**
  String get cleanerTimeTaken;

  /// tools/cleaner.dart
  ///
  /// In en, this message translates to:
  /// **'Serial number'**
  String get cleanerSerialNumber;

  /// tools/cleaner.dart
  ///
  /// In en, this message translates to:
  /// **'Owner name'**
  String get cleanerOwnerName;

  /// tools/cleaner.dart
  ///
  /// In en, this message translates to:
  /// **'Hidden thumbnail'**
  String get cleanerHiddenThumbnail;

  /// tools/cleaner.dart
  ///
  /// In en, this message translates to:
  /// **'Content credentials'**
  String get cleanerContentCredentials;

  /// tools/cleaner.dart
  ///
  /// In en, this message translates to:
  /// **'HDR layer'**
  String get cleanerHdrLayer;

  /// tools/cleaner.dart
  ///
  /// In en, this message translates to:
  /// **'Data after the picture'**
  String get cleanerDataAfterThePicture;

  /// tools/cleaner.dart
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} other field} other{{count} other fields}}'**
  String cleaner1OtherField(int count);

  /// tools/lock_words.dart
  ///
  /// In en, this message translates to:
  /// **'Four random words beat one clever one.'**
  String get lockWordsFourRandomWordsBeat;

  /// tools/lock_words.dart
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Too short. At least {count} character.} other{Too short. At least {count} characters.}}'**
  String lockWordsTooShortAtLeast(int count);

  /// tools/lock_words.dart
  ///
  /// In en, this message translates to:
  /// **'Weak. Whoever gets the file can guess as fast as they like.'**
  String get lockWordsWeakWhoeverGetsThe;

  /// tools/lock_words.dart
  ///
  /// In en, this message translates to:
  /// **'Fair. Longer is stronger.'**
  String get lockWordsFairLongerIsStronger;

  /// tools/lock_words.dart
  ///
  /// In en, this message translates to:
  /// **'Strong. Four random words beat one clever one.'**
  String get lockWordsStrongFourRandomWords;

  /// tools/photo_story.dart
  ///
  /// In en, this message translates to:
  /// **'{m} km'**
  String photoStoryKm(Object m);

  /// tools/photo_story.dart
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} metre} other{{count} metres}}'**
  String photoStory1Metre(int count);

  /// tools/photo_story.dart
  ///
  /// In en, this message translates to:
  /// **'Far from any town'**
  String get photoStoryFarFromAnyTown;

  /// tools/photo_story.dart
  ///
  /// In en, this message translates to:
  /// **'Near {where}'**
  String photoStoryNear(Object where);

  /// tools/photo_story.dart
  ///
  /// In en, this message translates to:
  /// **'About {near} km from {where}'**
  String photoStoryAboutKmFrom(Object near, Object where);

  /// tools/photo_story.dart
  ///
  /// In en, this message translates to:
  /// **'{s} s'**
  String photoStoryS(Object s);

  /// tools/photo_story.dart
  ///
  /// In en, this message translates to:
  /// **'1/{s} s'**
  String photoStory1S(Object s);

  /// tools/photo_story.dart
  ///
  /// In en, this message translates to:
  /// **'Not a kind Kryfo can read.'**
  String get photoStoryNotAKindKryfo;

  /// tools/photo_story.dart
  ///
  /// In en, this message translates to:
  /// **'So it will not guess.'**
  String get photoStorySoItWillNot;

  /// tools/photo_story.dart
  ///
  /// In en, this message translates to:
  /// **'This file is damaged or cut short.'**
  String get photoStoryThisFileIsDamaged;

  /// tools/photo_story.dart
  ///
  /// In en, this message translates to:
  /// **'Kryfo could not read it to the end.'**
  String get photoStoryKryfoCouldNotRead;

  /// tools/photo_story.dart
  ///
  /// In en, this message translates to:
  /// **'Where it was recorded'**
  String get photoStoryWhereItWasRecorded;

  /// tools/photo_story.dart
  ///
  /// In en, this message translates to:
  /// **'Where it was taken'**
  String get photoStoryWhereItWasTaken;

  /// tools/photo_story.dart
  ///
  /// In en, this message translates to:
  /// **'Location: {coordsLine}'**
  String photoStoryLocation(Object coordsLine);

  /// tools/photo_story.dart
  ///
  /// In en, this message translates to:
  /// **'Height above the sea: {fix} m'**
  String photoStoryHeightAboveTheSea(Object fix);

  /// tools/photo_story.dart
  ///
  /// In en, this message translates to:
  /// **'Location hidden by Android'**
  String get photoStoryLocationHiddenByAndroid;

  /// tools/photo_story.dart
  ///
  /// In en, this message translates to:
  /// **'Android blanks it when a photo is picked this way. Sharing it to Kryfo from your gallery often keeps it. The one in your gallery may still have it.'**
  String get photoStoryAndroidBlanksItWhen;

  /// tools/photo_story.dart
  ///
  /// In en, this message translates to:
  /// **'Location: blanked by Android before Kryfo saw it'**
  String get photoStoryLocationBlankedByAndroid;

  /// tools/photo_story.dart
  ///
  /// In en, this message translates to:
  /// **'f/{r}'**
  String photoStoryF(Object r);

  /// tools/photo_story.dart
  ///
  /// In en, this message translates to:
  /// **'What took it'**
  String get photoStoryWhatTookIt;

  /// tools/photo_story.dart
  ///
  /// In en, this message translates to:
  /// **'Phone or camera: {phone}'**
  String photoStoryPhoneOrCamera(Object phone);

  /// tools/photo_story.dart
  ///
  /// In en, this message translates to:
  /// **'When it was recorded'**
  String get photoStoryWhenItWasRecorded;

  /// tools/photo_story.dart
  ///
  /// In en, this message translates to:
  /// **'To the second, with the time zone'**
  String get photoStoryToTheSecondWith;

  /// tools/photo_story.dart
  ///
  /// In en, this message translates to:
  /// **'To the second'**
  String get photoStoryToTheSecond;

  /// tools/photo_story.dart
  ///
  /// In en, this message translates to:
  /// **'Time: {dateFormat}'**
  String photoStoryTime(Object dateFormat);

  /// tools/photo_story.dart
  ///
  /// In en, this message translates to:
  /// **'Lens'**
  String get photoStoryLens;

  /// tools/photo_story.dart
  ///
  /// In en, this message translates to:
  /// **'Lens: {lens}'**
  String photoStoryLens2(Object lens);

  /// tools/photo_story.dart
  ///
  /// In en, this message translates to:
  /// **'Software'**
  String get photoStorySoftware;

  /// tools/photo_story.dart
  ///
  /// In en, this message translates to:
  /// **'Software: {software}'**
  String photoStorySoftware2(Object software);

  /// tools/photo_story.dart
  ///
  /// In en, this message translates to:
  /// **'Serial number'**
  String get photoStorySerialNumber;

  /// tools/photo_story.dart
  ///
  /// In en, this message translates to:
  /// **'Serial number: {serial}'**
  String photoStorySerialNumber2(Object serial);

  /// tools/photo_story.dart
  ///
  /// In en, this message translates to:
  /// **'Owner name'**
  String get photoStoryOwnerName;

  /// tools/photo_story.dart
  ///
  /// In en, this message translates to:
  /// **'Owner: {r}'**
  String photoStoryOwner(Object r);

  /// tools/photo_story.dart
  ///
  /// In en, this message translates to:
  /// **'Hidden thumbnail'**
  String get photoStoryHiddenThumbnail;

  /// tools/photo_story.dart
  ///
  /// In en, this message translates to:
  /// **'A small copy of the picture inside the file. It can show what a crop removed'**
  String get photoStoryASmallCopyOf;

  /// tools/photo_story.dart
  ///
  /// In en, this message translates to:
  /// **'Maker notes'**
  String get photoStoryMakerNotes;

  /// tools/photo_story.dart
  ///
  /// In en, this message translates to:
  /// **'Maker notes: a block only the maker can read'**
  String get photoStoryMakerNotesABlock;

  /// tools/photo_story.dart
  ///
  /// In en, this message translates to:
  /// **'Editing history'**
  String get photoStoryEditingHistory;

  /// tools/photo_story.dart
  ///
  /// In en, this message translates to:
  /// **'XMP: editing history and tags'**
  String get photoStoryXmpEditingHistoryAnd;

  /// tools/photo_story.dart
  ///
  /// In en, this message translates to:
  /// **'Captions'**
  String get photoStoryCaptions;

  /// tools/photo_story.dart
  ///
  /// In en, this message translates to:
  /// **'IPTC: captions and credits'**
  String get photoStoryIptcCaptionsAndCredits;

  /// tools/photo_story.dart
  ///
  /// In en, this message translates to:
  /// **'Comment'**
  String get photoStoryComment;

  /// tools/photo_story.dart
  ///
  /// In en, this message translates to:
  /// **'A written comment'**
  String get photoStoryAWrittenComment;

  /// tools/photo_story.dart
  ///
  /// In en, this message translates to:
  /// **'Content credentials'**
  String get photoStoryContentCredentials;

  /// tools/photo_story.dart
  ///
  /// In en, this message translates to:
  /// **'Second picture'**
  String get photoStorySecondPicture;

  /// tools/photo_story.dart
  ///
  /// In en, this message translates to:
  /// **'A second picture inside the file'**
  String get photoStoryASecondPictureInside;

  /// tools/photo_story.dart
  ///
  /// In en, this message translates to:
  /// **'Motion video'**
  String get photoStoryMotionVideo;

  /// tools/photo_story.dart
  ///
  /// In en, this message translates to:
  /// **'A short video inside the file'**
  String get photoStoryAShortVideoInside;

  /// tools/photo_story.dart
  ///
  /// In en, this message translates to:
  /// **'Save time'**
  String get photoStorySaveTime;

  /// tools/photo_story.dart
  ///
  /// In en, this message translates to:
  /// **'The time it was last saved'**
  String get photoStoryTheTimeItWas;

  /// tools/photo_story.dart
  ///
  /// In en, this message translates to:
  /// **'Time stamps'**
  String get photoStoryTimeStamps;

  /// tools/photo_story.dart
  ///
  /// In en, this message translates to:
  /// **'Creation time stamps'**
  String get photoStoryCreationTimeStamps;

  /// tools/photo_story.dart
  ///
  /// In en, this message translates to:
  /// **'Data after the picture'**
  String get photoStoryDataAfterThePicture;

  /// tools/photo_story.dart
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Data after the end of the picture: {count} byte} other{Data after the end of the picture: {count} bytes}}'**
  String photoStoryDataAfterTheEnd(int count);

  /// tools/photo_story.dart
  ///
  /// In en, this message translates to:
  /// **'Text field: {k}'**
  String photoStoryTextField(Object k);

  /// tools/photo_story.dart
  ///
  /// In en, this message translates to:
  /// **'Video tag: {k}'**
  String photoStoryVideoTag(Object k);

  /// tools/photo_story.dart
  ///
  /// In en, this message translates to:
  /// **'Also: {k}'**
  String photoStoryAlso(Object k);

  /// tools/photo_story.dart
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} camera setting (flash, focus, exposure)} other{{count} camera settings (flash, focus, exposure)}}'**
  String photoStoryCameraSettingsFlashFocus(int count);

  /// tools/photo_story.dart
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} more field} other{{count} more fields}}'**
  String photoStory1MoreField(int count);

  /// tools/photo_story.dart
  ///
  /// In en, this message translates to:
  /// **'Camera settings'**
  String get photoStoryCameraSettings;

  /// tools/photo_story.dart
  ///
  /// In en, this message translates to:
  /// **'Accurate to about {metres}.'**
  String photoStoryAccurateToAbout(Object metres);

  /// tools/photo_story.dart
  ///
  /// In en, this message translates to:
  /// **'Enough to find the door.'**
  String get photoStoryEnoughToFindThe;

  /// tools/photo_story.dart
  ///
  /// In en, this message translates to:
  /// **'Enough to find the street.'**
  String get photoStoryEnoughToFindTheStreet;

  /// tools/photo_story.dart
  ///
  /// In en, this message translates to:
  /// **'Enough to find the area.'**
  String get photoStoryEnoughToFindTheArea;

  /// tools/photo_story.dart
  ///
  /// In en, this message translates to:
  /// **'It knows where you were.'**
  String get photoStoryItKnowsWhereYou;

  /// tools/photo_story.dart
  ///
  /// In en, this message translates to:
  /// **'Down to the building.'**
  String get photoStoryDownToTheBuilding;

  /// tools/photo_story.dart
  ///
  /// In en, this message translates to:
  /// **'Android hid the location.'**
  String get photoStoryAndroidHidTheLocation;

  /// tools/photo_story.dart
  ///
  /// In en, this message translates to:
  /// **'The original may still carry it.'**
  String get photoStoryTheOriginalMayStill;

  /// tools/photo_story.dart
  ///
  /// In en, this message translates to:
  /// **'No location in this one.'**
  String get photoStoryNoLocationInThis;

  /// tools/photo_story.dart
  ///
  /// In en, this message translates to:
  /// **'It still says plenty.'**
  String get photoStoryItStillSaysPlenty;

  /// tools/photo_story.dart
  ///
  /// In en, this message translates to:
  /// **'This one knows nothing.'**
  String get photoStoryThisOneKnowsNothing;

  /// tools/photo_story.dart
  ///
  /// In en, this message translates to:
  /// **'Nothing to remove.'**
  String get photoStoryNothingToRemove;

  /// tools/qr_payload.dart
  ///
  /// In en, this message translates to:
  /// **'OPENS A LINK'**
  String get qrPayloadOpensALink;

  /// tools/qr_payload.dart
  ///
  /// In en, this message translates to:
  /// **'OPENS {host}'**
  String qrPayloadOpens(Object host);

  /// tools/qr_payload.dart
  ///
  /// In en, this message translates to:
  /// **'SHOWS A NOTE'**
  String get qrPayloadShowsANote;

  /// tools/qr_payload.dart
  ///
  /// In en, this message translates to:
  /// **'SCAN TO JOIN'**
  String get qrPayloadScanToJoin;

  /// tools/qr_payload.dart
  ///
  /// In en, this message translates to:
  /// **'SCAN TO JOIN · {oneLine}'**
  String qrPayloadScanToJoin2(Object oneLine);

  /// tools/qr_payload.dart
  ///
  /// In en, this message translates to:
  /// **'A network name is 32 characters at most.'**
  String get qrPayloadANetworkNameIs;

  /// tools/qr_payload.dart
  ///
  /// In en, this message translates to:
  /// **'A Wi-Fi password has at least 8 characters.'**
  String get qrPayloadAWiFiPassword;

  /// tools/qr_payload.dart
  ///
  /// In en, this message translates to:
  /// **'SAVES A CONTACT'**
  String get qrPayloadSavesAContact;

  /// tools/qr_payload.dart
  ///
  /// In en, this message translates to:
  /// **'WRITES AN EMAIL'**
  String get qrPayloadWritesAnEmail;

  /// tools/qr_payload.dart
  ///
  /// In en, this message translates to:
  /// **'That does not look like an email address.'**
  String get qrPayloadThatDoesNotLook;

  /// tools/qr_payload.dart
  ///
  /// In en, this message translates to:
  /// **'CALLS A NUMBER'**
  String get qrPayloadCallsANumber;

  /// tools/qr_payload.dart
  ///
  /// In en, this message translates to:
  /// **'WRITES A TEXT'**
  String get qrPayloadWritesAText;

  /// tools/qr_payload.dart
  ///
  /// In en, this message translates to:
  /// **'OPENS A MAP'**
  String get qrPayloadOpensAMap;

  /// tools/qr_payload.dart
  ///
  /// In en, this message translates to:
  /// **'Latitude runs from -90 to 90, longitude from -180 to 180.'**
  String get qrPayloadLatitudeRunsFrom90;

  /// tools/qr_payload.dart
  ///
  /// In en, this message translates to:
  /// **'PAY THIS ADDRESS'**
  String get qrPayloadPayThisAddress;

  /// tools/qr_payload.dart
  ///
  /// In en, this message translates to:
  /// **'A bitcoin address is letters and digits only.'**
  String get qrPayloadABitcoinAddressIs;

  /// tools/qr_payload.dart
  ///
  /// In en, this message translates to:
  /// **'The amount is in BTC, with up to 8 decimals.'**
  String get qrPayloadTheAmountIsIn;

  /// vouch_text.dart
  ///
  /// In en, this message translates to:
  /// **'{names} and {names2}'**
  String vouchTextAnd(Object names, Object names2);

  /// vouch_text.dart
  ///
  /// In en, this message translates to:
  /// **'{names}, {names2} and {rest, plural, one{{rest} other} other{{rest} others}} you know'**
  String vouchTextAndOtherYouKnow(Object names, Object names2, int rest);

  /// vouch_text.dart
  ///
  /// In en, this message translates to:
  /// **'Vouched by {vouchNames}'**
  String vouchTextVouchedBy(Object vouchNames);

  /// vouch_text.dart
  ///
  /// In en, this message translates to:
  /// **'Introduced by {vouchNames}'**
  String vouchTextIntroducedBy(Object vouchNames);

  /// vouch_text.dart
  ///
  /// In en, this message translates to:
  /// **'This shares {a}\'s address with {b}'**
  String vouchTextThisSharesSAddress(Object a, Object b);

  /// widgets/boot_failed.dart
  ///
  /// In en, this message translates to:
  /// **'Kryfo could not start'**
  String get bootFailedKryfoCouldNotStart;

  /// widgets/boot_failed.dart
  ///
  /// In en, this message translates to:
  /// **'This is a fault on this device, not the network. Tor is not involved.'**
  String get bootFailedThisIsAFault;

  /// widgets/boot_failed.dart
  ///
  /// In en, this message translates to:
  /// **'Your phone\'s key storage stopped answering. Closing and reopening Kryfo usually fixes this.'**
  String get bootFailedKeysDidNotAnswer;

  /// bootFailedKeysDidNotAnswer as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'This computer\'s key storage stopped answering. Closing and reopening Kryfo usually fixes this.'**
  String get bootFailedKeysDidNotAnswerDesk;

  /// widgets/boot_failed.dart
  ///
  /// In en, this message translates to:
  /// **'Close and reopen Kryfo'**
  String get bootFailedCloseAndReopen;

  /// widgets/boot_failed.dart: the start error screen, the ways out when trying again does not help
  ///
  /// In en, this message translates to:
  /// **'If trying again does not help'**
  String get bootFailedStillStuck;

  /// widgets/boot_failed.dart: the start error screen, the ways out when trying again does not help
  ///
  /// In en, this message translates to:
  /// **'Restore a backup'**
  String get bootFailedRestoreBackup;

  /// widgets/boot_failed.dart: the start error screen, the ways out when trying again does not help
  ///
  /// In en, this message translates to:
  /// **'Start fresh'**
  String get bootFailedStartFresh;

  /// widgets/boot_failed.dart: the start error screen, the ways out when trying again does not help
  ///
  /// In en, this message translates to:
  /// **'Start fresh?'**
  String get bootFailedStartFreshTitle;

  /// widgets/boot_failed.dart: the start error screen, the ways out when trying again does not help
  ///
  /// In en, this message translates to:
  /// **'This deletes everything Kryfo keeps on this phone: chats, contacts, media, hidden chats and your three words. A backup file saved somewhere else is not touched.'**
  String get bootFailedStartFreshLine;

  /// bootFailedStartFreshLine as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'This deletes everything Kryfo keeps on this computer: chats, contacts, media, hidden chats and your three words. A backup file saved somewhere else is not touched.'**
  String get bootFailedStartFreshLineDesk;

  /// widgets/boot_failed.dart: the start error screen, the ways out when trying again does not help
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get bootFailedStartFreshNext;

  /// widgets/boot_failed.dart: the start error screen, the ways out when trying again does not help
  ///
  /// In en, this message translates to:
  /// **'Delete everything on this phone?'**
  String get bootFailedStartFreshSure;

  /// bootFailedStartFreshSure as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Delete everything on this computer?'**
  String get bootFailedStartFreshSureDesk;

  /// widgets/boot_failed.dart: the start error screen, the ways out when trying again does not help
  ///
  /// In en, this message translates to:
  /// **'This cannot be undone. Kryfo closes and opens again as a new install.'**
  String get bootFailedStartFreshSureLine;

  /// widgets/boot_failed.dart: the start error screen, the ways out when trying again does not help
  ///
  /// In en, this message translates to:
  /// **'Delete and start fresh'**
  String get bootFailedStartFreshYes;

  /// widgets/kryfo_link_text.dart
  ///
  /// In en, this message translates to:
  /// **'That link is not one Kryfo can read'**
  String get kryfoLinkTextThatLinkIsNot;

  /// widgets/kryfo_link_text.dart
  ///
  /// In en, this message translates to:
  /// **'Add {who}?'**
  String kryfoLinkTextAdd(Object who);

  /// widgets/kryfo_link_text.dart
  ///
  /// In en, this message translates to:
  /// **'This is an invite to talk to {who}. Add them only if you know where the link came from.'**
  String kryfoLinkTextThisIsAnInvite(Object who);

  /// widgets/kryfo_link_text.dart
  ///
  /// In en, this message translates to:
  /// **'Add them'**
  String get kryfoLinkTextAddThem;

  /// widgets/kryfo_link_text.dart
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get kryfoLinkTextNotNow;

  /// widgets/kryfo_link_text.dart: an invite opened from outside names a contact already here, on the same key
  ///
  /// In en, this message translates to:
  /// **'You already have {who}'**
  String kryfoLinkTextYouAlreadyHave(Object who);

  /// widgets/kryfo_link_text.dart: an invite opened from outside gives words the person uses as the name of another contact
  ///
  /// In en, this message translates to:
  /// **'You call someone in your chats {who}. This link is from someone else. Add them only if you know where it came from.'**
  String kryfoLinkTextSomeoneElse(Object who);

  /// widgets/kryfo_link_text.dart
  ///
  /// In en, this message translates to:
  /// **'Join {roomName}'**
  String kryfoLinkTextJoin(Object roomName);

  /// widgets/kryfo_link_text.dart
  ///
  /// In en, this message translates to:
  /// **'Kryfo link'**
  String get kryfoLinkTextKryfoLink;

  /// widgets/kryfo_link_text.dart
  ///
  /// In en, this message translates to:
  /// **'Add {who}'**
  String kryfoLinkTextAdd2(Object who);

  /// widgets/kryfo_link_text.dart
  ///
  /// In en, this message translates to:
  /// **'Burner room'**
  String get kryfoLinkTextBurnerRoom;

  /// widgets/kryfo_link_text.dart
  ///
  /// In en, this message translates to:
  /// **'This room has closed'**
  String get kryfoLinkTextThisRoomHasClosed;

  /// widgets/kryfo_link_text.dart
  ///
  /// In en, this message translates to:
  /// **'Closes in {time}'**
  String kryfoLinkTextClosesIn(Object time);

  /// widgets/kryfo_link_text.dart: a burner room link; cap is how many people can join
  ///
  /// In en, this message translates to:
  /// **'{cap, plural, other{Closes in {time} · up to {cap}}}'**
  String kryfoLinkTextClosesInUpTo(int cap, Object time);

  /// widgets/kryfo_link_text.dart
  ///
  /// In en, this message translates to:
  /// **'Join'**
  String get kryfoLinkTextJoin2;

  /// widgets/kryfo_link_text.dart
  ///
  /// In en, this message translates to:
  /// **'You join under a key made for this room. Nobody in it sees your three words.'**
  String get kryfoLinkTextYouJoinUnderA;

  /// widgets/link_stub.dart
  ///
  /// In en, this message translates to:
  /// **'Fetched over Tor · by your device'**
  String get linkStubFetchedOverTorBy;

  /// widgets/link_stub.dart
  ///
  /// In en, this message translates to:
  /// **'Fetched over Tor · by their device'**
  String get linkStubFetchedOverTorByTheirDevice;

  /// widgets/media_bubbles.dart
  ///
  /// In en, this message translates to:
  /// **'{bytes} B'**
  String mediaBubblesB(Object bytes);

  /// widgets/media_bubbles.dart
  ///
  /// In en, this message translates to:
  /// **'{bytes} KB'**
  String mediaBubblesKb(Object bytes);

  /// widgets/media_bubbles.dart
  ///
  /// In en, this message translates to:
  /// **'{bytes} MB'**
  String mediaBubblesMb(Object bytes);

  /// widgets/media_bubbles.dart
  ///
  /// In en, this message translates to:
  /// **'FILE'**
  String get mediaBubblesFile;

  /// widgets/media_bubbles.dart
  ///
  /// In en, this message translates to:
  /// **'Audio unavailable'**
  String get mediaBubblesAudioUnavailable;

  /// widgets/media_bubbles.dart
  ///
  /// In en, this message translates to:
  /// **'Hidden'**
  String get mediaBubblesHidden;

  /// widgets/media_bubbles.dart: what a screen reader says of a voice note while it plays
  ///
  /// In en, this message translates to:
  /// **'Playing'**
  String get mediaBubblesPlaying;

  /// widgets/media_bubbles.dart
  ///
  /// In en, this message translates to:
  /// **'Send photo'**
  String get mediaBubblesSendPhoto;

  /// widgets/media_bubbles.dart
  ///
  /// In en, this message translates to:
  /// **'Add a caption…'**
  String get mediaBubblesAddACaption;

  /// widgets/motion.dart
  ///
  /// In en, this message translates to:
  /// **'STANDBY'**
  String get motionStandby;

  /// widgets/motion.dart
  ///
  /// In en, this message translates to:
  /// **'CONNECTING'**
  String get motionConnecting;

  /// widgets/motion.dart
  ///
  /// In en, this message translates to:
  /// **'BUILDING'**
  String get motionBuilding;

  /// widgets/motion.dart
  ///
  /// In en, this message translates to:
  /// **'PUBLISHING'**
  String get motionPublishing;

  /// widgets/motion.dart
  ///
  /// In en, this message translates to:
  /// **'READY'**
  String get motionReady;

  /// widgets/motion.dart
  ///
  /// In en, this message translates to:
  /// **'Preparing to connect'**
  String get motionPreparingToConnect;

  /// widgets/motion.dart
  ///
  /// In en, this message translates to:
  /// **'Finding a private path'**
  String get motionFindingAPrivatePath;

  /// widgets/motion.dart
  ///
  /// In en, this message translates to:
  /// **'Carving the path'**
  String get motionCarvingThePath;

  /// widgets/motion.dart
  ///
  /// In en, this message translates to:
  /// **'Announcing your arrival'**
  String get motionAnnouncingYourArrival;

  /// widgets/motion.dart
  ///
  /// In en, this message translates to:
  /// **'You\'re anonymous'**
  String get motionYouReAnonymous;

  /// widgets/motion.dart
  ///
  /// In en, this message translates to:
  /// **'Ready to chat'**
  String get motionReadyToChat;

  /// widgets/motion.dart
  ///
  /// In en, this message translates to:
  /// **'Tor is starting in the background. This graph lights up as the connection forms.'**
  String get motionTorIsStartingIn;

  /// widgets/motion.dart
  ///
  /// In en, this message translates to:
  /// **'Making a fresh route through anonymous relays.'**
  String get motionMakingAFreshRoute;

  /// widgets/motion.dart
  ///
  /// In en, this message translates to:
  /// **'Bouncing through relays so no one can trace this back to you.'**
  String get motionBouncingThroughRelaysSo;

  /// widgets/motion.dart
  ///
  /// In en, this message translates to:
  /// **'Telling the network you\'re online, without revealing where.'**
  String get motionTellingTheNetworkYou;

  /// widgets/motion.dart
  ///
  /// In en, this message translates to:
  /// **'Your ip is hidden. Only people with your Kryfo can reach you.'**
  String get motionYourIpIsHidden;

  /// widgets/motion.dart
  ///
  /// In en, this message translates to:
  /// **'Messages already go out through Tor. Your private address finishes in the background.'**
  String get motionAddressFinishing;

  /// widgets/motion.dart
  ///
  /// In en, this message translates to:
  /// **'building'**
  String get motionBuilding2;

  /// widgets/motion.dart
  ///
  /// In en, this message translates to:
  /// **'open'**
  String get motionOpen;

  /// widgets/motion.dart
  ///
  /// In en, this message translates to:
  /// **'live'**
  String get motionLive;

  /// widgets/motion.dart
  ///
  /// In en, this message translates to:
  /// **'Circuit · *{circuit}*'**
  String motionCircuit(Object circuit);

  /// widgets/motion.dart
  ///
  /// In en, this message translates to:
  /// **'Delivered'**
  String get motionDelivered;

  /// widgets/motion.dart
  ///
  /// In en, this message translates to:
  /// **'Sent'**
  String get motionSent;

  /// widgets/motion.dart
  ///
  /// In en, this message translates to:
  /// **'1 hop'**
  String get motion1Hop;

  /// widgets/motion.dart
  ///
  /// In en, this message translates to:
  /// **'3 hops'**
  String get motion3Hops;

  /// widgets/moved_strip.dart
  ///
  /// In en, this message translates to:
  /// **'This Kryfo has moved to another device. Nothing sent from here reaches anyone.'**
  String get movedStripThisKryfoHasMoved;

  /// widgets/nav_bar.dart
  ///
  /// In en, this message translates to:
  /// **'Chats'**
  String get navBarChats;

  /// widgets/nav_bar.dart
  ///
  /// In en, this message translates to:
  /// **'Tools'**
  String get navBarTools;

  /// widgets/nav_bar.dart
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get navBarSupport;

  /// widgets/nav_bar.dart
  ///
  /// In en, this message translates to:
  /// **'Me'**
  String get navBarMe;

  /// widgets/pair_code_panel.dart
  ///
  /// In en, this message translates to:
  /// **'Putting your invite in place'**
  String get pairCodePanelPuttingYourInviteIn;

  /// widgets/pair_code_panel.dart
  ///
  /// In en, this message translates to:
  /// **'Your invite is not ready yet'**
  String get pairCodePanelYourInviteIsNot;

  /// widgets/pair_code_panel.dart
  ///
  /// In en, this message translates to:
  /// **'Working'**
  String get pairCodePanelWorking;

  /// widgets/pair_code_panel.dart: where the six digits were, once their ten minutes are over
  ///
  /// In en, this message translates to:
  /// **'That code burned. Make a new one when they\'re ready.'**
  String get pairCodePanelBurned;

  /// widgets/pair_code_panel.dart
  ///
  /// In en, this message translates to:
  /// **'Code copied'**
  String get pairCodePanelCodeCopied;

  /// widgets/pair_code_panel.dart
  ///
  /// In en, this message translates to:
  /// **'Burns in {mm}:{ss}'**
  String pairCodePanelBurnsIn(Object mm, Object ss);

  /// widgets/pair_code_panel.dart
  ///
  /// In en, this message translates to:
  /// **'They tap add, choose code, and type these.'**
  String get pairCodePanelTheyTapAddChoose;

  /// widgets/pins.dart
  ///
  /// In en, this message translates to:
  /// **'Pinned messages · {count}'**
  String pinsPinnedMessages(Object count);

  /// widgets/pins.dart
  ///
  /// In en, this message translates to:
  /// **'Pinned messages'**
  String get pinsPinnedMessages2;

  /// widgets/pins.dart
  ///
  /// In en, this message translates to:
  /// **'Photo'**
  String get pinsPhoto;

  /// widgets/pins.dart
  ///
  /// In en, this message translates to:
  /// **'Voice message'**
  String get pinsVoiceMessage;

  /// widgets/pins.dart
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get pinsMessage;

  /// widgets/pins.dart
  ///
  /// In en, this message translates to:
  /// **'Today · {hm}'**
  String pinsToday(Object hm);

  /// widgets/pins.dart
  ///
  /// In en, this message translates to:
  /// **'Pinned'**
  String get pinsPinned;

  /// widgets/pins.dart
  ///
  /// In en, this message translates to:
  /// **'{pinsLength} of {kMaxPins}'**
  String pinsOf(Object pinsLength, Object kMaxPins);

  /// widgets/pins.dart
  ///
  /// In en, this message translates to:
  /// **'Nothing pinned here yet. Hold a message and choose Pin, and it waits here for everyone in the chat.'**
  String get pinsNothingPinnedHereYet;

  /// widgets/pins.dart
  ///
  /// In en, this message translates to:
  /// **'Jump'**
  String get pinsJump;

  /// widgets/pins.dart
  ///
  /// In en, this message translates to:
  /// **'Unpin'**
  String get pinsUnpin;

  /// widgets/preview_strip.dart
  ///
  /// In en, this message translates to:
  /// **'{domainOf} · fetched over Tor'**
  String previewStripFetchedOverTor(Object domainOf);

  /// widgets/preview_strip.dart
  ///
  /// In en, this message translates to:
  /// **'Drop the preview'**
  String get previewStripDropThePreview;

  /// widgets/preview_strip.dart
  ///
  /// In en, this message translates to:
  /// **'Add preview'**
  String get previewStripAddPreview;

  /// widgets/preview_strip.dart
  ///
  /// In en, this message translates to:
  /// **'Fetching over Tor…'**
  String get previewStripFetchingOverTor;

  /// widgets/tool_parts.dart
  ///
  /// In en, this message translates to:
  /// **'{bytes} B'**
  String toolPartsB(Object bytes);

  /// widgets/tool_parts.dart
  ///
  /// In en, this message translates to:
  /// **'{bytes} KB'**
  String toolPartsKb(Object bytes);

  /// widgets/tool_parts.dart
  ///
  /// In en, this message translates to:
  /// **'{mb} MB'**
  String toolPartsMb(Object mb);

  /// widgets/tor_boot_splash.dart
  ///
  /// In en, this message translates to:
  /// **'No shortcuts, no traces'**
  String get torBootSplashNoShortcutsNoTraces;

  /// widgets/tor_boot_splash.dart
  ///
  /// In en, this message translates to:
  /// **'The network that keeps you private is warming up'**
  String get torBootSplashTheNetworkThatKeeps;

  /// widgets/tor_boot_splash.dart
  ///
  /// In en, this message translates to:
  /// **'Made on this phone. Nothing is sent anywhere.'**
  String get torBootSplashMadeOnThisPhone;

  /// torBootSplashMadeOnThisPhone as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Made on this computer. Nothing is sent anywhere.'**
  String get torBootSplashMadeOnThisPhoneDesk;

  /// widgets/tor_boot_splash.dart
  ///
  /// In en, this message translates to:
  /// **'First launch takes a moment · only on startup'**
  String get torBootSplashFirstLaunchTakesA;

  /// widgets/tor_boot_splash.dart
  ///
  /// In en, this message translates to:
  /// **'This is taking longer than usual'**
  String get torBootSplashTakingLonger;

  /// widgets/tor_boot_splash.dart
  ///
  /// In en, this message translates to:
  /// **'Entry'**
  String get torBootSplashHopEntry;

  /// widgets/tor_boot_splash.dart
  ///
  /// In en, this message translates to:
  /// **'Middle'**
  String get torBootSplashHopMiddle;

  /// widgets/tor_boot_splash.dart
  ///
  /// In en, this message translates to:
  /// **'Exit'**
  String get torBootSplashHopExit;

  /// widgets/video_bubble.dart
  ///
  /// In en, this message translates to:
  /// **'Nothing here opens that · sharing instead'**
  String get videoBubbleNothingHereOpensThat;

  /// widgets/video_bubble.dart
  ///
  /// In en, this message translates to:
  /// **'{b} MB'**
  String videoBubbleMb(Object b);

  /// widgets/video_bubble.dart
  ///
  /// In en, this message translates to:
  /// **'{b} KB'**
  String videoBubbleKb(Object b);

  /// widgets/video_bubble.dart
  ///
  /// In en, this message translates to:
  /// **'Video'**
  String get videoBubbleVideo;

  /// notifications.dart
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get notificationsChannelName;

  /// screens/camera_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get cameraClose;

  /// screens/camera_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Flash'**
  String get cameraFlash;

  /// screens/camera_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Photo'**
  String get cameraPhoto;

  /// screens/camera_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Video'**
  String get cameraVideo;

  /// screens/camera_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Retake'**
  String get cameraRetake;

  /// screens/seen_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Introductions'**
  String get seenIntroductions;

  /// screens/donate_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get donateAddress;

  /// screens/donate_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get donateCopy;

  /// screens/donate_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get donateDone;

  /// screens/donate_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Supporter'**
  String get donateTierSupporter;

  /// screens/donate_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Patron'**
  String get donateTierPatron;

  /// screens/donate_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Guardian'**
  String get donateTierGuardian;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Block'**
  String get chatBlock;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Decline'**
  String get chatDecline;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get chatAccept;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Connecting'**
  String get bridgesConnecting;

  /// screens/restore_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Made'**
  String get restoreMade;

  /// screens/restore_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Contacts'**
  String get restoreContacts;

  /// screens/restore_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get restoreMessages;

  /// screens/restore_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Attachments'**
  String get restoreAttachments;

  /// screens/restore_screen.dart: what comes back, a label beside the number of hidden chats (lowercase like contacts and messages)
  ///
  /// In en, this message translates to:
  /// **'Hidden chats'**
  String get restoreHiddenChats;

  /// screens/restore_screen.dart: what follows a restore of a backup that holds hidden chats
  ///
  /// In en, this message translates to:
  /// **'Your hidden chats, under a new hidden chats PIN you choose at the end.'**
  String get restoreHiddenFollow;

  /// screens/pin_flow_screen.dart: after a restore of a backup that holds hidden chats
  ///
  /// In en, this message translates to:
  /// **'This backup holds hidden chats. Choose a hidden chats PIN for them.'**
  String get restoreChooseHiddenPin;

  /// screens/pin_flow_screen.dart: after a restore of a backup that holds hidden chats, when there is no app lock yet
  ///
  /// In en, this message translates to:
  /// **'Hidden chats need the app lock, so Kryfo gets a PIN of its own first.'**
  String get restoreHiddenLockFirst;

  /// screens/profile_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Identity'**
  String get profileIdentity;

  /// screens/avatar_picker_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Shape'**
  String get avatarPickerShape;

  /// screens/avatar_picker_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Colour'**
  String get avatarPickerColour;

  /// screens/avatar_picker_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Turn'**
  String get avatarPickerTurn;

  /// screens/avatar_picker_screen.dart: what a screen reader says of one option in a row, what is the row's name (shape, colour, turn)
  ///
  /// In en, this message translates to:
  /// **'{what}, {n} of {count}'**
  String avatarPickerOption(String what, int n, int count);

  /// screens/avatar_picker_screen.dart: what a screen reader says of the shape option that keeps the initial drawn from your id
  ///
  /// In en, this message translates to:
  /// **'Your initial'**
  String get avatarPickerYourInitial;

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get transportStatus;

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Bootstrap'**
  String get transportBootstrap;

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Network'**
  String get transportNetwork;

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Connectivity'**
  String get transportConnectivity;

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Relays'**
  String get transportRelays;

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Traffic'**
  String get transportTraffic;

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Contacts'**
  String get transportContacts;

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Known'**
  String get transportKnown;

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Listening'**
  String get transportListening;

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Memory'**
  String get transportMemory;

  /// screens/settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get settingsConnected;

  /// screens/settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'On'**
  String get settingsOn;

  /// screens/settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get settingsOff;

  /// screens/settings_screen.dart: light cover traffic on, and not running right now
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get settingsPaused;

  /// screens/settings_screen.dart: light cover traffic on, paused because Fast mode skips Tor
  ///
  /// In en, this message translates to:
  /// **'Paused in Fast mode'**
  String get settingsCoverFast;

  /// screens/settings_screen.dart: light cover traffic on, paused because delivery is not Always on (the delivery mode's name)
  ///
  /// In en, this message translates to:
  /// **'Needs Always on'**
  String get settingsCoverAlwaysOn;

  /// screens/settings_screen.dart: light cover traffic on, paused while android's data saver is on
  ///
  /// In en, this message translates to:
  /// **'Paused while data saver is on'**
  String get settingsCoverSaver;

  /// screens/settings_screen.dart: light cover traffic on, paused for up to a month after a push delivery mode (helper app or google push)
  ///
  /// In en, this message translates to:
  /// **'Paused for a while after push'**
  String get settingsCoverPush;

  /// screens/settings_screen.dart: light cover traffic on, paused while the phone has no network
  ///
  /// In en, this message translates to:
  /// **'Paused while offline'**
  String get settingsCoverOffline;

  /// screens/settings_screen.dart: light cover traffic on, waiting for our servers to support it, or its first run
  ///
  /// In en, this message translates to:
  /// **'Starting…'**
  String get settingsCoverStarting;

  /// cover row: the line under the label while it waits for our servers or its first run
  ///
  /// In en, this message translates to:
  /// **'Waiting for our servers to be ready'**
  String get settingsCoverStartingLine;

  /// screen reader label of the info mark after Light cover traffic
  ///
  /// In en, this message translates to:
  /// **'About light cover traffic'**
  String get coverInfoLabel;

  /// cover info sheet: what it does
  ///
  /// In en, this message translates to:
  /// **'Sends small dummy messages to your own inbox while Kryfo is in use, so your real messages are harder to spot.'**
  String get coverInfoBody;

  /// cover info sheet: header of the conditions
  ///
  /// In en, this message translates to:
  /// **'It runs when:'**
  String get coverInfoRunsWhen;

  /// cover info sheet: condition
  ///
  /// In en, this message translates to:
  /// **'Private mode is on'**
  String get coverInfoPrivate;

  /// cover info sheet: condition
  ///
  /// In en, this message translates to:
  /// **'Data saver is off'**
  String get coverInfoSaverOff;

  /// cover info sheet: condition, the same words on every platform
  ///
  /// In en, this message translates to:
  /// **'Kryfo is open (or in the tray on PC)'**
  String get coverInfoOpen;

  /// cover info sheet: the button that closes it
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get coverInfoGotIt;

  /// screen reader: a condition met now
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get coverInfoMet;

  /// screen reader: a condition not met now
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get coverInfoNotMet;

  /// screens/settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get settingsNotifications;

  /// screens/settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get settingsPrivacy;

  /// screens/settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Security'**
  String get settingsSecurity;

  /// screens/settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Backup'**
  String get settingsBackup;

  /// screens/settings_screen.dart: the backup line of your protections, its label
  ///
  /// In en, this message translates to:
  /// **'Backup'**
  String get settingsProtectBackup;

  /// screens/settings_screen.dart: the backup line of your protections when no backup was made on this side
  ///
  /// In en, this message translates to:
  /// **'Not yet'**
  String get settingsBackupNotYet;

  /// screens/settings_screen.dart: the backup line of your protections, a backup made today
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get settingsBackupToday;

  /// screens/settings_screen.dart: the backup line of your protections, a backup made yesterday
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get settingsBackupYesterday;

  /// screens/settings_screen.dart: the backup line of your protections, days since the last backup (2 to 30)
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} day ago} other{{count} days ago}}'**
  String settingsBackupDaysAgo(int count);

  /// screens/settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Voice'**
  String get settingsVoice;

  /// screens/settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get settingsAbout;

  /// screens/wallpaper_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'Gradients'**
  String get wallpaperGradients;

  /// screens/wallpaper_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'Patterns'**
  String get wallpaperPatterns;

  /// screens/wallpaper_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'Moods'**
  String get wallpaperMoods;

  /// widgets/confirm_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'Keep'**
  String get confirmSheetKeep;

  /// widgets/confirm_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get confirmSheetSave;

  /// widgets/confirm_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get confirmSheetCancel;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Found a volunteer, connecting'**
  String get bridgesFoundAVolunteer;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Scan a bridge code'**
  String get bridgesScanABridgeCode;

  /// screens/settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Bridges, for networks that block Tor'**
  String get settingsBridgesForNetworksThat;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t reach the Tor Project'**
  String get bridgesCouldNotReachTheTor;

  /// widgets/tor_boot_splash.dart
  ///
  /// In en, this message translates to:
  /// **'Connect'**
  String get torBootSplashConnect;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Offline'**
  String get bridgesOffline;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Nothing got through'**
  String get bridgesNothingGotThrough;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Paste a bridge'**
  String get bridgesPasteABridge;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Kryfo can ask the Tor Project for a bridge to get around it.'**
  String get bridgesKryfoCanAskThe;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Not needed right now'**
  String get bridgesNotNeededRightNow;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Built-in bridges'**
  String get bridgesBuiltInBridges;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Kryfo can get around Tor blocks now'**
  String get bridgesKryfoCanGetAround;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'That\'s not a bridge line'**
  String get bridgesThatSNotABridge;

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Last error'**
  String get transportBridgeError;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Direct'**
  String get bridgesDirect;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Asking the Tor Project what works here…'**
  String get bridgesAskingTheTorProject;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'None of these are bridge lines Kryfo understands.'**
  String get bridgesNoneOfTheseAre;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Automatic'**
  String get bridgesAutomatic;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Straight to Tor, no bridge needed'**
  String get bridgesStraightToTor;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Kryfo connects as soon as you\'re back online.'**
  String get bridgesKryfoConnectsAsSoon;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get bridgesMore;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Trying another way… ({attempt} of {attempts})'**
  String bridgesTryingAnotherWayOf(String attempt, String attempts);

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Looking for a volunteer'**
  String get bridgesLookingForAVolunteer;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Fastest where Tor isn\'t blocked. Kryfo never connects outside Tor.'**
  String get bridgesFastestWhereTorIsnt;

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Phase'**
  String get transportBridgePhase;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Asleep between check-ins'**
  String get bridgesAsleepBetweenCheckIns;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Through a bridge'**
  String get bridgesThroughABridge;

  /// bridge_mode.dart: tor connected, asking moat for fresh webtunnel lines
  ///
  /// In en, this message translates to:
  /// **'Asking the Tor Project for a fresh bridge'**
  String get bridgesAskingForAFreshBridge;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'built-in'**
  String get bridgesBuiltIn;

  /// bridgesPasteOrScanALine as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Paste a line from the Tor Project or someone you trust.'**
  String get bridgesPasteOrScanALineDesk;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get bridgesDetails;

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Bridges'**
  String get transportBridgeMode;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Your bridge couldn\'t start'**
  String get bridgesYourBridgeCouldNot;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Kryfo stays offline rather than connect without it.'**
  String get bridgesKryfoStaysOfflineRather;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Sign in to this Wi-Fi'**
  String get bridgesSignInToThisWifi;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'This network wants a sign-in first. Once you\'re in, Kryfo connects.'**
  String get bridgesThisNetworkWantsA;

  /// bridgesThisNetworkWantsA as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'This network wants a sign-in first. Sign in from your browser, or check the computer\'s network connection. Once you\'re in, Kryfo connects.'**
  String get bridgesThisNetworkWantsADesk;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Waiting for Wi-Fi sign-in'**
  String get bridgesWaitingForWifiSignIn;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Open Wi-Fi settings'**
  String get bridgesOpenWifiSettings;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Using built-in bridges'**
  String get bridgesUsingBuiltIn;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Using Snowflake'**
  String get bridgesUsingSnowflake;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Using bridges from the Tor Project'**
  String get bridgesUsingTorProject;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Bridge removed'**
  String get bridgesBridgeRemoved;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get bridgesUndo;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Remove bridge {n}'**
  String bridgesRemoveBridgeN(String n);

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Turn on automatic'**
  String get bridgesTurnOnAutomatic;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Paste a bridge line'**
  String get bridgesPasteABridgeLine;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'In use'**
  String get bridgesInUse;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Paste a bridge line, or scan its code. Take lines from the Tor Project or from people you know.'**
  String get bridgesPasteTheLineThey;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Your mode doesn\'t use Tor. These choices apply when you switch back.'**
  String get bridgesYouReOnAMode;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Paste or scan a line from the Tor Project or someone you trust.'**
  String get bridgesPasteOrScanALine;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Nothing yet'**
  String get bridgesNothingYet;

  /// widgets/tor_boot_splash.dart
  ///
  /// In en, this message translates to:
  /// **'If Tor is blocked or watched where you are, Kryfo can start through a bridge instead.'**
  String get torBootSplashIfTorIsBlocked;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Scan a code'**
  String get bridgesScanACode;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Switch to automatic'**
  String get bridgesSwitchToAutomatic;

  /// bridge_mode.dart: the status line's head on home and the connection page when tor or our servers say the phone's clock is off. nothing connects in any mode until it is fixed
  ///
  /// In en, this message translates to:
  /// **'Your phone\'s date or time looks wrong'**
  String get bridgesClockWrong;

  /// bridgesClockWrong as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Your computer\'s date or time looks wrong'**
  String get bridgesClockWrongDesk;

  /// bridge_mode.dart: under bridgesClockWrong
  ///
  /// In en, this message translates to:
  /// **'Fix it in your phone\'s settings.'**
  String get bridgesClockWrongFix;

  /// bridgesClockWrongFix as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Fix it in your computer\'s settings.'**
  String get bridgesClockWrongFixDesk;

  /// widgets/tor_boot_splash.dart
  ///
  /// In en, this message translates to:
  /// **'Tor is blocked or watched here'**
  String get torBootSplashTorIsBlockedHere;

  /// screens/bridge_sheets.dart: title of the sheet after Tor is blocked or watched here on a new install's first start
  ///
  /// In en, this message translates to:
  /// **'Start through a bridge'**
  String get torBootSplashStartThroughABridge;

  /// screens/bridge_sheets.dart: under the title of the sheet after Tor is blocked or watched here; the next screen is the bridges screen
  ///
  /// In en, this message translates to:
  /// **'Kryfo never tries Tor plainly here. It finds a bridge that works, or you can pick your own next.'**
  String get torBootSplashNeverTriesTorPlainly;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Trying another way…'**
  String get bridgesTryingAnotherWay;

  /// bridge_mode.dart: the status line's detail while automatic has no way in yet, as after a wake, under Connecting…
  ///
  /// In en, this message translates to:
  /// **'Finding a way in…'**
  String get bridgesFindingAWayIn;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Goes through a volunteer\'s computer. Hard to block, slow to start.'**
  String get bridgesGoesThroughAVolunteer;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Tor seems blocked on this network'**
  String get bridgesTorSeemsBlocked;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Tor is blocked on this network'**
  String get bridgesTorIsBlockedOnThis;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Kryfo couldn\'t read {count} of these lines} other{Kryfo couldn\'t read {count} of these lines}}'**
  String bridgesKryfoCouldNotRead(int count);

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Tor, no bridge'**
  String get bridgesTorNoBridge;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Kryfo finds a way that works where you are.'**
  String get bridgesKryfoFindsAWay;

  /// connection page, automatic picked while a tor vpn such as orbot seems to be on: it starts on a bridge
  ///
  /// In en, this message translates to:
  /// **'Inside a Tor VPN like Orbot, Kryfo starts on a bridge.'**
  String get bridgesTorVpnLine;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'This bridge isn\'t getting through'**
  String get bridgesThisBridgeIsnTGetting;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Bridges the Tor Project gave you earlier.'**
  String get bridgesBridgesTheTorProject;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Connecting…'**
  String get bridgesConnectingDots;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get bridgesNotNow;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Bridges that come with Kryfo (obfs4). Quick to try, often blocked.'**
  String get bridgesObfs4BridgesThatCome;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Your network may be limited'**
  String get bridgesYourNetworkMayBe;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Checking for messages…'**
  String get bridgesCheckingForMessages;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Saved lines'**
  String get bridgesSavedLines;

  /// bridgesPasteTheLineThey as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Paste a bridge line. Take lines from the Tor Project or from people you know.'**
  String get bridgesPasteTheLineTheyDesk;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'pasted'**
  String get bridgesPastedLower;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Almost there'**
  String get bridgesAlmostThere;

  /// screens/bridge_sheets.dart: the button when one bridge line is pasted or scanned
  ///
  /// In en, this message translates to:
  /// **'Use this bridge'**
  String get bridgesUseThisBridge;

  /// screens/bridge_sheets.dart: the button when two or more bridge lines are pasted or scanned; count is 2 or more
  ///
  /// In en, this message translates to:
  /// **'{count, plural, other{Use these {count} bridges}}'**
  String bridgesUseTheseBridges(int count);

  /// screens/transport_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Method'**
  String get transportBridgeMethod;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Point at the bridge\'s QR code'**
  String get bridgesPointAtTheBridge;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Connecting through your bridge…'**
  String get bridgesConnectingThroughYourBridge;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'This line is too long for Tor to use.'**
  String get bridgesThisLineIsTooLong;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Automatic finds a way by itself when Tor is blocked. To find a bridge, Kryfo may ask the Tor Project, if you agree.'**
  String get bridgesAutomaticFindsAWay;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'from the Tor Project'**
  String get bridgesFromTheTorProjectLower;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Bridges can stop working without warning. Automatic can find another way.'**
  String get bridgesBridgesGoDeadWithout;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'When Tor is blocked, Automatic asks the Tor Project what works in your country.'**
  String get bridgesWhenTorIsBlockedAutomatic;

  /// bridges screen: plain advice over the choices, the same for everyone, no country
  ///
  /// In en, this message translates to:
  /// **'Kryfo picks bridges automatically. Snowflake and WebTunnel work in most places. If one doesn\'t connect, try another, get a private bridge from the Tor Project, or ask a friend for a bridge line.'**
  String get bridgesPlainAdvice;

  /// bridges, friend sheet: over the paste box once automatic could not connect
  ///
  /// In en, this message translates to:
  /// **'Can\'t connect automatically? Get a private bridge from the Tor Project, then paste it below.'**
  String get bridgesPrivateHint;

  /// bridges, private bridge hint: the row label for bridges.torproject.org
  ///
  /// In en, this message translates to:
  /// **'Website'**
  String get bridgesPrivateWebsite;

  /// bridges, private bridge hint: the row label for bridges@torproject.org
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get bridgesPrivateEmail;

  /// bridges, private bridge hint: under the email address, which mail services the tor project answers
  ///
  /// In en, this message translates to:
  /// **'Send it from Gmail or Riseup'**
  String get bridgesPrivateEmailFrom;

  /// bridges, private bridge hint: the copy button's name, what is the address
  ///
  /// In en, this message translates to:
  /// **'Copy {what}'**
  String bridgesPrivateCopy(Object what);

  /// bridges, private bridge hint: toast after a copy, what is the address
  ///
  /// In en, this message translates to:
  /// **'{what} copied'**
  String bridgesPrivateCopied(Object what);

  /// bridges, private bridge hint: a screen reader's name for the tappable website, what is the address
  ///
  /// In en, this message translates to:
  /// **'Open {what}'**
  String bridgesPrivateOpen(Object what);

  /// bridges screen: switch, the network here is watched or blocks tor (the first-run answer)
  ///
  /// In en, this message translates to:
  /// **'My network is watched'**
  String get bridgesWatchedTitle;

  /// bridges screen: under the watched-network switch
  ///
  /// In en, this message translates to:
  /// **'Kryfo never tries Tor without a bridge.'**
  String get bridgesWatchedLine;

  /// speed and privacy: under fast while the network is marked watched
  ///
  /// In en, this message translates to:
  /// **'Your network can see you use Kryfo.'**
  String get bridgesWatchedFastCost;

  /// bridges screen: on the direct card while the network is marked watched
  ///
  /// In en, this message translates to:
  /// **'Your network can see you use Tor.'**
  String get bridgesWatchedDirectCost;

  /// bridges screen: toast when the watched switch moved the pick from direct to automatic
  ///
  /// In en, this message translates to:
  /// **'Now on Automatic, so Tor always starts on a bridge'**
  String get bridgesWatchedNowAuto;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Ask the Tor Project'**
  String get bridgesAskTorProject;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Too long for Tor to use'**
  String get bridgesTooLongForTor;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{method}, {from}'**
  String bridgesMethodFrom(String method, String from);

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Kryfo can\'t use this line'**
  String get bridgesKryfoCanTUseThis;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Try automatic'**
  String get bridgesTryAutomatic;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'No internet'**
  String get bridgesNoInternet;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Connection'**
  String get bridgesConnection;

  /// screens/bridges_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Get a bridge'**
  String get bridgesGetABridge;

  /// widgets/language_sheet.dart: the sheet title and the settings row
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageTitle;

  /// widgets/language_sheet.dart: the first choice: Kryfo uses the phone's language when it has it
  ///
  /// In en, this message translates to:
  /// **'Match phone'**
  String get languageMatchPhone;

  /// languageMatchPhone as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Match system'**
  String get languageMatchPhoneDesk;

  /// widgets/language_sheet.dart: the settings row's value; language is that language's own name, e.g. English
  ///
  /// In en, this message translates to:
  /// **'Match phone ({language})'**
  String languageMatchPhoneValue(Object language);

  /// languageMatchPhoneValue as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Match system ({language})'**
  String languageMatchPhoneValueDesk(Object language);

  /// widgets/language_sheet.dart: under the title when the sheet is opened from settings
  ///
  /// In en, this message translates to:
  /// **'Kryfo redraws in the new language and opens on your chats.'**
  String get languageRedrawLine;

  /// widgets/language_sheet.dart: what a screen reader says for the small language button on the first onboarding screen
  ///
  /// In en, this message translates to:
  /// **'Language: {language}'**
  String languageButton(Object language);

  /// android: the title of the notification that stays while Kryfo keeps its connection open. Kryfo is lowercase on purpose.
  ///
  /// In en, this message translates to:
  /// **'Kryfo is on'**
  String get androidServiceTitle;

  /// android: the text of that notification
  ///
  /// In en, this message translates to:
  /// **'Your encrypted line stays open so messages arrive'**
  String get androidServiceText;

  /// android: the name of that notification's channel in the phone's settings
  ///
  /// In en, this message translates to:
  /// **'Staying connected'**
  String get androidChannelName;

  /// android: the channel's description in the phone's settings
  ///
  /// In en, this message translates to:
  /// **'Keeps Kryfo connected so encrypted messages arrive while it is closed. Turning this off stops delivery.'**
  String get androidChannelDescription;

  /// widgets/video_viewer.dart: the play button on a video, and what a screen reader says for it
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get videoViewerPlay;

  /// widgets/video_viewer.dart: the pause button on a playing video (screen reader)
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get videoViewerPause;

  /// widgets/video_viewer.dart: the button once a video has played to the end (screen reader)
  ///
  /// In en, this message translates to:
  /// **'Play again'**
  String get videoViewerPlayAgain;

  /// widgets/video_viewer.dart: the phone's own player has no codec for this video
  ///
  /// In en, this message translates to:
  /// **'This phone can\'t play this video here.'**
  String get videoViewerCannotPlay;

  /// videoViewerCannotPlay as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'This computer can\'t play this video here.'**
  String get videoViewerCannotPlayDesk;

  /// widgets/video_viewer.dart: hands the video to another app when Kryfo cannot play it
  ///
  /// In en, this message translates to:
  /// **'Open in another app'**
  String get videoViewerOpenElsewhere;

  /// screens/photo_knows_screen.dart: the heading over the fields the app looked for in a file that turned out to carry none of them
  ///
  /// In en, this message translates to:
  /// **'Looked for'**
  String get photoKnowsLookedFor;

  /// screens/photo_knows_screen.dart: after each field that was looked for and is not in the file (location, time taken, phone model...)
  ///
  /// In en, this message translates to:
  /// **'Not in it'**
  String get photoKnowsNotInIt;

  /// the name of English in the app's current language. shown small under the language's own name in the language sheet, so a person who cannot read that script still finds it
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageNameEn;

  /// the name of German in the app's current language. shown small under the language's own name in the language sheet, so a person who cannot read that script still finds it
  ///
  /// In en, this message translates to:
  /// **'German'**
  String get languageNameDe;

  /// the name of French in the app's current language. shown small under the language's own name in the language sheet, so a person who cannot read that script still finds it
  ///
  /// In en, this message translates to:
  /// **'French'**
  String get languageNameFr;

  /// the name of Spanish in the app's current language. shown small under the language's own name in the language sheet, so a person who cannot read that script still finds it
  ///
  /// In en, this message translates to:
  /// **'Spanish'**
  String get languageNameEs;

  /// the name of Portuguese (Brazil) in the app's current language. shown small under the language's own name in the language sheet, so a person who cannot read that script still finds it
  ///
  /// In en, this message translates to:
  /// **'Portuguese (Brazil)'**
  String get languageNamePt;

  /// the name of Italian in the app's current language. shown small under the language's own name in the language sheet, so a person who cannot read that script still finds it
  ///
  /// In en, this message translates to:
  /// **'Italian'**
  String get languageNameIt;

  /// the name of Russian in the app's current language. shown small under the language's own name in the language sheet, so a person who cannot read that script still finds it
  ///
  /// In en, this message translates to:
  /// **'Russian'**
  String get languageNameRu;

  /// the name of Ukrainian in the app's current language. shown small under the language's own name in the language sheet, so a person who cannot read that script still finds it
  ///
  /// In en, this message translates to:
  /// **'Ukrainian'**
  String get languageNameUk;

  /// the name of Turkish in the app's current language. shown small under the language's own name in the language sheet, so a person who cannot read that script still finds it
  ///
  /// In en, this message translates to:
  /// **'Turkish'**
  String get languageNameTr;

  /// the name of Chinese (Simplified) in the app's current language. shown small under the language's own name in the language sheet, so a person who cannot read that script still finds it
  ///
  /// In en, this message translates to:
  /// **'Chinese (Simplified)'**
  String get languageNameZh;

  /// the name of Chinese (Traditional) in the app's current language. shown small under the language's own name in the language sheet, so a person who cannot read that script still finds it
  ///
  /// In en, this message translates to:
  /// **'Chinese (Traditional)'**
  String get languageNameZhHant;

  /// the name of Vietnamese in the app's current language. shown small under the language's own name in the language sheet, so a person who cannot read that script still finds it
  ///
  /// In en, this message translates to:
  /// **'Vietnamese'**
  String get languageNameVi;

  /// the name of Indonesian in the app's current language. shown small under the language's own name in the language sheet, so a person who cannot read that script still finds it
  ///
  /// In en, this message translates to:
  /// **'Indonesian'**
  String get languageNameId;

  /// the name of Persian in the app's current language. shown small under the language's own name in the language sheet, so a person who cannot read that script still finds it
  ///
  /// In en, this message translates to:
  /// **'Persian'**
  String get languageNameFa;

  /// the name of Arabic in the app's current language. shown small under the language's own name in the language sheet, so a person who cannot read that script still finds it
  ///
  /// In en, this message translates to:
  /// **'Arabic'**
  String get languageNameAr;

  /// the name of Hindi in the app's current language. shown small under the language's own name in the language sheet, so a person who cannot read that script still finds it
  ///
  /// In en, this message translates to:
  /// **'Hindi'**
  String get languageNameHi;

  /// the name of Polish in the app's current language. shown small under the language's own name in the language sheet, so a person who cannot read that script still finds it
  ///
  /// In en, this message translates to:
  /// **'Polish'**
  String get languageNamePl;

  /// the name of Japanese in the app's current language. shown small under the language's own name in the language sheet, so a person who cannot read that script still finds it
  ///
  /// In en, this message translates to:
  /// **'Japanese'**
  String get languageNameJa;

  /// the name of Korean in the app's current language. shown small under the language's own name in the language sheet, so a person who cannot read that script still finds it
  ///
  /// In en, this message translates to:
  /// **'Korean'**
  String get languageNameKo;

  /// the name of Bengali in the app's current language. shown small under the language's own name in the language sheet, so a person who cannot read that script still finds it
  ///
  /// In en, this message translates to:
  /// **'Bengali'**
  String get languageNameBn;

  /// the name of Burmese in the app's current language. shown small under the language's own name in the language sheet, so a person who cannot read that script still finds it
  ///
  /// In en, this message translates to:
  /// **'Burmese'**
  String get languageNameMy;

  /// the name of Urdu in the app's current language. shown small under the language's own name in the language sheet, so a person who cannot read that script still finds it
  ///
  /// In en, this message translates to:
  /// **'Urdu'**
  String get languageNameUr;

  /// the name of Amharic in the app's current language. shown small under the language's own name in the language sheet, so a person who cannot read that script still finds it
  ///
  /// In en, this message translates to:
  /// **'Amharic'**
  String get languageNameAm;

  /// under the title of the language sheet during onboarding: the choice is not final
  ///
  /// In en, this message translates to:
  /// **'You can change this any time in settings.'**
  String get languageLaterLine;

  /// widgets/plus_sheet.dart: screen reader label of the + button at the start of the message bar, and the name of the sheet it opens
  ///
  /// In en, this message translates to:
  /// **'Add to the chat'**
  String get plusAdd;

  /// widgets/plus_sheet.dart: tile in the + sheet, opens the sheet for picking photos and videos to send
  ///
  /// In en, this message translates to:
  /// **'Photos & videos'**
  String get plusPhotos;

  /// widgets/plus_sheet.dart: tile in the + sheet, opens the sheet for picking a file to send. a noun
  ///
  /// In en, this message translates to:
  /// **'File'**
  String get plusFile;

  /// widgets/plus_sheet.dart: tile in the + sheet of a chat with one person: introduce this person to another Kryfo contact
  ///
  /// In en, this message translates to:
  /// **'Introduce someone'**
  String get plusIntroduce;

  /// screen reader label of the file button beside the + on a linked computer
  ///
  /// In en, this message translates to:
  /// **'Send a file'**
  String get plusSendFile;

  /// the poll item in the attach sheet of a group chat
  ///
  /// In en, this message translates to:
  /// **'Poll'**
  String get pollAttach;

  /// title of the sheet that makes a poll
  ///
  /// In en, this message translates to:
  /// **'New poll'**
  String get pollNewTitle;

  /// hint in the question field of a new poll
  ///
  /// In en, this message translates to:
  /// **'Ask the group something'**
  String get pollQuestionHint;

  /// small label above the answer fields of a new poll
  ///
  /// In en, this message translates to:
  /// **'Options'**
  String get pollOptionsLabel;

  /// hint in an empty answer field; {n} is its number
  ///
  /// In en, this message translates to:
  /// **'Option {n}'**
  String pollOptionHint(Object n);

  /// button under the answer fields
  ///
  /// In en, this message translates to:
  /// **'Add an option'**
  String get pollAddOption;

  /// shown when the twelfth answer field is there
  ///
  /// In en, this message translates to:
  /// **'Twelve options at most.'**
  String get pollMaxLine;

  /// switch on the new-poll sheet: people may pick more than one answer
  ///
  /// In en, this message translates to:
  /// **'Several answers'**
  String get pollMultiple;

  /// the line under that switch
  ///
  /// In en, this message translates to:
  /// **'People can pick more than one.'**
  String get pollMultipleLine;

  /// the button that sends the poll
  ///
  /// In en, this message translates to:
  /// **'Send poll'**
  String get pollSend;

  /// small label at the top of a poll in the chat
  ///
  /// In en, this message translates to:
  /// **'Poll'**
  String get pollKind;

  /// the same label on a poll where more than one answer can be picked
  ///
  /// In en, this message translates to:
  /// **'Poll · several answers'**
  String get pollKindMulti;

  /// the label once the creator closed the poll
  ///
  /// In en, this message translates to:
  /// **'Final result'**
  String get pollKindClosed;

  /// how many people voted; tapping it shows who
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No votes yet} one{{count} vote} other{{count} votes}}'**
  String pollVotes(int count);

  /// button under a several-answers poll once answers are picked
  ///
  /// In en, this message translates to:
  /// **'Vote'**
  String get pollVote;

  /// link on a poll: removes your vote
  ///
  /// In en, this message translates to:
  /// **'Take my vote back'**
  String get pollTakeBack;

  /// link on a poll, only for the person who made it
  ///
  /// In en, this message translates to:
  /// **'Close poll'**
  String get pollClose;

  /// title of the sheet that asks before closing a poll
  ///
  /// In en, this message translates to:
  /// **'Close this poll?'**
  String get pollCloseTitle;

  /// its line
  ///
  /// In en, this message translates to:
  /// **'Everyone sees the final result, and nobody can vote after this.'**
  String get pollCloseLine;

  /// its button
  ///
  /// In en, this message translates to:
  /// **'Close it'**
  String get pollCloseYes;

  /// the preview of a poll in the chat list, a notification and a quoted reply
  ///
  /// In en, this message translates to:
  /// **'Poll: {question}'**
  String pollPreview(Object question);

  /// title of the sheet listing who picked what
  ///
  /// In en, this message translates to:
  /// **'Who voted'**
  String get pollWhoVoted;

  /// under an answer nobody picked, in that sheet
  ///
  /// In en, this message translates to:
  /// **'Nobody yet'**
  String get pollNobody;

  /// you, in that list
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get pollYou;

  /// what a screen reader says for one answer: the answer and its share, e.g. "Pizza, 40%"
  ///
  /// In en, this message translates to:
  /// **'{option}, {share}'**
  String pollOptionA11y(Object option, Object share);

  /// hint on a poll before voting: one answer
  ///
  /// In en, this message translates to:
  /// **'Pick one'**
  String get pollPickOne;

  /// hint on a poll before voting: one or more answers
  ///
  /// In en, this message translates to:
  /// **'Pick one or more'**
  String get pollPickSeveral;

  /// hint in the search field on home and in search
  ///
  /// In en, this message translates to:
  /// **'Search chats and messages'**
  String get searchHint;

  /// filter chip: everything
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get searchFilterAll;

  /// filter chip: photos only
  ///
  /// In en, this message translates to:
  /// **'Photos'**
  String get searchFilterPhotos;

  /// filter chip: videos only
  ///
  /// In en, this message translates to:
  /// **'Videos'**
  String get searchFilterVideos;

  /// filter chip: files only
  ///
  /// In en, this message translates to:
  /// **'Files'**
  String get searchFilterFiles;

  /// filter chip: links only
  ///
  /// In en, this message translates to:
  /// **'Links'**
  String get searchFilterLinks;

  /// section of search results: chats and contacts found by name
  ///
  /// In en, this message translates to:
  /// **'Chats'**
  String get searchChats;

  /// section of search results: messages found by their words
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get searchMessages;

  /// title shown in search before anything is typed
  ///
  /// In en, this message translates to:
  /// **'Search your chats'**
  String get searchIntroTitle;

  /// its line: what can be found, and that the search stays on the phone
  ///
  /// In en, this message translates to:
  /// **'Names, words, photos, files and links. The search runs on this phone and sends nothing anywhere.'**
  String get searchIntroLine;

  /// searchIntroLine as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Names, words, photos, files and links. The search runs on this computer and sends nothing anywhere.'**
  String get searchIntroLineDesk;

  /// shown when a search finds nothing
  ///
  /// In en, this message translates to:
  /// **'Nothing found'**
  String get searchNothing;

  /// its line
  ///
  /// In en, this message translates to:
  /// **'Try another word, or another filter.'**
  String get searchNothingLine;

  /// how many messages in one chat matched
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} match} other{{count} matches}}'**
  String searchMatches(int count);

  /// a link under a chat in the results that shows the rest of its matches
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} more} other{{count} more}}'**
  String searchMore(int count);

  /// while the index of an older history is still being built; {share} is how far, e.g. 40%
  ///
  /// In en, this message translates to:
  /// **'Adding older messages · {share}'**
  String searchFilling(Object share);

  /// button that empties the search field
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get searchClear;

  /// switch on the handle screen: be findable in the registry's search. off by default
  ///
  /// In en, this message translates to:
  /// **'Show me in search'**
  String get handleShowInSearch;

  /// under the switch when on and a name was given
  ///
  /// In en, this message translates to:
  /// **'Shown as {name}'**
  String handleShownAs(Object name);

  /// title of the sheet asking for a name to show in search
  ///
  /// In en, this message translates to:
  /// **'Name in search'**
  String get handleNameInSearch;

  /// its line: optional, and the warning again
  ///
  /// In en, this message translates to:
  /// **'Optional. It shows next to your handle when someone searches. Anyone can find this handle and message you.'**
  String get handleNameInSearchLine;

  /// hint in the name field
  ///
  /// In en, this message translates to:
  /// **'Your name, or leave it empty'**
  String get handleNameHint;

  /// the sheet's button that turns search on
  ///
  /// In en, this message translates to:
  /// **'Show me'**
  String get handleShowMe;

  /// toast after leaving search
  ///
  /// In en, this message translates to:
  /// **'You\'re out of search'**
  String get handleSearchOff;

  /// toast after joining search
  ///
  /// In en, this message translates to:
  /// **'You\'re in search as @{handle}'**
  String handleSearchOn(Object handle);

  /// toast when the registry did not answer
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t reach the registry.\nTry again in a minute.'**
  String get handleRegistryFailed;

  /// handle page and people search, while a registry call has taken more than a few seconds. shown on private only, where the call goes over tor
  ///
  /// In en, this message translates to:
  /// **'Still reaching the registry.\nOver Tor this can take a while.'**
  String get handleStillReaching;

  /// screens/search_screen.dart and adding by handle: on private tor cannot connect, so the registry is not asked. on private handle search never goes without tor; fast asks the registry straight
  ///
  /// In en, this message translates to:
  /// **'Handle search needs Tor. Add by QR or link meanwhile.'**
  String get handleSearchNeedsTor;

  /// handle page: on private tor does not carry yet, so the registry is not asked. handles go over tor on private and straight on fast
  ///
  /// In en, this message translates to:
  /// **'Handles go over Tor.\nThey work once Tor connects.'**
  String get handleNeedsTor;

  /// handle page and adding by handle: the registry answered that it is at its limit for everyone
  ///
  /// In en, this message translates to:
  /// **'The registry is busy.\nTry again in a minute.'**
  String get handleRegistryBusy;

  /// the registry refused a claim: it holds as many handles as it takes
  ///
  /// In en, this message translates to:
  /// **'The registry said no: it\'s full right now.'**
  String get handleRefusedFull;

  /// the registry refused a change signed before one it already has (a clock behind, or two devices)
  ///
  /// In en, this message translates to:
  /// **'The registry said no: it already has a newer change.\nCheck the clock and try again.'**
  String get handleRefusedOlder;

  /// the registry refused a claim: it could not read the invite
  ///
  /// In en, this message translates to:
  /// **'The registry said no: it couldn\'t read your invite.'**
  String get handleRefusedBadInvite;

  /// the registry refused a claim: the invite is not signed by this identity's key
  ///
  /// In en, this message translates to:
  /// **'The registry said no: the invite isn\'t from your key.'**
  String get handleRefusedNotYourInvite;

  /// the registry refused a claim from an app version it no longer takes
  ///
  /// In en, this message translates to:
  /// **'The registry said no: this version of Kryfo is too old.\nUpdate Kryfo to use handles.'**
  String get handleRefusedUpdate;

  /// the registry refused for a reason the app has no line for
  ///
  /// In en, this message translates to:
  /// **'The registry said no.'**
  String get handleRefused;

  /// handle page, under the line that tor is not up: opens the paste sheet with the ways to a private bridge
  ///
  /// In en, this message translates to:
  /// **'Get a bridge'**
  String get handleGetABridge;

  /// screens/handle_screen.dart: the registry refused a change because the phone's clock is too far off
  ///
  /// In en, this message translates to:
  /// **'Check the phone\'s date and time, then try again.'**
  String get handleCheckClock;

  /// handleCheckClock as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Check the computer\'s date and time, then try again.'**
  String get handleCheckClockDesk;

  /// section of search results: public handles of people who asked to be found
  ///
  /// In en, this message translates to:
  /// **'People'**
  String get searchPeople;

  /// a row in search that asks the registry for people matching what was typed; nothing is sent until it is tapped
  ///
  /// In en, this message translates to:
  /// **'Look for “{query}” among public handles'**
  String searchPeopleAsk(Object query);

  /// small line under the people section: how the question travels
  ///
  /// In en, this message translates to:
  /// **'Asked over Tor. The registry keeps no record of it.'**
  String get searchPeopleLine;

  /// shown when no public handle matches
  ///
  /// In en, this message translates to:
  /// **'No public handle matches'**
  String get searchPeopleNone;

  /// people search could not run: tor is not up yet
  ///
  /// In en, this message translates to:
  /// **'Tor isn\'t ready yet'**
  String get searchPeopleOffline;

  /// people search refused for now: too many searches
  ///
  /// In en, this message translates to:
  /// **'Too many searches right now. Try again in a moment.'**
  String get searchPeopleBusy;

  /// people search: the registry did not answer
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t reach the registry'**
  String get searchPeopleUnreachable;

  /// label with the green tick on a public handle: the handle is held by the key that signed it
  ///
  /// In en, this message translates to:
  /// **'Verified handle'**
  String get peopleVerified;

  /// button on a public profile that adds the person
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get peopleAdd;

  /// a short fingerprint of their identity key, e.g. ABCD 1234
  ///
  /// In en, this message translates to:
  /// **'Key fingerprint · {fp}'**
  String peopleFingerprint(Object fp);

  /// under the fingerprint: compare it with the other person
  ///
  /// In en, this message translates to:
  /// **'Check it matches what they see in their app.'**
  String get peopleFingerprintLine;

  /// the add button while adding
  ///
  /// In en, this message translates to:
  /// **'Adding…'**
  String get peopleAdding;

  /// toast after adding someone by their handle: the registry has no such handle. {handle} includes its @, e.g. @name
  ///
  /// In en, this message translates to:
  /// **'Nobody has claimed {handle}'**
  String handleNobodyHasClaimed(Object handle);

  /// toast: the registry refused a claim because someone else holds the handle
  ///
  /// In en, this message translates to:
  /// **'That handle is taken'**
  String get handleThatHandleIsTaken;

  /// setting a PIN that is already in use; never says which one it matched
  ///
  /// In en, this message translates to:
  /// **'Pick a different PIN'**
  String get pinPickDifferent;

  /// lock screen, in place of the fingerprint button while fingerprint unlock waits for the PIN (a finger was added, or after an update)
  ///
  /// In en, this message translates to:
  /// **'Type your PIN once to use your fingerprint again.'**
  String get lockFingerAfterPin;

  /// lock screen, under the fingerprint button after too many wrong fingers locked the sensor; on some phones only the phone's own screen lock frees it
  ///
  /// In en, this message translates to:
  /// **'Too many tries with your fingerprint. Use your PIN, or unlock your phone once with its own screen lock to use the fingerprint again.'**
  String get lockFingerLockedOut;

  /// lock screen, where the fingerprint button was: the phone would not keep a fingerprint key for Kryfo, so the app turned fingerprint unlock off
  ///
  /// In en, this message translates to:
  /// **'Your phone would not keep fingerprint unlock for Kryfo, so it is off. Your PIN still works.'**
  String get lockFingerRefused;

  /// lock screen, under the fingerprint button: the finger was taken but the phone was busy and did not finish; the finger stays on and the same finger may work in a moment
  ///
  /// In en, this message translates to:
  /// **'Your phone was busy just then. Try your fingerprint again, or use your PIN.'**
  String get lockFingerTryAgain;

  /// toast: turning on Unlock with fingerprint failed because the phone would not make the fingerprint key; the switch stays off
  ///
  /// In en, this message translates to:
  /// **'Your phone would not turn on fingerprint unlock for Kryfo. Your PIN still works.'**
  String get pinsFingerRefused;

  /// App lock: a section that opens to the wipe PIN and the decoy PIN
  ///
  /// In en, this message translates to:
  /// **'Advanced protection'**
  String get pinsAdvanced;

  /// App lock: one line under Advanced protection
  ///
  /// In en, this message translates to:
  /// **'For when someone makes you unlock your phone.'**
  String get pinsAdvancedLine;

  /// pinsAdvancedLine as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'For when someone makes you unlock your computer.'**
  String get pinsAdvancedLineDesk;

  /// App lock: one line on the wipe PIN row
  ///
  /// In en, this message translates to:
  /// **'Typed on the lock screen, it wipes Kryfo from this phone.'**
  String get pinsWipeLine;

  /// pinsWipeLine as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Typed on the lock screen, it wipes Kryfo from this computer.'**
  String get pinsWipeLineDesk;

  /// App lock: a PIN that opens an empty Kryfo
  ///
  /// In en, this message translates to:
  /// **'Decoy PIN'**
  String get pinsDecoyPin;

  /// App lock: one line on the decoy PIN row
  ///
  /// In en, this message translates to:
  /// **'Opens an empty Kryfo, as if just installed.'**
  String get pinsDecoyLine;

  /// button
  ///
  /// In en, this message translates to:
  /// **'Change decoy PIN'**
  String get pinsChangeDecoyPin;

  /// confirm sheet title
  ///
  /// In en, this message translates to:
  /// **'Remove the decoy PIN?'**
  String get pinsRemoveTheDecoyPin;

  /// confirm sheet line when removing the decoy PIN
  ///
  /// In en, this message translates to:
  /// **'The empty Kryfo it opens goes with it.'**
  String get pinsTheDecoyGoes;

  /// confirm sheet line when turning the app lock off while a decoy PIN is set
  ///
  /// In en, this message translates to:
  /// **'Every PIN goes, the decoy and its Kryfo and any hidden chats with them. Anyone holding your phone opens Kryfo as you.'**
  String get pinsTurnOffWithDecoy;

  /// pinsTurnOffWithDecoy as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Every PIN goes, the decoy and its Kryfo and any hidden chats with them. Anyone at your computer opens Kryfo as you.'**
  String get pinsTurnOffWithDecoyDesk;

  /// App lock: opens a sheet explaining the extra PINs
  ///
  /// In en, this message translates to:
  /// **'How this works'**
  String get pinsHowThisWorks;

  /// first step of setting an extra PIN
  ///
  /// In en, this message translates to:
  /// **'Enter your PIN'**
  String get flowEnterYourPin;

  /// under Enter your PIN
  ///
  /// In en, this message translates to:
  /// **'The one that opens Kryfo.'**
  String get flowEnterYourPinLine;

  /// first page of the wipe PIN setup
  ///
  /// In en, this message translates to:
  /// **'A wipe PIN'**
  String get flowWipeTitle;

  /// wipe PIN setup, first line
  ///
  /// In en, this message translates to:
  /// **'Typed on the lock screen instead of your PIN, it wipes Kryfo from this phone and closes it. To whoever is watching, the app just stopped.'**
  String get flowWipe1;

  /// flowWipe1 as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Typed on the lock screen instead of your PIN, it wipes Kryfo from this computer and closes it. To whoever is watching, the app just stopped.'**
  String get flowWipe1Desk;

  /// wipe PIN setup, second line
  ///
  /// In en, this message translates to:
  /// **'It takes every chat and your identity with it, and the decoy if you have one.'**
  String get flowWipe2;

  /// wipe PIN setup, the pad
  ///
  /// In en, this message translates to:
  /// **'Choose a wipe PIN'**
  String get flowWipeChoose;

  /// wipe PIN setup, the end
  ///
  /// In en, this message translates to:
  /// **'Wipe PIN set'**
  String get flowWipeDone;

  /// wipe PIN setup, the end
  ///
  /// In en, this message translates to:
  /// **'Nothing on the lock screen shows it is there.'**
  String get flowWipeDoneLine;

  /// first page of the decoy PIN setup
  ///
  /// In en, this message translates to:
  /// **'A decoy PIN'**
  String get flowDecoyTitle;

  /// decoy PIN setup, what it does and does not do
  ///
  /// In en, this message translates to:
  /// **'Opens an empty Kryfo, as if just installed.'**
  String get flowDecoy1;

  /// decoy PIN setup and the how App lock works sheet, only on phones with fingerprint unlock: while a decoy PIN is set the real app takes its PIN only, and a fingerprint opens only the decoy, if fingerprint was turned on inside the decoy
  ///
  /// In en, this message translates to:
  /// **'While a decoy PIN is set, this app opens with your PIN only. If fingerprint is on in the decoy, a finger opens the decoy, never this app.'**
  String get flowDecoyFinger;

  /// decoy PIN setup; also under the pad when choosing it
  ///
  /// In en, this message translates to:
  /// **'Use the same number of digits as your PIN, because anyone watching can count the dots.'**
  String get flowDecoyDigits;

  /// decoy PIN setup
  ///
  /// In en, this message translates to:
  /// **'Notifications already in the shade were already seen. While the decoy is open, no new ones show.'**
  String get flowDecoyShade;

  /// flowDecoyShade as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Notifications already on the screen were already seen. While the decoy is open, no new ones show.'**
  String get flowDecoyShadeDesk;

  /// decoy PIN setup, the pad
  ///
  /// In en, this message translates to:
  /// **'Choose a decoy PIN'**
  String get flowDecoyChoose;

  /// decoy PIN setup, the end
  ///
  /// In en, this message translates to:
  /// **'Decoy PIN set'**
  String get flowDecoyDone;

  /// decoy PIN setup, the end
  ///
  /// In en, this message translates to:
  /// **'Type it on the lock screen to open the empty Kryfo. To leave it, switch away and enter your PIN.'**
  String get flowDecoyDoneLine;

  /// in every explanation of the extra PINs; decided wording
  ///
  /// In en, this message translates to:
  /// **'In some countries, refusing to unlock a phone or hiding data from officials is an offence in itself. Know the law where you travel.'**
  String get flowLaw;

  /// flowLaw as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'In some countries, refusing to unlock a device or hiding data from officials is an offence in itself. Know the law where you travel.'**
  String get flowLawDesk;

  /// How this works sheet
  ///
  /// In en, this message translates to:
  /// **'Typed on the lock screen, the wipe PIN wipes every chat, your identity and any decoy, then closes Kryfo. It works even while the pad is held after wrong tries.'**
  String get howWipe;

  /// How this works sheet
  ///
  /// In en, this message translates to:
  /// **'The decoy PIN opens a second, empty Kryfo with three words of its own. Messages to your real Kryfo keep arriving underneath, silently. To leave the decoy, switch away and enter your PIN.'**
  String get howDecoy;

  /// setting an extra PIN failed for a reason other than a clash
  ///
  /// In en, this message translates to:
  /// **'Could not set it. Try again.'**
  String get flowNotSet;

  /// App lock, Advanced protection: the hidden chats row, its name
  ///
  /// In en, this message translates to:
  /// **'Hidden chats'**
  String get pinsHiddenChats;

  /// App lock, Advanced protection: the hidden chats row, its line
  ///
  /// In en, this message translates to:
  /// **'Chosen chats stay out of sight until you enter your hidden chats PIN: not in the list, not in search, no notifications.'**
  String get pinsHiddenLine;

  /// App lock, Advanced protection: the hidden chats row, its state outside the hidden chats (always the same)
  ///
  /// In en, this message translates to:
  /// **'Set up'**
  String get pinsSetUp;

  /// the hidden chats sheet, inside the hidden chats
  ///
  /// In en, this message translates to:
  /// **'Change hidden chats PIN'**
  String get pinsChangeHiddenPin;

  /// the hidden chats sheet, inside the hidden chats
  ///
  /// In en, this message translates to:
  /// **'Hide more chats'**
  String get pinsHideMoreChats;

  /// the hidden chats sheet: brings every hidden chat back to the chat list
  ///
  /// In en, this message translates to:
  /// **'Remove hidden chats'**
  String get pinsRemoveHiddenChats;

  /// confirming Remove hidden chats
  ///
  /// In en, this message translates to:
  /// **'Remove hidden chats?'**
  String get pinsRemoveHiddenTitle;

  /// confirming Remove hidden chats
  ///
  /// In en, this message translates to:
  /// **'They come back to your chat list, and the hidden chats PIN stops opening anything.'**
  String get pinsRemoveHiddenLine;

  /// Turn off the app lock, tapped inside the hidden chats
  ///
  /// In en, this message translates to:
  /// **'Hidden chats need the app lock. Remove them first, and they come back to your chat list.'**
  String get pinsTurnOffHiddenFirst;

  /// the hidden chats setup flow: title of the first page
  ///
  /// In en, this message translates to:
  /// **'Hidden chats'**
  String get flowVaultTitle;

  /// the hidden chats setup flow: what it does
  ///
  /// In en, this message translates to:
  /// **'Pick chats and groups to hide. Your PIN opens Kryfo without them. A hidden chats PIN opens everything, hidden chats included.'**
  String get flowVault1;

  /// the hidden chats setup flow: what happens while they are out of sight
  ///
  /// In en, this message translates to:
  /// **'While out of sight, they never notify or show a badge. Their messages keep arriving and wait, sealed, for your hidden chats PIN.'**
  String get flowVault2;

  /// the hidden chats setup flow: the fingerprint line
  ///
  /// In en, this message translates to:
  /// **'Your fingerprint opens Kryfo without hidden chats.'**
  String get flowVaultFinger;

  /// the hidden chats setup flow: a six digit app PIN suggested, so the two look alike
  ///
  /// In en, this message translates to:
  /// **'Give your PIN six digits or more too, because anyone watching can count the dots.'**
  String get flowVaultDigits;

  /// the hidden chats setup flow: shown on every setup, whether or not there are hidden chats
  ///
  /// In en, this message translates to:
  /// **'Already set up? Open Kryfo with your hidden chats PIN and choose Hide chat in any chat\'s menu. Setting up again replaces them.'**
  String get flowVaultReplace;

  /// flowVaultReplace as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Already set up? Open Kryfo with your hidden chats PIN and choose Hide chat in any chat\'s menu. Setting up again replaces the ones this computer holds.'**
  String get flowVaultReplaceDesk;

  /// the hidden chats setup flow: above the pad
  ///
  /// In en, this message translates to:
  /// **'Choose a hidden chats PIN'**
  String get flowVaultChoose;

  /// the hidden chats setup flow: under Choose a hidden chats PIN
  ///
  /// In en, this message translates to:
  /// **'Six digits or more.'**
  String get flowVaultChooseLine;

  /// changing the hidden chats PIN: under Enter your PIN
  ///
  /// In en, this message translates to:
  /// **'The one that opens your hidden chats.'**
  String get flowEnterHiddenPinLine;

  /// the hidden chats setup flow: the forget page
  ///
  /// In en, this message translates to:
  /// **'Remember this PIN'**
  String get flowVaultForgetTitle;

  /// the hidden chats setup flow: the forget page, large
  ///
  /// In en, this message translates to:
  /// **'If you forget this PIN, your hidden chats are gone for good. Nobody can get them back.'**
  String get flowVaultForget;

  /// the hidden chats setup flow: the forget page, its one button
  ///
  /// In en, this message translates to:
  /// **'I understand'**
  String get flowVaultForgetOk;

  /// choosing chats to hide (screens/hide_picker.dart)
  ///
  /// In en, this message translates to:
  /// **'Choose chats to hide'**
  String get flowVaultPickTitle;

  /// choosing chats to hide, during setup
  ///
  /// In en, this message translates to:
  /// **'They leave your chat list now. Your hidden chats PIN brings them back into view.'**
  String get flowVaultPickLine;

  /// choosing chats to hide: the button with the count. 0 moves nothing
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Hide nothing yet} =1{Hide 1 chat} other{Hide {count} chats}}'**
  String flowVaultPickButton(int count);

  /// choosing chats to hide, with no chat to choose
  ///
  /// In en, this message translates to:
  /// **'No chats to hide yet.'**
  String get flowVaultPickEmpty;

  /// the hidden chats setup flow: the backup offer, after the chats are picked
  ///
  /// In en, this message translates to:
  /// **'Make a backup now?'**
  String get flowVaultBackupTitle;

  /// a soft line on the intro of the decoy, wipe and hidden chats PIN setup when no backup was ever made; a tap opens Backup
  ///
  /// In en, this message translates to:
  /// **'Make a backup first?'**
  String get flowBackupFirst;

  /// the hidden chats setup flow: the backup offer
  ///
  /// In en, this message translates to:
  /// **'A backup made now holds your hidden chats too, under a passphrase of its own. If you forget the hidden chats PIN, it is the only way back to them.'**
  String get flowVaultBackupLine;

  /// the hidden chats setup flow: the backup offer, opens the backup screen
  ///
  /// In en, this message translates to:
  /// **'Make a backup'**
  String get flowVaultBackupNow;

  /// the hidden chats setup flow: the backup offer, skips it
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get flowVaultNotNow;

  /// the hidden chats setup flow: the last page
  ///
  /// In en, this message translates to:
  /// **'Hidden chats set up'**
  String get flowVaultDone;

  /// the hidden chats setup flow: the last page
  ///
  /// In en, this message translates to:
  /// **'Type your hidden chats PIN on the lock screen to see them. Switch away and they are out of sight again. To hide another chat later, open Kryfo with that PIN and choose Hide chat in its menu.'**
  String get flowVaultDoneLine;

  /// changing the hidden chats PIN: the last page
  ///
  /// In en, this message translates to:
  /// **'Hidden chats PIN changed'**
  String get flowVaultChanged;

  /// changing the hidden chats PIN: the last page
  ///
  /// In en, this message translates to:
  /// **'Your hidden chats open with the new one. The old one opens nothing now.'**
  String get flowVaultChangedLine;

  /// How this works sheet
  ///
  /// In en, this message translates to:
  /// **'Your hidden chats PIN opens Kryfo with your hidden chats, your PIN and your fingerprint without them. To hide more chats, open Kryfo with it and choose Hide chat. Setting hidden chats up again replaces the ones this phone holds. Forget the hidden chats PIN and they are gone for good.'**
  String get howVault;

  /// howVault as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Your hidden chats PIN opens Kryfo with your hidden chats, your PIN without them. To hide more chats, open Kryfo with it and choose Hide chat. Setting hidden chats up again replaces the ones this computer holds. Forget the hidden chats PIN and they are gone for good.'**
  String get howVaultDesk;

  /// chat menu, home long-press menu and contact page, only while hidden chats are open: moves the chat out of the everyday chat list
  ///
  /// In en, this message translates to:
  /// **'Hide chat'**
  String get chatHide;

  /// group info, only while hidden chats are open: moves the group out of the everyday chat list
  ///
  /// In en, this message translates to:
  /// **'Hide group'**
  String get groupHide;

  /// screen reader label of the small eye-off mark on a hidden chat's row, only while hidden chats are open
  ///
  /// In en, this message translates to:
  /// **'Hidden'**
  String get chatHidden;

  /// toast after a chat or group was hidden from inside the hidden chats
  ///
  /// In en, this message translates to:
  /// **'Hidden from your chat list'**
  String get chatHiddenToast;

  /// chat menu, contact page and group info, only while hidden chats are open: brings a hidden chat back to the everyday chat list
  ///
  /// In en, this message translates to:
  /// **'Show in chat list'**
  String get chatShowInList;

  /// screens/chat_screen.dart, screens/group_chat_screen.dart, stickers/sticker_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'Stickers'**
  String get stickerOpen;

  /// stickers/sticker_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'Recent'**
  String get stickerRecent;

  /// stickers/sticker_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'Sticker {emoji}'**
  String stickerA11y(String emoji);

  /// stickers/sticker_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'Remove from recent'**
  String get stickerRemoveRecent;

  /// stickers/sticker_sheet.dart
  ///
  /// In en, this message translates to:
  /// **'Stickers could not be loaded'**
  String get stickerCouldNotLoad;

  /// a sticker named in words: chat list row, notification, reply quote, pins, saved (app/state.dart and the chat screens)
  ///
  /// In en, this message translates to:
  /// **'Sticker'**
  String get stickerLabel;

  /// a timed message that came in and has not been read, named in words instead of its own: chat list row and reply quote (app/state.dart and the chat screens). its words show only on its bubble, where reading them starts its clock
  ///
  /// In en, this message translates to:
  /// **'Timed message'**
  String get timedMessageLabel;

  /// under a sticker this version does not have (stickers/sticker_bubble.dart)
  ///
  /// In en, this message translates to:
  /// **'From a newer Kryfo'**
  String get stickerNewer;

  /// a scanned or pasted card with the developer's three words and another key (app/links.dart, handleHaloUriAdded). "Marios" stays in Latin letters
  ///
  /// In en, this message translates to:
  /// **'This link says it is Marios, but its key does not match. It was not added.'**
  String get devLinkMismatch;

  /// screens/search_screen.dart: the developer's name. Latin letters in every language
  ///
  /// In en, this message translates to:
  /// **'Marios'**
  String get devName;

  /// screens/home_screen.dart, screens/archived_screen.dart, screens/search_screen.dart, screens/dev_about_sheet.dart: the developer chat's title on home, in search and on its sheet: his name, then what he did. Marios stays in Latin letters, the middle dot keeps its spaces
  ///
  /// In en, this message translates to:
  /// **'Marios · built Kryfo'**
  String get devRowTitle;

  /// screens/home_screen.dart, screens/archived_screen.dart: the first line of the developer chat, in his words. also the row's preview until a message says more
  ///
  /// In en, this message translates to:
  /// **'Hi, I\'m Marios, I build Kryfo. Tell me anything: bugs, ideas, questions. I read everything.'**
  String get devWelcome;

  /// screens/dev_about_sheet.dart, screens/search_screen.dart, widgets/dev_avatar.dart: under the developer chat's title: his key is built into the app. not the pin that keeps a chat at the top
  ///
  /// In en, this message translates to:
  /// **'Pinned in Kryfo'**
  String get devPinned;

  /// screens/dev_about_sheet.dart: a small chip: this chat with the developer was started under a name made for it
  ///
  /// In en, this message translates to:
  /// **'Anonymous'**
  String get devAnonymous;

  /// screens/dev_about_sheet.dart: the developer chat's sheet: why nobody else can write as him
  ///
  /// In en, this message translates to:
  /// **'Marios\'s key is built into Kryfo. Every message from him is checked against it, so nobody else can write as him.'**
  String get devAboutLine;

  /// screens/dev_about_sheet.dart: over the developer's key on his sheet, printed as sixteen groups of four
  ///
  /// In en, this message translates to:
  /// **'His key'**
  String get devKeyLabel;

  /// screens/dev_about_sheet.dart: asked before the developer chat is deleted
  ///
  /// In en, this message translates to:
  /// **'Every message goes, and the chat will not come back.'**
  String get devDeleteLine;

  /// screens/dev_about_sheet.dart: asked before a developer chat started anonymously is deleted
  ///
  /// In en, this message translates to:
  /// **'Every message and the name made for this chat go, and the chat will not come back.'**
  String get devDeleteLineAnon;

  /// screens/dev_about_sheet.dart: asked before the developer chat is deleted, when what was sent there is taken back from his phone too. Marios stays in Latin letters
  ///
  /// In en, this message translates to:
  /// **'Every message goes, and the chat will not come back. What you sent is taken back from Marios\'s phone too.'**
  String get devDeleteLineBack;

  /// screens/dev_about_sheet.dart: asked before a developer chat started anonymously is deleted, when what was sent there is taken back from his phone too. Marios stays in Latin letters
  ///
  /// In en, this message translates to:
  /// **'Every message and the name made for this chat go, and the chat will not come back. What you sent is taken back from Marios\'s phone too.'**
  String get devDeleteLineAnonBack;

  /// screens/dev_about_sheet.dart: a toast after the developer chat was deleted, when some of what was sent could not be taken back from his phone in time. Marios stays in Latin letters
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} message could not be taken back from Marios\'s phone} other{{count} messages could not be taken back from Marios\'s phone}}'**
  String devDeleteNotTakenBack(int count);

  /// screens/dev_about_sheet.dart: a toast when deleting the developer chat failed and it is kept
  ///
  /// In en, this message translates to:
  /// **'The chat could not be deleted. Try again.'**
  String get devDeleteFailed;

  /// screens/support_screen.dart: the inbox of chats people start from the Marios row, its home pin and its notification's title. Only the developer's own phone shows it, in English.
  ///
  /// In en, this message translates to:
  /// **'Inbox'**
  String get supportTitle;

  /// screens/home_screen.dart: under Support on its home pin: chats with no answer yet. Only the developer's own phone shows it, in English.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No one waiting} one{{count} waiting} other{{count} waiting}}'**
  String supportWaiting(int count);

  /// screens/support_screen.dart: a section: chats with no answer yet. Only the developer's own phone shows it, in English.
  ///
  /// In en, this message translates to:
  /// **'Waiting'**
  String get supportSectionWaiting;

  /// screens/support_screen.dart: a section: chats he answered. Only the developer's own phone shows it, in English.
  ///
  /// In en, this message translates to:
  /// **'Answered'**
  String get supportSectionAnswered;

  /// screens/support_screen.dart: the folded section of chats put away. Only the developer's own phone shows it, in English.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get supportSectionDone;

  /// screens/support_screen.dart: the empty inbox. Only the developer's own phone shows it, in English.
  ///
  /// In en, this message translates to:
  /// **'No one has written yet'**
  String get supportEmpty;

  /// screens/support_screen.dart: under No one has written yet. Only the developer's own phone shows it, in English.
  ///
  /// In en, this message translates to:
  /// **'Chats people start from the Marios row land here, not in requests.'**
  String get supportEmptyLine;

  /// screens/support_screen.dart: a swipe and a menu row: puts a chat away. Only the developer's own phone shows it, in English.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get supportMarkDone;

  /// screens/support_screen.dart: a swipe and a menu row: brings a chat put away back. Only the developer's own phone shows it, in English.
  ///
  /// In en, this message translates to:
  /// **'Reopen'**
  String get supportReopen;

  /// screens/support_screen.dart: the inbox menu. Only the developer's own phone shows it, in English.
  ///
  /// In en, this message translates to:
  /// **'Mark all waiting as done'**
  String get supportMarkAllDone;

  /// screens/support_screen.dart: the label of the inbox menu button, for screen readers. Only the developer's own phone shows it, in English.
  ///
  /// In en, this message translates to:
  /// **'Inbox options'**
  String get supportMenu;

  /// screens/support_screen.dart: asked before a support chat is deleted. Only the developer's own phone shows it, in English.
  ///
  /// In en, this message translates to:
  /// **'Every message in this chat goes from this phone. If they write again, it comes back here.'**
  String get supportDeleteLine;

  /// notifications.dart: the support summary, before the message count. Only the developer's own phone shows it, in English.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} new chat} other{{count} new chats}}'**
  String supportNotifNewChats(int count);

  /// notifications.dart: the support summary, after the chat count. Only the developer's own phone shows it, in English.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} new message} other{{count} new messages}}'**
  String supportNotifNewMessages(int count);

  /// notifications.dart: the name of the notification channel in android's settings. Only the developer's own phone shows it, in English.
  ///
  /// In en, this message translates to:
  /// **'Inbox'**
  String get supportChannelName;

  /// notifications.dart: the channel's line in android's settings. Only the developer's own phone shows it, in English.
  ///
  /// In en, this message translates to:
  /// **'Chats people start from the Marios row'**
  String get supportChannelLine;

  /// screens/settings_screen.dart: under Reset my invite link, which is off on the developer's own phone. Only the developer's own phone shows it, in English.
  ///
  /// In en, this message translates to:
  /// **'This identity is pinned in Kryfo. A new link would cut off every chat with it.'**
  String get supportResetPinned;

  /// screens/chat_screen.dart: a small tag under a contact's message that came through the developer chat. Only the developer's own phone shows it, in English.
  ///
  /// In en, this message translates to:
  /// **'Via developer chat'**
  String get supportViaDev;

  /// screens/support_screen.dart: asked once on adding someone whose chat is in the inbox. Only the developer's own phone shows it, in English.
  ///
  /// In en, this message translates to:
  /// **'Move your inbox chat with them into this chat?'**
  String get supportMoveAsk;

  /// screens/support_screen.dart: under supportMoveAsk. Only the developer's own phone shows it, in English.
  ///
  /// In en, this message translates to:
  /// **'It leaves the inbox and shows in Chats. Keep apart leaves both as they are.'**
  String get supportMoveLine;

  /// screens/support_screen.dart: the answer to supportMoveAsk that moves the chat. Only the developer's own phone shows it, in English.
  ///
  /// In en, this message translates to:
  /// **'Move'**
  String get supportMove;

  /// screens/support_screen.dart: the answer to supportMoveAsk that changes nothing. Only the developer's own phone shows it, in English.
  ///
  /// In en, this message translates to:
  /// **'Keep apart'**
  String get supportKeepApart;

  /// screens/support_screen.dart: a menu row: the inbox chat leaves the inbox and shows in Chats. Only the developer's own phone shows it, in English.
  ///
  /// In en, this message translates to:
  /// **'Move to Chats'**
  String get supportMoveToChats;

  /// screens/support_screen.dart: a toast after supportMoveToChats or supportMove. Only the developer's own phone shows it, in English.
  ///
  /// In en, this message translates to:
  /// **'Moved to Chats'**
  String get supportMovedToChats;

  /// screens/chat_screen.dart: a chat's menu row: a contact's chat that came through the developer chat goes to the inbox. Only the developer's own phone shows it, in English.
  ///
  /// In en, this message translates to:
  /// **'Move to inbox'**
  String get supportMoveToInbox;

  /// screens/chat_screen.dart: a toast after supportMoveToInbox. Only the developer's own phone shows it, in English.
  ///
  /// In en, this message translates to:
  /// **'Moved to inbox'**
  String get supportMovedToInbox;

  /// screens/settings_screen.dart: a row under About: copies the card every install pins for the developer chat. Only the developer's own phone shows it, in English.
  ///
  /// In en, this message translates to:
  /// **'Copy my developer card'**
  String get supportCopyDevCard;

  /// screens/settings_screen.dart: a toast after supportCopyDevCard when the card could not be read or is not the pinned one. Only the developer's own phone shows it, in English.
  ///
  /// In en, this message translates to:
  /// **'This card does not match the pinned one. Nothing was copied.'**
  String get supportDevCardOff;

  /// screens/settings_screen.dart: opens the chat with the developer, and brings it back after a delete
  ///
  /// In en, this message translates to:
  /// **'Write to Marios'**
  String get settingsWriteToMarios;

  /// screens/settings_screen.dart: under Write to Marios
  ///
  /// In en, this message translates to:
  /// **'Bugs, ideas, questions'**
  String get settingsWriteToMariosHint;

  /// screens/seen_screen.dart: a row of the table: the chat with the developer
  ///
  /// In en, this message translates to:
  /// **'The Marios chat'**
  String get seenDevChat;

  /// screens/seen_screen.dart: a table cell, two short lines at most: he sees something only once you write
  ///
  /// In en, this message translates to:
  /// **'If you write'**
  String get seenDevChatCell;

  /// screens/seen_screen.dart: why, under The Marios chat
  ///
  /// In en, this message translates to:
  /// **'Nothing until you write. Then what you send, and your three words unless you write anonymously.'**
  String get seenDevChatLine;

  /// widgets/dev_note.dart: a small pill in that note. one tap writes the chat under a name made for it instead of the three words
  ///
  /// In en, this message translates to:
  /// **'Write anonymously'**
  String get devWriteAnonymously;

  /// widgets/dev_note.dart: a small link in the note once the pill is on: back to the person's own three words
  ///
  /// In en, this message translates to:
  /// **'Use my three words'**
  String get devUseMyWords;

  /// widgets/dev_note.dart: the (i) of the note and the title of its sheet
  ///
  /// In en, this message translates to:
  /// **'How this works'**
  String get devWhoSeesWhat;

  /// widgets/dev_note.dart: the sheet Who sees what, writing with the three words
  ///
  /// In en, this message translates to:
  /// **'With your three words, it is a chat like any other: Marios can write back, and your face and supporter badge stay with you.'**
  String get devWhoWords;

  /// widgets/dev_note.dart: the sheet Who sees what, writing anonymously
  ///
  /// In en, this message translates to:
  /// **'Anonymously, Kryfo makes a new name and keys for this chat only. They stay on this phone and are never used anywhere else.'**
  String get devWhoAnon;

  /// devWhoAnon as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Anonymously, Kryfo makes a new name and keys for this chat only. They stay on this computer and are never used anywhere else.'**
  String get devWhoAnonDesk;

  /// widgets/dev_note.dart: the sheet Who sees what
  ///
  /// In en, this message translates to:
  /// **'Nothing leaves your phone until you send your first message.'**
  String get devWhoNothingYet;

  /// devWhoNothingYet as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Nothing leaves your computer until you send your first message.'**
  String get devWhoNothingYetDesk;

  /// widgets/dev_note.dart: the last line of the sheet Who sees what: after the first message the choice is fixed
  ///
  /// In en, this message translates to:
  /// **'Your choice stays with this chat.'**
  String get devWhoChoiceStays;

  /// screens/chat_screen.dart, dev chat: the card of Marios this app has built in is from before Kryfo 0.6 and has no post-quantum key, so no new chat with him can start; a later app has his new card. calm, not an error
  ///
  /// In en, this message translates to:
  /// **'Update Kryfo to message Marios.'**
  String get devUpdateToWrite;

  /// screens/chat_screen.dart: above the composer of the developer chat when his pinned key did not check out
  ///
  /// In en, this message translates to:
  /// **'Could not check Marios\'s key. Nothing was sent.'**
  String get devKeyCheckFailed;

  /// screens/chat_screen.dart: in place of the composer of the developer chat once the messages allowed before he answers are sent
  ///
  /// In en, this message translates to:
  /// **'Marios will read these. You can write more once he replies.'**
  String get devLockLine;

  /// screens/chat_screen.dart: a quiet line at the top of the developer chat once a newer key of his is built into the app
  ///
  /// In en, this message translates to:
  /// **'Marios has a new key'**
  String get devNewKey;

  /// screens/chat_screen.dart, screens/dev_about_sheet.dart: the button under the line of an anonymous developer chat that can only be read, and the yes of the sheet it opens: that chat goes and a fresh one opens. later also for a chat on a key he has replaced
  ///
  /// In en, this message translates to:
  /// **'Start a new chat'**
  String get devStartNewChat;

  /// screens/chat_screen.dart: in place of the composer of a developer chat whose key was retired
  ///
  /// In en, this message translates to:
  /// **'This key was retired. Nothing more can be sent or received here.'**
  String get devKeyRetired;

  /// screens/chat_screen.dart: in place of the composer of an anonymous developer chat restored from a backup or a move. the name it was made with never leaves the phone it was made on, so the chat reads and cannot send
  ///
  /// In en, this message translates to:
  /// **'The name made for this chat stays on the phone it was made on, so here it can only be read.'**
  String get devNamelessLine;

  /// devNamelessLine as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'The name made for this chat stays on the device it was made on, so here it can only be read.'**
  String get devNamelessLineDesk;

  /// screens/dev_about_sheet.dart: under Delete this chat? before that chat goes and a fresh one takes its place
  ///
  /// In en, this message translates to:
  /// **'Every message here goes, and a fresh chat opens.'**
  String get devStartNewLine;

  /// screens/chat_screen.dart: the voice disguise toggle of an anonymous developer chat, always on, and what a tap on it says
  ///
  /// In en, this message translates to:
  /// **'Your voice is disguised in this chat'**
  String get devVoiceDisguised;

  /// widgets/dev_note.dart: the menu button in the developer chat's header
  ///
  /// In en, this message translates to:
  /// **'Chat options'**
  String get devChatOptions;

  /// screens/requests_screen.dart: the name on a request from someone filed on an id of their own, because the name they gave is bound here to another key. the shield line under it says which name they gave
  ///
  /// In en, this message translates to:
  /// **'Someone new'**
  String get requestsSomeoneNew;

  /// widgets/kryfo_link_text.dart: sheet title, a link gives three words someone here already goes by, with another key
  ///
  /// In en, this message translates to:
  /// **'Someone else uses these words'**
  String get nameTakenTitle;

  /// widgets/kryfo_link_text.dart: the words of a link are held here by someone a request, an introduction or a group gave them to, never checked, with no chat yet
  ///
  /// In en, this message translates to:
  /// **'Someone here got these words from a request, an introduction or a group, with a different key, and nobody checked them. Words can be copied. If this link came from the person you know, use it, then compare the safety number with them.'**
  String get nameTakenLine;

  /// widgets/kryfo_link_text.dart: as nameTakenLine, when the one holding the words has a chat here; using the link deletes that chat
  ///
  /// In en, this message translates to:
  /// **'Your chat under these words came from a request, an introduction or a group, with a different key, and nobody checked it. Words can be copied. If this link came from the person you know, use it: that chat is deleted, and you compare the safety number in the new one. Not sure where the link came from? Keep the one you have.'**
  String get nameTakenChatLine;

  /// widgets/kryfo_link_text.dart: as nameTakenLine, when the one holding the words was added here by hand and their chat was deleted. only an add the person makes is asked; nothing that came by itself takes the words
  ///
  /// In en, this message translates to:
  /// **'You deleted a chat under these words, which ran on a different key. If this link came from the person you know, use it, then compare the safety number with them.'**
  String get nameTakenDeletedLine;

  /// widgets/kryfo_link_text.dart: as nameTakenLine, for words whose holder was taken off this phone by notThemButton. only an add the person makes takes them again, after this
  ///
  /// In en, this message translates to:
  /// **'You took someone off this phone under these words because they were not who they said. If this link came from the person you know, use it, then compare the safety number with them.'**
  String get nameTakenTombLine;

  /// nameTakenTombLine as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'You took someone off this computer under these words because they were not who they said. If this link came from the person you know, use it, then compare the safety number with them.'**
  String get nameTakenTombLineDesk;

  /// widgets/kryfo_link_text.dart: button, the link takes the words over
  ///
  /// In en, this message translates to:
  /// **'Use this link'**
  String get nameTakenUse;

  /// widgets/kryfo_link_text.dart: button, nothing is added and the one here keeps the words
  ///
  /// In en, this message translates to:
  /// **'Keep the one I have'**
  String get nameTakenKeep;

  /// app/links.dart: a link, card or handle that is your own was added
  ///
  /// In en, this message translates to:
  /// **'This is your own invite. Share it with someone else to connect.'**
  String get appYourOwnInvite;

  /// app/links.dart, handleHaloUriAdded: a scanned or pasted card comes from a phone on Kryfo 0.5 or older, which has no post-quantum key; no chat can start until that person updates. id is their three words
  ///
  /// In en, this message translates to:
  /// **'{id} needs to update Kryfo before you can add each other.'**
  String appLinkNeedsUpdate(Object id);

  /// app/links.dart, handleHaloUriAdded: a scanned or pasted card, or the one behind a handle, names someone already here with another key, someone who was added or checked. which one is who they say only the safety number tells
  ///
  /// In en, this message translates to:
  /// **'Someone here already goes by {id}, with a different key. Compare the safety number with them to know who is who. Nothing was added.'**
  String appLinkWordsTaken(Object id);

  /// app/links.dart, handleHaloUriAdded: a card names someone verified here under another key. a verified contact is never replaced
  ///
  /// In en, this message translates to:
  /// **'You verified {id} with a different key. Nothing was added.'**
  String appLinkWordsVerified(Object id);

  /// app/links.dart: adding someone who is blocked; the Blocked page in Settings lets them back
  ///
  /// In en, this message translates to:
  /// **'You blocked {id}. Unblock them under Blocked in Settings to add them again.'**
  String appTheyAreBlocked(Object id);

  /// widgets/not_them.dart: under the safety number, and on the compare card on a contact page: the number they read out is not the one on this screen. a tap brings up notThemButton
  ///
  /// In en, this message translates to:
  /// **'The numbers are different'**
  String get notThemNumbersDiffer;

  /// widgets/not_them.dart: after notThemNumbersDiffer, above notThemButton: what a different number means
  ///
  /// In en, this message translates to:
  /// **'If the numbers really differ, someone else may be using their name or sitting between you.'**
  String get notThemLine;

  /// widgets/not_them.dart: button, rose: the contact goes from this phone and the key the number was made from is blocked. asks first (notThemSheetTitle)
  ///
  /// In en, this message translates to:
  /// **'This isn\'t them'**
  String get notThemButton;

  /// widgets/not_them.dart: sheet title after notThemButton
  ///
  /// In en, this message translates to:
  /// **'Remove this contact and block its key?'**
  String get notThemSheetTitle;

  /// widgets/not_them.dart: under notThemSheetTitle. the same three words on another key are not blocked
  ///
  /// In en, this message translates to:
  /// **'The chat, its messages and its files go from this phone. Only a link or code you add takes their three words again. Compare the safety number with whoever you add.'**
  String get notThemSheetLine;

  /// notThemSheetLine as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'The chat, its messages and its files go from this computer. Only a link or code you add takes their three words again. Compare the safety number with whoever you add.'**
  String get notThemSheetLineDesk;

  /// widgets/not_them.dart: the yes of that sheet
  ///
  /// In en, this message translates to:
  /// **'Remove and block'**
  String get notThemRemove;

  /// widgets/not_them.dart: toast once the contact is gone and the key blocked
  ///
  /// In en, this message translates to:
  /// **'Removed, and their key is blocked'**
  String get notThemDone;

  /// screens/group_chat_screen.dart: a line at the top of a group whose admin was taken off this phone by notThemButton. nothing that changes the group is taken any more; Leave beside it
  ///
  /// In en, this message translates to:
  /// **'Its admin was removed from this phone. Group changes no longer reach you.'**
  String get groupAdminGoneLine;

  /// groupAdminGoneLine as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Its admin was removed from this computer. Group changes no longer reach you.'**
  String get groupAdminGoneLineDesk;

  /// screens/blocked_screen.dart: a row on the Blocked page for a key blocked by notThemButton. no name is kept for it; its key number shows under it
  ///
  /// In en, this message translates to:
  /// **'Blocked key'**
  String get blockedKey;

  /// app/links.dart, handleHaloUriAdded: a link, card, code or handle whose key was blocked by notThemButton. the Blocked page lets it back
  ///
  /// In en, this message translates to:
  /// **'You blocked this key. Unblock it under Blocked in Settings to add it.'**
  String get appKeyBlocked;

  /// app/links.dart: the developer's card opened after his chat was deleted; only the settings row starts a new one
  ///
  /// In en, this message translates to:
  /// **'You deleted the chat with Marios. To start a new one, tap Write to Marios in Settings.'**
  String get devLinkGone;

  /// lock_state.dart: the pad is held past a minute and a half; left is minutes:seconds or hours:minutes:seconds
  ///
  /// In en, this message translates to:
  /// **'Too many tries · {left}'**
  String lockTooManyTriesFor(Object left);

  /// gifs/gif_picture.dart, gifs/gif_opt_in.dart: the small badge on a gif in a chat, and the opt-in sheet's mark. the format's name, the same in every language
  ///
  /// In en, this message translates to:
  /// **'GIF'**
  String get gifBadge;

  /// gifs/gif_picture.dart: screen reader label of the play mark on a still gif, shown when the phone asks for reduced motion
  ///
  /// In en, this message translates to:
  /// **'Play GIF'**
  String get gifPlay;

  /// gifs/gif_opt_in.dart: a point of the opt-in sheet, a gif you send goes encrypted inside the message and nobody fetches it
  ///
  /// In en, this message translates to:
  /// **'Sent inside your message'**
  String get gifSentInside;

  /// gifs/gif_opt_in.dart: title of the sheet shown before gif search is turned on
  ///
  /// In en, this message translates to:
  /// **'Search GIFs, privately'**
  String get gifOptInTitle;

  /// gifs/gif_opt_in.dart: under the title
  ///
  /// In en, this message translates to:
  /// **'GIF search needs the internet, so it stays off until you want it.'**
  String get gifOptInLead;

  /// gifs/gif_opt_in.dart: first point, on the onion route
  ///
  /// In en, this message translates to:
  /// **'Searched over Tor'**
  String get gifOptInOverTor;

  /// gifs/gif_opt_in.dart: first point, on the relay and fast routes (no tor there)
  ///
  /// In en, this message translates to:
  /// **'Searched through Kryfo'**
  String get gifOptInThroughKryfo;

  /// gifs/gif_opt_in.dart: under the first point
  ///
  /// In en, this message translates to:
  /// **'Kryfo\'s server asks the GIF service for you. The service never sees you, and the server keeps no record of what you searched.'**
  String get gifOptInAsksForYou;

  /// gifs/gif_opt_in.dart: under the first point on the Fast route (settingsFast), where the search goes from the device to our server without Tor
  ///
  /// In en, this message translates to:
  /// **'Kryfo\'s server asks the GIF service for you, so the service never sees you. On Fast our server sees your IP address while you search, and keeps no record of it or of what you searched.'**
  String get gifOptInAsksForYouFast;

  /// gifs/gif_opt_in.dart: under the second point
  ///
  /// In en, this message translates to:
  /// **'The GIF travels encrypted, like a photo. Your friend\'s phone fetches nothing.'**
  String get gifOptInLikeAPhoto;

  /// gifs/gif_opt_in.dart: third point
  ///
  /// In en, this message translates to:
  /// **'Off whenever you like'**
  String get gifOptInOffWhenever;

  /// gifs/gif_opt_in.dart: under the third point: where the switch is (the settings screen, its privacy section, the GIF search row: use the same words as those labels)
  ///
  /// In en, this message translates to:
  /// **'Settings, Privacy, GIF search. GIFs on your phone always work without it.'**
  String get gifOptInWhereToTurnOff;

  /// gifOptInWhereToTurnOff as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Settings, Privacy, GIF search. GIFs on your computer always work without it.'**
  String get gifOptInWhereToTurnOffDesk;

  /// gifs/gif_opt_in.dart: the main button
  ///
  /// In en, this message translates to:
  /// **'Turn on GIF search'**
  String get gifTurnOn;

  /// gifs/gif_opt_in.dart: the second button of the opt-in sheet and of the gifs tab's one question, leaves it off
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get gifNotNow;

  /// gifs/gif_opt_in.dart: the one question the gifs tab of the picker asks the first time it opens while gif search is off, on the onion route (tor). brand is GIPHY or Klipy
  ///
  /// In en, this message translates to:
  /// **'GIF search goes through Kryfo\'s server over Tor. {brand} never sees you. Turn it on?'**
  String gifAskOverTor(String brand);

  /// gifs/gif_opt_in.dart: the one question of the gifs tab on the Fast route (settingsFast), where the search goes from the device to our server without Tor. brand is GIPHY or Klipy
  ///
  /// In en, this message translates to:
  /// **'GIF search goes straight to Kryfo\'s server, which sees your IP address on Fast. {brand} never sees you. Turn it on?'**
  String gifAskThroughKryfo(String brand);

  /// gifs/gif_opt_in.dart: the button under that question, and the quiet button next to "GIF search is off": turns gif search on
  ///
  /// In en, this message translates to:
  /// **'Turn on'**
  String get gifAskTurnOn;

  /// gifs/gif_opt_in.dart: the gifs tab once it has asked and search is still off
  ///
  /// In en, this message translates to:
  /// **'GIF search is off'**
  String get gifSearchOff;

  /// gifs/gif_opt_in.dart: under "GIF search is off", taps to the tab of gifs saved on the phone. the words between asterisks are that tab's name, as gifPhoneTab says it
  ///
  /// In en, this message translates to:
  /// **'GIFs saved on your phone are in *On this phone*.'**
  String get gifSavedOnPhone;

  /// gifSavedOnPhone as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'GIFs saved on your computer are in *On this computer*.'**
  String get gifSavedOnPhoneDesk;

  /// stickers/sticker_sheet.dart: a tab of the sticker picker
  ///
  /// In en, this message translates to:
  /// **'GIFs'**
  String get gifTab;

  /// stickers/sticker_sheet.dart: a tab of the sticker picker: gifs saved on the phone
  ///
  /// In en, this message translates to:
  /// **'On this phone'**
  String get gifPhoneTab;

  /// gifPhoneTab as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'On this computer'**
  String get gifPhoneTabDesk;

  /// gifs/gif_panel.dart: the empty search field
  ///
  /// In en, this message translates to:
  /// **'Search GIFs'**
  String get gifSearchHint;

  /// gifs/gif_panel.dart: tooltip and screen reader label of the x in the search field
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get gifClear;

  /// gifs/gif_panel.dart: next to the route chip (Onion · 3 hops, Relay · 1 hop, Fast) under the search field
  ///
  /// In en, this message translates to:
  /// **'The GIF service never sees you'**
  String get gifServiceNeverSeesYou;

  /// gifs/gif_panel.dart: header over the gifs shown while the search field is empty
  ///
  /// In en, this message translates to:
  /// **'Trending'**
  String get gifTrending;

  /// gifs/gif_panel.dart: tor is not up yet
  ///
  /// In en, this message translates to:
  /// **'Tor is still connecting. GIFs come once it is up.'**
  String get gifOffline;

  /// gifs/gif_panel.dart: the server is busy
  ///
  /// In en, this message translates to:
  /// **'A lot of searches right now. Try again in a moment.'**
  String get gifBusy;

  /// gifs/gif_panel.dart: the server did not answer
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t reach Kryfo\'s GIF service.'**
  String get gifUnreachable;

  /// gifs/gif_panel.dart: a search with no results
  ///
  /// In en, this message translates to:
  /// **'No GIFs found. Try other words.'**
  String get gifNothingFound;

  /// gifs/gif_panel.dart: at the end of the grid when the next page failed, followed by "Try again"
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load more'**
  String get gifCouldNotLoadMore;

  /// gifs/gif_panel.dart: screen reader label of the spinner under the grid
  ///
  /// In en, this message translates to:
  /// **'Loading GIFs'**
  String get gifLoading;

  /// gifs/gif_panel.dart: toast when the picked gif could not be downloaded
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t get that GIF. Try again.'**
  String get gifCouldNotGet;

  /// gifs/gif_panel.dart: the provider's attribution, as its terms ask. kept in English in every language, like the provider's own mark. brand is GIPHY or Klipy
  ///
  /// In en, this message translates to:
  /// **'Powered by {brand}'**
  String gifPoweredBy(String brand);

  /// gifs/gif_panel.dart: small line under the attribution. brand is GIPHY or Klipy
  ///
  /// In en, this message translates to:
  /// **'Searched through Kryfo, {brand} never sees you.'**
  String gifNeverSeesYou(String brand);

  /// gifs/gif_panel.dart: screen reader label of a result in the grid. number is its place, already formatted
  ///
  /// In en, this message translates to:
  /// **'GIF {number}'**
  String gifTileA11y(String number);

  /// gifs/gif_panel.dart: the On this phone tab
  ///
  /// In en, this message translates to:
  /// **'GIFs saved on this phone. Nothing goes online.'**
  String get gifPhoneLine;

  /// gifPhoneLine as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'GIFs saved on this computer. Nothing goes online.'**
  String get gifPhoneLineDesk;

  /// gifs/gif_panel.dart: button on the On this phone tab, opens the system file picker
  ///
  /// In en, this message translates to:
  /// **'Choose a GIF'**
  String get gifPhoneChoose;

  /// screens/settings_screen.dart: privacy section row with a switch
  ///
  /// In en, this message translates to:
  /// **'GIF search'**
  String get settingsGifSearch;

  /// screens/settings_screen.dart: under the GIF search row
  ///
  /// In en, this message translates to:
  /// **'Off until you turn it on. Kryfo\'s server searches for you, so the GIF service never sees you.'**
  String get settingsGifSearchHint;

  /// screens/share_sheet.dart: title of the picker for words shared from another app
  ///
  /// In en, this message translates to:
  /// **'Choose a chat'**
  String get shareChooseChat;

  /// screens/share_sheet.dart: the same picker with no chats at all yet
  ///
  /// In en, this message translates to:
  /// **'No chats yet'**
  String get shareNoChats;

  /// screens/share_sheet.dart: the same picker when everyone there is blocked
  ///
  /// In en, this message translates to:
  /// **'No one to share with'**
  String get shareNoOne;

  /// screens/share_files_sheet.dart: a photo shared from another app, the choice that opens the photo checker
  ///
  /// In en, this message translates to:
  /// **'Check this photo'**
  String get shareCheckPhoto;

  /// screens/share_files_sheet.dart: the same choice for a shared video
  ///
  /// In en, this message translates to:
  /// **'Check this video'**
  String get shareCheckVideo;

  /// screens/share_files_sheet.dart: the line under "Send to a chat" for a shared photo or video: location and camera details are removed before it is sent
  ///
  /// In en, this message translates to:
  /// **'Its hidden details come off first'**
  String get shareSendCleanLine;

  /// screens/share_files_sheet.dart: the line under "Check this photo": the checker shows what the file holds, offline
  ///
  /// In en, this message translates to:
  /// **'See what it carries, right on this phone'**
  String get shareCheckLine;

  /// screens/share_files_sheet.dart: toast when a shared file turns out bigger than the limit while it is copied in. max is like 50.0 mb
  ///
  /// In en, this message translates to:
  /// **'Files can be up to {max}. This one is bigger.'**
  String shareFileOverLimit(String max);

  /// screens/share_files_sheet.dart: asked before one shared file goes to the chat picked, above its name
  ///
  /// In en, this message translates to:
  /// **'Send this file?'**
  String get shareSendFile;

  /// screens/share_files_sheet.dart: asked before shared files go to the chat picked, above their names
  ///
  /// In en, this message translates to:
  /// **'{count, plural, other{Send these {count} files?}}'**
  String shareSendFiles(int count);

  /// screens/share_files_sheet.dart: toast when a shared photo is too big to be read and shrunk at all. size and max are like 230.4 mb and 200.0 mb
  ///
  /// In en, this message translates to:
  /// **'This photo is {size}. Kryfo makes photos ready up to {max}.'**
  String sharePhotoTooBig(String size, String max);

  /// screens/chat_screen.dart: toast when a shared photo, shrunk as a gallery pick is, is still over the chat file limit. size and max are like 52.1 mb and 50.0 mb
  ///
  /// In en, this message translates to:
  /// **'This photo is still {size} made smaller. Files in this chat can be up to {max}.'**
  String sharePhotoOverLimit(String size, String max);

  /// widgets/reconnect_valve.dart: a send has waited on tor a minute
  ///
  /// In en, this message translates to:
  /// **'Still connecting… Your messages go out as soon as the connection is back.'**
  String get valveStillConnecting;

  /// widgets/reconnect_valve.dart: a reconnect by hand did not bring tor back
  ///
  /// In en, this message translates to:
  /// **'Kryfo could not reconnect. Restarting it fixes this and keeps your messages.'**
  String get valveCouldNotReconnect;

  /// widgets/reconnect_valve.dart: button that restarts the app, queue kept
  ///
  /// In en, this message translates to:
  /// **'Restart Kryfo'**
  String get valveRestartKryfo;

  /// widgets/update_card.dart: card title, a newer Kryfo is on the site
  ///
  /// In en, this message translates to:
  /// **'Update available'**
  String get updateAvailable;

  /// widgets/update_card.dart: the line under the title, tap opens the download page
  ///
  /// In en, this message translates to:
  /// **'Kryfo {version} is ready to download'**
  String updateReady(String version);

  /// screens/settings_screen.dart: switch for the daily update check
  ///
  /// In en, this message translates to:
  /// **'Check for updates'**
  String get settingsCheckForUpdates;

  /// screens/settings_screen.dart: what the update check does
  ///
  /// In en, this message translates to:
  /// **'Once a day over Tor. Asks kryfo.app for the newest version and sends nothing about you.'**
  String get settingsCheckForUpdatesHint;

  /// screens/settings_screen.dart: button under the update switch, one check at once over Tor
  ///
  /// In en, this message translates to:
  /// **'Check now'**
  String get settingsCheckNow;

  /// screens/settings_screen.dart: the check now row while the check runs
  ///
  /// In en, this message translates to:
  /// **'Checking…'**
  String get settingsCheckNowBusy;

  /// screens/settings_screen.dart: sheet button after a check by hand found a newer Kryfo, opens kryfo.app/download
  ///
  /// In en, this message translates to:
  /// **'Open the download page'**
  String get updateOpenPage;

  /// screens/settings_screen.dart: toast after a check by hand, this copy is the newest
  ///
  /// In en, this message translates to:
  /// **'You have the newest Kryfo'**
  String get updateNewest;

  /// screens/settings_screen.dart: toast after a check by hand that got no trusted answer: Tor down or a bad signature
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t check. Try again later.'**
  String get updateCouldNotCheck;

  /// a chat's menu: the switch that disguises your voice notes in this chat, remembered per chat
  ///
  /// In en, this message translates to:
  /// **'Disguise my voice here'**
  String get voiceDisguiseHere;

  /// screens/chat_screen.dart, screens/contact_screen.dart, screens/group_info_screen.dart: the per-chat switch that blocks screenshots on both phones
  ///
  /// In en, this message translates to:
  /// **'Block screenshots'**
  String get chatBlockScreenshots;

  /// screens/chat_screen.dart, screens/contact_screen.dart, screens/home_screen.dart: under the switch while the other side does not block yet: an older Kryfo, or Kryfo on a computer, which cannot block
  ///
  /// In en, this message translates to:
  /// **'Available when they use the latest Kryfo on a phone'**
  String get chatShotsWhenTheyUpdate;

  /// chatShotsWhenTheyUpdate as a computer shows it (linux and windows): a computer cannot block screenshots, so the switch is not offered there
  ///
  /// In en, this message translates to:
  /// **'Available in Kryfo for Android'**
  String get chatShotsWhenTheyUpdateDesk;

  /// screens/contact_screen.dart: under the switch while it is on
  ///
  /// In en, this message translates to:
  /// **'Kryfo blocks screenshots and screen recording of this chat on both phones, and copying, forwarding or saving each other’s messages.'**
  String get chatShotsBothPhones;

  /// screens/contact_screen.dart: under the switch while it is off, what it does
  ///
  /// In en, this message translates to:
  /// **'Blocks screenshots and screen recording on both phones, and copying, forwarding or saving each other’s messages.'**
  String get chatShotsBlocksBoth;

  /// screens/chat_screen.dart: screen reader label of the small mark in the chat header
  ///
  /// In en, this message translates to:
  /// **'Kryfo blocks screenshots in this chat'**
  String get chatShotsBlockedHere;

  /// screens/chat_screen.dart, screens/group_chat_screen.dart: one quiet line under a message menu for the other person's message in a chat that blocks screenshots
  ///
  /// In en, this message translates to:
  /// **'Copying, forwarding and saving their messages is off in this chat'**
  String get chatShotsMenuNote;

  /// widgets/video_bubble.dart: toast when a file of the other person's in a chat that blocks screenshots is tapped to open in another app
  ///
  /// In en, this message translates to:
  /// **'Opening their files in other apps is off in this chat'**
  String get chatShotsKeptOpen;

  /// screens/search_screen.dart: the one line a chat that blocks screenshots, or a room, shows in search: how many matched, and to open the chat
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} match · open the chat to see it} other{{count} matches · open the chat to see them}}'**
  String searchKeptMatches(int count);

  /// screens/saved_screen.dart: what a saved message from a chat that blocks screenshots, or from a room, shows in Saved
  ///
  /// In en, this message translates to:
  /// **'Saved from a chat that blocks screenshots · open the chat to see it'**
  String get savedKeptInChat;

  /// screens/group_chat_screen.dart: one quiet line under a room message menu for someone else's message
  ///
  /// In en, this message translates to:
  /// **'Copying, forwarding and saving others’ messages is off in this room'**
  String get roomShotsMenuNote;

  /// widgets/video_bubble.dart: toast when someone else's file in a room is tapped to open in another app
  ///
  /// In en, this message translates to:
  /// **'Opening others’ files in other apps is off in this room'**
  String get roomShotsKeptOpen;

  /// widgets/shots_line.dart: the line in the chat where you turned the block on
  ///
  /// In en, this message translates to:
  /// **'You turned on screenshot blocking. Copying, forwarding and saving each other’s messages is off too.'**
  String get chatShotsYouTurnedOn;

  /// widgets/shots_line.dart: the line in the chat where you turned the block off
  ///
  /// In en, this message translates to:
  /// **'You turned off screenshot blocking'**
  String get chatShotsYouTurnedOff;

  /// widgets/shots_line.dart, screens/chat_screen.dart: the quiet line in a chat made before Kryfo 0.6, where both phones moved its session to post-quantum encryption (identity v4 pq restart). said once, on both phones; positive, no action
  ///
  /// In en, this message translates to:
  /// **'Messages in this chat now use post-quantum encryption'**
  String get chatNowPostQuantum;

  /// widgets/shots_line.dart: the line in the chat where the other person turned the block on
  ///
  /// In en, this message translates to:
  /// **'{name} turned on screenshot blocking. Copying, forwarding and saving each other’s messages is off too.'**
  String chatShotsTheyTurnedOn(String name);

  /// widgets/shots_line.dart: the line in the chat where the other person turned the block off
  ///
  /// In en, this message translates to:
  /// **'{name} turned off screenshot blocking'**
  String chatShotsTheyTurnedOff(String name);

  /// screens/group_chat_screen.dart: the line a room shows on its first open
  ///
  /// In en, this message translates to:
  /// **'Kryfo blocks screenshots and screen recording of this room on every phone in it, and copying, forwarding or saving each other’s messages.'**
  String get roomShotsBlocked;

  /// roomShotsBlocked as a computer shows it (linux and windows): a computer cannot block screenshots, so only the copying, forwarding and saving limits are its own
  ///
  /// In en, this message translates to:
  /// **'Copying, forwarding and saving each other’s messages is off in this room. Kryfo for Android also blocks screenshots and screen recording of it.'**
  String get roomShotsBlockedDesk;

  /// screens/group_info_screen.dart: under the screenshot switch of a room, which cannot be turned off
  ///
  /// In en, this message translates to:
  /// **'Always on in a room, on every phone in it'**
  String get roomShotsAlwaysOn;

  /// roomShotsAlwaysOn as a computer shows it (linux and windows): a computer cannot block screenshots, so only the copying, forwarding and saving limits are its own
  ///
  /// In en, this message translates to:
  /// **'Always on in a room, in Kryfo for Android'**
  String get roomShotsAlwaysOnDesk;

  /// screens/home_screen.dart: title of the one-time card for people who had the old switch for the whole app on
  ///
  /// In en, this message translates to:
  /// **'Screenshot blocking is now per chat.'**
  String get homeShotsPerChat;

  /// screens/home_screen.dart: the card line
  ///
  /// In en, this message translates to:
  /// **'Turn it on for all your chats?'**
  String get homeShotsTurnOnForAll;

  /// screens/home_screen.dart: the card button that turns the block on in every chat that can
  ///
  /// In en, this message translates to:
  /// **'Turn on for all'**
  String get homeShotsTurnOn;

  /// screens/home_screen.dart: the card button that leaves the chats as they are and closes the card for good
  ///
  /// In en, this message translates to:
  /// **'Leave them off'**
  String get homeShotsLeaveOff;

  /// screens/home_screen.dart: the card's line after its question: the other phone blocks too, and the other person sees who turned it on
  ///
  /// In en, this message translates to:
  /// **'Kryfo blocks them on the other phone too, and copying, forwarding and saving each other’s messages turns off. They’ll see that you turned it on.'**
  String get homeShotsTheySeeIt;

  /// screens/home_screen.dart: toast after the card turned the block on
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Kryfo now blocks screenshots in {count} chat} other{Kryfo now blocks screenshots in {count} chats}}'**
  String homeShotsTurnedOn(int count);

  /// the mic's screen reader hint while voice notes in this chat go out disguised
  ///
  /// In en, this message translates to:
  /// **'Your voice is disguised in this chat'**
  String get voiceDisguisedHere;

  /// the lock above the mic while a voice note is held: slide up and the recording goes on hands free
  ///
  /// In en, this message translates to:
  /// **'Slide up to lock'**
  String get voiceSlideUpToLock;

  /// a locked voice note: stops the recording and shows it to hear before sending
  ///
  /// In en, this message translates to:
  /// **'Stop recording'**
  String get voiceStopRecording;

  /// a locked voice note: throws it away unsent
  ///
  /// In en, this message translates to:
  /// **'Delete voice note'**
  String get voiceDeleteNote;

  /// the chip on a voice note before it is sent, while it goes out disguised
  ///
  /// In en, this message translates to:
  /// **'Disguised'**
  String get voiceDisguised;

  /// the chip on a voice note before it is sent, while it goes out as recorded
  ///
  /// In en, this message translates to:
  /// **'Your voice'**
  String get voiceYourVoice;

  /// the chip's screen reader name: switches this note between your voice and a disguised one
  ///
  /// In en, this message translates to:
  /// **'Disguise this note'**
  String get voiceDisguiseThisNote;

  /// a voice note that was to go out disguised and could not be: it is not sent as it was recorded
  ///
  /// In en, this message translates to:
  /// **'This note could not be disguised, so it was not sent'**
  String get voiceNotDisguised;

  /// the phone is too full to record or disguise a voice note; the note waits where it is
  ///
  /// In en, this message translates to:
  /// **'Not enough free space on this phone. Free up some space and try again.'**
  String get voiceNoRoom;

  /// voiceNoRoom as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Not enough free space on this computer. Free up some space and try again.'**
  String get voiceNoRoomDesk;

  /// a voice note that was to go out disguised could not be, because the phone is too full: it is not sent as it was recorded
  ///
  /// In en, this message translates to:
  /// **'There was not enough free space to disguise this note, so it was not sent'**
  String get voiceNoRoomNotSent;

  /// under a voice note sent while its disguise is still being made
  ///
  /// In en, this message translates to:
  /// **'Disguising'**
  String get voiceDisguising;

  /// said after the next unlock: the app locked while a voice note was still being disguised or saved, and the note was dropped, not sent
  ///
  /// In en, this message translates to:
  /// **'Kryfo locked before your voice note went out, so it was not sent'**
  String get voiceLockedNotSent;

  /// a voice note this phone could not keep in its chat, so it was dropped and never sent
  ///
  /// In en, this message translates to:
  /// **'Your voice note was not sent'**
  String get voiceNotSent;

  /// settings: voice notes go out disguised in every chat that has not chosen for itself
  ///
  /// In en, this message translates to:
  /// **'Disguise my voice by default'**
  String get settingsDisguiseByDefault;

  /// settings: under the default voice disguise switch
  ///
  /// In en, this message translates to:
  /// **'Each chat can change it in its menu'**
  String get settingsDisguiseByDefaultHint;

  /// widgets/media_bubbles.dart: the plain line under a file that is an app installer (apk). Kryfo never installs it, only saves it
  ///
  /// In en, this message translates to:
  /// **'This is an app installer. Only install apps from people you trust.'**
  String get fileInstallerLine;

  /// widgets/media_bubbles.dart: screen reader name for a file that is an app installer (apk)
  ///
  /// In en, this message translates to:
  /// **'App installer'**
  String get fileAppInstaller;

  /// message menu and file bubble: saves the file through the system save window
  ///
  /// In en, this message translates to:
  /// **'Save to device'**
  String get fileSaveToDevice;

  /// widgets/media_bubbles.dart: screen reader hint on a file bubble, a tap opens it in another app
  ///
  /// In en, this message translates to:
  /// **'Opens in another app'**
  String get fileOpenHint;

  /// file_save.dart: toast once a file was saved, when the place is not known
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get fileSaved;

  /// file_save.dart: toast once a file was saved. the placeholder is a folder like Download, or the app that holds it
  ///
  /// In en, this message translates to:
  /// **'Saved in {place}'**
  String fileSavedIn(String place);

  /// file_save.dart: toast when a file was saved but the copy could not be read back
  ///
  /// In en, this message translates to:
  /// **'Saved, but Kryfo couldn\'t check the copy'**
  String get fileSavedUnchecked;

  /// file_save.dart: toast when saving a file failed
  ///
  /// In en, this message translates to:
  /// **'Could not save the file'**
  String get fileNotSaved;

  /// toast: a received file was not saved because the place picked in the save dialog had no room
  ///
  /// In en, this message translates to:
  /// **'Not saved: there isn\'t enough space there'**
  String get fileNotSavedNoSpace;

  /// chat and group: toast when a picked file is over the limit. size and max are like 12.4 mb and 8.0 mb
  ///
  /// In en, this message translates to:
  /// **'This file is {size}. Files can be up to {max}.'**
  String fileTooBig(String size, String max);

  /// screens/chat_screen.dart: second line on the send sheet for a big file of a kind Kryfo does not clean (anything but photos and videos)
  ///
  /// In en, this message translates to:
  /// **'This file goes exactly as it is. Kryfo cleans photos, videos, PDF, Office and OpenDocument files, and audio.'**
  String get fileGoesAsItIs;

  /// screens/chat_screen.dart: second line on the question before a big send of several files, some of a kind Kryfo does not clean
  ///
  /// In en, this message translates to:
  /// **'Photos, videos, documents and audio are cleaned. Other files go as they are.'**
  String get fileSomeGoAsTheyAre;

  /// widgets/voice_mic.dart: toast when a recording reaches the longest a voice note may be (kVoiceMax, 30 minutes) and stops into the preview by itself
  ///
  /// In en, this message translates to:
  /// **'Voice notes stop at 30 minutes. Listen to it, then send it.'**
  String get voiceStoppedAtLimit;

  /// screens/notifications_screen.dart: the helper app card
  ///
  /// In en, this message translates to:
  /// **'Its server sees your IP address and when messages come.\nNever what they say. Instant and light.'**
  String get gettingMessagesHelperBody;

  /// screens/notifications_screen.dart: the pill on the greyed helper app card while the route is not Private. switches the route to Private
  ///
  /// In en, this message translates to:
  /// **'Switch to Private'**
  String get gettingMessagesHelperUseOnion;

  /// screens/notifications_screen.dart: the pill on the helper app card once it can be picked. opens the sheet that finds or gets a helper app
  ///
  /// In en, this message translates to:
  /// **'Set up'**
  String get gettingMessagesHelperSetUp;

  /// screens/notifications_screen.dart: under the status line in helper app mode
  ///
  /// In en, this message translates to:
  /// **'Fake wake-ups are mixed in, which makes it harder for the helper\'s server to tell when real messages arrive. A helper server of your own tells our relay its address. Hidden chats, rooms past the first few, and now and then an ordinary contact, about one month in five, wait for the check-in Kryfo still makes every 15 minutes.'**
  String get gettingMessagesHelperNote;

  /// screens/notifications_screen.dart: under the helper app card, greyed out while the route is not Private. a tap switches the route to Private
  ///
  /// In en, this message translates to:
  /// **'Needs Private'**
  String get gettingMessagesHelperOnionOnly;

  /// screens/notifications_screen.dart: on the helper app card while the app still asks our relay whether it can wake phones, with a small spinner
  ///
  /// In en, this message translates to:
  /// **'Checking…'**
  String get gettingMessagesHelperChecking;

  /// screens/notifications_screen.dart: under the helper app card, greyed out on Private while our relay has not said it can wake helper apps
  ///
  /// In en, this message translates to:
  /// **'Our relay does not offer this yet'**
  String get gettingMessagesHelperRelayNotYet;

  /// screens/helper_sheet.dart: no helper app on the phone
  ///
  /// In en, this message translates to:
  /// **'You need a helper app'**
  String get helperSheetNeedTitle;

  /// screens/helper_sheet.dart: what a helper app is. UnifiedPush and ntfy are names
  ///
  /// In en, this message translates to:
  /// **'A helper app keeps one light connection for all your apps and wakes Kryfo when something arrives. Any UnifiedPush helper works, ntfy is a good start.'**
  String get helperSheetNeedLine;

  /// screens/helper_sheet.dart: button, opens the ntfy page in the app store. ntfy is a name
  ///
  /// In en, this message translates to:
  /// **'Get ntfy'**
  String get helperSheetGetNtfy;

  /// screens/helper_sheet.dart: link to the list of UnifiedPush helper apps
  ///
  /// In en, this message translates to:
  /// **'Other helper apps'**
  String get helperSheetOtherApps;

  /// screens/helper_sheet.dart: the helper apps on the phone to pick from
  ///
  /// In en, this message translates to:
  /// **'Choose a helper app'**
  String get helperSheetPickTitle;

  /// screens/helper_sheet.dart: under the title
  ///
  /// In en, this message translates to:
  /// **'Kryfo only asks it to wake the app. Your messages never pass through it.'**
  String get helperSheetPickLine;

  /// screens/helper_sheet.dart: the helper app answered and is set up. {name} is its name
  ///
  /// In en, this message translates to:
  /// **'{name} is set up'**
  String helperSheetSetUp(Object name);

  /// screens/helper_sheet.dart: the helper app gave no address to be woken on. {name} is its name
  ///
  /// In en, this message translates to:
  /// **'{name} did not answer. Try again.'**
  String helperSheetNoAnswer(Object name);

  /// screens/home_screen.dart: the helper app that woke Kryfo was uninstalled
  ///
  /// In en, this message translates to:
  /// **'Your helper app is gone'**
  String get homeHelperGoneTitle;

  /// screens/home_screen.dart: under the title
  ///
  /// In en, this message translates to:
  /// **'Kryfo checks in every 15 minutes until you choose another way.'**
  String get homeHelperGoneLine;

  /// screens/home_screen.dart: button, opens getting messages
  ///
  /// In en, this message translates to:
  /// **'Choose another way'**
  String get homeHelperGoneChoose;

  /// screens/home_screen.dart: our relay stopped waking Kryfo through the helper app
  ///
  /// In en, this message translates to:
  /// **'The relay stopped waking Kryfo'**
  String get homeHelperRelayTitle;

  /// screens/notifications_screen.dart: in helper app mode, when our relay keeps refusing some registrations
  ///
  /// In en, this message translates to:
  /// **'Our relay is not taking some of this phone\'s registrations at the moment. Those chats arrive with the check-in every 15 minutes, and Kryfo keeps trying. Choosing another helper app or server can help too.'**
  String get gettingMessagesHelperRefused;

  /// widgets/album_grid.dart: what a screen reader says for an album; the notification and the chat list line too
  ///
  /// In en, this message translates to:
  /// **'Album, {count} items'**
  String albumLabel(Object count);

  /// album viewer and send preview: which item is shown
  ///
  /// In en, this message translates to:
  /// **'{at} of {total}'**
  String albumCounter(Object at, Object total);

  /// widgets/album_grid.dart: the last tile stands for this many more
  ///
  /// In en, this message translates to:
  /// **'{count} more'**
  String albumMore(Object count);

  /// widgets/album_grid.dart: an album item that has not landed yet
  ///
  /// In en, this message translates to:
  /// **'On its way'**
  String get albumOnItsWay;

  /// a reply quoting an album
  ///
  /// In en, this message translates to:
  /// **'Album'**
  String get albumQuoted;

  /// confirm sheet: taking back a whole album
  ///
  /// In en, this message translates to:
  /// **'Unsend this album?'**
  String get albumUnsendTitle;

  /// send preview: the tile that reopens the picker
  ///
  /// In en, this message translates to:
  /// **'Add more'**
  String get mediaSendAddMore;

  /// send preview: drop the item shown
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get mediaSendRemove;

  /// send preview: the protect switch
  ///
  /// In en, this message translates to:
  /// **'Protect from screenshots'**
  String get mediaSendProtect;

  /// send preview: the protect switch turned on
  ///
  /// In en, this message translates to:
  /// **'Protected · screenshots are blocked'**
  String get mediaSendProtectedOn;

  /// send preview: more were picked than one send takes
  ///
  /// In en, this message translates to:
  /// **'Up to {count} at a time'**
  String mediaSendUpTo(Object count);

  /// send preview: title for one video
  ///
  /// In en, this message translates to:
  /// **'Send video'**
  String get mediaSendVideo;

  /// a request I sent: photos and files go once they accept
  ///
  /// In en, this message translates to:
  /// **'Photos and files unlock after they accept you, to keep you both safe.'**
  String get requestSenderMediaLater;

  /// a stranger's request to me: their photos and files show once I accept
  ///
  /// In en, this message translates to:
  /// **'Photos and files unlock after you accept them, to keep you safe.'**
  String get requestReceiverMediaLater;

  /// the line in a group this phone ended, in the chat and on its row in the chat list
  ///
  /// In en, this message translates to:
  /// **'You ended this group'**
  String get groupEndedYou;

  /// the line in a group its admin ended, in the chat and on its row in the chat list
  ///
  /// In en, this message translates to:
  /// **'{name} ended this group'**
  String groupEndedBy(Object name);

  /// screens/group_chat_screen.dart: in place of the message box once the group has ended
  ///
  /// In en, this message translates to:
  /// **'This group has ended'**
  String get groupEndedBar;

  /// screens/group_info_screen.dart: the admin's row that ends the group for everyone, and the button that confirms it
  ///
  /// In en, this message translates to:
  /// **'End group'**
  String get groupInfoEndGroup;

  /// screens/group_info_screen.dart: the title of the sheet that asks before ending the group
  ///
  /// In en, this message translates to:
  /// **'End this group for everyone?'**
  String get groupInfoEndThisGroup;

  /// screens/group_info_screen.dart: under that title: ending deletes the group's messages and media for everyone
  ///
  /// In en, this message translates to:
  /// **'It\'s deleted for everyone: its messages and media are removed from every updated member\'s phone.'**
  String get groupInfoEndGroupLine;

  /// groupInfoEndGroupLine as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'It\'s deleted for everyone: its messages and media are removed from every updated member\'s device.'**
  String get groupInfoEndGroupLineDesk;

  /// group info and the chat list menu: in place of Leave group once the group has ended
  ///
  /// In en, this message translates to:
  /// **'Delete group'**
  String get groupInfoDeleteGroup;

  /// the title of the sheet that asks before deleting an ended group from this phone
  ///
  /// In en, this message translates to:
  /// **'Delete this group?'**
  String get groupInfoDeleteThisGroup;

  /// under that title, for an ended group whose content is already gone
  ///
  /// In en, this message translates to:
  /// **'The ended group goes from your chat list.'**
  String get groupInfoDeleteGroupLine;

  /// sent once as a plain message to members on an older version, who cannot see the group as ended. written as the admin
  ///
  /// In en, this message translates to:
  /// **'I ended this group, so no one can send in it anymore. Update Kryfo to see it as ended.'**
  String get groupEndedOldNotice;

  /// screens/group_info_screen.dart: a smaller line under that, saying where the removal reaches
  ///
  /// In en, this message translates to:
  /// **'Kryfo removes it from every member\'s phone that has the update.'**
  String get groupInfoEndGroupDetail;

  /// groupInfoEndGroupDetail as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Kryfo removes it from every member\'s device that has the update.'**
  String get groupInfoEndGroupDetailDesk;

  /// translate/translate_bubble.dart and the message menu: under a message in another language
  ///
  /// In en, this message translates to:
  /// **'Translate'**
  String get translateAction;

  /// under a translated message, and in its menu: back to the words as they were sent
  ///
  /// In en, this message translates to:
  /// **'Show original'**
  String get translateShowOriginal;

  /// the bar at the top of a chat in another language: one tap translates the whole chat into the reader's language
  ///
  /// In en, this message translates to:
  /// **'Translate to {language}'**
  String translateBarTo(Object language);

  /// the bar's small menu button, for screen readers
  ///
  /// In en, this message translates to:
  /// **'Translation options'**
  String get translateBarMore;

  /// in a translate menu: nothing in this language is offered for translation until the person takes it off the list in settings
  ///
  /// In en, this message translates to:
  /// **'Never offer for {language}'**
  String translateBarNever(Object language);

  /// in the bar's menu: the bar goes away in this chat
  ///
  /// In en, this message translates to:
  /// **'Hide in this chat'**
  String get translateBarHide;

  /// under a message while it is translated on the phone
  ///
  /// In en, this message translates to:
  /// **'Translating…'**
  String get translateWorking;

  /// under a message the translation library failed on; Try again follows it
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t translate'**
  String get translateFailed;

  /// toast when the menu's Translate is tapped on a message in a language no model reads yet
  ///
  /// In en, this message translates to:
  /// **'Translation not available for {language} yet'**
  String translateNotAvailable(String language);

  /// the small label under a translated message: the language it was written in
  ///
  /// In en, this message translates to:
  /// **'Translated from {language}'**
  String translateFrom(Object language);

  /// a second small line under a translated message that went from its language to english and from english to the reader's: two models, so it may read less well
  ///
  /// In en, this message translates to:
  /// **'Translated via English'**
  String get translateViaEnglish;

  /// the chinese language pack, and a message in chinese, by name
  ///
  /// In en, this message translates to:
  /// **'Chinese'**
  String get translateLangZh;

  /// translate/pack_sheet.dart: the sheet a translate tap opens when the language pack is not on the phone
  ///
  /// In en, this message translates to:
  /// **'Translate {language} on this phone'**
  String translatePackTitle(Object language);

  /// translatePackTitle as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Translate {language} on this computer'**
  String translatePackTitleDesk(Object language);

  /// under that title: what the pack is, its size, and how it comes
  ///
  /// In en, this message translates to:
  /// **'Messages are translated on this phone and never leave it. That needs the {language} language pack, about {size}, downloaded once over Tor.'**
  String translatePackLine(Object language, Object size);

  /// translatePackLine as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Messages are translated on this computer and never leave it. That needs the {language} language pack, about {size}, downloaded once over Tor.'**
  String translatePackLineDesk(Object language, Object size);

  /// translatePackLine on Fast, where the pack comes straight from our server
  ///
  /// In en, this message translates to:
  /// **'Messages are translated on this phone and never leave it. That needs the {language} language pack, about {size}, downloaded once from our server.'**
  String translatePackLineFast(Object language, Object size);

  /// translatePackLineFast as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Messages are translated on this computer and never leave it. That needs the {language} language pack, about {size}, downloaded once from our server.'**
  String translatePackLineFastDesk(Object language, Object size);

  /// in that sheet when the translation library does not load on this phone
  ///
  /// In en, this message translates to:
  /// **'Translation doesn\'t work on this phone.'**
  String get translatePackNoLib;

  /// translatePackNoLib as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Translation doesn\'t work on this computer.'**
  String get translatePackNoLibDesk;

  /// the button that starts a language pack download, with its size
  ///
  /// In en, this message translates to:
  /// **'Download · about {size}'**
  String translateDownload(Object size);

  /// when wi-fi only is on and the phone is not on wi-fi: go now
  ///
  /// In en, this message translates to:
  /// **'Download now anyway'**
  String get translateDownloadAnyway;

  /// a download that was stopped part way
  ///
  /// In en, this message translates to:
  /// **'Resume download'**
  String get translateResume;

  /// under the download bar: how much of the pack is here
  ///
  /// In en, this message translates to:
  /// **'{done} of {total}'**
  String translateProgress(Object done, Object total);

  /// the download is in; its files are unpacked and checked
  ///
  /// In en, this message translates to:
  /// **'Checking the files…'**
  String get translateFinishing;

  /// a pack that is on the phone, with what it takes there
  ///
  /// In en, this message translates to:
  /// **'On this phone · {size}'**
  String translateInstalled(Object size);

  /// translateInstalled as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'On this computer · {size}'**
  String translateInstalledDesk(Object size);

  /// a download asked for while wi-fi only is on and the phone is on mobile data
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi only is on, and this phone isn\'t on Wi-Fi.'**
  String get translateNeedsWifi;

  /// translateNeedsWifi as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi only is on, and this computer isn\'t on Wi-Fi.'**
  String get translateNeedsWifiDesk;

  /// a download that could not start because tor is not up; it never goes another way
  ///
  /// In en, this message translates to:
  /// **'Tor isn\'t connected yet. Try again once it is.'**
  String get translateFailNoTor;

  /// a download cut by the host or the circuit; the next try resumes
  ///
  /// In en, this message translates to:
  /// **'The download stopped. Try again and it picks up where it left off.'**
  String get translateFailNetwork;

  /// a downloaded file did not match the hash built into the app
  ///
  /// In en, this message translates to:
  /// **'A file didn\'t match what Kryfo expects, so it was thrown away. Try again.'**
  String get translateFailBadFile;

  /// the engine on this phone cannot download language packs
  ///
  /// In en, this message translates to:
  /// **'Language packs can\'t be downloaded on this phone.'**
  String get translateFailNoEngine;

  /// translateFailNoEngine as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Language packs can\'t be downloaded on this computer.'**
  String get translateFailNoEngineDesk;

  /// a download stopped part way, with what it has so far
  ///
  /// In en, this message translates to:
  /// **'Paused · {size} so far'**
  String translatePaused(Object size);

  /// screens/translation_screen.dart: its title, and the section on the settings page
  ///
  /// In en, this message translates to:
  /// **'Translation'**
  String get translateSettingsTitle;

  /// settings: the row that opens the translation page
  ///
  /// In en, this message translates to:
  /// **'Translate messages'**
  String get translateSettingsRow;

  /// under that row
  ///
  /// In en, this message translates to:
  /// **'On this phone, never on a server'**
  String get translateSettingsHint;

  /// translateSettingsHint as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'On this computer, never on a server'**
  String get translateSettingsHintDesk;

  /// translation page: the section of language packs
  ///
  /// In en, this message translates to:
  /// **'Language packs'**
  String get translatePacksSection;

  /// a pack not on the phone, with its download size
  ///
  /// In en, this message translates to:
  /// **'Not downloaded · about {size}'**
  String translateNotDownloaded(Object size);

  /// a pack being downloaded, on the translation page
  ///
  /// In en, this message translates to:
  /// **'Downloading over Tor'**
  String get translateDownloading;

  /// translateDownloading on Fast, where downloads need not go through Tor
  ///
  /// In en, this message translates to:
  /// **'Downloading...'**
  String get translateDownloadingFast;

  /// translation page: the section of the person's languages
  ///
  /// In en, this message translates to:
  /// **'Languages'**
  String get translateLanguagesSection;

  /// the languages the person reads, whose messages are not offered for translation
  ///
  /// In en, this message translates to:
  /// **'Languages I read'**
  String get translateMyLanguages;

  /// under that row and in its sheet
  ///
  /// In en, this message translates to:
  /// **'Messages in these aren\'t offered for translation.'**
  String get translateMyLanguagesHint;

  /// the language messages are translated into
  ///
  /// In en, this message translates to:
  /// **'Translate into'**
  String get translateInto;

  /// the choice that follows the app's own language
  ///
  /// In en, this message translates to:
  /// **'The app\'s language'**
  String get translateAppLanguage;

  /// translation page: the section of downloads and automatic translation
  ///
  /// In en, this message translates to:
  /// **'Downloads and chats'**
  String get translateBehaviourSection;

  /// the default for chats nobody set: translate on its own
  ///
  /// In en, this message translates to:
  /// **'Translate chats automatically'**
  String get translateAutoDefault;

  /// under that switch
  ///
  /// In en, this message translates to:
  /// **'For chats you haven\'t set yourself. Each chat can turn it on or off.'**
  String get translateAutoDefaultHint;

  /// pack downloads wait for wi-fi
  ///
  /// In en, this message translates to:
  /// **'Download packs on Wi-Fi only'**
  String get translateWifiOnly;

  /// translation page: the section on what a download says to whom
  ///
  /// In en, this message translates to:
  /// **'What stays private'**
  String get translatePrivacyTitle;

  /// under that title
  ///
  /// In en, this message translates to:
  /// **'Translation happens on this phone. No message is ever sent anywhere to be translated. Downloading a pack tells the host which pack it is. It comes over Tor, so the host doesn\'t learn who asked.'**
  String get translatePrivacyNote;

  /// translatePrivacyNote as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Translation happens on this computer. No message is ever sent anywhere to be translated. Downloading a pack tells the host which pack it is. It comes over Tor, so the host doesn\'t learn who asked.'**
  String get translatePrivacyNoteDesk;

  /// translatePrivacyNote on Fast: the pack comes straight from our server
  ///
  /// In en, this message translates to:
  /// **'Translation happens on this phone. No message is ever sent anywhere to be translated. Downloading a pack tells the host which pack it is. On Fast, it comes straight from our server. We see which pack, and keep no record.'**
  String get translatePrivacyNoteFast;

  /// translatePrivacyNoteFast as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Translation happens on this computer. No message is ever sent anywhere to be translated. Downloading a pack tells the host which pack it is. On Fast, it comes straight from our server. We see which pack, and keep no record.'**
  String get translatePrivacyNoteFastDesk;

  /// contact page: this chat translates messages in other languages on its own
  ///
  /// In en, this message translates to:
  /// **'Translate automatically'**
  String get translateAutoInChat;

  /// under that switch
  ///
  /// In en, this message translates to:
  /// **'Messages in other languages show translated. The original is one tap away.'**
  String get translateAutoInChatHint;

  /// in a translate menu: this chat's messages in other languages show translated on their own
  ///
  /// In en, this message translates to:
  /// **'Always translate this chat'**
  String get translateAlwaysChat;

  /// toast after never offer, with an undo
  ///
  /// In en, this message translates to:
  /// **'Messages in {language} stay as they are'**
  String translateNeverDone(Object language);

  /// toast action: takes the language off the never list again
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get translateUndo;

  /// translation settings: the languages set to never offer
  ///
  /// In en, this message translates to:
  /// **'Never offered'**
  String get translateNeverSection;

  /// translation settings: empties the never list, every language offered again
  ///
  /// In en, this message translates to:
  /// **'Offer all again'**
  String get translateOfferAllAgain;

  /// translation settings: takes a language off the never list
  ///
  /// In en, this message translates to:
  /// **'Offer again'**
  String get translateOfferAgain;

  /// translation settings: the switch's hint
  ///
  /// In en, this message translates to:
  /// **'Offered under messages in other languages'**
  String get translateOnHint;

  /// translation settings, privacy box: where translations are kept
  ///
  /// In en, this message translates to:
  /// **'Translations are kept with their chat, encrypted on this phone, and deleted with it.'**
  String get translatePrivacyKept;

  /// translatePrivacyKept as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Translations are kept with their chat, encrypted on this computer, and deleted with it.'**
  String get translatePrivacyKeptDesk;

  /// translation settings: under the switch, what turning it off does
  ///
  /// In en, this message translates to:
  /// **'Turning this off deletes saved translations.'**
  String get translateOffDeletes;

  /// screens/bridges_screen.dart: the "In use" value while relay or fast mode is on, where no bridge is used
  ///
  /// In en, this message translates to:
  /// **'None until onion is on'**
  String get bridgesNoneUntilOnion;

  /// bridge_mode.dart: the one line when automatic found no way in, over the bridge way and then the button that switches to Fast: what Fast costs on this network
  ///
  /// In en, this message translates to:
  /// **'Fast gets through where Tor is blocked, but this network can see you connect to Kryfo.'**
  String get bridgesRelayThisNetworkSees;

  /// screens/settings_screen.dart: the row in About that opens the licences
  ///
  /// In en, this message translates to:
  /// **'Licences'**
  String get settingsLicences;

  /// screens/settings_screen.dart: the value beside that row
  ///
  /// In en, this message translates to:
  /// **'What Kryfo is built on'**
  String get settingsLicencesValue;

  /// screens/licences_screen.dart: Kryfo's own licence, at the top
  ///
  /// In en, this message translates to:
  /// **'Kryfo is free software under the GNU General Public License, version 3 or later. Anyone can read, change and share its code.'**
  String get licencesKryfoLine;

  /// screens/licences_screen.dart: the row that copies Kryfo's source link
  ///
  /// In en, this message translates to:
  /// **'Source code'**
  String get licencesSourceCode;

  /// screens/licences_screen.dart: the section about libsignal
  ///
  /// In en, this message translates to:
  /// **'Signal protocol'**
  String get licencesSignalTitle;

  /// screens/licences_screen.dart: version is the libsignal tag, like v0.99.4
  ///
  /// In en, this message translates to:
  /// **'Kryfo includes libsignal {version}, made by Signal, under the GNU Affero General Public License, version 3. Its source code is at github.com/signalapp/libsignal and beside every Kryfo release.'**
  String licencesSignalLine(String version);

  /// screens/licences_screen.dart: the row that opens the AGPL text
  ///
  /// In en, this message translates to:
  /// **'GNU AGPL 3.0, full text'**
  String get licencesAgplText;

  /// screens/licences_screen.dart: the row that copies libsignal's source link
  ///
  /// In en, this message translates to:
  /// **'libsignal source code'**
  String get licencesSignalSource;

  /// screens/licences_screen.dart: the section listing every package
  ///
  /// In en, this message translates to:
  /// **'Open source parts'**
  String get licencesParts;

  /// screens/licences_screen.dart: the rust crates inside the signal library
  ///
  /// In en, this message translates to:
  /// **'In the Signal library'**
  String get licencesInSignal;

  /// screens/licences_screen.dart: the dart packages in the app
  ///
  /// In en, this message translates to:
  /// **'In the app'**
  String get licencesInApp;

  /// screens/licences_screen.dart: how many packages a list holds
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} part} other{{count} parts}}'**
  String licencesPartCount(int count);

  /// screens/licences_screen.dart: the row that opens the GPL text Kryfo is under
  ///
  /// In en, this message translates to:
  /// **'GNU GPL 3.0, full text'**
  String get licencesGplText;

  /// screens/licences_screen.dart: the go modules and c libraries inside Kryfo's network engine (tor, openssl and others)
  ///
  /// In en, this message translates to:
  /// **'In the network engine'**
  String get licencesInEngine;

  /// screens/licences_screen.dart: the value of a row whose list or text failed to load
  ///
  /// In en, this message translates to:
  /// **'Could not load'**
  String get licencesLoadFailed;

  /// screens/licences_screen.dart: the parts inside the voice transcription library (whisper.cpp, ggml, the speech model)
  ///
  /// In en, this message translates to:
  /// **'In voice transcription'**
  String get licencesInVoice;

  /// screens/licences_screen.dart: the parts inside the offline message translation library (bergamot and what it builds in)
  ///
  /// In en, this message translates to:
  /// **'In message translation'**
  String get licencesInTranslation;

  /// screens/settings_screen.dart, screens/licences_screen.dart: what a screen reader says a tap on a source link row does
  ///
  /// In en, this message translates to:
  /// **'Copy link'**
  String get settingsCopyLinkHint;

  /// widgets/motion.dart: the tor sheet's route label, all caps, while tor's route is up and no relay has answered through it
  ///
  /// In en, this message translates to:
  /// **'NO RELAY YET'**
  String get motionNoRelayYet;

  /// widgets/motion.dart: the tor sheet's large italic line while tor's route is up and no relay has answered through it
  ///
  /// In en, this message translates to:
  /// **'The route is up'**
  String get motionTheRouteIsUp;

  /// widgets/motion.dart: the tor sheet's small line under that
  ///
  /// In en, this message translates to:
  /// **'Messages go out as soon as a relay answers through this route.'**
  String get motionMessagesGoOnceARelay;

  /// widgets/motion.dart: the tor sheet's route label, all caps, while the phone has no network
  ///
  /// In en, this message translates to:
  /// **'OFFLINE'**
  String get motionOffline;

  /// widgets/motion.dart: the tor sheet's large italic line while the phone has no network
  ///
  /// In en, this message translates to:
  /// **'No network'**
  String get motionNoNetwork;

  /// widgets/motion.dart: the tor sheet's small line under that
  ///
  /// In en, this message translates to:
  /// **'Nothing goes out without a network. Tor picks up again when one is back.'**
  String get motionTorPicksUpAgain;

  /// delivery_mode.dart: the check-ins line while not connected: the connection's words as the home pill shows them, then the last check-in
  ///
  /// In en, this message translates to:
  /// **'{state} · {last}'**
  String deliveryModeStateLast(String state, Object last);

  /// screens/home_screen.dart: the strip over the chats while the phone cannot send: how many wait, then the connection's words as the home pill shows them
  ///
  /// In en, this message translates to:
  /// **'{count, plural, other{{count} waiting · {state}}}'**
  String homeWaitingState(int count, String state);

  /// screens/settings_screen.dart: the Security row into the icon screen, and that screen's title
  ///
  /// In en, this message translates to:
  /// **'Icon and notifications'**
  String get settingsIconAndNotifications;

  /// screens/settings_screen.dart: that row's value with plain notifications on; icon is the icon's name
  ///
  /// In en, this message translates to:
  /// **'{icon}, plain notifications'**
  String iconSettingsValue(String icon);

  /// screens/icon_screen.dart: the section with the icons
  ///
  /// In en, this message translates to:
  /// **'App icon'**
  String get iconSectionTitle;

  /// screens/icon_screen.dart: under the icons when a plain one is picked
  ///
  /// In en, this message translates to:
  /// **'Your home screen and app list show this icon and name instead of Kryfo.'**
  String get iconHint;

  /// screens/icon_screen.dart: under the icons while Kryfo's own is picked
  ///
  /// In en, this message translates to:
  /// **'Pick an everyday icon and name for your home screen and app list.'**
  String get iconHintKryfo;

  /// screens/icon_screen.dart: the link that opens the sheet about what changes, and that sheet's title
  ///
  /// In en, this message translates to:
  /// **'What this changes'**
  String get iconWhatChanges;

  /// screens/icon_screen.dart: the confirm sheet's title; name is the icon's name
  ///
  /// In en, this message translates to:
  /// **'Change the icon to {name}?'**
  String iconConfirmTitle(String name);

  /// screens/icon_screen.dart: the confirm sheet's line; name is the icon's name
  ///
  /// In en, this message translates to:
  /// **'Kryfo closes and opens again. If the icon leaves your home screen, find {name} in your apps and place it again.'**
  String iconConfirmLine(String name);

  /// screens/icon_screen.dart: the button at the bottom and on the confirm sheet
  ///
  /// In en, this message translates to:
  /// **'Change icon'**
  String get iconConfirmButton;

  /// screens/icon_screen.dart: on the confirm sheet when no app PIN is set
  ///
  /// In en, this message translates to:
  /// **'Anyone who taps it sees Kryfo. Set an app PIN so they see a PIN pad instead.'**
  String get iconNoPinLine;

  /// screens/icon_screen.dart: the second button on that sheet, opens the PIN setup
  ///
  /// In en, this message translates to:
  /// **'Set a PIN'**
  String get iconSetPin;

  /// screens/icon_screen.dart: the toast once Kryfo is open again; name is the icon's name
  ///
  /// In en, this message translates to:
  /// **'Icon changed to {name}'**
  String iconChanged(String name);

  /// screens/icon_screen.dart: what a screen reader says for the home screen preview
  ///
  /// In en, this message translates to:
  /// **'Your home screen will show {name}'**
  String iconPreviewLabel(String name);

  /// screens/icon_screen.dart: what a screen reader says for one icon in the grid
  ///
  /// In en, this message translates to:
  /// **'{name}, app icon'**
  String iconButtonLabel(String name);

  /// screens/icon_screen.dart: notifications show the sender and the message
  ///
  /// In en, this message translates to:
  /// **'Name and message'**
  String get notifShowAll;

  /// screens/icon_screen.dart: notifications say only New message; quote the notification's own words
  ///
  /// In en, this message translates to:
  /// **'Only “New message”'**
  String get notifShowNew;

  /// screens/icon_screen.dart: plain notifications, the option's name
  ///
  /// In en, this message translates to:
  /// **'Plain'**
  String get notifShowPlain;

  /// screens/icon_screen.dart: under that option
  ///
  /// In en, this message translates to:
  /// **'No name, no message, no Kryfo colours. A neutral icon and one line.'**
  String get notifPlainHint;

  /// notifications.dart: the one line a plain notification says
  ///
  /// In en, this message translates to:
  /// **'Something new'**
  String get notifPlainLine;

  /// notifications.dart: the plain notifications' channel name in the phone's settings. says nothing about messages
  ///
  /// In en, this message translates to:
  /// **'Alerts'**
  String get notifPlainChannel;

  /// screens/icon_screen.dart: under the plain option, what Android keeps
  ///
  /// In en, this message translates to:
  /// **'The top of each notification still says Kryfo. Android does not let an app change that.'**
  String get notifHeaderLimit;

  /// screens/notifications_screen.dart: the row into the notification choices
  ///
  /// In en, this message translates to:
  /// **'What notifications show'**
  String get gettingMessagesWhatShows;

  /// screens/icon_screen.dart: the sheet, heading
  ///
  /// In en, this message translates to:
  /// **'What changes'**
  String get iconSheetChangesTitle;

  /// screens/icon_screen.dart: the sheet, what changes
  ///
  /// In en, this message translates to:
  /// **'The icon and name on your home screen and in your app list, the share menu and the app switcher. With Plain, what notifications show.'**
  String get iconSheetChanges;

  /// screens/icon_screen.dart: the sheet, heading
  ///
  /// In en, this message translates to:
  /// **'What stays Kryfo'**
  String get iconSheetStaysTitle;

  /// screens/icon_screen.dart: the sheet, what keeps saying Kryfo
  ///
  /// In en, this message translates to:
  /// **'The top line of every notification, your phone’s settings and battery pages, the app store, and Kryfo itself when someone opens it.'**
  String get iconSheetStays;

  /// screens/icon_screen.dart: the sheet, the limit. never promise more
  ///
  /// In en, this message translates to:
  /// **'It holds up to a glance at your home screen. It does not hide Kryfo from someone who looks through your phone’s settings.'**
  String get iconSheetGlance;

  /// screens/icon_screen.dart: the sheet, phones on Android 15 and later. use Android's own name for private space
  ///
  /// In en, this message translates to:
  /// **'Your phone may have its own way to hide apps: private space, in its settings.'**
  String get iconSheetPrivateSpace;

  /// screens/icon_screen.dart: the sheet, Samsung phones. use Samsung's own name for Secure Folder
  ///
  /// In en, this message translates to:
  /// **'Your phone may have its own way to hide apps: Secure Folder, in its settings.'**
  String get iconSheetSecureFolder;

  /// screens/icon_screen.dart: the sheet, Xiaomi phones. use Xiaomi's own name for hidden apps
  ///
  /// In en, this message translates to:
  /// **'Your phone may have its own way to hide apps: hidden apps, in its settings.'**
  String get iconSheetXiaomi;

  /// android: the launcher name of the plain Notes icon. a common word, never an app's or a brand's name
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get androidIconNotes;

  /// android: the launcher name of the plain Weather icon
  ///
  /// In en, this message translates to:
  /// **'Weather'**
  String get androidIconWeather;

  /// android: the launcher name of the plain Tasks icon
  ///
  /// In en, this message translates to:
  /// **'Tasks'**
  String get androidIconTasks;

  /// android: the launcher name of the plain News icon. not the word for text messages
  ///
  /// In en, this message translates to:
  /// **'News'**
  String get androidIconNews;

  /// android: the staying-connected notification's title with plain notifications on, one plain word
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get androidServiceTitlePlain;

  /// lock_state.dart: the fingerprint prompt's title while a plain icon is on. says nothing of Kryfo
  ///
  /// In en, this message translates to:
  /// **'Unlock'**
  String get lockStateUnlockPlain;

  /// screens/icon_screen.dart: the sheet, where new saves go while a plain icon is on
  ///
  /// In en, this message translates to:
  /// **'While a plain icon is on, new photos, videos and files are saved with ordinary names in your phone’s usual folders. What was saved before stays where it is.'**
  String get iconSheetSaves;

  /// delivery_mode.dart: the mode name, google push (play builds)
  ///
  /// In en, this message translates to:
  /// **'Google push'**
  String get deliveryModeGooglePush;

  /// delivery_mode.dart: who wakes the phone in google push, in "Woken by Google"
  ///
  /// In en, this message translates to:
  /// **'Google'**
  String get deliveryModeGoogle;

  /// screens/notifications_screen.dart: under the title
  ///
  /// In en, this message translates to:
  /// **'How new messages reach this phone, how they sound and what they show. You can change it whenever you like.'**
  String get notificationsLead;

  /// notificationsLead as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'How new messages reach this computer, how they sound and what they show. You can change it whenever you like.'**
  String get notificationsLeadDesk;

  /// screens/notifications_screen.dart: section over the ways messages arrive
  ///
  /// In en, this message translates to:
  /// **'How messages reach you'**
  String get notificationsHowTheyReachYou;

  /// screens/notifications_screen.dart, screens/onboarding_screen.dart: tag on google push
  ///
  /// In en, this message translates to:
  /// **'Recommended'**
  String get notificationsRecommended;

  /// google push card: what it does and what google sees
  ///
  /// In en, this message translates to:
  /// **'Google sees when your phone wakes up.\nNever who wrote or what was said.\nInstant and light on battery.'**
  String get notificationsGoogleBody;

  /// google push card, only on the Fast route: our servers see the IP while waking the phone and keep none
  ///
  /// In en, this message translates to:
  /// **'On Fast, our servers see your IP while they wake your phone, but we never keep it.'**
  String get notificationsGoogleOnFast;

  /// google push is starting
  ///
  /// In en, this message translates to:
  /// **'Turning on…'**
  String get notificationsGoogleStarting;

  /// toast: no token came from google
  ///
  /// In en, this message translates to:
  /// **'Google push could not start. Check the connection and try again.'**
  String get notificationsGoogleNoStart;

  /// screens/notifications_screen.dart: note under google push
  ///
  /// In en, this message translates to:
  /// **'Fake wake-ups are mixed in, which makes it harder for Google to tell when real messages arrive. Our relay only stores addresses it cannot link together. The push service runs on our second server. The two servers together could link them, and with Google\'s help to your Google account. Seizing one is not enough, but we run both, so we could. If that matters to you, pick another way. Hidden chats, rooms past the first few, and now and then an ordinary contact, about one month in five, wait for the check-in Kryfo still makes every 15 minutes.'**
  String get notificationsGoogleNote;

  /// screens/notifications_screen.dart: google push, the relay refuses some registrations
  ///
  /// In en, this message translates to:
  /// **'Our relay is not taking some of this phone\'s registrations at the moment. Those chats arrive with the check-in every 15 minutes, and Kryfo keeps trying.'**
  String get notificationsGoogleRefused;

  /// screens/notifications_screen.dart: section
  ///
  /// In en, this message translates to:
  /// **'Sound and vibration'**
  String get notificationsSoundAndVibration;

  /// screens/notifications_screen.dart: the row opens android's settings for the messages channel
  ///
  /// In en, this message translates to:
  /// **'Set in Android’s own settings'**
  String get notificationsSoundHint;

  /// screens/notifications_screen.dart: row, opens what notifications show
  ///
  /// In en, this message translates to:
  /// **'Each notification shows'**
  String get notificationsEachShows;

  /// screens/notifications_screen.dart: section
  ///
  /// In en, this message translates to:
  /// **'Battery tips'**
  String get notificationsBatteryTips;

  /// screens/notifications_screen.dart: kryfo may run in the background
  ///
  /// In en, this message translates to:
  /// **'Allowed'**
  String get notificationsBatteryAllowed;

  /// screens/notifications_screen.dart: kryfo may not run in the background yet
  ///
  /// In en, this message translates to:
  /// **'Not allowed'**
  String get notificationsBatteryNotYet;

  /// screens/notifications_screen.dart: row, the maker's own background switch
  ///
  /// In en, this message translates to:
  /// **'Your phone maker’s switch'**
  String get notificationsMakerSwitch;

  /// screens/onboarding_screen.dart: the route step headline. *marked* words are italic
  ///
  /// In en, this message translates to:
  /// **'How your messages *travel*.'**
  String get onboardingHowYourMessages;

  /// screens/onboarding_screen.dart: the route step, under the headline
  ///
  /// In en, this message translates to:
  /// **'You can change it any time in Settings.'**
  String get onboardingRouteLead;

  /// screens/onboarding_screen.dart: the route step, the Private card, what it costs
  ///
  /// In en, this message translates to:
  /// **'Over Tor. A message takes a few seconds.'**
  String get onboardingRoutePrivateCost;

  /// screens/onboarding_screen.dart: the route step, the Private card, what it gives
  ///
  /// In en, this message translates to:
  /// **'Nobody learns your IP address, not even our servers.'**
  String get onboardingRoutePrivateGain;

  /// screens/onboarding_screen.dart: the route step, the Fast card, what it costs
  ///
  /// In en, this message translates to:
  /// **'Our servers see your IP address while you\'re connected.\nYour network can see you use Kryfo.'**
  String get onboardingRouteFastCost;

  /// screens/onboarding_screen.dart: the route step, the Fast card, what it gives
  ///
  /// In en, this message translates to:
  /// **'Skips Tor: quicker and easier on battery.'**
  String get onboardingRouteFastGain;

  /// screens/onboarding_screen.dart: the route step where Tor is blocked or watched: only the Private card shows
  ///
  /// In en, this message translates to:
  /// **'Kryfo stays on Tor, through a bridge when needed.\nFast is in Settings if you need it.'**
  String get onboardingRouteBlockedLead;

  /// screens/onboarding_screen.dart: the route step where Tor is blocked or watched, the Private card
  ///
  /// In en, this message translates to:
  /// **'Finds a way around blocks by itself.'**
  String get onboardingRouteBlockedGain;

  /// screens/onboarding_screen.dart: play builds, the step that asks how messages arrive. *marked* words are italic
  ///
  /// In en, this message translates to:
  /// **'When messages *arrive*.'**
  String get onboardingDeliveryHeadline;

  /// screens/onboarding_screen.dart: under the headline
  ///
  /// In en, this message translates to:
  /// **'You can change this any time in Notifications.'**
  String get onboardingDeliveryLead;

  /// screens/home_screen.dart: card offering google push after the update
  ///
  /// In en, this message translates to:
  /// **'Google push is here'**
  String get homeGoogleTitle;

  /// screens/home_screen.dart: the card's line
  ///
  /// In en, this message translates to:
  /// **'Instant and easy on the battery. Google can see when your phone is woken, never who wrote or what was said.'**
  String get homeGoogleLine;

  /// screens/home_screen.dart: button, turns google push on
  ///
  /// In en, this message translates to:
  /// **'Use it'**
  String get homeGoogleUse;

  /// screens/home_screen.dart: toast
  ///
  /// In en, this message translates to:
  /// **'Google push is on'**
  String get homeGoogleOn;

  /// screens/home_screen.dart: play services went, the phone checks in
  ///
  /// In en, this message translates to:
  /// **'Google push is not available'**
  String get homeGoogleGoneTitle;

  /// app/dev_screen.dart: link to the notifications screen
  ///
  /// In en, this message translates to:
  /// **'Notifications →'**
  String get appNotificationsLink;

  /// app/dev_screen.dart: pushes come, and how many android lowered from high priority
  ///
  /// In en, this message translates to:
  /// **'Google pushes {got} · lowered {low}'**
  String devGooglePushes(int got, int low);

  /// widgets/pass_pad.dart
  ///
  /// In en, this message translates to:
  /// **'Passphrase'**
  String get passFieldLabel;

  /// widgets/pass_pad.dart
  ///
  /// In en, this message translates to:
  /// **'Use letters'**
  String get padUseLetters;

  /// widgets/pass_pad.dart
  ///
  /// In en, this message translates to:
  /// **'Use digits'**
  String get padUseDigits;

  /// widgets/pass_pad.dart
  ///
  /// In en, this message translates to:
  /// **'Weak'**
  String get passWeak;

  /// widgets/pass_pad.dart
  ///
  /// In en, this message translates to:
  /// **'Fair'**
  String get passFair;

  /// widgets/pass_pad.dart
  ///
  /// In en, this message translates to:
  /// **'Strong'**
  String get passStrong;

  /// widgets/pass_pad.dart
  ///
  /// In en, this message translates to:
  /// **'Strength: {level}'**
  String passStrengthIs(Object level);

  /// screens/lock_screen.dart
  ///
  /// In en, this message translates to:
  /// **'The phone\'s security chip is busy. Try again in a moment.'**
  String get lockKeyBusy;

  /// screens/lock_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Unlock your phone with its own PIN once, then try again.'**
  String get lockKeyLocked;

  /// screens/lock_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Still checking with the phone\'s security chip'**
  String get lockKeyWaiting;

  /// screens/lock_screen.dart
  ///
  /// In en, this message translates to:
  /// **'This phone lost the key that checks your PINs, so some PINs may not open. Kryfo can be reset and a backup restored.'**
  String get lockKeyLost;

  /// screens/lock_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Reset Kryfo'**
  String get lockKeyReset;

  /// screens/lock_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Reset Kryfo?'**
  String get lockKeyResetTitle;

  /// screens/lock_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Everything in Kryfo on this phone is deleted and Kryfo closes. Then you can restore a backup. Hidden chats come back only from a backup made while they were open.'**
  String get lockKeyResetLine;

  /// screens/lock_screen.dart
  ///
  /// In en, this message translates to:
  /// **'This cannot be undone'**
  String get lockKeyResetSureTitle;

  /// screens/lock_screen.dart
  ///
  /// In en, this message translates to:
  /// **'All chats, keys and settings in Kryfo on this phone go now.'**
  String get lockKeyResetSureLine;

  /// screens/lock_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Delete everything'**
  String get lockKeyResetSure;

  /// screens/pin_flow_screen.dart
  ///
  /// In en, this message translates to:
  /// **'At least 12 characters. The phone\'s keyboard sees what you type, so use one that does not learn or sync words.'**
  String get flowVaultPassLine;

  /// flowVaultPassLine as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'At least 12 characters. Pick one you use nowhere else.'**
  String get flowVaultPassLineDesk;

  /// screens/pin_flow_screen.dart
  ///
  /// In en, this message translates to:
  /// **'The same passphrase again'**
  String get flowVaultPassAgain;

  /// screens/pins_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Finish the security update'**
  String get cardTitle;

  /// screens/pins_screen.dart
  ///
  /// In en, this message translates to:
  /// **'If you use other PINs, type them once here.'**
  String get cardLine;

  /// screens/pins_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Type a PIN'**
  String get cardType;

  /// screens/update_pins_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Done. Type another, or tap Done when you are finished.'**
  String get cardAnswer;

  /// screens/pins_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Your PINs only work on this phone. If the phone ever loses the key that checks them, you will have to reset Kryfo and restore a backup. Hidden chats come back only from a backup made while they were open.'**
  String get keyLine;

  /// screens/pins_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Your PINs only work on this phone, and only while it is unlocked. If the phone ever loses the key that checks them, you will have to reset Kryfo and restore a backup. Hidden chats come back only from a backup made while they were open.'**
  String get keyLineUnlocked;

  /// screens/pins_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Set a screen lock on your phone so this protection holds when it is locked.'**
  String get keyLineScreenLock;

  /// chat and group: toast when the files service has no room for a big file right now. calm, says to try later
  ///
  /// In en, this message translates to:
  /// **'The file server is full for now. Try again a little later.'**
  String get fileServerTryLater;

  /// chat and group: toast when a picked file is over what an older Kryfo in the chat takes. size and max are like 30.2 mb and 15.0 mb
  ///
  /// In en, this message translates to:
  /// **'This file is {size}. This chat takes files up to {max} until everyone in it updates Kryfo.'**
  String fileTooBigUntilUpdate(String size, String max);

  /// chat and group: toast when a picked file is just over what an older Kryfo in the chat takes, so close its size would read as the limit. max is like 15 MB
  ///
  /// In en, this message translates to:
  /// **'This chat takes files up to {max} until everyone in it updates Kryfo. This one is bigger.'**
  String fileOverUntilUpdate(String max);

  /// chat and group: toast when this phone has sent its day of big files through the files service. calm, says when it works again
  ///
  /// In en, this message translates to:
  /// **'You have sent a lot of big files today. Try again tomorrow.'**
  String get fileDayLimit;

  /// screens/group_info_screen.dart: the admin's switch while it is off: what it does
  ///
  /// In en, this message translates to:
  /// **'Blocks screenshots and screen recording on every phone in this group, and copying, forwarding or saving each other’s messages.'**
  String get groupShotsBlocksAll;

  /// groupShotsBlocksAll as a computer shows it (linux and windows): a computer cannot block screenshots, so only the copying, forwarding and saving limits are its own
  ///
  /// In en, this message translates to:
  /// **'Turns off copying, forwarding and saving each other’s messages here. Kryfo for Android also blocks screenshots and screen recording.'**
  String get groupShotsBlocksAllDesk;

  /// screens/group_info_screen.dart: the admin's switch, on while someone's app cannot block yet
  ///
  /// In en, this message translates to:
  /// **'Waiting until everyone here can block screenshots on their device'**
  String get groupShotsStartsWhenAll;

  /// screens/group_info_screen.dart: the admin's switch, on for every member
  ///
  /// In en, this message translates to:
  /// **'On for everyone here'**
  String get groupShotsOnForAll;

  /// groupShotsOnForAll as a computer shows it (linux and windows): a computer cannot block screenshots, so only the copying, forwarding and saving limits are its own
  ///
  /// In en, this message translates to:
  /// **'On in Kryfo for Android'**
  String get groupShotsOnForAllDesk;

  /// screens/group_info_screen.dart: a member's read-only row, off
  ///
  /// In en, this message translates to:
  /// **'Off. Only the admin can change this'**
  String get groupShotsOffAdminOnly;

  /// screens/group_info_screen.dart: a member's read-only row, on but waiting on someone
  ///
  /// In en, this message translates to:
  /// **'Waiting until everyone here can block screenshots on their device. Only the admin can change this'**
  String get groupShotsWaitAdminOnly;

  /// screens/group_info_screen.dart: a member's read-only row, on for every member
  ///
  /// In en, this message translates to:
  /// **'On for everyone here. Only the admin can change this'**
  String get groupShotsOnAdminOnly;

  /// groupShotsOnAdminOnly as a computer shows it (linux and windows): a computer cannot block screenshots, so only the copying, forwarding and saving limits are its own
  ///
  /// In en, this message translates to:
  /// **'On in Kryfo for Android. Only the admin can change this'**
  String get groupShotsOnAdminOnlyDesk;

  /// screens/group_info_screen.dart: the admin's row that opens the list of members whose app cannot block yet
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Waiting for {count} person} other{Waiting for {count} people}}'**
  String groupShotsWaitingFor(int count);

  /// widgets/group_shots_sheet.dart: the title of that list
  ///
  /// In en, this message translates to:
  /// **'Not covered yet'**
  String get groupShotsWaitingTitle;

  /// widgets/group_shots_sheet.dart: the line under the title
  ///
  /// In en, this message translates to:
  /// **'Screenshot blocking covers everyone once these people’s devices can block screenshots. Tap someone to remove them from the group.'**
  String get groupShotsWaitingHint;

  /// widgets/group_shots_sheet.dart: under a member's name whose Kryfo does not say it blocks screenshots in groups: an older Kryfo, or Kryfo on a computer. names no update and no kind of device, so it stays true for both and tells no one which it is
  ///
  /// In en, this message translates to:
  /// **'Can’t block screenshots on their device yet, or hasn’t been online since'**
  String get groupShotsNeedsUpdate;

  /// widgets/group_shots_sheet.dart: under a member you blocked
  ///
  /// In en, this message translates to:
  /// **'Blocked by you'**
  String get groupShotsBlockedByYou;

  /// widgets/shots_line.dart: the line in the group where you turned it on and someone's app cannot block yet
  ///
  /// In en, this message translates to:
  /// **'You turned on screenshot blocking. It covers everyone once all here can block screenshots on their device.'**
  String get groupShotsYouTurnedOnWait;

  /// widgets/shots_line.dart: the same, turned on by the admin
  ///
  /// In en, this message translates to:
  /// **'{name} turned on screenshot blocking. It covers everyone once all here can block screenshots on their device.'**
  String groupShotsTheyTurnedOnWait(String name);

  /// widgets/shots_line.dart: every member's app can block now
  ///
  /// In en, this message translates to:
  /// **'Screenshot blocking is on for everyone here. Copying, forwarding and saving each other’s messages is off too.'**
  String get groupShotsStarted;

  /// groupShotsStarted as a computer shows it (linux and windows): a computer cannot block screenshots, so only the copying, forwarding and saving limits are its own
  ///
  /// In en, this message translates to:
  /// **'Screenshot blocking is on in Kryfo for Android. Copying, forwarding and saving each other’s messages is off too.'**
  String get groupShotsStartedDesk;

  /// widgets/shots_line.dart: someone whose app cannot block came in or went back to an older app
  ///
  /// In en, this message translates to:
  /// **'Someone here can’t block screenshots on their device yet. It covers everyone again once they can.'**
  String get groupShotsPaused;

  /// screens/group_info_screen.dart: in the add sheet, under someone whose app cannot block in groups yet
  ///
  /// In en, this message translates to:
  /// **'Can’t block screenshots yet'**
  String get groupShotsCantYet;

  /// screens/group_info_screen.dart: confirm title when adding such a person
  ///
  /// In en, this message translates to:
  /// **'Add anyway?'**
  String get groupShotsAddTitle;

  /// screens/group_info_screen.dart: confirm line when adding such a person
  ///
  /// In en, this message translates to:
  /// **'Screenshot blocking won’t cover everyone here until they can block screenshots on their device.'**
  String get groupShotsAddPauses;

  /// screens/group_info_screen.dart: extra line in the admin's leave confirm while blocking is on
  ///
  /// In en, this message translates to:
  /// **'Screenshot blocking stays as it is.'**
  String get groupShotsLeaveStays;

  /// screens/group_chat_screen.dart: screen reader label of the lock in the header
  ///
  /// In en, this message translates to:
  /// **'Kryfo blocks screenshots in this group'**
  String get groupShotsBlockedHere;

  /// groupShotsBlockedHere as a computer shows it (linux and windows): a computer cannot block screenshots, so only the copying, forwarding and saving limits are its own
  ///
  /// In en, this message translates to:
  /// **'Copying, forwarding and saving is off in this group'**
  String get groupShotsBlockedHereDesk;

  /// screens/group_chat_screen.dart: note in the message menu
  ///
  /// In en, this message translates to:
  /// **'Copying, forwarding and saving others’ messages is off in this group'**
  String get groupShotsMenuNote;

  /// widgets/video_bubble.dart: a file of someone else's in a group that blocks
  ///
  /// In en, this message translates to:
  /// **'Opening others’ files in other apps is off in this group'**
  String get groupShotsKeptOpen;

  /// app/state_group_shots.dart: the message older versions show when the admin turns it on
  ///
  /// In en, this message translates to:
  /// **'I turned on screenshot blocking in this group. Your Kryfo can’t do it yet, so please update.'**
  String get groupShotsOldNotice;

  /// widgets/shots_line.dart: one quiet line on this phone when android says the chat was screenshotted. nothing is sent
  ///
  /// In en, this message translates to:
  /// **'Screenshot taken. Nobody else was told.'**
  String get captureShotTaken;

  /// widgets/shots_line.dart: the same when android says the screen is being recorded
  ///
  /// In en, this message translates to:
  /// **'This screen is being recorded. Nobody else was told.'**
  String get captureRecording;

  /// screens/settings_screen.dart: the section over the linked devices row
  ///
  /// In en, this message translates to:
  /// **'Devices'**
  String get settingsDevices;

  /// screens/linked_devices_screen.dart and settings: the page of your own linked devices
  ///
  /// In en, this message translates to:
  /// **'Linked devices'**
  String get devicesLinkedDevices;

  /// screens/linked_devices_screen.dart: the settings row value when nothing else is linked
  ///
  /// In en, this message translates to:
  /// **'This phone only'**
  String get devicesThisPhoneOnly;

  /// screens/settings_screen.dart: on a computer, the devices row when nothing else is linked
  ///
  /// In en, this message translates to:
  /// **'This computer only'**
  String get devicesThisPhoneOnlyDesk;

  /// screens/linked_devices_screen.dart: goes between device names on the settings row
  ///
  /// In en, this message translates to:
  /// **', '**
  String get devicesNameSeparator;

  /// screens/linked_devices_screen.dart: the name of the phone in hand on the list
  ///
  /// In en, this message translates to:
  /// **'This phone'**
  String get devicesThisPhone;

  /// screens/linked_devices_screen.dart: on a computer, the computer itself, first in the devices list
  ///
  /// In en, this message translates to:
  /// **'This computer'**
  String get devicesThisPhoneDesk;

  /// screens/linked_devices_screen.dart: the line under this phone on the list
  ///
  /// In en, this message translates to:
  /// **'Only this phone can link or remove devices'**
  String get devicesOnlyThisPhone;

  /// screens/linked_devices_screen.dart: on a computer, the line under the computer itself
  ///
  /// In en, this message translates to:
  /// **'Only this computer can link or remove devices'**
  String get devicesOnlyThisPhoneDesk;

  /// screens/linked_devices_screen.dart: when a device was linked, a day
  ///
  /// In en, this message translates to:
  /// **'Linked {date}'**
  String devicesLinkedOn(Object date);

  /// screens/linked_devices_screen.dart: a device was used today, after the linked day
  ///
  /// In en, this message translates to:
  /// **'Used today'**
  String get devicesUsedToday;

  /// screens/linked_devices_screen.dart: a device was used in the last seven days
  ///
  /// In en, this message translates to:
  /// **'Used this week'**
  String get devicesUsedThisWeek;

  /// screens/linked_devices_screen.dart: a device was used in the last thirty days
  ///
  /// In en, this message translates to:
  /// **'Used this month'**
  String get devicesUsedThisMonth;

  /// screens/linked_devices_screen.dart: a linked device that was never opened since
  ///
  /// In en, this message translates to:
  /// **'Not used yet'**
  String get devicesNotUsedYet;

  /// screens/linked_devices_screen.dart: in amber, under a device on its last day of the 30 unused
  ///
  /// In en, this message translates to:
  /// **'Unlinks today unless you open it'**
  String get devicesUnlinksToday;

  /// screens/linked_devices_screen.dart: in amber, under a device one day from the 30 unused
  ///
  /// In en, this message translates to:
  /// **'Unlinks tomorrow unless you open it'**
  String get devicesUnlinksTomorrow;

  /// screens/linked_devices_screen.dart: in amber, under a device close to the 30 days unused
  ///
  /// In en, this message translates to:
  /// **'{days, plural, other{Unlinks in {days} days unless you open it}}'**
  String devicesUnlinksSoon(int days);

  /// screens/linked_devices_screen.dart: over the empty list, only this phone
  ///
  /// In en, this message translates to:
  /// **'Kryfo on your computer'**
  String get devicesEmptyTitle;

  /// screens/linked_devices_screen.dart: under the empty title
  ///
  /// In en, this message translates to:
  /// **'Link a computer to read and send your messages there.'**
  String get devicesEmptyLine;

  /// screens/linked_devices_screen.dart: a note under the list, about what contacts see
  ///
  /// In en, this message translates to:
  /// **'Your contacts\' apps don\'t show your devices.'**
  String get devicesContactsSeeNothing;

  /// screens/linked_devices_screen.dart: a note under the list, the 30 day rule
  ///
  /// In en, this message translates to:
  /// **'A device you don\'t open for 30 days unlinks itself and wipes your chats from it.'**
  String get devicesUnusedRule;

  /// screens/linked_devices_screen.dart: over the link button when every device spot is taken
  ///
  /// In en, this message translates to:
  /// **'All your device spots are in use. Remove one to link another.'**
  String get devicesFull;

  /// screens/linked_devices_screen.dart: the button at the foot of the list, and the title of the page it opens
  ///
  /// In en, this message translates to:
  /// **'Link a device'**
  String get devicesLinkADevice;

  /// screens/linked_devices_screen.dart: the rose row at the foot of the list
  ///
  /// In en, this message translates to:
  /// **'Remove all other devices'**
  String get devicesRemoveAll;

  /// screens/linked_devices_screen.dart: the sheet that asks
  ///
  /// In en, this message translates to:
  /// **'Remove all other devices?'**
  String get devicesRemoveAllTitle;

  /// screens/linked_devices_screen.dart: under the question
  ///
  /// In en, this message translates to:
  /// **'Once your contacts\' apps get the change, they stop getting new messages and can\'t send as you. This phone keeps everything.'**
  String get devicesRemoveAllLine;

  /// screens/linked_devices_screen.dart: the rose button that removes them
  ///
  /// In en, this message translates to:
  /// **'Remove all'**
  String get devicesRemoveAllYes;

  /// screens/linked_devices_screen.dart: the toast once they are removed
  ///
  /// In en, this message translates to:
  /// **'Only this phone now'**
  String get devicesRemovedAll;

  /// screens/linked_devices_screen.dart: the sheet that asks before one device goes
  ///
  /// In en, this message translates to:
  /// **'Remove {name}?'**
  String devicesRemoveTitle(Object name);

  /// screens/linked_devices_screen.dart: under the question
  ///
  /// In en, this message translates to:
  /// **'Once your contacts\' apps get the change, it stops getting new messages and can\'t send as you. It wipes your chats from itself the next time it\'s online.'**
  String get devicesRemoveLine;

  /// screens/linked_devices_screen.dart: the rose row in a device sheet, and the button that removes it
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get devicesRemove;

  /// screens/linked_devices_screen.dart: the toast once a device is removed
  ///
  /// In en, this message translates to:
  /// **'{name} removed'**
  String devicesRemoved(Object name);

  /// screens/linked_devices_screen.dart: a row in a device sheet
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get devicesRename;

  /// screens/linked_devices_screen.dart: the sheet with the name field
  ///
  /// In en, this message translates to:
  /// **'Rename {name}'**
  String devicesRenameTitle(Object name);

  /// screens/linked_devices_screen.dart: under the rename title
  ///
  /// In en, this message translates to:
  /// **'Only you see this name. Your contacts never do.'**
  String get devicesRenameLine;

  /// screens/linked_devices_screen.dart: the hint in an empty name field
  ///
  /// In en, this message translates to:
  /// **'Computer'**
  String get devicesNameComputer;

  /// screens/linked_devices_screen.dart: over the device code in a device sheet
  ///
  /// In en, this message translates to:
  /// **'Device code'**
  String get devicesDeviceCode;

  /// screens/linked_devices_screen.dart: under the device code
  ///
  /// In en, this message translates to:
  /// **'The same code shows on the device itself, in Settings.'**
  String get devicesDeviceCodeLine;

  /// screens/linked_devices_screen.dart: the first step on the link page
  ///
  /// In en, this message translates to:
  /// **'Open Kryfo on your computer. It shows a code.'**
  String get devicesLinkStep1;

  /// screens/linked_devices_screen.dart: the second step on the link page
  ///
  /// In en, this message translates to:
  /// **'Scan the code with this phone.'**
  String get devicesLinkStep2;

  /// screens/linked_devices_screen.dart: the third step on the link page
  ///
  /// In en, this message translates to:
  /// **'Check that both screens show the same six numbers.'**
  String get devicesLinkStep3;

  /// screens/linked_devices_screen.dart: the section over the history choices
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get devicesHistory;

  /// screens/linked_devices_screen.dart: the first history choice, picked to start
  ///
  /// In en, this message translates to:
  /// **'Copy my chats'**
  String get devicesHistoryCopy;

  /// screens/linked_devices_screen.dart: under the first history choice
  ///
  /// In en, this message translates to:
  /// **'Your messages, with photos, videos and voice notes from the last 30 days.'**
  String get devicesHistoryCopyHint;

  /// screens/linked_devices_screen.dart: the second history choice
  ///
  /// In en, this message translates to:
  /// **'Contacts and groups only'**
  String get devicesHistoryNone;

  /// screens/linked_devices_screen.dart: under the second history choice
  ///
  /// In en, this message translates to:
  /// **'They come over without any messages.'**
  String get devicesHistoryNoneHint;

  /// screens/linked_devices_screen.dart: the switch under the first history choice
  ///
  /// In en, this message translates to:
  /// **'Skip photos and videos'**
  String get devicesSkipMedia;

  /// screens/linked_devices_screen.dart: under the switch
  ///
  /// In en, this message translates to:
  /// **'Only the text comes over. Quicker, and less to keep on the device.'**
  String get devicesSkipMediaHint;

  /// screens/linked_devices_screen.dart: a note on the link page
  ///
  /// In en, this message translates to:
  /// **'Hidden chats and the decoy stay on this phone.'**
  String get devicesHiddenStay;

  /// screens/linked_devices_screen.dart: on a computer, a note on the link page
  ///
  /// In en, this message translates to:
  /// **'Hidden chats and the decoy stay on this computer.'**
  String get devicesHiddenStayDesk;

  /// screens/linked_devices_screen.dart: the button at the foot of the link page
  ///
  /// In en, this message translates to:
  /// **'Scan the code'**
  String get devicesScanCode;

  /// screens/link_screens.dart: the phone waits for the new device to answer its scan
  ///
  /// In en, this message translates to:
  /// **'Reaching the device'**
  String get devicesLinkReaching;

  /// screens/link_screens.dart: under devicesLinkReaching
  ///
  /// In en, this message translates to:
  /// **'Keep Kryfo open on both. Over Tor this can take a minute.'**
  String get devicesLinkReachingLine;

  /// screens/link_screens.dart: title over the six numbers, on the phone and the new device
  ///
  /// In en, this message translates to:
  /// **'Do the numbers match?'**
  String get devicesLinkCompare;

  /// screens/link_screens.dart: on the phone, under the title over the six numbers
  ///
  /// In en, this message translates to:
  /// **'The new device shows six numbers too. Link it only if they are the same.'**
  String get devicesLinkCompareLine;

  /// screens/link_screens.dart: button: the six numbers are the same on both screens
  ///
  /// In en, this message translates to:
  /// **'They match'**
  String get devicesLinkMatch;

  /// screens/link_screens.dart: button: the six numbers differ, nothing is linked
  ///
  /// In en, this message translates to:
  /// **'They don\'t match'**
  String get devicesLinkNoMatch;

  /// screens/link_screens.dart: the phone, after the numbers matched
  ///
  /// In en, this message translates to:
  /// **'Linking'**
  String get devicesLinkLinking;

  /// screens/link_screens.dart: under devicesLinkLinking
  ///
  /// In en, this message translates to:
  /// **'Setting up the new device. Keep both open.'**
  String get devicesLinkLinkingLine;

  /// screens/link_screens.dart: the phone: the link worked
  ///
  /// In en, this message translates to:
  /// **'Device linked'**
  String get devicesLinkDone;

  /// screens/link_screens.dart: under devicesLinkDone
  ///
  /// In en, this message translates to:
  /// **'It shows in Linked devices, where you can rename or remove it.'**
  String get devicesLinkDoneLine;

  /// screens/link_screens.dart: the phone got no answer from the new device. the decoy ends here too
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t reach the device'**
  String get devicesLinkUnreached;

  /// screens/link_screens.dart: under devicesLinkUnreached
  ///
  /// In en, this message translates to:
  /// **'Check that Kryfo is open on the new device and shows its code, then try again.'**
  String get devicesLinkUnreachedLine;

  /// screens/link_screens.dart: the link ended without a device: numbers did not match, or the phone has no room
  ///
  /// In en, this message translates to:
  /// **'Nothing was linked'**
  String get devicesLinkStopped;

  /// screens/link_screens.dart: under devicesLinkStopped
  ///
  /// In en, this message translates to:
  /// **'The numbers have to match. Start again with a new code.'**
  String get devicesLinkStoppedLine;

  /// screens/link_screens.dart: under devicesLinkStopped when the link ended for another reason than a no: the other side stopped, a step failed
  ///
  /// In en, this message translates to:
  /// **'Something interrupted the link. Start again with a new code.'**
  String get devicesLinkInterruptedLine;

  /// phone link page: the computer is on the list already from a link that ended on its side (screens/link_screens.dart)
  ///
  /// In en, this message translates to:
  /// **'This computer is linked already. Remove it in Linked devices, then link it again.'**
  String get devicesLinkAlreadyLine;

  /// screens/scan_screen.dart: the scanner title when the phone links a device
  ///
  /// In en, this message translates to:
  /// **'Scan the device\'s code'**
  String get scanLinkTitle;

  /// screens/scan_screen.dart: the scanner hint when the phone links a device
  ///
  /// In en, this message translates to:
  /// **'Point at the code on the new device'**
  String get scanLinkPoint;

  /// screens/scan_screen.dart: a code in frame that is not a new device's link code
  ///
  /// In en, this message translates to:
  /// **'That\'s not a link code'**
  String get scanLinkNotOne;

  /// screens/onboarding_screen.dart: text link on the first page: this device joins the account on a phone
  ///
  /// In en, this message translates to:
  /// **'Link to my phone'**
  String get onboardingLinkToMyPhone;

  /// screens/link_screens.dart: page title on the new device
  ///
  /// In en, this message translates to:
  /// **'Link to your phone'**
  String get joinTitle;

  /// screens/link_screens.dart: first step under the code on the new device
  ///
  /// In en, this message translates to:
  /// **'Open Kryfo on your phone.'**
  String get joinStep1;

  /// screens/link_screens.dart: second step under the code on the new device. names the settings rows as they read
  ///
  /// In en, this message translates to:
  /// **'Go to Settings, then Linked devices, then Link a device.'**
  String get joinStep2;

  /// screens/link_screens.dart: third step under the code on the new device
  ///
  /// In en, this message translates to:
  /// **'Scan this code with your phone.'**
  String get joinStep3;

  /// screens/link_screens.dart: the new device waits for the phone to scan
  ///
  /// In en, this message translates to:
  /// **'Waiting for your phone'**
  String get joinWaiting;

  /// desktop join page, while the code is not shown yet (screens/link_screens.dart)
  ///
  /// In en, this message translates to:
  /// **'Getting your code ready'**
  String get joinPreparing;

  /// desktop join page, under the waiting line before the code shows (screens/link_screens.dart)
  ///
  /// In en, this message translates to:
  /// **'Kryfo is connecting. Your code shows as soon as this computer is online.'**
  String get joinPreparingLine;

  /// desktop join page, the same line after twenty seconds (screens/link_screens.dart)
  ///
  /// In en, this message translates to:
  /// **'The first start can take a minute or two while Tor connects.'**
  String get joinPreparingSlow;

  /// home card on a linked computer whose chats may still be on their way from its phone (screens/home_screen.dart)
  ///
  /// In en, this message translates to:
  /// **'Your chats are still coming from your phone.'**
  String get homeLinkedChatsComing;

  /// screens/link_screens.dart: under joinWaiting
  ///
  /// In en, this message translates to:
  /// **'The code works for ten minutes.'**
  String get joinCodeLife;

  /// screens/link_screens.dart: on the new device, under the title over the six numbers
  ///
  /// In en, this message translates to:
  /// **'Your phone shows six numbers too. Go on only if they are the same.'**
  String get joinCompareLine;

  /// screens/link_screens.dart: the new device, after the numbers matched
  ///
  /// In en, this message translates to:
  /// **'Linking to your phone'**
  String get joinLinking;

  /// screens/link_screens.dart: under joinLinking
  ///
  /// In en, this message translates to:
  /// **'Keep Kryfo open on your phone until this is done.'**
  String get joinLinkingLine;

  /// screens/link_screens.dart: the new device is linked
  ///
  /// In en, this message translates to:
  /// **'Linked to your phone'**
  String get joinDone;

  /// screens/link_screens.dart: under joinDone, right above the account's key number (20 digits)
  ///
  /// In en, this message translates to:
  /// **'New messages reach this device too. Your account\'s key number:'**
  String get joinDoneLine;

  /// screens/link_screens.dart: button on the new device once linked
  ///
  /// In en, this message translates to:
  /// **'Open Kryfo'**
  String get joinOpen;

  /// screens/link_screens.dart: the new device got no answer from the phone, or the code ran out
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t reach your phone'**
  String get joinUnreached;

  /// screens/link_screens.dart: under joinUnreached
  ///
  /// In en, this message translates to:
  /// **'Check that your phone is online with Kryfo open, then try a new code.'**
  String get joinUnreachedLine;

  /// screens/home_screen.dart: card title on every own device after a device was linked. stays until opened
  ///
  /// In en, this message translates to:
  /// **'New device linked'**
  String get devicesNewNotice;

  /// screens/home_screen.dart: the card's line: the device's name and the day it was linked
  ///
  /// In en, this message translates to:
  /// **'{name} was linked to your account on {date}. Open Linked devices to see it.'**
  String devicesNewNoticeLine(Object name, Object date);

  /// screens/home_screen.dart: the card's title when more than one device was linked since the page was last opened
  ///
  /// In en, this message translates to:
  /// **'New devices linked'**
  String get devicesNewNoticeMany;

  /// screens/home_screen.dart: the card's line when more than one device was linked: their names, joined by devicesNameSeparator
  ///
  /// In en, this message translates to:
  /// **'{names} were linked to your account. Open Linked devices to see them.'**
  String devicesNewNoticeManyLine(Object names);

  /// screens/home_screen.dart: the card's button: opens Linked devices
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get devicesNewNoticeOpen;

  /// screens/settings_screen.dart: under Linked devices on a linked device
  ///
  /// In en, this message translates to:
  /// **'Linked to your phone. Backups and invites stay on the phone.'**
  String get settingsLinkedToLine;

  /// screens/linked_devices_screen.dart: on a linked device, its phone in the devices list
  ///
  /// In en, this message translates to:
  /// **'Your phone'**
  String get devicesYourPhone;

  /// desktop/desktop_lock_screen.dart: the title of the passphrase screen the desktop app opens on
  ///
  /// In en, this message translates to:
  /// **'Kryfo is locked'**
  String get desktopLockTitle;

  /// desktop/desktop_lock_screen.dart: under the title when a passphrase is set
  ///
  /// In en, this message translates to:
  /// **'Type the passphrase for this computer.'**
  String get desktopLockBody;

  /// desktop/desktop_lock_screen.dart: the title on the first start, when a passphrase is chosen
  ///
  /// In en, this message translates to:
  /// **'Lock Kryfo on this computer'**
  String get desktopLockNewTitle;

  /// desktop/desktop_lock_screen.dart: under the first-start title
  ///
  /// In en, this message translates to:
  /// **'Kryfo asks for this passphrase every time it starts. It locks your messages, photos, voice notes, files, contacts and keys on this computer.'**
  String get desktopLockNewBody;

  /// desktop/desktop_lock_screen.dart: the small print on the first start: what the passphrase protects against and what it does not
  ///
  /// In en, this message translates to:
  /// **'Someone who copies Kryfo\'s folder can try passphrases on their own computer, as fast as it allows. Four or more random words hold up. A short passphrase does not.'**
  String get desktopLockHonest;

  /// desktop/desktop_lock_screen.dart: the small print when unlocking
  ///
  /// In en, this message translates to:
  /// **'Without the passphrase none of your messages, files or keys here can be opened, not even by us.'**
  String get desktopLockForgot;

  /// desktop/desktop_lock_screen.dart: the label of the passphrase field
  ///
  /// In en, this message translates to:
  /// **'Passphrase'**
  String get desktopLockField;

  /// desktop/desktop_lock_screen.dart: the label of the second field on the first start
  ///
  /// In en, this message translates to:
  /// **'The same passphrase again'**
  String get desktopLockRepeat;

  /// desktop/desktop_lock_screen.dart: the button that sets the passphrase
  ///
  /// In en, this message translates to:
  /// **'Lock with this passphrase'**
  String get desktopLockSet;

  /// desktop/desktop_lock_screen.dart: the button that unlocks; also the tray menu item that shows the window
  ///
  /// In en, this message translates to:
  /// **'Open Kryfo'**
  String get desktopLockOpen;

  /// desktop/desktop_lock_screen.dart: the passphrase chosen is too short
  ///
  /// In en, this message translates to:
  /// **'At least {count} characters'**
  String desktopLockShort(int count);

  /// desktop/desktop_lock_screen.dart: the two fields differ
  ///
  /// In en, this message translates to:
  /// **'The two passphrases are not the same'**
  String get desktopLockMismatch;

  /// desktop/desktop_lock_screen.dart: a wrong passphrase was typed
  ///
  /// In en, this message translates to:
  /// **'That is not the passphrase'**
  String get desktopLockWrong;

  /// desktop/desktop_lock_screen.dart: the lock could not be read or written
  ///
  /// In en, this message translates to:
  /// **'Kryfo could not open its lock here. Try starting it again.'**
  String get desktopLockFailed;

  /// desktop/desktop_start.dart: the tray menu item that ends the app
  ///
  /// In en, this message translates to:
  /// **'Quit Kryfo'**
  String get desktopTrayQuit;

  /// desktop/desktop_start.dart: the tray icon tooltip
  ///
  /// In en, this message translates to:
  /// **'Kryfo is running and receiving messages'**
  String get desktopTrayTip;

  /// desktop/desktop_start.dart: the tray icon tooltip after a start with the computer, before kryfo is unlocked
  ///
  /// In en, this message translates to:
  /// **'Open Kryfo to start receiving messages'**
  String get desktopTrayLockedTip;

  /// windows: shown once from the tray icon, the first time closing the window hides kryfo to the tray
  ///
  /// In en, this message translates to:
  /// **'Kryfo is still running in the tray. Quit from the tray icon.'**
  String get desktopTrayStillRunning;

  /// notifications page on a computer: the section that replaces the phone's delivery modes
  ///
  /// In en, this message translates to:
  /// **'On this computer'**
  String get desktopRunSection;

  /// under the tray switch
  ///
  /// In en, this message translates to:
  /// **'Messages keep arriving with the window closed.'**
  String get desktopTrayHint;

  /// shown while the tray switch is off
  ///
  /// In en, this message translates to:
  /// **'Closing the window quits Kryfo.\nMessages arrive when you open it again.'**
  String get desktopTrayOffLine;

  /// the desktop shows no tray icons (many wayland desktops): closing quits even with the switch on
  ///
  /// In en, this message translates to:
  /// **'This desktop has no tray icon.\nClosing the window quits Kryfo.'**
  String get desktopTrayNoneLine;

  /// switch: kryfo starts when the user signs in to the computer
  ///
  /// In en, this message translates to:
  /// **'Start with my computer'**
  String get desktopStartRow;

  /// under the start switch
  ///
  /// In en, this message translates to:
  /// **'Kryfo starts in the tray when you sign in to this computer.'**
  String get desktopStartHint;

  /// the computer refused to add kryfo to its startup (portal said no, file or registry not writable)
  ///
  /// In en, this message translates to:
  /// **'This computer didn\'t let Kryfo start with it.\nKryfo opens when you start it yourself.'**
  String get desktopStartRefused;

  /// windows: kryfo is listed but switched off in the startup apps of windows settings or task manager
  ///
  /// In en, this message translates to:
  /// **'Windows has Kryfo off in its startup apps.\nTurn it on in Windows Settings, Apps, Startup.'**
  String get desktopStartHeldOff;

  /// windows: the mic did not open because windows' privacy settings keep desktop apps from it
  ///
  /// In en, this message translates to:
  /// **'Kryfo can record once Windows lets desktop apps use the microphone, in Settings, Privacy and security, Microphone.'**
  String get desktopMicBlocked;

  /// windows: no microphone is connected, or it went away
  ///
  /// In en, this message translates to:
  /// **'Connect a microphone to record a voice note.'**
  String get desktopMicNone;

  /// screens/scan_screen.dart, screens/camera_screen.dart: on desktop, where the phone would open its camera
  ///
  /// In en, this message translates to:
  /// **'Kryfo cannot use a camera on this computer yet. Use the link or the code instead.'**
  String get desktopNoCamera;

  /// desktop/desktop_lock_screen.dart: a second copy of the app was started on the same folder
  ///
  /// In en, this message translates to:
  /// **'Kryfo is already open on this computer.'**
  String get desktopAlreadyOpen;

  /// desktop/desktop_lock_screen.dart: the app's data folder is owned by another user
  ///
  /// In en, this message translates to:
  /// **'Kryfo\'s folder belongs to another account on this computer, so Kryfo will not open it.'**
  String get desktopFolderNotYours;

  /// desktop/desktop_lock_screen.dart: the data folder could not be made 0700
  ///
  /// In en, this message translates to:
  /// **'Kryfo could not make its folder private to you, so it will not open.'**
  String get desktopFolderNotPrivate;

  /// desktop/desktop_lock_screen.dart: the vault file is of a version this app does not read
  ///
  /// In en, this message translates to:
  /// **'This lock was made by another version of Kryfo, which this one cannot read.'**
  String get desktopLockOtherVersion;

  /// desktop/desktop_lock_screen.dart: no XDG_RUNTIME_DIR or /dev/shm folder could be had
  ///
  /// In en, this message translates to:
  /// **'Kryfo needs a private folder in memory while it runs, and this computer offers none, so it will not open.'**
  String get desktopNoMemoryFolder;

  /// a v4 invite issued more than a day ahead of this phone clock
  ///
  /// In en, this message translates to:
  /// **'This invite isn\'t valid yet. Check the time on your phone.'**
  String get inviteNotYet;

  /// inviteNotYet as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'This invite isn\'t valid yet. Check the time on your computer.'**
  String get inviteNotYetDesk;

  /// a v4 invite past its expiry and a day
  ///
  /// In en, this message translates to:
  /// **'This invite has expired. Ask for a new one.'**
  String get inviteExpired;

  /// a v4 invite that does not parse or whose signature does not hold
  ///
  /// In en, this message translates to:
  /// **'This invite is damaged. Ask for a new one.'**
  String get inviteDamaged;

  /// after a qr without a bundle is read: a hello went and waits for their accept
  ///
  /// In en, this message translates to:
  /// **'Request sent. They\'ll see it when they\'re online.'**
  String get helloSent;

  /// under a shared v4 invite link: older versions read it as an invalid link
  ///
  /// In en, this message translates to:
  /// **'Needs Kryfo 0.6 or newer.'**
  String get inviteNeeds06;

  /// after a v3 link is read: a hello went to its owner, and an owner on an older version cannot answer it
  ///
  /// In en, this message translates to:
  /// **'Request sent. If they use an older Kryfo, they\'ll need to update first.'**
  String get helloSentOld;

  /// Speed and privacy page, the line under the title
  ///
  /// In en, this message translates to:
  /// **'Pick how your messages travel. You can change it any time.'**
  String get modesPickHow;

  /// name of the Tor route, a card title
  ///
  /// In en, this message translates to:
  /// **'Private'**
  String get modesPrivate;

  /// small line under the Private card title
  ///
  /// In en, this message translates to:
  /// **'Tor · bridges when needed'**
  String get modesPrivateTag;

  /// Private card, what it means
  ///
  /// In en, this message translates to:
  /// **'Nobody learns your IP address or who you are, not even our servers. Finds a way around blocks by itself.'**
  String get modesPrivateLine;

  /// small chip on the Private card
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get modesDefault;

  /// small line under the Fast card title
  ///
  /// In en, this message translates to:
  /// **'Straight to our servers'**
  String get modesFastTag;

  /// Fast card, what it means and who sees the IP address
  ///
  /// In en, this message translates to:
  /// **'Skips Tor, so messages arrive quicker and use less battery. Our servers see your IP address only while you\'re connected, and never log or keep it. Your contacts never see it. Your network can see that you connect to Kryfo.'**
  String get modesFastLine;

  /// status of the Fast route, on its card and on the home pill
  ///
  /// In en, this message translates to:
  /// **'Fast · connected'**
  String get modesFastConnected;

  /// status of the Fast route while it connects
  ///
  /// In en, this message translates to:
  /// **'Fast · connecting'**
  String get modesFastConnecting;

  /// status of the Fast route while neither server answers
  ///
  /// In en, this message translates to:
  /// **'Fast · our servers aren\'t answering'**
  String get modesFastDown;

  /// Fast card, under its status
  ///
  /// In en, this message translates to:
  /// **'A backup is always ready, so you stay connected even if one goes down.'**
  String get modesBackupReady;

  /// small link on the Fast card to the servers page
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get modesDetails;

  /// Speed and privacy page, under the two cards
  ///
  /// In en, this message translates to:
  /// **'Both keep every message end-to-end encrypted. Only who can see your IP address changes.'**
  String get modesBothLine;

  /// link at the bottom of the page while Private is chosen
  ///
  /// In en, this message translates to:
  /// **'Connection and bridges'**
  String get modesConnectionBridges;

  /// link at the bottom of the page while Fast is chosen
  ///
  /// In en, this message translates to:
  /// **'What our servers can see'**
  String get modesWhatServersSee;

  /// title of the page behind Details
  ///
  /// In en, this message translates to:
  /// **'Fast servers'**
  String get serversTitle;

  /// servers page, the line at the top
  ///
  /// In en, this message translates to:
  /// **'Every message goes to both servers at once. Whichever answers first carries it, and the other takes over if one stops.'**
  String get serversLine;

  /// servers page, our first server
  ///
  /// In en, this message translates to:
  /// **'Server 1'**
  String get serversOne;

  /// servers page, our second server, at another hosting company
  ///
  /// In en, this message translates to:
  /// **'Server 2 · second provider'**
  String get serversTwo;

  /// a server row status
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get serversConnected;

  /// a server row status
  ///
  /// In en, this message translates to:
  /// **'Connecting'**
  String get serversConnecting;

  /// a server row status
  ///
  /// In en, this message translates to:
  /// **'Not answering'**
  String get serversNotAnswering;

  /// a server row, its last round trip in milliseconds
  ///
  /// In en, this message translates to:
  /// **'{ms} ms'**
  String serversMs(int ms);

  /// chip on the server that answers quicker now
  ///
  /// In en, this message translates to:
  /// **'Quicker'**
  String get serversQuicker;

  /// servers page, the last way in, behind our two servers
  ///
  /// In en, this message translates to:
  /// **'Public relays'**
  String get serversBackups;

  /// servers page, under the public relays row
  ///
  /// In en, this message translates to:
  /// **'Used while Server 1 is down, and only through Tor, so they never see your IP address.'**
  String get serversBackupsLine;

  /// public relays row status while ours answer
  ///
  /// In en, this message translates to:
  /// **'Standing by'**
  String get serversStandingBy;

  /// public relays row status while ours are down
  ///
  /// In en, this message translates to:
  /// **'In use'**
  String get serversInUse;

  /// home, one-time card after the update
  ///
  /// In en, this message translates to:
  /// **'Relay and Fast are one now'**
  String get homeMergedTitle;

  /// home, one-time card after the update
  ///
  /// In en, this message translates to:
  /// **'You\'re on Fast. A backup server is always ready, so you stay connected even if one goes down. Our servers see your IP address, never what you say.'**
  String get homeMergedLine;

  /// home, one-time card, the button that closes it
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get homeMergedGotIt;

  /// home, one-time card, switches to the Tor route
  ///
  /// In en, this message translates to:
  /// **'Use Private instead'**
  String get homeMergedUsePrivate;

  /// home card while neither server answers on Fast
  ///
  /// In en, this message translates to:
  /// **'Our servers aren\'t answering'**
  String get homeOursDownTitle;

  /// home card while neither server answers on Fast
  ///
  /// In en, this message translates to:
  /// **'After a few minutes, when Tor gets through, messages also go through public relays, and back through our servers as soon as one answers.'**
  String get homeOursDownLine;

  /// button that switches to the Tor route
  ///
  /// In en, this message translates to:
  /// **'Use Private'**
  String get homeUsePrivate;

  /// toast after switching to the Tor route
  ///
  /// In en, this message translates to:
  /// **'Switched to Private'**
  String get homeSwitchedToPrivate;

  /// button that switches to the Fast route where Tor gets nowhere
  ///
  /// In en, this message translates to:
  /// **'Use Fast'**
  String get homeUseFast;

  /// toast after switching to the Fast route
  ///
  /// In en, this message translates to:
  /// **'Switched to Fast'**
  String get homeSwitchedToFastRoute;

  /// where Tor seems blocked: a bridge first, then Fast and what this network sees on it
  ///
  /// In en, this message translates to:
  /// **'Let Kryfo find a bridge that gets through. Fast works too, but this network can see you connect to Kryfo.'**
  String get bridgesBridgeFirstFastSeen;

  /// home pill while neither of our servers answers
  ///
  /// In en, this message translates to:
  /// **'Servers not answering'**
  String get appServersNotAnswering;

  /// settings row value for the Tor route
  ///
  /// In en, this message translates to:
  /// **'Private · Tor'**
  String get settingsPrivateTor;

  /// what we can see table, Fast column, IP address row
  ///
  /// In en, this message translates to:
  /// **'Our servers'**
  String get seenOurServers;

  /// what we can see table, Fast column, who you talk to and contact graph rows: what our servers could put together on Fast
  ///
  /// In en, this message translates to:
  /// **'Our servers could'**
  String get seenOurServersCould;

  /// what we can see table, why for the IP address row
  ///
  /// In en, this message translates to:
  /// **'On Private everything leaves through Tor and our servers see an exit node, never you. On Fast the connection goes straight to our two servers: they see your IP address while you\'re connected and keep no record of it. While the first one is down, Fast also uses public relays, only through Tor.'**
  String get seenIpWhy;

  /// screens/chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Deleted for everyone.'**
  String get chatAlbumItDisappearsWithNo;

  /// screens/group_chat_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Deleted for everyone.'**
  String get groupChatAlbumItDisappearsWithNo;

  /// screens/home_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Invite a friend to Kryfo'**
  String get homeInviteSomeone;

  /// screens/onboarding_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Now, *invite someone*.'**
  String get onboardingInviteHeadline;

  /// screens/onboarding_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Send a link in any messenger.\nIt opens Kryfo, or shows where to get it.'**
  String get onboardingInviteLead;

  /// screens/onboarding_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Invite someone →'**
  String get onboardingInviteSomeone;

  /// screens/onboarding_screen.dart
  ///
  /// In en, this message translates to:
  /// **'Getting your link ready…'**
  String get onboardingInviteGettingReady;

  /// invite_share.dart
  ///
  /// In en, this message translates to:
  /// **'Add me on Kryfo. My name there is {myId}\n\nTap to add me:\n{link}\n\nNo Kryfo yet? Get it here:\n{download}\n\nKryfo is a private messenger. No phone number, no email.'**
  String inviteShareText(Object myId, Object link, Object download);

  /// invite_share.dart
  ///
  /// In en, this message translates to:
  /// **'Your link is almost ready. Try again in a moment.'**
  String get inviteNotReady;

  /// screens/photo_crop_screen.dart: title over the round crop of a profile photo
  ///
  /// In en, this message translates to:
  /// **'Move and scale'**
  String get photoCropTitle;

  /// screens/photo_crop_screen.dart: button that keeps the crop
  ///
  /// In en, this message translates to:
  /// **'Use photo'**
  String get photoCropUse;

  /// screens/photo_crop_screen.dart: screen reader label of the picture under the crop circle
  ///
  /// In en, this message translates to:
  /// **'Your photo in the circle. Pinch to zoom, drag to move'**
  String get photoCropLabel;

  /// toast: a picked profile photo could not be read or made clean
  ///
  /// In en, this message translates to:
  /// **'Try another photo. This one could not be read.'**
  String get photoCouldNotUse;

  /// widgets/photo_sheet.dart: row that opens the camera for a profile photo
  ///
  /// In en, this message translates to:
  /// **'Take a photo'**
  String get photoTake;

  /// widgets/photo_sheet.dart: row that opens the gallery for a profile photo
  ///
  /// In en, this message translates to:
  /// **'Choose from gallery'**
  String get photoChoose;

  /// widgets/photo_sheet.dart: row that opens the drawn face picker
  ///
  /// In en, this message translates to:
  /// **'Pick a face'**
  String get photoPickFace;

  /// widgets/photo_sheet.dart: row that opens the profile photo larger
  ///
  /// In en, this message translates to:
  /// **'View photo'**
  String get photoView;

  /// widgets/photo_sheet.dart: row that takes the profile photo off
  ///
  /// In en, this message translates to:
  /// **'Remove photo'**
  String get photoRemove;

  /// screens/profile_screen.dart: title of the sheet for your own profile photo
  ///
  /// In en, this message translates to:
  /// **'Your photo'**
  String get photoYourPhoto;

  /// screens/profile_screen.dart: who sees your profile photo
  ///
  /// In en, this message translates to:
  /// **'Only your contacts see it, end to end encrypted.'**
  String get photoYourPhotoLine;

  /// screens/contact_screen.dart: row to set a photo for a contact, kept on this phone
  ///
  /// In en, this message translates to:
  /// **'Set a photo'**
  String get photoSetTheirs;

  /// screens/contact_screen.dart: the same row once a photo is set
  ///
  /// In en, this message translates to:
  /// **'Change photo'**
  String get photoChangeTheirs;

  /// screens/contact_screen.dart: hint under the row: the photo is never sent
  ///
  /// In en, this message translates to:
  /// **'Only on this phone'**
  String get photoOnlyHere;

  /// photoOnlyHere as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Only on this computer'**
  String get photoOnlyHereDesk;

  /// screens/contact_screen.dart: title of the sheet for a contact's photo
  ///
  /// In en, this message translates to:
  /// **'A photo for {name}'**
  String photoForThem(Object name);

  /// screens/contact_screen.dart: line in the sheet for a contact's photo
  ///
  /// In en, this message translates to:
  /// **'Only you see it. It stays on this phone.'**
  String get photoOnlyHereLine;

  /// photoOnlyHereLine as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Only you see it. It stays on this computer.'**
  String get photoOnlyHereLineDesk;

  /// widgets/face_view.dart: screen reader label of a contact's photo, larger
  ///
  /// In en, this message translates to:
  /// **'Photo of {name}'**
  String photoOf(Object name);

  /// screens/group_info_screen.dart: title of the sheet for the group's photo, which only its admin sets
  ///
  /// In en, this message translates to:
  /// **'Group photo'**
  String get groupPhotoTitle;

  /// screens/group_info_screen.dart: who sees the group's photo
  ///
  /// In en, this message translates to:
  /// **'Everyone in the group sees it, end to end encrypted.'**
  String get groupPhotoLine;

  /// devices/history_import.dart: on a newly linked device, for a chat that stayed on the phone because screenshot blocking is on in it
  ///
  /// In en, this message translates to:
  /// **'This chat stays on your phone because screenshots are blocked in it.'**
  String get historyChatStaysShots;

  /// screens/chat_screen.dart: on a linked device, in place of the composer in a chat with a contact on an older Kryfo, whose messages go through the phone until they update
  ///
  /// In en, this message translates to:
  /// **'{name} uses an older Kryfo. Reply from your phone until they update.'**
  String chatDeviceOlderKryfo(String name);

  /// screens/chat_screen.dart: on a linked device, in place of the composer in a chat with a contact whose app has not said which Kryfo it runs yet, so this computer cannot write to them
  ///
  /// In en, this message translates to:
  /// **'{name} can\'t get messages from this computer yet. Reply from your phone.'**
  String chatDeviceNotYet(String name);

  /// screens/chat_screen.dart: on a linked device, in place of the composer in a chat with a contact on Kryfo 0.6 whose app has not opened a pair to this computer yet (it does once it is online and has this computer's details from the phone)
  ///
  /// In en, this message translates to:
  /// **'Waiting for {name}\'s app to see this computer. Reply from your phone for now.'**
  String chatDeviceWaitingForApp(String name);

  /// screens/chat_screen.dart: on a linked device, in place of the composer in a chat with a contact on Kryfo 0.6 whose app has not opened a pair to this computer yet and whose newest message here is two weeks old or more
  ///
  /// In en, this message translates to:
  /// **'{name} hasn\'t written in a while. Reply from your phone for now.'**
  String chatDeviceQuietAWhile(String name);

  /// screens/chat_screen.dart, screens/group_info_screen.dart: on a linked device, the clear confirm: a clear there stays on that device
  ///
  /// In en, this message translates to:
  /// **'Every message here is erased from this computer only. Your phone keeps them.'**
  String get linkedClearHereOnly;

  /// screens/contact_screen.dart, screens/home_screen.dart: on a linked device, the delete confirm: a deleted chat goes from that device alone
  ///
  /// In en, this message translates to:
  /// **'Every message and the contact go from this computer only. Your phone keeps the chat.'**
  String get linkedDeleteHereOnly;

  /// screens/chat_screen.dart, screens/contact_screen.dart: on a linked device, the block confirm: a block there stays on that device, the phone keeps its own
  ///
  /// In en, this message translates to:
  /// **'Their messages stop arriving on this computer. They are not told. Block them on your phone to stop them there too.'**
  String get linkedBlockHereOnly;

  /// screens/history_copy_screen.dart: the page bar of the history copy
  ///
  /// In en, this message translates to:
  /// **'Chat history'**
  String get historyCopyTitle;

  /// screens/history_copy_screen.dart: the phone gathers the history before it goes
  ///
  /// In en, this message translates to:
  /// **'Getting your chats ready'**
  String get historyCopyMaking;

  /// screens/history_copy_screen.dart: under the gathering title
  ///
  /// In en, this message translates to:
  /// **'Your phone gathers what to copy. It starts in a moment.'**
  String get historyCopyMakingLine;

  /// screens/history_copy_screen.dart: the history copy under way
  ///
  /// In en, this message translates to:
  /// **'Copying your chats'**
  String get historyCopyGoing;

  /// screens/history_copy_screen.dart: under the copying title
  ///
  /// In en, this message translates to:
  /// **'Keep both devices online until it\'s done.'**
  String get historyCopyGoingLine;

  /// screens/history_copy_screen.dart: the whole copy's size, shown before and while it goes
  ///
  /// In en, this message translates to:
  /// **'{size} in all'**
  String historyCopySize(Object size);

  /// screens/history_copy_screen.dart: the other device is not online now
  ///
  /// In en, this message translates to:
  /// **'Waiting for the other device'**
  String get historyCopyWaiting;

  /// screens/history_copy_screen.dart: under the waiting title
  ///
  /// In en, this message translates to:
  /// **'The copy goes on by itself when both devices are online.'**
  String get historyCopyWaitingLine;

  /// screens/history_copy_screen.dart: a record did not come many times, the copy waits
  ///
  /// In en, this message translates to:
  /// **'The copy takes a short break'**
  String get historyCopyPaused;

  /// screens/history_copy_screen.dart: under the pause title
  ///
  /// In en, this message translates to:
  /// **'It goes on in a minute.'**
  String get historyCopyPausedLine;

  /// screens/history_copy_screen.dart: the counts match in every chat
  ///
  /// In en, this message translates to:
  /// **'Every message and file came over'**
  String get historyCopyWhole;

  /// screens/history_copy_screen.dart: under the whole title
  ///
  /// In en, this message translates to:
  /// **'Nothing is missing.'**
  String get historyCopyWholeLine;

  /// screens/history_copy_screen.dart: no history chosen: chats and contacts came, no old messages
  ///
  /// In en, this message translates to:
  /// **'Your contacts and groups came over'**
  String get historyCopyRows;

  /// screens/history_copy_screen.dart: under the no history title
  ///
  /// In en, this message translates to:
  /// **'They came without any messages. New messages show on the device from now on.'**
  String get historyCopyRowsLine;

  /// screens/history_copy_screen.dart: some chats came with fewer messages or files
  ///
  /// In en, this message translates to:
  /// **'Most of your chats came over'**
  String get historyCopyGaps;

  /// screens/history_copy_screen.dart: over the list of chats with less
  ///
  /// In en, this message translates to:
  /// **'These chats have less on the new device than on your phone.'**
  String get historyCopyGapsLine;

  /// screens/history_copy_screen.dart: one chat: messages on the new device of what the phone holds
  ///
  /// In en, this message translates to:
  /// **'Messages: {got} of {want}'**
  String historyCopyGapMessages(Object got, Object want);

  /// screens/history_copy_screen.dart: one chat: files on the new device of what the phone sent
  ///
  /// In en, this message translates to:
  /// **'Files: {got} of {want}'**
  String historyCopyGapFiles(Object got, Object want);

  /// screens/history_copy_screen.dart: rows and files the phone could not send in one chat
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 item stayed on your phone} other{{count} items stayed on your phone}}'**
  String historyCopyLeft(num count);

  /// screens/history_copy_screen.dart: why items stayed on the phone
  ///
  /// In en, this message translates to:
  /// **'Too big or unreadable to copy.'**
  String get historyCopyLeftWhy;

  /// screens/history_copy_screen.dart: whole chats the phone could not send
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 chat stayed on your phone} other{{count} chats stayed on your phone}}'**
  String historyCopyLeftChats(num count);

  /// screens/history_copy_screen.dart: the copy was stopped on the phone
  ///
  /// In en, this message translates to:
  /// **'The copy stopped'**
  String get historyCopyEnded;

  /// screens/history_copy_screen.dart: under the stopped title, neutral on purpose
  ///
  /// In en, this message translates to:
  /// **'Nothing more comes over. Link the device again for a fresh copy.'**
  String get historyCopyEndedLine;

  /// screens/history_copy_screen.dart: the copy could not go on and was taken back
  ///
  /// In en, this message translates to:
  /// **'The copy couldn\'t finish'**
  String get historyCopyFailed;

  /// screens/history_copy_screen.dart: under the could not finish title
  ///
  /// In en, this message translates to:
  /// **'Link the device again for a fresh copy.'**
  String get historyCopyFailedLine;

  /// screens/history_copy_screen.dart: the section of chats that stayed on the phone
  ///
  /// In en, this message translates to:
  /// **'Stayed on your phone'**
  String get historyCopyStays;

  /// screens/home_screen.dart: the card's button that opens the history copy page
  ///
  /// In en, this message translates to:
  /// **'See the copy'**
  String get historyCopySee;

  /// widgets/pin_pad.dart: the pin dots to a screen reader, the count only
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No digits} =1{1 digit} other{{count} digits}}'**
  String a11yPinDigits(int count);

  /// widgets/pin_pad.dart: the passphrase dots to a screen reader, the count only
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No characters} =1{1 character} other{{count} characters}}'**
  String a11yPassChars(int count);

  /// screens/backup_screen.dart: the progress bar's name to a screen reader
  ///
  /// In en, this message translates to:
  /// **'Backup progress'**
  String get a11yBackupProgress;

  /// screens/restore_screen.dart: the progress bar's name to a screen reader
  ///
  /// In en, this message translates to:
  /// **'Restore progress'**
  String get a11yRestoreProgress;

  /// screens/notes_export_screen.dart: the progress bar's name to a screen reader
  ///
  /// In en, this message translates to:
  /// **'Export progress'**
  String get a11yExportProgress;

  /// screens/lock_file_screen.dart: the progress bar's name to a screen reader
  ///
  /// In en, this message translates to:
  /// **'Locking progress'**
  String get a11yLockFileProgress;

  /// screens/clean_screen.dart: the progress bar's name to a screen reader
  ///
  /// In en, this message translates to:
  /// **'Cleaning progress'**
  String get a11yCleanProgress;

  /// widgets/menu_backdrop.dart: the long-press menu's name to a screen reader
  ///
  /// In en, this message translates to:
  /// **'Message actions'**
  String get a11yMessageActions;

  /// widgets/voice_mic.dart: the mic with a screen reader on, a tap records
  ///
  /// In en, this message translates to:
  /// **'Record a voice note'**
  String get a11yRecordVoiceNote;

  /// widgets/voice_mic.dart: said once when a tap starts a recording
  ///
  /// In en, this message translates to:
  /// **'Recording'**
  String get a11yRecording;

  /// widgets/media_bubbles.dart: a photo tile to a screen reader
  ///
  /// In en, this message translates to:
  /// **'Photo, {date}'**
  String a11yPhotoOn(String date);

  /// widgets/media_bubbles.dart: a photo tile to a screen reader, with who sent it
  ///
  /// In en, this message translates to:
  /// **'Photo from {name}, {date}'**
  String a11yPhotoFrom(String name, String date);

  /// widgets/media_bubbles.dart: a video tile to a screen reader
  ///
  /// In en, this message translates to:
  /// **'Video, {date}'**
  String a11yVideoOn(String date);

  /// widgets/media_bubbles.dart: a video tile to a screen reader, with who sent it
  ///
  /// In en, this message translates to:
  /// **'Video from {name}, {date}'**
  String a11yVideoFrom(String name, String date);

  /// widgets/say.dart: new messages in the open chat, said with a screen reader on
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{New message} other{{count} new messages}}'**
  String a11yNewMessages(int count);

  /// wide/wide_home.dart: on a wide desktop window, the chat pane with no chat open
  ///
  /// In en, this message translates to:
  /// **'Select a chat'**
  String get wideSelectChat;

  /// wide/wide_home.dart: the line under wideSelectChat
  ///
  /// In en, this message translates to:
  /// **'Pick a chat from the list to start writing.'**
  String get wideSelectChatLine;

  /// wide/wide_home.dart: screen reader name of the divider that resizes the chat list on a wide desktop window
  ///
  /// In en, this message translates to:
  /// **'Chat list width'**
  String get wideListWidth;

  /// transfer strip and notification: part done of a file, like 12.4 mb of 40.0 mb
  ///
  /// In en, this message translates to:
  /// **'{done} of {total}'**
  String transferDoneOf(String done, String total);

  /// transfer strip: the part done, then the time left (transferLeft*)
  ///
  /// In en, this message translates to:
  /// **'{done} · {left}'**
  String transferDoneLeft(String done, String left);

  /// transfer strip: time left, a fragment after a dot, so lowercase
  ///
  /// In en, this message translates to:
  /// **'less than a minute left'**
  String get transferLeftSoon;

  /// transfer strip: time left in minutes, a fragment after a dot, so lowercase
  ///
  /// In en, this message translates to:
  /// **'about {n} min left'**
  String transferLeftMinutes(String n);

  /// transfer strip: time left in hours, a fragment after a dot, so lowercase
  ///
  /// In en, this message translates to:
  /// **'about {n} h left'**
  String transferLeftHours(String n);

  /// transfer strip and notification: a file sending, detail is like 12.4 mb of 40.0 mb · about 2 min left
  ///
  /// In en, this message translates to:
  /// **'Sending · {detail}'**
  String transferSending(String detail);

  /// transfer strip, file bubble and notification: a file coming in, detail as in transferSending
  ///
  /// In en, this message translates to:
  /// **'Receiving · {detail}'**
  String transferReceiving(String detail);

  /// transfer notification: files going both ways, detail as in transferSending
  ///
  /// In en, this message translates to:
  /// **'Sending and receiving · {detail}'**
  String transferBoth(String detail);

  /// transfer strip: button that pauses a download
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get transferPause;

  /// transfer strip and file bubble: what a screen reader says the pause button does
  ///
  /// In en, this message translates to:
  /// **'Pause the download'**
  String get transferPauseDownload;

  /// waiting file bubble: what a screen reader says the download button does
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get transferDownload;

  /// waiting file bubble: what a screen reader says the button does for a paused download
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get transferResume;

  /// waiting file bubble: the file comes by itself once the phone is on wi-fi, a tap brings it now
  ///
  /// In en, this message translates to:
  /// **'Downloads on Wi-Fi'**
  String get transferOnWifi;

  /// waiting file bubble: a download the person paused, detail like 12.4 mb of 40.0 mb
  ///
  /// In en, this message translates to:
  /// **'Paused · {detail}'**
  String transferPausedAt(String detail);

  /// waiting file bubble: a wi-fi only download cut part way as the phone left wi-fi (or went on a metered network); it goes on by itself on wi-fi. detail like 12.4 mb of 40.0 mb
  ///
  /// In en, this message translates to:
  /// **'Waiting for Wi-Fi · {detail}'**
  String transferWaitsWifiAt(String detail);

  /// waiting file bubble, after the size: a tap brings the file
  ///
  /// In en, this message translates to:
  /// **'Tap to get it'**
  String get transferTapToDownload;

  /// waiting file bubble: the file size, then transferOnWifi or transferTapToDownload
  ///
  /// In en, this message translates to:
  /// **'{size} · {state}'**
  String transferSizeLine(String size, String state);

  /// notification title while files send or download. never names a chat or a file
  ///
  /// In en, this message translates to:
  /// **'File transfer'**
  String get transferNoteTitle;

  /// android notification channel name for the transfer notification
  ///
  /// In en, this message translates to:
  /// **'File transfers'**
  String get transferChannel;

  /// android notification channel description
  ///
  /// In en, this message translates to:
  /// **'Shows while files send or download. It never names a chat or a file.'**
  String get transferChannelLine;

  /// settings: row and screen title for which files download without a tap
  ///
  /// In en, this message translates to:
  /// **'Automatic download'**
  String get autoGetTitle;

  /// automatic download screen: line under the title
  ///
  /// In en, this message translates to:
  /// **'Files come without a tap as set here. One that waits stays on the file server for you, a week at most.'**
  String get autoGetLine;

  /// automatic download screen: row for photos
  ///
  /// In en, this message translates to:
  /// **'Photos'**
  String get autoGetPhotos;

  /// automatic download screen: row for videos
  ///
  /// In en, this message translates to:
  /// **'Videos'**
  String get autoGetVideos;

  /// automatic download screen: row for other files
  ///
  /// In en, this message translates to:
  /// **'Files'**
  String get autoGetFiles;

  /// automatic download: download on any network
  ///
  /// In en, this message translates to:
  /// **'On Wi-Fi and mobile data'**
  String get autoGetAlways;

  /// automatic download: download only on wi-fi
  ///
  /// In en, this message translates to:
  /// **'On Wi-Fi only'**
  String get autoGetWifi;

  /// automatic download: never by itself, the person taps the file
  ///
  /// In en, this message translates to:
  /// **'Never, I tap to download'**
  String get autoGetNever;

  /// automatic download screen: line at the bottom
  ///
  /// In en, this message translates to:
  /// **'Voice notes always download.'**
  String get autoGetVoice;

  /// settings: section header for files and downloads
  ///
  /// In en, this message translates to:
  /// **'Files'**
  String get settingsFiles;

  /// desktop/desktop_lock_screen.dart: first start with a system keyring, under the title
  ///
  /// In en, this message translates to:
  /// **'Everything Kryfo keeps on this computer is encrypted. It opens with your computer account.'**
  String get desktopLockAccountBody;

  /// desktop/desktop_lock_screen.dart and desktop_passphrase_screen.dart: button that adds an optional passphrase
  ///
  /// In en, this message translates to:
  /// **'Add a passphrase'**
  String get desktopLockAddPassphrase;

  /// desktop/desktop_lock_screen.dart and desktop_passphrase_screen.dart: the honest line under Add a passphrase. it = the passphrase
  ///
  /// In en, this message translates to:
  /// **'Without it, anyone using your computer account can open Kryfo.'**
  String get desktopLockWithoutPassphrase;

  /// desktop/desktop_lock_screen.dart: the system keyring refused to keep the key at first start
  ///
  /// In en, this message translates to:
  /// **'Kryfo could not keep its key in this computer\'s keyring. Add a passphrase instead.'**
  String get desktopLockKeyringRefused;

  /// desktop/desktop_lock_screen.dart: the key kept by the computer account is not there (another account or computer, a reset keyring)
  ///
  /// In en, this message translates to:
  /// **'This computer account does not have the key to Kryfo\'s data. A Kryfo backup brings everything back. If you moved Kryfo\'s folder, add a passphrase on the computer account it came from, then copy it again.'**
  String get desktopKeyMissing;

  /// desktop/desktop_lock_screen.dart: the keyring is locked or not answering
  ///
  /// In en, this message translates to:
  /// **'Kryfo cannot reach its key on this computer right now. Unlock your keyring if your computer asks, then try again.'**
  String get desktopKeyUnreachable;

  /// screens/settings_screen.dart: settings row and page title, desktop only
  ///
  /// In en, this message translates to:
  /// **'Passphrase on this computer'**
  String get desktopPassRow;

  /// screens/settings_screen.dart: your protections on windows, no passphrase: the windows account (and its security chip) keeps the key
  ///
  /// In en, this message translates to:
  /// **'Locked by your Windows account'**
  String get desktopPassWindowsAccount;

  /// screens/settings_screen.dart: your protections on linux, no passphrase: the system keyring keeps the key
  ///
  /// In en, this message translates to:
  /// **'Locked by your keyring'**
  String get desktopPassKeyring;

  /// desktop/desktop_passphrase_screen.dart: when no passphrase is set
  ///
  /// In en, this message translates to:
  /// **'Kryfo opens with your computer account.'**
  String get desktopPassOffBody;

  /// desktop/desktop_passphrase_screen.dart: when a passphrase is set
  ///
  /// In en, this message translates to:
  /// **'Kryfo asks for this passphrase every time it starts.'**
  String get desktopPassOnBody;

  /// desktop/desktop_passphrase_screen.dart: button
  ///
  /// In en, this message translates to:
  /// **'Change the passphrase'**
  String get desktopPassChange;

  /// desktop/desktop_passphrase_screen.dart: button
  ///
  /// In en, this message translates to:
  /// **'Remove the passphrase'**
  String get desktopPassRemove;

  /// desktop/desktop_passphrase_screen.dart: field label
  ///
  /// In en, this message translates to:
  /// **'Current passphrase'**
  String get desktopPassCurrent;

  /// desktop/desktop_passphrase_screen.dart: field label
  ///
  /// In en, this message translates to:
  /// **'New passphrase'**
  String get desktopPassNew;

  /// desktop/desktop_passphrase_screen.dart: no system keyring, so the passphrase cannot be removed
  ///
  /// In en, this message translates to:
  /// **'This computer has no keyring Kryfo can use, so the passphrase stays.'**
  String get desktopPassStays;

  /// desktop/desktop_passphrase_screen.dart: toast
  ///
  /// In en, this message translates to:
  /// **'Passphrase added'**
  String get desktopPassAdded;

  /// desktop/desktop_passphrase_screen.dart: toast
  ///
  /// In en, this message translates to:
  /// **'Passphrase removed'**
  String get desktopPassRemoved;

  /// desktop/desktop_passphrase_screen.dart: toast
  ///
  /// In en, this message translates to:
  /// **'Passphrase changed'**
  String get desktopPassChanged;

  /// desktop/desktop_passphrase_screen.dart: above the field when removing the passphrase
  ///
  /// In en, this message translates to:
  /// **'Type your passphrase to remove it. Kryfo then opens with your computer account.'**
  String get desktopPassRemoveBody;

  /// desktop/desktop_lock_screen.dart: windows, the tpm is busy or locked out for now
  ///
  /// In en, this message translates to:
  /// **'Kryfo cannot reach its key in this computer\'s security chip right now. Try again in a moment.'**
  String get desktopKeyUnreachableWindows;

  /// desktop/desktop_lock_screen.dart: windows, dpapi refused to keep the key at first start
  ///
  /// In en, this message translates to:
  /// **'Kryfo could not keep its key with your Windows account. Add a passphrase instead.'**
  String get desktopLockAccountRefused;

  /// desktop/desktop_passphrase_screen.dart: windows, dpapi refused the key when removing the passphrase
  ///
  /// In en, this message translates to:
  /// **'Kryfo could not keep its key with your Windows account, so the passphrase stays.'**
  String get desktopPassStaysWindows;

  /// screens/home_screen.dart: windows without a passphrase, card title suggesting a backup
  ///
  /// In en, this message translates to:
  /// **'Make a backup now and then'**
  String get desktopBackupCardTitle;

  /// screens/home_screen.dart: windows without a passphrase, the card's line
  ///
  /// In en, this message translates to:
  /// **'In case anything happens, a backup brings everything back.'**
  String get desktopBackupCardLine;

  /// screens/settings_screen.dart: windows without a passphrase, under Back up identity
  ///
  /// In en, this message translates to:
  /// **'Brings everything back if this computer is ever reset.'**
  String get desktopBackupHint;

  /// screens/chat_screen.dart: the quiet line where a contact's restore or move rebuilt the session (identity v4 heal, bit 0). calm, no alarm
  ///
  /// In en, this message translates to:
  /// **'{name} set up Kryfo again'**
  String chatHealRestored(Object name);

  /// screens/chat_screen.dart: the quiet line where a contact's phone rebuilt a session that stopped reading (identity v4 heal without bit 0)
  ///
  /// In en, this message translates to:
  /// **'{name}\'s device started a new secure session'**
  String chatHealNewSession(Object name);

  /// widgets/key_held.dart: the card on a verified contact's chat after a heal, until the person looks (Q22). same shape as chatKeyHeldLine
  ///
  /// In en, this message translates to:
  /// **'You verified {name} before. Nothing is sent until you check the number or keep chatting. Their messages still arrive.'**
  String chatHealHeldLine(Object name);

  /// widgets/key_held.dart: the button that ends a heal's hold and keeps the verified mark
  ///
  /// In en, this message translates to:
  /// **'Keep chatting'**
  String get chatKeepChatting;

  /// screens/chat_screen.dart: the line under a chat with a 0.5.x contact after this phone was restored: what is written waits until they update (Q20)
  ///
  /// In en, this message translates to:
  /// **'{name} needs to update Kryfo to keep chatting'**
  String chatNeedsUpdateToChat(Object name);

  /// screens/restore_screen.dart: the sheet before a restore when the file holds contacts on 0.5.x
  ///
  /// In en, this message translates to:
  /// **'Some chats will pause'**
  String get restoreOlderTitle;

  /// screens/restore_screen.dart: the sheet's line with one contact on 0.5.x
  ///
  /// In en, this message translates to:
  /// **'{name} uses an older Kryfo. Your chat with them will pause until they update.'**
  String restoreOlderOne(Object name);

  /// screens/restore_screen.dart: the sheet's line with two contacts on 0.5.x
  ///
  /// In en, this message translates to:
  /// **'{first} and {second} use an older Kryfo. Your chats with them will pause until they update.'**
  String restoreOlderTwo(Object first, Object second);

  /// screens/restore_screen.dart: the sheet's line with three or more contacts on 0.5.x; count is the others
  ///
  /// In en, this message translates to:
  /// **'{first}, {second} and {count, plural, =1{1 other} other{{count} others}} use an older Kryfo. Your chats with them will pause until they update.'**
  String restoreOlderMany(Object first, Object second, int count);

  /// screens/settings_screen.dart
  ///
  /// In en, this message translates to:
  /// **'{version} · alpha'**
  String settingsVersionAlpha(String version);

  /// screens/settings_screen.dart: how messages arrive on a computer, kept in the tray
  ///
  /// In en, this message translates to:
  /// **'Running in the tray'**
  String get settingsDeskInTray;

  /// screens/settings_screen.dart: how messages arrive on a computer with the tray off
  ///
  /// In en, this message translates to:
  /// **'While Kryfo is open'**
  String get settingsDeskWhileOpen;

  /// screens/onboarding_screen.dart: the computer's step in place of the notification one
  ///
  /// In en, this message translates to:
  /// **'Kryfo keeps *running*.'**
  String get onboardingDeskRunTitle;

  /// screens/onboarding_screen.dart: the computer's step in place of the notification one
  ///
  /// In en, this message translates to:
  /// **'Close the window and Kryfo waits in the tray.\nMessages keep arriving.\nYou can change both in Settings, Notifications.'**
  String get onboardingDeskRunLead;

  /// screens/saved_screen.dart, on a computer
  ///
  /// In en, this message translates to:
  /// **'Right-click any message and choose save to keep it here.'**
  String get savedLongPressAnyMessageDesk;

  /// screens/chat_screen.dart, on a computer
  ///
  /// In en, this message translates to:
  /// **'Failed · click to retry'**
  String get chatFailedTapToRetryDesk;

  /// screens/group_chat_screen.dart, on a computer
  ///
  /// In en, this message translates to:
  /// **'! Click to retry'**
  String get groupChatTapToRetryDesk;

  /// a computer: files dragged over a chat, the line on the wash before they are let go
  ///
  /// In en, this message translates to:
  /// **'Drop here to send'**
  String get chatDropHereToSend;

  /// a computer: files dragged over a chat, the line on the wash; let go, they wait in a row above the composer until enter sends them
  ///
  /// In en, this message translates to:
  /// **'Drop here to add'**
  String get chatDropHereToAdd;

  /// a computer: the x on a file waiting above the composer, said by a screen reader and on hover
  ///
  /// In en, this message translates to:
  /// **'Remove {name}'**
  String trayRemove(String name);

  /// a computer: what a screen reader says of the row of files waiting above the composer; enter sends them
  ///
  /// In en, this message translates to:
  /// **'Ready to send: {count}'**
  String trayReadyToSend(Object count);

  /// a computer: the name under a picture pasted from the clipboard (a screenshot, a copied image) while it waits above the composer
  ///
  /// In en, this message translates to:
  /// **'Pasted picture'**
  String get trayPastedPicture;

  /// the link under a voice message that shows its words
  ///
  /// In en, this message translates to:
  /// **'See transcription'**
  String get voiceSeeTranscription;

  /// while the phone turns a voice message into words
  ///
  /// In en, this message translates to:
  /// **'Transcribing…'**
  String get voiceTranscribing;

  /// folds the words of a voice message away
  ///
  /// In en, this message translates to:
  /// **'Hide'**
  String get voiceHideTranscription;

  /// folds the translation of a transcript away, the words heard stay
  ///
  /// In en, this message translates to:
  /// **'Show original only'**
  String get voiceShowOriginalOnly;

  /// a voice message with no words the phone could make out
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t make out the words'**
  String get voiceCouldNotTranscribe;

  /// under a voice message that holds no speech, after its transcription ran
  ///
  /// In en, this message translates to:
  /// **'No speech in this message'**
  String get voiceNoSpeech;

  /// under a voice message whose transcription could not start or stopped, because the phone is short of free memory; Try again follows
  ///
  /// In en, this message translates to:
  /// **'Not enough free memory right now'**
  String get voiceTxNoMemory;

  /// what a screen reader says before the words of a voice message
  ///
  /// In en, this message translates to:
  /// **'Transcription'**
  String get voiceTranscriptLabel;

  /// the settings row and page for voice message transcripts
  ///
  /// In en, this message translates to:
  /// **'Voice transcription'**
  String get voiceSettingsTitle;

  /// the switch that offers transcripts under voice messages
  ///
  /// In en, this message translates to:
  /// **'Transcribe voice messages'**
  String get voiceOnRow;

  /// under the switch: where it shows
  ///
  /// In en, this message translates to:
  /// **'Offered under every voice message'**
  String get voiceOnHint;

  /// under the switch: what turning it off does
  ///
  /// In en, this message translates to:
  /// **'Turning this off deletes saved transcripts.'**
  String get voiceOffDeletes;

  /// the one download that turns speech into words
  ///
  /// In en, this message translates to:
  /// **'Speech model'**
  String get voiceModelTitle;

  /// the download sheet: one model for every language, its size
  ///
  /// In en, this message translates to:
  /// **'One download of about {size}, for every language.'**
  String voiceModelLine(Object size);

  /// the download sheet and settings: where the model comes from and stays
  ///
  /// In en, this message translates to:
  /// **'Downloaded over Tor and kept on this phone. Your voice messages never leave it.'**
  String get voiceModelPrivacy;

  /// voiceModelPrivacy as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Downloaded over Tor and kept on this computer. Your voice messages never leave it.'**
  String get voiceModelPrivacyDesk;

  /// the model download could not start: tor is not up
  ///
  /// In en, this message translates to:
  /// **'Tor isn\'t connected yet. The model downloads over Tor only, so try again once it is.'**
  String get voiceModelFailNoTor;

  /// asks before the speech model is taken off
  ///
  /// In en, this message translates to:
  /// **'Remove the speech model?'**
  String get voiceModelRemoveTitle;

  /// what removing the speech model keeps
  ///
  /// In en, this message translates to:
  /// **'Transcripts already made stay. New ones need the model again.'**
  String get voiceModelRemoveLine;

  /// settings: where transcripts are kept and when they go
  ///
  /// In en, this message translates to:
  /// **'Transcripts are kept with their chat, encrypted on this phone, and deleted with it.'**
  String get voiceKeptNote;

  /// voiceKeptNote as a computer shows it (linux and windows)
  ///
  /// In en, this message translates to:
  /// **'Transcripts are kept with their chat, encrypted on this computer, and deleted with it.'**
  String get voiceKeptNoteDesk;

  /// closes the model download sheet without downloading
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get voiceNotNow;

  /// devices_ask_app.dart: said when a linked computer asks its phone for something before it is confirmed as linked
  ///
  /// In en, this message translates to:
  /// **'Sending waits until this computer is confirmed as linked.'**
  String get linkCheckWaitLine;

  /// screens/unlinked_screen.dart: the title once a linked device unlinked and erased itself
  ///
  /// In en, this message translates to:
  /// **'This device is unlinked'**
  String get unlinkedTitle;

  /// screens/unlinked_screen.dart: why: the phone removed this device
  ///
  /// In en, this message translates to:
  /// **'Your phone removed it from your account, so Kryfo erased everything it kept here.'**
  String get unlinkedRemovedLine;

  /// screens/unlinked_screen.dart: why: not opened for 30 days
  ///
  /// In en, this message translates to:
  /// **'It wasn\'t opened for 30 days, so Kryfo erased everything it kept here.'**
  String get unlinkedUnusedLine;

  /// screens/unlinked_screen.dart: why: no word from the phone for 30 days of this device's time online (cut off by a restore, or removed while it was away)
  ///
  /// In en, this message translates to:
  /// **'It heard nothing from your phone for 30 days, so Kryfo erased everything it kept here.'**
  String get unlinkedSilentLine;

  /// screens/unlinked_screen.dart: why: the device clock was set back
  ///
  /// In en, this message translates to:
  /// **'Its clock was set back, so Kryfo erased everything it kept here to keep your chats safe.'**
  String get unlinkedClockLine;

  /// screens/unlinked_screen.dart: why: the lock state did not read
  ///
  /// In en, this message translates to:
  /// **'Kryfo couldn\'t tell when it was last opened, so it erased everything it kept here to keep your chats safe.'**
  String get unlinkedBrokenLine;

  /// screens/unlinked_screen.dart: why: the person unlinked it on this device
  ///
  /// In en, this message translates to:
  /// **'You unlinked it, so Kryfo erased everything it kept here.'**
  String get unlinkedSelfLine;

  /// screens/unlinked_screen.dart: the chats stay on the phone, and how to use Kryfo here again
  ///
  /// In en, this message translates to:
  /// **'Your phone keeps your chats. To use Kryfo here again, link this device to your phone.'**
  String get unlinkedAgainLine;

  /// screens/unlinked_screen.dart: the button that closes the app
  ///
  /// In en, this message translates to:
  /// **'Close Kryfo'**
  String get unlinkedClose;

  /// screens/linked_devices_screen.dart: the row on a linked device that unlinks it and erases it
  ///
  /// In en, this message translates to:
  /// **'Unlink this device'**
  String get devicesLeave;

  /// screens/linked_devices_screen.dart: the confirm before a linked device unlinks itself
  ///
  /// In en, this message translates to:
  /// **'Unlink this device?'**
  String get devicesLeaveTitle;

  /// screens/linked_devices_screen.dart: what unlinking this device does
  ///
  /// In en, this message translates to:
  /// **'Kryfo tells your phone and erases everything it keeps here. Your phone keeps your chats.'**
  String get devicesLeaveLine;

  /// screens/linked_devices_screen.dart: the confirm button
  ///
  /// In en, this message translates to:
  /// **'Unlink and erase'**
  String get devicesLeaveYes;

  /// screens/home_screen.dart: the card title when one device was removed
  ///
  /// In en, this message translates to:
  /// **'Device removed'**
  String get devicesGoneNotice;

  /// screens/home_screen.dart: the card line: the device and the day it was removed
  ///
  /// In en, this message translates to:
  /// **'{name} was removed from your account on {date}.'**
  String devicesGoneRemovedLine(Object name, Object date);

  /// screens/home_screen.dart: the card line: the device was not used for 30 days and was removed on that day
  ///
  /// In en, this message translates to:
  /// **'{name} wasn\'t used for 30 days, so it was removed from your account on {date}.'**
  String devicesGoneUnusedLine(Object name, Object date);

  /// screens/home_screen.dart: the card line: the device unlinked itself on that day
  ///
  /// In en, this message translates to:
  /// **'{name} unlinked itself on {date} and erased what it kept.'**
  String devicesGoneItselfLine(Object name, Object date);

  /// screens/home_screen.dart: the card title when devices came and went
  ///
  /// In en, this message translates to:
  /// **'Your devices changed'**
  String get devicesChangedNotice;

  /// screens/home_screen.dart: the card line when devices came and went
  ///
  /// In en, this message translates to:
  /// **'Open Linked devices to see what changed.'**
  String get devicesChangedLine;

  /// screens/home_screen.dart: the card title: another copy of the phone linked a device
  ///
  /// In en, this message translates to:
  /// **'Device linked elsewhere'**
  String get devicesUnknownNotice;

  /// screens/home_screen.dart: the card line: another copy of the phone linked a device, and this phone took it off the list
  ///
  /// In en, this message translates to:
  /// **'Another copy of Kryfo linked a device to your account. This phone took it off your list.'**
  String get devicesUnknownLine;

  /// a computer: the round button at an album's side that goes back one photo or video
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get albumPrevious;

  /// a computer: the round button at an album's side that goes on one photo or video
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get albumNext;

  /// a computer: notesHoldHint with a right click in place of the hold
  ///
  /// In en, this message translates to:
  /// **'Right-click a note to copy or delete it.'**
  String get notesHoldHintDesk;

  /// a computer: pinsNothingPinnedHereYet with a right click in place of the hold
  ///
  /// In en, this message translates to:
  /// **'Nothing pinned here yet. Right-click a message and choose Pin, and it waits here for everyone in the chat.'**
  String get pinsNothingPinnedHereYetDesk;

  /// a computer: the attach menu's photo row, which opens the file picker for pictures
  ///
  /// In en, this message translates to:
  /// **'Pictures'**
  String get chatGalleryDesk;

  /// a computer: the group attach menu's photo row, which opens the file picker for pictures
  ///
  /// In en, this message translates to:
  /// **'Pictures'**
  String get groupChatGalleryDesk;

  /// a computer: the photo sheet's row that opens the file picker for a picture
  ///
  /// In en, this message translates to:
  /// **'Choose a picture file'**
  String get photoChooseDesk;

  /// a computer: the wallpaper row that opens the file picker for a picture
  ///
  /// In en, this message translates to:
  /// **'From a picture file'**
  String get wallpaperFromYourPhotosDesk;

  /// a computer: the notifications page's section with the sound switch
  ///
  /// In en, this message translates to:
  /// **'Sound'**
  String get notificationsSoundAndVibrationDesk;

  /// a computer: the notifications page row that picks the sound, and its sheet title
  ///
  /// In en, this message translates to:
  /// **'Notification sound'**
  String get notificationsDeskSound;

  /// a computer: kryfo's own sound plays with each notification, the toast stays silent
  ///
  /// In en, this message translates to:
  /// **'Kryfo sounds'**
  String get notificationsDeskSoundKryfo;

  /// a computer: the system's own notification sound
  ///
  /// In en, this message translates to:
  /// **'System sound'**
  String get notificationsDeskSoundSystem;

  /// a computer: the line under the sound switch
  ///
  /// In en, this message translates to:
  /// **'With each notification on this computer'**
  String get notificationsPlaySoundHint;

  /// screens/bridges_screen.dart: the share button on a saved bridge line, for screen readers
  ///
  /// In en, this message translates to:
  /// **'Share bridge {n}'**
  String bridgesShareBridgeN(String n);

  /// screens/bridge_share_sheet.dart: the title of the sheet with one bridge as a qr code
  ///
  /// In en, this message translates to:
  /// **'Share this bridge'**
  String get bridgesShareThisBridge;

  /// screens/bridge_share_sheet.dart: the line under the code: share in private, since public bridges get blocked
  ///
  /// In en, this message translates to:
  /// **'Share it privately, with people you trust. A bridge kept off public pages keeps working for longer.'**
  String get bridgesShareItPrivately;

  /// screens/bridge_share_sheet.dart: the button that copies the bridge line
  ///
  /// In en, this message translates to:
  /// **'Copy bridge'**
  String get bridgesCopyBridge;

  /// screens/bridge_share_sheet.dart: the toast after the copy
  ///
  /// In en, this message translates to:
  /// **'Bridge copied'**
  String get bridgesBridgeCopied;

  /// screens/bridge_share_sheet.dart: the title of the chat picker the bridge goes to
  ///
  /// In en, this message translates to:
  /// **'Send the bridge to'**
  String get bridgesSendBridgeTo;

  /// screens/home_screen.dart, app/shell.dart: on a linked device, where adding a contact would be; people are added on the phone
  ///
  /// In en, this message translates to:
  /// **'Add people on your phone. They show up here too.'**
  String get linkedAddOnPhone;

  /// screens/home_screen.dart: on a linked device, a tap on Room or + New over the groups; groups and rooms are made on the phone
  ///
  /// In en, this message translates to:
  /// **'Create groups on your phone. They show up here too.'**
  String get linkedGroupOnPhone;

  /// widgets/kryfo_link_text.dart: on a linked device, an invite or room link opened there; such links are the phone's
  ///
  /// In en, this message translates to:
  /// **'Open this link on your phone.'**
  String get linkedLinkOnPhone;

  /// group_info_screen.dart and the group menu: on a linked device, where a group's rename, add, remove, end, leave and screenshot switch would be; they are the phone's
  ///
  /// In en, this message translates to:
  /// **'Do this on your phone.'**
  String get linkedDoOnPhone;

  /// app/devices_ask_app.dart: on a linked computer, a toast after the person pasted a link or typed an @name to add someone. the computer handed it to its phone, which adds them; the contact shows on the computer once the phone has
  ///
  /// In en, this message translates to:
  /// **'Sent to your phone. They show up here once it adds them.'**
  String get linkedAskSent;

  /// app/devices_ask_app.dart: on a linked computer, a toast once its phone added the person it was asked to add. name is their three words
  ///
  /// In en, this message translates to:
  /// **'{name} is in your contacts now.'**
  String linkedAskAdded(String name);

  /// app/devices_ask_app.dart: on a linked computer, after New group: the ask went to the phone, which makes the group
  ///
  /// In en, this message translates to:
  /// **'Sent to your phone. The group shows up here once your phone makes it.'**
  String get linkedGroupAskSent;

  /// app/devices_ask_app.dart: on a linked computer, after a rename or an add in a group: the ask went to the phone, which makes the change
  ///
  /// In en, this message translates to:
  /// **'Sent to your phone. The change shows up here once your phone makes it.'**
  String get linkedChangeAskSent;

  /// app/devices_ask_app.dart: on a linked computer, a toast once its phone made the group it was asked to make. name is the group's name
  ///
  /// In en, this message translates to:
  /// **'{name} is in your groups now.'**
  String linkedGroupMade(String name);

  /// screens/group_info_screen.dart: on a linked computer whose phone renames and adds for it, the line under the members: removing someone is done on the phone
  ///
  /// In en, this message translates to:
  /// **'Remove people on your phone.'**
  String get linkedRemoveOnPhone;

  /// app/devices_ask_app.dart: on the phone, the line in a group and its notification when a linked computer had the phone make the group
  ///
  /// In en, this message translates to:
  /// **'Made from your computer.'**
  String get groupMadeFromComputer;

  /// app/devices_ask_app.dart: as groupMadeFromComputer, when the computer has a name the person gave it. name is that name
  ///
  /// In en, this message translates to:
  /// **'Made from {name}.'**
  String groupMadeFromNamed(String name);

  /// screens/tip_screen.dart: the play build support tab title and the section on me
  ///
  /// In en, this message translates to:
  /// **'Support Kryfo'**
  String get tipsTitle;

  /// screens/tip_screen.dart: the headline, the words between * are amber
  ///
  /// In en, this message translates to:
  /// **'Keep Kryfo *free for everyone*'**
  String get tipsHeadline;

  /// screens/tip_screen.dart: under the headline
  ///
  /// In en, this message translates to:
  /// **'No ads, no investors, no accounts. A tip helps pay for the servers and the work on Kryfo.'**
  String get tipsLine;

  /// screens/tip_screen.dart: the button that opens google play payment sheet
  ///
  /// In en, this message translates to:
  /// **'Leave a tip'**
  String get tipsLeave;

  /// screens/tip_screen.dart: on an amount already bought on this google account
  ///
  /// In en, this message translates to:
  /// **'Yours'**
  String get tipsYours;

  /// screens/tip_screen.dart: screen reader words while prices load
  ///
  /// In en, this message translates to:
  /// **'Asking Google Play for the prices'**
  String get tipsAsking;

  /// screens/tip_screen.dart: what a tip gives
  ///
  /// In en, this message translates to:
  /// **'A tip gives you a supporter badge and nothing else. Everything in Kryfo stays free for everyone, with or without one.'**
  String get tipsBadgeOnly;

  /// screens/tip_screen.dart: who handles the payment
  ///
  /// In en, this message translates to:
  /// **'Payment goes through Google Play. We never see your card details or your name.'**
  String get tipsThroughPlay;

  /// screens/tip_screen.dart: where the badge lives. Me is the tab name
  ///
  /// In en, this message translates to:
  /// **'The badge lives on this phone. In Me you choose whether it shows and whether your contacts see it.'**
  String get tipsBadgeStays;

  /// screens/tip_screen.dart: the restore row
  ///
  /// In en, this message translates to:
  /// **'Restore my badge'**
  String get tipsRestore;

  /// screens/tip_screen.dart: under the restore row
  ///
  /// In en, this message translates to:
  /// **'Tipped before? Your badge comes back on any phone signed in to the same Google account.'**
  String get tipsRestoreLine;

  /// screens/tip_screen.dart: toast after a restore. tier is the supporter tier
  ///
  /// In en, this message translates to:
  /// **'{tier, select, supporter{Your supporter badge is back} patron{Your patron badge is back} guardian{Your guardian badge is back} other{Your supporter badge is back}}'**
  String tipsRestored(String tier);

  /// screens/tip_screen.dart: toast when the google account bought nothing
  ///
  /// In en, this message translates to:
  /// **'No tip on this Google account yet'**
  String get tipsNothingToRestore;

  /// screens/tip_screen.dart: when google play billing is not there
  ///
  /// In en, this message translates to:
  /// **'Tips go through Google Play. They show here once Google Play works on this phone.'**
  String get tipsUnavailable;

  /// screens/tip_screen.dart: when no product is set up yet
  ///
  /// In en, this message translates to:
  /// **'Tips open here soon.'**
  String get tipsSoon;

  /// screens/tip_screen.dart: a payment google play still holds
  ///
  /// In en, this message translates to:
  /// **'Google Play is still finishing your payment. Your badge comes as soon as it goes through.'**
  String get tipsPending;

  /// screens/tip_screen.dart: toast when the payment did not finish
  ///
  /// In en, this message translates to:
  /// **'Google Play did not finish the payment. Try again in a moment.'**
  String get tipsFailed;

  /// screens/tip_screen.dart: the thank you title
  ///
  /// In en, this message translates to:
  /// **'Thank you'**
  String get tipsThanks;

  /// screens/tip_screen.dart: under the thank you. tier is the supporter tier
  ///
  /// In en, this message translates to:
  /// **'{tier, select, supporter{You now have the supporter badge. It unlocks nothing else: everything in Kryfo stays free for everyone.} patron{You now have the patron badge. It unlocks nothing else: everything in Kryfo stays free for everyone.} guardian{You now have the guardian badge. It unlocks nothing else: everything in Kryfo stays free for everyone.} other{You now have the supporter badge. It unlocks nothing else: everything in Kryfo stays free for everyone.}}'**
  String tipsGranted(String tier);

  /// screens/tip_screen.dart: under the thank you when a higher badge stays. tier is the higher tier
  ///
  /// In en, this message translates to:
  /// **'{tier, select, supporter{Thank you for the tip. You keep your supporter badge, the higher one.} patron{Thank you for the tip. You keep your patron badge, the higher one.} guardian{Thank you for the tip. You keep your guardian badge, the higher one.} other{Thank you for the tip. You keep your supporter badge, the higher one.}}'**
  String tipsKept(String tier);

  /// screens/profile_screen.dart: the card on me in the play build
  ///
  /// In en, this message translates to:
  /// **'Leave a tip to keep Kryfo independent'**
  String get tipsProfileCard;

  /// screens/chat_screen.dart: the quiet line where a contact's verified device list added a device. no device names, calm
  ///
  /// In en, this message translates to:
  /// **'{name} linked a new device'**
  String chatDeviceLinked(Object name);

  /// screens/chat_screen.dart: the quiet line where a contact's verified device list dropped a device. no device names, calm
  ///
  /// In en, this message translates to:
  /// **'{name} removed a device'**
  String chatDeviceRemoved(Object name);

  /// screens/chat_screen.dart: the quiet line where a contact's device list could not be checked (two lists at one version, or a key another holds). calm, never claims an attack
  ///
  /// In en, this message translates to:
  /// **'{name}\'s device list could not be checked'**
  String chatDeviceListUnchecked(Object name);

  /// notes to self on a computer: the line on the wash while files are dragged over it
  ///
  /// In en, this message translates to:
  /// **'Drop here to keep it'**
  String get notesDropToKeep;

  /// note to self's empty page when it reaches the person's other devices
  ///
  /// In en, this message translates to:
  /// **'Keep words, photos and files here. They show on all your devices.'**
  String get notesKeepAnything;

  /// the confirm line for deleting one note that reaches the person's other devices
  ///
  /// In en, this message translates to:
  /// **'It goes from all your devices, for good.'**
  String get notesGoneEverywhere;

  /// the confirm line for deleting every note from the phone, which reaches the person's other devices
  ///
  /// In en, this message translates to:
  /// **'Every note goes from all your devices, for good.'**
  String get notesDeleteAllEverywhere;

  /// the confirm line for deleting every note on a linked device: only that device's notes go
  ///
  /// In en, this message translates to:
  /// **'Every note goes from this device only. Your phone keeps them.'**
  String get notesDeleteAllHereOnly;

  /// the label of the button that adds a photo or a file to note to self
  ///
  /// In en, this message translates to:
  /// **'Add a photo or a file'**
  String get notesAddItem;

  /// a voice note that could not be kept in note to self
  ///
  /// In en, this message translates to:
  /// **'Your voice note was not kept'**
  String get notesVoiceNotKept;

  /// app/links.dart, handleHaloUriAdded: the handle's registry card comes from a phone on Kryfo 0.5 or older, which 0.6 cannot start a chat with; nothing is added
  ///
  /// In en, this message translates to:
  /// **'They use an older Kryfo. Ask them to update, then add them.'**
  String get handleOlderKryfo;

  /// screens/group_chat_screen.dart: a line in a group with one member on an older Kryfo whom no session of this phone reaches and none can form with
  ///
  /// In en, this message translates to:
  /// **'{name} uses an older Kryfo. They\'ll need to update to get messages here.'**
  String groupMemberNeedsUpdate(Object name);

  /// screens/group_chat_screen.dart: as groupMemberNeedsUpdate, with more than one such member
  ///
  /// In en, this message translates to:
  /// **'Some members use an older Kryfo. They\'ll need to update to get messages here.'**
  String get groupMembersNeedUpdate;

  /// screens/onboarding_screen.dart: f-droid, the third line on the always on card: why its notification stays
  ///
  /// In en, this message translates to:
  /// **'Android needs one silent notification that stays, so messages arrive when Kryfo is closed.'**
  String get onboardingAlwaysOnNotice;

  /// desktop tools (tools/desk_tools.dart)
  ///
  /// In en, this message translates to:
  /// **'Send to a chat'**
  String get toolsSendToAChat;

  /// desktop tools (tools/desk_tools.dart)
  ///
  /// In en, this message translates to:
  /// **'One file at a time'**
  String get toolsOneFileAtATime;

  /// desktop tools (tools/desk_tools.dart)
  ///
  /// In en, this message translates to:
  /// **'Lock this file'**
  String get toolsLockThisFile;

  /// desktop tools (tools/desk_tools.dart)
  ///
  /// In en, this message translates to:
  /// **'Kryfo can lock it with a password, so only someone who knows it can open it.'**
  String get toolsLockThisFileLine;

  /// desktop tools (tools/desk_tools.dart)
  ///
  /// In en, this message translates to:
  /// **'Drop a file here to open it in a tool'**
  String get toolsDropHere;

  /// desktop tools (tools/desk_tools.dart)
  ///
  /// In en, this message translates to:
  /// **'Copy picture'**
  String get toolsCopyPicture;

  /// desktop tools (tools/desk_tools.dart)
  ///
  /// In en, this message translates to:
  /// **'Picture copied'**
  String get toolsPictureCopied;

  /// desktop tools (tools/desk_tools.dart)
  ///
  /// In en, this message translates to:
  /// **'Could not copy the picture'**
  String get toolsCouldNotCopy;

  /// desktop tools (tools/desk_tools.dart)
  ///
  /// In en, this message translates to:
  /// **'This picture can\'t be cleaned here yet'**
  String get cleanNotYetHere;

  /// desktop tools (tools/desk_tools.dart)
  ///
  /// In en, this message translates to:
  /// **'A coming update cleans pictures like this one on a computer. Your picture is just as it was.'**
  String get cleanNotYetHereLine;

  /// desktop settings, link to a phone (screens/desk_link_screen.dart)
  ///
  /// In en, this message translates to:
  /// **'Use the Kryfo on your phone here'**
  String get deskLinkRowHint;

  /// desktop settings, link to a phone (screens/desk_link_screen.dart)
  ///
  /// In en, this message translates to:
  /// **'Use your phone\'s Kryfo here'**
  String get deskLinkHead;

  /// desktop settings, link to a phone (screens/desk_link_screen.dart)
  ///
  /// In en, this message translates to:
  /// **'This computer then shows the chats and contacts on your phone and sends as you.'**
  String get deskLinkLine;

  /// desktop settings, link to a phone (screens/desk_link_screen.dart)
  ///
  /// In en, this message translates to:
  /// **'First, this computer is erased'**
  String get deskLinkGoesTitle;

  /// desktop settings, link to a phone (screens/desk_link_screen.dart)
  ///
  /// In en, this message translates to:
  /// **'Its own identity, its chats and its contacts on this computer are removed. Hidden chats, the decoy and Note to self go too. Files you saved to your own folders stay.'**
  String get deskLinkGoesLine;

  /// desktop settings, link to a phone (screens/desk_link_screen.dart)
  ///
  /// In en, this message translates to:
  /// **'Back up first'**
  String get deskLinkBackupRow;

  /// desktop settings, link to a phone (screens/desk_link_screen.dart)
  ///
  /// In en, this message translates to:
  /// **'Keeps this computer\'s chats in a file, under a passphrase of 12 characters or more'**
  String get deskLinkBackupHint;

  /// desktop settings, link to a phone (screens/desk_link_screen.dart)
  ///
  /// In en, this message translates to:
  /// **'This computer\'s identity and chats are erased. Then Kryfo opens again with the code to scan.'**
  String get deskLinkConfirmLine;

  /// desktop settings, link to a phone (screens/desk_link_screen.dart)
  ///
  /// In en, this message translates to:
  /// **'Erase and link'**
  String get deskLinkConfirmYes;

  /// desktop settings, link to a phone: the button that starts the erase (screens/desk_link_screen.dart)
  ///
  /// In en, this message translates to:
  /// **'Replace this computer\'s identity'**
  String get deskLinkReplace;

  /// desktop settings, link to a phone (screens/desk_link_screen.dart)
  ///
  /// In en, this message translates to:
  /// **'Erasing this computer'**
  String get deskLinkErasing;

  /// desktop settings, link to a phone (screens/desk_link_screen.dart)
  ///
  /// In en, this message translates to:
  /// **'Kryfo opens again in a moment with the code to scan.'**
  String get deskLinkErasingLine;

  /// desktop settings, link to a phone (screens/desk_link_screen.dart)
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t start the link. Try again later.'**
  String get deskLinkNotStarted;

  /// desktop settings, linked devices rows (screens/settings_screen.dart)
  ///
  /// In en, this message translates to:
  /// **'Linked to your phone'**
  String get settingsLinkedToYourPhone;

  /// desktop settings, linked devices rows (screens/settings_screen.dart)
  ///
  /// In en, this message translates to:
  /// **'Backups and invites stay on the phone'**
  String get settingsLinkedPhoneHint;

  /// desktop settings, linked devices rows (screens/settings_screen.dart)
  ///
  /// In en, this message translates to:
  /// **'Unlink this computer'**
  String get settingsUnlinkComputer;

  /// desktop settings, linked devices rows (screens/settings_screen.dart)
  ///
  /// In en, this message translates to:
  /// **'Unlink this computer?'**
  String get settingsUnlinkComputerTitle;

  /// desktop settings, linked devices rows (screens/settings_screen.dart)
  ///
  /// In en, this message translates to:
  /// **'The chats on this computer are removed. Your phone keeps everything.'**
  String get settingsUnlinkComputerLine;

  /// meta/meta_reader.dart
  ///
  /// In en, this message translates to:
  /// **'colour profile name'**
  String get metaReaderColourProfileName;

  /// photo cleaner result, under the removed list (screens/clean_screen.dart)
  ///
  /// In en, this message translates to:
  /// **'Marks hidden in the pixels themselves, like the watermarks image generators hide there, and anything you can see in the picture stay as they are.'**
  String get cleanPixelMarksStay;

  /// the line under a message whose language needs packs not on the phone: its language and what the packs it needs take on the wire
  ///
  /// In en, this message translates to:
  /// **'Download {language} ({size})?'**
  String translateOfferDownload(Object language, Object size);

  /// the line under a message while the packs it needs come in
  ///
  /// In en, this message translates to:
  /// **'Downloading {language}…'**
  String translateLineDownloading(Object language);

  /// the line under a message while its packs wait for wi-fi (wi-fi only is on)
  ///
  /// In en, this message translates to:
  /// **'Waiting for Wi-Fi to download {language}'**
  String translateLineWaitsWifi(Object language);

  /// the quiet line under a message in a language kryfo can tell but has no translation pack for yet. no tap
  ///
  /// In en, this message translates to:
  /// **'Message translation not available yet for {language}'**
  String translateLineNotYet(Object language);

  /// a download asked for off wi-fi, with wi-fi only on: it goes on by itself
  ///
  /// In en, this message translates to:
  /// **'Waiting for Wi-Fi. The download starts by itself once this phone is on Wi-Fi.'**
  String get translateWaitsWifi;

  /// translateWaitsWifi on a computer
  ///
  /// In en, this message translates to:
  /// **'Waiting for Wi-Fi. The download starts by itself once this computer is on Wi-Fi.'**
  String get translateWaitsWifiDesk;

  /// a language row while its download waits for wi-fi
  ///
  /// In en, this message translates to:
  /// **'Waiting for Wi-Fi'**
  String get translateWaitsWifiShort;

  /// a pack download line while it waits for Tor to connect
  ///
  /// In en, this message translates to:
  /// **'Waiting for Tor'**
  String get translateWaitingTor;

  /// a pack download line when no bytes came for a minute; it keeps trying by itself
  ///
  /// In en, this message translates to:
  /// **'Nothing came in for a minute. Still trying.'**
  String get translateStalled;

  /// the pack sheet when a message needs two languages packs (through english): both names and their total size
  ///
  /// In en, this message translates to:
  /// **'Messages are translated on this phone and never leave it. That needs the {language} and {other} language packs, about {size} together, downloaded once over Tor.'**
  String translatePackLineTwo(Object language, Object other, Object size);

  /// translatePackLineTwo on a computer
  ///
  /// In en, this message translates to:
  /// **'Messages are translated on this computer and never leave it. That needs the {language} and {other} language packs, about {size} together, downloaded once over Tor.'**
  String translatePackLineTwoDesk(Object language, Object other, Object size);

  /// translatePackLineTwo on Fast, where the packs come straight from our server
  ///
  /// In en, this message translates to:
  /// **'Messages are translated on this phone and never leave it. That needs the {language} and {other} language packs, about {size} together, downloaded once from our server.'**
  String translatePackLineTwoFast(Object language, Object other, Object size);

  /// translatePackLineTwoFast on a computer
  ///
  /// In en, this message translates to:
  /// **'Messages are translated on this computer and never leave it. That needs the {language} and {other} language packs, about {size} together, downloaded once from our server.'**
  String translatePackLineTwoFastDesk(Object language, Object other, Object size);

  /// under the languages row on the translation page
  ///
  /// In en, this message translates to:
  /// **'Each one downloads once, then translates on this phone'**
  String get translateLanguagesHint;

  /// translateLanguagesHint on a computer
  ///
  /// In en, this message translates to:
  /// **'Each one downloads once, then translates on this computer'**
  String get translateLanguagesHintDesk;

  /// languages screen: the section with the app language and the ones the person reads
  ///
  /// In en, this message translates to:
  /// **'Suggested'**
  String get translateSuggested;

  /// languages screen: the section with every other language
  ///
  /// In en, this message translates to:
  /// **'More languages'**
  String get translateMoreLanguages;

  /// languages screen: a language that translates both ways with english
  ///
  /// In en, this message translates to:
  /// **'To and from English'**
  String get translateWaysBoth;

  /// languages screen: a language whose models go only into english
  ///
  /// In en, this message translates to:
  /// **'Translates into English only'**
  String get translateWaysInto;

  /// languages screen: a language whose models go only out of english
  ///
  /// In en, this message translates to:
  /// **'Translates from English only'**
  String get translateWaysFrom;

  /// languages screen: the button that downloads a language
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get translateGet;

  /// languages screen: the button that takes a language off the phone
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get translateRemove;

  /// confirm sheet title before removing a language
  ///
  /// In en, this message translates to:
  /// **'Remove {language}?'**
  String translateRemoveTitle(Object language);

  /// confirm sheet line before removing a language: the space it frees
  ///
  /// In en, this message translates to:
  /// **'This frees {size}. Translations saved with it are deleted too. You can download it again any time.'**
  String translateRemoveLine(Object size);

  /// languages screen: the button that goes on with a paused download
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get translateResumeShort;

  /// languages screen: a mark on the app language
  ///
  /// In en, this message translates to:
  /// **'App language'**
  String get translateTagApp;

  /// languages screen: a mark on a language the person reads
  ///
  /// In en, this message translates to:
  /// **'You read it'**
  String get translateTagRead;

  /// screens/chat_screen.dart: on a computer linked to the developer's phone, in place of the composer in a chat from his inbox (people who wrote through the developer chat), while his phone does not take answers from the computer
  ///
  /// In en, this message translates to:
  /// **'Answer this chat from your phone.'**
  String get chatInboxAnswerFromPhone;

  /// screens/chat_screen.dart: on a computer linked to the developer's phone, above the composer in a chat from his inbox, while an answer written there waits for his phone to send it
  ///
  /// In en, this message translates to:
  /// **'Sends when your phone is online.'**
  String get chatInboxSendsWhenPhoneOnline;

  /// screens/chat_screen.dart: on a computer linked to the developer's phone, a short toast when the attach, camera, voice or sticker button is tapped in a chat from his inbox: only text goes from the computer there
  ///
  /// In en, this message translates to:
  /// **'Send files from your phone.'**
  String get chatInboxFilesFromPhone;

  /// screens/home_screen.dart link notice card title on the developer's phone: one of his linked computers handed the phone more answers for his inbox in an hour than the phone sends
  ///
  /// In en, this message translates to:
  /// **'Check your computer'**
  String get devicesManyAnswersNotice;

  /// the line under devicesManyAnswersNotice. {name}: the computer's name; {count}: how many answers an hour the phone sends from one computer (120)
  ///
  /// In en, this message translates to:
  /// **'{name} tried to send more than {count} answers in an hour. If that wasn\'t you, remove it.'**
  String devicesManyAnswersLine(String name, String count);

  /// the line under devicesManyAnswersNotice when a linked computer deleted more of the person's messages on the phone in an hour than the phone takes. {name}: the computer's name; {count}: how many deletes an hour the phone takes from one computer (500)
  ///
  /// In en, this message translates to:
  /// **'{name} tried to delete more than {count} of your messages in an hour. If that wasn\'t you, remove it.'**
  String devicesManyDeletesLine(String name, String count);

  /// file menu, first row: opens the file in Kryfo's own viewer
  ///
  /// In en, this message translates to:
  /// **'View in Kryfo'**
  String get fileViewInKryfo;

  /// file menu and viewers: hands the file to another app
  ///
  /// In en, this message translates to:
  /// **'Open with…'**
  String get fileOpenWith;

  /// under Open with…: what handing the file out means
  ///
  /// In en, this message translates to:
  /// **'The other app can see this file. Kryfo keeps it encrypted until then.'**
  String get fileOpenWithNote;

  /// under Open with…, the line after fileOpenWithNote: the app the file goes to keeps its own copy
  ///
  /// In en, this message translates to:
  /// **'The other app keeps a copy.'**
  String get fileOtherAppKeepsCopy;

  /// file viewer head: who sent the file
  ///
  /// In en, this message translates to:
  /// **'From {name}'**
  String fileFrom(String name);

  /// text viewer head: how many lines the file has. n is count written in the language's digits
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{{n} line} other{{n} lines}}'**
  String fileLines(int count, String n);

  /// text viewer: the file's bytes are not words
  ///
  /// In en, this message translates to:
  /// **'This file isn\'t text. You can save it or open it with another app.'**
  String get fileNotWords;

  /// text viewer, at the end of a long file
  ///
  /// In en, this message translates to:
  /// **'This shows the first {size}. Save the file to read all of it.'**
  String fileShowsFirst(String size);

  /// pdf bubble and viewer: how many pages. n is count written in the language's digits
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{{n} page} other{{n} pages}}'**
  String filePages(int count, String n);

  /// pdf viewer pill: the page in view of all pages, numbers already in the language's digits
  ///
  /// In en, this message translates to:
  /// **'{page} / {total}'**
  String filePageOf(String page, String total);

  /// pdf viewer: a page or a small page, for screen readers
  ///
  /// In en, this message translates to:
  /// **'Page {page}'**
  String filePage(String page);

  /// pdf viewer head: opens the search
  ///
  /// In en, this message translates to:
  /// **'Search in file'**
  String get fileSearchIn;

  /// pdf viewer search field hint
  ///
  /// In en, this message translates to:
  /// **'Find words in this PDF'**
  String get fileSearchHint;

  /// computer only, shown once before the first Open with: a plain copy goes to Downloads/Kryfo for the other app
  ///
  /// In en, this message translates to:
  /// **'A copy is saved outside Kryfo.'**
  String get fileCopyOutside;

  /// file card: how many sheets a workbook has, counted from its zip directory. n in the language's digits
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{{n} sheet} other{{n} sheets}}'**
  String fileSheets(int count, String n);

  /// file card: how many slides a deck has, counted from its zip directory. n in the language's digits
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{{n} slide} other{{n} slides}}'**
  String fileSlides(int count, String n);

  /// text and table viewer search field hint
  ///
  /// In en, this message translates to:
  /// **'Find in this file'**
  String get fileFindHint;

  /// table viewer head: how many rows the csv has. n is count in the language's digits
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{{n} row} other{{n} rows}}'**
  String fileTableRows(int count, String n);

  /// table viewer head button: show the csv as a table again
  ///
  /// In en, this message translates to:
  /// **'Show as table'**
  String get fileShowTable;

  /// table viewer head button: show the csv's raw lines
  ///
  /// In en, this message translates to:
  /// **'Show as text'**
  String get fileShowText;

  /// table viewer: title of the sheet that shows one row, n in the language's digits
  ///
  /// In en, this message translates to:
  /// **'Row {n}'**
  String fileTableRow(String n);

  /// table viewer foot: the table stops at n rows
  ///
  /// In en, this message translates to:
  /// **'This shows the first {n} rows. Another app can open all of them.'**
  String fileTableShowsRows(String n);

  /// table viewer foot: the table stops at n columns
  ///
  /// In en, this message translates to:
  /// **'This shows the first {n} columns. Another app can open all of them.'**
  String fileTableShowsColumns(String n);

  /// picture viewer (heic, avif, svg): it cannot be drawn in the app
  ///
  /// In en, this message translates to:
  /// **'Kryfo can\'t draw this picture here. You can save it or open it with another app.'**
  String get filePictureNotHere;

  /// svg viewer: text, masks or effects in the drawing were left out
  ///
  /// In en, this message translates to:
  /// **'Shown in a simple form. Another app can show every detail.'**
  String get fileSvgSimple;

  /// pdf viewer zoom button
  ///
  /// In en, this message translates to:
  /// **'Zoom in'**
  String get fileZoomIn;

  /// pdf viewer zoom button
  ///
  /// In en, this message translates to:
  /// **'Zoom out'**
  String get fileZoomOut;

  /// pdf viewer: the renderer does not open password pdfs
  ///
  /// In en, this message translates to:
  /// **'This PDF has a password. Open it with another app to read it.'**
  String get filePdfLocked;

  /// pdf viewer: the renderer could not open the file
  ///
  /// In en, this message translates to:
  /// **'Kryfo can\'t draw this PDF. You can save it or open it with another app.'**
  String get filePdfUnreadable;

  /// sound file bubble: what a tap does, for screen readers
  ///
  /// In en, this message translates to:
  /// **'Opens the player'**
  String get soundOpenPlayer;

  /// sound player speed button
  ///
  /// In en, this message translates to:
  /// **'Playback speed'**
  String get soundSpeed;

  /// sound player close button
  ///
  /// In en, this message translates to:
  /// **'Close player'**
  String get soundClosePlayer;

  /// sound player head: the sound stays inside the app
  ///
  /// In en, this message translates to:
  /// **'Playing in Kryfo'**
  String get soundPlayingInKryfo;

  /// sound player button
  ///
  /// In en, this message translates to:
  /// **'Back 15 seconds'**
  String get soundBack15;

  /// sound player button
  ///
  /// In en, this message translates to:
  /// **'Forward 15 seconds'**
  String get soundForward15;

  /// sound player button: plays the sound again at its end
  ///
  /// In en, this message translates to:
  /// **'Repeat'**
  String get soundRepeat;

  /// sound player: the sound that plays after this one
  ///
  /// In en, this message translates to:
  /// **'Up next'**
  String get soundUpNext;

  /// sound player up next: a voice note
  ///
  /// In en, this message translates to:
  /// **'Voice message from {name}'**
  String soundVoiceFrom(String name);

  /// sending sheet title, before the chat's name in italics
  ///
  /// In en, this message translates to:
  /// **'Send to'**
  String get sendSheetTo;

  /// sending sheet, under the title: what the camera and the phone wrote into a file is taken out first
  ///
  /// In en, this message translates to:
  /// **'Cleaned before sending'**
  String get sendSheetCleaned;

  /// sending sheet, under the title, in place of sendSheetCleaned while not every chosen file is a kind Kryfo cleans
  ///
  /// In en, this message translates to:
  /// **'Photos and videos are cleaned'**
  String get sendSheetCleanedSome;

  /// sending sheet tab
  ///
  /// In en, this message translates to:
  /// **'Files'**
  String get sendSheetFiles;

  /// sending sheet tab: files that came or went lately in the chats
  ///
  /// In en, this message translates to:
  /// **'Recent'**
  String get sendSheetRecent;

  /// sending sheet, gallery tab: opens the phone's photo picker
  ///
  /// In en, this message translates to:
  /// **'Choose photos and videos'**
  String get sendSheetChoosePhotos;

  /// sending sheet, files tab: opens the phone's file browser
  ///
  /// In en, this message translates to:
  /// **'Browse all files on this phone'**
  String get sendSheetBrowseFiles;

  /// sending sheet, recent tab, empty
  ///
  /// In en, this message translates to:
  /// **'Files you send and get in your chats show up here.'**
  String get sendSheetNoRecent;

  /// sending sheet, for screen readers: the pick's place in the order chosen
  ///
  /// In en, this message translates to:
  /// **'Chosen, number {n}'**
  String sendSheetChosen(String n);

  /// sending sheet switch: photos and videos go as files
  ///
  /// In en, this message translates to:
  /// **'Send as file'**
  String get sendSheetAsFile;

  /// under Send as file
  ///
  /// In en, this message translates to:
  /// **'Original quality, no compression'**
  String get sendSheetAsFileLine;

  /// sending sheet button with how many go. n is count written in the language's digits
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Send {n}} other{Send {n}}}'**
  String sendSheetSend(int count, String n);

  /// shared page title: what a 1:1 chat shared. the name shows in italics
  ///
  /// In en, this message translates to:
  /// **'Shared with {name}'**
  String sharedWith(String name);

  /// shared page title for a group, the group name in italics
  ///
  /// In en, this message translates to:
  /// **'Shared in {name}'**
  String sharedIn(String name);

  /// shared page tab: photos
  ///
  /// In en, this message translates to:
  /// **'Media'**
  String get sharedTabMedia;

  /// shared page tab, and the row on the contact page
  ///
  /// In en, this message translates to:
  /// **'Files'**
  String get sharedTabFiles;

  /// shared page tab: voice messages, and the row on the contact page
  ///
  /// In en, this message translates to:
  /// **'Voice'**
  String get sharedTabVoice;

  /// shared page tab: links sent in messages, and the row on the contact page
  ///
  /// In en, this message translates to:
  /// **'Links'**
  String get sharedTabLinks;

  /// shared page, photos tab, empty
  ///
  /// In en, this message translates to:
  /// **'Photos sent in this chat show up here.'**
  String get sharedNoPhotos;

  /// shared page, files tab, empty
  ///
  /// In en, this message translates to:
  /// **'Files sent in this chat show up here.'**
  String get sharedNoFiles;

  /// shared page, voice tab, empty
  ///
  /// In en, this message translates to:
  /// **'Voice messages sent in this chat show up here.'**
  String get sharedNoVoice;

  /// shared page, links tab, empty
  ///
  /// In en, this message translates to:
  /// **'Links sent in this chat show up here.'**
  String get sharedNoLinks;

  /// shared page, for screen readers: a voice message this phone sent
  ///
  /// In en, this message translates to:
  /// **'Your voice message'**
  String get sharedYourVoice;

  /// shared page, for screen readers: what a tap on a link does
  ///
  /// In en, this message translates to:
  /// **'Opens the link in another app'**
  String get sharedOpensLink;

  /// widgets/media_bubbles.dart: the speed pill on a received voice note, e.g. 1.5x; speed is a number already written in the reader's digits
  ///
  /// In en, this message translates to:
  /// **'{speed}x'**
  String voiceSpeedLabel(String speed);

  /// widgets/media_bubbles.dart: screen reader action on a received voice note that changes how fast it plays; speed is e.g. 1.5x
  ///
  /// In en, this message translates to:
  /// **'Playback speed {speed}'**
  String voiceSpeedA11y(String speed);

  /// widgets/media_bubbles.dart: screen reader, where a voice note would be after seeking, e.g. 0:12 of 0:40
  ///
  /// In en, this message translates to:
  /// **'{at} of {total}'**
  String voiceSeekValue(String at, String total);

  /// widgets/react_taps.dart: screen reader action on a message, the same as a double tap: puts a heart reaction on it, or takes it off
  ///
  /// In en, this message translates to:
  /// **'React with a heart'**
  String get chatReactHeart;

  /// screens/home_screen.dart: chat list, before the words of a message typed in a chat but not sent yet; keep it short, the words follow on the same line
  ///
  /// In en, this message translates to:
  /// **'Draft:'**
  String get homeDraftLabel;

  /// screens/home_screen.dart: what a screen reader says of a chat row's draft, the words typed but not sent yet
  ///
  /// In en, this message translates to:
  /// **'Draft: {text}'**
  String homeDraftA11y(String text);

  /// screens/handle_screen.dart: under 'Already taken' when picking a handle: a similar handle the registry said is free; a tap puts it in the field. keep the @ right before the name
  ///
  /// In en, this message translates to:
  /// **'@{handle} is free, use it'**
  String handleSuggestFree(String handle);

  /// notifications.dart: android notification channel name for message requests, people not added yet
  ///
  /// In en, this message translates to:
  /// **'Message requests'**
  String get notifRequestsChannel;

  /// notifications.dart: android notification channel description for message requests
  ///
  /// In en, this message translates to:
  /// **'First messages from people you have not added yet'**
  String get notifRequestsChannelLine;

  /// screens/notifications_screen.dart: switch: whether a new message request pops up on screen with a sound
  ///
  /// In en, this message translates to:
  /// **'Pop-ups for message requests'**
  String get notifRequestPopups;

  /// screens/notifications_screen.dart: under the request pop-ups switch
  ///
  /// In en, this message translates to:
  /// **'On, a new request pops up with a sound. Off, it waits quietly in your notifications.'**
  String get notifRequestPopupsHint;

  /// home group row: who wrote last and what
  ///
  /// In en, this message translates to:
  /// **'{name}: {preview}'**
  String homeGroupLine(String name, String preview);

  /// in-app banner, screen reader: a tap opens the chat it is about (no name shown)
  ///
  /// In en, this message translates to:
  /// **'Open the chat'**
  String get bannerOpen;

  /// in-app banner, screen reader: a tap opens the chat with this person or group
  ///
  /// In en, this message translates to:
  /// **'Open the chat with {name}'**
  String bannerOpenWith(String name);

  /// in-app banner: several messages from the same chat in a row
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} new message} other{{count} new messages}}'**
  String bannerNewMessages(int count);

  /// held send button: the menu row that sends the message without sound or vibration on the receiver's phone
  ///
  /// In en, this message translates to:
  /// **'Send without sound'**
  String get composerSendSilent;

  /// screen reader hint on the send button: holding it opens more ways to send
  ///
  /// In en, this message translates to:
  /// **'Hold for more options'**
  String get composerSendHoldHint;

  /// home group row of a group that blocks screenshots, once read: says only that the last thing was a message, never whose or what
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get homeGroupShotsLine;

  /// automatic download screen: after the voice line. files never download by themselves
  ///
  /// In en, this message translates to:
  /// **'Files download when you tap them.'**
  String get autoGetFilesWait;

  /// several files in one bubble: button that downloads every file still waiting, with how much is left (e.g. 38.4 MB)
  ///
  /// In en, this message translates to:
  /// **'Get all · {size}'**
  String fileSetGetAll(String size);

  /// several files in one bubble: while they download, how many are here of all (numbers in the language's digits)
  ///
  /// In en, this message translates to:
  /// **'Getting {done} of {total}'**
  String fileSetGetting(String done, String total);

  /// a received file not downloaded yet: the day until which it can still be downloaded (e.g. until 9 Dec)
  ///
  /// In en, this message translates to:
  /// **'until {date}'**
  String fileUntil(String date);

  /// sending sheet tray: how many picks go. n is count in the language's digits
  ///
  /// In en, this message translates to:
  /// **'{count, plural, other{{n} to send}}'**
  String trayToSend(int count, String n);

  /// sending sheet tray: line under the cards
  ///
  /// In en, this message translates to:
  /// **'Hold a file to rename it. Every file is cleaned before sending.'**
  String get trayHint;

  /// sending sheet tray: line under the cards when not every file is a kind Kryfo cleans
  ///
  /// In en, this message translates to:
  /// **'Hold a file to rename it. Photos and videos are cleaned. Other files go as they are.'**
  String get trayHintSome;

  /// sending sheet tray: guess of upload time, under a minute
  ///
  /// In en, this message translates to:
  /// **'Under a minute over Tor'**
  String get trayTimeSoon;

  /// sending sheet tray: honest guess of the upload time in whole minutes (n in the language's digits)
  ///
  /// In en, this message translates to:
  /// **'About {n} min over Tor'**
  String trayTimeMinutes(String n);

  /// sending sheet tray: guess of upload time, under a minute, on the Fast route (settingsFast), where uploads go straight to Kryfo's files server and not over Tor
  ///
  /// In en, this message translates to:
  /// **'Under a minute'**
  String get trayTimeSoonDirect;

  /// sending sheet tray: honest guess of the upload time in whole minutes on the Fast route, where uploads go straight and not over Tor (n in the language's digits)
  ///
  /// In en, this message translates to:
  /// **'About {n} min'**
  String trayTimeMinutesDirect(String n);

  /// widgets/tor_wait_line.dart, link_view.dart: on the Fast route (settingsFast), when something that always goes through Tor (hidden chats, burner rooms, pairing codes) was opened and Tor has not connected after about 25 seconds. calm, short; it keeps trying by itself
  ///
  /// In en, this message translates to:
  /// **'Needs a Tor connection, trying…'**
  String get torNeedsTrying;

  /// sending sheet tray: the most one file may be (e.g. 50 MB)
  ///
  /// In en, this message translates to:
  /// **'up to {size} per file'**
  String trayMost(String size);

  /// screen reader hint on a tray card: holding it renames the file
  ///
  /// In en, this message translates to:
  /// **'Hold to rename'**
  String get trayRenameHint;

  /// sheet title: rename a file before sending (its extension stays)
  ///
  /// In en, this message translates to:
  /// **'Rename file'**
  String get trayRenameTitle;

  /// tray card chip and photo mark: the photo stays blurred until tapped
  ///
  /// In en, this message translates to:
  /// **'Spoiler'**
  String get traySpoiler;

  /// files tab: search field hint
  ///
  /// In en, this message translates to:
  /// **'Search files by name'**
  String get filesSearchHint;

  /// files tab: screen reader label of the cross that clears the search
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get filesClearSearch;

  /// files tab: type filter, every kind
  ///
  /// In en, this message translates to:
  /// **'All types'**
  String get filesAllTypes;

  /// files tab: sheet title for the type filter
  ///
  /// In en, this message translates to:
  /// **'Show files of type'**
  String get filesTypeTitle;

  /// files tab: type filter, pdfs, documents and sheets
  ///
  /// In en, this message translates to:
  /// **'Documents'**
  String get filesTypeDocs;

  /// files tab: type filter, code and plain text
  ///
  /// In en, this message translates to:
  /// **'Code and text'**
  String get filesTypeCode;

  /// files tab: type filter, sound files
  ///
  /// In en, this message translates to:
  /// **'Audio'**
  String get filesTypeAudio;

  /// files tab: type filter, videos
  ///
  /// In en, this message translates to:
  /// **'Videos'**
  String get filesTypeVideo;

  /// files tab: type filter, zip and other archives
  ///
  /// In en, this message translates to:
  /// **'Archives'**
  String get filesTypeArchives;

  /// files tab: type filter, anything else
  ///
  /// In en, this message translates to:
  /// **'Other files'**
  String get filesTypeOther;

  /// files tab in a group: who-sent-it filter, everyone
  ///
  /// In en, this message translates to:
  /// **'From anyone'**
  String get filesFromAnyone;

  /// files tab in a group: the chosen sender filter (From: Jonas)
  ///
  /// In en, this message translates to:
  /// **'From: {name}'**
  String filesFrom(String name);

  /// files tab in a group: sheet title to pick whose files show
  ///
  /// In en, this message translates to:
  /// **'Show files from'**
  String get filesFromTitle;

  /// files tab: a group member this phone has no name for
  ///
  /// In en, this message translates to:
  /// **'A member'**
  String get filesSomeone;

  /// files tab: order, newest first
  ///
  /// In en, this message translates to:
  /// **'Newest'**
  String get filesNewest;

  /// files tab: order, oldest first
  ///
  /// In en, this message translates to:
  /// **'Oldest'**
  String get filesOldest;

  /// files tab: order, biggest first
  ///
  /// In en, this message translates to:
  /// **'Largest'**
  String get filesLargest;

  /// files tab: sheet title for the order
  ///
  /// In en, this message translates to:
  /// **'Order files by'**
  String get filesOrderTitle;

  /// files tab: filter chip, only files already downloaded to this device
  ///
  /// In en, this message translates to:
  /// **'On this phone'**
  String get filesOnPhone;

  /// files tab: heading with how many files match (n in the language's digits)
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{{n} file} other{{n} files}}'**
  String filesCount(int count, String n);

  /// files tab: nothing matches the search or filters
  ///
  /// In en, this message translates to:
  /// **'Try another name or filter.'**
  String get filesNoMatch;

  /// files tab hold menu: open the file in Kryfo
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get filesOpen;

  /// files tab hold menu: go to the message in the chat
  ///
  /// In en, this message translates to:
  /// **'Show in chat'**
  String get filesShowInChat;

  /// screen reader: a photo sent as a spoiler, still blurred
  ///
  /// In en, this message translates to:
  /// **'Spoiler photo'**
  String get spoilerLabel;

  /// on a blurred spoiler photo: tapping shows it
  ///
  /// In en, this message translates to:
  /// **'Tap to see'**
  String get spoilerTapToSee;

  /// message menu: start picking several messages
  ///
  /// In en, this message translates to:
  /// **'Select'**
  String get selectStart;

  /// screen reader: the cross that ends picking messages
  ///
  /// In en, this message translates to:
  /// **'Stop selecting'**
  String get selectDone;

  /// head while picking messages: how many are picked (n in the language's digits)
  ///
  /// In en, this message translates to:
  /// **'{count, plural, other{{n} selected}}'**
  String selectCount(int count, String n);

  /// files tab hold menu: remove the downloaded copy of a received file to free space; the message stays
  ///
  /// In en, this message translates to:
  /// **'Remove download'**
  String get filesRemoveDownload;

  /// confirm sheet: what removing a download does. honest: the file was dropped from the files service once it came, so it cannot come again
  ///
  /// In en, this message translates to:
  /// **'This frees its space on this phone. The message stays. The file can\'t be downloaded again: ask for it to be sent again if you need it.'**
  String get filesRemoveDownloadLine;

  /// confirm button: remove the downloaded file
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get filesRemoveDownloadYes;

  /// file bubble line: a received file whose download was removed from this phone
  ///
  /// In en, this message translates to:
  /// **'Removed from this phone'**
  String get fileNotHere;

  /// sending sheet: closed with picks in the tray. n is count in the language's digits
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Discard 1 file?} other{Discard {n} files?}}'**
  String sendSheetDiscardTitle(int count, String n);

  /// sending sheet discard question: line under the title
  ///
  /// In en, this message translates to:
  /// **'Nothing has been sent yet.'**
  String get sendSheetDiscardLine;

  /// sending sheet discard question: let the picks go
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get sendSheetDiscard;

  /// sending sheet discard question: keep picking
  ///
  /// In en, this message translates to:
  /// **'Keep them'**
  String get sendSheetKeep;

  /// document reader: a docx that could not be read here
  ///
  /// In en, this message translates to:
  /// **'This document can\'t be shown here. You can save it or open it with another app.'**
  String get fileDocUnreadable;

  /// document reader: the end of a very long document is not shown
  ///
  /// In en, this message translates to:
  /// **'The rest of this document is too long to show here.'**
  String get fileDocCut;

  /// send strip and file bubble: a send made ready, before its first byte goes
  ///
  /// In en, this message translates to:
  /// **'Preparing'**
  String get mediaProgressPreparingNow;

  /// send strip: the last part of a send is on its way, held at its share for a moment
  ///
  /// In en, this message translates to:
  /// **'Finishing'**
  String get mediaProgressFinishing;

  /// zip glance in a bubble: how many files are not listed. n is the count in the language's digits
  ///
  /// In en, this message translates to:
  /// **'+ {n} more'**
  String archiveMore(String n);

  /// zip glance in a bubble: what the files come to once unpacked, a size like 48 MB
  ///
  /// In en, this message translates to:
  /// **'{size} unpacked'**
  String archiveUnpacked(String size);

  /// zip glance in a bubble: some of the zip needs a password to open
  ///
  /// In en, this message translates to:
  /// **'Protected'**
  String get archiveProtected;

  /// settings, privacy: the switch that puts the latest everyday chats in android's share menu (android 13 and later)
  ///
  /// In en, this message translates to:
  /// **'Show chats in the share menu'**
  String get settingsShareMenu;

  /// settings, privacy: the line under settingsShareMenu, app lock off
  ///
  /// In en, this message translates to:
  /// **'Your latest chats appear by name when you share from another app.'**
  String get settingsShareMenuHint;

  /// settings, privacy: the line under settingsShareMenu while the app lock is on: the chats leave the menu while Kryfo is locked
  ///
  /// In en, this message translates to:
  /// **'Your latest chats appear by name in other apps\' share menus only while Kryfo is unlocked.'**
  String get settingsShareMenuHintLocked;

  /// settings, privacy: a note under settingsShareMenu while a disguise icon (Notes, Weather...) is on: nothing is published then
  ///
  /// In en, this message translates to:
  /// **'Your chats stay out of the share menu while Kryfo wears another icon.'**
  String get settingsShareMenuDisguised;

  /// screens/conn_check_sheet.dart and the transport page's button: a report on how Tor gets out on this network, which the person can copy or send to the developer themselves
  ///
  /// In en, this message translates to:
  /// **'Check my connection'**
  String get connCheckTitle;

  /// screens/conn_check_sheet.dart: above the report. says the report shown below is everything that would be shared, and what it never holds
  ///
  /// In en, this message translates to:
  /// **'This is everything that would be shared: how Tor gets out here, how long it took and what did not get through. No IP address, no location, no bridge lines, nothing that names your device. Nothing leaves until you copy or send it.'**
  String get connCheckLine;

  /// screens/conn_check_sheet.dart: under the report, which is always in English
  ///
  /// In en, this message translates to:
  /// **'The check is in English, so it reads the same everywhere.'**
  String get connCheckEnglish;

  /// screens/conn_check_sheet.dart: builds the report again from what the app sees now
  ///
  /// In en, this message translates to:
  /// **'Check again'**
  String get connCheckAgain;

  /// screens/conn_check_sheet.dart: opens the chat with the developer with the report in the composer, for the person to send. Marios stays in Latin letters
  ///
  /// In en, this message translates to:
  /// **'Send to Marios'**
  String get connCheckSend;

  /// settings, about: opens the chat with the developer with a short template to tell why the person uses Kryfo
  ///
  /// In en, this message translates to:
  /// **'Share your story'**
  String get storyRow;

  /// settings, about: the line under storyRow once the chat with the developer has started
  ///
  /// In en, this message translates to:
  /// **'Why you use Kryfo, in your own words. Stories are shared only with your consent.'**
  String get storyHint;

  /// settings, about: the line under storyRow before the first message to the developer, while the chat can still be started anonymously
  ///
  /// In en, this message translates to:
  /// **'Why you use Kryfo, in your own words. You can write anonymously, and stories are shared only with your consent.'**
  String get storyHintAnon;

  /// the words put in the developer chat's composer by storyRow, for the person to fill in, change or drop before sending. three prompts, each followed by an empty line to write on; keep the line breaks
  ///
  /// In en, this message translates to:
  /// **'Why I use Kryfo:\n\nWhat is blocked where I live:\n\nRegion (optional):\n'**
  String get storyTemplate;

  /// screens/chat_screen.dart: under the in-chat search, while a hit far up the chat is loaded
  ///
  /// In en, this message translates to:
  /// **'Finding the message'**
  String get chatFindingMessage;

  /// screens/chat_screen.dart: toast when a search hit, a quote or a pin points at a message that was unsent or burned
  ///
  /// In en, this message translates to:
  /// **'That message is gone.'**
  String get chatMessageGone;

  /// stickers/sticker_sheet.dart: the picker tab of favourite gifs
  ///
  /// In en, this message translates to:
  /// **'Favourites'**
  String get gifFavTab;

  /// message menu and gif picker: keep this gif in the favourites
  ///
  /// In en, this message translates to:
  /// **'Add to favourites'**
  String get gifFavAdd;

  /// toast after a gif was kept in the favourites
  ///
  /// In en, this message translates to:
  /// **'Added to favourites'**
  String get gifFavAdded;

  /// toast when a gif could not be kept in the favourites
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t add it to favourites. Try again.'**
  String get gifFavCouldNotAdd;

  /// gifs/gif_fav_panel.dart: screen reader action that removes a favourite
  ///
  /// In en, this message translates to:
  /// **'Remove from favourites'**
  String get gifFavRemove;

  /// gifs/gif_fav_panel.dart: said by the screen reader after a favourite was removed
  ///
  /// In en, this message translates to:
  /// **'Removed from favourites'**
  String get gifFavRemoved;

  /// gifs/gif_fav_panel.dart: screen reader action that starts editing the favourites
  ///
  /// In en, this message translates to:
  /// **'Edit favourites'**
  String get gifFavEdit;

  /// gifs/gif_fav_panel.dart: heading while editing the favourites. the word between asterisks is set in amber italics
  ///
  /// In en, this message translates to:
  /// **'Your *favourites*'**
  String get gifFavEditTitle;

  /// gifs/gif_fav_panel.dart: line under the grid while editing
  ///
  /// In en, this message translates to:
  /// **'Hold and drag to reorder. Tap the cross to remove.'**
  String get gifFavEditHint;

  /// gifs/gif_fav_panel.dart: line under the favourites grid
  ///
  /// In en, this message translates to:
  /// **'Kept on this phone, encrypted. Works without GIF search.'**
  String get gifFavKept;

  /// gifs/gif_fav_panel.dart: line under the favourites grid on a computer
  ///
  /// In en, this message translates to:
  /// **'Kept on this computer, encrypted. Works without GIF search.'**
  String get gifFavKeptDesk;

  /// gifs/gif_fav_panel.dart: empty favourites tab, title
  ///
  /// In en, this message translates to:
  /// **'No favourites yet'**
  String get gifFavEmptyTitle;

  /// gifs/gif_fav_panel.dart: empty favourites tab, how to add one
  ///
  /// In en, this message translates to:
  /// **'Hold a GIF in a chat or in GIFs to add it here.'**
  String get gifFavEmptyLine;

  /// gifs/gif_fav_panel.dart: screen reader action, move a favourite one place earlier
  ///
  /// In en, this message translates to:
  /// **'Move earlier'**
  String get gifFavMoveEarlier;

  /// gifs/gif_fav_panel.dart: screen reader action, move a favourite one place later
  ///
  /// In en, this message translates to:
  /// **'Move later'**
  String get gifFavMoveLater;

  /// gifs/gif_fav_panel.dart: screen reader label of a favourite in the grid. number is its place, already formatted
  ///
  /// In en, this message translates to:
  /// **'Favourite GIF {number}'**
  String gifFavTileA11y(String number);

  /// screens/group_info_screen.dart: hint under the admin's "Set a photo" row on group info
  ///
  /// In en, this message translates to:
  /// **'Everyone in the group sees it'**
  String get groupPhotoRowHint;

  /// screens/group_chat_screen.dart: quiet line in the group chat where this phone's admin set a new group photo
  ///
  /// In en, this message translates to:
  /// **'You changed the group photo'**
  String get groupPhotoYouChanged;

  /// screens/group_chat_screen.dart: the same line on a member's phone, name is the admin
  ///
  /// In en, this message translates to:
  /// **'{name} changed the group photo'**
  String groupPhotoTheyChanged(String name);

  /// screens/group_chat_screen.dart: quiet line in the group chat where this phone's admin took the group photo away
  ///
  /// In en, this message translates to:
  /// **'You removed the group photo'**
  String get groupPhotoYouRemoved;

  /// screens/group_chat_screen.dart: the same line on a member's phone, name is the admin
  ///
  /// In en, this message translates to:
  /// **'{name} removed the group photo'**
  String groupPhotoTheyRemoved(String name);

  /// doc_clean/doc_words.dart: one item of the list after "Cleaned before sending:": the author, editors, comment authors and company were removed from a document
  ///
  /// In en, this message translates to:
  /// **'author names'**
  String get docTraceNames;

  /// doc_clean/doc_words.dart: list item: created, saved and printed dates were removed
  ///
  /// In en, this message translates to:
  /// **'dates'**
  String get docTraceDates;

  /// doc_clean/doc_words.dart: list item: the app, printer, device or encoder names were removed
  ///
  /// In en, this message translates to:
  /// **'app and device names'**
  String get docTraceApp;

  /// doc_clean/doc_words.dart: list item: revision ids, older saved versions, editing time and document ids were removed
  ///
  /// In en, this message translates to:
  /// **'edit history'**
  String get docTraceHistory;

  /// doc_clean/doc_words.dart: list item: folder and template paths (which can hold a user name) were removed
  ///
  /// In en, this message translates to:
  /// **'folder paths'**
  String get docTracePaths;

  /// doc_clean/doc_words.dart: list item: the small preview picture of the first page was removed
  ///
  /// In en, this message translates to:
  /// **'preview picture'**
  String get docTracePreview;

  /// doc_clean/doc_words.dart: list item: title, artist, album, cover and comments of an audio file were removed
  ///
  /// In en, this message translates to:
  /// **'song details'**
  String get docTraceTags;

  /// doc_clean/doc_words.dart: list item: location and camera details of photos inside a document were removed
  ///
  /// In en, this message translates to:
  /// **'photo details'**
  String get docTracePhotoDetails;

  /// doc_clean/doc_words.dart: list item: custom properties and other details an app or a person put in a file were removed
  ///
  /// In en, this message translates to:
  /// **'other hidden details'**
  String get docTraceOther;

  /// doc_clean/doc_words.dart: what goes between two items of the list, with its space
  ///
  /// In en, this message translates to:
  /// **', '**
  String get docListSep;

  /// screens/chat_screen.dart: toast after a document or audio file was cleaned before sending. list is the items above, joined by docListSep
  ///
  /// In en, this message translates to:
  /// **'Cleaned before sending: {list}'**
  String docCleanedLine(String list);

  /// screens/chat_screen.dart: title of the sheet when a document or audio file could not be cleaned
  ///
  /// In en, this message translates to:
  /// **'Send it as it is?'**
  String get docSendAsItIsTitle;

  /// screens/chat_screen.dart: line on that sheet, any reason
  ///
  /// In en, this message translates to:
  /// **'Kryfo can\'t clean this file. It goes exactly as it is.'**
  String get docCantCleanLine;

  /// screens/chat_screen.dart: line on that sheet when the file is password protected
  ///
  /// In en, this message translates to:
  /// **'It\'s protected with a password, so Kryfo can\'t clean it. It goes exactly as it is.'**
  String get docCantCleanLocked;

  /// screens/chat_screen.dart: line on that sheet when the file carries a digital signature
  ///
  /// In en, this message translates to:
  /// **'It\'s signed, and cleaning it would break the signature. It goes exactly as it is.'**
  String get docCantCleanSigned;

  /// screens/chat_screen.dart: line on the send-as-it-is sheet when a picture can be neither cleaned nor drawn again
  ///
  /// In en, this message translates to:
  /// **'Kryfo can\'t clean this photo. It goes exactly as it is.'**
  String get docCantCleanPhoto;

  /// screens/chat_screen.dart: the button on that sheet that sends the file unchanged
  ///
  /// In en, this message translates to:
  /// **'Send as it is'**
  String get docSendAsItIs;

  /// desktop/title_bar.dart: a screen reader's name for the window's minimize button
  ///
  /// In en, this message translates to:
  /// **'Minimize'**
  String get deskBarMinimize;

  /// desktop/title_bar.dart: a screen reader's name for the window's maximize button
  ///
  /// In en, this message translates to:
  /// **'Maximize'**
  String get deskBarMaximize;

  /// desktop/title_bar.dart: the maximize button's name while the window is maximized, windows' own words
  ///
  /// In en, this message translates to:
  /// **'Restore down'**
  String get deskBarRestore;

  /// screens/appearance_screen.dart: linux, the switch that hands the window's title bar back to the desktop
  ///
  /// In en, this message translates to:
  /// **'Use the system title bar'**
  String get appearanceSystemBar;

  /// screens/appearance_screen.dart: under appearanceSystemBar, when the switch takes effect
  ///
  /// In en, this message translates to:
  /// **'Takes effect the next time Kryfo starts'**
  String get appearanceSystemBarHint;

  /// reactions/reaction_kinds.dart: screen reader name of the heart reaction
  ///
  /// In en, this message translates to:
  /// **'Heart'**
  String get reactHeart;

  /// reactions/reaction_kinds.dart: screen reader name of the thumbs up reaction
  ///
  /// In en, this message translates to:
  /// **'Thumbs up'**
  String get reactThumbsUp;

  /// reactions/reaction_kinds.dart: screen reader name of the laughing reaction
  ///
  /// In en, this message translates to:
  /// **'Laughing'**
  String get reactLaughing;

  /// reactions/reaction_kinds.dart: screen reader name of the surprised reaction
  ///
  /// In en, this message translates to:
  /// **'Surprised'**
  String get reactSurprised;

  /// reactions/reaction_kinds.dart: screen reader name of the sad reaction
  ///
  /// In en, this message translates to:
  /// **'Sad'**
  String get reactSad;

  /// reactions/reaction_kinds.dart: screen reader name of the fire reaction
  ///
  /// In en, this message translates to:
  /// **'Fire'**
  String get reactFire;

  /// reactions/reaction_kinds.dart: screen reader name of the Fokia reaction, the app's monk seal pup. Fokia is a name: keep it
  ///
  /// In en, this message translates to:
  /// **'Fokia'**
  String get reactFokia;

  /// reactions/reaction_bar.dart: screen reader label of the reaction in the bar that is already yours. name is the reaction's name
  ///
  /// In en, this message translates to:
  /// **'{name}, yours'**
  String reactYours(String name);

  /// reactions/reaction_bar.dart: screen reader hint for a long press on ❤️ 🔥 😂 or Fokia in the reaction bar, which plays its big effect
  ///
  /// In en, this message translates to:
  /// **'Play the big effect'**
  String get reactHoldHint;

  /// reactions/reaction_chip.dart: screen reader label of a reaction chip under a message that includes yours. name is the reaction, count how many, already formatted
  ///
  /// In en, this message translates to:
  /// **'{name}, {count}, yours. Tap to take it back'**
  String reactChipYours(String name, String count);

  /// reactions/reaction_chip.dart: screen reader label of a reaction chip under a message without yours. name is the reaction, count how many, already formatted
  ///
  /// In en, this message translates to:
  /// **'{name}, {count}. Tap to add yours'**
  String reactChipTheirs(String name, String count);

  /// format/format_toolbar.dart: screen reader name of the formatting bar over the composer
  ///
  /// In en, this message translates to:
  /// **'Formatting'**
  String get fmtBarLabel;

  /// format/format_toolbar.dart: formatting button, bold
  ///
  /// In en, this message translates to:
  /// **'Bold'**
  String get fmtBold;

  /// format/format_toolbar.dart: formatting button, italic
  ///
  /// In en, this message translates to:
  /// **'Italic'**
  String get fmtItalic;

  /// format/format_toolbar.dart: formatting button, underline
  ///
  /// In en, this message translates to:
  /// **'Underline'**
  String get fmtUnderline;

  /// format/format_toolbar.dart: formatting button, strikethrough
  ///
  /// In en, this message translates to:
  /// **'Strikethrough'**
  String get fmtStrike;

  /// format/format_toolbar.dart: formatting button, code: monospace words, or a code block over several lines
  ///
  /// In en, this message translates to:
  /// **'Code'**
  String get fmtCode;

  /// format/format_toolbar.dart: formatting button, spoiler: words hidden under dots until tapped
  ///
  /// In en, this message translates to:
  /// **'Spoiler'**
  String get fmtSpoiler;

  /// format/format_toolbar.dart: formatting button, link: puts a web address on the selected words
  ///
  /// In en, this message translates to:
  /// **'Link'**
  String get fmtLink;

  /// format/format_toolbar.dart: formatting button, quote
  ///
  /// In en, this message translates to:
  /// **'Quote'**
  String get fmtQuote;

  /// format/format_toolbar.dart: formatting button, a bulleted list
  ///
  /// In en, this message translates to:
  /// **'List'**
  String get fmtList;

  /// format/format_toolbar.dart: the empty link field in the formatting bar
  ///
  /// In en, this message translates to:
  /// **'Paste or type a link'**
  String get fmtLinkHint;

  /// format/format_toolbar.dart: screen reader label of the ✓ that puts the typed link on the words
  ///
  /// In en, this message translates to:
  /// **'Add link'**
  String get fmtLinkAdd;

  /// format/format_toolbar.dart: screen reader label of the ✕ that closes the link field and keeps the words as they were
  ///
  /// In en, this message translates to:
  /// **'Keep the words as they are'**
  String get fmtLinkCancel;

  /// format/link_sheet.dart: title of the sheet a link opens when its words are not its address
  ///
  /// In en, this message translates to:
  /// **'Open this link?'**
  String get fmtLinkSheetTitle;

  /// format/link_sheet.dart: the line over the full address. words are the link's words in the message
  ///
  /// In en, this message translates to:
  /// **'The text says “{words}”. This is where it really goes:'**
  String fmtLinkSheetLine(String words);

  /// format/link_sheet.dart: the button that opens the link in another app
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get fmtLinkOpen;

  /// format/link_sheet.dart: the button that copies the full address instead of opening it
  ///
  /// In en, this message translates to:
  /// **'Copy the address'**
  String get fmtLinkCopy;

  /// format/link_sheet.dart: toast after the address was copied
  ///
  /// In en, this message translates to:
  /// **'Address copied'**
  String get fmtLinkCopied;

  /// format/formatted_text.dart: what a screen reader says for words hidden as a spoiler
  ///
  /// In en, this message translates to:
  /// **'Hidden words, tap to show'**
  String get fmtSpoilerHidden;

  /// format/formatted_text.dart: the small label at the top of a code block in a message
  ///
  /// In en, this message translates to:
  /// **'Code'**
  String get fmtCodeLabel;

  /// format/formatted_text.dart: the button on a code block that copies it
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get fmtCopy;

  /// format/formatted_text.dart: the code block's button for 1.6 s after it copied
  ///
  /// In en, this message translates to:
  /// **'Copied'**
  String get fmtCopied;

  /// format/formatted_text.dart: screen reader label of the code block's copy button
  ///
  /// In en, this message translates to:
  /// **'Copy code'**
  String get fmtCopyCode;

  /// reactions/react_hint.dart: a pill shown once over the reaction bar the first time the hold menu opens. ❤️ 🔥 😂 are the emoji themselves: keep them. Fokia is a name: keep it
  ///
  /// In en, this message translates to:
  /// **'Hold ❤️ 🔥 😂 or Fokia for the big effect'**
  String get reactHoldPill;

  /// format/format_toolbar.dart: the first-time tip over the composer, followed by three samples of the markdown it takes (fmtTipSamples)
  ///
  /// In en, this message translates to:
  /// **'Select text to format it, or type'**
  String get fmtTipLead;

  /// format/format_toolbar.dart: the samples after fmtTipLead, shown in a code font: keep the ** _ || marks and the spaces between the three, translate the words inside
  ///
  /// In en, this message translates to:
  /// **'**bold** _italic_ ||spoiler||'**
  String get fmtTipSamples;

  /// widgets/backup_tip.dart: a soft pill shown once on the phone's home after a fresh start; a tap opens the backup page. calm, no warning tone
  ///
  /// In en, this message translates to:
  /// **'Make a backup every now and then, in case anything happens'**
  String get backupTipPill;

  /// widgets/link_check_pill.dart: the small pill in a linked computer's title bar while it checks with its phone that it is still linked; the chats are open meanwhile, sending waits
  ///
  /// In en, this message translates to:
  /// **'Checking link…'**
  String get linkCheckPillChecking;

  /// widgets/link_check_pill.dart: the same pill when the check could not finish yet (offline, a slow relay); it keeps trying by itself
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t check, retrying'**
  String get linkCheckPillRetrying;

  /// widgets/send_sheet.dart: the second row under choose photos and videos on a phone. opens the phone's own gallery app, for a photo the system photo picker cannot load
  ///
  /// In en, this message translates to:
  /// **'Open in Gallery'**
  String get sendSheetOpenInGallery;

  /// recent_files.dart: one line when a photo pick came back with nothing, unreadable, or too late. usually a photo kept only in the cloud; Google Photos as the app is named in each language
  ///
  /// In en, this message translates to:
  /// **'No photo came through. If it\'s only in the cloud, open it in Google Photos first.'**
  String get pickNotOnPhone;

  /// screens/settings_screen.dart: the app-wide switch line in Your protections, phones only. AI and Gemini as each language names them
  ///
  /// In en, this message translates to:
  /// **'Block AI and screenshots'**
  String get settingsBlockAi;

  /// screens/settings_screen.dart: the one line under Block AI and screenshots, what the switch does. Gemini and Kryfo stay as they are
  ///
  /// In en, this message translates to:
  /// **'Stops screenshots, and stops Gemini and other assistants from reading Kryfo.'**
  String get settingsBlockAiLine;

  /// settingsBlockAiLine as a windows computer shows it: the window is kept out of screenshots, screen recording and Windows Recall. linux never shows the line. Windows Recall and Kryfo stay as they are
  ///
  /// In en, this message translates to:
  /// **'Stops screenshots and screen recording of Kryfo\'s window, and keeps it out of Windows Recall.'**
  String get settingsBlockAiLineDesk;

  /// Me tab, Share & connect: the row that opens Share Kryfo
  ///
  /// In en, this message translates to:
  /// **'Share Kryfo offline'**
  String get shareOfflineRow;

  /// Me tab: the hint under "Share Kryfo offline"
  ///
  /// In en, this message translates to:
  /// **'No internet needed'**
  String get shareOfflineRowHint;

  /// Add someone sheet and page: a row for a person who has no Kryfo
  ///
  /// In en, this message translates to:
  /// **'They don\'t have Kryfo yet?'**
  String get shareNoKryfoYet;

  /// Add someone: the line under "They don't have Kryfo yet?"
  ///
  /// In en, this message translates to:
  /// **'Give it to them offline, phone to phone'**
  String get shareGiveOffline;

  /// title of the screen that picks how to give Kryfo to someone
  ///
  /// In en, this message translates to:
  /// **'Share Kryfo'**
  String get sharePickTitle;

  /// Share Kryfo headline, two lines; the *marked* words are amber and slanted
  ///
  /// In en, this message translates to:
  /// **'No internet?\n*Pass it on.*'**
  String get sharePickHead;

  /// Share Kryfo: the line under the headline
  ///
  /// In en, this message translates to:
  /// **'Give Kryfo to someone next to you. No app store, no internet, nobody in between.'**
  String get sharePickLine;

  /// Share Kryfo: small section label above the ways
  ///
  /// In en, this message translates to:
  /// **'How'**
  String get shareHow;

  /// the way where this phone makes a small Wi-Fi and the other phone downloads; also the screen title
  ///
  /// In en, this message translates to:
  /// **'Phone to phone'**
  String get sharePhoneToPhone;

  /// small chip after "Phone to phone": the best way
  ///
  /// In en, this message translates to:
  /// **'Best'**
  String get shareBest;

  /// hint under "Phone to phone" on Android 13 and later
  ///
  /// In en, this message translates to:
  /// **'Your phone makes a small Wi-Fi. They scan, then download.'**
  String get sharePhoneHint;

  /// hint under "Phone to phone" on older Android, where the person turns on their own hotspot
  ///
  /// In en, this message translates to:
  /// **'Turn on your hotspot. They scan, then download.'**
  String get sharePhoneHintOwn;

  /// hint under "Send the app file"
  ///
  /// In en, this message translates to:
  /// **'Quick Share, Bluetooth or any app'**
  String get shareSendFileHint;

  /// the way that saves the app file to a stick or card; also a sheet title
  ///
  /// In en, this message translates to:
  /// **'Save to a USB stick or SD card'**
  String get shareUsb;

  /// hint under "Save to a USB stick or SD card"
  ///
  /// In en, this message translates to:
  /// **'For someone you meet later'**
  String get shareUsbHint;

  /// card label: the 4 check words of this copy of Kryfo (the words stay English)
  ///
  /// In en, this message translates to:
  /// **'Your Kryfo\'s 4 words'**
  String get shareYourWords;

  /// under the 4 words
  ///
  /// In en, this message translates to:
  /// **'Their Kryfo shows the same 4 words once it\'s installed.'**
  String get shareTheirsShowSame;

  /// Share Kryfo footer; version like 0.6.3, size like "92 MB"
  ///
  /// In en, this message translates to:
  /// **'Kryfo {version} · {size} · for Android phones. iPhones can only install from the App Store.'**
  String sharePickFoot(String version, String size);

  /// a file size in megabytes
  ///
  /// In en, this message translates to:
  /// **'{mb} MB'**
  String shareMb(int mb);

  /// small label above the step that the other phone does
  ///
  /// In en, this message translates to:
  /// **'Step 1 of 2 · their phone'**
  String get shareStepOneTheirs;

  /// while Android starts the small Wi-Fi
  ///
  /// In en, this message translates to:
  /// **'Making a small Wi-Fi'**
  String get shareMakingWifi;

  /// under "Making a small Wi-Fi"
  ///
  /// In en, this message translates to:
  /// **'Just for this phone and theirs. A few seconds.'**
  String get shareMakingWifiLine;

  /// headline above the Wi-Fi QR code
  ///
  /// In en, this message translates to:
  /// **'Scan to join my Wi-Fi'**
  String get shareScanToJoin;

  /// screen reader label of the Wi-Fi QR code
  ///
  /// In en, this message translates to:
  /// **'QR code to join the Wi-Fi'**
  String get shareQrJoinLabel;

  /// the Wi-Fi name, a label
  ///
  /// In en, this message translates to:
  /// **'Network'**
  String get shareNetwork;

  /// the Wi-Fi password, a label
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get sharePassword;

  /// under the Wi-Fi name and password
  ///
  /// In en, this message translates to:
  /// **'Only for this phone and theirs. It isn\'t connected to the internet.'**
  String get shareOnlyTheseTwo;

  /// yellow note when the phone dropped its Wi-Fi to make the small one
  ///
  /// In en, this message translates to:
  /// **'Your phone left its own Wi-Fi for this. Kryfo uses mobile data until you stop sharing.'**
  String get shareLeftWifi;

  /// button: the other phone joined the Wi-Fi
  ///
  /// In en, this message translates to:
  /// **'They\'re connected'**
  String get shareTheyreConnected;

  /// small label, older Android: the person turns on their own hotspot
  ///
  /// In en, this message translates to:
  /// **'Step 1 of 2 · your hotspot'**
  String get shareStepOneHotspot;

  /// headline, older Android
  ///
  /// In en, this message translates to:
  /// **'Turn on your hotspot'**
  String get shareTurnOnHotspot;

  /// older Android: why the person turns on the hotspot
  ///
  /// In en, this message translates to:
  /// **'On this Android version Kryfo can\'t make the Wi-Fi itself. It\'s one switch in settings.'**
  String get shareOwnLine;

  /// a step and a button: opens Android's hotspot settings
  ///
  /// In en, this message translates to:
  /// **'Open hotspot settings'**
  String get shareOpenHotspotSettings;

  /// older Android, step 2
  ///
  /// In en, this message translates to:
  /// **'Turn on Wi-Fi hotspot'**
  String get shareOwnStep2;

  /// older Android, step 3
  ///
  /// In en, this message translates to:
  /// **'Come back to Kryfo'**
  String get shareOwnStep3;

  /// Kryfo noticed the hotspot
  ///
  /// In en, this message translates to:
  /// **'Your hotspot is on'**
  String get shareHotspotOn;

  /// Kryfo waits for the hotspot to come on
  ///
  /// In en, this message translates to:
  /// **'Waiting for your hotspot'**
  String get shareWaitingHotspot;

  /// older Android: how the other phone joins
  ///
  /// In en, this message translates to:
  /// **'They join it from their Wi-Fi settings, with the name and password your settings show. If your mobile data is on, they can use it while they\'re joined.'**
  String get shareOwnJoinLine;

  /// small label above the download QR code
  ///
  /// In en, this message translates to:
  /// **'Step 2 of 2 · their camera'**
  String get shareStepTwo;

  /// headline above the download QR code
  ///
  /// In en, this message translates to:
  /// **'Scan to download'**
  String get shareScanToDownload;

  /// screen reader label of the download QR code
  ///
  /// In en, this message translates to:
  /// **'QR code to download Kryfo'**
  String get shareQrPageLabel;

  /// under the QR code: the address to type in a browser instead
  ///
  /// In en, this message translates to:
  /// **'Or open {link}'**
  String shareOrOpen(String link);

  /// under the address
  ///
  /// In en, this message translates to:
  /// **'This code works while this screen is open.'**
  String get shareWhileOpen;

  /// next to a big number of finished downloads; the number is shown on its own, not in this text
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{download done} other{downloads done}}'**
  String shareDownloadsDone(int count);

  /// a download running, in megabytes
  ///
  /// In en, this message translates to:
  /// **'Downloading · {done} of {total} MB'**
  String shareDownloading(int done, int total);

  /// after a download finished
  ///
  /// In en, this message translates to:
  /// **'Ready for the next person'**
  String get shareReadyNext;

  /// nobody has downloaded yet
  ///
  /// In en, this message translates to:
  /// **'Waiting for them'**
  String get shareWaitingThem;

  /// card label above the 4 words
  ///
  /// In en, this message translates to:
  /// **'Their Kryfo will show'**
  String get shareTheirsWillShow;

  /// link: opens the screen to compare the 4 words
  ///
  /// In en, this message translates to:
  /// **'Check together'**
  String get shareCheckTogether;

  /// above the stop button
  ///
  /// In en, this message translates to:
  /// **'Keep this screen open until they\'re done.'**
  String get shareKeepOpen;

  /// button
  ///
  /// In en, this message translates to:
  /// **'Stop sharing'**
  String get shareStop;

  /// screen title
  ///
  /// In en, this message translates to:
  /// **'Check the 4 words'**
  String get shareCheckTitle;

  /// headline; the *marked* words are amber and slanted
  ///
  /// In en, this message translates to:
  /// **'Same *4 words?*'**
  String get shareSameWords;

  /// share_check_screen.dart, next to the green tick: what the 4 words do and do not prove; never claim the copy is genuine
  ///
  /// In en, this message translates to:
  /// **'The 4 words help you spot a mix-up. To be sure it\'s genuine, share it over your own Wi-Fi or a cable.'**
  String get shareSameOk;

  /// what different words mean
  ///
  /// In en, this message translates to:
  /// **'Different words: tell them not to use it, and to delete it.'**
  String get shareSameBad;

  /// button
  ///
  /// In en, this message translates to:
  /// **'Back to sharing'**
  String get shareBackToSharing;

  /// big headline when people downloaded it; the *marked* words are amber and slanted
  ///
  /// In en, this message translates to:
  /// **'Kryfo *passed on*'**
  String get shareDoneHead;

  /// under "Kryfo passed on"
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 person got it from you.} other{{count} people got it from you.}} Ask them to check the 4 words before they use it.'**
  String shareDoneLine(int count);

  /// older Android: Kryfo cannot turn the hotspot off itself
  ///
  /// In en, this message translates to:
  /// **'Sharing is off. Your hotspot is still on, so turn it off when you\'re done.'**
  String get shareDoneOwn;

  /// privacy line at the end
  ///
  /// In en, this message translates to:
  /// **'Nothing about who downloaded is kept.'**
  String get shareNothingKept;

  /// privacy line at the end, Android 13 and later
  ///
  /// In en, this message translates to:
  /// **'The small Wi-Fi is off again. Nothing about who downloaded is kept.'**
  String get shareWifiOffKept;

  /// share_check_screen.dart and the computer share list, under the 4 words: the friend's copy must show this same version
  ///
  /// In en, this message translates to:
  /// **'Theirs should also say Kryfo {version}. An older version? Ask them to delete it.'**
  String shareCheckVersionLine(String version);

  /// receiver_check_screen.dart, under the 4 words: the version of this copy, to compare with the friend's screen
  ///
  /// In en, this message translates to:
  /// **'This copy is Kryfo {version}. Your friend\'s screen should show the same version.'**
  String shareRxVersionLine(String version);

  /// share_page.dart, the receiver's web page, in the 4-words card
  ///
  /// In en, this message translates to:
  /// **'This is Kryfo {version}. It shows the same version when it first opens.'**
  String sharePageVersion(String version);

  /// share_page.dart, the receiver's web page, last line: fewer traces on their phone
  ///
  /// In en, this message translates to:
  /// **'After installing, delete the downloaded file and forget this Wi-Fi.'**
  String get sharePageAfter;

  /// computer share: the row of this computer's own installer when it could not yet be compared with the release's checksums (needs Tor once)
  ///
  /// In en, this message translates to:
  /// **'Not checked against the release yet. Kryfo checks it once Tor is connected.'**
  String get shareDeskOwnUnchecked;

  /// computer share: the row of this computer's own installer when its checksum differs from the release
  ///
  /// In en, this message translates to:
  /// **'Doesn\'t match the release, so Kryfo won\'t hand it out.'**
  String get shareDeskOwnOther;

  /// computer share: headline when its own installer is not handed out because it is not checked
  ///
  /// In en, this message translates to:
  /// **'Kryfo hands out only installers it has checked'**
  String get shareDeskOwnCheckHead;

  /// computer share done screen, small Wi-Fi made by the computer: what Kryfo itself keeps
  ///
  /// In en, this message translates to:
  /// **'The small Wi-Fi is off again. Kryfo keeps nothing about who downloaded.'**
  String get shareWifiOffKryfoKept;

  /// button: opens your code so they can add you
  ///
  /// In en, this message translates to:
  /// **'Show my QR to add me'**
  String get shareShowMyQr;

  /// headline when sharing ended without a celebration
  ///
  /// In en, this message translates to:
  /// **'Sharing stopped'**
  String get shareStopped;

  /// stopped before anyone downloaded
  ///
  /// In en, this message translates to:
  /// **'Nobody downloaded this time. The small Wi-Fi is off again.'**
  String get shareStoppedZero;

  /// older Android: stopped before anyone downloaded
  ///
  /// In en, this message translates to:
  /// **'Nobody downloaded this time. Your hotspot is still on, turn it off in settings when you like.'**
  String get shareStoppedZeroOwn;

  /// sharing stopped because the person left the screen
  ///
  /// In en, this message translates to:
  /// **'You left the share screen, so Kryfo stopped sharing. A download that was running got 2 minutes to finish.'**
  String get shareStoppedLeft;

  /// sharing stopped because the app lock came up
  ///
  /// In en, this message translates to:
  /// **'Kryfo locked, so sharing stopped. A download that was running got 2 minutes to finish.'**
  String get shareStoppedLock;

  /// sharing stopped after 10 wrong addresses
  ///
  /// In en, this message translates to:
  /// **'Someone tried too many wrong links, so Kryfo stopped to be safe. Start again for a new code.'**
  String get shareStoppedGuess;

  /// button
  ///
  /// In en, this message translates to:
  /// **'Start again'**
  String get shareStartAgain;

  /// Android refused to make the small Wi-Fi; warm, nobody did anything wrong
  ///
  /// In en, this message translates to:
  /// **'Your phone didn\'t start the Wi-Fi'**
  String get shareFailedHead;

  /// under the headline
  ///
  /// In en, this message translates to:
  /// **'This happens when your hotspot or another Wi-Fi share is already on. Turn it off, then try again.'**
  String get shareFailedLine;

  /// button
  ///
  /// In en, this message translates to:
  /// **'Send the app file instead'**
  String get shareFileInstead;

  /// under the app file name; size like "92 MB"
  ///
  /// In en, this message translates to:
  /// **'{size} · signed by Kryfo'**
  String shareSignedSize(String size);

  /// send the app file sheet
  ///
  /// In en, this message translates to:
  /// **'Quick Share and Bluetooth work without internet. After they install it, check the 4 words together.'**
  String get shareFileLine;

  /// button: opens Android's share sheet
  ///
  /// In en, this message translates to:
  /// **'Choose an app'**
  String get shareChooseApp;

  /// USB sheet
  ///
  /// In en, this message translates to:
  /// **'Plug in the stick or put in the card, then pick it. Kryfo saves the app file and a short note with the 4 words.'**
  String get shareUsbLine;

  /// what the README-CHECK.txt note holds
  ///
  /// In en, this message translates to:
  /// **'The 4 words and how to check them'**
  String get shareUsbNoteHint;

  /// button: opens Android's folder picker
  ///
  /// In en, this message translates to:
  /// **'Choose where'**
  String get shareChooseWhere;

  /// the place, when Android gives no name for it; used in "Copying Kryfo to {place}"
  ///
  /// In en, this message translates to:
  /// **'the stick or card'**
  String get shareUsbPlace;

  /// screen title while copying
  ///
  /// In en, this message translates to:
  /// **'Save to USB'**
  String get shareSaveToUsb;

  /// place is a stick or card name like SanDisk
  ///
  /// In en, this message translates to:
  /// **'Copying Kryfo to {place}'**
  String shareCopyingTo(String place);

  /// while copying
  ///
  /// In en, this message translates to:
  /// **'Keep it plugged in until it\'s done.'**
  String get shareKeepPlugged;

  /// big headline after copying; the *marked* name is amber and slanted
  ///
  /// In en, this message translates to:
  /// **'Saved to *{place}*'**
  String shareSavedTo(String place);

  /// after copying
  ///
  /// In en, this message translates to:
  /// **'Whoever gets it later: install the app, then check that its 4 words match the note.'**
  String get shareSavedLater;

  /// headline
  ///
  /// In en, this message translates to:
  /// **'Not enough space on {place}'**
  String shareNoSpace(String place);

  /// sizes like "92 MB" and "31 MB"
  ///
  /// In en, this message translates to:
  /// **'Kryfo needs {need} there. {free} is free.'**
  String shareNoSpaceLine(String need, String free);

  /// headline when the copy failed for another reason
  ///
  /// In en, this message translates to:
  /// **'Kryfo couldn\'t save there'**
  String get shareSaveFailed;

  /// under the headline
  ///
  /// In en, this message translates to:
  /// **'The stick or card may have come out. Try again, or choose another place.'**
  String get shareSaveFailedLine;

  /// button
  ///
  /// In en, this message translates to:
  /// **'Choose another place'**
  String get shareChooseAnother;

  /// first line of the README-CHECK.txt note saved next to the app file
  ///
  /// In en, this message translates to:
  /// **'Kryfo {version} for Android'**
  String shareNoteTitle(String version);

  /// the note: the 4 English words follow on their own line
  ///
  /// In en, this message translates to:
  /// **'Install {file}, then open it. Kryfo shows 4 words when it first opens. They must be:'**
  String shareNoteHow(String file);

  /// the note
  ///
  /// In en, this message translates to:
  /// **'Every copy from F-Droid, GitHub and kryfo.app shows these same words. Different words? Don\'t use it. Delete it.'**
  String get shareNoteSame;

  /// screen reader: the 4 words, read out
  ///
  /// In en, this message translates to:
  /// **'The 4 words: {words}'**
  String shareWordsSaid(String words);

  /// the web page the other phone opens
  ///
  /// In en, this message translates to:
  /// **'A friend is sharing Kryfo with you. No internet needed.'**
  String get sharePageFriend;

  /// web page button; size like "92 MB"
  ///
  /// In en, this message translates to:
  /// **'Download Kryfo · {size}'**
  String sharePageDownload(String size);

  /// web page, under the button
  ///
  /// In en, this message translates to:
  /// **'For Android phones'**
  String get sharePageForAndroid;

  /// web page, under the button, when only the newer-phones file is there; "App not installed" is Android's own message, use its wording in your language
  ///
  /// In en, this message translates to:
  /// **'For Android phones. This file is for newer phones. If an older phone says \"App not installed\", get Kryfo from kryfo.app or F-Droid later.'**
  String get sharePageForAndroidNewer;

  /// web page: label above three steps
  ///
  /// In en, this message translates to:
  /// **'Then'**
  String get sharePageThen;

  /// web page step 1; Keep is the browser's button for an insecure download
  ///
  /// In en, this message translates to:
  /// **'If your browser asks, tap Keep'**
  String get sharePageStep1;

  /// web page step 2
  ///
  /// In en, this message translates to:
  /// **'Open the file and allow installs from this browser'**
  String get sharePageStep2;

  /// web page step 3
  ///
  /// In en, this message translates to:
  /// **'Open Kryfo and check the 4 words with your friend'**
  String get sharePageStep3;

  /// web page: label above the 4 English words
  ///
  /// In en, this message translates to:
  /// **'Your friend\'s Kryfo shows these 4 words'**
  String get sharePageWordsLabel;

  /// web page
  ///
  /// In en, this message translates to:
  /// **'Kryfo shows them when you first open it. Different words? Don\'t use it. Delete it.'**
  String get sharePageWordsLine;

  /// web page; AppVerifier is an app name; start and end are hex like 10928a61
  ///
  /// In en, this message translates to:
  /// **'Have AppVerifier? The fingerprint starts {start} and ends {end}.'**
  String sharePageVerifier(String start, String end);

  /// web page on an iPhone
  ///
  /// In en, this message translates to:
  /// **'This page has Kryfo for Android phones.'**
  String get sharePageIosA;

  /// web page on an iPhone
  ///
  /// In en, this message translates to:
  /// **'iPhones can only install apps from the App Store.'**
  String get sharePageIosB;

  /// first start of a copy from a friend: small label
  ///
  /// In en, this message translates to:
  /// **'Is this the real Kryfo?'**
  String get shareRxIsReal;

  /// headline; the *marked* words are amber and slanted
  ///
  /// In en, this message translates to:
  /// **'Compare these *4 words*'**
  String get shareRxCompare;

  /// receiver_check_screen.dart, under the headline: what the 4 words do and do not prove; never say "verified"
  ///
  /// In en, this message translates to:
  /// **'Your friend sees the same 4 words. They help you spot a mix-up. To be sure it\'s genuine, get it over your friend\'s own Wi-Fi or a cable.'**
  String get shareRxLine;

  /// receiver_check_screen.dart, green card: a fact about genuine copies, not a claim about this one
  ///
  /// In en, this message translates to:
  /// **'Same words on every Android copy from F-Droid, GitHub and kryfo.app'**
  String get shareRxSigned;

  /// under the green card
  ///
  /// In en, this message translates to:
  /// **'Different words? Don\'t use it. Delete it and get Kryfo again.'**
  String get shareRxDifferent;

  /// button: the words do not match
  ///
  /// In en, this message translates to:
  /// **'They don\'t'**
  String get shareRxTheyDont;

  /// button: the words match
  ///
  /// In en, this message translates to:
  /// **'They match'**
  String get shareRxTheyMatch;

  /// after the words matched; the *marked* word is amber and slanted
  ///
  /// In en, this message translates to:
  /// **'Welcome to *Kryfo*'**
  String get shareRxWelcome;

  /// under "Welcome to Kryfo"
  ///
  /// In en, this message translates to:
  /// **'The words match. Let\'s set it up.'**
  String get shareRxWelcomeLine;

  /// button: on to the onboarding
  ///
  /// In en, this message translates to:
  /// **'Set up Kryfo'**
  String get shareRxSetUp;

  /// No description provided for @shareGiveOfflinePc.
  ///
  /// In en, this message translates to:
  /// **'Give it to them offline, from this computer'**
  String get shareGiveOfflinePc;

  /// No description provided for @shareKryfoWindows.
  ///
  /// In en, this message translates to:
  /// **'Kryfo for Windows'**
  String get shareKryfoWindows;

  /// No description provided for @shareKryfoLinux.
  ///
  /// In en, this message translates to:
  /// **'Kryfo for Linux'**
  String get shareKryfoLinux;

  /// No description provided for @shareKryfoAndroid.
  ///
  /// In en, this message translates to:
  /// **'Kryfo for Android phones'**
  String get shareKryfoAndroid;

  /// No description provided for @shareDeskPickLine.
  ///
  /// In en, this message translates to:
  /// **'Give Kryfo to people near you, straight from this computer. No app store, nobody in between.'**
  String get shareDeskPickLine;

  /// No description provided for @shareDeskSmallWifi.
  ///
  /// In en, this message translates to:
  /// **'Make a small Wi-Fi'**
  String get shareDeskSmallWifi;

  /// No description provided for @shareDeskSmallHintWin.
  ///
  /// In en, this message translates to:
  /// **'Just for this computer and theirs, the safest way in public places. If Windows can\'t make it, we open its hotspot settings.'**
  String get shareDeskSmallHintWin;

  /// No description provided for @shareDeskSmallHintLinux.
  ///
  /// In en, this message translates to:
  /// **'Just for this computer and theirs, the safest way in public places.'**
  String get shareDeskSmallHintLinux;

  /// No description provided for @shareDeskLan.
  ///
  /// In en, this message translates to:
  /// **'On this Wi-Fi or network'**
  String get shareDeskLan;

  /// No description provided for @shareDeskLanHint.
  ///
  /// In en, this message translates to:
  /// **'For other computers. They open a link, then download.'**
  String get shareDeskLanHint;

  /// computer share on a shared network: where Android phones get it instead (this computer can make a small Wi-Fi)
  ///
  /// In en, this message translates to:
  /// **'Android phones get it from a small Wi-Fi or a USB stick, so nobody on this network can swap the file.'**
  String get shareDeskLanPhones;

  /// computer share on a shared network: where Android phones get it instead (this computer cannot make a small Wi-Fi)
  ///
  /// In en, this message translates to:
  /// **'Android phones get it from a USB stick, so nobody on this network can swap the file.'**
  String get shareDeskLanPhonesUsb;

  /// web page an Android phone sees when a computer shares on a shared network
  ///
  /// In en, this message translates to:
  /// **'This computer gives out Kryfo for Android only on its own Wi-Fi or a USB stick, so nobody on a shared network can swap the file. Ask your friend for one of those.'**
  String get sharePageAndroidLan;

  /// computer, saving to a folder: sheet title when files with the same names are already there
  ///
  /// In en, this message translates to:
  /// **'Replace files with the same name?'**
  String get shareDeskReplaceHead;

  /// under the title; the names follow in a list
  ///
  /// In en, this message translates to:
  /// **'This folder already has files with these names. Kryfo\'s copies take their place.'**
  String get shareDeskReplaceLine;

  /// button: replace those files
  ///
  /// In en, this message translates to:
  /// **'Replace'**
  String get shareDeskReplace;

  /// No description provided for @shareDeskUsb.
  ///
  /// In en, this message translates to:
  /// **'Save to a USB stick or folder'**
  String get shareDeskUsb;

  /// No description provided for @shareDeskWhat.
  ///
  /// In en, this message translates to:
  /// **'What this computer shares'**
  String get shareDeskWhat;

  /// No description provided for @shareDeskReady.
  ///
  /// In en, this message translates to:
  /// **'Ready'**
  String get shareDeskReady;

  /// No description provided for @shareDeskNoCopy.
  ///
  /// In en, this message translates to:
  /// **'No copy of its installer on this computer yet'**
  String get shareDeskNoCopy;

  /// No description provided for @shareDeskAndroidRow.
  ///
  /// In en, this message translates to:
  /// **'Android phones'**
  String get shareDeskAndroidRow;

  /// No description provided for @shareDeskAndroidGet.
  ///
  /// In en, this message translates to:
  /// **'Not on this computer yet. Get it once, over Tor.'**
  String get shareDeskAndroidGet;

  /// No description provided for @shareDeskMakingLine.
  ///
  /// In en, this message translates to:
  /// **'Just for this computer and their phone. A few seconds.'**
  String get shareDeskMakingLine;

  /// No description provided for @shareDeskOnlyTwo.
  ///
  /// In en, this message translates to:
  /// **'Only for this computer and their phone. It isn\'t connected to the internet.'**
  String get shareDeskOnlyTwo;

  /// No description provided for @shareDeskOnlineLine.
  ///
  /// In en, this message translates to:
  /// **'Only for this computer and their phone. While they\'re joined, they can use this computer\'s internet.'**
  String get shareDeskOnlineLine;

  /// No description provided for @shareDeskLeftWifi.
  ///
  /// In en, this message translates to:
  /// **'This computer left its own Wi-Fi for this. It joins it again when you stop sharing.'**
  String get shareDeskLeftWifi;

  /// No description provided for @shareDeskStepWin.
  ///
  /// In en, this message translates to:
  /// **'Step 1 of 2 · Windows hotspot'**
  String get shareDeskStepWin;

  /// No description provided for @shareDeskTurnOnWin.
  ///
  /// In en, this message translates to:
  /// **'Turn on Mobile hotspot in Windows'**
  String get shareDeskTurnOnWin;

  /// No description provided for @shareDeskWinLine.
  ///
  /// In en, this message translates to:
  /// **'This computer\'s Wi-Fi can\'t make one for Kryfo. Windows can, with one switch.'**
  String get shareDeskWinLine;

  /// No description provided for @shareDeskWinStep2.
  ///
  /// In en, this message translates to:
  /// **'Turn on Mobile hotspot'**
  String get shareDeskWinStep2;

  /// No description provided for @shareDeskWinOn.
  ///
  /// In en, this message translates to:
  /// **'Mobile hotspot is on'**
  String get shareDeskWinOn;

  /// No description provided for @shareDeskWinWaiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting for Mobile hotspot'**
  String get shareDeskWinWaiting;

  /// No description provided for @shareDeskWinJoin.
  ///
  /// In en, this message translates to:
  /// **'They join it with the name and password Windows shows there. If this computer is online, they can use its internet while joined.'**
  String get shareDeskWinJoin;

  /// No description provided for @shareDeskOnWifi.
  ///
  /// In en, this message translates to:
  /// **'On this Wi-Fi'**
  String get shareDeskOnWifi;

  /// No description provided for @shareDeskFirewall.
  ///
  /// In en, this message translates to:
  /// **'Windows asks to let Kryfo reach this network. Choose private networks.'**
  String get shareDeskFirewall;

  /// No description provided for @shareDeskOnlyNetwork.
  ///
  /// In en, this message translates to:
  /// **'Only on this network. Not reachable from the internet.'**
  String get shareDeskOnlyNetwork;

  /// No description provided for @shareDeskOnlySmall.
  ///
  /// In en, this message translates to:
  /// **'Only on this small Wi-Fi.'**
  String get shareDeskOnlySmall;

  /// No description provided for @shareDeskNewLink.
  ///
  /// In en, this message translates to:
  /// **'The link is new every time you open this.'**
  String get shareDeskNewLink;

  /// No description provided for @shareDeskPublicHint.
  ///
  /// In en, this message translates to:
  /// **'In a café or other public Wi-Fi, make a small Wi-Fi or use a USB stick instead.'**
  String get shareDeskPublicHint;

  /// No description provided for @shareDeskPublicHintUsb.
  ///
  /// In en, this message translates to:
  /// **'In a café or other public Wi-Fi, use a USB stick instead.'**
  String get shareDeskPublicHintUsb;

  /// No description provided for @shareDeskCanGet.
  ///
  /// In en, this message translates to:
  /// **'What they can get · check the 4 words'**
  String get shareDeskCanGet;

  /// No description provided for @shareDeskStartsWith.
  ///
  /// In en, this message translates to:
  /// **'{command} starts with {hex}'**
  String shareDeskStartsWith(String command, String hex);

  /// No description provided for @shareDeskSameAndroid.
  ///
  /// In en, this message translates to:
  /// **'Same words on every Android copy from F-Droid, GitHub and kryfo.app'**
  String get shareDeskSameAndroid;

  /// No description provided for @shareDeskPhonesSee.
  ///
  /// In en, this message translates to:
  /// **'Phones that open the link see \"This computer has {name} only\".'**
  String shareDeskPhonesSee(String name);

  /// No description provided for @shareDeskKeepOpen.
  ///
  /// In en, this message translates to:
  /// **'Keep this window open until they\'re done.'**
  String get shareDeskKeepOpen;

  /// No description provided for @shareDeskBlockedHead.
  ///
  /// In en, this message translates to:
  /// **'The other device can\'t reach this computer'**
  String get shareDeskBlockedHead;

  /// No description provided for @shareDeskBlockedWin.
  ///
  /// In en, this message translates to:
  /// **'Check you\'re both on the same Wi-Fi. If Windows asked about Kryfo, allow it on private networks.'**
  String get shareDeskBlockedWin;

  /// No description provided for @shareDeskBlockedLinux.
  ///
  /// In en, this message translates to:
  /// **'A firewall on this computer may be blocking Kryfo. Allow it, or use a USB stick.'**
  String get shareDeskBlockedLinux;

  /// No description provided for @shareDeskUseUsb.
  ///
  /// In en, this message translates to:
  /// **'Use a USB stick instead'**
  String get shareDeskUseUsb;

  /// No description provided for @shareDeskUseUsbShort.
  ///
  /// In en, this message translates to:
  /// **'Use a USB stick'**
  String get shareDeskUseUsbShort;

  /// No description provided for @shareDeskPublicHead.
  ///
  /// In en, this message translates to:
  /// **'This network can\'t be used for sharing'**
  String get shareDeskPublicHead;

  /// No description provided for @shareDeskPublicLine.
  ///
  /// In en, this message translates to:
  /// **'Here this computer can be reached from the internet, so Kryfo won\'t open a page on it. Make a small Wi-Fi or use a USB stick instead.'**
  String get shareDeskPublicLine;

  /// No description provided for @shareDeskPublicLineUsb.
  ///
  /// In en, this message translates to:
  /// **'Here this computer can be reached from the internet, so Kryfo won\'t open a page on it. Use a USB stick instead.'**
  String get shareDeskPublicLineUsb;

  /// No description provided for @shareDeskOfflineHead.
  ///
  /// In en, this message translates to:
  /// **'This computer isn\'t on a network'**
  String get shareDeskOfflineHead;

  /// No description provided for @shareDeskOfflineLine.
  ///
  /// In en, this message translates to:
  /// **'Join a Wi-Fi, make a small Wi-Fi, or use a USB stick.'**
  String get shareDeskOfflineLine;

  /// No description provided for @shareDeskOfflineLineUsb.
  ///
  /// In en, this message translates to:
  /// **'Join a Wi-Fi or a network, or use a USB stick.'**
  String get shareDeskOfflineLineUsb;

  /// No description provided for @shareDeskFailedHead.
  ///
  /// In en, this message translates to:
  /// **'This computer didn\'t start the Wi-Fi'**
  String get shareDeskFailedHead;

  /// No description provided for @shareDeskFailedLine.
  ///
  /// In en, this message translates to:
  /// **'Its Wi-Fi may be busy or switched off. Try again, or share on this Wi-Fi instead.'**
  String get shareDeskFailedLine;

  /// No description provided for @shareDeskNoPageHead.
  ///
  /// In en, this message translates to:
  /// **'Kryfo couldn\'t open its page'**
  String get shareDeskNoPageHead;

  /// No description provided for @shareDeskNoPageLine.
  ///
  /// In en, this message translates to:
  /// **'Try again. If it keeps happening, use a USB stick.'**
  String get shareDeskNoPageLine;

  /// No description provided for @shareDeskPageOff.
  ///
  /// In en, this message translates to:
  /// **'The page is off and its port is closed.'**
  String get shareDeskPageOff;

  /// No description provided for @shareDeskWinOffLine.
  ///
  /// In en, this message translates to:
  /// **'Kryfo\'s page is off. Turn off Mobile hotspot in Windows settings when you\'re done.'**
  String get shareDeskWinOffLine;

  /// No description provided for @shareDeskStoppedZero.
  ///
  /// In en, this message translates to:
  /// **'Nobody downloaded this time. The page is off and its port is closed.'**
  String get shareDeskStoppedZero;

  /// No description provided for @shareDeskUsbLine.
  ///
  /// In en, this message translates to:
  /// **'Pick what to save, then the stick or folder. A short note with the 4 words goes with it.'**
  String get shareDeskUsbLine;

  /// No description provided for @shareDeskNoteHint.
  ///
  /// In en, this message translates to:
  /// **'The 4 words and the hash commands'**
  String get shareDeskNoteHint;

  /// No description provided for @shareDeskTotal.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get shareDeskTotal;

  /// No description provided for @shareDeskChooseFolder.
  ///
  /// In en, this message translates to:
  /// **'Choose a folder'**
  String get shareDeskChooseFolder;

  /// No description provided for @shareDeskOpenFolder.
  ///
  /// In en, this message translates to:
  /// **'Open folder'**
  String get shareDeskOpenFolder;

  /// No description provided for @shareDeskSavedLater.
  ///
  /// In en, this message translates to:
  /// **'Whoever gets it later: check the file\'s 4 words or hash against the note before they run it.'**
  String get shareDeskSavedLater;

  /// No description provided for @shareDeskSpaceFewer.
  ///
  /// In en, this message translates to:
  /// **'Untick a file or pick another place.'**
  String get shareDeskSpaceFewer;

  /// No description provided for @shareDeskSpaceOther.
  ///
  /// In en, this message translates to:
  /// **'Pick another place.'**
  String get shareDeskSpaceOther;

  /// No description provided for @shareDeskPickFewer.
  ///
  /// In en, this message translates to:
  /// **'Pick fewer files'**
  String get shareDeskPickFewer;

  /// No description provided for @shareDeskNoteTitle.
  ///
  /// In en, this message translates to:
  /// **'Kryfo {version}, passed on offline'**
  String shareDeskNoteTitle(String version);

  /// No description provided for @shareDeskNoteCheck.
  ///
  /// In en, this message translates to:
  /// **'Check a file before you run or install it. A computer file\'s SHA-256 hash starts with the same letters as below. An Android file shows its 4 words when Kryfo first opens.'**
  String get shareDeskNoteCheck;

  /// No description provided for @shareDeskNoCopyHead.
  ///
  /// In en, this message translates to:
  /// **'This computer has no copy of its installer yet'**
  String get shareDeskNoCopyHead;

  /// No description provided for @shareDeskNoCopyWin.
  ///
  /// In en, this message translates to:
  /// **'Kryfo keeps one when it\'s installed with the setup file. Zip and older installs have none.'**
  String get shareDeskNoCopyWin;

  /// No description provided for @shareDeskNoCopyLinux.
  ///
  /// In en, this message translates to:
  /// **'Kryfo keeps one when install.sh is given the tar.gz it came from.'**
  String get shareDeskNoCopyLinux;

  /// No description provided for @shareDeskStillAndroid.
  ///
  /// In en, this message translates to:
  /// **'It can still hand out Kryfo for Android phones.'**
  String get shareDeskStillAndroid;

  /// No description provided for @shareDeskGetAndroidLine.
  ///
  /// In en, this message translates to:
  /// **'It can hand out Kryfo for Android phones once you get it, over Tor.'**
  String get shareDeskGetAndroidLine;

  /// No description provided for @shareDeskGetAndroid.
  ///
  /// In en, this message translates to:
  /// **'Get the Android version'**
  String get shareDeskGetAndroid;

  /// No description provided for @shareDeskOtherTitle.
  ///
  /// In en, this message translates to:
  /// **'Get the other versions'**
  String get shareDeskOtherTitle;

  /// No description provided for @shareDeskOtherHead.
  ///
  /// In en, this message translates to:
  /// **'Get them *over Tor*'**
  String get shareDeskOtherHead;

  /// No description provided for @shareDeskOtherHeadRunning.
  ///
  /// In en, this message translates to:
  /// **'Getting them *over Tor*'**
  String get shareDeskOtherHeadRunning;

  /// No description provided for @shareDeskOtherLine.
  ///
  /// In en, this message translates to:
  /// **'From Kryfo\'s release page. Each file is checked against Kryfo\'s checksums and signing key before it\'s kept.'**
  String get shareDeskOtherLine;

  /// No description provided for @shareDeskOtherKeep.
  ///
  /// In en, this message translates to:
  /// **'You can keep using Kryfo meanwhile.'**
  String get shareDeskOtherKeep;

  /// No description provided for @shareDeskOtherTor.
  ///
  /// In en, this message translates to:
  /// **'Only the files of this Kryfo version. Nothing starts by itself.'**
  String get shareDeskOtherTor;

  /// No description provided for @shareDeskAlready.
  ///
  /// In en, this message translates to:
  /// **'Already on this computer · {size}'**
  String shareDeskAlready(String size);

  /// No description provided for @shareDeskAndroidMost.
  ///
  /// In en, this message translates to:
  /// **'Android · most phones'**
  String get shareDeskAndroidMost;

  /// No description provided for @shareDeskAndroidOlder.
  ///
  /// In en, this message translates to:
  /// **'Android · older phones'**
  String get shareDeskAndroidOlder;

  /// No description provided for @shareDeskMostHint.
  ///
  /// In en, this message translates to:
  /// **'The smaller file, for most phones'**
  String get shareDeskMostHint;

  /// No description provided for @shareDeskChecked.
  ///
  /// In en, this message translates to:
  /// **'Checked'**
  String get shareDeskChecked;

  /// No description provided for @shareDeskNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get shareDeskNext;

  /// No description provided for @shareDeskNotKept.
  ///
  /// In en, this message translates to:
  /// **'Not kept'**
  String get shareDeskNotKept;

  /// No description provided for @shareDeskConnecting.
  ///
  /// In en, this message translates to:
  /// **'Connecting over Tor'**
  String get shareDeskConnecting;

  /// No description provided for @shareDeskOf.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total}'**
  String shareDeskOf(int done, String total);

  /// No description provided for @shareDeskFetchSig.
  ///
  /// In en, this message translates to:
  /// **'Not signed by Kryfo, so it was deleted'**
  String get shareDeskFetchSig;

  /// No description provided for @shareDeskFetchHash.
  ///
  /// In en, this message translates to:
  /// **'Didn\'t match Kryfo\'s checksums, so it was deleted'**
  String get shareDeskFetchHash;

  /// No description provided for @shareDeskFetchSpace.
  ///
  /// In en, this message translates to:
  /// **'Not enough space on this computer'**
  String get shareDeskFetchSpace;

  /// No description provided for @shareDeskFetchNet.
  ///
  /// In en, this message translates to:
  /// **'The connection dropped. Try again to go on from where it stopped.'**
  String get shareDeskFetchNet;

  /// No description provided for @shareDeskStoppedGetting.
  ///
  /// In en, this message translates to:
  /// **'Stopped. Try again to go on from where it stopped.'**
  String get shareDeskStoppedGetting;

  /// No description provided for @shareDeskGetThem.
  ///
  /// In en, this message translates to:
  /// **'Get them'**
  String get shareDeskGetThem;

  /// No description provided for @shareDeskStopGetting.
  ///
  /// In en, this message translates to:
  /// **'Stop getting them'**
  String get shareDeskStopGetting;

  /// No description provided for @sharePageDownloadNamed.
  ///
  /// In en, this message translates to:
  /// **'Download {name} · {size}'**
  String sharePageDownloadNamed(String name, String size);

  /// No description provided for @sharePageAlsoHere.
  ///
  /// In en, this message translates to:
  /// **'Also here:'**
  String get sharePageAlsoHere;

  /// No description provided for @sharePageBeforeRun.
  ///
  /// In en, this message translates to:
  /// **'Before you run it'**
  String get sharePageBeforeRun;

  /// No description provided for @sharePageCheckPs.
  ///
  /// In en, this message translates to:
  /// **'Check the file in PowerShell:'**
  String get sharePageCheckPs;

  /// No description provided for @sharePageCheckTerm.
  ///
  /// In en, this message translates to:
  /// **'Check the file in a terminal:'**
  String get sharePageCheckTerm;

  /// No description provided for @sharePageHashStarts.
  ///
  /// In en, this message translates to:
  /// **'The hash starts with {hex}. Your friend\'s screen shows the same, with these 4 words:'**
  String sharePageHashStarts(String hex);

  /// No description provided for @sharePageSmartScreen.
  ///
  /// In en, this message translates to:
  /// **'Windows may say it protected your PC. Choose More info, then Run anyway.'**
  String get sharePageSmartScreen;

  /// No description provided for @sharePageDiffStart.
  ///
  /// In en, this message translates to:
  /// **'Different start? Don\'t run it. Delete it.'**
  String get sharePageDiffStart;

  /// No description provided for @sharePageOnlyComputer.
  ///
  /// In en, this message translates to:
  /// **'This computer has {name} only.'**
  String sharePageOnlyComputer(String name);

  /// No description provided for @sharePageAskAndroid.
  ///
  /// In en, this message translates to:
  /// **'Ask your friend to get the Android version first, or to send you the app file another way.'**
  String get sharePageAskAndroid;

  /// after "They don't"
  ///
  /// In en, this message translates to:
  /// **'Don\'t use this copy'**
  String get shareRxBadHead;

  /// after "They don't"
  ///
  /// In en, this message translates to:
  /// **'Delete it now. Then get Kryfo from kryfo.app, F-Droid, or a friend you trust.'**
  String get shareRxBadLine;

  /// button: opens Android's page for the app, where it can be uninstalled
  ///
  /// In en, this message translates to:
  /// **'Delete this app'**
  String get shareRxDelete;

  /// button
  ///
  /// In en, this message translates to:
  /// **'Compare again'**
  String get shareRxCompareAgain;

  /// rose headline: the signing key is not Kryfo's
  ///
  /// In en, this message translates to:
  /// **'This copy isn\'t signed by Kryfo'**
  String get shareRxRedHead;

  /// under the rose headline
  ///
  /// In en, this message translates to:
  /// **'Its 4 words aren\'t Kryfo\'s. Don\'t use it. Delete it and get Kryfo again.'**
  String get shareRxRedLine;

  /// rose card; words are the 4 English words, shown in bold
  ///
  /// In en, this message translates to:
  /// **'Kryfo\'s own words are {words}, on every copy from F-Droid, GitHub and kryfo.app.'**
  String shareRxRedCard(String words);

  /// the way that sends the app file through Android's share sheet; also a sheet title
  ///
  /// In en, this message translates to:
  /// **'Send the app file'**
  String get shareAppFile;

  /// under "Same 4 words?"
  ///
  /// In en, this message translates to:
  /// **'Ask them to read out the 4 words their Kryfo shows. These are yours.'**
  String get shareWordsAskLine;

  /// toast after an album's photos were all saved to the device. n is count written in the language's digits
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{{n} photo saved} other{{n} photos saved}}'**
  String mediaSetPhotosSaved(int count, String n);

  /// toast after an album's videos were all saved to the device. n is count written in the language's digits
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{{n} video saved} other{{n} videos saved}}'**
  String mediaSetVideosSaved(int count, String n);

  /// toast after an album's photos and videos (both kinds) were all saved. n is count written in the language's digits, always 2 or more
  ///
  /// In en, this message translates to:
  /// **'{count, plural, other{{n} photos and videos saved}}'**
  String mediaSetItemsSaved(int count, String n);

  /// toast when only some of an album's photos and videos were saved. saved and total are numbers in the language's digits
  ///
  /// In en, this message translates to:
  /// **'Saved {saved} of {total}. Open the others in the viewer to save them.'**
  String mediaSetSavedSome(String saved, String total);

  /// in the sending sheet's tray, after the count: about how big the picks go when a video is made smaller. size is like 2.4 MB
  ///
  /// In en, this message translates to:
  /// **'about {size}'**
  String photoQualityAbout(String size);

  /// voice transcription settings: heading over the card that explains how it works
  ///
  /// In en, this message translates to:
  /// **'How it works'**
  String get voiceHowTitle;

  /// voice transcription explainer: what it does
  ///
  /// In en, this message translates to:
  /// **'Voice messages turn into text you can read, right under each one.'**
  String get voiceHowWhat;

  /// voice transcription explainer: where it runs, on a phone
  ///
  /// In en, this message translates to:
  /// **'It all runs on this phone, even with no internet. Nothing you hear is sent anywhere.'**
  String get voiceHowHere;

  /// voice transcription explainer: where it runs, on a computer
  ///
  /// In en, this message translates to:
  /// **'It all runs on this computer, even with no internet. Nothing you hear is sent anywhere.'**
  String get voiceHowHereDesk;

  /// voice transcription explainer: why the speech model is big and how it downloads. size is like 60 MB. Whisper is the model's name, never translated
  ///
  /// In en, this message translates to:
  /// **'The speech model, Whisper, is about {size}. That is what lets it understand many languages offline. It downloads once, on Wi-Fi only unless you change that.'**
  String voiceHowSize(String size);

  /// voice transcription explainer: how to delete the model. model is the name of the Speech model card, as written above it
  ///
  /// In en, this message translates to:
  /// **'To delete it, tap the bin next to {model}. Transcripts already made stay.'**
  String voiceHowDelete(String model);

  /// computer toast once it caught up after opening: the new messages, all in one chat. n is the count in the language's digits
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{{n} new message} other{{n} new messages}}'**
  String deskCatchUpOne(int count, String n);

  /// computer toast once it caught up after opening: new messages in two or more chats. count is the number of chats (2 or more); m and c are the message and chat counts in the language's digits
  ///
  /// In en, this message translates to:
  /// **'{count, plural, other{{m} new messages in {c} chats}}'**
  String deskCatchUpMany(int count, String m, String c);

  /// computer settings row and sheet title: what closing the window does
  ///
  /// In en, this message translates to:
  /// **'When I close the window'**
  String get desktopCloseRow;

  /// choice for what closing the window does: Kryfo keeps running in the tray. short, also the row's value
  ///
  /// In en, this message translates to:
  /// **'Keep running'**
  String get desktopCloseKeep;

  /// choice for what closing the window does: Kryfo quits. short, also the row's value
  ///
  /// In en, this message translates to:
  /// **'Quit Kryfo'**
  String get desktopCloseQuit;

  /// under Keep running in the close-window sheet
  ///
  /// In en, this message translates to:
  /// **'Kryfo stays in the tray and messages keep arriving.'**
  String get desktopCloseKeepLine;

  /// under Quit Kryfo in the close-window sheet
  ///
  /// In en, this message translates to:
  /// **'Kryfo closes. Messages arrive when you open it again.'**
  String get desktopCloseQuitLine;

  /// computer settings switch on Windows: Kryfo starts in the tray when you sign in to Windows
  ///
  /// In en, this message translates to:
  /// **'Start Kryfo with Windows'**
  String get desktopStartRowWindows;

  /// the way that sends the app file in a kryfo chat; also the sheet title
  ///
  /// In en, this message translates to:
  /// **'Send in a Kryfo chat'**
  String get shareInChat;

  /// hint under "Send in a Kryfo chat": only contacts on the latest version can take it
  ///
  /// In en, this message translates to:
  /// **'To a contact on the latest Kryfo, who can pass it on'**
  String get shareInChatHint;

  /// send in a chat sheet: why this one file may be bigger than the chat limit
  ///
  /// In en, this message translates to:
  /// **'Files stop at 50 MB. Kryfo\'s own app file is the one that may go past it.'**
  String get shareChatLimit;

  /// the app file card in a chat, once checked; version like 0.6.4
  ///
  /// In en, this message translates to:
  /// **'Kryfo {version} for Android'**
  String shareChatAppTitle(String version);

  /// the app file card before it is downloaded and checked: no version shown yet
  ///
  /// In en, this message translates to:
  /// **'Kryfo for Android'**
  String get shareChatAppPlain;

  /// under a contact who cannot take the app file (older Kryfo); yellow
  ///
  /// In en, this message translates to:
  /// **'Needs the latest Kryfo'**
  String get shareChatNeedsLatest;

  /// toast on tapping that contact; name is their name or three words
  ///
  /// In en, this message translates to:
  /// **'{name} needs the latest Kryfo to get this. Once they update, try again.'**
  String shareChatNeedsLatestLine(String name);

  /// under a contact whose Kryfo version is not known yet: it shows once they send a message
  ///
  /// In en, this message translates to:
  /// **'Kryfo sees their version once they write to you'**
  String get shareChatUnknown;

  /// toast on tapping that contact; name is their name or three words
  ///
  /// In en, this message translates to:
  /// **'Kryfo sees which version {name} has once they write to you. Then try again.'**
  String shareChatUnknownLine(String name);

  /// under a contact whose Kryfo is a store or computer build, which never takes the app file; yellow, and the toast on tapping them
  ///
  /// In en, this message translates to:
  /// **'Their Kryfo can\'t take app files'**
  String get shareChatCantTake;

  /// a linked computer, in place of a received Kryfo app file: only the phone keeps it
  ///
  /// In en, this message translates to:
  /// **'Open it on your phone'**
  String get shareChatOnPhone;

  /// toast: the app file did not pass the signature check, so it is not sent or passed on
  ///
  /// In en, this message translates to:
  /// **'Kryfo couldn\'t confirm this copy\'s signature, so it stays here.'**
  String get shareChatNotSent;

  /// progress under the sent app file; numbers are megabytes
  ///
  /// In en, this message translates to:
  /// **'Sending · {done} of {total} MB'**
  String shareChatSending(int done, int total);

  /// button on the received app file; size like "92 MB"
  ///
  /// In en, this message translates to:
  /// **'Download · {size}'**
  String shareChatDownload(String size);

  /// progress under the app file coming in; numbers are megabytes
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} MB'**
  String shareChatProgress(int done, int total);

  /// the phone is too full for the app file; sizes like "92 MB"
  ///
  /// In en, this message translates to:
  /// **'Not enough space. It needs {need}, {free} is free.'**
  String shareChatNoSpace(String need, String free);

  /// the checked app file's 4 words, in English, separated by spaces
  ///
  /// In en, this message translates to:
  /// **'Its 4 words: {words}'**
  String shareChatWords(String words);

  /// button: save the received app file where the person picks
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get shareChatSave;

  /// button: open Share Kryfo offline with the received app file
  ///
  /// In en, this message translates to:
  /// **'Pass it on'**
  String get shareChatPass;

  /// under the received app file: Kryfo cannot install apps itself
  ///
  /// In en, this message translates to:
  /// **'Saved files install from your Files app.'**
  String get shareChatInstallLine;

  /// line added to a message whose app file failed the signature check and was deleted
  ///
  /// In en, this message translates to:
  /// **'This file wasn\'t signed by Kryfo, so Kryfo deleted it.'**
  String get shareChatRefused;

  /// screens/home_screen.dart: a linked computer its phone has not confirmed yet, card title
  ///
  /// In en, this message translates to:
  /// **'Confirm on your phone'**
  String get linkConfirmTitle;

  /// screens/home_screen.dart: the same card, what to do on the phone
  ///
  /// In en, this message translates to:
  /// **'Open Kryfo on your phone. Once it confirms this computer is still linked, your messages send from here.'**
  String get linkConfirmLine;

  /// screens/link_screens.dart: the plain warning on the phone before it confirms the numbers of a computer being linked
  ///
  /// In en, this message translates to:
  /// **'Only link a computer you own and have in front of you. Anyone you link can read and send all your messages.'**
  String get devicesLinkOwnWarning;

  /// a computer was just linked to the account: home card title and notification title
  ///
  /// In en, this message translates to:
  /// **'New computer linked'**
  String get devicesNewComputerNotice;

  /// notifications.dart: the notification on the phone after a computer was linked
  ///
  /// In en, this message translates to:
  /// **'It can read and send your messages. If it isn\'t yours, open Kryfo and remove it.'**
  String get devicesNewComputerShade;

  /// home and note to self: the notes reach the phone and every linked computer
  ///
  /// In en, this message translates to:
  /// **'Synced with your devices'**
  String get notesSyncedWithDevices;

  /// widgets/update_card.dart: computer only, card title once the update is downloaded and checked
  ///
  /// In en, this message translates to:
  /// **'Kryfo {version} is ready'**
  String pcUpdateReadyTitle(String version);

  /// widgets/update_card.dart: computer only, line under the title; Update quits, installs and reopens Kryfo
  ///
  /// In en, this message translates to:
  /// **'Downloaded and checked. Kryfo restarts to update.'**
  String get pcUpdateReadyLine;

  /// widgets/update_card.dart: computer only, button that installs the downloaded update
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get pcUpdateNow;

  /// widgets/update_card.dart: computer only, button that hides the card until the next start
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get pcUpdateLater;

  /// widgets/update_card.dart: computer only, the download did not match the signed sums and was refused
  ///
  /// In en, this message translates to:
  /// **'This download didn\'t match the signed release, so nothing was installed. Get Kryfo from the download page.'**
  String get pcUpdateRefused;

  /// widgets/update_card.dart: linux only, the app's folder cannot be written, the download page opens
  ///
  /// In en, this message translates to:
  /// **'Kryfo can\'t update its own folder here. The download page has the new version.'**
  String get pcUpdateNoFolder;

  /// widgets/update_card.dart: computer only, the installer could not be started
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t start the update. Try again in a moment.'**
  String get pcUpdateCouldNotStart;

  /// add someone sheet: the row that opens find by @name (an exact lookup of one public name)
  ///
  /// In en, this message translates to:
  /// **'Find by @name'**
  String get findNameRow;

  /// add someone sheet: the line under find by @name, what it does
  ///
  /// In en, this message translates to:
  /// **'Look someone up by their public name'**
  String get findNameRowLine;

  /// find by @name: the field hint after the fixed @; a public name is a-z, 0-9 and _, so it stays as is
  ///
  /// In en, this message translates to:
  /// **'name'**
  String get findNameHint;

  /// find by @name and search: shown while fewer than 3 letters or digits are typed; nothing is asked yet
  ///
  /// In en, this message translates to:
  /// **'Type at least 3 letters or digits'**
  String get findNameShort;

  /// screens/settings_screen.dart: last line of the Your protections card, opens the in-app screen of what each protection cannot stop; also that screen's title
  ///
  /// In en, this message translates to:
  /// **'What Kryfo can\'t stop'**
  String get settingsCantStop;

  /// screens/cant_stop_screen.dart: the screen's first line, the site's threat.cant.lede
  ///
  /// In en, this message translates to:
  /// **'Every feature in Kryfo does what it says. This is where each one ends.'**
  String get cantStopLede;

  /// screens/cant_stop_screen.dart: the site's threat.cant.shots.h
  ///
  /// In en, this message translates to:
  /// **'Screenshot blocking in chats, groups and rooms'**
  String get cantStopShotsHead;

  /// screens/cant_stop_screen.dart: the site's threat.cant.shots.a11y
  ///
  /// In en, this message translates to:
  /// **'Apps you allowed to read the screen (accessibility apps) can still read the chat.'**
  String get cantStopShotsA11y;

  /// screens/cant_stop_screen.dart: the site's threat.cant.shots.mod
  ///
  /// In en, this message translates to:
  /// **'A rooted or modified phone, or a copy of Kryfo changed to ignore the block.'**
  String get cantStopShotsMod;

  /// screens/cant_stop_screen.dart: the site's threat.cant.shots.desk
  ///
  /// In en, this message translates to:
  /// **'On Linux computers screenshots can\'t be blocked. On Windows, Block AI and screenshots covers it.'**
  String get cantStopShotsDesk;

  /// screens/cant_stop_screen.dart: the site's threat.cant.ai.h
  ///
  /// In en, this message translates to:
  /// **'Block AI and screenshots'**
  String get cantStopAiHead;

  /// screens/cant_stop_screen.dart: the site's threat.cant.ai.a11y
  ///
  /// In en, this message translates to:
  /// **'On Android 8 to 13, apps you gave screen access to (accessibility) can still read Kryfo. From Android 14, only real accessibility tools like TalkBack can.'**
  String get cantStopAiA11y;

  /// screens/cant_stop_screen.dart: the site's threat.cant.ai.gemini
  ///
  /// In en, this message translates to:
  /// **'Gemini\'s newer screen automation (Android 16, some Pixel and Galaxy phones) only works in apps you pick, and Kryfo isn\'t one of them. We haven\'t been able to test it yet.'**
  String get cantStopAiGemini;

  /// screens/cant_stop_screen.dart: the site's threat.cant.ai.keyboard
  ///
  /// In en, this message translates to:
  /// **'Your keyboard app sees what you type, in Kryfo as in every app. Use a keyboard you trust.'**
  String get cantStopAiKeyboard;

  /// screens/cant_stop_screen.dart: the site's threat.cant.ai.desk
  ///
  /// In en, this message translates to:
  /// **'On Windows, Recall and screen capture are blocked. Linux can\'t block them.'**
  String get cantStopAiDesk;

  /// screens/cant_stop_screen.dart: the site's threat.cant.icon.h
  ///
  /// In en, this message translates to:
  /// **'Hiding the app icon'**
  String get cantStopIconHead;

  /// screens/cant_stop_screen.dart: the site's threat.cant.icon.apps
  ///
  /// In en, this message translates to:
  /// **'Other apps on your phone can still see that Kryfo is installed.'**
  String get cantStopIconApps;

  /// screens/cant_stop_screen.dart: the site's threat.cant.icon.android
  ///
  /// In en, this message translates to:
  /// **'Android\'s own dialogs and prompts may show its name.'**
  String get cantStopIconAndroid;

  /// screens/cant_stop_screen.dart: the site's threat.cant.device.h
  ///
  /// In en, this message translates to:
  /// **'Removing a linked device'**
  String get cantStopDeviceHead;

  /// screens/cant_stop_screen.dart: the site's threat.cant.device.kept
  ///
  /// In en, this message translates to:
  /// **'A device someone has tampered with may keep the messages it already has.'**
  String get cantStopDeviceKept;

  /// screens/cant_stop_screen.dart: the site's threat.cant.clean.h
  ///
  /// In en, this message translates to:
  /// **'Cleaning photos and videos'**
  String get cantStopCleanHead;

  /// screens/cant_stop_screen.dart: the site's threat.cant.clean.marks
  ///
  /// In en, this message translates to:
  /// **'Invisible watermarks and the camera sensor\'s own fingerprint stay in the picture.'**
  String get cantStopCleanMarks;

  /// screens/cant_stop_screen.dart: the site's threat.cant.clean.shown
  ///
  /// In en, this message translates to:
  /// **'What the picture shows (faces, places, reflections) stays too.'**
  String get cantStopCleanShown;

  /// screens/cant_stop_screen.dart: the site's threat.cant.pass.h
  ///
  /// In en, this message translates to:
  /// **'Passphrase on a computer'**
  String get cantStopPassHead;

  /// screens/cant_stop_screen.dart: the site's threat.cant.pass.guess
  ///
  /// In en, this message translates to:
  /// **'Someone who copies Kryfo\'s folder can try passphrases on their own computer. Four or more random words hold up; a short passphrase doesn\'t.'**
  String get cantStopPassGuess;

  /// screens/cant_stop_screen.dart: last line of the screen, opens kryfo.app/threat#cant-stop in the browser
  ///
  /// In en, this message translates to:
  /// **'Read it on kryfo.app'**
  String get cantStopOnSite;

  /// send sheet on a computer: videos are not made smaller there
  ///
  /// In en, this message translates to:
  /// **'Videos go in full quality from a computer.'**
  String get trayVideoDeskLine;

  /// toast: a file over 15 MB waited for Tor and Tor did not connect; its bubble can be tapped to try again
  ///
  /// In en, this message translates to:
  /// **'Big files go over Tor. Tap it to send once Tor is connected.'**
  String get fileNeedsTor;

  /// share_offline: the 32-bit app file (armeabi-v7a), offered next to the main one on every share screen, as on kryfo.app
  ///
  /// In en, this message translates to:
  /// **'Kryfo for older phones'**
  String get shareKryfoOlder;

  /// share_offline: one line under the two app files on every share screen and the download page
  ///
  /// In en, this message translates to:
  /// **'Pick the first one. If it won\'t install, try the other.'**
  String get sharePickFirst;

  /// share_offline: an app file and its size, as "Kryfo · 93 MB"
  ///
  /// In en, this message translates to:
  /// **'{name} · {size}'**
  String shareNameSize(String name, String size);

  /// share_offline: the button on the missing app file, gets it once over Tor before it can be shared
  ///
  /// In en, this message translates to:
  /// **'Get it first · {size}'**
  String shareGetFirst(String size);

  /// share_offline, computer: the hint under "Android · older phones" (the 32-bit file)
  ///
  /// In en, this message translates to:
  /// **'For phones the first one won\'t install on'**
  String get shareOlderHint;

  /// share_offline: getting the other app file stopped, the phone is full
  ///
  /// In en, this message translates to:
  /// **'Not enough space on this phone'**
  String get shareFetchSpacePhone;

  /// share_offline: the button on the missing app file before its real size is known (an estimate)
  ///
  /// In en, this message translates to:
  /// **'Get it first · about {size}'**
  String shareGetFirstAbout(String size);

  /// add sheet row, profile row and the card title: the offer of a public @name
  ///
  /// In en, this message translates to:
  /// **'Get an @name'**
  String get nameOfferTitle;

  /// add sheet row and profile row: the line under "Get an @name"
  ///
  /// In en, this message translates to:
  /// **'So people can add you by name'**
  String get nameOfferLine;

  /// profile: the line under your claimed @name
  ///
  /// In en, this message translates to:
  /// **'Your @name'**
  String get nameOfferYours;

  /// remove @name sheet: a second sentence, shown once the registry locks released names
  ///
  /// In en, this message translates to:
  /// **'Nobody can claim @{handle} for 30 days.'**
  String handleRemoveLock(Object handle);

  /// toast after an @name is removed
  ///
  /// In en, this message translates to:
  /// **'@{handle} removed'**
  String handleRemoved(Object handle);

  /// handle screen, show me in search switch off: what off means
  ///
  /// In en, this message translates to:
  /// **'Off: people can still add you by typing your exact @name.'**
  String get handleListOff;

  /// handle screen, show me in search switch on: what on means
  ///
  /// In en, this message translates to:
  /// **'On: your @name shows up when people type part of it in search.'**
  String get handleListOn;

  /// handle screen: the typed name is one this phone let go in the last 30 days; only it can claim it again
  ///
  /// In en, this message translates to:
  /// **'You let this go lately. Only you can take it back.'**
  String get handleTakeBack;

  /// screens/contact_screen.dart: section over the card with their three words and the safety number
  ///
  /// In en, this message translates to:
  /// **'Who they are'**
  String get contactWhoTheyAre;

  /// screens/contact_screen.dart: under their three words in that card
  ///
  /// In en, this message translates to:
  /// **'Their three words. The safety number proves it is them.'**
  String get contactWordsAreTheirs;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['am', 'ar', 'bn', 'de', 'en', 'es', 'fa', 'fr', 'hi', 'id', 'it', 'ja', 'ko', 'my', 'pl', 'pt', 'ru', 'tr', 'uk', 'ur', 'vi', 'zh'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {

  // Lookup logic when language+script codes are specified.
  switch (locale.languageCode) {
    case 'zh': {
  switch (locale.scriptCode) {
    case 'Hant': return AppLocalizationsZhHant();
   }
  break;
   }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'am': return AppLocalizationsAm();
    case 'ar': return AppLocalizationsAr();
    case 'bn': return AppLocalizationsBn();
    case 'de': return AppLocalizationsDe();
    case 'en': return AppLocalizationsEn();
    case 'es': return AppLocalizationsEs();
    case 'fa': return AppLocalizationsFa();
    case 'fr': return AppLocalizationsFr();
    case 'hi': return AppLocalizationsHi();
    case 'id': return AppLocalizationsId();
    case 'it': return AppLocalizationsIt();
    case 'ja': return AppLocalizationsJa();
    case 'ko': return AppLocalizationsKo();
    case 'my': return AppLocalizationsMy();
    case 'pl': return AppLocalizationsPl();
    case 'pt': return AppLocalizationsPt();
    case 'ru': return AppLocalizationsRu();
    case 'tr': return AppLocalizationsTr();
    case 'uk': return AppLocalizationsUk();
    case 'ur': return AppLocalizationsUr();
    case 'vi': return AppLocalizationsVi();
    case 'zh': return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
