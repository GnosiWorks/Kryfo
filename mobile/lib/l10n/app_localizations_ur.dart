// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Urdu (`ur`).
class AppLocalizationsUr extends AppLocalizations {
  AppLocalizationsUr([String locale = 'ur']) : super(locale);

  @override
  String get atmosphereNone => 'کوئی نہیں';

  @override
  String get atmosphereEmber => 'انگارہ';

  @override
  String get atmosphereDusk => 'شام';

  @override
  String get atmosphereMoss => 'کائی';

  @override
  String get atmosphereRose => 'گلاب';

  @override
  String get atmosphereDots => 'نقطے';

  @override
  String get atmosphereGrid => 'جالی';

  @override
  String get atmosphereWaves => 'لہریں';

  @override
  String get atmosphereDoodle => 'خاکے';

  @override
  String get atmosphereRain => 'بارش';

  @override
  String get atmosphereLateNight => 'رات گئے';

  @override
  String get atmosphereWarmAfternoon => 'گرم دوپہر';

  @override
  String get atmosphereSnow => 'برف';

  @override
  String get atmosphereDesert => 'صحرا';

  @override
  String get atmospherePaper => 'کاغذ';

  @override
  String get accentYellow => 'پیلا';

  @override
  String get accentGrey => 'سرمئی';

  @override
  String get accentPurple => 'جامنی';

  @override
  String get accentLime => 'لیموں';

  @override
  String get accentVelvet => 'مخمل';

  @override
  String get accentBlue => 'نیلا';

  @override
  String get appearancePreview => 'اس رنگ میں آپ کی چیٹس کی جھلک';

  @override
  String get appearanceSampleIn => 'آج رات کا پروگرام پکا ہے نا؟';

  @override
  String get appearanceSampleOut => 'ہاں۔ آٹھ بجے، وہی پرانی جگہ۔';

  @override
  String get appearanceSampleButton => 'جواب دیں';

  @override
  String get appearanceAccentHint => 'بٹن، آپ کے اپنے پیغامات اور لنک یہ رنگ لیتے ہیں۔ ایپ کا آئیکن پیلا ہی رہتا ہے۔';

  @override
  String get appearanceChatWallpaper => 'چیٹ وال پیپر';

  @override
  String get appearanceEveryChat => 'ہر چیٹ';

  @override
  String get appearanceWallpaperHint => 'کسی چیٹ کا اپنا وال پیپر، جو اس کے مینو سے لگایا جائے، پہلے آتا ہے۔ تصویریں اسی فون پر رہتی ہیں، آپ کی چیٹس کے ساتھ انکرپٹڈ۔';

  @override
  String get appearanceWallpaperHintDesk => 'کسی چیٹ کا اپنا وال پیپر، جو اس کے مینو سے لگایا جائے، پہلے آتا ہے۔ تصویریں اسی کمپیوٹر پر رہتی ہیں، آپ کی چیٹس کے ساتھ انکرپٹڈ۔';

  @override
  String get backupThatPassphraseDoesNot => 'یہ پاس فریز اس فائل کو نہیں کھولتا';

  @override
  String get backupThatFileIsNot => 'یہ فائل Kryfo کا بیک اپ نہیں ہے';

  @override
  String get backupThisBackupIsFrom => 'یہ بیک اپ Kryfo کے نئے ورژن کا ہے۔ ایپ اپ ڈیٹ کریں، پھر دوبارہ کوشش کریں';

  @override
  String get backupThisFileIsDamaged => 'یہ فائل خراب ہے اور پڑھی نہیں جا سکتی';

  @override
  String get backupTheRestoreStoppedPartway => 'بحالی ادھوری رہ گئی';

  @override
  String get backupCouldNotMakeThe => 'کلید نہیں بن سکی';

  @override
  String get contactCardMessageMeOn => 'مجھے پیغام بھیجیں';

  @override
  String get contactCardScanToAdd => 'مجھے شامل کرنے کے لیے اسے Kryfo سے اسکین کریں۔\nاس کے علاوہ یہ کارڈ آپ کے بارے میں کچھ نہیں جانتا۔';

  @override
  String contactCardMessageMeOnKryfo(Object haloId) {
    return 'Kryfo پر مجھے پیغام بھیجیں · $haloId';
  }

  @override
  String get contactStatusBlocked => 'بلاک شدہ';

  @override
  String get contactStatusKeysVerifiedInPerson => 'کلیدوں کی آمنے سامنے تصدیق';

  @override
  String get contactStatusWaitingInRequests => 'درخواستوں میں منتظر';

  @override
  String get deliveryModeAlwaysOn => 'ہمیشہ آن';

  @override
  String get deliveryModeCheckIns => 'وقفے وقفے سے جانچ';

  @override
  String get deliveryModeThroughAHelperApp => 'مددگار ایپ کے ذریعے';

  @override
  String get deliveryModeNotYet => 'ابھی نہیں';

  @override
  String get deliveryModeJustNow => 'ابھی ابھی';

  @override
  String deliveryModeMinAgo(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString منٹ پہلے',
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
      other: '$countString گھنٹے پہلے',
      one: '$countString گھنٹہ پہلے',
    );
    return '$_temp0';
  }

  @override
  String get deliveryModeYesterday => 'کل';

  @override
  String deliveryModeDaysAgo(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString دن پہلے',
      one: '$countString دن پہلے',
    );
    return '$_temp0';
  }

  @override
  String get deliveryModeConnected => 'جڑا ہوا';

  @override
  String get deliveryModeConnecting => 'جڑ رہا ہے';

  @override
  String get deliveryModeNotConnected => 'جڑا ہوا نہیں';

  @override
  String get deliveryModeCheckingNow => 'ابھی جانچ ہو رہی ہے';

  @override
  String deliveryModeLastCheckIn(Object agoLine) {
    return 'آخری جانچ $agoLine';
  }

  @override
  String get deliveryModeNoCheckInYet => 'ابھی کوئی جانچ نہیں ہوئی';

  @override
  String deliveryModeConnectedNow(Object last) {
    return 'ابھی جڑا ہوا · $last';
  }

  @override
  String deliveryModeConnecting2(Object last) {
    return 'جڑ رہا ہے · $last';
  }

  @override
  String get deliveryModeNoCheckInYet2 => 'ابھی کوئی جانچ نہیں ہوئی';

  @override
  String deliveryModeLastChecked(Object agoLine) {
    return 'آخری بار جانچا گیا $agoLine';
  }

  @override
  String get deliveryModeAHelperApp => 'ایک مددگار ایپ';

  @override
  String deliveryModeWokenByNoWake(Object who) {
    return 'جگانے والا $who · ابھی تک نہیں جگایا';
  }

  @override
  String deliveryModeWokenByLastWake(Object who, Object agoLine) {
    return 'جگانے والا $who · آخری بار جگایا $agoLine';
  }

  @override
  String get introBudgetTomorrow => 'کل';

  @override
  String introBudgetInDays(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString دن میں',
      one: '$countString دن میں',
    );
    return '$_temp0';
  }

  @override
  String get introBudgetInAnHour => 'ایک گھنٹے میں';

  @override
  String introBudgetInHours(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString گھنٹوں میں',
      one: '$countString گھنٹے میں',
    );
    return '$_temp0';
  }

  @override
  String get introBudgetInAFewMinutes => 'چند منٹ میں';

  @override
  String get lockStateUnlockKryfo => 'Kryfo ان لاک کریں';

  @override
  String get appInvalidUri => 'غلط uri';

  @override
  String appBundleError(Object e) {
    return 'بنڈل کی خرابی: $e';
  }

  @override
  String appAlreadySaved(Object parsed) {
    return 'پہلے سے سیو ہے: $parsed';
  }

  @override
  String appLongWindow(Object line) {
    return '$line لمبا وقفہ';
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
      other: '$pString صفحات',
      one: '$pString صفحہ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      e,
      locale: localeName,
      other: '$eString ایونٹس',
      one: '$eString ایونٹ',
    );
    return '$line ($subsString میں سے $heldString، کنیکٹ $c سیکنڈ، $_temp0، $_temp1)';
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
      other: '$pString صفحات',
      one: '$pString صفحہ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      e,
      locale: localeName,
      other: '$eString ایونٹس',
      one: '$eString ایونٹ',
    );
    return '$line (کنیکٹ $c سیکنڈ، $_temp0، $_temp1)';
  }

  @override
  String appSDropped(Object host, Object secs) {
    return '$host $secs سیکنڈ بعد ٹوٹ گیا';
  }

  @override
  String appS(Object host, Object secs) {
    return '$host $secs سیکنڈ';
  }

  @override
  String get appTorWouldNotWake => 'Tor نہیں جاگا';

  @override
  String get appCheckStarted => 'شروع ہوا';

  @override
  String get appTorNotReadyIn => 'Tor 75 سیکنڈ میں تیار نہیں ہوا';

  @override
  String get appOk => 'ٹھیک ہے';

  @override
  String get appOkNoRelayBegan => 'ٹھیک ہے، کوئی ریلے شروع نہیں ہوا';

  @override
  String get appNoRelayReached => 'کسی ریلے تک رسائی نہیں ہوئی';

  @override
  String get appOkCapped => 'ٹھیک ہے، حد پر رک گیا';

  @override
  String appSBy(Object how, int secs, String why) {
    final intl.NumberFormat secsNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String secsString = secsNumberFormat.format(secs);

    String _temp0 = intl.Intl.selectLogic(
      why,
      {
        'push': '$how، $secsString سیکنڈ، پُش سے',
        'other': '$how، $secsString سیکنڈ، جاب سے',
      },
    );
    return '$_temp0';
  }

  @override
  String get appAnAttachmentCouldNot => 'ایک اٹیچمنٹ اس فون پر سیو نہیں ہو سکی';

  @override
  String get appAnAttachmentCouldNotDesk => 'ایک اٹیچمنٹ اس کمپیوٹر پر سیو نہیں ہو سکی';

  @override
  String get appGroup2 => 'گروپ';

  @override
  String get appVoiceMessage => 'صوتی پیغام';

  @override
  String get appPhoto => 'تصویر';

  @override
  String get appNewRequest => 'نئی درخواست';

  @override
  String get appSomeoneYouHaveNot => 'کسی ایسے شخص نے آپ کو لکھا ہے جسے آپ نے شامل نہیں کیا';

  @override
  String appRequestFrom(String name) {
    return '$name نے آپ کو لکھا ہے';
  }

  @override
  String get appSettingUpYourKeys => 'آپ کی کلیدیں تیار ہو رہی ہیں';

  @override
  String get appOpeningYourChats => 'آپ کی چیٹس کھل رہی ہیں';

  @override
  String get appStartingTor => 'Tor شروع ہو رہا ہے';

  @override
  String get appTimedMessagesAreNot => 'مٹنے والے پیغامات نہیں مٹ رہے۔ Kryfo دوبارہ شروع کریں';

  @override
  String get appVoiceMessage2 => 'صوتی پیغام';

  @override
  String appYou(Object body) {
    return 'آپ: $body';
  }

  @override
  String get appThisRoomHasAlready => 'اس روم کی مدت پہلے ہی ختم ہو چکی ہے';

  @override
  String get appYouAreAlreadyIn => 'آپ پہلے سے اس روم میں ہیں';

  @override
  String get appCouldNotMakeA => 'روم کی کلید نہیں بن سکی';

  @override
  String appJoined(Object linkName) {
    return '$linkName میں شامل ہو گئے';
  }

  @override
  String get roomJoinWaitingToJoin => 'شامل ہونے کا انتظار';

  @override
  String get roomJoinNotAnswering => 'جواب نہیں دے رہا';

  @override
  String roomJoinWaitingFor(Object room) {
    return '$room کی طرف سے اندر آنے دینے کا انتظار…';
  }

  @override
  String get roomJoinWaitingLine => 'اندر آنے کے بعد آپ یہاں لکھ سکیں گے۔';

  @override
  String get roomJoinNoAnswer => 'یہ روم جواب نہیں دے رہا۔';

  @override
  String get roomJoinMayHaveEnded => 'شاید یہ ختم ہو چکا ہے۔';

  @override
  String get roomJoinFullShort => 'روم بھرا ہوا';

  @override
  String get roomJoinFull => 'یہ روم بھرا ہوا ہے۔';

  @override
  String get roomJoinFullLine => 'ابھی کوئی جگہ خالی نہیں۔ بعد میں دوبارہ کوشش کریں، یا جس نے لنک دیا ہے اس سے پوچھیں۔';

  @override
  String get appBooting => 'شروع ہو رہا ہے...';

  @override
  String get appSettingUpYourIdentity => 'آپ کی پہچان تیار ہو رہی ہے...';

  @override
  String get appAddSomeone => 'کسی کو شامل کریں';

  @override
  String get appScanTheirCodeOr => 'ان کا کوڈ اسکین کریں، یا جو انہوں نے دیا ہے وہ پیسٹ کریں: ایک لنک، ایک @یوزر نیم، یا روم کا لنک۔';

  @override
  String get appScanTheirCodeOrDesk => 'جو انہوں نے دیا ہے وہ پیسٹ کریں: ایک لنک، ایک @یوزر نیم، یا روم کا لنک۔';

  @override
  String get appScanTheirCode => 'ان کا کوڈ اسکین کریں';

  @override
  String get appAKryfoLinkA => 'Kryfo لنک، روم کا لنک یا ‎@name';

  @override
  String get appAddThem => 'شامل کریں';

  @override
  String get appEveryWayToAdd => 'کسی کو شامل کرنے کے سب طریقے';

  @override
  String get appShowYourCodeSend => 'اپنا کوڈ دکھائیں، لنک بھیجیں، یوزر نیم لیں';

  @override
  String get appHelloFromTheOther => 'دوسری طرف سے سلام';

  @override
  String get appIdentityRestored => 'پہچان بحال ہو گئی';

  @override
  String get appIdentityCreated => 'پہچان بن گئی';

  @override
  String get appStartingTor30s => 'Tor شروع ہو رہا ہے (~30 سیکنڈ)...';

  @override
  String get appScanOrImportA => 'پہلے کسی پیئر کو اسکین یا امپورٹ کریں';

  @override
  String get appEncryptingSending30s => 'انکرپٹ کر کے بھیجا جا رہا ہے (~30 سیکنڈ)...';

  @override
  String get appTapStartListeningFirst => 'پہلے سننا شروع کریں پر ٹیپ کریں';

  @override
  String get appYourKryfo => 'آپ کا Kryfo';

  @override
  String get appUriCopied => 'uri کاپی ہو گیا';

  @override
  String get appCopyUri => 'uri کاپی کریں';

  @override
  String get appAddAKryfo => 'ایک Kryfo شامل کریں';

  @override
  String get appScanQr => 'QR اسکین کریں';

  @override
  String get appPairingCode => 'جوڑنے کا کوڈ';

  @override
  String get appOrPaste => '- یا پیسٹ کریں -';

  @override
  String get commonCancel => 'منسوخ';

  @override
  String get appImport => 'امپورٹ';

  @override
  String get appDev => 'ڈیو';

  @override
  String get appYourKryfo2 => 'آپ کا Kryfo:';

  @override
  String get appRestoredFromDisk => 'ڈسک سے بحال ہوا';

  @override
  String get appStartListening => 'سننا شروع کریں';

  @override
  String get appListening => 'سن رہا ہے';

  @override
  String get appShowMyQr => 'میرا QR دکھائیں';

  @override
  String get appImportPeer => 'پیئر امپورٹ کریں';

  @override
  String get appPeer => 'پیئر:';

  @override
  String get appMessageWillBeEncrypted => 'پیغام (انکرپٹ کیا جائے گا)';

  @override
  String get appEncryptSend => 'انکرپٹ کر کے بھیجیں';

  @override
  String appStatus(Object status) {
    return 'حالت: $status';
  }

  @override
  String get appSpeedPrivacy => 'رفتار اور پرائیویسی →';

  @override
  String get appDisableAppLock => 'ایپ لاک بند کریں؟';

  @override
  String get appThePinWillBe => 'PIN ہٹا دیا جائے گا۔ جس کے پاس بھی آپ کا فون ہو وہ اسے کھولتے ہی Kryfo دیکھ لے گا۔';

  @override
  String get appDisable => 'بند کریں';

  @override
  String get appAppLockOn => 'ایپ لاک · آن →';

  @override
  String get appAppLockOff => 'ایپ لاک · آف →';

  @override
  String get appTorIsOff => 'Tor بند ہے';

  @override
  String get appConnectedRoutedThrough3 => 'جڑا ہوا · 3 ریلے سے ہو کر';

  @override
  String get appReadyToChatAddressFinishing => 'چیٹ کے لیے تیار · پتہ مکمل ہو رہا ہے';

  @override
  String get appTor => 'Tor';

  @override
  String get appTorIsOffTurn => 'Tor بند ہے۔ نجی طور پر جڑنے کے لیے اسے آن کریں۔';

  @override
  String get appTheFirstConnectionTakes => 'پہلی بار جڑنے میں ایک دو منٹ لگتے ہیں جب Tor ایک نجی راستہ بناتا ہے۔ اس کے بعد یہ یاد رکھا جاتا ہے، اس لیے بعد میں Kryfo کھولنا بہت تیز ہوتا ہے۔';

  @override
  String get appTorNoRelayYet => 'Tor چل رہا ہے، لیکن ابھی کوئی ریلے جواب نہیں دے رہا۔ Kryfo کوشش جاری رکھتا ہے، اور جب تک کوئی جواب نہ دے پیغامات یہیں انتظار کرتے ہیں۔';

  @override
  String get appRelayAndFastModes => 'تیز موڈ Tor کو چھوڑ دیتا ہے اور جلدی ہے۔ یہ سیٹنگز میں رفتار اور پرائیویسی کے تحت ہے، اور بتاتا ہے کہ اس کی کیا قیمت ہے۔';

  @override
  String get appOffline => 'آف لائن';

  @override
  String get appTorOff => 'Tor بند';

  @override
  String get appTorReady => 'Tor تیار';

  @override
  String get appConnecting2 => 'جڑ رہا ہے';

  @override
  String get appWaitingForARelay => 'ریلے کا انتظار';

  @override
  String appStartingTorPct(Object pct) {
    return 'Tor شروع ہو رہا ہے · $pct';
  }

  @override
  String get appGettingNewMessages => 'نئے پیغامات آ رہے ہیں';

  @override
  String mediaProgressPausedOfWaitingFor(Object count, Object count2) {
    return 'رکا ہوا · $count2 میں سے $count · باقی کا انتظار';
  }

  @override
  String mediaProgressReceivingMedia(Object v) {
    return 'میڈیا آ رہا ہے · $v';
  }

  @override
  String get mediaProgressCancelSending => 'بھیجنا منسوخ کریں';

  @override
  String get metaReaderEndsBeforeItShould => 'وقت سے پہلے ختم ہو جاتا ہے';

  @override
  String get metaReaderCouldNotBeRead => 'پڑھا نہیں جا سکا';

  @override
  String get metaReaderExifThatCannotBe => 'EXIF جو پڑھا نہیں جا سکتا';

  @override
  String get metaReaderSamsungTrailer => 'samsung ٹریلر';

  @override
  String metaReaderChunk(Object type) {
    return 'حصہ $type';
  }

  @override
  String get metaReaderExifFlagSet => 'EXIF نشان لگا ہوا';

  @override
  String get metaReaderXmpFlagSet => 'XMP نشان لگا ہوا';

  @override
  String metaReaderAppBlock(Object id) {
    return 'ایپ بلاک $id';
  }

  @override
  String get metaReaderUuidBox => 'uuid باکس';

  @override
  String metaReaderBox(Object printable) {
    return '$printable باکس';
  }

  @override
  String get metaReaderAttachedData => 'منسلک ڈیٹا';

  @override
  String metaReaderItem(Object printable) {
    return '$printable آئٹم';
  }

  @override
  String get miuiAutostartAlreadyAllowedToRun => 'بیک گراؤنڈ میں چلنے کی اجازت پہلے سے ہے';

  @override
  String get miuiAutostartLetKryfoRunIn => 'Kryfo کو بیک گراؤنڈ میں چلنے دیں';

  @override
  String get miuiAutostartYourPhonePausesApps => 'آپ کا فون بیٹری بچانے کے لیے ایپس روک دیتا ہے۔ چھوٹ کے بغیر Kryfo بند ہونے پر پیغامات وصول نہیں کر سکتا۔';

  @override
  String get commonAllow => 'اجازت دیں';

  @override
  String get commonSkip => 'چھوڑیں';

  @override
  String get miuiAutostartOpenSettings => 'سیٹنگز کھولیں';

  @override
  String get miuiAutostartCouldnTOpenIt => 'کھل نہیں سکا۔ فون کی سیٹنگز میں autostart تلاش کریں';

  @override
  String get batteryGuideHuawei => 'Huawei اور Honor خود سنبھالی جانے والی ایپس بند کر دیتے ہیں۔ اگلی اسکرین پر Kryfo تلاش کریں، Manage automatically بند کریں، اور Auto-launch، Secondary launch اور Run in background آن رہنے دیں۔';

  @override
  String get batteryGuideOppo => 'Oppo اور Realme بیک گراؤنڈ میں ایپس روک دیتے ہیں۔ اگلی اسکرین پر Kryfo تلاش کریں اور Auto launch کی اجازت دیں۔ Battery میں بھی اس کے لیے بیک گراؤنڈ سرگرمی کی اجازت دیں۔';

  @override
  String get batteryGuideVivo => 'Vivo بیک گراؤنڈ میں ایپس روک دیتا ہے۔ اگلی اسکرین پر Kryfo تلاش کریں اور اسے بیک گراؤنڈ میں شروع ہونے کی اجازت دیں۔ Battery میں بھی اس کے لیے زیادہ بیک گراؤنڈ پاور کے استعمال کی اجازت دیں۔';

  @override
  String get batteryGuideSamsung => 'Samsung ان ایپس کو سلا دیتا ہے جنہیں وہ غیر استعمال شدہ سمجھتا ہے۔ اگلی اسکرین پر Background usage limits کھولیں اور Kryfo کو Never sleeping apps میں شامل کریں۔';

  @override
  String get batteryGuideOnePlus => 'OnePlus بیک گراؤنڈ میں ایپس روک دیتا ہے۔ اگلی اسکرین پر Kryfo تلاش کریں اور Auto launch کی اجازت دیں۔ Battery میں اسے Don\'t optimize پر رکھیں۔';

  @override
  String get batteryGuideXiaomiTitle => 'Kryfo چلتا رکھیں';

  @override
  String get batteryGuideXiaomi => 'Xiaomi بیک گراؤنڈ میں ایپس روک دیتا ہے، autostart آن ہونے پر بھی۔ پیغامات آتے رہنے کے لیے:';

  @override
  String get batteryGuideXiaomiStep1 => 'Autostart: Kryfo کے لیے اسے آن کریں۔';

  @override
  String get batteryGuideXiaomiStep2 => 'Battery saver: Kryfo کو No restrictions پر رکھیں۔';

  @override
  String get batteryGuideXiaomiStep3 => 'Recent apps: Kryfo کو دبائے رکھیں اور لاک پر ٹیپ کریں، تاکہ Clear all اور فون کی صفائی اسے چلتا رہنے دیں۔';

  @override
  String get batteryGuideXiaomiAfter => 'اگر پھر بھی فون Kryfo کو روک دے تو جب تک آپ اسے دوبارہ نہ کھولیں کچھ نہیں آئے گا۔';

  @override
  String get notificationsNewEncryptedMessagesFrom => 'آپ کے رابطوں کی طرف سے نئے انکرپٹڈ پیغامات';

  @override
  String get notificationsNewMessage => 'نیا پیغام';

  @override
  String get notificationsNewEncryptedMessagesFromYourContacts => 'آپ کے رابطوں کی طرف سے نئے انکرپٹڈ پیغامات';

  @override
  String get notificationsNewMessage2 => 'نیا پیغام';

  @override
  String get notificationsSomeone => 'کوئی';

  @override
  String get notificationsEncrypted => 'انکرپٹڈ';

  @override
  String get rooms24h => '24 گھنٹے';

  @override
  String roomsD(Object inDays) {
    return '$inDays دن';
  }

  @override
  String roomsH(Object inHours) {
    return '$inHours گھنٹے';
  }

  @override
  String get rooms24Hours => '24 گھنٹے';

  @override
  String roomsDays(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString دن',
      one: '$countString دن',
    );
    return '$_temp0';
  }

  @override
  String get roomsAnHour => 'ایک گھنٹہ';

  @override
  String get roomsAboutAnHour => 'تقریباً ایک گھنٹہ';

  @override
  String roomsHours(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString گھنٹے',
      one: '$countString گھنٹہ',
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
      other: 'تقریباً $countString گھنٹے',
      one: 'تقریباً $countString گھنٹہ',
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
      other: '$countString منٹ',
      one: '$countString منٹ',
    );
    return '$_temp0';
  }

  @override
  String get roomsAMinute => 'ایک منٹ';

  @override
  String get roomsExpired => 'مدت ختم';

  @override
  String roomsDH(Object inDays, Object h) {
    return '$inDays دن $h گھنٹے';
  }

  @override
  String roomsHM(Object inHours, Object m) {
    return '$inHours گھنٹے $m منٹ';
  }

  @override
  String roomsM(Object inMinutes) {
    return '$inMinutes منٹ';
  }

  @override
  String scamShieldGivesUsedName(Object shown) {
    return 'خود کو $shown بتاتا ہے، یہ نام یہاں پہلے سے کسی کا ہے';
  }

  @override
  String scamShieldWarning(Object noticed) {
    return '$noticed۔ جن لوگوں سے آپ کبھی نہیں ملے انہیں پیسے یا کوڈ نہ بھیجیں۔';
  }

  @override
  String get scamShieldAsksForSecret => 'کوڈ، PIN یا ریکوری الفاظ مانگتا ہے';

  @override
  String get scamShieldAsksForMoneyFast => 'جلدی میں پیسے مانگتا ہے';

  @override
  String get scamShieldPromisesProfit => 'آسان منافع کا وعدہ کرتا ہے';

  @override
  String get scamShieldClaimsSupport => 'کہتا ہے کہ Kryfo یا کسی سپورٹ ٹیم کی طرف سے ہے';

  @override
  String get scamShieldDismiss => 'ہٹائیں';

  @override
  String scamShieldNameMatchesYourContact(Object shown) {
    return 'نام آپ کے رابطے $shown سے ملتا ہے';
  }

  @override
  String get scamShieldLinksToALookalike => 'کسی مشہور سائٹ جیسی دکھنے والی نقلی سائٹ کا لنک';

  @override
  String get commonBack => 'واپس';

  @override
  String get archivedArchived => 'آرکائیو';

  @override
  String get archivedCount0 => 'کوئی';

  @override
  String get archivedCount1 => 'ایک';

  @override
  String get archivedCount2 => 'دو';

  @override
  String get archivedCount3 => 'تین';

  @override
  String get archivedCount4 => 'چار';

  @override
  String get archivedCount5 => 'پانچ';

  @override
  String get archivedCount6 => 'چھ';

  @override
  String get archivedCount7 => 'سات';

  @override
  String get archivedCount8 => 'آٹھ';

  @override
  String get archivedCount9 => 'نو';

  @override
  String get archivedCount10 => 'دس';

  @override
  String get archivedChatRestingHereIt => 'چیٹ یہاں آرام کر رہی ہے۔ جب تک وہ نہ لکھیں خاموش رہتی ہے، پھر سب سے اوپر واپس آ جاتی ہے۔';

  @override
  String get archivedChatsRestingHere => 'چیٹس یہاں آرام کر رہی ہیں۔ جب تک کوئی نہ لکھے خاموش رہتی ہیں، پھر سب سے اوپر واپس آ جاتی ہیں۔';

  @override
  String get archivedNothingArchived => 'کچھ بھی آرکائیو نہیں';

  @override
  String get archivedArchivedChatsAreStill => 'آرکائیو کی گئی چیٹس بھی اینڈ ٹو اینڈ انکرپٹڈ رہتی ہیں';

  @override
  String get archivedUnarchive => 'آرکائیو سے نکالیں';

  @override
  String get avatarPickerThePeopleYouMessage => 'جن لوگوں کو آپ پیغام بھیجتے ہیں وہ بھی یہ دیکھتے ہیں';

  @override
  String get avatarPickerBackToYourInitial => 'اپنے ابتدائی حرف پر واپس';

  @override
  String get avatarPickerThatOneIsYours => 'یہ آپ کا ہے';

  @override
  String get avatarPickerPickAFace => 'ایک چہرہ چنیں';

  @override
  String get commonSave => 'سیو کریں';

  @override
  String get backupPassphraseMustBeAt => 'پاس فریز کم از کم 12 حروف کا ہونا چاہیے';

  @override
  String backupPassphraseAtLeast(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'کم از کم $countString حروف';
  }

  @override
  String get backupPassphrasesDonTMatch => 'پاس فریز ایک جیسے نہیں';

  @override
  String get backupBackupSavedKeepThe => 'بیک اپ سیو ہو گیا · پاس فریز سنبھال کر رکھیں';

  @override
  String get backupKryfoBackup => 'Kryfo بیک اپ';

  @override
  String get backupYourEncryptedKryfoBackup => 'آپ کا انکرپٹڈ Kryfo بیک اپ۔ یہ فائل اور اپنا پاس فریز سنبھال کر رکھیں۔ بحالی کے لیے دونوں چاہئیں۔';

  @override
  String get backupBackUpKryfo => 'Kryfo کا بیک اپ لیں';

  @override
  String get backupBackUp => 'بیک اپ لیں';

  @override
  String get backupACopyToKeep => 'رکھنے کے لیے ایک کاپی۔ یہ فون ویسے ہی چلتا رہے گا۔';

  @override
  String get backupACopyToKeepDesk => 'رکھنے کے لیے ایک کاپی۔ یہ کمپیوٹر ویسے ہی چلتا رہے گا۔';

  @override
  String get backupMoveToAnotherDevice => 'کسی اور ڈیوائس پر منتقل کریں';

  @override
  String get backupTheFileTakesThis => 'فائل یہ پہچان اپنے ساتھ لے جاتی ہے۔ فائل بنتے ہی یہ فون رک جاتا ہے: یہاں کچھ نیا نہیں آتا، اور یہاں سے بھیجا گیا کچھ کسی تک نہیں پہنچتا۔';

  @override
  String get backupTheFileTakesThisDesk => 'فائل یہ پہچان اپنے ساتھ لے جاتی ہے۔ فائل بنتے ہی یہ کمپیوٹر رک جاتا ہے: یہاں کچھ نیا نہیں آتا، اور یہاں سے بھیجا گیا کچھ کسی تک نہیں پہنچتا۔';

  @override
  String get backupOneEncryptedFileYour => 'ایک انکرپٹڈ فائل: آپ کی پہچان، آپ کے رابطے، ہر پیغام، اور ہر تصویر، صوتی نوٹ اور فائل۔ دوسری ڈیوائس پر پاس فریز کے ساتھ اسے امپورٹ کریں۔ جب تک ایسا نہ کریں، آپ ارادہ بدل کر اسی فون پر رہ سکتے ہیں۔';

  @override
  String get backupOneEncryptedFileYourIdentityYour => 'ایک انکرپٹڈ فائل: آپ کی پہچان، آپ کے رابطے، ہر پیغام، اور ہر تصویر، صوتی نوٹ اور فائل جو اس وقت اس فون پر ہے۔ آج کے بعد جو کہا جائے وہ اس میں نہیں ہوگا، اس لیے ضرورت ہو تو ایک اور بنائیں۔ بحالی کے لیے فائل اور پاس فریز دونوں چاہئیں۔';

  @override
  String get backupOneEncryptedFileYourIdentityYourDesk => 'ایک انکرپٹڈ فائل: آپ کی پہچان، آپ کے رابطے، ہر پیغام، اور ہر تصویر، صوتی نوٹ اور فائل جو اس وقت اس کمپیوٹر پر ہے۔ آج کے بعد جو کہا جائے وہ اس میں نہیں ہوگا، اس لیے ضرورت ہو تو ایک اور بنائیں۔ بحالی کے لیے فائل اور پاس فریز دونوں چاہئیں۔';

  @override
  String get backupPassphrase => 'پاس فریز';

  @override
  String get backupConfirmPassphrase => 'پاس فریز کی تصدیق کریں';

  @override
  String backupWriting(Object progress) {
    return 'لکھا جا رہا ہے… $progress';
  }

  @override
  String get backupSaveComesAfter => 'تیار ہونے پر آپ چنیں گے کہ اسے کہاں سیو کرنا ہے۔';

  @override
  String get backupSaving => 'سیو ہو رہا ہے…';

  @override
  String backupSavedIn(String place) {
    return 'بیک اپ $place میں سیو ہو گیا · پاس فریز سنبھال کر رکھیں';
  }

  @override
  String get backupNotSaved => 'بیک اپ سیو نہیں ہوا۔ فائل ابھی یہیں ہے۔';

  @override
  String get backupNotSavedNoSpace => 'جہاں آپ نے سیو کرنا چاہا وہاں کافی جگہ نہیں تھی۔ فائل ابھی یہیں ہے، اس لیے کوئی اور جگہ چنیں یا جگہ خالی کریں۔';

  @override
  String get backupShareInstead => 'اس کے بجائے شیئر کریں';

  @override
  String get backupSavedUnchecked => 'بیک اپ سیو ہو گیا، لیکن Kryfo کاپی کو جانچ نہیں سکا';

  @override
  String get backupHandedOver => 'بیک اپ آپ کی چنی ہوئی ایپ کو دے دیا گیا · دیکھ لیں کہ پہنچ گیا';

  @override
  String get backupMoveReachedTitle => 'کیا فائل آپ کے نئے فون تک پہنچ گئی؟';

  @override
  String get backupMoveReachedTitleDesk => 'کیا فائل آپ کی نئی ڈیوائس تک پہنچ گئی؟';

  @override
  String get backupMoveReachedLine => 'جب تک وہاں اسے کھول نہ لیں یہ فون رکھیں۔';

  @override
  String get backupMoveReachedLineDesk => 'جب تک وہاں اسے کھول نہ لیں یہ کمپیوٹر رکھیں۔';

  @override
  String get backupFinishTheMove => 'منتقلی مکمل کریں';

  @override
  String get backupNotYet => 'ابھی نہیں';

  @override
  String get backupCreating => 'بن رہا ہے…';

  @override
  String get backupMakeTheFileAnd => 'فائل بنائیں اور منتقل کریں';

  @override
  String get backupCreateBackup => 'بیک اپ بنائیں';

  @override
  String get backupNotMade => 'بیک اپ نہیں بن سکا۔ دوبارہ کوشش کریں۔';

  @override
  String get backupNoSpace => 'اس فون پر بیک اپ بنانے کے لیے کافی خالی جگہ نہیں۔ کچھ جگہ خالی کریں اور دوبارہ کوشش کریں۔';

  @override
  String get backupNoSpaceDesk => 'اس کمپیوٹر پر بیک اپ بنانے کے لیے کافی خالی جگہ نہیں۔ کچھ جگہ خالی کریں اور دوبارہ کوشش کریں۔';

  @override
  String get commonPhoneFull => 'فون میں جگہ ختم ہو گئی ہے۔ کچھ جگہ خالی کریں، پھر دوبارہ کوشش کریں۔';

  @override
  String get commonPhoneFullDesk => 'اس کمپیوٹر میں جگہ ختم ہو گئی ہے۔ کچھ جگہ خالی کریں، پھر دوبارہ کوشش کریں۔';

  @override
  String get backupHiddenNotIn => 'چھپی چیٹس اس میں نہیں ہیں۔';

  @override
  String get backupHiddenIncluded => 'آپ کی چھپی چیٹس بھی اس میں ہیں۔';

  @override
  String get backupMoveHiddenStay => 'چھپی چیٹس اسی فون پر رہتی ہیں اور اسی کے ساتھ مٹا دی جاتی ہیں۔';

  @override
  String get backupMoveHiddenStayDesk => 'چھپی چیٹس اسی کمپیوٹر پر رہتی ہیں اور اسی کے ساتھ مٹا دی جاتی ہیں۔';

  @override
  String get backupHiddenGone => 'Kryfo لاک ہونے پر آپ کی چھپی چیٹس بند ہو گئیں۔ انہیں ان کے PIN سے کھولیں اور وہیں سے بیک اپ لیں۔';

  @override
  String get blockedBlocked => 'بلاک شدہ';

  @override
  String get blockedNoOneIsBlocked => 'کوئی بلاک نہیں';

  @override
  String get commonUnblock => 'ان بلاک کریں';

  @override
  String get bridgesConnected => 'جڑا ہوا';

  @override
  String get bridgesFromTheTorProject => 'Tor Project سے';

  @override
  String get bridgesPasteFromClipboard => 'کلپ بورڈ سے پیسٹ کریں';

  @override
  String bridges1LineSaved(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString لائنیں سیو ہوئیں',
      one: '$countString لائن سیو ہوئی',
    );
    return '$_temp0';
  }

  @override
  String get bridgesWhenYouAskFor => 'جب آپ بریجز مانگتے ہیں تو Tor Project آپ کا پتہ دیکھتا ہے۔ یہ عام بات ہے: Tor Browser اور ہر Tor ایپ اسی طرح بریجز لیتی ہے، اور اس سے انہیں بس اتنا پتہ چلتا ہے کہ کسی نے بریجز مانگے۔ آپ کی چیٹس کے بارے میں کچھ نہیں۔';

  @override
  String get cameraNoCameraOnThis => 'اس فون میں کیمرا نہیں';

  @override
  String get cameraCameraNotAvailable => 'کیمرا دستیاب نہیں';

  @override
  String get cameraCameraPermissionIsOff => 'کیمرے کی اجازت بند ہے';

  @override
  String get cameraOpenSettings => 'سیٹنگز کھولیں';

  @override
  String get cameraCouldNotStripThat => 'اس تصویر سے معلومات نہیں ہٹائی جا سکیں، اس لیے اسے چھوڑ دیا';

  @override
  String get cameraNoPhotoCameOut => 'کوئی تصویر نہیں بنی';

  @override
  String get cameraCouldNotStartRecording => 'ریکارڈنگ شروع نہیں ہو سکی';

  @override
  String get cameraTheRecordingWasLost => 'ریکارڈنگ ضائع ہو گئی';

  @override
  String get cameraACopyIsIn => 'ایک کاپی آپ کی تصویروں میں ہے';

  @override
  String get cameraCouldNotSaveA => 'اس فون پر کاپی سیو نہیں ہو سکی';

  @override
  String get cameraTooLongForA => 'پیغام کے لیے بہت لمبی · زیادہ سے زیادہ 50 MB';

  @override
  String get cameraNeverSavedToYour => 'آپ کی تصویروں میں کبھی سیو نہیں ہوتی';

  @override
  String get cameraNoExifNeverSaved => 'EXIF نہیں، آپ کی تصویروں میں کبھی سیو نہیں ہوتی';

  @override
  String get cameraRec => 'ریک';

  @override
  String get cameraSwitchCamera => 'کیمرا بدلیں';

  @override
  String get cameraStopRecording => 'ریکارڈنگ روکیں';

  @override
  String get cameraStartRecording => 'ریکارڈنگ شروع کریں';

  @override
  String get cameraTakeAPhoto => 'تصویر لیں';

  @override
  String get cameraKeepACopy => 'ایک کاپی رکھیں';

  @override
  String get cameraUseThis => 'یہ استعمال کریں';

  @override
  String get chatYouAreOfflineThis => 'آپ آف لائن ہیں · دوبارہ جڑنے پر یہ خود چلا جائے گا';

  @override
  String get chatStillConnectingToTor => 'ابھی Tor سے جڑ رہا ہے · یہ خود چلا جائے گا';

  @override
  String chatS(Object seconds) {
    return '$seconds سیکنڈ';
  }

  @override
  String chatM(Object seconds) {
    return '$seconds منٹ';
  }

  @override
  String chatH(Object seconds) {
    return '$seconds گھنٹے';
  }

  @override
  String chatD(Object seconds) {
    return '$seconds دن';
  }

  @override
  String get chat0s => '0 سیکنڈ';

  @override
  String chatHM(Object h, Object m) {
    return '$h گھنٹے $m منٹ';
  }

  @override
  String chatMS(Object m, Object s) {
    return '$m منٹ $s سیکنڈ';
  }

  @override
  String chatS2(Object s) {
    return '$s سیکنڈ';
  }

  @override
  String get chatNewMessages => 'نئے پیغامات';

  @override
  String chatEarlierMessagesArrived(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString پرانے پیغامات آئے',
      one: '$countString پرانا پیغام آیا',
    );
    return '$_temp0';
  }

  @override
  String get chatUnsave => 'سیو سے ہٹائیں';

  @override
  String get chatForward => 'آگے بھیجیں';

  @override
  String get commonShare => 'شیئر کریں';

  @override
  String get commonCopied => 'کاپی ہو گیا';

  @override
  String get commonCopy => 'کاپی کریں';

  @override
  String get chatUnpin => 'ان پن کریں';

  @override
  String get chatPin => 'پن کریں';

  @override
  String get chatStopSending => 'بھیجنا روکیں';

  @override
  String get chatUnsend => 'واپس لیں';

  @override
  String get commonEdit => 'ترمیم';

  @override
  String get chatYou => 'آپ';

  @override
  String get chatUnsendMessage => 'پیغام واپس لیں';

  @override
  String get chatItDisappearsWithNo => 'یہ سب کے لیے ڈیلیٹ ہو جائے گا۔';

  @override
  String chatThisChatHasPins(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'اس چیٹ میں پہلے سے $countString پن ہیں',
      one: 'اس چیٹ میں پہلے سے $countString پن ہے',
    );
    return '$_temp0';
  }

  @override
  String get chatUnpinThisMessage => 'یہ پیغام ان پن کریں؟';

  @override
  String get chatPinThisMessage => 'یہ پیغام پن کریں؟';

  @override
  String get chatItLeavesThePinned => 'یہ آپ دونوں کے لیے پن کی گئی فہرست سے ہٹ جائے گا۔';

  @override
  String get chatItGoesUnderThe => 'یہ آپ دونوں کے لیے چیٹ کے اوپر پن کے نیچے چلا جائے گا۔';

  @override
  String get chatPinIt => 'پن کریں';

  @override
  String get chatNotNow => 'ابھی نہیں';

  @override
  String get chatEditMessage => 'پیغام میں ترمیم کریں';

  @override
  String get chat30Seconds => '30 سیکنڈ';

  @override
  String get chat1Minute => '1 منٹ';

  @override
  String get chat5Minutes => '5 منٹ';

  @override
  String get chat1Hour => '1 گھنٹہ';

  @override
  String get chat24Hours => '24 گھنٹے';

  @override
  String get chatGhostTimer => 'مٹنے والے پیغامات';

  @override
  String get chatHowLongAfterReading => 'پڑھے جانے کے کتنی دیر بعد پیغامات مٹ جائیں؟ آپ کے پیغامات کا وقت بھیجنے سے شروع ہوتا ہے۔';

  @override
  String get chatCamera => 'کیمرا';

  @override
  String get chatNoExifNeverSaved => 'EXIF نہیں، آپ کی تصویروں میں کبھی سیو نہیں ہوتی';

  @override
  String get chatGallery => 'گیلری';

  @override
  String get chatVideo => 'ویڈیو';

  @override
  String get chatGifFromPhone => 'فون سے GIF';

  @override
  String get chatGifFromPhoneDesk => 'کمپیوٹر سے GIF';

  @override
  String get chatFile2 => 'فائل';

  @override
  String chatSendThis(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'یہ فائلیں بھیجیں؟',
      one: 'یہ فائلیں بھیجیں؟',
    );
    return '$_temp0';
  }

  @override
  String get chatSendIt => 'بھیجیں';

  @override
  String get chatCouldNotReadThat => 'وہ فائل پڑھی نہیں جا سکی';

  @override
  String get chatFileEmpty => 'وہ فائل خالی ہے';

  @override
  String get chatCouldNotCleanThat => 'وہ ویڈیو صاف نہیں ہو سکی';

  @override
  String get chatGifTooBig8 => 'GIF بہت بڑا ہے · زیادہ سے زیادہ 8 MB';

  @override
  String get chatCouldNotCleanThatGif => 'وہ GIF صاف نہیں ہو سکا';

  @override
  String get chatTorIsNotUp => 'Tor ابھی جڑا نہیں · لنک پری ویو نہیں';

  @override
  String get chatCouldnTReachIt => 'صفحے تک رسائی نہیں ہوئی · لنک پری ویو نہیں';

  @override
  String get chatNoTitleCameBack => 'اس صفحے کا کوئی عنوان نہیں · لنک پری ویو نہیں';

  @override
  String get chatCouldnTFetchIt => 'پری ویو لوڈ نہیں ہو سکا';

  @override
  String get chatNoSignalSessionRe => 'Signal سیشن نہیں: دوبارہ جوڑیں';

  @override
  String get chatMessageUnavailable => 'پیغام دستیاب نہیں';

  @override
  String get chatYou2 => 'آپ';

  @override
  String get chatThem => 'وہ';

  @override
  String get chatVoiceMessage => 'صوتی پیغام';

  @override
  String get chatQuotedPhoto => 'تصویر';

  @override
  String get chatViewContact => 'رابطہ دیکھیں';

  @override
  String get chatUnmuteNotifications => 'اطلاعات چالو کریں';

  @override
  String get chatMuteNotifications => 'اطلاعات خاموش کریں';

  @override
  String get chatArchiveChat => 'چیٹ آرکائیو کریں';

  @override
  String get chatWallpaper => 'وال پیپر';

  @override
  String get chatNoteOnThisContact => 'اس رابطے پر نوٹ';

  @override
  String get chatPinToTop => 'اوپر پن کریں';

  @override
  String get chatBlockContact => 'رابطہ بلاک کریں';

  @override
  String get chatUnpinned => 'ان پن ہو گیا';

  @override
  String get chatPinnedToTop => 'اوپر پن ہو گیا';

  @override
  String get chatJustForYouNever => 'صرف آپ کے لیے۔ کبھی بھیجا نہیں جاتا، کبھی اس فون سے باہر نہیں جاتا۔';

  @override
  String get chatJustForYouNeverDesk => 'صرف آپ کے لیے۔ کبھی بھیجا نہیں جاتا، کبھی اس کمپیوٹر سے باہر نہیں جاتا۔';

  @override
  String get chatAQuietReminder => 'ایک خاموش یاد دہانی…';

  @override
  String get chatNoteSaved => 'نوٹ سیو ہو گیا';

  @override
  String get chatEveryMessageHereIs => 'یہاں کا ہر پیغام اس فون سے مٹا دیا جائے گا۔ اس سے صرف آپ کی کاپی صاف ہوتی ہے۔ ان کی ڈیوائس پر کوئی اثر نہیں پڑتا۔';

  @override
  String get chatEveryMessageHereIsDesk => 'یہاں کا ہر پیغام اس کمپیوٹر سے مٹا دیا جائے گا۔ اس سے صرف آپ کی کاپی صاف ہوتی ہے۔ ان کی ڈیوائس پر کوئی اثر نہیں پڑتا۔';

  @override
  String get chatClear => 'صاف کریں';

  @override
  String get chatClearChatTitle => 'چیٹ صاف کریں';

  @override
  String chatClearAlsoFor(String name) {
    return '$name کے لیے بھی صاف کریں';
  }

  @override
  String get chatClearOnlyYou => 'صرف اپنے لیے صاف کریں؟';

  @override
  String get chatClearForBoth => 'دونوں کے لیے صاف کریں؟';

  @override
  String get chatClearNeedsLatest => 'ان کی طرف تازہ ترین Kryfo ضروری ہے';

  @override
  String get chatBlockThisContact => 'یہ رابطہ بلاک کریں؟';

  @override
  String get chatTheirMessagesStopArriving => 'ان کے پیغامات آنا بند ہو جاتے ہیں اور وہ آپ کی چیٹس سے غائب ہو جاتے ہیں۔ انہیں کبھی بتایا نہیں جاتا۔ آپ سیٹنگز سے کسی بھی وقت ان بلاک کر سکتے ہیں۔';

  @override
  String get commonBlock => 'بلاک کریں';

  @override
  String get chatSaved => 'سیو کیے گئے';

  @override
  String get chatRemovedFromSaved => 'سیو کیے گئے سے ہٹا دیا';

  @override
  String get chatForwardTo => 'آگے بھیجیں';

  @override
  String get chatNoContactsToForward => 'آگے بھیجنے کے لیے کوئی رابطہ نہیں';

  @override
  String get chatToday => 'آج';

  @override
  String get chatYesterday => 'کل';

  @override
  String get chatThisMessageCanT => 'یہ پیغام دکھایا نہیں جا سکتا';

  @override
  String get chatJumpToTheNewest => 'سب سے نئے پر جائیں';

  @override
  String get chatBuildingAPrivateRoute => 'ایک نجی راستہ بن رہا ہے · پہلی بار جڑنا سست ہوتا ہے، بعد میں تیز۔ ابھی جو بھیجیں گے وہ قطار میں رہے گا اور خود پہنچ جائے گا۔';

  @override
  String get chatTheNextPhotoYou => 'آپ کی بھیجی ہوئی اگلی تصویر حفاظت کے ساتھ کھلے گی · Kryfo اس کے اسکرین شاٹ روکتا ہے';

  @override
  String get chatPhotoProtectionOff => 'تصویر کی حفاظت بند';

  @override
  String get chatAcceptToReplyThey => 'جواب دینے کے لیے قبول کریں۔ تب تک وہ ایک اور پیغام بھیج سکتے ہیں۔';

  @override
  String chatIntroducedYouAcceptTo(Object introducer) {
    return '$introducer نے آپ کا تعارف کروایا۔ جواب دینے کے لیے قبول کریں۔';
  }

  @override
  String chatIntroducedYouSayHello(Object vouchNames) {
    return '$vouchNames نے آپ کا تعارف کروایا۔ سلام کہیں۔ انہیں بھی آپ کا کارڈ مل گیا ہے۔';
  }

  @override
  String get chatIntroduceTo => 'تعارف کروائیں...';

  @override
  String get chatAcceptThemFirst => 'پہلے انہیں قبول کریں';

  @override
  String get chatMessageRequest => 'پیغام کی درخواست';

  @override
  String get chatSeesInRequests => 'وہ اسے اپنی درخواستوں میں دیکھیں گے اور قبول کر سکتے ہیں۔';

  @override
  String get chatWaitingForThemTo => 'آپ کی درخواست قبول ہونے کا انتظار';

  @override
  String get chatWaitsToSend => 'بھیجنے کا انتظار';

  @override
  String get chatSendsWhenAccepted => 'ان کے قبول کرتے ہی بھیجا جائے گا';

  @override
  String get chatTheyMayNotKnow => 'شاید انہیں معلوم نہیں کہ آپ نے قبول کر لیا ہے';

  @override
  String get chatYouBlockedThisContact => 'آپ نے یہ رابطہ بلاک کیا ہے';

  @override
  String get chatSupporter => 'حامی';

  @override
  String get chatEncryptedDirect => 'انکرپٹڈ · براہِ راست';

  @override
  String get chatEncryptedOverTor => 'انکرپٹڈ · Tor کے ذریعے';

  @override
  String get chatSearchThisChat => 'اس چیٹ میں تلاش کریں';

  @override
  String get chatContactOptions => 'رابطے کے اختیارات';

  @override
  String get commonClose => 'بند کریں';

  @override
  String get chatFindInConversation => 'گفتگو میں تلاش کریں';

  @override
  String get chatNoMatches => 'کچھ نہیں ملا';

  @override
  String chatOf(int count, int pos) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);
    final intl.NumberFormat posNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String posString = posNumberFormat.format(pos);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString میں سے *$posString*',
      one: '$countString میں سے *$posString*',
    );
    return '$_temp0';
  }

  @override
  String get chatPreviousMatch => 'پچھلا نتیجہ';

  @override
  String get chatNextMatch => 'اگلا نتیجہ';

  @override
  String get chatPhotoUnavailable => 'تصویر دستیاب نہیں';

  @override
  String get chatDelivered => 'پہنچ گیا';

  @override
  String get chatEdited => 'ترمیم شدہ';

  @override
  String get chatFailedTapToRetry => 'ناکام · دوبارہ کوشش کے لیے ٹیپ کریں';

  @override
  String get chatReplyingTo => 'انہیں جواب دے رہے ہیں';

  @override
  String get chatReplyingToYourself => 'خود کو جواب دے رہے ہیں';

  @override
  String get chatReply => 'جواب دیں';

  @override
  String get chatSayHi => 'سلام کہیں۔';

  @override
  String get chatTheirWordsComing => 'ان کے میسجز راستے میں ہیں…';

  @override
  String get chatJustTheTwoOf => 'صرف آپ دونوں، اینڈ ٹو اینڈ انکرپٹڈ۔';

  @override
  String get chatSealLine => 'اینڈ ٹو اینڈ انکرپٹڈ';

  @override
  String get chatSayHiSoThey => 'سلام کہیں تاکہ وہ آپ کو دیکھ سکیں';

  @override
  String get chatTheyWonTKnow => 'جب تک آپ کا پہلا پیغام نہ پہنچے، انہیں پتہ نہیں چلے گا کہ آپ نے انہیں شامل کیا ہے۔';

  @override
  String get chatWave => 'ہاتھ ہلائیں';

  @override
  String get chatMicPermissionNeeded => 'مائیک کی اجازت درکار ہے';

  @override
  String get chatTheMicWouldNot => 'مائیک شروع نہیں ہوا۔ دوبارہ کوشش کریں';

  @override
  String get chatReleaseToCancel => 'منسوخ کرنے کے لیے چھوڑ دیں';

  @override
  String get chatVoiceHiddenSlideTo => 'آواز بدلی ہوئی · منسوخ کرنے کے لیے سلائیڈ کریں';

  @override
  String get chatSlideToCancel => 'منسوخ کرنے کے لیے سلائیڈ کریں';

  @override
  String get chatGhostMode => 'مٹنے والے پیغامات';

  @override
  String chatMessagesBurnAfter(Object humanBurn) {
    return '$humanBurn بعد مٹ جاتے ہیں';
  }

  @override
  String get chatTimedMessages => 'مٹنے والے پیغامات';

  @override
  String get chatOpenTheCamera => 'کیمرا کھولیں';

  @override
  String get chatMessage => 'پیغام';

  @override
  String get commonSend => 'بھیجیں';

  @override
  String get chatHoldToRecord => 'صوتی نوٹ ریکارڈ کرنے کے لیے دبائے رکھیں';

  @override
  String get chatSecurityCodeChanged => 'سیکیورٹی کوڈ بدل گیا';

  @override
  String get chatCompareTitle => 'حفاظتی نمبر ملائیں';

  @override
  String chatCompareLine(Object peerName) {
    return 'تین الفاظ کی نقل کی جا سکتی ہے۔ یہ جاننے کے لیے کہ یہ چیٹ واقعی $peerName کے ساتھ ہے، ان کے ساتھ آمنے سامنے یا کال پر حفاظتی نمبر ملائیں۔';
  }

  @override
  String get chatCompareLater => 'بعد میں';

  @override
  String get chatCompareNow => 'ملائیں';

  @override
  String chatKeyHeldLine(Object peerName) {
    return 'آپ پہلے $peerName کی تصدیق کر چکے ہیں۔ جب تک آپ نیا نمبر جانچ نہ لیں یا نئی کلید قبول نہ کر لیں، کچھ نہیں بھیجا جائے گا۔ ان کے پیغامات پھر بھی آتے رہیں گے۔';
  }

  @override
  String get chatCheckTheNumber => 'نمبر جانچیں';

  @override
  String get chatAcceptNewKey => 'نئی کلید قبول کریں';

  @override
  String get chatAcceptNewKeyTitle => 'ان کی نئی کلید قبول کریں؟';

  @override
  String chatAcceptNewKeyLine(Object peerName) {
    return 'پھر Kryfo بغیر جانچ کے نئی کلید پر بھیجے گا، اور $peerName تصدیق شدہ نہیں رہیں گے۔ آپ کسی بھی وقت دوبارہ ان کی تصدیق کر سکتے ہیں۔';
  }

  @override
  String chatMayHaveReinstalledOr(Object peerName) {
    return '$peerName نے شاید ایپ دوبارہ انسٹال کی ہے، یا کوئی ان کا روپ دھار رہا ہو۔ یقین کے لیے حفاظتی نمبر ملائیں۔';
  }

  @override
  String get chatOk => 'ٹھیک ہے';

  @override
  String get chatVerify => 'تصدیق کریں';

  @override
  String get cleanKryfoCanTClean => 'Kryfo ابھی اس قسم کی فائل صاف نہیں کر سکتا۔';

  @override
  String get cleanThisIsAMotion => 'یہ ایک موشن فوٹو ہے۔';

  @override
  String get cleanThisPictureIsToo => 'یہ تصویر یہاں صاف کرنے کے لیے بہت بڑی ہے۔';

  @override
  String get cleanThisFileIsDamaged => 'یہ فائل خراب یا ادھوری ہے۔';

  @override
  String get cleanKryfoCouldNotMake => 'Kryfo اسے صاف نہیں کر سکا۔';

  @override
  String get cleanNotEnoughRoomOn => 'فون پر کافی جگہ نہیں۔';

  @override
  String get cleanNotEnoughRoomOnDesk => 'کمپیوٹر پر کافی جگہ نہیں۔';

  @override
  String get cleanKryfoCouldNotOpen => 'Kryfo وہ فائل نہیں کھول سکا۔';

  @override
  String get cleanItCleansJpegPng => 'یہ JPEG، PNG، WebP، HEIC، AVIF، GIF، MP4 اور MOV صاف کرتا ہے۔ کچھ نہیں بدلا گیا۔';

  @override
  String get cleanItHoldsAShort => 'اس میں تصویر کے ساتھ ایک چھوٹی ویڈیو ہے، اور Kryfo ابھی وہ حصہ صاف نہیں کر سکتا۔ اپنے کیمرے میں موشن بند کریں، یا اس کا اسکرین شاٹ بھیجیں۔';

  @override
  String get cleanPicturesOver64Mb => '64 MB سے بڑی تصویریں فون پر صاف نہیں کی جاتیں۔ کچھ نہیں بدلا گیا۔';

  @override
  String get cleanPicturesOver64MbDesk => '64 MB سے بڑی تصویریں کمپیوٹر پر صاف نہیں کی جاتیں۔ کچھ نہیں بدلا گیا۔';

  @override
  String get cleanKryfoCouldNotRead => 'Kryfo اسے آخر تک نہیں پڑھ سکا، اس لیے اسے صاف نہیں کہے گا۔ کوئی کاپی نہیں بنی۔';

  @override
  String get cleanSomethingInsideIsOf => 'اندر کچھ ایسا ہے جسے ہٹانا اسے نہیں آتا، اس لیے کوئی کاپی نہیں بنی۔';

  @override
  String get cleanFreeSomeSpaceAnd => 'کچھ جگہ خالی کریں اور دوبارہ کوشش کریں۔ کچھ نہیں بدلا گیا۔';

  @override
  String get cleanTheAppThatShared => 'جس ایپ نے یہ شیئر کی شاید اس نے واپس لے لی۔ دوبارہ شیئر کر کے دیکھیں۔';

  @override
  String get cleanTheAppThatSharedDesk => 'شاید یہ منتقل ہو گئی ہے، یا کسی اور ایپ نے اسے روک رکھا ہے۔ دوبارہ چن کر دیکھیں۔';

  @override
  String get cleanNoAppOnThis => 'اس فون کی کسی ایپ نے فائل نہیں لی۔';

  @override
  String get cleanCouldNotSaveIt => 'سیو نہیں ہو سکی۔ دیکھیں کہ فون میں جگہ ہے۔';

  @override
  String get cleanCouldNotSaveItDesk => 'سیو نہیں ہو سکی۔ دیکھیں کہ کمپیوٹر میں جگہ ہے۔';

  @override
  String get cleanTheOriginalIsGone => 'اصل فائل ہٹ گئی۔ صاف کاپی موجود ہے۔';

  @override
  String get cleanAndroidWouldNotDelete => 'Android نے اسے ڈیلیٹ نہیں کیا۔ گیلری سے خود ہٹا دیں۔';

  @override
  String get cleanCleanCopy => 'صاف کاپی';

  @override
  String get cleanShareCleanCopy => 'صاف کاپی شیئر کریں';

  @override
  String get cleanSaveToGallery => 'گیلری میں سیو کریں';

  @override
  String get cleanSaveToGalleryDesk => 'صاف کاپی سیو کریں';

  @override
  String get commonStop => 'روکیں';

  @override
  String get cleanReadingTheFile => 'فائل پڑھی جا رہی ہے';

  @override
  String get cleanCleaning => 'صفائی ہو رہی ہے';

  @override
  String cleanOf(Object prettySize, Object prettySize2) {
    return '$prettySize2 میں سے $prettySize';
  }

  @override
  String get cleanEverythingStaysOnThis => 'سب کچھ اسی فون پر رہتا ہے۔';

  @override
  String get cleanEverythingStaysOnThisDesk => 'سب کچھ اسی کمپیوٹر پر رہتا ہے۔';

  @override
  String get cleanAlreadyClean => 'پہلے سے صاف۔';

  @override
  String get cleanClean => 'صاف۔';

  @override
  String get cleanThereWasNothingTo => 'ڈھونڈنے کو کچھ نہیں تھا۔';

  @override
  String get cleanNothingLeftToFind => 'ڈھونڈنے کو کچھ باقی نہیں۔';

  @override
  String get cleanSameVideoSameQuality => 'وہی ویڈیو، وہی معیار';

  @override
  String get cleanSamePictureSameQuality => 'وہی تصویر، وہی معیار';

  @override
  String get cleanSamePicture => 'وہی تصویر';

  @override
  String cleanRemoved(Object label) {
    return '$label، ہٹا دیا گیا';
  }

  @override
  String get cleanRemoved2 => 'ہٹا دیا گیا';

  @override
  String get cleanWithTheLocationInside => 'اندر مقام کے ساتھ۔ جسے یہ ملے گی اسے آپ کی گلی بھی مل جائے گی۔';

  @override
  String get cleanWithEverythingItKnew => 'جو کچھ یہ جانتی تھی وہ سب اب بھی اندر ہے۔';

  @override
  String get cleanOriginal => 'اصل';

  @override
  String get cleanClean2 => 'صاف';

  @override
  String get cleanSavedToYourGallery => 'آپ کی گیلری میں سیو ہو گئی۔';

  @override
  String get cleanSavedToYourGalleryDesk => 'آپ کی چنی ہوئی جگہ پر سیو ہو گئی۔';

  @override
  String cleanTheOriginalIsStill(Object what) {
    return 'اصل بھی ابھی موجود ہے، $what';
  }

  @override
  String cleanTheOriginalIsStillWhereIt(Object what) {
    return 'اصل ابھی وہیں ہے جہاں تھی، $what Kryfo اسے یہاں سے نہیں ہٹا سکتا، اس لیے جس ایپ سے یہ آئی ہے اس میں اسے ڈیلیٹ کریں۔';
  }

  @override
  String get cleanDeleteTheOriginal => 'اصل ڈیلیٹ کریں';

  @override
  String get cleanKeepBoth => 'دونوں رکھیں';

  @override
  String get commonDone => 'ہو گیا';

  @override
  String get cleanAndroidWillAskYou => 'ANDROID آپ سے تصدیق مانگے گا';

  @override
  String get contactYourNameForThem => 'ان کے لیے آپ کا رکھا نام';

  @override
  String get contactStaysOnThisPhone => 'اسی فون پر رہتا ہے۔ وہ اسے کبھی نہیں دیکھتے۔';

  @override
  String get contactStaysOnThisPhoneDesk => 'اسی کمپیوٹر پر رہتا ہے۔ وہ اسے کبھی نہیں دیکھتے۔';

  @override
  String get contactClear => 'صاف کریں';

  @override
  String get contactMessage => 'پیغام';

  @override
  String get contactKeysVerified => 'کلیدیں تصدیق شدہ';

  @override
  String get contactVerifyKeys => 'کلیدوں کی تصدیق کریں';

  @override
  String get contactVouches => 'سفارشیں';

  @override
  String get contactUnmute => 'آواز کھولیں';

  @override
  String get contactMute => 'خاموش';

  @override
  String get contactUnpin => 'ان پن';

  @override
  String get contactPinToTop => 'اوپر پن کریں';

  @override
  String get contactArchive => 'آرکائیو';

  @override
  String get contactOutOfTheList => 'جب تک وہ دوبارہ نہ لکھیں فہرست سے باہر';

  @override
  String contactBlock(Object name) {
    return '$name کو بلاک کریں؟';
  }

  @override
  String get contactTheirMessagesStopArriving => 'ان کے پیغامات آنا بند ہو جاتے ہیں۔ انہیں بتایا نہیں جاتا۔';

  @override
  String get contactDeleteChat => 'چیٹ ڈیلیٹ کریں';

  @override
  String get contactMessagesAndContactGone => 'پیغامات اور رابطہ، اس فون سے ختم';

  @override
  String get contactMessagesAndContactGoneDesk => 'پیغامات اور رابطہ، اس کمپیوٹر سے ختم';

  @override
  String get contactDeleteThisChat => 'یہ چیٹ ڈیلیٹ کریں؟';

  @override
  String get contactEveryMessageAndThe => 'ہر پیغام اور رابطہ، اس فون سے ختم۔ انہیں کچھ نہیں بھیجا جاتا۔';

  @override
  String get contactEveryMessageAndTheDesk => 'ہر پیغام اور رابطہ، اس کمپیوٹر سے ختم۔ انہیں کچھ نہیں بھیجا جاتا۔';

  @override
  String get commonDelete => 'ڈیلیٹ کریں';

  @override
  String get contactDeleted => 'ڈیلیٹ ہو گیا';

  @override
  String get contactToday => 'آج';

  @override
  String contactD(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دن',
      one: '$count دن',
    );
    return '$_temp0';
  }

  @override
  String contactMo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ماہ',
      one: '$count ماہ',
    );
    return '$_temp0';
  }

  @override
  String contactY(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count سال',
      one: '$count سال',
    );
    return '$_temp0';
  }

  @override
  String get contactVerified => 'تصدیق شدہ';

  @override
  String get contactChatting => 'بات چیت';

  @override
  String get contactNothingSharedYet => 'ابھی کچھ شیئر نہیں ہوا';

  @override
  String contactSharedMedia(Object count) {
    return 'شیئر کیا گیا میڈیا · $count';
  }

  @override
  String get donateBitcoin => 'Bitcoin';

  @override
  String get donateText => '₿';

  @override
  String get donateBadgeUnlocks => 'بیج کھلتا ہے';

  @override
  String get donateMonero => 'Monero';

  @override
  String get donateManualNoBadge => 'دستی · بیج نہیں';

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
        'supporter': 'آپ کی پچھلی bitcoin ادائیگی دیکھ لی گئی · حامی بیج کھل گیا',
        'patron': 'آپ کی پچھلی bitcoin ادائیگی دیکھ لی گئی · سرپرست بیج کھل گیا',
        'guardian': 'آپ کی پچھلی bitcoin ادائیگی دیکھ لی گئی · نگہبان بیج کھل گیا',
        'other': 'آپ کی پچھلی bitcoin ادائیگی دیکھ لی گئی · حامی بیج کھل گیا',
      },
    );
    return '$_temp0';
  }

  @override
  String get donateSupport => 'تعاون';

  @override
  String get donateKeepKryfo => 'Kryfo کو *آزاد* رکھیں';

  @override
  String get donateNoAdsNoInvestors => 'نہ اشتہار، نہ سرمایہ کار، نہ بیچنے کو کچھ۔ یہ اس پر چلتا ہے جو حامی دیتے ہیں۔';

  @override
  String get donateBackItAnonymouslyBadge => 'گمنام طور پر مدد کریں۔ بیج آپ کی مرضی سے۔\n*پرائیویسی کا ہر فیچر مفت ہے۔*';

  @override
  String get donateAuditTitle => 'سیکیورٹی آڈٹ کے لیے مدد کریں';

  @override
  String get donateAuditLine => 'یہاں دیے گئے عطیات ایک آزاد آڈٹ کے لیے جمع ہوتے ہیں۔ پوری رپورٹ عوامی ہوگی۔';

  @override
  String get donateCard => 'کارڈ';

  @override
  String get donateCardOneTime => 'آپ کے براؤزر میں ایک بار کا عطیہ۔ رقم آپ خود چنیں۔';

  @override
  String get donateCardMarios => 'جب تک ہمارا مالیاتی میزبان طے نہیں ہوتا، کارڈ کی ادائیگیاں براہِ راست Marios کو جاتی ہیں۔';

  @override
  String get donateCardSeesName => 'ادائیگی والی کمپنی آپ کا نام دیکھتی ہے۔ کرپٹو نجی طریقہ ہے۔';

  @override
  String get donateCardPay => 'کارڈ سے ادا کریں';

  @override
  String get donateNoBitcoinCard => 'bitcoin نہیں؟ کارڈ سے ادا کریں';

  @override
  String get donateCardNoBadge => 'کارڈ کے عطیات سے بیج نہیں کھلتا۔';

  @override
  String donateAddressCheckItAgainst(Object coinName) {
    return '$coinName پتہ · اپنے والٹ سے ملا لیں';
  }

  @override
  String get donateAddressCopiedClearsIn => 'پتہ کاپی ہو گیا · 60 سیکنڈ میں مٹ جائے گا';

  @override
  String get donateCopyAddress => 'پتہ کاپی کریں';

  @override
  String get donateBitcoinIsVerifiedBy => 'bitcoin کی تصدیق ہمارا اپنا نوڈ کرتا ہے، اس لیے ادائیگی پہنچتے ہی آپ کا بیج خود کھل جاتا ہے۔';

  @override
  String get donateWeCanTVerify => 'ہم کسی بیرونی سروس سے آپ کے بارے میں پوچھے بغیر اس چین کی تصدیق نہیں کر سکتے، اس لیے نہیں کرتے۔ چاہیں تو بھیج دیں۔ اس سے بیج نہیں کھلے گا۔';

  @override
  String get donateBitcoinBadgesNeedOnion => 'bitcoin بیجز کے لیے نجی چاہیے';

  @override
  String get donateSwitchToOnion => 'نجی پر جائیں';

  @override
  String get donatePayWithBitcoin => 'bitcoin سے ادا کریں  →';

  @override
  String get donateBadgesStartAt20 => 'بیج \$20 سے شروع ہوتے ہیں';

  @override
  String get donateShowTheAddress => 'پتہ دکھائیں';

  @override
  String donateReviewAmount(String amount) {
    return 'bitcoin میں $amount';
  }

  @override
  String get donateWhatTheBadgeGives => 'بیج سے کیا ملتا ہے';

  @override
  String get donateGivesMark => 'آپ کے نام کے ساتھ ایک نشان۔ کون اسے دیکھے، یا کوئی نہ دیکھے، یہ آپ طے کرتے ہیں۔';

  @override
  String get donateGivesReceipt => 'اس فون پر رکھی ایک دستخط شدہ رسید۔ یہ بغیر اکاؤنٹ کے بیج ثابت کرتی ہے۔';

  @override
  String get donateGivesReceiptDesk => 'اس کمپیوٹر پر رکھی ایک دستخط شدہ رسید۔ یہ بغیر اکاؤنٹ کے بیج ثابت کرتی ہے۔';

  @override
  String get donateGivesFree => 'بیج ہو یا نہ ہو، پرائیویسی کا ہر فیچر مفت رہتا ہے۔';

  @override
  String get donateAddressOnTap => 'نیچے ٹیپ کرنے پر پتہ بنتا ہے۔ یہ ایک گھنٹے تک آپ کا رہتا ہے، اس لیے واپس آنے پر آپ کو وہی ملتا ہے۔';

  @override
  String get donateBitcoinBusy => 'bitcoin ابھی مصروف ہے۔ بعد میں کوشش کریں یا کارڈ سے ادا کریں۔';

  @override
  String get donateBusyPlainAddress => 'آپ اب بھی نیچے دیے پتے پر bitcoin بھیج سکتے ہیں۔ اس سے بیج نہیں ملتا۔';

  @override
  String get donateSameAddressAgain => 'یہ وہی پتہ ہے جو آپ نے پہلے کھولا تھا۔ اگر آپ بھیج چکے ہیں تو یہیں انتظار کریں۔';

  @override
  String get donateReachingThePaymentService => 'Tor کے ذریعے ادائیگی کی سروس تک پہنچا جا رہا ہے…';

  @override
  String get donateThisCanTakeUp => 'اس میں ایک دو منٹ لگ سکتے ہیں';

  @override
  String donateSThisCanTake(Object waited) {
    return '$waited سیکنڈ · اس میں ایک دو منٹ لگ سکتے ہیں';
  }

  @override
  String get donateUseTheAddressInstead => 'اس کے بجائے پتہ استعمال کریں';

  @override
  String get donateThePaymentServiceIs => 'ادائیگی کی سروس ایک Onion ہے، اور صرف نجی ہی اس تک پہنچ سکتا ہے۔ کچھ نہیں بھیجا گیا۔';

  @override
  String get donateTorWasSlowTo => 'Tor کو ادائیگی کی سروس تک پہنچنے میں دیر لگی۔ آپ نیچے دیے پتے پر عطیہ دے سکتے ہیں، لیکن آپ کا بیج خود نہیں کھلے گا۔ بیج کے لیے بعد میں دوبارہ کوشش کریں۔';

  @override
  String get donateThePaymentServiceIsHavingTrouble => 'ادائیگی کی سروس کو ابھی مسئلہ ہے۔ آپ اب بھی نیچے دیے پتے پر عطیہ دے سکتے ہیں، لیکن آپ کا بیج خود نہیں کھلے گا۔ بیج کے لیے بعد میں دوبارہ کوشش کریں۔';

  @override
  String get commonTryAgain => 'دوبارہ کوشش کریں';

  @override
  String donateBtc(Object btc) {
    return '$btc BTC';
  }

  @override
  String donateSendExactlyThisAmount(Object fmtLeft) {
    return 'بالکل یہی رقم بھیجیں · $fmtLeft میں ختم';
  }

  @override
  String get donateOpenWallet => 'والٹ کھولیں';

  @override
  String get donateThisScreenUpdatesItself => 'آپ کی ادائیگی نظر آتے ہی یہ اسکرین خود بدل جائے گی۔\nاسے کھلا رکھیں۔ کچھ رکھا نہیں جاتا اور کچھ بھی آپ کی شناخت نہیں کرتا۔';

  @override
  String get donateWatchingTheChainFor => 'چین پر آپ کی ادائیگی کا انتظار';

  @override
  String get donateThisInvoiceExpired => 'اس انوائس کی مدت ختم';

  @override
  String get donateInvoicesTimeOutIf => 'انوائس کی مدت ختم ہو جاتی ہے۔ اگر آپ ادائیگی بھیج چکے ہیں تو اسے کھلا رکھیں: ہم کچھ دیر تک ہر منٹ سروس سے دوبارہ پوچھتے ہیں، اور اگلی بار جب آپ تعاون کھولیں گے تب بھی۔ جب چاہیں نئی شروع کریں۔';

  @override
  String get donateNewInvoice => 'نئی انوائس';

  @override
  String get donateIPaidCheckAgain => 'میں نے ادا کر دیا، دوبارہ دیکھیں';

  @override
  String get donateNoWallet => 'یہاں کوئی والٹ ایپ bitcoin لنک نہیں کھولتی۔ اس کے بجائے پتہ کاپی کریں۔';

  @override
  String get donateChecking => 'جانچ ہو رہی ہے…';

  @override
  String get donateNotSeenYet => 'ابھی نظر نہیں آئی۔ ادائیگی دکھنے میں چند منٹ لگ سکتے ہیں۔';

  @override
  String get donatePaymentConfirmed => 'ادائیگی کی تصدیق ہو گئی';

  @override
  String get donateThankYouForKeeping => 'Kryfo کو آزاد رکھنے کا شکریہ۔';

  @override
  String donateVerifiedOnChainYou(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'چین پر تصدیق ہو گئی۔ آپ اب حامی ہیں۔ یہ کوئی آپ سے چھین نہیں سکتا۔',
        'patron': 'چین پر تصدیق ہو گئی۔ آپ اب سرپرست ہیں۔ یہ کوئی آپ سے چھین نہیں سکتا۔',
        'guardian': 'چین پر تصدیق ہو گئی۔ آپ اب نگہبان ہیں۔ یہ کوئی آپ سے چھین نہیں سکتا۔',
        'other': 'چین پر تصدیق ہو گئی۔ آپ اب حامی ہیں۔ یہ کوئی آپ سے چھین نہیں سکتا۔',
      },
    );
    return '$_temp0';
  }

  @override
  String donateVerifiedBadgeStays(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'چین پر تصدیق ہو گئی۔ دوبارہ دینے کا شکریہ۔ آپ کا حامی بیج برقرار ہے۔',
        'patron': 'چین پر تصدیق ہو گئی۔ دوبارہ دینے کا شکریہ۔ آپ کا سرپرست بیج برقرار ہے۔',
        'guardian': 'چین پر تصدیق ہو گئی۔ دوبارہ دینے کا شکریہ۔ آپ کا نگہبان بیج برقرار ہے۔',
        'other': 'چین پر تصدیق ہو گئی۔ دوبارہ دینے کا شکریہ۔ آپ کا حامی بیج برقرار ہے۔',
      },
    );
    return '$_temp0';
  }

  @override
  String get donateWearMyBadge => 'میرا بیج لگائیں';

  @override
  String get donateJustGladToHelp => 'بس مدد کر کے خوشی ہوئی';

  @override
  String get gettingMessagesAlwaysOn => 'ہمیشہ آن';

  @override
  String get gettingMessagesMostPrivate => 'سب سے نجی';

  @override
  String get gettingMessagesMessagesArriveInstantlyNothing => 'سب سے زیادہ بیٹری خرچ کرتا ہے۔\nفوراً، اور کچھ بھی Tor سے باہر نہیں جاتا۔';

  @override
  String get gettingMessagesArriveInstantlyFast => 'سب سے زیادہ بیٹری خرچ کرتا ہے۔\nتیز موڈ پر فوراً۔';

  @override
  String get gettingMessagesCheckIns => 'وقفے وقفے سے جانچ';

  @override
  String get gettingMessagesLightest => 'سب سے ہلکا';

  @override
  String get gettingMessagesKryfoLooksForMessages => 'Kryfo ہر 15 منٹ میں جانچتا ہے، اس لیے پیغامات دیر سے آ سکتے ہیں۔\nبیٹری پر ہلکا۔';

  @override
  String get gettingMessagesAGenericAlertWith => 'ایک عام اطلاع، بھیجنے والے اور پیغام کے متن کے بغیر';

  @override
  String get gettingMessagesShowsMessageTextIn => 'Kryfo لاک ہونے پر بھی اطلاعات میں پیغام کا متن دکھاتا ہے۔';

  @override
  String get gettingMessagesWhenThePhoneSits => 'جب فون پڑا رہے تو Android جانچ کے درمیان وقفہ بڑھا دیتا ہے۔ اوپر والی لائن اصل آخری جانچ دکھاتی ہے۔ Kryfo کھلا ہو تو جڑا رہتا ہے۔';

  @override
  String get groupChatJumpToTheNewest => 'سب سے نئے پر جائیں';

  @override
  String get groupChatYou => 'آپ';

  @override
  String get groupChatVoiceMessage => 'صوتی پیغام';

  @override
  String get groupChatQuotedPhoto => 'تصویر';

  @override
  String get groupChatMessageUnavailable => 'پیغام دستیاب نہیں';

  @override
  String get groupChatTorIsNotUp => 'Tor ابھی جڑا نہیں · لنک پری ویو نہیں';

  @override
  String get groupChatCouldnTReachIt => 'صفحے تک رسائی نہیں ہوئی · لنک پری ویو نہیں';

  @override
  String get groupChatNoTitleCameBack => 'اس صفحے کا کوئی عنوان نہیں · لنک پری ویو نہیں';

  @override
  String get groupChatCouldnTFetchIt => 'پری ویو لوڈ نہیں ہو سکا';

  @override
  String get groupChatCamera => 'کیمرا';

  @override
  String get groupChatGallery => 'گیلری';

  @override
  String get groupChatVideo => 'ویڈیو';

  @override
  String get groupChatGifFromPhone => 'فون سے GIF';

  @override
  String get groupChatGifFromPhoneDesk => 'کمپیوٹر سے GIF';

  @override
  String get groupChatCouldNotReadThat => 'وہ فائل پڑھی نہیں جا سکی';

  @override
  String get groupChatGifTooBig8 => 'GIF بہت بڑا ہے · زیادہ سے زیادہ 8 MB';

  @override
  String get groupChatCouldNotCleanThat => 'وہ GIF صاف نہیں ہو سکا';

  @override
  String get groupChatCouldNotCleanThatVideo => 'وہ ویڈیو صاف نہیں ہو سکی';

  @override
  String get groupChatToday => 'آج';

  @override
  String get groupChatYesterday => 'کل';

  @override
  String get groupChatYou2 => 'آپ';

  @override
  String groupChatThisChatHasPins(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'اس چیٹ میں پہلے سے $countString پن ہیں',
      one: 'اس چیٹ میں پہلے سے $countString پن ہے',
    );
    return '$_temp0';
  }

  @override
  String get groupChatUnpinThisMessage => 'یہ پیغام ان پن کریں؟';

  @override
  String get groupChatPinThisMessage => 'یہ پیغام پن کریں؟';

  @override
  String get groupChatItLeavesThePinned => 'یہ یہاں سب کے لیے پن کی گئی فہرست سے ہٹ جائے گا۔';

  @override
  String get groupChatItGoesUnderThe => 'یہ یہاں سب کے لیے چیٹ کے اوپر پن کے نیچے چلا جائے گا۔';

  @override
  String get groupChatUnpin => 'ان پن';

  @override
  String get groupChatPinIt => 'پن کریں';

  @override
  String get groupChatNotNow => 'ابھی نہیں';

  @override
  String get groupChatSaved => 'سیو کیے گئے';

  @override
  String get groupChatRemovedFromSaved => 'سیو کیے گئے سے ہٹا دیا';

  @override
  String get groupChatForwardTo => 'آگے بھیجیں';

  @override
  String get groupChatNoContactsToForward => 'آگے بھیجنے کے لیے کوئی رابطہ نہیں';

  @override
  String get groupChatEditMessage => 'پیغام میں ترمیم کریں';

  @override
  String get groupChatUnsendMessage => 'پیغام واپس لیں';

  @override
  String get groupChatItDisappearsWithNo => 'یہ سب کے لیے ڈیلیٹ ہو جائے گا۔';

  @override
  String get groupChatUnsend => 'واپس لیں';

  @override
  String groupChatThisRoomAndEverything(Object expiryWords) {
    return 'یہ روم اور اس میں سب کچھ $expiryWords میں غائب ہو جائے گا';
  }

  @override
  String groupChatGhostModeOnBurns(Object fmtBurn) {
    return 'مٹنے والے پیغامات · $fmtBurn بعد مٹ جاتے ہیں';
  }

  @override
  String get groupChatGroupCreatedSayHi => 'گروپ بن گیا۔ سلام کہیں۔';

  @override
  String get groupChatNoMessagesYet => 'ابھی کوئی پیغام نہیں۔';

  @override
  String get groupChatEveryoneHereReads => 'یہاں ہر کوئی وہ پڑھتا ہے جو آپ لکھتے ہیں۔';

  @override
  String get groupChatNobodyHereYet => 'ابھی یہاں کوئی نہیں۔';

  @override
  String get groupChatShareTheRoomLink => 'روم کا لنک شیئر کریں۔ جو بھی شامل ہوگا وہ تب سے لکھا گیا پڑھے گا۔';

  @override
  String get groupChatNobodyToReadIt => 'اسے پڑھنے کے لیے یہاں کوئی اور نہیں۔';

  @override
  String get groupChatThisMessageCanT => 'یہ پیغام دکھایا نہیں جا سکتا';

  @override
  String groupChatS(Object s) {
    return '$s سیکنڈ';
  }

  @override
  String groupChatM(Object s) {
    return '$s منٹ';
  }

  @override
  String groupChatH(Object s) {
    return '$s گھنٹے';
  }

  @override
  String groupChatD(Object s) {
    return '$s دن';
  }

  @override
  String groupChatHere(int count, Object time) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$time · یہاں $countString',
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
      other: '$countString ارکان',
      one: '$countString رکن',
    );
    return '$_temp0';
  }

  @override
  String get groupChatSearchThisChat => 'اس چیٹ میں تلاش کریں';

  @override
  String groupChatReplyingTo(Object name) {
    return '$name کو جواب دے رہے ہیں';
  }

  @override
  String get groupChatReplyingToYou => 'آپ کو جواب دے رہے ہیں';

  @override
  String get groupChatOpenTheCamera => 'کیمرا کھولیں';

  @override
  String get groupChatMessage => 'پیغام';

  @override
  String get groupChatSupporter => 'حامی';

  @override
  String get groupChatEdited => 'ترمیم شدہ';

  @override
  String get groupChatTapToRetry => '! دوبارہ کوشش کے لیے ٹیپ کریں';

  @override
  String groupChatFileReach(int have, int count) {
    final intl.NumberFormat haveNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String haveString = haveNumberFormat.format(have);
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      have,
      locale: localeName,
      other: 'بھیج دیا · $countString میں سے $haveString کو مل گیا',
      one: 'بھیج دیا · $countString میں سے $haveString کو مل گیا',
      zero: 'بھیج دیا · راستے میں',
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
      other: 'بھیج دیا · $countString کو نہیں ملا',
      one: 'بھیج دیا · $countString کو نہیں ملا',
    );
    return '$_temp0';
  }

  @override
  String get groupChatReply => 'جواب دیں';

  @override
  String get groupChatPin => 'پن کریں';

  @override
  String get groupChatUnsave => 'سیو سے ہٹائیں';

  @override
  String get groupChatForward => 'آگے بھیجیں';

  @override
  String get groupInfoGroup => 'گروپ';

  @override
  String get groupInfoRenameGroup => 'گروپ کا نام بدلیں';

  @override
  String get groupInfoRename => 'نام بدلیں';

  @override
  String get groupInfoNoContactsToAdd => 'شامل کرنے کے لیے کوئی رابطہ نہیں';

  @override
  String get groupInfoCouldNotAdd => 'شامل نہیں ہو سکا';

  @override
  String groupInfoRemove(Object haloId) {
    return '$haloId کو ہٹائیں؟';
  }

  @override
  String get groupInfoTheyWillStopReceiving => 'انہیں اس گروپ کے پیغامات ملنا بند ہو جائیں گے۔';

  @override
  String get groupInfoResetLink => 'لنک ری سیٹ کریں';

  @override
  String get groupInfoResetTheRoomLink => 'روم کا لنک ری سیٹ کریں؟';

  @override
  String get groupInfoResetLinkLine => 'پرانا لنک کام کرنا بند کر دے گا۔ روم میں موجود لوگ رہیں گے اور انہیں نیا لنک مل جائے گا۔';

  @override
  String get groupInfoRemoveRoomLine => 'وہ روم کے لنک سے دوبارہ شامل ہو سکتے ہیں۔ انہیں باہر رکھنے کے لیے لنک ری سیٹ کریں۔ جو لوگ روم میں ہیں انہیں نیا مل جائے گا۔';

  @override
  String get groupInfoRemoveAndResetLink => 'ہٹائیں اور لنک ری سیٹ کریں';

  @override
  String get groupInfoCouldNotResetLink => 'لنک ری سیٹ نہیں ہو سکا';

  @override
  String get roomLinkNewLinkTheOld => 'نیا لنک۔ پرانا اب کام نہیں کرتا۔';

  @override
  String appGroupHoldsUpTo(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ایک گروپ میں زیادہ سے زیادہ $countString لوگ ہو سکتے ہیں',
      one: 'ایک گروپ میں زیادہ سے زیادہ $countString شخص ہو سکتا ہے',
    );
    return '$_temp0';
  }

  @override
  String get commonRemove => 'ہٹائیں';

  @override
  String get groupInfoClearChat => 'چیٹ صاف کریں؟';

  @override
  String get groupInfoEveryMessageHereIs => 'یہاں کا ہر پیغام اس فون سے مٹا دیا جائے گا۔ اس سے صرف آپ کی کاپی صاف ہوتی ہے، باقی ارکان کی کاپیاں رہتی ہیں۔';

  @override
  String get groupInfoEveryMessageHereIsDesk => 'یہاں کا ہر پیغام اس کمپیوٹر سے مٹا دیا جائے گا۔ اس سے صرف آپ کی کاپی صاف ہوتی ہے، باقی ارکان کی کاپیاں رہتی ہیں۔';

  @override
  String get groupInfoClear => 'صاف کریں';

  @override
  String get groupInfoChatCleared => 'چیٹ صاف ہو گئی';

  @override
  String get groupInfoLeaveRoom => 'روم چھوڑ دیں؟';

  @override
  String get groupInfoLeaveGroup => 'گروپ چھوڑ دیں؟';

  @override
  String get groupInfoEverythingInItIs => 'اس میں سب کچھ ابھی اس فون سے مٹا دیا جائے گا، اور یہاں استعمال کی گئی کلید ہمیشہ کے لیے ختم ہو جائے گی۔';

  @override
  String get groupInfoEverythingInItIsDesk => 'اس میں سب کچھ ابھی اس کمپیوٹر سے مٹا دیا جائے گا، اور یہاں استعمال کی گئی کلید ہمیشہ کے لیے ختم ہو جائے گی۔';

  @override
  String groupChatYouWereRemovedFrom(Object name) {
    return 'آپ کو $name سے ہٹا دیا گیا';
  }

  @override
  String get groupInfoLeaveGroupLine => 'آپ کو اس کے پیغامات ملنا بند ہو جائیں گے، اور اس میں سب کچھ اس فون سے مٹا دیا جائے گا۔';

  @override
  String get groupInfoLeaveGroupLineDesk => 'آپ کو اس کے پیغامات ملنا بند ہو جائیں گے، اور اس میں سب کچھ اس کمپیوٹر سے مٹا دیا جائے گا۔';

  @override
  String get groupInfoLeaveGroupAdmin => 'آپ کو اس کے پیغامات ملنا بند ہو جائیں گے، اور اس میں سب کچھ اس فون سے مٹا دیا جائے گا۔ آپ اس کے ایڈمن ہیں، اس لیے آپ کے جانے کے بعد کوئی اس کے ارکان یا نام نہیں بدل سکے گا۔';

  @override
  String get groupInfoLeaveGroupAdminDesk => 'آپ کو اس کے پیغامات ملنا بند ہو جائیں گے، اور اس میں سب کچھ اس کمپیوٹر سے مٹا دیا جائے گا۔ آپ اس کے ایڈمن ہیں، اس لیے آپ کے جانے کے بعد کوئی اس کے ارکان یا نام نہیں بدل سکے گا۔';

  @override
  String get groupInfoLeaveRoomMaker => 'اس میں سب کچھ ابھی اس فون سے مٹا دیا جائے گا، اور یہاں استعمال کی گئی کلید ہمیشہ کے لیے ختم ہو جائے گی۔ یہ روم آپ نے بنایا تھا، اس لیے اس کا لنک کسی کو اندر نہیں آنے دے گا۔';

  @override
  String get groupInfoLeaveRoomMakerDesk => 'اس میں سب کچھ ابھی اس کمپیوٹر سے مٹا دیا جائے گا، اور یہاں استعمال کی گئی کلید ہمیشہ کے لیے ختم ہو جائے گی۔ یہ روم آپ نے بنایا تھا، اس لیے اس کا لنک کسی کو اندر نہیں آنے دے گا۔';

  @override
  String get groupInfoLeave => 'چھوڑ دیں';

  @override
  String get groupInfoGroupInfo => 'گروپ کی معلومات';

  @override
  String groupInfo1Member(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ارکان',
      one: '$countString رکن',
    );
    return '$_temp0';
  }

  @override
  String get groupInfoAdmin => 'ایڈمن';

  @override
  String get groupInfoMembers2 => 'ارکان';

  @override
  String get groupInfoInvite => 'دعوت';

  @override
  String get commonAdd => 'شامل کریں';

  @override
  String get groupInfoYou => 'آپ';

  @override
  String get groupInfoRemoveFromGroup => 'گروپ سے ہٹائیں';

  @override
  String get groupInfoWallpaper => 'وال پیپر';

  @override
  String get groupInfoSharedMedia => 'شیئر کیا گیا میڈیا';

  @override
  String get groupInfoLeaveRoom2 => 'روم چھوڑیں';

  @override
  String get groupInfoLeaveGroup2 => 'گروپ چھوڑیں';

  @override
  String get groupInfoAddMembers => 'ارکان شامل کریں';

  @override
  String groupInfoAdd(Object pickedLength) {
    return '$pickedLength شامل کریں';
  }

  @override
  String handleYouAre(Object h) {
    return 'آپ @$h ہیں';
  }

  @override
  String get handlePublicHandle => 'عوامی یوزر نیم';

  @override
  String get handleOptionalYourThreeWords => 'اختیاری۔ آپ کے تین الفاظ ہر حال میں کام کرتے رہیں گے۔';

  @override
  String get handleHintName => 'name';

  @override
  String get handleALineAboutYou => 'آپ کے بارے میں ایک لائن · اختیاری';

  @override
  String get handleClaiming => 'لیا جا رہا ہے…';

  @override
  String get handleClaimThisHandle => 'یہ یوزر نیم لیں';

  @override
  String get handleAnyoneWithThisLink => 'جس کے پاس بھی یہ لنک ہو وہ آپ سے نجی چیٹ شروع کر سکتا ہے۔ اس میں آپ کی دعوت کے سوا کچھ نہیں ہوتا۔';

  @override
  String get handleLinkCopied => 'لنک کاپی ہو گیا';

  @override
  String get handleDeleteThisHandle => 'میرا ‎@name ہٹائیں';

  @override
  String handleDeleteTitle(Object handle) {
    return '@$handle ہٹائیں؟';
  }

  @override
  String get handleDeleteLine => 'Kryfo اسے بھیجنا بند کر دیتا ہے۔ جب ان کا فون چیک کرے گا تو آپ کے رابطے وہ نام دیکھیں گے جو انہوں نے آپ کو دیا ہے، یا آپ کے تین الفاظ۔';

  @override
  String get handleDeleteYes => 'میرا ‎@name ہٹائیں';

  @override
  String get handleDeleting => 'ہٹایا جا رہا ہے…';

  @override
  String get handleChecking => 'جانچ ہو رہی ہے…';

  @override
  String get handleAvailable => 'دستیاب';

  @override
  String get handleAlreadyTaken => 'پہلے سے لیا جا چکا';

  @override
  String get handleNameRule => '5 سے 20 حروف: a-z، 0-9 یا _';

  @override
  String get handleWhatAHandleDoes => 'یوزر نیم کیا کرتا ہے';

  @override
  String get handleAnyoneWhoKnowsIt => 'جو بھی اسے جانتا ہو آپ کو پیغام بھیجنے کی درخواست کر سکتا ہے۔ صفحے پر آپ کی دعوت اور آپ کی لکھی لائن کے سوا کچھ نہیں ہوتا، اور یہ کوئی ریکارڈ نہیں رکھتا کہ اسے کون پڑھتا ہے۔ آپ جب چاہیں اسے ڈیلیٹ کر سکتے ہیں۔';

  @override
  String handleIsNotYoursOn(Object handle) {
    return 'اس فون پر @$handle آپ کا نہیں';
  }

  @override
  String handleIsNotYoursOnDesk(Object handle) {
    return 'اس کمپیوٹر پر @$handle آپ کا نہیں';
  }

  @override
  String handleTheRegistryHoldsIt(Object handle) {
    return 'رجسٹری نے اسے کسی اور کلید کے تحت رکھا ہے، غالباً وہ پہچان جو بحالی سے پہلے اس فون پر تھی۔ جو لوگ @$handle شامل کرتے ہیں وہ آپ تک نہیں پہنچتے۔ اسے یہاں سے چھوڑا یا بدلا نہیں جا سکتا۔ کوئی اور نام چنیں۔';
  }

  @override
  String handleTheRegistryHoldsItDesk(Object handle) {
    return 'رجسٹری نے اسے کسی اور کلید کے تحت رکھا ہے، غالباً وہ پہچان جو بحالی سے پہلے اس کمپیوٹر پر تھی۔ جو لوگ @$handle شامل کرتے ہیں وہ آپ تک نہیں پہنچتے۔ اسے یہاں سے چھوڑا یا بدلا نہیں جا سکتا۔ کوئی اور نام چنیں۔';
  }

  @override
  String get handleForgetItOnThis => 'اس فون پر اسے بھول جائیں';

  @override
  String get handleForgetItOnThisDesk => 'اس کمپیوٹر پر اسے بھول جائیں';

  @override
  String get homeAddAContact => 'رابطہ شامل کریں';

  @override
  String get commonSettings => 'سیٹنگز';

  @override
  String get homeYourKryfo => 'آپ کا Kryfo';

  @override
  String homeDateWeekday(Object weekday) {
    return '$weekday،';
  }

  @override
  String get homeAnHour => 'ایک گھنٹہ';

  @override
  String homeHours(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString گھنٹے',
      one: '$countString گھنٹہ',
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
      other: '$countString منٹ',
      one: '$countString منٹ',
    );
    return '$_temp0';
  }

  @override
  String get homeKryfoIsOffline => 'Kryfo آف لائن ہے';

  @override
  String homeTorHasNotBeen(Object howLong) {
    return 'Tor $howLong سے جڑ نہیں سکا۔ جب تک یہ نہ جڑے کچھ آ یا جا نہیں سکتا۔';
  }

  @override
  String get homeReconnecting => 'دوبارہ جڑ رہا ہے';

  @override
  String get homeReconnect => 'دوبارہ جڑیں';

  @override
  String get homeWhatIsWrong => 'کیا مسئلہ ہے';

  @override
  String get homeKryfoWillCheckIn => 'Kryfo ہر 15 منٹ میں جانچ کرے گا';

  @override
  String get homeYourPhoneKeepsStopping => 'آپ کا فون بار بار Kryfo کو روک رہا ہے';

  @override
  String get homeItHasClosedKryfo => 'آج اس نے تین بار Kryfo بند کیا، اس لیے پیغامات دیر سے آئے یا رکے رہے۔ وقفے وقفے سے جانچ اس کے باوجود چلتی ہے: Kryfo جڑا رہنے کے بجائے ہر 15 منٹ میں جاگتا ہے۔';

  @override
  String get homeSwitchToCheckIns => 'وقفے وقفے سے جانچ پر جائیں';

  @override
  String get homeNotNow => 'ابھی نہیں';

  @override
  String get homeNotificationsAreOff => 'اطلاعات بند ہیں';

  @override
  String get homeAndroidIsBlockingThem => 'Android انہیں روک رہا ہے، اس لیے Kryfo بند ہونے پر آپ تک کچھ نہیں پہنچتا۔ کھولنے پر پیغامات پھر بھی آتے ہیں۔';

  @override
  String get homeCouldnTOpenIt => 'کھل نہیں سکا۔ فون کی سیٹنگز میں Kryfo تلاش کریں';

  @override
  String get homeTurnThemOn => 'انہیں آن کریں';

  @override
  String get homeLeaveThemOff => 'بند رہنے دیں';

  @override
  String get homeKeepWaiting => 'انتظار جاری رکھیں';

  @override
  String get homeFirstRunBridgeHint => 'ابھی بھی جڑ رہا ہے؟ ایک بار VPN کے ذریعے جڑیں، یا بریجز پیسٹ کریں۔';

  @override
  String get homeOffline => 'آف لائن';

  @override
  String get homeWaiting => 'انتظار';

  @override
  String get homeNothingWaitingToSend => 'بھیجنے کے لیے کچھ منتظر نہیں';

  @override
  String homeWaitingSendsWhenYou(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString منتظر · آپ کے واپس آنے پر بھیج دیے جائیں گے',
    );
    return '$_temp0';
  }

  @override
  String get homeNoKryfosYet => 'آپ کی چیٹس یہاں نظر آئیں گی';

  @override
  String get homeScanTheirCodeSend => 'ان کا کوڈ اسکین کریں، انہیں لنک بھیجیں، یا ان کا دیا ہوا @یوزر نیم لکھیں۔';

  @override
  String get homeScanTheirCodeSendDesk => 'انہیں لنک بھیجیں، یا ان کا دیا ہوا @یوزر نیم لکھیں۔';

  @override
  String get homeAddSomeone => 'کسی کو شامل کریں';

  @override
  String get homeArchived => 'آرکائیو';

  @override
  String home1Chat(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString چیٹس',
      one: '$countString چیٹ',
    );
    return '$_temp0';
  }

  @override
  String get homeGroups => 'گروپس';

  @override
  String get homeRoom => 'روم';

  @override
  String get homeNew => 'نیا';

  @override
  String homeRoomExpired(Object expiredRoomName) {
    return '$expiredRoomName · روم کی مدت ختم';
  }

  @override
  String get homeMentionedYou => 'آپ کا ذکر کیا';

  @override
  String homeMembers(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ارکان',
      one: '$countString رکن',
    );
    return '$_temp0';
  }

  @override
  String get homeSupporter => 'حامی';

  @override
  String get homeUnmute => 'آواز کھولیں';

  @override
  String get homeMute => 'خاموش';

  @override
  String get homeArchive => 'آرکائیو';

  @override
  String get homeDeleteChat => 'چیٹ ڈیلیٹ کریں';

  @override
  String get homeMessagesAndContactGone => 'پیغامات اور رابطہ، اس فون سے ختم';

  @override
  String get homeMessagesAndContactGoneDesk => 'پیغامات اور رابطہ، اس کمپیوٹر سے ختم';

  @override
  String get homeDeleteThisChat => 'یہ چیٹ ڈیلیٹ کریں؟';

  @override
  String homeEveryMessageWithGoes(Object c) {
    return '$c کے ساتھ ہر پیغام ختم ہو جائے گا، اور وہ رابطہ نہیں رہیں گے۔ اس سے صرف یہ فون صاف ہوتا ہے۔ ان کی کاپی ان کے پاس رہتی ہے۔ اگر وہ دوبارہ پیغام بھیجیں تو وہ درخواستوں میں آئے گا۔';
  }

  @override
  String homeEveryMessageWithGoesDesk(Object c) {
    return '$c کے ساتھ ہر پیغام ختم ہو جائے گا، اور وہ رابطہ نہیں رہیں گے۔ اس سے صرف یہ کمپیوٹر صاف ہوتا ہے۔ ان کی کاپی ان کے پاس رہتی ہے۔ اگر وہ دوبارہ پیغام بھیجیں تو وہ درخواستوں میں آئے گا۔';
  }

  @override
  String get homeQueued => 'قطار میں';

  @override
  String get homeBlocked => 'بلاک شدہ';

  @override
  String get homeRoomInvite => 'روم کی دعوت';

  @override
  String get homeNow => 'ابھی';

  @override
  String homeM(Object inMinutes) {
    return '$inMinutes منٹ';
  }

  @override
  String homeH(Object inHours) {
    return '$inHours گھنٹے';
  }

  @override
  String get homeYesterday => 'کل';

  @override
  String homeD(Object inDays) {
    return '$inDays دن';
  }

  @override
  String get homeNoteToSelf => 'اپنے لیے نوٹ';

  @override
  String get homeOnlyOnThisPhone => 'صرف اس فون پر';

  @override
  String get homeOnlyOnThisPhoneDesk => 'صرف اس کمپیوٹر پر';

  @override
  String get homeSaved => 'سیو کیے گئے';

  @override
  String get homeKeptFromEveryChat => 'ہر چیٹ سے رکھے گئے';

  @override
  String get homeRequests => 'درخواستیں';

  @override
  String home1PersonWantsTo(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString لوگ آپ سے رابطہ کرنا چاہتے ہیں',
      one: '$countString شخص آپ سے رابطہ کرنا چاہتا ہے',
    );
    return '$_temp0';
  }

  @override
  String introduceGotItButCould(Object b, Object c) {
    return '$b کو مل گیا، لیکن $c تک رسائی نہیں ہو سکی';
  }

  @override
  String introduceGotItButCouldNotBe(Object c, Object b) {
    return '$c کو مل گیا، لیکن $b تک رسائی نہیں ہو سکی';
  }

  @override
  String introduceIntroduced(Object b, Object c) {
    return '$b اور $c کے پاس اب ایک دوسرے کا کارڈ ہے';
  }

  @override
  String get introduceCouldNotReachEither => 'دونوں میں سے کسی تک رسائی نہیں ہو سکی۔ بعد میں دوبارہ کوشش کریں';

  @override
  String introduceIntroduceTo(Object peerName) {
    return '$peerName کا تعارف کروائیں...';
  }

  @override
  String get introduceBothOfThemGet => 'دونوں کو ایک دوسرے کا کارڈ ملتا ہے۔ کوئی بھی دوسرے کے لیے آپ کا رکھا نام نہیں دیکھتا۔';

  @override
  String get introduceNoOneElseTo => 'تعارف کروانے کے لیے ابھی کوئی اور نہیں۔ پہلے ایک اور رابطہ شامل کریں۔';

  @override
  String get introduceANoteLikeMy => 'ایک نوٹ، جیسے “میرا کزن” (اختیاری)';

  @override
  String introduceOfIntroductionsLeftThis(int max, int left) {
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String maxString = maxNumberFormat.format(max);
    final intl.NumberFormat leftNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String leftString = leftNumberFormat.format(left);

    String _temp0 = intl.Intl.pluralLogic(
      max,
      locale: localeName,
      other: 'اس ہفتے $maxString میں سے $leftString تعارف باقی',
      one: 'اس ہفتے $maxString میں سے $leftString تعارف باقی',
    );
    return '$_temp0';
  }

  @override
  String introduceNoIntroductionsLeftNext(Object refillPhrase) {
    return 'کوئی تعارف باقی نہیں۔ اگلا $refillPhrase دستیاب ہوگا';
  }

  @override
  String get introduceIntroduce => 'تعارف کروائیں';

  @override
  String get keyVerificationSafetyNumber => 'حفاظتی نمبر';

  @override
  String get keyVerificationNewNumber => 'یہ کھلا ہونے کے دوران ان کا سیکیورٹی کوڈ بدل گیا۔ یہ نیا نمبر ہے: اسے دوبارہ ملائیں۔';

  @override
  String get keyVerificationKeyMoved => 'ان کا سیکیورٹی کوڈ ابھی بدلا ہے۔ نیا نمبر ملائیں۔';

  @override
  String keyVerificationNoKeyYet(Object peerName) {
    return '$peerName کی طرف سے ابھی کوئی کلید نہیں آئی۔ جب وہ آپ کو لکھیں گے تو ان کا نمبر یہاں نظر آئے گا۔';
  }

  @override
  String keyVerificationWith(Object peerName) {
    return '$peerName کے ساتھ';
  }

  @override
  String keyVerificationCompareAll(Object peerName) {
    return '$peerName کے ساتھ آمنے سامنے یا کسی بھروسے کی کال پر سارے 12 گروپ ملائیں۔ اگر ہر گروپ مل جائے تو بیچ میں کوئی نہیں اور آپ کے پیغامات صرف آپ دونوں کے لیے ہیں۔';
  }

  @override
  String get keyVerificationOtherChannel => 'لکھ کر ملانا بھی کام کرتا ہے: اسے Kryfo کے علاوہ کسی اور ذریعے سے بھیجیں، جیسے ای میل یا کوئی اور میسنجر۔';

  @override
  String get keyVerificationVerified => 'تصدیق شدہ';

  @override
  String get keyVerificationMarkAsVerified => 'تصدیق شدہ کے طور پر نشان لگائیں';

  @override
  String get lockFileThatPasswordDoesNot => 'یہ پاس ورڈ اسے نہیں کھولتا۔';

  @override
  String get lockFileThisFileIsDamaged => 'یہ فائل خراب ہے۔';

  @override
  String get lockFileThisFileWasLocked => 'یہ فائل پاس ورڈ سے نہیں، کلید سے لاک کی گئی تھی۔';

  @override
  String get lockFileThisIsNotA => 'یہ لاک فائل نہیں ہے۔';

  @override
  String get lockFileNotEnoughFreeMemory => 'ابھی کافی خالی میموری نہیں۔';

  @override
  String get lockFileStopped => 'رک گیا۔';

  @override
  String get lockFileItNeedsAPassword => 'اسے پاس ورڈ چاہیے۔';

  @override
  String get lockFileKryfoCouldNotRead => 'Kryfo فائل پڑھ یا لکھ نہیں سکا۔';

  @override
  String get lockFileCheckCapitalsAndSpaces => 'بڑے حروف اور خالی جگہیں دیکھیں۔ کوئی اسے ری سیٹ نہیں کر سکتا۔';

  @override
  String get lockFileItMayHaveBeen => 'شاید راستے میں یہ ادھوری رہ گئی۔ دوبارہ بھیجنے کا کہیں۔ کچھ سیو نہیں ہوا۔';

  @override
  String get lockFileItOpensWithThe => 'یہ اسی شخص کی کلید فائل سے کھلتی ہے جس کے لیے بنائی گئی، کمپیوٹر پر age ٹول میں۔ Kryfo پاس ورڈ والی قسم کھولتا ہے۔';

  @override
  String get lockFileKryfoOpensFilesLocked => 'Kryfo وہ فائلیں کھولتا ہے جو age سے لاک کی گئی ہوں۔ ان کے نام عموماً .age پر ختم ہوتے ہیں۔';

  @override
  String get lockFileCloseAFewApps => 'کچھ ایپس بند کریں اور دوبارہ کوشش کریں۔ پاس ورڈ کی جانچ کو ایک لمحے کے لیے چند سو میگابائٹ چاہئیں۔';

  @override
  String get lockFileNothingWasSaved => 'کچھ سیو نہیں ہوا۔';

  @override
  String get lockFileTypeOneOrLet => 'خود لکھیں، یا Kryfo کو چار الفاظ تجویز کرنے دیں۔';

  @override
  String get lockFileTheAppThatHolds => 'جس ایپ میں یہ ہے شاید اس نے واپس لے لی۔ دوبارہ چنیں۔';

  @override
  String get lockFileHidePassword => 'پاس ورڈ چھپائیں';

  @override
  String get lockFileShowPassword => 'پاس ورڈ دکھائیں';

  @override
  String get lockFileChangeFile => 'فائل بدلیں';

  @override
  String get lockFileChange => 'بدلیں';

  @override
  String lockFileOf(Object prettySize, Object prettySize2) {
    return '$prettySize2 میں سے $prettySize';
  }

  @override
  String get lockFileEverythingStaysOnThis => 'سب کچھ اسی فون پر رہتا ہے۔';

  @override
  String get lockFileEverythingStaysOnThisDesk => 'سب کچھ اسی کمپیوٹر پر رہتا ہے۔';

  @override
  String get lockFileCouldNotMakeOne => 'نہیں بن سکا۔ خود لکھیں۔';

  @override
  String get lockFileWriteItDownBefore => 'فائل لاک کرنے سے پہلے اسے لکھ لیں';

  @override
  String get lockFileNoAppOnThis => 'اس فون کی کسی ایپ نے فائل نہیں لی۔';

  @override
  String get linkNoAppOpens => 'اس فون کی کوئی ایپ یہ لنک نہیں کھولتی۔';

  @override
  String get linkNoAppOpensDesk => 'اس کمپیوٹر کی کوئی ایپ یہ لنک نہیں کھولتی۔';

  @override
  String get placeStubLocation => 'مقام';

  @override
  String get lockFileSaved => 'سیو ہو گئی';

  @override
  String get lockFileCouldNotSaveIt => 'وہاں سیو نہیں ہو سکی۔ کوئی اور فولڈر آزمائیں۔';

  @override
  String get lockFileLocked => 'لاک شدہ';

  @override
  String get lockFileLockAFile => 'فائل لاک کریں';

  @override
  String get lockFileMixingThePassword => 'پاس ورڈ ملایا جا رہا ہے';

  @override
  String get lockFileLocking => 'لاک ہو رہی ہے';

  @override
  String get lockFileSaveToFiles => 'Files میں سیو کریں';

  @override
  String get lockFileSaveToFilesDesk => 'فائل سیو کریں';

  @override
  String get lockFileLockFile => 'فائل لاک کریں';

  @override
  String get lockFileOnePassword => 'ایک پاس ورڈ۔';

  @override
  String get lockFileNothingElseOpensIt => 'اسے اور کوئی چیز نہیں کھولتی۔';

  @override
  String get lockFileFile => 'فائل';

  @override
  String lockFileFromFiles(Object prettySize) {
    return '$prettySize · Files سے';
  }

  @override
  String get lockFileFromFiles2 => 'Files سے';

  @override
  String get lockFilePassword => 'پاس ورڈ';

  @override
  String get lockFileSuggestFourWords => 'چار الفاظ تجویز کریں';

  @override
  String get lockFileTypeItAgain => 'دوبارہ لکھیں';

  @override
  String get lockFileTheTwoDoNot => 'دونوں ابھی ایک جیسے نہیں۔';

  @override
  String get lockFileHideTheFileName => 'فائل کا نام چھپائیں';

  @override
  String lockFileItWillBeCalled(Object name) {
    return 'اس کا نام “$name” ہوگا۔ انہیں بتا دیں کہ یہ کس قسم کی فائل ہے۔';
  }

  @override
  String get lockFileTheNameAloneCan => 'صرف نام سے ہی پتہ چل سکتا ہے کہ اندر کیا ہے۔';

  @override
  String get lockFileAnyoneWithThePassword => 'جس کے پاس پاس ورڈ ہو وہ اسے کھول سکتا ہے، Kryfo میں یا کسی بھی کمپیوٹر پر مفت ٹول age سے۔ اسے بھول جائیں تو فائل ہمیشہ کے لیے ضائع۔ کوئی اسے ری سیٹ نہیں کر سکتا۔';

  @override
  String get lockFileLocked2 => 'لاک ہو گئی۔';

  @override
  String get lockFileOnlyThePasswordOpens => 'اسے صرف پاس ورڈ ہی کھولتا ہے۔';

  @override
  String lockFileSafeToEmailOr(Object prettySize) {
    return '$prettySize · ای میل یا USB اسٹک پر بھیجی جا سکتی ہے';
  }

  @override
  String get lockFileNoKryfoOnThe => 'دوسری طرف Kryfo نہیں؟ کمپیوٹر پر:';

  @override
  String get lockFileItAsksForThe => 'یہ پاس ورڈ مانگے گا۔ age مفت ہے، age-encryption.org پر';

  @override
  String lockTooManyTriesS(Object lockState) {
    return 'بہت زیادہ کوششیں · $lockState سیکنڈ';
  }

  @override
  String get lockNotIt => 'یہ نہیں';

  @override
  String get lockYourPin => 'آپ کا PIN';

  @override
  String get lockUseFingerprint => 'فنگر پرنٹ استعمال کریں';

  @override
  String get lockSetupUnlockWithFingerprint => 'فنگر پرنٹ سے ان لاک کریں؟';

  @override
  String get lockSetupThePinStillWorks => 'PIN جب چاہیں کام کرتا رہے گا۔ یہ بس زیادہ تیز ہے۔';

  @override
  String get lockSetupUseFingerprint => 'فنگر پرنٹ استعمال کریں';

  @override
  String get lockSetupTurningOn => 'آن ہو رہا ہے…';

  @override
  String get lockSetupPinOnly => 'صرف PIN';

  @override
  String get lockSetupOnceMore => 'ایک بار اور';

  @override
  String get lockSetupSetAPin => 'PIN بنائیں';

  @override
  String get lockSetupThoseWereDifferentFrom => 'یہ مختلف تھے۔ شروع سے کریں۔';

  @override
  String get lockSetupTheSameFourDigits => 'وہی ہندسے دوبارہ';

  @override
  String get lockSetupFourDigitsAnythingYou => 'چار یا زیادہ ہندسے، جو آپ کو یاد رہیں';

  @override
  String get modesFast => 'تیز';

  @override
  String get modesNotChanged => 'موڈ نہیں بدلا۔ دوبارہ کوشش کریں۔';

  @override
  String get modesSwitching => 'بدل رہا ہے…';

  @override
  String get modesSpeed => 'رفتار';

  @override
  String get modesPrivacy => 'اور پرائیویسی';

  @override
  String get movedWipeThisPhone => 'اس فون سے Kryfo مٹائیں؟';

  @override
  String get movedWipeThisPhoneDesk => 'اس کمپیوٹر سے Kryfo مٹائیں؟';

  @override
  String get movedEverythingKryfoHoldsHere => 'یہاں Kryfo کے پاس جو کچھ ہے سب ختم ہو جائے گا: پیغامات، رابطے، کلیدیں۔ دوسری ڈیوائس پر یہ سب رہے گا۔ اسے واپس نہیں کیا جا سکتا۔';

  @override
  String get movedWipeIt => 'مٹا دیں';

  @override
  String get movedNotMovingAfterAll => 'آخر منتقل نہیں ہو رہے؟';

  @override
  String get movedOnlyDoThisIf => 'یہ صرف تب کریں جب بیک اپ کہیں امپورٹ نہ ہوا ہو۔ اگر ہوا ہے تو اب دو ڈیوائسز پر ایک ہی پہچان ہے، اور دونوں پر پیغامات گم ہونے لگیں گے۔';

  @override
  String get movedIMStayingHere => 'مجھے یہیں رہنا ہے';

  @override
  String get movedStayingHere => 'یہیں رہنا';

  @override
  String movedKryfoWillCloseNow(Object myId) {
    return 'Kryfo اب بند ہوگا۔ $myId کے طور پر دوبارہ کھولنے کے لیے آئیکن پر ٹیپ کریں۔';
  }

  @override
  String movedKryfoWillCloseNowDesk(Object myId) {
    return 'Kryfo اب بند ہوگا۔ $myId کے طور پر کھولنے کے لیے اسے دوبارہ شروع کریں۔';
  }

  @override
  String get movedReopenKryfo => 'Kryfo دوبارہ کھولیں';

  @override
  String get movedThisKryfoHasMoved => 'یہ Kryfo منتقل ہو چکا ہے';

  @override
  String movedIsNowOnAnother(Object myId) {
    return '$myId اب کسی اور ڈیوائس پر ہے۔ یہ فون اب بھی دکھا سکتا ہے کہ یہاں کیا تھا، لیکن اس پر کچھ نیا نہیں آئے گا، اور یہاں سے آپ جو بھیجیں گے وہ کسی تک نہیں پہنچے گا۔';
  }

  @override
  String movedIsNowOnAnotherDesk(Object myId) {
    return '$myId اب کسی اور ڈیوائس پر ہے۔ یہ کمپیوٹر اب بھی دکھا سکتا ہے کہ یہاں کیا تھا، لیکن اس پر کچھ نیا نہیں آئے گا، اور یہاں سے آپ جو بھیجیں گے وہ کسی تک نہیں پہنچے گا۔';
  }

  @override
  String get movedKeepItToRead => 'پڑھنے کے لیے رکھیں';

  @override
  String get movedWipeThisPhone2 => 'اس فون سے Kryfo مٹائیں';

  @override
  String get movedWipeThisPhone2Desk => 'اس کمپیوٹر سے Kryfo مٹائیں';

  @override
  String get movedIMNotMoving => 'مجھے منتقل نہیں ہونا';

  @override
  String get myKryfoAHandleIs3 => 'یوزر نیم 3 سے 20 حروف، ہندسوں یا _ کا ہوتا ہے';

  @override
  String get myKryfoInviteCopiedClearsIn => 'دعوت کاپی ہو گئی · 60 سیکنڈ میں مٹ جائے گی';

  @override
  String get myKryfoAddMeOnKryfo2 => 'Kryfo پر مجھے شامل کریں';

  @override
  String get myKryfoAddSomeone => 'کسی کو شامل کریں';

  @override
  String get myKryfoKryfoDoesnTScan => 'Kryfo آپ کے رابطے اسکین نہیں کرتا، یہی تو اصل بات ہے۔';

  @override
  String get myKryfoIfThisLinkEnds => 'اگر یہ لنک کہیں ایسی جگہ پہنچ جائے جہاں آپ نہیں چاہتے تھے تو سیٹنگز میں اسے ری سیٹ کریں۔ پھر جن کے پاس یہ ہے انہیں نیا لنک چاہیے ہوگا۔';

  @override
  String get myKryfoWayQr => 'QR کوڈ دکھائیں';

  @override
  String get myKryfoWayQrLine => 'ساتھ ہوں تو سب سے اچھا';

  @override
  String get myKryfoWayCode => 'کوڈ پڑھ کر سنائیں';

  @override
  String get myKryfoWayCodeLine => 'آٹھ ہندسے، دس منٹ';

  @override
  String get myKryfoWayLink => 'لنک بھیجیں';

  @override
  String get myKryfoWayLinkLine => 'کسی بھی میسنجر میں';

  @override
  String get myKryfoWayIntro => 'تعارف کروائیں';

  @override
  String get myKryfoWayIntroLine => 'ایک دوست جسے آپ دونوں جانتے ہیں';

  @override
  String get myKryfoWayName => 'ان کا @name لکھیں';

  @override
  String get myKryfoWayNameLine => 'اگر انہوں نے لیا ہو تو کام کرتا ہے';

  @override
  String get myKryfoMakeACode => 'کوڈ بنائیں';

  @override
  String get myKryfoAlreadyShareAFriend => 'Kryfo پر کوئی مشترکہ دوست ہے؟ وہ اپنی چیٹ سے آپ دونوں کا تعارف کروا سکتے ہیں، اور درخواست کی ضرورت نہیں رہتی۔';

  @override
  String get myKryfoHandleCopied => 'یوزر نیم کاپی ہو گیا';

  @override
  String get myKryfoPointYourPhonesAt => 'اپنے فونز ایک دوسرے کی طرف کریں۔ کچھ بھی کسی سرور سے نہیں گزرتا۔';

  @override
  String get myKryfoPointYourPhonesAtDesk => 'وہ اپنے فون سے یہ کوڈ اسکین کریں۔ کچھ بھی کسی سرور سے نہیں گزرتا۔';

  @override
  String get myKryfoScanTheirsInstead => 'اس کے بجائے ان کا اسکین کریں';

  @override
  String get myKryfoTheyReadYouA => 'وہ آپ کو کوڈ پڑھ کر سناتے ہیں';

  @override
  String get myKryfoYourLinkAppearsOnce => 'جڑنے کے بعد آپ کا لنک نظر آئے گا';

  @override
  String get myKryfoTheLinkCarriesYour => 'لنک میں آپ کے تین الفاظ، آپ کا پتہ اور چیٹ شروع کرنے کی کلیدیں ہوتی ہیں۔ یہ تب تک کام کرتا ہے جب تک آپ سیٹنگز میں اسے ری سیٹ نہ کریں۔';

  @override
  String get myKryfoSendTheLink => 'لنک بھیجیں';

  @override
  String get myKryfoAsACard => 'کارڈ کی صورت میں';

  @override
  String get myKryfoAnImageWithThe => 'QR والی ایک تصویر';

  @override
  String get myKryfoAsAFile => 'فائل کی صورت میں';

  @override
  String get myKryfoContactFile => 'رابطے کی فائل';

  @override
  String get myKryfoTheLookupAsksFor => 'تلاش میں صرف وہی ایک نام بھیجا جاتا ہے اور آپ کے بارے میں کچھ نہیں۔ انہیں آپ کا پہلا پیغام پھر بھی درخواست کے طور پر پہنچے گا۔';

  @override
  String get myKryfoLooking => 'تلاش ہو رہی ہے…';

  @override
  String get myKryfoFindThem => 'انہیں تلاش کریں';

  @override
  String get myKryfoYourAddressAppearsOnce => 'جڑنے کے بعد آپ کا پتہ نظر آئے گا';

  @override
  String get myKryfoAPublicHandle => 'ایک عوامی یوزر نیم';

  @override
  String get myKryfoPutItInA => 'اسے بائیو میں لکھیں۔ جو بھی اسے جانتا ہو آپ کو تلاش کر سکتا ہے۔';

  @override
  String get myKryfoANamePeopleCan => 'ایک نام جس سے لوگ آپ کو تلاش کر سکیں۔ جب تک آپ نہ لیں بند رہتا ہے۔';

  @override
  String get newGroupCouldNotCreate => 'نہیں بن سکا';

  @override
  String get newGroupNewGroup => 'نیا گروپ';

  @override
  String get newGroupCreating => 'بن رہا ہے…';

  @override
  String get newGroupCreate => 'بنائیں';

  @override
  String get newGroupGroupName => 'گروپ کا نام';

  @override
  String get newGroupMembers => 'ارکان';

  @override
  String get newGroupPickAtLeastOne => 'کم از کم ایک چنیں';

  @override
  String newGroupSelected(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString منتخب',
    );
    return '$_temp0';
  }

  @override
  String get newGroupAddAtLeastOne => 'گروپ بنانے سے پہلے کم از کم ایک رابطہ شامل کریں۔';

  @override
  String get newGroupNeedsContacts => 'گروپ آپ کے رابطوں سے بنتے ہیں';

  @override
  String get newGroupAddSomeoneFirst => 'پہلے کسی کو شامل کریں۔ روم کے لیے رابطوں کی ضرورت نہیں: جس کے پاس اس کا لنک ہو وہ شامل ہو سکتا ہے۔';

  @override
  String get notesDeleteThisNote => 'یہ نوٹ ڈیلیٹ کریں؟';

  @override
  String get notesHoldHint => 'نوٹ کاپی یا ڈیلیٹ کرنے کے لیے اسے دبائے رکھیں۔';

  @override
  String get notesMenu => 'نوٹس کا مینو';

  @override
  String get notesDeleteAll => 'سارے نوٹس ڈیلیٹ کریں';

  @override
  String get notesDeleteAllTitle => 'سارے نوٹس ڈیلیٹ کریں؟';

  @override
  String get notesDeleteAllLine => 'اس فون کا ہر نوٹ ہمیشہ کے لیے ختم ہو جائے گا۔';

  @override
  String get notesDeleteAllLineDesk => 'اس کمپیوٹر کا ہر نوٹ ہمیشہ کے لیے ختم ہو جائے گا۔';

  @override
  String get notesDeleteAllYes => 'سب ڈیلیٹ کریں';

  @override
  String get notesThisWeek => 'اس ہفتے';

  @override
  String get notesShowMore => 'مزید دکھائیں';

  @override
  String get notesShowLess => 'کم دکھائیں';

  @override
  String get notesGoneFromThisPhone => 'یہ اس فون سے ہمیشہ کے لیے ختم ہو گیا۔';

  @override
  String get notesGoneFromThisPhoneDesk => 'یہ اس کمپیوٹر سے ہمیشہ کے لیے ختم ہو گیا۔';

  @override
  String get notesNoteToSelf => 'اپنے لیے نوٹ';

  @override
  String get notesOnlyOnThisPhone => 'صرف اس فون پر';

  @override
  String get notesOnlyOnThisPhoneDesk => 'صرف اس کمپیوٹر پر';

  @override
  String get notesAQuietPlace => 'ایک پرسکون جگہ';

  @override
  String get notesJotAnythingDownIt => 'کچھ بھی لکھ لیں۔ یہ اسی فون پر رہتا ہے اور کبھی باہر نہیں جاتا۔';

  @override
  String get notesJotAnythingDownItDesk => 'کچھ بھی لکھ لیں۔ یہ اسی کمپیوٹر پر رہتا ہے اور کبھی باہر نہیں جاتا۔';

  @override
  String get notesJotSomethingDown => 'کچھ لکھ لیں…';

  @override
  String get notesExportNotes => 'نوٹس ایکسپورٹ کریں';

  @override
  String get notesExport => 'ایکسپورٹ';

  @override
  String get notesExportWorking => 'ایکسپورٹ ہو رہا ہے…';

  @override
  String notesExportCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString نوٹس، پرانے پہلے۔',
      one: 'ایک نوٹ، پرانا پہلے۔',
    );
    return '$_temp0';
  }

  @override
  String get notesExportZip => 'تصویریں اور صوتی نوٹس ان کے ساتھ ایک zip میں جاتے ہیں۔';

  @override
  String get notesExportText => 'سادہ متن';

  @override
  String get notesExportTextLine => 'ایک .txt فائل جو کہیں بھی کھلتی ہے';

  @override
  String get notesExportMarkdown => 'Markdown';

  @override
  String get notesExportMarkdownLine => 'عنوانات والی ایک .md فائل، نوٹس ایپس کے لیے';

  @override
  String get notesExportLock => 'پاس فریز سے لاک کریں';

  @override
  String get notesExportLockLine => 'اسے ٹولز میں “لاک فائل کھولیں” سے کھولیں، یا کمپیوٹر پر age سے';

  @override
  String get notesExportPlainTitle => 'پاس فریز کے بغیر ایکسپورٹ کریں؟';

  @override
  String get notesExportPlainLine => 'جسے بھی یہ فائل ملے وہ اسے پڑھ سکتا ہے۔';

  @override
  String get notesExportPlainYes => 'اس کے بغیر ایکسپورٹ کریں';

  @override
  String get notesExportKeepLock => 'پاس فریز رکھیں';

  @override
  String get notesExportNotSaved => 'نوٹس سیو نہیں ہوئے۔ فائل ابھی یہیں ہے۔';

  @override
  String get notesExportGone => 'Kryfo لاک ہونے پر فائل صاف ہو گئی۔ نئی بنانے کے لیے دوبارہ ایکسپورٹ کریں۔';

  @override
  String get notesExportHoldsInstaller => 'اس ایکسپورٹ میں ایک ایپ انسٹالر ہے، اس لیے اسے شیئر نہیں کیا جا سکتا۔ اس کے بجائے اسے اپنے فون پر سیو کریں۔';

  @override
  String get notesExportHoldsInstallerDesk => 'اس ایکسپورٹ میں ایک ایپ انسٹالر ہے، اس لیے اسے شیئر نہیں کیا جا سکتا۔ اس کے بجائے اسے اس کمپیوٹر پر سیو کریں۔';

  @override
  String get notesExportSaved => 'نوٹس سیو ہو گئے';

  @override
  String notesExportSavedIn(String place) {
    return 'نوٹس $place میں سیو ہو گئے';
  }

  @override
  String get notesExportSavedUnchecked => 'نوٹس سیو ہو گئے، لیکن Kryfo کاپی کو جانچ نہیں سکا';

  @override
  String get notesExportFailed => 'نوٹس ایکسپورٹ نہیں ہو سکے۔ کچھ سیو نہیں ہوا۔';

  @override
  String get notesExportTooLarge => 'ایکسپورٹ کے لیے بہت بڑا۔ تصویریں اور صوتی نوٹس 4 GB یا اس سے زیادہ ہیں۔';

  @override
  String get notesExportSubject => 'Kryfo نوٹس';

  @override
  String get onboardingPrivateByDefault => 'شروع سے نجی';

  @override
  String get onboardingPrivateMessaging => 'نجی پیغام رسانی،\n*بغیر کسی چھپی شرط کے*۔';

  @override
  String get onboardingYourNameIsThree => '*آپ کا نام تین الفاظ ہیں۔*\nنہ فون نمبر، نہ ای میل، نہ ایڈریس بک۔';

  @override
  String get onboardingNobodyGetsInUnless => '*آپ کی مرضی کے بغیر کوئی اندر نہیں آتا۔*\nعوامی @name کے بغیر کوئی آپ کو تلاش نہیں کر سکتا۔\nاجنبی صرف دستک دے سکتے ہیں۔';

  @override
  String get onboardingTheFirstConnectionTakes => '*پہلی بار جڑنے میں ایک منٹ لگتا ہے۔*\nKryfo پہلے ایک نجی راستہ بناتا ہے۔ پھر یہ تیز ہے۔';

  @override
  String get onboardingBegin => 'شروع کریں';

  @override
  String get onboardingHaveABackupRestore => 'بیک اپ ہے؟ بحال کریں →';

  @override
  String get onboardingKryfoIsOpenSource => 'Kryfo اوپن سورس ہے';

  @override
  String get onboardingYourKryfoId => 'آپ کا نام';

  @override
  String get onboardingGeneratedFromAKey => 'ایک ایسی کلید سے بنا جو صرف اس فون کے پاس ہے۔\n*یہ الفاظ کسی اور کے پاس نہیں۔*';

  @override
  String get onboardingGeneratedFromAKeyDesk => 'ایک ایسی کلید سے بنا جو صرف اس کمپیوٹر کے پاس ہے۔\n*یہ الفاظ کسی اور کے پاس نہیں۔*';

  @override
  String get onboardingTryAnother => 'کوئی اور آزمائیں';

  @override
  String get onboardingUseThisName => 'یہ نام لیں →';

  @override
  String get onboardingThreeWords => 'تین الفاظ۔ *صرف آپ کے۔*';

  @override
  String get onboardingContinue => 'جاری رکھیں →';

  @override
  String get onboardingKryfoBuildsAPrivateRouteBefore => 'کچھ بھی بھیجنے سے پہلے Kryfo ایک نجی راستہ بناتا ہے۔ جب آپ آف لائن ہوں تو پیغامات انتظار کرتے ہیں اور آپ کے واپس آنے پر پہنچ جاتے ہیں۔';

  @override
  String get onboardingYourIdentityLivesOn => 'آپ کی پہچان اسی فون پر رہتی ہے۔\nتیار ہوں تو سیٹنگز میں اس کا بیک اپ لیں۔';

  @override
  String get onboardingYourIdentityLivesOnDesk => 'آپ کی پہچان اسی کمپیوٹر پر رہتی ہے۔\nتیار ہوں تو سیٹنگز میں اس کا بیک اپ لیں۔';

  @override
  String get onboardingSilentAndAtThe => 'خاموش، اطلاعات کی فہرست میں سب سے نیچے';

  @override
  String get onboardingItNeverBuzzesTurn => 'یہ کبھی وائبریٹ نہیں کرتا۔\nاسے بند کریں تو پیغامات Kryfo کھولنے تک انتظار کریں گے۔';

  @override
  String get onboardingGotIt => 'سمجھ گئے →';

  @override
  String get onboardingEveryWayToAdd => 'کسی کو شامل کرنے کے سب طریقے';

  @override
  String get onboardingShowYourCodeSend => 'اپنا کوڈ دکھائیں، لنک شیئر کریں، یا ان کا @name لکھیں۔';

  @override
  String get onboardingScanTheirs => 'ان کا اسکین کریں';

  @override
  String get onboardingPointTheCameraAt => 'کیمرا ان کے کوڈ کی طرف کریں';

  @override
  String get onboardingNotNowAddPeople => 'ابھی نہیں · لوگوں کو بعد میں شامل کریں';

  @override
  String get openLockedOpened => 'کھل گئی';

  @override
  String get openLockedOpenALockedFile => 'لاک فائل کھولیں';

  @override
  String get openLockedCheckingThePassword => 'پاس ورڈ جانچا جا رہا ہے';

  @override
  String get openLockedOpening => 'کھل رہی ہے';

  @override
  String get openLockedFile => 'فائل';

  @override
  String get openLockedOpenFile => 'فائل کھولیں';

  @override
  String get openLockedTypeThePassword => 'پاس ورڈ لکھیں۔';

  @override
  String get openLockedItOpensOnThis => 'یہ اسی فون پر کھلتی ہے۔';

  @override
  String get openLockedItOpensOnThisDesk => 'یہ اسی کمپیوٹر پر کھلتی ہے۔';

  @override
  String get openLockedLockedFile => 'لاک فائل';

  @override
  String openLockedFromFiles(Object prettySize) {
    return '$prettySize · Files سے';
  }

  @override
  String get openLockedFromFiles2 => 'Files سے';

  @override
  String get openLockedPassword => 'پاس ورڈ';

  @override
  String get openLockedThePasswordIsChecked => 'پہلے پاس ورڈ جانچا جاتا ہے۔ صرف اس کے بعد Kryfo پوچھتا ہے کہ کھلی فائل کہاں رکھنی ہے، اور وہ سیدھی وہیں جاتی ہے۔';

  @override
  String get openLockedOpened2 => 'کھل گئی۔';

  @override
  String get openLockedSavedWhereYouChose => 'آپ کی چنی ہوئی جگہ پر سیو ہو گئی۔';

  @override
  String get pairCodePairingCode => 'جوڑنے کا کوڈ';

  @override
  String get pairCodeShowACode => 'کوڈ دکھائیں';

  @override
  String get pairCodeEnterOne => 'کوڈ درج کریں';

  @override
  String get pairCodeLooking => 'تلاش ہو رہی ہے…';

  @override
  String get pairCodeNothingThereYetTrying => 'ابھی وہاں کچھ نہیں · دوبارہ کوشش ہو رہی ہے';

  @override
  String get pairCodeNothingAtThatCode => 'اس کوڈ پر کچھ نہیں۔ شاید اس کی مدت ختم ہو گئی، یا انہوں نے ابھی شیئر نہیں کیا۔';

  @override
  String get pairCodeUnreached => 'ریلے تک رسائی نہیں ہوئی۔ تھوڑی دیر میں دوبارہ کوشش کریں۔';

  @override
  String get pairCodeFailed => 'یہ نہیں ہوا۔ دوبارہ کوشش کریں۔';

  @override
  String get pairCodeAddThem => 'شامل کریں';

  @override
  String get pairCodeKeyNumber => 'کلید نمبر';

  @override
  String get pairCodeNotAdded => 'شامل نہیں کیا گیا۔ ان سے نیا کوڈ مانگیں۔';

  @override
  String get pairCodeEightDigits => 'آٹھ ہندسے';

  @override
  String get pairCodeTypeTheEightDigits => 'وہ آٹھ ہندسے لکھیں جو انہوں نے پڑھ کر سنائے۔';

  @override
  String get pairCodeOldCode => 'یہ کوڈ Kryfo کے پرانے ورژن کا ہے۔ دونوں فونز پر Kryfo 0.6 یا نیا چاہیے۔';

  @override
  String get pairCodeOldCodeDesk => 'یہ کوڈ Kryfo کے پرانے ورژن کا ہے۔ دونوں ڈیوائسز پر Kryfo 0.6 یا نیا چاہیے۔';

  @override
  String get pairCodeBothNeed06 => 'دونوں فونز پر Kryfo 0.6 یا نیا چاہیے۔';

  @override
  String get pairCodeBothNeed06Desk => 'دونوں ڈیوائسز پر Kryfo 0.6 یا نیا چاہیے۔';

  @override
  String get pairCodeWaitingForThem => 'ان کا انتظار…';

  @override
  String get pairCodeStillWaiting => 'ابھی انتظار ہے۔ اگر ان کی اسکرین کہے کہ غلط کوڈ لکھا گیا ہے تو مل کر ہندسے جانچیں۔';

  @override
  String get pairCodeUnanswered => 'کوئی جواب نہیں آیا۔ ان کے ساتھ کوڈ جانچیں اور دوبارہ لکھیں۔';

  @override
  String get pairCodeTooManyTries => 'یہ کوڈ تین بار آزمایا جا چکا ہے۔ ان سے نیا مانگیں۔';

  @override
  String get pairCodeRanOut => 'اس کوڈ کی مدت ختم ہو گئی۔ ان سے نیا مانگیں۔';

  @override
  String get pairCodeMatched => 'کوڈ مل گیا۔ ایک دوسرے کو شامل کریں؟';

  @override
  String get pairCodeNotThem => 'یہ وہ نہیں';

  @override
  String get pairCodePanelReadEightDigitsOut => 'آٹھ ہندسے بلند آواز میں پڑھیں اور آپ ایک دوسرے کو شامل کر لیں گے۔ اور کچھ دینے لینے کی ضرورت نہیں۔';

  @override
  String get pairCodePanelOrMakeACode => 'یا پڑھ کر سنانے کے لیے کوڈ بنائیں';

  @override
  String get pairCodePanelTheyOpenKryfoEight => 'وہ Kryfo کھولیں، شامل کریں پر ٹیپ کریں، جوڑنے کا کوڈ چنیں اور یہ آٹھ ہندسے لکھیں۔ اگلے شخص کے لیے نیا بنائیں۔';

  @override
  String get pairCodePanelWrongTyped => 'غلط کوڈ لکھا گیا۔ دوبارہ آہستہ سے پڑھ کر سنائیں۔';

  @override
  String get pairCodePanelThreeWrong => 'تین بار غلط کوڈ لکھا گیا، اس لیے یہ رک گیا۔ نیا بنائیں۔';

  @override
  String get pairCodePanelNotAdded => 'شامل نہیں کیا گیا۔ جب وہ تیار ہوں تو نیا کوڈ بنائیں۔';

  @override
  String get panicSetupThoseWereDifferentFrom => 'یہ مختلف تھے۔ شروع سے کریں۔';

  @override
  String get panicSetupOnceMore => 'ایک بار اور';

  @override
  String get panicSetupTheSameFourDigits => 'وہی ہندسے دوبارہ';

  @override
  String get photoKnowsEverythingInside => 'اندر سب کچھ';

  @override
  String get photoKnowsVideo => 'ویڈیو';

  @override
  String get photoKnowsPhoto => 'تصویر';

  @override
  String get photoKnowsVideoCleaner => 'ویڈیو کلینر';

  @override
  String get photoKnowsPhotoCleaner => 'فوٹو کلینر';

  @override
  String get photoKnowsRemoveAllOfIt => 'سب ہٹا دیں';

  @override
  String get photoKnowsKeepItAsIt => 'جیسا ہے ویسا رکھیں';

  @override
  String get photoKnowsReadingTheFile => 'فائل پڑھی جا رہی ہے';

  @override
  String photoKnowsOf(Object prettySize, Object prettySize2) {
    return '$prettySize2 میں سے $prettySize';
  }

  @override
  String get photoKnowsEverythingStaysOnThis => 'سب کچھ اسی فون پر رہتا ہے۔';

  @override
  String get photoKnowsEverythingStaysOnThisDesk => 'سب کچھ اسی کمپیوٹر پر رہتا ہے۔';

  @override
  String photoKnowsMapWithAPin(Object place) {
    return 'پن والا نقشہ۔ $place';
  }

  @override
  String get photoKnowsDrawnOffline => 'آف لائن بنایا گیا';

  @override
  String photoKnowsShowEverything(Object title) {
    return '$title۔ سب کچھ دکھائیں';
  }

  @override
  String get pinsAppLock => 'ایپ لاک';

  @override
  String get pinsYourPin => 'آپ کا PIN';

  @override
  String get commonOn => 'آن';

  @override
  String get commonOff => 'آف';

  @override
  String get pinsOpensKryfoFourDigits => 'Kryfo کھولتا ہے۔ سامنے آنے پر مانگا جاتا ہے۔';

  @override
  String get pinsChangePin => 'PIN بدلیں';

  @override
  String get pinsSetAPin => 'PIN بنائیں';

  @override
  String get pinsTurnOff => 'بند کریں';

  @override
  String get pinsTurnOffTheApp => 'ایپ لاک بند کریں؟';

  @override
  String get pinsThePinGoesAnd => 'PIN ختم ہو جائے گا، اور اس کے ساتھ مٹانے والا PIN اور سب چھپی چیٹس بھی۔ جس کے ہاتھ میں آپ کا فون ہو وہ آپ کی طرح Kryfo کھول لے گا۔';

  @override
  String get pinsThePinGoesAndDesk => 'PIN ختم ہو جائے گا، اور اس کے ساتھ مٹانے والا PIN اور سب چھپی چیٹس بھی۔ جو بھی آپ کے کمپیوٹر پر ہو وہ آپ کی طرح Kryfo کھول لے گا۔';

  @override
  String get pinsUnlockWithFingerprint => 'فنگر پرنٹ سے ان لاک';

  @override
  String get pinsFingerOpensDecoy => 'نقلی PIN ہونے تک بند: فنگر پرنٹ صرف نقلی ایپ کھولتا ہے۔';

  @override
  String get pinsWipePin => 'مٹانے والا PIN';

  @override
  String get pinsNeedsAPinFirst => 'پہلے PIN چاہیے';

  @override
  String get pinsSet => 'بنائیں';

  @override
  String get pinsChangeWipePin => 'مٹانے والا PIN بدلیں';

  @override
  String get pinsRemove => 'ہٹائیں';

  @override
  String get pinsRemoveTheWipePin => 'مٹانے والا PIN ہٹائیں؟';

  @override
  String get pinsTheLockScreenKeeps => 'لاک اسکرین آپ کا PIN رکھے گی۔ مٹانے والا PIN کچھ نہیں کرے گا۔';

  @override
  String profileCopied(Object what) {
    return '$what کاپی ہو گیا';
  }

  @override
  String get profileProfile => 'پروفائل';

  @override
  String get profileKryfoId => 'آپ کا نام';

  @override
  String get profileOnionAddress => 'Onion پتہ';

  @override
  String get profileSupporterBadge => 'حامی بیج';

  @override
  String profileYouAreAThank(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'آپ حامی ہیں۔ شکریہ۔',
        'patron': 'آپ سرپرست ہیں۔ شکریہ۔',
        'guardian': 'آپ نگہبان ہیں۔ شکریہ۔',
        'other': 'آپ حامی ہیں۔ شکریہ۔',
      },
    );
    return '$_temp0';
  }

  @override
  String get profileShowMyBadge => 'میرا بیج دکھائیں';

  @override
  String get profileOnMyOwnScreens => 'میری اپنی اسکرینوں پر';

  @override
  String get profileLetContactsSeeIt => 'رابطوں کو دیکھنے دیں';

  @override
  String get profileOffByDefault => 'شروع میں بند';

  @override
  String get profileShareConnect => 'شیئر کریں اور جڑیں';

  @override
  String get profileMyKryfoCode => 'میرا Kryfo کوڈ';

  @override
  String get profileAddContact => 'رابطہ شامل کریں';

  @override
  String get profileGiveAgain => 'دوبارہ دیں';

  @override
  String get profileSupportKryfo => 'Kryfo کے ساتھ تعاون کریں';

  @override
  String get profileKryfoRunsOnWhat => 'Kryfo لوگوں کے دیے پر چلتا ہے';

  @override
  String get profileKeepKryfoIndependent => 'Kryfo کو آزاد رکھیں';

  @override
  String get qrLink => 'لنک';

  @override
  String get qrYourLinkAsTyped => 'آپ کا لنک جیسا لکھا · کوئی ٹریکنگ ری ڈائریکٹ نہیں';

  @override
  String get qrText => 'متن';

  @override
  String get qrStaysInTheCode => 'کوڈ کے اندر ہی رہتا ہے · کوئی سرور اسے نہیں رکھتا';

  @override
  String get qrWiFi => 'Wi-Fi';

  @override
  String get qrMadeOnThisPhone => 'اسی فون پر بنا · کسی ویب سائٹ نے پاس ورڈ نہیں دیکھا';

  @override
  String get qrMadeOnThisPhoneDesk => 'اسی کمپیوٹر پر بنا · کسی ویب سائٹ نے پاس ورڈ نہیں دیکھا';

  @override
  String get qrNetworkName => 'نیٹ ورک کا نام';

  @override
  String get qrPassword => 'پاس ورڈ';

  @override
  String get qrContact => 'رابطہ';

  @override
  String get qrOnlyWhatYouType => 'صرف جو آپ لکھیں · آپ کے رابطوں سے کچھ نہیں';

  @override
  String get qrName => 'نام';

  @override
  String get qrPhone => 'فون';

  @override
  String get qrEmail => 'ای میل';

  @override
  String get qrOpensTheirMailApp => 'ان کی میل ایپ کھولتا ہے · یہاں سے کچھ نہیں بھیجا جاتا';

  @override
  String get qrTo => 'بنام';

  @override
  String get qrSubject => 'موضوع';

  @override
  String get qrANumberNothingElse => 'ایک نمبر · اور کچھ نہیں';

  @override
  String get qrNumber => 'نمبر';

  @override
  String get qrSms => 'SMS';

  @override
  String get qrOpensTheirMessagesApp => 'ان کی میسجز ایپ کھولتا ہے · یہاں سے کچھ نہیں بھیجا جاتا';

  @override
  String get qrMessage => 'پیغام';

  @override
  String get qrLocation => 'مقام';

  @override
  String get qrCoordinatesOnlyNoMap => 'صرف کوآرڈینیٹس · کسی نقشہ سروس سے نہیں پوچھا گیا';

  @override
  String get qrLatitude => 'عرض بلد';

  @override
  String get qrLongitude => 'طول بلد';

  @override
  String get qrBitcoin => 'Bitcoin';

  @override
  String get qrAddressAndAmountNo => 'پتہ اور رقم · بیچ میں کوئی ادائیگی سائٹ نہیں';

  @override
  String get qrAddress => 'پتہ';

  @override
  String get qrAmountInBtc => 'BTC میں رقم';

  @override
  String get qrInk => 'سیاہی';

  @override
  String get qrAmber => 'کہربائی';

  @override
  String get qrViolet => 'بنفشی';

  @override
  String get qrCouldNotDrawThe => 'تصویر نہیں بن سکی۔';

  @override
  String get qrSavedToYourGallery => 'آپ کی گیلری میں سیو ہو گئی';

  @override
  String get qrCouldNotSaveIt => 'سیو نہیں ہو سکی۔ دیکھیں کہ فون میں جگہ ہے۔';

  @override
  String get qrCouldNotSaveItDesk => 'سیو نہیں ہو سکی۔ دیکھیں کہ کمپیوٹر میں جگہ ہے۔';

  @override
  String get qrNoAppOnThis => 'اس فون کی کسی ایپ نے تصویر نہیں لی۔';

  @override
  String get qrTooMuchForOne => 'ایک کوڈ کے لیے بہت زیادہ۔ اسے چھوٹا کریں۔';

  @override
  String get qrThisIsALot => 'ایک کوڈ کے لیے یہ کافی زیادہ ہے۔ پرانے کیمرے اسے شاید نہ پڑھ سکیں۔';

  @override
  String get qrPrivateQrCode => 'نجی QR کوڈ';

  @override
  String get qrColour => 'رنگ';

  @override
  String get qrCopiedItLeavesThe => 'کاپی ہو گیا۔ ایک منٹ میں کلپ بورڈ سے ہٹ جائے گا';

  @override
  String get qrSecurity => 'سیکیورٹی';

  @override
  String get qrNone => 'کوئی نہیں';

  @override
  String get qrSaveImage => 'تصویر سیو کریں';

  @override
  String qrColour2(Object name) {
    return '$name رنگ';
  }

  @override
  String get qrTypeBelowAndThe => 'نیچے لکھیں اور\nکوڈ خود بن جائے گا';

  @override
  String get qrQrCode => 'QR کوڈ';

  @override
  String get qrHidePassword => 'پاس ورڈ چھپائیں';

  @override
  String get qrShowPassword => 'پاس ورڈ دکھائیں';

  @override
  String get qrCopyPassword => 'پاس ورڈ کاپی کریں';

  @override
  String get requestsSentAnAttachment => 'ایک اٹیچمنٹ بھیجی';

  @override
  String get requestsWantsToConnect => 'جڑنا چاہتے ہیں';

  @override
  String get requestsAccepted => 'قبول کر لیا';

  @override
  String get requestsDeclinedNotKept => 'مسترد کر دیا۔ ان کے نئے پیغامات محفوظ نہیں کیے جائیں گے۔';

  @override
  String requestsBlock(Object id) {
    return '$id کو بلاک کریں؟';
  }

  @override
  String get requestsNothingMoreFromThem => 'ان کی طرف سے آپ تک مزید کچھ نہیں پہنچے گا۔ ان کی درخواست اور اس کے پیغامات ختم ہو جائیں گے۔';

  @override
  String get requestsRequests => 'درخواستیں';

  @override
  String get requestsNoRequests => 'کوئی درخواست نہیں';

  @override
  String get requestsMessagesFromPeopleYou => 'جنہیں آپ نے شامل نہیں کیا ان کے پیغامات پہلے یہاں آتے ہیں۔';

  @override
  String get commonAccept => 'قبول کریں';

  @override
  String get requestsDecline => 'رد کریں';

  @override
  String get restoreThatFileIsNot => 'یہ فائل Kryfo کا بیک اپ نہیں ہے';

  @override
  String get restoreThisFileIsDamaged => 'یہ فائل خراب ہے اور پڑھی نہیں جا سکتی';

  @override
  String get restoreTypeThePassphraseThe => 'وہ پاس فریز لکھیں جس سے فائل بنائی گئی تھی';

  @override
  String get restoreReplaceTheAccountOn => 'اس فون کا اکاؤنٹ بدل دیں؟';

  @override
  String get restoreReplaceTheAccountOnDesk => 'اس کمپیوٹر کا اکاؤنٹ بدل دیں؟';

  @override
  String get restoreWhatIsHereNow => 'ابھی یہاں جو ہے، اس کی پہچان، رابطے اور پیغامات، سب ختم ہو جائے گا۔ فائل اس کی جگہ لے گی۔ اسے واپس نہیں کیا جا سکتا۔';

  @override
  String get restoreReplaceIt => 'بدل دیں';

  @override
  String restoreCouldNotBeReleased(Object mine) {
    return '@$mine چھوڑا نہیں جا سکا';
  }

  @override
  String restoreTheRegistryDidNot(Object mine) {
    return 'رجسٹری نے جواب نہیں دیا۔ اگر آپ آگے بڑھے تو @$mine اسی پہچان کی طرف اشارہ کرتا رہے گا جو یہ فون ابھی کھونے والا ہے۔ جو بھی اسے شامل کرے گا وہ کسی کو نہیں لکھ رہا ہوگا، اور یہ نام دوبارہ نہیں لیا جا سکے گا۔ بہتر ہے کہ آن لائن ہو کر ایک بار اور کوشش کریں۔';
  }

  @override
  String restoreTheRegistryDidNotDesk(Object mine) {
    return 'رجسٹری نے جواب نہیں دیا۔ اگر آپ آگے بڑھے تو @$mine اسی پہچان کی طرف اشارہ کرتا رہے گا جو یہ کمپیوٹر ابھی کھونے والا ہے۔ جو بھی اسے شامل کرے گا وہ کسی کو نہیں لکھ رہا ہوگا، اور یہ نام دوبارہ نہیں لیا جا سکے گا۔ بہتر ہے کہ آن لائن ہو کر ایک بار اور کوشش کریں۔';
  }

  @override
  String get restoreRestoreAnyway => 'پھر بھی بحال کریں';

  @override
  String get restoreNotYet => 'ابھی نہیں';

  @override
  String get restoreRestored => 'بحال ہو گیا';

  @override
  String restoreKryfoWillCloseNow(Object haloId) {
    return 'Kryfo اب بند ہوگا۔ $haloId کے طور پر دوبارہ کھولنے کے لیے آئیکن پر ٹیپ کریں۔';
  }

  @override
  String restoreKryfoWillCloseNowDesk(Object haloId) {
    return 'Kryfo اب بند ہوگا۔ $haloId کے طور پر کھولنے کے لیے اسے دوبارہ شروع کریں۔';
  }

  @override
  String get restorePrivacyKept => 'آپ کی پرائیویسی سیٹنگز ساتھ واپس آتی ہیں۔ PIN کبھی ساتھ نہیں جاتے: سیٹنگز میں انہیں دوبارہ بنائیں۔';

  @override
  String get restoreCheckProtections => 'سیٹنگز بیک اپ میں نہیں رکھی جاتیں۔ Kryfo دوبارہ کھلنے پر سیٹنگز میں آپ کی حفاظت دیکھ لیں۔';

  @override
  String get restoreReopenKryfo => 'Kryfo دوبارہ کھولیں';

  @override
  String get restoreTheRestoreDidNot => 'بحالی مکمل نہیں ہوئی۔ کچھ نہیں بدلا گیا';

  @override
  String get restoreKryfoClosesRestoreAgain => 'یہاں جو تھا اس کا کچھ حصہ پہلے ہی بدل چکا ہے۔ Kryfo اب بند ہوگا۔ اسے دوبارہ کھولیں اور فائل ایک بار اور بحال کریں۔';

  @override
  String get restoreThisIdentity => 'یہ پہچان';

  @override
  String get restoreMoveYourKryfoHere => 'اپنا Kryfo یہاں منتقل کریں';

  @override
  String restoreThisBackupIsRestoring(Object name) {
    return 'یہ بیک اپ $name کا ہے۔ بحال کرنے سے وہ پہچان اس ڈیوائس پر منتقل ہو جائے گی۔';
  }

  @override
  String restoreThisBackupMadeOn(Object name, Object date, Object time) {
    return 'یہ بیک اپ $name کا ہے، $date کو $time بجے بنا۔ بحال کرنے سے وہ پہچان اس ڈیوائس پر منتقل ہو جائے گی۔';
  }

  @override
  String restoreItHoldsOfPhotos(Object mb) {
    return 'اس میں $mb تصویریں، صوتی نوٹس اور فائلیں ہیں۔ اس میں چند منٹ لگ سکتے ہیں۔ ایپ کھلی رکھیں۔';
  }

  @override
  String get restoreWhatFollows => 'کیا ساتھ آتا ہے';

  @override
  String get restoreYourNameYourCode => 'آپ کا نام، آپ کا کوڈ، اور ہر رابطہ۔';

  @override
  String get restoreEveryConversationBackTo => 'ہر گفتگو، شروع سے۔';

  @override
  String get restoreYourPhotosVoiceNotes => 'آپ کی تصویریں، صوتی نوٹس اور فائلیں۔';

  @override
  String restoreYourPhotosVoiceNotesCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'آپ کی تصویریں، صوتی نوٹس اور فائلیں · $countString۔',
    );
    return '$_temp0';
  }

  @override
  String get restoreYourOnionAddressSo => 'آپ کا Onion پتہ، تاکہ جو لوگ براہِ راست آپ تک پہنچتے ہیں وہ پہنچتے رہیں۔';

  @override
  String get restoreAnythingSentToYou => 'پرانا فون بند ہونے کے دوران آپ کو جو کچھ بھیجا گیا، بھیجے جانے کے بعد چودہ دن تک۔';

  @override
  String get restoreAnythingSentToYouDesk => 'پرانی ڈیوائس بند ہونے کے دوران آپ کو جو کچھ بھیجا گیا، بھیجے جانے کے بعد چودہ دن تک۔';

  @override
  String get restoreYourSupporterBadgeIf => 'آپ کا حامی بیج، اگر ہو۔';

  @override
  String get restoreWhatDoesnT => 'کیا نہیں آتا';

  @override
  String get restoreTheOldPhoneStops => 'جیسے ہی آپ یہاں سے کچھ بھیجیں گے پرانا فون وصول کرنا بند کر دے گا۔ اس ڈیوائس سے بھیجا گیا پہلا پیغام آخری ہے جسے پرانا فون سمجھ سکے گا، اور اس کے بعد وہاں جو پہنچے گا وہ وہاں پڑھا نہیں جا سکے گا اور یہاں بھی آپ کا انتظار نہیں کر رہا ہوگا۔';

  @override
  String get restoreTheOldPhoneStopsDesk => 'جیسے ہی آپ یہاں سے کچھ بھیجیں گے پرانی ڈیوائس وصول کرنا بند کر دے گی۔ اس کمپیوٹر سے بھیجا گیا پہلا پیغام آخری ہے جسے پرانی ڈیوائس سمجھ سکے گی، اور اس کے بعد وہاں جو پہنچے گا وہ وہاں پڑھا نہیں جا سکے گا اور یہاں بھی آپ کا انتظار نہیں کر رہا ہوگا۔';

  @override
  String get restoreIfThePhoneThis => 'اگر جس فون سے یہ فائل آئی ہے وہ ابھی استعمال میں ہے تو آگے بڑھنے سے پہلے اس پر Kryfo کا استعمال بند کریں۔ ایک Kryfo پر دو فون ہوں تو دونوں پر پیغامات گم ہوتے ہیں۔';

  @override
  String get restoreIfThePhoneThisDesk => 'اگر جس ڈیوائس سے یہ فائل آئی ہے وہ ابھی استعمال میں ہے تو آگے بڑھنے سے پہلے اس پر Kryfo کا استعمال بند کریں۔ ایک Kryfo پر دو ڈیوائسز ہوں تو دونوں پر پیغامات گم ہوتے ہیں۔';

  @override
  String get restoreNotificationsNeedSettingUp => 'اس ڈیوائس پر اطلاعات دوبارہ سیٹ کرنی ہوں گی۔';

  @override
  String get restoreDeletedComeBack => 'اس بیک اپ کے بعد جو چیٹس آپ نے ڈیلیٹ کیں وہ اس کے ساتھ واپس آ جاتی ہیں، اور وہ رابطے شاید دیکھیں کہ آپ نے Kryfo دوبارہ سیٹ کیا ہے۔';

  @override
  String get restoreRoomsMayShow => 'عارضی رومز میں ہٹائے گئے پیغامات چند دن تک نظر آ سکتے ہیں۔';

  @override
  String get restoreMoveItHere => 'یہاں منتقل کریں';

  @override
  String get restoreNotNow => 'ابھی نہیں';

  @override
  String get restoreRestore => 'بحال کریں';

  @override
  String get restoreFromABackupFile => 'بیک اپ فائل سے';

  @override
  String get restoreABackupBringsBack => 'بیک اپ آپ کی پہچان اور آپ کے رابطے واپس لاتا ہے، اور وہ پیغامات جو فائل بنتے وقت فون پر تھے۔ اس کے بعد جو کہا گیا وہ اس میں نہیں۔';

  @override
  String get restoreABackupBringsBackDesk => 'بیک اپ آپ کی پہچان اور آپ کے رابطے واپس لاتا ہے، اور وہ پیغامات جو فائل بنتے وقت ڈیوائس پر تھے۔ اس کے بعد جو کہا گیا وہ اس میں نہیں۔';

  @override
  String get restoreTheFile => 'فائل';

  @override
  String get restorePickTheBackupFile => 'بیک اپ فائل چنیں';

  @override
  String get restoreThePassphrase => 'پاس فریز';

  @override
  String get restoreTheOneTheFile => 'وہی جس سے فائل بنائی گئی';

  @override
  String get restoreWhatComesBack => 'کیا واپس آتا ہے';

  @override
  String get restoreChecking => 'جانچ ہو رہی ہے…';

  @override
  String get restoreCheckTheFile => 'فائل جانچیں';

  @override
  String get restoreReleasingYourHandle => 'آپ کا یوزر نیم چھوڑا جا رہا ہے…';

  @override
  String restoreMoving(Object progress) {
    return 'منتقل ہو رہا ہے… $progress';
  }

  @override
  String get restoreRestoring => 'بحال ہو رہا ہے…';

  @override
  String get restoreNotThisOne => 'یہ نہیں';

  @override
  String get restoreStopRestore => 'بحالی روکیں';

  @override
  String get restoreDateUnknown => 'تاریخ نامعلوم';

  @override
  String get restoreAnIdentity => 'ایک پہچان';

  @override
  String get restoreMessagesSentOrReceived => 'اس تاریخ کے بعد بھیجے یا وصول کیے گئے پیغامات اس فائل میں نہیں ہیں۔';

  @override
  String restoreGb(Object bytes) {
    return '$bytes GB';
  }

  @override
  String restoreMb(Object bytes) {
    return '$bytes MB';
  }

  @override
  String get roomCreateCouldNotCreateThe => 'روم نہیں بن سکا';

  @override
  String get roomCreateBurnerRoom => 'عارضی روم';

  @override
  String get roomCreateARoomThatEnds => 'ایک روم جو ختم ہو جاتا ہے۔ ہر کوئی اسی کے لیے بنی کلید سے شامل ہوتا ہے، اور ختم ہونے پر کسی فون پر کچھ باقی نہیں رہتا۔';

  @override
  String get roomCreateARoomThatEndsDesk => 'ایک روم جو ختم ہو جاتا ہے۔ ہر کوئی اسی کے لیے بنی کلید سے شامل ہوتا ہے، اور ختم ہونے پر کسی ڈیوائس پر کچھ باقی نہیں رہتا۔';

  @override
  String get roomCreateRoomName => 'روم کا نام';

  @override
  String get roomCreateEndsAfter => 'ختم ہوگا';

  @override
  String get roomCreateMemberCap => 'ارکان کی حد';

  @override
  String roomCreateNoOnePastThe(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'پہلے $countString کے بعد کوئی نہیں',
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
      other: 'بند۔ لنک والا کوئی بھی، $countString تک',
    );
    return '$_temp0';
  }

  @override
  String roomCreateThisRoomAndEverything(Object expiryWords) {
    return 'یہ روم اور اس میں سب کچھ $expiryWords میں غائب ہو جائے گا';
  }

  @override
  String get roomCreateCreating => 'بن رہا ہے...';

  @override
  String get roomCreateCreateRoom => 'روم بنائیں';

  @override
  String get roomLinkSendTheRoomTo => 'روم بھیجیں';

  @override
  String get roomLinkTheyWillKnowThis => 'انہیں پتہ ہوگا کہ یہ روم آپ کی طرف سے آیا ہے۔ اندر وہ باقی سب کی طرح ایک کلید ہیں۔';

  @override
  String get roomLinkNoContactsYet => 'ابھی کوئی رابطہ نہیں';

  @override
  String roomLinkEndsIn(Object time) {
    return '$time میں ختم';
  }

  @override
  String get roomLinkAnyoneWithThisCan => 'جس کے پاس یہ ہو وہ روم ختم ہونے تک شامل ہو سکتا ہے۔ وہ اس روم کے لیے بنی کلید سے آتے ہیں، اور اپنے آنے سے پہلے بھیجا گیا کچھ نہیں دیکھتے۔';

  @override
  String get roomLinkRoomLinkCopied => 'روم کا لنک کاپی ہو گیا';

  @override
  String get roomLinkSendToAContact => 'کسی رابطے کو بھیجیں';

  @override
  String get roomLinkCopyRoomLink => 'روم کا لنک کاپی کریں';

  @override
  String get savedVoiceNote => 'صوتی نوٹ';

  @override
  String get savedPhoto => 'تصویر';

  @override
  String get savedSaved => 'سیو کیے گئے';

  @override
  String get savedNothingSavedYet => 'ابھی کچھ سیو نہیں';

  @override
  String get savedChatGone => 'وہ چیٹ اب اس فون پر نہیں';

  @override
  String get savedChatGoneDesk => 'وہ چیٹ اب اس کمپیوٹر پر نہیں';

  @override
  String get savedLongPressAnyMessage => 'کسی بھی پیغام کو دبائے رکھیں اور اسے یہاں رکھنے کے لیے سیو پر ٹیپ کریں۔';

  @override
  String get savedViewInChat => 'چیٹ میں دیکھیں';

  @override
  String get savedPhoto2 => 'تصویر';

  @override
  String get scanThatSNotA => 'یہ Kryfo کا QR نہیں · کیمرا تھامے رکھیں';

  @override
  String get scanScanAKryfoQr => 'Kryfo کا QR اسکین کریں';

  @override
  String get scanFlash => 'فلیش';

  @override
  String get scanPointAtAKryfo => 'Kryfo کے QR کی طرف کریں · آپ کے فون سے کچھ باہر نہیں جاتا';

  @override
  String get scanFromGallery => 'گیلری سے چنیں';

  @override
  String get scanChoosePicture => 'تصویر چنیں';

  @override
  String get scanQrFound => 'QR کوڈ مل گیا';

  @override
  String get scanPictureNoCode => 'اس تصویر میں کوئی QR کوڈ نہیں۔ کوئی اور آزمائیں';

  @override
  String get scanPictureNotKryfo => 'یہ QR کوڈ ہے، لیکن Kryfo کا نہیں';

  @override
  String get seenWhatWeCanSee => 'ہم کیا دیکھ سکتے ہیں';

  @override
  String get seenEveryMessengerClaimsPrivacy => 'یہ رہی فہرست، راستے کے مطابق، کمزور پہلوؤں سمیت۔ وجہ جاننے کے لیے کسی قطار پر ٹیپ کریں۔';

  @override
  String get seenHonestAboutTheLast => 'آخری قطاریں وہ ہیں جن کے لیے ایپ لاک، مٹانے والا PIN اور انکرپٹڈ اسٹوریج ہیں، اور کوئی ٹول آپ کو اس شخص سے نہیں بچاتا جس کے ہاتھ میں آپ کا کھلا فون ہو۔ مکمل خطرات کا ماڈل ریپو میں THREAT_MODEL.md میں ہے، LINDDUN کے مطابق لکھا گیا۔ کوڈ کھلا ہے، اس لیے آپ یہ سب خود جانچ سکتے ہیں۔';

  @override
  String get seenHonestAboutTheLastDesk => 'آخری قطاریں وہ ہیں جن کے لیے ایپ لاک، مٹانے والا PIN اور انکرپٹڈ اسٹوریج ہیں، اور کوئی ٹول آپ کو اس شخص سے نہیں بچاتا جو آپ کے ان لاک کمپیوٹر پر بیٹھا ہو۔ مکمل خطرات کا ماڈل ریپو میں THREAT_MODEL.md میں ہے، LINDDUN کے مطابق لکھا گیا۔ کوڈ کھلا ہے، اس لیے آپ یہ سب خود جانچ سکتے ہیں۔';

  @override
  String get seenHidden => 'چھپا ہوا';

  @override
  String get seenNever => 'کبھی نہیں';

  @override
  String get seenOnDevice => 'ڈیوائس پر';

  @override
  String get seenYours => 'آپ کا';

  @override
  String get seenUnaudited => 'آڈٹ نہیں ہوا';

  @override
  String get seenWhoYouTalkTo => 'آپ کس سے بات کرتے ہیں';

  @override
  String get seenEachConversationGetsIts => 'ہر گفتگو کو دونوں کلیدوں سے بنا اپنا پتہ ملتا ہے۔ ریلے کو الگ الگ ڈراپ باکس نظر آتے ہیں، دو لوگوں کی جوڑی نہیں۔ تیز موڈ پر ہمارے سرورز آپ کے استعمال کردہ ڈراپ باکسز پر آپ کا IP پتہ دیکھتے ہیں، اور جب کسی چیٹ میں دونوں تیز موڈ استعمال کریں تو یہ بھی کہ دو IP پتے ایک باکس شیئر کر رہے ہیں۔';

  @override
  String get seenWhatYouSay => 'آپ کیا کہتے ہیں';

  @override
  String get seenEndToEndEncrypted => 'Signal ڈبل ریچٹ سے اینڈ ٹو اینڈ انکرپٹڈ، پھر ایک گفٹ ریپ کے اندر دوبارہ سیل کیا گیا۔ ہم اسے پڑھ نہیں سکتے۔';

  @override
  String get seenYourIpAddress => 'آپ کا IP پتہ';

  @override
  String get seenYourContactGraph => 'آپ کے رابطوں کا نقشہ';

  @override
  String get seenKryfoDoesNotScan => 'Kryfo آپ کے رابطے اسکین نہیں کرتا۔ یہاں کوئی فون نمبر ہی نہیں جو لیک ہو۔ تیز موڈ پر ہمارے سرورز اس سے کچھ حصہ جوڑ سکتے تھے کہ کون سے IP پتے ڈراپ باکس شیئر کرتے ہیں۔ وہ اس کا کوئی ریکارڈ نہیں رکھتے۔';

  @override
  String get seenIntroducer => 'تعارف کروانے والا';

  @override
  String get seenWhenAContactIntroduces => 'جب کوئی رابطہ آپ کا کسی سے تعارف کرواتا ہے تو اس رابطے کو پتہ چل جاتا ہے کہ اب آپ دونوں جڑے ہوئے ہیں۔ کسی اور کو نہیں۔ ریلے صرف سائفر ٹیکسٹ دیکھتا ہے، اور کوئی سرور کبھی نقشہ نہیں دیکھتا۔';

  @override
  String get seenTheScamShield => 'دھوکا دہی سے بچاؤ';

  @override
  String get seenScamShieldRequestsOnly => 'آپ کے فون پر ایپ کے ساتھ آنے والے اصولوں سے چلتا ہے۔ نہ نیٹ ورک، نہ فہرست ڈاؤن لوڈ۔ یہ صرف اجنبیوں کی پیغام درخواستیں پڑھتا ہے، کبھی وہ نہیں جو کوئی رابطہ یا گروپ آپ کو بھیجے۔';

  @override
  String get seenScamShieldRequestsOnlyDesk => 'آپ کے کمپیوٹر پر ایپ کے ساتھ آنے والے اصولوں سے چلتا ہے۔ نہ نیٹ ورک، نہ فہرست ڈاؤن لوڈ۔ یہ صرف اجنبیوں کی پیغام درخواستیں پڑھتا ہے، کبھی وہ نہیں جو کوئی رابطہ یا گروپ آپ کو بھیجے۔';

  @override
  String get seenBurnerRooms => 'عارضی رومز';

  @override
  String get seenRoomKeys => 'روم کی کلیدیں';

  @override
  String get seenYouJoinARoom => 'آپ کسی روم میں اسی کے لیے بنی کلید سے شامل ہوتے ہیں، اس لیے اندر کے لوگ ایسا کچھ نہیں جانتے جو کہیں اور کام آئے۔ بعد میں آنے والوں کو پرانی باتیں نہیں ملتیں۔ مدت ختم ہونے پر کلیدیں، پیغامات اور میڈیا ختم کر دیے جاتے ہیں۔';

  @override
  String get seenLinkPreviews => 'لنک پری ویوز';

  @override
  String get seenOverTor => 'Tor کے ذریعے';

  @override
  String get seenAPreviewIsFetched => 'پری ویو بھیجنے والا Tor کے ذریعے لاتا ہے، اور یہ انکرپٹڈ پیغام کے اندر جاتا ہے۔ وصول کرنے والا فون کوئی درخواست نہیں کرتا۔ ویب سائٹ کو بس اتنا پتہ چلتا ہے کہ Tor استعمال کرنے والے کسی نے ایک صفحہ مانگا، اور کچھ نہیں۔ کوئی تصویر کبھی لوڈ نہیں ہوتی، اور اجنبی کا لنک سادہ متن رہتا ہے۔';

  @override
  String get seenAPreviewIsFetchedDesk => 'پری ویو بھیجنے والا Tor کے ذریعے لاتا ہے، اور یہ انکرپٹڈ پیغام کے اندر جاتا ہے۔ وصول کرنے والی ڈیوائس کوئی درخواست نہیں کرتی۔ ویب سائٹ کو بس اتنا پتہ چلتا ہے کہ Tor استعمال کرنے والے کسی نے ایک صفحہ مانگا، اور کچھ نہیں۔ کوئی تصویر کبھی لوڈ نہیں ہوتی، اور اجنبی کا لنک سادہ متن رہتا ہے۔';

  @override
  String get seenASeizedUnlockedPhone => 'ضبط شدہ ان لاک فون';

  @override
  String get seenASeizedUnlockedPhoneDesk => 'ضبط شدہ ان لاک کمپیوٹر';

  @override
  String get seenIfSomeoneHoldsYour => 'اگر کسی کے ہاتھ میں آپ کا کھلا فون ہو تو وہ آپ کے پیغامات پڑھ لیتا ہے۔ ایپ لاک، مٹانے والا PIN اور انکرپٹڈ اسٹوریج اس سے پہلے مدد کرتے ہیں، بعد میں نہیں۔';

  @override
  String get seenIfSomeoneHoldsYourDesk => 'اگر کوئی آپ کے ان لاک کمپیوٹر پر بیٹھ جائے تو وہ آپ کے پیغامات پڑھ لیتا ہے۔ ایپ لاک، مٹانے والا PIN اور انکرپٹڈ اسٹوریج اس سے پہلے مدد کرتے ہیں، بعد میں نہیں۔';

  @override
  String get seenTheCryptoItself => 'خود کرپٹو';

  @override
  String get seenTheRatchetAndStorage => 'ریچٹ اور اسٹوریج کی تہیں معیاری ہیں۔ انہیں جوڑنے والی تہہ ہماری اپنی ہے اور کسی آزاد فریق نے اس کا جائزہ نہیں لیا۔ یہ الفا سافٹ ویئر ہے۔';

  @override
  String get seenFast => 'تیز';

  @override
  String get settingsWipeKryfo => 'Kryfo مٹائیں؟';

  @override
  String get settingsIdentityMessagesContactsAnd => 'اس فون پر پہچان، پیغامات، رابطے اور سیٹنگز۔ بیک اپ نہ ہو تو ہمیشہ کے لیے ختم۔';

  @override
  String get settingsIdentityMessagesContactsAndDesk => 'اس کمپیوٹر پر پہچان، پیغامات، رابطے اور سیٹنگز۔ بیک اپ نہ ہو تو ہمیشہ کے لیے ختم۔';

  @override
  String get commonContinue => 'جاری رکھیں';

  @override
  String settingsTypeWipeToConfirm(Object word) {
    return 'تصدیق کے لیے \'$word\' لکھیں';
  }

  @override
  String get settingsTheLastStepNothing => 'آخری قدم۔ اس کے بعد کچھ نہیں بچتا۔';

  @override
  String get settingsWipeWord => 'مٹائیں';

  @override
  String get settingsWipeKryfo2 => 'Kryfo مٹائیں';

  @override
  String get settingsYourProtections => 'آپ کی حفاظت';

  @override
  String get settingsTorRouting => 'Tor روٹنگ';

  @override
  String get settingsOffFastMode => 'بند · تیز موڈ';

  @override
  String get settingsAppLock => 'ایپ لاک';

  @override
  String get settingsCoverTraffic => 'ہلکی پردہ ٹریفک';

  @override
  String get settingsCoverTrafficLine => 'Kryfo استعمال کے دوران آپ کے اپنے ان باکس میں چھوٹے ڈمی پیغامات بھیجتا ہے۔';

  @override
  String get settingsBlockedByAndroid => 'Android نے روکا ہوا ہے';

  @override
  String get settingsSpeedPrivacy => 'رفتار اور پرائیویسی';

  @override
  String get settingsFast => 'تیز';

  @override
  String get settingsOnion3Hops => 'Onion · 3 پڑاؤ';

  @override
  String settingsPreviewHidden(Object deliveryModeName) {
    return '$deliveryModeName · پری ویو چھپا ہوا';
  }

  @override
  String settingsPreviewShown(Object deliveryModeName) {
    return '$deliveryModeName · پری ویو دکھایا جاتا ہے';
  }

  @override
  String get settingsRunInBackground => 'بیک گراؤنڈ میں چلائیں';

  @override
  String get settingsSoMessagesArrive => 'تاکہ پیغامات آئیں';

  @override
  String get settingsTransport => 'ٹرانسپورٹ';

  @override
  String get settingsWhatTheNetworkIs => 'نیٹ ورک کیا کر رہا ہے';

  @override
  String get settingsBlocked => 'بلاک شدہ';

  @override
  String get settingsAcceptIntroductions => 'تعارف قبول کریں';

  @override
  String get settingsFriendsCanIntroduceYou => 'دوست اپنے جاننے والوں سے آپ کا تعارف کروا سکتے ہیں';

  @override
  String get settingsScamShield => 'دھوکا دہی سے بچاؤ';

  @override
  String get settingsScamShieldHint => 'صرف آپ کے فون پر جانچا جاتا ہے، کچھ باہر نہیں جاتا';

  @override
  String get settingsScamShieldHintDesk => 'صرف آپ کے کمپیوٹر پر جانچا جاتا ہے، کچھ باہر نہیں جاتا';

  @override
  String get typingNow => 'لکھ رہے ہیں';

  @override
  String get recordingVoiceNow => 'صوتی پیغام ریکارڈ کر رہے ہیں';

  @override
  String get recordingVoiceShort => 'ریکارڈ کر رہے ہیں';

  @override
  String get settingsTypingIndicator => 'لکھنے کا اشارہ';

  @override
  String get settingsTypingIndicatorHint => 'آپ دونوں دیکھتے ہیں کہ دوسرا کب لکھ رہا ہے یا صوتی پیغام ریکارڈ کر رہا ہے۔ یہ Tor کے ذریعے سیدھا ان تک جاتا ہے، کبھی کسی ریلے سے نہیں۔';

  @override
  String get settingsTypingOnionOnly => 'نجی پر دستیاب';

  @override
  String get settingsTypingBridgesOff => 'بریجز استعمال ہونے کے دوران بند: آپ کے کنکشن پر نظر رکھنے والا کوئی لکھنے کے اشارے ملا سکتا ہے۔ بریجز بند ہونے پر یہ خود واپس آ جاتا ہے۔';

  @override
  String get contactTypingPhoneOnly => 'لکھنے کا اشارہ صرف آپ کے فون پر دکھتا ہے۔';

  @override
  String get settingsLightTheme => 'ہلکی تھیم';

  @override
  String get settingsSameProtectionBrighter => 'وہی حفاظت، زیادہ روشن';

  @override
  String get settingsAppearance => 'ظاہری شکل';

  @override
  String get settingsAccentColour => 'نمایاں رنگ';

  @override
  String get settingsColoursAndWallpaper => 'رنگ اور وال پیپر';

  @override
  String get settingsAppLock2 => 'ایپ لاک';

  @override
  String get settingsYourPinAndA => 'آپ کا PIN اور اضافی حفاظت';

  @override
  String get settingsPinWipePin => 'PIN · مٹانے والا PIN';

  @override
  String get settingsBackUpIdentity => 'پہچان کا بیک اپ لیں';

  @override
  String get settingsEncryptedFile => 'انکرپٹڈ فائل';

  @override
  String get settingsRestoreFromBackup => 'بیک اپ سے بحال کریں';

  @override
  String get settingsReplaceCurrent => 'موجودہ کو بدل دیتا ہے';

  @override
  String get settingsWhyKryfo => 'Kryfo کیوں';

  @override
  String get settingsHowItProtectsYou => 'یہ آپ کی حفاظت کیسے کرتا ہے';

  @override
  String get settingsResetMyInviteLink => 'میرا دعوتی لنک ری سیٹ کریں';

  @override
  String get settingsOldLinksAndCodes => 'پرانے لنک اور کوڈ سب کے لیے کام کرنا بند کر دیں گے';

  @override
  String get settingsResetInviteLink => 'دعوتی لنک ری سیٹ کریں؟';

  @override
  String get settingsAnyoneWithAnOld => 'جس کے پاس بھی پرانا کوڈ یا لنک ہے وہ کسی بھی راستے سے آپ تک نہیں پہنچ سکے گا۔ جن کے پاس ہے مگر کبھی استعمال نہیں کیا، انہیں آپ سے نیا چاہیے ہوگا۔ رابطے، چیٹس اور پچھلی باتیں برقرار رہیں گی۔';

  @override
  String get settingsReset => 'ری سیٹ';

  @override
  String get settingsInviteResetShareThe => 'دعوت ری سیٹ ہو گئی · نیا کوڈ شیئر کریں';

  @override
  String get settingsWhatWeCanSee => 'ہم کیا دیکھ سکتے ہیں';

  @override
  String get settingsTheHonestList => 'سچی فہرست';

  @override
  String get settingsVersion => 'ورژن';

  @override
  String get settingsReportAnIssue => 'مسئلہ بتائیں';

  @override
  String get settingsReportInKryfo => 'Kryfo میں لکھیں';

  @override
  String get settingsReportInKryfoSub => 'Marios کے ساتھ چیٹ۔ آپ گمنام طور پر لکھ سکتے ہیں۔';

  @override
  String get settingsReportByEmail => 'ای میل بھیجیں';

  @override
  String get settingsReportByEmailSub => 'gnosiworks@proton.me، آپ کی میل ایپ سے';

  @override
  String get settingsBugOrSecurityFlaw => 'بگ یا سیکیورٹی کی خامی';

  @override
  String get settingsOpenSource => 'اوپن سورس';

  @override
  String get settingsLinkCopied => 'لنک کاپی ہو گیا';

  @override
  String get settingsTheOfflineMapIn => 'ٹولز میں آف لائن نقشہ Natural Earth (پبلک ڈومین) سے بنایا گیا ہے۔ شہروں کے نام GeoNames، geonames.org سے ہیں، CC BY 4.0 کے تحت۔';

  @override
  String get settingsNotIndependentlyAuditedPre => 'آزادانہ آڈٹ نہیں ہوا۔ الفا: جانچ کے لیے اچھا، زیادہ خطرے والے استعمال کے لیے ابھی نہیں۔';

  @override
  String get settingsFollowTitle => 'GnosiWorks (ڈیولپر) کو فالو کریں';

  @override
  String get settingsFollowBrowserNote => 'آپ کے براؤزر میں کھلتا ہے، Kryfo سے باہر۔';

  @override
  String get settingsFollowOpen => 'کھولیں';

  @override
  String settingsFollowOn(Object name) {
    return '$name پر فالو کریں، Kryfo سے باہر';
  }

  @override
  String get settingsDangerZone => 'خطرے کا زون';

  @override
  String get settingsWipeKryfoFromThis => 'اس فون سے Kryfo مٹائیں';

  @override
  String get settingsWipeKryfoFromThisDesk => 'اس کمپیوٹر سے Kryfo مٹائیں';

  @override
  String get toolsMoreTools => 'مزید ٹولز';

  @override
  String get toolsMakeAPrivateQr => 'نجی QR کوڈ بنائیں';

  @override
  String get toolsLinksWiFiContacts => 'لنک، Wi-Fi، رابطے اور بہت کچھ۔ آف لائن بنایا گیا';

  @override
  String get toolsLockAFile => 'فائل لاک کریں';

  @override
  String get toolsWithAPasswordOpens => 'پاس ورڈ کے ساتھ۔ age سے کہیں بھی کھلتی ہے';

  @override
  String get toolsOpenALockedFile => 'لاک فائل کھولیں';

  @override
  String get toolsAnyAgeFileSomeone => 'کوئی بھی .age فائل جو کسی نے آپ کو بھیجی';

  @override
  String get toolsWorksOfflineNoContacts => 'آف لائن کام کرتا ہے · رابطوں کی ضرورت نہیں';

  @override
  String get toolsUsefulFrom => 'کام کا';

  @override
  String get toolsTheFirstMinute => 'پہلے منٹ سے۔';

  @override
  String get toolsEverythingHereHappensOn => 'یہاں سب کچھ اسی فون پر ہوتا ہے۔ کچھ اپ لوڈ نہیں ہوتا، اور کسی اور کا Kryfo پر ہونا ضروری نہیں۔';

  @override
  String get toolsEverythingHereHappensOnDesk => 'یہاں سب کچھ اسی کمپیوٹر پر ہوتا ہے۔ کچھ اپ لوڈ نہیں ہوتا، اور کسی اور کا Kryfo پر ہونا ضروری نہیں۔';

  @override
  String get toolsPhotoCleaner => 'فوٹو کلینر';

  @override
  String get toolsRemovesHiddenInfo => 'چھپی معلومات (میٹا ڈیٹا) ہٹاتا ہے جیسے جگہ، وقت اور فون کا ماڈل';

  @override
  String get toolsPickAPhotoAnd => 'کوئی تصویر یا ویڈیو چنیں تاکہ دیکھیں وہ کیا کچھ بتاتی ہے، پھر ایک ٹیپ سے سب ہٹا دیں۔ آپ اپنی گیلری سے Kryfo میں شیئر بھی کر سکتے ہیں۔';

  @override
  String get toolsPickAPhotoAndDesk => 'کوئی تصویر یا ویڈیو چنیں تاکہ دیکھیں وہ کیا کچھ بتاتی ہے، پھر ایک کلک سے سب ہٹا دیں۔ آپ یہاں ڈال بھی سکتے ہیں، یا پیسٹ کر سکتے ہیں۔';

  @override
  String get toolsPickAPhoto => 'تصویر چنیں';

  @override
  String get toolsVideo => 'ویڈیو';

  @override
  String get transportTransport => 'ٹرانسپورٹ';

  @override
  String get transportNothingHereLeavesThe => 'یہاں کچھ بھی فون سے باہر نہیں جاتا۔ یہ وہی حالت ہے جس سے انجن طے کرتا ہے کہ کیا کرنا ہے۔';

  @override
  String get transportNothingHereLeavesTheDesk => 'یہاں کچھ بھی کمپیوٹر سے باہر نہیں جاتا۔ یہ وہی حالت ہے جس سے انجن طے کرتا ہے کہ کیا کرنا ہے۔';

  @override
  String get transportStayingAlive => 'چلتا رہنا';

  @override
  String get transportCanSend => 'بھیج سکتا ہے';

  @override
  String get commonYes => 'ہاں';

  @override
  String get transportNotYet => 'ابھی نہیں';

  @override
  String get transportOnline => 'آن لائن';

  @override
  String get transportOffline => 'آف لائن';

  @override
  String get transportQueuedToSend => 'بھیجنے کی قطار میں';

  @override
  String get transportOnionPublished => 'Onion شائع ہو گیا';

  @override
  String transportYes(Object uploads) {
    return 'ہاں ($uploads)';
  }

  @override
  String transportTryingS(Object pubFor) {
    return 'کوشش جاری $pubFor سیکنڈ';
  }

  @override
  String transportBenchedS(Object r) {
    return 'وقفے پر $r سیکنڈ';
  }

  @override
  String transportFails(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ناکامیاں',
      one: '$countString ناکامی',
    );
    return '$_temp0';
  }

  @override
  String get transportOk => 'ٹھیک ہے';

  @override
  String get transportRelaySubscriptions => 'ریلے سبسکرپشنز';

  @override
  String get transportLastSent => 'آخری بار بھیجا';

  @override
  String get transportNever => 'کبھی نہیں';

  @override
  String transportSAgo(Object sx) {
    return '$sx سیکنڈ پہلے';
  }

  @override
  String get transportLastReceived => 'آخری بار وصول ہوا';

  @override
  String transportSAgo2(Object rx) {
    return '$rx سیکنڈ پہلے';
  }

  @override
  String get transportWithNoContactsThe => 'کوئی رابطہ نہ ہو تو ایپ کسی ریلے پتے کو سبسکرائب نہیں کرتی، اس لیے کوئی پیغام آپ تک نہیں پہنچ سکتا۔ ٹھیک کرنے کے لیے کسی کو اسکین کریں۔';

  @override
  String get transportWithNoContactsTheDesk => 'کوئی رابطہ نہ ہو تو ایپ کسی ریلے پتے کو سبسکرائب نہیں کرتی، اس لیے کوئی پیغام آپ تک نہیں پہنچ سکتا۔ ٹھیک کرنے کے لیے کسی کو شامل کریں۔';

  @override
  String get transportSendAnythingWaitingNow => 'جو کچھ منتظر ہے ابھی بھیجیں';

  @override
  String get transportSending => 'بھیجا جا رہا ہے…';

  @override
  String get transportNothingLeftWaiting => 'کچھ منتظر نہیں بچا';

  @override
  String transportStillWaiting(Object count) {
    return 'ابھی منتظر: $count';
  }

  @override
  String get transportOff => 'بند';

  @override
  String get transportStarting => 'شروع ہو رہا ہے';

  @override
  String get transportBootstrapped => 'شروع ہو گیا';

  @override
  String get transportPublishingAddress => 'پتہ شائع ہو رہا ہے';

  @override
  String get transportReachable => 'رسائی ممکن';

  @override
  String get transportOurRelayOnion => 'ہمارا ریلے (Onion)';

  @override
  String get transportNever2 => 'کبھی نہیں';

  @override
  String get transportJustNow => 'ابھی ابھی';

  @override
  String transportMAgo(Object inMinutes) {
    return '$inMinutes منٹ پہلے';
  }

  @override
  String transportHAgo(Object inHours) {
    return '$inHours گھنٹے پہلے';
  }

  @override
  String transportDAgo(Object inDays) {
    return '$inDays دن پہلے';
  }

  @override
  String transportM(Object inMinutes) {
    return '$inMinutes منٹ';
  }

  @override
  String transportHM(Object inHours, Object d) {
    return '$inHours گھنٹے $d منٹ';
  }

  @override
  String transportD(Object inDays) {
    return '$inDays دن';
  }

  @override
  String transportMb(Object b) {
    return '$b MB';
  }

  @override
  String get transportYesCheckedJustNow => 'ہاں · ابھی جانچا گیا';

  @override
  String transportNoLast(Object ago) {
    return 'نہیں · آخری بار $ago';
  }

  @override
  String get transportLastMessageIn => 'آخری آنے والا پیغام';

  @override
  String get transportBatteryExemption => 'بیٹری کی چھوٹ';

  @override
  String get transportUnknown => 'نامعلوم';

  @override
  String get transportExempt => 'چھوٹ ہے';

  @override
  String get transportNotExemptTapTo => 'چھوٹ نہیں · ٹھیک کرنے کے لیے ٹیپ کریں';

  @override
  String get transportProcessUp => 'پروسیس چل رہا ہے';

  @override
  String get transportLastStop => 'آخری بار رکا';

  @override
  String get transportStopKilled => 'سسٹم نے بند کیا';

  @override
  String get transportStopLowMemory => 'میموری کم';

  @override
  String get transportStopCrashed => 'کریش ہوا';

  @override
  String get transportStopNotResponding => 'جواب نہیں دے رہا';

  @override
  String get transportStopByYou => 'آپ نے روکا';

  @override
  String get transportStopByPhone => 'فون نے روکا';

  @override
  String get transportStopBySecurityApp => 'سیکیورٹی ایپ نے روکا';

  @override
  String get transportStopUpdated => 'اپ ڈیٹ ہوا';

  @override
  String get transportStopBySystem => 'سسٹم نے روکا';

  @override
  String get transportStopTooMuch => 'حد سے زیادہ استعمال';

  @override
  String get transportStopPermission => 'اجازت بدلی';

  @override
  String get transportStopClosedItself => 'خود بند ہوا';

  @override
  String get transportStopOther => 'رکا';

  @override
  String transportEngine(Object mb, Object mb2) {
    return '$mb · انجن $mb2';
  }

  @override
  String get transportLastRelayArrival => 'ریلے سے آخری آمد';

  @override
  String get transportLastCheckIn => 'آخری جانچ';

  @override
  String get transportNoneYet => 'ابھی کوئی نہیں';

  @override
  String get transportLastTorReconnect => 'Tor کا آخری بار دوبارہ جڑنا';

  @override
  String get transportCatchUpByRelay => 'ریلے سے باقی لانا';

  @override
  String get transportControlPort => 'کنٹرول پورٹ';

  @override
  String get transportReconnects => 'دوبارہ جڑنا';

  @override
  String get transportWhyNetwork => 'نیٹ ورک بدلا';

  @override
  String get transportWhyHand => 'ہاتھ سے';

  @override
  String get transportWhyRelays => 'کسی ریلے نے جواب نہیں دیا';

  @override
  String get transportWhyStall => 'شروعات رک گئی';

  @override
  String get transportWhyTorOff => 'Tor بند تھا';

  @override
  String get transportWhyDialer => '3 منٹ تک کوئی ریلے نہیں';

  @override
  String get transportWhyOnion => 'دوبارہ Onion پر';

  @override
  String get transportWhyBridges => 'بریج بدلا';

  @override
  String get transportWhyAuto => 'خودکار';

  @override
  String get transportWhyOffline => 'نیٹ ورک نہیں';

  @override
  String get transportWhyCircuits => 'نئے سرکٹ';

  @override
  String get transportWhyOther => 'دیگر';

  @override
  String transportDialsTimeouts(int dials, int timeouts) {
    final intl.NumberFormat dialsNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String dialsString = dialsNumberFormat.format(dials);
    final intl.NumberFormat timeoutsNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String timeoutsString = timeoutsNumberFormat.format(timeouts);

    String _temp0 = intl.Intl.pluralLogic(
      dials,
      locale: localeName,
      other: '$dialsString ڈائل',
      one: '$dialsString ڈائل',
    );
    String _temp1 = intl.Intl.pluralLogic(
      timeouts,
      locale: localeName,
      other: '$timeoutsString ٹائم آؤٹ',
      one: '$timeoutsString ٹائم آؤٹ',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get transportJobRuns => 'جاب چلی';

  @override
  String transportLast(Object jobRuns, Object ago) {
    return '$jobRuns · آخری بار $ago';
  }

  @override
  String get transportQuietStretches => 'خاموش وقفے';

  @override
  String get transportNone => 'کوئی نہیں';

  @override
  String get transportClearThisRecord => 'یہ ریکارڈ صاف کریں';

  @override
  String get transportNothingYetThisProcess => 'اس پروسیس میں ابھی کچھ نہیں';

  @override
  String transportM2(Object mins) {
    return '$mins منٹ';
  }

  @override
  String transportHM2(Object mins, Object mins2) {
    return '$mins گھنٹے $mins2 منٹ';
  }

  @override
  String transportTo(Object t, Object t2) {
    return '$t سے $t2';
  }

  @override
  String vouchersVouchedBy(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString کی سفارش',
      one: 'سفارش کی',
    );
    return '$_temp0';
  }

  @override
  String get wallpaperAtmosphere => 'ماحول';

  @override
  String get wallpaperJustForYouThey => 'صرف آپ کے لیے۔ وہ اپنا دیکھتے ہیں۔';

  @override
  String get wallpaperYourPhoto => 'آپ کی تصویر';

  @override
  String get wallpaperDefault => 'ڈیفالٹ';

  @override
  String get wallpaperDim => 'وال پیپر مدھم کریں';

  @override
  String get wallpaperNotSet => 'وال پیپر نہیں لگا۔ دوبارہ کوشش کریں۔';

  @override
  String get wallpaperFromYourPhotos => 'آپ کی تصویروں سے';

  @override
  String get wallpaperKeepIt => 'یہی رکھیں';

  @override
  String get whyKryfoWhyKryfo => 'Kryfo کیوں';

  @override
  String get whyKryfoKryfoKreeFoGreek => 'Kryfo · کری فو · یونانی میں “چھپا ہوا”۔\nبات کرنے کی ایک پرسکون جگہ، اس طرح بنی کہ کوئی نظر نہ رکھے۔';

  @override
  String get whyKryfoRoutedThroughTor => 'Tor سے ہو کر';

  @override
  String get whyKryfoByDefaultEveryMessage => 'شروع سے ہر پیغام Tor سے ہو کر جاتا ہے، جو ریلے کی ایک زنجیر ہے۔ کوئی بھی، نہ ہم اور نہ آپ کا نیٹ ورک، یہ نہیں دیکھ سکتا کہ آپ کس سے بات کرتے ہیں یا کہاں ہیں۔';

  @override
  String get whyKryfoEndToEndEncrypted => 'اینڈ ٹو اینڈ انکرپٹڈ';

  @override
  String get whyKryfoMessagesAreSealedWith => 'پیغامات ایسی کلیدوں سے سیل کیے جاتے ہیں جو صرف آپ کے اور جس سے آپ بات کر رہے ہیں اس کے پاس ہیں۔ ہم انہیں پڑھ نہیں سکتے۔';

  @override
  String get whyKryfoNoServersHoldingYour => 'آپ کی زندگی کسی سرور پر نہیں';

  @override
  String get whyKryfoNoAccountNoPhone => 'نہ اکاؤنٹ، نہ فون نمبر، نہ کوئی مرکزی سرور جو آپ کی چیٹس رکھے۔ وہ اسی فون پر رہتی ہیں، انکرپٹڈ حالت میں۔';

  @override
  String get whyKryfoNoAccountNoPhoneDesk => 'نہ اکاؤنٹ، نہ فون نمبر، نہ کوئی مرکزی سرور جو آپ کی چیٹس رکھے۔ وہ اسی کمپیوٹر پر رہتی ہیں، انکرپٹڈ حالت میں۔';

  @override
  String get whyKryfoNothingLeaks => 'کچھ لیک نہیں ہوتا';

  @override
  String get whyKryfoNoReceiptsTyping => 'نہ پڑھنے کی رسیدیں، نہ رابطوں کی فہرست اپ لوڈ۔ لکھنے کا اشارہ صرف اسے دکھتا ہے جسے آپ لکھ رہے ہیں، سیدھا Tor سے، کبھی کسی سرور سے نہیں۔ زیادہ تر ایپس میٹا ڈیٹا لیک کرتی ہیں۔ Kryfo ایسا نہ کرنے کے لیے بنا ہے۔';

  @override
  String get whyKryfoVerifyItIsReally => 'تصدیق کریں کہ واقعی وہی ہیں';

  @override
  String get whyKryfoCompareASafetyNumber => 'آمنے سامنے یا کسی بھروسے کے ذریعے سے حفاظتی نمبر ملائیں، تاکہ آپ جانیں کہ کوئی آپ کے رابطے کا روپ نہیں دھار رہا۔';

  @override
  String get whyKryfoTheHonestPart => 'سچی بات';

  @override
  String get whyKryfoKryfoIsPreAlpha => 'Kryfo الفا میں ہے اور اس کا آڈٹ نہیں ہوا۔ کرپٹو اصلی ہے لیکن ابھی کسی بیرونی ماہر نے اسے نہیں جانچا، اس لیے جہاں آپ کی حفاظت اس پر منحصر ہو وہاں ابھی اس پر بھروسہ نہ کریں۔';

  @override
  String get cleanerLocation => 'مقام';

  @override
  String get cleanerAlreadyBlankedByAndroid => 'Android پہلے ہی خالی کر چکا';

  @override
  String get cleanerPhoneModel => 'فون کا ماڈل';

  @override
  String get cleanerTimeTaken => 'لینے کا وقت';

  @override
  String get cleanerSerialNumber => 'سیریل نمبر';

  @override
  String get cleanerOwnerName => 'مالک کا نام';

  @override
  String get cleanerHiddenThumbnail => 'چھپا تھمب نیل';

  @override
  String get cleanerContentCredentials => 'مواد کی اسناد';

  @override
  String get cleanerHdrLayer => 'HDR تہہ';

  @override
  String get cleanerDataAfterThePicture => 'تصویر کے بعد کا ڈیٹا';

  @override
  String cleaner1OtherField(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString اور خانے',
      one: '$countString اور خانہ',
    );
    return '$_temp0';
  }

  @override
  String get lockWordsFourRandomWordsBeat => 'چار بے ترتیب الفاظ ایک ہوشیار لفظ سے بہتر ہیں۔';

  @override
  String lockWordsTooShortAtLeast(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'بہت چھوٹا۔ کم از کم $countString حروف۔',
      one: 'بہت چھوٹا۔ کم از کم $countString حرف۔',
    );
    return '$_temp0';
  }

  @override
  String get lockWordsWeakWhoeverGetsThe => 'کمزور۔ جسے بھی فائل ملے وہ جتنی تیزی سے چاہے اندازے لگا سکتا ہے۔';

  @override
  String get lockWordsFairLongerIsStronger => 'ٹھیک ٹھاک۔ جتنا لمبا، اتنا مضبوط۔';

  @override
  String get lockWordsStrongFourRandomWords => 'مضبوط۔ چار بے ترتیب الفاظ ایک ہوشیار لفظ سے بہتر ہیں۔';

  @override
  String photoStoryKm(Object m) {
    return '$m کلومیٹر';
  }

  @override
  String photoStory1Metre(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString میٹر',
      one: '$countString میٹر',
    );
    return '$_temp0';
  }

  @override
  String get photoStoryFarFromAnyTown => 'کسی بھی شہر سے دور';

  @override
  String photoStoryNear(Object where) {
    return '$where کے قریب';
  }

  @override
  String photoStoryAboutKmFrom(Object near, Object where) {
    return '$where سے تقریباً $near کلومیٹر';
  }

  @override
  String photoStoryS(Object s) {
    return '$s سیکنڈ';
  }

  @override
  String photoStory1S(Object s) {
    return '1/$s سیکنڈ';
  }

  @override
  String get photoStoryNotAKindKryfo => 'ایسی قسم جو Kryfo نہیں پڑھ سکتا۔';

  @override
  String get photoStorySoItWillNot => 'اس لیے یہ اندازہ نہیں لگائے گا۔';

  @override
  String get photoStoryThisFileIsDamaged => 'یہ فائل خراب یا ادھوری ہے۔';

  @override
  String get photoStoryKryfoCouldNotRead => 'Kryfo اسے آخر تک نہیں پڑھ سکا۔';

  @override
  String get photoStoryWhereItWasRecorded => 'کہاں ریکارڈ کی گئی';

  @override
  String get photoStoryWhereItWasTaken => 'کہاں لی گئی';

  @override
  String photoStoryLocation(Object coordsLine) {
    return 'مقام: $coordsLine';
  }

  @override
  String photoStoryHeightAboveTheSea(Object fix) {
    return 'سطح سمندر سے اونچائی: $fix میٹر';
  }

  @override
  String get photoStoryLocationHiddenByAndroid => 'Android نے مقام چھپا دیا';

  @override
  String get photoStoryAndroidBlanksItWhen => 'اس طرح تصویر چننے پر Android اسے خالی کر دیتا ہے۔ گیلری سے Kryfo میں شیئر کرنے پر اکثر یہ رہ جاتا ہے۔ آپ کی گیلری والی تصویر میں شاید یہ اب بھی ہو۔';

  @override
  String get photoStoryLocationBlankedByAndroid => 'مقام: Kryfo کے دیکھنے سے پہلے Android نے خالی کر دیا';

  @override
  String photoStoryF(Object r) {
    return 'f/$r';
  }

  @override
  String get photoStoryWhatTookIt => 'کس سے لی گئی';

  @override
  String photoStoryPhoneOrCamera(Object phone) {
    return 'فون یا کیمرا: $phone';
  }

  @override
  String get photoStoryWhenItWasRecorded => 'کب ریکارڈ کی گئی';

  @override
  String get photoStoryToTheSecondWith => 'سیکنڈ تک، ٹائم زون کے ساتھ';

  @override
  String get photoStoryToTheSecond => 'سیکنڈ تک';

  @override
  String photoStoryTime(Object dateFormat) {
    return 'وقت: $dateFormat';
  }

  @override
  String get photoStoryLens => 'لینز';

  @override
  String photoStoryLens2(Object lens) {
    return 'لینز: $lens';
  }

  @override
  String get photoStorySoftware => 'سافٹ ویئر';

  @override
  String photoStorySoftware2(Object software) {
    return 'سافٹ ویئر: $software';
  }

  @override
  String get photoStorySerialNumber => 'سیریل نمبر';

  @override
  String photoStorySerialNumber2(Object serial) {
    return 'سیریل نمبر: $serial';
  }

  @override
  String get photoStoryOwnerName => 'مالک کا نام';

  @override
  String photoStoryOwner(Object r) {
    return 'مالک: $r';
  }

  @override
  String get photoStoryHiddenThumbnail => 'چھپا تھمب نیل';

  @override
  String get photoStoryASmallCopyOf => 'فائل کے اندر تصویر کی ایک چھوٹی کاپی۔ یہ دکھا سکتی ہے کہ کراپ نے کیا ہٹایا';

  @override
  String get photoStoryMakerNotes => 'بنانے والے کے نوٹس';

  @override
  String get photoStoryMakerNotesABlock => 'بنانے والے کے نوٹس: ایک حصہ جو صرف بنانے والا پڑھ سکتا ہے';

  @override
  String get photoStoryEditingHistory => 'ترمیم کی تاریخ';

  @override
  String get photoStoryXmpEditingHistoryAnd => 'XMP: ترمیم کی تاریخ اور ٹیگز';

  @override
  String get photoStoryCaptions => 'کیپشنز';

  @override
  String get photoStoryIptcCaptionsAndCredits => 'IPTC: کیپشنز اور کریڈٹس';

  @override
  String get photoStoryComment => 'تبصرہ';

  @override
  String get photoStoryAWrittenComment => 'ایک لکھا ہوا تبصرہ';

  @override
  String get photoStoryContentCredentials => 'مواد کی اسناد';

  @override
  String get photoStorySecondPicture => 'دوسری تصویر';

  @override
  String get photoStoryASecondPictureInside => 'فائل کے اندر ایک دوسری تصویر';

  @override
  String get photoStoryMotionVideo => 'موشن ویڈیو';

  @override
  String get photoStoryAShortVideoInside => 'فائل کے اندر ایک چھوٹی ویڈیو';

  @override
  String get photoStorySaveTime => 'سیو کا وقت';

  @override
  String get photoStoryTheTimeItWas => 'آخری بار سیو ہونے کا وقت';

  @override
  String get photoStoryTimeStamps => 'ٹائم اسٹیمپس';

  @override
  String get photoStoryCreationTimeStamps => 'بننے کے ٹائم اسٹیمپس';

  @override
  String get photoStoryDataAfterThePicture => 'تصویر کے بعد کا ڈیٹا';

  @override
  String photoStoryDataAfterTheEnd(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تصویر ختم ہونے کے بعد ڈیٹا: $countString بائٹس',
      one: 'تصویر ختم ہونے کے بعد ڈیٹا: $countString بائٹ',
    );
    return '$_temp0';
  }

  @override
  String photoStoryTextField(Object k) {
    return 'متن کا خانہ: $k';
  }

  @override
  String photoStoryVideoTag(Object k) {
    return 'ویڈیو ٹیگ: $k';
  }

  @override
  String photoStoryAlso(Object k) {
    return 'اور بھی: $k';
  }

  @override
  String photoStoryCameraSettingsFlashFocus(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString کیمرا سیٹنگز (فلیش، فوکس، ایکسپوژر)',
      one: '$countString کیمرا سیٹنگ (فلیش، فوکس، ایکسپوژر)',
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
      other: '$countString اور خانے',
      one: '$countString اور خانہ',
    );
    return '$_temp0';
  }

  @override
  String get photoStoryCameraSettings => 'کیمرا سیٹنگز';

  @override
  String photoStoryAccurateToAbout(Object metres) {
    return 'تقریباً $metres تک درست۔';
  }

  @override
  String get photoStoryEnoughToFindThe => 'دروازہ ڈھونڈنے کے لیے کافی۔';

  @override
  String get photoStoryEnoughToFindTheStreet => 'گلی ڈھونڈنے کے لیے کافی۔';

  @override
  String get photoStoryEnoughToFindTheArea => 'علاقہ ڈھونڈنے کے لیے کافی۔';

  @override
  String get photoStoryItKnowsWhereYou => 'یہ جانتی ہے کہ آپ کہاں تھے۔';

  @override
  String get photoStoryDownToTheBuilding => 'عمارت تک۔';

  @override
  String get photoStoryAndroidHidTheLocation => 'Android نے مقام چھپا دیا۔';

  @override
  String get photoStoryTheOriginalMayStill => 'اصل میں شاید یہ اب بھی ہو۔';

  @override
  String get photoStoryNoLocationInThis => 'اس میں کوئی مقام نہیں۔';

  @override
  String get photoStoryItStillSaysPlenty => 'پھر بھی یہ بہت کچھ بتاتی ہے۔';

  @override
  String get photoStoryThisOneKnowsNothing => 'یہ کچھ نہیں جانتی۔';

  @override
  String get photoStoryNothingToRemove => 'ہٹانے کو کچھ نہیں۔';

  @override
  String get qrPayloadOpensALink => 'لنک کھولتا ہے';

  @override
  String qrPayloadOpens(Object host) {
    return '$host کھولتا ہے';
  }

  @override
  String get qrPayloadShowsANote => 'نوٹ دکھاتا ہے';

  @override
  String get qrPayloadScanToJoin => 'جڑنے کے لیے اسکین کریں';

  @override
  String qrPayloadScanToJoin2(Object oneLine) {
    return 'جڑنے کے لیے اسکین کریں · $oneLine';
  }

  @override
  String get qrPayloadANetworkNameIs => 'نیٹ ورک کا نام زیادہ سے زیادہ 32 حروف کا ہوتا ہے۔';

  @override
  String get qrPayloadAWiFiPassword => 'Wi-Fi پاس ورڈ کم از کم 8 حروف کا ہوتا ہے۔';

  @override
  String get qrPayloadSavesAContact => 'رابطہ سیو کرتا ہے';

  @override
  String get qrPayloadWritesAnEmail => 'ای میل لکھتا ہے';

  @override
  String get qrPayloadThatDoesNotLook => 'یہ ای میل پتہ نہیں لگتا۔';

  @override
  String get qrPayloadCallsANumber => 'نمبر پر کال کرتا ہے';

  @override
  String get qrPayloadWritesAText => 'SMS لکھتا ہے';

  @override
  String get qrPayloadOpensAMap => 'نقشہ کھولتا ہے';

  @override
  String get qrPayloadLatitudeRunsFrom90 => 'عرض بلد -90 سے 90 تک، طول بلد -180 سے 180 تک ہوتا ہے۔';

  @override
  String get qrPayloadPayThisAddress => 'اس پتے پر ادائیگی کریں';

  @override
  String get qrPayloadABitcoinAddressIs => 'bitcoin پتہ صرف حروف اور ہندسوں پر مشتمل ہوتا ہے۔';

  @override
  String get qrPayloadTheAmountIsIn => 'رقم BTC میں ہے، اعشاریہ کے بعد زیادہ سے زیادہ 8 ہندسے۔';

  @override
  String vouchTextAnd(Object names, Object names2) {
    return '$names اور $names2';
  }

  @override
  String vouchTextAndOtherYouKnow(Object names, Object names2, int rest) {
    final intl.NumberFormat restNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String restString = restNumberFormat.format(rest);

    String _temp0 = intl.Intl.pluralLogic(
      rest,
      locale: localeName,
      other: '$restString اور',
      one: '$restString اور',
    );
    return '$names، $names2 اور $_temp0 جنہیں آپ جانتے ہیں';
  }

  @override
  String vouchTextVouchedBy(Object vouchNames) {
    return '$vouchNames کی سفارش';
  }

  @override
  String vouchTextIntroducedBy(Object vouchNames) {
    return '$vouchNames کا تعارف';
  }

  @override
  String vouchTextThisSharesSAddress(Object a, Object b) {
    return 'اس سے $a کا پتہ $b کے ساتھ شیئر ہوتا ہے';
  }

  @override
  String get bootFailedKryfoCouldNotStart => 'Kryfo شروع نہیں ہو سکا';

  @override
  String get bootFailedThisIsAFault => 'یہ اس ڈیوائس کی خرابی ہے، نیٹ ورک کی نہیں۔ اس میں Tor کا کوئی دخل نہیں۔';

  @override
  String get bootFailedKeysDidNotAnswer => 'آپ کے فون کے کلید اسٹوریج نے جواب دینا بند کر دیا۔ Kryfo بند کر کے دوبارہ کھولنے سے عموماً ٹھیک ہو جاتا ہے۔';

  @override
  String get bootFailedKeysDidNotAnswerDesk => 'اس کمپیوٹر کے کلید اسٹوریج نے جواب دینا بند کر دیا۔ Kryfo بند کر کے دوبارہ کھولنے سے عموماً ٹھیک ہو جاتا ہے۔';

  @override
  String get bootFailedCloseAndReopen => 'Kryfo بند کر کے دوبارہ کھولیں';

  @override
  String get bootFailedStillStuck => 'اگر دوبارہ کوشش سے فائدہ نہ ہو';

  @override
  String get bootFailedRestoreBackup => 'بیک اپ بحال کریں';

  @override
  String get bootFailedStartFresh => 'نئے سرے سے شروع کریں';

  @override
  String get bootFailedStartFreshTitle => 'نئے سرے سے شروع کریں؟';

  @override
  String get bootFailedStartFreshLine => 'اس سے وہ سب ڈیلیٹ ہو جائے گا جو Kryfo اس فون پر رکھتا ہے: چیٹس، رابطے، میڈیا، چھپی چیٹس اور آپ کے تین الفاظ۔ کہیں اور سیو کی گئی بیک اپ فائل کو کچھ نہیں ہوتا۔';

  @override
  String get bootFailedStartFreshLineDesk => 'اس سے وہ سب ڈیلیٹ ہو جائے گا جو Kryfo اس کمپیوٹر پر رکھتا ہے: چیٹس، رابطے، میڈیا، چھپی چیٹس اور آپ کے تین الفاظ۔ کہیں اور سیو کی گئی بیک اپ فائل کو کچھ نہیں ہوتا۔';

  @override
  String get bootFailedStartFreshNext => 'جاری رکھیں';

  @override
  String get bootFailedStartFreshSure => 'اس فون پر سب کچھ ڈیلیٹ کریں؟';

  @override
  String get bootFailedStartFreshSureDesk => 'اس کمپیوٹر پر سب کچھ ڈیلیٹ کریں؟';

  @override
  String get bootFailedStartFreshSureLine => 'اسے واپس نہیں کیا جا سکتا۔ Kryfo بند ہو کر نئی انسٹال کی طرح دوبارہ کھلے گا۔';

  @override
  String get bootFailedStartFreshYes => 'ڈیلیٹ کر کے نئے سرے سے شروع کریں';

  @override
  String get kryfoLinkTextThatLinkIsNot => 'یہ لنک Kryfo نہیں پڑھ سکتا';

  @override
  String kryfoLinkTextAdd(Object who) {
    return '$who کو شامل کریں؟';
  }

  @override
  String kryfoLinkTextThisIsAnInvite(Object who) {
    return 'یہ $who سے بات کرنے کی دعوت ہے۔ انہیں تبھی شامل کریں جب آپ جانتے ہوں کہ لنک کہاں سے آیا ہے۔';
  }

  @override
  String get kryfoLinkTextAddThem => 'شامل کریں';

  @override
  String get kryfoLinkTextNotNow => 'ابھی نہیں';

  @override
  String kryfoLinkTextYouAlreadyHave(Object who) {
    return '$who پہلے سے آپ کے پاس ہیں';
  }

  @override
  String kryfoLinkTextSomeoneElse(Object who) {
    return 'آپ اپنی چیٹس میں کسی کو $who کہتے ہیں۔ یہ لنک کسی اور کا ہے۔ انہیں تبھی شامل کریں جب آپ جانتے ہوں کہ یہ کہاں سے آیا ہے۔';
  }

  @override
  String kryfoLinkTextJoin(Object roomName) {
    return '$roomName میں شامل ہوں';
  }

  @override
  String get kryfoLinkTextKryfoLink => 'Kryfo لنک';

  @override
  String kryfoLinkTextAdd2(Object who) {
    return '$who کو شامل کریں';
  }

  @override
  String get kryfoLinkTextBurnerRoom => 'عارضی روم';

  @override
  String get kryfoLinkTextThisRoomHasClosed => 'یہ روم بند ہو چکا ہے';

  @override
  String kryfoLinkTextClosesIn(Object time) {
    return '$time میں بند ہوگا';
  }

  @override
  String kryfoLinkTextClosesInUpTo(int cap, Object time) {
    final intl.NumberFormat capNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String capString = capNumberFormat.format(cap);

    String _temp0 = intl.Intl.pluralLogic(
      cap,
      locale: localeName,
      other: '$time میں بند ہوگا · $capString تک',
    );
    return '$_temp0';
  }

  @override
  String get kryfoLinkTextJoin2 => 'شامل ہوں';

  @override
  String get kryfoLinkTextYouJoinUnderA => 'آپ اس روم کے لیے بنی کلید سے شامل ہوتے ہیں۔ اندر کوئی آپ کے تین الفاظ نہیں دیکھتا۔';

  @override
  String get linkStubFetchedOverTorBy => 'Tor سے لایا گیا · آپ کی ڈیوائس نے';

  @override
  String get linkStubFetchedOverTorByTheirDevice => 'Tor سے لایا گیا · ان کی ڈیوائس نے';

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
  String get mediaBubblesFile => 'فائل';

  @override
  String get mediaBubblesAudioUnavailable => 'آڈیو دستیاب نہیں';

  @override
  String get mediaBubblesHidden => 'چھپا ہوا';

  @override
  String get mediaBubblesPlaying => 'چل رہا ہے';

  @override
  String get mediaBubblesSendPhoto => 'تصویر بھیجیں';

  @override
  String get mediaBubblesAddACaption => 'کیپشن لکھیں…';

  @override
  String get motionStandby => 'تیار';

  @override
  String get motionConnecting => 'جڑ رہا ہے';

  @override
  String get motionBuilding => 'بن رہا ہے';

  @override
  String get motionPublishing => 'شائع ہو رہا ہے';

  @override
  String get motionReady => 'تیار ہے';

  @override
  String get motionPreparingToConnect => 'جڑنے کی تیاری';

  @override
  String get motionFindingAPrivatePath => 'نجی راستہ تلاش ہو رہا ہے';

  @override
  String get motionCarvingThePath => 'راستہ بن رہا ہے';

  @override
  String get motionAnnouncingYourArrival => 'آپ کی آمد کا اعلان';

  @override
  String get motionYouReAnonymous => 'آپ گمنام ہیں';

  @override
  String get motionReadyToChat => 'چیٹ کے لیے تیار';

  @override
  String get motionTorIsStartingIn => 'Tor بیک گراؤنڈ میں شروع ہو رہا ہے۔ کنکشن بنتے ہی یہ گراف روشن ہو جاتا ہے۔';

  @override
  String get motionMakingAFreshRoute => 'گمنام ریلے سے ہو کر ایک نیا راستہ بن رہا ہے۔';

  @override
  String get motionBouncingThroughRelaysSo => 'ریلے سے ہو کر گزر رہا ہے تاکہ کوئی اس کا سراغ آپ تک نہ لگا سکے۔';

  @override
  String get motionTellingTheNetworkYou => 'نیٹ ورک کو بتایا جا رہا ہے کہ آپ آن لائن ہیں، یہ بتائے بغیر کہ کہاں۔';

  @override
  String get motionYourIpIsHidden => 'آپ کا IP چھپا ہوا ہے۔ صرف وہی آپ تک پہنچ سکتے ہیں جن کے پاس آپ کا Kryfo ہے۔';

  @override
  String get motionAddressFinishing => 'پیغامات پہلے ہی Tor سے جا رہے ہیں۔ آپ کا نجی پتہ بیک گراؤنڈ میں مکمل ہو رہا ہے۔';

  @override
  String get motionBuilding2 => 'بن رہا ہے';

  @override
  String get motionOpen => 'کھلا';

  @override
  String get motionLive => 'چالو';

  @override
  String motionCircuit(Object circuit) {
    return 'سرکٹ · *$circuit*';
  }

  @override
  String get motionDelivered => 'پہنچ گیا';

  @override
  String get motionSent => 'بھیج دیا';

  @override
  String get motion1Hop => '1 پڑاؤ';

  @override
  String get motion3Hops => '3 پڑاؤ';

  @override
  String get movedStripThisKryfoHasMoved => 'یہ Kryfo کسی اور ڈیوائس پر منتقل ہو چکا ہے۔ یہاں سے بھیجا گیا کچھ کسی تک نہیں پہنچتا۔';

  @override
  String get navBarChats => 'چیٹس';

  @override
  String get navBarTools => 'ٹولز';

  @override
  String get navBarSupport => 'تعاون';

  @override
  String get navBarMe => 'میں';

  @override
  String get pairCodePanelPuttingYourInviteIn => 'آپ کی دعوت تیار کی جا رہی ہے';

  @override
  String get pairCodePanelYourInviteIsNot => 'آپ کی دعوت ابھی تیار نہیں';

  @override
  String get pairCodePanelWorking => 'کام ہو رہا ہے';

  @override
  String get pairCodePanelBurned => 'اس کوڈ کی مدت ختم ہو گئی۔ جب وہ تیار ہوں تو نیا بنائیں۔';

  @override
  String get pairCodePanelCodeCopied => 'کوڈ کاپی ہو گیا';

  @override
  String pairCodePanelBurnsIn(Object mm, Object ss) {
    return '$mm:$ss میں ختم';
  }

  @override
  String get pairCodePanelTheyTapAddChoose => 'وہ شامل کریں پر ٹیپ کریں، کوڈ چنیں، اور یہ لکھیں۔';

  @override
  String pinsPinnedMessages(Object count) {
    return 'پن کیے گئے پیغامات · $count';
  }

  @override
  String get pinsPinnedMessages2 => 'پن کیے گئے پیغامات';

  @override
  String get pinsPhoto => 'تصویر';

  @override
  String get pinsVoiceMessage => 'صوتی پیغام';

  @override
  String get pinsMessage => 'پیغام';

  @override
  String pinsToday(Object hm) {
    return 'آج · $hm';
  }

  @override
  String get pinsPinned => 'پن کیا ہوا';

  @override
  String pinsOf(Object pinsLength, Object kMaxPins) {
    return '$kMaxPins میں سے $pinsLength';
  }

  @override
  String get pinsNothingPinnedHereYet => 'یہاں ابھی کچھ پن نہیں۔ کسی پیغام کو دبائے رکھیں اور پن چنیں، تو یہ چیٹ میں سب کے لیے یہاں رہے گا۔';

  @override
  String get pinsJump => 'جائیں';

  @override
  String get pinsUnpin => 'ان پن';

  @override
  String previewStripFetchedOverTor(Object domainOf) {
    return '$domainOf · Tor سے لایا گیا';
  }

  @override
  String get previewStripDropThePreview => 'پری ویو ہٹائیں';

  @override
  String get previewStripAddPreview => 'پری ویو شامل کریں';

  @override
  String get previewStripFetchingOverTor => 'Tor سے لایا جا رہا ہے…';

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
  String get torBootSplashNoShortcutsNoTraces => 'نہ شارٹ کٹ، نہ نشان';

  @override
  String get torBootSplashTheNetworkThatKeeps => 'آپ کو نجی رکھنے والا نیٹ ورک تیار ہو رہا ہے';

  @override
  String get torBootSplashMadeOnThisPhone => 'اسی فون پر بنا۔ کچھ کہیں نہیں بھیجا جاتا۔';

  @override
  String get torBootSplashMadeOnThisPhoneDesk => 'اسی کمپیوٹر پر بنا۔ کچھ کہیں نہیں بھیجا جاتا۔';

  @override
  String get torBootSplashFirstLaunchTakesA => 'پہلی بار شروع ہونے میں تھوڑا وقت لگتا ہے · صرف شروع میں';

  @override
  String get torBootSplashTakingLonger => 'یہ معمول سے زیادہ وقت لے رہا ہے';

  @override
  String get torBootSplashHopEntry => 'داخلہ';

  @override
  String get torBootSplashHopMiddle => 'درمیان';

  @override
  String get torBootSplashHopExit => 'خروج';

  @override
  String get videoBubbleNothingHereOpensThat => 'یہاں اسے کچھ نہیں کھولتا · اس کے بجائے شیئر کیا جا رہا ہے';

  @override
  String videoBubbleMb(Object b) {
    return '$b MB';
  }

  @override
  String videoBubbleKb(Object b) {
    return '$b KB';
  }

  @override
  String get videoBubbleVideo => 'ویڈیو';

  @override
  String get notificationsChannelName => 'پیغامات';

  @override
  String get cameraClose => 'بند کریں';

  @override
  String get cameraFlash => 'فلیش';

  @override
  String get cameraPhoto => 'تصویر';

  @override
  String get cameraVideo => 'ویڈیو';

  @override
  String get cameraRetake => 'دوبارہ لیں';

  @override
  String get seenIntroductions => 'تعارف';

  @override
  String get donateAddress => 'پتہ';

  @override
  String get donateCopy => 'کاپی کریں';

  @override
  String get donateDone => 'ہو گیا';

  @override
  String get donateTierSupporter => 'حامی';

  @override
  String get donateTierPatron => 'سرپرست';

  @override
  String get donateTierGuardian => 'نگہبان';

  @override
  String get chatBlock => 'بلاک کریں';

  @override
  String get chatDecline => 'رد کریں';

  @override
  String get chatAccept => 'قبول کریں';

  @override
  String get bridgesConnecting => 'جڑ رہا ہے';

  @override
  String get restoreMade => 'بنا';

  @override
  String get restoreContacts => 'رابطے';

  @override
  String get restoreMessages => 'پیغامات';

  @override
  String get restoreAttachments => 'اٹیچمنٹس';

  @override
  String get restoreHiddenChats => 'چھپی چیٹس';

  @override
  String get restoreHiddenFollow => 'آپ کی چھپی چیٹس، ایک نئے چھپی چیٹس PIN کے تحت جو آپ آخر میں چنیں گے۔';

  @override
  String get restoreChooseHiddenPin => 'اس بیک اپ میں چھپی چیٹس ہیں۔ ان کے لیے چھپی چیٹس کا PIN چنیں۔';

  @override
  String get restoreHiddenLockFirst => 'چھپی چیٹس کے لیے ایپ لاک چاہیے، اس لیے پہلے Kryfo کا اپنا PIN بنائیں۔';

  @override
  String get profileIdentity => 'پہچان';

  @override
  String get avatarPickerShape => 'شکل';

  @override
  String get avatarPickerColour => 'رنگ';

  @override
  String get avatarPickerTurn => 'گھمائیں';

  @override
  String avatarPickerOption(String what, int n, int count) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String nString = nNumberFormat.format(n);
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$what، $countString میں سے $nString';
  }

  @override
  String get avatarPickerYourInitial => 'آپ کا ابتدائی حرف';

  @override
  String get transportStatus => 'حالت';

  @override
  String get transportBootstrap => 'آغاز';

  @override
  String get transportNetwork => 'نیٹ ورک';

  @override
  String get transportConnectivity => 'کنیکٹیویٹی';

  @override
  String get transportRelays => 'ریلے';

  @override
  String get transportTraffic => 'ٹریفک';

  @override
  String get transportContacts => 'رابطے';

  @override
  String get transportKnown => 'معلوم';

  @override
  String get transportListening => 'سن رہا ہے';

  @override
  String get transportMemory => 'میموری';

  @override
  String get settingsConnected => 'جڑا ہوا';

  @override
  String get settingsOn => 'آن';

  @override
  String get settingsOff => 'آف';

  @override
  String get settingsPaused => 'رکا ہوا';

  @override
  String get settingsCoverFast => 'تیز موڈ میں رکا ہوا';

  @override
  String get settingsCoverAlwaysOn => 'ہمیشہ آن ضروری';

  @override
  String get settingsCoverSaver => 'ڈیٹا سیور آن ہونے پر رکا ہوا';

  @override
  String get settingsCoverPush => 'پُش کے بعد کچھ دیر رکا ہوا';

  @override
  String get settingsCoverOffline => 'آف لائن ہونے پر رکا ہوا';

  @override
  String get settingsCoverStarting => 'شروع…';

  @override
  String get settingsCoverStartingLine => 'ہمارے سرورز کے تیار ہونے کا انتظار';

  @override
  String get coverInfoLabel => 'ہلکی پردہ ٹریفک کے بارے میں';

  @override
  String get coverInfoBody => 'Kryfo استعمال کے دوران آپ کے اپنے ان باکس میں چھوٹے ڈمی پیغامات بھیجتا ہے، تاکہ آپ کے اصل پیغامات پہچاننا مشکل ہو۔';

  @override
  String get coverInfoRunsWhen => 'یہ تب چلتا ہے جب:';

  @override
  String get coverInfoPrivate => 'نجی موڈ آن ہو';

  @override
  String get coverInfoSaverOff => 'ڈیٹا سیور بند ہو';

  @override
  String get coverInfoOpen => 'Kryfo کھلا ہو (یا PC پر ٹرے میں)';

  @override
  String get coverInfoGotIt => 'سمجھ گئے';

  @override
  String get coverInfoMet => 'ہاں';

  @override
  String get coverInfoNotMet => 'ابھی نہیں';

  @override
  String get settingsNotifications => 'اطلاعات';

  @override
  String get settingsPrivacy => 'پرائیویسی';

  @override
  String get settingsSecurity => 'سیکیورٹی';

  @override
  String get settingsBackup => 'بیک اپ';

  @override
  String get settingsProtectBackup => 'بیک اپ';

  @override
  String get settingsBackupNotYet => 'ابھی نہیں';

  @override
  String get settingsBackupToday => 'آج';

  @override
  String get settingsBackupYesterday => 'کل';

  @override
  String settingsBackupDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دن پہلے',
      one: '$count دن پہلے',
    );
    return '$_temp0';
  }

  @override
  String get settingsVoice => 'آواز';

  @override
  String get settingsAbout => 'تعارف';

  @override
  String get wallpaperGradients => 'گریڈیئنٹس';

  @override
  String get wallpaperPatterns => 'نقش';

  @override
  String get wallpaperMoods => 'موڈز';

  @override
  String get confirmSheetKeep => 'رکھیں';

  @override
  String get confirmSheetSave => 'سیو کریں';

  @override
  String get confirmSheetCancel => 'منسوخ';

  @override
  String get bridgesFoundAVolunteer => 'ایک رضاکار مل گیا، جڑ رہا ہے';

  @override
  String get bridgesScanABridgeCode => 'بریج کا کوڈ اسکین کریں';

  @override
  String get settingsBridgesForNetworksThat => 'بریجز، ان نیٹ ورکس کے لیے جو Tor روکتے ہیں';

  @override
  String get bridgesCouldNotReachTheTor => 'Tor Project تک رسائی نہیں ہوئی';

  @override
  String get torBootSplashConnect => 'جڑیں';

  @override
  String get bridgesOffline => 'آف لائن';

  @override
  String get bridgesNothingGotThrough => 'کچھ نہیں پہنچا';

  @override
  String get bridgesPasteABridge => 'بریج پیسٹ کریں';

  @override
  String get bridgesKryfoCanAskThe => 'Kryfo اس رکاوٹ سے بچنے کے لیے Tor Project سے بریج مانگ سکتا ہے۔';

  @override
  String get bridgesNotNeededRightNow => 'ابھی ضرورت نہیں';

  @override
  String get bridgesBuiltInBridges => 'بلٹ ان بریجز';

  @override
  String get bridgesKryfoCanGetAround => 'Kryfo اب Tor کی رکاوٹیں پار کر سکتا ہے';

  @override
  String get bridgesThatSNotABridge => 'یہ بریج لائن نہیں';

  @override
  String get transportBridgeError => 'آخری خرابی';

  @override
  String get bridgesDirect => 'براہِ راست';

  @override
  String get bridgesAskingTheTorProject => 'Tor Project سے پوچھا جا رہا ہے کہ یہاں کیا کام کرتا ہے…';

  @override
  String get bridgesNoneOfTheseAre => 'ان میں سے کوئی بھی ایسی بریج لائن نہیں جو Kryfo سمجھتا ہو۔';

  @override
  String get bridgesAutomatic => 'خودکار';

  @override
  String get bridgesStraightToTor => 'سیدھا Tor سے، بریج کی ضرورت نہیں';

  @override
  String get bridgesKryfoConnectsAsSoon => 'آپ کے آن لائن واپس آتے ہی Kryfo جڑ جائے گا۔';

  @override
  String get bridgesMore => 'مزید';

  @override
  String bridgesTryingAnotherWayOf(String attempt, String attempts) {
    return 'دوسرا طریقہ آزمایا جا رہا ہے… ($attempts میں سے $attempt)';
  }

  @override
  String get bridgesLookingForAVolunteer => 'رضاکار تلاش ہو رہا ہے';

  @override
  String get bridgesFastestWhereTorIsnt => 'جہاں Tor نہ روکا جائے وہاں سب سے تیز۔ Kryfo کبھی Tor کے باہر نہیں جڑتا۔';

  @override
  String get transportBridgePhase => 'مرحلہ';

  @override
  String get bridgesAsleepBetweenCheckIns => 'جانچ کے درمیان سو رہا ہے';

  @override
  String get bridgesThroughABridge => 'بریج کے ذریعے';

  @override
  String get bridgesAskingForAFreshBridge => 'Tor Project سے نیا بریج مانگا جا رہا ہے';

  @override
  String get bridgesBuiltIn => 'بلٹ ان';

  @override
  String get bridgesPasteOrScanALineDesk => 'Tor Project یا کسی بھروسے کے شخص سے ملی لائن پیسٹ کریں۔';

  @override
  String get bridgesDetails => 'تفصیلات';

  @override
  String get transportBridgeMode => 'بریجز';

  @override
  String get bridgesYourBridgeCouldNot => 'آپ کا بریج شروع نہیں ہو سکا';

  @override
  String get bridgesKryfoStaysOfflineRather => 'اس کے بغیر جڑنے کے بجائے Kryfo آف لائن رہتا ہے۔';

  @override
  String get bridgesSignInToThisWifi => 'اس Wi-Fi میں سائن ان کریں';

  @override
  String get bridgesThisNetworkWantsA => 'یہ نیٹ ورک پہلے سائن ان چاہتا ہے۔ اندر آتے ہی Kryfo جڑ جائے گا۔';

  @override
  String get bridgesThisNetworkWantsADesk => 'یہ نیٹ ورک پہلے سائن ان چاہتا ہے۔ اپنے براؤزر سے سائن ان کریں، یا کمپیوٹر کا نیٹ ورک کنکشن دیکھیں۔ اندر آتے ہی Kryfo جڑ جائے گا۔';

  @override
  String get bridgesWaitingForWifiSignIn => 'Wi-Fi سائن ان کا انتظار';

  @override
  String get bridgesOpenWifiSettings => 'Wi-Fi سیٹنگز کھولیں';

  @override
  String get bridgesUsingBuiltIn => 'بلٹ ان بریجز استعمال ہو رہے ہیں';

  @override
  String get bridgesUsingSnowflake => 'Snowflake استعمال ہو رہا ہے';

  @override
  String get bridgesUsingTorProject => 'Tor Project کے بریجز استعمال ہو رہے ہیں';

  @override
  String get bridgesBridgeRemoved => 'بریج ہٹا دیا';

  @override
  String get bridgesUndo => 'واپس کریں';

  @override
  String bridgesRemoveBridgeN(String n) {
    return 'بریج $n ہٹائیں';
  }

  @override
  String get bridgesTurnOnAutomatic => 'خودکار آن کریں';

  @override
  String get bridgesPasteABridgeLine => 'بریج لائن پیسٹ کریں';

  @override
  String get bridgesInUse => 'استعمال میں';

  @override
  String get bridgesPasteTheLineThey => 'بریج لائن پیسٹ کریں، یا اس کا کوڈ اسکین کریں۔ لائنیں Tor Project سے یا اپنے جاننے والوں سے لیں۔';

  @override
  String get bridgesYouReOnAMode => 'آپ کا موڈ Tor استعمال نہیں کرتا۔ واپس جانے پر یہ انتخاب لاگو ہوں گے۔';

  @override
  String get bridgesPasteOrScanALine => 'Tor Project یا کسی بھروسے کے شخص سے ملی لائن پیسٹ یا اسکین کریں۔';

  @override
  String get bridgesNothingYet => 'ابھی کچھ نہیں';

  @override
  String get torBootSplashIfTorIsBlocked => 'اگر آپ جہاں ہیں وہاں Tor روکا گیا ہو یا اس پر نظر رکھی جاتی ہو تو Kryfo اس کے بجائے بریج کے ذریعے شروع ہو سکتا ہے۔';

  @override
  String get bridgesScanACode => 'کوڈ اسکین کریں';

  @override
  String get bridgesSwitchToAutomatic => 'خودکار پر جائیں';

  @override
  String get bridgesClockWrong => 'فون کی تاریخ یا وقت غلط لگ رہا ہے';

  @override
  String get bridgesClockWrongDesk => 'کمپیوٹر کی تاریخ یا وقت غلط لگ رہا ہے';

  @override
  String get bridgesClockWrongFix => 'اسے فون کی سیٹنگز میں ٹھیک کریں۔';

  @override
  String get bridgesClockWrongFixDesk => 'اسے کمپیوٹر کی سیٹنگز میں ٹھیک کریں۔';

  @override
  String get torBootSplashTorIsBlockedHere => 'یہاں Tor بلاک ہے یا اس پر نظر رکھی جاتی ہے';

  @override
  String get torBootSplashStartThroughABridge => 'بریج کے ذریعے شروع کریں';

  @override
  String get torBootSplashNeverTriesTorPlainly => 'یہاں Kryfo کبھی Tor کو سیدھا نہیں آزماتا۔ یہ کام کرنے والا بریج ڈھونڈ لیتا ہے، یا اگلے مرحلے میں آپ خود چن سکتے ہیں۔';

  @override
  String get bridgesTryingAnotherWay => 'دوسرا طریقہ آزمایا جا رہا ہے…';

  @override
  String get bridgesFindingAWayIn => 'اندر جانے کا راستہ تلاش ہو رہا ہے…';

  @override
  String get bridgesGoesThroughAVolunteer => 'ایک رضاکار کے کمپیوٹر سے ہو کر جاتا ہے۔ روکنا مشکل، شروع ہونے میں سست۔';

  @override
  String get bridgesTorSeemsBlocked => 'اس نیٹ ورک پر Tor بلاک لگتا ہے';

  @override
  String get bridgesTorIsBlockedOnThis => 'اس نیٹ ورک پر Tor بلاک ہے';

  @override
  String bridgesKryfoCouldNotRead(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kryfo ان میں سے $countString لائنیں نہیں پڑھ سکا',
      one: 'Kryfo ان میں سے $countString لائن نہیں پڑھ سکا',
    );
    return '$_temp0';
  }

  @override
  String get bridgesTorNoBridge => 'Tor، بریج کے بغیر';

  @override
  String get bridgesKryfoFindsAWay => 'آپ جہاں ہیں وہاں کام کرنے والا طریقہ Kryfo خود ڈھونڈ لیتا ہے۔';

  @override
  String get bridgesTorVpnLine => 'Orbot جیسے Tor VPN کے اندر Kryfo بریج پر شروع ہوتا ہے۔';

  @override
  String get bridgesThisBridgeIsnTGetting => 'یہ بریج پار نہیں ہو رہا';

  @override
  String get bridgesBridgesTheTorProject => 'وہ بریجز جو Tor Project نے آپ کو پہلے دیے۔';

  @override
  String get bridgesConnectingDots => 'جڑ رہا ہے…';

  @override
  String get bridgesNotNow => 'ابھی نہیں';

  @override
  String get bridgesObfs4BridgesThatCome => 'Kryfo کے ساتھ آنے والے بریجز (obfs4)۔ آزمانے میں جلدی، اکثر بلاک۔';

  @override
  String get bridgesYourNetworkMayBe => 'آپ کا نیٹ ورک شاید محدود ہے';

  @override
  String get bridgesCheckingForMessages => 'پیغامات دیکھے جا رہے ہیں…';

  @override
  String get bridgesSavedLines => 'سیو کی گئی لائنیں';

  @override
  String get bridgesPasteTheLineTheyDesk => 'بریج لائن پیسٹ کریں۔ لائنیں Tor Project سے یا اپنے جاننے والوں سے لیں۔';

  @override
  String get bridgesPastedLower => 'پیسٹ کی گئی';

  @override
  String get bridgesAlmostThere => 'بس تھوڑا اور';

  @override
  String get bridgesUseThisBridge => 'یہ بریج استعمال کریں';

  @override
  String bridgesUseTheseBridges(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'یہ $countString بریجز استعمال کریں',
    );
    return '$_temp0';
  }

  @override
  String get transportBridgeMethod => 'طریقہ';

  @override
  String get bridgesPointAtTheBridge => 'بریج کے QR کوڈ کی طرف کریں';

  @override
  String get bridgesConnectingThroughYourBridge => 'آپ کے بریج کے ذریعے جڑ رہا ہے…';

  @override
  String get bridgesThisLineIsTooLong => 'یہ لائن Tor کے استعمال کے لیے بہت لمبی ہے۔';

  @override
  String get bridgesAutomaticFindsAWay => 'Tor بلاک ہو تو خودکار خود راستہ ڈھونڈ لیتا ہے۔ بریج تلاش کرنے کے لیے Kryfo آپ کی رضامندی سے Tor Project سے پوچھ سکتا ہے۔';

  @override
  String get bridgesFromTheTorProjectLower => 'Tor Project سے';

  @override
  String get bridgesBridgesGoDeadWithout => 'بریجز بغیر خبر کے کام کرنا بند کر سکتے ہیں۔ خودکار کوئی اور راستہ ڈھونڈ سکتا ہے۔';

  @override
  String get bridgesWhenTorIsBlockedAutomatic => 'Tor بلاک ہو تو خودکار Tor Project سے پوچھتا ہے کہ آپ کے ملک میں کیا کام کرتا ہے۔';

  @override
  String get bridgesPlainAdvice => 'Kryfo خود بریجز چنتا ہے۔ Snowflake اور WebTunnel زیادہ تر جگہوں پر کام کرتے ہیں۔ اگر ایک نہ جڑے تو دوسرا آزمائیں، Tor Project سے نجی بریج لیں، یا کسی دوست سے بریج لائن مانگیں۔';

  @override
  String get bridgesPrivateHint => 'خودبخود نہیں جڑ پا رہے؟ Tor Project سے نجی بریج لیں، پھر نیچے پیسٹ کریں۔';

  @override
  String get bridgesPrivateWebsite => 'ویب سائٹ';

  @override
  String get bridgesPrivateEmail => 'ای میل';

  @override
  String get bridgesPrivateEmailFrom => 'Gmail یا Riseup سے بھیجیں';

  @override
  String bridgesPrivateCopy(Object what) {
    return '$what کاپی کریں';
  }

  @override
  String bridgesPrivateCopied(Object what) {
    return '$what کاپی ہو گیا';
  }

  @override
  String bridgesPrivateOpen(Object what) {
    return '$what کھولیں';
  }

  @override
  String get bridgesWatchedTitle => 'میرے نیٹ ورک پر نظر رکھی جاتی ہے';

  @override
  String get bridgesWatchedLine => 'Kryfo کبھی بریج کے بغیر Tor نہیں آزماتا۔';

  @override
  String get bridgesWatchedFastCost => 'آپ کا نیٹ ورک دیکھ سکتا ہے کہ آپ Kryfo استعمال کرتے ہیں۔';

  @override
  String get bridgesWatchedDirectCost => 'آپ کا نیٹ ورک دیکھ سکتا ہے کہ آپ Tor استعمال کرتے ہیں۔';

  @override
  String get bridgesWatchedNowAuto => 'اب خودکار پر، اس لیے Tor ہمیشہ بریج پر شروع ہوتا ہے';

  @override
  String get bridgesAskTorProject => 'Tor Project سے پوچھیں';

  @override
  String get bridgesTooLongForTor => 'Tor کے لیے بہت لمبی';

  @override
  String bridgesMethodFrom(String method, String from) {
    return '$method، $from';
  }

  @override
  String get bridgesKryfoCanTUseThis => 'Kryfo یہ لائن استعمال نہیں کر سکتا';

  @override
  String get bridgesTryAutomatic => 'خودکار آزمائیں';

  @override
  String get bridgesNoInternet => 'انٹرنیٹ نہیں';

  @override
  String get bridgesConnection => 'کنکشن';

  @override
  String get bridgesGetABridge => 'بریج حاصل کریں';

  @override
  String get languageTitle => 'زبان';

  @override
  String get languageMatchPhone => 'فون کے مطابق';

  @override
  String get languageMatchPhoneDesk => 'سسٹم کے مطابق';

  @override
  String languageMatchPhoneValue(Object language) {
    return 'فون کے مطابق ($language)';
  }

  @override
  String languageMatchPhoneValueDesk(Object language) {
    return 'سسٹم کے مطابق ($language)';
  }

  @override
  String get languageRedrawLine => 'Kryfo نئی زبان میں دوبارہ بنے گا اور آپ کی چیٹس پر کھلے گا۔';

  @override
  String languageButton(Object language) {
    return 'زبان: $language';
  }

  @override
  String get androidServiceTitle => 'Kryfo آن ہے';

  @override
  String get androidServiceText => 'آپ کی انکرپٹڈ لائن کھلی رہتی ہے تاکہ پیغامات آئیں';

  @override
  String get androidChannelName => 'جڑے رہنا';

  @override
  String get androidChannelDescription => 'Kryfo کو جوڑے رکھتا ہے تاکہ بند ہونے پر بھی انکرپٹڈ پیغامات آئیں۔ اسے بند کرنے سے پیغامات آنا بند ہو جاتے ہیں۔';

  @override
  String get videoViewerPlay => 'چلائیں';

  @override
  String get videoViewerPause => 'روکیں';

  @override
  String get videoViewerPlayAgain => 'دوبارہ چلائیں';

  @override
  String get videoViewerCannotPlay => 'یہ فون یہ ویڈیو یہاں نہیں چلا سکتا۔';

  @override
  String get videoViewerCannotPlayDesk => 'یہ کمپیوٹر یہ ویڈیو یہاں نہیں چلا سکتا۔';

  @override
  String get videoViewerOpenElsewhere => 'کسی اور ایپ میں کھولیں';

  @override
  String get photoKnowsLookedFor => 'جو تلاش کیا';

  @override
  String get photoKnowsNotInIt => 'اس میں نہیں';

  @override
  String get languageNameEn => 'انگریزی';

  @override
  String get languageNameDe => 'جرمن';

  @override
  String get languageNameFr => 'فرانسیسی';

  @override
  String get languageNameEs => 'ہسپانوی';

  @override
  String get languageNamePt => 'پرتگالی (برازیل)';

  @override
  String get languageNameIt => 'اطالوی';

  @override
  String get languageNameRu => 'روسی';

  @override
  String get languageNameUk => 'یوکرینی';

  @override
  String get languageNameTr => 'ترکی';

  @override
  String get languageNameZh => 'چینی (آسان)';

  @override
  String get languageNameZhHant => 'چینی (روایتی)';

  @override
  String get languageNameVi => 'ویتنامی';

  @override
  String get languageNameId => 'انڈونیشیائی';

  @override
  String get languageNameFa => 'فارسی';

  @override
  String get languageNameAr => 'عربی';

  @override
  String get languageNameHi => 'ہندی';

  @override
  String get languageNamePl => 'پولش';

  @override
  String get languageNameJa => 'جاپانی';

  @override
  String get languageNameKo => 'کوریائی';

  @override
  String get languageNameBn => 'بنگالی';

  @override
  String get languageNameMy => 'برمی';

  @override
  String get languageNameUr => 'اردو';

  @override
  String get languageNameAm => 'امہری';

  @override
  String get languageLaterLine => 'آپ اسے سیٹنگز میں کسی بھی وقت بدل سکتے ہیں۔';

  @override
  String get plusAdd => 'چیٹ میں شامل کریں';

  @override
  String get plusPhotos => 'تصویریں اور ویڈیوز';

  @override
  String get plusFile => 'فائل';

  @override
  String get plusIntroduce => 'کسی کا تعارف کروائیں';

  @override
  String get plusSendFile => 'فائل بھیجیں';

  @override
  String get pollAttach => 'رائے شماری';

  @override
  String get pollNewTitle => 'نئی رائے شماری';

  @override
  String get pollQuestionHint => 'گروپ سے کچھ پوچھیں';

  @override
  String get pollOptionsLabel => 'اختیارات';

  @override
  String pollOptionHint(Object n) {
    return 'اختیار $n';
  }

  @override
  String get pollAddOption => 'اختیار شامل کریں';

  @override
  String get pollMaxLine => 'زیادہ سے زیادہ بارہ اختیارات۔';

  @override
  String get pollMultiple => 'کئی جوابات';

  @override
  String get pollMultipleLine => 'لوگ ایک سے زیادہ چن سکتے ہیں۔';

  @override
  String get pollSend => 'رائے شماری بھیجیں';

  @override
  String get pollKind => 'رائے شماری';

  @override
  String get pollKindMulti => 'رائے شماری · کئی جوابات';

  @override
  String get pollKindClosed => 'حتمی نتیجہ';

  @override
  String pollVotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ووٹ',
      one: '$count ووٹ',
      zero: 'ابھی کوئی ووٹ نہیں',
    );
    return '$_temp0';
  }

  @override
  String get pollVote => 'ووٹ دیں';

  @override
  String get pollTakeBack => 'میرا ووٹ واپس لیں';

  @override
  String get pollClose => 'رائے شماری بند کریں';

  @override
  String get pollCloseTitle => 'یہ رائے شماری بند کریں؟';

  @override
  String get pollCloseLine => 'سب حتمی نتیجہ دیکھیں گے، اور اس کے بعد کوئی ووٹ نہیں دے سکے گا۔';

  @override
  String get pollCloseYes => 'بند کریں';

  @override
  String pollPreview(Object question) {
    return 'رائے شماری: $question';
  }

  @override
  String get pollWhoVoted => 'کس نے ووٹ دیا';

  @override
  String get pollNobody => 'ابھی کوئی نہیں';

  @override
  String get pollYou => 'آپ';

  @override
  String pollOptionA11y(Object option, Object share) {
    return '$option، $share';
  }

  @override
  String get pollPickOne => 'ایک چنیں';

  @override
  String get pollPickSeveral => 'ایک یا زیادہ چنیں';

  @override
  String get searchHint => 'چیٹس اور پیغامات میں تلاش کریں';

  @override
  String get searchFilterAll => 'سب';

  @override
  String get searchFilterPhotos => 'تصویریں';

  @override
  String get searchFilterVideos => 'ویڈیوز';

  @override
  String get searchFilterFiles => 'فائلیں';

  @override
  String get searchFilterLinks => 'لنکس';

  @override
  String get searchChats => 'چیٹس';

  @override
  String get searchMessages => 'پیغامات';

  @override
  String get searchIntroTitle => 'اپنی چیٹس میں تلاش کریں';

  @override
  String get searchIntroLine => 'نام، الفاظ، تصویریں، فائلیں اور لنکس۔ تلاش اسی فون پر چلتی ہے اور کہیں کچھ نہیں بھیجتی۔';

  @override
  String get searchIntroLineDesk => 'نام، الفاظ، تصویریں، فائلیں اور لنکس۔ تلاش اسی کمپیوٹر پر چلتی ہے اور کہیں کچھ نہیں بھیجتی۔';

  @override
  String get searchNothing => 'کچھ نہیں ملا';

  @override
  String get searchNothingLine => 'کوئی اور لفظ یا کوئی اور فلٹر آزمائیں۔';

  @override
  String searchMatches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نتائج',
      one: '$count نتیجہ',
    );
    return '$_temp0';
  }

  @override
  String searchMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count اور',
      one: '$count اور',
    );
    return '$_temp0';
  }

  @override
  String searchFilling(Object share) {
    return 'پرانے پیغامات شامل ہو رہے ہیں · $share';
  }

  @override
  String get searchClear => 'صاف کریں';

  @override
  String get handleShowInSearch => 'مجھے سرچ میں دکھائیں';

  @override
  String handleShownAs(Object name) {
    return '$name کے طور پر دکھایا جاتا ہے';
  }

  @override
  String get handleNameInSearch => 'سرچ میں نام';

  @override
  String get handleNameInSearchLine => 'اختیاری۔ جب کوئی تلاش کرے تو یہ آپ کے یوزر نیم کے ساتھ دکھتا ہے۔ کوئی بھی یہ یوزر نیم تلاش کر کے آپ کو پیغام بھیج سکتا ہے۔';

  @override
  String get handleNameHint => 'آپ کا نام، یا خالی چھوڑ دیں';

  @override
  String get handleShowMe => 'مجھے دکھائیں';

  @override
  String get handleSearchOff => 'آپ سرچ سے باہر ہیں';

  @override
  String handleSearchOn(Object handle) {
    return 'آپ سرچ میں @$handle کے طور پر ہیں';
  }

  @override
  String get handleRegistryFailed => 'رجسٹری تک رسائی نہیں ہوئی۔\nایک منٹ بعد دوبارہ کوشش کریں۔';

  @override
  String get handleStillReaching => 'ابھی رجسٹری تک پہنچا جا رہا ہے۔\nTor کے ذریعے اس میں کچھ وقت لگ سکتا ہے۔';

  @override
  String get handleSearchNeedsTor => 'یوزر نیم کی تلاش کے لیے Tor چاہیے۔ تب تک QR یا لنک سے شامل کریں۔';

  @override
  String get handleNeedsTor => 'یوزر نیم Tor سے جاتے ہیں۔\nTor جڑتے ہی یہ کام کرتے ہیں۔';

  @override
  String get handleRegistryBusy => 'رجسٹری مصروف ہے۔\nایک منٹ بعد دوبارہ کوشش کریں۔';

  @override
  String get handleRefusedFull => 'رجسٹری نے انکار کیا: یہ ابھی بھری ہوئی ہے۔';

  @override
  String get handleRefusedOlder => 'رجسٹری نے انکار کیا: اس کے پاس پہلے سے نئی تبدیلی ہے۔\nگھڑی دیکھیں اور دوبارہ کوشش کریں۔';

  @override
  String get handleRefusedBadInvite => 'رجسٹری نے انکار کیا: یہ آپ کی دعوت نہیں پڑھ سکی۔';

  @override
  String get handleRefusedNotYourInvite => 'رجسٹری نے انکار کیا: دعوت آپ کی کلید کی نہیں۔';

  @override
  String get handleRefusedUpdate => 'رجسٹری نے انکار کیا: Kryfo کا یہ ورژن بہت پرانا ہے۔\nیوزر نیم استعمال کرنے کے لیے Kryfo اپ ڈیٹ کریں۔';

  @override
  String get handleRefused => 'رجسٹری نے انکار کیا۔';

  @override
  String get handleGetABridge => 'بریج حاصل کریں';

  @override
  String get handleCheckClock => 'فون کی تاریخ اور وقت دیکھیں، پھر دوبارہ کوشش کریں۔';

  @override
  String get handleCheckClockDesk => 'کمپیوٹر کی تاریخ اور وقت دیکھیں، پھر دوبارہ کوشش کریں۔';

  @override
  String get searchPeople => 'لوگ';

  @override
  String searchPeopleAsk(Object query) {
    return 'عوامی یوزر نیمز میں “$query” تلاش کریں';
  }

  @override
  String get searchPeopleLine => 'Tor کے ذریعے پوچھا جاتا ہے۔ رجسٹری اس کا کوئی ریکارڈ نہیں رکھتی۔';

  @override
  String get searchPeopleNone => 'کوئی عوامی یوزر نیم نہیں ملا';

  @override
  String get searchPeopleOffline => 'Tor ابھی تیار نہیں';

  @override
  String get searchPeopleBusy => 'ابھی بہت زیادہ تلاشیں ہو رہی ہیں۔ تھوڑی دیر میں دوبارہ کوشش کریں۔';

  @override
  String get searchPeopleUnreachable => 'رجسٹری تک رسائی نہیں ہوئی';

  @override
  String get peopleVerified => 'تصدیق شدہ یوزر نیم';

  @override
  String get peopleAdd => 'شامل کریں';

  @override
  String peopleFingerprint(Object fp) {
    return 'کلید کا فنگر پرنٹ · $fp';
  }

  @override
  String get peopleFingerprintLine => 'دیکھیں کہ یہ اس سے ملتا ہے جو انہیں اپنی ایپ میں نظر آتا ہے۔';

  @override
  String get peopleAdding => 'شامل ہو رہا ہے…';

  @override
  String handleNobodyHasClaimed(Object handle) {
    return '$handle کسی نے نہیں لیا';
  }

  @override
  String get handleThatHandleIsTaken => 'یہ یوزر نیم لیا جا چکا ہے';

  @override
  String get pinPickDifferent => 'کوئی اور PIN چنیں';

  @override
  String get lockFingerAfterPin => 'فنگر پرنٹ دوبارہ استعمال کرنے کے لیے ایک بار اپنا PIN لکھیں۔';

  @override
  String get lockFingerLockedOut => 'فنگر پرنٹ سے بہت زیادہ کوششیں۔ اپنا PIN استعمال کریں، یا فنگر پرنٹ دوبارہ استعمال کرنے کے لیے ایک بار فون کے اپنے اسکرین لاک سے فون ان لاک کریں۔';

  @override
  String get lockFingerRefused => 'آپ کے فون نے Kryfo کے لیے فنگر پرنٹ ان لاک نہیں رکھا، اس لیے یہ بند ہے۔ آپ کا PIN اب بھی کام کرتا ہے۔';

  @override
  String get lockFingerTryAgain => 'آپ کا فون اس وقت مصروف تھا۔ فنگر پرنٹ دوبارہ آزمائیں، یا اپنا PIN استعمال کریں۔';

  @override
  String get pinsFingerRefused => 'آپ کے فون نے Kryfo کے لیے فنگر پرنٹ ان لاک آن نہیں کیا۔ آپ کا PIN اب بھی کام کرتا ہے۔';

  @override
  String get pinsAdvanced => 'اضافی حفاظت';

  @override
  String get pinsAdvancedLine => 'اس وقت کے لیے جب کوئی آپ کو فون ان لاک کرنے پر مجبور کرے۔';

  @override
  String get pinsAdvancedLineDesk => 'اس وقت کے لیے جب کوئی آپ کو کمپیوٹر ان لاک کرنے پر مجبور کرے۔';

  @override
  String get pinsWipeLine => 'لاک اسکرین پر لکھنے سے یہ اس فون سے Kryfo مٹا دیتا ہے۔';

  @override
  String get pinsWipeLineDesk => 'لاک اسکرین پر لکھنے سے یہ اس کمپیوٹر سے Kryfo مٹا دیتا ہے۔';

  @override
  String get pinsDecoyPin => 'نقلی PIN';

  @override
  String get pinsDecoyLine => 'ایک خالی Kryfo کھولتا ہے، جیسے ابھی انسٹال ہوا ہو۔';

  @override
  String get pinsChangeDecoyPin => 'نقلی PIN بدلیں';

  @override
  String get pinsRemoveTheDecoyPin => 'نقلی PIN ہٹائیں؟';

  @override
  String get pinsTheDecoyGoes => 'یہ جو خالی Kryfo کھولتا ہے وہ بھی ساتھ ختم ہو جائے گا۔';

  @override
  String get pinsTurnOffWithDecoy => 'ہر PIN ختم ہو جائے گا، نقلی PIN اور اس کا Kryfo اور ان کے ساتھ سب چھپی چیٹس بھی۔ جس کے ہاتھ میں آپ کا فون ہو وہ آپ کی طرح Kryfo کھول لے گا۔';

  @override
  String get pinsTurnOffWithDecoyDesk => 'ہر PIN ختم ہو جائے گا، نقلی PIN اور اس کا Kryfo اور ان کے ساتھ سب چھپی چیٹس بھی۔ جو بھی آپ کے کمپیوٹر پر ہو وہ آپ کی طرح Kryfo کھول لے گا۔';

  @override
  String get pinsHowThisWorks => 'یہ کیسے کام کرتا ہے';

  @override
  String get flowEnterYourPin => 'اپنا PIN درج کریں';

  @override
  String get flowEnterYourPinLine => 'وہی جو Kryfo کھولتا ہے۔';

  @override
  String get flowWipeTitle => 'مٹانے والا PIN';

  @override
  String get flowWipe1 => 'لاک اسکرین پر اپنے PIN کی جگہ لکھنے سے یہ اس فون سے Kryfo مٹا کر اسے بند کر دیتا ہے۔ دیکھنے والے کو لگتا ہے کہ ایپ بس رک گئی۔';

  @override
  String get flowWipe1Desk => 'لاک اسکرین پر اپنے PIN کی جگہ لکھنے سے یہ اس کمپیوٹر سے Kryfo مٹا کر اسے بند کر دیتا ہے۔ دیکھنے والے کو لگتا ہے کہ ایپ بس رک گئی۔';

  @override
  String get flowWipe2 => 'یہ ہر چیٹ اور آپ کی پہچان ساتھ لے جاتا ہے، اور اگر نقلی ایپ ہو تو وہ بھی۔';

  @override
  String get flowWipeChoose => 'مٹانے والا PIN چنیں';

  @override
  String get flowWipeDone => 'مٹانے والا PIN بن گیا';

  @override
  String get flowWipeDoneLine => 'لاک اسکرین پر کچھ بھی نہیں دکھاتا کہ یہ موجود ہے۔';

  @override
  String get flowDecoyTitle => 'نقلی PIN';

  @override
  String get flowDecoy1 => 'ایک خالی Kryfo کھولتا ہے، جیسے ابھی انسٹال ہوا ہو۔';

  @override
  String get flowDecoyFinger => 'جب تک نقلی PIN بنا ہوا ہے، یہ ایپ صرف آپ کے PIN سے کھلتی ہے۔ اگر نقلی ایپ میں فنگر پرنٹ آن ہو تو فنگر پرنٹ نقلی ایپ کھولتا ہے، یہ ایپ کبھی نہیں۔';

  @override
  String get flowDecoyDigits => 'اپنے PIN جتنے ہی ہندسے استعمال کریں، کیونکہ دیکھنے والا نقطے گن سکتا ہے۔';

  @override
  String get flowDecoyShade => 'اطلاعات کی فہرست میں پہلے سے موجود اطلاعات دیکھی جا چکی ہیں۔ نقلی ایپ کھلی ہو تو کوئی نئی نہیں دکھتی۔';

  @override
  String get flowDecoyShadeDesk => 'اسکرین پر پہلے سے موجود اطلاعات دیکھی جا چکی ہیں۔ نقلی ایپ کھلی ہو تو کوئی نئی نہیں دکھتی۔';

  @override
  String get flowDecoyChoose => 'نقلی PIN چنیں';

  @override
  String get flowDecoyDone => 'نقلی PIN بن گیا';

  @override
  String get flowDecoyDoneLine => 'خالی Kryfo کھولنے کے لیے اسے لاک اسکرین پر لکھیں۔ اس سے نکلنے کے لیے کسی اور ایپ پر جائیں اور اپنا PIN درج کریں۔';

  @override
  String get flowLaw => 'کچھ ممالک میں فون ان لاک کرنے سے انکار کرنا یا حکام سے ڈیٹا چھپانا بذاتِ خود جرم ہے۔ جہاں سفر کریں وہاں کا قانون جان لیں۔';

  @override
  String get flowLawDesk => 'کچھ ممالک میں ڈیوائس ان لاک کرنے سے انکار کرنا یا حکام سے ڈیٹا چھپانا بذاتِ خود جرم ہے۔ جہاں سفر کریں وہاں کا قانون جان لیں۔';

  @override
  String get howWipe => 'لاک اسکرین پر لکھنے سے مٹانے والا PIN ہر چیٹ، آپ کی پہچان اور کوئی بھی نقلی ایپ مٹا دیتا ہے، پھر Kryfo بند کر دیتا ہے۔ یہ غلط کوششوں کے بعد پیڈ رکا ہونے پر بھی کام کرتا ہے۔';

  @override
  String get howDecoy => 'نقلی PIN ایک دوسرا، خالی Kryfo کھولتا ہے جس کے اپنے تین الفاظ ہیں۔ آپ کے اصل Kryfo کے پیغامات نیچے خاموشی سے آتے رہتے ہیں۔ نقلی ایپ سے نکلنے کے لیے کسی اور ایپ پر جائیں اور اپنا PIN درج کریں۔';

  @override
  String get flowNotSet => 'نہیں بن سکا۔ دوبارہ کوشش کریں۔';

  @override
  String get pinsHiddenChats => 'چھپی چیٹس';

  @override
  String get pinsHiddenLine => 'چنی ہوئی چیٹس تب تک نظر سے اوجھل رہتی ہیں جب تک آپ چھپی چیٹس کا PIN درج نہ کریں: نہ فہرست میں، نہ تلاش میں، نہ اطلاعات۔';

  @override
  String get pinsSetUp => 'سیٹ اپ کریں';

  @override
  String get pinsChangeHiddenPin => 'چھپی چیٹس کا PIN بدلیں';

  @override
  String get pinsHideMoreChats => 'مزید چیٹس چھپائیں';

  @override
  String get pinsRemoveHiddenChats => 'چھپی چیٹس ہٹائیں';

  @override
  String get pinsRemoveHiddenTitle => 'چھپی چیٹس ہٹائیں؟';

  @override
  String get pinsRemoveHiddenLine => 'وہ آپ کی چیٹ فہرست میں واپس آ جائیں گی، اور چھپی چیٹس کا PIN کچھ نہیں کھولے گا۔';

  @override
  String get pinsTurnOffHiddenFirst => 'چھپی چیٹس کے لیے ایپ لاک چاہیے۔ پہلے انہیں ہٹائیں، تو وہ آپ کی چیٹ فہرست میں واپس آ جائیں گی۔';

  @override
  String get flowVaultTitle => 'چھپی چیٹس';

  @override
  String get flowVault1 => 'چھپانے کے لیے چیٹس اور گروپ چنیں۔ آپ کا PIN ان کے بغیر Kryfo کھولتا ہے۔ چھپی چیٹس کا PIN سب کچھ کھولتا ہے، چھپی چیٹس سمیت۔';

  @override
  String get flowVault2 => 'نظر سے اوجھل رہتے ہوئے یہ کبھی اطلاع یا بیج نہیں دکھاتیں۔ ان کے پیغامات آتے رہتے ہیں اور سیل حالت میں آپ کے چھپی چیٹس PIN کا انتظار کرتے ہیں۔';

  @override
  String get flowVaultFinger => 'آپ کا فنگر پرنٹ چھپی چیٹس کے بغیر Kryfo کھولتا ہے۔';

  @override
  String get flowVaultDigits => 'اپنا PIN بھی چھ یا زیادہ ہندسوں کا رکھیں، کیونکہ دیکھنے والا نقطے گن سکتا ہے۔';

  @override
  String get flowVaultReplace => 'پہلے سے سیٹ ہے؟ اپنے چھپی چیٹس PIN سے Kryfo کھولیں اور کسی بھی چیٹ کے مینو میں چیٹ چھپائیں چنیں۔ یہ اس فون پر پہلے سے موجود چھپی چیٹس کی جگہ لے لیتا ہے۔';

  @override
  String get flowVaultReplaceDesk => 'پہلے سے سیٹ ہے؟ اپنے چھپی چیٹس PIN سے Kryfo کھولیں اور کسی بھی چیٹ کے مینو میں چیٹ چھپائیں چنیں۔ یہ اس کمپیوٹر پر پہلے سے موجود چھپی چیٹس کی جگہ لے لیتا ہے۔';

  @override
  String get flowVaultChoose => 'چھپی چیٹس کا PIN چنیں';

  @override
  String get flowVaultChooseLine => 'چھ یا زیادہ ہندسے۔';

  @override
  String get flowEnterHiddenPinLine => 'وہی جو آپ کی چھپی چیٹس کھولتا ہے۔';

  @override
  String get flowVaultForgetTitle => 'یہ PIN یاد رکھیں';

  @override
  String get flowVaultForget => 'اگر آپ یہ PIN بھول گئے تو آپ کی چھپی چیٹس ہمیشہ کے لیے ختم۔ کوئی انہیں واپس نہیں لا سکتا۔';

  @override
  String get flowVaultForgetOk => 'مجھے سمجھ آ گیا';

  @override
  String get flowVaultPickTitle => 'چھپانے کے لیے چیٹس چنیں';

  @override
  String get flowVaultPickLine => 'یہ ابھی آپ کی چیٹ فہرست سے ہٹ جائیں گی۔ آپ کا چھپی چیٹس PIN انہیں دوبارہ دکھاتا ہے۔';

  @override
  String flowVaultPickButton(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString چیٹس چھپائیں',
      one: '$countString چیٹ چھپائیں',
      zero: 'ابھی کچھ نہ چھپائیں',
    );
    return '$_temp0';
  }

  @override
  String get flowVaultPickEmpty => 'چھپانے کے لیے ابھی کوئی چیٹ نہیں۔';

  @override
  String get flowVaultBackupTitle => 'ابھی بیک اپ بنائیں؟';

  @override
  String get flowBackupFirst => 'پہلے بیک اپ بنائیں؟';

  @override
  String get flowVaultBackupLine => 'ابھی بنایا گیا بیک اپ آپ کی چھپی چیٹس بھی رکھتا ہے، اپنے الگ پاس فریز کے تحت۔ اگر آپ چھپی چیٹس کا PIN بھول جائیں تو ان تک واپس جانے کا یہی واحد راستہ ہے۔';

  @override
  String get flowVaultBackupNow => 'بیک اپ بنائیں';

  @override
  String get flowVaultNotNow => 'ابھی نہیں';

  @override
  String get flowVaultDone => 'چھپی چیٹس سیٹ ہو گئیں';

  @override
  String get flowVaultDoneLine => 'انہیں دیکھنے کے لیے لاک اسکرین پر اپنا چھپی چیٹس PIN لکھیں۔ کسی اور ایپ پر جائیں تو یہ پھر نظر سے اوجھل ہو جاتی ہیں۔ بعد میں کوئی اور چیٹ چھپانے کے لیے اسی PIN سے Kryfo کھولیں اور اس چیٹ کے مینو میں چیٹ چھپائیں چنیں۔';

  @override
  String get flowVaultChanged => 'چھپی چیٹس کا PIN بدل گیا';

  @override
  String get flowVaultChangedLine => 'آپ کی چھپی چیٹس نئے سے کھلتی ہیں۔ پرانا اب کچھ نہیں کھولتا۔';

  @override
  String get howVault => 'آپ کا چھپی چیٹس PIN آپ کی چھپی چیٹس کے ساتھ Kryfo کھولتا ہے، آپ کا PIN اور فنگر پرنٹ ان کے بغیر۔ مزید چیٹس چھپانے کے لیے اسی سے Kryfo کھولیں اور چیٹ چھپائیں چنیں۔ چھپی چیٹس دوبارہ سیٹ کرنے سے اس فون پر موجود چیٹس کی جگہ نئی آ جاتی ہیں۔ چھپی چیٹس کا PIN بھول جائیں تو یہ ہمیشہ کے لیے ختم۔';

  @override
  String get howVaultDesk => 'آپ کا چھپی چیٹس PIN آپ کی چھپی چیٹس کے ساتھ Kryfo کھولتا ہے، آپ کا PIN ان کے بغیر۔ مزید چیٹس چھپانے کے لیے اسی سے Kryfo کھولیں اور چیٹ چھپائیں چنیں۔ چھپی چیٹس دوبارہ سیٹ کرنے سے اس کمپیوٹر پر موجود چیٹس کی جگہ نئی آ جاتی ہیں۔ چھپی چیٹس کا PIN بھول جائیں تو یہ ہمیشہ کے لیے ختم۔';

  @override
  String get chatHide => 'چیٹ چھپائیں';

  @override
  String get groupHide => 'گروپ چھپائیں';

  @override
  String get chatHidden => 'چھپی ہوئی';

  @override
  String get chatHiddenToast => 'آپ کی چیٹ فہرست سے چھپا دیا';

  @override
  String get chatShowInList => 'چیٹ فہرست میں دکھائیں';

  @override
  String get stickerOpen => 'اسٹیکرز';

  @override
  String get stickerRecent => 'حالیہ';

  @override
  String stickerA11y(String emoji) {
    return 'اسٹیکر $emoji';
  }

  @override
  String get stickerRemoveRecent => 'حالیہ سے ہٹائیں';

  @override
  String get stickerCouldNotLoad => 'اسٹیکرز لوڈ نہیں ہو سکے';

  @override
  String get stickerLabel => 'اسٹیکر';

  @override
  String get timedMessageLabel => 'مٹنے والا پیغام';

  @override
  String get stickerNewer => 'Kryfo کے نئے ورژن سے';

  @override
  String get devLinkMismatch => 'یہ لنک کہتا ہے کہ یہ Marios ہیں، لیکن اس کی کلید نہیں ملتی۔ اسے شامل نہیں کیا گیا۔';

  @override
  String get devName => 'Marios';

  @override
  String get devRowTitle => 'Marios · Kryfo بنانے والے';

  @override
  String get devWelcome => 'سلام، میں Marios ہوں، Kryfo بناتا ہوں۔ مجھے کچھ بھی بتائیں: بگز، آئیڈیاز، سوالات۔ میں سب پڑھتا ہوں۔';

  @override
  String get devPinned => 'Kryfo میں نصب';

  @override
  String get devAnonymous => 'گمنام';

  @override
  String get devAboutLine => 'Marios کی کلید Kryfo میں نصب ہے۔ ان کا ہر پیغام اس سے جانچا جاتا ہے، اس لیے کوئی اور ان کے نام سے نہیں لکھ سکتا۔';

  @override
  String get devKeyLabel => 'ان کی کلید';

  @override
  String get devDeleteLine => 'ہر پیغام ختم ہو جائے گا، اور چیٹ واپس نہیں آئے گی۔';

  @override
  String get devDeleteLineAnon => 'ہر پیغام اور اس چیٹ کے لیے بنا نام ختم ہو جائے گا، اور چیٹ واپس نہیں آئے گی۔';

  @override
  String get devDeleteLineBack => 'ہر پیغام ختم ہو جائے گا، اور چیٹ واپس نہیں آئے گی۔ آپ نے جو بھیجا وہ Marios کے فون سے بھی واپس لے لیا جائے گا۔';

  @override
  String get devDeleteLineAnonBack => 'ہر پیغام اور اس چیٹ کے لیے بنا نام ختم ہو جائے گا، اور چیٹ واپس نہیں آئے گی۔ آپ نے جو بھیجا وہ Marios کے فون سے بھی واپس لے لیا جائے گا۔';

  @override
  String devDeleteNotTakenBack(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count پیغامات Marios کے فون سے واپس نہیں لیے جا سکے',
      one: '$count پیغام Marios کے فون سے واپس نہیں لیا جا سکا',
    );
    return '$_temp0';
  }

  @override
  String get devDeleteFailed => 'چیٹ ڈیلیٹ نہیں ہو سکی۔ دوبارہ کوشش کریں۔';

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
  String get settingsWriteToMarios => 'Marios کو لکھیں';

  @override
  String get settingsWriteToMariosHint => 'بگز، آئیڈیاز، سوالات';

  @override
  String get seenDevChat => 'Marios کے ساتھ چیٹ';

  @override
  String get seenDevChatCell => 'اگر آپ لکھیں';

  @override
  String get seenDevChatLine => 'جب تک آپ نہ لکھیں کچھ نہیں۔ پھر جو آپ بھیجیں، اور آپ کے تین الفاظ، اگر آپ گمنام طور پر نہ لکھیں۔';

  @override
  String get devWriteAnonymously => 'گمنام طور پر لکھیں';

  @override
  String get devUseMyWords => 'میرے تین الفاظ استعمال کریں';

  @override
  String get devWhoSeesWhat => 'یہ کیسے کام کرتا ہے';

  @override
  String get devWhoWords => 'آپ کے تین الفاظ کے ساتھ یہ کسی بھی اور چیٹ جیسی ہے: Marios جواب دے سکتے ہیں، اور آپ کا چہرہ اور حامی بیج آپ کے ساتھ رہتے ہیں۔';

  @override
  String get devWhoAnon => 'گمنام طور پر، Kryfo صرف اسی چیٹ کے لیے نیا نام اور کلیدیں بناتا ہے۔ وہ اسی فون پر رہتے ہیں اور کہیں اور کبھی استعمال نہیں ہوتے۔';

  @override
  String get devWhoAnonDesk => 'گمنام طور پر، Kryfo صرف اسی چیٹ کے لیے نیا نام اور کلیدیں بناتا ہے۔ وہ اسی کمپیوٹر پر رہتے ہیں اور کہیں اور کبھی استعمال نہیں ہوتے۔';

  @override
  String get devWhoNothingYet => 'جب تک آپ اپنا پہلا پیغام نہ بھیجیں آپ کے فون سے کچھ باہر نہیں جاتا۔';

  @override
  String get devWhoNothingYetDesk => 'جب تک آپ اپنا پہلا پیغام نہ بھیجیں آپ کے کمپیوٹر سے کچھ باہر نہیں جاتا۔';

  @override
  String get devWhoChoiceStays => 'آپ کا انتخاب اسی چیٹ کے ساتھ رہتا ہے۔';

  @override
  String get devUpdateToWrite => 'Marios کو پیغام بھیجنے کے لیے Kryfo اپ ڈیٹ کریں۔';

  @override
  String get devKeyCheckFailed => 'Marios کی کلید جانچی نہیں جا سکی۔ کچھ نہیں بھیجا گیا۔';

  @override
  String get devLockLine => 'Marios یہ پڑھیں گے۔ ان کے جواب کے بعد آپ مزید لکھ سکیں گے۔';

  @override
  String get devNewKey => 'Marios کی ایک نئی کلید ہے';

  @override
  String get devStartNewChat => 'نئی چیٹ شروع کریں';

  @override
  String get devKeyRetired => 'یہ کلید ریٹائر ہو گئی۔ یہاں مزید کچھ بھیجا یا وصول نہیں کیا جا سکتا۔';

  @override
  String get devNamelessLine => 'اس چیٹ کے لیے بنا نام اسی فون پر رہتا ہے جہاں یہ بنا تھا، اس لیے یہاں یہ صرف پڑھی جا سکتی ہے۔';

  @override
  String get devNamelessLineDesk => 'اس چیٹ کے لیے بنا نام اسی ڈیوائس پر رہتا ہے جہاں یہ بنا تھا، اس لیے یہاں یہ صرف پڑھی جا سکتی ہے۔';

  @override
  String get devStartNewLine => 'یہاں کا ہر پیغام ختم ہو جائے گا، اور ایک نئی چیٹ کھلے گی۔';

  @override
  String get devVoiceDisguised => 'اس چیٹ میں آپ کی آواز بدلی ہوئی ہے';

  @override
  String get devChatOptions => 'چیٹ کے اختیارات';

  @override
  String get requestsSomeoneNew => 'کوئی نیا';

  @override
  String get nameTakenTitle => 'یہ الفاظ کوئی اور استعمال کرتا ہے';

  @override
  String get nameTakenLine => 'یہاں کسی کو یہ الفاظ کسی درخواست، تعارف یا گروپ سے ملے، کسی اور کلید کے ساتھ، اور کسی نے ان کی جانچ نہیں کی۔ الفاظ کی نقل کی جا سکتی ہے۔ اگر یہ لنک اس شخص سے آیا ہے جسے آپ جانتے ہیں تو اسے استعمال کریں، پھر ان کے ساتھ حفاظتی نمبر ملائیں۔';

  @override
  String get nameTakenChatLine => 'ان الفاظ کے تحت آپ کی چیٹ کسی درخواست، تعارف یا گروپ سے آئی، کسی اور کلید کے ساتھ، اور کسی نے اس کی جانچ نہیں کی۔ الفاظ کی نقل کی جا سکتی ہے۔ اگر یہ لنک اس شخص سے آیا ہے جسے آپ جانتے ہیں تو اسے استعمال کریں: وہ چیٹ ڈیلیٹ ہو جائے گی، اور نئی میں آپ حفاظتی نمبر ملائیں گے۔ یقین نہیں کہ لنک کہاں سے آیا؟ جو ہے وہی رکھیں۔';

  @override
  String get nameTakenDeletedLine => 'آپ نے ان الفاظ کے تحت ایک چیٹ ڈیلیٹ کی تھی جو کسی اور کلید پر چلتی تھی۔ اگر یہ لنک اس شخص سے آیا ہے جسے آپ جانتے ہیں تو اسے استعمال کریں، پھر ان کے ساتھ حفاظتی نمبر ملائیں۔';

  @override
  String get nameTakenTombLine => 'آپ نے ان الفاظ کے تحت کسی کو اس فون سے ہٹایا تھا کیونکہ وہ وہ نہیں تھے جو انہوں نے کہا۔ اگر یہ لنک اس شخص سے آیا ہے جسے آپ جانتے ہیں تو اسے استعمال کریں، پھر ان کے ساتھ حفاظتی نمبر ملائیں۔';

  @override
  String get nameTakenTombLineDesk => 'آپ نے ان الفاظ کے تحت کسی کو اس کمپیوٹر سے ہٹایا تھا کیونکہ وہ وہ نہیں تھے جو انہوں نے کہا۔ اگر یہ لنک اس شخص سے آیا ہے جسے آپ جانتے ہیں تو اسے استعمال کریں، پھر ان کے ساتھ حفاظتی نمبر ملائیں۔';

  @override
  String get nameTakenUse => 'یہ لنک استعمال کریں';

  @override
  String get nameTakenKeep => 'جو ہے وہی رکھیں';

  @override
  String get appYourOwnInvite => 'یہ آپ کی اپنی دعوت ہے۔ جڑنے کے لیے اسے کسی اور کے ساتھ شیئر کریں۔';

  @override
  String appLinkNeedsUpdate(Object id) {
    return 'ایک دوسرے کو شامل کرنے سے پہلے $id کو Kryfo اپ ڈیٹ کرنا ہوگا۔';
  }

  @override
  String appLinkWordsTaken(Object id) {
    return 'یہاں پہلے سے کوئی $id کے نام سے ہے، کسی اور کلید کے ساتھ۔ کون کون ہے یہ جاننے کے لیے ان کے ساتھ حفاظتی نمبر ملائیں۔ کچھ شامل نہیں کیا گیا۔';
  }

  @override
  String appLinkWordsVerified(Object id) {
    return 'آپ نے $id کی کسی اور کلید کے ساتھ تصدیق کی تھی۔ کچھ شامل نہیں کیا گیا۔';
  }

  @override
  String appTheyAreBlocked(Object id) {
    return 'آپ نے $id کو بلاک کیا ہے۔ دوبارہ شامل کرنے کے لیے سیٹنگز میں بلاک شدہ کے تحت انہیں ان بلاک کریں۔';
  }

  @override
  String get notThemNumbersDiffer => 'نمبر مختلف ہیں';

  @override
  String get notThemLine => 'اگر نمبر واقعی مختلف ہیں تو شاید کوئی اور ان کا نام استعمال کر رہا ہے یا آپ کے بیچ میں بیٹھا ہے۔';

  @override
  String get notThemButton => 'یہ وہ نہیں ہیں';

  @override
  String get notThemSheetTitle => 'یہ رابطہ ہٹا کر اس کی کلید بلاک کریں؟';

  @override
  String get notThemSheetLine => 'چیٹ، اس کے پیغامات اور فائلیں اس فون سے ختم ہو جائیں گی۔ صرف آپ کا شامل کیا ہوا کوئی لنک یا کوڈ ہی ان کے تین الفاظ دوبارہ لے گا۔ جسے بھی شامل کریں اس کے ساتھ حفاظتی نمبر ملائیں۔';

  @override
  String get notThemSheetLineDesk => 'چیٹ، اس کے پیغامات اور فائلیں اس کمپیوٹر سے ختم ہو جائیں گی۔ صرف آپ کا شامل کیا ہوا کوئی لنک یا کوڈ ہی ان کے تین الفاظ دوبارہ لے گا۔ جسے بھی شامل کریں اس کے ساتھ حفاظتی نمبر ملائیں۔';

  @override
  String get notThemRemove => 'ہٹائیں اور بلاک کریں';

  @override
  String get notThemDone => 'ہٹا دیا، اور ان کی کلید بلاک ہے';

  @override
  String get groupAdminGoneLine => 'اس کے ایڈمن کو اس فون سے ہٹا دیا گیا۔ گروپ کی تبدیلیاں اب آپ تک نہیں پہنچتیں۔';

  @override
  String get groupAdminGoneLineDesk => 'اس کے ایڈمن کو اس کمپیوٹر سے ہٹا دیا گیا۔ گروپ کی تبدیلیاں اب آپ تک نہیں پہنچتیں۔';

  @override
  String get blockedKey => 'بلاک شدہ کلید';

  @override
  String get appKeyBlocked => 'آپ نے یہ کلید بلاک کی ہے۔ شامل کرنے کے لیے سیٹنگز میں بلاک شدہ کے تحت اسے ان بلاک کریں۔';

  @override
  String get devLinkGone => 'آپ نے Marios کے ساتھ چیٹ ڈیلیٹ کر دی۔ نئی شروع کرنے کے لیے سیٹنگز میں Marios کو لکھیں پر ٹیپ کریں۔';

  @override
  String lockTooManyTriesFor(Object left) {
    return 'بہت زیادہ کوششیں · $left';
  }

  @override
  String get gifBadge => 'GIF';

  @override
  String get gifPlay => 'GIF چلائیں';

  @override
  String get gifSentInside => 'آپ کے پیغام کے اندر بھیجا جاتا ہے';

  @override
  String get gifOptInTitle => 'GIF تلاش کریں، نجی طور پر';

  @override
  String get gifOptInLead => 'GIF تلاش کے لیے انٹرنیٹ چاہیے، اس لیے یہ تب تک بند رہتی ہے جب تک آپ نہ چاہیں۔';

  @override
  String get gifOptInOverTor => 'Tor کے ذریعے تلاش';

  @override
  String get gifOptInThroughKryfo => 'Kryfo کے ذریعے تلاش';

  @override
  String get gifOptInAsksForYou => 'Kryfo کا سرور آپ کی طرف سے GIF سروس سے پوچھتا ہے۔ سروس آپ کو کبھی نہیں دیکھتی، اور سرور یہ ریکارڈ نہیں رکھتا کہ آپ نے کیا تلاش کیا۔';

  @override
  String get gifOptInAsksForYouFast => 'Kryfo کا سرور آپ کی طرف سے GIF سروس سے پوچھتا ہے، اس لیے سروس آپ کو کبھی نہیں دیکھتی۔ تیز موڈ پر تلاش کے دوران ہمارا سرور آپ کا IP پتہ دیکھتا ہے، اور نہ اس کا اور نہ آپ کی تلاش کا کوئی ریکارڈ رکھتا ہے۔';

  @override
  String get gifOptInLikeAPhoto => 'GIF تصویر کی طرح انکرپٹڈ جاتا ہے۔ آپ کے دوست کا فون کچھ نہیں لاتا۔';

  @override
  String get gifOptInOffWhenever => 'جب چاہیں بند کریں';

  @override
  String get gifOptInWhereToTurnOff => 'سیٹنگز، پرائیویسی، GIF تلاش۔ آپ کے فون پر موجود GIF اس کے بغیر ہمیشہ کام کرتے ہیں۔';

  @override
  String get gifOptInWhereToTurnOffDesk => 'سیٹنگز، پرائیویسی، GIF تلاش۔ آپ کے کمپیوٹر پر موجود GIF اس کے بغیر ہمیشہ کام کرتے ہیں۔';

  @override
  String get gifTurnOn => 'GIF تلاش آن کریں';

  @override
  String get gifNotNow => 'ابھی نہیں';

  @override
  String gifAskOverTor(String brand) {
    return 'GIF تلاش Tor کے ذریعے Kryfo کے سرور سے ہو کر جاتی ہے۔ $brand آپ کو کبھی نہیں دیکھتا۔ آن کریں؟';
  }

  @override
  String gifAskThroughKryfo(String brand) {
    return 'GIF تلاش سیدھی Kryfo کے سرور پر جاتی ہے، جو تیز موڈ پر آپ کا IP پتہ دیکھتا ہے۔ $brand آپ کو کبھی نہیں دیکھتا۔ آن کریں؟';
  }

  @override
  String get gifAskTurnOn => 'آن کریں';

  @override
  String get gifSearchOff => 'GIF تلاش بند ہے';

  @override
  String get gifSavedOnPhone => 'آپ کے فون پر سیو GIF *اس فون پر* میں ہیں۔';

  @override
  String get gifSavedOnPhoneDesk => 'آپ کے کمپیوٹر پر سیو GIF *اس کمپیوٹر پر* میں ہیں۔';

  @override
  String get gifTab => 'GIF';

  @override
  String get gifPhoneTab => 'اس فون پر';

  @override
  String get gifPhoneTabDesk => 'اس کمپیوٹر پر';

  @override
  String get gifSearchHint => 'GIF تلاش کریں';

  @override
  String get gifClear => 'تلاش صاف کریں';

  @override
  String get gifServiceNeverSeesYou => 'GIF سروس آپ کو کبھی نہیں دیکھتی';

  @override
  String get gifTrending => 'مقبول';

  @override
  String get gifOffline => 'Tor ابھی جڑ رہا ہے۔ اس کے چلتے ہی GIF آ جائیں گے۔';

  @override
  String get gifBusy => 'ابھی بہت زیادہ تلاشیں ہو رہی ہیں۔ تھوڑی دیر میں دوبارہ کوشش کریں۔';

  @override
  String get gifUnreachable => 'Kryfo کی GIF سروس تک رسائی نہیں ہوئی۔';

  @override
  String get gifNothingFound => 'کوئی GIF نہیں ملا۔ دوسرے الفاظ آزمائیں۔';

  @override
  String get gifCouldNotLoadMore => 'مزید لوڈ نہیں ہو سکے';

  @override
  String get gifLoading => 'GIF لوڈ ہو رہے ہیں';

  @override
  String get gifCouldNotGet => 'وہ GIF نہیں مل سکا۔ دوبارہ کوشش کریں۔';

  @override
  String gifPoweredBy(String brand) {
    return 'Powered by $brand';
  }

  @override
  String gifNeverSeesYou(String brand) {
    return 'Kryfo کے ذریعے تلاش، $brand آپ کو کبھی نہیں دیکھتا۔';
  }

  @override
  String gifTileA11y(String number) {
    return 'GIF $number';
  }

  @override
  String get gifPhoneLine => 'اس فون پر سیو GIF۔ کچھ آن لائن نہیں جاتا۔';

  @override
  String get gifPhoneLineDesk => 'اس کمپیوٹر پر سیو GIF۔ کچھ آن لائن نہیں جاتا۔';

  @override
  String get gifPhoneChoose => 'GIF چنیں';

  @override
  String get settingsGifSearch => 'GIF تلاش';

  @override
  String get settingsGifSearchHint => 'جب تک آپ آن نہ کریں بند۔ Kryfo کا سرور آپ کی طرف سے تلاش کرتا ہے، اس لیے GIF سروس آپ کو کبھی نہیں دیکھتی۔';

  @override
  String get shareChooseChat => 'چیٹ چنیں';

  @override
  String get shareNoChats => 'ابھی کوئی چیٹ نہیں';

  @override
  String get shareNoOne => 'شیئر کرنے کے لیے کوئی نہیں';

  @override
  String get shareCheckPhoto => 'یہ تصویر جانچیں';

  @override
  String get shareCheckVideo => 'یہ ویڈیو جانچیں';

  @override
  String get shareSendCleanLine => 'پہلے اس کی چھپی تفصیلات ہٹائی جاتی ہیں';

  @override
  String get shareCheckLine => 'دیکھیں اس میں کیا ہے، اسی فون پر';

  @override
  String shareFileOverLimit(String max) {
    return 'فائلیں زیادہ سے زیادہ $max تک ہو سکتی ہیں۔ یہ اس سے بڑی ہے۔';
  }

  @override
  String get shareSendFile => 'یہ فائل بھیجیں؟';

  @override
  String shareSendFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'یہ $count فائلیں بھیجیں؟',
    );
    return '$_temp0';
  }

  @override
  String sharePhotoTooBig(String size, String max) {
    return 'یہ تصویر $size کی ہے۔ Kryfo $max تک کی تصویریں تیار کرتا ہے۔';
  }

  @override
  String sharePhotoOverLimit(String size, String max) {
    return 'چھوٹا کرنے کے بعد بھی یہ تصویر $size کی ہے۔ اس چیٹ میں فائلیں زیادہ سے زیادہ $max تک ہو سکتی ہیں۔';
  }

  @override
  String get valveStillConnecting => 'ابھی جڑ رہا ہے… کنکشن واپس آتے ہی آپ کے پیغامات چلے جائیں گے۔';

  @override
  String get valveCouldNotReconnect => 'Kryfo دوبارہ نہیں جڑ سکا۔ اسے دوبارہ شروع کرنے سے یہ ٹھیک ہو جاتا ہے اور آپ کے پیغامات رہتے ہیں۔';

  @override
  String get valveRestartKryfo => 'Kryfo دوبارہ شروع کریں';

  @override
  String get updateAvailable => 'اپ ڈیٹ دستیاب ہے';

  @override
  String updateReady(String version) {
    return 'Kryfo $version ڈاؤن لوڈ کے لیے تیار ہے';
  }

  @override
  String get settingsCheckForUpdates => 'اپ ڈیٹس دیکھیں';

  @override
  String get settingsCheckForUpdatesHint => 'دن میں ایک بار، Tor کے ذریعے۔ kryfo.app سے نیا ترین ورژن پوچھتا ہے اور آپ کے بارے میں کچھ نہیں بھیجتا۔';

  @override
  String get settingsCheckNow => 'ابھی چیک کریں';

  @override
  String get settingsCheckNowBusy => 'جانچ ہو رہی ہے…';

  @override
  String get updateOpenPage => 'ڈاؤن لوڈ صفحہ کھولیں';

  @override
  String get updateNewest => 'آپ کے پاس نیا ترین Kryfo ہے';

  @override
  String get updateCouldNotCheck => 'جانچ نہیں ہو سکی۔ بعد میں دوبارہ کوشش کریں۔';

  @override
  String get voiceDisguiseHere => 'یہاں میری آواز بدلیں';

  @override
  String get chatBlockScreenshots => 'اسکرین شاٹ روکیں';

  @override
  String get chatShotsWhenTheyUpdate => 'جب وہ فون پر تازہ ترین Kryfo استعمال کریں تب دستیاب';

  @override
  String get chatShotsWhenTheyUpdateDesk => 'Android کے Kryfo میں دستیاب';

  @override
  String get chatShotsBothPhones => 'Kryfo دونوں فونز پر اس چیٹ کے اسکرین شاٹ اور اسکرین ریکارڈنگ روکتا ہے، اور ایک دوسرے کے پیغامات کاپی، آگے بھیجنا یا سیو کرنا بھی۔';

  @override
  String get chatShotsBlocksBoth => 'دونوں فونز پر اسکرین شاٹ اور اسکرین ریکارڈنگ روکتا ہے، اور ایک دوسرے کے پیغامات کاپی، آگے بھیجنا یا سیو کرنا بھی۔';

  @override
  String get chatShotsBlockedHere => 'Kryfo اس چیٹ میں اسکرین شاٹ روکتا ہے';

  @override
  String get chatShotsMenuNote => 'اس چیٹ میں ان کے پیغامات کاپی، آگے بھیجنا اور سیو کرنا بند ہے';

  @override
  String get chatShotsKeptOpen => 'اس چیٹ میں ان کی فائلیں دوسری ایپس میں کھولنا بند ہے';

  @override
  String searchKeptMatches(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString نتائج · دیکھنے کے لیے چیٹ کھولیں',
      one: '$countString نتیجہ · دیکھنے کے لیے چیٹ کھولیں',
    );
    return '$_temp0';
  }

  @override
  String get savedKeptInChat => 'اسکرین شاٹ روکنے والی چیٹ سے سیو کیا گیا · دیکھنے کے لیے چیٹ کھولیں';

  @override
  String get roomShotsMenuNote => 'اس روم میں دوسروں کے پیغامات کاپی، آگے بھیجنا اور سیو کرنا بند ہے';

  @override
  String get roomShotsKeptOpen => 'اس روم میں دوسروں کی فائلیں دوسری ایپس میں کھولنا بند ہے';

  @override
  String get chatShotsYouTurnedOn => 'آپ نے اسکرین شاٹ روکنا آن کیا۔ ایک دوسرے کے پیغامات کاپی، آگے بھیجنا اور سیو کرنا بھی بند ہے۔';

  @override
  String get chatShotsYouTurnedOff => 'آپ نے اسکرین شاٹ روکنا بند کیا';

  @override
  String get chatNowPostQuantum => 'اس چیٹ کے پیغامات اب پوسٹ کوانٹم انکرپشن استعمال کرتے ہیں';

  @override
  String chatShotsTheyTurnedOn(String name) {
    return '$name نے اسکرین شاٹ روکنا آن کیا۔ ایک دوسرے کے پیغامات کاپی، آگے بھیجنا اور سیو کرنا بھی بند ہے۔';
  }

  @override
  String chatShotsTheyTurnedOff(String name) {
    return '$name نے اسکرین شاٹ روکنا بند کیا';
  }

  @override
  String get roomShotsBlocked => 'Kryfo اس روم کے ہر فون پر اس کے اسکرین شاٹ اور اسکرین ریکارڈنگ روکتا ہے، اور ایک دوسرے کے پیغامات کاپی، آگے بھیجنا یا سیو کرنا بھی۔';

  @override
  String get roomShotsBlockedDesk => 'اس روم میں ایک دوسرے کے پیغامات کاپی، آگے بھیجنا اور سیو کرنا بند ہے۔ Android کا Kryfo اس کے اسکرین شاٹ اور اسکرین ریکارڈنگ بھی روکتا ہے۔';

  @override
  String get roomShotsAlwaysOn => 'روم میں ہمیشہ آن، اس کے ہر فون پر';

  @override
  String get roomShotsAlwaysOnDesk => 'روم میں ہمیشہ آن، Android کے Kryfo میں';

  @override
  String get homeShotsPerChat => 'اسکرین شاٹ روکنا اب ہر چیٹ کے لیے الگ ہے۔';

  @override
  String get homeShotsTurnOnForAll => 'اپنی سب چیٹس کے لیے آن کریں؟';

  @override
  String get homeShotsTurnOn => 'سب کے لیے آن کریں';

  @override
  String get homeShotsLeaveOff => 'بند رہنے دیں';

  @override
  String get homeShotsTheySeeIt => 'Kryfo دوسرے فون پر بھی انہیں روکتا ہے، اور ایک دوسرے کے پیغامات کاپی، آگے بھیجنا اور سیو کرنا بند ہو جاتا ہے۔ انہیں نظر آئے گا کہ آپ نے یہ آن کیا۔';

  @override
  String homeShotsTurnedOn(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kryfo اب $countString چیٹس میں اسکرین شاٹ روکتا ہے',
      one: 'Kryfo اب $countString چیٹ میں اسکرین شاٹ روکتا ہے',
    );
    return '$_temp0';
  }

  @override
  String get voiceDisguisedHere => 'اس چیٹ میں آپ کی آواز بدلی ہوئی ہے';

  @override
  String get voiceSlideUpToLock => 'لاک کرنے کے لیے اوپر سلائیڈ کریں';

  @override
  String get voiceStopRecording => 'ریکارڈنگ روکیں';

  @override
  String get voiceDeleteNote => 'صوتی نوٹ ڈیلیٹ کریں';

  @override
  String get voiceDisguised => 'بدلی ہوئی';

  @override
  String get voiceYourVoice => 'آپ کی آواز';

  @override
  String get voiceDisguiseThisNote => 'اس نوٹ کی آواز بدلیں';

  @override
  String get voiceNotDisguised => 'اس نوٹ کی آواز نہیں بدلی جا سکی، اس لیے اسے بھیجا نہیں گیا';

  @override
  String get voiceNoRoom => 'اس فون پر کافی خالی جگہ نہیں۔ کچھ جگہ خالی کریں اور دوبارہ کوشش کریں۔';

  @override
  String get voiceNoRoomDesk => 'اس کمپیوٹر پر کافی خالی جگہ نہیں۔ کچھ جگہ خالی کریں اور دوبارہ کوشش کریں۔';

  @override
  String get voiceNoRoomNotSent => 'اس نوٹ کی آواز بدلنے کے لیے کافی خالی جگہ نہیں تھی، اس لیے اسے بھیجا نہیں گیا';

  @override
  String get voiceDisguising => 'آواز بدلی جا رہی ہے';

  @override
  String get voiceLockedNotSent => 'آپ کا صوتی نوٹ جانے سے پہلے Kryfo لاک ہو گیا، اس لیے اسے بھیجا نہیں گیا';

  @override
  String get voiceNotSent => 'آپ کا صوتی نوٹ نہیں بھیجا گیا';

  @override
  String get settingsDisguiseByDefault => 'شروع سے میری آواز بدلیں';

  @override
  String get settingsDisguiseByDefaultHint => 'ہر چیٹ اپنے مینو سے اسے بدل سکتی ہے';

  @override
  String get fileInstallerLine => 'یہ ایپ انسٹالر ہے۔ صرف ان لوگوں کی ایپس انسٹال کریں جن پر آپ کو بھروسہ ہو۔';

  @override
  String get fileAppInstaller => 'ایپ انسٹالر';

  @override
  String get fileSaveToDevice => 'ڈیوائس پر سیو کریں';

  @override
  String get fileOpenHint => 'کسی اور ایپ میں کھلتی ہے';

  @override
  String get fileSaved => 'سیو ہو گئی';

  @override
  String fileSavedIn(String place) {
    return '$place میں سیو ہو گئی';
  }

  @override
  String get fileSavedUnchecked => 'سیو ہو گئی، لیکن Kryfo کاپی کو جانچ نہیں سکا';

  @override
  String get fileNotSaved => 'فائل سیو نہیں ہو سکی';

  @override
  String get fileNotSavedNoSpace => 'سیو نہیں ہوئی: وہاں کافی جگہ نہیں';

  @override
  String fileTooBig(String size, String max) {
    return 'یہ فائل $size کی ہے۔ فائلیں زیادہ سے زیادہ $max تک ہو سکتی ہیں۔';
  }

  @override
  String get fileGoesAsItIs => 'یہ فائل بالکل جیسی ہے ویسی جاتی ہے۔ Kryfo تصویریں، ویڈیوز، PDF، Office اور OpenDocument فائلیں، اور آڈیو صاف کرتا ہے۔';

  @override
  String get fileSomeGoAsTheyAre => 'تصویریں، ویڈیوز، دستاویزات اور آڈیو صاف کی جاتی ہیں۔ دوسری فائلیں جیسی ہیں ویسی جاتی ہیں۔';

  @override
  String get voiceStoppedAtLimit => 'صوتی نوٹ 30 منٹ پر رک جاتے ہیں۔ اسے سنیں، پھر بھیجیں۔';

  @override
  String get gettingMessagesHelperBody => 'اس کا سرور آپ کا IP پتہ اور پیغامات آنے کا وقت دیکھتا ہے۔\nکبھی یہ نہیں کہ ان میں کیا لکھا ہے۔ فوری اور ہلکا۔';

  @override
  String get gettingMessagesHelperUseOnion => 'نجی پر جائیں';

  @override
  String get gettingMessagesHelperSetUp => 'سیٹ اپ کریں';

  @override
  String get gettingMessagesHelperNote => 'اس میں نقلی جگانے ملائے جاتے ہیں، جس سے مددگار کے سرور کے لیے یہ بتانا مشکل ہو جاتا ہے کہ اصل پیغامات کب آتے ہیں۔ اگر مددگار سرور آپ کا اپنا ہو تو وہ ہمارے ریلے کو اپنا پتہ بتاتا ہے۔ چھپی چیٹس، پہلے چند کے بعد کے رومز، اور کبھی کبھار کوئی عام رابطہ، تقریباً ہر پانچ میں سے ایک مہینے، اس جانچ کا انتظار کرتے ہیں جو Kryfo اب بھی ہر 15 منٹ میں کرتا ہے۔';

  @override
  String get gettingMessagesHelperOnionOnly => 'نجی چاہیے';

  @override
  String get gettingMessagesHelperChecking => 'جانچ ہو رہی ہے…';

  @override
  String get gettingMessagesHelperRelayNotYet => 'ہمارا ریلے ابھی یہ نہیں دیتا';

  @override
  String get helperSheetNeedTitle => 'آپ کو مددگار ایپ چاہیے';

  @override
  String get helperSheetNeedLine => 'مددگار ایپ آپ کی سب ایپس کے لیے ایک ہلکا کنکشن رکھتی ہے اور کچھ آنے پر Kryfo کو جگاتی ہے۔ کوئی بھی UnifiedPush مددگار کام کرتا ہے، ntfy ایک اچھی شروعات ہے۔';

  @override
  String get helperSheetGetNtfy => 'ntfy حاصل کریں';

  @override
  String get helperSheetOtherApps => 'دوسری مددگار ایپس';

  @override
  String get helperSheetPickTitle => 'مددگار ایپ چنیں';

  @override
  String get helperSheetPickLine => 'Kryfo اس سے صرف ایپ جگانے کا کہتا ہے۔ آپ کے پیغامات کبھی اس سے نہیں گزرتے۔';

  @override
  String helperSheetSetUp(Object name) {
    return '$name سیٹ ہو گئی';
  }

  @override
  String helperSheetNoAnswer(Object name) {
    return '$name نے جواب نہیں دیا۔ دوبارہ کوشش کریں۔';
  }

  @override
  String get homeHelperGoneTitle => 'آپ کی مددگار ایپ نہیں رہی';

  @override
  String get homeHelperGoneLine => 'جب تک آپ کوئی اور طریقہ نہ چنیں Kryfo ہر 15 منٹ میں جانچ کرے گا۔';

  @override
  String get homeHelperGoneChoose => 'کوئی اور طریقہ چنیں';

  @override
  String get homeHelperRelayTitle => 'ریلے نے Kryfo کو جگانا بند کر دیا';

  @override
  String get gettingMessagesHelperRefused => 'ہمارا ریلے اس وقت اس فون کی کچھ رجسٹریشنز نہیں لے رہا۔ وہ چیٹس ہر 15 منٹ کی جانچ کے ساتھ آتی ہیں، اور Kryfo کوشش جاری رکھتا ہے۔ کوئی اور مددگار ایپ یا سرور چننے سے بھی مدد مل سکتی ہے۔';

  @override
  String albumLabel(Object count) {
    return 'البم، $count آئٹمز';
  }

  @override
  String albumCounter(Object at, Object total) {
    return '$total میں سے $at';
  }

  @override
  String albumMore(Object count) {
    return '$count اور';
  }

  @override
  String get albumOnItsWay => 'راستے میں';

  @override
  String get albumQuoted => 'البم';

  @override
  String get albumUnsendTitle => 'یہ البم واپس لیں؟';

  @override
  String get mediaSendAddMore => 'مزید شامل کریں';

  @override
  String get mediaSendRemove => 'ہٹائیں';

  @override
  String get mediaSendProtect => 'اسکرین شاٹ سے بچائیں';

  @override
  String get mediaSendProtectedOn => 'بچایا ہوا · اسکرین شاٹ بند ہیں';

  @override
  String mediaSendUpTo(Object count) {
    return 'ایک وقت میں زیادہ سے زیادہ $count';
  }

  @override
  String get mediaSendVideo => 'ویڈیو بھیجیں';

  @override
  String get requestSenderMediaLater => 'آپ دونوں کی حفاظت کے لیے، تصویریں اور فائلیں ان کے آپ کو قبول کرنے کے بعد کھلتی ہیں۔';

  @override
  String get requestReceiverMediaLater => 'آپ کی حفاظت کے لیے، تصویریں اور فائلیں آپ کے انہیں قبول کرنے کے بعد کھلتی ہیں۔';

  @override
  String get groupEndedYou => 'آپ نے یہ گروپ ختم کیا';

  @override
  String groupEndedBy(Object name) {
    return '$name نے یہ گروپ ختم کیا';
  }

  @override
  String get groupEndedBar => 'یہ گروپ ختم ہو چکا ہے';

  @override
  String get groupInfoEndGroup => 'گروپ ختم کریں';

  @override
  String get groupInfoEndThisGroup => 'یہ گروپ سب کے لیے ختم کریں؟';

  @override
  String get groupInfoEndGroupLine => 'یہ سب کے لیے ڈیلیٹ ہو جاتا ہے: اس کے پیغامات اور میڈیا ہر اپ ڈیٹ شدہ رکن کے فون سے ہٹا دیے جاتے ہیں۔';

  @override
  String get groupInfoEndGroupLineDesk => 'یہ سب کے لیے ڈیلیٹ ہو جاتا ہے: اس کے پیغامات اور میڈیا ہر اپ ڈیٹ شدہ رکن کی ڈیوائس سے ہٹا دیے جاتے ہیں۔';

  @override
  String get groupInfoDeleteGroup => 'گروپ ڈیلیٹ کریں';

  @override
  String get groupInfoDeleteThisGroup => 'یہ گروپ ڈیلیٹ کریں؟';

  @override
  String get groupInfoDeleteGroupLine => 'ختم شدہ گروپ آپ کی چیٹ فہرست سے ہٹ جائے گا۔';

  @override
  String get groupEndedOldNotice => 'میں نے یہ گروپ ختم کر دیا ہے، اس لیے اب کوئی اس میں نہیں بھیج سکتا۔ اسے ختم شدہ دیکھنے کے لیے Kryfo اپ ڈیٹ کریں۔';

  @override
  String get groupInfoEndGroupDetail => 'Kryfo اسے ہر اس رکن کے فون سے ہٹاتا ہے جس کے پاس اپ ڈیٹ ہے۔';

  @override
  String get groupInfoEndGroupDetailDesk => 'Kryfo اسے ہر اس رکن کی ڈیوائس سے ہٹاتا ہے جس کے پاس اپ ڈیٹ ہے۔';

  @override
  String get translateAction => 'ترجمہ کریں';

  @override
  String get translateShowOriginal => 'اصل دکھائیں';

  @override
  String translateBarTo(Object language) {
    return '$language میں ترجمہ کریں';
  }

  @override
  String get translateBarMore => 'ترجمے کے اختیارات';

  @override
  String translateBarNever(Object language) {
    return '$language کے لیے کبھی پیشکش نہ کریں';
  }

  @override
  String get translateBarHide => 'اس چیٹ میں چھپائیں';

  @override
  String get translateWorking => 'ترجمہ ہو رہا ہے…';

  @override
  String get translateFailed => 'ترجمہ نہیں ہو سکا';

  @override
  String translateNotAvailable(String language) {
    return '$language کے لیے ترجمہ ابھی دستیاب نہیں';
  }

  @override
  String translateFrom(Object language) {
    return '$language سے ترجمہ شدہ';
  }

  @override
  String get translateViaEnglish => 'انگریزی کے ذریعے ترجمہ شدہ';

  @override
  String get translateLangZh => 'چینی';

  @override
  String translatePackTitle(Object language) {
    return 'اس فون پر $language کا ترجمہ کریں';
  }

  @override
  String translatePackTitleDesk(Object language) {
    return 'اس کمپیوٹر پر $language کا ترجمہ کریں';
  }

  @override
  String translatePackLine(Object language, Object size) {
    return 'پیغامات کا ترجمہ اسی فون پر ہوتا ہے اور وہ کبھی باہر نہیں جاتے۔ اس کے لیے $language کا زبان پیک چاہیے، تقریباً $size، Tor کے ذریعے ایک بار ڈاؤن لوڈ۔';
  }

  @override
  String translatePackLineDesk(Object language, Object size) {
    return 'پیغامات کا ترجمہ اسی کمپیوٹر پر ہوتا ہے اور وہ کبھی باہر نہیں جاتے۔ اس کے لیے $language کا زبان پیک چاہیے، تقریباً $size، Tor کے ذریعے ایک بار ڈاؤن لوڈ۔';
  }

  @override
  String translatePackLineFast(Object language, Object size) {
    return 'پیغامات کا ترجمہ اسی فون پر ہوتا ہے اور وہ کبھی باہر نہیں جاتے۔ اس کے لیے $language کا زبان پیک چاہیے، تقریباً $size، ہمارے سرور سے ایک بار ڈاؤن لوڈ۔';
  }

  @override
  String translatePackLineFastDesk(Object language, Object size) {
    return 'پیغامات کا ترجمہ اسی کمپیوٹر پر ہوتا ہے اور وہ کبھی باہر نہیں جاتے۔ اس کے لیے $language کا زبان پیک چاہیے، تقریباً $size، ہمارے سرور سے ایک بار ڈاؤن لوڈ۔';
  }

  @override
  String get translatePackNoLib => 'اس فون پر ترجمہ کام نہیں کرتا۔';

  @override
  String get translatePackNoLibDesk => 'اس کمپیوٹر پر ترجمہ کام نہیں کرتا۔';

  @override
  String translateDownload(Object size) {
    return 'ڈاؤن لوڈ · تقریباً $size';
  }

  @override
  String get translateDownloadAnyway => 'پھر بھی ابھی ڈاؤن لوڈ کریں';

  @override
  String get translateResume => 'ڈاؤن لوڈ جاری رکھیں';

  @override
  String translateProgress(Object done, Object total) {
    return '$total میں سے $done';
  }

  @override
  String get translateFinishing => 'فائلیں جانچی جا رہی ہیں…';

  @override
  String translateInstalled(Object size) {
    return 'اس فون پر · $size';
  }

  @override
  String translateInstalledDesk(Object size) {
    return 'اس کمپیوٹر پر · $size';
  }

  @override
  String get translateNeedsWifi => 'صرف Wi-Fi آن ہے، اور یہ فون Wi-Fi پر نہیں۔';

  @override
  String get translateNeedsWifiDesk => 'صرف Wi-Fi آن ہے، اور یہ کمپیوٹر Wi-Fi پر نہیں۔';

  @override
  String get translateFailNoTor => 'Tor ابھی جڑا نہیں۔ جڑنے کے بعد دوبارہ کوشش کریں۔';

  @override
  String get translateFailNetwork => 'ڈاؤن لوڈ رک گیا۔ دوبارہ کوشش کریں، یہ وہیں سے شروع ہوگا جہاں رکا تھا۔';

  @override
  String get translateFailBadFile => 'ایک فائل Kryfo کی توقع کے مطابق نہیں تھی، اس لیے اسے ہٹا دیا گیا۔ دوبارہ کوشش کریں۔';

  @override
  String get translateFailNoEngine => 'اس فون پر زبان پیک ڈاؤن لوڈ نہیں ہو سکتے۔';

  @override
  String get translateFailNoEngineDesk => 'اس کمپیوٹر پر زبان پیک ڈاؤن لوڈ نہیں ہو سکتے۔';

  @override
  String translatePaused(Object size) {
    return 'رکا ہوا · اب تک $size';
  }

  @override
  String get translateSettingsTitle => 'ترجمہ';

  @override
  String get translateSettingsRow => 'پیغامات کا ترجمہ کریں';

  @override
  String get translateSettingsHint => 'اسی فون پر، کبھی کسی سرور پر نہیں';

  @override
  String get translateSettingsHintDesk => 'اسی کمپیوٹر پر، کبھی کسی سرور پر نہیں';

  @override
  String get translatePacksSection => 'زبان پیک';

  @override
  String translateNotDownloaded(Object size) {
    return 'ڈاؤن لوڈ نہیں ہوا · تقریباً $size';
  }

  @override
  String get translateDownloading => 'Tor کے ذریعے ڈاؤن لوڈ ہو رہا ہے';

  @override
  String get translateDownloadingFast => 'ڈاؤن لوڈ ہو رہا ہے...';

  @override
  String get translateLanguagesSection => 'زبانیں';

  @override
  String get translateMyLanguages => 'جو زبانیں مجھے پڑھنی آتی ہیں';

  @override
  String get translateMyLanguagesHint => 'ان میں پیغامات کے ترجمے کی پیشکش نہیں ہوتی۔';

  @override
  String get translateInto => 'ترجمہ اس میں';

  @override
  String get translateAppLanguage => 'ایپ کی زبان';

  @override
  String get translateBehaviourSection => 'ڈاؤن لوڈز اور چیٹس';

  @override
  String get translateAutoDefault => 'چیٹس کا خودکار ترجمہ';

  @override
  String get translateAutoDefaultHint => 'ان چیٹس کے لیے جو آپ نے خود سیٹ نہیں کیں۔ ہر چیٹ اسے آن یا آف کر سکتی ہے۔';

  @override
  String get translateWifiOnly => 'پیک صرف Wi-Fi پر ڈاؤن لوڈ کریں';

  @override
  String get translatePrivacyTitle => 'کیا نجی رہتا ہے';

  @override
  String get translatePrivacyNote => 'ترجمہ اسی فون پر ہوتا ہے۔ کوئی پیغام کبھی ترجمے کے لیے کہیں نہیں بھیجا جاتا۔ پیک ڈاؤن لوڈ کرنے سے ہوسٹ کو پتہ چلتا ہے کہ کون سا پیک ہے۔ یہ Tor کے ذریعے آتا ہے، اس لیے ہوسٹ کو پتہ نہیں چلتا کہ کس نے مانگا۔';

  @override
  String get translatePrivacyNoteDesk => 'ترجمہ اسی کمپیوٹر پر ہوتا ہے۔ کوئی پیغام کبھی ترجمے کے لیے کہیں نہیں بھیجا جاتا۔ پیک ڈاؤن لوڈ کرنے سے ہوسٹ کو پتہ چلتا ہے کہ کون سا پیک ہے۔ یہ Tor کے ذریعے آتا ہے، اس لیے ہوسٹ کو پتہ نہیں چلتا کہ کس نے مانگا۔';

  @override
  String get translatePrivacyNoteFast => 'ترجمہ اسی فون پر ہوتا ہے۔ کوئی پیغام کبھی ترجمے کے لیے کہیں نہیں بھیجا جاتا۔ پیک ڈاؤن لوڈ کرنے سے ہوسٹ کو پتہ چلتا ہے کہ کون سا پیک ہے۔ تیز موڈ پر یہ سیدھا ہمارے سرور سے آتا ہے۔ ہم دیکھتے ہیں کہ کون سا پیک ہے، اور کوئی ریکارڈ نہیں رکھتے۔';

  @override
  String get translatePrivacyNoteFastDesk => 'ترجمہ اسی کمپیوٹر پر ہوتا ہے۔ کوئی پیغام کبھی ترجمے کے لیے کہیں نہیں بھیجا جاتا۔ پیک ڈاؤن لوڈ کرنے سے ہوسٹ کو پتہ چلتا ہے کہ کون سا پیک ہے۔ تیز موڈ پر یہ سیدھا ہمارے سرور سے آتا ہے۔ ہم دیکھتے ہیں کہ کون سا پیک ہے، اور کوئی ریکارڈ نہیں رکھتے۔';

  @override
  String get translateAutoInChat => 'خودکار ترجمہ';

  @override
  String get translateAutoInChatHint => 'دوسری زبانوں کے پیغامات ترجمہ ہو کر دکھتے ہیں۔ اصل بس ایک ٹیپ دور ہے۔';

  @override
  String get translateAlwaysChat => 'اس چیٹ کا ہمیشہ ترجمہ کریں';

  @override
  String translateNeverDone(Object language) {
    return '$language کے پیغامات جیسے ہیں ویسے رہیں گے';
  }

  @override
  String get translateUndo => 'واپس کریں';

  @override
  String get translateNeverSection => 'کبھی پیشکش نہیں';

  @override
  String get translateOfferAllAgain => 'سب کی دوبارہ پیشکش کریں';

  @override
  String get translateOfferAgain => 'دوبارہ پیشکش کریں';

  @override
  String get translateOnHint => 'دوسری زبانوں کے پیغامات کے نیچے پیشکش ہوتی ہے';

  @override
  String get translatePrivacyKept => 'ترجمے اپنی چیٹ کے ساتھ رکھے جاتے ہیں، اس فون پر انکرپٹڈ، اور اسی کے ساتھ ڈیلیٹ ہوتے ہیں۔';

  @override
  String get translatePrivacyKeptDesk => 'ترجمے اپنی چیٹ کے ساتھ رکھے جاتے ہیں، اس کمپیوٹر پر انکرپٹڈ، اور اسی کے ساتھ ڈیلیٹ ہوتے ہیں۔';

  @override
  String get translateOffDeletes => 'اسے بند کرنے سے سیو کیے گئے ترجمے ڈیلیٹ ہو جاتے ہیں۔';

  @override
  String get bridgesNoneUntilOnion => 'Onion آن ہونے تک کوئی نہیں';

  @override
  String get bridgesRelayThisNetworkSees => 'جہاں Tor بلاک ہو وہاں تیز موڈ پہنچ جاتا ہے، لیکن یہ نیٹ ورک دیکھ سکتا ہے کہ آپ Kryfo سے جڑتے ہیں۔';

  @override
  String get settingsLicences => 'لائسنس';

  @override
  String get settingsLicencesValue => 'Kryfo کس پر بنا ہے';

  @override
  String get licencesKryfoLine => 'Kryfo آزاد سافٹ ویئر ہے، GNU General Public License ورژن 3 یا بعد کے تحت۔ کوئی بھی اس کا کوڈ پڑھ، بدل اور شیئر کر سکتا ہے۔';

  @override
  String get licencesSourceCode => 'سورس کوڈ';

  @override
  String get licencesSignalTitle => 'Signal پروٹوکول';

  @override
  String licencesSignalLine(String version) {
    return 'Kryfo میں Signal کی بنائی libsignal $version شامل ہے، GNU Affero General Public License ورژن 3 کے تحت۔ اس کا سورس کوڈ github.com/signalapp/libsignal پر اور ہر Kryfo ریلیز کے ساتھ موجود ہے۔';
  }

  @override
  String get licencesAgplText => 'GNU AGPL 3.0، مکمل متن';

  @override
  String get licencesSignalSource => 'libsignal سورس کوڈ';

  @override
  String get licencesParts => 'اوپن سورس حصے';

  @override
  String get licencesInSignal => 'Signal لائبریری میں';

  @override
  String get licencesInApp => 'ایپ میں';

  @override
  String licencesPartCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString حصے',
      one: '$countString حصہ',
    );
    return '$_temp0';
  }

  @override
  String get licencesGplText => 'GNU GPL 3.0، مکمل متن';

  @override
  String get licencesInEngine => 'نیٹ ورک انجن میں';

  @override
  String get licencesLoadFailed => 'لوڈ نہیں ہو سکا';

  @override
  String get licencesInVoice => 'آواز سے متن میں';

  @override
  String get licencesInTranslation => 'پیغام کے ترجمے میں';

  @override
  String get settingsCopyLinkHint => 'لنک کاپی کریں';

  @override
  String get motionNoRelayYet => 'ابھی کوئی ریلے نہیں';

  @override
  String get motionTheRouteIsUp => 'راستہ بن گیا';

  @override
  String get motionMessagesGoOnceARelay => 'اس راستے سے کوئی ریلے جواب دیتے ہی پیغامات چلے جائیں گے۔';

  @override
  String get motionOffline => 'آف لائن';

  @override
  String get motionNoNetwork => 'نیٹ ورک نہیں';

  @override
  String get motionTorPicksUpAgain => 'نیٹ ورک کے بغیر کچھ نہیں جاتا۔ نیٹ ورک واپس آنے پر Tor پھر چل پڑتا ہے۔';

  @override
  String deliveryModeStateLast(String state, Object last) {
    return '$state · $last';
  }

  @override
  String homeWaitingState(int count, String state) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count منتظر · $state',
    );
    return '$_temp0';
  }

  @override
  String get settingsIconAndNotifications => 'آئیکن اور اطلاعات';

  @override
  String iconSettingsValue(String icon) {
    return '$icon، سادہ اطلاعات';
  }

  @override
  String get iconSectionTitle => 'ایپ آئیکن';

  @override
  String get iconHint => 'آپ کی ہوم اسکرین اور ایپ فہرست Kryfo کی جگہ یہ آئیکن اور نام دکھاتی ہیں۔';

  @override
  String get iconHintKryfo => 'اپنی ہوم اسکرین اور ایپ فہرست کے لیے ایک عام سا آئیکن اور نام چنیں۔';

  @override
  String get iconWhatChanges => 'اس سے کیا بدلتا ہے';

  @override
  String iconConfirmTitle(String name) {
    return 'آئیکن بدل کر $name کریں؟';
  }

  @override
  String iconConfirmLine(String name) {
    return 'Kryfo بند ہو کر دوبارہ کھلے گا۔ اگر آئیکن ہوم اسکرین سے ہٹ جائے تو اپنی ایپس میں $name تلاش کر کے دوبارہ رکھیں۔';
  }

  @override
  String get iconConfirmButton => 'آئیکن بدلیں';

  @override
  String get iconNoPinLine => 'جو بھی اس پر ٹیپ کرے وہ Kryfo دیکھے گا۔ ایپ PIN بنائیں تاکہ اس کی جگہ PIN پیڈ دکھے۔';

  @override
  String get iconSetPin => 'PIN بنائیں';

  @override
  String iconChanged(String name) {
    return 'آئیکن بدل کر $name ہو گیا';
  }

  @override
  String iconPreviewLabel(String name) {
    return 'آپ کی ہوم اسکرین $name دکھائے گی';
  }

  @override
  String iconButtonLabel(String name) {
    return '$name، ایپ آئیکن';
  }

  @override
  String get notifShowAll => 'نام اور پیغام';

  @override
  String get notifShowNew => 'صرف “نیا پیغام”';

  @override
  String get notifShowPlain => 'سادہ';

  @override
  String get notifPlainHint => 'نہ نام، نہ پیغام، نہ Kryfo کے رنگ۔ ایک غیر جانبدار آئیکن اور ایک لائن۔';

  @override
  String get notifPlainLine => 'کچھ نیا';

  @override
  String get notifPlainChannel => 'الرٹس';

  @override
  String get notifHeaderLimit => 'ہر اطلاع کے اوپر اب بھی Kryfo لکھا ہوتا ہے۔ Android کسی ایپ کو یہ بدلنے نہیں دیتا۔';

  @override
  String get gettingMessagesWhatShows => 'اطلاعات کیا دکھاتی ہیں';

  @override
  String get iconSheetChangesTitle => 'کیا بدلتا ہے';

  @override
  String get iconSheetChanges => 'آپ کی ہوم اسکرین اور ایپ فہرست، شیئر مینو اور ایپ سوئچر میں آئیکن اور نام۔ سادہ کے ساتھ، اطلاعات جو دکھاتی ہیں وہ بھی۔';

  @override
  String get iconSheetStaysTitle => 'کیا Kryfo ہی رہتا ہے';

  @override
  String get iconSheetStays => 'ہر اطلاع کی اوپری لائن، آپ کے فون کی سیٹنگز اور بیٹری کے صفحات، ایپ اسٹور، اور جب کوئی کھولے تو خود Kryfo۔';

  @override
  String get iconSheetGlance => 'ہوم اسکرین پر سرسری نظر میں یہ کام کرتا ہے۔ جو آپ کے فون کی سیٹنگز کھنگالے اس سے یہ Kryfo نہیں چھپاتا۔';

  @override
  String get iconSheetPrivateSpace => 'آپ کے فون میں ایپس چھپانے کا اپنا طریقہ ہو سکتا ہے: نجی اسپیس، اس کی سیٹنگز میں۔';

  @override
  String get iconSheetSecureFolder => 'آپ کے فون میں ایپس چھپانے کا اپنا طریقہ ہو سکتا ہے: Secure Folder، اس کی سیٹنگز میں۔';

  @override
  String get iconSheetXiaomi => 'آپ کے فون میں ایپس چھپانے کا اپنا طریقہ ہو سکتا ہے: چھپی ایپس، اس کی سیٹنگز میں۔';

  @override
  String get androidIconNotes => 'نوٹس';

  @override
  String get androidIconWeather => 'موسم';

  @override
  String get androidIconTasks => 'کام';

  @override
  String get androidIconNews => 'خبریں';

  @override
  String get androidServiceTitlePlain => 'فعال';

  @override
  String get lockStateUnlockPlain => 'ان لاک';

  @override
  String get iconSheetSaves => 'سادہ آئیکن آن ہونے پر نئی تصویریں، ویڈیوز اور فائلیں عام ناموں سے آپ کے فون کے معمول کے فولڈرز میں سیو ہوتی ہیں۔ پہلے سیو کی گئی چیزیں وہیں رہتی ہیں جہاں ہیں۔';

  @override
  String get deliveryModeGooglePush => 'Google پُش';

  @override
  String get deliveryModeGoogle => 'Google';

  @override
  String get notificationsLead => 'نئے پیغامات اس فون تک کیسے پہنچتے ہیں، کیسی آواز دیتے ہیں اور کیا دکھاتے ہیں۔ آپ جب چاہیں اسے بدل سکتے ہیں۔';

  @override
  String get notificationsLeadDesk => 'نئے پیغامات اس کمپیوٹر تک کیسے پہنچتے ہیں، کیسی آواز دیتے ہیں اور کیا دکھاتے ہیں۔ آپ جب چاہیں اسے بدل سکتے ہیں۔';

  @override
  String get notificationsHowTheyReachYou => 'پیغامات آپ تک کیسے پہنچتے ہیں';

  @override
  String get notificationsRecommended => 'تجویز کردہ';

  @override
  String get notificationsGoogleBody => 'Google دیکھتا ہے کہ آپ کا فون کب جاگتا ہے۔\nکبھی یہ نہیں کہ کس نے لکھا یا کیا کہا۔\nفوری اور بیٹری پر ہلکا۔';

  @override
  String get notificationsGoogleOnFast => 'تیز موڈ پر آپ کا فون جگاتے وقت ہمارے سرورز آپ کا IP دیکھتے ہیں، لیکن ہم اسے کبھی نہیں رکھتے۔';

  @override
  String get notificationsGoogleStarting => 'آن ہو رہا ہے…';

  @override
  String get notificationsGoogleNoStart => 'Google پُش شروع نہیں ہو سکا۔ کنکشن دیکھیں اور دوبارہ کوشش کریں۔';

  @override
  String get notificationsGoogleNote => 'اس میں نقلی جگانے ملائے جاتے ہیں، جس سے Google کے لیے یہ بتانا مشکل ہو جاتا ہے کہ اصل پیغامات کب آتے ہیں۔ ہمارا ریلے صرف ایسے پتے رکھتا ہے جنہیں وہ آپس میں جوڑ نہیں سکتا۔ پُش سروس ہمارے دوسرے سرور پر چلتی ہے۔ دونوں سرورز مل کر انہیں جوڑ سکتے تھے، اور Google کی مدد سے آپ کے Google اکاؤنٹ سے بھی۔ ایک کو ضبط کرنا کافی نہیں، لیکن دونوں ہم چلاتے ہیں، اس لیے ہم یہ کر سکتے تھے۔ اگر یہ آپ کے لیے اہم ہے تو کوئی اور طریقہ چنیں۔ چھپی چیٹس، پہلے چند کے بعد کے رومز، اور کبھی کبھار کوئی عام رابطہ، تقریباً ہر پانچ میں سے ایک مہینے، اس جانچ کا انتظار کرتے ہیں جو Kryfo اب بھی ہر 15 منٹ میں کرتا ہے۔';

  @override
  String get notificationsGoogleRefused => 'ہمارا ریلے اس وقت اس فون کی کچھ رجسٹریشنز نہیں لے رہا۔ وہ چیٹس ہر 15 منٹ کی جانچ کے ساتھ آتی ہیں، اور Kryfo کوشش جاری رکھتا ہے۔';

  @override
  String get notificationsSoundAndVibration => 'آواز اور وائبریشن';

  @override
  String get notificationsSoundHint => 'Android کی اپنی سیٹنگز میں سیٹ کریں';

  @override
  String get notificationsEachShows => 'ہر اطلاع کیا دکھاتی ہے';

  @override
  String get notificationsBatteryTips => 'بیٹری کے مشورے';

  @override
  String get notificationsBatteryAllowed => 'اجازت ہے';

  @override
  String get notificationsBatteryNotYet => 'اجازت نہیں';

  @override
  String get notificationsMakerSwitch => 'آپ کے فون بنانے والے کا سوئچ';

  @override
  String get onboardingHowYourMessages => 'آپ کے پیغامات کیسے *سفر* کرتے ہیں۔';

  @override
  String get onboardingRouteLead => 'آپ اسے سیٹنگز میں کسی بھی وقت بدل سکتے ہیں۔';

  @override
  String get onboardingRoutePrivateCost => 'Tor کے ذریعے۔ ایک پیغام میں چند سیکنڈ لگتے ہیں۔';

  @override
  String get onboardingRoutePrivateGain => 'کسی کو آپ کا IP پتہ معلوم نہیں ہوتا، ہمارے سرورز کو بھی نہیں۔';

  @override
  String get onboardingRouteFastCost => 'جڑے رہنے کے دوران ہمارے سرورز آپ کا IP پتہ دیکھتے ہیں۔\nآپ کا نیٹ ورک دیکھ سکتا ہے کہ آپ Kryfo استعمال کرتے ہیں۔';

  @override
  String get onboardingRouteFastGain => 'Tor کو چھوڑ دیتا ہے: زیادہ تیز اور بیٹری پر ہلکا۔';

  @override
  String get onboardingRouteBlockedLead => 'Kryfo Tor پر رہتا ہے، ضرورت ہو تو بریج کے ذریعے۔\nضرورت ہو تو تیز موڈ سیٹنگز میں ہے۔';

  @override
  String get onboardingRouteBlockedGain => 'رکاوٹوں سے بچنے کا راستہ خود ڈھونڈ لیتا ہے۔';

  @override
  String get onboardingDeliveryHeadline => 'پیغامات کب *آتے* ہیں۔';

  @override
  String get onboardingDeliveryLead => 'آپ اسے اطلاعات میں کسی بھی وقت بدل سکتے ہیں۔';

  @override
  String get homeGoogleTitle => 'Google پُش آ گیا';

  @override
  String get homeGoogleLine => 'فوری اور بیٹری پر ہلکا۔ Google دیکھ سکتا ہے کہ آپ کا فون کب جگایا گیا، کبھی یہ نہیں کہ کس نے لکھا یا کیا کہا۔';

  @override
  String get homeGoogleUse => 'استعمال کریں';

  @override
  String get homeGoogleOn => 'Google پُش آن ہے';

  @override
  String get homeGoogleGoneTitle => 'Google پُش دستیاب نہیں';

  @override
  String get appNotificationsLink => 'اطلاعات →';

  @override
  String devGooglePushes(int got, int low) {
    return 'Google پُش $got · کم کیے گئے $low';
  }

  @override
  String get passFieldLabel => 'پاس فریز';

  @override
  String get padUseLetters => 'حروف استعمال کریں';

  @override
  String get padUseDigits => 'ہندسے استعمال کریں';

  @override
  String get passWeak => 'کمزور';

  @override
  String get passFair => 'ٹھیک';

  @override
  String get passStrong => 'مضبوط';

  @override
  String passStrengthIs(Object level) {
    return 'مضبوطی: $level';
  }

  @override
  String get lockKeyBusy => 'فون کی سیکیورٹی چپ مصروف ہے۔ تھوڑی دیر میں دوبارہ کوشش کریں۔';

  @override
  String get lockKeyLocked => 'ایک بار فون کے اپنے PIN سے فون ان لاک کریں، پھر دوبارہ کوشش کریں۔';

  @override
  String get lockKeyWaiting => 'ابھی فون کی سیکیورٹی چپ سے جانچ ہو رہی ہے';

  @override
  String get lockKeyLost => 'اس فون سے وہ کلید کھو گئی جو آپ کے PIN جانچتی ہے، اس لیے کچھ PIN شاید نہ کھولیں۔ Kryfo ری سیٹ کر کے بیک اپ بحال کیا جا سکتا ہے۔';

  @override
  String get lockKeyReset => 'Kryfo ری سیٹ کریں';

  @override
  String get lockKeyResetTitle => 'Kryfo ری سیٹ کریں؟';

  @override
  String get lockKeyResetLine => 'اس فون پر Kryfo میں سب کچھ ڈیلیٹ ہو جائے گا اور Kryfo بند ہو جائے گا۔ پھر آپ بیک اپ بحال کر سکتے ہیں۔ چھپی چیٹس صرف اس بیک اپ سے واپس آتی ہیں جو ان کے کھلے ہونے کے دوران بنایا گیا ہو۔';

  @override
  String get lockKeyResetSureTitle => 'اسے واپس نہیں کیا جا سکتا';

  @override
  String get lockKeyResetSureLine => 'اس فون پر Kryfo کی سب چیٹس، کلیدیں اور سیٹنگز ابھی ختم ہو جائیں گی۔';

  @override
  String get lockKeyResetSure => 'سب کچھ ڈیلیٹ کریں';

  @override
  String get flowVaultPassLine => 'کم از کم 12 حروف۔ فون کا کی بورڈ دیکھتا ہے کہ آپ کیا لکھتے ہیں، اس لیے ایسا کی بورڈ استعمال کریں جو الفاظ نہ سیکھے اور نہ سنک کرے۔';

  @override
  String get flowVaultPassLineDesk => 'کم از کم 12 حروف۔ ایسا چنیں جو آپ کہیں اور استعمال نہ کرتے ہوں۔';

  @override
  String get flowVaultPassAgain => 'وہی پاس فریز دوبارہ';

  @override
  String get cardTitle => 'سیکیورٹی اپ ڈیٹ مکمل کریں';

  @override
  String get cardLine => 'اگر آپ دوسرے PIN استعمال کرتے ہیں تو انہیں یہاں ایک بار لکھیں۔';

  @override
  String get cardType => 'PIN لکھیں';

  @override
  String get cardAnswer => 'ہو گیا۔ ایک اور لکھیں، یا مکمل ہونے پر ہو گیا پر ٹیپ کریں۔';

  @override
  String get keyLine => 'آپ کے PIN صرف اسی فون پر کام کرتے ہیں۔ اگر کبھی فون سے انہیں جانچنے والی کلید کھو جائے تو آپ کو Kryfo ری سیٹ کر کے بیک اپ بحال کرنا ہوگا۔ چھپی چیٹس صرف اس بیک اپ سے واپس آتی ہیں جو ان کے کھلے ہونے کے دوران بنایا گیا ہو۔';

  @override
  String get keyLineUnlocked => 'آپ کے PIN صرف اسی فون پر کام کرتے ہیں، اور صرف جب یہ ان لاک ہو۔ اگر کبھی فون سے انہیں جانچنے والی کلید کھو جائے تو آپ کو Kryfo ری سیٹ کر کے بیک اپ بحال کرنا ہوگا۔ چھپی چیٹس صرف اس بیک اپ سے واپس آتی ہیں جو ان کے کھلے ہونے کے دوران بنایا گیا ہو۔';

  @override
  String get keyLineScreenLock => 'اپنے فون پر اسکرین لاک لگائیں تاکہ فون لاک ہونے پر یہ حفاظت قائم رہے۔';

  @override
  String get fileServerTryLater => 'فائل سرور فی الحال بھرا ہوا ہے۔ تھوڑی دیر بعد دوبارہ کوشش کریں۔';

  @override
  String fileTooBigUntilUpdate(String size, String max) {
    return 'یہ فائل $size کی ہے۔ جب تک اس چیٹ میں سب Kryfo اپ ڈیٹ نہ کریں یہ زیادہ سے زیادہ $max تک کی فائلیں لیتی ہے۔';
  }

  @override
  String fileOverUntilUpdate(String max) {
    return 'جب تک اس چیٹ میں سب Kryfo اپ ڈیٹ نہ کریں یہ زیادہ سے زیادہ $max تک کی فائلیں لیتی ہے۔ یہ اس سے بڑی ہے۔';
  }

  @override
  String get fileDayLimit => 'آپ نے آج بہت سی بڑی فائلیں بھیجی ہیں۔ کل دوبارہ کوشش کریں۔';

  @override
  String get groupShotsBlocksAll => 'اس گروپ کے ہر فون پر اسکرین شاٹ اور اسکرین ریکارڈنگ روکتا ہے، اور ایک دوسرے کے پیغامات کاپی، آگے بھیجنا یا سیو کرنا بھی۔';

  @override
  String get groupShotsBlocksAllDesk => 'یہاں ایک دوسرے کے پیغامات کاپی، آگے بھیجنا اور سیو کرنا بند کرتا ہے۔ Android کا Kryfo اسکرین شاٹ اور اسکرین ریکارڈنگ بھی روکتا ہے۔';

  @override
  String get groupShotsStartsWhenAll => 'جب تک یہاں سب اپنی ڈیوائس پر اسکرین شاٹ نہ روک سکیں انتظار';

  @override
  String get groupShotsOnForAll => 'یہاں سب کے لیے آن';

  @override
  String get groupShotsOnForAllDesk => 'Android کے Kryfo میں آن';

  @override
  String get groupShotsOffAdminOnly => 'بند۔ اسے صرف ایڈمن بدل سکتا ہے';

  @override
  String get groupShotsWaitAdminOnly => 'جب تک یہاں سب اپنی ڈیوائس پر اسکرین شاٹ نہ روک سکیں انتظار۔ اسے صرف ایڈمن بدل سکتا ہے';

  @override
  String get groupShotsOnAdminOnly => 'یہاں سب کے لیے آن۔ اسے صرف ایڈمن بدل سکتا ہے';

  @override
  String get groupShotsOnAdminOnlyDesk => 'Android کے Kryfo میں آن۔ اسے صرف ایڈمن بدل سکتا ہے';

  @override
  String groupShotsWaitingFor(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString لوگوں کا انتظار',
      one: '$countString شخص کا انتظار',
    );
    return '$_temp0';
  }

  @override
  String get groupShotsWaitingTitle => 'ابھی شامل نہیں';

  @override
  String get groupShotsWaitingHint => 'جب ان لوگوں کی ڈیوائسز اسکرین شاٹ روک سکیں گی تو اسکرین شاٹ روکنا سب پر لاگو ہوگا۔ گروپ سے ہٹانے کے لیے کسی پر ٹیپ کریں۔';

  @override
  String get groupShotsNeedsUpdate => 'ان کی ڈیوائس پر ابھی اسکرین شاٹ نہیں روک سکتا، یا تب سے آن لائن نہیں ہوئے';

  @override
  String get groupShotsBlockedByYou => 'آپ نے بلاک کیا';

  @override
  String get groupShotsYouTurnedOnWait => 'آپ نے اسکرین شاٹ روکنا آن کیا۔ جب یہاں سب اپنی ڈیوائس پر اسکرین شاٹ روک سکیں گے تو یہ سب پر لاگو ہوگا۔';

  @override
  String groupShotsTheyTurnedOnWait(String name) {
    return '$name نے اسکرین شاٹ روکنا آن کیا۔ جب یہاں سب اپنی ڈیوائس پر اسکرین شاٹ روک سکیں گے تو یہ سب پر لاگو ہوگا۔';
  }

  @override
  String get groupShotsStarted => 'یہاں سب کے لیے اسکرین شاٹ روکنا آن ہے۔ ایک دوسرے کے پیغامات کاپی، آگے بھیجنا اور سیو کرنا بھی بند ہے۔';

  @override
  String get groupShotsStartedDesk => 'Android کے Kryfo میں اسکرین شاٹ روکنا آن ہے۔ ایک دوسرے کے پیغامات کاپی، آگے بھیجنا اور سیو کرنا بھی بند ہے۔';

  @override
  String get groupShotsPaused => 'یہاں کوئی ابھی اپنی ڈیوائس پر اسکرین شاٹ نہیں روک سکتا۔ جب وہ روک سکیں گے تو یہ پھر سب پر لاگو ہوگا۔';

  @override
  String get groupShotsCantYet => 'ابھی اسکرین شاٹ نہیں روک سکتا';

  @override
  String get groupShotsAddTitle => 'پھر بھی شامل کریں؟';

  @override
  String get groupShotsAddPauses => 'جب تک وہ اپنی ڈیوائس پر اسکرین شاٹ نہ روک سکیں، اسکرین شاٹ روکنا یہاں سب پر لاگو نہیں ہوگا۔';

  @override
  String get groupShotsLeaveStays => 'اسکرین شاٹ روکنا جیسا ہے ویسا رہے گا۔';

  @override
  String get groupShotsBlockedHere => 'Kryfo اس گروپ میں اسکرین شاٹ روکتا ہے';

  @override
  String get groupShotsBlockedHereDesk => 'اس گروپ میں کاپی، آگے بھیجنا اور سیو کرنا بند ہے';

  @override
  String get groupShotsMenuNote => 'اس گروپ میں دوسروں کے پیغامات کاپی، آگے بھیجنا اور سیو کرنا بند ہے';

  @override
  String get groupShotsKeptOpen => 'اس گروپ میں دوسروں کی فائلیں دوسری ایپس میں کھولنا بند ہے';

  @override
  String get groupShotsOldNotice => 'میں نے اس گروپ میں اسکرین شاٹ روکنا آن کیا ہے۔ آپ کا Kryfo ابھی یہ نہیں کر سکتا، اس لیے براہِ کرم اپ ڈیٹ کریں۔';

  @override
  String get captureShotTaken => 'اسکرین شاٹ لیا گیا۔ کسی اور کو نہیں بتایا گیا۔';

  @override
  String get captureRecording => 'یہ اسکرین ریکارڈ ہو رہی ہے۔ کسی اور کو نہیں بتایا گیا۔';

  @override
  String get settingsDevices => 'ڈیوائسز';

  @override
  String get devicesLinkedDevices => 'منسلک ڈیوائسز';

  @override
  String get devicesThisPhoneOnly => 'صرف یہ فون';

  @override
  String get devicesThisPhoneOnlyDesk => 'صرف یہ کمپیوٹر';

  @override
  String get devicesNameSeparator => '، ';

  @override
  String get devicesThisPhone => 'یہ فون';

  @override
  String get devicesThisPhoneDesk => 'یہ کمپیوٹر';

  @override
  String get devicesOnlyThisPhone => 'صرف یہ فون ڈیوائسز منسلک کر سکتا ہے یا ہٹا سکتا ہے';

  @override
  String get devicesOnlyThisPhoneDesk => 'صرف یہ کمپیوٹر ڈیوائسز منسلک کر سکتا ہے یا ہٹا سکتا ہے';

  @override
  String devicesLinkedOn(Object date) {
    return 'منسلک $date';
  }

  @override
  String get devicesUsedToday => 'آج استعمال ہوا';

  @override
  String get devicesUsedThisWeek => 'اس ہفتے استعمال ہوا';

  @override
  String get devicesUsedThisMonth => 'اس مہینے استعمال ہوا';

  @override
  String get devicesNotUsedYet => 'ابھی استعمال نہیں ہوا';

  @override
  String get devicesUnlinksToday => 'نہ کھولا تو آج الگ ہو جائے گا';

  @override
  String get devicesUnlinksTomorrow => 'نہ کھولا تو کل الگ ہو جائے گا';

  @override
  String devicesUnlinksSoon(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String daysString = daysNumberFormat.format(days);

    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'نہ کھولا تو $daysString دن میں الگ ہو جائے گا',
    );
    return '$_temp0';
  }

  @override
  String get devicesEmptyTitle => 'آپ کے کمپیوٹر پر Kryfo';

  @override
  String get devicesEmptyLine => 'وہاں اپنے پیغامات پڑھنے اور بھیجنے کے لیے ایک کمپیوٹر منسلک کریں۔';

  @override
  String get devicesContactsSeeNothing => 'آپ کے رابطوں کی ایپس آپ کی ڈیوائسز نہیں دکھاتیں۔';

  @override
  String get devicesUnusedRule => 'جو ڈیوائس آپ 30 دن نہ کھولیں وہ خود الگ ہو جاتی ہے اور اس سے آپ کی چیٹس مٹ جاتی ہیں۔';

  @override
  String get devicesFull => 'آپ کی ڈیوائسز کی سب جگہیں استعمال میں ہیں۔ ایک اور منسلک کرنے کے لیے ایک ہٹائیں۔';

  @override
  String get devicesLinkADevice => 'ڈیوائس منسلک کریں';

  @override
  String get devicesRemoveAll => 'باقی سب ڈیوائسز ہٹائیں';

  @override
  String get devicesRemoveAllTitle => 'باقی سب ڈیوائسز ہٹائیں؟';

  @override
  String get devicesRemoveAllLine => 'جب آپ کے رابطوں کی ایپس کو یہ تبدیلی ملے گی تو انہیں نئے پیغامات نہیں ملیں گے اور وہ آپ کی طرف سے بھیج نہیں سکیں گی۔ یہ فون سب کچھ رکھتا ہے۔';

  @override
  String get devicesRemoveAllYes => 'سب ہٹائیں';

  @override
  String get devicesRemovedAll => 'اب صرف یہ فون';

  @override
  String devicesRemoveTitle(Object name) {
    return '$name ہٹائیں؟';
  }

  @override
  String get devicesRemoveLine => 'جب آپ کے رابطوں کی ایپس کو یہ تبدیلی ملے گی تو اسے نئے پیغامات نہیں ملیں گے اور یہ آپ کی طرف سے بھیج نہیں سکے گی۔ اگلی بار آن لائن ہونے پر یہ خود سے آپ کی چیٹس مٹا دیتی ہے۔';

  @override
  String get devicesRemove => 'ہٹائیں';

  @override
  String devicesRemoved(Object name) {
    return '$name ہٹا دیا گیا';
  }

  @override
  String get devicesRename => 'نام بدلیں';

  @override
  String devicesRenameTitle(Object name) {
    return '$name کا نام بدلیں';
  }

  @override
  String get devicesRenameLine => 'یہ نام صرف آپ دیکھتے ہیں۔ آپ کے رابطے کبھی نہیں۔';

  @override
  String get devicesNameComputer => 'کمپیوٹر';

  @override
  String get devicesDeviceCode => 'ڈیوائس کوڈ';

  @override
  String get devicesDeviceCodeLine => 'یہی کوڈ ڈیوائس پر بھی سیٹنگز میں دکھتا ہے۔';

  @override
  String get devicesLinkStep1 => 'اپنے کمپیوٹر پر Kryfo کھولیں۔ یہ ایک کوڈ دکھاتا ہے۔';

  @override
  String get devicesLinkStep2 => 'اس فون سے کوڈ اسکین کریں۔';

  @override
  String get devicesLinkStep3 => 'دیکھیں کہ دونوں اسکرینوں پر وہی چھ نمبر ہیں۔';

  @override
  String get devicesHistory => 'پچھلی چیٹس';

  @override
  String get devicesHistoryCopy => 'میری چیٹس کاپی کریں';

  @override
  String get devicesHistoryCopyHint => 'آپ کے پیغامات، پچھلے 30 دن کی تصویروں، ویڈیوز اور صوتی نوٹس کے ساتھ۔';

  @override
  String get devicesHistoryNone => 'صرف رابطے اور گروپس';

  @override
  String get devicesHistoryNoneHint => 'یہ کسی پیغام کے بغیر آتے ہیں۔';

  @override
  String get devicesSkipMedia => 'تصویریں اور ویڈیوز چھوڑیں';

  @override
  String get devicesSkipMediaHint => 'صرف متن آتا ہے۔ زیادہ تیز، اور ڈیوائس پر کم رکھنا پڑتا ہے۔';

  @override
  String get devicesHiddenStay => 'چھپی چیٹس اور نقلی ایپ اسی فون پر رہتی ہیں۔';

  @override
  String get devicesHiddenStayDesk => 'چھپی چیٹس اور نقلی ایپ اسی کمپیوٹر پر رہتی ہیں۔';

  @override
  String get devicesScanCode => 'کوڈ اسکین کریں';

  @override
  String get devicesLinkReaching => 'ڈیوائس تک پہنچا جا رہا ہے';

  @override
  String get devicesLinkReachingLine => 'دونوں پر Kryfo کھلا رکھیں۔ Tor کے ذریعے اس میں ایک منٹ لگ سکتا ہے۔';

  @override
  String get devicesLinkCompare => 'کیا نمبر ملتے ہیں؟';

  @override
  String get devicesLinkCompareLine => 'نئی ڈیوائس بھی چھ نمبر دکھاتی ہے۔ صرف تب منسلک کریں جب وہ ایک جیسے ہوں۔';

  @override
  String get devicesLinkMatch => 'ملتے ہیں';

  @override
  String get devicesLinkNoMatch => 'نہیں ملتے';

  @override
  String get devicesLinkLinking => 'منسلک ہو رہا ہے';

  @override
  String get devicesLinkLinkingLine => 'نئی ڈیوائس سیٹ ہو رہی ہے۔ دونوں کھلے رکھیں۔';

  @override
  String get devicesLinkDone => 'ڈیوائس منسلک ہو گئی';

  @override
  String get devicesLinkDoneLine => 'یہ منسلک ڈیوائسز میں دکھتی ہے، جہاں آپ اس کا نام بدل سکتے ہیں یا اسے ہٹا سکتے ہیں۔';

  @override
  String get devicesLinkUnreached => 'ڈیوائس تک رسائی نہیں ہوئی';

  @override
  String get devicesLinkUnreachedLine => 'دیکھیں کہ نئی ڈیوائس پر Kryfo کھلا ہے اور اپنا کوڈ دکھا رہا ہے، پھر دوبارہ کوشش کریں۔';

  @override
  String get devicesLinkStopped => 'کچھ منسلک نہیں ہوا';

  @override
  String get devicesLinkStoppedLine => 'نمبر ملنے چاہئیں۔ نئے کوڈ سے دوبارہ شروع کریں۔';

  @override
  String get devicesLinkInterruptedLine => 'کسی چیز نے منسلک ہونے میں رکاوٹ ڈالی۔ نئے کوڈ سے دوبارہ شروع کریں۔';

  @override
  String get devicesLinkAlreadyLine => 'یہ کمپیوٹر پہلے سے منسلک ہے۔ منسلک ڈیوائسز میں اسے ہٹائیں، پھر دوبارہ منسلک کریں۔';

  @override
  String get scanLinkTitle => 'ڈیوائس کا کوڈ اسکین کریں';

  @override
  String get scanLinkPoint => 'نئی ڈیوائس کے کوڈ کی طرف کریں';

  @override
  String get scanLinkNotOne => 'یہ منسلک کرنے کا کوڈ نہیں';

  @override
  String get onboardingLinkToMyPhone => 'میرے فون سے منسلک کریں';

  @override
  String get joinTitle => 'اپنے فون سے منسلک کریں';

  @override
  String get joinStep1 => 'اپنے فون پر Kryfo کھولیں۔';

  @override
  String get joinStep2 => 'سیٹنگز میں جائیں، پھر منسلک ڈیوائسز، پھر ڈیوائس منسلک کریں۔';

  @override
  String get joinStep3 => 'اپنے فون سے یہ کوڈ اسکین کریں۔';

  @override
  String get joinWaiting => 'آپ کے فون کا انتظار';

  @override
  String get joinPreparing => 'آپ کا کوڈ تیار ہو رہا ہے';

  @override
  String get joinPreparingLine => 'Kryfo جڑ رہا ہے۔ یہ کمپیوٹر آن لائن ہوتے ہی آپ کا کوڈ دکھے گا۔';

  @override
  String get joinPreparingSlow => 'پہلی بار شروع ہونے میں ایک دو منٹ لگ سکتے ہیں جب Tor جڑتا ہے۔';

  @override
  String get homeLinkedChatsComing => 'آپ کی چیٹس ابھی آپ کے فون سے آ رہی ہیں۔';

  @override
  String get joinCodeLife => 'کوڈ دس منٹ کام کرتا ہے۔';

  @override
  String get joinCompareLine => 'آپ کا فون بھی چھ نمبر دکھاتا ہے۔ صرف تب آگے بڑھیں جب وہ ایک جیسے ہوں۔';

  @override
  String get joinLinking => 'آپ کے فون سے منسلک ہو رہا ہے';

  @override
  String get joinLinkingLine => 'جب تک یہ مکمل نہ ہو اپنے فون پر Kryfo کھلا رکھیں۔';

  @override
  String get joinDone => 'آپ کے فون سے منسلک ہو گیا';

  @override
  String get joinDoneLine => 'نئے پیغامات اس ڈیوائس تک بھی پہنچتے ہیں۔ آپ کے اکاؤنٹ کا کلید نمبر:';

  @override
  String get joinOpen => 'Kryfo کھولیں';

  @override
  String get joinUnreached => 'آپ کے فون تک رسائی نہیں ہوئی';

  @override
  String get joinUnreachedLine => 'دیکھیں کہ آپ کا فون Kryfo کھلا رکھے آن لائن ہے، پھر نیا کوڈ آزمائیں۔';

  @override
  String get devicesNewNotice => 'نئی ڈیوائس منسلک ہوئی';

  @override
  String devicesNewNoticeLine(Object name, Object date) {
    return '$name آپ کے اکاؤنٹ سے $date کو منسلک ہوئی۔ اسے دیکھنے کے لیے منسلک ڈیوائسز کھولیں۔';
  }

  @override
  String get devicesNewNoticeMany => 'نئی ڈیوائسز منسلک ہوئیں';

  @override
  String devicesNewNoticeManyLine(Object names) {
    return '$names آپ کے اکاؤنٹ سے منسلک ہوئیں۔ انہیں دیکھنے کے لیے منسلک ڈیوائسز کھولیں۔';
  }

  @override
  String get devicesNewNoticeOpen => 'کھولیں';

  @override
  String get settingsLinkedToLine => 'آپ کے فون سے منسلک۔ بیک اپ اور دعوتیں فون پر رہتی ہیں۔';

  @override
  String get devicesYourPhone => 'آپ کا فون';

  @override
  String get desktopLockTitle => 'Kryfo لاک ہے';

  @override
  String get desktopLockBody => 'اس کمپیوٹر کا پاس فریز لکھیں۔';

  @override
  String get desktopLockNewTitle => 'اس کمپیوٹر پر Kryfo لاک کریں';

  @override
  String get desktopLockNewBody => 'Kryfo ہر بار شروع ہونے پر یہ پاس فریز مانگتا ہے۔ یہ اس کمپیوٹر پر آپ کے پیغامات، تصویریں، صوتی نوٹس، فائلیں، رابطے اور کلیدیں لاک کرتا ہے۔';

  @override
  String get desktopLockHonest => 'جو Kryfo کا فولڈر کاپی کر لے وہ اپنے کمپیوٹر پر جتنی تیزی سے ممکن ہو پاس فریز آزما سکتا ہے۔ چار یا زیادہ بے ترتیب الفاظ ٹک جاتے ہیں۔ چھوٹا پاس فریز نہیں ٹکتا۔';

  @override
  String get desktopLockForgot => 'پاس فریز کے بغیر یہاں آپ کے کوئی پیغامات، فائلیں یا کلیدیں نہیں کھل سکتیں، ہم سے بھی نہیں۔';

  @override
  String get desktopLockField => 'پاس فریز';

  @override
  String get desktopLockRepeat => 'وہی پاس فریز دوبارہ';

  @override
  String get desktopLockSet => 'اس پاس فریز سے لاک کریں';

  @override
  String get desktopLockOpen => 'Kryfo کھولیں';

  @override
  String desktopLockShort(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'کم از کم $countString حروف';
  }

  @override
  String get desktopLockMismatch => 'دونوں پاس فریز ایک جیسے نہیں';

  @override
  String get desktopLockWrong => 'یہ پاس فریز نہیں';

  @override
  String get desktopLockFailed => 'Kryfo یہاں اپنا لاک نہیں کھول سکا۔ اسے دوبارہ شروع کر کے دیکھیں۔';

  @override
  String get desktopTrayQuit => 'Kryfo بند کریں';

  @override
  String get desktopTrayTip => 'Kryfo چل رہا ہے اور پیغامات وصول کر رہا ہے';

  @override
  String get desktopTrayLockedTip => 'پیغامات وصول کرنا شروع کرنے کے لیے Kryfo کھولیں';

  @override
  String get desktopTrayStillRunning => 'Kryfo ابھی ٹرے میں چل رہا ہے۔ ٹرے آئیکن سے بند کریں۔';

  @override
  String get desktopRunSection => 'اس کمپیوٹر پر';

  @override
  String get desktopTrayHint => 'ونڈو بند ہونے پر بھی پیغامات آتے رہتے ہیں۔';

  @override
  String get desktopTrayOffLine => 'ونڈو بند کرنے سے Kryfo بند ہو جاتا ہے۔\nدوبارہ کھولنے پر پیغامات آتے ہیں۔';

  @override
  String get desktopTrayNoneLine => 'اس ڈیسک ٹاپ میں ٹرے آئیکن نہیں۔\nونڈو بند کرنے سے Kryfo بند ہو جاتا ہے۔';

  @override
  String get desktopStartRow => 'میرے کمپیوٹر کے ساتھ شروع کریں';

  @override
  String get desktopStartHint => 'اس کمپیوٹر میں سائن ان کرنے پر Kryfo ٹرے میں شروع ہوتا ہے۔';

  @override
  String get desktopStartRefused => 'اس کمپیوٹر نے Kryfo کو اپنے ساتھ شروع ہونے نہیں دیا۔\nآپ خود شروع کریں تو Kryfo کھلتا ہے۔';

  @override
  String get desktopStartHeldOff => 'Windows نے اپنی startup ایپس میں Kryfo بند رکھا ہے۔\nاسے Windows Settings، Apps، Startup میں آن کریں۔';

  @override
  String get desktopMicBlocked => 'Windows جب ڈیسک ٹاپ ایپس کو مائیکروفون استعمال کرنے دے تو Kryfo ریکارڈ کر سکتا ہے، Settings، Privacy and security، Microphone میں۔';

  @override
  String get desktopMicNone => 'صوتی نوٹ ریکارڈ کرنے کے لیے مائیکروفون لگائیں۔';

  @override
  String get desktopNoCamera => 'Kryfo ابھی اس کمپیوٹر پر کیمرا استعمال نہیں کر سکتا۔ اس کے بجائے لنک یا کوڈ استعمال کریں۔';

  @override
  String get desktopAlreadyOpen => 'Kryfo اس کمپیوٹر پر پہلے سے کھلا ہے۔';

  @override
  String get desktopFolderNotYours => 'Kryfo کا فولڈر اس کمپیوٹر کے کسی اور اکاؤنٹ کا ہے، اس لیے Kryfo اسے نہیں کھولے گا۔';

  @override
  String get desktopFolderNotPrivate => 'Kryfo اپنا فولڈر صرف آپ کے لیے نجی نہیں بنا سکا، اس لیے یہ نہیں کھلے گا۔';

  @override
  String get desktopLockOtherVersion => 'یہ لاک Kryfo کے کسی اور ورژن نے بنایا تھا، جسے یہ نہیں پڑھ سکتا۔';

  @override
  String get desktopNoMemoryFolder => 'چلتے وقت Kryfo کو میموری میں ایک نجی فولڈر چاہیے، اور یہ کمپیوٹر کوئی نہیں دیتا، اس لیے یہ نہیں کھلے گا۔';

  @override
  String get inviteNotYet => 'یہ دعوت ابھی درست نہیں۔ اپنے فون کا وقت دیکھیں۔';

  @override
  String get inviteNotYetDesk => 'یہ دعوت ابھی درست نہیں۔ اپنے کمپیوٹر کا وقت دیکھیں۔';

  @override
  String get inviteExpired => 'اس دعوت کی مدت ختم ہو گئی۔ نئی مانگیں۔';

  @override
  String get inviteDamaged => 'یہ دعوت خراب ہے۔ نئی مانگیں۔';

  @override
  String get helloSent => 'درخواست بھیج دی۔ آن لائن ہونے پر وہ اسے دیکھیں گے۔';

  @override
  String get inviteNeeds06 => 'Kryfo 0.6 یا نیا چاہیے۔';

  @override
  String get helloSentOld => 'درخواست بھیج دی۔ اگر وہ پرانا Kryfo استعمال کرتے ہیں تو انہیں پہلے اپ ڈیٹ کرنا ہوگا۔';

  @override
  String get modesPickHow => 'چنیں کہ آپ کے پیغامات کیسے سفر کریں۔ آپ اسے کسی بھی وقت بدل سکتے ہیں۔';

  @override
  String get modesPrivate => 'نجی';

  @override
  String get modesPrivateTag => 'Tor · ضرورت ہو تو بریجز';

  @override
  String get modesPrivateLine => 'کسی کو آپ کا IP پتہ یا آپ کی شناخت معلوم نہیں ہوتی، ہمارے سرورز کو بھی نہیں۔ رکاوٹوں سے بچنے کا راستہ خود ڈھونڈ لیتا ہے۔';

  @override
  String get modesDefault => 'ڈیفالٹ';

  @override
  String get modesFastTag => 'سیدھا ہمارے سرورز تک';

  @override
  String get modesFastLine => 'Tor کو چھوڑ دیتا ہے، اس لیے پیغامات جلدی آتے ہیں اور بیٹری کم خرچ ہوتی ہے۔ ہمارے سرورز آپ کا IP پتہ صرف تب دیکھتے ہیں جب آپ جڑے ہوں، اور اسے کبھی لاگ نہیں کرتے نہ رکھتے ہیں۔ آپ کے رابطے اسے کبھی نہیں دیکھتے۔ آپ کا نیٹ ورک دیکھ سکتا ہے کہ آپ Kryfo سے جڑتے ہیں۔';

  @override
  String get modesFastConnected => 'تیز · جڑا ہوا';

  @override
  String get modesFastConnecting => 'تیز · جڑ رہا ہے';

  @override
  String get modesFastDown => 'تیز · ہمارے سرورز جواب نہیں دے رہے';

  @override
  String get modesBackupReady => 'ایک متبادل ہمیشہ تیار رہتا ہے، اس لیے ایک بند ہو جائے تب بھی آپ جڑے رہتے ہیں۔';

  @override
  String get modesDetails => 'تفصیلات';

  @override
  String get modesBothLine => 'دونوں ہر پیغام کو اینڈ ٹو اینڈ انکرپٹڈ رکھتے ہیں۔ صرف یہ بدلتا ہے کہ آپ کا IP پتہ کون دیکھ سکتا ہے۔';

  @override
  String get modesConnectionBridges => 'کنکشن اور بریجز';

  @override
  String get modesWhatServersSee => 'ہمارے سرورز کیا دیکھ سکتے ہیں';

  @override
  String get serversTitle => 'تیز سرورز';

  @override
  String get serversLine => 'ہر پیغام ایک ساتھ دونوں سرورز پر جاتا ہے۔ جو پہلے جواب دے وہ اسے لے جاتا ہے، اور ایک رک جائے تو دوسرا سنبھال لیتا ہے۔';

  @override
  String get serversOne => 'سرور 1';

  @override
  String get serversTwo => 'سرور 2 · دوسرا فراہم کنندہ';

  @override
  String get serversConnected => 'جڑا ہوا';

  @override
  String get serversConnecting => 'جڑ رہا ہے';

  @override
  String get serversNotAnswering => 'جواب نہیں دے رہا';

  @override
  String serversMs(int ms) {
    return '$ms ms';
  }

  @override
  String get serversQuicker => 'زیادہ تیز';

  @override
  String get serversBackups => 'عوامی ریلے';

  @override
  String get serversBackupsLine => 'سرور 1 بند ہونے پر استعمال ہوتے ہیں، اور صرف Tor کے ذریعے، اس لیے وہ کبھی آپ کا IP پتہ نہیں دیکھتے۔';

  @override
  String get serversStandingBy => 'تیار کھڑے';

  @override
  String get serversInUse => 'استعمال میں';

  @override
  String get homeMergedTitle => 'ریلے اور تیز اب ایک ہیں';

  @override
  String get homeMergedLine => 'آپ تیز موڈ پر ہیں۔ ایک متبادل سرور ہمیشہ تیار رہتا ہے، اس لیے ایک بند ہو جائے تب بھی آپ جڑے رہتے ہیں۔ ہمارے سرورز آپ کا IP پتہ دیکھتے ہیں، کبھی یہ نہیں کہ آپ کیا کہتے ہیں۔';

  @override
  String get homeMergedGotIt => 'سمجھ گئے';

  @override
  String get homeMergedUsePrivate => 'اس کے بجائے نجی استعمال کریں';

  @override
  String get homeOursDownTitle => 'ہمارے سرورز جواب نہیں دے رہے';

  @override
  String get homeOursDownLine => 'چند منٹ بعد، جب Tor پہنچ جائے، پیغامات عوامی ریلے سے بھی جاتے ہیں، اور ہمارا کوئی سرور جواب دیتے ہی واپس ہمارے سرورز سے۔';

  @override
  String get homeUsePrivate => 'نجی استعمال کریں';

  @override
  String get homeSwitchedToPrivate => 'نجی پر چلا گیا';

  @override
  String get homeUseFast => 'تیز استعمال کریں';

  @override
  String get homeSwitchedToFastRoute => 'تیز پر چلا گیا';

  @override
  String get bridgesBridgeFirstFastSeen => 'Kryfo کو پار ہونے والا بریج ڈھونڈنے دیں۔ تیز موڈ بھی کام کرتا ہے، لیکن یہ نیٹ ورک دیکھ سکتا ہے کہ آپ Kryfo سے جڑتے ہیں۔';

  @override
  String get appServersNotAnswering => 'سرورز جواب نہیں دے رہے';

  @override
  String get settingsPrivateTor => 'نجی · Tor';

  @override
  String get seenOurServers => 'ہمارے سرورز';

  @override
  String get seenOurServersCould => 'ہمارے سرورز کر سکتے تھے';

  @override
  String get seenIpWhy => 'نجی پر سب کچھ Tor سے نکلتا ہے اور ہمارے سرورز ایک exit node دیکھتے ہیں، کبھی آپ کو نہیں۔ تیز پر کنکشن سیدھا ہمارے دونوں سرورز تک جاتا ہے: جڑے رہنے کے دوران وہ آپ کا IP پتہ دیکھتے ہیں اور اس کا کوئی ریکارڈ نہیں رکھتے۔ جب پہلا بند ہو تو تیز عوامی ریلے بھی استعمال کرتا ہے، صرف Tor کے ذریعے۔';

  @override
  String get chatAlbumItDisappearsWithNo => 'یہ سب کے لیے ڈیلیٹ ہو جائے گا۔';

  @override
  String get groupChatAlbumItDisappearsWithNo => 'یہ سب کے لیے ڈیلیٹ ہو جائے گا۔';

  @override
  String get homeInviteSomeone => 'کسی دوست کو Kryfo پر مدعو کریں';

  @override
  String get onboardingInviteHeadline => 'اب، *کسی کو مدعو کریں*۔';

  @override
  String get onboardingInviteLead => 'کسی بھی میسنجر میں لنک بھیجیں۔\nیہ Kryfo کھولتا ہے، یا بتاتا ہے کہ کہاں سے ملے گا۔';

  @override
  String get onboardingInviteSomeone => 'کسی کو مدعو کریں →';

  @override
  String get onboardingInviteGettingReady => 'آپ کا لنک تیار ہو رہا ہے…';

  @override
  String inviteShareText(Object myId, Object link, Object download) {
    return 'Kryfo پر مجھے شامل کریں۔ وہاں میرا نام $myId ہے\n\nمجھے شامل کرنے کے لیے ٹیپ کریں:\n$link\n\nابھی Kryfo نہیں؟ یہاں سے لیں:\n$download\n\nKryfo ایک نجی میسنجر ہے۔ نہ فون نمبر، نہ ای میل۔';
  }

  @override
  String get inviteNotReady => 'آپ کا لنک تقریباً تیار ہے۔ تھوڑی دیر میں دوبارہ کوشش کریں۔';

  @override
  String get photoCropTitle => 'ہلائیں اور سائز بدلیں';

  @override
  String get photoCropUse => 'تصویر استعمال کریں';

  @override
  String get photoCropLabel => 'دائرے میں آپ کی تصویر۔ زوم کے لیے چٹکی، ہلانے کے لیے کھینچیں';

  @override
  String get photoCouldNotUse => 'کوئی اور تصویر آزمائیں۔ یہ پڑھی نہیں جا سکی۔';

  @override
  String get photoTake => 'تصویر لیں';

  @override
  String get photoChoose => 'گیلری سے چنیں';

  @override
  String get photoPickFace => 'ایک چہرہ چنیں';

  @override
  String get photoView => 'تصویر دیکھیں';

  @override
  String get photoRemove => 'تصویر ہٹائیں';

  @override
  String get photoYourPhoto => 'آپ کی تصویر';

  @override
  String get photoYourPhotoLine => 'اسے صرف آپ کے رابطے دیکھتے ہیں، اینڈ ٹو اینڈ انکرپٹڈ۔';

  @override
  String get photoSetTheirs => 'تصویر لگائیں';

  @override
  String get photoChangeTheirs => 'تصویر بدلیں';

  @override
  String get photoOnlyHere => 'صرف اس فون پر';

  @override
  String get photoOnlyHereDesk => 'صرف اس کمپیوٹر پر';

  @override
  String photoForThem(Object name) {
    return '$name کے لیے تصویر';
  }

  @override
  String get photoOnlyHereLine => 'اسے صرف آپ دیکھتے ہیں۔ یہ اسی فون پر رہتی ہے۔';

  @override
  String get photoOnlyHereLineDesk => 'اسے صرف آپ دیکھتے ہیں۔ یہ اسی کمپیوٹر پر رہتی ہے۔';

  @override
  String photoOf(Object name) {
    return '$name کی تصویر';
  }

  @override
  String get groupPhotoTitle => 'گروپ کی تصویر';

  @override
  String get groupPhotoLine => 'گروپ میں سب اسے دیکھتے ہیں، اینڈ ٹو اینڈ انکرپٹڈ۔';

  @override
  String get historyChatStaysShots => 'یہ چیٹ آپ کے فون پر رہتی ہے کیونکہ اس میں اسکرین شاٹ بند ہیں۔';

  @override
  String chatDeviceOlderKryfo(String name) {
    return '$name پرانا Kryfo استعمال کرتے ہیں۔ جب تک وہ اپ ڈیٹ نہ کریں اپنے فون سے جواب دیں۔';
  }

  @override
  String chatDeviceNotYet(String name) {
    return '$name کو ابھی اس کمپیوٹر سے پیغامات نہیں مل سکتے۔ اپنے فون سے جواب دیں۔';
  }

  @override
  String chatDeviceWaitingForApp(String name) {
    return '$name کی ایپ کے اس کمپیوٹر کو دیکھنے کا انتظار۔ فی الحال اپنے فون سے جواب دیں۔';
  }

  @override
  String chatDeviceQuietAWhile(String name) {
    return '$name نے کافی عرصے سے نہیں لکھا۔ فی الحال اپنے فون سے جواب دیں۔';
  }

  @override
  String get linkedClearHereOnly => 'یہاں کا ہر پیغام صرف اس کمپیوٹر سے مٹا دیا جائے گا۔ آپ کا فون انہیں رکھتا ہے۔';

  @override
  String get linkedDeleteHereOnly => 'ہر پیغام اور رابطہ صرف اس کمپیوٹر سے ختم ہو جائے گا۔ آپ کا فون چیٹ رکھتا ہے۔';

  @override
  String get linkedBlockHereOnly => 'ان کے پیغامات اس کمپیوٹر پر آنا بند ہو جاتے ہیں۔ انہیں بتایا نہیں جاتا۔ وہاں بھی روکنے کے لیے انہیں اپنے فون پر بلاک کریں۔';

  @override
  String get historyCopyTitle => 'چیٹ کی تاریخ';

  @override
  String get historyCopyMaking => 'آپ کی چیٹس تیار ہو رہی ہیں';

  @override
  String get historyCopyMakingLine => 'آپ کا فون کاپی کرنے کی چیزیں جمع کر رہا ہے۔ یہ تھوڑی دیر میں شروع ہوگا۔';

  @override
  String get historyCopyGoing => 'آپ کی چیٹس کاپی ہو رہی ہیں';

  @override
  String get historyCopyGoingLine => 'مکمل ہونے تک دونوں ڈیوائسز آن لائن رکھیں۔';

  @override
  String historyCopySize(Object size) {
    return 'کل $size';
  }

  @override
  String get historyCopyWaiting => 'دوسری ڈیوائس کا انتظار';

  @override
  String get historyCopyWaitingLine => 'دونوں ڈیوائسز آن لائن ہوں تو کاپی خود جاری ہو جاتی ہے۔';

  @override
  String get historyCopyPaused => 'کاپی تھوڑا وقفہ لے رہی ہے';

  @override
  String get historyCopyPausedLine => 'یہ ایک منٹ میں جاری ہوگی۔';

  @override
  String get historyCopyWhole => 'ہر پیغام اور فائل آ گئی';

  @override
  String get historyCopyWholeLine => 'کچھ بھی کم نہیں۔';

  @override
  String get historyCopyRows => 'آپ کے رابطے اور گروپس آ گئے';

  @override
  String get historyCopyRowsLine => 'یہ کسی پیغام کے بغیر آئے۔ اب سے نئے پیغامات ڈیوائس پر دکھیں گے۔';

  @override
  String get historyCopyGaps => 'آپ کی زیادہ تر چیٹس آ گئیں';

  @override
  String get historyCopyGapsLine => 'ان چیٹس میں نئی ڈیوائس پر آپ کے فون سے کم ہے۔';

  @override
  String historyCopyGapMessages(Object got, Object want) {
    return 'پیغامات: $want میں سے $got';
  }

  @override
  String historyCopyGapFiles(Object got, Object want) {
    return 'فائلیں: $want میں سے $got';
  }

  @override
  String historyCopyLeft(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString آئٹمز آپ کے فون پر رہ گئے',
      one: '$countString آئٹم آپ کے فون پر رہ گیا',
    );
    return '$_temp0';
  }

  @override
  String get historyCopyLeftWhy => 'کاپی کرنے کے لیے بہت بڑا یا پڑھا نہیں جا سکتا۔';

  @override
  String historyCopyLeftChats(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString چیٹس آپ کے فون پر رہ گئیں',
      one: '$countString چیٹ آپ کے فون پر رہ گئی',
    );
    return '$_temp0';
  }

  @override
  String get historyCopyEnded => 'کاپی رک گئی';

  @override
  String get historyCopyEndedLine => 'مزید کچھ نہیں آئے گا۔ نئی کاپی کے لیے ڈیوائس دوبارہ منسلک کریں۔';

  @override
  String get historyCopyFailed => 'کاپی مکمل نہیں ہو سکی';

  @override
  String get historyCopyFailedLine => 'نئی کاپی کے لیے ڈیوائس دوبارہ منسلک کریں۔';

  @override
  String get historyCopyStays => 'آپ کے فون پر رہ گئیں';

  @override
  String get historyCopySee => 'کاپی دیکھیں';

  @override
  String a11yPinDigits(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ہندسے',
      one: '$countString ہندسہ',
      zero: 'کوئی ہندسہ نہیں',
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
      other: '$countString حروف',
      one: '$countString حرف',
      zero: 'کوئی حرف نہیں',
    );
    return '$_temp0';
  }

  @override
  String get a11yBackupProgress => 'بیک اپ کی پیش رفت';

  @override
  String get a11yRestoreProgress => 'بحالی کی پیش رفت';

  @override
  String get a11yExportProgress => 'ایکسپورٹ کی پیش رفت';

  @override
  String get a11yLockFileProgress => 'لاک کرنے کی پیش رفت';

  @override
  String get a11yCleanProgress => 'صفائی کی پیش رفت';

  @override
  String get a11yMessageActions => 'پیغام کے اختیارات';

  @override
  String get a11yRecordVoiceNote => 'صوتی نوٹ ریکارڈ کریں';

  @override
  String get a11yRecording => 'ریکارڈنگ';

  @override
  String a11yPhotoOn(String date) {
    return 'تصویر، $date';
  }

  @override
  String a11yPhotoFrom(String name, String date) {
    return '$name کی تصویر، $date';
  }

  @override
  String a11yVideoOn(String date) {
    return 'ویڈیو، $date';
  }

  @override
  String a11yVideoFrom(String name, String date) {
    return '$name کی ویڈیو، $date';
  }

  @override
  String a11yNewMessages(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString نئے پیغامات',
      one: '$countString نیا پیغام',
    );
    return '$_temp0';
  }

  @override
  String get wideSelectChat => 'چیٹ چنیں';

  @override
  String get wideSelectChatLine => 'لکھنا شروع کرنے کے لیے فہرست سے ایک چیٹ چنیں۔';

  @override
  String get wideListWidth => 'چیٹ فہرست کی چوڑائی';

  @override
  String transferDoneOf(String done, String total) {
    return '$total میں سے $done';
  }

  @override
  String transferDoneLeft(String done, String left) {
    return '$done · $left';
  }

  @override
  String get transferLeftSoon => 'ایک منٹ سے کم باقی';

  @override
  String transferLeftMinutes(String n) {
    return 'تقریباً $n منٹ باقی';
  }

  @override
  String transferLeftHours(String n) {
    return 'تقریباً $n گھنٹے باقی';
  }

  @override
  String transferSending(String detail) {
    return 'بھیجا جا رہا ہے · $detail';
  }

  @override
  String transferReceiving(String detail) {
    return 'وصول ہو رہا ہے · $detail';
  }

  @override
  String transferBoth(String detail) {
    return 'بھیجا اور وصول کیا جا رہا ہے · $detail';
  }

  @override
  String get transferPause => 'روکیں';

  @override
  String get transferPauseDownload => 'ڈاؤن لوڈ روکیں';

  @override
  String get transferDownload => 'ڈاؤن لوڈ';

  @override
  String get transferResume => 'جاری رکھیں';

  @override
  String get transferOnWifi => 'Wi-Fi پر ڈاؤن لوڈ ہوگا';

  @override
  String transferPausedAt(String detail) {
    return 'رکا ہوا · $detail';
  }

  @override
  String transferWaitsWifiAt(String detail) {
    return 'Wi-Fi کا انتظار · $detail';
  }

  @override
  String get transferTapToDownload => 'لینے کے لیے ٹیپ کریں';

  @override
  String transferSizeLine(String size, String state) {
    return '$size · $state';
  }

  @override
  String get transferNoteTitle => 'فائل کی منتقلی';

  @override
  String get transferChannel => 'فائلوں کی منتقلی';

  @override
  String get transferChannelLine => 'فائلیں بھیجنے یا ڈاؤن لوڈ ہونے کے دوران دکھتی ہے۔ یہ کبھی کسی چیٹ یا فائل کا نام نہیں لیتی۔';

  @override
  String get autoGetTitle => 'خودکار ڈاؤن لوڈ';

  @override
  String get autoGetLine => 'یہاں جیسا سیٹ ہو فائلیں ٹیپ کے بغیر آتی ہیں۔ جو انتظار کرے وہ آپ کے لیے فائل سرور پر رہتی ہے، زیادہ سے زیادہ ایک ہفتہ۔';

  @override
  String get autoGetPhotos => 'تصویریں';

  @override
  String get autoGetVideos => 'ویڈیوز';

  @override
  String get autoGetFiles => 'فائلیں';

  @override
  String get autoGetAlways => 'Wi-Fi اور موبائل ڈیٹا پر';

  @override
  String get autoGetWifi => 'صرف Wi-Fi پر';

  @override
  String get autoGetNever => 'کبھی نہیں، میں ٹیپ کر کے ڈاؤن لوڈ کروں';

  @override
  String get autoGetVoice => 'صوتی نوٹس ہمیشہ ڈاؤن لوڈ ہوتے ہیں۔';

  @override
  String get settingsFiles => 'فائلیں';

  @override
  String get desktopLockAccountBody => 'Kryfo اس کمپیوٹر پر جو کچھ رکھتا ہے سب انکرپٹڈ ہے۔ یہ آپ کے کمپیوٹر اکاؤنٹ سے کھلتا ہے۔';

  @override
  String get desktopLockAddPassphrase => 'پاس فریز شامل کریں';

  @override
  String get desktopLockWithoutPassphrase => 'اس کے بغیر، آپ کا کمپیوٹر اکاؤنٹ استعمال کرنے والا کوئی بھی Kryfo کھول سکتا ہے۔';

  @override
  String get desktopLockKeyringRefused => 'Kryfo اپنی کلید اس کمپیوٹر کی کی رنگ میں نہیں رکھ سکا۔ اس کے بجائے پاس فریز شامل کریں۔';

  @override
  String get desktopKeyMissing => 'اس کمپیوٹر اکاؤنٹ کے پاس Kryfo کے ڈیٹا کی کلید نہیں۔ Kryfo بیک اپ سب کچھ واپس لاتا ہے۔ اگر آپ نے Kryfo کا فولڈر منتقل کیا ہے تو جس کمپیوٹر اکاؤنٹ سے آیا ہے وہاں پاس فریز شامل کریں، پھر دوبارہ کاپی کریں۔';

  @override
  String get desktopKeyUnreachable => 'Kryfo ابھی اس کمپیوٹر پر اپنی کلید تک نہیں پہنچ پا رہا۔ اگر کمپیوٹر کہے تو اپنی کی رنگ ان لاک کریں، پھر دوبارہ کوشش کریں۔';

  @override
  String get desktopPassRow => 'اس کمپیوٹر کا پاس فریز';

  @override
  String get desktopPassWindowsAccount => 'آپ کے Windows اکاؤنٹ سے لاک';

  @override
  String get desktopPassKeyring => 'آپ کی کی رنگ سے لاک';

  @override
  String get desktopPassOffBody => 'Kryfo آپ کے کمپیوٹر اکاؤنٹ سے کھلتا ہے۔';

  @override
  String get desktopPassOnBody => 'Kryfo ہر بار شروع ہونے پر یہ پاس فریز مانگتا ہے۔';

  @override
  String get desktopPassChange => 'پاس فریز بدلیں';

  @override
  String get desktopPassRemove => 'پاس فریز ہٹائیں';

  @override
  String get desktopPassCurrent => 'موجودہ پاس فریز';

  @override
  String get desktopPassNew => 'نیا پاس فریز';

  @override
  String get desktopPassStays => 'اس کمپیوٹر میں ایسی کوئی کی رنگ نہیں جو Kryfo استعمال کر سکے، اس لیے پاس فریز رہتا ہے۔';

  @override
  String get desktopPassAdded => 'پاس فریز شامل ہو گیا';

  @override
  String get desktopPassRemoved => 'پاس فریز ہٹا دیا گیا';

  @override
  String get desktopPassChanged => 'پاس فریز بدل گیا';

  @override
  String get desktopPassRemoveBody => 'ہٹانے کے لیے اپنا پاس فریز لکھیں۔ پھر Kryfo آپ کے کمپیوٹر اکاؤنٹ سے کھلے گا۔';

  @override
  String get desktopKeyUnreachableWindows => 'Kryfo ابھی اس کمپیوٹر کی سیکیورٹی چپ میں اپنی کلید تک نہیں پہنچ پا رہا۔ تھوڑی دیر میں دوبارہ کوشش کریں۔';

  @override
  String get desktopLockAccountRefused => 'Kryfo اپنی کلید آپ کے Windows اکاؤنٹ کے ساتھ نہیں رکھ سکا۔ اس کے بجائے پاس فریز شامل کریں۔';

  @override
  String get desktopPassStaysWindows => 'Kryfo اپنی کلید آپ کے Windows اکاؤنٹ کے ساتھ نہیں رکھ سکا، اس لیے پاس فریز رہتا ہے۔';

  @override
  String get desktopBackupCardTitle => 'کبھی کبھار بیک اپ بنائیں';

  @override
  String get desktopBackupCardLine => 'اگر کچھ ہو جائے تو بیک اپ سب کچھ واپس لے آتا ہے۔';

  @override
  String get desktopBackupHint => 'اگر کبھی یہ کمپیوٹر ری سیٹ ہو تو سب کچھ واپس لاتا ہے۔';

  @override
  String chatHealRestored(Object name) {
    return '$name نے Kryfo دوبارہ سیٹ کیا';
  }

  @override
  String chatHealNewSession(Object name) {
    return '$name کی ڈیوائس نے نیا محفوظ سیشن شروع کیا';
  }

  @override
  String chatHealHeldLine(Object name) {
    return 'آپ پہلے $name کی تصدیق کر چکے ہیں۔ جب تک آپ نمبر جانچ نہ لیں یا چیٹ جاری نہ رکھیں کچھ نہیں بھیجا جائے گا۔ ان کے پیغامات پھر بھی آتے ہیں۔';
  }

  @override
  String get chatKeepChatting => 'چیٹ جاری رکھیں';

  @override
  String chatNeedsUpdateToChat(Object name) {
    return 'چیٹ جاری رکھنے کے لیے $name کو Kryfo اپ ڈیٹ کرنا ہوگا';
  }

  @override
  String get restoreOlderTitle => 'کچھ چیٹس رک جائیں گی';

  @override
  String restoreOlderOne(Object name) {
    return '$name پرانا Kryfo استعمال کرتے ہیں۔ جب تک وہ اپ ڈیٹ نہ کریں ان کے ساتھ آپ کی چیٹ رکی رہے گی۔';
  }

  @override
  String restoreOlderTwo(Object first, Object second) {
    return '$first اور $second پرانا Kryfo استعمال کرتے ہیں۔ جب تک وہ اپ ڈیٹ نہ کریں ان کے ساتھ آپ کی چیٹس رکی رہیں گی۔';
  }

  @override
  String restoreOlderMany(Object first, Object second, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count اور',
      one: '$count اور',
    );
    return '$first، $second اور $_temp0 پرانا Kryfo استعمال کرتے ہیں۔ جب تک وہ اپ ڈیٹ نہ کریں ان کے ساتھ آپ کی چیٹس رکی رہیں گی۔';
  }

  @override
  String settingsVersionAlpha(String version) {
    return '$version · الفا';
  }

  @override
  String get settingsDeskInTray => 'ٹرے میں چل رہا ہے';

  @override
  String get settingsDeskWhileOpen => 'جب Kryfo کھلا ہو';

  @override
  String get onboardingDeskRunTitle => 'Kryfo *چلتا رہتا* ہے۔';

  @override
  String get onboardingDeskRunLead => 'ونڈو بند کریں اور Kryfo ٹرے میں انتظار کرتا ہے۔\nپیغامات آتے رہتے ہیں۔\nآپ دونوں چیزیں سیٹنگز، اطلاعات میں بدل سکتے ہیں۔';

  @override
  String get savedLongPressAnyMessageDesk => 'کسی بھی پیغام پر رائٹ کلک کریں اور اسے یہاں رکھنے کے لیے سیو چنیں۔';

  @override
  String get chatFailedTapToRetryDesk => 'ناکام · دوبارہ کوشش کے لیے کلک کریں';

  @override
  String get groupChatTapToRetryDesk => '! دوبارہ کوشش کے لیے کلک کریں';

  @override
  String get chatDropHereToSend => 'بھیجنے کے لیے یہاں چھوڑیں';

  @override
  String get chatDropHereToAdd => 'شامل کرنے کے لیے یہاں چھوڑیں';

  @override
  String trayRemove(String name) {
    return '$name ہٹائیں';
  }

  @override
  String trayReadyToSend(Object count) {
    return 'بھیجنے کے لیے تیار: $count';
  }

  @override
  String get trayPastedPicture => 'پیسٹ کی گئی تصویر';

  @override
  String get voiceSeeTranscription => 'تحریر دیکھیں';

  @override
  String get voiceTranscribing => 'تحریر میں بدلا جا رہا ہے…';

  @override
  String get voiceHideTranscription => 'چھپائیں';

  @override
  String get voiceShowOriginalOnly => 'صرف اصل دکھائیں';

  @override
  String get voiceCouldNotTranscribe => 'الفاظ سمجھ نہیں آئے';

  @override
  String get voiceNoSpeech => 'اس پیغام میں کوئی بات نہیں';

  @override
  String get voiceTxNoMemory => 'ابھی کافی خالی میموری نہیں';

  @override
  String get voiceTranscriptLabel => 'تحریر';

  @override
  String get voiceSettingsTitle => 'آواز سے تحریر';

  @override
  String get voiceOnRow => 'صوتی پیغامات کو تحریر میں بدلیں';

  @override
  String get voiceOnHint => 'ہر صوتی پیغام کے نیچے پیشکش ہوتی ہے';

  @override
  String get voiceOffDeletes => 'اسے بند کرنے سے سیو کی گئی تحریریں ڈیلیٹ ہو جاتی ہیں۔';

  @override
  String get voiceModelTitle => 'بولی کا ماڈل';

  @override
  String voiceModelLine(Object size) {
    return 'ہر زبان کے لیے ایک ڈاؤن لوڈ، تقریباً $size۔';
  }

  @override
  String get voiceModelPrivacy => 'Tor کے ذریعے ڈاؤن لوڈ ہوتا ہے اور اسی فون پر رہتا ہے۔ آپ کے صوتی پیغامات کبھی باہر نہیں جاتے۔';

  @override
  String get voiceModelPrivacyDesk => 'Tor کے ذریعے ڈاؤن لوڈ ہوتا ہے اور اسی کمپیوٹر پر رہتا ہے۔ آپ کے صوتی پیغامات کبھی باہر نہیں جاتے۔';

  @override
  String get voiceModelFailNoTor => 'Tor ابھی جڑا نہیں۔ ماڈل صرف Tor سے ڈاؤن لوڈ ہوتا ہے، اس لیے جڑنے کے بعد دوبارہ کوشش کریں۔';

  @override
  String get voiceModelRemoveTitle => 'بولی کا ماڈل ہٹائیں؟';

  @override
  String get voiceModelRemoveLine => 'پہلے بنی تحریریں رہیں گی۔ نئی کے لیے ماڈل دوبارہ چاہیے ہوگا۔';

  @override
  String get voiceKeptNote => 'تحریریں اپنی چیٹ کے ساتھ رکھی جاتی ہیں، اس فون پر انکرپٹڈ، اور اسی کے ساتھ ڈیلیٹ ہوتی ہیں۔';

  @override
  String get voiceKeptNoteDesk => 'تحریریں اپنی چیٹ کے ساتھ رکھی جاتی ہیں، اس کمپیوٹر پر انکرپٹڈ، اور اسی کے ساتھ ڈیلیٹ ہوتی ہیں۔';

  @override
  String get voiceNotNow => 'ابھی نہیں';

  @override
  String get linkCheckWaitLine => 'جب تک تصدیق نہ ہو کہ یہ کمپیوٹر منسلک ہے بھیجنا انتظار کرتا ہے۔';

  @override
  String get unlinkedTitle => 'یہ ڈیوائس الگ ہو گئی';

  @override
  String get unlinkedRemovedLine => 'آپ کے فون نے اسے آپ کے اکاؤنٹ سے ہٹا دیا، اس لیے Kryfo نے یہاں رکھا سب کچھ مٹا دیا۔';

  @override
  String get unlinkedUnusedLine => 'اسے 30 دن نہیں کھولا گیا، اس لیے Kryfo نے یہاں رکھا سب کچھ مٹا دیا۔';

  @override
  String get unlinkedSilentLine => '30 دن تک اسے آپ کے فون سے کچھ نہیں ملا، اس لیے Kryfo نے یہاں رکھا سب کچھ مٹا دیا۔';

  @override
  String get unlinkedClockLine => 'اس کی گھڑی پیچھے کی گئی، اس لیے آپ کی چیٹس کی حفاظت کے لیے Kryfo نے یہاں رکھا سب کچھ مٹا دیا۔';

  @override
  String get unlinkedBrokenLine => 'Kryfo یہ نہیں جان سکا کہ اسے آخری بار کب کھولا گیا، اس لیے آپ کی چیٹس کی حفاظت کے لیے اس نے یہاں رکھا سب کچھ مٹا دیا۔';

  @override
  String get unlinkedSelfLine => 'آپ نے اسے الگ کیا، اس لیے Kryfo نے یہاں رکھا سب کچھ مٹا دیا۔';

  @override
  String get unlinkedAgainLine => 'آپ کا فون آپ کی چیٹس رکھتا ہے۔ یہاں دوبارہ Kryfo استعمال کرنے کے لیے یہ ڈیوائس اپنے فون سے منسلک کریں۔';

  @override
  String get unlinkedClose => 'Kryfo بند کریں';

  @override
  String get devicesLeave => 'یہ ڈیوائس الگ کریں';

  @override
  String get devicesLeaveTitle => 'یہ ڈیوائس الگ کریں؟';

  @override
  String get devicesLeaveLine => 'Kryfo آپ کے فون کو بتاتا ہے اور یہاں رکھا سب کچھ مٹا دیتا ہے۔ آپ کا فون آپ کی چیٹس رکھتا ہے۔';

  @override
  String get devicesLeaveYes => 'الگ کریں اور مٹائیں';

  @override
  String get devicesGoneNotice => 'ڈیوائس ہٹا دی گئی';

  @override
  String devicesGoneRemovedLine(Object name, Object date) {
    return '$name کو $date کو آپ کے اکاؤنٹ سے ہٹا دیا گیا۔';
  }

  @override
  String devicesGoneUnusedLine(Object name, Object date) {
    return '$name 30 دن استعمال نہیں ہوئی، اس لیے $date کو آپ کے اکاؤنٹ سے ہٹا دی گئی۔';
  }

  @override
  String devicesGoneItselfLine(Object name, Object date) {
    return '$name نے $date کو خود کو الگ کیا اور جو رکھا تھا مٹا دیا۔';
  }

  @override
  String get devicesChangedNotice => 'آپ کی ڈیوائسز بدل گئیں';

  @override
  String get devicesChangedLine => 'کیا بدلا یہ دیکھنے کے لیے منسلک ڈیوائسز کھولیں۔';

  @override
  String get devicesUnknownNotice => 'کہیں اور ڈیوائس منسلک ہوئی';

  @override
  String get devicesUnknownLine => 'Kryfo کی ایک اور کاپی نے آپ کے اکاؤنٹ سے ایک ڈیوائس منسلک کی۔ اس فون نے اسے آپ کی فہرست سے ہٹا دیا۔';

  @override
  String get albumPrevious => 'پچھلا';

  @override
  String get albumNext => 'اگلا';

  @override
  String get notesHoldHintDesk => 'نوٹ کاپی یا ڈیلیٹ کرنے کے لیے اس پر رائٹ کلک کریں۔';

  @override
  String get pinsNothingPinnedHereYetDesk => 'یہاں ابھی کچھ پن نہیں۔ کسی پیغام پر رائٹ کلک کریں اور پن چنیں، تو یہ چیٹ میں سب کے لیے یہاں رہے گا۔';

  @override
  String get chatGalleryDesk => 'تصویریں';

  @override
  String get groupChatGalleryDesk => 'تصویریں';

  @override
  String get photoChooseDesk => 'تصویر کی فائل چنیں';

  @override
  String get wallpaperFromYourPhotosDesk => 'تصویر کی فائل سے';

  @override
  String get notificationsSoundAndVibrationDesk => 'آواز';

  @override
  String get notificationsDeskSound => 'اطلاع کی آواز';

  @override
  String get notificationsDeskSoundKryfo => 'Kryfo کی آوازیں';

  @override
  String get notificationsDeskSoundSystem => 'سسٹم کی آواز';

  @override
  String get notificationsPlaySoundHint => 'اس کمپیوٹر پر ہر اطلاع کے ساتھ';

  @override
  String bridgesShareBridgeN(String n) {
    return 'بریج $n شیئر کریں';
  }

  @override
  String get bridgesShareThisBridge => 'یہ بریج شیئر کریں';

  @override
  String get bridgesShareItPrivately => 'اسے نجی طور پر، بھروسے کے لوگوں کے ساتھ شیئر کریں۔ عوامی صفحات سے دور رکھا گیا بریج زیادہ دیر کام کرتا ہے۔';

  @override
  String get bridgesCopyBridge => 'بریج کاپی کریں';

  @override
  String get bridgesBridgeCopied => 'بریج کاپی ہو گیا';

  @override
  String get bridgesSendBridgeTo => 'بریج بھیجیں';

  @override
  String get linkedAddOnPhone => 'لوگوں کو اپنے فون پر شامل کریں۔ وہ یہاں بھی دکھیں گے۔';

  @override
  String get linkedGroupOnPhone => 'گروپس اپنے فون پر بنائیں۔ وہ یہاں بھی دکھیں گے۔';

  @override
  String get linkedLinkOnPhone => 'یہ لنک اپنے فون پر کھولیں۔';

  @override
  String get linkedDoOnPhone => 'یہ اپنے فون پر کریں۔';

  @override
  String get linkedAskSent => 'آپ کے فون کو بھیج دیا۔ فون کے شامل کرنے کے بعد وہ یہاں دکھیں گے۔';

  @override
  String linkedAskAdded(String name) {
    return '$name اب آپ کے رابطوں میں ہیں۔';
  }

  @override
  String get linkedGroupAskSent => 'آپ کے فون کو بھیج دیا۔ فون کے گروپ بنانے کے بعد وہ یہاں دکھے گا۔';

  @override
  String get linkedChangeAskSent => 'آپ کے فون کو بھیج دیا۔ فون کے تبدیلی کرنے کے بعد وہ یہاں دکھے گی۔';

  @override
  String linkedGroupMade(String name) {
    return '$name اب آپ کے گروپس میں ہے۔';
  }

  @override
  String get linkedRemoveOnPhone => 'لوگوں کو اپنے فون پر ہٹائیں۔';

  @override
  String get groupMadeFromComputer => 'آپ کے کمپیوٹر سے بنایا گیا۔';

  @override
  String groupMadeFromNamed(String name) {
    return '$name سے بنایا گیا۔';
  }

  @override
  String get tipsTitle => 'Kryfo کے ساتھ تعاون کریں';

  @override
  String get tipsHeadline => 'Kryfo کو *سب کے لیے مفت* رکھیں';

  @override
  String get tipsLine => 'نہ اشتہار، نہ سرمایہ کار، نہ اکاؤنٹس۔ ٹپ سرورز اور Kryfo پر کام کا خرچ اٹھانے میں مدد کرتی ہے۔';

  @override
  String get tipsLeave => 'ٹپ دیں';

  @override
  String get tipsYours => 'آپ کی';

  @override
  String get tipsAsking => 'Google Play سے قیمتیں پوچھی جا رہی ہیں';

  @override
  String get tipsBadgeOnly => 'ٹپ سے آپ کو حامی بیج ملتا ہے اور کچھ نہیں۔ Kryfo میں سب کچھ سب کے لیے مفت رہتا ہے، بیج ہو یا نہ ہو۔';

  @override
  String get tipsThroughPlay => 'ادائیگی Google Play سے ہوتی ہے۔ ہم آپ کے کارڈ کی تفصیلات یا نام کبھی نہیں دیکھتے۔';

  @override
  String get tipsBadgeStays => 'بیج اسی فون پر رہتا ہے۔ میں میں آپ طے کرتے ہیں کہ یہ دکھے یا نہیں اور آپ کے رابطے اسے دیکھیں یا نہیں۔';

  @override
  String get tipsRestore => 'میرا بیج بحال کریں';

  @override
  String get tipsRestoreLine => 'پہلے ٹپ دی تھی؟ اسی Google اکاؤنٹ میں سائن ان کسی بھی فون پر آپ کا بیج واپس آ جاتا ہے۔';

  @override
  String tipsRestored(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'آپ کا حامی بیج واپس آ گیا',
        'patron': 'آپ کا سرپرست بیج واپس آ گیا',
        'guardian': 'آپ کا نگہبان بیج واپس آ گیا',
        'other': 'آپ کا حامی بیج واپس آ گیا',
      },
    );
    return '$_temp0';
  }

  @override
  String get tipsNothingToRestore => 'اس Google اکاؤنٹ پر ابھی کوئی ٹپ نہیں';

  @override
  String get tipsUnavailable => 'ٹپس Google Play سے ہوتی ہیں۔ جب اس فون پر Google Play کام کرے تو یہ یہاں دکھیں گی۔';

  @override
  String get tipsSoon => 'ٹپس جلد یہاں کھلیں گی۔';

  @override
  String get tipsPending => 'Google Play ابھی آپ کی ادائیگی مکمل کر رہا ہے۔ ادائیگی ہوتے ہی آپ کا بیج آ جائے گا۔';

  @override
  String get tipsFailed => 'Google Play نے ادائیگی مکمل نہیں کی۔ تھوڑی دیر میں دوبارہ کوشش کریں۔';

  @override
  String get tipsThanks => 'شکریہ';

  @override
  String tipsGranted(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'اب آپ کے پاس حامی بیج ہے۔ اس سے اور کچھ نہیں کھلتا: Kryfo میں سب کچھ سب کے لیے مفت رہتا ہے۔',
        'patron': 'اب آپ کے پاس سرپرست بیج ہے۔ اس سے اور کچھ نہیں کھلتا: Kryfo میں سب کچھ سب کے لیے مفت رہتا ہے۔',
        'guardian': 'اب آپ کے پاس نگہبان بیج ہے۔ اس سے اور کچھ نہیں کھلتا: Kryfo میں سب کچھ سب کے لیے مفت رہتا ہے۔',
        'other': 'اب آپ کے پاس حامی بیج ہے۔ اس سے اور کچھ نہیں کھلتا: Kryfo میں سب کچھ سب کے لیے مفت رہتا ہے۔',
      },
    );
    return '$_temp0';
  }

  @override
  String tipsKept(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'ٹپ کا شکریہ۔ آپ کا اونچا بیج، حامی، برقرار ہے۔',
        'patron': 'ٹپ کا شکریہ۔ آپ کا اونچا بیج، سرپرست، برقرار ہے۔',
        'guardian': 'ٹپ کا شکریہ۔ آپ کا اونچا بیج، نگہبان، برقرار ہے۔',
        'other': 'ٹپ کا شکریہ۔ آپ کا اونچا بیج، حامی، برقرار ہے۔',
      },
    );
    return '$_temp0';
  }

  @override
  String get tipsProfileCard => 'Kryfo کو آزاد رکھنے کے لیے ٹپ دیں';

  @override
  String chatDeviceLinked(Object name) {
    return '$name نے نئی ڈیوائس منسلک کی';
  }

  @override
  String chatDeviceRemoved(Object name) {
    return '$name نے ایک ڈیوائس ہٹائی';
  }

  @override
  String chatDeviceListUnchecked(Object name) {
    return '$name کی ڈیوائسز کی فہرست جانچی نہیں جا سکی';
  }

  @override
  String get notesDropToKeep => 'رکھنے کے لیے یہاں چھوڑیں';

  @override
  String get notesKeepAnything => 'یہاں الفاظ، تصویریں اور فائلیں رکھیں۔ یہ آپ کی سب ڈیوائسز پر دکھتی ہیں۔';

  @override
  String get notesGoneEverywhere => 'یہ آپ کی سب ڈیوائسز سے ہمیشہ کے لیے ختم ہو جائے گا۔';

  @override
  String get notesDeleteAllEverywhere => 'ہر نوٹ آپ کی سب ڈیوائسز سے ہمیشہ کے لیے ختم ہو جائے گا۔';

  @override
  String get notesDeleteAllHereOnly => 'ہر نوٹ صرف اس ڈیوائس سے ختم ہوگا۔ آپ کا فون انہیں رکھتا ہے۔';

  @override
  String get notesAddItem => 'تصویر یا فائل شامل کریں';

  @override
  String get notesVoiceNotKept => 'آپ کا صوتی نوٹ نہیں رکھا جا سکا';

  @override
  String get handleOlderKryfo => 'وہ پرانا Kryfo استعمال کرتے ہیں۔ انہیں اپ ڈیٹ کرنے کا کہیں، پھر شامل کریں۔';

  @override
  String groupMemberNeedsUpdate(Object name) {
    return '$name پرانا Kryfo استعمال کرتے ہیں۔ یہاں پیغامات پانے کے لیے انہیں اپ ڈیٹ کرنا ہوگا۔';
  }

  @override
  String get groupMembersNeedUpdate => 'کچھ ارکان پرانا Kryfo استعمال کرتے ہیں۔ یہاں پیغامات پانے کے لیے انہیں اپ ڈیٹ کرنا ہوگا۔';

  @override
  String get onboardingAlwaysOnNotice => 'Kryfo بند ہونے پر پیغامات آنے کے لیے Android کو ایک خاموش اطلاع چاہیے جو موجود رہے۔';

  @override
  String get toolsSendToAChat => 'کسی چیٹ میں بھیجیں';

  @override
  String get toolsOneFileAtATime => 'ایک وقت میں ایک فائل';

  @override
  String get toolsLockThisFile => 'یہ فائل لاک کریں';

  @override
  String get toolsLockThisFileLine => 'Kryfo اسے پاس ورڈ سے لاک کر سکتا ہے، تاکہ صرف وہی کھول سکے جو پاس ورڈ جانتا ہو۔';

  @override
  String get toolsDropHere => 'کسی ٹول میں کھولنے کے لیے فائل یہاں چھوڑیں';

  @override
  String get toolsCopyPicture => 'تصویر کاپی کریں';

  @override
  String get toolsPictureCopied => 'تصویر کاپی ہو گئی';

  @override
  String get toolsCouldNotCopy => 'تصویر کاپی نہیں ہو سکی';

  @override
  String get cleanNotYetHere => 'یہ تصویر ابھی یہاں صاف نہیں ہو سکتی';

  @override
  String get cleanNotYetHereLine => 'ایک آنے والی اپ ڈیٹ کمپیوٹر پر ایسی تصویریں صاف کرے گی۔ آپ کی تصویر بالکل ویسی ہے جیسی تھی۔';

  @override
  String get deskLinkRowHint => 'اپنے فون کا Kryfo یہاں استعمال کریں';

  @override
  String get deskLinkHead => 'اپنے فون کا Kryfo یہاں استعمال کریں';

  @override
  String get deskLinkLine => 'پھر یہ کمپیوٹر آپ کے فون کی چیٹس اور رابطے دکھاتا ہے اور آپ کی طرف سے بھیجتا ہے۔';

  @override
  String get deskLinkGoesTitle => 'پہلے یہ کمپیوٹر مٹایا جائے گا';

  @override
  String get deskLinkGoesLine => 'اس کمپیوٹر کی اپنی پہچان، چیٹس اور رابطے ہٹا دیے جائیں گے۔ چھپی چیٹس، نقلی ایپ اور اپنے لیے نوٹ بھی ختم ہو جائیں گے۔ اپنے فولڈرز میں سیو کی گئی فائلیں رہیں گی۔';

  @override
  String get deskLinkBackupRow => 'پہلے بیک اپ لیں';

  @override
  String get deskLinkBackupHint => 'اس کمپیوٹر کی چیٹس ایک فائل میں رکھتا ہے، 12 یا زیادہ حروف کے پاس فریز کے تحت';

  @override
  String get deskLinkConfirmLine => 'اس کمپیوٹر کی پہچان اور چیٹس مٹا دی جائیں گی۔ پھر Kryfo اسکین کرنے کے کوڈ کے ساتھ دوبارہ کھلے گا۔';

  @override
  String get deskLinkConfirmYes => 'مٹائیں اور منسلک کریں';

  @override
  String get deskLinkReplace => 'اس کمپیوٹر کی پہچان بدلیں';

  @override
  String get deskLinkErasing => 'یہ کمپیوٹر مٹایا جا رہا ہے';

  @override
  String get deskLinkErasingLine => 'Kryfo تھوڑی دیر میں اسکین کرنے کے کوڈ کے ساتھ دوبارہ کھلے گا۔';

  @override
  String get deskLinkNotStarted => 'منسلک کرنا شروع نہیں ہو سکا۔ بعد میں دوبارہ کوشش کریں۔';

  @override
  String get settingsLinkedToYourPhone => 'آپ کے فون سے منسلک';

  @override
  String get settingsLinkedPhoneHint => 'بیک اپ اور دعوتیں فون پر رہتی ہیں';

  @override
  String get settingsUnlinkComputer => 'یہ کمپیوٹر الگ کریں';

  @override
  String get settingsUnlinkComputerTitle => 'یہ کمپیوٹر الگ کریں؟';

  @override
  String get settingsUnlinkComputerLine => 'اس کمپیوٹر کی چیٹس ہٹا دی جائیں گی۔ آپ کا فون سب کچھ رکھتا ہے۔';

  @override
  String get metaReaderColourProfileName => 'رنگ پروفائل کا نام';

  @override
  String get cleanPixelMarksStay => 'خود پکسلز میں چھپے نشان، جیسے تصویر بنانے والے ٹولز کے چھپے واٹر مارک، اور جو کچھ تصویر میں نظر آتا ہے، جیسا ہے ویسا رہتا ہے۔';

  @override
  String translateOfferDownload(Object language, Object size) {
    return '$language ڈاؤن لوڈ کریں ($size)؟';
  }

  @override
  String translateLineDownloading(Object language) {
    return '$language ڈاؤن لوڈ ہو رہی ہے…';
  }

  @override
  String translateLineWaitsWifi(Object language) {
    return '$language ڈاؤن لوڈ کرنے کے لیے Wi-Fi کا انتظار';
  }

  @override
  String translateLineNotYet(Object language) {
    return '$language کے لیے پیغام کا ترجمہ ابھی دستیاب نہیں';
  }

  @override
  String get translateWaitsWifi => 'Wi-Fi کا انتظار۔ یہ فون Wi-Fi پر آتے ہی ڈاؤن لوڈ خود شروع ہو جائے گا۔';

  @override
  String get translateWaitsWifiDesk => 'Wi-Fi کا انتظار۔ یہ کمپیوٹر Wi-Fi پر آتے ہی ڈاؤن لوڈ خود شروع ہو جائے گا۔';

  @override
  String get translateWaitsWifiShort => 'Wi-Fi کا انتظار';

  @override
  String get translateWaitingTor => 'Tor کا انتظار';

  @override
  String get translateStalled => 'ایک منٹ سے کچھ نہیں آیا۔ کوشش جاری ہے۔';

  @override
  String translatePackLineTwo(Object language, Object other, Object size) {
    return 'پیغامات کا ترجمہ اسی فون پر ہوتا ہے اور وہ کبھی باہر نہیں جاتے۔ اس کے لیے $language اور $other کے زبان پیک چاہئیں، کل تقریباً $size، Tor کے ذریعے ایک بار ڈاؤن لوڈ۔';
  }

  @override
  String translatePackLineTwoDesk(Object language, Object other, Object size) {
    return 'پیغامات کا ترجمہ اسی کمپیوٹر پر ہوتا ہے اور وہ کبھی باہر نہیں جاتے۔ اس کے لیے $language اور $other کے زبان پیک چاہئیں، کل تقریباً $size، Tor کے ذریعے ایک بار ڈاؤن لوڈ۔';
  }

  @override
  String translatePackLineTwoFast(Object language, Object other, Object size) {
    return 'پیغامات کا ترجمہ اسی فون پر ہوتا ہے اور وہ کبھی باہر نہیں جاتے۔ اس کے لیے $language اور $other کے زبان پیک چاہئیں، کل تقریباً $size، ہمارے سرور سے ایک بار ڈاؤن لوڈ۔';
  }

  @override
  String translatePackLineTwoFastDesk(Object language, Object other, Object size) {
    return 'پیغامات کا ترجمہ اسی کمپیوٹر پر ہوتا ہے اور وہ کبھی باہر نہیں جاتے۔ اس کے لیے $language اور $other کے زبان پیک چاہئیں، کل تقریباً $size، ہمارے سرور سے ایک بار ڈاؤن لوڈ۔';
  }

  @override
  String get translateLanguagesHint => 'ہر ایک ایک بار ڈاؤن لوڈ ہوتی ہے، پھر اسی فون پر ترجمہ کرتی ہے';

  @override
  String get translateLanguagesHintDesk => 'ہر ایک ایک بار ڈاؤن لوڈ ہوتی ہے، پھر اسی کمپیوٹر پر ترجمہ کرتی ہے';

  @override
  String get translateSuggested => 'تجویز کردہ';

  @override
  String get translateMoreLanguages => 'مزید زبانیں';

  @override
  String get translateWaysBoth => 'انگریزی میں اور انگریزی سے';

  @override
  String get translateWaysInto => 'صرف انگریزی میں ترجمہ کرتی ہے';

  @override
  String get translateWaysFrom => 'صرف انگریزی سے ترجمہ کرتی ہے';

  @override
  String get translateGet => 'ڈاؤن لوڈ';

  @override
  String get translateRemove => 'ہٹائیں';

  @override
  String translateRemoveTitle(Object language) {
    return '$language ہٹائیں؟';
  }

  @override
  String translateRemoveLine(Object size) {
    return 'اس سے $size خالی ہوگا۔ اس کے ساتھ سیو کیے گئے ترجمے بھی ڈیلیٹ ہوں گے۔ آپ اسے کسی بھی وقت دوبارہ ڈاؤن لوڈ کر سکتے ہیں۔';
  }

  @override
  String get translateResumeShort => 'جاری رکھیں';

  @override
  String get translateTagApp => 'ایپ کی زبان';

  @override
  String get translateTagRead => 'آپ پڑھتے ہیں';

  @override
  String get chatInboxAnswerFromPhone => 'اس چیٹ کا جواب اپنے فون سے دیں۔';

  @override
  String get chatInboxSendsWhenPhoneOnline => 'آپ کا فون آن لائن ہونے پر بھیجا جائے گا۔';

  @override
  String get chatInboxFilesFromPhone => 'فائلیں اپنے فون سے بھیجیں۔';

  @override
  String get devicesManyAnswersNotice => 'اپنا کمپیوٹر دیکھیں';

  @override
  String devicesManyAnswersLine(String name, String count) {
    return '$name نے ایک گھنٹے میں $count سے زیادہ جواب بھیجنے کی کوشش کی۔ اگر یہ آپ نہیں تھے تو اسے ہٹا دیں۔';
  }

  @override
  String devicesManyDeletesLine(String name, String count) {
    return '$name نے ایک گھنٹے میں آپ کے $count سے زیادہ پیغامات مٹانے کی کوشش کی۔ اگر یہ آپ نہیں تھے تو اسے ہٹا دیں۔';
  }

  @override
  String get fileViewInKryfo => 'Kryfo میں دیکھیں';

  @override
  String get fileOpenWith => 'اس کے ساتھ کھولیں…';

  @override
  String get fileOpenWithNote => 'دوسری ایپ یہ فائل دیکھ سکتی ہے۔ تب تک Kryfo اسے انکرپٹڈ رکھتا ہے۔';

  @override
  String get fileOtherAppKeepsCopy => 'دوسری ایپ ایک کاپی رکھ لیتی ہے۔';

  @override
  String fileFrom(String name) {
    return '$name کی طرف سے';
  }

  @override
  String fileLines(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n لائنیں',
      one: '$n لائن',
    );
    return '$_temp0';
  }

  @override
  String get fileNotWords => 'یہ فائل متن نہیں ہے۔ آپ اسے سیو کر سکتے ہیں یا کسی اور ایپ میں کھول سکتے ہیں۔';

  @override
  String fileShowsFirst(String size) {
    return 'یہ پہلا $size دکھا رہا ہے۔ پوری پڑھنے کے لیے فائل سیو کریں۔';
  }

  @override
  String filePages(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n صفحات',
      one: '$n صفحہ',
    );
    return '$_temp0';
  }

  @override
  String filePageOf(String page, String total) {
    return '$page / $total';
  }

  @override
  String filePage(String page) {
    return 'صفحہ $page';
  }

  @override
  String get fileSearchIn => 'فائل میں تلاش کریں';

  @override
  String get fileSearchHint => 'اس PDF میں الفاظ تلاش کریں';

  @override
  String get fileCopyOutside => 'ایک کاپی Kryfo سے باہر محفوظ ہوتی ہے۔';

  @override
  String fileSheets(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n شیٹس',
      one: '$n شیٹ',
    );
    return '$_temp0';
  }

  @override
  String fileSlides(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n سلائیڈز',
      one: '$n سلائیڈ',
    );
    return '$_temp0';
  }

  @override
  String get fileFindHint => 'اس فائل میں تلاش کریں';

  @override
  String fileTableRows(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n قطاریں',
      one: '$n قطار',
    );
    return '$_temp0';
  }

  @override
  String get fileShowTable => 'جدول کی شکل میں دکھائیں';

  @override
  String get fileShowText => 'متن کی شکل میں دکھائیں';

  @override
  String fileTableRow(String n) {
    return 'قطار $n';
  }

  @override
  String fileTableShowsRows(String n) {
    return 'یہ پہلی $n قطاریں دکھا رہا ہے۔ کوئی اور ایپ سب کھول سکتی ہے۔';
  }

  @override
  String fileTableShowsColumns(String n) {
    return 'یہ پہلے $n کالم دکھا رہا ہے۔ کوئی اور ایپ سب کھول سکتی ہے۔';
  }

  @override
  String get filePictureNotHere => 'Kryfo یہ تصویر یہاں نہیں دکھا سکتا۔ آپ اسے سیو کر سکتے ہیں یا کسی اور ایپ میں کھول سکتے ہیں۔';

  @override
  String get fileSvgSimple => 'سادہ شکل میں دکھائی گئی ہے۔ کوئی اور ایپ ہر تفصیل دکھا سکتی ہے۔';

  @override
  String get fileZoomIn => 'زوم ان';

  @override
  String get fileZoomOut => 'زوم آؤٹ';

  @override
  String get filePdfLocked => 'اس PDF پر پاس ورڈ ہے۔ پڑھنے کے لیے اسے کسی اور ایپ میں کھولیں۔';

  @override
  String get filePdfUnreadable => 'Kryfo یہ PDF نہیں دکھا سکتا۔ آپ اسے سیو کر سکتے ہیں یا کسی اور ایپ میں کھول سکتے ہیں۔';

  @override
  String get soundOpenPlayer => 'پلیئر کھولتا ہے';

  @override
  String get soundSpeed => 'چلانے کی رفتار';

  @override
  String get soundClosePlayer => 'پلیئر بند کریں';

  @override
  String get soundPlayingInKryfo => 'Kryfo میں چل رہا ہے';

  @override
  String get soundBack15 => '15 سیکنڈ پیچھے';

  @override
  String get soundForward15 => '15 سیکنڈ آگے';

  @override
  String get soundRepeat => 'دہرائیں';

  @override
  String get soundUpNext => 'اگلا';

  @override
  String soundVoiceFrom(String name) {
    return '$name کا صوتی پیغام';
  }

  @override
  String get sendSheetTo => 'بھیجیں';

  @override
  String get sendSheetCleaned => 'بھیجنے سے پہلے صاف کیا جاتا ہے';

  @override
  String get sendSheetCleanedSome => 'تصویریں اور ویڈیوز صاف کی جاتی ہیں';

  @override
  String get sendSheetFiles => 'فائلیں';

  @override
  String get sendSheetRecent => 'حالیہ';

  @override
  String get sendSheetChoosePhotos => 'تصویریں اور ویڈیوز چنیں';

  @override
  String get sendSheetBrowseFiles => 'اس فون کی سب فائلیں دیکھیں';

  @override
  String get sendSheetNoRecent => 'جو فائلیں آپ اپنی چیٹس میں بھیجتے اور وصول کرتے ہیں وہ یہاں دکھتی ہیں۔';

  @override
  String sendSheetChosen(String n) {
    return 'چنا گیا، نمبر $n';
  }

  @override
  String get sendSheetAsFile => 'فائل کے طور پر بھیجیں';

  @override
  String get sendSheetAsFileLine => 'اصل معیار، کوئی کمپریشن نہیں';

  @override
  String sendSheetSend(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n بھیجیں',
      one: '$n بھیجیں',
    );
    return '$_temp0';
  }

  @override
  String sharedWith(String name) {
    return '$name کے ساتھ شیئر کیا گیا';
  }

  @override
  String sharedIn(String name) {
    return '$name میں شیئر کیا گیا';
  }

  @override
  String get sharedTabMedia => 'میڈیا';

  @override
  String get sharedTabFiles => 'فائلیں';

  @override
  String get sharedTabVoice => 'آواز';

  @override
  String get sharedTabLinks => 'لنکس';

  @override
  String get sharedNoPhotos => 'اس چیٹ میں بھیجی گئی تصویریں یہاں دکھتی ہیں۔';

  @override
  String get sharedNoFiles => 'اس چیٹ میں بھیجی گئی فائلیں یہاں دکھتی ہیں۔';

  @override
  String get sharedNoVoice => 'اس چیٹ میں بھیجے گئے صوتی پیغامات یہاں دکھتے ہیں۔';

  @override
  String get sharedNoLinks => 'اس چیٹ میں بھیجے گئے لنکس یہاں دکھتے ہیں۔';

  @override
  String get sharedYourVoice => 'آپ کا صوتی پیغام';

  @override
  String get sharedOpensLink => 'لنک کسی اور ایپ میں کھولتا ہے';

  @override
  String voiceSpeedLabel(String speed) {
    return '${speed}x';
  }

  @override
  String voiceSpeedA11y(String speed) {
    return 'چلانے کی رفتار $speed';
  }

  @override
  String voiceSeekValue(String at, String total) {
    return '$total میں سے $at';
  }

  @override
  String get chatReactHeart => 'دل سے ردعمل دیں';

  @override
  String get homeDraftLabel => 'مسودہ:';

  @override
  String homeDraftA11y(String text) {
    return 'مسودہ: $text';
  }

  @override
  String handleSuggestFree(String handle) {
    return '@$handle خالی ہے، یہ لیں';
  }

  @override
  String get notifRequestsChannel => 'پیغام کی درخواستیں';

  @override
  String get notifRequestsChannelLine => 'ان لوگوں کے پہلے پیغامات جنہیں آپ نے ابھی شامل نہیں کیا';

  @override
  String get notifRequestPopups => 'پیغام کی درخواستوں کے پاپ اپ';

  @override
  String get notifRequestPopupsHint => 'آن ہو تو نئی درخواست آواز کے ساتھ پاپ اپ ہوتی ہے۔ بند ہو تو یہ خاموشی سے آپ کی اطلاعات میں انتظار کرتی ہے۔';

  @override
  String homeGroupLine(String name, String preview) {
    return '$name: $preview';
  }

  @override
  String get bannerOpen => 'چیٹ کھولیں';

  @override
  String bannerOpenWith(String name) {
    return '$name کے ساتھ چیٹ کھولیں';
  }

  @override
  String bannerNewMessages(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString نئے پیغامات',
      one: '$countString نیا پیغام',
    );
    return '$_temp0';
  }

  @override
  String get composerSendSilent => 'آواز کے بغیر بھیجیں';

  @override
  String get composerSendHoldHint => 'مزید اختیارات کے لیے دبائے رکھیں';

  @override
  String get homeGroupShotsLine => 'پیغام';

  @override
  String get autoGetFilesWait => 'فائلیں آپ کے ٹیپ کرنے پر ڈاؤن لوڈ ہوتی ہیں۔';

  @override
  String fileSetGetAll(String size) {
    return 'سب لیں · $size';
  }

  @override
  String fileSetGetting(String done, String total) {
    return '$total میں سے $done لیے جا رہے ہیں';
  }

  @override
  String fileUntil(String date) {
    return '$date تک';
  }

  @override
  String trayToSend(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n بھیجنے کے لیے',
    );
    return '$_temp0';
  }

  @override
  String get trayHint => 'نام بدلنے کے لیے فائل کو دبائے رکھیں۔ ہر فائل بھیجنے سے پہلے صاف کی جاتی ہے۔';

  @override
  String get trayHintSome => 'نام بدلنے کے لیے فائل کو دبائے رکھیں۔ تصویریں اور ویڈیوز صاف کی جاتی ہیں۔ دوسری فائلیں جیسی ہیں ویسی جاتی ہیں۔';

  @override
  String get trayTimeSoon => 'Tor سے ایک منٹ سے کم';

  @override
  String trayTimeMinutes(String n) {
    return 'Tor سے تقریباً $n منٹ';
  }

  @override
  String get trayTimeSoonDirect => 'ایک منٹ سے کم';

  @override
  String trayTimeMinutesDirect(String n) {
    return 'تقریباً $n منٹ';
  }

  @override
  String get torNeedsTrying => 'Tor کنکشن درکار ہے، کوشش جاری ہے…';

  @override
  String trayMost(String size) {
    return 'ہر فائل زیادہ سے زیادہ $size';
  }

  @override
  String get trayRenameHint => 'نام بدلنے کے لیے دبائے رکھیں';

  @override
  String get trayRenameTitle => 'فائل کا نام بدلیں';

  @override
  String get traySpoiler => 'اسپوائلر';

  @override
  String get filesSearchHint => 'نام سے فائلیں تلاش کریں';

  @override
  String get filesClearSearch => 'تلاش صاف کریں';

  @override
  String get filesAllTypes => 'سب اقسام';

  @override
  String get filesTypeTitle => 'اس قسم کی فائلیں دکھائیں';

  @override
  String get filesTypeDocs => 'دستاویزات';

  @override
  String get filesTypeCode => 'کوڈ اور متن';

  @override
  String get filesTypeAudio => 'آڈیو';

  @override
  String get filesTypeVideo => 'ویڈیوز';

  @override
  String get filesTypeArchives => 'آرکائیوز';

  @override
  String get filesTypeOther => 'دوسری فائلیں';

  @override
  String get filesFromAnyone => 'کسی کی طرف سے بھی';

  @override
  String filesFrom(String name) {
    return 'کی طرف سے: $name';
  }

  @override
  String get filesFromTitle => 'کس کی فائلیں دکھائیں';

  @override
  String get filesSomeone => 'ایک رکن';

  @override
  String get filesNewest => 'نئی پہلے';

  @override
  String get filesOldest => 'پرانی پہلے';

  @override
  String get filesLargest => 'بڑی پہلے';

  @override
  String get filesOrderTitle => 'فائلیں ترتیب دیں';

  @override
  String get filesOnPhone => 'اس فون پر';

  @override
  String filesCount(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n فائلیں',
      one: '$n فائل',
    );
    return '$_temp0';
  }

  @override
  String get filesNoMatch => 'کوئی اور نام یا فلٹر آزمائیں۔';

  @override
  String get filesOpen => 'کھولیں';

  @override
  String get filesShowInChat => 'چیٹ میں دکھائیں';

  @override
  String get spoilerLabel => 'اسپوائلر تصویر';

  @override
  String get spoilerTapToSee => 'دیکھنے کے لیے ٹیپ کریں';

  @override
  String get selectStart => 'منتخب کریں';

  @override
  String get selectDone => 'انتخاب ختم کریں';

  @override
  String selectCount(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n منتخب',
    );
    return '$_temp0';
  }

  @override
  String get filesRemoveDownload => 'ڈاؤن لوڈ ہٹائیں';

  @override
  String get filesRemoveDownloadLine => 'اس سے اس فون پر اس کی جگہ خالی ہو جاتی ہے۔ پیغام رہتا ہے۔ فائل دوبارہ ڈاؤن لوڈ نہیں ہو سکتی: ضرورت ہو تو دوبارہ بھیجنے کا کہیں۔';

  @override
  String get filesRemoveDownloadYes => 'ہٹائیں';

  @override
  String get fileNotHere => 'اس فون سے ہٹا دی گئی';

  @override
  String sendSheetDiscardTitle(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n فائلیں چھوڑ دیں؟',
      one: '$n فائل چھوڑ دیں؟',
    );
    return '$_temp0';
  }

  @override
  String get sendSheetDiscardLine => 'ابھی کچھ نہیں بھیجا گیا۔';

  @override
  String get sendSheetDiscard => 'چھوڑ دیں';

  @override
  String get sendSheetKeep => 'رکھیں';

  @override
  String get fileDocUnreadable => 'یہ دستاویز یہاں نہیں دکھائی جا سکتی۔ آپ اسے سیو کر سکتے ہیں یا کسی اور ایپ میں کھول سکتے ہیں۔';

  @override
  String get fileDocCut => 'اس دستاویز کا باقی حصہ یہاں دکھانے کے لیے بہت لمبا ہے۔';

  @override
  String get mediaProgressPreparingNow => 'تیاری';

  @override
  String get mediaProgressFinishing => 'مکمل ہو رہا ہے';

  @override
  String archiveMore(String n) {
    return '+ $n اور';
  }

  @override
  String archiveUnpacked(String size) {
    return 'کھلنے پر $size';
  }

  @override
  String get archiveProtected => 'پاس ورڈ والا';

  @override
  String get settingsShareMenu => 'شیئر مینو میں چیٹس دکھائیں';

  @override
  String get settingsShareMenuHint => 'کسی اور ایپ سے شیئر کرتے وقت آپ کی حالیہ چیٹس نام سے دکھتی ہیں۔';

  @override
  String get settingsShareMenuHintLocked => 'آپ کی حالیہ چیٹس دوسری ایپس کے شیئر مینو میں نام سے صرف تب دکھتی ہیں جب Kryfo ان لاک ہو۔';

  @override
  String get settingsShareMenuDisguised => 'جب تک Kryfo کوئی اور آئیکن لگائے ہو، آپ کی چیٹس شیئر مینو سے باہر رہتی ہیں۔';

  @override
  String get connCheckTitle => 'میرا کنکشن جانچیں';

  @override
  String get connCheckLine => 'شیئر ہونے والی ہر چیز یہی ہے: یہاں Tor کیسے باہر نکلتا ہے، کتنا وقت لگا اور کیا نہیں پہنچا۔ نہ IP پتہ، نہ مقام، نہ بریج لائنیں، نہ کچھ ایسا جو آپ کی ڈیوائس کو پہچانے۔ جب تک آپ کاپی یا بھیجیں نہیں، کچھ باہر نہیں جاتا۔';

  @override
  String get connCheckEnglish => 'جانچ انگریزی میں ہے، تاکہ ہر جگہ ایک جیسی پڑھی جائے۔';

  @override
  String get connCheckAgain => 'دوبارہ جانچیں';

  @override
  String get connCheckSend => 'Marios کو بھیجیں';

  @override
  String get storyRow => 'اپنی کہانی شیئر کریں';

  @override
  String get storyHint => 'آپ Kryfo کیوں استعمال کرتے ہیں، اپنے الفاظ میں۔ کہانیاں صرف آپ کی رضامندی سے شیئر ہوتی ہیں۔';

  @override
  String get storyHintAnon => 'آپ Kryfo کیوں استعمال کرتے ہیں، اپنے الفاظ میں۔ آپ گمنام طور پر لکھ سکتے ہیں، اور کہانیاں صرف آپ کی رضامندی سے شیئر ہوتی ہیں۔';

  @override
  String get storyTemplate => 'میں Kryfo کیوں استعمال کرتا/کرتی ہوں:\n\nجہاں میں رہتا/رہتی ہوں وہاں کیا بلاک ہے:\n\nعلاقہ (اختیاری):\n';

  @override
  String get chatFindingMessage => 'پیغام تلاش ہو رہا ہے';

  @override
  String get chatMessageGone => 'وہ پیغام اب نہیں رہا۔';

  @override
  String get gifFavTab => 'پسندیدہ';

  @override
  String get gifFavAdd => 'پسندیدہ میں شامل کریں';

  @override
  String get gifFavAdded => 'پسندیدہ میں شامل ہو گیا';

  @override
  String get gifFavCouldNotAdd => 'پسندیدہ میں شامل نہیں ہو سکا۔ دوبارہ کوشش کریں۔';

  @override
  String get gifFavRemove => 'پسندیدہ سے ہٹائیں';

  @override
  String get gifFavRemoved => 'پسندیدہ سے ہٹا دیا';

  @override
  String get gifFavEdit => 'پسندیدہ میں ترمیم کریں';

  @override
  String get gifFavEditTitle => 'آپ کے *پسندیدہ*';

  @override
  String get gifFavEditHint => 'ترتیب بدلنے کے لیے دبا کر کھینچیں۔ ہٹانے کے لیے کراس پر ٹیپ کریں۔';

  @override
  String get gifFavKept => 'اس فون پر انکرپٹڈ رکھا گیا۔ GIF تلاش کے بغیر کام کرتا ہے۔';

  @override
  String get gifFavKeptDesk => 'اس کمپیوٹر پر انکرپٹڈ رکھا گیا۔ GIF تلاش کے بغیر کام کرتا ہے۔';

  @override
  String get gifFavEmptyTitle => 'ابھی کوئی پسندیدہ نہیں';

  @override
  String get gifFavEmptyLine => 'یہاں شامل کرنے کے لیے کسی چیٹ میں یا GIF میں کوئی GIF دبائے رکھیں۔';

  @override
  String get gifFavMoveEarlier => 'پہلے لے جائیں';

  @override
  String get gifFavMoveLater => 'بعد میں لے جائیں';

  @override
  String gifFavTileA11y(String number) {
    return 'پسندیدہ GIF $number';
  }

  @override
  String get groupPhotoRowHint => 'گروپ میں سب اسے دیکھتے ہیں';

  @override
  String get groupPhotoYouChanged => 'آپ نے گروپ کی تصویر بدلی';

  @override
  String groupPhotoTheyChanged(String name) {
    return '$name نے گروپ کی تصویر بدلی';
  }

  @override
  String get groupPhotoYouRemoved => 'آپ نے گروپ کی تصویر ہٹائی';

  @override
  String groupPhotoTheyRemoved(String name) {
    return '$name نے گروپ کی تصویر ہٹائی';
  }

  @override
  String get docTraceNames => 'مصنفین کے نام';

  @override
  String get docTraceDates => 'تاریخیں';

  @override
  String get docTraceApp => 'ایپ اور ڈیوائس کے نام';

  @override
  String get docTraceHistory => 'ترمیم کی تاریخ';

  @override
  String get docTracePaths => 'فولڈر کے راستے';

  @override
  String get docTracePreview => 'پری ویو تصویر';

  @override
  String get docTraceTags => 'گانے کی تفصیلات';

  @override
  String get docTracePhotoDetails => 'تصویر کی تفصیلات';

  @override
  String get docTraceOther => 'دیگر چھپی تفصیلات';

  @override
  String get docListSep => '، ';

  @override
  String docCleanedLine(String list) {
    return 'بھیجنے سے پہلے صاف کیا گیا: $list';
  }

  @override
  String get docSendAsItIsTitle => 'جیسی ہے ویسی بھیجیں؟';

  @override
  String get docCantCleanLine => 'Kryfo یہ فائل صاف نہیں کر سکتا۔ یہ بالکل جیسی ہے ویسی جائے گی۔';

  @override
  String get docCantCleanLocked => 'یہ پاس ورڈ سے بند ہے، اس لیے Kryfo اسے صاف نہیں کر سکتا۔ یہ بالکل جیسی ہے ویسی جائے گی۔';

  @override
  String get docCantCleanSigned => 'اس پر دستخط ہیں، اور صاف کرنے سے دستخط ٹوٹ جائیں گے۔ یہ بالکل جیسی ہے ویسی جائے گی۔';

  @override
  String get docCantCleanPhoto => 'Kryfo یہ تصویر صاف نہیں کر سکتا۔ یہ بالکل جیسی ہے ویسی جائے گی۔';

  @override
  String get docSendAsItIs => 'جیسی ہے ویسی بھیجیں';

  @override
  String get deskBarMinimize => 'چھوٹا کریں';

  @override
  String get deskBarMaximize => 'بڑا کریں';

  @override
  String get deskBarRestore => 'پہلے سائز پر لائیں';

  @override
  String get appearanceSystemBar => 'سسٹم کا ٹائٹل بار استعمال کریں';

  @override
  String get appearanceSystemBarHint => 'اگلی بار Kryfo شروع ہونے پر لاگو ہوگا';

  @override
  String get reactHeart => 'دل';

  @override
  String get reactThumbsUp => 'انگوٹھا اوپر';

  @override
  String get reactLaughing => 'ہنسی';

  @override
  String get reactSurprised => 'حیرانی';

  @override
  String get reactSad => 'اداسی';

  @override
  String get reactFire => 'آگ';

  @override
  String get reactFokia => 'Fokia';

  @override
  String reactYours(String name) {
    return '$name، آپ کا';
  }

  @override
  String get reactHoldHint => 'بڑا اثر چلائیں';

  @override
  String reactChipYours(String name, String count) {
    return '$name، $count، آپ کا بھی۔ واپس لینے کے لیے ٹیپ کریں';
  }

  @override
  String reactChipTheirs(String name, String count) {
    return '$name، $count۔ اپنا شامل کرنے کے لیے ٹیپ کریں';
  }

  @override
  String get fmtBarLabel => 'فارمیٹنگ';

  @override
  String get fmtBold => 'موٹا';

  @override
  String get fmtItalic => 'ترچھا';

  @override
  String get fmtUnderline => 'نیچے لکیر';

  @override
  String get fmtStrike => 'کٹا ہوا';

  @override
  String get fmtCode => 'کوڈ';

  @override
  String get fmtSpoiler => 'اسپوائلر';

  @override
  String get fmtLink => 'لنک';

  @override
  String get fmtQuote => 'اقتباس';

  @override
  String get fmtList => 'فہرست';

  @override
  String get fmtLinkHint => 'لنک پیسٹ کریں یا لکھیں';

  @override
  String get fmtLinkAdd => 'لنک شامل کریں';

  @override
  String get fmtLinkCancel => 'الفاظ جیسے ہیں ویسے رکھیں';

  @override
  String get fmtLinkSheetTitle => 'یہ لنک کھولیں؟';

  @override
  String fmtLinkSheetLine(String words) {
    return 'متن میں “$words” لکھا ہے۔ یہ اصل میں یہاں جاتا ہے:';
  }

  @override
  String get fmtLinkOpen => 'کھولیں';

  @override
  String get fmtLinkCopy => 'پتہ کاپی کریں';

  @override
  String get fmtLinkCopied => 'پتہ کاپی ہو گیا';

  @override
  String get fmtSpoilerHidden => 'چھپے الفاظ، دکھانے کے لیے ٹیپ کریں';

  @override
  String get fmtCodeLabel => 'کوڈ';

  @override
  String get fmtCopy => 'کاپی';

  @override
  String get fmtCopied => 'کاپی ہو گیا';

  @override
  String get fmtCopyCode => 'کوڈ کاپی کریں';

  @override
  String get reactHoldPill => 'بڑے اثر کے لیے ❤️ 🔥 😂 یا Fokia دبائے رکھیں';

  @override
  String get fmtTipLead => 'فارمیٹ کرنے کے لیے متن منتخب کریں، یا لکھیں';

  @override
  String get fmtTipSamples => '**موٹا** _ترچھا_ ||اسپوائلر||';

  @override
  String get backupTipPill => 'کبھی کبھار بیک اپ بنا لیں، کہ اگر کچھ ہو جائے';

  @override
  String get linkCheckPillChecking => 'لنک جانچا جا رہا ہے…';

  @override
  String get linkCheckPillRetrying => 'جانچ نہیں ہو سکی، دوبارہ کوشش ہو رہی ہے';

  @override
  String get sendSheetOpenInGallery => 'گیلری میں کھولیں';

  @override
  String get pickNotOnPhone => 'کوئی تصویر نہیں آئی۔ اگر یہ صرف کلاؤڈ میں ہے تو پہلے اسے Google Photos میں کھولیں۔';

  @override
  String get settingsBlockAi => 'AI اور اسکرین شاٹ روکیں';

  @override
  String get settingsBlockAiLine => 'اسکرین شاٹ روکتا ہے، اور Gemini اور دوسرے اسسٹنٹس کو Kryfo پڑھنے سے روکتا ہے۔';

  @override
  String get settingsBlockAiLineDesk => 'Kryfo کی ونڈو کے اسکرین شاٹ اور اسکرین ریکارڈنگ روکتا ہے، اور اسے Windows Recall سے باہر رکھتا ہے۔';

  @override
  String get shareOfflineRow => 'Kryfo آف لائن شیئر کریں';

  @override
  String get shareOfflineRowHint => 'انٹرنیٹ کی ضرورت نہیں';

  @override
  String get shareNoKryfoYet => 'ان کے پاس ابھی Kryfo نہیں؟';

  @override
  String get shareGiveOffline => 'آف لائن دیں، فون سے فون';

  @override
  String get sharePickTitle => 'Kryfo شیئر کریں';

  @override
  String get sharePickHead => 'انٹرنیٹ نہیں؟\n*آگے بڑھائیں۔*';

  @override
  String get sharePickLine => 'Kryfo اپنے پاس موجود کسی کو دیں۔ نہ ایپ اسٹور، نہ انٹرنیٹ، نہ بیچ میں کوئی۔';

  @override
  String get shareHow => 'کیسے';

  @override
  String get sharePhoneToPhone => 'فون سے فون';

  @override
  String get shareBest => 'بہترین';

  @override
  String get sharePhoneHint => 'آپ کا فون ایک چھوٹا Wi-Fi بناتا ہے۔ وہ اسکین کر کے ڈاؤن لوڈ کرتے ہیں۔';

  @override
  String get sharePhoneHintOwn => 'اپنا ہاٹ اسپاٹ آن کریں۔ وہ اسکین کر کے ڈاؤن لوڈ کرتے ہیں۔';

  @override
  String get shareSendFileHint => 'Quick Share، بلوٹوتھ یا کوئی بھی ایپ';

  @override
  String get shareUsb => 'USB اسٹک یا SD کارڈ میں سیو کریں';

  @override
  String get shareUsbHint => 'اس کے لیے جس سے آپ بعد میں ملیں گے';

  @override
  String get shareYourWords => 'آپ کے Kryfo کے 4 الفاظ';

  @override
  String get shareTheirsShowSame => 'انسٹال ہونے پر ان کا Kryfo یہی 4 الفاظ دکھاتا ہے۔';

  @override
  String sharePickFoot(String version, String size) {
    return 'Kryfo $version · $size · Android فونز کے لیے۔ iPhone صرف App Store سے انسٹال کر سکتے ہیں۔';
  }

  @override
  String shareMb(int mb) {
    final intl.NumberFormat mbNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String mbString = mbNumberFormat.format(mb);

    return '$mbString MB';
  }

  @override
  String get shareStepOneTheirs => 'مرحلہ 1/2 · ان کا فون';

  @override
  String get shareMakingWifi => 'چھوٹا Wi-Fi بن رہا ہے';

  @override
  String get shareMakingWifiLine => 'صرف اس فون اور ان کے فون کے لیے۔ چند سیکنڈ۔';

  @override
  String get shareScanToJoin => 'میرے Wi-Fi سے جڑنے کے لیے اسکین کریں';

  @override
  String get shareQrJoinLabel => 'Wi-Fi سے جڑنے کا QR کوڈ';

  @override
  String get shareNetwork => 'نیٹ ورک';

  @override
  String get sharePassword => 'پاس ورڈ';

  @override
  String get shareOnlyTheseTwo => 'صرف اس فون اور ان کے فون کے لیے۔ یہ انٹرنیٹ سے جڑا نہیں ہے۔';

  @override
  String get shareLeftWifi => 'اس کے لیے آپ کے فون نے اپنا Wi-Fi چھوڑ دیا۔ شیئرنگ بند کرنے تک Kryfo موبائل ڈیٹا استعمال کرتا ہے۔';

  @override
  String get shareTheyreConnected => 'وہ جڑ گئے';

  @override
  String get shareStepOneHotspot => 'مرحلہ 1/2 · آپ کا ہاٹ اسپاٹ';

  @override
  String get shareTurnOnHotspot => 'اپنا ہاٹ اسپاٹ آن کریں';

  @override
  String get shareOwnLine => 'اس Android ورژن پر Kryfo خود Wi-Fi نہیں بنا سکتا۔ سیٹنگز میں بس ایک سوئچ ہے۔';

  @override
  String get shareOpenHotspotSettings => 'ہاٹ اسپاٹ سیٹنگز کھولیں';

  @override
  String get shareOwnStep2 => 'Wi-Fi ہاٹ اسپاٹ آن کریں';

  @override
  String get shareOwnStep3 => 'Kryfo پر واپس آئیں';

  @override
  String get shareHotspotOn => 'آپ کا ہاٹ اسپاٹ آن ہے';

  @override
  String get shareWaitingHotspot => 'آپ کے ہاٹ اسپاٹ کا انتظار';

  @override
  String get shareOwnJoinLine => 'وہ اپنی Wi-Fi سیٹنگز سے جڑتے ہیں، اسی نام اور پاس ورڈ سے جو آپ کی سیٹنگز میں نظر آتا ہے۔ اگر آپ کا موبائل ڈیٹا آن ہے تو جڑے رہنے تک وہ اسے استعمال کر سکتے ہیں۔';

  @override
  String get shareStepTwo => 'مرحلہ 2/2 · ان کا کیمرا';

  @override
  String get shareScanToDownload => 'ڈاؤن لوڈ کے لیے اسکین کریں';

  @override
  String get shareQrPageLabel => 'Kryfo ڈاؤن لوڈ کرنے کا QR کوڈ';

  @override
  String shareOrOpen(String link) {
    return 'یا کھولیں $link';
  }

  @override
  String get shareWhileOpen => 'یہ کوڈ تب تک چلتا ہے جب تک یہ اسکرین کھلی ہے۔';

  @override
  String shareDownloadsDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ڈاؤن لوڈ مکمل',
      one: 'ڈاؤن لوڈ مکمل',
    );
    return '$_temp0';
  }

  @override
  String shareDownloading(int done, int total) {
    final intl.NumberFormat doneNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String doneString = doneNumberFormat.format(done);
    final intl.NumberFormat totalNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'ڈاؤن لوڈ ہو رہا ہے · $doneString / $totalString MB';
  }

  @override
  String get shareReadyNext => 'اگلے شخص کے لیے تیار';

  @override
  String get shareWaitingThem => 'ان کا انتظار';

  @override
  String get shareTheirsWillShow => 'ان کا Kryfo دکھائے گا';

  @override
  String get shareCheckTogether => 'مل کر جانچیں';

  @override
  String get shareKeepOpen => 'ان کے مکمل ہونے تک یہ اسکرین کھلی رکھیں۔';

  @override
  String get shareStop => 'شیئرنگ بند کریں';

  @override
  String get shareCheckTitle => '4 الفاظ جانچیں';

  @override
  String get shareSameWords => 'وہی *4 الفاظ؟*';

  @override
  String get shareSameOk => '4 الفاظ گڑبڑ پکڑنے میں مدد کرتے ہیں۔ کاپی اصلی ہے، یہ یقینی بنانے کے لیے اسے اپنے Wi-Fi یا کیبل سے شیئر کریں۔';

  @override
  String get shareSameBad => 'مختلف الفاظ: ان سے کہیں کہ اسے استعمال نہ کریں اور ڈیلیٹ کر دیں۔';

  @override
  String get shareBackToSharing => 'شیئرنگ پر واپس';

  @override
  String get shareDoneHead => 'Kryfo *آگے پہنچ گیا*';

  @override
  String shareDoneLine(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString لوگوں کو یہ آپ سے ملا۔',
      one: '$countString شخص کو یہ آپ سے ملا۔',
    );
    return '$_temp0 استعمال سے پہلے ان سے 4 الفاظ جانچنے کو کہیں۔';
  }

  @override
  String get shareDoneOwn => 'شیئرنگ بند ہے۔ آپ کا ہاٹ اسپاٹ ابھی آن ہے، کام ہو جانے پر بند کر دیں۔';

  @override
  String get shareNothingKept => 'کس نے ڈاؤن لوڈ کیا، اس بارے میں کچھ نہیں رکھا جاتا۔';

  @override
  String get shareWifiOffKept => 'چھوٹا Wi-Fi پھر بند ہے۔ کس نے ڈاؤن لوڈ کیا، اس بارے میں کچھ نہیں رکھا جاتا۔';

  @override
  String shareCheckVersionLine(String version) {
    return 'ان کے ہاں بھی Kryfo $version نظر آنا چاہیے۔ پرانا ورژن؟ ان سے اسے ڈیلیٹ کرنے کو کہیں۔';
  }

  @override
  String shareRxVersionLine(String version) {
    return 'یہ کاپی Kryfo $version ہے۔ آپ کے دوست کی اسکرین پر بھی یہی ورژن ہونا چاہیے۔';
  }

  @override
  String sharePageVersion(String version) {
    return 'یہ Kryfo $version ہے۔ پہلی بار کھلنے پر یہ یہی ورژن دکھاتا ہے۔';
  }

  @override
  String get sharePageAfter => 'انسٹال کرنے کے بعد ڈاؤن لوڈ کی گئی فائل ڈیلیٹ کریں اور یہ Wi-Fi بھول جائیں۔';

  @override
  String get shareDeskOwnUnchecked => 'ابھی سرکاری ریلیز سے ملایا نہیں گیا۔ Tor جڑتے ہی Kryfo اسے چیک کرتا ہے۔';

  @override
  String get shareDeskOwnOther => 'سرکاری ریلیز سے میل نہیں کھاتا، اس لیے Kryfo اسے نہیں دیتا۔';

  @override
  String get shareDeskOwnCheckHead => 'Kryfo صرف وہی انسٹالر دیتا ہے جو اس نے چیک کیے ہوں';

  @override
  String get shareWifiOffKryfoKept => 'چھوٹا Wi-Fi پھر بند ہے۔ کس نے ڈاؤن لوڈ کیا، Kryfo اس بارے میں کچھ نہیں رکھتا۔';

  @override
  String get shareShowMyQr => 'مجھے ایڈ کرنے کے لیے میرا QR دکھائیں';

  @override
  String get shareStopped => 'شیئرنگ بند ہو گئی';

  @override
  String get shareStoppedZero => 'اس بار کسی نے ڈاؤن لوڈ نہیں کیا۔ چھوٹا Wi-Fi پھر بند ہے۔';

  @override
  String get shareStoppedZeroOwn => 'اس بار کسی نے ڈاؤن لوڈ نہیں کیا۔ آپ کا ہاٹ اسپاٹ ابھی آن ہے، جب چاہیں سیٹنگز میں بند کریں۔';

  @override
  String get shareStoppedLeft => 'شیئر اسکرین بند ہو گئی، اس لیے Kryfo نے شیئرنگ روک دی۔ چلتے ڈاؤن لوڈ کو مکمل ہونے کے لیے 2 منٹ ملے۔';

  @override
  String get shareStoppedLock => 'Kryfo لاک ہو گیا، اس لیے شیئرنگ رک گئی۔ چلتے ڈاؤن لوڈ کو مکمل ہونے کے لیے 2 منٹ ملے۔';

  @override
  String get shareStoppedGuess => 'کسی نے بہت زیادہ غلط لنکس آزمائے، اس لیے حفاظت کے لیے Kryfo رک گیا۔ نئے کوڈ کے لیے دوبارہ شروع کریں۔';

  @override
  String get shareStartAgain => 'دوبارہ شروع کریں';

  @override
  String get shareFailedHead => 'آپ کے فون نے Wi-Fi شروع نہیں کیا';

  @override
  String get shareFailedLine => 'ایسا تب ہوتا ہے جب آپ کا ہاٹ اسپاٹ یا کوئی اور Wi-Fi شیئرنگ پہلے سے آن ہو۔ اسے بند کریں، پھر دوبارہ کوشش کریں۔';

  @override
  String get shareFileInstead => 'اس کے بجائے ایپ فائل بھیجیں';

  @override
  String shareSignedSize(String size) {
    return '$size · Kryfo کی دستخط شدہ';
  }

  @override
  String get shareFileLine => 'Quick Share اور بلوٹوتھ بغیر انٹرنیٹ چلتے ہیں۔ انسٹال کے بعد مل کر 4 الفاظ جانچیں۔';

  @override
  String get shareChooseApp => 'ایپ چنیں';

  @override
  String get shareUsbLine => 'اسٹک لگائیں یا کارڈ ڈالیں، پھر اسے چنیں۔ Kryfo ایپ فائل اور 4 الفاظ والا ایک مختصر نوٹ سیو کرتا ہے۔';

  @override
  String get shareUsbNoteHint => '4 الفاظ اور انہیں جانچنے کا طریقہ';

  @override
  String get shareChooseWhere => 'جگہ چنیں';

  @override
  String get shareUsbPlace => 'اسٹک یا کارڈ';

  @override
  String get shareSaveToUsb => 'USB میں سیو کریں';

  @override
  String shareCopyingTo(String place) {
    return 'Kryfo کاپی ہو رہا ہے: $place';
  }

  @override
  String get shareKeepPlugged => 'مکمل ہونے تک لگا رہنے دیں۔';

  @override
  String shareSavedTo(String place) {
    return 'سیو ہو گیا: *$place*';
  }

  @override
  String get shareSavedLater => 'بعد میں پانے والے کے لیے: ایپ انسٹال کریں، پھر جانچیں کہ اس کے 4 الفاظ نوٹ سے ملتے ہیں۔';

  @override
  String shareNoSpace(String place) {
    return 'جگہ کافی نہیں: $place';
  }

  @override
  String shareNoSpaceLine(String need, String free) {
    return 'Kryfo کو وہاں $need چاہیے۔ خالی ہے: $free۔';
  }

  @override
  String get shareSaveFailed => 'Kryfo وہاں سیو نہیں کر سکا';

  @override
  String get shareSaveFailedLine => 'شاید اسٹک یا کارڈ نکل گیا۔ دوبارہ کوشش کریں یا کوئی اور جگہ چنیں۔';

  @override
  String get shareChooseAnother => 'کوئی اور جگہ چنیں';

  @override
  String shareNoteTitle(String version) {
    return 'Android کے لیے Kryfo $version';
  }

  @override
  String shareNoteHow(String file) {
    return '$file انسٹال کریں، پھر کھولیں۔ پہلی بار کھلنے پر Kryfo 4 الفاظ دکھاتا ہے۔ یہ ہونے چاہییں:';
  }

  @override
  String get shareNoteSame => 'F-Droid، GitHub اور kryfo.app کی ہر کاپی یہی الفاظ دکھاتی ہے۔ مختلف الفاظ؟ استعمال نہ کریں۔ ڈیلیٹ کریں۔';

  @override
  String shareWordsSaid(String words) {
    return '4 الفاظ: $words';
  }

  @override
  String get sharePageFriend => 'کوئی آپ کے ساتھ Kryfo شیئر کر رہا ہے۔ انٹرنیٹ کی ضرورت نہیں۔';

  @override
  String sharePageDownload(String size) {
    return 'Kryfo ڈاؤن لوڈ کریں · $size';
  }

  @override
  String get sharePageForAndroid => 'Android فونز کے لیے';

  @override
  String get sharePageForAndroidNewer => 'Android فونز کے لیے۔ یہ فائل نئے فونز کے لیے ہے۔ اگر کوئی پرانا فون “ایپ انسٹال نہیں ہوئی” کہے تو بعد میں kryfo.app یا F-Droid سے Kryfo لیں۔';

  @override
  String get sharePageThen => 'پھر';

  @override
  String get sharePageStep1 => 'اگر براؤزر پوچھے تو رکھیں پر ٹیپ کریں';

  @override
  String get sharePageStep2 => 'فائل کھولیں اور اس براؤزر سے انسٹال کی اجازت دیں';

  @override
  String get sharePageStep3 => 'Kryfo کھولیں اور شیئر کرنے والے کے ساتھ 4 الفاظ جانچیں';

  @override
  String get sharePageWordsLabel => 'شیئر کرنے والے کا Kryfo یہ 4 الفاظ دکھاتا ہے';

  @override
  String get sharePageWordsLine => 'پہلی بار کھولنے پر Kryfo انہیں دکھاتا ہے۔ مختلف الفاظ؟ استعمال نہ کریں۔ ڈیلیٹ کریں۔';

  @override
  String sharePageVerifier(String start, String end) {
    return 'AppVerifier ہے؟ فنگر پرنٹ کا شروع: $start، آخر: $end۔';
  }

  @override
  String get sharePageIosA => 'اس صفحے پر Android فونز کے لیے Kryfo ہے۔';

  @override
  String get sharePageIosB => 'iPhone صرف App Store سے ایپس انسٹال کر سکتے ہیں۔';

  @override
  String get shareRxIsReal => 'کیا یہ اصلی Kryfo ہے؟';

  @override
  String get shareRxCompare => 'یہ *4 الفاظ* ملائیں';

  @override
  String get shareRxLine => 'شیئر کرنے والے کو بھی یہی 4 الفاظ نظر آتے ہیں۔ یہ گڑبڑ پکڑنے میں مدد کرتے ہیں۔ کاپی اصلی ہے، یہ یقینی بنانے کے لیے اسے اپنے دوست کے اپنے Wi-Fi یا کیبل سے لیں۔';

  @override
  String get shareRxSigned => 'F-Droid، GitHub اور kryfo.app کی ہر Android کاپی پر یہی الفاظ';

  @override
  String get shareRxDifferent => 'مختلف الفاظ؟ استعمال نہ کریں۔ ڈیلیٹ کریں اور Kryfo دوبارہ لیں۔';

  @override
  String get shareRxTheyDont => 'نہیں ملتے';

  @override
  String get shareRxTheyMatch => 'ملتے ہیں';

  @override
  String get shareRxWelcome => '*Kryfo* میں خوش آمدید';

  @override
  String get shareRxWelcomeLine => 'الفاظ ملتے ہیں۔ آئیں اسے سیٹ کریں۔';

  @override
  String get shareRxSetUp => 'Kryfo سیٹ کریں';

  @override
  String get shareGiveOfflinePc => 'اس کمپیوٹر سے بغیر انٹرنیٹ کے دیں';

  @override
  String get shareKryfoWindows => 'Windows کے لیے Kryfo';

  @override
  String get shareKryfoLinux => 'Linux کے لیے Kryfo';

  @override
  String get shareKryfoAndroid => 'Android فونز کے لیے Kryfo';

  @override
  String get shareDeskPickLine => 'اپنے قریب کے لوگوں کو Kryfo سیدھا اس کمپیوٹر سے دیں۔ کوئی ایپ اسٹور نہیں، بیچ میں کوئی نہیں۔';

  @override
  String get shareDeskSmallWifi => 'چھوٹا Wi-Fi بنائیں';

  @override
  String get shareDeskSmallHintWin => 'صرف اس کمپیوٹر اور ان کے لیے، عوامی جگہوں پر سب سے محفوظ طریقہ۔ اگر Windows نہ بنا سکے تو ہم اس کی ہاٹ اسپاٹ سیٹنگز کھول دیں گے۔';

  @override
  String get shareDeskSmallHintLinux => 'صرف اس کمپیوٹر اور ان کے لیے، عوامی جگہوں پر سب سے محفوظ طریقہ۔';

  @override
  String get shareDeskLan => 'اس Wi-Fi یا نیٹ ورک پر';

  @override
  String get shareDeskLanHint => 'دوسرے کمپیوٹرز کے لیے۔ وہ لنک کھولتے ہیں، پھر ڈاؤن لوڈ کرتے ہیں۔';

  @override
  String get shareDeskLanPhones => 'Android فونز اسے چھوٹے Wi-Fi یا USB اسٹک سے لیتے ہیں، تاکہ اس نیٹ ورک پر کوئی فائل نہ بدل سکے۔';

  @override
  String get shareDeskLanPhonesUsb => 'Android فونز اسے USB اسٹک سے لیتے ہیں، تاکہ اس نیٹ ورک پر کوئی فائل نہ بدل سکے۔';

  @override
  String get sharePageAndroidLan => 'یہ کمپیوٹر Android کے لیے Kryfo صرف اپنے Wi-Fi یا USB اسٹک پر دیتا ہے، تاکہ کسی مشترکہ نیٹ ورک پر کوئی فائل نہ بدل سکے۔ اپنے دوست سے ان میں سے ایک مانگیں۔';

  @override
  String get shareDeskReplaceHead => 'ایک ہی نام والی فائلیں بدل دیں؟';

  @override
  String get shareDeskReplaceLine => 'اس فولڈر میں ان ناموں کی فائلیں پہلے سے ہیں۔ Kryfo کی کاپیاں ان کی جگہ لے لیں گی۔';

  @override
  String get shareDeskReplace => 'بدل دیں';

  @override
  String get shareDeskUsb => 'USB اسٹک یا فولڈر میں سیو کریں';

  @override
  String get shareDeskWhat => 'یہ کمپیوٹر کیا شیئر کرتا ہے';

  @override
  String get shareDeskReady => 'تیار';

  @override
  String get shareDeskNoCopy => 'اس کمپیوٹر پر ابھی انسٹالر کی کاپی نہیں ہے';

  @override
  String get shareDeskAndroidRow => 'Android فونز';

  @override
  String get shareDeskAndroidGet => 'ابھی اس کمپیوٹر پر نہیں۔ ایک بار Tor سے لے لیں۔';

  @override
  String get shareDeskMakingLine => 'صرف اس کمپیوٹر اور ان کے فون کے لیے۔ چند سیکنڈ۔';

  @override
  String get shareDeskOnlyTwo => 'صرف اس کمپیوٹر اور ان کے فون کے لیے۔ یہ انٹرنیٹ سے جڑا نہیں ہے۔';

  @override
  String get shareDeskOnlineLine => 'صرف اس کمپیوٹر اور ان کے فون کے لیے۔ جڑے رہنے تک وہ اس کمپیوٹر کا انٹرنیٹ استعمال کر سکتے ہیں۔';

  @override
  String get shareDeskLeftWifi => 'اس کے لیے یہ کمپیوٹر اپنا Wi-Fi چھوڑ چکا ہے۔ شیئر کرنا بند کرنے پر یہ پھر جڑ جائے گا۔';

  @override
  String get shareDeskStepWin => 'مرحلہ 2 میں سے 1 · Windows ہاٹ اسپاٹ';

  @override
  String get shareDeskTurnOnWin => 'Windows میں موبائل ہاٹ اسپاٹ آن کریں';

  @override
  String get shareDeskWinLine => 'اس کمپیوٹر کا Wi-Fi Kryfo کے لیے نیٹ ورک نہیں بنا سکتا۔ Windows بنا سکتا ہے، ایک سوئچ سے۔';

  @override
  String get shareDeskWinStep2 => 'موبائل ہاٹ اسپاٹ آن کریں';

  @override
  String get shareDeskWinOn => 'موبائل ہاٹ اسپاٹ آن ہے';

  @override
  String get shareDeskWinWaiting => 'موبائل ہاٹ اسپاٹ کا انتظار';

  @override
  String get shareDeskWinJoin => 'وہ Windows کے وہاں دکھائے گئے نام اور پاس ورڈ سے جڑتے ہیں۔ اگر یہ کمپیوٹر آن لائن ہو تو جڑے رہنے تک وہ اس کا انٹرنیٹ استعمال کر سکتے ہیں۔';

  @override
  String get shareDeskOnWifi => 'اس Wi-Fi پر';

  @override
  String get shareDeskFirewall => 'Windows پوچھتا ہے کہ Kryfo کو اس نیٹ ورک تک پہنچنے دیں یا نہیں۔ نجی نیٹ ورکس چنیں۔';

  @override
  String get shareDeskOnlyNetwork => 'صرف اس نیٹ ورک پر۔ انٹرنیٹ سے نہیں پہنچا جا سکتا۔';

  @override
  String get shareDeskOnlySmall => 'صرف اس چھوٹے Wi-Fi پر۔';

  @override
  String get shareDeskNewLink => 'ہر بار اسے کھولنے پر لنک نیا ہوتا ہے۔';

  @override
  String get shareDeskPublicHint => 'کیفے یا کسی اور عوامی Wi-Fi پر اس کی بجائے چھوٹا Wi-Fi بنائیں یا USB اسٹک استعمال کریں۔';

  @override
  String get shareDeskPublicHintUsb => 'کیفے یا کسی اور عوامی Wi-Fi پر اس کی بجائے USB اسٹک استعمال کریں۔';

  @override
  String get shareDeskCanGet => 'وہ کیا لے سکتے ہیں · 4 الفاظ ملائیں';

  @override
  String shareDeskStartsWith(String command, String hex) {
    return '$command کا آغاز $hex سے ہوتا ہے';
  }

  @override
  String get shareDeskSameAndroid => 'F-Droid، GitHub اور kryfo.app کی ہر Android کاپی پر یہی الفاظ';

  @override
  String shareDeskPhonesSee(String name) {
    return 'لنک کھولنے والے فونز پر دکھتا ہے \"اس کمپیوٹر پر صرف $name ہے\"۔';
  }

  @override
  String get shareDeskKeepOpen => 'ان کے مکمل ہونے تک یہ ونڈو کھلی رکھیں۔';

  @override
  String get shareDeskBlockedHead => 'دوسرا ڈیوائس اس کمپیوٹر تک نہیں پہنچ پا رہا';

  @override
  String get shareDeskBlockedWin => 'دیکھیں کہ آپ دونوں ایک ہی Wi-Fi پر ہیں۔ اگر Windows نے Kryfo کے بارے میں پوچھا تھا تو اسے نجی نیٹ ورکس پر اجازت دیں۔';

  @override
  String get shareDeskBlockedLinux => 'اس کمپیوٹر کا فائر وال شاید Kryfo کو روک رہا ہے۔ اسے اجازت دیں، یا USB اسٹک استعمال کریں۔';

  @override
  String get shareDeskUseUsb => 'اس کی بجائے USB اسٹک استعمال کریں';

  @override
  String get shareDeskUseUsbShort => 'USB اسٹک استعمال کریں';

  @override
  String get shareDeskPublicHead => 'اس نیٹ ورک پر شیئر نہیں ہو سکتا';

  @override
  String get shareDeskPublicLine => 'یہاں یہ کمپیوٹر انٹرنیٹ سے پہنچا جا سکتا ہے، اس لیے Kryfo اس پر صفحہ نہیں کھولے گا۔ اس کی بجائے چھوٹا Wi-Fi بنائیں یا USB اسٹک استعمال کریں۔';

  @override
  String get shareDeskPublicLineUsb => 'یہاں یہ کمپیوٹر انٹرنیٹ سے پہنچا جا سکتا ہے، اس لیے Kryfo اس پر صفحہ نہیں کھولے گا۔ اس کی بجائے USB اسٹک استعمال کریں۔';

  @override
  String get shareDeskOfflineHead => 'یہ کمپیوٹر کسی نیٹ ورک پر نہیں ہے';

  @override
  String get shareDeskOfflineLine => 'کسی Wi-Fi سے جڑیں، چھوٹا Wi-Fi بنائیں، یا USB اسٹک استعمال کریں۔';

  @override
  String get shareDeskOfflineLineUsb => 'کسی Wi-Fi یا نیٹ ورک سے جڑیں، یا USB اسٹک استعمال کریں۔';

  @override
  String get shareDeskFailedHead => 'اس کمپیوٹر نے Wi-Fi شروع نہیں کیا';

  @override
  String get shareDeskFailedLine => 'اس کا Wi-Fi شاید مصروف یا بند ہے۔ دوبارہ کوشش کریں، یا اسی Wi-Fi پر شیئر کریں۔';

  @override
  String get shareDeskNoPageHead => 'Kryfo اپنا صفحہ نہیں کھول سکا';

  @override
  String get shareDeskNoPageLine => 'دوبارہ کوشش کریں۔ بار بار ہو تو USB اسٹک استعمال کریں۔';

  @override
  String get shareDeskPageOff => 'صفحہ بند ہے اور اس کا پورٹ بھی بند ہے۔';

  @override
  String get shareDeskWinOffLine => 'Kryfo کا صفحہ بند ہے۔ کام مکمل ہونے پر Windows سیٹنگز میں موبائل ہاٹ اسپاٹ بند کر دیں۔';

  @override
  String get shareDeskStoppedZero => 'اس بار کسی نے ڈاؤن لوڈ نہیں کیا۔ صفحہ بند ہے اور اس کا پورٹ بھی بند ہے۔';

  @override
  String get shareDeskUsbLine => 'چنیں کہ کیا سیو کرنا ہے، پھر اسٹک یا فولڈر۔ ساتھ میں 4 الفاظ والا ایک مختصر نوٹ جاتا ہے۔';

  @override
  String get shareDeskNoteHint => '4 الفاظ اور ہیش کمانڈز';

  @override
  String get shareDeskTotal => 'کل';

  @override
  String get shareDeskChooseFolder => 'فولڈر چنیں';

  @override
  String get shareDeskOpenFolder => 'فولڈر کھولیں';

  @override
  String get shareDeskSavedLater => 'جسے یہ بعد میں ملے: چلانے سے پہلے فائل کے 4 الفاظ یا ہیش نوٹ سے ملا لے۔';

  @override
  String get shareDeskSpaceFewer => 'ایک فائل سے ٹک ہٹائیں یا کوئی اور جگہ چنیں۔';

  @override
  String get shareDeskSpaceOther => 'کوئی اور جگہ چنیں۔';

  @override
  String get shareDeskPickFewer => 'کم فائلیں چنیں';

  @override
  String shareDeskNoteTitle(String version) {
    return 'Kryfo $version، بغیر انٹرنیٹ کے آگے دیا گیا';
  }

  @override
  String get shareDeskNoteCheck => 'فائل چلانے یا انسٹال کرنے سے پہلے جانچ لیں۔ کمپیوٹر فائل کا SHA-256 ہیش نیچے والے حروف سے ہی شروع ہوتا ہے۔ Android فائل Kryfo پہلی بار کھلنے پر اپنے 4 الفاظ دکھاتی ہے۔';

  @override
  String get shareDeskNoCopyHead => 'اس کمپیوٹر پر ابھی اس کے انسٹالر کی کاپی نہیں ہے';

  @override
  String get shareDeskNoCopyWin => 'سیٹ اپ فائل سے انسٹال ہونے پر Kryfo ایک کاپی رکھتا ہے۔ Zip اور پرانی انسٹالز میں یہ نہیں ہوتی۔';

  @override
  String get shareDeskNoCopyLinux => 'جب install.sh کو وہ tar.gz دیا جائے جس سے یہ آیا تھا، تب Kryfo ایک کاپی رکھتا ہے۔';

  @override
  String get shareDeskStillAndroid => 'پھر بھی یہ Android فونز کے لیے Kryfo دے سکتا ہے۔';

  @override
  String get shareDeskGetAndroidLine => 'Tor سے لینے کے بعد یہ Android فونز کے لیے Kryfo دے سکتا ہے۔';

  @override
  String get shareDeskGetAndroid => 'Android ورژن لیں';

  @override
  String get shareDeskOtherTitle => 'دوسرے ورژن لیں';

  @override
  String get shareDeskOtherHead => 'انہیں *Tor سے* لیں';

  @override
  String get shareDeskOtherHeadRunning => '*Tor سے* لیے جا رہے ہیں';

  @override
  String get shareDeskOtherLine => 'Kryfo کے ریلیز صفحے سے۔ ہر فائل رکھنے سے پہلے Kryfo کے چیک سم اور سائننگ کی سے جانچی جاتی ہے۔';

  @override
  String get shareDeskOtherKeep => 'اس دوران آپ Kryfo استعمال کرتے رہ سکتے ہیں۔';

  @override
  String get shareDeskOtherTor => 'صرف اس Kryfo ورژن کی فائلیں۔ خود سے کچھ شروع نہیں ہوتا۔';

  @override
  String shareDeskAlready(String size) {
    return 'پہلے سے اس کمپیوٹر پر · $size';
  }

  @override
  String get shareDeskAndroidMost => 'Android · زیادہ تر فونز';

  @override
  String get shareDeskAndroidOlder => 'Android · پرانے فونز';

  @override
  String get shareDeskMostHint => 'چھوٹی فائل، زیادہ تر فونز کے لیے';

  @override
  String get shareDeskChecked => 'جانچ لیا';

  @override
  String get shareDeskNext => 'اگلا';

  @override
  String get shareDeskNotKept => 'نہیں رکھا';

  @override
  String get shareDeskConnecting => 'Tor سے جڑ رہا ہے';

  @override
  String shareDeskOf(int done, String total) {
    return '$total میں سے $done';
  }

  @override
  String get shareDeskFetchSig => 'Kryfo کا دستخط شدہ نہیں، اس لیے مٹا دیا';

  @override
  String get shareDeskFetchHash => 'Kryfo کے چیک سم سے نہیں ملا، اس لیے مٹا دیا';

  @override
  String get shareDeskFetchSpace => 'اس کمپیوٹر پر کافی جگہ نہیں';

  @override
  String get shareDeskFetchNet => 'کنکشن ٹوٹ گیا۔ جہاں رکا تھا وہیں سے آگے بڑھنے کے لیے دوبارہ کوشش کریں۔';

  @override
  String get shareDeskStoppedGetting => 'روک دیا۔ جہاں رکا تھا وہیں سے آگے بڑھنے کے لیے دوبارہ کوشش کریں۔';

  @override
  String get shareDeskGetThem => 'لیں';

  @override
  String get shareDeskStopGetting => 'لینا بند کریں';

  @override
  String sharePageDownloadNamed(String name, String size) {
    return '$name ڈاؤن لوڈ کریں · $size';
  }

  @override
  String get sharePageAlsoHere => 'یہاں یہ بھی ہے:';

  @override
  String get sharePageBeforeRun => 'چلانے سے پہلے';

  @override
  String get sharePageCheckPs => 'PowerShell میں فائل جانچیں:';

  @override
  String get sharePageCheckTerm => 'ٹرمینل میں فائل جانچیں:';

  @override
  String sharePageHashStarts(String hex) {
    return 'ہیش $hex سے شروع ہوتا ہے۔ آپ کے دوست کی اسکرین پر بھی یہی دکھتا ہے، ان 4 الفاظ کے ساتھ:';
  }

  @override
  String get sharePageSmartScreen => 'Windows کہہ سکتا ہے کہ اس نے آپ کے PC کو بچایا۔ \"مزید معلومات\" چنیں، پھر \"پھر بھی چلائیں\"۔';

  @override
  String get sharePageDiffStart => 'آغاز مختلف ہے؟ اسے نہ چلائیں۔ مٹا دیں۔';

  @override
  String sharePageOnlyComputer(String name) {
    return 'اس کمپیوٹر پر صرف $name ہے۔';
  }

  @override
  String get sharePageAskAndroid => 'اپنے دوست سے کہیں کہ پہلے Android ورژن لے، یا ایپ فائل آپ کو کسی اور طریقے سے بھیجے۔';

  @override
  String get shareRxBadHead => 'یہ کاپی استعمال نہ کریں';

  @override
  String get shareRxBadLine => 'اسے ابھی ڈیلیٹ کریں۔ پھر kryfo.app، F-Droid یا کسی بھروسے والے سے Kryfo لیں۔';

  @override
  String get shareRxDelete => 'یہ ایپ ڈیلیٹ کریں';

  @override
  String get shareRxCompareAgain => 'دوبارہ ملائیں';

  @override
  String get shareRxRedHead => 'یہ کاپی Kryfo کی دستخط شدہ نہیں';

  @override
  String get shareRxRedLine => 'اس کے 4 الفاظ Kryfo کے نہیں ہیں۔ استعمال نہ کریں۔ ڈیلیٹ کریں اور Kryfo دوبارہ لیں۔';

  @override
  String shareRxRedCard(String words) {
    return 'Kryfo کے اپنے الفاظ ہیں: $words، F-Droid، GitHub اور kryfo.app کی ہر کاپی پر۔';
  }

  @override
  String get shareAppFile => 'ایپ فائل بھیجیں';

  @override
  String get shareWordsAskLine => 'ان سے کہیں کہ ان کا Kryfo جو 4 الفاظ دکھاتا ہے وہ پڑھ کر سنائیں۔ یہ آپ کے ہیں۔';

  @override
  String mediaSetPhotosSaved(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n تصاویر سیو ہو گئیں',
      one: '$n تصویر سیو ہو گئی',
    );
    return '$_temp0';
  }

  @override
  String mediaSetVideosSaved(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n ویڈیوز سیو ہو گئیں',
      one: '$n ویڈیو سیو ہو گئی',
    );
    return '$_temp0';
  }

  @override
  String mediaSetItemsSaved(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n تصاویر اور ویڈیوز سیو ہو گئیں',
    );
    return '$_temp0';
  }

  @override
  String mediaSetSavedSome(String saved, String total) {
    return '$total میں سے $saved سیو ہو گئے۔ باقی کو سیو کرنے کے لیے ویوئر میں کھولیں۔';
  }

  @override
  String photoQualityAbout(String size) {
    return 'تقریباً $size';
  }

  @override
  String get voiceHowTitle => 'یہ کیسے کام کرتا ہے';

  @override
  String get voiceHowWhat => 'وائس میسج متن میں بدل جاتے ہیں جسے آپ ہر ایک کے بالکل نیچے پڑھ سکتے ہیں۔';

  @override
  String get voiceHowHere => 'سب کچھ اسی فون پر چلتا ہے، انٹرنیٹ نہ ہو تب بھی۔ آپ جو سنتے ہیں وہ کہیں نہیں بھیجا جاتا۔';

  @override
  String get voiceHowHereDesk => 'سب کچھ اسی کمپیوٹر پر چلتا ہے، انٹرنیٹ نہ ہو تب بھی۔ آپ جو سنتے ہیں وہ کہیں نہیں بھیجا جاتا۔';

  @override
  String voiceHowSize(String size) {
    return 'اسپیچ ماڈل Whisper تقریباً $size کا ہے۔ اسی کی وجہ سے یہ انٹرنیٹ کے بغیر کئی زبانیں سمجھ لیتا ہے۔ یہ ایک بار ڈاؤن لوڈ ہوتا ہے، جب تک آپ نہ بدلیں صرف Wi-Fi پر۔';
  }

  @override
  String voiceHowDelete(String model) {
    return 'اسے حذف کرنے کے لیے $model کے ساتھ والے ڈسٹ بن پر ٹیپ کریں۔ پہلے سے بنے ٹرانسکرپٹ رہیں گے۔';
  }

  @override
  String deskCatchUpOne(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n نئے میسج',
      one: '$n نیا میسج',
    );
    return '$_temp0';
  }

  @override
  String deskCatchUpMany(int count, String m, String c) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$c چیٹس میں $m نئے میسج',
    );
    return '$_temp0';
  }

  @override
  String get desktopCloseRow => 'ونڈو بند کرنے پر';

  @override
  String get desktopCloseKeep => 'چلتا رہے';

  @override
  String get desktopCloseQuit => 'Kryfo بند ہو';

  @override
  String get desktopCloseKeepLine => 'Kryfo ٹرے میں رہتا ہے اور میسج آتے رہتے ہیں۔';

  @override
  String get desktopCloseQuitLine => 'Kryfo بند ہو جاتا ہے۔ دوبارہ کھولنے پر میسج آتے ہیں۔';

  @override
  String get desktopStartRowWindows => 'Windows کے ساتھ Kryfo شروع کریں';

  @override
  String get shareInChat => 'Kryfo چیٹ میں بھیجیں';

  @override
  String get shareInChatHint => 'تازہ ترین Kryfo والے اس رابطے کو، جو اسے آگے بڑھا سکے';

  @override
  String get shareChatLimit => 'فائلیں زیادہ سے زیادہ 50 MB تک جاتی ہیں۔ صرف Kryfo کی اپنی ایپ فائل اس سے بڑی ہو سکتی ہے۔';

  @override
  String shareChatAppTitle(String version) {
    return 'Android کے لیے Kryfo $version';
  }

  @override
  String get shareChatAppPlain => 'Android کے لیے Kryfo';

  @override
  String get shareChatNeedsLatest => 'تازہ ترین Kryfo ضروری ہے';

  @override
  String shareChatNeedsLatestLine(String name) {
    return '$name کو یہ لینے کے لیے تازہ ترین Kryfo چاہیے۔ اپ ڈیٹ کے بعد دوبارہ کوشش کریں۔';
  }

  @override
  String get shareChatUnknown => 'ان کا پیغام آنے پر Kryfo ان کا ورژن دیکھ لیتا ہے';

  @override
  String shareChatUnknownLine(String name) {
    return '$name کا پیغام آنے پر Kryfo دیکھ لیتا ہے کہ ان کے پاس کون سا ورژن ہے۔ پھر دوبارہ کوشش کریں۔';
  }

  @override
  String get shareChatCantTake => 'ان کا Kryfo ایپ فائلیں نہیں لے سکتا';

  @override
  String get shareChatOnPhone => 'اسے اپنے فون پر کھولیں';

  @override
  String get shareChatNotSent => 'Kryfo اس کاپی کے دستخط کی تصدیق نہیں کر سکا، اس لیے یہ یہیں رہے گی۔';

  @override
  String shareChatSending(int done, int total) {
    return 'بھیجا جا رہا ہے · $done / $total MB';
  }

  @override
  String shareChatDownload(String size) {
    return 'ڈاؤن لوڈ · $size';
  }

  @override
  String shareChatProgress(int done, int total) {
    return '$done / $total MB';
  }

  @override
  String shareChatNoSpace(String need, String free) {
    return 'جگہ کافی نہیں۔ $need چاہیے، $free خالی ہے۔';
  }

  @override
  String shareChatWords(String words) {
    return 'اس کے 4 الفاظ: $words';
  }

  @override
  String get shareChatSave => 'سیو کریں';

  @override
  String get shareChatPass => 'آگے بڑھائیں';

  @override
  String get shareChatInstallLine => 'سیو کی گئی فائلیں آپ کی Files ایپ سے انسٹال ہوتی ہیں۔';

  @override
  String get shareChatRefused => 'یہ فائل Kryfo کی دستخط شدہ نہیں تھی، اس لیے Kryfo نے اسے حذف کر دیا۔';

  @override
  String get linkConfirmTitle => 'اپنے فون پر تصدیق کریں';

  @override
  String get linkConfirmLine => 'اپنے فون پر Kryfo کھولیں۔ جب وہ تصدیق کر دے کہ یہ کمپیوٹر اب بھی منسلک ہے، آپ کے پیغامات یہاں سے جائیں گے۔';

  @override
  String get devicesLinkOwnWarning => 'صرف وہی کمپیوٹر منسلک کریں جو آپ کا ہو اور آپ کے سامنے ہو۔ جسے بھی آپ منسلک کریں گے وہ آپ کے سب پیغامات پڑھ اور بھیج سکے گا۔';

  @override
  String get devicesNewComputerNotice => 'نیا کمپیوٹر منسلک ہوا';

  @override
  String get devicesNewComputerShade => 'یہ آپ کے پیغامات پڑھ اور بھیج سکتا ہے۔ اگر یہ آپ کا نہیں تو Kryfo کھول کر اسے ہٹا دیں۔';

  @override
  String get notesSyncedWithDevices => 'آپ کی ڈیوائسز کے ساتھ ہم آہنگ';

  @override
  String pcUpdateReadyTitle(String version) {
    return 'Kryfo $version تیار ہے';
  }

  @override
  String get pcUpdateReadyLine => 'ڈاؤن لوڈ اور جانچ ہو گئی۔ اپ ڈیٹ کے لیے Kryfo دوبارہ شروع ہوگا۔';

  @override
  String get pcUpdateNow => 'اپ ڈیٹ کریں';

  @override
  String get pcUpdateLater => 'بعد میں';

  @override
  String get pcUpdateRefused => 'یہ ڈاؤن لوڈ دستخط شدہ ریلیز سے میل نہیں کھاتا تھا، اس لیے کچھ انسٹال نہیں ہوا۔ Kryfo ڈاؤن لوڈ صفحے سے حاصل کریں۔';

  @override
  String get pcUpdateNoFolder => 'Kryfo یہاں اپنا فولڈر اپ ڈیٹ نہیں کر سکتا۔ نیا ورژن ڈاؤن لوڈ صفحے پر ہے۔';

  @override
  String get pcUpdateCouldNotStart => 'اپ ڈیٹ شروع نہیں ہو سکی۔ تھوڑی دیر میں دوبارہ کوشش کریں۔';

  @override
  String get findNameRow => '‎@name سے تلاش کریں';

  @override
  String get findNameRowLine => 'کسی کو اس کے عوامی نام سے تلاش کریں';

  @override
  String get findNameHint => 'name';

  @override
  String get findNameShort => 'کم از کم 3 حروف یا ہندسے لکھیں';

  @override
  String get settingsCantStop => 'جو Kryfo نہیں روک سکتا';

  @override
  String get cantStopLede => 'Kryfo کا ہر فیچر وہی کرتا ہے جو وہ کہتا ہے۔ یہاں لکھا ہے کہ ہر ایک کہاں ختم ہوتا ہے۔';

  @override
  String get cantStopShotsHead => 'چیٹس، گروپس اور رومز میں اسکرین شاٹ روکنا';

  @override
  String get cantStopShotsA11y => 'جن ایپس کو آپ نے اسکرین پڑھنے کی اجازت دی ہے (رسائی کی ایپس) وہ اب بھی چیٹ پڑھ سکتی ہیں۔';

  @override
  String get cantStopShotsMod => 'روٹ کیا گیا یا بدلا ہوا فون، یا Kryfo کی ایسی کاپی جسے روک کو نظرانداز کرنے کے لیے بدلا گیا ہو۔';

  @override
  String get cantStopShotsDesk => 'Linux کمپیوٹرز پر اسکرین شاٹ نہیں روکے جا سکتے۔ Windows پر AI اور اسکرین شاٹ روکیں یہ کام کرتا ہے۔';

  @override
  String get cantStopAiHead => 'AI اور اسکرین شاٹ روکیں';

  @override
  String get cantStopAiA11y => 'Android 8 سے 13 پر، جن ایپس کو آپ نے اسکرین تک رسائی دی ہے (رسائی کی سہولت) وہ اب بھی Kryfo پڑھ سکتی ہیں۔ Android 14 سے صرف TalkBack جیسے اصل رسائی کے ٹولز پڑھ سکتے ہیں۔';

  @override
  String get cantStopAiGemini => 'Gemini کی نئی اسکرین آٹومیشن (Android 16، کچھ Pixel اور Galaxy فونز) صرف اُن ایپس میں کام کرتی ہے جنہیں آپ چنتے ہیں، اور Kryfo ان میں سے نہیں ہے۔ ہم ابھی تک اسے ٹیسٹ نہیں کر سکے۔';

  @override
  String get cantStopAiKeyboard => 'آپ کی کی بورڈ ایپ دیکھتی ہے کہ آپ کیا ٹائپ کرتے ہیں، ہر ایپ کی طرح Kryfo میں بھی۔ ایسا کی بورڈ استعمال کریں جس پر آپ بھروسا کرتے ہیں۔';

  @override
  String get cantStopAiDesk => 'Windows پر Recall اور اسکرین کیپچر روکے جاتے ہیں۔ Linux انہیں نہیں روک سکتا۔';

  @override
  String get cantStopIconHead => 'ایپ کا آئیکن چھپانا';

  @override
  String get cantStopIconApps => 'آپ کے فون کی دوسری ایپس اب بھی دیکھ سکتی ہیں کہ Kryfo انسٹال ہے۔';

  @override
  String get cantStopIconAndroid => 'Android کے اپنے ڈائیلاگ اور اشارے اس کا نام دکھا سکتے ہیں۔';

  @override
  String get cantStopDeviceHead => 'منسلک ڈیوائس ہٹانا';

  @override
  String get cantStopDeviceKept => 'جس ڈیوائس میں کسی نے چھیڑ چھاڑ کی ہو وہ پہلے سے موجود پیغامات رکھ سکتی ہے۔';

  @override
  String get cantStopCleanHead => 'تصاویر اور ویڈیوز صاف کرنا';

  @override
  String get cantStopCleanMarks => 'نظر نہ آنے والے واٹرمارک اور کیمرا سینسر کا اپنا فنگرپرنٹ تصویر میں رہ جاتے ہیں۔';

  @override
  String get cantStopCleanShown => 'تصویر جو دکھاتی ہے (چہرے، جگہیں، عکس) وہ بھی رہ جاتا ہے۔';

  @override
  String get cantStopPassHead => 'کمپیوٹر پر پاس فریز';

  @override
  String get cantStopPassGuess => 'جو Kryfo کا فولڈر کاپی کرے وہ اپنے کمپیوٹر پر پاس فریز آزما سکتا ہے۔ چار یا زیادہ بے ترتیب الفاظ ٹک جاتے ہیں؛ چھوٹا پاس فریز نہیں ٹکتا۔';

  @override
  String get cantStopOnSite => 'kryfo.app پر پڑھیں';

  @override
  String get trayVideoDeskLine => 'کمپیوٹر سے ویڈیوز پورے معیار میں جاتی ہیں۔';

  @override
  String get fileNeedsTor => 'بڑی فائلیں Tor سے جاتی ہیں۔ Tor جڑتے ہی بھیجنے کے لیے اس پر ٹیپ کریں۔';

  @override
  String get shareKryfoOlder => 'پرانے فونز کے لیے Kryfo';

  @override
  String get sharePickFirst => 'پہلا چنیں۔ اگر انسٹال نہ ہو تو دوسرا آزمائیں۔';

  @override
  String shareNameSize(String name, String size) {
    return '$name · $size';
  }

  @override
  String shareGetFirst(String size) {
    return 'پہلے اسے حاصل کریں · $size';
  }

  @override
  String get shareOlderHint => 'ان فونز کے لیے جن پر پہلا انسٹال نہیں ہوتا';

  @override
  String get shareFetchSpacePhone => 'اس فون پر کافی جگہ نہیں';

  @override
  String shareGetFirstAbout(String size) {
    return 'پہلے اسے حاصل کریں · تقریباً $size';
  }

  @override
  String get nameOfferTitle => '‎@name لیں';

  @override
  String get nameOfferLine => 'تاکہ لوگ آپ کو نام سے شامل کر سکیں';

  @override
  String get nameOfferYours => 'آپ کا ‎@name';

  @override
  String handleRemoveLock(Object handle) {
    return '30 دن تک کوئی بھی @$handle نہیں لے سکتا۔';
  }

  @override
  String handleRemoved(Object handle) {
    return '@$handle ہٹا دیا گیا';
  }

  @override
  String get handleListOff => 'بند: لوگ آپ کا پورا ‎@name ٹائپ کر کے اب بھی آپ کو شامل کر سکتے ہیں۔';

  @override
  String get handleListOn => 'آن: سرچ میں کوئی اس کا حصہ ٹائپ کرے تو آپ کا ‎@name نظر آتا ہے۔';

  @override
  String get handleTakeBack => 'آپ نے حال ہی میں اسے چھوڑا ہے۔ صرف آپ اسے واپس لے سکتے ہیں۔';

  @override
  String get contactWhoTheyAre => 'یہ کون ہیں';

  @override
  String get contactWordsAreTheirs => 'ان کے تین الفاظ۔ حفاظتی نمبر ثابت کرتا ہے کہ یہ وہی ہیں۔';
}
