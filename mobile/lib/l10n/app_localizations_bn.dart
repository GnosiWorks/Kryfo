// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bengali Bangla (`bn`).
class AppLocalizationsBn extends AppLocalizations {
  AppLocalizationsBn([String locale = 'bn']) : super(locale);

  @override
  String get atmosphereNone => 'কিছু না';

  @override
  String get atmosphereEmber => 'অঙ্গার';

  @override
  String get atmosphereDusk => 'গোধূলি';

  @override
  String get atmosphereMoss => 'শ্যাওলা';

  @override
  String get atmosphereRose => 'গোলাপ';

  @override
  String get atmosphereDots => 'বিন্দু';

  @override
  String get atmosphereGrid => 'গ্রিড';

  @override
  String get atmosphereWaves => 'ঢেউ';

  @override
  String get atmosphereDoodle => 'আঁকিবুঁকি';

  @override
  String get atmosphereRain => 'বৃষ্টি';

  @override
  String get atmosphereLateNight => 'গভীর রাত';

  @override
  String get atmosphereWarmAfternoon => 'উষ্ণ বিকেল';

  @override
  String get atmosphereSnow => 'তুষার';

  @override
  String get atmosphereDesert => 'মরুভূমি';

  @override
  String get atmospherePaper => 'কাগজ';

  @override
  String get accentYellow => 'হলুদ';

  @override
  String get accentGrey => 'ধূসর';

  @override
  String get accentPurple => 'বেগুনি';

  @override
  String get accentLime => 'লেবু সবুজ';

  @override
  String get accentVelvet => 'ভেলভেট';

  @override
  String get accentBlue => 'নীল';

  @override
  String get appearancePreview => 'এই রঙে আপনার চ্যাট দেখতে কেমন লাগবে';

  @override
  String get appearanceSampleIn => 'আজ রাতের প্ল্যান ঠিক আছে তো?';

  @override
  String get appearanceSampleOut => 'হ্যাঁ। আটটায়, সেই চেনা জায়গায়।';

  @override
  String get appearanceSampleButton => 'উত্তর দিন';

  @override
  String get appearanceAccentHint => 'বোতাম, আপনার নিজের মেসেজ আর লিংক এই রঙ পায়। অ্যাপের আইকন হলুদই থাকে।';

  @override
  String get appearanceChatWallpaper => 'চ্যাট ওয়ালপেপার';

  @override
  String get appearanceEveryChat => 'সব চ্যাট';

  @override
  String get appearanceWallpaperHint => 'কোনো চ্যাটের মেনু থেকে দেওয়া তার নিজের ওয়ালপেপার আগে আসে। ছবিগুলো এই ফোনেই থাকে, আপনার চ্যাটের সাথে এনক্রিপ্ট করা।';

  @override
  String get appearanceWallpaperHintDesk => 'কোনো চ্যাটের মেনু থেকে দেওয়া তার নিজের ওয়ালপেপার আগে আসে। ছবিগুলো এই কম্পিউটারেই থাকে, আপনার চ্যাটের সাথে এনক্রিপ্ট করা।';

  @override
  String get backupThatPassphraseDoesNot => 'এই পাসফ্রেজ দিয়ে ফাইলটি খোলে না';

  @override
  String get backupThatFileIsNot => 'এই ফাইলটি Kryfo-র ব্যাকআপ নয়';

  @override
  String get backupThisBackupIsFrom => 'এই ব্যাকআপ Kryfo-র নতুন সংস্করণ থেকে। অ্যাপ আপডেট করে আবার চেষ্টা করুন';

  @override
  String get backupThisFileIsDamaged => 'ফাইলটি নষ্ট হয়ে গেছে, পড়া যাচ্ছে না';

  @override
  String get backupTheRestoreStoppedPartway => 'রিস্টোর মাঝপথে থেমে গেছে';

  @override
  String get backupCouldNotMakeThe => 'চাবি তৈরি করা গেল না';

  @override
  String get contactCardMessageMeOn => 'আমাকে মেসেজ করুন';

  @override
  String get contactCardScanToAdd => 'আমাকে যোগ করতে Kryfo দিয়ে এটি স্ক্যান করুন।\nএর বাইরে এই কার্ড আপনার সম্পর্কে কিছুই জানে না।';

  @override
  String contactCardMessageMeOnKryfo(Object haloId) {
    return 'Kryfo-তে আমাকে মেসেজ করুন · $haloId';
  }

  @override
  String get contactStatusBlocked => 'ব্লক করা';

  @override
  String get contactStatusKeysVerifiedInPerson => 'সামনাসামনি চাবি যাচাই করা';

  @override
  String get contactStatusWaitingInRequests => 'অনুরোধে অপেক্ষায়';

  @override
  String get deliveryModeAlwaysOn => 'সবসময় চালু';

  @override
  String get deliveryModeCheckIns => 'চেক-ইন';

  @override
  String get deliveryModeThroughAHelperApp => 'সহায়ক অ্যাপের মাধ্যমে';

  @override
  String get deliveryModeNotYet => 'এখনও নয়';

  @override
  String get deliveryModeJustNow => 'এইমাত্র';

  @override
  String deliveryModeMinAgo(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString মিনিট আগে',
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
      other: '$countString ঘণ্টা আগে',
      one: '$countString ঘণ্টা আগে',
    );
    return '$_temp0';
  }

  @override
  String get deliveryModeYesterday => 'গতকাল';

  @override
  String deliveryModeDaysAgo(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString দিন আগে',
      one: '$countString দিন আগে',
    );
    return '$_temp0';
  }

  @override
  String get deliveryModeConnected => 'যুক্ত';

  @override
  String get deliveryModeConnecting => 'যুক্ত হচ্ছে';

  @override
  String get deliveryModeNotConnected => 'যুক্ত নয়';

  @override
  String get deliveryModeCheckingNow => 'এখন দেখা হচ্ছে';

  @override
  String deliveryModeLastCheckIn(Object agoLine) {
    return 'শেষ চেক-ইন $agoLine';
  }

  @override
  String get deliveryModeNoCheckInYet => 'এখনও কোনো চেক-ইন নেই';

  @override
  String deliveryModeConnectedNow(Object last) {
    return 'এখন যুক্ত · $last';
  }

  @override
  String deliveryModeConnecting2(Object last) {
    return 'যুক্ত হচ্ছে · $last';
  }

  @override
  String get deliveryModeNoCheckInYet2 => 'এখনও কোনো চেক-ইন নেই';

  @override
  String deliveryModeLastChecked(Object agoLine) {
    return 'শেষ দেখা হয়েছে $agoLine';
  }

  @override
  String get deliveryModeAHelperApp => 'একটি সহায়ক অ্যাপ';

  @override
  String deliveryModeWokenByNoWake(Object who) {
    return 'জাগায় $who · এখনও জাগায়নি';
  }

  @override
  String deliveryModeWokenByLastWake(Object who, Object agoLine) {
    return 'জাগায় $who · শেষবার জাগিয়েছে $agoLine';
  }

  @override
  String get introBudgetTomorrow => 'আগামীকাল';

  @override
  String introBudgetInDays(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString দিনের মধ্যে',
      one: '$countString দিনের মধ্যে',
    );
    return '$_temp0';
  }

  @override
  String get introBudgetInAnHour => 'এক ঘণ্টার মধ্যে';

  @override
  String introBudgetInHours(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ঘণ্টার মধ্যে',
      one: '$countString ঘণ্টার মধ্যে',
    );
    return '$_temp0';
  }

  @override
  String get introBudgetInAFewMinutes => 'কয়েক মিনিটের মধ্যে';

  @override
  String get lockStateUnlockKryfo => 'Kryfo আনলক করুন';

  @override
  String get appInvalidUri => 'ভুল uri';

  @override
  String appBundleError(Object e) {
    return 'বান্ডেলে সমস্যা: $e';
  }

  @override
  String appAlreadySaved(Object parsed) {
    return 'আগেই সেভ করা: $parsed';
  }

  @override
  String appLongWindow(Object line) {
    return '$line লম্বা সময়সীমা';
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
      other: '$pString পেজ',
      one: '$pString পেজ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      e,
      locale: localeName,
      other: '$eString ইভেন্ট',
      one: '$eString ইভেন্ট',
    );
    return '$line ($subsString-এর মধ্যে $heldString, কানেক্ট $c সে, $_temp0, $_temp1)';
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
      other: '$pString পেজ',
      one: '$pString পেজ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      e,
      locale: localeName,
      other: '$eString ইভেন্ট',
      one: '$eString ইভেন্ট',
    );
    return '$line (কানেক্ট $c সে, $_temp0, $_temp1)';
  }

  @override
  String appSDropped(Object host, Object secs) {
    return '$host $secs সে পরে বিচ্ছিন্ন';
  }

  @override
  String appS(Object host, Object secs) {
    return '$host $secs সে';
  }

  @override
  String get appTorWouldNotWake => 'Tor জাগল না';

  @override
  String get appCheckStarted => 'শুরু হয়েছে';

  @override
  String get appTorNotReadyIn => '75 সেকেন্ডে Tor তৈরি হয়নি';

  @override
  String get appOk => 'ঠিক আছে';

  @override
  String get appOkNoRelayBegan => 'ঠিক আছে, কোনো রিলে শুরু হয়নি';

  @override
  String get appNoRelayReached => 'কোনো রিলেতে পৌঁছানো যায়নি';

  @override
  String get appOkCapped => 'ঠিক আছে, সময়সীমায় থেমেছে';

  @override
  String appSBy(Object how, int secs, String why) {
    final intl.NumberFormat secsNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String secsString = secsNumberFormat.format(secs);

    String _temp0 = intl.Intl.selectLogic(
      why,
      {
        'push': '$how, $secsString সে, পুশ দিয়ে',
        'other': '$how, $secsString সে, জব দিয়ে',
      },
    );
    return '$_temp0';
  }

  @override
  String get appAnAttachmentCouldNot => 'একটি অ্যাটাচমেন্ট এই ফোনে সেভ করা যায়নি';

  @override
  String get appAnAttachmentCouldNotDesk => 'একটি অ্যাটাচমেন্ট এই কম্পিউটারে সেভ করা যায়নি';

  @override
  String get appGroup2 => 'গ্রুপ';

  @override
  String get appVoiceMessage => 'ভয়েস মেসেজ';

  @override
  String get appPhoto => 'ছবি';

  @override
  String get appNewRequest => 'নতুন অনুরোধ';

  @override
  String get appSomeoneYouHaveNot => 'আপনি যোগ করেননি এমন কেউ আপনাকে লিখেছেন';

  @override
  String appRequestFrom(String name) {
    return '$name আপনাকে লিখেছেন';
  }

  @override
  String get appSettingUpYourKeys => 'আপনার চাবি তৈরি হচ্ছে';

  @override
  String get appOpeningYourChats => 'আপনার চ্যাট খোলা হচ্ছে';

  @override
  String get appStartingTor => 'Tor চালু হচ্ছে';

  @override
  String get appTimedMessagesAreNot => 'সময় বাঁধা মেসেজ মুছছে না। Kryfo আবার চালু করুন';

  @override
  String get appVoiceMessage2 => 'ভয়েস মেসেজ';

  @override
  String appYou(Object body) {
    return 'আপনি: $body';
  }

  @override
  String get appThisRoomHasAlready => 'এই রুমের মেয়াদ আগেই শেষ হয়ে গেছে';

  @override
  String get appYouAreAlreadyIn => 'আপনি আগে থেকেই এই রুমে আছেন';

  @override
  String get appCouldNotMakeA => 'রুমের চাবি তৈরি করা গেল না';

  @override
  String appJoined(Object linkName) {
    return '$linkName-এ যোগ দিয়েছেন';
  }

  @override
  String get roomJoinWaitingToJoin => 'যোগ দেওয়ার অপেক্ষায়';

  @override
  String get roomJoinNotAnswering => 'সাড়া দিচ্ছে না';

  @override
  String roomJoinWaitingFor(Object room) {
    return '$room আপনাকে ঢুকতে দেওয়ার অপেক্ষায়…';
  }

  @override
  String get roomJoinWaitingLine => 'ঢোকার পর এখানে লিখতে পারবেন।';

  @override
  String get roomJoinNoAnswer => 'এই রুম সাড়া দিচ্ছে না।';

  @override
  String get roomJoinMayHaveEnded => 'হয়তো এটি শেষ হয়ে গেছে।';

  @override
  String get roomJoinFullShort => 'রুম ভর্তি';

  @override
  String get roomJoinFull => 'এই রুম ভর্তি।';

  @override
  String get roomJoinFullLine => 'এখন কোনো জায়গা খালি নেই। পরে আবার চেষ্টা করুন, অথবা যিনি লিংক দিয়েছেন তাঁকে জিজ্ঞেস করুন।';

  @override
  String get appBooting => 'চালু হচ্ছে...';

  @override
  String get appSettingUpYourIdentity => 'আপনার পরিচয় তৈরি হচ্ছে...';

  @override
  String get appAddSomeone => 'কাউকে যোগ করুন';

  @override
  String get appScanTheirCodeOr => 'তাঁদের কোড স্ক্যান করুন, অথবা তাঁরা যা দিয়েছেন তা পেস্ট করুন: একটি লিংক, একটি @ইউজারনেম, বা একটি রুমের লিংক।';

  @override
  String get appScanTheirCodeOrDesk => 'তাঁরা যা দিয়েছেন তা পেস্ট করুন: একটি লিংক, একটি @ইউজারনেম, বা একটি রুমের লিংক।';

  @override
  String get appScanTheirCode => 'তাঁদের কোড স্ক্যান করুন';

  @override
  String get appAKryfoLinkA => 'একটি Kryfo লিংক, রুমের লিংক বা @name';

  @override
  String get appAddThem => 'যোগ করুন';

  @override
  String get appEveryWayToAdd => 'কাউকে যোগ করার সব উপায়';

  @override
  String get appShowYourCodeSend => 'আপনার কোড দেখান, লিংক পাঠান, ইউজারনেম নিন';

  @override
  String get appHelloFromTheOther => 'অন্য প্রান্ত থেকে হ্যালো';

  @override
  String get appIdentityRestored => 'পরিচয় রিস্টোর হয়েছে';

  @override
  String get appIdentityCreated => 'পরিচয় তৈরি হয়েছে';

  @override
  String get appStartingTor30s => 'Tor চালু হচ্ছে (~30 সে)...';

  @override
  String get appScanOrImportA => 'আগে একজন পিয়ার স্ক্যান বা ইমপোর্ট করুন';

  @override
  String get appEncryptingSending30s => 'এনক্রিপ্ট করে পাঠানো হচ্ছে (~30 সে)...';

  @override
  String get appTapStartListeningFirst => 'আগে শোনা শুরু করুন-এ ট্যাপ করুন';

  @override
  String get appYourKryfo => 'আপনার Kryfo';

  @override
  String get appUriCopied => 'uri কপি হয়েছে';

  @override
  String get appCopyUri => 'uri কপি করুন';

  @override
  String get appAddAKryfo => 'একটি Kryfo যোগ করুন';

  @override
  String get appScanQr => 'QR স্ক্যান করুন';

  @override
  String get appPairingCode => 'পেয়ারিং কোড';

  @override
  String get appOrPaste => '- অথবা পেস্ট করুন -';

  @override
  String get commonCancel => 'বাতিল';

  @override
  String get appImport => 'ইমপোর্ট';

  @override
  String get appDev => 'ডেভ';

  @override
  String get appYourKryfo2 => 'আপনার Kryfo:';

  @override
  String get appRestoredFromDisk => 'ডিস্ক থেকে রিস্টোর হয়েছে';

  @override
  String get appStartListening => 'শোনা শুরু করুন';

  @override
  String get appListening => 'শোনা হচ্ছে';

  @override
  String get appShowMyQr => 'আমার QR দেখান';

  @override
  String get appImportPeer => 'পিয়ার ইমপোর্ট করুন';

  @override
  String get appPeer => 'পিয়ার:';

  @override
  String get appMessageWillBeEncrypted => 'মেসেজ (এনক্রিপ্ট করা হবে)';

  @override
  String get appEncryptSend => 'এনক্রিপ্ট করে পাঠান';

  @override
  String appStatus(Object status) {
    return 'অবস্থা: $status';
  }

  @override
  String get appSpeedPrivacy => 'গতি ও প্রাইভেসি →';

  @override
  String get appDisableAppLock => 'অ্যাপ লক বন্ধ করবেন?';

  @override
  String get appThePinWillBe => 'PIN সরিয়ে দেওয়া হবে। আপনার ফোন হাতে পেলে যে কেউ খুললেই Kryfo দেখতে পাবে।';

  @override
  String get appDisable => 'বন্ধ করুন';

  @override
  String get appAppLockOn => 'অ্যাপ লক · চালু →';

  @override
  String get appAppLockOff => 'অ্যাপ লক · বন্ধ →';

  @override
  String get appTorIsOff => 'Tor বন্ধ';

  @override
  String get appConnectedRoutedThrough3 => 'যুক্ত · 3টি রিলের মধ্য দিয়ে';

  @override
  String get appReadyToChatAddressFinishing => 'চ্যাট করা যাবে · ঠিকানা তৈরি শেষ হচ্ছে';

  @override
  String get appTor => 'Tor';

  @override
  String get appTorIsOffTurn => 'Tor বন্ধ। গোপনে যুক্ত হতে এটি চালু করুন।';

  @override
  String get appTheFirstConnectionTakes => 'প্রথমবার যুক্ত হতে এক-দুই মিনিট লাগে, কারণ Tor একটি ব্যক্তিগত পথ তৈরি করে। এরপর এটি মনে রাখা হয়, তাই পরে Kryfo খুলতে অনেক কম সময় লাগে।';

  @override
  String get appTorNoRelayYet => 'Tor চালু হয়েছে, কিন্তু এখনও কোনো রিলে সাড়া দিচ্ছে না। Kryfo চেষ্টা চালিয়ে যায়, আর কোনো একটি সাড়া না দেওয়া পর্যন্ত মেসেজ এখানে অপেক্ষা করে।';

  @override
  String get appRelayAndFastModes => 'দ্রুত মোড Tor এড়িয়ে যায় এবং বেশি দ্রুত। এটি সেটিংসে, গতি ও প্রাইভেসি-র নিচে আছে, আর এর বিনিময়ে কী হারাতে হয় তাও বলে দেয়।';

  @override
  String get appOffline => 'অফলাইন';

  @override
  String get appTorOff => 'Tor বন্ধ';

  @override
  String get appTorReady => 'Tor তৈরি';

  @override
  String get appConnecting2 => 'যুক্ত হচ্ছে';

  @override
  String get appWaitingForARelay => 'রিলের অপেক্ষায়';

  @override
  String appStartingTorPct(Object pct) {
    return 'Tor চালু হচ্ছে · $pct';
  }

  @override
  String get appGettingNewMessages => 'নতুন মেসেজ আনা হচ্ছে';

  @override
  String mediaProgressPausedOfWaitingFor(Object count, Object count2) {
    return 'থেমে আছে · $count2-এর মধ্যে $count · বাকিগুলোর অপেক্ষায়';
  }

  @override
  String mediaProgressReceivingMedia(Object v) {
    return 'মিডিয়া আসছে · $v';
  }

  @override
  String get mediaProgressCancelSending => 'পাঠানো বাতিল করুন';

  @override
  String get metaReaderEndsBeforeItShould => 'যেখানে শেষ হওয়ার কথা তার আগেই শেষ';

  @override
  String get metaReaderCouldNotBeRead => 'পড়া যায়নি';

  @override
  String get metaReaderExifThatCannotBe => 'যে EXIF পড়া যায় না';

  @override
  String get metaReaderSamsungTrailer => 'samsung-এর শেষাংশ';

  @override
  String metaReaderChunk(Object type) {
    return 'অংশ $type';
  }

  @override
  String get metaReaderExifFlagSet => 'EXIF চিহ্ন দেওয়া';

  @override
  String get metaReaderXmpFlagSet => 'XMP চিহ্ন দেওয়া';

  @override
  String metaReaderAppBlock(Object id) {
    return 'অ্যাপ ব্লক $id';
  }

  @override
  String get metaReaderUuidBox => 'uuid বক্স';

  @override
  String metaReaderBox(Object printable) {
    return '$printable বক্স';
  }

  @override
  String get metaReaderAttachedData => 'সংযুক্ত ডেটা';

  @override
  String metaReaderItem(Object printable) {
    return '$printable আইটেম';
  }

  @override
  String get miuiAutostartAlreadyAllowedToRun => 'ব্যাকগ্রাউন্ডে চলার অনুমতি আগেই আছে';

  @override
  String get miuiAutostartLetKryfoRunIn => 'Kryfo-কে ব্যাকগ্রাউন্ডে চলতে দিন';

  @override
  String get miuiAutostartYourPhonePausesApps => 'ব্যাটারি বাঁচাতে আপনার ফোন অ্যাপ থামিয়ে রাখে। ছাড় না দিলে Kryfo বন্ধ থাকা অবস্থায় মেসেজ পেতে পারে না।';

  @override
  String get commonAllow => 'অনুমতি দিন';

  @override
  String get commonSkip => 'বাদ দিন';

  @override
  String get miuiAutostartOpenSettings => 'সেটিংস খুলুন';

  @override
  String get miuiAutostartCouldnTOpenIt => 'খোলা গেল না। ফোনের সেটিংসে autostart খুঁজুন';

  @override
  String get batteryGuideHuawei => 'Huawei আর Honor নিজেরা যে অ্যাপ সামলায় সেগুলো বন্ধ করে দেয়। পরের স্ক্রিনে Kryfo খুঁজুন, Manage automatically বন্ধ করুন, আর Auto-launch, Secondary launch ও Run in background চালু রাখুন।';

  @override
  String get batteryGuideOppo => 'Oppo আর Realme ব্যাকগ্রাউন্ডে অ্যাপ থামিয়ে দেয়। পরের স্ক্রিনে Kryfo খুঁজে Auto launch-এর অনুমতি দিন। Battery-র মধ্যেও এর জন্য ব্যাকগ্রাউন্ড কাজের অনুমতি দিন।';

  @override
  String get batteryGuideVivo => 'Vivo ব্যাকগ্রাউন্ডে অ্যাপ থামিয়ে দেয়। পরের স্ক্রিনে Kryfo খুঁজে ব্যাকগ্রাউন্ডে চালু হওয়ার অনুমতি দিন। Battery-র মধ্যেও এর জন্য বেশি ব্যাকগ্রাউন্ড পাওয়ার ব্যবহারের অনুমতি দিন।';

  @override
  String get batteryGuideSamsung => 'Samsung যে অ্যাপগুলোকে অব্যবহৃত মনে করে সেগুলোকে ঘুম পাড়িয়ে দেয়। পরের স্ক্রিনে Background usage limits খুলে Kryfo-কে Never sleeping apps-এ যোগ করুন।';

  @override
  String get batteryGuideOnePlus => 'OnePlus ব্যাকগ্রাউন্ডে অ্যাপ থামিয়ে দেয়। পরের স্ক্রিনে Kryfo খুঁজে Auto launch-এর অনুমতি দিন। Battery-র মধ্যে এটিকে Don\'t optimize করে দিন।';

  @override
  String get batteryGuideXiaomiTitle => 'Kryfo চালু রাখুন';

  @override
  String get batteryGuideXiaomi => 'autostart চালু থাকলেও Xiaomi ব্যাকগ্রাউন্ডে অ্যাপ থামিয়ে দেয়। মেসেজ আসা চালু রাখতে:';

  @override
  String get batteryGuideXiaomiStep1 => 'Autostart: Kryfo-র জন্য চালু করুন।';

  @override
  String get batteryGuideXiaomiStep2 => 'Battery saver: Kryfo-কে No restrictions করে দিন।';

  @override
  String get batteryGuideXiaomiStep3 => 'Recent apps: Kryfo চেপে ধরে লক-এ ট্যাপ করুন, যাতে Clear all আর ফোনের ক্লিনআপ এটিকে চালু রাখে।';

  @override
  String get batteryGuideXiaomiAfter => 'তবুও ফোন Kryfo থামিয়ে দিলে, আবার না খোলা পর্যন্ত কিছুই আসবে না।';

  @override
  String get notificationsNewEncryptedMessagesFrom => 'আপনার কন্টাক্টদের কাছ থেকে নতুন এনক্রিপ্ট করা মেসেজ';

  @override
  String get notificationsNewMessage => 'নতুন মেসেজ';

  @override
  String get notificationsNewEncryptedMessagesFromYourContacts => 'আপনার কন্টাক্টদের কাছ থেকে নতুন এনক্রিপ্ট করা মেসেজ';

  @override
  String get notificationsNewMessage2 => 'নতুন মেসেজ';

  @override
  String get notificationsSomeone => 'কেউ একজন';

  @override
  String get notificationsEncrypted => 'এনক্রিপ্ট করা';

  @override
  String get rooms24h => '24 ঘ';

  @override
  String roomsD(Object inDays) {
    return '$inDays দি';
  }

  @override
  String roomsH(Object inHours) {
    return '$inHours ঘ';
  }

  @override
  String get rooms24Hours => '24 ঘণ্টা';

  @override
  String roomsDays(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString দিন',
      one: '$countString দিন',
    );
    return '$_temp0';
  }

  @override
  String get roomsAnHour => 'এক ঘণ্টা';

  @override
  String get roomsAboutAnHour => 'প্রায় এক ঘণ্টা';

  @override
  String roomsHours(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ঘণ্টা',
      one: '$countString ঘণ্টা',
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
      other: 'প্রায় $countString ঘণ্টা',
      one: 'প্রায় $countString ঘণ্টা',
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
      other: '$countString মিনিট',
      one: '$countString মিনিট',
    );
    return '$_temp0';
  }

  @override
  String get roomsAMinute => 'এক মিনিট';

  @override
  String get roomsExpired => 'মেয়াদ শেষ';

  @override
  String roomsDH(Object inDays, Object h) {
    return '$inDays দি $h ঘ';
  }

  @override
  String roomsHM(Object inHours, Object m) {
    return '$inHours ঘ $m মি';
  }

  @override
  String roomsM(Object inMinutes) {
    return '$inMinutes মি';
  }

  @override
  String scamShieldGivesUsedName(Object shown) {
    return 'নিজেকে $shown বলছে, এই নামে এখানে আগে থেকেই একজন আছেন';
  }

  @override
  String scamShieldWarning(Object noticed) {
    return '$noticed। যাঁদের সাথে কখনো দেখা হয়নি তাঁদের টাকা বা কোড পাঠাবেন না।';
  }

  @override
  String get scamShieldAsksForSecret => 'কোড, PIN বা রিকভারি শব্দ চাইছে';

  @override
  String get scamShieldAsksForMoneyFast => 'তাড়াহুড়ো করে টাকা চাইছে';

  @override
  String get scamShieldPromisesProfit => 'সহজে লাভের প্রতিশ্রুতি দিচ্ছে';

  @override
  String get scamShieldClaimsSupport => 'বলছে এটি Kryfo বা কোনো সাপোর্ট টিম থেকে';

  @override
  String get scamShieldDismiss => 'সরিয়ে দিন';

  @override
  String scamShieldNameMatchesYourContact(Object shown) {
    return 'নামটি আপনার কন্টাক্ট $shown-এর সাথে মেলে';
  }

  @override
  String get scamShieldLinksToALookalike => 'পরিচিত কোনো সাইটের মতো দেখতে নকল সাইটের লিংক';

  @override
  String get commonBack => 'ফিরে যান';

  @override
  String get archivedArchived => 'আর্কাইভ';

  @override
  String get archivedCount0 => 'কোনো';

  @override
  String get archivedCount1 => 'একটি';

  @override
  String get archivedCount2 => 'দুটি';

  @override
  String get archivedCount3 => 'তিনটি';

  @override
  String get archivedCount4 => 'চারটি';

  @override
  String get archivedCount5 => 'পাঁচটি';

  @override
  String get archivedCount6 => 'ছয়টি';

  @override
  String get archivedCount7 => 'সাতটি';

  @override
  String get archivedCount8 => 'আটটি';

  @override
  String get archivedCount9 => 'নয়টি';

  @override
  String get archivedCount10 => 'দশটি';

  @override
  String get archivedChatRestingHereIt => 'চ্যাটটি এখানে বিশ্রামে আছে। তাঁরা না লেখা পর্যন্ত চুপ থাকে, তারপর আবার ওপরে চলে আসে।';

  @override
  String get archivedChatsRestingHere => 'চ্যাটগুলো এখানে বিশ্রামে আছে। কেউ না লেখা পর্যন্ত চুপ থাকে, তারপর আবার ওপরে চলে আসে।';

  @override
  String get archivedNothingArchived => 'কিছুই আর্কাইভ করা নেই';

  @override
  String get archivedArchivedChatsAreStill => 'আর্কাইভ করা চ্যাটও এন্ড-টু-এন্ড এনক্রিপ্ট করা থাকে';

  @override
  String get archivedUnarchive => 'আর্কাইভ থেকে বের করুন';

  @override
  String get avatarPickerThePeopleYouMessage => 'আপনি যাঁদের মেসেজ করেন তাঁরাও এটি দেখেন';

  @override
  String get avatarPickerBackToYourInitial => 'আপনার আদ্যক্ষরে ফিরে যান';

  @override
  String get avatarPickerThatOneIsYours => 'এটি আপনার';

  @override
  String get avatarPickerPickAFace => 'একটি মুখ বেছে নিন';

  @override
  String get commonSave => 'সেভ করুন';

  @override
  String get backupPassphraseMustBeAt => 'পাসফ্রেজ কমপক্ষে 12 অক্ষরের হতে হবে';

  @override
  String backupPassphraseAtLeast(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'অন্তত $countString অক্ষর';
  }

  @override
  String get backupPassphrasesDonTMatch => 'পাসফ্রেজ দুটি মেলেনি';

  @override
  String get backupBackupSavedKeepThe => 'ব্যাকআপ সেভ হয়েছে · পাসফ্রেজ যত্নে রাখুন';

  @override
  String get backupKryfoBackup => 'Kryfo ব্যাকআপ';

  @override
  String get backupYourEncryptedKryfoBackup => 'আপনার এনক্রিপ্ট করা Kryfo ব্যাকআপ। এই ফাইল আর আপনার পাসফ্রেজ যত্নে রাখুন। রিস্টোর করতে দুটোই লাগবে।';

  @override
  String get backupBackUpKryfo => 'Kryfo-র ব্যাকআপ নিন';

  @override
  String get backupBackUp => 'ব্যাকআপ নিন';

  @override
  String get backupACopyToKeep => 'রেখে দেওয়ার মতো একটি কপি। এই ফোন যেমন আছে তেমনই চলবে।';

  @override
  String get backupACopyToKeepDesk => 'রেখে দেওয়ার মতো একটি কপি। এই কম্পিউটার যেমন আছে তেমনই চলবে।';

  @override
  String get backupMoveToAnotherDevice => 'অন্য ডিভাইসে সরান';

  @override
  String get backupTheFileTakesThis => 'ফাইলটি এই পরিচয় সাথে নিয়ে যায়। ফাইল তৈরি হয়ে গেলে এই ফোন থেমে যায়: এখানে নতুন কিছু আসে না, আর এখান থেকে পাঠানো কিছু কারও কাছে পৌঁছায় না।';

  @override
  String get backupTheFileTakesThisDesk => 'ফাইলটি এই পরিচয় সাথে নিয়ে যায়। ফাইল তৈরি হয়ে গেলে এই কম্পিউটার থেমে যায়: এখানে নতুন কিছু আসে না, আর এখান থেকে পাঠানো কিছু কারও কাছে পৌঁছায় না।';

  @override
  String get backupOneEncryptedFileYour => 'একটি এনক্রিপ্ট করা ফাইল: আপনার পরিচয়, আপনার কন্টাক্ট, প্রতিটি মেসেজ, আর প্রতিটি ছবি, ভয়েস নোট ও ফাইল। অন্য ডিভাইসে পাসফ্রেজ দিয়ে এটি ইমপোর্ট করুন। তা না করা পর্যন্ত আপনি মত বদলে এই ফোনেই থেকে যেতে পারেন।';

  @override
  String get backupOneEncryptedFileYourIdentityYour => 'একটি এনক্রিপ্ট করা ফাইল: আপনার পরিচয়, আপনার কন্টাক্ট, প্রতিটি মেসেজ, আর এই মুহূর্তে এই ফোনে থাকা প্রতিটি ছবি, ভয়েস নোট ও ফাইল। আজকের পরে যা বলা হবে তা এতে থাকবে না, তাই দরকার হলে আরেকটি তৈরি করুন। রিস্টোর করতে ফাইল আর পাসফ্রেজ দুটোই লাগবে।';

  @override
  String get backupOneEncryptedFileYourIdentityYourDesk => 'একটি এনক্রিপ্ট করা ফাইল: আপনার পরিচয়, আপনার কন্টাক্ট, প্রতিটি মেসেজ, আর এই মুহূর্তে এই কম্পিউটারে থাকা প্রতিটি ছবি, ভয়েস নোট ও ফাইল। আজকের পরে যা বলা হবে তা এতে থাকবে না, তাই দরকার হলে আরেকটি তৈরি করুন। রিস্টোর করতে ফাইল আর পাসফ্রেজ দুটোই লাগবে।';

  @override
  String get backupPassphrase => 'পাসফ্রেজ';

  @override
  String get backupConfirmPassphrase => 'পাসফ্রেজ নিশ্চিত করুন';

  @override
  String backupWriting(Object progress) {
    return 'লেখা হচ্ছে… $progress';
  }

  @override
  String get backupSaveComesAfter => 'তৈরি হয়ে গেলে কোথায় সেভ করবেন তা বেছে নেবেন।';

  @override
  String get backupSaving => 'সেভ হচ্ছে…';

  @override
  String backupSavedIn(String place) {
    return 'ব্যাকআপ $place-এ সেভ হয়েছে · পাসফ্রেজ যত্নে রাখুন';
  }

  @override
  String get backupNotSaved => 'ব্যাকআপ সেভ হয়নি। ফাইলটি এখনও এখানে আছে।';

  @override
  String get backupNotSavedNoSpace => 'আপনি যেখানে সেভ করতে চেয়েছিলেন সেখানে যথেষ্ট জায়গা ছিল না। ফাইলটি এখনও এখানে আছে, তাই অন্য জায়গা বেছে নিন বা জায়গা খালি করুন।';

  @override
  String get backupShareInstead => 'বরং শেয়ার করুন';

  @override
  String get backupSavedUnchecked => 'ব্যাকআপ সেভ হয়েছে, কিন্তু Kryfo কপিটি যাচাই করতে পারেনি';

  @override
  String get backupHandedOver => 'ব্যাকআপ আপনার বেছে নেওয়া অ্যাপকে দেওয়া হয়েছে · পৌঁছেছে কিনা দেখে নিন';

  @override
  String get backupMoveReachedTitle => 'ফাইলটি কি আপনার নতুন ফোনে পৌঁছেছে?';

  @override
  String get backupMoveReachedTitleDesk => 'ফাইলটি কি আপনার নতুন ডিভাইসে পৌঁছেছে?';

  @override
  String get backupMoveReachedLine => 'সেখানে ফাইলটি না খোলা পর্যন্ত এই ফোন রেখে দিন।';

  @override
  String get backupMoveReachedLineDesk => 'সেখানে ফাইলটি না খোলা পর্যন্ত এই কম্পিউটার রেখে দিন।';

  @override
  String get backupFinishTheMove => 'সরানো শেষ করুন';

  @override
  String get backupNotYet => 'এখনও নয়';

  @override
  String get backupCreating => 'তৈরি হচ্ছে…';

  @override
  String get backupMakeTheFileAnd => 'ফাইল তৈরি করে সরান';

  @override
  String get backupCreateBackup => 'ব্যাকআপ তৈরি করুন';

  @override
  String get backupNotMade => 'ব্যাকআপ তৈরি করা যায়নি। আবার চেষ্টা করুন।';

  @override
  String get backupNoSpace => 'ব্যাকআপ তৈরি করার মতো যথেষ্ট খালি জায়গা এই ফোনে নেই। কিছু জায়গা খালি করে আবার চেষ্টা করুন।';

  @override
  String get backupNoSpaceDesk => 'ব্যাকআপ তৈরি করার মতো যথেষ্ট খালি জায়গা এই কম্পিউটারে নেই। কিছু জায়গা খালি করে আবার চেষ্টা করুন।';

  @override
  String get commonPhoneFull => 'ফোনে আর জায়গা নেই। কিছু জায়গা খালি করে আবার চেষ্টা করুন।';

  @override
  String get commonPhoneFullDesk => 'এই কম্পিউটারে আর জায়গা নেই। কিছু জায়গা খালি করে আবার চেষ্টা করুন।';

  @override
  String get backupHiddenNotIn => 'লুকানো চ্যাট এতে নেই।';

  @override
  String get backupHiddenIncluded => 'আপনার লুকানো চ্যাটও এতে আছে।';

  @override
  String get backupMoveHiddenStay => 'লুকানো চ্যাট এই ফোনেই থেকে যায় এবং ফোনের সাথেই মুছে ফেলা হয়।';

  @override
  String get backupMoveHiddenStayDesk => 'লুকানো চ্যাট এই কম্পিউটারেই থেকে যায় এবং কম্পিউটারের সাথেই মুছে ফেলা হয়।';

  @override
  String get backupHiddenGone => 'Kryfo লক হওয়ার সময় আপনার লুকানো চ্যাট বন্ধ হয়ে গেছে। সেগুলোর PIN দিয়ে খুলে সেখান থেকে ব্যাকআপ নিন।';

  @override
  String get blockedBlocked => 'ব্লক করা';

  @override
  String get blockedNoOneIsBlocked => 'কাউকে ব্লক করা হয়নি';

  @override
  String get commonUnblock => 'আনব্লক করুন';

  @override
  String get bridgesConnected => 'যুক্ত';

  @override
  String get bridgesFromTheTorProject => 'Tor Project থেকে';

  @override
  String get bridgesPasteFromClipboard => 'ক্লিপবোর্ড থেকে পেস্ট করুন';

  @override
  String bridges1LineSaved(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countStringটি লাইন সেভ হয়েছে',
      one: '$countStringটি লাইন সেভ হয়েছে',
    );
    return '$_temp0';
  }

  @override
  String get bridgesWhenYouAskFor => 'আপনি ব্রিজ চাইলে Tor Project আপনার ঠিকানা দেখতে পায়। এটা স্বাভাবিক: Tor Browser আর সব Tor অ্যাপ এভাবেই ব্রিজ পায়, আর এতে তারা শুধু এটুকুই জানে যে কেউ ব্রিজ চেয়েছে। আপনার চ্যাট সম্পর্কে কিছুই নয়।';

  @override
  String get cameraNoCameraOnThis => 'এই ফোনে কোনো ক্যামেরা নেই';

  @override
  String get cameraCameraNotAvailable => 'ক্যামেরা পাওয়া যাচ্ছে না';

  @override
  String get cameraCameraPermissionIsOff => 'ক্যামেরার অনুমতি বন্ধ';

  @override
  String get cameraOpenSettings => 'সেটিংস খুলুন';

  @override
  String get cameraCouldNotStripThat => 'ছবিটি থেকে তথ্য সরানো গেল না, তাই বাদ দেওয়া হলো';

  @override
  String get cameraNoPhotoCameOut => 'কোনো ছবি ওঠেনি';

  @override
  String get cameraCouldNotStartRecording => 'রেকর্ডিং শুরু করা গেল না';

  @override
  String get cameraTheRecordingWasLost => 'রেকর্ডিংটি হারিয়ে গেছে';

  @override
  String get cameraACopyIsIn => 'একটি কপি আপনার ছবিতে আছে';

  @override
  String get cameraCouldNotSaveA => 'এই ফোনে কপি সেভ করা গেল না';

  @override
  String get cameraTooLongForA => 'মেসেজের জন্য খুব লম্বা · সর্বোচ্চ 50 MB';

  @override
  String get cameraNeverSavedToYour => 'আপনার ছবিতে কখনো সেভ হয় না';

  @override
  String get cameraNoExifNeverSaved => 'EXIF নেই, আপনার ছবিতে কখনো সেভ হয় না';

  @override
  String get cameraRec => 'রেক';

  @override
  String get cameraSwitchCamera => 'ক্যামেরা বদলান';

  @override
  String get cameraStopRecording => 'রেকর্ডিং থামান';

  @override
  String get cameraStartRecording => 'রেকর্ডিং শুরু করুন';

  @override
  String get cameraTakeAPhoto => 'ছবি তুলুন';

  @override
  String get cameraKeepACopy => 'একটি কপি রাখুন';

  @override
  String get cameraUseThis => 'এটি ব্যবহার করুন';

  @override
  String get chatYouAreOfflineThis => 'আপনি অফলাইন · আবার যুক্ত হলে এটি নিজেই চলে যাবে';

  @override
  String get chatStillConnectingToTor => 'এখনও Tor-এ যুক্ত হচ্ছে · এটি নিজেই চলে যাবে';

  @override
  String chatS(Object seconds) {
    return '$seconds সে';
  }

  @override
  String chatM(Object seconds) {
    return '$seconds মি';
  }

  @override
  String chatH(Object seconds) {
    return '$seconds ঘ';
  }

  @override
  String chatD(Object seconds) {
    return '$seconds দি';
  }

  @override
  String get chat0s => '0 সে';

  @override
  String chatHM(Object h, Object m) {
    return '$h ঘ $m মি';
  }

  @override
  String chatMS(Object m, Object s) {
    return '$m মি $s সে';
  }

  @override
  String chatS2(Object s) {
    return '$s সে';
  }

  @override
  String get chatNewMessages => 'নতুন মেসেজ';

  @override
  String chatEarlierMessagesArrived(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'আগের $countStringটি মেসেজ এসেছে',
      one: 'আগের $countStringটি মেসেজ এসেছে',
    );
    return '$_temp0';
  }

  @override
  String get chatUnsave => 'সেভ থেকে সরান';

  @override
  String get chatForward => 'ফরোয়ার্ড';

  @override
  String get commonShare => 'শেয়ার করুন';

  @override
  String get commonCopied => 'কপি হয়েছে';

  @override
  String get commonCopy => 'কপি করুন';

  @override
  String get chatUnpin => 'আনপিন';

  @override
  String get chatPin => 'পিন করুন';

  @override
  String get chatStopSending => 'পাঠানো থামান';

  @override
  String get chatUnsend => 'ফিরিয়ে নিন';

  @override
  String get commonEdit => 'এডিট';

  @override
  String get chatYou => 'আপনি';

  @override
  String get chatUnsendMessage => 'মেসেজ ফিরিয়ে নিন';

  @override
  String get chatItDisappearsWithNo => 'এটি সবার জন্য ডিলিট হয়ে যাবে।';

  @override
  String chatThisChatHasPins(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'এই চ্যাটে আগে থেকেই $countStringটি পিন আছে',
      one: 'এই চ্যাটে আগে থেকেই $countStringটি পিন আছে',
    );
    return '$_temp0';
  }

  @override
  String get chatUnpinThisMessage => 'এই মেসেজ আনপিন করবেন?';

  @override
  String get chatPinThisMessage => 'এই মেসেজ পিন করবেন?';

  @override
  String get chatItLeavesThePinned => 'এটি আপনাদের দুজনের জন্যই পিন করা তালিকা থেকে সরে যাবে।';

  @override
  String get chatItGoesUnderThe => 'এটি আপনাদের দুজনের জন্যই চ্যাটের ওপরে পিনের নিচে থাকবে।';

  @override
  String get chatPinIt => 'পিন করুন';

  @override
  String get chatNotNow => 'এখন নয়';

  @override
  String get chatEditMessage => 'মেসেজ এডিট করুন';

  @override
  String get chat30Seconds => '30 সেকেন্ড';

  @override
  String get chat1Minute => '1 মিনিট';

  @override
  String get chat5Minutes => '5 মিনিট';

  @override
  String get chat1Hour => '1 ঘণ্টা';

  @override
  String get chat24Hours => '24 ঘণ্টা';

  @override
  String get chatGhostTimer => 'সময় বাঁধা মেসেজ';

  @override
  String get chatHowLongAfterReading => 'পড়ার কতক্ষণ পরে মেসেজ মুছে যাবে? আপনার মেসেজের সময় গোনা শুরু হয় পাঠানোর সময় থেকে।';

  @override
  String get chatCamera => 'ক্যামেরা';

  @override
  String get chatNoExifNeverSaved => 'EXIF নেই, আপনার ছবিতে কখনো সেভ হয় না';

  @override
  String get chatGallery => 'গ্যালারি';

  @override
  String get chatVideo => 'ভিডিও';

  @override
  String get chatGifFromPhone => 'ফোন থেকে GIF';

  @override
  String get chatGifFromPhoneDesk => 'কম্পিউটার থেকে GIF';

  @override
  String get chatFile2 => 'ফাইল';

  @override
  String chatSendThis(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'এই ফাইলগুলো পাঠাবেন?',
      one: 'এই ফাইলগুলো পাঠাবেন?',
    );
    return '$_temp0';
  }

  @override
  String get chatSendIt => 'পাঠান';

  @override
  String get chatCouldNotReadThat => 'ফাইলটি পড়া গেল না';

  @override
  String get chatFileEmpty => 'ফাইলটি খালি';

  @override
  String get chatCouldNotCleanThat => 'ভিডিওটি পরিষ্কার করা গেল না';

  @override
  String get chatGifTooBig8 => 'GIF খুব বড় · সর্বোচ্চ 8 MB';

  @override
  String get chatCouldNotCleanThatGif => 'GIF-টি পরিষ্কার করা গেল না';

  @override
  String get chatTorIsNotUp => 'Tor এখনও যুক্ত নয় · লিংক প্রিভিউ নেই';

  @override
  String get chatCouldnTReachIt => 'পেজটিতে পৌঁছানো গেল না · লিংক প্রিভিউ নেই';

  @override
  String get chatNoTitleCameBack => 'পেজটির কোনো শিরোনাম নেই · লিংক প্রিভিউ নেই';

  @override
  String get chatCouldnTFetchIt => 'প্রিভিউ আনা গেল না';

  @override
  String get chatNoSignalSessionRe => 'Signal সেশন নেই: আবার পেয়ার করুন';

  @override
  String get chatMessageUnavailable => 'মেসেজ পাওয়া যাচ্ছে না';

  @override
  String get chatYou2 => 'আপনি';

  @override
  String get chatThem => 'তাঁরা';

  @override
  String get chatVoiceMessage => 'ভয়েস মেসেজ';

  @override
  String get chatQuotedPhoto => 'ছবি';

  @override
  String get chatViewContact => 'কন্টাক্ট দেখুন';

  @override
  String get chatUnmuteNotifications => 'নোটিফিকেশন চালু করুন';

  @override
  String get chatMuteNotifications => 'নোটিফিকেশন বন্ধ করুন';

  @override
  String get chatArchiveChat => 'চ্যাট আর্কাইভ করুন';

  @override
  String get chatWallpaper => 'ওয়ালপেপার';

  @override
  String get chatNoteOnThisContact => 'এই কন্টাক্ট নিয়ে নোট';

  @override
  String get chatPinToTop => 'ওপরে পিন করুন';

  @override
  String get chatBlockContact => 'কন্টাক্ট ব্লক করুন';

  @override
  String get chatUnpinned => 'আনপিন হয়েছে';

  @override
  String get chatPinnedToTop => 'ওপরে পিন হয়েছে';

  @override
  String get chatJustForYouNever => 'শুধু আপনার জন্য। কখনো পাঠানো হয় না, এই ফোন ছেড়ে কখনো যায় না।';

  @override
  String get chatJustForYouNeverDesk => 'শুধু আপনার জন্য। কখনো পাঠানো হয় না, এই কম্পিউটার ছেড়ে কখনো যায় না।';

  @override
  String get chatAQuietReminder => 'একটি নীরব রিমাইন্ডার…';

  @override
  String get chatNoteSaved => 'নোট সেভ হয়েছে';

  @override
  String get chatEveryMessageHereIs => 'এখানকার প্রতিটি মেসেজ এই ফোন থেকে মুছে ফেলা হবে। এতে শুধু আপনার কপি সাফ হয়। তাঁদের ডিভাইসে কিছু হয় না।';

  @override
  String get chatEveryMessageHereIsDesk => 'এখানকার প্রতিটি মেসেজ এই কম্পিউটার থেকে মুছে ফেলা হবে। এতে শুধু আপনার কপি সাফ হয়। তাঁদের ডিভাইসে কিছু হয় না।';

  @override
  String get chatClear => 'সাফ করুন';

  @override
  String get chatClearChatTitle => 'চ্যাট সাফ করুন';

  @override
  String chatClearAlsoFor(String name) {
    return '$name-এর জন্যও সাফ করুন';
  }

  @override
  String get chatClearOnlyYou => 'শুধু আপনার জন্য সাফ করবেন?';

  @override
  String get chatClearForBoth => 'আপনাদের দুজনের জন্যই সাফ করবেন?';

  @override
  String get chatClearNeedsLatest => 'তাঁদের দিকে Kryfo-র সর্বশেষ সংস্করণ লাগবে';

  @override
  String get chatBlockThisContact => 'এই কন্টাক্ট ব্লক করবেন?';

  @override
  String get chatTheirMessagesStopArriving => 'তাঁদের মেসেজ আসা বন্ধ হয়ে যাবে এবং তাঁরা আপনার চ্যাট থেকে সরে যাবেন। তাঁদের কখনো জানানো হয় না। সেটিংস থেকে যেকোনো সময় আনব্লক করতে পারেন।';

  @override
  String get commonBlock => 'ব্লক করুন';

  @override
  String get chatSaved => 'সেভ করা';

  @override
  String get chatRemovedFromSaved => 'সেভ করা থেকে সরানো হয়েছে';

  @override
  String get chatForwardTo => 'ফরোয়ার্ড করুন';

  @override
  String get chatNoContactsToForward => 'ফরোয়ার্ড করার মতো কোনো কন্টাক্ট নেই';

  @override
  String get chatToday => 'আজ';

  @override
  String get chatYesterday => 'গতকাল';

  @override
  String get chatThisMessageCanT => 'এই মেসেজ দেখানো যাচ্ছে না';

  @override
  String get chatJumpToTheNewest => 'সবচেয়ে নতুনটিতে যান';

  @override
  String get chatBuildingAPrivateRoute => 'একটি ব্যক্তিগত পথ তৈরি হচ্ছে · প্রথমবার যুক্ত হতে সময় লাগে, পরে দ্রুত হয়। এখন যা পাঠাবেন তা লাইনে থাকবে এবং নিজেই পৌঁছে যাবে।';

  @override
  String get chatTheNextPhotoYou => 'আপনার পাঠানো পরের ছবিটি সুরক্ষিতভাবে খুলবে · Kryfo এর স্ক্রিনশট আটকায়';

  @override
  String get chatPhotoProtectionOff => 'ছবির সুরক্ষা বন্ধ';

  @override
  String get chatAcceptToReplyThey => 'উত্তর দিতে গ্রহণ করুন। তার আগ পর্যন্ত তাঁরা আর একটি মেসেজ পাঠাতে পারবেন।';

  @override
  String chatIntroducedYouAcceptTo(Object introducer) {
    return '$introducer আপনার পরিচয় করিয়ে দিয়েছেন। উত্তর দিতে গ্রহণ করুন।';
  }

  @override
  String chatIntroducedYouSayHello(Object vouchNames) {
    return '$vouchNames আপনার পরিচয় করিয়ে দিয়েছেন। হ্যালো বলুন। তাঁরাও আপনার কার্ড পেয়েছেন।';
  }

  @override
  String get chatIntroduceTo => 'পরিচয় করিয়ে দিন...';

  @override
  String get chatAcceptThemFirst => 'আগে তাঁদের গ্রহণ করুন';

  @override
  String get chatMessageRequest => 'মেসেজ অনুরোধ';

  @override
  String get chatSeesInRequests => 'তাঁরা এটি তাঁদের অনুরোধে দেখবেন এবং গ্রহণ করতে পারবেন।';

  @override
  String get chatWaitingForThemTo => 'তাঁরা আপনার অনুরোধ গ্রহণ করার অপেক্ষায়';

  @override
  String get chatWaitsToSend => 'পাঠানোর অপেক্ষায়';

  @override
  String get chatSendsWhenAccepted => 'তাঁরা গ্রহণ করলে পাঠানো হবে';

  @override
  String get chatTheyMayNotKnow => 'তাঁরা হয়তো জানেন না যে আপনি গ্রহণ করেছেন';

  @override
  String get chatYouBlockedThisContact => 'আপনি এই কন্টাক্ট ব্লক করেছেন';

  @override
  String get chatSupporter => 'সমর্থক';

  @override
  String get chatEncryptedDirect => 'এনক্রিপ্ট করা · সরাসরি';

  @override
  String get chatEncryptedOverTor => 'এনক্রিপ্ট করা · Tor দিয়ে';

  @override
  String get chatSearchThisChat => 'এই চ্যাটে খুঁজুন';

  @override
  String get chatContactOptions => 'কন্টাক্টের বিকল্প';

  @override
  String get commonClose => 'বন্ধ করুন';

  @override
  String get chatFindInConversation => 'কথোপকথনে খুঁজুন';

  @override
  String get chatNoMatches => 'কিছু মেলেনি';

  @override
  String chatOf(int count, int pos) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);
    final intl.NumberFormat posNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String posString = posNumberFormat.format(pos);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countStringটির মধ্যে *$posString*',
      one: '$countStringটির মধ্যে *$posString*',
    );
    return '$_temp0';
  }

  @override
  String get chatPreviousMatch => 'আগের মিল';

  @override
  String get chatNextMatch => 'পরের মিল';

  @override
  String get chatPhotoUnavailable => 'ছবি পাওয়া যাচ্ছে না';

  @override
  String get chatDelivered => 'পৌঁছেছে';

  @override
  String get chatEdited => 'এডিট করা';

  @override
  String get chatFailedTapToRetry => 'ব্যর্থ · আবার চেষ্টা করতে ট্যাপ করুন';

  @override
  String get chatReplyingTo => 'তাঁদের উত্তর দিচ্ছেন';

  @override
  String get chatReplyingToYourself => 'নিজেকে উত্তর দিচ্ছেন';

  @override
  String get chatReply => 'উত্তর দিন';

  @override
  String get chatSayHi => 'হ্যালো বলুন।';

  @override
  String get chatTheirWordsComing => 'তাঁদের মেসেজ আসছে…';

  @override
  String get chatJustTheTwoOf => 'শুধু আপনারা দুজন, এন্ড-টু-এন্ড এনক্রিপ্ট করা।';

  @override
  String get chatSealLine => 'এন্ড-টু-এন্ড এনক্রিপ্ট করা';

  @override
  String get chatSayHiSoThey => 'হ্যালো বলুন, যাতে তাঁরা আপনাকে দেখতে পান';

  @override
  String get chatTheyWonTKnow => 'আপনার প্রথম মেসেজ না পৌঁছানো পর্যন্ত তাঁরা জানবেন না যে আপনি তাঁদের যোগ করেছেন।';

  @override
  String get chatWave => 'হাত নাড়ুন';

  @override
  String get chatMicPermissionNeeded => 'মাইকের অনুমতি দরকার';

  @override
  String get chatTheMicWouldNot => 'মাইক চালু হলো না। আবার চেষ্টা করুন';

  @override
  String get chatReleaseToCancel => 'বাতিল করতে ছেড়ে দিন';

  @override
  String get chatVoiceHiddenSlideTo => 'কণ্ঠ বদল চালু · বাতিল করতে সরান';

  @override
  String get chatSlideToCancel => 'বাতিল করতে সরান';

  @override
  String get chatGhostMode => 'সময় বাঁধা মেসেজ';

  @override
  String chatMessagesBurnAfter(Object humanBurn) {
    return '$humanBurn পরে মুছে যায়';
  }

  @override
  String get chatTimedMessages => 'সময় বাঁধা মেসেজ';

  @override
  String get chatOpenTheCamera => 'ক্যামেরা খুলুন';

  @override
  String get chatMessage => 'মেসেজ';

  @override
  String get commonSend => 'পাঠান';

  @override
  String get chatHoldToRecord => 'ভয়েস নোট রেকর্ড করতে চেপে ধরুন';

  @override
  String get chatSecurityCodeChanged => 'নিরাপত্তা কোড বদলেছে';

  @override
  String get chatCompareTitle => 'নিরাপত্তা নম্বর মিলিয়ে নিন';

  @override
  String chatCompareLine(Object peerName) {
    return 'তিনটি শব্দ নকল করা যায়। এই চ্যাট সত্যিই $peerName-এর সাথে কিনা জানতে, সামনাসামনি বা কলে তাঁর সাথে নিরাপত্তা নম্বর মিলিয়ে নিন।';
  }

  @override
  String get chatCompareLater => 'পরে';

  @override
  String get chatCompareNow => 'মিলিয়ে নিন';

  @override
  String chatKeyHeldLine(Object peerName) {
    return 'আপনি আগে $peerName-কে যাচাই করেছিলেন। নতুন নম্বর মিলিয়ে না দেখা বা নতুন চাবি গ্রহণ না করা পর্যন্ত কিছুই পাঠানো হবে না। তাঁর মেসেজ এখনও আসবে।';
  }

  @override
  String get chatCheckTheNumber => 'নম্বরটি মিলিয়ে দেখুন';

  @override
  String get chatAcceptNewKey => 'নতুন চাবি গ্রহণ করুন';

  @override
  String get chatAcceptNewKeyTitle => 'তাঁর নতুন চাবি গ্রহণ করবেন?';

  @override
  String chatAcceptNewKeyLine(Object peerName) {
    return 'তখন Kryfo যাচাই ছাড়াই নতুন চাবিতে পাঠাবে, আর $peerName আর যাচাই করা হিসেবে চিহ্নিত থাকবেন না। যেকোনো সময় আবার যাচাই করতে পারেন।';
  }

  @override
  String chatMayHaveReinstalledOr(Object peerName) {
    return '$peerName হয়তো অ্যাপ আবার ইনস্টল করেছেন, অথবা কেউ তাঁর ছদ্মবেশ নিচ্ছে। নিশ্চিত হতে নিরাপত্তা নম্বর মিলিয়ে নিন।';
  }

  @override
  String get chatOk => 'ঠিক আছে';

  @override
  String get chatVerify => 'যাচাই করুন';

  @override
  String get cleanKryfoCanTClean => 'Kryfo এখনও এই ধরনের ফাইল পরিষ্কার করতে পারে না।';

  @override
  String get cleanThisIsAMotion => 'এটি একটি মোশন ফটো।';

  @override
  String get cleanThisPictureIsToo => 'এই ছবিটি এখানে পরিষ্কার করার জন্য খুব বড়।';

  @override
  String get cleanThisFileIsDamaged => 'ফাইলটি নষ্ট বা অসম্পূর্ণ।';

  @override
  String get cleanKryfoCouldNotMake => 'Kryfo এটি পরিষ্কার করতে পারেনি।';

  @override
  String get cleanNotEnoughRoomOn => 'ফোনে যথেষ্ট জায়গা নেই।';

  @override
  String get cleanNotEnoughRoomOnDesk => 'কম্পিউটারে যথেষ্ট জায়গা নেই।';

  @override
  String get cleanKryfoCouldNotOpen => 'Kryfo ফাইলটি খুলতে পারেনি।';

  @override
  String get cleanItCleansJpegPng => 'এটি JPEG, PNG, WebP, HEIC, AVIF, GIF, MP4 আর MOV পরিষ্কার করে। কিছুই বদলানো হয়নি।';

  @override
  String get cleanItHoldsAShort => 'এতে ছবির পাশে একটি ছোট ভিডিও আছে, আর Kryfo এখনও সেই অংশ পরিষ্কার করতে পারে না। ক্যামেরায় মোশন বন্ধ করুন, অথবা এর একটি স্ক্রিনশট পাঠান।';

  @override
  String get cleanPicturesOver64Mb => '64 MB-এর বড় ছবি ফোনে পরিষ্কার করা হয় না। কিছুই বদলানো হয়নি।';

  @override
  String get cleanPicturesOver64MbDesk => '64 MB-এর বড় ছবি কম্পিউটারে পরিষ্কার করা হয় না। কিছুই বদলানো হয়নি।';

  @override
  String get cleanKryfoCouldNotRead => 'Kryfo এটি শেষ পর্যন্ত পড়তে পারেনি, তাই একে পরিষ্কার বলবে না। কোনো কপি তৈরি হয়নি।';

  @override
  String get cleanSomethingInsideIsOf => 'ভেতরে এমন কিছু আছে যা কীভাবে সরাতে হয় Kryfo জানে না, তাই কোনো কপি তৈরি হয়নি।';

  @override
  String get cleanFreeSomeSpaceAnd => 'কিছু জায়গা খালি করে আবার চেষ্টা করুন। কিছুই বদলানো হয়নি।';

  @override
  String get cleanTheAppThatShared => 'যে অ্যাপ এটি শেয়ার করেছিল সেটি হয়তো ফিরিয়ে নিয়েছে। আবার শেয়ার করে দেখুন।';

  @override
  String get cleanTheAppThatSharedDesk => 'এটি হয়তো সরে গেছে, অথবা অন্য কোনো অ্যাপ এটি ধরে রেখেছে। আবার বেছে নিয়ে দেখুন।';

  @override
  String get cleanNoAppOnThis => 'এই ফোনের কোনো অ্যাপ ফাইলটি নেয়নি।';

  @override
  String get cleanCouldNotSaveIt => 'সেভ করা গেল না। ফোনে জায়গা আছে কিনা দেখুন।';

  @override
  String get cleanCouldNotSaveItDesk => 'সেভ করা গেল না। কম্পিউটারে জায়গা আছে কিনা দেখুন।';

  @override
  String get cleanTheOriginalIsGone => 'আসলটি মুছে গেছে। পরিষ্কার কপিটি থাকছে।';

  @override
  String get cleanAndroidWouldNotDelete => 'Android এটি ডিলিট করতে দেয়নি। গ্যালারি থেকে নিজে সরিয়ে দিন।';

  @override
  String get cleanCleanCopy => 'পরিষ্কার কপি';

  @override
  String get cleanShareCleanCopy => 'পরিষ্কার কপি শেয়ার করুন';

  @override
  String get cleanSaveToGallery => 'গ্যালারিতে সেভ করুন';

  @override
  String get cleanSaveToGalleryDesk => 'পরিষ্কার কপি সেভ করুন';

  @override
  String get commonStop => 'থামান';

  @override
  String get cleanReadingTheFile => 'ফাইল পড়া হচ্ছে';

  @override
  String get cleanCleaning => 'পরিষ্কার হচ্ছে';

  @override
  String cleanOf(Object prettySize, Object prettySize2) {
    return '$prettySize2-এর মধ্যে $prettySize';
  }

  @override
  String get cleanEverythingStaysOnThis => 'সবকিছু এই ফোনেই থাকে।';

  @override
  String get cleanEverythingStaysOnThisDesk => 'সবকিছু এই কম্পিউটারেই থাকে।';

  @override
  String get cleanAlreadyClean => 'আগে থেকেই পরিষ্কার।';

  @override
  String get cleanClean => 'পরিষ্কার।';

  @override
  String get cleanThereWasNothingTo => 'খুঁজে পাওয়ার মতো কিছু ছিল না।';

  @override
  String get cleanNothingLeftToFind => 'খুঁজে পাওয়ার মতো আর কিছু নেই।';

  @override
  String get cleanSameVideoSameQuality => 'একই ভিডিও, একই মান';

  @override
  String get cleanSamePictureSameQuality => 'একই ছবি, একই মান';

  @override
  String get cleanSamePicture => 'একই ছবি';

  @override
  String cleanRemoved(Object label) {
    return '$label, সরানো হয়েছে';
  }

  @override
  String get cleanRemoved2 => 'সরানো হয়েছে';

  @override
  String get cleanWithTheLocationInside => 'ভেতরে লোকেশনসহ। যে এটি পাবে সে আপনার রাস্তাও জেনে যাবে।';

  @override
  String get cleanWithEverythingItKnew => 'এর জানা সবকিছু এখনও ভেতরে রেখে।';

  @override
  String get cleanOriginal => 'আসল';

  @override
  String get cleanClean2 => 'পরিষ্কার';

  @override
  String get cleanSavedToYourGallery => 'আপনার গ্যালারিতে সেভ হয়েছে।';

  @override
  String get cleanSavedToYourGalleryDesk => 'আপনার বেছে নেওয়া জায়গায় সেভ হয়েছে।';

  @override
  String cleanTheOriginalIsStill(Object what) {
    return 'আসলটিও এখনও আছে, $what';
  }

  @override
  String cleanTheOriginalIsStillWhereIt(Object what) {
    return 'আসলটি এখনও আগের জায়গায় আছে, $what Kryfo এখান থেকে এটি সরাতে পারে না, তাই যে অ্যাপ থেকে এসেছে সেখানে ডিলিট করুন।';
  }

  @override
  String get cleanDeleteTheOriginal => 'আসলটি ডিলিট করুন';

  @override
  String get cleanKeepBoth => 'দুটোই রাখুন';

  @override
  String get commonDone => 'হয়েছে';

  @override
  String get cleanAndroidWillAskYou => 'ANDROID আপনাকে নিশ্চিত করতে বলবে';

  @override
  String get contactYourNameForThem => 'তাঁর জন্য আপনার দেওয়া নাম';

  @override
  String get contactStaysOnThisPhone => 'এই ফোনেই থাকে। তাঁরা কখনো দেখেন না।';

  @override
  String get contactStaysOnThisPhoneDesk => 'এই কম্পিউটারেই থাকে। তাঁরা কখনো দেখেন না।';

  @override
  String get contactClear => 'সাফ করুন';

  @override
  String get contactMessage => 'মেসেজ';

  @override
  String get contactKeysVerified => 'চাবি যাচাই করা';

  @override
  String get contactVerifyKeys => 'চাবি যাচাই করুন';

  @override
  String get contactVouches => 'সুপারিশ';

  @override
  String get contactUnmute => 'আনমিউট';

  @override
  String get contactMute => 'মিউট';

  @override
  String get contactUnpin => 'আনপিন';

  @override
  String get contactPinToTop => 'ওপরে পিন করুন';

  @override
  String get contactArchive => 'আর্কাইভ';

  @override
  String get contactOutOfTheList => 'আবার না লেখা পর্যন্ত তালিকার বাইরে';

  @override
  String contactBlock(Object name) {
    return '$name-কে ব্লক করবেন?';
  }

  @override
  String get contactTheirMessagesStopArriving => 'তাঁর মেসেজ আসা বন্ধ হবে। তাঁকে জানানো হয় না।';

  @override
  String get contactDeleteChat => 'চ্যাট ডিলিট করুন';

  @override
  String get contactMessagesAndContactGone => 'মেসেজ আর কন্টাক্ট, এই ফোন থেকে মুছে যাবে';

  @override
  String get contactMessagesAndContactGoneDesk => 'মেসেজ আর কন্টাক্ট, এই কম্পিউটার থেকে মুছে যাবে';

  @override
  String get contactDeleteThisChat => 'এই চ্যাট ডিলিট করবেন?';

  @override
  String get contactEveryMessageAndThe => 'প্রতিটি মেসেজ আর কন্টাক্ট এই ফোন থেকে মুছে যাবে। তাঁকে কিছুই পাঠানো হয় না।';

  @override
  String get contactEveryMessageAndTheDesk => 'প্রতিটি মেসেজ আর কন্টাক্ট এই কম্পিউটার থেকে মুছে যাবে। তাঁকে কিছুই পাঠানো হয় না।';

  @override
  String get commonDelete => 'ডিলিট করুন';

  @override
  String get contactDeleted => 'ডিলিট হয়েছে';

  @override
  String get contactToday => 'আজ';

  @override
  String contactD(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count দি',
      one: '$count দি',
    );
    return '$_temp0';
  }

  @override
  String contactMo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count মাস',
      one: '$count মাস',
    );
    return '$_temp0';
  }

  @override
  String contactY(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count বছর',
      one: '$count বছর',
    );
    return '$_temp0';
  }

  @override
  String get contactVerified => 'যাচাই করা';

  @override
  String get contactChatting => 'চ্যাট করছেন';

  @override
  String get contactNothingSharedYet => 'এখনও কিছু শেয়ার করা হয়নি';

  @override
  String contactSharedMedia(Object count) {
    return 'শেয়ার করা মিডিয়া · $count';
  }

  @override
  String get donateBitcoin => 'Bitcoin';

  @override
  String get donateText => '₿';

  @override
  String get donateBadgeUnlocks => 'ব্যাজ খোলে';

  @override
  String get donateMonero => 'Monero';

  @override
  String get donateManualNoBadge => 'নিজে যাচাই · ব্যাজ নেই';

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
        'supporter': 'আপনার আগের bitcoin পেমেন্ট দেখা গেছে · সমর্থক ব্যাজ খুলেছে',
        'patron': 'আপনার আগের bitcoin পেমেন্ট দেখা গেছে · পৃষ্ঠপোষক ব্যাজ খুলেছে',
        'guardian': 'আপনার আগের bitcoin পেমেন্ট দেখা গেছে · রক্ষক ব্যাজ খুলেছে',
        'other': 'আপনার আগের bitcoin পেমেন্ট দেখা গেছে · সমর্থক ব্যাজ খুলেছে',
      },
    );
    return '$_temp0';
  }

  @override
  String get donateSupport => 'সমর্থন';

  @override
  String get donateKeepKryfo => 'Kryfo-কে *স্বাধীন* রাখুন';

  @override
  String get donateNoAdsNoInvestors => 'বিজ্ঞাপন নেই, বিনিয়োগকারী নেই, বিক্রি করার কিছু নেই। সমর্থকরা যা দেন তাতেই এটি চলে।';

  @override
  String get donateBackItAnonymouslyBadge => 'নাম না জানিয়ে সমর্থন করুন। ব্যাজ আপনার ইচ্ছায়।\n*প্রাইভেসির প্রতিটি ফিচার বিনামূল্যে।*';

  @override
  String get donateAuditTitle => 'নিরাপত্তা অডিটের খরচে সাহায্য করুন';

  @override
  String get donateAuditLine => 'এখানকার দান একটি স্বাধীন অডিটের জন্য জমা হয়। পুরো রিপোর্ট প্রকাশ্যে থাকবে।';

  @override
  String get donateCard => 'কার্ড';

  @override
  String get donateCardOneTime => 'আপনার ব্রাউজারে একবারের দান। পরিমাণ আপনি বেছে নেবেন।';

  @override
  String get donateCardMarios => 'আমাদের ফিসক্যাল হোস্ট ঠিক না হওয়া পর্যন্ত কার্ডের পেমেন্ট সরাসরি Marios-এর কাছে যায়।';

  @override
  String get donateCardSeesName => 'পেমেন্ট কোম্পানি আপনার নাম দেখে। ক্রিপ্টো হলো ব্যক্তিগত উপায়।';

  @override
  String get donateCardPay => 'কার্ডে পেমেন্ট করুন';

  @override
  String get donateNoBitcoinCard => 'bitcoin নেই? কার্ডে পেমেন্ট করুন';

  @override
  String get donateCardNoBadge => 'কার্ডের দানে ব্যাজ খোলে না।';

  @override
  String donateAddressCheckItAgainst(Object coinName) {
    return '$coinName ঠিকানা · আপনার ওয়ালেটের সাথে মিলিয়ে নিন';
  }

  @override
  String get donateAddressCopiedClearsIn => 'ঠিকানা কপি হয়েছে · 60 সেকেন্ডে মুছে যাবে';

  @override
  String get donateCopyAddress => 'ঠিকানা কপি করুন';

  @override
  String get donateBitcoinIsVerifiedBy => 'bitcoin আমাদের নিজেদের নোড যাচাই করে, তাই পেমেন্ট পৌঁছালেই আপনার ব্যাজ নিজে থেকে খুলে যায়।';

  @override
  String get donateWeCanTVerify => 'বাইরের কোনো সার্ভিসকে আপনার সম্পর্কে জিজ্ঞেস না করে আমরা এই চেইন যাচাই করতে পারি না, তাই আমরা তা করি না। চাইলে পাঠাতে পারেন। এতে ব্যাজ খুলবে না।';

  @override
  String get donateBitcoinBadgesNeedOnion => 'bitcoin ব্যাজের জন্য প্রাইভেট লাগে';

  @override
  String get donateSwitchToOnion => 'প্রাইভেটে যান';

  @override
  String get donatePayWithBitcoin => 'bitcoin দিয়ে পেমেন্ট করুন  →';

  @override
  String get donateBadgesStartAt20 => 'ব্যাজ শুরু \$20 থেকে';

  @override
  String get donateShowTheAddress => 'ঠিকানা দেখান';

  @override
  String donateReviewAmount(String amount) {
    return 'bitcoin-এ $amount';
  }

  @override
  String get donateWhatTheBadgeGives => 'ব্যাজে যা পাবেন';

  @override
  String get donateGivesMark => 'আপনার নামের পাশে একটি চিহ্ন। কে দেখবে, আদৌ কেউ দেখবে কিনা, তা আপনি ঠিক করবেন।';

  @override
  String get donateGivesReceipt => 'এই ফোনে রাখা একটি সাইন করা রসিদ। কোনো অ্যাকাউন্ট ছাড়াই এটি ব্যাজের প্রমাণ দেয়।';

  @override
  String get donateGivesReceiptDesk => 'এই কম্পিউটারে রাখা একটি সাইন করা রসিদ। কোনো অ্যাকাউন্ট ছাড়াই এটি ব্যাজের প্রমাণ দেয়।';

  @override
  String get donateGivesFree => 'ব্যাজ থাকুক বা না থাকুক, প্রাইভেসির প্রতিটি ফিচার বিনামূল্যেই থাকে।';

  @override
  String get donateAddressOnTap => 'নিচে ট্যাপ করলে ঠিকানাটি তৈরি হয়। এক ঘণ্টা এটি আপনারই থাকে, তাই ফিরে এলে একই ঠিকানা পাবেন।';

  @override
  String get donateBitcoinBusy => 'bitcoin এখন ব্যস্ত। পরে আবার চেষ্টা করুন বা কার্ডে পেমেন্ট করুন।';

  @override
  String get donateBusyPlainAddress => 'আপনি এখনও নিচের ঠিকানায় bitcoin পাঠাতে পারেন। এতে কোনো ব্যাজ পাবেন না।';

  @override
  String get donateSameAddressAgain => 'এটি সেই ঠিকানা যা আপনি আগে খুলেছিলেন। আগেই পাঠিয়ে থাকলে এখানে অপেক্ষা করুন।';

  @override
  String get donateReachingThePaymentService => 'Tor দিয়ে পেমেন্ট সার্ভিসে পৌঁছানো হচ্ছে…';

  @override
  String get donateThisCanTakeUp => 'এতে এক-দুই মিনিট লাগতে পারে';

  @override
  String donateSThisCanTake(Object waited) {
    return '$waited সে · এতে এক-দুই মিনিট লাগতে পারে';
  }

  @override
  String get donateUseTheAddressInstead => 'বরং ঠিকানাটি ব্যবহার করুন';

  @override
  String get donateThePaymentServiceIs => 'পেমেন্ট সার্ভিসটি একটি Onion ঠিকানা, আর শুধু প্রাইভেটেই সেখানে পৌঁছানো যায়। কিছুই পাঠানো হয়নি।';

  @override
  String get donateTorWasSlowTo => 'পেমেন্ট সার্ভিসে পৌঁছাতে Tor-এর দেরি হয়েছে। আপনি নিচের ঠিকানায় দান করতে পারেন, কিন্তু আপনার ব্যাজ নিজে থেকে খুলবে না। ব্যাজের জন্য পরে আবার চেষ্টা করুন।';

  @override
  String get donateThePaymentServiceIsHavingTrouble => 'পেমেন্ট সার্ভিসে এখন সমস্যা হচ্ছে। আপনি এখনও নিচের ঠিকানায় দান করতে পারেন, কিন্তু আপনার ব্যাজ নিজে থেকে খুলবে না। ব্যাজের জন্য পরে আবার চেষ্টা করুন।';

  @override
  String get commonTryAgain => 'আবার চেষ্টা করুন';

  @override
  String donateBtc(Object btc) {
    return '$btc BTC';
  }

  @override
  String donateSendExactlyThisAmount(Object fmtLeft) {
    return 'ঠিক এই পরিমাণটাই পাঠান · মেয়াদ শেষ হবে $fmtLeft-এ';
  }

  @override
  String get donateOpenWallet => 'ওয়ালেট খুলুন';

  @override
  String get donateThisScreenUpdatesItself => 'আপনার পেমেন্ট দেখা যাওয়ার সাথে সাথেই এই স্ক্রিন নিজে থেকে বদলে যাবে।\nএটি খোলা রাখুন। কিছুই সংরক্ষণ করা হয় না, আর কিছুই আপনাকে চিহ্নিত করে না।';

  @override
  String get donateWatchingTheChainFor => 'চেইনে আপনার পেমেন্টের দিকে নজর রাখা হচ্ছে';

  @override
  String get donateThisInvoiceExpired => 'এই ইনভয়েসের মেয়াদ শেষ';

  @override
  String get donateInvoicesTimeOutIf => 'ইনভয়েসের মেয়াদ ফুরিয়ে যায়। আগেই পেমেন্ট পাঠিয়ে থাকলে এটি খোলা রাখুন: কিছুক্ষণ ধরে আমরা প্রতি মিনিটে সার্ভিসকে আবার জিজ্ঞেস করি, আর পরেরবার আপনি সমর্থন খুললেও। যখন খুশি নতুন একটি শুরু করুন।';

  @override
  String get donateNewInvoice => 'নতুন ইনভয়েস';

  @override
  String get donateIPaidCheckAgain => 'পেমেন্ট করেছি, আবার দেখুন';

  @override
  String get donateNoWallet => 'এখানে কোনো ওয়ালেট অ্যাপ bitcoin লিংক খোলে না। বরং ঠিকানাটি কপি করুন।';

  @override
  String get donateChecking => 'দেখা হচ্ছে…';

  @override
  String get donateNotSeenYet => 'এখনও দেখা যায়নি। পেমেন্ট দেখাতে কয়েক মিনিট লাগতে পারে।';

  @override
  String get donatePaymentConfirmed => 'পেমেন্ট নিশ্চিত হয়েছে';

  @override
  String get donateThankYouForKeeping => 'Kryfo-কে স্বাধীন রাখার জন্য ধন্যবাদ।';

  @override
  String donateVerifiedOnChainYou(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'চেইনে যাচাই হয়েছে। আপনি এখন একজন সমর্থক। এটা কেউ আপনার কাছ থেকে কেড়ে নিতে পারবে না।',
        'patron': 'চেইনে যাচাই হয়েছে। আপনি এখন একজন পৃষ্ঠপোষক। এটা কেউ আপনার কাছ থেকে কেড়ে নিতে পারবে না।',
        'guardian': 'চেইনে যাচাই হয়েছে। আপনি এখন একজন রক্ষক। এটা কেউ আপনার কাছ থেকে কেড়ে নিতে পারবে না।',
        'other': 'চেইনে যাচাই হয়েছে। আপনি এখন একজন সমর্থক। এটা কেউ আপনার কাছ থেকে কেড়ে নিতে পারবে না।',
      },
    );
    return '$_temp0';
  }

  @override
  String donateVerifiedBadgeStays(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'চেইনে যাচাই হয়েছে। আবার দান করার জন্য ধন্যবাদ। আপনার সমর্থক ব্যাজ থাকছে।',
        'patron': 'চেইনে যাচাই হয়েছে। আবার দান করার জন্য ধন্যবাদ। আপনার পৃষ্ঠপোষক ব্যাজ থাকছে।',
        'guardian': 'চেইনে যাচাই হয়েছে। আবার দান করার জন্য ধন্যবাদ। আপনার রক্ষক ব্যাজ থাকছে।',
        'other': 'চেইনে যাচাই হয়েছে। আবার দান করার জন্য ধন্যবাদ। আপনার সমর্থক ব্যাজ থাকছে।',
      },
    );
    return '$_temp0';
  }

  @override
  String get donateWearMyBadge => 'আমার ব্যাজ দেখান';

  @override
  String get donateJustGladToHelp => 'সাহায্য করতে পেরেই খুশি';

  @override
  String get gettingMessagesAlwaysOn => 'সবসময় চালু';

  @override
  String get gettingMessagesMostPrivate => 'সবচেয়ে ব্যক্তিগত';

  @override
  String get gettingMessagesMessagesArriveInstantlyNothing => 'সবচেয়ে বেশি ব্যাটারি খরচ করে।\nসঙ্গে সঙ্গে আসে, আর কিছুই Tor-এর বাইরে যায় না।';

  @override
  String get gettingMessagesArriveInstantlyFast => 'সবচেয়ে বেশি ব্যাটারি খরচ করে।\nদ্রুত মোডে সঙ্গে সঙ্গে আসে।';

  @override
  String get gettingMessagesCheckIns => 'চেক-ইন';

  @override
  String get gettingMessagesLightest => 'সবচেয়ে হালকা';

  @override
  String get gettingMessagesKryfoLooksForMessages => 'Kryfo প্রতি 15 মিনিটে দেখে, তাই মেসেজ দেরিতে আসতে পারে।\nব্যাটারির ওপর চাপ কম।';

  @override
  String get gettingMessagesAGenericAlertWith => 'একটি সাধারণ সতর্কবার্তা, প্রেরক বা মেসেজের লেখা ছাড়া';

  @override
  String get gettingMessagesShowsMessageTextIn => 'Kryfo লক থাকা অবস্থায়ও নোটিফিকেশনে মেসেজের লেখা দেখায়।';

  @override
  String get gettingMessagesWhenThePhoneSits => 'ফোন অনেকক্ষণ নড়াচড়া না করলে Android চেক-ইনগুলোর মধ্যে ফাঁক বাড়িয়ে দেয়। ওপরের লাইনে আসল শেষ চেক-ইনটি দেখানো হয়। Kryfo খোলা থাকলে যুক্ত থাকে।';

  @override
  String get groupChatJumpToTheNewest => 'সবচেয়ে নতুনটিতে যান';

  @override
  String get groupChatYou => 'আপনি';

  @override
  String get groupChatVoiceMessage => 'ভয়েস মেসেজ';

  @override
  String get groupChatQuotedPhoto => 'ছবি';

  @override
  String get groupChatMessageUnavailable => 'মেসেজ পাওয়া যাচ্ছে না';

  @override
  String get groupChatTorIsNotUp => 'Tor এখনও যুক্ত নয় · লিংক প্রিভিউ নেই';

  @override
  String get groupChatCouldnTReachIt => 'পেজটিতে পৌঁছানো গেল না · লিংক প্রিভিউ নেই';

  @override
  String get groupChatNoTitleCameBack => 'পেজটির কোনো শিরোনাম নেই · লিংক প্রিভিউ নেই';

  @override
  String get groupChatCouldnTFetchIt => 'প্রিভিউ আনা গেল না';

  @override
  String get groupChatCamera => 'ক্যামেরা';

  @override
  String get groupChatGallery => 'গ্যালারি';

  @override
  String get groupChatVideo => 'ভিডিও';

  @override
  String get groupChatGifFromPhone => 'ফোন থেকে GIF';

  @override
  String get groupChatGifFromPhoneDesk => 'কম্পিউটার থেকে GIF';

  @override
  String get groupChatCouldNotReadThat => 'ফাইলটি পড়া গেল না';

  @override
  String get groupChatGifTooBig8 => 'GIF খুব বড় · সর্বোচ্চ 8 MB';

  @override
  String get groupChatCouldNotCleanThat => 'GIF-টি পরিষ্কার করা গেল না';

  @override
  String get groupChatCouldNotCleanThatVideo => 'ভিডিওটি পরিষ্কার করা গেল না';

  @override
  String get groupChatToday => 'আজ';

  @override
  String get groupChatYesterday => 'গতকাল';

  @override
  String get groupChatYou2 => 'আপনি';

  @override
  String groupChatThisChatHasPins(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'এই চ্যাটে আগে থেকেই $countStringটি পিন আছে',
      one: 'এই চ্যাটে আগে থেকেই $countStringটি পিন আছে',
    );
    return '$_temp0';
  }

  @override
  String get groupChatUnpinThisMessage => 'এই মেসেজ আনপিন করবেন?';

  @override
  String get groupChatPinThisMessage => 'এই মেসেজ পিন করবেন?';

  @override
  String get groupChatItLeavesThePinned => 'এটি এখানকার সবার জন্য পিন করা তালিকা থেকে সরে যাবে।';

  @override
  String get groupChatItGoesUnderThe => 'এটি এখানকার সবার জন্য চ্যাটের ওপরে পিনের নিচে থাকবে।';

  @override
  String get groupChatUnpin => 'আনপিন';

  @override
  String get groupChatPinIt => 'পিন করুন';

  @override
  String get groupChatNotNow => 'এখন নয়';

  @override
  String get groupChatSaved => 'সেভ করা';

  @override
  String get groupChatRemovedFromSaved => 'সেভ করা থেকে সরানো হয়েছে';

  @override
  String get groupChatForwardTo => 'ফরোয়ার্ড করুন';

  @override
  String get groupChatNoContactsToForward => 'ফরোয়ার্ড করার মতো কোনো কন্টাক্ট নেই';

  @override
  String get groupChatEditMessage => 'মেসেজ এডিট করুন';

  @override
  String get groupChatUnsendMessage => 'মেসেজ ফিরিয়ে নিন';

  @override
  String get groupChatItDisappearsWithNo => 'এটি সবার জন্য ডিলিট হয়ে যাবে।';

  @override
  String get groupChatUnsend => 'ফিরিয়ে নিন';

  @override
  String groupChatThisRoomAndEverything(Object expiryWords) {
    return 'এই রুম আর এর সবকিছু $expiryWords পরে মুছে যাবে';
  }

  @override
  String groupChatGhostModeOnBurns(Object fmtBurn) {
    return 'সময় বাঁধা মেসেজ · $fmtBurn পরে মুছে যায়';
  }

  @override
  String get groupChatGroupCreatedSayHi => 'গ্রুপ তৈরি হয়েছে। হ্যালো বলুন।';

  @override
  String get groupChatNoMessagesYet => 'এখনও কোনো মেসেজ নেই।';

  @override
  String get groupChatEveryoneHereReads => 'আপনি যা লেখেন এখানকার সবাই তা পড়েন।';

  @override
  String get groupChatNobodyHereYet => 'এখনও এখানে কেউ নেই।';

  @override
  String get groupChatShareTheRoomLink => 'রুমের লিংক শেয়ার করুন। যে যোগ দেবে সে তখন থেকে যা লেখা হয় তা পড়বে।';

  @override
  String get groupChatNobodyToReadIt => 'এটি পড়ার মতো এখানে আর কেউ নেই।';

  @override
  String get groupChatThisMessageCanT => 'এই মেসেজ দেখানো যাচ্ছে না';

  @override
  String groupChatS(Object s) {
    return '$s সে';
  }

  @override
  String groupChatM(Object s) {
    return '$s মি';
  }

  @override
  String groupChatH(Object s) {
    return '$s ঘ';
  }

  @override
  String groupChatD(Object s) {
    return '$s দি';
  }

  @override
  String groupChatHere(int count, Object time) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$time · এখানে $countString জন',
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
      other: '$countString জন সদস্য',
      one: '$countString জন সদস্য',
    );
    return '$_temp0';
  }

  @override
  String get groupChatSearchThisChat => 'এই চ্যাটে খুঁজুন';

  @override
  String groupChatReplyingTo(Object name) {
    return '$name-কে উত্তর দিচ্ছেন';
  }

  @override
  String get groupChatReplyingToYou => 'আপনাকে উত্তর দিচ্ছেন';

  @override
  String get groupChatOpenTheCamera => 'ক্যামেরা খুলুন';

  @override
  String get groupChatMessage => 'মেসেজ';

  @override
  String get groupChatSupporter => 'সমর্থক';

  @override
  String get groupChatEdited => 'এডিট করা';

  @override
  String get groupChatTapToRetry => '! আবার চেষ্টা করতে ট্যাপ করুন';

  @override
  String groupChatFileReach(int have, int count) {
    final intl.NumberFormat haveNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String haveString = haveNumberFormat.format(have);
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      have,
      locale: localeName,
      other: 'পাঠানো হয়েছে · $countString জনের মধ্যে $haveString জন পেয়েছেন',
      one: 'পাঠানো হয়েছে · $countString জনের মধ্যে $haveString জন পেয়েছেন',
      zero: 'পাঠানো হয়েছে · পথে আছে',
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
      other: 'পাঠানো হয়েছে · $countString জন পাননি',
      one: 'পাঠানো হয়েছে · $countString জন পাননি',
    );
    return '$_temp0';
  }

  @override
  String get groupChatReply => 'উত্তর দিন';

  @override
  String get groupChatPin => 'পিন করুন';

  @override
  String get groupChatUnsave => 'সেভ থেকে সরান';

  @override
  String get groupChatForward => 'ফরোয়ার্ড';

  @override
  String get groupInfoGroup => 'গ্রুপ';

  @override
  String get groupInfoRenameGroup => 'গ্রুপের নাম বদলান';

  @override
  String get groupInfoRename => 'নাম বদলান';

  @override
  String get groupInfoNoContactsToAdd => 'যোগ করার মতো কোনো কন্টাক্ট নেই';

  @override
  String get groupInfoCouldNotAdd => 'যোগ করা গেল না';

  @override
  String groupInfoRemove(Object haloId) {
    return '$haloId-কে সরাবেন?';
  }

  @override
  String get groupInfoTheyWillStopReceiving => 'তাঁরা এই গ্রুপের মেসেজ আর পাবেন না।';

  @override
  String get groupInfoResetLink => 'লিংক রিসেট করুন';

  @override
  String get groupInfoResetTheRoomLink => 'রুমের লিংক রিসেট করবেন?';

  @override
  String get groupInfoResetLinkLine => 'পুরোনো লিংক আর কাজ করবে না। রুমে যাঁরা আছেন তাঁরা থাকবেন এবং নতুন লিংক পাবেন।';

  @override
  String get groupInfoRemoveRoomLine => 'রুমের লিংক দিয়ে তাঁরা আবার যোগ দিতে পারেন। তাঁদের বাইরে রাখতে লিংক রিসেট করুন। যাঁরা এখনও রুমে আছেন তাঁরা নতুনটি পাবেন।';

  @override
  String get groupInfoRemoveAndResetLink => 'সরান ও লিংক রিসেট করুন';

  @override
  String get groupInfoCouldNotResetLink => 'লিংক রিসেট করা গেল না';

  @override
  String get roomLinkNewLinkTheOld => 'নতুন লিংক। পুরোনোটি আর কাজ করে না।';

  @override
  String appGroupHoldsUpTo(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'একটি গ্রুপে সর্বোচ্চ $countString জন থাকতে পারেন',
      one: 'একটি গ্রুপে সর্বোচ্চ $countString জন থাকতে পারেন',
    );
    return '$_temp0';
  }

  @override
  String get commonRemove => 'সরান';

  @override
  String get groupInfoClearChat => 'চ্যাট সাফ করবেন?';

  @override
  String get groupInfoEveryMessageHereIs => 'এখানকার প্রতিটি মেসেজ এই ফোন থেকে মুছে ফেলা হবে। এতে শুধু আপনার কপি সাফ হয়, অন্য সদস্যদের কপি থেকে যায়।';

  @override
  String get groupInfoEveryMessageHereIsDesk => 'এখানকার প্রতিটি মেসেজ এই কম্পিউটার থেকে মুছে ফেলা হবে। এতে শুধু আপনার কপি সাফ হয়, অন্য সদস্যদের কপি থেকে যায়।';

  @override
  String get groupInfoClear => 'সাফ করুন';

  @override
  String get groupInfoChatCleared => 'চ্যাট সাফ হয়েছে';

  @override
  String get groupInfoLeaveRoom => 'রুম ছেড়ে যাবেন?';

  @override
  String get groupInfoLeaveGroup => 'গ্রুপ ছেড়ে যাবেন?';

  @override
  String get groupInfoEverythingInItIs => 'এর সবকিছু এখনই এই ফোন থেকে মুছে ফেলা হবে, আর এখানে আপনি যে চাবি ব্যবহার করেছেন তা চিরতরে চলে যাবে।';

  @override
  String get groupInfoEverythingInItIsDesk => 'এর সবকিছু এখনই এই কম্পিউটার থেকে মুছে ফেলা হবে, আর এখানে আপনি যে চাবি ব্যবহার করেছেন তা চিরতরে চলে যাবে।';

  @override
  String groupChatYouWereRemovedFrom(Object name) {
    return 'আপনাকে $name থেকে সরানো হয়েছে';
  }

  @override
  String get groupInfoLeaveGroupLine => 'আপনি এর মেসেজ আর পাবেন না, আর এর সবকিছু এই ফোন থেকে মুছে ফেলা হবে।';

  @override
  String get groupInfoLeaveGroupLineDesk => 'আপনি এর মেসেজ আর পাবেন না, আর এর সবকিছু এই কম্পিউটার থেকে মুছে ফেলা হবে।';

  @override
  String get groupInfoLeaveGroupAdmin => 'আপনি এর মেসেজ আর পাবেন না, আর এর সবকিছু এই ফোন থেকে মুছে ফেলা হবে। আপনি এর অ্যাডমিন, তাই আপনি চলে গেলে কেউ আর সদস্য বদলাতে বা এর নাম বদলাতে পারবেন না।';

  @override
  String get groupInfoLeaveGroupAdminDesk => 'আপনি এর মেসেজ আর পাবেন না, আর এর সবকিছু এই কম্পিউটার থেকে মুছে ফেলা হবে। আপনি এর অ্যাডমিন, তাই আপনি চলে গেলে কেউ আর সদস্য বদলাতে বা এর নাম বদলাতে পারবেন না।';

  @override
  String get groupInfoLeaveRoomMaker => 'এর সবকিছু এখনই এই ফোন থেকে মুছে ফেলা হবে, আর এখানে আপনি যে চাবি ব্যবহার করেছেন তা চিরতরে চলে যাবে। রুমটি আপনি তৈরি করেছেন, তাই এর লিংক দিয়ে আর কেউ ঢুকতে পারবে না।';

  @override
  String get groupInfoLeaveRoomMakerDesk => 'এর সবকিছু এখনই এই কম্পিউটার থেকে মুছে ফেলা হবে, আর এখানে আপনি যে চাবি ব্যবহার করেছেন তা চিরতরে চলে যাবে। রুমটি আপনি তৈরি করেছেন, তাই এর লিংক দিয়ে আর কেউ ঢুকতে পারবে না।';

  @override
  String get groupInfoLeave => 'ছেড়ে যান';

  @override
  String get groupInfoGroupInfo => 'গ্রুপের তথ্য';

  @override
  String groupInfo1Member(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString জন সদস্য',
      one: '$countString জন সদস্য',
    );
    return '$_temp0';
  }

  @override
  String get groupInfoAdmin => 'অ্যাডমিন';

  @override
  String get groupInfoMembers2 => 'সদস্য';

  @override
  String get groupInfoInvite => 'আমন্ত্রণ';

  @override
  String get commonAdd => 'যোগ করুন';

  @override
  String get groupInfoYou => 'আপনি';

  @override
  String get groupInfoRemoveFromGroup => 'গ্রুপ থেকে সরান';

  @override
  String get groupInfoWallpaper => 'ওয়ালপেপার';

  @override
  String get groupInfoSharedMedia => 'শেয়ার করা মিডিয়া';

  @override
  String get groupInfoLeaveRoom2 => 'রুম ছেড়ে যান';

  @override
  String get groupInfoLeaveGroup2 => 'গ্রুপ ছেড়ে যান';

  @override
  String get groupInfoAddMembers => 'সদস্য যোগ করুন';

  @override
  String groupInfoAdd(Object pickedLength) {
    return '$pickedLength জনকে যোগ করুন';
  }

  @override
  String handleYouAre(Object h) {
    return 'আপনি @$h';
  }

  @override
  String get handlePublicHandle => 'প্রকাশ্য ইউজারনেম';

  @override
  String get handleOptionalYourThreeWords => 'ঐচ্ছিক। আপনার তিনটি শব্দ যেভাবেই হোক কাজ করবে।';

  @override
  String get handleHintName => 'name';

  @override
  String get handleALineAboutYou => 'আপনার সম্পর্কে এক লাইন · ঐচ্ছিক';

  @override
  String get handleClaiming => 'নেওয়া হচ্ছে…';

  @override
  String get handleClaimThisHandle => 'এই ইউজারনেম নিন';

  @override
  String get handleAnyoneWithThisLink => 'এই লিংক যার কাছে আছে সে আপনার সাথে ব্যক্তিগত চ্যাট শুরু করতে পারে। এতে আপনার আমন্ত্রণ ছাড়া আর কিছু থাকে না।';

  @override
  String get handleLinkCopied => 'লিংক কপি হয়েছে';

  @override
  String get handleDeleteThisHandle => 'আমার @name সরান';

  @override
  String handleDeleteTitle(Object handle) {
    return '@$handle সরাবেন?';
  }

  @override
  String get handleDeleteLine => 'Kryfo এটি পাঠানো বন্ধ করে। তাদের ফোন যাচাই করলে আপনার কন্টাক্টরা তাদের দেওয়া নাম বা আপনার তিনটি শব্দ দেখবে।';

  @override
  String get handleDeleteYes => 'আমার @name সরান';

  @override
  String get handleDeleting => 'সরানো হচ্ছে…';

  @override
  String get handleChecking => 'দেখা হচ্ছে…';

  @override
  String get handleAvailable => 'পাওয়া যাবে';

  @override
  String get handleAlreadyTaken => 'আগেই নেওয়া হয়েছে';

  @override
  String get handleNameRule => '5 থেকে 20 অক্ষর: a-z, 0-9 বা _';

  @override
  String get handleWhatAHandleDoes => 'ইউজারনেম কী করে';

  @override
  String get handleAnyoneWhoKnowsIt => 'যে এটি জানে সে আপনাকে মেসেজ করার অনুরোধ পাঠাতে পারে। পেজে শুধু আপনার আমন্ত্রণ আর আপনার লেখা লাইনটি থাকে, আর কিছু নয়, আর কে এটি পড়ে তার কোনো হিসাব রাখা হয় না। যখন খুশি এটি ডিলিট করতে পারেন।';

  @override
  String handleIsNotYoursOn(Object handle) {
    return 'এই ফোনে @$handle আপনার নয়';
  }

  @override
  String handleIsNotYoursOnDesk(Object handle) {
    return 'এই কম্পিউটারে @$handle আপনার নয়';
  }

  @override
  String handleTheRegistryHoldsIt(Object handle) {
    return 'রেজিস্ট্রিতে এটি অন্য একটি চাবির নামে আছে, সম্ভবত রিস্টোরের আগে এই ফোনে থাকা কোনো পরিচয়। যাঁরা @$handle যোগ করেন তাঁরা আপনার কাছে পৌঁছান না। এখান থেকে এটি ছাড়া বা বদলানো যায় না। অন্য একটি নাম বেছে নিন।';
  }

  @override
  String handleTheRegistryHoldsItDesk(Object handle) {
    return 'রেজিস্ট্রিতে এটি অন্য একটি চাবির নামে আছে, সম্ভবত রিস্টোরের আগে এই কম্পিউটারে থাকা কোনো পরিচয়। যাঁরা @$handle যোগ করেন তাঁরা আপনার কাছে পৌঁছান না। এখান থেকে এটি ছাড়া বা বদলানো যায় না। অন্য একটি নাম বেছে নিন।';
  }

  @override
  String get handleForgetItOnThis => 'এই ফোনে এটি ভুলে যান';

  @override
  String get handleForgetItOnThisDesk => 'এই কম্পিউটারে এটি ভুলে যান';

  @override
  String get homeAddAContact => 'কন্টাক্ট যোগ করুন';

  @override
  String get commonSettings => 'সেটিংস';

  @override
  String get homeYourKryfo => 'আপনার Kryfo';

  @override
  String homeDateWeekday(Object weekday) {
    return '$weekday,';
  }

  @override
  String get homeAnHour => 'এক ঘণ্টা';

  @override
  String homeHours(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ঘণ্টা',
      one: '$countString ঘণ্টা',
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
      other: '$countString মিনিট',
      one: '$countString মিনিট',
    );
    return '$_temp0';
  }

  @override
  String get homeKryfoIsOffline => 'Kryfo অফলাইন';

  @override
  String homeTorHasNotBeen(Object howLong) {
    return '$howLong ধরে Tor যুক্ত হতে পারছে না। যুক্ত না হওয়া পর্যন্ত কিছুই আসতে বা যেতে পারবে না।';
  }

  @override
  String get homeReconnecting => 'আবার যুক্ত হচ্ছে';

  @override
  String get homeReconnect => 'আবার যুক্ত হোন';

  @override
  String get homeWhatIsWrong => 'সমস্যা কী';

  @override
  String get homeKryfoWillCheckIn => 'Kryfo প্রতি 15 মিনিটে চেক-ইন করবে';

  @override
  String get homeYourPhoneKeepsStopping => 'আপনার ফোন বারবার Kryfo থামিয়ে দিচ্ছে';

  @override
  String get homeItHasClosedKryfo => 'আজ এটি তিনবার Kryfo বন্ধ করেছে, তাই মেসেজ দেরিতে এসেছে বা অপেক্ষায় ছিল। চেক-ইন এতে টিকে থাকে: সবসময় যুক্ত থাকার বদলে Kryfo প্রতি 15 মিনিটে জেগে ওঠে।';

  @override
  String get homeSwitchToCheckIns => 'চেক-ইনে যান';

  @override
  String get homeNotNow => 'এখন নয়';

  @override
  String get homeNotificationsAreOff => 'নোটিফিকেশন বন্ধ';

  @override
  String get homeAndroidIsBlockingThem => 'Android এগুলো আটকে রাখছে, তাই Kryfo বন্ধ থাকলে কিছুই আপনার কাছে পৌঁছায় না। খুললে মেসেজ তবুও আসে।';

  @override
  String get homeCouldnTOpenIt => 'খোলা গেল না। ফোনের সেটিংসে Kryfo খুঁজুন';

  @override
  String get homeTurnThemOn => 'চালু করুন';

  @override
  String get homeLeaveThemOff => 'বন্ধই থাক';

  @override
  String get homeKeepWaiting => 'অপেক্ষা করুন';

  @override
  String get homeFirstRunBridgeHint => 'এখনও যুক্ত হচ্ছে? একবার VPN দিয়ে যুক্ত হোন, অথবা ব্রিজ পেস্ট করুন।';

  @override
  String get homeOffline => 'অফলাইন';

  @override
  String get homeWaiting => 'অপেক্ষায়';

  @override
  String get homeNothingWaitingToSend => 'পাঠানোর অপেক্ষায় কিছু নেই';

  @override
  String homeWaitingSendsWhenYou(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countStringটি অপেক্ষায় · আপনি ফিরলে চলে যাবে',
    );
    return '$_temp0';
  }

  @override
  String get homeNoKryfosYet => 'আপনার চ্যাটগুলো এখানে দেখা যাবে';

  @override
  String get homeScanTheirCodeSend => 'তাঁদের কোড স্ক্যান করুন, একটি লিংক পাঠান, অথবা তাঁদের দেওয়া @ইউজারনেম লিখুন।';

  @override
  String get homeScanTheirCodeSendDesk => 'তাঁদের একটি লিংক পাঠান, অথবা তাঁদের দেওয়া @ইউজারনেম লিখুন।';

  @override
  String get homeAddSomeone => 'কাউকে যোগ করুন';

  @override
  String get homeArchived => 'আর্কাইভ';

  @override
  String home1Chat(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countStringটি চ্যাট',
      one: '$countStringটি চ্যাট',
    );
    return '$_temp0';
  }

  @override
  String get homeGroups => 'গ্রুপ';

  @override
  String get homeRoom => 'রুম';

  @override
  String get homeNew => 'নতুন';

  @override
  String homeRoomExpired(Object expiredRoomName) {
    return '$expiredRoomName · রুমের মেয়াদ শেষ';
  }

  @override
  String get homeMentionedYou => 'আপনাকে উল্লেখ করেছে';

  @override
  String homeMembers(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString জন সদস্য',
      one: '$countString জন সদস্য',
    );
    return '$_temp0';
  }

  @override
  String get homeSupporter => 'সমর্থক';

  @override
  String get homeUnmute => 'আনমিউট';

  @override
  String get homeMute => 'মিউট';

  @override
  String get homeArchive => 'আর্কাইভ';

  @override
  String get homeDeleteChat => 'চ্যাট ডিলিট করুন';

  @override
  String get homeMessagesAndContactGone => 'মেসেজ আর কন্টাক্ট, এই ফোন থেকে মুছে যাবে';

  @override
  String get homeMessagesAndContactGoneDesk => 'মেসেজ আর কন্টাক্ট, এই কম্পিউটার থেকে মুছে যাবে';

  @override
  String get homeDeleteThisChat => 'এই চ্যাট ডিলিট করবেন?';

  @override
  String homeEveryMessageWithGoes(Object c) {
    return '$c-এর সাথে প্রতিটি মেসেজ মুছে যাবে, আর তিনি আর কন্টাক্ট থাকবেন না। এতে শুধু এই ফোন সাফ হয়। তাঁর কপি তাঁর কাছেই থাকে। তিনি আবার মেসেজ করলে তা অনুরোধে আসবে।';
  }

  @override
  String homeEveryMessageWithGoesDesk(Object c) {
    return '$c-এর সাথে প্রতিটি মেসেজ মুছে যাবে, আর তিনি আর কন্টাক্ট থাকবেন না। এতে শুধু এই কম্পিউটার সাফ হয়। তাঁর কপি তাঁর কাছেই থাকে। তিনি আবার মেসেজ করলে তা অনুরোধে আসবে।';
  }

  @override
  String get homeQueued => 'লাইনে আছে';

  @override
  String get homeBlocked => 'ব্লক করা';

  @override
  String get homeRoomInvite => 'রুমের আমন্ত্রণ';

  @override
  String get homeNow => 'এখন';

  @override
  String homeM(Object inMinutes) {
    return '$inMinutes মি';
  }

  @override
  String homeH(Object inHours) {
    return '$inHours ঘ';
  }

  @override
  String get homeYesterday => 'গতকাল';

  @override
  String homeD(Object inDays) {
    return '$inDays দি';
  }

  @override
  String get homeNoteToSelf => 'নিজের জন্য নোট';

  @override
  String get homeOnlyOnThisPhone => 'শুধু এই ফোনে';

  @override
  String get homeOnlyOnThisPhoneDesk => 'শুধু এই কম্পিউটারে';

  @override
  String get homeSaved => 'সেভ করা';

  @override
  String get homeKeptFromEveryChat => 'সব চ্যাট থেকে রাখা';

  @override
  String get homeRequests => 'অনুরোধ';

  @override
  String home1PersonWantsTo(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString জন আপনার সাথে যোগাযোগ করতে চান',
      one: '$countString জন আপনার সাথে যোগাযোগ করতে চান',
    );
    return '$_temp0';
  }

  @override
  String introduceGotItButCould(Object b, Object c) {
    return '$b পেয়েছেন, কিন্তু $c-এর কাছে পৌঁছানো যায়নি';
  }

  @override
  String introduceGotItButCouldNotBe(Object c, Object b) {
    return '$c পেয়েছেন, কিন্তু $b-এর কাছে পৌঁছানো যায়নি';
  }

  @override
  String introduceIntroduced(Object b, Object c) {
    return '$b আর $c এখন একে অপরের কার্ড পেয়েছেন';
  }

  @override
  String get introduceCouldNotReachEither => 'কারও কাছেই পৌঁছানো যায়নি। পরে আবার চেষ্টা করুন';

  @override
  String introduceIntroduceTo(Object peerName) {
    return '$peerName-কে পরিচয় করিয়ে দিন...';
  }

  @override
  String get introduceBothOfThemGet => 'দুজনেই অন্যজনের কার্ড পান। অন্যজনের জন্য আপনার দেওয়া নাম কেউই দেখেন না।';

  @override
  String get introduceNoOneElseTo => 'পরিচয় করিয়ে দেওয়ার মতো এখনও আর কেউ নেই। আগে আরেকটি কন্টাক্ট যোগ করুন।';

  @override
  String get introduceANoteLikeMy => 'একটি নোট, যেমন “আমার কাজিন” (ঐচ্ছিক)';

  @override
  String introduceOfIntroductionsLeftThis(int max, int left) {
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String maxString = maxNumberFormat.format(max);
    final intl.NumberFormat leftNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String leftString = leftNumberFormat.format(left);

    String _temp0 = intl.Intl.pluralLogic(
      max,
      locale: localeName,
      other: 'এই সপ্তাহে $maxStringটির মধ্যে $leftStringটি পরিচয় করানো বাকি',
      one: 'এই সপ্তাহে $maxStringটির মধ্যে $leftStringটি পরিচয় করানো বাকি',
    );
    return '$_temp0';
  }

  @override
  String introduceNoIntroductionsLeftNext(Object refillPhrase) {
    return 'আর কোনো পরিচয় করানো বাকি নেই। পরেরটি খালি হবে $refillPhrase';
  }

  @override
  String get introduceIntroduce => 'পরিচয় করিয়ে দিন';

  @override
  String get keyVerificationSafetyNumber => 'নিরাপত্তা নম্বর';

  @override
  String get keyVerificationNewNumber => 'এটি খোলা থাকার সময় তাঁর নিরাপত্তা কোড বদলেছে। এটিই নতুন নম্বর: আবার মিলিয়ে নিন।';

  @override
  String get keyVerificationKeyMoved => 'তাঁর নিরাপত্তা কোড এইমাত্র বদলেছে। নতুন নম্বরটি মিলিয়ে নিন।';

  @override
  String keyVerificationNoKeyYet(Object peerName) {
    return '$peerName-এর কাছ থেকে এখনও কোনো চাবি আসেনি। তিনি আপনাকে লিখলে তাঁর নম্বর এখানে দেখা যাবে।';
  }

  @override
  String keyVerificationWith(Object peerName) {
    return '$peerName-এর সাথে';
  }

  @override
  String keyVerificationCompareAll(Object peerName) {
    return '$peerName-এর সাথে সামনাসামনি বা ভরসার কোনো কলে 12টি গ্রুপই মিলিয়ে নিন। প্রতিটি গ্রুপ মিললে মাঝখানে কেউ নেই এবং আপনার মেসেজ শুধু আপনাদের দুজনের জন্য।';
  }

  @override
  String get keyVerificationOtherChannel => 'লিখে মিলিয়ে নেওয়াও চলে: Kryfo ছাড়া অন্য কোনো পথে পাঠান, যেমন ইমেল বা অন্য কোনো মেসেঞ্জার।';

  @override
  String get keyVerificationVerified => 'যাচাই করা';

  @override
  String get keyVerificationMarkAsVerified => 'যাচাই করা হিসেবে চিহ্নিত করুন';

  @override
  String get lockFileThatPasswordDoesNot => 'এই পাসওয়ার্ড দিয়ে এটি খোলে না।';

  @override
  String get lockFileThisFileIsDamaged => 'ফাইলটি নষ্ট।';

  @override
  String get lockFileThisFileWasLocked => 'এই ফাইলটি পাসওয়ার্ড দিয়ে নয়, একটি চাবি দিয়ে লক করা।';

  @override
  String get lockFileThisIsNotA => 'এটি লক করা ফাইল নয়।';

  @override
  String get lockFileNotEnoughFreeMemory => 'এখন যথেষ্ট খালি মেমরি নেই।';

  @override
  String get lockFileStopped => 'থেমেছে।';

  @override
  String get lockFileItNeedsAPassword => 'এর জন্য পাসওয়ার্ড লাগবে।';

  @override
  String get lockFileKryfoCouldNotRead => 'Kryfo ফাইলটি পড়তে বা লিখতে পারেনি।';

  @override
  String get lockFileCheckCapitalsAndSpaces => 'বড় হাতের অক্ষর আর স্পেস দেখে নিন। কেউ এটি রিসেট করতে পারে না।';

  @override
  String get lockFileItMayHaveBeen => 'পথে হয়তো এটি কেটে গেছে। আবার পাঠাতে বলুন। কিছুই সেভ হয়নি।';

  @override
  String get lockFileItOpensWithThe => 'এটি খোলে যাঁর জন্য তৈরি তাঁর চাবি ফাইল দিয়ে, কম্পিউটারে age টুলে। Kryfo পাসওয়ার্ডের ধরনটি খোলে।';

  @override
  String get lockFileKryfoOpensFilesLocked => 'Kryfo age দিয়ে লক করা ফাইল খোলে। সেগুলোর নাম সাধারণত .age দিয়ে শেষ হয়।';

  @override
  String get lockFileCloseAFewApps => 'কয়েকটি অ্যাপ বন্ধ করে আবার চেষ্টা করুন। পাসওয়ার্ড যাচাইয়ে এক মুহূর্তের জন্য কয়েকশো মেগাবাইট লাগে।';

  @override
  String get lockFileNothingWasSaved => 'কিছুই সেভ হয়নি।';

  @override
  String get lockFileTypeOneOrLet => 'নিজে একটি লিখুন, অথবা Kryfo-কে চারটি শব্দ সাজেস্ট করতে দিন।';

  @override
  String get lockFileTheAppThatHolds => 'যে অ্যাপে এটি আছে সেটি হয়তো ফিরিয়ে নিয়েছে। আবার বেছে নিন।';

  @override
  String get lockFileHidePassword => 'পাসওয়ার্ড লুকান';

  @override
  String get lockFileShowPassword => 'পাসওয়ার্ড দেখান';

  @override
  String get lockFileChangeFile => 'ফাইল বদলান';

  @override
  String get lockFileChange => 'বদলান';

  @override
  String lockFileOf(Object prettySize, Object prettySize2) {
    return '$prettySize2-এর মধ্যে $prettySize';
  }

  @override
  String get lockFileEverythingStaysOnThis => 'সবকিছু এই ফোনেই থাকে।';

  @override
  String get lockFileEverythingStaysOnThisDesk => 'সবকিছু এই কম্পিউটারেই থাকে।';

  @override
  String get lockFileCouldNotMakeOne => 'তৈরি করা গেল না। নিজে একটি লিখুন।';

  @override
  String get lockFileWriteItDownBefore => 'ফাইল লক করার আগে এটি লিখে রাখুন';

  @override
  String get lockFileNoAppOnThis => 'এই ফোনের কোনো অ্যাপ ফাইলটি নেয়নি।';

  @override
  String get linkNoAppOpens => 'এই ফোনের কোনো অ্যাপ এই লিংক খোলে না।';

  @override
  String get linkNoAppOpensDesk => 'এই কম্পিউটারের কোনো অ্যাপ এই লিংক খোলে না।';

  @override
  String get placeStubLocation => 'লোকেশন';

  @override
  String get lockFileSaved => 'সেভ হয়েছে';

  @override
  String get lockFileCouldNotSaveIt => 'সেখানে সেভ করা গেল না। অন্য ফোল্ডার বেছে নিন।';

  @override
  String get lockFileLocked => 'লক করা';

  @override
  String get lockFileLockAFile => 'ফাইল লক করুন';

  @override
  String get lockFileMixingThePassword => 'পাসওয়ার্ড মেশানো হচ্ছে';

  @override
  String get lockFileLocking => 'লক হচ্ছে';

  @override
  String get lockFileSaveToFiles => 'Files-এ সেভ করুন';

  @override
  String get lockFileSaveToFilesDesk => 'ফাইল সেভ করুন';

  @override
  String get lockFileLockFile => 'ফাইল লক করুন';

  @override
  String get lockFileOnePassword => 'একটি পাসওয়ার্ড।';

  @override
  String get lockFileNothingElseOpensIt => 'আর কিছুতে এটি খোলে না।';

  @override
  String get lockFileFile => 'ফাইল';

  @override
  String lockFileFromFiles(Object prettySize) {
    return '$prettySize · Files থেকে';
  }

  @override
  String get lockFileFromFiles2 => 'Files থেকে';

  @override
  String get lockFilePassword => 'পাসওয়ার্ড';

  @override
  String get lockFileSuggestFourWords => 'চারটি শব্দ সাজেস্ট করুন';

  @override
  String get lockFileTypeItAgain => 'আবার লিখুন';

  @override
  String get lockFileTheTwoDoNot => 'দুটো এখনও মেলেনি।';

  @override
  String get lockFileHideTheFileName => 'ফাইলের নাম লুকান';

  @override
  String lockFileItWillBeCalled(Object name) {
    return 'এর নাম হবে “$name”। তাঁদের বলে দিন এটি কী ধরনের ফাইল।';
  }

  @override
  String get lockFileTheNameAloneCan => 'শুধু নাম দেখেই ভেতরে কী আছে বোঝা যেতে পারে।';

  @override
  String get lockFileAnyoneWithThePassword => 'পাসওয়ার্ড যার কাছে আছে সে এটি খুলতে পারে, Kryfo-তে বা বিনামূল্যের age টুল থাকা যেকোনো কম্পিউটারে। পাসওয়ার্ড ভুলে গেলে ফাইলটি চিরতরে হারাবে। কেউ এটি রিসেট করতে পারে না।';

  @override
  String get lockFileLocked2 => 'লক হয়েছে।';

  @override
  String get lockFileOnlyThePasswordOpens => 'শুধু পাসওয়ার্ড দিয়েই এটি খোলে।';

  @override
  String lockFileSafeToEmailOr(Object prettySize) {
    return '$prettySize · ইমেলে পাঠানো বা USB স্টিকে রাখা যায়';
  }

  @override
  String get lockFileNoKryfoOnThe => 'অন্য পাশে Kryfo নেই? কম্পিউটারে:';

  @override
  String get lockFileItAsksForThe => 'এটি পাসওয়ার্ড চাইবে। age বিনামূল্যে পাওয়া যায় age-encryption.org-এ';

  @override
  String lockTooManyTriesS(Object lockState) {
    return 'অনেকবার চেষ্টা হয়েছে · $lockState সে';
  }

  @override
  String get lockNotIt => 'এটি নয়';

  @override
  String get lockYourPin => 'আপনার PIN';

  @override
  String get lockUseFingerprint => 'আঙুলের ছাপ ব্যবহার করুন';

  @override
  String get lockSetupUnlockWithFingerprint => 'আঙুলের ছাপ দিয়ে আনলক করবেন?';

  @override
  String get lockSetupThePinStillWorks => 'আপনি চাইলে PIN সবসময়ই কাজ করবে। এটি শুধু দ্রুত।';

  @override
  String get lockSetupUseFingerprint => 'আঙুলের ছাপ ব্যবহার করুন';

  @override
  String get lockSetupTurningOn => 'চালু হচ্ছে…';

  @override
  String get lockSetupPinOnly => 'শুধু PIN';

  @override
  String get lockSetupOnceMore => 'আরেকবার';

  @override
  String get lockSetupSetAPin => 'একটি PIN দিন';

  @override
  String get lockSetupThoseWereDifferentFrom => 'দুটো আলাদা ছিল। আবার শুরু থেকে।';

  @override
  String get lockSetupTheSameFourDigits => 'আবার একই সংখ্যাগুলো';

  @override
  String get lockSetupFourDigitsAnythingYou => 'চার বা তার বেশি সংখ্যা, যা আপনার মনে থাকবে';

  @override
  String get modesFast => 'দ্রুত';

  @override
  String get modesNotChanged => 'মোড বদলায়নি। আবার চেষ্টা করুন।';

  @override
  String get modesSwitching => 'বদলানো হচ্ছে…';

  @override
  String get modesSpeed => 'গতি';

  @override
  String get modesPrivacy => 'ও প্রাইভেসি';

  @override
  String get movedWipeThisPhone => 'এই ফোন থেকে Kryfo পুরোপুরি মুছে ফেলবেন?';

  @override
  String get movedWipeThisPhoneDesk => 'এই কম্পিউটার থেকে Kryfo পুরোপুরি মুছে ফেলবেন?';

  @override
  String get movedEverythingKryfoHoldsHere => 'Kryfo এখানে যা রাখে সবকিছু চলে যাবে: মেসেজ, কন্টাক্ট, চাবি। অন্য ডিভাইসে সবই থেকে যাবে। এটি আর ফেরানো যাবে না।';

  @override
  String get movedWipeIt => 'পুরোপুরি মুছে ফেলুন';

  @override
  String get movedNotMovingAfterAll => 'শেষ পর্যন্ত সরছেন না?';

  @override
  String get movedOnlyDoThisIf => 'ব্যাকআপটি কোথাও কখনো ইমপোর্ট না হয়ে থাকলেই শুধু এটি করুন। হয়ে থাকলে এখন দুটো ডিভাইসে একই পরিচয় আছে, আর দুটোতেই মেসেজ হারাতে শুরু করবে।';

  @override
  String get movedIMStayingHere => 'আমি এখানেই থাকছি';

  @override
  String get movedStayingHere => 'এখানেই থাকা হচ্ছে';

  @override
  String movedKryfoWillCloseNow(Object myId) {
    return 'Kryfo এখন বন্ধ হবে। $myId হিসেবে আবার খুলতে আইকনে ট্যাপ করুন।';
  }

  @override
  String movedKryfoWillCloseNowDesk(Object myId) {
    return 'Kryfo এখন বন্ধ হবে। $myId হিসেবে খুলতে আবার চালু করুন।';
  }

  @override
  String get movedReopenKryfo => 'Kryfo আবার খুলুন';

  @override
  String get movedThisKryfoHasMoved => 'এই Kryfo সরে গেছে';

  @override
  String movedIsNowOnAnother(Object myId) {
    return '$myId এখন অন্য একটি ডিভাইসে। এখানে যা ছিল এই ফোন এখনও তা দেখাতে পারে, কিন্তু এতে নতুন কিছু আসবে না, আর এখান থেকে যা পাঠাবেন তা কারও কাছে পৌঁছাবে না।';
  }

  @override
  String movedIsNowOnAnotherDesk(Object myId) {
    return '$myId এখন অন্য একটি ডিভাইসে। এখানে যা ছিল এই কম্পিউটার এখনও তা দেখাতে পারে, কিন্তু এতে নতুন কিছু আসবে না, আর এখান থেকে যা পাঠাবেন তা কারও কাছে পৌঁছাবে না।';
  }

  @override
  String get movedKeepItToRead => 'পড়ার জন্য রেখে দিন';

  @override
  String get movedWipeThisPhone2 => 'এই ফোন থেকে Kryfo পুরোপুরি মুছে ফেলুন';

  @override
  String get movedWipeThisPhone2Desk => 'এই কম্পিউটার থেকে Kryfo পুরোপুরি মুছে ফেলুন';

  @override
  String get movedIMNotMoving => 'শেষ পর্যন্ত আমি সরছি না';

  @override
  String get myKryfoAHandleIs3 => 'ইউজারনেম হয় 3 থেকে 20টি অক্ষর, সংখ্যা বা _';

  @override
  String get myKryfoInviteCopiedClearsIn => 'আমন্ত্রণ কপি হয়েছে · 60 সেকেন্ডে মুছে যাবে';

  @override
  String get myKryfoAddMeOnKryfo2 => 'Kryfo-তে আমাকে যোগ করুন';

  @override
  String get myKryfoAddSomeone => 'কাউকে যোগ করুন';

  @override
  String get myKryfoKryfoDoesnTScan => 'Kryfo আপনার কন্টাক্ট স্ক্যান করে না, এটাই আসল কথা।';

  @override
  String get myKryfoIfThisLinkEnds => 'এই লিংক আপনার অনিচ্ছায় কোথাও পৌঁছে গেলে সেটিংসে রিসেট করুন। তখন যাঁদের কাছে আছে তাঁদের সবার নতুন লিংক লাগবে।';

  @override
  String get myKryfoWayQr => 'QR কোড দেখান';

  @override
  String get myKryfoWayQrLine => 'একসাথে থাকলে সবচেয়ে ভালো';

  @override
  String get myKryfoWayCode => 'একটি কোড পড়ে শোনান';

  @override
  String get myKryfoWayCodeLine => 'আটটি সংখ্যা, দশ মিনিট';

  @override
  String get myKryfoWayLink => 'একটি লিংক পাঠান';

  @override
  String get myKryfoWayLinkLine => 'যেকোনো মেসেঞ্জারে';

  @override
  String get myKryfoWayIntro => 'পরিচয় করিয়ে নিন';

  @override
  String get myKryfoWayIntroLine => 'দুজনেরই চেনা একজন বন্ধু';

  @override
  String get myKryfoWayName => 'তাঁদের @name লিখুন';

  @override
  String get myKryfoWayNameLine => 'তাঁরা একটি নিয়ে থাকলে কাজ করে';

  @override
  String get myKryfoMakeACode => 'কোড তৈরি করুন';

  @override
  String get myKryfoAlreadyShareAFriend => 'Kryfo-তে দুজনেরই চেনা কোনো বন্ধু আছেন? তিনি তাঁর চ্যাট থেকে আপনাদের দুজনের পরিচয় করিয়ে দিতে পারেন, তখন অনুরোধ লাগে না।';

  @override
  String get myKryfoHandleCopied => 'ইউজারনেম কপি হয়েছে';

  @override
  String get myKryfoPointYourPhonesAt => 'দুজনের ফোন মুখোমুখি ধরুন। কিছুই কোনো সার্ভারের মধ্য দিয়ে যায় না।';

  @override
  String get myKryfoPointYourPhonesAtDesk => 'তাঁরা নিজেদের ফোন দিয়ে এই কোড স্ক্যান করবেন। কিছুই কোনো সার্ভারের মধ্য দিয়ে যায় না।';

  @override
  String get myKryfoScanTheirsInstead => 'বরং তাঁদেরটি স্ক্যান করুন';

  @override
  String get myKryfoTheyReadYouA => 'তাঁরা আপনাকে কোড পড়ে শোনাচ্ছেন';

  @override
  String get myKryfoYourLinkAppearsOnce => 'যুক্ত হলে আপনার লিংক দেখা যাবে';

  @override
  String get myKryfoTheLinkCarriesYour => 'লিংকে থাকে আপনার তিনটি শব্দ, আপনার ঠিকানা আর চ্যাট শুরু করার চাবি। সেটিংসে রিসেট না করা পর্যন্ত এটি কাজ করে।';

  @override
  String get myKryfoSendTheLink => 'লিংক পাঠান';

  @override
  String get myKryfoAsACard => 'কার্ড হিসেবে';

  @override
  String get myKryfoAnImageWithThe => 'QR-সহ একটি ছবি';

  @override
  String get myKryfoAsAFile => 'ফাইল হিসেবে';

  @override
  String get myKryfoContactFile => 'কন্টাক্ট ফাইল';

  @override
  String get myKryfoTheLookupAsksFor => 'খোঁজার সময় শুধু ওই একটি নাম পাঠানো হয়, আপনার সম্পর্কে কিছুই নয়। তাঁদের কাছে আপনার প্রথম মেসেজ তবুও অনুরোধ হিসেবেই যাবে।';

  @override
  String get myKryfoLooking => 'খোঁজা হচ্ছে…';

  @override
  String get myKryfoFindThem => 'খুঁজুন';

  @override
  String get myKryfoYourAddressAppearsOnce => 'যুক্ত হলে আপনার ঠিকানা দেখা যাবে';

  @override
  String get myKryfoAPublicHandle => 'একটি প্রকাশ্য ইউজারনেম';

  @override
  String get myKryfoPutItInA => 'বায়োতে দিন। যে এটি জানে সে আপনাকে খুঁজে পাবে।';

  @override
  String get myKryfoANamePeopleCan => 'এমন একটি নাম যা দিয়ে লোকে আপনাকে খুঁজে পায়। না নেওয়া পর্যন্ত বন্ধ।';

  @override
  String get newGroupCouldNotCreate => 'তৈরি করা গেল না';

  @override
  String get newGroupNewGroup => 'নতুন গ্রুপ';

  @override
  String get newGroupCreating => 'তৈরি হচ্ছে…';

  @override
  String get newGroupCreate => 'তৈরি করুন';

  @override
  String get newGroupGroupName => 'গ্রুপের নাম';

  @override
  String get newGroupMembers => 'সদস্য';

  @override
  String get newGroupPickAtLeastOne => 'অন্তত একজনকে বেছে নিন';

  @override
  String newGroupSelected(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString জন বেছে নেওয়া',
    );
    return '$_temp0';
  }

  @override
  String get newGroupAddAtLeastOne => 'গ্রুপ তৈরি করার আগে অন্তত একটি কন্টাক্ট যোগ করুন।';

  @override
  String get newGroupNeedsContacts => 'গ্রুপ তৈরি হয় আপনার কন্টাক্টদের নিয়ে';

  @override
  String get newGroupAddSomeoneFirst => 'আগে কাউকে যোগ করুন। রুমের জন্য কন্টাক্ট লাগে না: লিংক যার কাছে আছে সে-ই যোগ দিতে পারে।';

  @override
  String get notesDeleteThisNote => 'এই নোট ডিলিট করবেন?';

  @override
  String get notesHoldHint => 'কপি বা ডিলিট করতে নোট চেপে ধরুন।';

  @override
  String get notesMenu => 'নোটের মেনু';

  @override
  String get notesDeleteAll => 'সব নোট ডিলিট করুন';

  @override
  String get notesDeleteAllTitle => 'সব নোট ডিলিট করবেন?';

  @override
  String get notesDeleteAllLine => 'এই ফোনের প্রতিটি নোট চিরতরে চলে যাবে।';

  @override
  String get notesDeleteAllLineDesk => 'এই কম্পিউটারের প্রতিটি নোট চিরতরে চলে যাবে।';

  @override
  String get notesDeleteAllYes => 'সব ডিলিট করুন';

  @override
  String get notesThisWeek => 'এই সপ্তাহ';

  @override
  String get notesShowMore => 'আরও দেখান';

  @override
  String get notesShowLess => 'কম দেখান';

  @override
  String get notesGoneFromThisPhone => 'এটি এই ফোন থেকে চিরতরে চলে গেছে।';

  @override
  String get notesGoneFromThisPhoneDesk => 'এটি এই কম্পিউটার থেকে চিরতরে চলে গেছে।';

  @override
  String get notesNoteToSelf => 'নিজের জন্য নোট';

  @override
  String get notesOnlyOnThisPhone => 'শুধু এই ফোনে';

  @override
  String get notesOnlyOnThisPhoneDesk => 'শুধু এই কম্পিউটারে';

  @override
  String get notesAQuietPlace => 'একটি নিরিবিলি জায়গা';

  @override
  String get notesJotAnythingDownIt => 'যা খুশি লিখে রাখুন। এটি এই ফোনেই থাকে, কখনো বাইরে যায় না।';

  @override
  String get notesJotAnythingDownItDesk => 'যা খুশি লিখে রাখুন। এটি এই কম্পিউটারেই থাকে, কখনো বাইরে যায় না।';

  @override
  String get notesJotSomethingDown => 'কিছু লিখে রাখুন…';

  @override
  String get notesExportNotes => 'নোট এক্সপোর্ট করুন';

  @override
  String get notesExport => 'এক্সপোর্ট';

  @override
  String get notesExportWorking => 'এক্সপোর্ট হচ্ছে…';

  @override
  String notesExportCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countStringটি নোট, পুরোনোগুলো আগে।',
      one: '$countStringটি নোট, পুরোনোটি আগে।',
    );
    return '$_temp0';
  }

  @override
  String get notesExportZip => 'ছবি আর ভয়েস নোট এগুলোর সাথে একটি zip-এ যায়।';

  @override
  String get notesExportText => 'সাধারণ লেখা';

  @override
  String get notesExportTextLine => 'একটি .txt ফাইল যা যেকোনো জায়গায় খোলে';

  @override
  String get notesExportMarkdown => 'Markdown';

  @override
  String get notesExportMarkdownLine => 'শিরোনামসহ একটি .md ফাইল, নোট অ্যাপের জন্য';

  @override
  String get notesExportLock => 'পাসফ্রেজ দিয়ে লক করুন';

  @override
  String get notesExportLockLine => 'টুল-এ “লক করা ফাইল খুলুন” দিয়ে খুলুন, অথবা কম্পিউটারে age দিয়ে';

  @override
  String get notesExportPlainTitle => 'পাসফ্রেজ ছাড়া এক্সপোর্ট করবেন?';

  @override
  String get notesExportPlainLine => 'এই ফাইল যে পাবে সে-ই এটি পড়তে পারবে।';

  @override
  String get notesExportPlainYes => 'পাসফ্রেজ ছাড়াই এক্সপোর্ট করুন';

  @override
  String get notesExportKeepLock => 'পাসফ্রেজ রাখুন';

  @override
  String get notesExportNotSaved => 'নোটগুলো সেভ হয়নি। ফাইলটি এখনও এখানে আছে।';

  @override
  String get notesExportGone => 'Kryfo লক হওয়ার সময় ফাইলটি মুছে গেছে। নতুন একটি তৈরি করতে আবার এক্সপোর্ট করুন।';

  @override
  String get notesExportHoldsInstaller => 'এই এক্সপোর্টে একটি অ্যাপ ইনস্টলার আছে, তাই এটি শেয়ার করা যাবে না। বরং আপনার ফোনে সেভ করুন।';

  @override
  String get notesExportHoldsInstallerDesk => 'এই এক্সপোর্টে একটি অ্যাপ ইনস্টলার আছে, তাই এটি শেয়ার করা যাবে না। বরং এই কম্পিউটারে সেভ করুন।';

  @override
  String get notesExportSaved => 'নোট সেভ হয়েছে';

  @override
  String notesExportSavedIn(String place) {
    return 'নোট $place-এ সেভ হয়েছে';
  }

  @override
  String get notesExportSavedUnchecked => 'নোট সেভ হয়েছে, কিন্তু Kryfo কপিটি যাচাই করতে পারেনি';

  @override
  String get notesExportFailed => 'নোট এক্সপোর্ট করা গেল না। কিছুই সেভ হয়নি।';

  @override
  String get notesExportTooLarge => 'এক্সপোর্ট করার জন্য খুব বড়। ছবি আর ভয়েস নোট মিলিয়ে 4 GB বা তার বেশি।';

  @override
  String get notesExportSubject => 'Kryfo নোট';

  @override
  String get onboardingPrivateByDefault => 'শুরু থেকেই ব্যক্তিগত';

  @override
  String get onboardingPrivateMessaging => 'ব্যক্তিগত মেসেজিং,\n*কোনো লুকানো শর্ত ছাড়াই*।';

  @override
  String get onboardingYourNameIsThree => '*আপনার নাম তিনটি শব্দ।*\nফোন নম্বর নেই, ইমেল নেই, কন্টাক্ট বুক নেই।';

  @override
  String get onboardingNobodyGetsInUnless => '*আপনি না চাইলে কেউ ঢুকতে পারে না।*\nপ্রকাশ্য @name ছাড়া কেউ আপনাকে খুঁজে পায় না।\nঅচেনা লোক শুধু দরজায় টোকা দিতে পারে।';

  @override
  String get onboardingTheFirstConnectionTakes => '*প্রথমবার যুক্ত হতে এক মিনিট লাগে।*\nKryfo আগে একটি ব্যক্তিগত পথ তৈরি করে। তারপর দ্রুত।';

  @override
  String get onboardingBegin => 'শুরু করুন';

  @override
  String get onboardingHaveABackupRestore => 'ব্যাকআপ আছে? রিস্টোর করুন →';

  @override
  String get onboardingKryfoIsOpenSource => 'Kryfo ওপেন সোর্স';

  @override
  String get onboardingYourKryfoId => 'আপনার নাম';

  @override
  String get onboardingGeneratedFromAKey => 'এমন একটি চাবি থেকে তৈরি যা শুধু এই ফোনেই আছে।\n*এই শব্দগুলো আর কারও নেই।*';

  @override
  String get onboardingGeneratedFromAKeyDesk => 'এমন একটি চাবি থেকে তৈরি যা শুধু এই কম্পিউটারেই আছে।\n*এই শব্দগুলো আর কারও নেই।*';

  @override
  String get onboardingTryAnother => 'আরেকটি দেখুন';

  @override
  String get onboardingUseThisName => 'এই নামটি নিন →';

  @override
  String get onboardingThreeWords => 'তিনটি শব্দ। *শুধু আপনার।*';

  @override
  String get onboardingContinue => 'চালিয়ে যান →';

  @override
  String get onboardingKryfoBuildsAPrivateRouteBefore => 'কিছু পাঠানোর আগে Kryfo একটি ব্যক্তিগত পথ তৈরি করে। আপনি অফলাইন থাকলে মেসেজ অপেক্ষা করে, আর আপনি ফিরলে পৌঁছে যায়।';

  @override
  String get onboardingYourIdentityLivesOn => 'আপনার পরিচয় থাকে এই ফোনে।\nপ্রস্তুত হলে সেটিংসে এর ব্যাকআপ নিন।';

  @override
  String get onboardingYourIdentityLivesOnDesk => 'আপনার পরিচয় থাকে এই কম্পিউটারে।\nপ্রস্তুত হলে সেটিংসে এর ব্যাকআপ নিন।';

  @override
  String get onboardingSilentAndAtThe => 'নিঃশব্দে, নোটিফিকেশন তালিকার একেবারে নিচে';

  @override
  String get onboardingItNeverBuzzesTurn => 'এটি কখনো ভাইব্রেট করে না।\nবন্ধ করলে Kryfo না খোলা পর্যন্ত মেসেজ অপেক্ষা করবে।';

  @override
  String get onboardingGotIt => 'বুঝেছি →';

  @override
  String get onboardingEveryWayToAdd => 'কাউকে যোগ করার সব উপায়';

  @override
  String get onboardingShowYourCodeSend => 'আপনার কোড দেখান, একটি লিংক শেয়ার করুন, অথবা তাঁদের @name লিখুন।';

  @override
  String get onboardingScanTheirs => 'তাঁদেরটি স্ক্যান করুন';

  @override
  String get onboardingPointTheCameraAt => 'তাঁদের কোডের দিকে ক্যামেরা ধরুন';

  @override
  String get onboardingNotNowAddPeople => 'এখন নয় · পরে লোক যোগ করুন';

  @override
  String get openLockedOpened => 'খোলা হয়েছে';

  @override
  String get openLockedOpenALockedFile => 'লক করা ফাইল খুলুন';

  @override
  String get openLockedCheckingThePassword => 'পাসওয়ার্ড যাচাই হচ্ছে';

  @override
  String get openLockedOpening => 'খোলা হচ্ছে';

  @override
  String get openLockedFile => 'ফাইল';

  @override
  String get openLockedOpenFile => 'ফাইল খুলুন';

  @override
  String get openLockedTypeThePassword => 'পাসওয়ার্ড লিখুন।';

  @override
  String get openLockedItOpensOnThis => 'এটি এই ফোনেই খোলে।';

  @override
  String get openLockedItOpensOnThisDesk => 'এটি এই কম্পিউটারেই খোলে।';

  @override
  String get openLockedLockedFile => 'লক করা ফাইল';

  @override
  String openLockedFromFiles(Object prettySize) {
    return '$prettySize · Files থেকে';
  }

  @override
  String get openLockedFromFiles2 => 'Files থেকে';

  @override
  String get openLockedPassword => 'পাসওয়ার্ড';

  @override
  String get openLockedThePasswordIsChecked => 'আগে পাসওয়ার্ড যাচাই করা হয়। তারপরই শুধু Kryfo জিজ্ঞেস করে খোলা ফাইলটি কোথায় রাখবে, আর সেটি সরাসরি সেখানে যায়।';

  @override
  String get openLockedOpened2 => 'খোলা হয়েছে।';

  @override
  String get openLockedSavedWhereYouChose => 'আপনার বেছে নেওয়া জায়গায় সেভ হয়েছে।';

  @override
  String get pairCodePairingCode => 'পেয়ারিং কোড';

  @override
  String get pairCodeShowACode => 'একটি কোড দেখান';

  @override
  String get pairCodeEnterOne => 'একটি লিখুন';

  @override
  String get pairCodeLooking => 'খোঁজা হচ্ছে…';

  @override
  String get pairCodeNothingThereYetTrying => 'এখনও কিছু নেই · আবার চেষ্টা হচ্ছে';

  @override
  String get pairCodeNothingAtThatCode => 'এই কোডে কিছু নেই। হয়তো এটি মুছে গেছে, অথবা তাঁরা এখনও শেয়ার করেননি।';

  @override
  String get pairCodeUnreached => 'রিলেতে পৌঁছানো গেল না। একটু পরে আবার চেষ্টা করুন।';

  @override
  String get pairCodeFailed => 'হলো না। আবার চেষ্টা করুন।';

  @override
  String get pairCodeAddThem => 'যোগ করুন';

  @override
  String get pairCodeKeyNumber => 'চাবির নম্বর';

  @override
  String get pairCodeNotAdded => 'যোগ করা হয়নি। তাঁদের কাছে নতুন কোড চান।';

  @override
  String get pairCodeEightDigits => 'আটটি সংখ্যা';

  @override
  String get pairCodeTypeTheEightDigits => 'তাঁরা যে আটটি সংখ্যা পড়ে শোনান সেগুলো লিখুন।';

  @override
  String get pairCodeOldCode => 'এই কোডটি Kryfo-র পুরোনো সংস্করণের। দুটো ফোনেই Kryfo 0.6 বা নতুন লাগবে।';

  @override
  String get pairCodeOldCodeDesk => 'এই কোডটি Kryfo-র পুরোনো সংস্করণের। দুটো ডিভাইসেই Kryfo 0.6 বা নতুন লাগবে।';

  @override
  String get pairCodeBothNeed06 => 'দুটো ফোনেই Kryfo 0.6 বা নতুন লাগবে।';

  @override
  String get pairCodeBothNeed06Desk => 'দুটো ডিভাইসেই Kryfo 0.6 বা নতুন লাগবে।';

  @override
  String get pairCodeWaitingForThem => 'তাঁদের অপেক্ষায়…';

  @override
  String get pairCodeStillWaiting => 'এখনও অপেক্ষা চলছে। তাঁদের স্ক্রিনে ভুল কোড লেখার কথা দেখালে একসাথে সংখ্যাগুলো মিলিয়ে নিন।';

  @override
  String get pairCodeUnanswered => 'কোনো উত্তর আসেনি। তাঁদের সাথে কোডটি মিলিয়ে আবার লিখুন।';

  @override
  String get pairCodeTooManyTries => 'এই কোড তিনবার চেষ্টা করা হয়েছে। তাঁদের কাছে নতুন একটি চান।';

  @override
  String get pairCodeRanOut => 'এই কোডের মেয়াদ শেষ। তাঁদের কাছে নতুন একটি চান।';

  @override
  String get pairCodeMatched => 'কোড মিলেছে। একে অপরকে যোগ করবেন?';

  @override
  String get pairCodeNotThem => 'ইনি নন';

  @override
  String get pairCodePanelReadEightDigitsOut => 'আটটি সংখ্যা জোরে পড়ে শোনান, আর আপনারা একে অপরকে যোগ করে ফেলবেন। আর কিছু দেওয়া-নেওয়ার দরকার নেই।';

  @override
  String get pairCodePanelOrMakeACode => 'অথবা পড়ে শোনানোর জন্য একটি কোড তৈরি করুন';

  @override
  String get pairCodePanelTheyOpenKryfoEight => 'তাঁরা Kryfo খুলবেন, যোগ করুন-এ ট্যাপ করবেন, পেয়ারিং কোড বেছে নিয়ে এই আটটি সংখ্যা লিখবেন। পরের জনের জন্য নতুন একটি তৈরি করুন।';

  @override
  String get pairCodePanelWrongTyped => 'ভুল কোড লেখা হয়েছে। আবার ধীরে ধীরে পড়ে শোনান।';

  @override
  String get pairCodePanelThreeWrong => 'তিনবার ভুল কোড লেখা হয়েছে, তাই এটি বন্ধ হয়ে গেছে। নতুন একটি তৈরি করুন।';

  @override
  String get pairCodePanelNotAdded => 'যোগ করা হয়নি। তাঁরা প্রস্তুত হলে নতুন কোড তৈরি করুন।';

  @override
  String get panicSetupThoseWereDifferentFrom => 'দুটো আলাদা ছিল। আবার শুরু থেকে।';

  @override
  String get panicSetupOnceMore => 'আরেকবার';

  @override
  String get panicSetupTheSameFourDigits => 'আবার একই সংখ্যাগুলো';

  @override
  String get photoKnowsEverythingInside => 'ভেতরের সবকিছু';

  @override
  String get photoKnowsVideo => 'ভিডিও';

  @override
  String get photoKnowsPhoto => 'ছবি';

  @override
  String get photoKnowsVideoCleaner => 'ভিডিও ক্লিনার';

  @override
  String get photoKnowsPhotoCleaner => 'ছবি ক্লিনার';

  @override
  String get photoKnowsRemoveAllOfIt => 'সবটা সরান';

  @override
  String get photoKnowsKeepItAsIt => 'যেমন আছে রাখুন';

  @override
  String get photoKnowsReadingTheFile => 'ফাইল পড়া হচ্ছে';

  @override
  String photoKnowsOf(Object prettySize, Object prettySize2) {
    return '$prettySize2-এর মধ্যে $prettySize';
  }

  @override
  String get photoKnowsEverythingStaysOnThis => 'সবকিছু এই ফোনেই থাকে।';

  @override
  String get photoKnowsEverythingStaysOnThisDesk => 'সবকিছু এই কম্পিউটারেই থাকে।';

  @override
  String photoKnowsMapWithAPin(Object place) {
    return 'পিনসহ মানচিত্র। $place';
  }

  @override
  String get photoKnowsDrawnOffline => 'অফলাইনে আঁকা';

  @override
  String photoKnowsShowEverything(Object title) {
    return '$title। সবকিছু দেখান';
  }

  @override
  String get pinsAppLock => 'অ্যাপ লক';

  @override
  String get pinsYourPin => 'আপনার PIN';

  @override
  String get commonOn => 'চালু';

  @override
  String get commonOff => 'বন্ধ';

  @override
  String get pinsOpensKryfoFourDigits => 'Kryfo খোলে। সামনে এলেই চাওয়া হয়।';

  @override
  String get pinsChangePin => 'PIN বদলান';

  @override
  String get pinsSetAPin => 'একটি PIN দিন';

  @override
  String get pinsTurnOff => 'বন্ধ করুন';

  @override
  String get pinsTurnOffTheApp => 'অ্যাপ লক বন্ধ করবেন?';

  @override
  String get pinsThePinGoesAnd => 'PIN চলে যাবে, আর এর সাথে মোছার PIN ও সব লুকানো চ্যাটও। আপনার ফোন যার হাতে থাকবে সে-ই আপনার হয়ে Kryfo খুলতে পারবে।';

  @override
  String get pinsThePinGoesAndDesk => 'PIN চলে যাবে, আর এর সাথে মোছার PIN ও সব লুকানো চ্যাটও। আপনার কম্পিউটারে যে বসবে সে-ই আপনার হয়ে Kryfo খুলতে পারবে।';

  @override
  String get pinsUnlockWithFingerprint => 'আঙুলের ছাপ দিয়ে আনলক';

  @override
  String get pinsFingerOpensDecoy => 'ছদ্ম PIN থাকা অবস্থায় বন্ধ: আঙুলের ছাপ শুধু ছদ্মটি খোলে।';

  @override
  String get pinsWipePin => 'মোছার PIN';

  @override
  String get pinsNeedsAPinFirst => 'আগে একটি PIN লাগবে';

  @override
  String get pinsSet => 'দিন';

  @override
  String get pinsChangeWipePin => 'মোছার PIN বদলান';

  @override
  String get pinsRemove => 'সরান';

  @override
  String get pinsRemoveTheWipePin => 'মোছার PIN সরাবেন?';

  @override
  String get pinsTheLockScreenKeeps => 'লক স্ক্রিনে আপনার PIN থাকবে। মোছার PIN আর কিছুই করবে না।';

  @override
  String profileCopied(Object what) {
    return '$what কপি হয়েছে';
  }

  @override
  String get profileProfile => 'প্রোফাইল';

  @override
  String get profileKryfoId => 'আপনার নাম';

  @override
  String get profileOnionAddress => 'Onion ঠিকানা';

  @override
  String get profileSupporterBadge => 'সমর্থক ব্যাজ';

  @override
  String profileYouAreAThank(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'আপনি একজন সমর্থক। ধন্যবাদ।',
        'patron': 'আপনি একজন পৃষ্ঠপোষক। ধন্যবাদ।',
        'guardian': 'আপনি একজন রক্ষক। ধন্যবাদ।',
        'other': 'আপনি একজন সমর্থক। ধন্যবাদ।',
      },
    );
    return '$_temp0';
  }

  @override
  String get profileShowMyBadge => 'আমার ব্যাজ দেখান';

  @override
  String get profileOnMyOwnScreens => 'আমার নিজের স্ক্রিনে';

  @override
  String get profileLetContactsSeeIt => 'কন্টাক্টদের দেখতে দিন';

  @override
  String get profileOffByDefault => 'শুরুতে বন্ধ';

  @override
  String get profileShareConnect => 'শেয়ার ও যোগাযোগ';

  @override
  String get profileMyKryfoCode => 'আমার Kryfo কোড';

  @override
  String get profileAddContact => 'কন্টাক্ট যোগ করুন';

  @override
  String get profileGiveAgain => 'আবার দান করুন';

  @override
  String get profileSupportKryfo => 'Kryfo-কে সমর্থন করুন';

  @override
  String get profileKryfoRunsOnWhat => 'মানুষ যা দেন তাতেই Kryfo চলে';

  @override
  String get profileKeepKryfoIndependent => 'Kryfo-কে স্বাধীন রাখুন';

  @override
  String get qrLink => 'লিংক';

  @override
  String get qrYourLinkAsTyped => 'আপনার লেখা লিংক হুবহু · কোনো ট্র্যাকিং রিডাইরেক্ট নেই';

  @override
  String get qrText => 'লেখা';

  @override
  String get qrStaysInTheCode => 'কোডের ভেতরেই থাকে · কোনো সার্ভার এটি রাখে না';

  @override
  String get qrWiFi => 'Wi-Fi';

  @override
  String get qrMadeOnThisPhone => 'এই ফোনে তৈরি · কোনো ওয়েবসাইট পাসওয়ার্ড দেখেনি';

  @override
  String get qrMadeOnThisPhoneDesk => 'এই কম্পিউটারে তৈরি · কোনো ওয়েবসাইট পাসওয়ার্ড দেখেনি';

  @override
  String get qrNetworkName => 'নেটওয়ার্কের নাম';

  @override
  String get qrPassword => 'পাসওয়ার্ড';

  @override
  String get qrContact => 'কন্টাক্ট';

  @override
  String get qrOnlyWhatYouType => 'শুধু আপনি যা লেখেন · আপনার কন্টাক্ট থেকে কিছুই নয়';

  @override
  String get qrName => 'নাম';

  @override
  String get qrPhone => 'ফোন';

  @override
  String get qrEmail => 'ইমেল';

  @override
  String get qrOpensTheirMailApp => 'তাঁদের মেইল অ্যাপ খোলে · এখান থেকে কিছুই পাঠানো হয় না';

  @override
  String get qrTo => 'প্রাপক';

  @override
  String get qrSubject => 'বিষয়';

  @override
  String get qrANumberNothingElse => 'একটি নম্বর · আর কিছু নয়';

  @override
  String get qrNumber => 'নম্বর';

  @override
  String get qrSms => 'SMS';

  @override
  String get qrOpensTheirMessagesApp => 'তাঁদের মেসেজ অ্যাপ খোলে · এখান থেকে কিছুই পাঠানো হয় না';

  @override
  String get qrMessage => 'মেসেজ';

  @override
  String get qrLocation => 'লোকেশন';

  @override
  String get qrCoordinatesOnlyNoMap => 'শুধু স্থানাঙ্ক · কোনো ম্যাপ সার্ভিসকে জিজ্ঞেস করা হয়নি';

  @override
  String get qrLatitude => 'অক্ষাংশ';

  @override
  String get qrLongitude => 'দ্রাঘিমাংশ';

  @override
  String get qrBitcoin => 'Bitcoin';

  @override
  String get qrAddressAndAmountNo => 'ঠিকানা আর পরিমাণ · মাঝখানে কোনো পেমেন্ট সাইট নেই';

  @override
  String get qrAddress => 'ঠিকানা';

  @override
  String get qrAmountInBtc => 'BTC-তে পরিমাণ';

  @override
  String get qrInk => 'কালি';

  @override
  String get qrAmber => 'অ্যাম্বার';

  @override
  String get qrViolet => 'বেগুনি';

  @override
  String get qrCouldNotDrawThe => 'ছবিটি আঁকা গেল না।';

  @override
  String get qrSavedToYourGallery => 'আপনার গ্যালারিতে সেভ হয়েছে';

  @override
  String get qrCouldNotSaveIt => 'সেভ করা গেল না। ফোনে জায়গা আছে কিনা দেখুন।';

  @override
  String get qrCouldNotSaveItDesk => 'সেভ করা গেল না। কম্পিউটারে জায়গা আছে কিনা দেখুন।';

  @override
  String get qrNoAppOnThis => 'এই ফোনের কোনো অ্যাপ ছবিটি নেয়নি।';

  @override
  String get qrTooMuchForOne => 'একটি কোডের জন্য খুব বেশি। ছোট করুন।';

  @override
  String get qrThisIsALot => 'একটি কোডের জন্য এটি অনেক। পুরোনো ক্যামেরা হয়তো পড়তে পারবে না।';

  @override
  String get qrPrivateQrCode => 'ব্যক্তিগত QR কোড';

  @override
  String get qrColour => 'রঙ';

  @override
  String get qrCopiedItLeavesThe => 'কপি হয়েছে। এক মিনিটে ক্লিপবোর্ড থেকে মুছে যাবে';

  @override
  String get qrSecurity => 'নিরাপত্তা';

  @override
  String get qrNone => 'নেই';

  @override
  String get qrSaveImage => 'ছবি সেভ করুন';

  @override
  String qrColour2(Object name) {
    return '$name রঙ';
  }

  @override
  String get qrTypeBelowAndThe => 'নিচে লিখুন, আর\nকোডটি নিজেই আঁকা হবে';

  @override
  String get qrQrCode => 'QR কোড';

  @override
  String get qrHidePassword => 'পাসওয়ার্ড লুকান';

  @override
  String get qrShowPassword => 'পাসওয়ার্ড দেখান';

  @override
  String get qrCopyPassword => 'পাসওয়ার্ড কপি করুন';

  @override
  String get requestsSentAnAttachment => 'একটি অ্যাটাচমেন্ট পাঠিয়েছেন';

  @override
  String get requestsWantsToConnect => 'যুক্ত হতে চান';

  @override
  String get requestsAccepted => 'গ্রহণ করা হয়েছে';

  @override
  String get requestsDeclinedNotKept => 'প্রত্যাখ্যান করা হয়েছে। তাদের নতুন বার্তা রাখা হবে না।';

  @override
  String requestsBlock(Object id) {
    return '$id-কে ব্লক করবেন?';
  }

  @override
  String get requestsNothingMoreFromThem => 'তাঁর কাছ থেকে আর কিছুই আপনার কাছে পৌঁছাবে না। তাঁর অনুরোধ আর এর মেসেজ মুছে যাবে।';

  @override
  String get requestsRequests => 'অনুরোধ';

  @override
  String get requestsNoRequests => 'কোনো অনুরোধ নেই';

  @override
  String get requestsMessagesFromPeopleYou => 'যাঁদের আপনি যোগ করেননি তাঁদের মেসেজ প্রথমে এখানে আসে।';

  @override
  String get commonAccept => 'গ্রহণ করুন';

  @override
  String get requestsDecline => 'প্রত্যাখ্যান করুন';

  @override
  String get restoreThatFileIsNot => 'এই ফাইলটি Kryfo-র ব্যাকআপ নয়';

  @override
  String get restoreThisFileIsDamaged => 'ফাইলটি নষ্ট হয়ে গেছে, পড়া যাচ্ছে না';

  @override
  String get restoreTypeThePassphraseThe => 'যে পাসফ্রেজ দিয়ে ফাইলটি তৈরি হয়েছিল সেটি লিখুন';

  @override
  String get restoreReplaceTheAccountOn => 'এই ফোনের অ্যাকাউন্টটি বদলে দেবেন?';

  @override
  String get restoreReplaceTheAccountOnDesk => 'এই কম্পিউটারের অ্যাকাউন্টটি বদলে দেবেন?';

  @override
  String get restoreWhatIsHereNow => 'এখন এখানে যা আছে, এর পরিচয়, কন্টাক্ট আর মেসেজ, সব চলে যাবে। ফাইলটি এর জায়গা নেবে। এটি আর ফেরানো যাবে না।';

  @override
  String get restoreReplaceIt => 'বদলে দিন';

  @override
  String restoreCouldNotBeReleased(Object mine) {
    return '@$mine ছাড়া গেল না';
  }

  @override
  String restoreTheRegistryDidNot(Object mine) {
    return 'রেজিস্ট্রি সাড়া দেয়নি। আপনি এগিয়ে গেলে @$mine সেই পরিচয়ের দিকেই নির্দেশ করে থাকবে যা এই ফোন এখনই হারাতে চলেছে। যে এটি যোগ করবে সে কারও কাছেই লিখবে না, আর নামটি আর নেওয়া যাবে না। বরং অনলাইনে এসে আরেকবার চেষ্টা করুন।';
  }

  @override
  String restoreTheRegistryDidNotDesk(Object mine) {
    return 'রেজিস্ট্রি সাড়া দেয়নি। আপনি এগিয়ে গেলে @$mine সেই পরিচয়ের দিকেই নির্দেশ করে থাকবে যা এই কম্পিউটার এখনই হারাতে চলেছে। যে এটি যোগ করবে সে কারও কাছেই লিখবে না, আর নামটি আর নেওয়া যাবে না। বরং অনলাইনে এসে আরেকবার চেষ্টা করুন।';
  }

  @override
  String get restoreRestoreAnyway => 'তবুও রিস্টোর করুন';

  @override
  String get restoreNotYet => 'এখনও নয়';

  @override
  String get restoreRestored => 'রিস্টোর হয়েছে';

  @override
  String restoreKryfoWillCloseNow(Object haloId) {
    return 'Kryfo এখন বন্ধ হবে। $haloId হিসেবে আবার খুলতে আইকনে ট্যাপ করুন।';
  }

  @override
  String restoreKryfoWillCloseNowDesk(Object haloId) {
    return 'Kryfo এখন বন্ধ হবে। $haloId হিসেবে খুলতে আবার চালু করুন।';
  }

  @override
  String get restorePrivacyKept => 'আপনার প্রাইভেসি সেটিংস এর সাথে ফিরে আসে। PIN কখনো সাথে যায় না: সেটিংসে আবার দিন।';

  @override
  String get restoreCheckProtections => 'ব্যাকআপে সেটিংস রাখা হয় না। Kryfo আবার খুললে সেটিংসে আপনার সুরক্ষা দেখে নিন।';

  @override
  String get restoreReopenKryfo => 'Kryfo আবার খুলুন';

  @override
  String get restoreTheRestoreDidNot => 'রিস্টোর শেষ হয়নি। কিছুই বদলানো হয়নি';

  @override
  String get restoreKryfoClosesRestoreAgain => 'এখানে যা ছিল তার কিছু অংশ আগেই বদলে গেছে। Kryfo এখন বন্ধ হবে। আবার খুলে ফাইলটি আরেকবার রিস্টোর করুন।';

  @override
  String get restoreThisIdentity => 'এই পরিচয়';

  @override
  String get restoreMoveYourKryfoHere => 'আপনার Kryfo এখানে সরিয়ে আনুন';

  @override
  String restoreThisBackupIsRestoring(Object name) {
    return 'এই ব্যাকআপটি $name। রিস্টোর করলে সেই পরিচয় এই ডিভাইসে সরে আসবে।';
  }

  @override
  String restoreThisBackupMadeOn(Object name, Object date, Object time) {
    return 'এই ব্যাকআপটি $name, তৈরি হয়েছে $date, $time-এ। রিস্টোর করলে সেই পরিচয় এই ডিভাইসে সরে আসবে।';
  }

  @override
  String restoreItHoldsOfPhotos(Object mb) {
    return 'এতে $mb ছবি, ভয়েস নোট আর ফাইল আছে। এতে কয়েক মিনিট লাগতে পারে। অ্যাপটি খোলা রাখুন।';
  }

  @override
  String get restoreWhatFollows => 'যা সাথে আসে';

  @override
  String get restoreYourNameYourCode => 'আপনার নাম, আপনার কোড আর প্রতিটি কন্টাক্ট।';

  @override
  String get restoreEveryConversationBackTo => 'প্রতিটি কথোপকথন, একেবারে শুরু থেকে।';

  @override
  String get restoreYourPhotosVoiceNotes => 'আপনার ছবি, ভয়েস নোট আর ফাইল।';

  @override
  String restoreYourPhotosVoiceNotesCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'আপনার ছবি, ভয়েস নোট আর ফাইল · $countString।',
    );
    return '$_temp0';
  }

  @override
  String get restoreYourOnionAddressSo => 'আপনার Onion ঠিকানা, যাতে যাঁরা সরাসরি আপনার কাছে পৌঁছান তাঁরা পৌঁছাতে থাকেন।';

  @override
  String get restoreAnythingSentToYou => 'পুরোনো ফোন বন্ধ থাকার সময় আপনাকে যা পাঠানো হয়েছে, পাঠানোর পর চৌদ্দ দিন পর্যন্ত।';

  @override
  String get restoreAnythingSentToYouDesk => 'পুরোনো ডিভাইস বন্ধ থাকার সময় আপনাকে যা পাঠানো হয়েছে, পাঠানোর পর চৌদ্দ দিন পর্যন্ত।';

  @override
  String get restoreYourSupporterBadgeIf => 'আপনার সমর্থক ব্যাজ, যদি থাকে।';

  @override
  String get restoreWhatDoesnT => 'যা আসে না';

  @override
  String get restoreTheOldPhoneStops => 'এখান থেকে কিছু পাঠানোর সাথে সাথেই পুরোনো ফোন আর কিছু পায় না। এই ডিভাইস থেকে পাঠানো প্রথম মেসেজটিই শেষ মেসেজ যা পুরোনো ফোন বুঝতে পারে, আর এর পরে সেখানে যা পৌঁছায় তা সেখানে পড়া যায় না, আর এখানেও আপনার জন্য অপেক্ষা করে না।';

  @override
  String get restoreTheOldPhoneStopsDesk => 'এখান থেকে কিছু পাঠানোর সাথে সাথেই পুরোনো ডিভাইস আর কিছু পায় না। এই কম্পিউটার থেকে পাঠানো প্রথম মেসেজটিই শেষ মেসেজ যা পুরোনো ডিভাইস বুঝতে পারে, আর এর পরে সেখানে যা পৌঁছায় তা সেখানে পড়া যায় না, আর এখানেও আপনার জন্য অপেক্ষা করে না।';

  @override
  String get restoreIfThePhoneThis => 'যে ফোন থেকে এই ফাইল এসেছে সেটি এখনও ব্যবহার হলে, এগোনোর আগে সেখানে Kryfo ব্যবহার বন্ধ করুন। একই Kryfo দুটো ফোনে থাকলে দুটোতেই মেসেজ হারায়।';

  @override
  String get restoreIfThePhoneThisDesk => 'যে ডিভাইস থেকে এই ফাইল এসেছে সেটি এখনও ব্যবহার হলে, এগোনোর আগে সেখানে Kryfo ব্যবহার বন্ধ করুন। একই Kryfo দুটো ডিভাইসে থাকলে দুটোতেই মেসেজ হারায়।';

  @override
  String get restoreNotificationsNeedSettingUp => 'এই ডিভাইসে নোটিফিকেশন আবার সেট করতে হবে।';

  @override
  String get restoreDeletedComeBack => 'এই ব্যাকআপ তৈরির পরে যে চ্যাট ডিলিট করেছেন সেগুলো এর সাথে ফিরে আসে, আর সেই কন্টাক্টরা হয়তো দেখবেন যে আপনি আবার Kryfo সেট করেছেন।';

  @override
  String get restoreRoomsMayShow => 'অস্থায়ী রুমে সরিয়ে দেওয়া মেসেজ কয়েক দিন দেখা যেতে পারে।';

  @override
  String get restoreMoveItHere => 'এখানে সরিয়ে আনুন';

  @override
  String get restoreNotNow => 'এখন নয়';

  @override
  String get restoreRestore => 'রিস্টোর করুন';

  @override
  String get restoreFromABackupFile => 'ব্যাকআপ ফাইল থেকে';

  @override
  String get restoreABackupBringsBack => 'ব্যাকআপ ফিরিয়ে আনে আপনার পরিচয়, আপনার কন্টাক্ট, আর ফাইল তৈরির সময় ফোনে থাকা মেসেজ। এর পরে যা বলা হয়েছে তা এতে নেই।';

  @override
  String get restoreABackupBringsBackDesk => 'ব্যাকআপ ফিরিয়ে আনে আপনার পরিচয়, আপনার কন্টাক্ট, আর ফাইল তৈরির সময় ডিভাইসে থাকা মেসেজ। এর পরে যা বলা হয়েছে তা এতে নেই।';

  @override
  String get restoreTheFile => 'ফাইল';

  @override
  String get restorePickTheBackupFile => 'ব্যাকআপ ফাইল বেছে নিন';

  @override
  String get restoreThePassphrase => 'পাসফ্রেজ';

  @override
  String get restoreTheOneTheFile => 'যেটি দিয়ে ফাইলটি তৈরি হয়েছিল';

  @override
  String get restoreWhatComesBack => 'যা ফিরে আসে';

  @override
  String get restoreChecking => 'দেখা হচ্ছে…';

  @override
  String get restoreCheckTheFile => 'ফাইলটি দেখুন';

  @override
  String get restoreReleasingYourHandle => 'আপনার ইউজারনেম ছাড়া হচ্ছে…';

  @override
  String restoreMoving(Object progress) {
    return 'সরানো হচ্ছে… $progress';
  }

  @override
  String get restoreRestoring => 'রিস্টোর হচ্ছে…';

  @override
  String get restoreNotThisOne => 'এটি নয়';

  @override
  String get restoreStopRestore => 'রিস্টোর থামান';

  @override
  String get restoreDateUnknown => 'তারিখ অজানা';

  @override
  String get restoreAnIdentity => 'একটি পরিচয়';

  @override
  String get restoreMessagesSentOrReceived => 'ওই তারিখের পরে পাঠানো বা পাওয়া মেসেজ এই ফাইলে নেই।';

  @override
  String restoreGb(Object bytes) {
    return '$bytes GB';
  }

  @override
  String restoreMb(Object bytes) {
    return '$bytes MB';
  }

  @override
  String get roomCreateCouldNotCreateThe => 'রুম তৈরি করা গেল না';

  @override
  String get roomCreateBurnerRoom => 'অস্থায়ী রুম';

  @override
  String get roomCreateARoomThatEnds => 'এমন একটি রুম যা শেষ হয়ে যায়। সবাই এর জন্য তৈরি একটি চাবি দিয়ে যোগ দেয়, আর শেষ হলে কোনো ফোনে কিছুই থাকে না।';

  @override
  String get roomCreateARoomThatEndsDesk => 'এমন একটি রুম যা শেষ হয়ে যায়। সবাই এর জন্য তৈরি একটি চাবি দিয়ে যোগ দেয়, আর শেষ হলে কোনো ডিভাইসে কিছুই থাকে না।';

  @override
  String get roomCreateRoomName => 'রুমের নাম';

  @override
  String get roomCreateEndsAfter => 'শেষ হবে';

  @override
  String get roomCreateMemberCap => 'সদস্যের সীমা';

  @override
  String roomCreateNoOnePastThe(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'প্রথম $countString জনের পরে আর কেউ নয়',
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
      other: 'বন্ধ। লিংক যার কাছে আছে সে-ই, $countString জন পর্যন্ত',
    );
    return '$_temp0';
  }

  @override
  String roomCreateThisRoomAndEverything(Object expiryWords) {
    return 'এই রুম আর এর সবকিছু $expiryWords পরে মুছে যাবে';
  }

  @override
  String get roomCreateCreating => 'তৈরি হচ্ছে...';

  @override
  String get roomCreateCreateRoom => 'রুম তৈরি করুন';

  @override
  String get roomLinkSendTheRoomTo => 'রুমটি পাঠান';

  @override
  String get roomLinkTheyWillKnowThis => 'তাঁরা জানবেন যে রুমটি আপনার কাছ থেকে এসেছে। ভেতরে তাঁরা বাকি সবার মতোই একটি চাবি।';

  @override
  String get roomLinkNoContactsYet => 'এখনও কোনো কন্টাক্ট নেই';

  @override
  String roomLinkEndsIn(Object time) {
    return '$time পরে শেষ হবে';
  }

  @override
  String get roomLinkAnyoneWithThisCan => 'এটি যার কাছে আছে সে রুম শেষ না হওয়া পর্যন্ত যোগ দিতে পারে। তাঁরা এই রুমের জন্য তৈরি একটি চাবি দিয়ে ঢোকেন, আর আসার আগে যা পাঠানো হয়েছে তা কিছুই দেখেন না।';

  @override
  String get roomLinkRoomLinkCopied => 'রুমের লিংক কপি হয়েছে';

  @override
  String get roomLinkSendToAContact => 'কোনো কন্টাক্টকে পাঠান';

  @override
  String get roomLinkCopyRoomLink => 'রুমের লিংক কপি করুন';

  @override
  String get savedVoiceNote => 'ভয়েস নোট';

  @override
  String get savedPhoto => 'ছবি';

  @override
  String get savedSaved => 'সেভ করা';

  @override
  String get savedNothingSavedYet => 'এখনও কিছু সেভ করা হয়নি';

  @override
  String get savedChatGone => 'সেই চ্যাট আর এই ফোনে নেই';

  @override
  String get savedChatGoneDesk => 'সেই চ্যাট আর এই কম্পিউটারে নেই';

  @override
  String get savedLongPressAnyMessage => 'যেকোনো মেসেজ চেপে ধরে সেভ-এ ট্যাপ করলে এখানে থাকবে।';

  @override
  String get savedViewInChat => 'চ্যাটে দেখুন';

  @override
  String get savedPhoto2 => 'ছবি';

  @override
  String get scanThatSNotA => 'এটি Kryfo-র QR নয় · ক্যামেরা ধরে রাখুন';

  @override
  String get scanScanAKryfoQr => 'Kryfo-র QR স্ক্যান করুন';

  @override
  String get scanFlash => 'ফ্ল্যাশ';

  @override
  String get scanPointAtAKryfo => 'Kryfo-র QR-এর দিকে ধরুন · আপনার ফোন থেকে কিছুই বাইরে যায় না';

  @override
  String get scanFromGallery => 'গ্যালারি থেকে বেছে নিন';

  @override
  String get scanChoosePicture => 'একটি ছবি বেছে নিন';

  @override
  String get scanQrFound => 'QR কোড পাওয়া গেছে';

  @override
  String get scanPictureNoCode => 'এই ছবিতে কোনো QR কোড নেই। অন্য একটি দেখুন';

  @override
  String get scanPictureNotKryfo => 'এটি একটি QR কোড, কিন্তু Kryfo-র নয়';

  @override
  String get seenWhatWeCanSee => 'আমরা যা দেখতে পাই';

  @override
  String get seenEveryMessengerClaimsPrivacy => 'এই হলো তালিকা, পথ অনুযায়ী, দুর্বল দিকগুলোসহ। কারণ জানতে কোনো সারিতে ট্যাপ করুন।';

  @override
  String get seenHonestAboutTheLast => 'শেষের সারিগুলোর জন্যই অ্যাপ লক, মোছার PIN আর এনক্রিপ্ট করা স্টোরেজ, আর আপনার খোলা ফোন যার হাতে আছে তার থেকে কোনো টুলই আপনাকে বাঁচাতে পারে না। পুরো থ্রেট মডেল রিপোতে THREAT_MODEL.md-এ আছে, LINDDUN অনুযায়ী লেখা। কোড ওপেন, তাই এসব আপনি নিজেই যাচাই করতে পারেন।';

  @override
  String get seenHonestAboutTheLastDesk => 'শেষের সারিগুলোর জন্যই অ্যাপ লক, মোছার PIN আর এনক্রিপ্ট করা স্টোরেজ, আর আপনার আনলক করা কম্পিউটারে যে বসে আছে তার থেকে কোনো টুলই আপনাকে বাঁচাতে পারে না। পুরো থ্রেট মডেল রিপোতে THREAT_MODEL.md-এ আছে, LINDDUN অনুযায়ী লেখা। কোড ওপেন, তাই এসব আপনি নিজেই যাচাই করতে পারেন।';

  @override
  String get seenHidden => 'লুকানো';

  @override
  String get seenNever => 'কখনো না';

  @override
  String get seenOnDevice => 'ডিভাইসেই';

  @override
  String get seenYours => 'আপনার';

  @override
  String get seenUnaudited => 'অডিট হয়নি';

  @override
  String get seenWhoYouTalkTo => 'আপনি কার সাথে কথা বলেন';

  @override
  String get seenEachConversationGetsIts => 'প্রতিটি কথোপকথন দুটো চাবি থেকে তৈরি নিজস্ব একটি ঠিকানা পায়। একটি রিলে দেখে পরস্পর সম্পর্কহীন কিছু ড্রপ বক্স, দুজন মানুষের জুটি নয়। দ্রুত মোডে আমাদের সার্ভার আপনার ব্যবহার করা ড্রপ বক্সে আপনার IP ঠিকানা দেখে, আর কোনো চ্যাটের দুজনেই দ্রুত মোড ব্যবহার করলে দেখে যে দুটো IP ঠিকানা একটি বক্স ভাগ করছে।';

  @override
  String get seenWhatYouSay => 'আপনি যা বলেন';

  @override
  String get seenEndToEndEncrypted => 'Signal ডাবল র‍্যাচেট দিয়ে এন্ড-টু-এন্ড এনক্রিপ্ট করা, তারপর একটি গিফট র‍্যাপের ভেতরে আবার সিল করা। আমরা এটি পড়তে পারি না।';

  @override
  String get seenYourIpAddress => 'আপনার IP ঠিকানা';

  @override
  String get seenYourContactGraph => 'আপনার যোগাযোগের নকশা';

  @override
  String get seenKryfoDoesNotScan => 'Kryfo আপনার কন্টাক্ট স্ক্যান করে না। এখানে ফাঁস হওয়ার মতো কোনো ফোন নম্বরই নেই। দ্রুত মোডে কোন কোন IP ঠিকানা ড্রপ বক্স ভাগ করে তা থেকে আমাদের সার্ভার এর কিছুটা জোড়া লাগাতে পারত। তারা এর কোনো রেকর্ড রাখে না।';

  @override
  String get seenIntroducer => 'যিনি পরিচয় করান';

  @override
  String get seenWhenAContactIntroduces => 'কোনো কন্টাক্ট আপনাকে কারও সাথে পরিচয় করিয়ে দিলে সেই কন্টাক্ট জানতে পারেন যে আপনারা দুজন এখন যুক্ত। আর কেউ জানে না। রিলে দেখে শুধু সাইফারটেক্সট, আর কোনো সার্ভার কখনো নকশাটি দেখে না।';

  @override
  String get seenTheScamShield => 'প্রতারণা থেকে সুরক্ষা';

  @override
  String get seenScamShieldRequestsOnly => 'অ্যাপের সাথে আসা নিয়ম দিয়ে আপনার ফোনেই চলে। কোনো নেটওয়ার্ক নেই, কোনো তালিকা ডাউনলোড নেই। এটি শুধু অচেনা লোকের মেসেজ অনুরোধ পড়ে, কোনো কন্টাক্ট বা গ্রুপ আপনাকে যা পাঠায় তা কখনো নয়।';

  @override
  String get seenScamShieldRequestsOnlyDesk => 'অ্যাপের সাথে আসা নিয়ম দিয়ে আপনার কম্পিউটারেই চলে। কোনো নেটওয়ার্ক নেই, কোনো তালিকা ডাউনলোড নেই। এটি শুধু অচেনা লোকের মেসেজ অনুরোধ পড়ে, কোনো কন্টাক্ট বা গ্রুপ আপনাকে যা পাঠায় তা কখনো নয়।';

  @override
  String get seenBurnerRooms => 'অস্থায়ী রুম';

  @override
  String get seenRoomKeys => 'রুমের চাবি';

  @override
  String get seenYouJoinARoom => 'আপনি রুমের জন্য তৈরি একটি চাবি দিয়ে রুমে যোগ দেন, তাই ভেতরের লোকেরা এমন কিছু জানেন না যা অন্য কোথাও কাজে লাগে। পরে যোগ দিলে আগের কিছু পাওয়া যায় না। মেয়াদ শেষে চাবি, মেসেজ আর মিডিয়া ধ্বংস হয়ে যায়।';

  @override
  String get seenLinkPreviews => 'লিংক প্রিভিউ';

  @override
  String get seenOverTor => 'Tor দিয়ে';

  @override
  String get seenAPreviewIsFetched => 'প্রিভিউ আনেন প্রেরক, Tor দিয়ে, আর তা এনক্রিপ্ট করা মেসেজের ভেতরে যায়। যে ফোন পায় সেটি কোনো অনুরোধ করে না। ওয়েবসাইট শুধু জানে যে Tor ব্যবহারকারী কেউ একটি পেজ চেয়েছে, আর কিছু নয়। কোনো ছবি কখনো লোড হয় না, আর অচেনা কারও লিংক সাধারণ লেখা হয়েই থাকে।';

  @override
  String get seenAPreviewIsFetchedDesk => 'প্রিভিউ আনেন প্রেরক, Tor দিয়ে, আর তা এনক্রিপ্ট করা মেসেজের ভেতরে যায়। যে ডিভাইস পায় সেটি কোনো অনুরোধ করে না। ওয়েবসাইট শুধু জানে যে Tor ব্যবহারকারী কেউ একটি পেজ চেয়েছে, আর কিছু নয়। কোনো ছবি কখনো লোড হয় না, আর অচেনা কারও লিংক সাধারণ লেখা হয়েই থাকে।';

  @override
  String get seenASeizedUnlockedPhone => 'জব্দ করা আনলক ফোন';

  @override
  String get seenASeizedUnlockedPhoneDesk => 'জব্দ করা আনলক কম্পিউটার';

  @override
  String get seenIfSomeoneHoldsYour => 'আপনার খোলা ফোন কারও হাতে থাকলে সে আপনার মেসেজ পড়তে পারে। অ্যাপ লক, মোছার PIN আর এনক্রিপ্ট করা স্টোরেজ সাহায্য করে তার আগে, পরে নয়।';

  @override
  String get seenIfSomeoneHoldsYourDesk => 'আপনার আনলক করা কম্পিউটারে কেউ বসলে সে আপনার মেসেজ পড়তে পারে। অ্যাপ লক, মোছার PIN আর এনক্রিপ্ট করা স্টোরেজ সাহায্য করে তার আগে, পরে নয়।';

  @override
  String get seenTheCryptoItself => 'খোদ ক্রিপ্টো';

  @override
  String get seenTheRatchetAndStorage => 'র‍্যাচেট আর স্টোরেজের স্তরগুলো প্রচলিত। এগুলোকে জোড়া লাগানো স্তরটি আমাদের নিজেদের, আর কোনো স্বাধীন পক্ষ তা যাচাই করেনি। এটি আলফা সফটওয়্যার।';

  @override
  String get seenFast => 'দ্রুত';

  @override
  String get settingsWipeKryfo => 'Kryfo পুরোপুরি মুছে ফেলবেন?';

  @override
  String get settingsIdentityMessagesContactsAnd => 'এই ফোনের পরিচয়, মেসেজ, কন্টাক্ট আর সেটিংস। ব্যাকআপ না থাকলে চিরতরে চলে যাবে।';

  @override
  String get settingsIdentityMessagesContactsAndDesk => 'এই কম্পিউটারের পরিচয়, মেসেজ, কন্টাক্ট আর সেটিংস। ব্যাকআপ না থাকলে চিরতরে চলে যাবে।';

  @override
  String get commonContinue => 'চালিয়ে যান';

  @override
  String settingsTypeWipeToConfirm(Object word) {
    return 'নিশ্চিত করতে \'$word\' লিখুন';
  }

  @override
  String get settingsTheLastStepNothing => 'শেষ ধাপ। এরপর কিছুই থাকে না।';

  @override
  String get settingsWipeWord => 'মুছুন';

  @override
  String get settingsWipeKryfo2 => 'Kryfo পুরোপুরি মুছে ফেলুন';

  @override
  String get settingsYourProtections => 'আপনার সুরক্ষা';

  @override
  String get settingsTorRouting => 'Tor রাউটিং';

  @override
  String get settingsOffFastMode => 'বন্ধ · দ্রুত মোড';

  @override
  String get settingsAppLock => 'অ্যাপ লক';

  @override
  String get settingsCoverTraffic => 'হালকা আড়াল ট্রাফিক';

  @override
  String get settingsCoverTrafficLine => 'Kryfo ব্যবহারের সময় আপনার নিজের ইনবক্সে ছোট ডামি বার্তা পাঠায়।';

  @override
  String get settingsBlockedByAndroid => 'Android আটকে রেখেছে';

  @override
  String get settingsSpeedPrivacy => 'গতি ও প্রাইভেসি';

  @override
  String get settingsFast => 'দ্রুত';

  @override
  String get settingsOnion3Hops => 'Onion · 3 ধাপ';

  @override
  String settingsPreviewHidden(Object deliveryModeName) {
    return '$deliveryModeName · প্রিভিউ লুকানো';
  }

  @override
  String settingsPreviewShown(Object deliveryModeName) {
    return '$deliveryModeName · প্রিভিউ দেখানো';
  }

  @override
  String get settingsRunInBackground => 'ব্যাকগ্রাউন্ডে চালান';

  @override
  String get settingsSoMessagesArrive => 'যাতে মেসেজ আসে';

  @override
  String get settingsTransport => 'ট্রান্সপোর্ট';

  @override
  String get settingsWhatTheNetworkIs => 'নেটওয়ার্ক কী করছে';

  @override
  String get settingsBlocked => 'ব্লক করা';

  @override
  String get settingsAcceptIntroductions => 'পরিচয় করানো গ্রহণ করুন';

  @override
  String get settingsFriendsCanIntroduceYou => 'বন্ধুরা তাঁদের চেনা লোকের সাথে আপনার পরিচয় করিয়ে দিতে পারেন';

  @override
  String get settingsScamShield => 'প্রতারণা থেকে সুরক্ষা';

  @override
  String get settingsScamShieldHint => 'শুধু আপনার ফোনেই যাচাই হয়, কিছুই বাইরে যায় না';

  @override
  String get settingsScamShieldHintDesk => 'শুধু আপনার কম্পিউটারেই যাচাই হয়, কিছুই বাইরে যায় না';

  @override
  String get typingNow => 'লিখছেন';

  @override
  String get recordingVoiceNow => 'ভয়েস মেসেজ রেকর্ড করছেন';

  @override
  String get recordingVoiceShort => 'রেকর্ড করছেন';

  @override
  String get settingsTypingIndicator => 'লেখার ইঙ্গিত';

  @override
  String get settingsTypingIndicatorHint => 'অন্যজন লিখছেন বা ভয়েস মেসেজ রেকর্ড করছেন কিনা আপনারা দুজনেই দেখতে পান। এটি Tor দিয়ে সরাসরি তাঁদের কাছে যায়, কখনো রিলের মধ্য দিয়ে নয়।';

  @override
  String get settingsTypingOnionOnly => 'প্রাইভেটে পাওয়া যায়';

  @override
  String get settingsTypingBridgesOff => 'ব্রিজ ব্যবহারের সময় বন্ধ: আপনার কানেকশনে নজর রাখা কেউ লেখার সংকেত মিলিয়ে ফেলতে পারে। ব্রিজ বন্ধ হলে এটি নিজেই ফিরে আসে।';

  @override
  String get contactTypingPhoneOnly => 'লেখার ইঙ্গিত শুধু আপনার ফোনে দেখা যায়।';

  @override
  String get settingsLightTheme => 'হালকা থিম';

  @override
  String get settingsSameProtectionBrighter => 'একই সুরক্ষা, আরও উজ্জ্বল';

  @override
  String get settingsAppearance => 'চেহারা';

  @override
  String get settingsAccentColour => 'অ্যাকসেন্ট রঙ';

  @override
  String get settingsColoursAndWallpaper => 'রঙ আর ওয়ালপেপার';

  @override
  String get settingsAppLock2 => 'অ্যাপ লক';

  @override
  String get settingsYourPinAndA => 'আপনার PIN আর উন্নত সুরক্ষা';

  @override
  String get settingsPinWipePin => 'PIN · মোছার PIN';

  @override
  String get settingsBackUpIdentity => 'পরিচয়ের ব্যাকআপ নিন';

  @override
  String get settingsEncryptedFile => 'এনক্রিপ্ট করা ফাইল';

  @override
  String get settingsRestoreFromBackup => 'ব্যাকআপ থেকে রিস্টোর করুন';

  @override
  String get settingsReplaceCurrent => 'বর্তমানটি বদলে দেয়';

  @override
  String get settingsWhyKryfo => 'কেন Kryfo';

  @override
  String get settingsHowItProtectsYou => 'এটি কীভাবে আপনাকে সুরক্ষা দেয়';

  @override
  String get settingsResetMyInviteLink => 'আমার আমন্ত্রণ লিংক রিসেট করুন';

  @override
  String get settingsOldLinksAndCodes => 'পুরোনো লিংক আর কোড সবার জন্য কাজ করা বন্ধ করবে';

  @override
  String get settingsResetInviteLink => 'আমন্ত্রণ লিংক রিসেট করবেন?';

  @override
  String get settingsAnyoneWithAnOld => 'যাঁর কাছে পুরোনো কোড বা লিংক আছে তিনি আর কোনো পথেই আপনার কাছে পৌঁছাতে পারবেন না। যাঁদের কাছে আছে কিন্তু কখনো ব্যবহার করেননি, তাঁদের আপনার কাছ থেকে নতুন একটি লাগবে। কন্টাক্ট, চ্যাট আর ইতিহাস থেকে যাবে।';

  @override
  String get settingsReset => 'রিসেট';

  @override
  String get settingsInviteResetShareThe => 'আমন্ত্রণ রিসেট হয়েছে · নতুন কোড শেয়ার করুন';

  @override
  String get settingsWhatWeCanSee => 'আমরা যা দেখতে পাই';

  @override
  String get settingsTheHonestList => 'সৎ তালিকা';

  @override
  String get settingsVersion => 'সংস্করণ';

  @override
  String get settingsReportAnIssue => 'সমস্যা জানান';

  @override
  String get settingsReportInKryfo => 'Kryfo-তে লিখুন';

  @override
  String get settingsReportInKryfoSub => 'Marios-এর সাথে চ্যাট। নাম গোপন রেখে লিখতে পারেন।';

  @override
  String get settingsReportByEmail => 'ইমেল পাঠান';

  @override
  String get settingsReportByEmailSub => 'gnosiworks@proton.me, আপনার মেইল অ্যাপ থেকে';

  @override
  String get settingsBugOrSecurityFlaw => 'বাগ বা নিরাপত্তার ত্রুটি';

  @override
  String get settingsOpenSource => 'ওপেন সোর্স';

  @override
  String get settingsLinkCopied => 'লিংক কপি হয়েছে';

  @override
  String get settingsTheOfflineMapIn => 'টুল-এর অফলাইন ম্যাপটি Natural Earth (পাবলিক ডোমেইন) থেকে আঁকা। শহরের নাম GeoNames, geonames.org থেকে, CC BY 4.0 অনুযায়ী।';

  @override
  String get settingsNotIndependentlyAuditedPre => 'স্বাধীনভাবে অডিট হয়নি। আলফা: পরীক্ষার জন্য ভালো, ঝুঁকিপূর্ণ কাজের জন্য এখনও নয়।';

  @override
  String get settingsFollowTitle => 'GnosiWorks (ডেভেলপার)-কে ফলো করুন';

  @override
  String get settingsFollowBrowserNote => 'আপনার ব্রাউজারে খোলে, Kryfo-র বাইরে।';

  @override
  String get settingsFollowOpen => 'খুলুন';

  @override
  String settingsFollowOn(Object name) {
    return '$name-এ ফলো করুন, Kryfo-র বাইরে';
  }

  @override
  String get settingsDangerZone => 'বিপদ অঞ্চল';

  @override
  String get settingsWipeKryfoFromThis => 'এই ফোন থেকে Kryfo পুরোপুরি মুছে ফেলুন';

  @override
  String get settingsWipeKryfoFromThisDesk => 'এই কম্পিউটার থেকে Kryfo পুরোপুরি মুছে ফেলুন';

  @override
  String get toolsMoreTools => 'আরও টুল';

  @override
  String get toolsMakeAPrivateQr => 'ব্যক্তিগত QR কোড তৈরি করুন';

  @override
  String get toolsLinksWiFiContacts => 'লিংক, Wi-Fi, কন্টাক্ট আরও অনেক কিছু। অফলাইনে তৈরি';

  @override
  String get toolsLockAFile => 'ফাইল লক করুন';

  @override
  String get toolsWithAPasswordOpens => 'পাসওয়ার্ড দিয়ে। age দিয়ে যেকোনো জায়গায় খোলে';

  @override
  String get toolsOpenALockedFile => 'লক করা ফাইল খুলুন';

  @override
  String get toolsAnyAgeFileSomeone => 'কেউ আপনাকে পাঠানো যেকোনো .age ফাইল';

  @override
  String get toolsWorksOfflineNoContacts => 'অফলাইনে কাজ করে · কন্টাক্ট লাগে না';

  @override
  String get toolsUsefulFrom => 'কাজে লাগে';

  @override
  String get toolsTheFirstMinute => 'প্রথম মিনিট থেকেই।';

  @override
  String get toolsEverythingHereHappensOn => 'এখানকার সবকিছু এই ফোনেই হয়। কিছুই আপলোড হয় না, আর অন্য কারও Kryfo থাকার দরকার নেই।';

  @override
  String get toolsEverythingHereHappensOnDesk => 'এখানকার সবকিছু এই কম্পিউটারেই হয়। কিছুই আপলোড হয় না, আর অন্য কারও Kryfo থাকার দরকার নেই।';

  @override
  String get toolsPhotoCleaner => 'ছবি ক্লিনার';

  @override
  String get toolsRemovesHiddenInfo => 'লুকানো তথ্য (মেটাডেটা) সরায়, যেমন জায়গা, সময় আর ফোনের মডেল';

  @override
  String get toolsPickAPhotoAnd => 'একটি ছবি বা ভিডিও বেছে নিন, দেখুন এটি কী কী জানিয়ে দেয়, তারপর এক ট্যাপে সব সরিয়ে দিন। গ্যালারি থেকে Kryfo-তে শেয়ার করেও দিতে পারেন।';

  @override
  String get toolsPickAPhotoAndDesk => 'একটি ছবি বা ভিডিও বেছে নিন, দেখুন এটি কী কী জানিয়ে দেয়, তারপর এক ক্লিকে সব সরিয়ে দিন। এখানে টেনে আনতে বা পেস্ট করতেও পারেন।';

  @override
  String get toolsPickAPhoto => 'একটি ছবি বেছে নিন';

  @override
  String get toolsVideo => 'ভিডিও';

  @override
  String get transportTransport => 'ট্রান্সপোর্ট';

  @override
  String get transportNothingHereLeavesThe => 'এখানকার কিছুই ফোনের বাইরে যায় না। ইঞ্জিন কী করবে ঠিক করতে যে অবস্থা ব্যবহার করে এটি সেটিই।';

  @override
  String get transportNothingHereLeavesTheDesk => 'এখানকার কিছুই কম্পিউটারের বাইরে যায় না। ইঞ্জিন কী করবে ঠিক করতে যে অবস্থা ব্যবহার করে এটি সেটিই।';

  @override
  String get transportStayingAlive => 'চালু থাকা';

  @override
  String get transportCanSend => 'পাঠাতে পারে';

  @override
  String get commonYes => 'হ্যাঁ';

  @override
  String get transportNotYet => 'এখনও নয়';

  @override
  String get transportOnline => 'অনলাইন';

  @override
  String get transportOffline => 'অফলাইন';

  @override
  String get transportQueuedToSend => 'পাঠানোর লাইনে';

  @override
  String get transportOnionPublished => 'Onion প্রকাশিত';

  @override
  String transportYes(Object uploads) {
    return 'হ্যাঁ ($uploads)';
  }

  @override
  String transportTryingS(Object pubFor) {
    return 'চেষ্টা চলছে $pubFor সে';
  }

  @override
  String transportBenchedS(Object r) {
    return 'বিরতিতে $r সে';
  }

  @override
  String transportFails(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countStringটি ব্যর্থ',
      one: '$countStringটি ব্যর্থ',
    );
    return '$_temp0';
  }

  @override
  String get transportOk => 'ঠিক আছে';

  @override
  String get transportRelaySubscriptions => 'রিলে সাবস্ক্রিপশন';

  @override
  String get transportLastSent => 'শেষ পাঠানো';

  @override
  String get transportNever => 'কখনো না';

  @override
  String transportSAgo(Object sx) {
    return '$sx সে আগে';
  }

  @override
  String get transportLastReceived => 'শেষ পাওয়া';

  @override
  String transportSAgo2(Object rx) {
    return '$rx সে আগে';
  }

  @override
  String get transportWithNoContactsThe => 'কোনো কন্টাক্ট না থাকলে অ্যাপ কোনো রিলে ঠিকানায় সাবস্ক্রাইব করে না, তাই কোনো মেসেজ আপনার কাছে পৌঁছাতে পারে না। ঠিক করতে কাউকে স্ক্যান করুন।';

  @override
  String get transportWithNoContactsTheDesk => 'কোনো কন্টাক্ট না থাকলে অ্যাপ কোনো রিলে ঠিকানায় সাবস্ক্রাইব করে না, তাই কোনো মেসেজ আপনার কাছে পৌঁছাতে পারে না। ঠিক করতে কাউকে যোগ করুন।';

  @override
  String get transportSendAnythingWaitingNow => 'অপেক্ষায় থাকা সব এখনই পাঠান';

  @override
  String get transportSending => 'পাঠানো হচ্ছে…';

  @override
  String get transportNothingLeftWaiting => 'আর কিছু অপেক্ষায় নেই';

  @override
  String transportStillWaiting(Object count) {
    return 'এখনও অপেক্ষায়: $count';
  }

  @override
  String get transportOff => 'বন্ধ';

  @override
  String get transportStarting => 'চালু হচ্ছে';

  @override
  String get transportBootstrapped => 'চালু হয়ে গেছে';

  @override
  String get transportPublishingAddress => 'ঠিকানা প্রকাশ হচ্ছে';

  @override
  String get transportReachable => 'পৌঁছানো যায়';

  @override
  String get transportOurRelayOnion => 'আমাদের রিলে (Onion)';

  @override
  String get transportNever2 => 'কখনো না';

  @override
  String get transportJustNow => 'এইমাত্র';

  @override
  String transportMAgo(Object inMinutes) {
    return '$inMinutes মি আগে';
  }

  @override
  String transportHAgo(Object inHours) {
    return '$inHours ঘ আগে';
  }

  @override
  String transportDAgo(Object inDays) {
    return '$inDays দি আগে';
  }

  @override
  String transportM(Object inMinutes) {
    return '$inMinutes মি';
  }

  @override
  String transportHM(Object inHours, Object d) {
    return '$inHours ঘ $d মি';
  }

  @override
  String transportD(Object inDays) {
    return '$inDays দি';
  }

  @override
  String transportMb(Object b) {
    return '$b MB';
  }

  @override
  String get transportYesCheckedJustNow => 'হ্যাঁ · এইমাত্র দেখা হয়েছে';

  @override
  String transportNoLast(Object ago) {
    return 'না · শেষবার $ago';
  }

  @override
  String get transportLastMessageIn => 'শেষ আসা মেসেজ';

  @override
  String get transportBatteryExemption => 'ব্যাটারি ছাড়';

  @override
  String get transportUnknown => 'অজানা';

  @override
  String get transportExempt => 'ছাড় আছে';

  @override
  String get transportNotExemptTapTo => 'ছাড় নেই · ঠিক করতে ট্যাপ করুন';

  @override
  String get transportProcessUp => 'প্রসেস চালু';

  @override
  String get transportLastStop => 'শেষবার থামা';

  @override
  String get transportStopKilled => 'সিস্টেম বন্ধ করে দিয়েছে';

  @override
  String get transportStopLowMemory => 'মেমরি কম';

  @override
  String get transportStopCrashed => 'ক্র্যাশ করেছে';

  @override
  String get transportStopNotResponding => 'সাড়া দিচ্ছে না';

  @override
  String get transportStopByYou => 'আপনি থামিয়েছেন';

  @override
  String get transportStopByPhone => 'ফোন থামিয়েছে';

  @override
  String get transportStopBySecurityApp => 'সিকিউরিটি অ্যাপ থামিয়েছে';

  @override
  String get transportStopUpdated => 'আপডেট হয়েছে';

  @override
  String get transportStopBySystem => 'সিস্টেম থামিয়েছে';

  @override
  String get transportStopTooMuch => 'অতিরিক্ত ব্যবহার';

  @override
  String get transportStopPermission => 'অনুমতি বদলেছে';

  @override
  String get transportStopClosedItself => 'নিজেই বন্ধ হয়েছে';

  @override
  String get transportStopOther => 'থেমেছে';

  @override
  String transportEngine(Object mb, Object mb2) {
    return '$mb · ইঞ্জিন $mb2';
  }

  @override
  String get transportLastRelayArrival => 'শেষবার রিলে থেকে আসা';

  @override
  String get transportLastCheckIn => 'শেষ চেক-ইন';

  @override
  String get transportNoneYet => 'এখনও নেই';

  @override
  String get transportLastTorReconnect => 'শেষবার Tor আবার যুক্ত হওয়া';

  @override
  String get transportCatchUpByRelay => 'রিলে ধরে বাকি আনা';

  @override
  String get transportControlPort => 'কন্ট্রোল পোর্ট';

  @override
  String get transportReconnects => 'আবার যুক্ত হওয়া';

  @override
  String get transportWhyNetwork => 'নেটওয়ার্ক বদল';

  @override
  String get transportWhyHand => 'হাতে';

  @override
  String get transportWhyRelays => 'কোনো রিলে সাড়া দেয়নি';

  @override
  String get transportWhyStall => 'শুরু আটকে গেছে';

  @override
  String get transportWhyTorOff => 'Tor বন্ধ ছিল';

  @override
  String get transportWhyDialer => '3 মিনিট কোনো রিলে নেই';

  @override
  String get transportWhyOnion => 'আবার Onion-এ';

  @override
  String get transportWhyBridges => 'ব্রিজ বদল';

  @override
  String get transportWhyAuto => 'স্বয়ংক্রিয়';

  @override
  String get transportWhyOffline => 'নেটওয়ার্ক নেই';

  @override
  String get transportWhyCircuits => 'নতুন সার্কিট';

  @override
  String get transportWhyOther => 'অন্যান্য';

  @override
  String transportDialsTimeouts(int dials, int timeouts) {
    final intl.NumberFormat dialsNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String dialsString = dialsNumberFormat.format(dials);
    final intl.NumberFormat timeoutsNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String timeoutsString = timeoutsNumberFormat.format(timeouts);

    String _temp0 = intl.Intl.pluralLogic(
      dials,
      locale: localeName,
      other: '$dialsStringটি ডায়াল',
      one: '$dialsStringটি ডায়াল',
    );
    String _temp1 = intl.Intl.pluralLogic(
      timeouts,
      locale: localeName,
      other: '$timeoutsStringটি টাইমআউট',
      one: '$timeoutsStringটি টাইমআউট',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get transportJobRuns => 'জব চলেছে';

  @override
  String transportLast(Object jobRuns, Object ago) {
    return '$jobRuns · শেষবার $ago';
  }

  @override
  String get transportQuietStretches => 'নীরব সময়';

  @override
  String get transportNone => 'নেই';

  @override
  String get transportClearThisRecord => 'এই রেকর্ড সাফ করুন';

  @override
  String get transportNothingYetThisProcess => 'এই প্রসেসে এখনও কিছু নেই';

  @override
  String transportM2(Object mins) {
    return '$mins মি';
  }

  @override
  String transportHM2(Object mins, Object mins2) {
    return '$mins ঘ $mins2 মি';
  }

  @override
  String transportTo(Object t, Object t2) {
    return '$t থেকে $t2';
  }

  @override
  String vouchersVouchedBy(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString জন সুপারিশ করেছেন',
      one: 'সুপারিশ করেছেন',
    );
    return '$_temp0';
  }

  @override
  String get wallpaperAtmosphere => 'আবহ';

  @override
  String get wallpaperJustForYouThey => 'শুধু আপনার জন্য। তাঁরা নিজেদেরটা দেখেন।';

  @override
  String get wallpaperYourPhoto => 'আপনার ছবি';

  @override
  String get wallpaperDefault => 'ডিফল্ট';

  @override
  String get wallpaperDim => 'ওয়ালপেপার ঝাপসা';

  @override
  String get wallpaperNotSet => 'ওয়ালপেপার দেওয়া হয়নি। আবার চেষ্টা করুন।';

  @override
  String get wallpaperFromYourPhotos => 'আপনার ছবি থেকে';

  @override
  String get wallpaperKeepIt => 'এটাই রাখুন';

  @override
  String get whyKryfoWhyKryfo => 'কেন Kryfo';

  @override
  String get whyKryfoKryfoKreeFoGreek => 'Kryfo · ক্রি-ফো · গ্রিক ভাষায় “লুকানো”।\nকথা বলার একটি নিরিবিলি জায়গা, এমনভাবে তৈরি যাতে কেউ নজর না রাখে।';

  @override
  String get whyKryfoRoutedThroughTor => 'Tor দিয়ে পাঠানো';

  @override
  String get whyKryfoByDefaultEveryMessage => 'শুরু থেকেই প্রতিটি মেসেজ Tor দিয়ে যায়, রিলের একটি শিকল। কেউ, আমরাও না, আপনার নেটওয়ার্কও না, দেখতে পারে না আপনি কার সাথে কথা বলেন বা কোথায় আছেন।';

  @override
  String get whyKryfoEndToEndEncrypted => 'এন্ড-টু-এন্ড এনক্রিপ্ট করা';

  @override
  String get whyKryfoMessagesAreSealedWith => 'মেসেজ সিল করা হয় এমন চাবি দিয়ে যা শুধু আপনার আর যাঁর সাথে কথা বলছেন তাঁর কাছে আছে। আমরা সেগুলো পড়তে পারি না।';

  @override
  String get whyKryfoNoServersHoldingYour => 'আপনার জীবন কোনো সার্ভারে নেই';

  @override
  String get whyKryfoNoAccountNoPhone => 'কোনো অ্যাকাউন্ট নেই, ফোন নম্বর নেই, আপনার চ্যাট রাখার কোনো কেন্দ্রীয় সার্ভার নেই। এগুলো থাকে এই ফোনে, এনক্রিপ্ট করা অবস্থায়।';

  @override
  String get whyKryfoNoAccountNoPhoneDesk => 'কোনো অ্যাকাউন্ট নেই, ফোন নম্বর নেই, আপনার চ্যাট রাখার কোনো কেন্দ্রীয় সার্ভার নেই। এগুলো থাকে এই কম্পিউটারে, এনক্রিপ্ট করা অবস্থায়।';

  @override
  String get whyKryfoNothingLeaks => 'কিছুই ফাঁস হয় না';

  @override
  String get whyKryfoNoReceiptsTyping => 'পড়ার রসিদ নেই, কন্টাক্ট তালিকা আপলোড হয় না। লেখার ইঙ্গিত দেখায় শুধু যাঁকে লিখছেন তাঁকে, সরাসরি Tor দিয়ে, কখনো কোনো সার্ভার দিয়ে নয়। বেশিরভাগ অ্যাপ মেটাডেটা ফাঁস করে। Kryfo তা না করার জন্যই তৈরি।';

  @override
  String get whyKryfoVerifyItIsReally => 'যাচাই করুন সত্যিই তিনি কিনা';

  @override
  String get whyKryfoCompareASafetyNumber => 'সামনাসামনি বা ভরসার কোনো পথে নিরাপত্তা নম্বর মিলিয়ে নিন, যাতে জানেন কেউ আপনার কন্টাক্টের ছদ্মবেশ নিচ্ছে না।';

  @override
  String get whyKryfoTheHonestPart => 'সৎ কথাটা';

  @override
  String get whyKryfoKryfoIsPreAlpha => 'Kryfo আলফা পর্যায়ে আছে এবং অডিট হয়নি। ক্রিপ্টো আসল, কিন্তু বাইরের কোনো বিশেষজ্ঞ এখনও তা যাচাই করেননি, তাই যেখানে আপনার নিরাপত্তা এর ওপর নির্ভর করে সেখানে এখনই এর ওপর ভরসা করবেন না।';

  @override
  String get cleanerLocation => 'লোকেশন';

  @override
  String get cleanerAlreadyBlankedByAndroid => 'Android আগেই মুছে দিয়েছে';

  @override
  String get cleanerPhoneModel => 'ফোনের মডেল';

  @override
  String get cleanerTimeTaken => 'তোলার সময়';

  @override
  String get cleanerSerialNumber => 'সিরিয়াল নম্বর';

  @override
  String get cleanerOwnerName => 'মালিকের নাম';

  @override
  String get cleanerHiddenThumbnail => 'লুকানো থাম্বনেইল';

  @override
  String get cleanerContentCredentials => 'কনটেন্ট ক্রেডেনশিয়াল';

  @override
  String get cleanerHdrLayer => 'HDR স্তর';

  @override
  String get cleanerDataAfterThePicture => 'ছবির পরের ডেটা';

  @override
  String cleaner1OtherField(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'আরও $countStringটি ঘর',
      one: 'আরও $countStringটি ঘর',
    );
    return '$_temp0';
  }

  @override
  String get lockWordsFourRandomWordsBeat => 'একটি চালাক শব্দের চেয়ে চারটি এলোমেলো শব্দ ভালো।';

  @override
  String lockWordsTooShortAtLeast(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'খুব ছোট। অন্তত $countStringটি অক্ষর।',
      one: 'খুব ছোট। অন্তত $countStringটি অক্ষর।',
    );
    return '$_temp0';
  }

  @override
  String get lockWordsWeakWhoeverGetsThe => 'দুর্বল। ফাইল যে পাবে সে যত দ্রুত খুশি অনুমান করতে পারবে।';

  @override
  String get lockWordsFairLongerIsStronger => 'চলনসই। যত লম্বা তত শক্ত।';

  @override
  String get lockWordsStrongFourRandomWords => 'শক্ত। একটি চালাক শব্দের চেয়ে চারটি এলোমেলো শব্দ ভালো।';

  @override
  String photoStoryKm(Object m) {
    return '$m কিমি';
  }

  @override
  String photoStory1Metre(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString মিটার',
      one: '$countString মিটার',
    );
    return '$_temp0';
  }

  @override
  String get photoStoryFarFromAnyTown => 'কোনো শহর থেকে অনেক দূরে';

  @override
  String photoStoryNear(Object where) {
    return '$where-এর কাছে';
  }

  @override
  String photoStoryAboutKmFrom(Object near, Object where) {
    return '$where থেকে প্রায় $near কিমি';
  }

  @override
  String photoStoryS(Object s) {
    return '$s সে';
  }

  @override
  String photoStory1S(Object s) {
    return '1/$s সে';
  }

  @override
  String get photoStoryNotAKindKryfo => 'এমন ধরন যা Kryfo পড়তে পারে না।';

  @override
  String get photoStorySoItWillNot => 'তাই এটি অনুমান করবে না।';

  @override
  String get photoStoryThisFileIsDamaged => 'ফাইলটি নষ্ট বা অসম্পূর্ণ।';

  @override
  String get photoStoryKryfoCouldNotRead => 'Kryfo এটি শেষ পর্যন্ত পড়তে পারেনি।';

  @override
  String get photoStoryWhereItWasRecorded => 'যেখানে রেকর্ড করা হয়েছে';

  @override
  String get photoStoryWhereItWasTaken => 'যেখানে তোলা হয়েছে';

  @override
  String photoStoryLocation(Object coordsLine) {
    return 'লোকেশন: $coordsLine';
  }

  @override
  String photoStoryHeightAboveTheSea(Object fix) {
    return 'সমুদ্রপৃষ্ঠ থেকে উচ্চতা: $fix মি';
  }

  @override
  String get photoStoryLocationHiddenByAndroid => 'Android লোকেশন লুকিয়ে রেখেছে';

  @override
  String get photoStoryAndroidBlanksItWhen => 'এভাবে ছবি বেছে নিলে Android এটি মুছে দেয়। গ্যালারি থেকে Kryfo-তে শেয়ার করলে প্রায়ই থেকে যায়। আপনার গ্যালারির ছবিতে হয়তো এখনও আছে।';

  @override
  String get photoStoryLocationBlankedByAndroid => 'লোকেশন: Kryfo দেখার আগেই Android মুছে দিয়েছে';

  @override
  String photoStoryF(Object r) {
    return 'f/$r';
  }

  @override
  String get photoStoryWhatTookIt => 'কী দিয়ে তোলা';

  @override
  String photoStoryPhoneOrCamera(Object phone) {
    return 'ফোন বা ক্যামেরা: $phone';
  }

  @override
  String get photoStoryWhenItWasRecorded => 'কখন রেকর্ড করা হয়েছে';

  @override
  String get photoStoryToTheSecondWith => 'সেকেন্ড পর্যন্ত, টাইম জোনসহ';

  @override
  String get photoStoryToTheSecond => 'সেকেন্ড পর্যন্ত';

  @override
  String photoStoryTime(Object dateFormat) {
    return 'সময়: $dateFormat';
  }

  @override
  String get photoStoryLens => 'লেন্স';

  @override
  String photoStoryLens2(Object lens) {
    return 'লেন্স: $lens';
  }

  @override
  String get photoStorySoftware => 'সফটওয়্যার';

  @override
  String photoStorySoftware2(Object software) {
    return 'সফটওয়্যার: $software';
  }

  @override
  String get photoStorySerialNumber => 'সিরিয়াল নম্বর';

  @override
  String photoStorySerialNumber2(Object serial) {
    return 'সিরিয়াল নম্বর: $serial';
  }

  @override
  String get photoStoryOwnerName => 'মালিকের নাম';

  @override
  String photoStoryOwner(Object r) {
    return 'মালিক: $r';
  }

  @override
  String get photoStoryHiddenThumbnail => 'লুকানো থাম্বনেইল';

  @override
  String get photoStoryASmallCopyOf => 'ফাইলের ভেতরে ছবির একটি ছোট কপি। ক্রপ করে যা বাদ দেওয়া হয়েছে তা এটি দেখিয়ে দিতে পারে';

  @override
  String get photoStoryMakerNotes => 'নির্মাতার নোট';

  @override
  String get photoStoryMakerNotesABlock => 'নির্মাতার নোট: এমন একটি অংশ যা শুধু নির্মাতা পড়তে পারে';

  @override
  String get photoStoryEditingHistory => 'এডিটের ইতিহাস';

  @override
  String get photoStoryXmpEditingHistoryAnd => 'XMP: এডিটের ইতিহাস আর ট্যাগ';

  @override
  String get photoStoryCaptions => 'ক্যাপশন';

  @override
  String get photoStoryIptcCaptionsAndCredits => 'IPTC: ক্যাপশন আর ক্রেডিট';

  @override
  String get photoStoryComment => 'মন্তব্য';

  @override
  String get photoStoryAWrittenComment => 'একটি লেখা মন্তব্য';

  @override
  String get photoStoryContentCredentials => 'কনটেন্ট ক্রেডেনশিয়াল';

  @override
  String get photoStorySecondPicture => 'দ্বিতীয় ছবি';

  @override
  String get photoStoryASecondPictureInside => 'ফাইলের ভেতরে দ্বিতীয় একটি ছবি';

  @override
  String get photoStoryMotionVideo => 'মোশন ভিডিও';

  @override
  String get photoStoryAShortVideoInside => 'ফাইলের ভেতরে একটি ছোট ভিডিও';

  @override
  String get photoStorySaveTime => 'সেভের সময়';

  @override
  String get photoStoryTheTimeItWas => 'শেষবার সেভ করার সময়';

  @override
  String get photoStoryTimeStamps => 'টাইমস্ট্যাম্প';

  @override
  String get photoStoryCreationTimeStamps => 'তৈরির টাইমস্ট্যাম্প';

  @override
  String get photoStoryDataAfterThePicture => 'ছবির পরের ডেটা';

  @override
  String photoStoryDataAfterTheEnd(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ছবি শেষ হওয়ার পরে ডেটা: $countString বাইট',
      one: 'ছবি শেষ হওয়ার পরে ডেটা: $countString বাইট',
    );
    return '$_temp0';
  }

  @override
  String photoStoryTextField(Object k) {
    return 'লেখার ঘর: $k';
  }

  @override
  String photoStoryVideoTag(Object k) {
    return 'ভিডিও ট্যাগ: $k';
  }

  @override
  String photoStoryAlso(Object k) {
    return 'এছাড়া: $k';
  }

  @override
  String photoStoryCameraSettingsFlashFocus(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countStringটি ক্যামেরা সেটিং (ফ্ল্যাশ, ফোকাস, এক্সপোজার)',
      one: '$countStringটি ক্যামেরা সেটিং (ফ্ল্যাশ, ফোকাস, এক্সপোজার)',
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
      other: 'আরও $countStringটি ঘর',
      one: 'আরও $countStringটি ঘর',
    );
    return '$_temp0';
  }

  @override
  String get photoStoryCameraSettings => 'ক্যামেরা সেটিং';

  @override
  String photoStoryAccurateToAbout(Object metres) {
    return 'প্রায় $metres পর্যন্ত নিখুঁত।';
  }

  @override
  String get photoStoryEnoughToFindThe => 'দরজা খুঁজে পাওয়ার মতো যথেষ্ট।';

  @override
  String get photoStoryEnoughToFindTheStreet => 'রাস্তা খুঁজে পাওয়ার মতো যথেষ্ট।';

  @override
  String get photoStoryEnoughToFindTheArea => 'এলাকা খুঁজে পাওয়ার মতো যথেষ্ট।';

  @override
  String get photoStoryItKnowsWhereYou => 'এটি জানে আপনি কোথায় ছিলেন।';

  @override
  String get photoStoryDownToTheBuilding => 'একেবারে বাড়ি পর্যন্ত।';

  @override
  String get photoStoryAndroidHidTheLocation => 'Android লোকেশন লুকিয়ে রেখেছে।';

  @override
  String get photoStoryTheOriginalMayStill => 'আসলটিতে হয়তো এখনও আছে।';

  @override
  String get photoStoryNoLocationInThis => 'এতে কোনো লোকেশন নেই।';

  @override
  String get photoStoryItStillSaysPlenty => 'তবুও এটি অনেক কিছু বলে দেয়।';

  @override
  String get photoStoryThisOneKnowsNothing => 'এটি কিছুই জানে না।';

  @override
  String get photoStoryNothingToRemove => 'সরানোর মতো কিছু নেই।';

  @override
  String get qrPayloadOpensALink => 'একটি লিংক খোলে';

  @override
  String qrPayloadOpens(Object host) {
    return '$host খোলে';
  }

  @override
  String get qrPayloadShowsANote => 'একটি নোট দেখায়';

  @override
  String get qrPayloadScanToJoin => 'যুক্ত হতে স্ক্যান করুন';

  @override
  String qrPayloadScanToJoin2(Object oneLine) {
    return 'যুক্ত হতে স্ক্যান করুন · $oneLine';
  }

  @override
  String get qrPayloadANetworkNameIs => 'নেটওয়ার্কের নাম সর্বোচ্চ 32 অক্ষরের হয়।';

  @override
  String get qrPayloadAWiFiPassword => 'Wi-Fi পাসওয়ার্ড অন্তত 8 অক্ষরের হয়।';

  @override
  String get qrPayloadSavesAContact => 'একটি কন্টাক্ট সেভ করে';

  @override
  String get qrPayloadWritesAnEmail => 'একটি ইমেল লেখে';

  @override
  String get qrPayloadThatDoesNotLook => 'এটি ইমেল ঠিকানার মতো দেখাচ্ছে না।';

  @override
  String get qrPayloadCallsANumber => 'একটি নম্বরে কল করে';

  @override
  String get qrPayloadWritesAText => 'একটি SMS লেখে';

  @override
  String get qrPayloadOpensAMap => 'একটি ম্যাপ খোলে';

  @override
  String get qrPayloadLatitudeRunsFrom90 => 'অক্ষাংশ -90 থেকে 90, দ্রাঘিমাংশ -180 থেকে 180 পর্যন্ত।';

  @override
  String get qrPayloadPayThisAddress => 'এই ঠিকানায় পেমেন্ট করুন';

  @override
  String get qrPayloadABitcoinAddressIs => 'bitcoin ঠিকানায় শুধু অক্ষর আর সংখ্যা থাকে।';

  @override
  String get qrPayloadTheAmountIsIn => 'পরিমাণ BTC-তে, দশমিকের পরে সর্বোচ্চ 8 ঘর।';

  @override
  String vouchTextAnd(Object names, Object names2) {
    return '$names আর $names2';
  }

  @override
  String vouchTextAndOtherYouKnow(Object names, Object names2, int rest) {
    final intl.NumberFormat restNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String restString = restNumberFormat.format(rest);

    String _temp0 = intl.Intl.pluralLogic(
      rest,
      locale: localeName,
      other: 'আরও $restString জন',
      one: 'আরও $restString জন',
    );
    return '$names, $names2 আর আপনার চেনা $_temp0';
  }

  @override
  String vouchTextVouchedBy(Object vouchNames) {
    return '$vouchNames সুপারিশ করেছেন';
  }

  @override
  String vouchTextIntroducedBy(Object vouchNames) {
    return '$vouchNames পরিচয় করিয়ে দিয়েছেন';
  }

  @override
  String vouchTextThisSharesSAddress(Object a, Object b) {
    return 'এতে $a-এর ঠিকানা $b-এর সাথে শেয়ার হয়';
  }

  @override
  String get bootFailedKryfoCouldNotStart => 'Kryfo চালু হতে পারেনি';

  @override
  String get bootFailedThisIsAFault => 'এটি এই ডিভাইসের ত্রুটি, নেটওয়ার্কের নয়। এতে Tor জড়িত নয়।';

  @override
  String get bootFailedKeysDidNotAnswer => 'আপনার ফোনের চাবি রাখার জায়গা সাড়া দেওয়া বন্ধ করেছে। Kryfo বন্ধ করে আবার খুললে সাধারণত ঠিক হয়ে যায়।';

  @override
  String get bootFailedKeysDidNotAnswerDesk => 'এই কম্পিউটারের চাবি রাখার জায়গা সাড়া দেওয়া বন্ধ করেছে। Kryfo বন্ধ করে আবার খুললে সাধারণত ঠিক হয়ে যায়।';

  @override
  String get bootFailedCloseAndReopen => 'Kryfo বন্ধ করে আবার খুলুন';

  @override
  String get bootFailedStillStuck => 'আবার চেষ্টা করেও কাজ না হলে';

  @override
  String get bootFailedRestoreBackup => 'ব্যাকআপ রিস্টোর করুন';

  @override
  String get bootFailedStartFresh => 'নতুন করে শুরু করুন';

  @override
  String get bootFailedStartFreshTitle => 'নতুন করে শুরু করবেন?';

  @override
  String get bootFailedStartFreshLine => 'এতে Kryfo এই ফোনে যা রাখে সব ডিলিট হয়ে যাবে: চ্যাট, কন্টাক্ট, মিডিয়া, লুকানো চ্যাট আর আপনার তিনটি শব্দ। অন্য কোথাও সেভ করা ব্যাকআপ ফাইলে কিছু হবে না।';

  @override
  String get bootFailedStartFreshLineDesk => 'এতে Kryfo এই কম্পিউটারে যা রাখে সব ডিলিট হয়ে যাবে: চ্যাট, কন্টাক্ট, মিডিয়া, লুকানো চ্যাট আর আপনার তিনটি শব্দ। অন্য কোথাও সেভ করা ব্যাকআপ ফাইলে কিছু হবে না।';

  @override
  String get bootFailedStartFreshNext => 'চালিয়ে যান';

  @override
  String get bootFailedStartFreshSure => 'এই ফোনের সবকিছু ডিলিট করবেন?';

  @override
  String get bootFailedStartFreshSureDesk => 'এই কম্পিউটারের সবকিছু ডিলিট করবেন?';

  @override
  String get bootFailedStartFreshSureLine => 'এটি আর ফেরানো যাবে না। Kryfo বন্ধ হয়ে নতুন ইনস্টলের মতো আবার খুলবে।';

  @override
  String get bootFailedStartFreshYes => 'ডিলিট করে নতুন করে শুরু করুন';

  @override
  String get kryfoLinkTextThatLinkIsNot => 'এই লিংক Kryfo পড়তে পারে না';

  @override
  String kryfoLinkTextAdd(Object who) {
    return '$who-কে যোগ করবেন?';
  }

  @override
  String kryfoLinkTextThisIsAnInvite(Object who) {
    return 'এটি $who-এর সাথে কথা বলার আমন্ত্রণ। লিংকটি কোথা থেকে এসেছে জানলে তবেই যোগ করুন।';
  }

  @override
  String get kryfoLinkTextAddThem => 'যোগ করুন';

  @override
  String get kryfoLinkTextNotNow => 'এখন নয়';

  @override
  String kryfoLinkTextYouAlreadyHave(Object who) {
    return '$who আগে থেকেই আপনার কাছে আছেন';
  }

  @override
  String kryfoLinkTextSomeoneElse(Object who) {
    return 'আপনার চ্যাটে একজনকে আপনি $who নামে ডাকেন। এই লিংকটি অন্য কারও। কোথা থেকে এসেছে জানলে তবেই যোগ করুন।';
  }

  @override
  String kryfoLinkTextJoin(Object roomName) {
    return '$roomName-এ যোগ দিন';
  }

  @override
  String get kryfoLinkTextKryfoLink => 'Kryfo লিংক';

  @override
  String kryfoLinkTextAdd2(Object who) {
    return '$who-কে যোগ করুন';
  }

  @override
  String get kryfoLinkTextBurnerRoom => 'অস্থায়ী রুম';

  @override
  String get kryfoLinkTextThisRoomHasClosed => 'এই রুম বন্ধ হয়ে গেছে';

  @override
  String kryfoLinkTextClosesIn(Object time) {
    return '$time পরে বন্ধ হবে';
  }

  @override
  String kryfoLinkTextClosesInUpTo(int cap, Object time) {
    final intl.NumberFormat capNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String capString = capNumberFormat.format(cap);

    String _temp0 = intl.Intl.pluralLogic(
      cap,
      locale: localeName,
      other: '$time পরে বন্ধ হবে · $capString জন পর্যন্ত',
    );
    return '$_temp0';
  }

  @override
  String get kryfoLinkTextJoin2 => 'যোগ দিন';

  @override
  String get kryfoLinkTextYouJoinUnderA => 'আপনি এই রুমের জন্য তৈরি একটি চাবি দিয়ে যোগ দেন। ভেতরে কেউ আপনার তিনটি শব্দ দেখেন না।';

  @override
  String get linkStubFetchedOverTorBy => 'Tor দিয়ে আনা · আপনার ডিভাইস থেকে';

  @override
  String get linkStubFetchedOverTorByTheirDevice => 'Tor দিয়ে আনা · তাঁদের ডিভাইস থেকে';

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
  String get mediaBubblesFile => 'ফাইল';

  @override
  String get mediaBubblesAudioUnavailable => 'অডিও পাওয়া যাচ্ছে না';

  @override
  String get mediaBubblesHidden => 'লুকানো';

  @override
  String get mediaBubblesPlaying => 'বাজছে';

  @override
  String get mediaBubblesSendPhoto => 'ছবি পাঠান';

  @override
  String get mediaBubblesAddACaption => 'একটি ক্যাপশন লিখুন…';

  @override
  String get motionStandby => 'অপেক্ষায়';

  @override
  String get motionConnecting => 'যুক্ত হচ্ছে';

  @override
  String get motionBuilding => 'তৈরি হচ্ছে';

  @override
  String get motionPublishing => 'প্রকাশ হচ্ছে';

  @override
  String get motionReady => 'প্রস্তুত';

  @override
  String get motionPreparingToConnect => 'যুক্ত হওয়ার প্রস্তুতি';

  @override
  String get motionFindingAPrivatePath => 'একটি ব্যক্তিগত পথ খোঁজা হচ্ছে';

  @override
  String get motionCarvingThePath => 'পথ তৈরি হচ্ছে';

  @override
  String get motionAnnouncingYourArrival => 'আপনার আসার খবর দেওয়া হচ্ছে';

  @override
  String get motionYouReAnonymous => 'আপনি নাম-পরিচয়হীন';

  @override
  String get motionReadyToChat => 'চ্যাটের জন্য প্রস্তুত';

  @override
  String get motionTorIsStartingIn => 'Tor ব্যাকগ্রাউন্ডে চালু হচ্ছে। কানেকশন তৈরি হতে হতে এই ছবিটি জ্বলে উঠবে।';

  @override
  String get motionMakingAFreshRoute => 'নাম-পরিচয়হীন রিলের মধ্য দিয়ে নতুন একটি পথ তৈরি হচ্ছে।';

  @override
  String get motionBouncingThroughRelaysSo => 'রিলের মধ্য দিয়ে ঘুরে যাচ্ছে, যাতে কেউ এটি আপনার কাছে ফিরে খুঁজে না পায়।';

  @override
  String get motionTellingTheNetworkYou => 'নেটওয়ার্ককে জানানো হচ্ছে আপনি অনলাইন, কোথায় আছেন তা না জানিয়ে।';

  @override
  String get motionYourIpIsHidden => 'আপনার IP লুকানো। শুধু যাঁদের কাছে আপনার Kryfo আছে তাঁরাই আপনার কাছে পৌঁছাতে পারেন।';

  @override
  String get motionAddressFinishing => 'মেসেজ এখনই Tor দিয়ে যাচ্ছে। আপনার ব্যক্তিগত ঠিকানা ব্যাকগ্রাউন্ডে তৈরি শেষ হচ্ছে।';

  @override
  String get motionBuilding2 => 'তৈরি হচ্ছে';

  @override
  String get motionOpen => 'খোলা';

  @override
  String get motionLive => 'চালু';

  @override
  String motionCircuit(Object circuit) {
    return 'সার্কিট · *$circuit*';
  }

  @override
  String get motionDelivered => 'পৌঁছেছে';

  @override
  String get motionSent => 'পাঠানো হয়েছে';

  @override
  String get motion1Hop => '1 ধাপ';

  @override
  String get motion3Hops => '3 ধাপ';

  @override
  String get movedStripThisKryfoHasMoved => 'এই Kryfo অন্য একটি ডিভাইসে সরে গেছে। এখান থেকে পাঠানো কিছুই কারও কাছে পৌঁছায় না।';

  @override
  String get navBarChats => 'চ্যাট';

  @override
  String get navBarTools => 'টুল';

  @override
  String get navBarSupport => 'সমর্থন';

  @override
  String get navBarMe => 'আমি';

  @override
  String get pairCodePanelPuttingYourInviteIn => 'আপনার আমন্ত্রণ ঠিক জায়গায় রাখা হচ্ছে';

  @override
  String get pairCodePanelYourInviteIsNot => 'আপনার আমন্ত্রণ এখনও প্রস্তুত নয়';

  @override
  String get pairCodePanelWorking => 'কাজ চলছে';

  @override
  String get pairCodePanelBurned => 'এই কোডের মেয়াদ শেষ। তাঁরা প্রস্তুত হলে নতুন একটি তৈরি করুন।';

  @override
  String get pairCodePanelCodeCopied => 'কোড কপি হয়েছে';

  @override
  String pairCodePanelBurnsIn(Object mm, Object ss) {
    return '$mm:$ss পরে মুছে যাবে';
  }

  @override
  String get pairCodePanelTheyTapAddChoose => 'তাঁরা যোগ করুন-এ ট্যাপ করে কোড বেছে নিয়ে এগুলো লিখবেন।';

  @override
  String pinsPinnedMessages(Object count) {
    return 'পিন করা মেসেজ · $count';
  }

  @override
  String get pinsPinnedMessages2 => 'পিন করা মেসেজ';

  @override
  String get pinsPhoto => 'ছবি';

  @override
  String get pinsVoiceMessage => 'ভয়েস মেসেজ';

  @override
  String get pinsMessage => 'মেসেজ';

  @override
  String pinsToday(Object hm) {
    return 'আজ · $hm';
  }

  @override
  String get pinsPinned => 'পিন করা';

  @override
  String pinsOf(Object pinsLength, Object kMaxPins) {
    return '$kMaxPins-এর মধ্যে $pinsLength';
  }

  @override
  String get pinsNothingPinnedHereYet => 'এখানে এখনও কিছু পিন করা নেই। কোনো মেসেজ চেপে ধরে পিন বেছে নিন, তাহলে চ্যাটের সবার জন্য এটি এখানে থাকবে।';

  @override
  String get pinsJump => 'যান';

  @override
  String get pinsUnpin => 'আনপিন';

  @override
  String previewStripFetchedOverTor(Object domainOf) {
    return '$domainOf · Tor দিয়ে আনা';
  }

  @override
  String get previewStripDropThePreview => 'প্রিভিউ বাদ দিন';

  @override
  String get previewStripAddPreview => 'প্রিভিউ যোগ করুন';

  @override
  String get previewStripFetchingOverTor => 'Tor দিয়ে আনা হচ্ছে…';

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
  String get torBootSplashNoShortcutsNoTraces => 'কোনো শর্টকাট নেই, কোনো চিহ্ন নেই';

  @override
  String get torBootSplashTheNetworkThatKeeps => 'যে নেটওয়ার্ক আপনাকে ব্যক্তিগত রাখে সেটি চালু হচ্ছে';

  @override
  String get torBootSplashMadeOnThisPhone => 'এই ফোনে তৈরি। কিছুই কোথাও পাঠানো হয় না।';

  @override
  String get torBootSplashMadeOnThisPhoneDesk => 'এই কম্পিউটারে তৈরি। কিছুই কোথাও পাঠানো হয় না।';

  @override
  String get torBootSplashFirstLaunchTakesA => 'প্রথমবার চালু হতে একটু সময় লাগে · শুধু শুরুতে';

  @override
  String get torBootSplashTakingLonger => 'স্বাভাবিকের চেয়ে বেশি সময় লাগছে';

  @override
  String get torBootSplashHopEntry => 'প্রবেশ';

  @override
  String get torBootSplashHopMiddle => 'মাঝখান';

  @override
  String get torBootSplashHopExit => 'প্রস্থান';

  @override
  String get videoBubbleNothingHereOpensThat => 'এখানে কিছুতে এটি খোলে না · বরং শেয়ার করা হচ্ছে';

  @override
  String videoBubbleMb(Object b) {
    return '$b MB';
  }

  @override
  String videoBubbleKb(Object b) {
    return '$b KB';
  }

  @override
  String get videoBubbleVideo => 'ভিডিও';

  @override
  String get notificationsChannelName => 'মেসেজ';

  @override
  String get cameraClose => 'বন্ধ করুন';

  @override
  String get cameraFlash => 'ফ্ল্যাশ';

  @override
  String get cameraPhoto => 'ছবি';

  @override
  String get cameraVideo => 'ভিডিও';

  @override
  String get cameraRetake => 'আবার তুলুন';

  @override
  String get seenIntroductions => 'পরিচয় করানো';

  @override
  String get donateAddress => 'ঠিকানা';

  @override
  String get donateCopy => 'কপি করুন';

  @override
  String get donateDone => 'হয়েছে';

  @override
  String get donateTierSupporter => 'সমর্থক';

  @override
  String get donateTierPatron => 'পৃষ্ঠপোষক';

  @override
  String get donateTierGuardian => 'রক্ষক';

  @override
  String get chatBlock => 'ব্লক করুন';

  @override
  String get chatDecline => 'প্রত্যাখ্যান করুন';

  @override
  String get chatAccept => 'গ্রহণ করুন';

  @override
  String get bridgesConnecting => 'যুক্ত হচ্ছে';

  @override
  String get restoreMade => 'তৈরি';

  @override
  String get restoreContacts => 'কন্টাক্ট';

  @override
  String get restoreMessages => 'মেসেজ';

  @override
  String get restoreAttachments => 'অ্যাটাচমেন্ট';

  @override
  String get restoreHiddenChats => 'লুকানো চ্যাট';

  @override
  String get restoreHiddenFollow => 'আপনার লুকানো চ্যাট, শেষে আপনার বেছে নেওয়া নতুন লুকানো চ্যাটের PIN দিয়ে।';

  @override
  String get restoreChooseHiddenPin => 'এই ব্যাকআপে লুকানো চ্যাট আছে। সেগুলোর জন্য একটি লুকানো চ্যাটের PIN বেছে নিন।';

  @override
  String get restoreHiddenLockFirst => 'লুকানো চ্যাটের জন্য অ্যাপ লক লাগে, তাই আগে Kryfo-র নিজস্ব একটি PIN দিন।';

  @override
  String get profileIdentity => 'পরিচয়';

  @override
  String get avatarPickerShape => 'আকার';

  @override
  String get avatarPickerColour => 'রঙ';

  @override
  String get avatarPickerTurn => 'ঘোরান';

  @override
  String avatarPickerOption(String what, int n, int count) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String nString = nNumberFormat.format(n);
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$what, $countStringটির মধ্যে $nString';
  }

  @override
  String get avatarPickerYourInitial => 'আপনার আদ্যক্ষর';

  @override
  String get transportStatus => 'অবস্থা';

  @override
  String get transportBootstrap => 'চালু হওয়া';

  @override
  String get transportNetwork => 'নেটওয়ার্ক';

  @override
  String get transportConnectivity => 'সংযোগ';

  @override
  String get transportRelays => 'রিলে';

  @override
  String get transportTraffic => 'ট্রাফিক';

  @override
  String get transportContacts => 'কন্টাক্ট';

  @override
  String get transportKnown => 'জানা';

  @override
  String get transportListening => 'শোনা হচ্ছে';

  @override
  String get transportMemory => 'মেমরি';

  @override
  String get settingsConnected => 'যুক্ত';

  @override
  String get settingsOn => 'চালু';

  @override
  String get settingsOff => 'বন্ধ';

  @override
  String get settingsPaused => 'থেমে আছে';

  @override
  String get settingsCoverFast => 'দ্রুত মোডে থেমে আছে';

  @override
  String get settingsCoverAlwaysOn => 'সবসময় চালু দরকার';

  @override
  String get settingsCoverSaver => 'ডেটা সেভার চালু থাকায় থেমে আছে';

  @override
  String get settingsCoverPush => 'পুশের পর কিছুক্ষণ থেমে আছে';

  @override
  String get settingsCoverOffline => 'অফলাইন থাকায় থেমে আছে';

  @override
  String get settingsCoverStarting => 'চালু হচ্ছে…';

  @override
  String get settingsCoverStartingLine => 'আমাদের সার্ভার প্রস্তুত হওয়ার অপেক্ষা';

  @override
  String get coverInfoLabel => 'হালকা আড়াল ট্রাফিক সম্পর্কে';

  @override
  String get coverInfoBody => 'Kryfo ব্যবহারের সময় আপনার নিজের ইনবক্সে ছোট ডামি বার্তা পাঠায়, যাতে আপনার আসল বার্তা চেনা কঠিন হয়।';

  @override
  String get coverInfoRunsWhen => 'এটি চলে যখন:';

  @override
  String get coverInfoPrivate => 'প্রাইভেট মোড চালু';

  @override
  String get coverInfoSaverOff => 'ডেটা সেভার বন্ধ';

  @override
  String get coverInfoOpen => 'Kryfo খোলা (বা PC-তে ট্রেতে)';

  @override
  String get coverInfoGotIt => 'বুঝেছি';

  @override
  String get coverInfoMet => 'হ্যাঁ';

  @override
  String get coverInfoNotMet => 'এখন নয়';

  @override
  String get settingsNotifications => 'নোটিফিকেশন';

  @override
  String get settingsPrivacy => 'প্রাইভেসি';

  @override
  String get settingsSecurity => 'নিরাপত্তা';

  @override
  String get settingsBackup => 'ব্যাকআপ';

  @override
  String get settingsProtectBackup => 'ব্যাকআপ';

  @override
  String get settingsBackupNotYet => 'এখনও নয়';

  @override
  String get settingsBackupToday => 'আজ';

  @override
  String get settingsBackupYesterday => 'গতকাল';

  @override
  String settingsBackupDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count দিন আগে',
      one: '$count দিন আগে',
    );
    return '$_temp0';
  }

  @override
  String get settingsVoice => 'কণ্ঠ';

  @override
  String get settingsAbout => 'সম্পর্কে';

  @override
  String get wallpaperGradients => 'গ্রেডিয়েন্ট';

  @override
  String get wallpaperPatterns => 'নকশা';

  @override
  String get wallpaperMoods => 'মেজাজ';

  @override
  String get confirmSheetKeep => 'রাখুন';

  @override
  String get confirmSheetSave => 'সেভ করুন';

  @override
  String get confirmSheetCancel => 'বাতিল';

  @override
  String get bridgesFoundAVolunteer => 'একজন স্বেচ্ছাসেবক পাওয়া গেছে, যুক্ত হচ্ছে';

  @override
  String get bridgesScanABridgeCode => 'ব্রিজের কোড স্ক্যান করুন';

  @override
  String get settingsBridgesForNetworksThat => 'ব্রিজ, যেসব নেটওয়ার্ক Tor আটকায় সেগুলোর জন্য';

  @override
  String get bridgesCouldNotReachTheTor => 'Tor Project-এ পৌঁছানো গেল না';

  @override
  String get torBootSplashConnect => 'যুক্ত হোন';

  @override
  String get bridgesOffline => 'অফলাইন';

  @override
  String get bridgesNothingGotThrough => 'কিছুই পৌঁছায়নি';

  @override
  String get bridgesPasteABridge => 'একটি ব্রিজ পেস্ট করুন';

  @override
  String get bridgesKryfoCanAskThe => 'এটি পার হতে Kryfo, Tor Project-এর কাছে একটি ব্রিজ চাইতে পারে।';

  @override
  String get bridgesNotNeededRightNow => 'এখন দরকার নেই';

  @override
  String get bridgesBuiltInBridges => 'অন্তর্নির্মিত ব্রিজ';

  @override
  String get bridgesKryfoCanGetAround => 'Kryfo এখন Tor-এর বাধা পার হতে পারে';

  @override
  String get bridgesThatSNotABridge => 'এটি ব্রিজ লাইন নয়';

  @override
  String get transportBridgeError => 'শেষ ত্রুটি';

  @override
  String get bridgesDirect => 'সরাসরি';

  @override
  String get bridgesAskingTheTorProject => 'এখানে কী কাজ করে তা Tor Project-কে জিজ্ঞেস করা হচ্ছে…';

  @override
  String get bridgesNoneOfTheseAre => 'এগুলোর কোনোটিই Kryfo-র বোঝার মতো ব্রিজ লাইন নয়।';

  @override
  String get bridgesAutomatic => 'স্বয়ংক্রিয়';

  @override
  String get bridgesStraightToTor => 'সরাসরি Tor-এ, ব্রিজ লাগে না';

  @override
  String get bridgesKryfoConnectsAsSoon => 'আপনি অনলাইনে ফিরলেই Kryfo যুক্ত হবে।';

  @override
  String get bridgesMore => 'আরও';

  @override
  String bridgesTryingAnotherWayOf(String attempt, String attempts) {
    return 'অন্য উপায়ে চেষ্টা হচ্ছে… ($attempts-এর মধ্যে $attempt)';
  }

  @override
  String get bridgesLookingForAVolunteer => 'স্বেচ্ছাসেবক খোঁজা হচ্ছে';

  @override
  String get bridgesFastestWhereTorIsnt => 'যেখানে Tor আটকানো নয় সেখানে সবচেয়ে দ্রুত। Kryfo কখনো Tor-এর বাইরে যুক্ত হয় না।';

  @override
  String get transportBridgePhase => 'পর্যায়';

  @override
  String get bridgesAsleepBetweenCheckIns => 'চেক-ইনের মাঝে ঘুমিয়ে আছে';

  @override
  String get bridgesThroughABridge => 'একটি ব্রিজ দিয়ে';

  @override
  String get bridgesAskingForAFreshBridge => 'Tor Project-এর কাছে নতুন একটি ব্রিজ চাওয়া হচ্ছে';

  @override
  String get bridgesBuiltIn => 'অন্তর্নির্মিত';

  @override
  String get bridgesPasteOrScanALineDesk => 'Tor Project বা ভরসার কারও কাছ থেকে পাওয়া একটি লাইন পেস্ট করুন।';

  @override
  String get bridgesDetails => 'বিস্তারিত';

  @override
  String get transportBridgeMode => 'ব্রিজ';

  @override
  String get bridgesYourBridgeCouldNot => 'আপনার ব্রিজ চালু হতে পারেনি';

  @override
  String get bridgesKryfoStaysOfflineRather => 'এটি ছাড়া যুক্ত হওয়ার বদলে Kryfo অফলাইনেই থাকে।';

  @override
  String get bridgesSignInToThisWifi => 'এই Wi-Fi-তে সাইন ইন করুন';

  @override
  String get bridgesThisNetworkWantsA => 'এই নেটওয়ার্কে আগে সাইন ইন করতে হবে। সাইন ইন হলেই Kryfo যুক্ত হবে।';

  @override
  String get bridgesThisNetworkWantsADesk => 'এই নেটওয়ার্কে আগে সাইন ইন করতে হবে। আপনার ব্রাউজার থেকে সাইন ইন করুন, অথবা কম্পিউটারের নেটওয়ার্ক কানেকশন দেখে নিন। সাইন ইন হলেই Kryfo যুক্ত হবে।';

  @override
  String get bridgesWaitingForWifiSignIn => 'Wi-Fi সাইন ইনের অপেক্ষায়';

  @override
  String get bridgesOpenWifiSettings => 'Wi-Fi সেটিংস খুলুন';

  @override
  String get bridgesUsingBuiltIn => 'অন্তর্নির্মিত ব্রিজ চলছে';

  @override
  String get bridgesUsingSnowflake => 'Snowflake চলছে';

  @override
  String get bridgesUsingTorProject => 'Tor Project-এর ব্রিজ চলছে';

  @override
  String get bridgesBridgeRemoved => 'ব্রিজ সরানো হয়েছে';

  @override
  String get bridgesUndo => 'আগের মতো করুন';

  @override
  String bridgesRemoveBridgeN(String n) {
    return 'ব্রিজ $n সরান';
  }

  @override
  String get bridgesTurnOnAutomatic => 'স্বয়ংক্রিয় চালু করুন';

  @override
  String get bridgesPasteABridgeLine => 'একটি ব্রিজ লাইন পেস্ট করুন';

  @override
  String get bridgesInUse => 'ব্যবহার হচ্ছে';

  @override
  String get bridgesPasteTheLineThey => 'একটি ব্রিজ লাইন পেস্ট করুন, অথবা এর কোড স্ক্যান করুন। লাইন নিন Tor Project বা আপনার চেনা লোকের কাছ থেকে।';

  @override
  String get bridgesYouReOnAMode => 'আপনার মোড Tor ব্যবহার করে না। আবার ফিরলে এই পছন্দগুলো কাজ করবে।';

  @override
  String get bridgesPasteOrScanALine => 'Tor Project বা ভরসার কারও কাছ থেকে পাওয়া একটি লাইন পেস্ট বা স্ক্যান করুন।';

  @override
  String get bridgesNothingYet => 'এখনও কিছু নেই';

  @override
  String get torBootSplashIfTorIsBlocked => 'আপনি যেখানে আছেন সেখানে Tor আটকানো বা নজরে থাকলে, Kryfo বরং একটি ব্রিজ দিয়ে চালু হতে পারে।';

  @override
  String get bridgesScanACode => 'একটি কোড স্ক্যান করুন';

  @override
  String get bridgesSwitchToAutomatic => 'স্বয়ংক্রিয়তে যান';

  @override
  String get bridgesClockWrong => 'ফোনের তারিখ বা সময় ভুল মনে হচ্ছে';

  @override
  String get bridgesClockWrongDesk => 'কম্পিউটারের তারিখ বা সময় ভুল মনে হচ্ছে';

  @override
  String get bridgesClockWrongFix => 'ফোনের সেটিংসে গিয়ে ঠিক করুন।';

  @override
  String get bridgesClockWrongFixDesk => 'কম্পিউটারের সেটিংসে গিয়ে ঠিক করুন।';

  @override
  String get torBootSplashTorIsBlockedHere => 'এখানে Tor ব্লক করা বা নজরে আছে';

  @override
  String get torBootSplashStartThroughABridge => 'একটি ব্রিজ দিয়ে চালু করুন';

  @override
  String get torBootSplashNeverTriesTorPlainly => 'এখানে Kryfo কখনো সরাসরি Tor চেষ্টা করে না। এটি কাজ করে এমন একটি ব্রিজ খুঁজে নেয়, অথবা পরের ধাপে আপনি নিজেরটি বেছে নিতে পারেন।';

  @override
  String get bridgesTryingAnotherWay => 'অন্য উপায়ে চেষ্টা হচ্ছে…';

  @override
  String get bridgesFindingAWayIn => 'ঢোকার পথ খোঁজা হচ্ছে…';

  @override
  String get bridgesGoesThroughAVolunteer => 'একজন স্বেচ্ছাসেবকের কম্পিউটারের মধ্য দিয়ে যায়। আটকানো কঠিন, চালু হতে সময় লাগে।';

  @override
  String get bridgesTorSeemsBlocked => 'এই নেটওয়ার্কে Tor ব্লক করা মনে হচ্ছে';

  @override
  String get bridgesTorIsBlockedOnThis => 'এই নেটওয়ার্কে Tor ব্লক করা';

  @override
  String bridgesKryfoCouldNotRead(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'এই লাইনগুলোর $countStringটি Kryfo পড়তে পারেনি',
      one: 'এই লাইনগুলোর $countStringটি Kryfo পড়তে পারেনি',
    );
    return '$_temp0';
  }

  @override
  String get bridgesTorNoBridge => 'Tor, ব্রিজ ছাড়া';

  @override
  String get bridgesKryfoFindsAWay => 'আপনি যেখানে আছেন সেখানে কাজ করে এমন উপায় Kryfo খুঁজে নেয়।';

  @override
  String get bridgesTorVpnLine => 'Orbot-এর মতো Tor VPN-এর ভেতরে Kryfo একটি ব্রিজ দিয়ে চালু হয়।';

  @override
  String get bridgesThisBridgeIsnTGetting => 'এই ব্রিজ দিয়ে পৌঁছানো যাচ্ছে না';

  @override
  String get bridgesBridgesTheTorProject => 'Tor Project আগে আপনাকে যে ব্রিজগুলো দিয়েছিল।';

  @override
  String get bridgesConnectingDots => 'যুক্ত হচ্ছে…';

  @override
  String get bridgesNotNow => 'এখন নয়';

  @override
  String get bridgesObfs4BridgesThatCome => 'Kryfo-র সাথে আসা ব্রিজ (obfs4)। দ্রুত চেষ্টা করা যায়, প্রায়ই আটকানো থাকে।';

  @override
  String get bridgesYourNetworkMayBe => 'আপনার নেটওয়ার্ক হয়তো সীমিত';

  @override
  String get bridgesCheckingForMessages => 'মেসেজ দেখা হচ্ছে…';

  @override
  String get bridgesSavedLines => 'সেভ করা লাইন';

  @override
  String get bridgesPasteTheLineTheyDesk => 'একটি ব্রিজ লাইন পেস্ট করুন। লাইন নিন Tor Project বা আপনার চেনা লোকের কাছ থেকে।';

  @override
  String get bridgesPastedLower => 'পেস্ট করা';

  @override
  String get bridgesAlmostThere => 'প্রায় হয়ে এসেছে';

  @override
  String get bridgesUseThisBridge => 'এই ব্রিজ ব্যবহার করুন';

  @override
  String bridgesUseTheseBridges(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'এই $countStringটি ব্রিজ ব্যবহার করুন',
    );
    return '$_temp0';
  }

  @override
  String get transportBridgeMethod => 'পদ্ধতি';

  @override
  String get bridgesPointAtTheBridge => 'ব্রিজের QR কোডের দিকে ধরুন';

  @override
  String get bridgesConnectingThroughYourBridge => 'আপনার ব্রিজ দিয়ে যুক্ত হচ্ছে…';

  @override
  String get bridgesThisLineIsTooLong => 'এই লাইনটি Tor-এর ব্যবহারের জন্য খুব লম্বা।';

  @override
  String get bridgesAutomaticFindsAWay => 'Tor আটকানো থাকলে স্বয়ংক্রিয় নিজেই একটি উপায় খুঁজে নেয়। ব্রিজ খুঁজতে Kryfo, আপনি রাজি থাকলে, Tor Project-কে জিজ্ঞেস করতে পারে।';

  @override
  String get bridgesFromTheTorProjectLower => 'Tor Project থেকে';

  @override
  String get bridgesBridgesGoDeadWithout => 'ব্রিজ কোনো সতর্কতা ছাড়াই কাজ বন্ধ করে দিতে পারে। স্বয়ংক্রিয় অন্য উপায় খুঁজে নিতে পারে।';

  @override
  String get bridgesWhenTorIsBlockedAutomatic => 'Tor আটকানো থাকলে স্বয়ংক্রিয় Tor Project-কে জিজ্ঞেস করে আপনার দেশে কী কাজ করে।';

  @override
  String get bridgesPlainAdvice => 'Kryfo নিজে থেকেই ব্রিজ বেছে নেয়। Snowflake আর WebTunnel বেশিরভাগ জায়গায় কাজ করে। একটিতে যুক্ত না হলে অন্যটি চেষ্টা করুন, Tor Project থেকে একটি ব্যক্তিগত ব্রিজ নিন, অথবা কোনো বন্ধুর কাছে ব্রিজ লাইন চান।';

  @override
  String get bridgesPrivateHint => 'নিজে থেকে যুক্ত হতে পারছেন না? Tor Project থেকে একটি ব্যক্তিগত ব্রিজ নিন, তারপর নিচে পেস্ট করুন।';

  @override
  String get bridgesPrivateWebsite => 'ওয়েবসাইট';

  @override
  String get bridgesPrivateEmail => 'ইমেল';

  @override
  String get bridgesPrivateEmailFrom => 'Gmail বা Riseup থেকে পাঠান';

  @override
  String bridgesPrivateCopy(Object what) {
    return '$what কপি করুন';
  }

  @override
  String bridgesPrivateCopied(Object what) {
    return '$what কপি হয়েছে';
  }

  @override
  String bridgesPrivateOpen(Object what) {
    return '$what খুলুন';
  }

  @override
  String get bridgesWatchedTitle => 'আমার নেটওয়ার্কে নজর রাখা হয়';

  @override
  String get bridgesWatchedLine => 'Kryfo কখনো ব্রিজ ছাড়া Tor চেষ্টা করে না।';

  @override
  String get bridgesWatchedFastCost => 'আপনার নেটওয়ার্ক দেখতে পায় আপনি Kryfo ব্যবহার করছেন।';

  @override
  String get bridgesWatchedDirectCost => 'আপনার নেটওয়ার্ক দেখতে পায় আপনি Tor ব্যবহার করছেন।';

  @override
  String get bridgesWatchedNowAuto => 'এখন স্বয়ংক্রিয়তে, তাই Tor সবসময় একটি ব্রিজ দিয়ে চালু হয়';

  @override
  String get bridgesAskTorProject => 'Tor Project-কে জিজ্ঞেস করুন';

  @override
  String get bridgesTooLongForTor => 'Tor-এর জন্য খুব লম্বা';

  @override
  String bridgesMethodFrom(String method, String from) {
    return '$method, $from';
  }

  @override
  String get bridgesKryfoCanTUseThis => 'Kryfo এই লাইন ব্যবহার করতে পারে না';

  @override
  String get bridgesTryAutomatic => 'স্বয়ংক্রিয় চেষ্টা করুন';

  @override
  String get bridgesNoInternet => 'ইন্টারনেট নেই';

  @override
  String get bridgesConnection => 'কানেকশন';

  @override
  String get bridgesGetABridge => 'একটি ব্রিজ নিন';

  @override
  String get languageTitle => 'ভাষা';

  @override
  String get languageMatchPhone => 'ফোনের মতো';

  @override
  String get languageMatchPhoneDesk => 'সিস্টেমের মতো';

  @override
  String languageMatchPhoneValue(Object language) {
    return 'ফোনের মতো ($language)';
  }

  @override
  String languageMatchPhoneValueDesk(Object language) {
    return 'সিস্টেমের মতো ($language)';
  }

  @override
  String get languageRedrawLine => 'Kryfo নতুন ভাষায় আবার দেখাবে এবং আপনার চ্যাটে খুলবে।';

  @override
  String languageButton(Object language) {
    return 'ভাষা: $language';
  }

  @override
  String get androidServiceTitle => 'Kryfo চালু আছে';

  @override
  String get androidServiceText => 'আপনার এনক্রিপ্ট করা লাইন খোলা থাকে, যাতে মেসেজ আসে';

  @override
  String get androidChannelName => 'যুক্ত থাকা';

  @override
  String get androidChannelDescription => 'Kryfo-কে যুক্ত রাখে, যাতে বন্ধ থাকলেও এনক্রিপ্ট করা মেসেজ আসে। এটি বন্ধ করলে মেসেজ আসা বন্ধ হবে।';

  @override
  String get videoViewerPlay => 'চালান';

  @override
  String get videoViewerPause => 'থামান';

  @override
  String get videoViewerPlayAgain => 'আবার চালান';

  @override
  String get videoViewerCannotPlay => 'এই ফোন এখানে এই ভিডিও চালাতে পারে না।';

  @override
  String get videoViewerCannotPlayDesk => 'এই কম্পিউটার এখানে এই ভিডিও চালাতে পারে না।';

  @override
  String get videoViewerOpenElsewhere => 'অন্য অ্যাপে খুলুন';

  @override
  String get photoKnowsLookedFor => 'যা খোঁজা হয়েছে';

  @override
  String get photoKnowsNotInIt => 'এতে নেই';

  @override
  String get languageNameEn => 'ইংরেজি';

  @override
  String get languageNameDe => 'জার্মান';

  @override
  String get languageNameFr => 'ফরাসি';

  @override
  String get languageNameEs => 'স্প্যানিশ';

  @override
  String get languageNamePt => 'পর্তুগিজ (ব্রাজিল)';

  @override
  String get languageNameIt => 'ইতালীয়';

  @override
  String get languageNameRu => 'রুশ';

  @override
  String get languageNameUk => 'ইউক্রেনীয়';

  @override
  String get languageNameTr => 'তুর্কি';

  @override
  String get languageNameZh => 'চীনা (সরলীকৃত)';

  @override
  String get languageNameZhHant => 'চীনা (প্রথাগত)';

  @override
  String get languageNameVi => 'ভিয়েতনামি';

  @override
  String get languageNameId => 'ইন্দোনেশীয়';

  @override
  String get languageNameFa => 'ফারসি';

  @override
  String get languageNameAr => 'আরবি';

  @override
  String get languageNameHi => 'হিন্দি';

  @override
  String get languageNamePl => 'পোলিশ';

  @override
  String get languageNameJa => 'জাপানি';

  @override
  String get languageNameKo => 'কোরীয়';

  @override
  String get languageNameBn => 'বাংলা';

  @override
  String get languageNameMy => 'বর্মি';

  @override
  String get languageNameUr => 'উর্দু';

  @override
  String get languageNameAm => 'আমহারিক';

  @override
  String get languageLaterLine => 'সেটিংসে যেকোনো সময় এটি বদলাতে পারবেন।';

  @override
  String get plusAdd => 'চ্যাটে যোগ করুন';

  @override
  String get plusPhotos => 'ছবি ও ভিডিও';

  @override
  String get plusFile => 'ফাইল';

  @override
  String get plusIntroduce => 'কারও পরিচয় করিয়ে দিন';

  @override
  String get plusSendFile => 'একটি ফাইল পাঠান';

  @override
  String get pollAttach => 'পোল';

  @override
  String get pollNewTitle => 'নতুন পোল';

  @override
  String get pollQuestionHint => 'গ্রুপকে কিছু জিজ্ঞেস করুন';

  @override
  String get pollOptionsLabel => 'বিকল্প';

  @override
  String pollOptionHint(Object n) {
    return 'বিকল্প $n';
  }

  @override
  String get pollAddOption => 'একটি বিকল্প যোগ করুন';

  @override
  String get pollMaxLine => 'সর্বোচ্চ বারোটি বিকল্প।';

  @override
  String get pollMultiple => 'একাধিক উত্তর';

  @override
  String get pollMultipleLine => 'লোকে একাধিক বেছে নিতে পারবেন।';

  @override
  String get pollSend => 'পোল পাঠান';

  @override
  String get pollKind => 'পোল';

  @override
  String get pollKindMulti => 'পোল · একাধিক উত্তর';

  @override
  String get pollKindClosed => 'চূড়ান্ত ফল';

  @override
  String pollVotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি ভোট',
      one: '$countটি ভোট',
      zero: 'এখনও কোনো ভোট নেই',
    );
    return '$_temp0';
  }

  @override
  String get pollVote => 'ভোট দিন';

  @override
  String get pollTakeBack => 'আমার ভোট ফিরিয়ে নিন';

  @override
  String get pollClose => 'পোল বন্ধ করুন';

  @override
  String get pollCloseTitle => 'এই পোল বন্ধ করবেন?';

  @override
  String get pollCloseLine => 'সবাই চূড়ান্ত ফল দেখবেন, আর এরপর কেউ ভোট দিতে পারবেন না।';

  @override
  String get pollCloseYes => 'বন্ধ করুন';

  @override
  String pollPreview(Object question) {
    return 'পোল: $question';
  }

  @override
  String get pollWhoVoted => 'কে ভোট দিয়েছেন';

  @override
  String get pollNobody => 'এখনও কেউ নয়';

  @override
  String get pollYou => 'আপনি';

  @override
  String pollOptionA11y(Object option, Object share) {
    return '$option, $share';
  }

  @override
  String get pollPickOne => 'একটি বেছে নিন';

  @override
  String get pollPickSeveral => 'এক বা একাধিক বেছে নিন';

  @override
  String get searchHint => 'চ্যাট আর মেসেজে খুঁজুন';

  @override
  String get searchFilterAll => 'সব';

  @override
  String get searchFilterPhotos => 'ছবি';

  @override
  String get searchFilterVideos => 'ভিডিও';

  @override
  String get searchFilterFiles => 'ফাইল';

  @override
  String get searchFilterLinks => 'লিংক';

  @override
  String get searchChats => 'চ্যাট';

  @override
  String get searchMessages => 'মেসেজ';

  @override
  String get searchIntroTitle => 'আপনার চ্যাটে খুঁজুন';

  @override
  String get searchIntroLine => 'নাম, শব্দ, ছবি, ফাইল আর লিংক। খোঁজা চলে এই ফোনেই, কিছুই কোথাও পাঠানো হয় না।';

  @override
  String get searchIntroLineDesk => 'নাম, শব্দ, ছবি, ফাইল আর লিংক। খোঁজা চলে এই কম্পিউটারেই, কিছুই কোথাও পাঠানো হয় না।';

  @override
  String get searchNothing => 'কিছু পাওয়া যায়নি';

  @override
  String get searchNothingLine => 'অন্য কোনো শব্দ বা অন্য ফিল্টার দিয়ে দেখুন।';

  @override
  String searchMatches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি মিল',
      one: '$countটি মিল',
    );
    return '$_temp0';
  }

  @override
  String searchMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'আরও $countটি',
      one: 'আরও $countটি',
    );
    return '$_temp0';
  }

  @override
  String searchFilling(Object share) {
    return 'পুরোনো মেসেজ যোগ হচ্ছে · $share';
  }

  @override
  String get searchClear => 'মুছুন';

  @override
  String get handleShowInSearch => 'সার্চে আমাকে দেখান';

  @override
  String handleShownAs(Object name) {
    return '$name হিসেবে দেখানো হচ্ছে';
  }

  @override
  String get handleNameInSearch => 'সার্চে নাম';

  @override
  String get handleNameInSearchLine => 'ঐচ্ছিক। কেউ খুঁজলে আপনার ইউজারনেমের পাশে এটি দেখাবে। যে কেউ এই ইউজারনেম খুঁজে পেয়ে আপনাকে মেসেজ করতে পারবে।';

  @override
  String get handleNameHint => 'আপনার নাম, বা খালি রাখুন';

  @override
  String get handleShowMe => 'আমাকে দেখান';

  @override
  String get handleSearchOff => 'আপনি সার্চ থেকে বেরিয়ে গেছেন';

  @override
  String handleSearchOn(Object handle) {
    return 'আপনি @$handle হিসেবে সার্চে আছেন';
  }

  @override
  String get handleRegistryFailed => 'রেজিস্ট্রিতে পৌঁছানো গেল না।\nএক মিনিট পরে আবার চেষ্টা করুন।';

  @override
  String get handleStillReaching => 'এখনও রেজিস্ট্রিতে পৌঁছানোর চেষ্টা চলছে।\nTor দিয়ে এতে কিছুটা সময় লাগতে পারে।';

  @override
  String get handleSearchNeedsTor => 'ইউজারনেম খুঁজতে Tor লাগে। ততক্ষণ QR বা লিংক দিয়ে যোগ করুন।';

  @override
  String get handleNeedsTor => 'ইউজারনেম Tor দিয়ে যায়।\nTor যুক্ত হলেই এগুলো কাজ করবে।';

  @override
  String get handleRegistryBusy => 'রেজিস্ট্রি ব্যস্ত।\nএক মিনিট পরে আবার চেষ্টা করুন।';

  @override
  String get handleRefusedFull => 'রেজিস্ট্রি রাজি হয়নি: এটি এখন ভর্তি।';

  @override
  String get handleRefusedOlder => 'রেজিস্ট্রি রাজি হয়নি: এতে আগেই একটি নতুন পরিবর্তন আছে।\nঘড়ি দেখে আবার চেষ্টা করুন।';

  @override
  String get handleRefusedBadInvite => 'রেজিস্ট্রি রাজি হয়নি: এটি আপনার আমন্ত্রণ পড়তে পারেনি।';

  @override
  String get handleRefusedNotYourInvite => 'রেজিস্ট্রি রাজি হয়নি: আমন্ত্রণটি আপনার চাবি থেকে নয়।';

  @override
  String get handleRefusedUpdate => 'রেজিস্ট্রি রাজি হয়নি: Kryfo-র এই সংস্করণ খুব পুরোনো।\nইউজারনেম ব্যবহার করতে Kryfo আপডেট করুন।';

  @override
  String get handleRefused => 'রেজিস্ট্রি রাজি হয়নি।';

  @override
  String get handleGetABridge => 'একটি ব্রিজ নিন';

  @override
  String get handleCheckClock => 'ফোনের তারিখ আর সময় দেখে আবার চেষ্টা করুন।';

  @override
  String get handleCheckClockDesk => 'কম্পিউটারের তারিখ আর সময় দেখে আবার চেষ্টা করুন।';

  @override
  String get searchPeople => 'লোকজন';

  @override
  String searchPeopleAsk(Object query) {
    return 'প্রকাশ্য ইউজারনেমের মধ্যে “$query” খুঁজুন';
  }

  @override
  String get searchPeopleLine => 'Tor দিয়ে জিজ্ঞেস করা হয়। রেজিস্ট্রি এর কোনো রেকর্ড রাখে না।';

  @override
  String get searchPeopleNone => 'কোনো প্রকাশ্য ইউজারনেম মেলেনি';

  @override
  String get searchPeopleOffline => 'Tor এখনও প্রস্তুত নয়';

  @override
  String get searchPeopleBusy => 'এখন খুব বেশি খোঁজা হচ্ছে। একটু পরে আবার চেষ্টা করুন।';

  @override
  String get searchPeopleUnreachable => 'রেজিস্ট্রিতে পৌঁছানো গেল না';

  @override
  String get peopleVerified => 'যাচাই করা ইউজারনেম';

  @override
  String get peopleAdd => 'যোগ করুন';

  @override
  String peopleFingerprint(Object fp) {
    return 'চাবির ফিঙ্গারপ্রিন্ট · $fp';
  }

  @override
  String get peopleFingerprintLine => 'তাঁদের অ্যাপে যা দেখায় তার সাথে মেলে কিনা দেখে নিন।';

  @override
  String get peopleAdding => 'যোগ হচ্ছে…';

  @override
  String handleNobodyHasClaimed(Object handle) {
    return 'কেউ $handle নেয়নি';
  }

  @override
  String get handleThatHandleIsTaken => 'এই ইউজারনেম নেওয়া হয়ে গেছে';

  @override
  String get pinPickDifferent => 'অন্য একটি PIN বেছে নিন';

  @override
  String get lockFingerAfterPin => 'আবার আঙুলের ছাপ ব্যবহার করতে একবার আপনার PIN দিন।';

  @override
  String get lockFingerLockedOut => 'আঙুলের ছাপ দিয়ে অনেকবার চেষ্টা হয়েছে। আপনার PIN ব্যবহার করুন, অথবা আবার আঙুলের ছাপ ব্যবহার করতে একবার ফোনের নিজের স্ক্রিন লক দিয়ে ফোন আনলক করুন।';

  @override
  String get lockFingerRefused => 'আপনার ফোন Kryfo-র জন্য আঙুলের ছাপ দিয়ে আনলক রাখতে দেয়নি, তাই এটি বন্ধ। আপনার PIN এখনও কাজ করে।';

  @override
  String get lockFingerTryAgain => 'আপনার ফোন ঠিক তখন ব্যস্ত ছিল। আবার আঙুলের ছাপ দিন, অথবা PIN ব্যবহার করুন।';

  @override
  String get pinsFingerRefused => 'আপনার ফোন Kryfo-র জন্য আঙুলের ছাপ দিয়ে আনলক চালু করতে দেয়নি। আপনার PIN এখনও কাজ করে।';

  @override
  String get pinsAdvanced => 'উন্নত সুরক্ষা';

  @override
  String get pinsAdvancedLine => 'যখন কেউ আপনাকে ফোন আনলক করতে বাধ্য করে।';

  @override
  String get pinsAdvancedLineDesk => 'যখন কেউ আপনাকে কম্পিউটার আনলক করতে বাধ্য করে।';

  @override
  String get pinsWipeLine => 'লক স্ক্রিনে লিখলে এটি এই ফোন থেকে Kryfo পুরোপুরি মুছে ফেলে।';

  @override
  String get pinsWipeLineDesk => 'লক স্ক্রিনে লিখলে এটি এই কম্পিউটার থেকে Kryfo পুরোপুরি মুছে ফেলে।';

  @override
  String get pinsDecoyPin => 'ছদ্ম PIN';

  @override
  String get pinsDecoyLine => 'একটি খালি Kryfo খোলে, যেন এইমাত্র ইনস্টল করা।';

  @override
  String get pinsChangeDecoyPin => 'ছদ্ম PIN বদলান';

  @override
  String get pinsRemoveTheDecoyPin => 'ছদ্ম PIN সরাবেন?';

  @override
  String get pinsTheDecoyGoes => 'এটি যে খালি Kryfo খোলে সেটিও এর সাথে চলে যাবে।';

  @override
  String get pinsTurnOffWithDecoy => 'সব PIN চলে যাবে, ছদ্ম PIN আর তার Kryfo, আর এদের সাথে সব লুকানো চ্যাটও। আপনার ফোন যার হাতে থাকবে সে-ই আপনার হয়ে Kryfo খুলতে পারবে।';

  @override
  String get pinsTurnOffWithDecoyDesk => 'সব PIN চলে যাবে, ছদ্ম PIN আর তার Kryfo, আর এদের সাথে সব লুকানো চ্যাটও। আপনার কম্পিউটারে যে বসবে সে-ই আপনার হয়ে Kryfo খুলতে পারবে।';

  @override
  String get pinsHowThisWorks => 'এটি কীভাবে কাজ করে';

  @override
  String get flowEnterYourPin => 'আপনার PIN দিন';

  @override
  String get flowEnterYourPinLine => 'যেটি দিয়ে Kryfo খোলে।';

  @override
  String get flowWipeTitle => 'মোছার PIN';

  @override
  String get flowWipe1 => 'লক স্ক্রিনে আপনার PIN-এর বদলে লিখলে এটি এই ফোন থেকে Kryfo পুরোপুরি মুছে ফেলে বন্ধ করে দেয়। যে দেখছে তার কাছে মনে হবে অ্যাপটি শুধু থেমে গেছে।';

  @override
  String get flowWipe1Desk => 'লক স্ক্রিনে আপনার PIN-এর বদলে লিখলে এটি এই কম্পিউটার থেকে Kryfo পুরোপুরি মুছে ফেলে বন্ধ করে দেয়। যে দেখছে তার কাছে মনে হবে অ্যাপটি শুধু থেমে গেছে।';

  @override
  String get flowWipe2 => 'এটি প্রতিটি চ্যাট আর আপনার পরিচয় সাথে নিয়ে যায়, আর ছদ্মটিও, যদি থাকে।';

  @override
  String get flowWipeChoose => 'মোছার PIN বেছে নিন';

  @override
  String get flowWipeDone => 'মোছার PIN দেওয়া হয়েছে';

  @override
  String get flowWipeDoneLine => 'লক স্ক্রিনে কিছুই দেখায় না যে এটি আছে।';

  @override
  String get flowDecoyTitle => 'ছদ্ম PIN';

  @override
  String get flowDecoy1 => 'একটি খালি Kryfo খোলে, যেন এইমাত্র ইনস্টল করা।';

  @override
  String get flowDecoyFinger => 'ছদ্ম PIN থাকা অবস্থায় এই অ্যাপ শুধু আপনার PIN দিয়েই খোলে। ছদ্মটিতে আঙুলের ছাপ চালু থাকলে আঙুলের ছাপ ছদ্মটি খোলে, এই অ্যাপ কখনো নয়।';

  @override
  String get flowDecoyDigits => 'আপনার PIN-এর সমান সংখ্যার অঙ্ক ব্যবহার করুন, কারণ যে দেখছে সে বিন্দুগুলো গুনতে পারে।';

  @override
  String get flowDecoyShade => 'নোটিফিকেশন তালিকায় আগে থেকে থাকা নোটিফিকেশন আগেই দেখা হয়ে গেছে। ছদ্মটি খোলা থাকলে নতুন কোনোটি দেখায় না।';

  @override
  String get flowDecoyShadeDesk => 'স্ক্রিনে আগে থেকে থাকা নোটিফিকেশন আগেই দেখা হয়ে গেছে। ছদ্মটি খোলা থাকলে নতুন কোনোটি দেখায় না।';

  @override
  String get flowDecoyChoose => 'ছদ্ম PIN বেছে নিন';

  @override
  String get flowDecoyDone => 'ছদ্ম PIN দেওয়া হয়েছে';

  @override
  String get flowDecoyDoneLine => 'খালি Kryfo খুলতে লক স্ক্রিনে এটি লিখুন। বেরোতে অন্য অ্যাপে গিয়ে আপনার PIN দিন।';

  @override
  String get flowLaw => 'কিছু দেশে ফোন আনলক করতে অস্বীকার করা বা কর্মকর্তাদের কাছ থেকে ডেটা লুকানো নিজেই একটি অপরাধ। যেখানে যাচ্ছেন সেখানকার আইন জেনে নিন।';

  @override
  String get flowLawDesk => 'কিছু দেশে ডিভাইস আনলক করতে অস্বীকার করা বা কর্মকর্তাদের কাছ থেকে ডেটা লুকানো নিজেই একটি অপরাধ। যেখানে যাচ্ছেন সেখানকার আইন জেনে নিন।';

  @override
  String get howWipe => 'লক স্ক্রিনে লিখলে মোছার PIN প্রতিটি চ্যাট, আপনার পরিচয় আর ছদ্মটি মুছে ফেলে, তারপর Kryfo বন্ধ করে দেয়। ভুল চেষ্টার পরে প্যাড আটকে থাকলেও এটি কাজ করে।';

  @override
  String get howDecoy => 'ছদ্ম PIN দ্বিতীয় একটি খালি Kryfo খোলে, যার নিজস্ব তিনটি শব্দ আছে। আপনার আসল Kryfo-র মেসেজ নিচে নিঃশব্দে আসতে থাকে। ছদ্মটি থেকে বেরোতে অন্য অ্যাপে গিয়ে আপনার PIN দিন।';

  @override
  String get flowNotSet => 'দেওয়া গেল না। আবার চেষ্টা করুন।';

  @override
  String get pinsHiddenChats => 'লুকানো চ্যাট';

  @override
  String get pinsHiddenLine => 'বেছে নেওয়া চ্যাটগুলো আপনার লুকানো চ্যাটের PIN না দেওয়া পর্যন্ত চোখের আড়ালে থাকে: তালিকায় নেই, সার্চে নেই, নোটিফিকেশন নেই।';

  @override
  String get pinsSetUp => 'সেট করুন';

  @override
  String get pinsChangeHiddenPin => 'লুকানো চ্যাটের PIN বদলান';

  @override
  String get pinsHideMoreChats => 'আরও চ্যাট লুকান';

  @override
  String get pinsRemoveHiddenChats => 'লুকানো চ্যাট সরান';

  @override
  String get pinsRemoveHiddenTitle => 'লুকানো চ্যাট সরাবেন?';

  @override
  String get pinsRemoveHiddenLine => 'সেগুলো আপনার চ্যাট তালিকায় ফিরে আসবে, আর লুকানো চ্যাটের PIN আর কিছুই খুলবে না।';

  @override
  String get pinsTurnOffHiddenFirst => 'লুকানো চ্যাটের জন্য অ্যাপ লক লাগে। আগে সেগুলো সরান, তাহলে সেগুলো আপনার চ্যাট তালিকায় ফিরে আসবে।';

  @override
  String get flowVaultTitle => 'লুকানো চ্যাট';

  @override
  String get flowVault1 => 'লুকানোর জন্য চ্যাট আর গ্রুপ বেছে নিন। আপনার PIN সেগুলো ছাড়া Kryfo খোলে। লুকানো চ্যাটের PIN সবকিছু খোলে, লুকানো চ্যাটসহ।';

  @override
  String get flowVault2 => 'চোখের আড়ালে থাকার সময় সেগুলো কখনো নোটিফিকেশন বা ব্যাজ দেখায় না। সেগুলোর মেসেজ আসতে থাকে এবং সিল করা অবস্থায় আপনার লুকানো চ্যাটের PIN-এর অপেক্ষা করে।';

  @override
  String get flowVaultFinger => 'আপনার আঙুলের ছাপ লুকানো চ্যাট ছাড়া Kryfo খোলে।';

  @override
  String get flowVaultDigits => 'আপনার PIN-ও ছয় বা তার বেশি অঙ্কের দিন, কারণ যে দেখছে সে বিন্দুগুলো গুনতে পারে।';

  @override
  String get flowVaultReplace => 'আগেই সেট করেছেন? লুকানো চ্যাটের PIN দিয়ে Kryfo খুলুন এবং যেকোনো চ্যাটের মেনুতে চ্যাট লুকান বেছে নিন। এই ফোনে আগে থেকে থাকা লুকানো চ্যাটগুলোর জায়গা এটি নেবে।';

  @override
  String get flowVaultReplaceDesk => 'আগেই সেট করেছেন? লুকানো চ্যাটের PIN দিয়ে Kryfo খুলুন এবং যেকোনো চ্যাটের মেনুতে চ্যাট লুকান বেছে নিন। এই কম্পিউটারে আগে থেকে থাকা লুকানো চ্যাটগুলোর জায়গা এটি নেবে।';

  @override
  String get flowVaultChoose => 'লুকানো চ্যাটের PIN বেছে নিন';

  @override
  String get flowVaultChooseLine => 'ছয় বা তার বেশি অঙ্ক।';

  @override
  String get flowEnterHiddenPinLine => 'যেটি দিয়ে আপনার লুকানো চ্যাট খোলে।';

  @override
  String get flowVaultForgetTitle => 'এই PIN মনে রাখুন';

  @override
  String get flowVaultForget => 'এই PIN ভুলে গেলে আপনার লুকানো চ্যাট চিরতরে হারাবে। কেউ সেগুলো ফিরিয়ে আনতে পারবে না।';

  @override
  String get flowVaultForgetOk => 'বুঝেছি';

  @override
  String get flowVaultPickTitle => 'লুকানোর জন্য চ্যাট বেছে নিন';

  @override
  String get flowVaultPickLine => 'সেগুলো এখনই আপনার চ্যাট তালিকা থেকে সরে যাবে। আপনার লুকানো চ্যাটের PIN সেগুলো আবার দেখায়।';

  @override
  String flowVaultPickButton(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countStringটি চ্যাট লুকান',
      one: '$countStringটি চ্যাট লুকান',
      zero: 'এখনই কিছু লুকাবেন না',
    );
    return '$_temp0';
  }

  @override
  String get flowVaultPickEmpty => 'লুকানোর মতো এখনও কোনো চ্যাট নেই।';

  @override
  String get flowVaultBackupTitle => 'এখনই ব্যাকআপ নেবেন?';

  @override
  String get flowBackupFirst => 'আগে একটি ব্যাকআপ নেবেন?';

  @override
  String get flowVaultBackupLine => 'এখন নেওয়া ব্যাকআপে আপনার লুকানো চ্যাটও থাকবে, নিজস্ব একটি পাসফ্রেজের নিচে। লুকানো চ্যাটের PIN ভুলে গেলে সেগুলোতে ফেরার এটিই একমাত্র উপায়।';

  @override
  String get flowVaultBackupNow => 'ব্যাকআপ নিন';

  @override
  String get flowVaultNotNow => 'এখন নয়';

  @override
  String get flowVaultDone => 'লুকানো চ্যাট সেট হয়েছে';

  @override
  String get flowVaultDoneLine => 'দেখতে লক স্ক্রিনে আপনার লুকানো চ্যাটের PIN দিন। অন্য অ্যাপে গেলে সেগুলো আবার চোখের আড়ালে চলে যায়। পরে আরেকটি চ্যাট লুকাতে সেই PIN দিয়ে Kryfo খুলুন এবং চ্যাটটির মেনুতে চ্যাট লুকান বেছে নিন।';

  @override
  String get flowVaultChanged => 'লুকানো চ্যাটের PIN বদলেছে';

  @override
  String get flowVaultChangedLine => 'আপনার লুকানো চ্যাট নতুনটি দিয়ে খোলে। পুরোনোটি এখন আর কিছুই খোলে না।';

  @override
  String get howVault => 'আপনার লুকানো চ্যাটের PIN লুকানো চ্যাটসহ Kryfo খোলে, আপনার PIN আর আঙুলের ছাপ সেগুলো ছাড়া। আরও চ্যাট লুকাতে সেটি দিয়ে Kryfo খুলুন এবং চ্যাট লুকান বেছে নিন। আবার লুকানো চ্যাট সেট করলে এই ফোনে থাকাগুলোর জায়গা নেয়। লুকানো চ্যাটের PIN ভুলে গেলে সেগুলো চিরতরে হারাবে।';

  @override
  String get howVaultDesk => 'আপনার লুকানো চ্যাটের PIN লুকানো চ্যাটসহ Kryfo খোলে, আপনার PIN সেগুলো ছাড়া। আরও চ্যাট লুকাতে সেটি দিয়ে Kryfo খুলুন এবং চ্যাট লুকান বেছে নিন। আবার লুকানো চ্যাট সেট করলে এই কম্পিউটারে থাকাগুলোর জায়গা নেয়। লুকানো চ্যাটের PIN ভুলে গেলে সেগুলো চিরতরে হারাবে।';

  @override
  String get chatHide => 'চ্যাট লুকান';

  @override
  String get groupHide => 'গ্রুপ লুকান';

  @override
  String get chatHidden => 'লুকানো';

  @override
  String get chatHiddenToast => 'আপনার চ্যাট তালিকা থেকে লুকানো হয়েছে';

  @override
  String get chatShowInList => 'চ্যাট তালিকায় দেখান';

  @override
  String get stickerOpen => 'স্টিকার';

  @override
  String get stickerRecent => 'সাম্প্রতিক';

  @override
  String stickerA11y(String emoji) {
    return 'স্টিকার $emoji';
  }

  @override
  String get stickerRemoveRecent => 'সাম্প্রতিক থেকে সরান';

  @override
  String get stickerCouldNotLoad => 'স্টিকার লোড করা যায়নি';

  @override
  String get stickerLabel => 'স্টিকার';

  @override
  String get timedMessageLabel => 'সময় বাঁধা মেসেজ';

  @override
  String get stickerNewer => 'Kryfo-র নতুন সংস্করণ থেকে';

  @override
  String get devLinkMismatch => 'এই লিংক বলছে এটি Marios, কিন্তু এর চাবি মেলে না। এটি যোগ করা হয়নি।';

  @override
  String get devName => 'Marios';

  @override
  String get devRowTitle => 'Marios · Kryfo বানিয়েছেন';

  @override
  String get devWelcome => 'হ্যালো, আমি Marios, Kryfo বানাই। যা খুশি বলুন: বাগ, আইডিয়া, প্রশ্ন। আমি সব পড়ি।';

  @override
  String get devPinned => 'Kryfo-তে বসানো';

  @override
  String get devAnonymous => 'নাম গোপন';

  @override
  String get devAboutLine => 'Marios-এর চাবি Kryfo-র ভেতরেই বসানো। তাঁর প্রতিটি মেসেজ এর সাথে মিলিয়ে দেখা হয়, তাই অন্য কেউ তাঁর নামে লিখতে পারে না।';

  @override
  String get devKeyLabel => 'তাঁর চাবি';

  @override
  String get devDeleteLine => 'প্রতিটি মেসেজ চলে যাবে, আর চ্যাটটি আর ফিরে আসবে না।';

  @override
  String get devDeleteLineAnon => 'প্রতিটি মেসেজ আর এই চ্যাটের জন্য তৈরি নামটি চলে যাবে, আর চ্যাটটি আর ফিরে আসবে না।';

  @override
  String get devDeleteLineBack => 'প্রতিটি মেসেজ চলে যাবে, আর চ্যাটটি আর ফিরে আসবে না। আপনি যা পাঠিয়েছেন তা Marios-এর ফোন থেকেও ফিরিয়ে নেওয়া হবে।';

  @override
  String get devDeleteLineAnonBack => 'প্রতিটি মেসেজ আর এই চ্যাটের জন্য তৈরি নামটি চলে যাবে, আর চ্যাটটি আর ফিরে আসবে না। আপনি যা পাঠিয়েছেন তা Marios-এর ফোন থেকেও ফিরিয়ে নেওয়া হবে।';

  @override
  String devDeleteNotTakenBack(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি মেসেজ Marios-এর ফোন থেকে ফিরিয়ে নেওয়া যায়নি',
      one: '$countটি মেসেজ Marios-এর ফোন থেকে ফিরিয়ে নেওয়া যায়নি',
    );
    return '$_temp0';
  }

  @override
  String get devDeleteFailed => 'চ্যাটটি ডিলিট করা যায়নি। আবার চেষ্টা করুন।';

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
  String get settingsWriteToMarios => 'Marios-কে লিখুন';

  @override
  String get settingsWriteToMariosHint => 'বাগ, আইডিয়া, প্রশ্ন';

  @override
  String get seenDevChat => 'Marios-এর সাথে চ্যাট';

  @override
  String get seenDevChatCell => 'আপনি লিখলে';

  @override
  String get seenDevChatLine => 'আপনি না লেখা পর্যন্ত কিছুই না। তারপর আপনি যা পাঠান, আর আপনার তিনটি শব্দ, যদি না নাম গোপন রেখে লেখেন।';

  @override
  String get devWriteAnonymously => 'নাম গোপন রেখে লিখুন';

  @override
  String get devUseMyWords => 'আমার তিনটি শব্দ ব্যবহার করুন';

  @override
  String get devWhoSeesWhat => 'এটি কীভাবে কাজ করে';

  @override
  String get devWhoWords => 'আপনার তিনটি শব্দ দিয়ে লিখলে এটি অন্য যেকোনো চ্যাটের মতোই: Marios উত্তর দিতে পারেন, আর আপনার মুখ ও সমর্থক ব্যাজ আপনার সাথেই থাকে।';

  @override
  String get devWhoAnon => 'নাম গোপন রাখলে Kryfo শুধু এই চ্যাটের জন্য একটি নতুন নাম আর চাবি তৈরি করে। সেগুলো এই ফোনেই থাকে এবং আর কোথাও কখনো ব্যবহার হয় না।';

  @override
  String get devWhoAnonDesk => 'নাম গোপন রাখলে Kryfo শুধু এই চ্যাটের জন্য একটি নতুন নাম আর চাবি তৈরি করে। সেগুলো এই কম্পিউটারেই থাকে এবং আর কোথাও কখনো ব্যবহার হয় না।';

  @override
  String get devWhoNothingYet => 'প্রথম মেসেজ না পাঠানো পর্যন্ত কিছুই আপনার ফোন ছেড়ে যায় না।';

  @override
  String get devWhoNothingYetDesk => 'প্রথম মেসেজ না পাঠানো পর্যন্ত কিছুই আপনার কম্পিউটার ছেড়ে যায় না।';

  @override
  String get devWhoChoiceStays => 'আপনার বেছে নেওয়াটা এই চ্যাটের সাথেই থাকে।';

  @override
  String get devUpdateToWrite => 'Marios-কে মেসেজ করতে Kryfo আপডেট করুন।';

  @override
  String get devKeyCheckFailed => 'Marios-এর চাবি যাচাই করা গেল না। কিছুই পাঠানো হয়নি।';

  @override
  String get devLockLine => 'Marios এগুলো পড়বেন। তিনি উত্তর দিলে আরও লিখতে পারবেন।';

  @override
  String get devNewKey => 'Marios-এর একটি নতুন চাবি আছে';

  @override
  String get devStartNewChat => 'নতুন চ্যাট শুরু করুন';

  @override
  String get devKeyRetired => 'এই চাবি অবসরে গেছে। এখানে আর কিছু পাঠানো বা পাওয়া যাবে না।';

  @override
  String get devNamelessLine => 'এই চ্যাটের জন্য তৈরি নামটি যে ফোনে তৈরি হয়েছিল সেখানেই থাকে, তাই এখানে এটি শুধু পড়া যায়।';

  @override
  String get devNamelessLineDesk => 'এই চ্যাটের জন্য তৈরি নামটি যে ডিভাইসে তৈরি হয়েছিল সেখানেই থাকে, তাই এখানে এটি শুধু পড়া যায়।';

  @override
  String get devStartNewLine => 'এখানকার প্রতিটি মেসেজ চলে যাবে, আর একটি নতুন চ্যাট খুলবে।';

  @override
  String get devVoiceDisguised => 'এই চ্যাটে আপনার কণ্ঠ বদলানো থাকে';

  @override
  String get devChatOptions => 'চ্যাটের বিকল্প';

  @override
  String get requestsSomeoneNew => 'নতুন কেউ';

  @override
  String get nameTakenTitle => 'অন্য কেউ এই শব্দগুলো ব্যবহার করে';

  @override
  String get nameTakenLine => 'এখানে একজন এই শব্দগুলো পেয়েছেন কোনো অনুরোধ, পরিচয় করানো বা গ্রুপ থেকে, অন্য একটি চাবিসহ, আর কেউ সেগুলো যাচাই করেনি। শব্দ নকল করা যায়। এই লিংক আপনার চেনা মানুষের কাছ থেকে এসে থাকলে এটি ব্যবহার করুন, তারপর তাঁর সাথে নিরাপত্তা নম্বর মিলিয়ে নিন।';

  @override
  String get nameTakenChatLine => 'এই শব্দগুলোর নামে আপনার চ্যাটটি এসেছে কোনো অনুরোধ, পরিচয় করানো বা গ্রুপ থেকে, অন্য একটি চাবিসহ, আর কেউ তা যাচাই করেনি। শব্দ নকল করা যায়। এই লিংক আপনার চেনা মানুষের কাছ থেকে এসে থাকলে এটি ব্যবহার করুন: সেই চ্যাটটি ডিলিট হয়ে যাবে, আর নতুনটিতে আপনি নিরাপত্তা নম্বর মিলিয়ে নেবেন। লিংকটি কোথা থেকে এসেছে নিশ্চিত নন? যেটি আছে সেটিই রাখুন।';

  @override
  String get nameTakenDeletedLine => 'এই শব্দগুলোর নামে অন্য একটি চাবিতে চলা একটি চ্যাট আপনি ডিলিট করেছিলেন। এই লিংক আপনার চেনা মানুষের কাছ থেকে এসে থাকলে এটি ব্যবহার করুন, তারপর তাঁর সাথে নিরাপত্তা নম্বর মিলিয়ে নিন।';

  @override
  String get nameTakenTombLine => 'এই শব্দগুলোর নামে একজনকে আপনি এই ফোন থেকে সরিয়েছিলেন, কারণ তিনি যা বলেছিলেন তিনি তা নন। এই লিংক আপনার চেনা মানুষের কাছ থেকে এসে থাকলে এটি ব্যবহার করুন, তারপর তাঁর সাথে নিরাপত্তা নম্বর মিলিয়ে নিন।';

  @override
  String get nameTakenTombLineDesk => 'এই শব্দগুলোর নামে একজনকে আপনি এই কম্পিউটার থেকে সরিয়েছিলেন, কারণ তিনি যা বলেছিলেন তিনি তা নন। এই লিংক আপনার চেনা মানুষের কাছ থেকে এসে থাকলে এটি ব্যবহার করুন, তারপর তাঁর সাথে নিরাপত্তা নম্বর মিলিয়ে নিন।';

  @override
  String get nameTakenUse => 'এই লিংক ব্যবহার করুন';

  @override
  String get nameTakenKeep => 'যেটি আছে সেটিই রাখুন';

  @override
  String get appYourOwnInvite => 'এটি আপনার নিজের আমন্ত্রণ। যুক্ত হতে অন্য কাউকে শেয়ার করুন।';

  @override
  String appLinkNeedsUpdate(Object id) {
    return 'একে অপরকে যোগ করার আগে $id-কে Kryfo আপডেট করতে হবে।';
  }

  @override
  String appLinkWordsTaken(Object id) {
    return 'এখানে আগে থেকেই একজন $id নামে আছেন, অন্য একটি চাবিসহ। কে কে, তা জানতে তাঁর সাথে নিরাপত্তা নম্বর মিলিয়ে নিন। কিছুই যোগ করা হয়নি।';
  }

  @override
  String appLinkWordsVerified(Object id) {
    return 'আপনি $id-কে অন্য একটি চাবিসহ যাচাই করেছিলেন। কিছুই যোগ করা হয়নি।';
  }

  @override
  String appTheyAreBlocked(Object id) {
    return 'আপনি $id-কে ব্লক করেছেন। আবার যোগ করতে সেটিংসে ব্লক করা-এর মধ্যে তাঁকে আনব্লক করুন।';
  }

  @override
  String get notThemNumbersDiffer => 'নম্বর দুটো আলাদা';

  @override
  String get notThemLine => 'নম্বর সত্যিই আলাদা হলে, হয়তো অন্য কেউ তাঁর নাম ব্যবহার করছে বা আপনাদের মাঝখানে বসে আছে।';

  @override
  String get notThemButton => 'ইনি তিনি নন';

  @override
  String get notThemSheetTitle => 'এই কন্টাক্ট সরিয়ে এর চাবি ব্লক করবেন?';

  @override
  String get notThemSheetLine => 'চ্যাট, এর মেসেজ আর ফাইল এই ফোন থেকে চলে যাবে। শুধু আপনার যোগ করা কোনো লিংক বা কোড আবার তাঁর তিনটি শব্দ নেবে। যাঁকেই যোগ করুন, তাঁর সাথে নিরাপত্তা নম্বর মিলিয়ে নিন।';

  @override
  String get notThemSheetLineDesk => 'চ্যাট, এর মেসেজ আর ফাইল এই কম্পিউটার থেকে চলে যাবে। শুধু আপনার যোগ করা কোনো লিংক বা কোড আবার তাঁর তিনটি শব্দ নেবে। যাঁকেই যোগ করুন, তাঁর সাথে নিরাপত্তা নম্বর মিলিয়ে নিন।';

  @override
  String get notThemRemove => 'সরান ও ব্লক করুন';

  @override
  String get notThemDone => 'সরানো হয়েছে, আর তাঁর চাবি ব্লক করা হয়েছে';

  @override
  String get groupAdminGoneLine => 'এর অ্যাডমিনকে এই ফোন থেকে সরানো হয়েছে। গ্রুপের পরিবর্তন আর আপনার কাছে পৌঁছায় না।';

  @override
  String get groupAdminGoneLineDesk => 'এর অ্যাডমিনকে এই কম্পিউটার থেকে সরানো হয়েছে। গ্রুপের পরিবর্তন আর আপনার কাছে পৌঁছায় না।';

  @override
  String get blockedKey => 'ব্লক করা চাবি';

  @override
  String get appKeyBlocked => 'আপনি এই চাবি ব্লক করেছেন। যোগ করতে সেটিংসে ব্লক করা-এর মধ্যে এটি আনব্লক করুন।';

  @override
  String get devLinkGone => 'আপনি Marios-এর সাথে চ্যাট ডিলিট করেছেন। নতুন একটি শুরু করতে সেটিংসে Marios-কে লিখুন-এ ট্যাপ করুন।';

  @override
  String lockTooManyTriesFor(Object left) {
    return 'অনেকবার চেষ্টা হয়েছে · $left';
  }

  @override
  String get gifBadge => 'GIF';

  @override
  String get gifPlay => 'GIF চালান';

  @override
  String get gifSentInside => 'আপনার মেসেজের ভেতরেই পাঠানো হয়';

  @override
  String get gifOptInTitle => 'GIF খুঁজুন, ব্যক্তিগতভাবে';

  @override
  String get gifOptInLead => 'GIF খুঁজতে ইন্টারনেট লাগে, তাই আপনি না চাওয়া পর্যন্ত এটি বন্ধ থাকে।';

  @override
  String get gifOptInOverTor => 'Tor দিয়ে খোঁজা হয়';

  @override
  String get gifOptInThroughKryfo => 'Kryfo-র মাধ্যমে খোঁজা হয়';

  @override
  String get gifOptInAsksForYou => 'Kryfo-র সার্ভার আপনার হয়ে GIF সার্ভিসকে জিজ্ঞেস করে। সার্ভিসটি কখনো আপনাকে দেখে না, আর আপনি কী খুঁজেছেন তার কোনো রেকর্ড সার্ভার রাখে না।';

  @override
  String get gifOptInAsksForYouFast => 'Kryfo-র সার্ভার আপনার হয়ে GIF সার্ভিসকে জিজ্ঞেস করে, তাই সার্ভিসটি কখনো আপনাকে দেখে না। দ্রুত মোডে খোঁজার সময় আমাদের সার্ভার আপনার IP ঠিকানা দেখে, আর তার বা আপনি কী খুঁজেছেন তার কোনো রেকর্ড রাখে না।';

  @override
  String get gifOptInLikeAPhoto => 'GIF এনক্রিপ্ট করা অবস্থায় যায়, ছবির মতো। আপনার বন্ধুর ফোন কিছুই আনে না।';

  @override
  String get gifOptInOffWhenever => 'যখন খুশি বন্ধ করুন';

  @override
  String get gifOptInWhereToTurnOff => 'সেটিংস, প্রাইভেসি, GIF সার্চ। আপনার ফোনে থাকা GIF এটি ছাড়াই সবসময় কাজ করে।';

  @override
  String get gifOptInWhereToTurnOffDesk => 'সেটিংস, প্রাইভেসি, GIF সার্চ। আপনার কম্পিউটারে থাকা GIF এটি ছাড়াই সবসময় কাজ করে।';

  @override
  String get gifTurnOn => 'GIF সার্চ চালু করুন';

  @override
  String get gifNotNow => 'এখন নয়';

  @override
  String gifAskOverTor(String brand) {
    return 'GIF সার্চ Tor দিয়ে Kryfo-র সার্ভারের মধ্য দিয়ে যায়। $brand কখনো আপনাকে দেখে না। চালু করবেন?';
  }

  @override
  String gifAskThroughKryfo(String brand) {
    return 'GIF সার্চ সরাসরি Kryfo-র সার্ভারে যায়, যা দ্রুত মোডে আপনার IP ঠিকানা দেখে। $brand কখনো আপনাকে দেখে না। চালু করবেন?';
  }

  @override
  String get gifAskTurnOn => 'চালু করুন';

  @override
  String get gifSearchOff => 'GIF সার্চ বন্ধ';

  @override
  String get gifSavedOnPhone => 'আপনার ফোনে সেভ করা GIF আছে *এই ফোনে*-র মধ্যে।';

  @override
  String get gifSavedOnPhoneDesk => 'আপনার কম্পিউটারে সেভ করা GIF আছে *এই কম্পিউটারে*-র মধ্যে।';

  @override
  String get gifTab => 'GIF';

  @override
  String get gifPhoneTab => 'এই ফোনে';

  @override
  String get gifPhoneTabDesk => 'এই কম্পিউটারে';

  @override
  String get gifSearchHint => 'GIF খুঁজুন';

  @override
  String get gifClear => 'সার্চ মুছুন';

  @override
  String get gifServiceNeverSeesYou => 'GIF সার্ভিস কখনো আপনাকে দেখে না';

  @override
  String get gifTrending => 'জনপ্রিয়';

  @override
  String get gifOffline => 'Tor এখনও যুক্ত হচ্ছে। চালু হলেই GIF আসবে।';

  @override
  String get gifBusy => 'এখন অনেক খোঁজা হচ্ছে। একটু পরে আবার চেষ্টা করুন।';

  @override
  String get gifUnreachable => 'Kryfo-র GIF সার্ভিসে পৌঁছানো গেল না।';

  @override
  String get gifNothingFound => 'কোনো GIF পাওয়া যায়নি। অন্য শব্দ দিয়ে দেখুন।';

  @override
  String get gifCouldNotLoadMore => 'আর লোড করা গেল না';

  @override
  String get gifLoading => 'GIF লোড হচ্ছে';

  @override
  String get gifCouldNotGet => 'এই GIF আনা গেল না। আবার চেষ্টা করুন।';

  @override
  String gifPoweredBy(String brand) {
    return 'Powered by $brand';
  }

  @override
  String gifNeverSeesYou(String brand) {
    return 'Kryfo-র মাধ্যমে খোঁজা হয়, $brand কখনো আপনাকে দেখে না।';
  }

  @override
  String gifTileA11y(String number) {
    return 'GIF $number';
  }

  @override
  String get gifPhoneLine => 'এই ফোনে সেভ করা GIF। কিছুই অনলাইনে যায় না।';

  @override
  String get gifPhoneLineDesk => 'এই কম্পিউটারে সেভ করা GIF। কিছুই অনলাইনে যায় না।';

  @override
  String get gifPhoneChoose => 'একটি GIF বেছে নিন';

  @override
  String get settingsGifSearch => 'GIF সার্চ';

  @override
  String get settingsGifSearchHint => 'আপনি চালু না করা পর্যন্ত বন্ধ। Kryfo-র সার্ভার আপনার হয়ে খোঁজে, তাই GIF সার্ভিস কখনো আপনাকে দেখে না।';

  @override
  String get shareChooseChat => 'একটি চ্যাট বেছে নিন';

  @override
  String get shareNoChats => 'এখনও কোনো চ্যাট নেই';

  @override
  String get shareNoOne => 'শেয়ার করার মতো কেউ নেই';

  @override
  String get shareCheckPhoto => 'এই ছবিটি দেখুন';

  @override
  String get shareCheckVideo => 'এই ভিডিওটি দেখুন';

  @override
  String get shareSendCleanLine => 'আগে এর লুকানো তথ্য সরানো হয়';

  @override
  String get shareCheckLine => 'দেখুন এতে কী আছে, এই ফোনেই';

  @override
  String shareFileOverLimit(String max) {
    return 'ফাইল সর্বোচ্চ $max পর্যন্ত হতে পারে। এটি তার চেয়ে বড়।';
  }

  @override
  String get shareSendFile => 'এই ফাইলটি পাঠাবেন?';

  @override
  String shareSendFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'এই $countটি ফাইল পাঠাবেন?',
    );
    return '$_temp0';
  }

  @override
  String sharePhotoTooBig(String size, String max) {
    return 'এই ছবিটি $size। Kryfo $max পর্যন্ত ছবি প্রস্তুত করে।';
  }

  @override
  String sharePhotoOverLimit(String size, String max) {
    return 'ছোট করার পরেও এই ছবিটি $size। এই চ্যাটে ফাইল সর্বোচ্চ $max পর্যন্ত হতে পারে।';
  }

  @override
  String get valveStillConnecting => 'এখনও যুক্ত হচ্ছে… কানেকশন ফিরলেই আপনার মেসেজ চলে যাবে।';

  @override
  String get valveCouldNotReconnect => 'Kryfo আবার যুক্ত হতে পারেনি। আবার চালু করলে ঠিক হয়ে যায়, আর আপনার মেসেজ থেকে যায়।';

  @override
  String get valveRestartKryfo => 'Kryfo আবার চালু করুন';

  @override
  String get updateAvailable => 'আপডেট পাওয়া যাচ্ছে';

  @override
  String updateReady(String version) {
    return 'Kryfo $version ডাউনলোডের জন্য প্রস্তুত';
  }

  @override
  String get settingsCheckForUpdates => 'আপডেট আছে কিনা দেখুন';

  @override
  String get settingsCheckForUpdatesHint => 'দিনে একবার, Tor দিয়ে। kryfo.app-কে নতুনতম সংস্করণ জিজ্ঞেস করে, আর আপনার সম্পর্কে কিছুই পাঠায় না।';

  @override
  String get settingsCheckNow => 'এখনই দেখুন';

  @override
  String get settingsCheckNowBusy => 'দেখা হচ্ছে…';

  @override
  String get updateOpenPage => 'ডাউনলোড পেজ খুলুন';

  @override
  String get updateNewest => 'আপনার কাছে Kryfo-র নতুনতম সংস্করণ আছে';

  @override
  String get updateCouldNotCheck => 'দেখা গেল না। পরে আবার চেষ্টা করুন।';

  @override
  String get voiceDisguiseHere => 'এখানে আমার কণ্ঠ বদলান';

  @override
  String get chatBlockScreenshots => 'স্ক্রিনশট আটকান';

  @override
  String get chatShotsWhenTheyUpdate => 'তাঁরা ফোনে Kryfo-র সর্বশেষ সংস্করণ ব্যবহার করলে পাওয়া যাবে';

  @override
  String get chatShotsWhenTheyUpdateDesk => 'Android-এর Kryfo-তে পাওয়া যায়';

  @override
  String get chatShotsBothPhones => 'Kryfo দুটো ফোনেই এই চ্যাটের স্ক্রিনশট আর স্ক্রিন রেকর্ডিং আটকায়, আর একে অপরের মেসেজ কপি, ফরোয়ার্ড বা সেভ করাও আটকায়।';

  @override
  String get chatShotsBlocksBoth => 'দুটো ফোনেই স্ক্রিনশট আর স্ক্রিন রেকর্ডিং আটকায়, আর একে অপরের মেসেজ কপি, ফরোয়ার্ড বা সেভ করাও আটকায়।';

  @override
  String get chatShotsBlockedHere => 'Kryfo এই চ্যাটে স্ক্রিনশট আটকায়';

  @override
  String get chatShotsMenuNote => 'এই চ্যাটে তাঁদের মেসেজ কপি, ফরোয়ার্ড আর সেভ করা বন্ধ';

  @override
  String get chatShotsKeptOpen => 'এই চ্যাটে তাঁদের ফাইল অন্য অ্যাপে খোলা বন্ধ';

  @override
  String searchKeptMatches(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countStringটি মিল · দেখতে চ্যাটটি খুলুন',
      one: '$countStringটি মিল · দেখতে চ্যাটটি খুলুন',
    );
    return '$_temp0';
  }

  @override
  String get savedKeptInChat => 'স্ক্রিনশট আটকানো একটি চ্যাট থেকে সেভ করা · দেখতে চ্যাটটি খুলুন';

  @override
  String get roomShotsMenuNote => 'এই রুমে অন্যদের মেসেজ কপি, ফরোয়ার্ড আর সেভ করা বন্ধ';

  @override
  String get roomShotsKeptOpen => 'এই রুমে অন্যদের ফাইল অন্য অ্যাপে খোলা বন্ধ';

  @override
  String get chatShotsYouTurnedOn => 'আপনি স্ক্রিনশট আটকানো চালু করেছেন। একে অপরের মেসেজ কপি, ফরোয়ার্ড আর সেভ করাও বন্ধ।';

  @override
  String get chatShotsYouTurnedOff => 'আপনি স্ক্রিনশট আটকানো বন্ধ করেছেন';

  @override
  String get chatNowPostQuantum => 'এই চ্যাটের মেসেজ এখন পোস্ট-কোয়ান্টাম এনক্রিপশন ব্যবহার করে';

  @override
  String chatShotsTheyTurnedOn(String name) {
    return '$name স্ক্রিনশট আটকানো চালু করেছেন। একে অপরের মেসেজ কপি, ফরোয়ার্ড আর সেভ করাও বন্ধ।';
  }

  @override
  String chatShotsTheyTurnedOff(String name) {
    return '$name স্ক্রিনশট আটকানো বন্ধ করেছেন';
  }

  @override
  String get roomShotsBlocked => 'Kryfo এই রুমের প্রতিটি ফোনে এর স্ক্রিনশট আর স্ক্রিন রেকর্ডিং আটকায়, আর একে অপরের মেসেজ কপি, ফরোয়ার্ড বা সেভ করাও আটকায়।';

  @override
  String get roomShotsBlockedDesk => 'এই রুমে একে অপরের মেসেজ কপি, ফরোয়ার্ড আর সেভ করা বন্ধ। Android-এর Kryfo এর স্ক্রিনশট আর স্ক্রিন রেকর্ডিংও আটকায়।';

  @override
  String get roomShotsAlwaysOn => 'রুমে সবসময় চালু, এর প্রতিটি ফোনে';

  @override
  String get roomShotsAlwaysOnDesk => 'রুমে সবসময় চালু, Android-এর Kryfo-তে';

  @override
  String get homeShotsPerChat => 'স্ক্রিনশট আটকানো এখন প্রতিটি চ্যাটের জন্য আলাদা।';

  @override
  String get homeShotsTurnOnForAll => 'আপনার সব চ্যাটের জন্য চালু করবেন?';

  @override
  String get homeShotsTurnOn => 'সবার জন্য চালু করুন';

  @override
  String get homeShotsLeaveOff => 'বন্ধই থাক';

  @override
  String get homeShotsTheySeeIt => 'Kryfo অন্য ফোনেও এগুলো আটকায়, আর একে অপরের মেসেজ কপি, ফরোয়ার্ড আর সেভ করা বন্ধ হয়ে যায়। তাঁরা দেখবেন যে আপনি এটি চালু করেছেন।';

  @override
  String homeShotsTurnedOn(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kryfo এখন $countStringটি চ্যাটে স্ক্রিনশট আটকায়',
      one: 'Kryfo এখন $countStringটি চ্যাটে স্ক্রিনশট আটকায়',
    );
    return '$_temp0';
  }

  @override
  String get voiceDisguisedHere => 'এই চ্যাটে আপনার কণ্ঠ বদলানো থাকে';

  @override
  String get voiceSlideUpToLock => 'লক করতে ওপরে সরান';

  @override
  String get voiceStopRecording => 'রেকর্ডিং থামান';

  @override
  String get voiceDeleteNote => 'ভয়েস নোট ডিলিট করুন';

  @override
  String get voiceDisguised => 'বদলানো';

  @override
  String get voiceYourVoice => 'আপনার কণ্ঠ';

  @override
  String get voiceDisguiseThisNote => 'এই নোটের কণ্ঠ বদলান';

  @override
  String get voiceNotDisguised => 'এই নোটের কণ্ঠ বদলানো যায়নি, তাই এটি পাঠানো হয়নি';

  @override
  String get voiceNoRoom => 'এই ফোনে যথেষ্ট খালি জায়গা নেই। কিছু জায়গা খালি করে আবার চেষ্টা করুন।';

  @override
  String get voiceNoRoomDesk => 'এই কম্পিউটারে যথেষ্ট খালি জায়গা নেই। কিছু জায়গা খালি করে আবার চেষ্টা করুন।';

  @override
  String get voiceNoRoomNotSent => 'এই নোটের কণ্ঠ বদলানোর মতো যথেষ্ট খালি জায়গা ছিল না, তাই এটি পাঠানো হয়নি';

  @override
  String get voiceDisguising => 'কণ্ঠ বদলানো হচ্ছে';

  @override
  String get voiceLockedNotSent => 'আপনার ভয়েস নোট যাওয়ার আগেই Kryfo লক হয়ে গেছে, তাই এটি পাঠানো হয়নি';

  @override
  String get voiceNotSent => 'আপনার ভয়েস নোট পাঠানো হয়নি';

  @override
  String get settingsDisguiseByDefault => 'শুরু থেকেই আমার কণ্ঠ বদলান';

  @override
  String get settingsDisguiseByDefaultHint => 'প্রতিটি চ্যাট তার মেনু থেকে এটি বদলাতে পারে';

  @override
  String get fileInstallerLine => 'এটি একটি অ্যাপ ইনস্টলার। শুধু ভরসার মানুষের কাছ থেকে পাওয়া অ্যাপ ইনস্টল করুন।';

  @override
  String get fileAppInstaller => 'অ্যাপ ইনস্টলার';

  @override
  String get fileSaveToDevice => 'ডিভাইসে সেভ করুন';

  @override
  String get fileOpenHint => 'অন্য অ্যাপে খোলে';

  @override
  String get fileSaved => 'সেভ হয়েছে';

  @override
  String fileSavedIn(String place) {
    return '$place-এ সেভ হয়েছে';
  }

  @override
  String get fileSavedUnchecked => 'সেভ হয়েছে, কিন্তু Kryfo কপিটি যাচাই করতে পারেনি';

  @override
  String get fileNotSaved => 'ফাইল সেভ করা গেল না';

  @override
  String get fileNotSavedNoSpace => 'সেভ হয়নি: সেখানে যথেষ্ট জায়গা নেই';

  @override
  String fileTooBig(String size, String max) {
    return 'এই ফাইলটি $size। ফাইল সর্বোচ্চ $max পর্যন্ত হতে পারে।';
  }

  @override
  String get fileGoesAsItIs => 'এই ফাইলটি হুবহু যেমন আছে তেমনই যায়। Kryfo ছবি, ভিডিও, PDF, Office আর OpenDocument ফাইল, আর অডিও পরিষ্কার করে।';

  @override
  String get fileSomeGoAsTheyAre => 'ছবি, ভিডিও, ডকুমেন্ট আর অডিও পরিষ্কার করা হয়। অন্য ফাইল যেমন আছে তেমনই যায়।';

  @override
  String get voiceStoppedAtLimit => 'ভয়েস নোট 30 মিনিটে থেমে যায়। শুনে নিন, তারপর পাঠান।';

  @override
  String get gettingMessagesHelperBody => 'এর সার্ভার আপনার IP ঠিকানা আর কখন মেসেজ আসে তা দেখে।\nমেসেজে কী বলা আছে তা কখনো নয়। সঙ্গে সঙ্গে আসে, আর হালকা।';

  @override
  String get gettingMessagesHelperUseOnion => 'প্রাইভেটে যান';

  @override
  String get gettingMessagesHelperSetUp => 'সেট করুন';

  @override
  String get gettingMessagesHelperNote => 'এর মধ্যে নকল জাগানো মেশানো থাকে, তাই সহায়ক অ্যাপের সার্ভারের পক্ষে বোঝা কঠিন হয় কখন আসল মেসেজ আসে। আপনার নিজের সহায়ক সার্ভার থাকলে তা আমাদের রিলেকে নিজের ঠিকানা জানায়। লুকানো চ্যাট, প্রথম কয়েকটির পরের রুম, আর মাঝে মাঝে কোনো সাধারণ কন্টাক্ট, মোটামুটি প্রতি পাঁচ মাসে এক মাস, সেই চেক-ইনের অপেক্ষা করে যা Kryfo এখনও প্রতি 15 মিনিটে করে।';

  @override
  String get gettingMessagesHelperOnionOnly => 'প্রাইভেট লাগবে';

  @override
  String get gettingMessagesHelperChecking => 'দেখা হচ্ছে…';

  @override
  String get gettingMessagesHelperRelayNotYet => 'আমাদের রিলে এখনও এটি দেয় না';

  @override
  String get helperSheetNeedTitle => 'আপনার একটি সহায়ক অ্যাপ লাগবে';

  @override
  String get helperSheetNeedLine => 'সহায়ক অ্যাপ আপনার সব অ্যাপের জন্য একটি হালকা কানেকশন রাখে এবং কিছু এলে Kryfo-কে জাগায়। যেকোনো UnifiedPush সহায়ক কাজ করে, শুরুর জন্য ntfy ভালো।';

  @override
  String get helperSheetGetNtfy => 'ntfy নিন';

  @override
  String get helperSheetOtherApps => 'অন্য সহায়ক অ্যাপ';

  @override
  String get helperSheetPickTitle => 'একটি সহায়ক অ্যাপ বেছে নিন';

  @override
  String get helperSheetPickLine => 'Kryfo একে শুধু অ্যাপটি জাগাতে বলে। আপনার মেসেজ কখনো এর মধ্য দিয়ে যায় না।';

  @override
  String helperSheetSetUp(Object name) {
    return '$name সেট হয়েছে';
  }

  @override
  String helperSheetNoAnswer(Object name) {
    return '$name সাড়া দেয়নি। আবার চেষ্টা করুন।';
  }

  @override
  String get homeHelperGoneTitle => 'আপনার সহায়ক অ্যাপ আর নেই';

  @override
  String get homeHelperGoneLine => 'আপনি অন্য উপায় বেছে না নেওয়া পর্যন্ত Kryfo প্রতি 15 মিনিটে চেক-ইন করবে।';

  @override
  String get homeHelperGoneChoose => 'অন্য উপায় বেছে নিন';

  @override
  String get homeHelperRelayTitle => 'রিলে Kryfo-কে জাগানো বন্ধ করেছে';

  @override
  String get gettingMessagesHelperRefused => 'আমাদের রিলে এই মুহূর্তে এই ফোনের কিছু নিবন্ধন নিচ্ছে না। সেই চ্যাটগুলো প্রতি 15 মিনিটের চেক-ইনের সাথে আসে, আর Kryfo চেষ্টা চালিয়ে যায়। অন্য সহায়ক অ্যাপ বা সার্ভার বেছে নিলেও কাজ হতে পারে।';

  @override
  String albumLabel(Object count) {
    return 'অ্যালবাম, $countটি আইটেম';
  }

  @override
  String albumCounter(Object at, Object total) {
    return '$total-এর মধ্যে $at';
  }

  @override
  String albumMore(Object count) {
    return 'আরও $countটি';
  }

  @override
  String get albumOnItsWay => 'পথে আছে';

  @override
  String get albumQuoted => 'অ্যালবাম';

  @override
  String get albumUnsendTitle => 'এই অ্যালবাম ফিরিয়ে নেবেন?';

  @override
  String get mediaSendAddMore => 'আরও যোগ করুন';

  @override
  String get mediaSendRemove => 'সরান';

  @override
  String get mediaSendProtect => 'স্ক্রিনশট থেকে সুরক্ষা দিন';

  @override
  String get mediaSendProtectedOn => 'সুরক্ষিত · স্ক্রিনশট আটকানো';

  @override
  String mediaSendUpTo(Object count) {
    return 'একবারে সর্বোচ্চ $countটি';
  }

  @override
  String get mediaSendVideo => 'ভিডিও পাঠান';

  @override
  String get requestSenderMediaLater => 'আপনাদের দুজনের নিরাপত্তার জন্য, তাঁরা আপনাকে গ্রহণ করার পরে ছবি আর ফাইল খোলে।';

  @override
  String get requestReceiverMediaLater => 'আপনার নিরাপত্তার জন্য, আপনি তাঁদের গ্রহণ করার পরে ছবি আর ফাইল খোলে।';

  @override
  String get groupEndedYou => 'আপনি এই গ্রুপ শেষ করেছেন';

  @override
  String groupEndedBy(Object name) {
    return '$name এই গ্রুপ শেষ করেছেন';
  }

  @override
  String get groupEndedBar => 'এই গ্রুপ শেষ হয়ে গেছে';

  @override
  String get groupInfoEndGroup => 'গ্রুপ শেষ করুন';

  @override
  String get groupInfoEndThisGroup => 'সবার জন্য এই গ্রুপ শেষ করবেন?';

  @override
  String get groupInfoEndGroupLine => 'এটি সবার জন্য ডিলিট হয়ে যাবে: আপডেট করা প্রতিটি সদস্যের ফোন থেকে এর মেসেজ আর মিডিয়া সরিয়ে দেওয়া হবে।';

  @override
  String get groupInfoEndGroupLineDesk => 'এটি সবার জন্য ডিলিট হয়ে যাবে: আপডেট করা প্রতিটি সদস্যের ডিভাইস থেকে এর মেসেজ আর মিডিয়া সরিয়ে দেওয়া হবে।';

  @override
  String get groupInfoDeleteGroup => 'গ্রুপ ডিলিট করুন';

  @override
  String get groupInfoDeleteThisGroup => 'এই গ্রুপ ডিলিট করবেন?';

  @override
  String get groupInfoDeleteGroupLine => 'শেষ হওয়া গ্রুপটি আপনার চ্যাট তালিকা থেকে চলে যাবে।';

  @override
  String get groupEndedOldNotice => 'আমি এই গ্রুপ শেষ করেছি, তাই এখানে আর কেউ পাঠাতে পারবেন না। এটি শেষ হিসেবে দেখতে Kryfo আপডেট করুন।';

  @override
  String get groupInfoEndGroupDetail => 'আপডেট থাকা প্রতিটি সদস্যের ফোন থেকে Kryfo এটি সরিয়ে দেয়।';

  @override
  String get groupInfoEndGroupDetailDesk => 'আপডেট থাকা প্রতিটি সদস্যের ডিভাইস থেকে Kryfo এটি সরিয়ে দেয়।';

  @override
  String get translateAction => 'অনুবাদ করুন';

  @override
  String get translateShowOriginal => 'আসলটি দেখান';

  @override
  String translateBarTo(Object language) {
    return '$language-এ অনুবাদ করুন';
  }

  @override
  String get translateBarMore => 'অনুবাদের বিকল্প';

  @override
  String translateBarNever(Object language) {
    return '$language-এর জন্য কখনো প্রস্তাব করবেন না';
  }

  @override
  String get translateBarHide => 'এই চ্যাটে লুকান';

  @override
  String get translateWorking => 'অনুবাদ হচ্ছে…';

  @override
  String get translateFailed => 'অনুবাদ করা গেল না';

  @override
  String translateNotAvailable(String language) {
    return '$language-এর জন্য অনুবাদ এখনও পাওয়া যায় না';
  }

  @override
  String translateFrom(Object language) {
    return '$language থেকে অনুবাদ করা';
  }

  @override
  String get translateViaEnglish => 'ইংরেজির মাধ্যমে অনুবাদ করা';

  @override
  String get translateLangZh => 'চীনা';

  @override
  String translatePackTitle(Object language) {
    return 'এই ফোনে $language অনুবাদ করুন';
  }

  @override
  String translatePackTitleDesk(Object language) {
    return 'এই কম্পিউটারে $language অনুবাদ করুন';
  }

  @override
  String translatePackLine(Object language, Object size) {
    return 'মেসেজ এই ফোনেই অনুবাদ হয় এবং কখনো বাইরে যায় না। এর জন্য $language ভাষার প্যাক লাগবে, প্রায় $size, Tor দিয়ে একবার ডাউনলোড করা।';
  }

  @override
  String translatePackLineDesk(Object language, Object size) {
    return 'মেসেজ এই কম্পিউটারেই অনুবাদ হয় এবং কখনো বাইরে যায় না। এর জন্য $language ভাষার প্যাক লাগবে, প্রায় $size, Tor দিয়ে একবার ডাউনলোড করা।';
  }

  @override
  String translatePackLineFast(Object language, Object size) {
    return 'মেসেজ এই ফোনেই অনুবাদ হয় এবং কখনো বাইরে যায় না। এর জন্য $language ভাষার প্যাক লাগবে, প্রায় $size, আমাদের সার্ভার থেকে একবার ডাউনলোড করা।';
  }

  @override
  String translatePackLineFastDesk(Object language, Object size) {
    return 'মেসেজ এই কম্পিউটারেই অনুবাদ হয় এবং কখনো বাইরে যায় না। এর জন্য $language ভাষার প্যাক লাগবে, প্রায় $size, আমাদের সার্ভার থেকে একবার ডাউনলোড করা।';
  }

  @override
  String get translatePackNoLib => 'এই ফোনে অনুবাদ কাজ করে না।';

  @override
  String get translatePackNoLibDesk => 'এই কম্পিউটারে অনুবাদ কাজ করে না।';

  @override
  String translateDownload(Object size) {
    return 'ডাউনলোড · প্রায় $size';
  }

  @override
  String get translateDownloadAnyway => 'তবুও এখনই ডাউনলোড করুন';

  @override
  String get translateResume => 'ডাউনলোড আবার শুরু করুন';

  @override
  String translateProgress(Object done, Object total) {
    return '$total-এর মধ্যে $done';
  }

  @override
  String get translateFinishing => 'ফাইল যাচাই হচ্ছে…';

  @override
  String translateInstalled(Object size) {
    return 'এই ফোনে · $size';
  }

  @override
  String translateInstalledDesk(Object size) {
    return 'এই কম্পিউটারে · $size';
  }

  @override
  String get translateNeedsWifi => 'শুধু Wi-Fi চালু আছে, আর এই ফোন Wi-Fi-তে নেই।';

  @override
  String get translateNeedsWifiDesk => 'শুধু Wi-Fi চালু আছে, আর এই কম্পিউটার Wi-Fi-তে নেই।';

  @override
  String get translateFailNoTor => 'Tor এখনও যুক্ত নয়। যুক্ত হলে আবার চেষ্টা করুন।';

  @override
  String get translateFailNetwork => 'ডাউনলোড থেমে গেছে। আবার চেষ্টা করলে যেখানে থেমেছিল সেখান থেকে চলবে।';

  @override
  String get translateFailBadFile => 'একটি ফাইল Kryfo-র প্রত্যাশার সাথে মেলেনি, তাই ফেলে দেওয়া হয়েছে। আবার চেষ্টা করুন।';

  @override
  String get translateFailNoEngine => 'এই ফোনে ভাষার প্যাক ডাউনলোড করা যায় না।';

  @override
  String get translateFailNoEngineDesk => 'এই কম্পিউটারে ভাষার প্যাক ডাউনলোড করা যায় না।';

  @override
  String translatePaused(Object size) {
    return 'থেমে আছে · এখন পর্যন্ত $size';
  }

  @override
  String get translateSettingsTitle => 'অনুবাদ';

  @override
  String get translateSettingsRow => 'মেসেজ অনুবাদ করুন';

  @override
  String get translateSettingsHint => 'এই ফোনেই, কখনো কোনো সার্ভারে নয়';

  @override
  String get translateSettingsHintDesk => 'এই কম্পিউটারেই, কখনো কোনো সার্ভারে নয়';

  @override
  String get translatePacksSection => 'ভাষার প্যাক';

  @override
  String translateNotDownloaded(Object size) {
    return 'ডাউনলোড হয়নি · প্রায় $size';
  }

  @override
  String get translateDownloading => 'Tor দিয়ে ডাউনলোড হচ্ছে';

  @override
  String get translateDownloadingFast => 'ডাউনলোড হচ্ছে...';

  @override
  String get translateLanguagesSection => 'ভাষা';

  @override
  String get translateMyLanguages => 'যে ভাষাগুলো আমি পড়ি';

  @override
  String get translateMyLanguagesHint => 'এই ভাষাগুলোর মেসেজ অনুবাদের জন্য প্রস্তাব করা হয় না।';

  @override
  String get translateInto => 'যে ভাষায় অনুবাদ';

  @override
  String get translateAppLanguage => 'অ্যাপের ভাষা';

  @override
  String get translateBehaviourSection => 'ডাউনলোড আর চ্যাট';

  @override
  String get translateAutoDefault => 'চ্যাট নিজে থেকে অনুবাদ করুন';

  @override
  String get translateAutoDefaultHint => 'যে চ্যাটগুলো আপনি নিজে ঠিক করেননি সেগুলোর জন্য। প্রতিটি চ্যাট এটি চালু বা বন্ধ করতে পারে।';

  @override
  String get translateWifiOnly => 'শুধু Wi-Fi-তে প্যাক ডাউনলোড করুন';

  @override
  String get translatePrivacyTitle => 'যা ব্যক্তিগত থাকে';

  @override
  String get translatePrivacyNote => 'অনুবাদ হয় এই ফোনেই। কোনো মেসেজ কখনো অনুবাদের জন্য কোথাও পাঠানো হয় না। প্যাক ডাউনলোড করলে হোস্ট জানে কোন প্যাক। এটি Tor দিয়ে আসে, তাই হোস্ট জানে না কে চেয়েছে।';

  @override
  String get translatePrivacyNoteDesk => 'অনুবাদ হয় এই কম্পিউটারেই। কোনো মেসেজ কখনো অনুবাদের জন্য কোথাও পাঠানো হয় না। প্যাক ডাউনলোড করলে হোস্ট জানে কোন প্যাক। এটি Tor দিয়ে আসে, তাই হোস্ট জানে না কে চেয়েছে।';

  @override
  String get translatePrivacyNoteFast => 'অনুবাদ হয় এই ফোনেই। কোনো মেসেজ কখনো অনুবাদের জন্য কোথাও পাঠানো হয় না। প্যাক ডাউনলোড করলে হোস্ট জানে কোন প্যাক। দ্রুত মোডে এটি সরাসরি আমাদের সার্ভার থেকে আসে। আমরা দেখি কোন প্যাক, আর কোনো রেকর্ড রাখি না।';

  @override
  String get translatePrivacyNoteFastDesk => 'অনুবাদ হয় এই কম্পিউটারেই। কোনো মেসেজ কখনো অনুবাদের জন্য কোথাও পাঠানো হয় না। প্যাক ডাউনলোড করলে হোস্ট জানে কোন প্যাক। দ্রুত মোডে এটি সরাসরি আমাদের সার্ভার থেকে আসে। আমরা দেখি কোন প্যাক, আর কোনো রেকর্ড রাখি না।';

  @override
  String get translateAutoInChat => 'নিজে থেকে অনুবাদ করুন';

  @override
  String get translateAutoInChatHint => 'অন্য ভাষার মেসেজ অনুবাদ হয়ে দেখায়। আসলটি এক ট্যাপ দূরে।';

  @override
  String get translateAlwaysChat => 'এই চ্যাট সবসময় অনুবাদ করুন';

  @override
  String translateNeverDone(Object language) {
    return '$language-এর মেসেজ যেমন আছে তেমনই থাকবে';
  }

  @override
  String get translateUndo => 'আগের মতো করুন';

  @override
  String get translateNeverSection => 'কখনো প্রস্তাব করা হয় না';

  @override
  String get translateOfferAllAgain => 'আবার সব প্রস্তাব করুন';

  @override
  String get translateOfferAgain => 'আবার প্রস্তাব করুন';

  @override
  String get translateOnHint => 'অন্য ভাষার মেসেজের নিচে প্রস্তাব করা হয়';

  @override
  String get translatePrivacyKept => 'অনুবাদ রাখা হয় তার চ্যাটের সাথে, এই ফোনে এনক্রিপ্ট করা, আর চ্যাটের সাথেই ডিলিট হয়।';

  @override
  String get translatePrivacyKeptDesk => 'অনুবাদ রাখা হয় তার চ্যাটের সাথে, এই কম্পিউটারে এনক্রিপ্ট করা, আর চ্যাটের সাথেই ডিলিট হয়।';

  @override
  String get translateOffDeletes => 'এটি বন্ধ করলে সেভ করা অনুবাদ ডিলিট হয়ে যাবে।';

  @override
  String get bridgesNoneUntilOnion => 'Onion চালু না হওয়া পর্যন্ত কিছু নয়';

  @override
  String get bridgesRelayThisNetworkSees => 'Tor আটকানো থাকলেও দ্রুত মোড পৌঁছাতে পারে, কিন্তু এই নেটওয়ার্ক দেখতে পায় যে আপনি Kryfo-তে যুক্ত হচ্ছেন।';

  @override
  String get settingsLicences => 'লাইসেন্স';

  @override
  String get settingsLicencesValue => 'Kryfo যার ওপর তৈরি';

  @override
  String get licencesKryfoLine => 'Kryfo মুক্ত সফটওয়্যার, GNU General Public License সংস্করণ 3 বা পরবর্তী অনুযায়ী। যে কেউ এর কোড পড়তে, বদলাতে আর শেয়ার করতে পারে।';

  @override
  String get licencesSourceCode => 'সোর্স কোড';

  @override
  String get licencesSignalTitle => 'Signal প্রোটোকল';

  @override
  String licencesSignalLine(String version) {
    return 'Kryfo-তে আছে Signal-এর তৈরি libsignal $version, GNU Affero General Public License সংস্করণ 3 অনুযায়ী। এর সোর্স কোড আছে github.com/signalapp/libsignal-এ এবং প্রতিটি Kryfo রিলিজের পাশে।';
  }

  @override
  String get licencesAgplText => 'GNU AGPL 3.0, পুরো লেখা';

  @override
  String get licencesSignalSource => 'libsignal সোর্স কোড';

  @override
  String get licencesParts => 'ওপেন সোর্স অংশ';

  @override
  String get licencesInSignal => 'Signal লাইব্রেরিতে';

  @override
  String get licencesInApp => 'অ্যাপে';

  @override
  String licencesPartCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countStringটি অংশ',
      one: '$countStringটি অংশ',
    );
    return '$_temp0';
  }

  @override
  String get licencesGplText => 'GNU GPL 3.0, পুরো লেখা';

  @override
  String get licencesInEngine => 'নেটওয়ার্ক ইঞ্জিনে';

  @override
  String get licencesLoadFailed => 'লোড করা গেল না';

  @override
  String get licencesInVoice => 'ভয়েস ট্রান্সক্রিপশনে';

  @override
  String get licencesInTranslation => 'মেসেজ অনুবাদে';

  @override
  String get settingsCopyLinkHint => 'লিংক কপি করুন';

  @override
  String get motionNoRelayYet => 'এখনও কোনো রিলে নেই';

  @override
  String get motionTheRouteIsUp => 'পথ তৈরি হয়ে গেছে';

  @override
  String get motionMessagesGoOnceARelay => 'এই পথ দিয়ে কোনো রিলে সাড়া দিলেই মেসেজ চলে যাবে।';

  @override
  String get motionOffline => 'অফলাইন';

  @override
  String get motionNoNetwork => 'নেটওয়ার্ক নেই';

  @override
  String get motionTorPicksUpAgain => 'নেটওয়ার্ক ছাড়া কিছুই যায় না। নেটওয়ার্ক ফিরলে Tor আবার চালু হয়।';

  @override
  String deliveryModeStateLast(String state, Object last) {
    return '$state · $last';
  }

  @override
  String homeWaitingState(int count, String state) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি অপেক্ষায় · $state',
    );
    return '$_temp0';
  }

  @override
  String get settingsIconAndNotifications => 'আইকন আর নোটিফিকেশন';

  @override
  String iconSettingsValue(String icon) {
    return '$icon, সাধারণ নোটিফিকেশন';
  }

  @override
  String get iconSectionTitle => 'অ্যাপ আইকন';

  @override
  String get iconHint => 'আপনার হোম স্ক্রিন আর অ্যাপ তালিকায় Kryfo-র বদলে এই আইকন আর নাম দেখাবে।';

  @override
  String get iconHintKryfo => 'আপনার হোম স্ক্রিন আর অ্যাপ তালিকার জন্য একটি সাধারণ আইকন আর নাম বেছে নিন।';

  @override
  String get iconWhatChanges => 'এতে কী বদলায়';

  @override
  String iconConfirmTitle(String name) {
    return 'আইকন বদলে $name করবেন?';
  }

  @override
  String iconConfirmLine(String name) {
    return 'Kryfo বন্ধ হয়ে আবার খুলবে। আইকনটি হোম স্ক্রিন থেকে সরে গেলে আপনার অ্যাপের মধ্যে $name খুঁজে আবার বসিয়ে দিন।';
  }

  @override
  String get iconConfirmButton => 'আইকন বদলান';

  @override
  String get iconNoPinLine => 'যে এতে ট্যাপ করবে সে Kryfo দেখবে। একটি অ্যাপ PIN দিন, যাতে তার বদলে PIN প্যাড দেখে।';

  @override
  String get iconSetPin => 'একটি PIN দিন';

  @override
  String iconChanged(String name) {
    return 'আইকন বদলে $name হয়েছে';
  }

  @override
  String iconPreviewLabel(String name) {
    return 'আপনার হোম স্ক্রিনে $name দেখাবে';
  }

  @override
  String iconButtonLabel(String name) {
    return '$name, অ্যাপ আইকন';
  }

  @override
  String get notifShowAll => 'নাম আর মেসেজ';

  @override
  String get notifShowNew => 'শুধু “নতুন মেসেজ”';

  @override
  String get notifShowPlain => 'সাধারণ';

  @override
  String get notifPlainHint => 'নাম নেই, মেসেজ নেই, Kryfo-র রঙ নেই। একটি নিরপেক্ষ আইকন আর এক লাইন।';

  @override
  String get notifPlainLine => 'নতুন কিছু';

  @override
  String get notifPlainChannel => 'সতর্কতা';

  @override
  String get notifHeaderLimit => 'প্রতিটি নোটিফিকেশনের ওপরে তবুও Kryfo লেখা থাকে। Android কোনো অ্যাপকে এটি বদলাতে দেয় না।';

  @override
  String get gettingMessagesWhatShows => 'নোটিফিকেশনে যা দেখায়';

  @override
  String get iconSheetChangesTitle => 'যা বদলায়';

  @override
  String get iconSheetChanges => 'আপনার হোম স্ক্রিন আর অ্যাপ তালিকা, শেয়ার মেনু আর অ্যাপ সুইচারের আইকন আর নাম। সাধারণ বেছে নিলে নোটিফিকেশনে যা দেখায় তাও।';

  @override
  String get iconSheetStaysTitle => 'যা Kryfo-ই থাকে';

  @override
  String get iconSheetStays => 'প্রতিটি নোটিফিকেশনের ওপরের লাইন, আপনার ফোনের সেটিংস আর ব্যাটারির পেজ, অ্যাপ স্টোর, আর কেউ খুললে খোদ Kryfo।';

  @override
  String get iconSheetGlance => 'হোম স্ক্রিনে এক নজরে দেখলে এটি টিকে থাকে। কেউ আপনার ফোনের সেটিংস ঘেঁটে দেখলে এটি Kryfo-কে লুকায় না।';

  @override
  String get iconSheetPrivateSpace => 'আপনার ফোনে অ্যাপ লুকানোর নিজস্ব উপায় থাকতে পারে: প্রাইভেট স্পেস, এর সেটিংসে।';

  @override
  String get iconSheetSecureFolder => 'আপনার ফোনে অ্যাপ লুকানোর নিজস্ব উপায় থাকতে পারে: Secure Folder, এর সেটিংসে।';

  @override
  String get iconSheetXiaomi => 'আপনার ফোনে অ্যাপ লুকানোর নিজস্ব উপায় থাকতে পারে: লুকানো অ্যাপ, এর সেটিংসে।';

  @override
  String get androidIconNotes => 'নোট';

  @override
  String get androidIconWeather => 'আবহাওয়া';

  @override
  String get androidIconTasks => 'কাজ';

  @override
  String get androidIconNews => 'খবর';

  @override
  String get androidServiceTitlePlain => 'চালু';

  @override
  String get lockStateUnlockPlain => 'আনলক';

  @override
  String get iconSheetSaves => 'সাধারণ আইকন চালু থাকলে নতুন ছবি, ভিডিও আর ফাইল সাধারণ নামে আপনার ফোনের চেনা ফোল্ডারে সেভ হয়। আগে যা সেভ হয়েছে তা যেখানে ছিল সেখানেই থাকে।';

  @override
  String get deliveryModeGooglePush => 'Google পুশ';

  @override
  String get deliveryModeGoogle => 'Google';

  @override
  String get notificationsLead => 'নতুন মেসেজ কীভাবে এই ফোনে পৌঁছায়, কেমন শব্দ করে আর কী দেখায়। যখন খুশি বদলাতে পারেন।';

  @override
  String get notificationsLeadDesk => 'নতুন মেসেজ কীভাবে এই কম্পিউটারে পৌঁছায়, কেমন শব্দ করে আর কী দেখায়। যখন খুশি বদলাতে পারেন।';

  @override
  String get notificationsHowTheyReachYou => 'মেসেজ কীভাবে আপনার কাছে পৌঁছায়';

  @override
  String get notificationsRecommended => 'প্রস্তাবিত';

  @override
  String get notificationsGoogleBody => 'Google দেখে কখন আপনার ফোন জেগে ওঠে।\nকে লিখেছে বা কী বলা হয়েছে তা কখনো নয়।\nসঙ্গে সঙ্গে আসে, ব্যাটারির ওপর চাপ কম।';

  @override
  String get notificationsGoogleOnFast => 'দ্রুত মোডে আপনার ফোন জাগানোর সময় আমাদের সার্ভার আপনার IP দেখে, কিন্তু আমরা তা কখনো রাখি না।';

  @override
  String get notificationsGoogleStarting => 'চালু হচ্ছে…';

  @override
  String get notificationsGoogleNoStart => 'Google পুশ চালু হতে পারেনি। কানেকশন দেখে আবার চেষ্টা করুন।';

  @override
  String get notificationsGoogleNote => 'এর মধ্যে নকল জাগানো মেশানো থাকে, তাই Google-এর পক্ষে বোঝা কঠিন হয় কখন আসল মেসেজ আসে। আমাদের রিলে শুধু এমন ঠিকানা রাখে যা সে একসাথে জুড়তে পারে না। পুশ সার্ভিস চলে আমাদের দ্বিতীয় সার্ভারে। দুটো সার্ভার মিলে সেগুলো জুড়তে পারত, আর Google-এর সাহায্যে আপনার Google অ্যাকাউন্টের সাথেও। একটি জব্দ করলে যথেষ্ট নয়, কিন্তু দুটোই আমরা চালাই, তাই আমরা পারতাম। এটি আপনার কাছে গুরুত্বপূর্ণ হলে অন্য উপায় বেছে নিন। লুকানো চ্যাট, প্রথম কয়েকটির পরের রুম, আর মাঝে মাঝে কোনো সাধারণ কন্টাক্ট, মোটামুটি প্রতি পাঁচ মাসে এক মাস, সেই চেক-ইনের অপেক্ষা করে যা Kryfo এখনও প্রতি 15 মিনিটে করে।';

  @override
  String get notificationsGoogleRefused => 'আমাদের রিলে এই মুহূর্তে এই ফোনের কিছু নিবন্ধন নিচ্ছে না। সেই চ্যাটগুলো প্রতি 15 মিনিটের চেক-ইনের সাথে আসে, আর Kryfo চেষ্টা চালিয়ে যায়।';

  @override
  String get notificationsSoundAndVibration => 'শব্দ আর ভাইব্রেশন';

  @override
  String get notificationsSoundHint => 'Android-এর নিজস্ব সেটিংসে ঠিক করা হয়';

  @override
  String get notificationsEachShows => 'প্রতিটি নোটিফিকেশনে যা দেখায়';

  @override
  String get notificationsBatteryTips => 'ব্যাটারির পরামর্শ';

  @override
  String get notificationsBatteryAllowed => 'অনুমতি আছে';

  @override
  String get notificationsBatteryNotYet => 'অনুমতি নেই';

  @override
  String get notificationsMakerSwitch => 'আপনার ফোন নির্মাতার সুইচ';

  @override
  String get onboardingHowYourMessages => 'আপনার মেসেজ কীভাবে *যায়*।';

  @override
  String get onboardingRouteLead => 'সেটিংসে যেকোনো সময় এটি বদলাতে পারবেন।';

  @override
  String get onboardingRoutePrivateCost => 'Tor দিয়ে। একটি মেসেজে কয়েক সেকেন্ড লাগে।';

  @override
  String get onboardingRoutePrivateGain => 'কেউ আপনার IP ঠিকানা জানে না, আমাদের সার্ভারও না।';

  @override
  String get onboardingRouteFastCost => 'আপনি যুক্ত থাকার সময় আমাদের সার্ভার আপনার IP ঠিকানা দেখে।\nআপনার নেটওয়ার্ক দেখতে পায় আপনি Kryfo ব্যবহার করছেন।';

  @override
  String get onboardingRouteFastGain => 'Tor এড়িয়ে যায়: দ্রুত আর ব্যাটারির ওপর চাপ কম।';

  @override
  String get onboardingRouteBlockedLead => 'Kryfo Tor-এই থাকে, দরকার হলে একটি ব্রিজ দিয়ে।\nদরকার হলে দ্রুত মোড সেটিংসে আছে।';

  @override
  String get onboardingRouteBlockedGain => 'নিজেই বাধা পার হওয়ার উপায় খুঁজে নেয়।';

  @override
  String get onboardingDeliveryHeadline => 'মেসেজ কখন *আসে*।';

  @override
  String get onboardingDeliveryLead => 'নোটিফিকেশনে যেকোনো সময় এটি বদলাতে পারবেন।';

  @override
  String get homeGoogleTitle => 'Google পুশ এসে গেছে';

  @override
  String get homeGoogleLine => 'সঙ্গে সঙ্গে আসে, ব্যাটারির ওপর চাপ কম। Google দেখতে পায় কখন আপনার ফোন জাগানো হয়, কে লিখেছে বা কী বলা হয়েছে তা কখনো নয়।';

  @override
  String get homeGoogleUse => 'এটি ব্যবহার করুন';

  @override
  String get homeGoogleOn => 'Google পুশ চালু';

  @override
  String get homeGoogleGoneTitle => 'Google পুশ পাওয়া যাচ্ছে না';

  @override
  String get appNotificationsLink => 'নোটিফিকেশন →';

  @override
  String devGooglePushes(int got, int low) {
    return 'Google পুশ $got · নামানো $low';
  }

  @override
  String get passFieldLabel => 'পাসফ্রেজ';

  @override
  String get padUseLetters => 'অক্ষর ব্যবহার করুন';

  @override
  String get padUseDigits => 'সংখ্যা ব্যবহার করুন';

  @override
  String get passWeak => 'দুর্বল';

  @override
  String get passFair => 'চলনসই';

  @override
  String get passStrong => 'শক্ত';

  @override
  String passStrengthIs(Object level) {
    return 'শক্তি: $level';
  }

  @override
  String get lockKeyBusy => 'ফোনের সিকিউরিটি চিপ ব্যস্ত। একটু পরে আবার চেষ্টা করুন।';

  @override
  String get lockKeyLocked => 'ফোনের নিজের PIN দিয়ে একবার ফোন আনলক করুন, তারপর আবার চেষ্টা করুন।';

  @override
  String get lockKeyWaiting => 'এখনও ফোনের সিকিউরিটি চিপের সাথে যাচাই চলছে';

  @override
  String get lockKeyLost => 'আপনার PIN যাচাই করার চাবি এই ফোন হারিয়ে ফেলেছে, তাই কিছু PIN হয়তো খুলবে না। Kryfo রিসেট করে একটি ব্যাকআপ রিস্টোর করা যায়।';

  @override
  String get lockKeyReset => 'Kryfo রিসেট করুন';

  @override
  String get lockKeyResetTitle => 'Kryfo রিসেট করবেন?';

  @override
  String get lockKeyResetLine => 'এই ফোনে Kryfo-র সবকিছু ডিলিট হয়ে Kryfo বন্ধ হবে। তারপর একটি ব্যাকআপ রিস্টোর করতে পারবেন। লুকানো চ্যাট ফিরে আসে শুধু সেগুলো খোলা থাকার সময় নেওয়া ব্যাকআপ থেকে।';

  @override
  String get lockKeyResetSureTitle => 'এটি আর ফেরানো যাবে না';

  @override
  String get lockKeyResetSureLine => 'এই ফোনে Kryfo-র সব চ্যাট, চাবি আর সেটিংস এখনই চলে যাবে।';

  @override
  String get lockKeyResetSure => 'সবকিছু ডিলিট করুন';

  @override
  String get flowVaultPassLine => 'অন্তত 12 অক্ষর। আপনি যা লেখেন ফোনের কিবোর্ড তা দেখে, তাই এমন কিবোর্ড ব্যবহার করুন যা শব্দ শেখে না বা সিঙ্ক করে না।';

  @override
  String get flowVaultPassLineDesk => 'অন্তত 12 অক্ষর। এমন একটি বেছে নিন যা আর কোথাও ব্যবহার করেন না।';

  @override
  String get flowVaultPassAgain => 'আবার একই পাসফ্রেজ';

  @override
  String get cardTitle => 'নিরাপত্তা আপডেট শেষ করুন';

  @override
  String get cardLine => 'অন্য PIN ব্যবহার করলে এখানে সেগুলো একবার লিখুন।';

  @override
  String get cardType => 'একটি PIN লিখুন';

  @override
  String get cardAnswer => 'হয়েছে। আরেকটি লিখুন, অথবা শেষ হলে হয়েছে-তে ট্যাপ করুন।';

  @override
  String get keyLine => 'আপনার PIN শুধু এই ফোনেই কাজ করে। ফোন কখনো সেগুলো যাচাই করার চাবি হারালে আপনাকে Kryfo রিসেট করে একটি ব্যাকআপ রিস্টোর করতে হবে। লুকানো চ্যাট ফিরে আসে শুধু সেগুলো খোলা থাকার সময় নেওয়া ব্যাকআপ থেকে।';

  @override
  String get keyLineUnlocked => 'আপনার PIN শুধু এই ফোনেই কাজ করে, আর শুধু ফোন আনলক থাকলে। ফোন কখনো সেগুলো যাচাই করার চাবি হারালে আপনাকে Kryfo রিসেট করে একটি ব্যাকআপ রিস্টোর করতে হবে। লুকানো চ্যাট ফিরে আসে শুধু সেগুলো খোলা থাকার সময় নেওয়া ব্যাকআপ থেকে।';

  @override
  String get keyLineScreenLock => 'আপনার ফোনে একটি স্ক্রিন লক দিন, যাতে ফোন লক থাকলেও এই সুরক্ষা কাজ করে।';

  @override
  String get fileServerTryLater => 'ফাইল সার্ভার আপাতত ভর্তি। একটু পরে আবার চেষ্টা করুন।';

  @override
  String fileTooBigUntilUpdate(String size, String max) {
    return 'এই ফাইলটি $size। এই চ্যাটের সবাই Kryfo আপডেট না করা পর্যন্ত এখানে সর্বোচ্চ $max পর্যন্ত ফাইল যায়।';
  }

  @override
  String fileOverUntilUpdate(String max) {
    return 'এই চ্যাটের সবাই Kryfo আপডেট না করা পর্যন্ত এখানে সর্বোচ্চ $max পর্যন্ত ফাইল যায়। এটি তার চেয়ে বড়।';
  }

  @override
  String get fileDayLimit => 'আজ আপনি অনেক বড় ফাইল পাঠিয়েছেন। কাল আবার চেষ্টা করুন।';

  @override
  String get groupShotsBlocksAll => 'এই গ্রুপের প্রতিটি ফোনে স্ক্রিনশট আর স্ক্রিন রেকর্ডিং আটকায়, আর একে অপরের মেসেজ কপি, ফরোয়ার্ড বা সেভ করাও আটকায়।';

  @override
  String get groupShotsBlocksAllDesk => 'এখানে একে অপরের মেসেজ কপি, ফরোয়ার্ড আর সেভ করা বন্ধ করে। Android-এর Kryfo স্ক্রিনশট আর স্ক্রিন রেকর্ডিংও আটকায়।';

  @override
  String get groupShotsStartsWhenAll => 'এখানকার সবাই নিজের ডিভাইসে স্ক্রিনশট আটকাতে না পারা পর্যন্ত অপেক্ষা';

  @override
  String get groupShotsOnForAll => 'এখানকার সবার জন্য চালু';

  @override
  String get groupShotsOnForAllDesk => 'Android-এর Kryfo-তে চালু';

  @override
  String get groupShotsOffAdminOnly => 'বন্ধ। শুধু অ্যাডমিন এটি বদলাতে পারেন';

  @override
  String get groupShotsWaitAdminOnly => 'এখানকার সবাই নিজের ডিভাইসে স্ক্রিনশট আটকাতে না পারা পর্যন্ত অপেক্ষা। শুধু অ্যাডমিন এটি বদলাতে পারেন';

  @override
  String get groupShotsOnAdminOnly => 'এখানকার সবার জন্য চালু। শুধু অ্যাডমিন এটি বদলাতে পারেন';

  @override
  String get groupShotsOnAdminOnlyDesk => 'Android-এর Kryfo-তে চালু। শুধু অ্যাডমিন এটি বদলাতে পারেন';

  @override
  String groupShotsWaitingFor(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString জনের অপেক্ষায়',
      one: '$countString জনের অপেক্ষায়',
    );
    return '$_temp0';
  }

  @override
  String get groupShotsWaitingTitle => 'এখনও আওতায় নেই';

  @override
  String get groupShotsWaitingHint => 'এই লোকদের ডিভাইস স্ক্রিনশট আটকাতে পারলে তবেই স্ক্রিনশট আটকানো সবাইকে আওতায় আনে। গ্রুপ থেকে সরাতে কারও ওপর ট্যাপ করুন।';

  @override
  String get groupShotsNeedsUpdate => 'তাঁর ডিভাইসে এখনও স্ক্রিনশট আটকাতে পারে না, অথবা তারপর থেকে অনলাইনে আসেননি';

  @override
  String get groupShotsBlockedByYou => 'আপনি ব্লক করেছেন';

  @override
  String get groupShotsYouTurnedOnWait => 'আপনি স্ক্রিনশট আটকানো চালু করেছেন। এখানকার সবাই নিজের ডিভাইসে স্ক্রিনশট আটকাতে পারলে তবেই এটি সবাইকে আওতায় আনবে।';

  @override
  String groupShotsTheyTurnedOnWait(String name) {
    return '$name স্ক্রিনশট আটকানো চালু করেছেন। এখানকার সবাই নিজের ডিভাইসে স্ক্রিনশট আটকাতে পারলে তবেই এটি সবাইকে আওতায় আনবে।';
  }

  @override
  String get groupShotsStarted => 'এখানকার সবার জন্য স্ক্রিনশট আটকানো চালু। একে অপরের মেসেজ কপি, ফরোয়ার্ড আর সেভ করাও বন্ধ।';

  @override
  String get groupShotsStartedDesk => 'Android-এর Kryfo-তে স্ক্রিনশট আটকানো চালু। একে অপরের মেসেজ কপি, ফরোয়ার্ড আর সেভ করাও বন্ধ।';

  @override
  String get groupShotsPaused => 'এখানে একজন এখনও নিজের ডিভাইসে স্ক্রিনশট আটকাতে পারেন না। তিনি পারলে এটি আবার সবাইকে আওতায় আনবে।';

  @override
  String get groupShotsCantYet => 'এখনও স্ক্রিনশট আটকাতে পারে না';

  @override
  String get groupShotsAddTitle => 'তবুও যোগ করবেন?';

  @override
  String get groupShotsAddPauses => 'তিনি নিজের ডিভাইসে স্ক্রিনশট আটকাতে না পারা পর্যন্ত স্ক্রিনশট আটকানো এখানকার সবাইকে আওতায় আনবে না।';

  @override
  String get groupShotsLeaveStays => 'স্ক্রিনশট আটকানো যেমন আছে তেমনই থাকবে।';

  @override
  String get groupShotsBlockedHere => 'Kryfo এই গ্রুপে স্ক্রিনশট আটকায়';

  @override
  String get groupShotsBlockedHereDesk => 'এই গ্রুপে কপি, ফরোয়ার্ড আর সেভ করা বন্ধ';

  @override
  String get groupShotsMenuNote => 'এই গ্রুপে অন্যদের মেসেজ কপি, ফরোয়ার্ড আর সেভ করা বন্ধ';

  @override
  String get groupShotsKeptOpen => 'এই গ্রুপে অন্যদের ফাইল অন্য অ্যাপে খোলা বন্ধ';

  @override
  String get groupShotsOldNotice => 'আমি এই গ্রুপে স্ক্রিনশট আটকানো চালু করেছি। আপনার Kryfo এখনও এটি পারে না, তাই দয়া করে আপডেট করুন।';

  @override
  String get captureShotTaken => 'স্ক্রিনশট নেওয়া হয়েছে। আর কাউকে জানানো হয়নি।';

  @override
  String get captureRecording => 'এই স্ক্রিন রেকর্ড করা হচ্ছে। আর কাউকে জানানো হয়নি।';

  @override
  String get settingsDevices => 'ডিভাইস';

  @override
  String get devicesLinkedDevices => 'লিংক করা ডিভাইস';

  @override
  String get devicesThisPhoneOnly => 'শুধু এই ফোন';

  @override
  String get devicesThisPhoneOnlyDesk => 'শুধু এই কম্পিউটার';

  @override
  String get devicesNameSeparator => ', ';

  @override
  String get devicesThisPhone => 'এই ফোন';

  @override
  String get devicesThisPhoneDesk => 'এই কম্পিউটার';

  @override
  String get devicesOnlyThisPhone => 'শুধু এই ফোন ডিভাইস লিংক করতে বা সরাতে পারে';

  @override
  String get devicesOnlyThisPhoneDesk => 'শুধু এই কম্পিউটার ডিভাইস লিংক করতে বা সরাতে পারে';

  @override
  String devicesLinkedOn(Object date) {
    return 'লিংক করা হয়েছে $date';
  }

  @override
  String get devicesUsedToday => 'আজ ব্যবহার হয়েছে';

  @override
  String get devicesUsedThisWeek => 'এই সপ্তাহে ব্যবহার হয়েছে';

  @override
  String get devicesUsedThisMonth => 'এই মাসে ব্যবহার হয়েছে';

  @override
  String get devicesNotUsedYet => 'এখনও ব্যবহার হয়নি';

  @override
  String get devicesUnlinksToday => 'না খুললে আজ আনলিংক হবে';

  @override
  String get devicesUnlinksTomorrow => 'না খুললে কাল আনলিংক হবে';

  @override
  String devicesUnlinksSoon(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String daysString = daysNumberFormat.format(days);

    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'না খুললে $daysString দিন পরে আনলিংক হবে',
    );
    return '$_temp0';
  }

  @override
  String get devicesEmptyTitle => 'আপনার কম্পিউটারে Kryfo';

  @override
  String get devicesEmptyLine => 'সেখানে আপনার মেসেজ পড়তে ও পাঠাতে একটি কম্পিউটার লিংক করুন।';

  @override
  String get devicesContactsSeeNothing => 'আপনার কন্টাক্টদের অ্যাপে আপনার ডিভাইস দেখায় না।';

  @override
  String get devicesUnusedRule => 'যে ডিভাইস আপনি 30 দিন খোলেন না সেটি নিজে থেকে আনলিংক হয় এবং তা থেকে আপনার চ্যাট মুছে ফেলে।';

  @override
  String get devicesFull => 'আপনার সব ডিভাইসের জায়গা ভর্তি। আরেকটি লিংক করতে একটি সরান।';

  @override
  String get devicesLinkADevice => 'একটি ডিভাইস লিংক করুন';

  @override
  String get devicesRemoveAll => 'অন্য সব ডিভাইস সরান';

  @override
  String get devicesRemoveAllTitle => 'অন্য সব ডিভাইস সরাবেন?';

  @override
  String get devicesRemoveAllLine => 'আপনার কন্টাক্টদের অ্যাপে পরিবর্তনটি পৌঁছালে সেগুলো আর নতুন মেসেজ পাবে না এবং আপনার হয়ে পাঠাতে পারবে না। এই ফোনে সবকিছু থাকবে।';

  @override
  String get devicesRemoveAllYes => 'সব সরান';

  @override
  String get devicesRemovedAll => 'এখন শুধু এই ফোন';

  @override
  String devicesRemoveTitle(Object name) {
    return '$name সরাবেন?';
  }

  @override
  String get devicesRemoveLine => 'আপনার কন্টাক্টদের অ্যাপে পরিবর্তনটি পৌঁছালে এটি আর নতুন মেসেজ পাবে না এবং আপনার হয়ে পাঠাতে পারবে না। পরেরবার অনলাইনে এলে এটি নিজে থেকে আপনার চ্যাট মুছে ফেলবে।';

  @override
  String get devicesRemove => 'সরান';

  @override
  String devicesRemoved(Object name) {
    return '$name সরানো হয়েছে';
  }

  @override
  String get devicesRename => 'নাম বদলান';

  @override
  String devicesRenameTitle(Object name) {
    return '$name-এর নাম বদলান';
  }

  @override
  String get devicesRenameLine => 'এই নাম শুধু আপনি দেখেন। আপনার কন্টাক্টরা কখনো দেখেন না।';

  @override
  String get devicesNameComputer => 'কম্পিউটার';

  @override
  String get devicesDeviceCode => 'ডিভাইস কোড';

  @override
  String get devicesDeviceCodeLine => 'একই কোড ডিভাইসটিতেও দেখায়, সেটিংসে।';

  @override
  String get devicesLinkStep1 => 'আপনার কম্পিউটারে Kryfo খুলুন। এটি একটি কোড দেখাবে।';

  @override
  String get devicesLinkStep2 => 'এই ফোন দিয়ে কোডটি স্ক্যান করুন।';

  @override
  String get devicesLinkStep3 => 'দুটো স্ক্রিনেই একই ছয়টি সংখ্যা দেখাচ্ছে কিনা দেখে নিন।';

  @override
  String get devicesHistory => 'ইতিহাস';

  @override
  String get devicesHistoryCopy => 'আমার চ্যাট কপি করুন';

  @override
  String get devicesHistoryCopyHint => 'আপনার মেসেজ, গত 30 দিনের ছবি, ভিডিও আর ভয়েস নোটসহ।';

  @override
  String get devicesHistoryNone => 'শুধু কন্টাক্ট আর গ্রুপ';

  @override
  String get devicesHistoryNoneHint => 'এগুলো কোনো মেসেজ ছাড়াই আসে।';

  @override
  String get devicesSkipMedia => 'ছবি আর ভিডিও বাদ দিন';

  @override
  String get devicesSkipMediaHint => 'শুধু লেখা আসে। দ্রুত, আর ডিভাইসে কম রাখতে হয়।';

  @override
  String get devicesHiddenStay => 'লুকানো চ্যাট আর ছদ্মটি এই ফোনেই থাকে।';

  @override
  String get devicesHiddenStayDesk => 'লুকানো চ্যাট আর ছদ্মটি এই কম্পিউটারেই থাকে।';

  @override
  String get devicesScanCode => 'কোড স্ক্যান করুন';

  @override
  String get devicesLinkReaching => 'ডিভাইসে পৌঁছানো হচ্ছে';

  @override
  String get devicesLinkReachingLine => 'দুটোতেই Kryfo খোলা রাখুন। Tor দিয়ে এতে এক মিনিট লাগতে পারে।';

  @override
  String get devicesLinkCompare => 'সংখ্যাগুলো কি মিলছে?';

  @override
  String get devicesLinkCompareLine => 'নতুন ডিভাইসেও ছয়টি সংখ্যা দেখায়। সেগুলো একই হলেই শুধু লিংক করুন।';

  @override
  String get devicesLinkMatch => 'মিলছে';

  @override
  String get devicesLinkNoMatch => 'মিলছে না';

  @override
  String get devicesLinkLinking => 'লিংক হচ্ছে';

  @override
  String get devicesLinkLinkingLine => 'নতুন ডিভাইস সেট হচ্ছে। দুটোই খোলা রাখুন।';

  @override
  String get devicesLinkDone => 'ডিভাইস লিংক হয়েছে';

  @override
  String get devicesLinkDoneLine => 'এটি লিংক করা ডিভাইসে দেখায়, যেখানে এর নাম বদলাতে বা এটি সরাতে পারবেন।';

  @override
  String get devicesLinkUnreached => 'ডিভাইসে পৌঁছানো গেল না';

  @override
  String get devicesLinkUnreachedLine => 'নতুন ডিভাইসে Kryfo খোলা আছে এবং এর কোড দেখাচ্ছে কিনা দেখে আবার চেষ্টা করুন।';

  @override
  String get devicesLinkStopped => 'কিছুই লিংক হয়নি';

  @override
  String get devicesLinkStoppedLine => 'সংখ্যাগুলো মিলতে হবে। নতুন কোড দিয়ে আবার শুরু করুন।';

  @override
  String get devicesLinkInterruptedLine => 'কিছু একটা লিংকে বাধা দিয়েছে। নতুন কোড দিয়ে আবার শুরু করুন।';

  @override
  String get devicesLinkAlreadyLine => 'এই কম্পিউটার আগে থেকেই লিংক করা। লিংক করা ডিভাইস থেকে এটি সরিয়ে আবার লিংক করুন।';

  @override
  String get scanLinkTitle => 'ডিভাইসের কোড স্ক্যান করুন';

  @override
  String get scanLinkPoint => 'নতুন ডিভাইসের কোডের দিকে ধরুন';

  @override
  String get scanLinkNotOne => 'এটি লিংক কোড নয়';

  @override
  String get onboardingLinkToMyPhone => 'আমার ফোনের সাথে লিংক করুন';

  @override
  String get joinTitle => 'আপনার ফোনের সাথে লিংক করুন';

  @override
  String get joinStep1 => 'আপনার ফোনে Kryfo খুলুন।';

  @override
  String get joinStep2 => 'সেটিংসে যান, তারপর লিংক করা ডিভাইস, তারপর একটি ডিভাইস লিংক করুন।';

  @override
  String get joinStep3 => 'আপনার ফোন দিয়ে এই কোডটি স্ক্যান করুন।';

  @override
  String get joinWaiting => 'আপনার ফোনের অপেক্ষায়';

  @override
  String get joinPreparing => 'আপনার কোড তৈরি হচ্ছে';

  @override
  String get joinPreparingLine => 'Kryfo যুক্ত হচ্ছে। এই কম্পিউটার অনলাইনে এলেই আপনার কোড দেখাবে।';

  @override
  String get joinPreparingSlow => 'Tor যুক্ত হওয়ার সময় প্রথমবার চালু হতে এক-দুই মিনিট লাগতে পারে।';

  @override
  String get homeLinkedChatsComing => 'আপনার চ্যাট এখনও আপনার ফোন থেকে আসছে।';

  @override
  String get joinCodeLife => 'কোডটি দশ মিনিট কাজ করে।';

  @override
  String get joinCompareLine => 'আপনার ফোনেও ছয়টি সংখ্যা দেখায়। সেগুলো একই হলেই শুধু এগিয়ে যান।';

  @override
  String get joinLinking => 'আপনার ফোনের সাথে লিংক হচ্ছে';

  @override
  String get joinLinkingLine => 'এটি শেষ না হওয়া পর্যন্ত আপনার ফোনে Kryfo খোলা রাখুন।';

  @override
  String get joinDone => 'আপনার ফোনের সাথে লিংক হয়েছে';

  @override
  String get joinDoneLine => 'নতুন মেসেজ এই ডিভাইসেও পৌঁছায়। আপনার অ্যাকাউন্টের চাবির নম্বর:';

  @override
  String get joinOpen => 'Kryfo খুলুন';

  @override
  String get joinUnreached => 'আপনার ফোনে পৌঁছানো গেল না';

  @override
  String get joinUnreachedLine => 'আপনার ফোন অনলাইনে আছে এবং Kryfo খোলা আছে কিনা দেখে নতুন একটি কোড দিয়ে চেষ্টা করুন।';

  @override
  String get devicesNewNotice => 'নতুন ডিভাইস লিংক হয়েছে';

  @override
  String devicesNewNoticeLine(Object name, Object date) {
    return '$name আপনার অ্যাকাউন্টের সাথে লিংক হয়েছে $date-এ। দেখতে লিংক করা ডিভাইস খুলুন।';
  }

  @override
  String get devicesNewNoticeMany => 'নতুন ডিভাইস লিংক হয়েছে';

  @override
  String devicesNewNoticeManyLine(Object names) {
    return '$names আপনার অ্যাকাউন্টের সাথে লিংক হয়েছে। দেখতে লিংক করা ডিভাইস খুলুন।';
  }

  @override
  String get devicesNewNoticeOpen => 'খুলুন';

  @override
  String get settingsLinkedToLine => 'আপনার ফোনের সাথে লিংক করা। ব্যাকআপ আর আমন্ত্রণ ফোনেই থাকে।';

  @override
  String get devicesYourPhone => 'আপনার ফোন';

  @override
  String get desktopLockTitle => 'Kryfo লক করা';

  @override
  String get desktopLockBody => 'এই কম্পিউটারের পাসফ্রেজ লিখুন।';

  @override
  String get desktopLockNewTitle => 'এই কম্পিউটারে Kryfo লক করুন';

  @override
  String get desktopLockNewBody => 'প্রতিবার চালু হওয়ার সময় Kryfo এই পাসফ্রেজ চাইবে। এটি এই কম্পিউটারে আপনার মেসেজ, ছবি, ভয়েস নোট, ফাইল, কন্টাক্ট আর চাবি লক করে রাখে।';

  @override
  String get desktopLockHonest => 'কেউ Kryfo-র ফোল্ডার কপি করলে নিজের কম্পিউটারে যত দ্রুত সম্ভব পাসফ্রেজ চেষ্টা করে দেখতে পারে। চার বা তার বেশি এলোমেলো শব্দ টিকে থাকে। ছোট পাসফ্রেজ টেকে না।';

  @override
  String get desktopLockForgot => 'পাসফ্রেজ ছাড়া এখানকার আপনার কোনো মেসেজ, ফাইল বা চাবি খোলা যায় না, এমনকি আমরাও পারি না।';

  @override
  String get desktopLockField => 'পাসফ্রেজ';

  @override
  String get desktopLockRepeat => 'আবার একই পাসফ্রেজ';

  @override
  String get desktopLockSet => 'এই পাসফ্রেজ দিয়ে লক করুন';

  @override
  String get desktopLockOpen => 'Kryfo খুলুন';

  @override
  String desktopLockShort(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'অন্তত $countString অক্ষর';
  }

  @override
  String get desktopLockMismatch => 'দুটো পাসফ্রেজ এক নয়';

  @override
  String get desktopLockWrong => 'এটি পাসফ্রেজ নয়';

  @override
  String get desktopLockFailed => 'Kryfo এখানে তার লক খুলতে পারেনি। আবার চালু করে দেখুন।';

  @override
  String get desktopTrayQuit => 'Kryfo বন্ধ করুন';

  @override
  String get desktopTrayTip => 'Kryfo চলছে এবং মেসেজ পাচ্ছে';

  @override
  String get desktopTrayLockedTip => 'মেসেজ পাওয়া শুরু করতে Kryfo খুলুন';

  @override
  String get desktopTrayStillRunning => 'Kryfo এখনও ট্রেতে চলছে। ট্রে আইকন থেকে বন্ধ করুন।';

  @override
  String get desktopRunSection => 'এই কম্পিউটারে';

  @override
  String get desktopTrayHint => 'উইন্ডো বন্ধ থাকলেও মেসেজ আসতে থাকে।';

  @override
  String get desktopTrayOffLine => 'উইন্ডো বন্ধ করলে Kryfo বন্ধ হয়ে যায়।\nআবার খুললে মেসেজ আসে।';

  @override
  String get desktopTrayNoneLine => 'এই ডেস্কটপে কোনো ট্রে আইকন নেই।\nউইন্ডো বন্ধ করলে Kryfo বন্ধ হয়ে যায়।';

  @override
  String get desktopStartRow => 'আমার কম্পিউটারের সাথে চালু করুন';

  @override
  String get desktopStartHint => 'এই কম্পিউটারে সাইন ইন করলে Kryfo ট্রেতে চালু হয়।';

  @override
  String get desktopStartRefused => 'এই কম্পিউটার Kryfo-কে এর সাথে চালু হতে দেয়নি।\nআপনি নিজে চালু করলে Kryfo খোলে।';

  @override
  String get desktopStartHeldOff => 'Windows-এর স্টার্টআপ অ্যাপে Kryfo বন্ধ করা আছে।\nWindows Settings, Apps, Startup-এ গিয়ে চালু করুন।';

  @override
  String get desktopMicBlocked => 'Windows ডেস্কটপ অ্যাপকে মাইক্রোফোন ব্যবহার করতে দিলে Kryfo রেকর্ড করতে পারবে, Settings, Privacy and security, Microphone-এ।';

  @override
  String get desktopMicNone => 'ভয়েস নোট রেকর্ড করতে একটি মাইক্রোফোন লাগান।';

  @override
  String get desktopNoCamera => 'Kryfo এখনও এই কম্পিউটারে ক্যামেরা ব্যবহার করতে পারে না। বরং লিংক বা কোড ব্যবহার করুন।';

  @override
  String get desktopAlreadyOpen => 'Kryfo এই কম্পিউটারে আগে থেকেই খোলা।';

  @override
  String get desktopFolderNotYours => 'Kryfo-র ফোল্ডারটি এই কম্পিউটারের অন্য একটি অ্যাকাউন্টের, তাই Kryfo এটি খুলবে না।';

  @override
  String get desktopFolderNotPrivate => 'Kryfo তার ফোল্ডার শুধু আপনার জন্য ব্যক্তিগত করতে পারেনি, তাই এটি খুলবে না।';

  @override
  String get desktopLockOtherVersion => 'এই লক Kryfo-র অন্য একটি সংস্করণে তৈরি, যা এটি পড়তে পারে না।';

  @override
  String get desktopNoMemoryFolder => 'চলার সময় Kryfo-র মেমরিতে একটি ব্যক্তিগত ফোল্ডার লাগে, আর এই কম্পিউটার তা দেয় না, তাই এটি খুলবে না।';

  @override
  String get inviteNotYet => 'এই আমন্ত্রণ এখনও বৈধ নয়। আপনার ফোনের সময় দেখে নিন।';

  @override
  String get inviteNotYetDesk => 'এই আমন্ত্রণ এখনও বৈধ নয়। আপনার কম্পিউটারের সময় দেখে নিন।';

  @override
  String get inviteExpired => 'এই আমন্ত্রণের মেয়াদ শেষ। নতুন একটি চান।';

  @override
  String get inviteDamaged => 'এই আমন্ত্রণটি নষ্ট। নতুন একটি চান।';

  @override
  String get helloSent => 'অনুরোধ পাঠানো হয়েছে। তাঁরা অনলাইনে এলে দেখবেন।';

  @override
  String get inviteNeeds06 => 'Kryfo 0.6 বা নতুন লাগবে।';

  @override
  String get helloSentOld => 'অনুরোধ পাঠানো হয়েছে। তাঁরা Kryfo-র পুরোনো সংস্করণ ব্যবহার করলে আগে আপডেট করতে হবে।';

  @override
  String get modesPickHow => 'আপনার মেসেজ কীভাবে যাবে বেছে নিন। যেকোনো সময় বদলাতে পারবেন।';

  @override
  String get modesPrivate => 'প্রাইভেট';

  @override
  String get modesPrivateTag => 'Tor · দরকার হলে ব্রিজ';

  @override
  String get modesPrivateLine => 'কেউ আপনার IP ঠিকানা বা আপনি কে তা জানে না, আমাদের সার্ভারও না। নিজেই বাধা পার হওয়ার উপায় খুঁজে নেয়।';

  @override
  String get modesDefault => 'ডিফল্ট';

  @override
  String get modesFastTag => 'সরাসরি আমাদের সার্ভারে';

  @override
  String get modesFastLine => 'Tor এড়িয়ে যায়, তাই মেসেজ দ্রুত আসে আর ব্যাটারি কম খরচ হয়। আমাদের সার্ভার আপনার IP ঠিকানা দেখে শুধু আপনি যুক্ত থাকার সময়, আর কখনো লগ করে না বা রাখে না। আপনার কন্টাক্টরা কখনো তা দেখেন না। আপনার নেটওয়ার্ক দেখতে পায় যে আপনি Kryfo-তে যুক্ত হচ্ছেন।';

  @override
  String get modesFastConnected => 'দ্রুত · যুক্ত';

  @override
  String get modesFastConnecting => 'দ্রুত · যুক্ত হচ্ছে';

  @override
  String get modesFastDown => 'দ্রুত · আমাদের সার্ভার সাড়া দিচ্ছে না';

  @override
  String get modesBackupReady => 'একটি বিকল্প সবসময় প্রস্তুত থাকে, তাই একটি বন্ধ হয়ে গেলেও আপনি যুক্ত থাকেন।';

  @override
  String get modesDetails => 'বিস্তারিত';

  @override
  String get modesBothLine => 'দুটোই প্রতিটি মেসেজ এন্ড-টু-এন্ড এনক্রিপ্ট করে রাখে। শুধু বদলায় কে আপনার IP ঠিকানা দেখতে পায়।';

  @override
  String get modesConnectionBridges => 'কানেকশন আর ব্রিজ';

  @override
  String get modesWhatServersSee => 'আমাদের সার্ভার যা দেখতে পায়';

  @override
  String get serversTitle => 'দ্রুত সার্ভার';

  @override
  String get serversLine => 'প্রতিটি মেসেজ একসাথে দুটো সার্ভারেই যায়। যেটি আগে সাড়া দেয় সেটি বহন করে, আর একটি থেমে গেলে অন্যটি দায়িত্ব নেয়।';

  @override
  String get serversOne => 'সার্ভার 1';

  @override
  String get serversTwo => 'সার্ভার 2 · দ্বিতীয় প্রদানকারী';

  @override
  String get serversConnected => 'যুক্ত';

  @override
  String get serversConnecting => 'যুক্ত হচ্ছে';

  @override
  String get serversNotAnswering => 'সাড়া দিচ্ছে না';

  @override
  String serversMs(int ms) {
    return '$ms ms';
  }

  @override
  String get serversQuicker => 'দ্রুততর';

  @override
  String get serversBackups => 'পাবলিক রিলে';

  @override
  String get serversBackupsLine => 'সার্ভার 1 বন্ধ থাকলে ব্যবহার হয়, আর শুধু Tor দিয়ে, তাই এগুলো কখনো আপনার IP ঠিকানা দেখে না।';

  @override
  String get serversStandingBy => 'প্রস্তুত আছে';

  @override
  String get serversInUse => 'ব্যবহার হচ্ছে';

  @override
  String get homeMergedTitle => 'রিলে আর দ্রুত এখন একটাই';

  @override
  String get homeMergedLine => 'আপনি দ্রুত মোডে আছেন। একটি বিকল্প সার্ভার সবসময় প্রস্তুত থাকে, তাই একটি বন্ধ হয়ে গেলেও আপনি যুক্ত থাকেন। আমাদের সার্ভার আপনার IP ঠিকানা দেখে, আপনি কী বলেন তা কখনো নয়।';

  @override
  String get homeMergedGotIt => 'বুঝেছি';

  @override
  String get homeMergedUsePrivate => 'বরং প্রাইভেট ব্যবহার করুন';

  @override
  String get homeOursDownTitle => 'আমাদের সার্ভার সাড়া দিচ্ছে না';

  @override
  String get homeOursDownLine => 'কয়েক মিনিট পরে, Tor পৌঁছালে, মেসেজ পাবলিক রিলে দিয়েও যায়, আর আমাদের কোনো সার্ভার সাড়া দিলেই আবার সেখান দিয়ে।';

  @override
  String get homeUsePrivate => 'প্রাইভেট ব্যবহার করুন';

  @override
  String get homeSwitchedToPrivate => 'প্রাইভেটে বদলানো হয়েছে';

  @override
  String get homeUseFast => 'দ্রুত ব্যবহার করুন';

  @override
  String get homeSwitchedToFastRoute => 'দ্রুততে বদলানো হয়েছে';

  @override
  String get bridgesBridgeFirstFastSeen => 'Kryfo-কে এমন একটি ব্রিজ খুঁজতে দিন যা পৌঁছাতে পারে। দ্রুত মোডও কাজ করে, কিন্তু এই নেটওয়ার্ক দেখতে পায় যে আপনি Kryfo-তে যুক্ত হচ্ছেন।';

  @override
  String get appServersNotAnswering => 'সার্ভার সাড়া দিচ্ছে না';

  @override
  String get settingsPrivateTor => 'প্রাইভেট · Tor';

  @override
  String get seenOurServers => 'আমাদের সার্ভার';

  @override
  String get seenOurServersCould => 'আমাদের সার্ভার পারত';

  @override
  String get seenIpWhy => 'প্রাইভেট মোডে সবকিছু Tor দিয়ে বের হয় আর আমাদের সার্ভার দেখে একটি এক্সিট নোড, কখনো আপনাকে নয়। দ্রুত মোডে কানেকশন সরাসরি আমাদের দুটো সার্ভারে যায়: আপনি যুক্ত থাকার সময় তারা আপনার IP ঠিকানা দেখে এবং এর কোনো রেকর্ড রাখে না। প্রথমটি বন্ধ থাকলে দ্রুত মোড পাবলিক রিলেও ব্যবহার করে, শুধু Tor দিয়ে।';

  @override
  String get chatAlbumItDisappearsWithNo => 'এটি সবার জন্য ডিলিট হয়ে যাবে।';

  @override
  String get groupChatAlbumItDisappearsWithNo => 'এটি সবার জন্য ডিলিট হয়ে যাবে।';

  @override
  String get homeInviteSomeone => 'বন্ধুকে Kryfo-তে আমন্ত্রণ জানান';

  @override
  String get onboardingInviteHeadline => 'এবার, *কাউকে আমন্ত্রণ জানান*।';

  @override
  String get onboardingInviteLead => 'যেকোনো মেসেঞ্জারে একটি লিংক পাঠান।\nএটি Kryfo খোলে, অথবা কোথায় পাওয়া যায় দেখায়।';

  @override
  String get onboardingInviteSomeone => 'কাউকে আমন্ত্রণ জানান →';

  @override
  String get onboardingInviteGettingReady => 'আপনার লিংক তৈরি হচ্ছে…';

  @override
  String inviteShareText(Object myId, Object link, Object download) {
    return 'Kryfo-তে আমাকে যোগ করুন। সেখানে আমার নাম $myId\n\nআমাকে যোগ করতে ট্যাপ করুন:\n$link\n\nএখনও Kryfo নেই? এখান থেকে নিন:\n$download\n\nKryfo একটি ব্যক্তিগত মেসেঞ্জার। ফোন নম্বর নেই, ইমেল নেই।';
  }

  @override
  String get inviteNotReady => 'আপনার লিংক প্রায় তৈরি। একটু পরে আবার চেষ্টা করুন।';

  @override
  String get photoCropTitle => 'সরান ও মাপ বদলান';

  @override
  String get photoCropUse => 'ছবিটি ব্যবহার করুন';

  @override
  String get photoCropLabel => 'বৃত্তের মধ্যে আপনার ছবি। জুম করতে দুই আঙুলে টানুন, সরাতে টেনে আনুন';

  @override
  String get photoCouldNotUse => 'অন্য একটি ছবি দেখুন। এটি পড়া যায়নি।';

  @override
  String get photoTake => 'ছবি তুলুন';

  @override
  String get photoChoose => 'গ্যালারি থেকে বেছে নিন';

  @override
  String get photoPickFace => 'একটি মুখ বেছে নিন';

  @override
  String get photoView => 'ছবি দেখুন';

  @override
  String get photoRemove => 'ছবি সরান';

  @override
  String get photoYourPhoto => 'আপনার ছবি';

  @override
  String get photoYourPhotoLine => 'শুধু আপনার কন্টাক্টরা এটি দেখেন, এন্ড-টু-এন্ড এনক্রিপ্ট করা।';

  @override
  String get photoSetTheirs => 'একটি ছবি দিন';

  @override
  String get photoChangeTheirs => 'ছবি বদলান';

  @override
  String get photoOnlyHere => 'শুধু এই ফোনে';

  @override
  String get photoOnlyHereDesk => 'শুধু এই কম্পিউটারে';

  @override
  String photoForThem(Object name) {
    return '$name-এর জন্য একটি ছবি';
  }

  @override
  String get photoOnlyHereLine => 'শুধু আপনি এটি দেখেন। এটি এই ফোনেই থাকে।';

  @override
  String get photoOnlyHereLineDesk => 'শুধু আপনি এটি দেখেন। এটি এই কম্পিউটারেই থাকে।';

  @override
  String photoOf(Object name) {
    return '$name-এর ছবি';
  }

  @override
  String get groupPhotoTitle => 'গ্রুপের ছবি';

  @override
  String get groupPhotoLine => 'গ্রুপের সবাই এটি দেখেন, এন্ড-টু-এন্ড এনক্রিপ্ট করা।';

  @override
  String get historyChatStaysShots => 'এই চ্যাটে স্ক্রিনশট আটকানো আছে বলে এটি আপনার ফোনেই থাকে।';

  @override
  String chatDeviceOlderKryfo(String name) {
    return '$name Kryfo-র পুরোনো সংস্করণ ব্যবহার করছেন। তিনি আপডেট না করা পর্যন্ত আপনার ফোন থেকে উত্তর দিন।';
  }

  @override
  String chatDeviceNotYet(String name) {
    return '$name এখনও এই কম্পিউটার থেকে মেসেজ পেতে পারেন না। আপনার ফোন থেকে উত্তর দিন।';
  }

  @override
  String chatDeviceWaitingForApp(String name) {
    return '$name-এর অ্যাপ এই কম্পিউটারকে দেখার অপেক্ষায়। আপাতত আপনার ফোন থেকে উত্তর দিন।';
  }

  @override
  String chatDeviceQuietAWhile(String name) {
    return '$name অনেকদিন লেখেননি। আপাতত আপনার ফোন থেকে উত্তর দিন।';
  }

  @override
  String get linkedClearHereOnly => 'এখানকার প্রতিটি মেসেজ শুধু এই কম্পিউটার থেকে মুছে ফেলা হবে। আপনার ফোনে সেগুলো থাকবে।';

  @override
  String get linkedDeleteHereOnly => 'প্রতিটি মেসেজ আর কন্টাক্ট শুধু এই কম্পিউটার থেকে চলে যাবে। আপনার ফোনে চ্যাটটি থাকবে।';

  @override
  String get linkedBlockHereOnly => 'তাঁর মেসেজ এই কম্পিউটারে আসা বন্ধ হবে। তাঁকে জানানো হয় না। সেখানেও বন্ধ করতে আপনার ফোনে তাঁকে ব্লক করুন।';

  @override
  String get historyCopyTitle => 'চ্যাটের ইতিহাস';

  @override
  String get historyCopyMaking => 'আপনার চ্যাট তৈরি করা হচ্ছে';

  @override
  String get historyCopyMakingLine => 'আপনার ফোন কপি করার জিনিস জোগাড় করছে। একটু পরেই শুরু হবে।';

  @override
  String get historyCopyGoing => 'আপনার চ্যাট কপি হচ্ছে';

  @override
  String get historyCopyGoingLine => 'শেষ না হওয়া পর্যন্ত দুটো ডিভাইসই অনলাইনে রাখুন।';

  @override
  String historyCopySize(Object size) {
    return 'মোট $size';
  }

  @override
  String get historyCopyWaiting => 'অন্য ডিভাইসের অপেক্ষায়';

  @override
  String get historyCopyWaitingLine => 'দুটো ডিভাইস অনলাইনে থাকলে কপি নিজে থেকেই চলবে।';

  @override
  String get historyCopyPaused => 'কপি একটু বিরতি নিচ্ছে';

  @override
  String get historyCopyPausedLine => 'এক মিনিটে আবার চলবে।';

  @override
  String get historyCopyWhole => 'প্রতিটি মেসেজ আর ফাইল এসে গেছে';

  @override
  String get historyCopyWholeLine => 'কিছুই বাদ পড়েনি।';

  @override
  String get historyCopyRows => 'আপনার কন্টাক্ট আর গ্রুপ এসে গেছে';

  @override
  String get historyCopyRowsLine => 'এগুলো কোনো মেসেজ ছাড়াই এসেছে। এখন থেকে নতুন মেসেজ ডিভাইসে দেখাবে।';

  @override
  String get historyCopyGaps => 'আপনার বেশিরভাগ চ্যাট এসে গেছে';

  @override
  String get historyCopyGapsLine => 'এই চ্যাটগুলোতে আপনার ফোনের চেয়ে নতুন ডিভাইসে কম আছে।';

  @override
  String historyCopyGapMessages(Object got, Object want) {
    return 'মেসেজ: $want-এর মধ্যে $got';
  }

  @override
  String historyCopyGapFiles(Object got, Object want) {
    return 'ফাইল: $want-এর মধ্যে $got';
  }

  @override
  String historyCopyLeft(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countStringটি আইটেম আপনার ফোনে থেকে গেছে',
      one: '$countStringটি আইটেম আপনার ফোনে থেকে গেছে',
    );
    return '$_temp0';
  }

  @override
  String get historyCopyLeftWhy => 'কপি করার জন্য খুব বড় বা পড়া যায় না।';

  @override
  String historyCopyLeftChats(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countStringটি চ্যাট আপনার ফোনে থেকে গেছে',
      one: '$countStringটি চ্যাট আপনার ফোনে থেকে গেছে',
    );
    return '$_temp0';
  }

  @override
  String get historyCopyEnded => 'কপি থেমে গেছে';

  @override
  String get historyCopyEndedLine => 'আর কিছু আসবে না। নতুন কপির জন্য ডিভাইসটি আবার লিংক করুন।';

  @override
  String get historyCopyFailed => 'কপি শেষ হতে পারেনি';

  @override
  String get historyCopyFailedLine => 'নতুন কপির জন্য ডিভাইসটি আবার লিংক করুন।';

  @override
  String get historyCopyStays => 'আপনার ফোনে থেকে গেছে';

  @override
  String get historyCopySee => 'কপিটি দেখুন';

  @override
  String a11yPinDigits(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countStringটি সংখ্যা',
      one: '$countStringটি সংখ্যা',
      zero: 'কোনো সংখ্যা নেই',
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
      other: '$countStringটি অক্ষর',
      one: '$countStringটি অক্ষর',
      zero: 'কোনো অক্ষর নেই',
    );
    return '$_temp0';
  }

  @override
  String get a11yBackupProgress => 'ব্যাকআপের অগ্রগতি';

  @override
  String get a11yRestoreProgress => 'রিস্টোরের অগ্রগতি';

  @override
  String get a11yExportProgress => 'এক্সপোর্টের অগ্রগতি';

  @override
  String get a11yLockFileProgress => 'লক করার অগ্রগতি';

  @override
  String get a11yCleanProgress => 'পরিষ্কার করার অগ্রগতি';

  @override
  String get a11yMessageActions => 'মেসেজের কাজ';

  @override
  String get a11yRecordVoiceNote => 'ভয়েস নোট রেকর্ড করুন';

  @override
  String get a11yRecording => 'রেকর্ড হচ্ছে';

  @override
  String a11yPhotoOn(String date) {
    return 'ছবি, $date';
  }

  @override
  String a11yPhotoFrom(String name, String date) {
    return '$name-এর ছবি, $date';
  }

  @override
  String a11yVideoOn(String date) {
    return 'ভিডিও, $date';
  }

  @override
  String a11yVideoFrom(String name, String date) {
    return '$name-এর ভিডিও, $date';
  }

  @override
  String a11yNewMessages(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countStringটি নতুন মেসেজ',
      one: '$countStringটি নতুন মেসেজ',
    );
    return '$_temp0';
  }

  @override
  String get wideSelectChat => 'একটি চ্যাট বেছে নিন';

  @override
  String get wideSelectChatLine => 'লেখা শুরু করতে তালিকা থেকে একটি চ্যাট বেছে নিন।';

  @override
  String get wideListWidth => 'চ্যাট তালিকার প্রস্থ';

  @override
  String transferDoneOf(String done, String total) {
    return '$total-এর মধ্যে $done';
  }

  @override
  String transferDoneLeft(String done, String left) {
    return '$done · $left';
  }

  @override
  String get transferLeftSoon => 'এক মিনিটেরও কম বাকি';

  @override
  String transferLeftMinutes(String n) {
    return 'প্রায় $n মিনিট বাকি';
  }

  @override
  String transferLeftHours(String n) {
    return 'প্রায় $n ঘণ্টা বাকি';
  }

  @override
  String transferSending(String detail) {
    return 'পাঠানো হচ্ছে · $detail';
  }

  @override
  String transferReceiving(String detail) {
    return 'আসছে · $detail';
  }

  @override
  String transferBoth(String detail) {
    return 'পাঠানো ও আসা চলছে · $detail';
  }

  @override
  String get transferPause => 'থামান';

  @override
  String get transferPauseDownload => 'ডাউনলোড থামান';

  @override
  String get transferDownload => 'ডাউনলোড';

  @override
  String get transferResume => 'আবার শুরু করুন';

  @override
  String get transferOnWifi => 'Wi-Fi-তে ডাউনলোড হবে';

  @override
  String transferPausedAt(String detail) {
    return 'থেমে আছে · $detail';
  }

  @override
  String transferWaitsWifiAt(String detail) {
    return 'Wi-Fi-এর অপেক্ষায় · $detail';
  }

  @override
  String get transferTapToDownload => 'আনতে ট্যাপ করুন';

  @override
  String transferSizeLine(String size, String state) {
    return '$size · $state';
  }

  @override
  String get transferNoteTitle => 'ফাইল আদান-প্রদান';

  @override
  String get transferChannel => 'ফাইল আদান-প্রদান';

  @override
  String get transferChannelLine => 'ফাইল পাঠানো বা ডাউনলোডের সময় দেখায়। কখনো কোনো চ্যাট বা ফাইলের নাম বলে না।';

  @override
  String get autoGetTitle => 'নিজে থেকে ডাউনলোড';

  @override
  String get autoGetLine => 'এখানে যেমন ঠিক করবেন সেভাবে ফাইল ট্যাপ ছাড়াই আসবে। যেটি অপেক্ষায় থাকে সেটি আপনার জন্য ফাইল সার্ভারে থাকে, সর্বোচ্চ এক সপ্তাহ।';

  @override
  String get autoGetPhotos => 'ছবি';

  @override
  String get autoGetVideos => 'ভিডিও';

  @override
  String get autoGetFiles => 'ফাইল';

  @override
  String get autoGetAlways => 'Wi-Fi আর মোবাইল ডেটায়';

  @override
  String get autoGetWifi => 'শুধু Wi-Fi-তে';

  @override
  String get autoGetNever => 'কখনো না, আমি ট্যাপ করে ডাউনলোড করি';

  @override
  String get autoGetVoice => 'ভয়েস নোট সবসময় ডাউনলোড হয়।';

  @override
  String get settingsFiles => 'ফাইল';

  @override
  String get desktopLockAccountBody => 'Kryfo এই কম্পিউটারে যা রাখে সবই এনক্রিপ্ট করা। এটি আপনার কম্পিউটার অ্যাকাউন্ট দিয়ে খোলে।';

  @override
  String get desktopLockAddPassphrase => 'একটি পাসফ্রেজ যোগ করুন';

  @override
  String get desktopLockWithoutPassphrase => 'এটি ছাড়া, আপনার কম্পিউটার অ্যাকাউন্ট ব্যবহারকারী যে কেউ Kryfo খুলতে পারে।';

  @override
  String get desktopLockKeyringRefused => 'Kryfo এই কম্পিউটারের কীরিংয়ে তার চাবি রাখতে পারেনি। বরং একটি পাসফ্রেজ যোগ করুন।';

  @override
  String get desktopKeyMissing => 'এই কম্পিউটার অ্যাকাউন্টে Kryfo-র ডেটার চাবি নেই। একটি Kryfo ব্যাকআপ সবকিছু ফিরিয়ে আনে। Kryfo-র ফোল্ডার সরিয়ে থাকলে, যে কম্পিউটার অ্যাকাউন্ট থেকে এসেছে সেখানে একটি পাসফ্রেজ যোগ করে আবার কপি করুন।';

  @override
  String get desktopKeyUnreachable => 'Kryfo এই মুহূর্তে এই কম্পিউটারে তার চাবিতে পৌঁছাতে পারছে না। কম্পিউটার চাইলে আপনার কীরিং আনলক করুন, তারপর আবার চেষ্টা করুন।';

  @override
  String get desktopPassRow => 'এই কম্পিউটারের পাসফ্রেজ';

  @override
  String get desktopPassWindowsAccount => 'আপনার Windows অ্যাকাউন্ট দিয়ে লক করা';

  @override
  String get desktopPassKeyring => 'আপনার কীরিং দিয়ে লক করা';

  @override
  String get desktopPassOffBody => 'Kryfo আপনার কম্পিউটার অ্যাকাউন্ট দিয়ে খোলে।';

  @override
  String get desktopPassOnBody => 'প্রতিবার চালু হওয়ার সময় Kryfo এই পাসফ্রেজ চায়।';

  @override
  String get desktopPassChange => 'পাসফ্রেজ বদলান';

  @override
  String get desktopPassRemove => 'পাসফ্রেজ সরান';

  @override
  String get desktopPassCurrent => 'বর্তমান পাসফ্রেজ';

  @override
  String get desktopPassNew => 'নতুন পাসফ্রেজ';

  @override
  String get desktopPassStays => 'এই কম্পিউটারে Kryfo-র ব্যবহারযোগ্য কোনো কীরিং নেই, তাই পাসফ্রেজ থাকছে।';

  @override
  String get desktopPassAdded => 'পাসফ্রেজ যোগ হয়েছে';

  @override
  String get desktopPassRemoved => 'পাসফ্রেজ সরানো হয়েছে';

  @override
  String get desktopPassChanged => 'পাসফ্রেজ বদলেছে';

  @override
  String get desktopPassRemoveBody => 'সরাতে আপনার পাসফ্রেজ লিখুন। তারপর Kryfo আপনার কম্পিউটার অ্যাকাউন্ট দিয়ে খুলবে।';

  @override
  String get desktopKeyUnreachableWindows => 'Kryfo এই মুহূর্তে এই কম্পিউটারের সিকিউরিটি চিপে তার চাবিতে পৌঁছাতে পারছে না। একটু পরে আবার চেষ্টা করুন।';

  @override
  String get desktopLockAccountRefused => 'Kryfo আপনার Windows অ্যাকাউন্টে তার চাবি রাখতে পারেনি। বরং একটি পাসফ্রেজ যোগ করুন।';

  @override
  String get desktopPassStaysWindows => 'Kryfo আপনার Windows অ্যাকাউন্টে তার চাবি রাখতে পারেনি, তাই পাসফ্রেজ থাকছে।';

  @override
  String get desktopBackupCardTitle => 'মাঝে মাঝে একটি ব্যাকআপ নিন';

  @override
  String get desktopBackupCardLine => 'কিছু হলে, একটি ব্যাকআপ সবকিছু ফিরিয়ে আনে।';

  @override
  String get desktopBackupHint => 'এই কম্পিউটার কখনো রিসেট হলে সবকিছু ফিরিয়ে আনে।';

  @override
  String chatHealRestored(Object name) {
    return '$name আবার Kryfo সেট করেছেন';
  }

  @override
  String chatHealNewSession(Object name) {
    return '$name-এর ডিভাইস একটি নতুন নিরাপদ সেশন শুরু করেছে';
  }

  @override
  String chatHealHeldLine(Object name) {
    return 'আপনি আগে $name-কে যাচাই করেছিলেন। নম্বর মিলিয়ে না দেখা বা চ্যাট চালিয়ে না যাওয়া পর্যন্ত কিছুই পাঠানো হবে না। তাঁর মেসেজ এখনও আসবে।';
  }

  @override
  String get chatKeepChatting => 'চ্যাট চালিয়ে যান';

  @override
  String chatNeedsUpdateToChat(Object name) {
    return 'চ্যাট চালিয়ে যেতে $name-কে Kryfo আপডেট করতে হবে';
  }

  @override
  String get restoreOlderTitle => 'কিছু চ্যাট থেমে থাকবে';

  @override
  String restoreOlderOne(Object name) {
    return '$name Kryfo-র পুরোনো সংস্করণ ব্যবহার করছেন। তিনি আপডেট না করা পর্যন্ত তাঁর সাথে আপনার চ্যাট থেমে থাকবে।';
  }

  @override
  String restoreOlderTwo(Object first, Object second) {
    return '$first আর $second Kryfo-র পুরোনো সংস্করণ ব্যবহার করছেন। তাঁরা আপডেট না করা পর্যন্ত তাঁদের সাথে আপনার চ্যাট থেমে থাকবে।';
  }

  @override
  String restoreOlderMany(Object first, Object second, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'আরও $count জন',
      one: 'আরও $count জন',
    );
    return '$first, $second আর $_temp0 Kryfo-র পুরোনো সংস্করণ ব্যবহার করছেন। তাঁরা আপডেট না করা পর্যন্ত তাঁদের সাথে আপনার চ্যাট থেমে থাকবে।';
  }

  @override
  String settingsVersionAlpha(String version) {
    return '$version · আলফা';
  }

  @override
  String get settingsDeskInTray => 'ট্রেতে চলছে';

  @override
  String get settingsDeskWhileOpen => 'Kryfo খোলা থাকার সময়';

  @override
  String get onboardingDeskRunTitle => 'Kryfo *চলতে থাকে*।';

  @override
  String get onboardingDeskRunLead => 'উইন্ডো বন্ধ করলে Kryfo ট্রেতে অপেক্ষা করে।\nমেসেজ আসতে থাকে।\nদুটোই সেটিংস, নোটিফিকেশনে বদলাতে পারবেন।';

  @override
  String get savedLongPressAnyMessageDesk => 'যেকোনো মেসেজে রাইট-ক্লিক করে সেভ বেছে নিলে এখানে থাকবে।';

  @override
  String get chatFailedTapToRetryDesk => 'ব্যর্থ · আবার চেষ্টা করতে ক্লিক করুন';

  @override
  String get groupChatTapToRetryDesk => '! আবার চেষ্টা করতে ক্লিক করুন';

  @override
  String get chatDropHereToSend => 'পাঠাতে এখানে ছেড়ে দিন';

  @override
  String get chatDropHereToAdd => 'যোগ করতে এখানে ছেড়ে দিন';

  @override
  String trayRemove(String name) {
    return '$name সরান';
  }

  @override
  String trayReadyToSend(Object count) {
    return 'পাঠানোর জন্য প্রস্তুত: $count';
  }

  @override
  String get trayPastedPicture => 'পেস্ট করা ছবি';

  @override
  String get voiceSeeTranscription => 'লিখিত রূপ দেখুন';

  @override
  String get voiceTranscribing => 'লেখায় রূপান্তর হচ্ছে…';

  @override
  String get voiceHideTranscription => 'লুকান';

  @override
  String get voiceShowOriginalOnly => 'শুধু আসলটি দেখান';

  @override
  String get voiceCouldNotTranscribe => 'কথাগুলো বোঝা গেল না';

  @override
  String get voiceNoSpeech => 'এই মেসেজে কোনো কথা নেই';

  @override
  String get voiceTxNoMemory => 'এখন যথেষ্ট খালি মেমরি নেই';

  @override
  String get voiceTranscriptLabel => 'লিখিত রূপ';

  @override
  String get voiceSettingsTitle => 'ভয়েস ট্রান্সক্রিপশন';

  @override
  String get voiceOnRow => 'ভয়েস মেসেজ লেখায় রূপান্তর করুন';

  @override
  String get voiceOnHint => 'প্রতিটি ভয়েস মেসেজের নিচে প্রস্তাব করা হয়';

  @override
  String get voiceOffDeletes => 'এটি বন্ধ করলে সেভ করা লিখিত রূপ ডিলিট হয়ে যাবে।';

  @override
  String get voiceModelTitle => 'কথা চেনার মডেল';

  @override
  String voiceModelLine(Object size) {
    return 'সব ভাষার জন্য একবারের ডাউনলোড, প্রায় $size।';
  }

  @override
  String get voiceModelPrivacy => 'Tor দিয়ে ডাউনলোড করা এবং এই ফোনে রাখা। আপনার ভয়েস মেসেজ কখনো বাইরে যায় না।';

  @override
  String get voiceModelPrivacyDesk => 'Tor দিয়ে ডাউনলোড করা এবং এই কম্পিউটারে রাখা। আপনার ভয়েস মেসেজ কখনো বাইরে যায় না।';

  @override
  String get voiceModelFailNoTor => 'Tor এখনও যুক্ত নয়। মডেলটি শুধু Tor দিয়েই ডাউনলোড হয়, তাই যুক্ত হলে আবার চেষ্টা করুন।';

  @override
  String get voiceModelRemoveTitle => 'কথা চেনার মডেল সরাবেন?';

  @override
  String get voiceModelRemoveLine => 'আগে তৈরি হওয়া লিখিত রূপ থাকবে। নতুনগুলোর জন্য আবার মডেলটি লাগবে।';

  @override
  String get voiceKeptNote => 'লিখিত রূপ রাখা হয় তার চ্যাটের সাথে, এই ফোনে এনক্রিপ্ট করা, আর চ্যাটের সাথেই ডিলিট হয়।';

  @override
  String get voiceKeptNoteDesk => 'লিখিত রূপ রাখা হয় তার চ্যাটের সাথে, এই কম্পিউটারে এনক্রিপ্ট করা, আর চ্যাটের সাথেই ডিলিট হয়।';

  @override
  String get voiceNotNow => 'এখন নয়';

  @override
  String get linkCheckWaitLine => 'এই কম্পিউটার লিংক করা বলে নিশ্চিত না হওয়া পর্যন্ত পাঠানো অপেক্ষা করবে।';

  @override
  String get unlinkedTitle => 'এই ডিভাইস আনলিংক হয়েছে';

  @override
  String get unlinkedRemovedLine => 'আপনার ফোন এটিকে আপনার অ্যাকাউন্ট থেকে সরিয়ে দিয়েছে, তাই Kryfo এখানে যা রেখেছিল সব মুছে ফেলেছে।';

  @override
  String get unlinkedUnusedLine => '30 দিন এটি খোলা হয়নি, তাই Kryfo এখানে যা রেখেছিল সব মুছে ফেলেছে।';

  @override
  String get unlinkedSilentLine => '30 দিন এটি আপনার ফোন থেকে কিছু শোনেনি, তাই Kryfo এখানে যা রেখেছিল সব মুছে ফেলেছে।';

  @override
  String get unlinkedClockLine => 'এর ঘড়ি পিছিয়ে দেওয়া হয়েছিল, তাই আপনার চ্যাট নিরাপদ রাখতে Kryfo এখানে যা রেখেছিল সব মুছে ফেলেছে।';

  @override
  String get unlinkedBrokenLine => 'এটি শেষবার কখন খোলা হয়েছিল Kryfo বুঝতে পারেনি, তাই আপনার চ্যাট নিরাপদ রাখতে এখানে যা রেখেছিল সব মুছে ফেলেছে।';

  @override
  String get unlinkedSelfLine => 'আপনি এটি আনলিংক করেছেন, তাই Kryfo এখানে যা রেখেছিল সব মুছে ফেলেছে।';

  @override
  String get unlinkedAgainLine => 'আপনার ফোনে আপনার চ্যাট থাকে। এখানে আবার Kryfo ব্যবহার করতে এই ডিভাইসটি আপনার ফোনের সাথে লিংক করুন।';

  @override
  String get unlinkedClose => 'Kryfo বন্ধ করুন';

  @override
  String get devicesLeave => 'এই ডিভাইস আনলিংক করুন';

  @override
  String get devicesLeaveTitle => 'এই ডিভাইস আনলিংক করবেন?';

  @override
  String get devicesLeaveLine => 'Kryfo আপনার ফোনকে জানাবে এবং এখানে যা রাখে সব মুছে ফেলবে। আপনার ফোনে আপনার চ্যাট থাকবে।';

  @override
  String get devicesLeaveYes => 'আনলিংক করে মুছে ফেলুন';

  @override
  String get devicesGoneNotice => 'ডিভাইস সরানো হয়েছে';

  @override
  String devicesGoneRemovedLine(Object name, Object date) {
    return '$name আপনার অ্যাকাউন্ট থেকে সরানো হয়েছে $date-এ।';
  }

  @override
  String devicesGoneUnusedLine(Object name, Object date) {
    return '$name 30 দিন ব্যবহার হয়নি, তাই $date-এ আপনার অ্যাকাউন্ট থেকে সরানো হয়েছে।';
  }

  @override
  String devicesGoneItselfLine(Object name, Object date) {
    return '$name $date-এ নিজেকে আনলিংক করেছে এবং যা রেখেছিল তা মুছে ফেলেছে।';
  }

  @override
  String get devicesChangedNotice => 'আপনার ডিভাইস বদলেছে';

  @override
  String get devicesChangedLine => 'কী বদলেছে দেখতে লিংক করা ডিভাইস খুলুন।';

  @override
  String get devicesUnknownNotice => 'অন্য কোথাও ডিভাইস লিংক হয়েছে';

  @override
  String get devicesUnknownLine => 'Kryfo-র অন্য একটি কপি আপনার অ্যাকাউন্টে একটি ডিভাইস লিংক করেছে। এই ফোন সেটিকে আপনার তালিকা থেকে সরিয়ে দিয়েছে।';

  @override
  String get albumPrevious => 'আগের';

  @override
  String get albumNext => 'পরের';

  @override
  String get notesHoldHintDesk => 'কপি বা ডিলিট করতে নোটে রাইট-ক্লিক করুন।';

  @override
  String get pinsNothingPinnedHereYetDesk => 'এখানে এখনও কিছু পিন করা নেই। কোনো মেসেজে রাইট-ক্লিক করে পিন বেছে নিন, তাহলে চ্যাটের সবার জন্য এটি এখানে থাকবে।';

  @override
  String get chatGalleryDesk => 'ছবি';

  @override
  String get groupChatGalleryDesk => 'ছবি';

  @override
  String get photoChooseDesk => 'একটি ছবির ফাইল বেছে নিন';

  @override
  String get wallpaperFromYourPhotosDesk => 'ছবির ফাইল থেকে';

  @override
  String get notificationsSoundAndVibrationDesk => 'শব্দ';

  @override
  String get notificationsDeskSound => 'নোটিফিকেশনের শব্দ';

  @override
  String get notificationsDeskSoundKryfo => 'Kryfo-র শব্দ';

  @override
  String get notificationsDeskSoundSystem => 'সিস্টেমের শব্দ';

  @override
  String get notificationsPlaySoundHint => 'এই কম্পিউটারে প্রতিটি নোটিফিকেশনের সাথে';

  @override
  String bridgesShareBridgeN(String n) {
    return 'ব্রিজ $n শেয়ার করুন';
  }

  @override
  String get bridgesShareThisBridge => 'এই ব্রিজ শেয়ার করুন';

  @override
  String get bridgesShareItPrivately => 'ব্যক্তিগতভাবে শেয়ার করুন, ভরসার মানুষদের সাথে। প্রকাশ্য পেজের বাইরে রাখা ব্রিজ বেশিদিন কাজ করে।';

  @override
  String get bridgesCopyBridge => 'ব্রিজ কপি করুন';

  @override
  String get bridgesBridgeCopied => 'ব্রিজ কপি হয়েছে';

  @override
  String get bridgesSendBridgeTo => 'ব্রিজটি পাঠান';

  @override
  String get linkedAddOnPhone => 'আপনার ফোনে লোক যোগ করুন। তাঁরা এখানেও দেখা যাবেন।';

  @override
  String get linkedGroupOnPhone => 'আপনার ফোনে গ্রুপ তৈরি করুন। সেগুলো এখানেও দেখা যাবে।';

  @override
  String get linkedLinkOnPhone => 'এই লিংকটি আপনার ফোনে খুলুন।';

  @override
  String get linkedDoOnPhone => 'এটি আপনার ফোনে করুন।';

  @override
  String get linkedAskSent => 'আপনার ফোনে পাঠানো হয়েছে। ফোন তাঁদের যোগ করলে তাঁরা এখানে দেখা যাবেন।';

  @override
  String linkedAskAdded(String name) {
    return '$name এখন আপনার কন্টাক্টে আছেন।';
  }

  @override
  String get linkedGroupAskSent => 'আপনার ফোনে পাঠানো হয়েছে। ফোন গ্রুপটি তৈরি করলে এটি এখানে দেখা যাবে।';

  @override
  String get linkedChangeAskSent => 'আপনার ফোনে পাঠানো হয়েছে। ফোন পরিবর্তনটি করলে এটি এখানে দেখা যাবে।';

  @override
  String linkedGroupMade(String name) {
    return '$name এখন আপনার গ্রুপগুলোতে আছে।';
  }

  @override
  String get linkedRemoveOnPhone => 'আপনার ফোন থেকে লোকজন সরান।';

  @override
  String get groupMadeFromComputer => 'আপনার কম্পিউটার থেকে তৈরি।';

  @override
  String groupMadeFromNamed(String name) {
    return '$name থেকে তৈরি।';
  }

  @override
  String get tipsTitle => 'Kryfo-কে সমর্থন করুন';

  @override
  String get tipsHeadline => 'Kryfo-কে *সবার জন্য বিনামূল্যে* রাখুন';

  @override
  String get tipsLine => 'বিজ্ঞাপন নেই, বিনিয়োগকারী নেই, অ্যাকাউন্ট নেই। একটি টিপ সার্ভার আর Kryfo-র কাজের খরচ মেটাতে সাহায্য করে।';

  @override
  String get tipsLeave => 'একটি টিপ দিন';

  @override
  String get tipsYours => 'আপনার';

  @override
  String get tipsAsking => 'Google Play-কে দাম জিজ্ঞেস করা হচ্ছে';

  @override
  String get tipsBadgeOnly => 'টিপ দিলে আপনি একটি সমর্থক ব্যাজ পান, আর কিছু নয়। Kryfo-র সবকিছু সবার জন্য বিনামূল্যেই থাকে, ব্যাজ থাকুক বা না থাকুক।';

  @override
  String get tipsThroughPlay => 'পেমেন্ট হয় Google Play-এর মাধ্যমে। আমরা কখনো আপনার কার্ডের তথ্য বা নাম দেখি না।';

  @override
  String get tipsBadgeStays => 'ব্যাজ থাকে এই ফোনে। আমি-তে আপনি ঠিক করেন এটি দেখাবে কিনা আর আপনার কন্টাক্টরা দেখবেন কিনা।';

  @override
  String get tipsRestore => 'আমার ব্যাজ ফিরিয়ে আনুন';

  @override
  String get tipsRestoreLine => 'আগে টিপ দিয়েছেন? একই Google অ্যাকাউন্টে সাইন ইন করা যেকোনো ফোনে আপনার ব্যাজ ফিরে আসে।';

  @override
  String tipsRestored(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'আপনার সমর্থক ব্যাজ ফিরে এসেছে',
        'patron': 'আপনার পৃষ্ঠপোষক ব্যাজ ফিরে এসেছে',
        'guardian': 'আপনার রক্ষক ব্যাজ ফিরে এসেছে',
        'other': 'আপনার সমর্থক ব্যাজ ফিরে এসেছে',
      },
    );
    return '$_temp0';
  }

  @override
  String get tipsNothingToRestore => 'এই Google অ্যাকাউন্টে এখনও কোনো টিপ নেই';

  @override
  String get tipsUnavailable => 'টিপ যায় Google Play-এর মাধ্যমে। এই ফোনে Google Play কাজ করলে এখানে দেখাবে।';

  @override
  String get tipsSoon => 'শিগগিরই এখানে টিপ দেওয়া যাবে।';

  @override
  String get tipsPending => 'Google Play এখনও আপনার পেমেন্ট শেষ করছে। পেমেন্ট হয়ে গেলেই আপনার ব্যাজ আসবে।';

  @override
  String get tipsFailed => 'Google Play পেমেন্ট শেষ করেনি। একটু পরে আবার চেষ্টা করুন।';

  @override
  String get tipsThanks => 'ধন্যবাদ';

  @override
  String tipsGranted(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'এখন আপনার কাছে সমর্থক ব্যাজ আছে। এটি আর কিছু খোলে না: Kryfo-র সবকিছু সবার জন্য বিনামূল্যেই থাকে।',
        'patron': 'এখন আপনার কাছে পৃষ্ঠপোষক ব্যাজ আছে। এটি আর কিছু খোলে না: Kryfo-র সবকিছু সবার জন্য বিনামূল্যেই থাকে।',
        'guardian': 'এখন আপনার কাছে রক্ষক ব্যাজ আছে। এটি আর কিছু খোলে না: Kryfo-র সবকিছু সবার জন্য বিনামূল্যেই থাকে।',
        'other': 'এখন আপনার কাছে সমর্থক ব্যাজ আছে। এটি আর কিছু খোলে না: Kryfo-র সবকিছু সবার জন্য বিনামূল্যেই থাকে।',
      },
    );
    return '$_temp0';
  }

  @override
  String tipsKept(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'টিপের জন্য ধন্যবাদ। আপনার উঁচু ব্যাজটি, সমর্থক, থাকছে।',
        'patron': 'টিপের জন্য ধন্যবাদ। আপনার উঁচু ব্যাজটি, পৃষ্ঠপোষক, থাকছে।',
        'guardian': 'টিপের জন্য ধন্যবাদ। আপনার উঁচু ব্যাজটি, রক্ষক, থাকছে।',
        'other': 'টিপের জন্য ধন্যবাদ। আপনার উঁচু ব্যাজটি, সমর্থক, থাকছে।',
      },
    );
    return '$_temp0';
  }

  @override
  String get tipsProfileCard => 'Kryfo-কে স্বাধীন রাখতে একটি টিপ দিন';

  @override
  String chatDeviceLinked(Object name) {
    return '$name একটি নতুন ডিভাইস লিংক করেছেন';
  }

  @override
  String chatDeviceRemoved(Object name) {
    return '$name একটি ডিভাইস সরিয়েছেন';
  }

  @override
  String chatDeviceListUnchecked(Object name) {
    return '$name-এর ডিভাইসের তালিকা যাচাই করা যায়নি';
  }

  @override
  String get notesDropToKeep => 'রাখতে এখানে ছেড়ে দিন';

  @override
  String get notesKeepAnything => 'এখানে লেখা, ছবি আর ফাইল রাখুন। এগুলো আপনার সব ডিভাইসে দেখায়।';

  @override
  String get notesGoneEverywhere => 'এটি আপনার সব ডিভাইস থেকে চিরতরে চলে যাবে।';

  @override
  String get notesDeleteAllEverywhere => 'প্রতিটি নোট আপনার সব ডিভাইস থেকে চিরতরে চলে যাবে।';

  @override
  String get notesDeleteAllHereOnly => 'প্রতিটি নোট শুধু এই ডিভাইস থেকে চলে যাবে। আপনার ফোনে সেগুলো থাকবে।';

  @override
  String get notesAddItem => 'একটি ছবি বা ফাইল যোগ করুন';

  @override
  String get notesVoiceNotKept => 'আপনার ভয়েস নোট রাখা যায়নি';

  @override
  String get handleOlderKryfo => 'তাঁরা Kryfo-র পুরোনো সংস্করণ ব্যবহার করছেন। তাঁদের আপডেট করতে বলুন, তারপর যোগ করুন।';

  @override
  String groupMemberNeedsUpdate(Object name) {
    return '$name Kryfo-র পুরোনো সংস্করণ ব্যবহার করছেন। এখানকার মেসেজ পেতে তাঁকে আপডেট করতে হবে।';
  }

  @override
  String get groupMembersNeedUpdate => 'কিছু সদস্য Kryfo-র পুরোনো সংস্করণ ব্যবহার করছেন। এখানকার মেসেজ পেতে তাঁদের আপডেট করতে হবে।';

  @override
  String get onboardingAlwaysOnNotice => 'Kryfo বন্ধ থাকলেও মেসেজ আসার জন্য Android-এর একটি নিঃশব্দ নোটিফিকেশন লাগে, যা থেকে যায়।';

  @override
  String get toolsSendToAChat => 'কোনো চ্যাটে পাঠান';

  @override
  String get toolsOneFileAtATime => 'একবারে একটি ফাইল';

  @override
  String get toolsLockThisFile => 'এই ফাইল লক করুন';

  @override
  String get toolsLockThisFileLine => 'Kryfo এটি একটি পাসওয়ার্ড দিয়ে লক করতে পারে, যাতে শুধু যে সেটি জানে সে-ই খুলতে পারে।';

  @override
  String get toolsDropHere => 'কোনো টুলে খুলতে এখানে একটি ফাইল ছেড়ে দিন';

  @override
  String get toolsCopyPicture => 'ছবি কপি করুন';

  @override
  String get toolsPictureCopied => 'ছবি কপি হয়েছে';

  @override
  String get toolsCouldNotCopy => 'ছবি কপি করা গেল না';

  @override
  String get cleanNotYetHere => 'এই ছবিটি এখনও এখানে পরিষ্কার করা যায় না';

  @override
  String get cleanNotYetHereLine => 'আসন্ন একটি আপডেটে কম্পিউটারে এমন ছবিও পরিষ্কার করা যাবে। আপনার ছবি যেমন ছিল তেমনই আছে।';

  @override
  String get deskLinkRowHint => 'আপনার ফোনের Kryfo এখানে ব্যবহার করুন';

  @override
  String get deskLinkHead => 'আপনার ফোনের Kryfo এখানে ব্যবহার করুন';

  @override
  String get deskLinkLine => 'তখন এই কম্পিউটার আপনার ফোনের চ্যাট আর কন্টাক্ট দেখাবে এবং আপনার হয়ে পাঠাবে।';

  @override
  String get deskLinkGoesTitle => 'প্রথমে এই কম্পিউটারটি মুছে ফেলা হবে';

  @override
  String get deskLinkGoesLine => 'এই কম্পিউটারের নিজস্ব পরিচয়, চ্যাট আর কন্টাক্ট সরিয়ে দেওয়া হবে। লুকানো চ্যাট, ছদ্মটি আর নিজের জন্য নোটও চলে যাবে। আপনার নিজের ফোল্ডারে সেভ করা ফাইল থাকবে।';

  @override
  String get deskLinkBackupRow => 'আগে ব্যাকআপ নিন';

  @override
  String get deskLinkBackupHint => 'এই কম্পিউটারের চ্যাট একটি ফাইলে রাখে, 12 বা তার বেশি অক্ষরের পাসফ্রেজের নিচে';

  @override
  String get deskLinkConfirmLine => 'এই কম্পিউটারের পরিচয় আর চ্যাট মুছে ফেলা হবে। তারপর Kryfo স্ক্যান করার কোড নিয়ে আবার খুলবে।';

  @override
  String get deskLinkConfirmYes => 'মুছে ফেলে লিংক করুন';

  @override
  String get deskLinkReplace => 'এই কম্পিউটারের পরিচয় বদলে দিন';

  @override
  String get deskLinkErasing => 'এই কম্পিউটার মুছে ফেলা হচ্ছে';

  @override
  String get deskLinkErasingLine => 'একটু পরেই Kryfo স্ক্যান করার কোড নিয়ে আবার খুলবে।';

  @override
  String get deskLinkNotStarted => 'লিংক শুরু করা গেল না। পরে আবার চেষ্টা করুন।';

  @override
  String get settingsLinkedToYourPhone => 'আপনার ফোনের সাথে লিংক করা';

  @override
  String get settingsLinkedPhoneHint => 'ব্যাকআপ আর আমন্ত্রণ ফোনেই থাকে';

  @override
  String get settingsUnlinkComputer => 'এই কম্পিউটার আনলিংক করুন';

  @override
  String get settingsUnlinkComputerTitle => 'এই কম্পিউটার আনলিংক করবেন?';

  @override
  String get settingsUnlinkComputerLine => 'এই কম্পিউটারের চ্যাট সরিয়ে দেওয়া হবে। আপনার ফোনে সবকিছু থাকবে।';

  @override
  String get metaReaderColourProfileName => 'রঙের প্রোফাইলের নাম';

  @override
  String get cleanPixelMarksStay => 'পিক্সেলের ভেতরেই লুকানো চিহ্ন, যেমন ছবি তৈরির টুলগুলো যে জলছাপ লুকায়, আর ছবিতে যা দেখা যায়, সেগুলো যেমন আছে তেমনই থাকে।';

  @override
  String translateOfferDownload(Object language, Object size) {
    return '$language ডাউনলোড করবেন ($size)?';
  }

  @override
  String translateLineDownloading(Object language) {
    return '$language ডাউনলোড হচ্ছে…';
  }

  @override
  String translateLineWaitsWifi(Object language) {
    return '$language ডাউনলোডের জন্য Wi-Fi-এর অপেক্ষায়';
  }

  @override
  String translateLineNotYet(Object language) {
    return '$language-এর জন্য মেসেজ অনুবাদ এখনও পাওয়া যায় না';
  }

  @override
  String get translateWaitsWifi => 'Wi-Fi-এর অপেক্ষায়। এই ফোন Wi-Fi-তে এলেই ডাউনলোড নিজে থেকে শুরু হবে।';

  @override
  String get translateWaitsWifiDesk => 'Wi-Fi-এর অপেক্ষায়। এই কম্পিউটার Wi-Fi-তে এলেই ডাউনলোড নিজে থেকে শুরু হবে।';

  @override
  String get translateWaitsWifiShort => 'Wi-Fi-এর অপেক্ষায়';

  @override
  String get translateWaitingTor => 'Tor-এর অপেক্ষায়';

  @override
  String get translateStalled => 'এক মিনিট ধরে কিছু আসেনি। চেষ্টা চলছে।';

  @override
  String translatePackLineTwo(Object language, Object other, Object size) {
    return 'মেসেজ এই ফোনেই অনুবাদ হয় এবং কখনো বাইরে যায় না। এর জন্য $language আর $other ভাষার প্যাক লাগবে, মোট প্রায় $size, Tor দিয়ে একবার ডাউনলোড করা।';
  }

  @override
  String translatePackLineTwoDesk(Object language, Object other, Object size) {
    return 'মেসেজ এই কম্পিউটারেই অনুবাদ হয় এবং কখনো বাইরে যায় না। এর জন্য $language আর $other ভাষার প্যাক লাগবে, মোট প্রায় $size, Tor দিয়ে একবার ডাউনলোড করা।';
  }

  @override
  String translatePackLineTwoFast(Object language, Object other, Object size) {
    return 'মেসেজ এই ফোনেই অনুবাদ হয় এবং কখনো বাইরে যায় না। এর জন্য $language আর $other ভাষার প্যাক লাগবে, মোট প্রায় $size, আমাদের সার্ভার থেকে একবার ডাউনলোড করা।';
  }

  @override
  String translatePackLineTwoFastDesk(Object language, Object other, Object size) {
    return 'মেসেজ এই কম্পিউটারেই অনুবাদ হয় এবং কখনো বাইরে যায় না। এর জন্য $language আর $other ভাষার প্যাক লাগবে, মোট প্রায় $size, আমাদের সার্ভার থেকে একবার ডাউনলোড করা।';
  }

  @override
  String get translateLanguagesHint => 'প্রতিটি একবার ডাউনলোড হয়, তারপর এই ফোনেই অনুবাদ করে';

  @override
  String get translateLanguagesHintDesk => 'প্রতিটি একবার ডাউনলোড হয়, তারপর এই কম্পিউটারেই অনুবাদ করে';

  @override
  String get translateSuggested => 'প্রস্তাবিত';

  @override
  String get translateMoreLanguages => 'আরও ভাষা';

  @override
  String get translateWaysBoth => 'ইংরেজিতে এবং ইংরেজি থেকে';

  @override
  String get translateWaysInto => 'শুধু ইংরেজিতে অনুবাদ করে';

  @override
  String get translateWaysFrom => 'শুধু ইংরেজি থেকে অনুবাদ করে';

  @override
  String get translateGet => 'ডাউনলোড';

  @override
  String get translateRemove => 'সরান';

  @override
  String translateRemoveTitle(Object language) {
    return '$language সরাবেন?';
  }

  @override
  String translateRemoveLine(Object size) {
    return 'এতে $size খালি হবে। এর সাথে সেভ করা অনুবাদও ডিলিট হবে। যেকোনো সময় আবার ডাউনলোড করতে পারবেন।';
  }

  @override
  String get translateResumeShort => 'আবার শুরু করুন';

  @override
  String get translateTagApp => 'অ্যাপের ভাষা';

  @override
  String get translateTagRead => 'আপনি পড়েন';

  @override
  String get chatInboxAnswerFromPhone => 'এই চ্যাটের উত্তর আপনার ফোন থেকে দিন।';

  @override
  String get chatInboxSendsWhenPhoneOnline => 'আপনার ফোন অনলাইনে এলে পাঠানো হবে।';

  @override
  String get chatInboxFilesFromPhone => 'আপনার ফোন থেকে ফাইল পাঠান।';

  @override
  String get devicesManyAnswersNotice => 'আপনার কম্পিউটার দেখে নিন';

  @override
  String devicesManyAnswersLine(String name, String count) {
    return '$name এক ঘণ্টায় $countটির বেশি উত্তর পাঠানোর চেষ্টা করেছে। এটি আপনি না হলে এটিকে সরিয়ে দিন।';
  }

  @override
  String devicesManyDeletesLine(String name, String count) {
    return '$name এক ঘণ্টায় আপনার $countটির বেশি মেসেজ মুছে ফেলার চেষ্টা করেছে। এটি আপনি না হলে এটিকে সরিয়ে দিন।';
  }

  @override
  String get fileViewInKryfo => 'Kryfo-তে দেখুন';

  @override
  String get fileOpenWith => 'অন্য অ্যাপে খুলুন…';

  @override
  String get fileOpenWithNote => 'অন্য অ্যাপটি এই ফাইল দেখতে পাবে। তার আগ পর্যন্ত Kryfo এটি এনক্রিপ্ট করে রাখে।';

  @override
  String get fileOtherAppKeepsCopy => 'অন্য অ্যাপটি একটি কপি রেখে দেয়।';

  @override
  String fileFrom(String name) {
    return '$name-এর কাছ থেকে';
  }

  @override
  String fileLines(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n লাইন',
      one: '$n লাইন',
    );
    return '$_temp0';
  }

  @override
  String get fileNotWords => 'এই ফাইলটি লেখা নয়। এটি সেভ করতে বা অন্য অ্যাপে খুলতে পারেন।';

  @override
  String fileShowsFirst(String size) {
    return 'এখানে প্রথম $size দেখানো হচ্ছে। পুরোটা পড়তে ফাইলটি সেভ করুন।';
  }

  @override
  String filePages(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n পৃষ্ঠা',
      one: '$n পৃষ্ঠা',
    );
    return '$_temp0';
  }

  @override
  String filePageOf(String page, String total) {
    return '$page / $total';
  }

  @override
  String filePage(String page) {
    return 'পৃষ্ঠা $page';
  }

  @override
  String get fileSearchIn => 'ফাইলে খুঁজুন';

  @override
  String get fileSearchHint => 'এই PDF-এ শব্দ খুঁজুন';

  @override
  String get fileCopyOutside => 'একটি কপি Kryfo-এর বাইরে সেভ হয়।';

  @override
  String fileSheets(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$nটি শিট',
      one: '$nটি শিট',
    );
    return '$_temp0';
  }

  @override
  String fileSlides(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$nটি স্লাইড',
      one: '$nটি স্লাইড',
    );
    return '$_temp0';
  }

  @override
  String get fileFindHint => 'এই ফাইলে খুঁজুন';

  @override
  String fileTableRows(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n সারি',
      one: '$n সারি',
    );
    return '$_temp0';
  }

  @override
  String get fileShowTable => 'টেবিল হিসেবে দেখান';

  @override
  String get fileShowText => 'লেখা হিসেবে দেখান';

  @override
  String fileTableRow(String n) {
    return 'সারি $n';
  }

  @override
  String fileTableShowsRows(String n) {
    return 'এখানে প্রথম $nটি সারি দেখানো হচ্ছে। অন্য অ্যাপ সবগুলো খুলতে পারে।';
  }

  @override
  String fileTableShowsColumns(String n) {
    return 'এখানে প্রথম $nটি কলাম দেখানো হচ্ছে। অন্য অ্যাপ সবগুলো খুলতে পারে।';
  }

  @override
  String get filePictureNotHere => 'Kryfo এই ছবিটি এখানে দেখাতে পারে না। এটি সেভ করতে বা অন্য অ্যাপে খুলতে পারেন।';

  @override
  String get fileSvgSimple => 'সহজ রূপে দেখানো হচ্ছে। অন্য অ্যাপ প্রতিটি খুঁটিনাটি দেখাতে পারে।';

  @override
  String get fileZoomIn => 'জুম ইন';

  @override
  String get fileZoomOut => 'জুম আউট';

  @override
  String get filePdfLocked => 'এই PDF-এ পাসওয়ার্ড আছে। পড়তে অন্য অ্যাপে খুলুন।';

  @override
  String get filePdfUnreadable => 'Kryfo এই PDF দেখাতে পারে না। এটি সেভ করতে বা অন্য অ্যাপে খুলতে পারেন।';

  @override
  String get soundOpenPlayer => 'প্লেয়ার খোলে';

  @override
  String get soundSpeed => 'চালানোর গতি';

  @override
  String get soundClosePlayer => 'প্লেয়ার বন্ধ করুন';

  @override
  String get soundPlayingInKryfo => 'Kryfo-তে বাজছে';

  @override
  String get soundBack15 => '15 সেকেন্ড পিছনে';

  @override
  String get soundForward15 => '15 সেকেন্ড সামনে';

  @override
  String get soundRepeat => 'আবার বাজান';

  @override
  String get soundUpNext => 'এরপর';

  @override
  String soundVoiceFrom(String name) {
    return '$name-এর ভয়েস মেসেজ';
  }

  @override
  String get sendSheetTo => 'পাঠান';

  @override
  String get sendSheetCleaned => 'পাঠানোর আগে পরিষ্কার করা হয়';

  @override
  String get sendSheetCleanedSome => 'ছবি আর ভিডিও পরিষ্কার করা হয়';

  @override
  String get sendSheetFiles => 'ফাইল';

  @override
  String get sendSheetRecent => 'সাম্প্রতিক';

  @override
  String get sendSheetChoosePhotos => 'ছবি আর ভিডিও বেছে নিন';

  @override
  String get sendSheetBrowseFiles => 'এই ফোনের সব ফাইল দেখুন';

  @override
  String get sendSheetNoRecent => 'আপনার চ্যাটে যে ফাইল পাঠান আর পান সেগুলো এখানে দেখাবে।';

  @override
  String sendSheetChosen(String n) {
    return 'বেছে নেওয়া, ক্রম $n';
  }

  @override
  String get sendSheetAsFile => 'ফাইল হিসেবে পাঠান';

  @override
  String get sendSheetAsFileLine => 'আসল মান, কোনো কম্প্রেশন নেই';

  @override
  String sendSheetSend(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$nটি পাঠান',
      one: '$nটি পাঠান',
    );
    return '$_temp0';
  }

  @override
  String sharedWith(String name) {
    return '$name-এর সাথে শেয়ার করা';
  }

  @override
  String sharedIn(String name) {
    return '$name-এ শেয়ার করা';
  }

  @override
  String get sharedTabMedia => 'মিডিয়া';

  @override
  String get sharedTabFiles => 'ফাইল';

  @override
  String get sharedTabVoice => 'ভয়েস';

  @override
  String get sharedTabLinks => 'লিংক';

  @override
  String get sharedNoPhotos => 'এই চ্যাটে পাঠানো ছবি এখানে দেখাবে।';

  @override
  String get sharedNoFiles => 'এই চ্যাটে পাঠানো ফাইল এখানে দেখাবে।';

  @override
  String get sharedNoVoice => 'এই চ্যাটে পাঠানো ভয়েস মেসেজ এখানে দেখাবে।';

  @override
  String get sharedNoLinks => 'এই চ্যাটে পাঠানো লিংক এখানে দেখাবে।';

  @override
  String get sharedYourVoice => 'আপনার ভয়েস মেসেজ';

  @override
  String get sharedOpensLink => 'লিংকটি অন্য অ্যাপে খোলে';

  @override
  String voiceSpeedLabel(String speed) {
    return '${speed}x';
  }

  @override
  String voiceSpeedA11y(String speed) {
    return 'চালানোর গতি $speed';
  }

  @override
  String voiceSeekValue(String at, String total) {
    return '$total-এর মধ্যে $at';
  }

  @override
  String get chatReactHeart => 'হার্ট দিয়ে প্রতিক্রিয়া দিন';

  @override
  String get homeDraftLabel => 'খসড়া:';

  @override
  String homeDraftA11y(String text) {
    return 'খসড়া: $text';
  }

  @override
  String handleSuggestFree(String handle) {
    return '@$handle খালি আছে, এটি নিন';
  }

  @override
  String get notifRequestsChannel => 'মেসেজ অনুরোধ';

  @override
  String get notifRequestsChannelLine => 'যাঁদের এখনও যোগ করেননি তাঁদের প্রথম মেসেজ';

  @override
  String get notifRequestPopups => 'মেসেজ অনুরোধের পপ-আপ';

  @override
  String get notifRequestPopupsHint => 'চালু থাকলে নতুন অনুরোধ শব্দসহ পপ-আপ হয়। বন্ধ থাকলে এটি নিঃশব্দে আপনার নোটিফিকেশনে অপেক্ষা করে।';

  @override
  String homeGroupLine(String name, String preview) {
    return '$name: $preview';
  }

  @override
  String get bannerOpen => 'চ্যাটটি খুলুন';

  @override
  String bannerOpenWith(String name) {
    return '$name-এর সাথে চ্যাট খুলুন';
  }

  @override
  String bannerNewMessages(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countStringটি নতুন মেসেজ',
      one: '$countStringটি নতুন মেসেজ',
    );
    return '$_temp0';
  }

  @override
  String get composerSendSilent => 'শব্দ ছাড়া পাঠান';

  @override
  String get composerSendHoldHint => 'আরও বিকল্পের জন্য চেপে ধরুন';

  @override
  String get homeGroupShotsLine => 'মেসেজ';

  @override
  String get autoGetFilesWait => 'ফাইল ডাউনলোড হয় আপনি ট্যাপ করলে।';

  @override
  String fileSetGetAll(String size) {
    return 'সব নিন · $size';
  }

  @override
  String fileSetGetting(String done, String total) {
    return '$total-এর মধ্যে $done আনা হচ্ছে';
  }

  @override
  String fileUntil(String date) {
    return '$date পর্যন্ত';
  }

  @override
  String trayToSend(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$nটি পাঠানোর জন্য',
    );
    return '$_temp0';
  }

  @override
  String get trayHint => 'নাম বদলাতে ফাইল চেপে ধরুন। পাঠানোর আগে প্রতিটি ফাইল পরিষ্কার করা হয়।';

  @override
  String get trayHintSome => 'নাম বদলাতে ফাইল চেপে ধরুন। ছবি আর ভিডিও পরিষ্কার করা হয়। অন্য ফাইল যেমন আছে তেমনই যায়।';

  @override
  String get trayTimeSoon => 'Tor দিয়ে এক মিনিটের কম';

  @override
  String trayTimeMinutes(String n) {
    return 'Tor দিয়ে প্রায় $n মিনিট';
  }

  @override
  String get trayTimeSoonDirect => 'এক মিনিটের কম';

  @override
  String trayTimeMinutesDirect(String n) {
    return 'প্রায় $n মিনিট';
  }

  @override
  String get torNeedsTrying => 'Tor সংযোগ দরকার, চেষ্টা চলছে…';

  @override
  String trayMost(String size) {
    return 'প্রতি ফাইল সর্বোচ্চ $size';
  }

  @override
  String get trayRenameHint => 'নাম বদলাতে চেপে ধরুন';

  @override
  String get trayRenameTitle => 'ফাইলের নাম বদলান';

  @override
  String get traySpoiler => 'স্পয়লার';

  @override
  String get filesSearchHint => 'নাম দিয়ে ফাইল খুঁজুন';

  @override
  String get filesClearSearch => 'সার্চ মুছুন';

  @override
  String get filesAllTypes => 'সব ধরন';

  @override
  String get filesTypeTitle => 'এই ধরনের ফাইল দেখান';

  @override
  String get filesTypeDocs => 'ডকুমেন্ট';

  @override
  String get filesTypeCode => 'কোড আর লেখা';

  @override
  String get filesTypeAudio => 'অডিও';

  @override
  String get filesTypeVideo => 'ভিডিও';

  @override
  String get filesTypeArchives => 'আর্কাইভ';

  @override
  String get filesTypeOther => 'অন্য ফাইল';

  @override
  String get filesFromAnyone => 'যে কারও কাছ থেকে';

  @override
  String filesFrom(String name) {
    return 'যাঁর কাছ থেকে: $name';
  }

  @override
  String get filesFromTitle => 'যাঁর ফাইল দেখাবে';

  @override
  String get filesSomeone => 'একজন সদস্য';

  @override
  String get filesNewest => 'নতুনগুলো আগে';

  @override
  String get filesOldest => 'পুরোনোগুলো আগে';

  @override
  String get filesLargest => 'বড়গুলো আগে';

  @override
  String get filesOrderTitle => 'ফাইল সাজান';

  @override
  String get filesOnPhone => 'এই ফোনে';

  @override
  String filesCount(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$nটি ফাইল',
      one: '$nটি ফাইল',
    );
    return '$_temp0';
  }

  @override
  String get filesNoMatch => 'অন্য নাম বা ফিল্টার দিয়ে দেখুন।';

  @override
  String get filesOpen => 'খুলুন';

  @override
  String get filesShowInChat => 'চ্যাটে দেখান';

  @override
  String get spoilerLabel => 'স্পয়লার ছবি';

  @override
  String get spoilerTapToSee => 'দেখতে ট্যাপ করুন';

  @override
  String get selectStart => 'বেছে নিন';

  @override
  String get selectDone => 'বেছে নেওয়া থামান';

  @override
  String selectCount(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$nটি বেছে নেওয়া',
    );
    return '$_temp0';
  }

  @override
  String get filesRemoveDownload => 'ডাউনলোড সরান';

  @override
  String get filesRemoveDownloadLine => 'এতে এই ফোনে এর জায়গা খালি হবে। মেসেজটি থাকবে। ফাইলটি আর ডাউনলোড করা যাবে না: দরকার হলে আবার পাঠাতে বলুন।';

  @override
  String get filesRemoveDownloadYes => 'সরান';

  @override
  String get fileNotHere => 'এই ফোন থেকে সরানো হয়েছে';

  @override
  String sendSheetDiscardTitle(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$nটি ফাইল বাদ দেবেন?',
      one: '$nটি ফাইল বাদ দেবেন?',
    );
    return '$_temp0';
  }

  @override
  String get sendSheetDiscardLine => 'এখনও কিছুই পাঠানো হয়নি।';

  @override
  String get sendSheetDiscard => 'বাদ দিন';

  @override
  String get sendSheetKeep => 'রেখে দিন';

  @override
  String get fileDocUnreadable => 'এই ডকুমেন্ট এখানে দেখানো যায় না। এটি সেভ করতে বা অন্য অ্যাপে খুলতে পারেন।';

  @override
  String get fileDocCut => 'এই ডকুমেন্টের বাকি অংশ এখানে দেখানোর জন্য খুব লম্বা।';

  @override
  String get mediaProgressPreparingNow => 'প্রস্তুত হচ্ছে';

  @override
  String get mediaProgressFinishing => 'শেষ হচ্ছে';

  @override
  String archiveMore(String n) {
    return '+ আরও $nটি';
  }

  @override
  String archiveUnpacked(String size) {
    return 'খোলার পরে $size';
  }

  @override
  String get archiveProtected => 'সুরক্ষিত';

  @override
  String get settingsShareMenu => 'শেয়ার মেনুতে চ্যাট দেখান';

  @override
  String get settingsShareMenuHint => 'অন্য অ্যাপ থেকে শেয়ার করার সময় আপনার সাম্প্রতিক চ্যাটগুলো নামসহ দেখায়।';

  @override
  String get settingsShareMenuHintLocked => 'আপনার সাম্প্রতিক চ্যাটগুলো অন্য অ্যাপের শেয়ার মেনুতে নামসহ দেখায় শুধু Kryfo আনলক থাকার সময়।';

  @override
  String get settingsShareMenuDisguised => 'Kryfo অন্য আইকন পরে থাকলে আপনার চ্যাট শেয়ার মেনুর বাইরে থাকে।';

  @override
  String get connCheckTitle => 'আমার কানেকশন দেখুন';

  @override
  String get connCheckLine => 'যা শেয়ার হবে তার সবই এটি: এখানে Tor কীভাবে বের হয়, কত সময় লেগেছে আর কী পৌঁছায়নি। কোনো IP ঠিকানা নেই, লোকেশন নেই, ব্রিজ লাইন নেই, আপনার ডিভাইস চেনায় এমন কিছুই নেই। আপনি কপি বা পাঠানো না পর্যন্ত কিছুই বাইরে যায় না।';

  @override
  String get connCheckEnglish => 'যাচাইটি ইংরেজিতে, যাতে সব জায়গায় একইভাবে পড়া যায়।';

  @override
  String get connCheckAgain => 'আবার দেখুন';

  @override
  String get connCheckSend => 'Marios-কে পাঠান';

  @override
  String get storyRow => 'আপনার গল্প বলুন';

  @override
  String get storyHint => 'আপনি কেন Kryfo ব্যবহার করেন, আপনার নিজের ভাষায়। গল্প শুধু আপনার সম্মতিতেই শেয়ার হয়।';

  @override
  String get storyHintAnon => 'আপনি কেন Kryfo ব্যবহার করেন, আপনার নিজের ভাষায়। নাম গোপন রেখে লিখতে পারেন, আর গল্প শুধু আপনার সম্মতিতেই শেয়ার হয়।';

  @override
  String get storyTemplate => 'কেন আমি Kryfo ব্যবহার করি:\n\nআমি যেখানে থাকি সেখানে কী আটকানো:\n\nঅঞ্চল (ঐচ্ছিক):\n';

  @override
  String get chatFindingMessage => 'মেসেজটি খোঁজা হচ্ছে';

  @override
  String get chatMessageGone => 'সেই মেসেজ আর নেই।';

  @override
  String get gifFavTab => 'প্রিয়';

  @override
  String get gifFavAdd => 'প্রিয়তে যোগ করুন';

  @override
  String get gifFavAdded => 'প্রিয়তে যোগ হয়েছে';

  @override
  String get gifFavCouldNotAdd => 'প্রিয়তে যোগ করা গেল না। আবার চেষ্টা করুন।';

  @override
  String get gifFavRemove => 'প্রিয় থেকে সরান';

  @override
  String get gifFavRemoved => 'প্রিয় থেকে সরানো হয়েছে';

  @override
  String get gifFavEdit => 'প্রিয় এডিট করুন';

  @override
  String get gifFavEditTitle => 'আপনার *প্রিয়*';

  @override
  String get gifFavEditHint => 'ক্রম বদলাতে চেপে ধরে টানুন। সরাতে ক্রসে ট্যাপ করুন।';

  @override
  String get gifFavKept => 'এই ফোনে রাখা, এনক্রিপ্ট করা। GIF সার্চ ছাড়াই কাজ করে।';

  @override
  String get gifFavKeptDesk => 'এই কম্পিউটারে রাখা, এনক্রিপ্ট করা। GIF সার্চ ছাড়াই কাজ করে।';

  @override
  String get gifFavEmptyTitle => 'এখনও কোনো প্রিয় নেই';

  @override
  String get gifFavEmptyLine => 'এখানে যোগ করতে চ্যাটে বা GIF-এ কোনো GIF চেপে ধরুন।';

  @override
  String get gifFavMoveEarlier => 'আগে সরান';

  @override
  String get gifFavMoveLater => 'পরে সরান';

  @override
  String gifFavTileA11y(String number) {
    return 'প্রিয় GIF $number';
  }

  @override
  String get groupPhotoRowHint => 'গ্রুপের সবাই এটি দেখেন';

  @override
  String get groupPhotoYouChanged => 'আপনি গ্রুপের ছবি বদলেছেন';

  @override
  String groupPhotoTheyChanged(String name) {
    return '$name গ্রুপের ছবি বদলেছেন';
  }

  @override
  String get groupPhotoYouRemoved => 'আপনি গ্রুপের ছবি সরিয়েছেন';

  @override
  String groupPhotoTheyRemoved(String name) {
    return '$name গ্রুপের ছবি সরিয়েছেন';
  }

  @override
  String get docTraceNames => 'লেখকের নাম';

  @override
  String get docTraceDates => 'তারিখ';

  @override
  String get docTraceApp => 'অ্যাপ আর ডিভাইসের নাম';

  @override
  String get docTraceHistory => 'এডিটের ইতিহাস';

  @override
  String get docTracePaths => 'ফোল্ডারের পথ';

  @override
  String get docTracePreview => 'প্রিভিউ ছবি';

  @override
  String get docTraceTags => 'গানের তথ্য';

  @override
  String get docTracePhotoDetails => 'ছবির তথ্য';

  @override
  String get docTraceOther => 'অন্যান্য লুকানো তথ্য';

  @override
  String get docListSep => ', ';

  @override
  String docCleanedLine(String list) {
    return 'পাঠানোর আগে পরিষ্কার করা হয়েছে: $list';
  }

  @override
  String get docSendAsItIsTitle => 'যেমন আছে তেমনই পাঠাবেন?';

  @override
  String get docCantCleanLine => 'Kryfo এই ফাইল পরিষ্কার করতে পারে না। এটি হুবহু যেমন আছে তেমনই যাবে।';

  @override
  String get docCantCleanLocked => 'এটি পাসওয়ার্ড দিয়ে সুরক্ষিত, তাই Kryfo এটি পরিষ্কার করতে পারে না। এটি হুবহু যেমন আছে তেমনই যাবে।';

  @override
  String get docCantCleanSigned => 'এটি সাইন করা, আর পরিষ্কার করলে সাইন ভেঙে যাবে। এটি হুবহু যেমন আছে তেমনই যাবে।';

  @override
  String get docCantCleanPhoto => 'Kryfo এই ছবি পরিষ্কার করতে পারে না। এটি হুবহু যেমন আছে তেমনই যাবে।';

  @override
  String get docSendAsItIs => 'যেমন আছে তেমনই পাঠান';

  @override
  String get deskBarMinimize => 'ছোট করুন';

  @override
  String get deskBarMaximize => 'বড় করুন';

  @override
  String get deskBarRestore => 'আগের মাপে ফেরান';

  @override
  String get appearanceSystemBar => 'সিস্টেমের টাইটেল বার ব্যবহার করুন';

  @override
  String get appearanceSystemBarHint => 'পরেরবার Kryfo চালু হলে কাজ করবে';

  @override
  String get reactHeart => 'হার্ট';

  @override
  String get reactThumbsUp => 'থাম্বস আপ';

  @override
  String get reactLaughing => 'হাসি';

  @override
  String get reactSurprised => 'অবাক';

  @override
  String get reactSad => 'দুঃখ';

  @override
  String get reactFire => 'আগুন';

  @override
  String get reactFokia => 'Fokia';

  @override
  String reactYours(String name) {
    return '$name, আপনার';
  }

  @override
  String get reactHoldHint => 'বড় ইফেক্ট চালান';

  @override
  String reactChipYours(String name, String count) {
    return '$name, $count, আপনারটি সহ। ফিরিয়ে নিতে ট্যাপ করুন';
  }

  @override
  String reactChipTheirs(String name, String count) {
    return '$name, $count। আপনারটি যোগ করতে ট্যাপ করুন';
  }

  @override
  String get fmtBarLabel => 'ফরম্যাটিং';

  @override
  String get fmtBold => 'গাঢ়';

  @override
  String get fmtItalic => 'তির্যক';

  @override
  String get fmtUnderline => 'নিচে দাগ';

  @override
  String get fmtStrike => 'কেটে দেওয়া';

  @override
  String get fmtCode => 'কোড';

  @override
  String get fmtSpoiler => 'স্পয়লার';

  @override
  String get fmtLink => 'লিংক';

  @override
  String get fmtQuote => 'উদ্ধৃতি';

  @override
  String get fmtList => 'তালিকা';

  @override
  String get fmtLinkHint => 'একটি লিংক পেস্ট করুন বা লিখুন';

  @override
  String get fmtLinkAdd => 'লিংক যোগ করুন';

  @override
  String get fmtLinkCancel => 'লেখা যেমন আছে রাখুন';

  @override
  String get fmtLinkSheetTitle => 'এই লিংক খুলবেন?';

  @override
  String fmtLinkSheetLine(String words) {
    return 'লেখায় আছে “$words”। এটি আসলে এখানে যায়:';
  }

  @override
  String get fmtLinkOpen => 'খুলুন';

  @override
  String get fmtLinkCopy => 'ঠিকানা কপি করুন';

  @override
  String get fmtLinkCopied => 'ঠিকানা কপি হয়েছে';

  @override
  String get fmtSpoilerHidden => 'লুকানো লেখা, দেখাতে ট্যাপ করুন';

  @override
  String get fmtCodeLabel => 'কোড';

  @override
  String get fmtCopy => 'কপি';

  @override
  String get fmtCopied => 'কপি হয়েছে';

  @override
  String get fmtCopyCode => 'কোড কপি করুন';

  @override
  String get reactHoldPill => 'বড় ইফেক্টের জন্য ❤️ 🔥 😂 বা Fokia চেপে ধরুন';

  @override
  String get fmtTipLead => 'ফরম্যাট করতে লেখা বেছে নিন, অথবা লিখুন';

  @override
  String get fmtTipSamples => '**গাঢ়** _তির্যক_ ||স্পয়লার||';

  @override
  String get backupTipPill => 'কিছু হলে কাজে লাগবে, তাই মাঝে মাঝে একটি ব্যাকআপ নিন';

  @override
  String get linkCheckPillChecking => 'লিংক যাচাই হচ্ছে…';

  @override
  String get linkCheckPillRetrying => 'যাচাই করা গেল না, আবার চেষ্টা হচ্ছে';

  @override
  String get sendSheetOpenInGallery => 'গ্যালারিতে খুলুন';

  @override
  String get pickNotOnPhone => 'কোনো ছবি আসেনি। যদি এটি শুধু ক্লাউডে থাকে, তাহলে আগে Google Photos-এ খুলুন।';

  @override
  String get settingsBlockAi => 'AI ও স্ক্রিনশট আটকান';

  @override
  String get settingsBlockAiLine => 'স্ক্রিনশট আটকায়, আর Gemini ও অন্য সহকারীদের Kryfo পড়তে দেয় না।';

  @override
  String get settingsBlockAiLineDesk => 'Kryfo-র উইন্ডোর স্ক্রিনশট আর স্ক্রিন রেকর্ডিং আটকায়, আর এটিকে Windows Recall থেকে দূরে রাখে।';

  @override
  String get shareOfflineRow => 'Kryfo অফলাইনে শেয়ার করুন';

  @override
  String get shareOfflineRowHint => 'ইন্টারনেট লাগবে না';

  @override
  String get shareNoKryfoYet => 'তাঁদের কাছে এখনও Kryfo নেই?';

  @override
  String get shareGiveOffline => 'অফলাইনে দিন, ফোন থেকে ফোনে';

  @override
  String get sharePickTitle => 'Kryfo শেয়ার করুন';

  @override
  String get sharePickHead => 'ইন্টারনেট নেই?\n*হাতে হাতে দিন।*';

  @override
  String get sharePickLine => 'পাশের কাউকে Kryfo দিন। অ্যাপ স্টোর নেই, ইন্টারনেট নেই, মাঝে কেউ নেই।';

  @override
  String get shareHow => 'কীভাবে';

  @override
  String get sharePhoneToPhone => 'ফোন থেকে ফোনে';

  @override
  String get shareBest => 'সবচেয়ে ভালো';

  @override
  String get sharePhoneHint => 'আপনার ফোন একটি ছোট Wi-Fi বানায়। তাঁরা স্ক্যান করে ডাউনলোড করেন।';

  @override
  String get sharePhoneHintOwn => 'আপনার হটস্পট চালু করুন। তাঁরা স্ক্যান করে ডাউনলোড করেন।';

  @override
  String get shareSendFileHint => 'Quick Share, ব্লুটুথ বা যেকোনো অ্যাপ';

  @override
  String get shareUsb => 'USB স্টিক বা SD কার্ডে সেভ করুন';

  @override
  String get shareUsbHint => 'যাঁর সঙ্গে পরে দেখা হবে তাঁর জন্য';

  @override
  String get shareYourWords => 'আপনার Kryfo-র 4টি শব্দ';

  @override
  String get shareTheirsShowSame => 'ইনস্টল হলে তাঁদের Kryfo-ও একই 4টি শব্দ দেখায়।';

  @override
  String sharePickFoot(String version, String size) {
    return 'Kryfo $version · $size · Android ফোনের জন্য। iPhone শুধু App Store থেকে ইনস্টল করতে পারে।';
  }

  @override
  String shareMb(int mb) {
    final intl.NumberFormat mbNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String mbString = mbNumberFormat.format(mb);

    return '$mbString MB';
  }

  @override
  String get shareStepOneTheirs => 'ধাপ 1/2 · তাঁদের ফোন';

  @override
  String get shareMakingWifi => 'একটি ছোট Wi-Fi বানানো হচ্ছে';

  @override
  String get shareMakingWifiLine => 'শুধু এই ফোন আর তাঁদের ফোনের জন্য। কয়েক সেকেন্ড।';

  @override
  String get shareScanToJoin => 'আমার Wi-Fi-তে যুক্ত হতে স্ক্যান করুন';

  @override
  String get shareQrJoinLabel => 'Wi-Fi-তে যুক্ত হওয়ার QR কোড';

  @override
  String get shareNetwork => 'নেটওয়ার্ক';

  @override
  String get sharePassword => 'পাসওয়ার্ড';

  @override
  String get shareOnlyTheseTwo => 'শুধু এই ফোন আর তাঁদের ফোনের জন্য। এটি ইন্টারনেটে যুক্ত নয়।';

  @override
  String get shareLeftWifi => 'এর জন্য আপনার ফোন নিজের Wi-Fi ছেড়ে দিয়েছে। শেয়ার বন্ধ না করা পর্যন্ত Kryfo মোবাইল ডেটা ব্যবহার করে।';

  @override
  String get shareTheyreConnected => 'তাঁরা যুক্ত হয়েছেন';

  @override
  String get shareStepOneHotspot => 'ধাপ 1/2 · আপনার হটস্পট';

  @override
  String get shareTurnOnHotspot => 'আপনার হটস্পট চালু করুন';

  @override
  String get shareOwnLine => 'এই Android সংস্করণে Kryfo নিজে Wi-Fi বানাতে পারে না। সেটিংসে একটি সুইচ মাত্র।';

  @override
  String get shareOpenHotspotSettings => 'হটস্পট সেটিংস খুলুন';

  @override
  String get shareOwnStep2 => 'Wi-Fi হটস্পট চালু করুন';

  @override
  String get shareOwnStep3 => 'Kryfo-তে ফিরে আসুন';

  @override
  String get shareHotspotOn => 'আপনার হটস্পট চালু আছে';

  @override
  String get shareWaitingHotspot => 'আপনার হটস্পটের অপেক্ষায়';

  @override
  String get shareOwnJoinLine => 'তাঁরা নিজেদের Wi-Fi সেটিংস থেকে যুক্ত হন, আপনার সেটিংসে দেখানো নাম আর পাসওয়ার্ড দিয়ে। আপনার মোবাইল ডেটা চালু থাকলে যুক্ত থাকা অবধি তাঁরা তা ব্যবহার করতে পারেন।';

  @override
  String get shareStepTwo => 'ধাপ 2/2 · তাঁদের ক্যামেরা';

  @override
  String get shareScanToDownload => 'ডাউনলোড করতে স্ক্যান করুন';

  @override
  String get shareQrPageLabel => 'Kryfo ডাউনলোডের QR কোড';

  @override
  String shareOrOpen(String link) {
    return 'অথবা খুলুন $link';
  }

  @override
  String get shareWhileOpen => 'এই স্ক্রিন খোলা থাকা অবধি কোডটি কাজ করে।';

  @override
  String shareDownloadsDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ডাউনলোড হয়েছে',
      one: 'ডাউনলোড হয়েছে',
    );
    return '$_temp0';
  }

  @override
  String shareDownloading(int done, int total) {
    final intl.NumberFormat doneNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String doneString = doneNumberFormat.format(done);
    final intl.NumberFormat totalNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'ডাউনলোড হচ্ছে · $doneString / $totalString MB';
  }

  @override
  String get shareReadyNext => 'পরের জনের জন্য তৈরি';

  @override
  String get shareWaitingThem => 'তাঁদের অপেক্ষায়';

  @override
  String get shareTheirsWillShow => 'তাঁদের Kryfo দেখাবে';

  @override
  String get shareCheckTogether => 'একসঙ্গে মিলিয়ে নিন';

  @override
  String get shareKeepOpen => 'তাঁদের শেষ না হওয়া অবধি এই স্ক্রিন খোলা রাখুন।';

  @override
  String get shareStop => 'শেয়ার বন্ধ করুন';

  @override
  String get shareCheckTitle => '4টি শব্দ মিলিয়ে নিন';

  @override
  String get shareSameWords => 'একই *4টি শব্দ?*';

  @override
  String get shareSameOk => '4টি শব্দ গোলমাল ধরতে সাহায্য করে। কপিটি আসল কি না নিশ্চিত হতে নিজের Wi-Fi বা কেবল দিয়ে শেয়ার করুন।';

  @override
  String get shareSameBad => 'আলাদা শব্দ: তাঁদের বলুন এটি ব্যবহার না করে ডিলিট করতে।';

  @override
  String get shareBackToSharing => 'শেয়ারে ফিরে যান';

  @override
  String get shareDoneHead => 'Kryfo *হাতে হাতে গেল*';

  @override
  String shareDoneLine(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString জন আপনার কাছ থেকে পেয়েছেন।',
      one: '$countString জন আপনার কাছ থেকে পেয়েছেন।',
    );
    return '$_temp0 ব্যবহারের আগে তাঁদের 4টি শব্দ মিলিয়ে নিতে বলুন।';
  }

  @override
  String get shareDoneOwn => 'শেয়ার বন্ধ। আপনার হটস্পট এখনও চালু, কাজ শেষে বন্ধ করে দিন।';

  @override
  String get shareNothingKept => 'কে ডাউনলোড করেছেন, তা নিয়ে কিছুই রাখা হয় না।';

  @override
  String get shareWifiOffKept => 'ছোট Wi-Fi আবার বন্ধ। কে ডাউনলোড করেছেন, তা নিয়ে কিছুই রাখা হয় না।';

  @override
  String shareCheckVersionLine(String version) {
    return 'তাঁদের দিকেও Kryfo $version দেখানোর কথা। পুরোনো সংস্করণ? তাঁদের ডিলিট করতে বলুন।';
  }

  @override
  String shareRxVersionLine(String version) {
    return 'এই কপিটি Kryfo $version। আপনার বন্ধুর স্ক্রিনেও একই সংস্করণ দেখানোর কথা।';
  }

  @override
  String sharePageVersion(String version) {
    return 'এটি Kryfo $version। প্রথমবার খুললে এটি একই সংস্করণ দেখায়।';
  }

  @override
  String get sharePageAfter => 'ইনস্টল করার পর ডাউনলোড করা ফাইলটি ডিলিট করুন এবং এই Wi-Fi ভুলে যান।';

  @override
  String get shareDeskOwnUnchecked => 'এখনো অফিসিয়াল রিলিজের সঙ্গে মেলানো হয়নি। Tor যুক্ত হলেই Kryfo এটি যাচাই করে।';

  @override
  String get shareDeskOwnOther => 'অফিসিয়াল রিলিজের সঙ্গে মেলে না, তাই Kryfo এটি দেয় না।';

  @override
  String get shareDeskOwnCheckHead => 'Kryfo শুধু যাচাই করা ইনস্টলার দেয়';

  @override
  String get shareWifiOffKryfoKept => 'ছোট Wi-Fi আবার বন্ধ। কে ডাউনলোড করেছেন, তা নিয়ে Kryfo কিছুই রাখে না।';

  @override
  String get shareShowMyQr => 'আমাকে যোগ করতে আমার QR দেখান';

  @override
  String get shareStopped => 'শেয়ার থেমেছে';

  @override
  String get shareStoppedZero => 'এবার কেউ ডাউনলোড করেননি। ছোট Wi-Fi আবার বন্ধ।';

  @override
  String get shareStoppedZeroOwn => 'এবার কেউ ডাউনলোড করেননি। আপনার হটস্পট এখনও চালু, যখন খুশি সেটিংসে বন্ধ করুন।';

  @override
  String get shareStoppedLeft => 'আপনি শেয়ার স্ক্রিন ছেড়ে গেছেন, তাই Kryfo শেয়ার বন্ধ করেছে। চলমান ডাউনলোড শেষ করার জন্য 2 মিনিট পেয়েছে।';

  @override
  String get shareStoppedLock => 'Kryfo লক হয়েছে, তাই শেয়ার থেমেছে। চলমান ডাউনলোড শেষ করার জন্য 2 মিনিট পেয়েছে।';

  @override
  String get shareStoppedGuess => 'কেউ অনেক বেশি ভুল লিংক চেষ্টা করেছেন, তাই নিরাপত্তার জন্য Kryfo থেমেছে। নতুন কোডের জন্য আবার শুরু করুন।';

  @override
  String get shareStartAgain => 'আবার শুরু করুন';

  @override
  String get shareFailedHead => 'আপনার ফোন Wi-Fi চালু করেনি';

  @override
  String get shareFailedLine => 'আপনার হটস্পট বা অন্য কোনো Wi-Fi শেয়ার আগে থেকে চালু থাকলে এমন হয়। সেটি বন্ধ করে আবার চেষ্টা করুন।';

  @override
  String get shareFileInstead => 'এর বদলে অ্যাপ ফাইল পাঠান';

  @override
  String shareSignedSize(String size) {
    return '$size · Kryfo-র সাইন করা';
  }

  @override
  String get shareFileLine => 'Quick Share আর ব্লুটুথ ইন্টারনেট ছাড়াই চলে। ইনস্টলের পর একসঙ্গে 4টি শব্দ মিলিয়ে নিন।';

  @override
  String get shareChooseApp => 'অ্যাপ বাছুন';

  @override
  String get shareUsbLine => 'স্টিক লাগান বা কার্ড ঢোকান, তারপর বাছুন। Kryfo অ্যাপ ফাইল আর 4টি শব্দ লেখা একটি ছোট নোট সেভ করে।';

  @override
  String get shareUsbNoteHint => '4টি শব্দ আর কীভাবে মিলিয়ে নেবেন';

  @override
  String get shareChooseWhere => 'জায়গা বাছুন';

  @override
  String get shareUsbPlace => 'স্টিক বা কার্ড';

  @override
  String get shareSaveToUsb => 'USB-তে সেভ করুন';

  @override
  String shareCopyingTo(String place) {
    return 'Kryfo কপি হচ্ছে: $place';
  }

  @override
  String get shareKeepPlugged => 'শেষ না হওয়া অবধি লাগিয়ে রাখুন।';

  @override
  String shareSavedTo(String place) {
    return 'সেভ হয়েছে: *$place*';
  }

  @override
  String get shareSavedLater => 'পরে যিনি পাবেন: অ্যাপ ইনস্টল করুন, তারপর দেখুন এর 4টি শব্দ নোটের সঙ্গে মেলে কি না।';

  @override
  String shareNoSpace(String place) {
    return 'যথেষ্ট জায়গা নেই: $place';
  }

  @override
  String shareNoSpaceLine(String need, String free) {
    return 'Kryfo-র সেখানে $need লাগবে। খালি আছে $free।';
  }

  @override
  String get shareSaveFailed => 'Kryfo সেখানে সেভ করতে পারেনি';

  @override
  String get shareSaveFailedLine => 'হয়তো স্টিক বা কার্ড খুলে গেছে। আবার চেষ্টা করুন, বা অন্য জায়গা বাছুন।';

  @override
  String get shareChooseAnother => 'অন্য জায়গা বাছুন';

  @override
  String shareNoteTitle(String version) {
    return 'Android-এর জন্য Kryfo $version';
  }

  @override
  String shareNoteHow(String file) {
    return '$file ইনস্টল করুন, তারপর খুলুন। প্রথমবার খুললে Kryfo 4টি শব্দ দেখায়। সেগুলো হতে হবে:';
  }

  @override
  String get shareNoteSame => 'F-Droid, GitHub আর kryfo.app-এর প্রতিটি কপি এই একই শব্দ দেখায়। আলাদা শব্দ? ব্যবহার করবেন না। ডিলিট করুন।';

  @override
  String shareWordsSaid(String words) {
    return '4টি শব্দ: $words';
  }

  @override
  String get sharePageFriend => 'কেউ আপনার সঙ্গে Kryfo শেয়ার করছেন। ইন্টারনেট লাগবে না।';

  @override
  String sharePageDownload(String size) {
    return 'Kryfo ডাউনলোড করুন · $size';
  }

  @override
  String get sharePageForAndroid => 'Android ফোনের জন্য';

  @override
  String get sharePageForAndroidNewer => 'Android ফোনের জন্য। এই ফাইল নতুন ফোনের জন্য। কোনো পুরোনো ফোন “অ্যাপ ইনস্টল হয়নি” বললে পরে kryfo.app বা F-Droid থেকে Kryfo নিন।';

  @override
  String get sharePageThen => 'তারপর';

  @override
  String get sharePageStep1 => 'ব্রাউজার জিজ্ঞেস করলে রাখুন-এ ট্যাপ করুন';

  @override
  String get sharePageStep2 => 'ফাইল খুলুন আর এই ব্রাউজার থেকে ইনস্টলের অনুমতি দিন';

  @override
  String get sharePageStep3 => 'Kryfo খুলুন আর যিনি শেয়ার করছেন তাঁর সঙ্গে 4টি শব্দ মিলিয়ে নিন';

  @override
  String get sharePageWordsLabel => 'যিনি শেয়ার করছেন তাঁর Kryfo এই 4টি শব্দ দেখায়';

  @override
  String get sharePageWordsLine => 'প্রথমবার খুললে Kryfo এগুলো দেখায়। আলাদা শব্দ? ব্যবহার করবেন না। ডিলিট করুন।';

  @override
  String sharePageVerifier(String start, String end) {
    return 'AppVerifier আছে? ফিঙ্গারপ্রিন্ট শুরু $start দিয়ে, শেষ $end দিয়ে।';
  }

  @override
  String get sharePageIosA => 'এই পেজে Android ফোনের জন্য Kryfo আছে।';

  @override
  String get sharePageIosB => 'iPhone শুধু App Store থেকে অ্যাপ ইনস্টল করতে পারে।';

  @override
  String get shareRxIsReal => 'এটি কি আসল Kryfo?';

  @override
  String get shareRxCompare => 'এই *4টি শব্দ* মিলিয়ে নিন';

  @override
  String get shareRxLine => 'যিনি শেয়ার করেছেন তিনিও একই 4টি শব্দ দেখছেন। এগুলো গোলমাল ধরতে সাহায্য করে। কপিটি আসল কি না নিশ্চিত হতে আপনার বন্ধুর নিজের Wi-Fi বা কেবল দিয়ে নিন।';

  @override
  String get shareRxSigned => 'F-Droid, GitHub আর kryfo.app-এর প্রতিটি Android কপিতে একই শব্দ';

  @override
  String get shareRxDifferent => 'আলাদা শব্দ? ব্যবহার করবেন না। ডিলিট করে আবার Kryfo নিন।';

  @override
  String get shareRxTheyDont => 'মেলেনি';

  @override
  String get shareRxTheyMatch => 'মিলেছে';

  @override
  String get shareRxWelcome => '*Kryfo*-তে স্বাগতম';

  @override
  String get shareRxWelcomeLine => 'শব্দগুলো মিলেছে। চলুন সেট আপ করি।';

  @override
  String get shareRxSetUp => 'Kryfo সেট আপ করুন';

  @override
  String get shareGiveOfflinePc => 'এই কম্পিউটার থেকে অফলাইনে দিন';

  @override
  String get shareKryfoWindows => 'Windows-এর জন্য Kryfo';

  @override
  String get shareKryfoLinux => 'Linux-এর জন্য Kryfo';

  @override
  String get shareKryfoAndroid => 'Android ফোনের জন্য Kryfo';

  @override
  String get shareDeskPickLine => 'কাছের মানুষদের Kryfo দিন, সরাসরি এই কম্পিউটার থেকে। কোনো অ্যাপ স্টোর নয়, মাঝে কেউ নেই।';

  @override
  String get shareDeskSmallWifi => 'একটি ছোট Wi-Fi বানান';

  @override
  String get shareDeskSmallHintWin => 'শুধু এই কম্পিউটার আর তাঁদের জন্য, পাবলিক জায়গায় সবচেয়ে নিরাপদ উপায়। Windows না পারলে আমরা এর হটস্পট সেটিংস খুলে দিই।';

  @override
  String get shareDeskSmallHintLinux => 'শুধু এই কম্পিউটার আর তাঁদের জন্য, পাবলিক জায়গায় সবচেয়ে নিরাপদ উপায়।';

  @override
  String get shareDeskLan => 'এই Wi-Fi বা নেটওয়ার্কে';

  @override
  String get shareDeskLanHint => 'অন্য কম্পিউটারের জন্য। তাঁরা লিংক খোলেন, তারপর ডাউনলোড করেন।';

  @override
  String get shareDeskLanPhones => 'Android ফোন এটি পায় ছোট Wi-Fi বা USB স্টিক থেকে, তাই এই নেটওয়ার্কের কেউ ফাইলটি বদলাতে পারে না।';

  @override
  String get shareDeskLanPhonesUsb => 'Android ফোন এটি পায় USB স্টিক থেকে, তাই এই নেটওয়ার্কের কেউ ফাইলটি বদলাতে পারে না।';

  @override
  String get sharePageAndroidLan => 'এই কম্পিউটার Android-এর Kryfo দেয় শুধু নিজের Wi-Fi বা USB স্টিকে, তাই শেয়ার করা নেটওয়ার্কের কেউ ফাইলটি বদলাতে পারে না। আপনার বন্ধুর কাছে এর একটি চেয়ে নিন।';

  @override
  String get shareDeskReplaceHead => 'একই নামের ফাইল বদলে দেবেন?';

  @override
  String get shareDeskReplaceLine => 'এই ফোল্ডারে এই নামের ফাইল আগে থেকেই আছে। Kryfo-র কপিগুলো সেগুলোর জায়গা নেবে।';

  @override
  String get shareDeskReplace => 'বদলে দিন';

  @override
  String get shareDeskUsb => 'USB স্টিক বা ফোল্ডারে সেভ করুন';

  @override
  String get shareDeskWhat => 'এই কম্পিউটার যা শেয়ার করে';

  @override
  String get shareDeskReady => 'তৈরি';

  @override
  String get shareDeskNoCopy => 'এই কম্পিউটারে এখনো ইনস্টলারের কপি নেই';

  @override
  String get shareDeskAndroidRow => 'Android ফোন';

  @override
  String get shareDeskAndroidGet => 'এখনো এই কম্পিউটারে নেই। Tor দিয়ে একবার নিয়ে নিন।';

  @override
  String get shareDeskMakingLine => 'শুধু এই কম্পিউটার আর তাঁদের ফোনের জন্য। কয়েক সেকেন্ড।';

  @override
  String get shareDeskOnlyTwo => 'শুধু এই কম্পিউটার আর তাঁদের ফোনের জন্য। এটি ইন্টারনেটে যুক্ত নয়।';

  @override
  String get shareDeskOnlineLine => 'শুধু এই কম্পিউটার আর তাঁদের ফোনের জন্য। যুক্ত থাকা অবধি তাঁরা এই কম্পিউটারের ইন্টারনেট ব্যবহার করতে পারেন।';

  @override
  String get shareDeskLeftWifi => 'এর জন্য এই কম্পিউটার নিজের Wi-Fi ছেড়েছে। শেয়ার করা থামালে আবার যুক্ত হবে।';

  @override
  String get shareDeskStepWin => 'ধাপ 2-এর 1 · Windows হটস্পট';

  @override
  String get shareDeskTurnOnWin => 'Windows-এ মোবাইল হটস্পট চালু করুন';

  @override
  String get shareDeskWinLine => 'এই কম্পিউটারের Wi-Fi Kryfo-র জন্য নেটওয়ার্ক বানাতে পারে না। Windows পারে, একটি সুইচে।';

  @override
  String get shareDeskWinStep2 => 'মোবাইল হটস্পট চালু করুন';

  @override
  String get shareDeskWinOn => 'মোবাইল হটস্পট চালু আছে';

  @override
  String get shareDeskWinWaiting => 'মোবাইল হটস্পটের অপেক্ষায়';

  @override
  String get shareDeskWinJoin => 'Windows সেখানে যে নাম আর পাসওয়ার্ড দেখায়, তা দিয়ে তাঁরা যুক্ত হন। এই কম্পিউটার অনলাইনে থাকলে যুক্ত থাকা অবধি তাঁরা এর ইন্টারনেট ব্যবহার করতে পারেন।';

  @override
  String get shareDeskOnWifi => 'এই Wi-Fi-তে';

  @override
  String get shareDeskFirewall => 'Kryfo-কে এই নেটওয়ার্কে যেতে দেবে কি না, Windows জিজ্ঞেস করে। প্রাইভেট নেটওয়ার্ক বেছে নিন।';

  @override
  String get shareDeskOnlyNetwork => 'শুধু এই নেটওয়ার্কে। ইন্টারনেট থেকে পৌঁছানো যায় না।';

  @override
  String get shareDeskOnlySmall => 'শুধু এই ছোট Wi-Fi-তে।';

  @override
  String get shareDeskNewLink => 'প্রতিবার এটি খুললে লিংক নতুন হয়।';

  @override
  String get shareDeskPublicHint => 'ক্যাফে বা অন্য পাবলিক Wi-Fi-তে বরং ছোট Wi-Fi বানান বা USB স্টিক নিন।';

  @override
  String get shareDeskPublicHintUsb => 'ক্যাফে বা অন্য পাবলিক Wi-Fi-তে বরং USB স্টিক নিন।';

  @override
  String get shareDeskCanGet => 'তাঁরা যা পেতে পারেন · 4টি শব্দ মিলিয়ে নিন';

  @override
  String shareDeskStartsWith(String command, String hex) {
    return '$command শুরু হয় $hex দিয়ে';
  }

  @override
  String get shareDeskSameAndroid => 'F-Droid, GitHub আর kryfo.app-এর প্রতিটি Android কপিতে একই শব্দ';

  @override
  String shareDeskPhonesSee(String name) {
    return 'লিংক খোলা ফোনে দেখায় \"এই কম্পিউটারে শুধু $name আছে\"।';
  }

  @override
  String get shareDeskKeepOpen => 'তাঁদের শেষ না হওয়া অবধি এই উইন্ডো খোলা রাখুন।';

  @override
  String get shareDeskBlockedHead => 'অন্য ডিভাইসটি এই কম্পিউটারে পৌঁছাতে পারছে না';

  @override
  String get shareDeskBlockedWin => 'দেখুন দুজনেই একই Wi-Fi-তে আছেন কি না। Windows Kryfo নিয়ে জিজ্ঞেস করলে প্রাইভেট নেটওয়ার্কে অনুমতি দিন।';

  @override
  String get shareDeskBlockedLinux => 'এই কম্পিউটারের ফায়ারওয়াল হয়তো Kryfo আটকাচ্ছে। অনুমতি দিন, বা USB স্টিক নিন।';

  @override
  String get shareDeskUseUsb => 'বরং USB স্টিক নিন';

  @override
  String get shareDeskUseUsbShort => 'USB স্টিক নিন';

  @override
  String get shareDeskPublicHead => 'এই নেটওয়ার্কে শেয়ার করা যায় না';

  @override
  String get shareDeskPublicLine => 'এখানে এই কম্পিউটারে ইন্টারনেট থেকে পৌঁছানো যায়, তাই Kryfo এখানে পেজ খোলে না। বরং ছোট Wi-Fi বানান বা USB স্টিক নিন।';

  @override
  String get shareDeskPublicLineUsb => 'এখানে এই কম্পিউটারে ইন্টারনেট থেকে পৌঁছানো যায়, তাই Kryfo এখানে পেজ খোলে না। বরং USB স্টিক নিন।';

  @override
  String get shareDeskOfflineHead => 'এই কম্পিউটার কোনো নেটওয়ার্কে নেই';

  @override
  String get shareDeskOfflineLine => 'কোনো Wi-Fi-তে যুক্ত হন, ছোট Wi-Fi বানান, বা USB স্টিক নিন।';

  @override
  String get shareDeskOfflineLineUsb => 'কোনো Wi-Fi বা নেটওয়ার্কে যুক্ত হন, বা USB স্টিক নিন।';

  @override
  String get shareDeskFailedHead => 'এই কম্পিউটার Wi-Fi চালু করেনি';

  @override
  String get shareDeskFailedLine => 'এর Wi-Fi হয়তো ব্যস্ত বা বন্ধ। আবার চেষ্টা করুন, বা এই Wi-Fi-তেই শেয়ার করুন।';

  @override
  String get shareDeskNoPageHead => 'Kryfo তার পেজ খুলতে পারেনি';

  @override
  String get shareDeskNoPageLine => 'আবার চেষ্টা করুন। বারবার হলে USB স্টিক নিন।';

  @override
  String get shareDeskPageOff => 'পেজ বন্ধ, তার পোর্টও বন্ধ।';

  @override
  String get shareDeskWinOffLine => 'Kryfo-র পেজ বন্ধ। কাজ শেষ হলে Windows সেটিংসে মোবাইল হটস্পট বন্ধ করুন।';

  @override
  String get shareDeskStoppedZero => 'এবার কেউ ডাউনলোড করেননি। পেজ বন্ধ, তার পোর্টও বন্ধ।';

  @override
  String get shareDeskUsbLine => 'কী সেভ হবে বেছে নিন, তারপর স্টিক বা ফোল্ডার। সঙ্গে 4টি শব্দের একটি ছোট নোট যায়।';

  @override
  String get shareDeskNoteHint => '4টি শব্দ আর হ্যাশ কমান্ড';

  @override
  String get shareDeskTotal => 'মোট';

  @override
  String get shareDeskChooseFolder => 'ফোল্ডার বেছে নিন';

  @override
  String get shareDeskOpenFolder => 'ফোল্ডার খুলুন';

  @override
  String get shareDeskSavedLater => 'পরে যিনি পাবেন: চালানোর আগে ফাইলের 4টি শব্দ বা হ্যাশ নোটের সঙ্গে মিলিয়ে নিন।';

  @override
  String get shareDeskSpaceFewer => 'একটি ফাইলের টিক তুলে দিন বা অন্য জায়গা বেছে নিন।';

  @override
  String get shareDeskSpaceOther => 'অন্য জায়গা বেছে নিন।';

  @override
  String get shareDeskPickFewer => 'কম ফাইল বেছে নিন';

  @override
  String shareDeskNoteTitle(String version) {
    return 'Kryfo $version, অফলাইনে হাতবদল';
  }

  @override
  String get shareDeskNoteCheck => 'ফাইল চালানো বা ইনস্টল করার আগে মিলিয়ে নিন। কম্পিউটার ফাইলের SHA-256 হ্যাশ নিচের অক্ষরগুলো দিয়েই শুরু হয়। Android ফাইল Kryfo প্রথমবার খুললে তার 4টি শব্দ দেখায়।';

  @override
  String get shareDeskNoCopyHead => 'এই কম্পিউটারে এখনো এর ইনস্টলারের কপি নেই';

  @override
  String get shareDeskNoCopyWin => 'সেটআপ ফাইল দিয়ে ইনস্টল করলে Kryfo একটি কপি রাখে। Zip আর পুরোনো ইনস্টলে তা থাকে না।';

  @override
  String get shareDeskNoCopyLinux => 'install.sh-কে যে tar.gz থেকে এটি এসেছে সেটি দিলে Kryfo একটি কপি রাখে।';

  @override
  String get shareDeskStillAndroid => 'তবু এটি Android ফোনের জন্য Kryfo দিতে পারে।';

  @override
  String get shareDeskGetAndroidLine => 'Tor দিয়ে নিয়ে নিলে এটি Android ফোনের জন্য Kryfo দিতে পারে।';

  @override
  String get shareDeskGetAndroid => 'Android সংস্করণ নিন';

  @override
  String get shareDeskOtherTitle => 'অন্য সংস্করণগুলো নিন';

  @override
  String get shareDeskOtherHead => 'এগুলো *Tor দিয়ে* নিন';

  @override
  String get shareDeskOtherHeadRunning => '*Tor দিয়ে* নেওয়া হচ্ছে';

  @override
  String get shareDeskOtherLine => 'Kryfo-র রিলিজ পেজ থেকে। প্রতিটি ফাইল রাখার আগে Kryfo-র চেকসাম আর সাইনিং কি দিয়ে মিলিয়ে দেখা হয়।';

  @override
  String get shareDeskOtherKeep => 'এর মধ্যে আপনি Kryfo ব্যবহার করে যেতে পারেন।';

  @override
  String get shareDeskOtherTor => 'শুধু এই Kryfo সংস্করণের ফাইল। কিছুই নিজে থেকে শুরু হয় না।';

  @override
  String shareDeskAlready(String size) {
    return 'আগে থেকেই এই কম্পিউটারে · $size';
  }

  @override
  String get shareDeskAndroidMost => 'Android · বেশিরভাগ ফোন';

  @override
  String get shareDeskAndroidOlder => 'Android · পুরোনো ফোন';

  @override
  String get shareDeskMostHint => 'ছোট ফাইল, বেশিরভাগ ফোনের জন্য';

  @override
  String get shareDeskChecked => 'মিলিয়ে দেখা';

  @override
  String get shareDeskNext => 'পরেরটি';

  @override
  String get shareDeskNotKept => 'রাখা হয়নি';

  @override
  String get shareDeskConnecting => 'Tor দিয়ে যুক্ত হচ্ছে';

  @override
  String shareDeskOf(int done, String total) {
    return '$total-এর মধ্যে $done';
  }

  @override
  String get shareDeskFetchSig => 'Kryfo-র সাইন করা নয়, তাই মুছে ফেলা হয়েছে';

  @override
  String get shareDeskFetchHash => 'Kryfo-র চেকসামের সঙ্গে মেলেনি, তাই মুছে ফেলা হয়েছে';

  @override
  String get shareDeskFetchSpace => 'এই কম্পিউটারে যথেষ্ট জায়গা নেই';

  @override
  String get shareDeskFetchNet => 'সংযোগ কেটে গেছে। যেখানে থেমেছিল সেখান থেকে চালাতে আবার চেষ্টা করুন।';

  @override
  String get shareDeskStoppedGetting => 'থামানো হয়েছে। যেখানে থেমেছিল সেখান থেকে চালাতে আবার চেষ্টা করুন।';

  @override
  String get shareDeskGetThem => 'নিন';

  @override
  String get shareDeskStopGetting => 'নেওয়া থামান';

  @override
  String sharePageDownloadNamed(String name, String size) {
    return '$name ডাউনলোড করুন · $size';
  }

  @override
  String get sharePageAlsoHere => 'এখানে আরও আছে:';

  @override
  String get sharePageBeforeRun => 'চালানোর আগে';

  @override
  String get sharePageCheckPs => 'PowerShell-এ ফাইলটি মিলিয়ে নিন:';

  @override
  String get sharePageCheckTerm => 'টার্মিনালে ফাইলটি মিলিয়ে নিন:';

  @override
  String sharePageHashStarts(String hex) {
    return 'হ্যাশ শুরু হয় $hex দিয়ে। আপনার বন্ধুর স্ক্রিনেও তা-ই দেখায়, এই 4টি শব্দের সঙ্গে:';
  }

  @override
  String get sharePageSmartScreen => 'Windows বলতে পারে এটি আপনার PC রক্ষা করেছে। \"আরও তথ্য\" বেছে নিন, তারপর \"তবুও চালান\"।';

  @override
  String get sharePageDiffStart => 'শুরু আলাদা? চালাবেন না। মুছে ফেলুন।';

  @override
  String sharePageOnlyComputer(String name) {
    return 'এই কম্পিউটারে শুধু $name আছে।';
  }

  @override
  String get sharePageAskAndroid => 'আপনার বন্ধুকে বলুন আগে Android সংস্করণ নিতে, বা অ্যাপ ফাইলটি অন্যভাবে পাঠাতে।';

  @override
  String get shareRxBadHead => 'এই কপি ব্যবহার করবেন না';

  @override
  String get shareRxBadLine => 'এখনই ডিলিট করুন। তারপর kryfo.app, F-Droid বা ভরসার কারও কাছ থেকে Kryfo নিন।';

  @override
  String get shareRxDelete => 'এই অ্যাপ ডিলিট করুন';

  @override
  String get shareRxCompareAgain => 'আবার মিলিয়ে দেখুন';

  @override
  String get shareRxRedHead => 'এই কপি Kryfo-র সাইন করা নয়';

  @override
  String get shareRxRedLine => 'এর 4টি শব্দ Kryfo-র নয়। ব্যবহার করবেন না। ডিলিট করে আবার Kryfo নিন।';

  @override
  String shareRxRedCard(String words) {
    return 'Kryfo-র নিজের শব্দ $words, F-Droid, GitHub আর kryfo.app-এর প্রতিটি কপিতে।';
  }

  @override
  String get shareAppFile => 'অ্যাপ ফাইল পাঠান';

  @override
  String get shareWordsAskLine => 'তাঁদের Kryfo যে 4টি শব্দ দেখায় তা পড়ে শোনাতে বলুন। এগুলো আপনার।';

  @override
  String mediaSetPhotosSaved(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$nটি ছবি সেভ হয়েছে',
      one: '$nটি ছবি সেভ হয়েছে',
    );
    return '$_temp0';
  }

  @override
  String mediaSetVideosSaved(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$nটি ভিডিও সেভ হয়েছে',
      one: '$nটি ভিডিও সেভ হয়েছে',
    );
    return '$_temp0';
  }

  @override
  String mediaSetItemsSaved(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$nটি ছবি ও ভিডিও সেভ হয়েছে',
    );
    return '$_temp0';
  }

  @override
  String mediaSetSavedSome(String saved, String total) {
    return '$totalটির মধ্যে $savedটি সেভ হয়েছে। বাকিগুলো সেভ করতে ভিউয়ারে খুলুন।';
  }

  @override
  String photoQualityAbout(String size) {
    return 'প্রায় $size';
  }

  @override
  String get voiceHowTitle => 'কীভাবে কাজ করে';

  @override
  String get voiceHowWhat => 'ভয়েস মেসেজ লেখায় বদলে যায়, প্রতিটির ঠিক নিচে পড়তে পারবেন।';

  @override
  String get voiceHowHere => 'সবকিছু এই ফোনেই চলে, ইন্টারনেট না থাকলেও। আপনি যা শোনেন তা কোথাও পাঠানো হয় না।';

  @override
  String get voiceHowHereDesk => 'সবকিছু এই কম্পিউটারেই চলে, ইন্টারনেট না থাকলেও। আপনি যা শোনেন তা কোথাও পাঠানো হয় না।';

  @override
  String voiceHowSize(String size) {
    return 'স্পিচ মডেল Whisper প্রায় $size। এর জন্যই ইন্টারনেট ছাড়া অনেক ভাষা বুঝতে পারে। একবারই ডাউনলোড হয়, আপনি না বদলালে শুধু Wi-Fi-তে।';
  }

  @override
  String voiceHowDelete(String model) {
    return 'মুছতে, $model-এর পাশের ডাস্টবিনে ট্যাপ করুন। আগে তৈরি ট্রান্সক্রিপ্ট থেকে যাবে।';
  }

  @override
  String deskCatchUpOne(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$nটি নতুন মেসেজ',
      one: '$nটি নতুন মেসেজ',
    );
    return '$_temp0';
  }

  @override
  String deskCatchUpMany(int count, String m, String c) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$cটি চ্যাটে $mটি নতুন মেসেজ',
    );
    return '$_temp0';
  }

  @override
  String get desktopCloseRow => 'উইন্ডো বন্ধ করলে';

  @override
  String get desktopCloseKeep => 'চলতে থাকুক';

  @override
  String get desktopCloseQuit => 'Kryfo বন্ধ হোক';

  @override
  String get desktopCloseKeepLine => 'Kryfo ট্রে-তে থাকে, মেসেজ আসতে থাকে।';

  @override
  String get desktopCloseQuitLine => 'Kryfo বন্ধ হয়ে যায়। আবার খুললে মেসেজ আসবে।';

  @override
  String get desktopStartRowWindows => 'Windows চালু হলে Kryfo চালু হোক';

  @override
  String get shareInChat => 'Kryfo চ্যাটে পাঠান';

  @override
  String get shareInChatHint => 'Kryfo-র সর্বশেষ সংস্করণ আছে এমন পরিচিতিকে, যিনি এটি হাতে হাতে দিতে পারেন';

  @override
  String get shareChatLimit => 'ফাইল সর্বোচ্চ 50 MB। শুধু Kryfo-র নিজের অ্যাপ ফাইল এর বেশি হতে পারে।';

  @override
  String shareChatAppTitle(String version) {
    return 'Android-এর জন্য Kryfo $version';
  }

  @override
  String get shareChatAppPlain => 'Android-এর জন্য Kryfo';

  @override
  String get shareChatNeedsLatest => 'Kryfo-র সর্বশেষ সংস্করণ লাগবে';

  @override
  String shareChatNeedsLatestLine(String name) {
    return 'এটি পেতে $name-এর Kryfo-র সর্বশেষ সংস্করণ লাগবে। আপডেটের পরে আবার চেষ্টা করুন।';
  }

  @override
  String get shareChatUnknown => 'তাঁরা মেসেজ পাঠালে Kryfo তাঁদের সংস্করণ দেখতে পায়';

  @override
  String shareChatUnknownLine(String name) {
    return '$name আপনাকে মেসেজ পাঠালে Kryfo দেখতে পায় তাঁর কোন সংস্করণ আছে। তারপর আবার চেষ্টা করুন।';
  }

  @override
  String get shareChatCantTake => 'তাদের Kryfo অ্যাপ ফাইল নিতে পারে না';

  @override
  String get shareChatOnPhone => 'এটি আপনার ফোনে খুলুন';

  @override
  String get shareChatNotSent => 'Kryfo এই কপির সাইন নিশ্চিত করতে পারেনি, তাই এটি এখানেই থাকছে।';

  @override
  String shareChatSending(int done, int total) {
    return 'পাঠানো হচ্ছে · $done / $total MB';
  }

  @override
  String shareChatDownload(String size) {
    return 'ডাউনলোড · $size';
  }

  @override
  String shareChatProgress(int done, int total) {
    return '$done / $total MB';
  }

  @override
  String shareChatNoSpace(String need, String free) {
    return 'যথেষ্ট জায়গা নেই। $need লাগবে, খালি আছে $free।';
  }

  @override
  String shareChatWords(String words) {
    return 'এর 4টি শব্দ: $words';
  }

  @override
  String get shareChatSave => 'সেভ করুন';

  @override
  String get shareChatPass => 'হাতে হাতে দিন';

  @override
  String get shareChatInstallLine => 'সেভ করা ফাইল আপনার Files অ্যাপ থেকে ইনস্টল হয়।';

  @override
  String get shareChatRefused => 'এই ফাইলটি Kryfo-র সাইন করা ছিল না, তাই Kryfo এটি মুছে দিয়েছে।';

  @override
  String get linkConfirmTitle => 'আপনার ফোনে নিশ্চিত করুন';

  @override
  String get linkConfirmLine => 'আপনার ফোনে Kryfo খুলুন। এই কম্পিউটার এখনও লিংক করা আছে বলে ফোন নিশ্চিত করলে আপনার মেসেজ এখান থেকে যাবে।';

  @override
  String get devicesLinkOwnWarning => 'শুধু আপনার নিজের এবং আপনার সামনে থাকা কম্পিউটারই লিংক করুন। যাকে লিংক করবেন সে আপনার সব মেসেজ পড়তে ও পাঠাতে পারবে।';

  @override
  String get devicesNewComputerNotice => 'নতুন কম্পিউটার লিংক হয়েছে';

  @override
  String get devicesNewComputerShade => 'এটি আপনার মেসেজ পড়তে ও পাঠাতে পারে। এটি আপনার না হলে Kryfo খুলে সরিয়ে দিন।';

  @override
  String get notesSyncedWithDevices => 'আপনার ডিভাইসগুলোর সাথে সিঙ্ক করা';

  @override
  String pcUpdateReadyTitle(String version) {
    return 'Kryfo $version প্রস্তুত';
  }

  @override
  String get pcUpdateReadyLine => 'ডাউনলোড ও যাচাই হয়েছে। আপডেট করতে Kryfo আবার চালু হবে।';

  @override
  String get pcUpdateNow => 'আপডেট করুন';

  @override
  String get pcUpdateLater => 'পরে';

  @override
  String get pcUpdateRefused => 'এই ডাউনলোড স্বাক্ষরিত রিলিজের সঙ্গে মেলেনি, তাই কিছুই ইনস্টল হয়নি। ডাউনলোড পেজ থেকে Kryfo নিন।';

  @override
  String get pcUpdateNoFolder => 'Kryfo এখানে নিজের ফোল্ডার আপডেট করতে পারে না। নতুন সংস্করণ ডাউনলোড পেজে আছে।';

  @override
  String get pcUpdateCouldNotStart => 'আপডেট শুরু করা যায়নি। একটু পরে আবার চেষ্টা করুন।';

  @override
  String get findNameRow => '@name দিয়ে খুঁজুন';

  @override
  String get findNameRowLine => 'কাউকে তাদের সর্বজনীন নাম দিয়ে খুঁজুন';

  @override
  String get findNameHint => 'name';

  @override
  String get findNameShort => 'অন্তত ৩টি অক্ষর বা সংখ্যা লিখুন';

  @override
  String get settingsCantStop => 'Kryfo যা আটকাতে পারে না';

  @override
  String get cantStopLede => 'Kryfo-র প্রতিটি ফিচার যা বলে তা-ই করে। প্রতিটি কোথায় শেষ হয়, তা এখানে আছে।';

  @override
  String get cantStopShotsHead => 'চ্যাট, গ্রুপ আর রুমে স্ক্রিনশট আটকানো';

  @override
  String get cantStopShotsA11y => 'যে অ্যাপগুলোকে আপনি স্ক্রিন পড়ার অনুমতি দিয়েছেন (অ্যাক্সেসিবিলিটি অ্যাপ), সেগুলো এখনও চ্যাট পড়তে পারে।';

  @override
  String get cantStopShotsMod => 'রুট করা বা বদলানো ফোন, অথবা আটকানো উপেক্ষা করতে বদলানো Kryfo-র কপি।';

  @override
  String get cantStopShotsDesk => 'Linux কম্পিউটারে স্ক্রিনশট আটকানো যায় না। Windows-এ AI ও স্ক্রিনশট আটকান এটা সামলায়।';

  @override
  String get cantStopAiHead => 'AI ও স্ক্রিনশট আটকান';

  @override
  String get cantStopAiA11y => 'Android 8 থেকে 13-এ, যে অ্যাপগুলোকে আপনি স্ক্রিন অ্যাক্সেস দিয়েছেন (অ্যাক্সেসিবিলিটি), সেগুলো এখনও Kryfo পড়তে পারে। Android 14 থেকে শুধু TalkBack-এর মতো আসল অ্যাক্সেসিবিলিটি টুলই পারে।';

  @override
  String get cantStopAiGemini => 'Gemini-এর নতুন স্ক্রিন অটোমেশন (Android 16, কিছু Pixel ও Galaxy ফোন) শুধু আপনার বেছে নেওয়া অ্যাপে কাজ করে, আর Kryfo সেগুলোর একটি নয়। আমরা এখনও এটা পরীক্ষা করতে পারিনি।';

  @override
  String get cantStopAiKeyboard => 'আপনার কিবোর্ড অ্যাপ আপনি যা টাইপ করেন তা দেখে, অন্য সব অ্যাপের মতো Kryfo-তেও। এমন কিবোর্ড ব্যবহার করুন যাকে আপনি বিশ্বাস করেন।';

  @override
  String get cantStopAiDesk => 'Windows-এ Recall আর স্ক্রিন ক্যাপচার আটকানো থাকে। Linux এগুলো আটকাতে পারে না।';

  @override
  String get cantStopIconHead => 'অ্যাপের আইকন লুকানো';

  @override
  String get cantStopIconApps => 'আপনার ফোনের অন্য অ্যাপগুলো এখনও দেখতে পারে যে Kryfo ইনস্টল করা আছে।';

  @override
  String get cantStopIconAndroid => 'Android-এর নিজের ডায়ালগ আর প্রম্পটে এর নাম দেখা যেতে পারে।';

  @override
  String get cantStopDeviceHead => 'লিংক করা ডিভাইস সরানো';

  @override
  String get cantStopDeviceKept => 'যে ডিভাইসে কেউ কারসাজি করেছে, সেটিতে আগে থেকে থাকা মেসেজগুলো থেকে যেতে পারে।';

  @override
  String get cantStopCleanHead => 'ছবি আর ভিডিও পরিষ্কার করা';

  @override
  String get cantStopCleanMarks => 'অদৃশ্য ওয়াটারমার্ক আর ক্যামেরা সেন্সরের নিজস্ব ছাপ ছবিতে থেকে যায়।';

  @override
  String get cantStopCleanShown => 'ছবিতে যা দেখা যায় (মুখ, জায়গা, প্রতিফলন) তা-ও থেকে যায়।';

  @override
  String get cantStopPassHead => 'কম্পিউটারে পাসফ্রেজ';

  @override
  String get cantStopPassGuess => 'যে Kryfo-র ফোল্ডার কপি করে, সে নিজের কম্পিউটারে পাসফ্রেজ চেষ্টা করে দেখতে পারে। চার বা তার বেশি এলোমেলো শব্দ টিকে থাকে; ছোট পাসফ্রেজ টেকে না।';

  @override
  String get cantStopOnSite => 'kryfo.app-এ পড়ুন';

  @override
  String get trayVideoDeskLine => 'কম্পিউটার থেকে ভিডিও পূর্ণ মানে যায়।';

  @override
  String get fileNeedsTor => 'বড় ফাইল Tor দিয়ে যায়। Tor যুক্ত হলে পাঠাতে এতে ট্যাপ করুন।';

  @override
  String get shareKryfoOlder => 'পুরোনো ফোনের জন্য Kryfo';

  @override
  String get sharePickFirst => 'প্রথমটি বেছে নিন। ইনস্টল না হলে অন্যটি চেষ্টা করুন।';

  @override
  String shareNameSize(String name, String size) {
    return '$name · $size';
  }

  @override
  String shareGetFirst(String size) {
    return 'আগে এটি নিন · $size';
  }

  @override
  String get shareOlderHint => 'যেসব ফোনে প্রথমটি ইনস্টল হয় না';

  @override
  String get shareFetchSpacePhone => 'এই ফোনে যথেষ্ট জায়গা নেই';

  @override
  String shareGetFirstAbout(String size) {
    return 'আগে এটি নিন · প্রায় $size';
  }

  @override
  String get nameOfferTitle => 'একটি @name নিন';

  @override
  String get nameOfferLine => 'যাতে লোকে নাম দিয়ে আপনাকে যোগ করতে পারে';

  @override
  String get nameOfferYours => 'আপনার @name';

  @override
  String handleRemoveLock(Object handle) {
    return '৩০ দিন কেউ @$handle নিতে পারবে না।';
  }

  @override
  String handleRemoved(Object handle) {
    return '@$handle সরানো হয়েছে';
  }

  @override
  String get handleListOff => 'বন্ধ: আপনার পুরো @name লিখে লোকে এখনও আপনাকে যোগ করতে পারবে।';

  @override
  String get handleListOn => 'চালু: সার্চে কেউ এর অংশ লিখলে আপনার @name দেখা যাবে।';

  @override
  String get handleTakeBack => 'আপনি সম্প্রতি এটি ছেড়েছেন। শুধু আপনিই এটি ফিরিয়ে নিতে পারবেন।';

  @override
  String get contactWhoTheyAre => 'ইনি কে';

  @override
  String get contactWordsAreTheirs => 'এঁর তিনটি শব্দ। নিরাপত্তা নম্বর প্রমাণ করে যে ইনিই তিনি।';
}
