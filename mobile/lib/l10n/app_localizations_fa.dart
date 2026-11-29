// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Persian (`fa`).
class AppLocalizationsFa extends AppLocalizations {
  AppLocalizationsFa([String locale = 'fa']) : super(locale);

  @override
  String get atmosphereNone => 'هیچ';

  @override
  String get atmosphereEmber => 'اخگر';

  @override
  String get atmosphereDusk => 'غروب';

  @override
  String get atmosphereMoss => 'خزه';

  @override
  String get atmosphereRose => 'رز';

  @override
  String get atmosphereDots => 'نقطه‌ها';

  @override
  String get atmosphereGrid => 'شبکه';

  @override
  String get atmosphereWaves => 'موج‌ها';

  @override
  String get atmosphereDoodle => 'طرح‌ها';

  @override
  String get atmosphereRain => 'باران';

  @override
  String get atmosphereLateNight => 'نیمه‌شب';

  @override
  String get atmosphereWarmAfternoon => 'عصر گرم';

  @override
  String get atmosphereSnow => 'برف';

  @override
  String get atmosphereDesert => 'کویر';

  @override
  String get atmospherePaper => 'کاغذ';

  @override
  String get accentYellow => 'زرد';

  @override
  String get accentGrey => 'خاکستری';

  @override
  String get accentPurple => 'بنفش';

  @override
  String get accentLime => 'لیمویی';

  @override
  String get accentVelvet => 'مخملی';

  @override
  String get accentBlue => 'آبی';

  @override
  String get appearancePreview => 'پیش‌نمایش گفتگوهای شما با این رنگ';

  @override
  String get appearanceSampleIn => 'امشب هنوز سر قرار هستیم؟';

  @override
  String get appearanceSampleOut => 'بله. ساعت هشت، همان جای همیشگی.';

  @override
  String get appearanceSampleButton => 'پاسخ';

  @override
  String get appearanceAccentHint => 'دکمه‌ها، پیام‌های خودتان و پیوندها این رنگ را می‌گیرند. نماد برنامه زرد می‌ماند.';

  @override
  String get appearanceChatWallpaper => 'تصویر زمینه گفتگو';

  @override
  String get appearanceEveryChat => 'همه گفتگوها';

  @override
  String get appearanceWallpaperHint => 'تصویر زمینه‌ای که از منوی خود گفتگو انتخاب شود، اولویت دارد. عکس‌ها روی همین گوشی، رمزگذاری‌شده همراه گفتگوهای شما، می‌مانند.';

  @override
  String get appearanceWallpaperHintDesk => 'تصویر زمینه‌ای که از منوی خود گفتگو انتخاب شود، اولویت دارد. عکس‌ها روی همین رایانه، رمزگذاری‌شده همراه گفتگوهای شما، می‌مانند.';

  @override
  String get backupThatPassphraseDoesNot => 'این عبارت عبور این فایل را باز نمی‌کند';

  @override
  String get backupThatFileIsNot => 'این فایل نسخه‌ی پشتیبان Kryfo نیست';

  @override
  String get backupThisBackupIsFrom => 'این نسخه‌ی پشتیبان را Kryfo جدیدتری ساخته است. برنامه را به‌روز کنید و دوباره امتحان کنید';

  @override
  String get backupThisFileIsDamaged => 'این فایل آسیب دیده است و خوانده نمی‌شود';

  @override
  String get backupTheRestoreStoppedPartway => 'بازیابی نیمه‌کاره ماند';

  @override
  String get backupCouldNotMakeThe => 'کلید ساخته نشد';

  @override
  String get contactCardMessageMeOn => 'به من پیام دهید در';

  @override
  String get contactCardScanToAdd => 'آن را با Kryfo اسکن کنید تا مرا اضافه کنید.\nاین کارت جز این، چیزی درباره‌ی شما نمی‌داند.';

  @override
  String contactCardMessageMeOnKryfo(Object haloId) {
    return 'در Kryfo به من پیام دهید · ⁨$haloId⁩';
  }

  @override
  String get contactStatusBlocked => 'مسدود';

  @override
  String get contactStatusKeysVerifiedInPerson => 'کلیدها حضوری تأیید شده';

  @override
  String get contactStatusWaitingInRequests => 'در صف درخواست‌ها';

  @override
  String get deliveryModeAlwaysOn => 'همیشه روشن';

  @override
  String get deliveryModeCheckIns => 'سرکشی دوره‌ای';

  @override
  String get deliveryModeThroughAHelperApp => 'با برنامه‌ی کمکی';

  @override
  String get deliveryModeNotYet => 'هنوز نه';

  @override
  String get deliveryModeJustNow => 'همین الان';

  @override
  String deliveryModeMinAgo(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '⁨$countString⁩ دقیقه پیش',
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
      other: '⁨$countString⁩ ساعت پیش',
      one: '⁨$countString⁩ ساعت پیش',
    );
    return '$_temp0';
  }

  @override
  String get deliveryModeYesterday => 'دیروز';

  @override
  String deliveryModeDaysAgo(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '⁨$countString⁩ روز پیش',
      one: '⁨$countString⁩ روز پیش',
    );
    return '$_temp0';
  }

  @override
  String get deliveryModeConnected => 'متصل';

  @override
  String get deliveryModeConnecting => 'در حال اتصال';

  @override
  String get deliveryModeNotConnected => 'متصل نیست';

  @override
  String get deliveryModeCheckingNow => 'در حال سرکشی';

  @override
  String deliveryModeLastCheckIn(Object agoLine) {
    return 'آخرین سرکشی ⁨$agoLine⁩';
  }

  @override
  String get deliveryModeNoCheckInYet => 'هنوز سرکشی نشده';

  @override
  String deliveryModeConnectedNow(Object last) {
    return 'اکنون متصل · ⁨$last⁩';
  }

  @override
  String deliveryModeConnecting2(Object last) {
    return 'در حال اتصال · ⁨$last⁩';
  }

  @override
  String get deliveryModeNoCheckInYet2 => 'هنوز سرکشی نشده';

  @override
  String deliveryModeLastChecked(Object agoLine) {
    return 'آخرین سرکشی ⁨$agoLine⁩';
  }

  @override
  String get deliveryModeAHelperApp => 'یک برنامه‌ی کمکی';

  @override
  String deliveryModeWokenByNoWake(Object who) {
    return 'با ⁨$who⁩ بیدار می‌شود · هنوز بیدار نشده';
  }

  @override
  String deliveryModeWokenByLastWake(Object who, Object agoLine) {
    return 'با ⁨$who⁩ بیدار می‌شود · آخرین بیداری ⁨$agoLine⁩';
  }

  @override
  String get introBudgetTomorrow => 'فردا';

  @override
  String introBudgetInDays(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '⁨$countString⁩ روز دیگر',
      one: '⁨$countString⁩ روز دیگر',
    );
    return '$_temp0';
  }

  @override
  String get introBudgetInAnHour => 'یک ساعت دیگر';

  @override
  String introBudgetInHours(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '⁨$countString⁩ ساعت دیگر',
      one: '⁨$countString⁩ ساعت دیگر',
    );
    return '$_temp0';
  }

  @override
  String get introBudgetInAFewMinutes => 'چند دقیقه‌ی دیگر';

  @override
  String get lockStateUnlockKryfo => 'باز کردن قفل Kryfo';

  @override
  String get appInvalidUri => 'نشانی نامعتبر';

  @override
  String appBundleError(Object e) {
    return 'خطای بسته: ⁨$e⁩';
  }

  @override
  String appAlreadySaved(Object parsed) {
    return 'از قبل ذخیره شده: ⁨$parsed⁩';
  }

  @override
  String appLongWindow(Object line) {
    return '⁨$line⁩، بازه‌ی طولانی';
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
      other: '⁨$pString⁩ صفحه',
      one: '⁨$pString⁩ صفحه',
    );
    String _temp1 = intl.Intl.pluralLogic(
      e,
      locale: localeName,
      other: '⁨$eString⁩ رویداد',
      one: '⁨$eString⁩ رویداد',
    );
    return '⁨$line⁩ (⁨$heldString⁩ از ⁨$subsString⁩، اتصال ⁨$c⁩ ثانیه، $_temp0، $_temp1)';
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
      other: '⁨$pString⁩ صفحه',
      one: '⁨$pString⁩ صفحه',
    );
    String _temp1 = intl.Intl.pluralLogic(
      e,
      locale: localeName,
      other: '⁨$eString⁩ رویداد',
      one: '⁨$eString⁩ رویداد',
    );
    return '⁨$line⁩ (اتصال ⁨$c⁩ ثانیه، $_temp0، $_temp1)';
  }

  @override
  String appSDropped(Object host, Object secs) {
    return '⁨$host⁩ پس از ⁨$secs⁩ ثانیه قطع شد';
  }

  @override
  String appS(Object host, Object secs) {
    return '⁨$host⁩ در ⁨$secs⁩ ثانیه';
  }

  @override
  String get appTorWouldNotWake => 'Tor بیدار نشد';

  @override
  String get appCheckStarted => 'فقط شروع شد';

  @override
  String get appTorNotReadyIn => 'Tor در ۷۵ ثانیه آماده نشد';

  @override
  String get appOk => 'موفق';

  @override
  String get appOkNoRelayBegan => 'موفق، هیچ رله‌ای پاسخ نداد';

  @override
  String get appNoRelayReached => 'به هیچ رله‌ای وصل نشد';

  @override
  String get appOkCapped => 'موفق، سقف زمان';

  @override
  String appSBy(Object how, int secs, String why) {
    final intl.NumberFormat secsNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String secsString = secsNumberFormat.format(secs);

    String _temp0 = intl.Intl.selectLogic(
      why,
      {
        'push': '⁨$how⁩، ⁨$secsString⁩ ثانیه، با پوش',
        'other': '⁨$how⁩، ⁨$secsString⁩ ثانیه، با کار پس‌زمینه',
      },
    );
    return '$_temp0';
  }

  @override
  String get appAnAttachmentCouldNot => 'یک پیوست روی این گوشی ذخیره نشد';

  @override
  String get appAnAttachmentCouldNotDesk => 'یک پیوست روی این رایانه ذخیره نشد';

  @override
  String get appGroup2 => 'گروه';

  @override
  String get appVoiceMessage => 'پیام صوتی';

  @override
  String get appPhoto => 'عکس';

  @override
  String get appNewRequest => 'درخواست جدید';

  @override
  String get appSomeoneYouHaveNot => 'کسی که اضافه‌اش نکرده‌اید به شما پیام داده است';

  @override
  String appRequestFrom(String name) {
    return '$name به شما پیام داده است';
  }

  @override
  String get appSettingUpYourKeys => 'آماده‌سازی کلیدهای شما';

  @override
  String get appOpeningYourChats => 'باز کردن گفت‌وگوهای شما';

  @override
  String get appStartingTor => 'راه‌اندازی Tor';

  @override
  String get appTimedMessagesAreNot => 'پیام‌های زمان‌دار محو نمی‌شوند. Kryfo را دوباره راه‌اندازی کنید';

  @override
  String get appVoiceMessage2 => 'پیام صوتی';

  @override
  String appYou(Object body) {
    return 'شما: ⁨$body⁩';
  }

  @override
  String get appThisRoomHasAlready => 'این اتاق منقضی شده است';

  @override
  String get appYouAreAlreadyIn => 'شما از قبل در این اتاق هستید';

  @override
  String get appCouldNotMakeA => 'کلید اتاق ساخته نشد';

  @override
  String appJoined(Object linkName) {
    return 'به ⁨$linkName⁩ پیوستید';
  }

  @override
  String get roomJoinWaitingToJoin => 'در انتظار پیوستن';

  @override
  String get roomJoinNotAnswering => 'پاسخی نمی‌دهد';

  @override
  String roomJoinWaitingFor(Object room) {
    return 'منتظر اجازهٔ ورود به ⁨$room⁩…';
  }

  @override
  String get roomJoinWaitingLine => 'وقتی وارد شدید، می‌توانید اینجا بنویسید.';

  @override
  String get roomJoinNoAnswer => 'این اتاق پاسخی نمی‌دهد.';

  @override
  String get roomJoinMayHaveEnded => 'شاید به پایان رسیده باشد.';

  @override
  String get roomJoinFullShort => 'اتاق پر است';

  @override
  String get roomJoinFull => 'این اتاق پر است.';

  @override
  String get roomJoinFullLine => 'فعلاً جای خالی نیست. بعداً دوباره امتحان کنید، یا از کسی که پیوند را فرستاد بپرسید.';

  @override
  String get appBooting => 'راه‌اندازی...';

  @override
  String get appSettingUpYourIdentity => 'در حال آماده‌سازی هویت شما...';

  @override
  String get appAddSomeone => 'افزودن یک نفر';

  @override
  String get appScanTheirCodeOr => 'کد او را اسکن کنید، یا چیزی را که به شما داده جای‌گذاری کنید: یک پیوند، یک نام کاربری یا پیوند یک اتاق.';

  @override
  String get appScanTheirCodeOrDesk => 'چیزی را که به شما داده جای‌گذاری کنید: یک پیوند، یک نام کاربری یا پیوند یک اتاق.';

  @override
  String get appScanTheirCode => 'اسکن کد او';

  @override
  String get appAKryfoLinkA => 'پیوند Kryfo، پیوند اتاق یا ‎@name';

  @override
  String get appAddThem => 'افزودن';

  @override
  String get appEveryWayToAdd => 'همه‌ی راه‌های افزودن';

  @override
  String get appShowYourCodeSend => 'کدتان را نشان دهید، پیوند بفرستید، نام کاربری بگیرید';

  @override
  String get appHelloFromTheOther => 'سلام از آن سو';

  @override
  String get appIdentityRestored => 'هویت بازیابی شد';

  @override
  String get appIdentityCreated => 'هویت ساخته شد';

  @override
  String get appStartingTor30s => 'راه‌اندازی Tor (حدود ۳۰ ثانیه)...';

  @override
  String get appScanOrImportA => 'اول یک همتا را اسکن یا وارد کنید';

  @override
  String get appEncryptingSending30s => 'رمزگذاری + ارسال (حدود ۳۰ ثانیه)...';

  @override
  String get appTapStartListeningFirst => 'اول «شروع شنود» را بزنید';

  @override
  String get appYourKryfo => 'Kryfo شما';

  @override
  String get appUriCopied => 'نشانی کپی شد';

  @override
  String get appCopyUri => 'کپی نشانی';

  @override
  String get appAddAKryfo => 'افزودن یک Kryfo';

  @override
  String get appScanQr => 'اسکن QR';

  @override
  String get appPairingCode => 'کد جفت‌سازی';

  @override
  String get appOrPaste => '- یا جای‌گذاری -';

  @override
  String get commonCancel => 'لغو';

  @override
  String get appImport => 'وارد کردن';

  @override
  String get appDev => 'توسعه';

  @override
  String get appYourKryfo2 => 'Kryfo شما:';

  @override
  String get appRestoredFromDisk => 'از حافظه بازیابی شد';

  @override
  String get appStartListening => 'شروع شنود';

  @override
  String get appListening => 'در حال شنود';

  @override
  String get appShowMyQr => 'نمایش QR من';

  @override
  String get appImportPeer => 'وارد کردن همتا';

  @override
  String get appPeer => 'همتا:';

  @override
  String get appMessageWillBeEncrypted => 'پیام (رمزگذاری خواهد شد)';

  @override
  String get appEncryptSend => 'رمزگذاری + ارسال';

  @override
  String appStatus(Object status) {
    return 'وضعیت: ⁨$status⁩';
  }

  @override
  String get appSpeedPrivacy => 'سرعت و حریم خصوصی ←';

  @override
  String get appDisableAppLock => 'قفل برنامه غیرفعال شود؟';

  @override
  String get appThePinWillBe => 'PIN حذف می‌شود. هر کس گوشی شما دستش باشد، با باز کردن Kryfo آن را می‌بیند.';

  @override
  String get appDisable => 'غیرفعال کردن';

  @override
  String get appAppLockOn => 'قفل برنامه · روشن ←';

  @override
  String get appAppLockOff => 'قفل برنامه · خاموش ←';

  @override
  String get appTorIsOff => 'Tor خاموش است';

  @override
  String get appConnectedRoutedThrough3 => 'متصل · عبور از ۳ رله';

  @override
  String get appReadyToChatAddressFinishing => 'آماده‌ی گفتگو · نشانی در حال تکمیل';

  @override
  String get appTor => 'Tor';

  @override
  String get appTorIsOffTurn => 'Tor خاموش است. برای اتصال خصوصی، روشنش کنید.';

  @override
  String get appTheFirstConnectionTakes => 'اولین اتصال یکی دو دقیقه طول می‌کشد تا Tor مسیری خصوصی بسازد. پس از آن مسیر در حافظه می‌ماند، پس Kryfo دفعه‌های بعد خیلی سریع‌تر باز می‌شود.';

  @override
  String get appTorNoRelayYet => 'اتصال Tor برقرار است، اما هنوز هیچ رله‌ای پاسخ نمی‌دهد. Kryfo همچنان تلاش می‌کند و پیام‌ها همین‌جا می‌مانند تا یکی پاسخ دهد.';

  @override
  String get appRelayAndFastModes => 'حالت سریع از Tor عبور نمی‌کند و تندتر است. در تنظیمات، زیر سرعت و حریم خصوصی است و می‌گوید چه هزینه‌ای دارد.';

  @override
  String get appOffline => 'آفلاین';

  @override
  String get appTorOff => 'Tor خاموش';

  @override
  String get appTorReady => 'Tor آماده';

  @override
  String get appConnecting2 => 'در حال اتصال';

  @override
  String get appWaitingForARelay => 'در انتظار رله';

  @override
  String appStartingTorPct(Object pct) {
    return 'راه‌اندازی Tor · ⁨$pct⁩';
  }

  @override
  String get appGettingNewMessages => 'در حال دریافت پیام‌های تازه';

  @override
  String mediaProgressPausedOfWaitingFor(Object count, Object count2) {
    return 'متوقف · ⁨$count⁩ از ⁨$count2⁩ · در انتظار بقیه';
  }

  @override
  String mediaProgressReceivingMedia(Object v) {
    return 'دریافت رسانه · ⁨$v⁩';
  }

  @override
  String get mediaProgressCancelSending => 'لغو ارسال';

  @override
  String get metaReaderEndsBeforeItShould => 'زودتر از انتظار تمام می‌شود';

  @override
  String get metaReaderCouldNotBeRead => 'خوانده نشد';

  @override
  String get metaReaderExifThatCannotBe => 'EXIF ناخوانا';

  @override
  String get metaReaderSamsungTrailer => 'دنباله‌ی سامسونگ';

  @override
  String metaReaderChunk(Object type) {
    return 'تکه‌ی ⁨$type⁩';
  }

  @override
  String get metaReaderExifFlagSet => 'پرچم EXIF روشن';

  @override
  String get metaReaderXmpFlagSet => 'پرچم XMP روشن';

  @override
  String metaReaderAppBlock(Object id) {
    return 'بلوک برنامه ⁨$id⁩';
  }

  @override
  String get metaReaderUuidBox => 'جعبه‌ی uuid';

  @override
  String metaReaderBox(Object printable) {
    return 'جعبه‌ی ⁨$printable⁩';
  }

  @override
  String get metaReaderAttachedData => 'داده‌ی پیوست‌شده';

  @override
  String metaReaderItem(Object printable) {
    return 'مورد ⁨$printable⁩';
  }

  @override
  String get miuiAutostartAlreadyAllowedToRun => 'از قبل اجازه‌ی اجرا در پس‌زمینه را دارد';

  @override
  String get miuiAutostartLetKryfoRunIn => 'بگذارید Kryfo در پس‌زمینه اجرا شود';

  @override
  String get miuiAutostartYourPhonePausesApps => 'گوشی شما برای صرفه‌جویی در باتری، برنامه‌ها را متوقف می‌کند. بدون استثنا، Kryfo وقتی بسته است نمی‌تواند پیام دریافت کند.';

  @override
  String get commonAllow => 'اجازه دادن';

  @override
  String get commonSkip => 'رد شدن';

  @override
  String get miuiAutostartOpenSettings => 'باز کردن تنظیمات';

  @override
  String get miuiAutostartCouldnTOpenIt => 'باز نشد. در تنظیمات گوشی دنبال «شروع خودکار» بگردید';

  @override
  String get batteryGuideHuawei => 'هواوی و آنر برنامه‌هایی را که خودشان مدیریت می‌کنند می‌بندند. در صفحه‌ی بعد، Kryfo را پیدا کنید، «مدیریت خودکار» را خاموش کنید و «اجرای خودکار»، «اجرای ثانویه» و «اجرا در پس‌زمینه» را روشن بگذارید.';

  @override
  String get batteryGuideOppo => 'اوپو و ریلمی برنامه‌ها را در پس‌زمینه متوقف می‌کنند. در صفحه‌ی بعد، Kryfo را پیدا کنید و «اجرای خودکار» را مجاز کنید. در بخش باتری هم فعالیت در پس‌زمینه را برایش مجاز کنید.';

  @override
  String get batteryGuideVivo => 'ویوو برنامه‌ها را در پس‌زمینه متوقف می‌کند. در صفحه‌ی بعد، Kryfo را پیدا کنید و اجازه دهید در پس‌زمینه شروع شود. در بخش باتری هم مصرف بالای انرژی در پس‌زمینه را برایش مجاز کنید.';

  @override
  String get batteryGuideSamsung => 'سامسونگ برنامه‌هایی را که فکر می‌کند استفاده نمی‌شوند به خواب می‌برد. در صفحه‌ی بعد، «محدودیت‌های استفاده در پس‌زمینه» را باز کنید و Kryfo را به «برنامه‌هایی که هرگز به خواب نمی‌روند» اضافه کنید.';

  @override
  String get batteryGuideOnePlus => 'وان‌پلاس برنامه‌ها را در پس‌زمینه متوقف می‌کند. در صفحه‌ی بعد، Kryfo را پیدا کنید و «اجرای خودکار» را مجاز کنید. در بخش باتری، «بهینه نکن» را برایش انتخاب کنید.';

  @override
  String get batteryGuideXiaomiTitle => 'Kryfo را در حال اجرا نگه دارید';

  @override
  String get batteryGuideXiaomi => 'شیائومی برنامه‌ها را در پس‌زمینه متوقف می‌کند، حتی وقتی «شروع خودکار» روشن است. برای اینکه پیام‌ها همچنان برسند:';

  @override
  String get batteryGuideXiaomiStep1 => 'شروع خودکار: آن را برای Kryfo روشن کنید.';

  @override
  String get batteryGuideXiaomiStep2 => 'صرفه‌جویی باتری: Kryfo را روی «بدون محدودیت» بگذارید.';

  @override
  String get batteryGuideXiaomiStep3 => 'برنامه‌های اخیر: Kryfo را لمس کنید و نگه دارید و روی قفل بزنید، تا «پاک کردن همه» و پاک‌سازی گوشی آن را نبندند.';

  @override
  String get batteryGuideXiaomiAfter => 'اگر گوشی باز هم Kryfo را متوقف کند، تا وقتی دوباره بازش نکنید چیزی نمی‌رسد.';

  @override
  String get notificationsNewEncryptedMessagesFrom => 'پیام‌های رمزگذاری‌شده‌ی جدید از مخاطبان شما';

  @override
  String get notificationsNewMessage => 'پیام جدید';

  @override
  String get notificationsNewEncryptedMessagesFromYourContacts => 'پیام‌های رمزگذاری‌شده‌ی جدید از مخاطبان شما';

  @override
  String get notificationsNewMessage2 => 'پیام جدید';

  @override
  String get notificationsSomeone => 'یک نفر';

  @override
  String get notificationsEncrypted => 'رمزگذاری‌شده';

  @override
  String get rooms24h => '۲۴ ساعت';

  @override
  String roomsD(Object inDays) {
    return '⁨$inDays⁩ روز';
  }

  @override
  String roomsH(Object inHours) {
    return '⁨$inHours⁩ ساعت';
  }

  @override
  String get rooms24Hours => '۲۴ ساعت';

  @override
  String roomsDays(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '⁨$countString⁩ روز',
      one: '⁨$countString⁩ روز',
    );
    return '$_temp0';
  }

  @override
  String get roomsAnHour => 'یک ساعت';

  @override
  String get roomsAboutAnHour => 'حدود یک ساعت';

  @override
  String roomsHours(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '⁨$countString⁩ ساعت',
      one: '⁨$countString⁩ ساعت',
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
      other: 'حدود ⁨$countString⁩ ساعت',
      one: 'حدود ⁨$countString⁩ ساعت',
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
      other: '⁨$countString⁩ دقیقه',
      one: '⁨$countString⁩ دقیقه',
    );
    return '$_temp0';
  }

  @override
  String get roomsAMinute => 'یک دقیقه';

  @override
  String get roomsExpired => 'منقضی شده';

  @override
  String roomsDH(Object inDays, Object h) {
    return '⁨$inDays⁩ روز ⁨$h⁩ ساعت';
  }

  @override
  String roomsHM(Object inHours, Object m) {
    return '⁨$inHours⁩ ساعت ⁨$m⁩ دقیقه';
  }

  @override
  String roomsM(Object inMinutes) {
    return '⁨$inMinutes⁩ دقیقه';
  }

  @override
  String scamShieldGivesUsedName(Object shown) {
    return 'خود را ⁨$shown⁩ معرفی می‌کند، نامی که کس دیگری اینجا دارد';
  }

  @override
  String scamShieldWarning(Object noticed) {
    return '$noticed. به کسی که او را ندیده‌اید پول یا کد نفرستید.';
  }

  @override
  String get scamShieldAsksForSecret => 'کد، PIN یا کلمات بازیابی می‌خواهد';

  @override
  String get scamShieldAsksForMoneyFast => 'با عجله پول می‌خواهد';

  @override
  String get scamShieldPromisesProfit => 'وعده‌ی سود آسان می‌دهد';

  @override
  String get scamShieldClaimsSupport => 'ادعا می‌کند از Kryfo یا یک تیم پشتیبانی است';

  @override
  String get scamShieldDismiss => 'پنهان کردن';

  @override
  String scamShieldNameMatchesYourContact(Object shown) {
    return 'نامش با مخاطبتان ⁨$shown⁩ یکی است';
  }

  @override
  String get scamShieldLinksToALookalike => 'به بدلی از یک سایت شناخته‌شده پیوند می‌دهد';

  @override
  String get commonBack => 'بازگشت';

  @override
  String get archivedArchived => 'بایگانی';

  @override
  String get archivedCount0 => 'هیچ';

  @override
  String get archivedCount1 => 'یک';

  @override
  String get archivedCount2 => 'دو';

  @override
  String get archivedCount3 => 'سه';

  @override
  String get archivedCount4 => 'چهار';

  @override
  String get archivedCount5 => 'پنج';

  @override
  String get archivedCount6 => 'شش';

  @override
  String get archivedCount7 => 'هفت';

  @override
  String get archivedCount8 => 'هشت';

  @override
  String get archivedCount9 => 'نه';

  @override
  String get archivedCount10 => 'ده';

  @override
  String get archivedChatRestingHereIt => 'گفت‌وگو این‌جا آرام گرفته است. تا او چیزی ننویسد بی‌صدا می‌ماند، بعد به بالای فهرست برمی‌گردد.';

  @override
  String get archivedChatsRestingHere => 'گفت‌وگو این‌جا آرام گرفته‌اند. تا کسی چیزی ننویسد بی‌صدا می‌مانند، بعد به بالای فهرست برمی‌گردند.';

  @override
  String get archivedNothingArchived => 'چیزی بایگانی نشده';

  @override
  String get archivedArchivedChatsAreStill => 'گفت‌وگوهای بایگانی‌شده همچنان سرتاسری رمزگذاری‌شده‌اند';

  @override
  String get archivedUnarchive => 'خروج از بایگانی';

  @override
  String get avatarPickerThePeopleYouMessage => 'کسانی که به آن‌ها پیام می‌دهید هم این را می‌بینند';

  @override
  String get avatarPickerBackToYourInitial => 'برگشت به حرف اول نامتان';

  @override
  String get avatarPickerThatOneIsYours => 'این مال شماست';

  @override
  String get avatarPickerPickAFace => 'انتخاب چهره';

  @override
  String get commonSave => 'ذخیره';

  @override
  String get backupPassphraseMustBeAt => 'عبارت عبور باید دست‌کم ۱۲ کاراکتر باشد';

  @override
  String backupPassphraseAtLeast(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'دست‌کم $countString کاراکتر';
  }

  @override
  String get backupPassphrasesDonTMatch => 'عبارت‌های عبور یکی نیستند';

  @override
  String get backupBackupSavedKeepThe => 'نسخه‌ی پشتیبان ذخیره شد · عبارت عبور را امن نگه دارید';

  @override
  String get backupKryfoBackup => 'نسخه‌ی پشتیبان Kryfo';

  @override
  String get backupYourEncryptedKryfoBackup => 'نسخه‌ی پشتیبان رمزگذاری‌شده‌ی Kryfo شما. هم این فایل و هم عبارت عبورتان را امن نگه دارید؛ برای بازیابی به هر دو نیاز دارید.';

  @override
  String get backupBackUpKryfo => 'پشتیبان‌گیری از Kryfo';

  @override
  String get backupBackUp => 'پشتیبان‌گیری';

  @override
  String get backupACopyToKeep => 'یک نسخه برای نگه داشتن. این گوشی همان‌طور که هست ادامه می‌دهد.';

  @override
  String get backupACopyToKeepDesk => 'یک نسخه برای نگه داشتن. این رایانه همان‌طور که هست ادامه می‌دهد.';

  @override
  String get backupMoveToAnotherDevice => 'انتقال به دستگاه دیگر';

  @override
  String get backupTheFileTakesThis => 'فایل این هویت را با خود می‌برد. همین که ساخته شود، این گوشی از کار می‌ایستد: دیگر چیز تازه‌ای این‌جا نمی‌رسد و هر چه از این‌جا فرستاده شود به دست کسی نمی‌رسد.';

  @override
  String get backupTheFileTakesThisDesk => 'فایل این هویت را با خود می‌برد. همین که ساخته شود، این رایانه از کار می‌ایستد: دیگر چیز تازه‌ای این‌جا نمی‌رسد و هر چه از این‌جا فرستاده شود به دست کسی نمی‌رسد.';

  @override
  String get backupOneEncryptedFileYour => 'یک فایل رمزگذاری‌شده: هویت شما، مخاطبانتان، همه‌ی پیام‌ها، و همه‌ی عکس‌ها، پیام‌های صوتی و فایل‌ها. آن را با عبارت عبور در دستگاه دیگر وارد کنید. تا آن موقع هنوز می‌توانید نظرتان را عوض کنید و روی همین گوشی بمانید.';

  @override
  String get backupOneEncryptedFileYourIdentityYour => 'یک فایل رمزگذاری‌شده: هویت شما، مخاطبانتان، همه‌ی پیام‌ها، و همه‌ی عکس‌ها، پیام‌های صوتی و فایل‌هایی که همین حالا روی این گوشی است. هر چه بعد از امروز گفته شود در آن نیست، پس هر وقت مهم بود یکی دیگر بسازید. برای بازیابی، هم فایل را لازم دارید و هم عبارت عبور را.';

  @override
  String get backupOneEncryptedFileYourIdentityYourDesk => 'یک فایل رمزگذاری‌شده: هویت شما، مخاطبانتان، همه‌ی پیام‌ها، و همه‌ی عکس‌ها، پیام‌های صوتی و فایل‌هایی که همین حالا روی این رایانه است. هر چه بعد از امروز گفته شود در آن نیست، پس هر وقت مهم بود یکی دیگر بسازید. برای بازیابی، هم فایل را لازم دارید و هم عبارت عبور را.';

  @override
  String get backupPassphrase => 'عبارت عبور';

  @override
  String get backupConfirmPassphrase => 'تکرار عبارت عبور';

  @override
  String backupWriting(Object progress) {
    return 'در حال نوشتن… ⁨$progress⁩';
  }

  @override
  String get backupSaveComesAfter => 'وقتی فایل آماده شد، انتخاب می‌کنید کجا ذخیره‌اش کنید.';

  @override
  String get backupSaving => 'در حال ذخیره…';

  @override
  String backupSavedIn(String place) {
    return 'نسخه‌ی پشتیبان در ⁨$place⁩ ذخیره شد · عبارت عبور را امن نگه دارید';
  }

  @override
  String get backupNotSaved => 'نسخه‌ی پشتیبان ذخیره نشد. فایل هنوز اینجاست.';

  @override
  String get backupNotSavedNoSpace => 'جایی که برای ذخیره انتخاب کردید فضای کافی نداشت. فایل هنوز اینجاست، جای دیگری انتخاب کنید یا فضا آزاد کنید.';

  @override
  String get backupShareInstead => 'هم‌رسانی به‌جای آن';

  @override
  String get backupSavedUnchecked => 'نسخه‌ی پشتیبان ذخیره شد، ولی Kryfo نتوانست آن را بررسی کند';

  @override
  String get backupHandedOver => 'نسخه‌ی پشتیبان به برنامه‌ای که انتخاب کردید داده شد · بررسی کنید که رسیده باشد';

  @override
  String get backupMoveReachedTitle => 'فایل به گوشی جدیدتان رسید؟';

  @override
  String get backupMoveReachedTitleDesk => 'فایل به دستگاه جدیدتان رسید؟';

  @override
  String get backupMoveReachedLine => 'این گوشی را نگه دارید تا فایل را آنجا باز کنید.';

  @override
  String get backupMoveReachedLineDesk => 'این رایانه را نگه دارید تا فایل را آنجا باز کنید.';

  @override
  String get backupFinishTheMove => 'پایان انتقال';

  @override
  String get backupNotYet => 'هنوز نه';

  @override
  String get backupCreating => 'در حال ساختن…';

  @override
  String get backupMakeTheFileAnd => 'ساختن فایل و انتقال';

  @override
  String get backupCreateBackup => 'ساختن نسخه‌ی پشتیبان';

  @override
  String get backupNotMade => 'نسخه‌ی پشتیبان ساخته نشد. دوباره امتحان کنید.';

  @override
  String get backupNoSpace => 'فضای خالی این گوشی برای ساختن نسخه‌ی پشتیبان کافی نیست. کمی فضا آزاد کنید و دوباره امتحان کنید.';

  @override
  String get backupNoSpaceDesk => 'فضای خالی این رایانه برای ساختن نسخه‌ی پشتیبان کافی نیست. کمی فضا آزاد کنید و دوباره امتحان کنید.';

  @override
  String get commonPhoneFull => 'حافظه‌ی گوشی پر است. کمی فضا آزاد کنید و دوباره امتحان کنید.';

  @override
  String get commonPhoneFullDesk => 'فضای این رایانه پر شده است. کمی فضا آزاد کنید و دوباره امتحان کنید.';

  @override
  String get backupHiddenNotIn => 'گفت‌وگوهای پنهان در آن نیستند.';

  @override
  String get backupHiddenIncluded => 'گفت‌وگوهای پنهان شما هم در آن هستند.';

  @override
  String get backupMoveHiddenStay => 'گفت‌وگوهای پنهان روی همین گوشی می‌مانند و همراه آن پاک می‌شوند.';

  @override
  String get backupMoveHiddenStayDesk => 'گفت‌وگوهای پنهان روی همین رایانه می‌مانند و همراه آن پاک می‌شوند.';

  @override
  String get backupHiddenGone => 'گفت‌وگوهای پنهان شما وقتی Kryfo قفل شد بسته شدند. آن‌ها را با PIN گفت‌وگوهای پنهان باز کنید و از همان‌جا نسخه‌ی پشتیبان بگیرید.';

  @override
  String get blockedBlocked => 'مسدودشده‌ها';

  @override
  String get blockedNoOneIsBlocked => 'کسی مسدود نشده';

  @override
  String get commonUnblock => 'رفع مسدودیت';

  @override
  String get bridgesConnected => 'متصل';

  @override
  String get bridgesFromTheTorProject => 'از پروژه‌ی Tor';

  @override
  String get bridgesPasteFromClipboard => 'جای‌گذاری از بریده‌دان';

  @override
  String bridges1LineSaved(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '⁨$countString⁩ خط ذخیره شد',
      one: '⁨$countString⁩ خط ذخیره شد',
    );
    return '$_temp0';
  }

  @override
  String get bridgesWhenYouAskFor => 'وقتی پل درخواست می‌کنید، پروژه‌ی Tor نشانی IP شما را می‌بیند. این عادی است: Tor Browser و همه‌ی برنامه‌های Tor همین‌طور پل می‌گیرند، و تنها چیزی که از این می‌فهمند این است که کسی پل خواسته است. چیزی درباره‌ی گفت‌وگوهای شما نمی‌فهمند.';

  @override
  String get cameraNoCameraOnThis => 'این گوشی دوربین ندارد';

  @override
  String get cameraCameraNotAvailable => 'دوربین در دسترس نیست';

  @override
  String get cameraCameraPermissionIsOff => 'اجازه‌ی دوربین خاموش است';

  @override
  String get cameraOpenSettings => 'باز کردن تنظیمات';

  @override
  String get cameraCouldNotStripThat => 'حذف فراداده‌ی آن عکس ممکن نشد، کنار گذاشته شد';

  @override
  String get cameraNoPhotoCameOut => 'عکسی گرفته نشد';

  @override
  String get cameraCouldNotStartRecording => 'ضبط شروع نشد';

  @override
  String get cameraTheRecordingWasLost => 'ضبط از دست رفت';

  @override
  String get cameraACopyIsIn => 'یک نسخه در عکس‌هایتان هست';

  @override
  String get cameraCouldNotSaveA => 'ذخیره‌ی یک نسخه روی این گوشی ممکن نشد';

  @override
  String get cameraTooLongForA => 'برای یک پیام زیادی طولانی است · حداکثر ۵۰ مگابایت';

  @override
  String get cameraNeverSavedToYour => 'هرگز در عکس‌هایتان ذخیره نمی‌شود';

  @override
  String get cameraNoExifNeverSaved => 'بدون EXIF، هرگز در عکس‌هایتان ذخیره نمی‌شود';

  @override
  String get cameraRec => 'ضبط';

  @override
  String get cameraSwitchCamera => 'تعویض دوربین';

  @override
  String get cameraStopRecording => 'توقف ضبط';

  @override
  String get cameraStartRecording => 'شروع ضبط';

  @override
  String get cameraTakeAPhoto => 'گرفتن عکس';

  @override
  String get cameraKeepACopy => 'نگه داشتن یک نسخه';

  @override
  String get cameraUseThis => 'استفاده از این';

  @override
  String get chatYouAreOfflineThis => 'آفلاین هستید · وقتی دوباره وصل شوید، خودش فرستاده می‌شود';

  @override
  String get chatStillConnectingToTor => 'هنوز در حال اتصال به Tor · خودش فرستاده می‌شود';

  @override
  String chatS(Object seconds) {
    return '⁨$seconds⁩ ثانیه';
  }

  @override
  String chatM(Object seconds) {
    return '⁨$seconds⁩ دقیقه';
  }

  @override
  String chatH(Object seconds) {
    return '⁨$seconds⁩ ساعت';
  }

  @override
  String chatD(Object seconds) {
    return '⁨$seconds⁩ روز';
  }

  @override
  String get chat0s => '۰ ثانیه';

  @override
  String chatHM(Object h, Object m) {
    return '⁨$h⁩:⁨$m⁩ ساعت';
  }

  @override
  String chatMS(Object m, Object s) {
    return '⁨$m⁩:⁨$s⁩ دقیقه';
  }

  @override
  String chatS2(Object s) {
    return '⁨$s⁩ ثانیه';
  }

  @override
  String get chatNewMessages => 'پیام‌های جدید';

  @override
  String chatEarlierMessagesArrived(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '⁨$countString⁩ پیام قبلی رسید',
      one: '⁨$countString⁩ پیام قبلی رسید',
    );
    return '$_temp0';
  }

  @override
  String get chatUnsave => 'لغو ذخیره';

  @override
  String get chatForward => 'بازارسال';

  @override
  String get commonShare => 'هم‌رسانی';

  @override
  String get commonCopied => 'کپی شد';

  @override
  String get commonCopy => 'کپی';

  @override
  String get chatUnpin => 'برداشتن سنجاق';

  @override
  String get chatPin => 'سنجاق';

  @override
  String get chatStopSending => 'توقف ارسال';

  @override
  String get chatUnsend => 'پس گرفتن';

  @override
  String get commonEdit => 'ویرایش';

  @override
  String get chatYou => 'شما';

  @override
  String get chatUnsendMessage => 'پس گرفتن پیام';

  @override
  String get chatItDisappearsWithNo => 'برای همه حذف می‌شود.';

  @override
  String chatThisChatHasPins(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'این گفت‌وگو از قبل ⁨$countString⁩ سنجاق دارد',
      one: 'این گفت‌وگو از قبل ⁨$countString⁩ سنجاق دارد',
    );
    return '$_temp0';
  }

  @override
  String get chatUnpinThisMessage => 'سنجاق این پیام برداشته شود؟';

  @override
  String get chatPinThisMessage => 'این پیام سنجاق شود؟';

  @override
  String get chatItLeavesThePinned => 'برای هر دوی شما از فهرست سنجاق‌شده‌ها بیرون می‌رود.';

  @override
  String get chatItGoesUnderThe => 'برای هر دوی شما، زیر سنجاق بالای گفت‌وگو قرار می‌گیرد.';

  @override
  String get chatPinIt => 'سنجاق کردن';

  @override
  String get chatNotNow => 'فعلاً نه';

  @override
  String get chatEditMessage => 'ویرایش پیام';

  @override
  String get chat30Seconds => '۳۰ ثانیه';

  @override
  String get chat1Minute => '۱ دقیقه';

  @override
  String get chat5Minutes => '۵ دقیقه';

  @override
  String get chat1Hour => '۱ ساعت';

  @override
  String get chat24Hours => '۲۴ ساعت';

  @override
  String get chatGhostTimer => 'پیام‌های زمان‌دار';

  @override
  String get chatHowLongAfterReading => 'پیام‌ها چه مدت پس از خوانده شدن محو شوند؟ پیام‌های شما از لحظه‌ی فرستادن حساب می‌شوند.';

  @override
  String get chatCamera => 'دوربین';

  @override
  String get chatNoExifNeverSaved => 'بدون EXIF، هرگز در عکس‌هایتان ذخیره نمی‌شود';

  @override
  String get chatGallery => 'گالری';

  @override
  String get chatVideo => 'ویدیو';

  @override
  String get chatGifFromPhone => 'گیف از گوشی';

  @override
  String get chatGifFromPhoneDesk => 'گیف از رایانه';

  @override
  String get chatFile2 => 'فایل';

  @override
  String chatSendThis(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'این فایل‌ها فرستاده شوند؟',
      one: 'این فایل فرستاده شود؟',
    );
    return '$_temp0';
  }

  @override
  String get chatSendIt => 'ارسال';

  @override
  String get chatCouldNotReadThat => 'آن فایل خوانده نشد';

  @override
  String get chatFileEmpty => 'آن فایل خالی است';

  @override
  String get chatCouldNotCleanThat => 'تمیز کردن آن ویدیو ممکن نشد';

  @override
  String get chatGifTooBig8 => 'گیف بزرگ است · حداکثر ۸ مگابایت';

  @override
  String get chatCouldNotCleanThatGif => 'تمیز کردن آن گیف ممکن نشد';

  @override
  String get chatTorIsNotUp => 'Tor هنوز وصل نیست · بدون پیش‌نمایش پیوند';

  @override
  String get chatCouldnTReachIt => 'به صفحه دسترسی نشد · بدون پیش‌نمایش پیوند';

  @override
  String get chatNoTitleCameBack => 'این صفحه عنوانی ندارد · بدون پیش‌نمایش پیوند';

  @override
  String get chatCouldnTFetchIt => 'پیش‌نمایش بارگیری نشد';

  @override
  String get chatNoSignalSessionRe => 'نشست Signal نیست. دوباره جفت کنید';

  @override
  String get chatMessageUnavailable => 'پیام در دسترس نیست';

  @override
  String get chatYou2 => 'شما';

  @override
  String get chatThem => 'او';

  @override
  String get chatVoiceMessage => 'پیام صوتی';

  @override
  String get chatQuotedPhoto => 'عکس';

  @override
  String get chatViewContact => 'دیدن مخاطب';

  @override
  String get chatUnmuteNotifications => 'باصدا کردن اعلان‌ها';

  @override
  String get chatMuteNotifications => 'بی‌صدا کردن اعلان‌ها';

  @override
  String get chatArchiveChat => 'بایگانی گفت‌وگو';

  @override
  String get chatWallpaper => 'تصویر زمینه';

  @override
  String get chatNoteOnThisContact => 'یادداشت درباره‌ی این مخاطب';

  @override
  String get chatPinToTop => 'سنجاق به بالا';

  @override
  String get chatBlockContact => 'مسدود کردن مخاطب';

  @override
  String get chatUnpinned => 'سنجاق برداشته شد';

  @override
  String get chatPinnedToTop => 'به بالا سنجاق شد';

  @override
  String get chatJustForYouNever => 'فقط برای شما. هرگز فرستاده نمی‌شود و هرگز از این گوشی بیرون نمی‌رود.';

  @override
  String get chatJustForYouNeverDesk => 'فقط برای شما. هرگز فرستاده نمی‌شود و هرگز از این رایانه بیرون نمی‌رود.';

  @override
  String get chatAQuietReminder => 'یک یادآوری آرام…';

  @override
  String get chatNoteSaved => 'یادداشت ذخیره شد';

  @override
  String get chatEveryMessageHereIs => 'همه‌ی پیام‌های این‌جا از این گوشی حذف می‌شوند. این کار فقط نسخه‌ی شما را خالی می‌کند و به دستگاه او دست نمی‌زند.';

  @override
  String get chatEveryMessageHereIsDesk => 'همه‌ی پیام‌های این‌جا از این رایانه حذف می‌شوند. این کار فقط نسخه‌ی شما را خالی می‌کند و به دستگاه او دست نمی‌زند.';

  @override
  String get chatClear => 'خالی کردن';

  @override
  String get chatClearChatTitle => 'خالی کردن گفت‌وگو';

  @override
  String chatClearAlsoFor(String name) {
    return 'برای $name هم خالی شود';
  }

  @override
  String get chatClearOnlyYou => 'فقط برای شما خالی شود؟';

  @override
  String get chatClearForBoth => 'برای هر دو نفر خالی شود؟';

  @override
  String get chatClearNeedsLatest => 'طرف مقابل باید آخرین نسخهٔ Kryfo را داشته باشد';

  @override
  String get chatBlockThisContact => 'این مخاطب مسدود شود؟';

  @override
  String get chatTheirMessagesStopArriving => 'دیگر پیامی از او نمی‌رسد و از گفت‌وگوهایتان ناپدید می‌شود. هرگز به او گفته نمی‌شود. هر وقت خواستید، می‌توانید از تنظیمات رفع مسدودیت کنید.';

  @override
  String get commonBlock => 'مسدود کردن';

  @override
  String get chatSaved => 'ذخیره شد';

  @override
  String get chatRemovedFromSaved => 'از ذخیره‌شده‌ها برداشته شد';

  @override
  String get chatForwardTo => 'بازارسال به';

  @override
  String get chatNoContactsToForward => 'مخاطبی برای بازارسال نیست';

  @override
  String get chatToday => 'امروز';

  @override
  String get chatYesterday => 'دیروز';

  @override
  String get chatThisMessageCanT => 'این پیام را نمی‌توان نشان داد';

  @override
  String get chatJumpToTheNewest => 'رفتن به تازه‌ترین';

  @override
  String get chatBuildingAPrivateRoute => 'در حال ساختن مسیری خصوصی · اولین اتصال کند است، بعدی‌ها سریع‌اند. هر چه الان بفرستید در صف می‌ماند و خودش می‌رسد.';

  @override
  String get chatTheNextPhotoYou => 'عکس بعدی که می‌فرستید محافظت‌شده باز می‌شود · Kryfo جلوی اسکرین‌شات از آن را می‌گیرد';

  @override
  String get chatPhotoProtectionOff => 'محافظت عکس خاموش';

  @override
  String get chatAcceptToReplyThey => 'برای پاسخ دادن بپذیرید. تا وقتی نپذیرفته‌اید، او فقط یک پیام دیگر می‌تواند بفرستد.';

  @override
  String chatIntroducedYouAcceptTo(Object introducer) {
    return 'معرفی از طرف ⁨$introducer⁩. برای پاسخ دادن بپذیرید.';
  }

  @override
  String chatIntroducedYouSayHello(Object vouchNames) {
    return 'معرفی از طرف ⁨$vouchNames⁩. سلام کنید؛ کارت شما هم به دست او رسیده.';
  }

  @override
  String get chatIntroduceTo => 'معرفی به...';

  @override
  String get chatAcceptThemFirst => 'اول او را بپذیرید';

  @override
  String get chatMessageRequest => 'درخواست پیام';

  @override
  String get chatSeesInRequests => 'آن را در درخواست‌هایش می‌بیند و می‌تواند بپذیرد.';

  @override
  String get chatWaitingForThemTo => 'در انتظار اینکه درخواستتان را بپذیرد';

  @override
  String get chatWaitsToSend => 'در انتظار ارسال';

  @override
  String get chatSendsWhenAccepted => 'وقتی بپذیرد فرستاده می‌شود';

  @override
  String get chatTheyMayNotKnow => 'شاید نداند که پذیرفته‌اید';

  @override
  String get chatYouBlockedThisContact => 'این مخاطب را مسدود کرده‌اید';

  @override
  String get chatSupporter => 'هوادار';

  @override
  String get chatEncryptedDirect => 'رمزگذاری‌شده · مستقیم';

  @override
  String get chatEncryptedOverTor => 'رمزگذاری‌شده · از راه Tor';

  @override
  String get chatSearchThisChat => 'جست‌وجو در این گفت‌وگو';

  @override
  String get chatContactOptions => 'گزینه‌های مخاطب';

  @override
  String get commonClose => 'بستن';

  @override
  String get chatFindInConversation => 'یافتن در گفت‌وگو';

  @override
  String get chatNoMatches => 'موردی پیدا نشد';

  @override
  String chatOf(int count, int pos) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);
    final intl.NumberFormat posNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String posString = posNumberFormat.format(pos);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '*⁨$posString⁩* از ⁨$countString⁩ مورد',
      one: '*⁨$posString⁩* از ⁨$countString⁩ مورد',
    );
    return '$_temp0';
  }

  @override
  String get chatPreviousMatch => 'مورد قبلی';

  @override
  String get chatNextMatch => 'مورد بعدی';

  @override
  String get chatPhotoUnavailable => 'عکس در دسترس نیست';

  @override
  String get chatDelivered => 'رسید';

  @override
  String get chatEdited => 'ویرایش‌شده';

  @override
  String get chatFailedTapToRetry => 'ناموفق · برای تلاش دوباره بزنید';

  @override
  String get chatReplyingTo => 'پاسخ به او';

  @override
  String get chatReplyingToYourself => 'پاسخ به خودتان';

  @override
  String get chatReply => 'پاسخ';

  @override
  String get chatSayHi => 'سلام کنید.';

  @override
  String get chatTheirWordsComing => 'پیام‌هایش در راه است…';

  @override
  String get chatJustTheTwoOf => 'فقط شما دو نفر، با رمزگذاری سرتاسری.';

  @override
  String get chatSealLine => 'رمزگذاری سرتاسری';

  @override
  String get chatSayHiSoThey => 'سلام کنید تا شما را ببیند';

  @override
  String get chatTheyWonTKnow => 'تا اولین پیامتان به دستش نرسد، نمی‌داند که او را اضافه کرده‌اید.';

  @override
  String get chatWave => 'دست تکان دهید';

  @override
  String get chatMicPermissionNeeded => 'اجازه‌ی میکروفون لازم است';

  @override
  String get chatTheMicWouldNot => 'میکروفون روشن نشد. دوباره امتحان کنید';

  @override
  String get chatReleaseToCancel => 'برای لغو رها کنید';

  @override
  String get chatVoiceHiddenSlideTo => 'صدا تغییر کرده · برای لغو بکشید';

  @override
  String get chatSlideToCancel => 'برای لغو بکشید';

  @override
  String get chatGhostMode => 'پیام‌های زمان‌دار';

  @override
  String chatMessagesBurnAfter(Object humanBurn) {
    return 'پس از ⁨$humanBurn⁩ محو می‌شوند';
  }

  @override
  String get chatTimedMessages => 'پیام‌های زمان‌دار';

  @override
  String get chatOpenTheCamera => 'باز کردن دوربین';

  @override
  String get chatMessage => 'پیام';

  @override
  String get commonSend => 'ارسال';

  @override
  String get chatHoldToRecord => 'برای ضبط پیام صوتی نگه دارید';

  @override
  String get chatSecurityCodeChanged => 'کد امنیتی تغییر کرد';

  @override
  String get chatCompareTitle => 'شماره‌ی امنیتی را مقایسه کنید';

  @override
  String chatCompareLine(Object peerName) {
    return 'سه واژه را می‌شود کپی کرد. برای اینکه بدانید این گفت‌وگو واقعاً با ⁨$peerName⁩ است، شماره‌ی امنیتی را با او مقایسه کنید، حضوری یا در یک تماس.';
  }

  @override
  String get chatCompareLater => 'بعداً';

  @override
  String get chatCompareNow => 'مقایسه';

  @override
  String chatKeyHeldLine(Object peerName) {
    return 'شما پیش‌تر ⁨$peerName⁩ را تأیید کرده بودید. تا وقتی شماره‌ی تازه را بررسی نکنید یا کلید تازه را نپذیرید، چیزی فرستاده نمی‌شود. پیام‌های او همچنان می‌رسد.';
  }

  @override
  String get chatCheckTheNumber => 'بررسی شماره';

  @override
  String get chatAcceptNewKey => 'پذیرفتن کلید تازه';

  @override
  String get chatAcceptNewKeyTitle => 'کلید تازه‌اش را بپذیرید؟';

  @override
  String chatAcceptNewKeyLine(Object peerName) {
    return 'در این صورت Kryfo بدون بررسی به کلید تازه می‌فرستد و ⁨$peerName⁩ دیگر تأییدشده نشان داده نمی‌شود. هر وقت بخواهید می‌توانید دوباره تأییدش کنید.';
  }

  @override
  String chatMayHaveReinstalledOr(Object peerName) {
    return 'شاید ⁨$peerName⁩ برنامه را دوباره نصب کرده باشد، یا ممکن است کسی خودش را جای او جا بزند. برای اطمینان، شماره‌های امنیتی را مقایسه کنید.';
  }

  @override
  String get chatOk => 'باشه';

  @override
  String get chatVerify => 'تأیید';

  @override
  String get cleanKryfoCanTClean => 'Kryfo هنوز نمی‌تواند این نوع فایل را تمیز کند.';

  @override
  String get cleanThisIsAMotion => 'این یک عکس متحرک است.';

  @override
  String get cleanThisPictureIsToo => 'این تصویر برای تمیز کردن در این‌جا خیلی بزرگ است.';

  @override
  String get cleanThisFileIsDamaged => 'این فایل آسیب دیده یا ناقص است.';

  @override
  String get cleanKryfoCouldNotMake => 'Kryfo نتوانست این یکی را تمیز کند.';

  @override
  String get cleanNotEnoughRoomOn => 'فضای کافی روی گوشی نیست.';

  @override
  String get cleanNotEnoughRoomOnDesk => 'فضای کافی روی رایانه نیست.';

  @override
  String get cleanKryfoCouldNotOpen => 'Kryfo نتوانست آن فایل را باز کند.';

  @override
  String get cleanItCleansJpegPng => 'فایل‌های JPEG، PNG، WebP، HEIC، AVIF، GIF، MP4 و MOV را تمیز می‌کند. چیزی تغییر نکرد.';

  @override
  String get cleanItHoldsAShort => 'کنار تصویر یک ویدیوی کوتاه دارد، و Kryfo هنوز نمی‌تواند آن بخش را تمیز کند. حالت متحرک را در دوربینتان خاموش کنید، یا از آن اسکرین‌شات بفرستید.';

  @override
  String get cleanPicturesOver64Mb => 'تصویرهای بزرگ‌تر از ۶۴ مگابایت روی گوشی تمیز نمی‌شوند. چیزی تغییر نکرد.';

  @override
  String get cleanPicturesOver64MbDesk => 'تصویرهای بزرگ‌تر از ۶۴ مگابایت روی رایانه تمیز نمی‌شوند. چیزی تغییر نکرد.';

  @override
  String get cleanKryfoCouldNotRead => 'Kryfo نتوانست آن را تا آخر بخواند، پس آن را تمیز نمی‌نامد. نسخه‌ای ساخته نشد.';

  @override
  String get cleanSomethingInsideIsOf => 'چیزی در آن هست که Kryfo نمی‌داند چطور حذفش کند، پس نسخه‌ای ساخته نشد.';

  @override
  String get cleanFreeSomeSpaceAnd => 'کمی فضا خالی کنید و دوباره امتحان کنید. چیزی تغییر نکرد.';

  @override
  String get cleanTheAppThatShared => 'شاید برنامه‌ای که آن را هم‌رسانی کرده، پسش گرفته باشد. دوباره هم‌رسانی‌اش کنید.';

  @override
  String get cleanTheAppThatSharedDesk => 'شاید جابه‌جا شده یا برنامه‌ی دیگری بازش کرده است. دوباره انتخابش کنید.';

  @override
  String get cleanNoAppOnThis => 'هیچ برنامه‌ای روی این گوشی فایل را نگرفت.';

  @override
  String get cleanCouldNotSaveIt => 'ذخیره نشد. ببینید گوشی جا دارد یا نه.';

  @override
  String get cleanCouldNotSaveItDesk => 'ذخیره نشد. ببینید رایانه جا دارد یا نه.';

  @override
  String get cleanTheOriginalIsGone => 'نسخه‌ی اصلی حذف شد. نسخه‌ی تمیز می‌ماند.';

  @override
  String get cleanAndroidWouldNotDelete => 'اندروید آن را حذف نکرد. خودتان آن را از گالری حذف کنید.';

  @override
  String get cleanCleanCopy => 'نسخه‌ی تمیز';

  @override
  String get cleanShareCleanCopy => 'هم‌رسانی نسخه‌ی تمیز';

  @override
  String get cleanSaveToGallery => 'ذخیره در گالری';

  @override
  String get cleanSaveToGalleryDesk => 'ذخیره‌ی نسخه‌ی تمیز';

  @override
  String get commonStop => 'توقف';

  @override
  String get cleanReadingTheFile => 'خواندن فایل';

  @override
  String get cleanCleaning => 'در حال تمیز کردن';

  @override
  String cleanOf(Object prettySize, Object prettySize2) {
    return '⁨$prettySize⁩ از ⁨$prettySize2⁩';
  }

  @override
  String get cleanEverythingStaysOnThis => 'همه‌چیز روی این گوشی می‌ماند.';

  @override
  String get cleanEverythingStaysOnThisDesk => 'همه‌چیز روی این رایانه می‌ماند.';

  @override
  String get cleanAlreadyClean => 'از قبل تمیز است.';

  @override
  String get cleanClean => 'تمیز شد.';

  @override
  String get cleanThereWasNothingTo => 'چیزی برای یافتن نبود.';

  @override
  String get cleanNothingLeftToFind => 'دیگر چیزی برای یافتن نمانده.';

  @override
  String get cleanSameVideoSameQuality => 'همان ویدیو، همان کیفیت';

  @override
  String get cleanSamePictureSameQuality => 'همان تصویر، همان کیفیت';

  @override
  String get cleanSamePicture => 'همان تصویر';

  @override
  String cleanRemoved(Object label) {
    return '⁨$label⁩، حذف شد';
  }

  @override
  String get cleanRemoved2 => 'حذف شد';

  @override
  String get cleanWithTheLocationInside => 'با موقعیت مکانی درونش. هر کس آن را به دست بیاورد، خیابانتان را هم دارد.';

  @override
  String get cleanWithEverythingItKnew => 'با هر آنچه می‌دانست، هنوز درونش.';

  @override
  String get cleanOriginal => 'اصلی';

  @override
  String get cleanClean2 => 'تمیز';

  @override
  String get cleanSavedToYourGallery => 'در گالری‌تان ذخیره شد.';

  @override
  String get cleanSavedToYourGalleryDesk => 'همان‌جایی که انتخاب کردید ذخیره شد.';

  @override
  String cleanTheOriginalIsStill(Object what) {
    return 'نسخه‌ی اصلی هم هنوز آن‌جاست، ⁨$what⁩';
  }

  @override
  String cleanTheOriginalIsStillWhereIt(Object what) {
    return 'نسخه‌ی اصلی هنوز همان‌جایی است که بود، ⁨$what⁩ Kryfo نمی‌تواند از این‌جا حذفش کند، پس آن را در برنامه‌ای که از آن آمده حذف کنید.';
  }

  @override
  String get cleanDeleteTheOriginal => 'حذف نسخه‌ی اصلی';

  @override
  String get cleanKeepBoth => 'نگه داشتن هر دو';

  @override
  String get commonDone => 'تمام';

  @override
  String get cleanAndroidWillAskYou => 'اندروید از شما تأیید می‌خواهد';

  @override
  String get contactYourNameForThem => 'نام مستعار';

  @override
  String get contactStaysOnThisPhone => 'روی این گوشی می‌ماند. او هرگز آن را نمی‌بیند.';

  @override
  String get contactStaysOnThisPhoneDesk => 'روی این رایانه می‌ماند. او هرگز آن را نمی‌بیند.';

  @override
  String get contactClear => 'حذف';

  @override
  String get contactMessage => 'پیام';

  @override
  String get contactKeysVerified => 'کلیدها تأییدشده';

  @override
  String get contactVerifyKeys => 'تأیید کلیدها';

  @override
  String get contactVouches => 'توصیه‌ها';

  @override
  String get contactUnmute => 'باصدا کردن';

  @override
  String get contactMute => 'بی‌صدا کردن';

  @override
  String get contactUnpin => 'برداشتن سنجاق';

  @override
  String get contactPinToTop => 'سنجاق به بالا';

  @override
  String get contactArchive => 'بایگانی';

  @override
  String get contactOutOfTheList => 'از فهرست بیرون می‌رود تا دوباره بنویسد';

  @override
  String contactBlock(Object name) {
    return '⁨$name⁩ مسدود شود؟';
  }

  @override
  String get contactTheirMessagesStopArriving => 'دیگر پیامی از او نمی‌رسد. به او گفته نمی‌شود.';

  @override
  String get contactDeleteChat => 'حذف گفت‌وگو';

  @override
  String get contactMessagesAndContactGone => 'پیام‌ها و مخاطب از این گوشی حذف می‌شوند';

  @override
  String get contactMessagesAndContactGoneDesk => 'پیام‌ها و مخاطب از این رایانه حذف می‌شوند';

  @override
  String get contactDeleteThisChat => 'این گفت‌وگو حذف شود؟';

  @override
  String get contactEveryMessageAndThe => 'همه‌ی پیام‌ها و خود مخاطب از این گوشی حذف می‌شوند. چیزی برای او فرستاده نمی‌شود.';

  @override
  String get contactEveryMessageAndTheDesk => 'همه‌ی پیام‌ها و خود مخاطب از این رایانه حذف می‌شوند. چیزی برای او فرستاده نمی‌شود.';

  @override
  String get commonDelete => 'حذف';

  @override
  String get contactDeleted => 'حذف شد';

  @override
  String get contactToday => 'امروز';

  @override
  String contactD(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '⁨$count⁩ روز',
    );
    return '$_temp0';
  }

  @override
  String contactMo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '⁨$count⁩ ماه',
    );
    return '$_temp0';
  }

  @override
  String contactY(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '⁨$count⁩ سال',
    );
    return '$_temp0';
  }

  @override
  String get contactVerified => 'تأییدشده';

  @override
  String get contactChatting => 'سابقه‌ی گفت‌وگو';

  @override
  String get contactNothingSharedYet => 'هنوز چیزی هم‌رسانی نشده';

  @override
  String contactSharedMedia(Object count) {
    return 'رسانه‌های مشترک · ⁨$count⁩';
  }

  @override
  String get donateBitcoin => 'Bitcoin';

  @override
  String get donateText => '₿';

  @override
  String get donateBadgeUnlocks => 'نشان باز می‌شود';

  @override
  String get donateMonero => 'Monero';

  @override
  String get donateManualNoBadge => 'دستی · بدون نشان';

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
        'supporter': 'پرداخت bitcoin قبلی شما دیده شد · نشان هوادار باز شد',
        'patron': 'پرداخت bitcoin قبلی شما دیده شد · نشان حامی باز شد',
        'guardian': 'پرداخت bitcoin قبلی شما دیده شد · نشان نگهبان باز شد',
        'other': 'پرداخت bitcoin قبلی شما دیده شد · نشان هوادار باز شد',
      },
    );
    return '$_temp0';
  }

  @override
  String get donateSupport => 'حمایت';

  @override
  String get donateKeepKryfo => 'Kryfo را *مستقل* نگه دارید';

  @override
  String get donateNoAdsNoInvestors => 'نه تبلیغ، نه سرمایه‌گذار، نه چیزی برای فروش. با کمک دوستدارانش می‌چرخد.';

  @override
  String get donateBackItAnonymouslyBadge => 'ناشناس حمایت کنید. نشان اختیاری است.\n*همه‌ی امکانات حریم خصوصی رایگان است.*';

  @override
  String get donateAuditTitle => 'به تأمین هزینهٔ یک ممیزی امنیتی کمک کنید';

  @override
  String get donateAuditLine => 'کمک‌های مالی اینجا صرف یک ممیزی مستقل می‌شود. گزارش کامل آن عمومی خواهد شد.';

  @override
  String get donateCard => 'کارت';

  @override
  String get donateCardOneTime => 'یک کمک مالی یک‌باره در مرورگر شما. مبلغ را خودتان انتخاب می‌کنید.';

  @override
  String get donateCardMarios => 'تا وقتی میزبان مالی ما راه بیفتد، پرداخت‌های کارتی مستقیم به Marios می‌رسد.';

  @override
  String get donateCardSeesName => 'شرکت پرداخت نام شما را می‌بیند. گزینه‌ی خصوصی، رمزارز است.';

  @override
  String get donateCardPay => 'پرداخت با کارت';

  @override
  String get donateNoBitcoinCard => 'Bitcoin ندارید؟ با کارت پرداخت کنید';

  @override
  String get donateCardNoBadge => 'کمک مالی با کارت نشان باز نمی‌کند.';

  @override
  String donateAddressCheckItAgainst(Object coinName) {
    return 'نشانی ⁨$coinName⁩ · آن را با کیف پولتان تطبیق دهید';
  }

  @override
  String get donateAddressCopiedClearsIn => 'نشانی کپی شد · ۶۰ ثانیه‌ی دیگر از بریده‌دان حذف می‌شود';

  @override
  String get donateCopyAddress => 'کپی نشانی';

  @override
  String get donateBitcoinIsVerifiedBy => 'Bitcoin با گره خودمان تأیید می‌شود، پس به محض رسیدن پرداخت، نشانتان خودش باز می‌شود.';

  @override
  String get donateWeCanTVerify => 'نمی‌توانیم این زنجیره را بدون پرسیدن درباره‌ی شما از یک سرویس بیرونی تأیید کنیم، پس این کار را نمی‌کنیم. اگر خواستید بفرستید. با این کار نشان باز نمی‌شود.';

  @override
  String get donateBitcoinBadgesNeedOnion => 'نشان‌های bitcoin حالت خصوصی لازم دارند';

  @override
  String get donateSwitchToOnion => 'رفتن به خصوصی';

  @override
  String get donatePayWithBitcoin => 'پرداخت با bitcoin  ←';

  @override
  String get donateBadgesStartAt20 => 'نشان‌ها از ۲۰ دلار';

  @override
  String get donateShowTheAddress => 'نمایش نشانی';

  @override
  String donateReviewAmount(String amount) {
    return '$amount با bitcoin';
  }

  @override
  String get donateWhatTheBadgeGives => 'نشان چه به شما می‌دهد';

  @override
  String get donateGivesMark => 'علامتی کنار نامتان. شما انتخاب می‌کنید چه کسی آن را ببیند، یا هیچ‌کس.';

  @override
  String get donateGivesReceipt => 'رسیدی امضاشده که روی همین گوشی می‌ماند. نشان را بدون هیچ حسابی ثابت می‌کند.';

  @override
  String get donateGivesReceiptDesk => 'رسیدی امضاشده که روی همین رایانه می‌ماند. نشان را بدون هیچ حسابی ثابت می‌کند.';

  @override
  String get donateGivesFree => 'همهٔ قابلیت‌های حریم خصوصی رایگان می‌مانند، با نشان یا بی‌نشان.';

  @override
  String get donateAddressOnTap => 'نشانی فقط وقتی ساخته می‌شود که پایین را لمس کنید. تا یک ساعت مال شماست، پس اگر برگردید همان را می‌گیرید.';

  @override
  String get donateBitcoinBusy => 'Bitcoin الان شلوغ است. بعداً دوباره امتحان کنید یا با کارت پرداخت کنید.';

  @override
  String get donateBusyPlainAddress => 'هنوز می‌توانید bitcoin را به نشانی زیر بفرستید، فقط نشان باز نمی‌کند.';

  @override
  String get donateSameAddressAgain => 'این همان نشانی‌ای است که پیش‌تر باز کردید. اگر فرستاده‌اید، همین‌جا منتظر بمانید.';

  @override
  String get donateReachingThePaymentService => 'در حال رسیدن به سرویس پرداخت از راه Tor…';

  @override
  String get donateThisCanTakeUp => 'ممکن است یکی دو دقیقه طول بکشد';

  @override
  String donateSThisCanTake(Object waited) {
    return '⁨$waited⁩ ثانیه · ممکن است یکی دو دقیقه طول بکشد';
  }

  @override
  String get donateUseTheAddressInstead => 'به‌جایش از نشانی استفاده کنید';

  @override
  String get donateThePaymentServiceIs => 'سرویس پرداخت یک onion است و فقط حالت خصوصی به آن می‌رسد. چیزی فرستاده نشد.';

  @override
  String get donateTorWasSlowTo => 'Tor برای رسیدن به سرویس پرداخت کند بود. می‌توانید به نشانی پایین کمک مالی کنید، فقط نشانتان خودکار باز نمی‌شود. برای نشان، بعداً دوباره امتحان کنید.';

  @override
  String get donateThePaymentServiceIsHavingTrouble => 'سرویس پرداخت الان به مشکل خورده. باز هم می‌توانید به نشانی پایین کمک مالی کنید، فقط نشانتان خودکار باز نمی‌شود. برای نشان، بعداً دوباره امتحان کنید.';

  @override
  String get commonTryAgain => 'تلاش دوباره';

  @override
  String donateBtc(Object btc) {
    return '⁨$btc⁩ BTC';
  }

  @override
  String donateSendExactlyThisAmount(Object fmtLeft) {
    return 'دقیقاً همین مقدار را بفرستید · ⁨$fmtLeft⁩ دیگر منقضی می‌شود';
  }

  @override
  String get donateOpenWallet => 'باز کردن کیف پول';

  @override
  String get donateThisScreenUpdatesItself => 'به محض دیده شدن پرداختتان، این صفحه خودش به‌روز می‌شود.\nبازش نگه دارید. چیزی ذخیره نمی‌شود، چیزی شما را شناسایی نمی‌کند.';

  @override
  String get donateWatchingTheChainFor => 'در حال پاییدن زنجیره برای پرداخت شما';

  @override
  String get donateThisInvoiceExpired => 'این صورت‌حساب منقضی شد';

  @override
  String get donateInvoicesTimeOutIf => 'صورت‌حساب‌ها مهلت دارند. اگر پرداخت را فرستاده‌اید، این صفحه را باز نگه دارید: تا مدتی هر دقیقه دوباره از سرویس می‌پرسیم، و دفعه‌ی بعد هم که بخش حمایت را باز کنید. هر وقت خواستید یکی تازه بسازید.';

  @override
  String get donateNewInvoice => 'صورت‌حساب تازه';

  @override
  String get donateIPaidCheckAgain => 'پرداخت کردم، دوباره بررسی شود';

  @override
  String get donateNoWallet => 'هیچ برنامه‌ای روی این گوشی پیوندهای bitcoin را باز نمی‌کند. به‌جایش نشانی را کپی کنید.';

  @override
  String get donateChecking => 'در حال بررسی…';

  @override
  String get donateNotSeenYet => 'هنوز دیده نشده. ممکن است چند دقیقه طول بکشد تا پرداخت نشان داده شود.';

  @override
  String get donatePaymentConfirmed => 'پرداخت تأیید شد';

  @override
  String get donateThankYouForKeeping => 'ممنون که Kryfo را مستقل نگه می‌دارید.';

  @override
  String donateVerifiedOnChainYou(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'روی زنجیره تأیید شد. حالا شما هوادار هستید. هیچ‌کس نمی‌تواند این را از شما بگیرد.',
        'patron': 'روی زنجیره تأیید شد. حالا شما حامی هستید. هیچ‌کس نمی‌تواند این را از شما بگیرد.',
        'guardian': 'روی زنجیره تأیید شد. حالا شما نگهبان هستید. هیچ‌کس نمی‌تواند این را از شما بگیرد.',
        'other': 'روی زنجیره تأیید شد. حالا شما هوادار هستید. هیچ‌کس نمی‌تواند این را از شما بگیرد.',
      },
    );
    return '$_temp0';
  }

  @override
  String donateVerifiedBadgeStays(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'روی زنجیره تأیید شد. ممنون که دوباره کمک کردید. نشان هوادار شما سر جایش می‌ماند.',
        'patron': 'روی زنجیره تأیید شد. ممنون که دوباره کمک کردید. نشان حامی شما سر جایش می‌ماند.',
        'guardian': 'روی زنجیره تأیید شد. ممنون که دوباره کمک کردید. نشان نگهبان شما سر جایش می‌ماند.',
        'other': 'روی زنجیره تأیید شد. ممنون که دوباره کمک کردید. نشان هوادار شما سر جایش می‌ماند.',
      },
    );
    return '$_temp0';
  }

  @override
  String get donateWearMyBadge => 'نمایش نشانم';

  @override
  String get donateJustGladToHelp => 'فقط خوشحالم که کمک کردم';

  @override
  String get gettingMessagesAlwaysOn => 'همیشه روشن';

  @override
  String get gettingMessagesMostPrivate => 'خصوصی‌ترین';

  @override
  String get gettingMessagesMessagesArriveInstantlyNothing => 'بیشترین مصرف باتری.\nفوری، و هیچ چیز از Tor بیرون نمی‌رود.';

  @override
  String get gettingMessagesArriveInstantlyFast => 'بیشترین مصرف باتری.\nفوری روی حالت سریع.';

  @override
  String get gettingMessagesCheckIns => 'سرکشی دوره‌ای';

  @override
  String get gettingMessagesLightest => 'سبک‌ترین';

  @override
  String get gettingMessagesKryfoLooksForMessages => 'Kryfo هر ۱۵ دقیقه سر می‌زند، پس پیام‌ها ممکن است دیر برسند.\nباتری کمی مصرف می‌کند.';

  @override
  String get gettingMessagesAGenericAlertWith => 'یک اعلان کلی، بدون فرستنده و بدون متن پیام';

  @override
  String get gettingMessagesShowsMessageTextIn => 'متن پیام را در اعلان‌ها نشان می‌دهد، حتی وقتی Kryfo قفل است.';

  @override
  String get gettingMessagesWhenThePhoneSits => 'وقتی گوشی بی‌حرکت می‌ماند، اندروید فاصله‌ی سرکشی‌ها را بیشتر می‌کند. خط بالا آخرین سرکشی واقعی را نشان می‌دهد. تا وقتی Kryfo باز است، متصل می‌ماند.';

  @override
  String get groupChatJumpToTheNewest => 'رفتن به تازه‌ترین';

  @override
  String get groupChatYou => 'شما';

  @override
  String get groupChatVoiceMessage => 'پیام صوتی';

  @override
  String get groupChatQuotedPhoto => 'عکس';

  @override
  String get groupChatMessageUnavailable => 'پیام در دسترس نیست';

  @override
  String get groupChatTorIsNotUp => 'Tor هنوز وصل نیست · بدون پیش‌نمایش پیوند';

  @override
  String get groupChatCouldnTReachIt => 'به صفحه دسترسی نشد · بدون پیش‌نمایش پیوند';

  @override
  String get groupChatNoTitleCameBack => 'این صفحه عنوانی ندارد · بدون پیش‌نمایش پیوند';

  @override
  String get groupChatCouldnTFetchIt => 'پیش‌نمایش بارگیری نشد';

  @override
  String get groupChatCamera => 'دوربین';

  @override
  String get groupChatGallery => 'گالری';

  @override
  String get groupChatVideo => 'ویدیو';

  @override
  String get groupChatGifFromPhone => 'گیف از گوشی';

  @override
  String get groupChatGifFromPhoneDesk => 'گیف از رایانه';

  @override
  String get groupChatCouldNotReadThat => 'آن فایل خوانده نشد';

  @override
  String get groupChatGifTooBig8 => 'گیف بزرگ است · حداکثر ۸ مگابایت';

  @override
  String get groupChatCouldNotCleanThat => 'تمیز کردن آن گیف ممکن نشد';

  @override
  String get groupChatCouldNotCleanThatVideo => 'تمیز کردن آن ویدیو ممکن نشد';

  @override
  String get groupChatToday => 'امروز';

  @override
  String get groupChatYesterday => 'دیروز';

  @override
  String get groupChatYou2 => 'شما';

  @override
  String groupChatThisChatHasPins(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'این گفت‌وگو از قبل ⁨$countString⁩ سنجاق دارد',
      one: 'این گفت‌وگو از قبل ⁨$countString⁩ سنجاق دارد',
    );
    return '$_temp0';
  }

  @override
  String get groupChatUnpinThisMessage => 'سنجاق این پیام برداشته شود؟';

  @override
  String get groupChatPinThisMessage => 'این پیام سنجاق شود؟';

  @override
  String get groupChatItLeavesThePinned => 'برای همه‌ی اعضا از فهرست سنجاق‌شده‌ها بیرون می‌رود.';

  @override
  String get groupChatItGoesUnderThe => 'برای همه‌ی اعضا، زیر سنجاق بالای گفت‌وگو قرار می‌گیرد.';

  @override
  String get groupChatUnpin => 'برداشتن سنجاق';

  @override
  String get groupChatPinIt => 'سنجاق کردن';

  @override
  String get groupChatNotNow => 'فعلاً نه';

  @override
  String get groupChatSaved => 'ذخیره شد';

  @override
  String get groupChatRemovedFromSaved => 'از ذخیره‌شده‌ها برداشته شد';

  @override
  String get groupChatForwardTo => 'بازارسال به';

  @override
  String get groupChatNoContactsToForward => 'مخاطبی برای بازارسال نیست';

  @override
  String get groupChatEditMessage => 'ویرایش پیام';

  @override
  String get groupChatUnsendMessage => 'پس گرفتن پیام';

  @override
  String get groupChatItDisappearsWithNo => 'برای همه حذف می‌شود.';

  @override
  String get groupChatUnsend => 'پس گرفتن';

  @override
  String groupChatThisRoomAndEverything(Object expiryWords) {
    return 'این اتاق و هر چه در آن است، ⁨$expiryWords⁩ دیگر ناپدید می‌شود';
  }

  @override
  String groupChatGhostModeOnBurns(Object fmtBurn) {
    return 'پیام‌های زمان‌دار · پس از ⁨$fmtBurn⁩ محو می‌شوند';
  }

  @override
  String get groupChatGroupCreatedSayHi => 'گروه ساخته شد. سلام کنید.';

  @override
  String get groupChatNoMessagesYet => 'هنوز پیامی نیست.';

  @override
  String get groupChatEveryoneHereReads => 'همه‌ی کسانی که اینجا هستند نوشته‌هایت را می‌خوانند.';

  @override
  String get groupChatNobodyHereYet => 'هنوز کسی اینجا نیست.';

  @override
  String get groupChatShareTheRoomLink => 'پیوند اتاق را به اشتراک بگذار. هر کس بپیوندد، از آن به بعد نوشته‌ها را می‌خواند.';

  @override
  String get groupChatNobodyToReadIt => 'کس دیگری اینجا نیست که آن را بخواند.';

  @override
  String get groupChatThisMessageCanT => 'این پیام را نمی‌توان نشان داد';

  @override
  String groupChatS(Object s) {
    return '⁨$s⁩ ثانیه';
  }

  @override
  String groupChatM(Object s) {
    return '⁨$s⁩ دقیقه';
  }

  @override
  String groupChatH(Object s) {
    return '⁨$s⁩ ساعت';
  }

  @override
  String groupChatD(Object s) {
    return '⁨$s⁩ روز';
  }

  @override
  String groupChatHere(int count, Object time) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '⁨$time⁩ · ⁨$countString⁩ نفر حاضر',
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
      other: '⁨$countString⁩ عضو',
      one: '⁨$countString⁩ عضو',
    );
    return '$_temp0';
  }

  @override
  String get groupChatSearchThisChat => 'جست‌وجو در این گفت‌وگو';

  @override
  String groupChatReplyingTo(Object name) {
    return 'پاسخ به ⁨$name⁩';
  }

  @override
  String get groupChatReplyingToYou => 'پاسخ به شما';

  @override
  String get groupChatOpenTheCamera => 'باز کردن دوربین';

  @override
  String get groupChatMessage => 'پیام';

  @override
  String get groupChatSupporter => 'هوادار';

  @override
  String get groupChatEdited => 'ویرایش‌شده';

  @override
  String get groupChatTapToRetry => '! برای تکرار بزنید';

  @override
  String groupChatFileReach(int have, int count) {
    final intl.NumberFormat haveNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String haveString = haveNumberFormat.format(have);
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      have,
      locale: localeName,
      other: 'فرستاده شد · ⁨$haveString⁩ از ⁨$countString⁩ نفر دریافت کرده‌اند',
      one: 'فرستاده شد · ⁨$haveString⁩ از ⁨$countString⁩ نفر دریافت کرده',
      zero: 'فرستاده شد · در راه',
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
      other: 'فرستاده شد · ⁨$countString⁩ نفر دریافت نکردند',
      one: 'فرستاده شد · ⁨$countString⁩ نفر دریافت نکرد',
    );
    return '$_temp0';
  }

  @override
  String get groupChatReply => 'پاسخ';

  @override
  String get groupChatPin => 'سنجاق';

  @override
  String get groupChatUnsave => 'لغو ذخیره';

  @override
  String get groupChatForward => 'بازارسال';

  @override
  String get groupInfoGroup => 'گروه';

  @override
  String get groupInfoRenameGroup => 'تغییر نام گروه';

  @override
  String get groupInfoRename => 'تغییر نام';

  @override
  String get groupInfoNoContactsToAdd => 'مخاطبی برای افزودن نیست';

  @override
  String get groupInfoCouldNotAdd => 'افزودن ممکن نشد';

  @override
  String groupInfoRemove(Object haloId) {
    return '⁨$haloId⁩ از گروه حذف شود؟';
  }

  @override
  String get groupInfoTheyWillStopReceiving => 'دیگر پیامی از این گروه دریافت نمی‌کند.';

  @override
  String get groupInfoResetLink => 'بازنشانی پیوند';

  @override
  String get groupInfoResetTheRoomLink => 'پیوند اتاق بازنشانی شود؟';

  @override
  String get groupInfoResetLinkLine => 'پیوند قبلی دیگر کار نمی‌کند. کسانی که در اتاق هستند می‌مانند و پیوند تازه را می‌گیرند.';

  @override
  String get groupInfoRemoveRoomLine => 'او می‌تواند با پیوند اتاق دوباره بپیوندد. پیوند را بازنشانی کنید تا بیرون بماند. کسانی که هنوز در اتاق هستند پیوند تازه را می‌گیرند.';

  @override
  String get groupInfoRemoveAndResetLink => 'حذف و بازنشانی پیوند';

  @override
  String get groupInfoCouldNotResetLink => 'پیوند بازنشانی نشد';

  @override
  String get roomLinkNewLinkTheOld => 'پیوند تازه. پیوند قبلی دیگر کار نمی‌کند.';

  @override
  String appGroupHoldsUpTo(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'هر گروه حداکثر ⁨$countString⁩ نفر جا دارد',
      one: 'هر گروه حداکثر ⁨$countString⁩ نفر جا دارد',
    );
    return '$_temp0';
  }

  @override
  String get commonRemove => 'حذف';

  @override
  String get groupInfoClearChat => 'گفت‌وگو خالی شود؟';

  @override
  String get groupInfoEveryMessageHereIs => 'همه‌ی پیام‌های این‌جا از این گوشی حذف می‌شوند. این کار فقط نسخه‌ی شما را خالی می‌کند، بقیه‌ی اعضا نسخه‌ی خودشان را نگه می‌دارند.';

  @override
  String get groupInfoEveryMessageHereIsDesk => 'همه‌ی پیام‌های این‌جا از این رایانه حذف می‌شوند. این کار فقط نسخه‌ی شما را خالی می‌کند، بقیه‌ی اعضا نسخه‌ی خودشان را نگه می‌دارند.';

  @override
  String get groupInfoClear => 'خالی کردن';

  @override
  String get groupInfoChatCleared => 'گفت‌وگو خالی شد';

  @override
  String get groupInfoLeaveRoom => 'ترک اتاق؟';

  @override
  String get groupInfoLeaveGroup => 'ترک گروه؟';

  @override
  String get groupInfoEverythingInItIs => 'همه‌چیزِ آن همین حالا از این گوشی پاک می‌شود، و کلیدی که این‌جا به کار بردید برای همیشه از بین می‌رود.';

  @override
  String get groupInfoEverythingInItIsDesk => 'همه‌چیزِ آن همین حالا از این رایانه پاک می‌شود، و کلیدی که این‌جا به کار بردید برای همیشه از بین می‌رود.';

  @override
  String groupChatYouWereRemovedFrom(Object name) {
    return 'شما از ⁨$name⁩ حذف شدید';
  }

  @override
  String get groupInfoLeaveGroupLine => 'دیگر پیام‌هایش را دریافت نمی‌کنید و همه‌چیزِ آن از این گوشی پاک می‌شود.';

  @override
  String get groupInfoLeaveGroupLineDesk => 'دیگر پیام‌هایش را دریافت نمی‌کنید و همه‌چیزِ آن از این رایانه پاک می‌شود.';

  @override
  String get groupInfoLeaveGroupAdmin => 'دیگر پیام‌هایش را دریافت نمی‌کنید و همه‌چیزِ آن از این گوشی پاک می‌شود. شما مدیر آن هستید، پس بعد از رفتن شما هیچ‌کس نمی‌تواند اعضا را تغییر دهد یا نامش را عوض کند.';

  @override
  String get groupInfoLeaveGroupAdminDesk => 'دیگر پیام‌هایش را دریافت نمی‌کنید و همه‌چیزِ آن از این رایانه پاک می‌شود. شما مدیر آن هستید، پس بعد از رفتن شما هیچ‌کس نمی‌تواند اعضا را تغییر دهد یا نامش را عوض کند.';

  @override
  String get groupInfoLeaveRoomMaker => 'همه‌چیزِ آن همین حالا از این گوشی پاک می‌شود، و کلیدی که این‌جا به کار بردید برای همیشه از بین می‌رود. این اتاق را شما ساختید، پس پیوندش دیگر کسی را راه نمی‌دهد.';

  @override
  String get groupInfoLeaveRoomMakerDesk => 'همه‌چیزِ آن همین حالا از این رایانه پاک می‌شود، و کلیدی که این‌جا به کار بردید برای همیشه از بین می‌رود. این اتاق را شما ساختید، پس پیوندش دیگر کسی را راه نمی‌دهد.';

  @override
  String get groupInfoLeave => 'ترک کردن';

  @override
  String get groupInfoGroupInfo => 'اطلاعات گروه';

  @override
  String groupInfo1Member(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '⁨$countString⁩ عضو',
      one: '⁨$countString⁩ عضو',
    );
    return '$_temp0';
  }

  @override
  String get groupInfoAdmin => 'مدیر';

  @override
  String get groupInfoMembers2 => 'اعضا';

  @override
  String get groupInfoInvite => 'دعوت';

  @override
  String get commonAdd => 'افزودن';

  @override
  String get groupInfoYou => 'شما';

  @override
  String get groupInfoRemoveFromGroup => 'حذف از گروه';

  @override
  String get groupInfoWallpaper => 'تصویر زمینه';

  @override
  String get groupInfoSharedMedia => 'رسانه‌های مشترک';

  @override
  String get groupInfoLeaveRoom2 => 'ترک اتاق';

  @override
  String get groupInfoLeaveGroup2 => 'ترک گروه';

  @override
  String get groupInfoAddMembers => 'افزودن اعضا';

  @override
  String groupInfoAdd(Object pickedLength) {
    return 'افزودن ⁨$pickedLength⁩';
  }

  @override
  String handleYouAre(Object h) {
    return 'شما ⁦@$h⁩ هستید';
  }

  @override
  String get handlePublicHandle => 'نام کاربری عمومی';

  @override
  String get handleOptionalYourThreeWords => 'اختیاری است. سه واژه‌ی شما در هر حال کار می‌کند.';

  @override
  String get handleHintName => 'name';

  @override
  String get handleALineAboutYou => 'یک خط درباره‌ی شما · اختیاری';

  @override
  String get handleClaiming => 'در حال ثبت…';

  @override
  String get handleClaimThisHandle => 'ثبت این نام کاربری';

  @override
  String get handleAnyoneWithThisLink => 'هر کس این پیوند را داشته باشد می‌تواند با شما گفت‌وگوی خصوصی شروع کند. این پیوند دعوت شما را با خود دارد و هیچ چیز دیگری را.';

  @override
  String get handleLinkCopied => 'پیوند کپی شد';

  @override
  String get handleDeleteThisHandle => 'برداشتن ‎@name من';

  @override
  String handleDeleteTitle(Object handle) {
    return '⁦@$handle⁩ برداشته شود؟';
  }

  @override
  String get handleDeleteLine => 'Kryfo دیگر آن را نمی‌فرستد. مخاطبانتان وقتی گوشی‌شان بررسی کند، نامی را که به شما داده‌اند یا سه واژه‌ی شما را می‌بینند.';

  @override
  String get handleDeleteYes => 'برداشتن ‎@name من';

  @override
  String get handleDeleting => 'در حال برداشتن…';

  @override
  String get handleChecking => 'در حال بررسی…';

  @override
  String get handleAvailable => 'آزاد';

  @override
  String get handleAlreadyTaken => 'قبلاً گرفته شده';

  @override
  String get handleNameRule => '۵ تا ۲۰ نویسه: حروف کوچک لاتین، رقم یا _';

  @override
  String get handleWhatAHandleDoes => 'نام کاربری چه می‌کند';

  @override
  String get handleAnyoneWhoKnowsIt => 'هر کس آن را بداند می‌تواند بخواهد به شما پیام دهد. صفحه فقط دعوت شما و خطی را که نوشته‌اید نگه می‌دارد، نه چیز دیگری، و هیچ سابقه‌ای از اینکه چه کسی آن را می‌خواند نگه نمی‌دارد. هر وقت خواستید می‌توانید حذفش کنید.';

  @override
  String handleIsNotYoursOn(Object handle) {
    return '⁦@$handle⁩ روی این گوشی مال شما نیست';
  }

  @override
  String handleIsNotYoursOnDesk(Object handle) {
    return '⁦@$handle⁩ روی این رایانه مال شما نیست';
  }

  @override
  String handleTheRegistryHoldsIt(Object handle) {
    return 'دفتر ثبت آن را زیر کلید دیگری نگه داشته، به احتمال زیاد هویتی که این گوشی پیش از یک بازیابی داشته. کسانی که ⁦@$handle⁩ را اضافه می‌کنند به شما نمی‌رسند. از این‌جا نمی‌توان آن را آزاد یا به‌روز کرد. نام دیگری انتخاب کنید.';
  }

  @override
  String handleTheRegistryHoldsItDesk(Object handle) {
    return 'دفتر ثبت آن را زیر کلید دیگری نگه داشته، به احتمال زیاد هویتی که این رایانه پیش از یک بازیابی داشته. کسانی که ⁦@$handle⁩ را اضافه می‌کنند به شما نمی‌رسند. از این‌جا نمی‌توان آن را آزاد یا به‌روز کرد. نام دیگری انتخاب کنید.';
  }

  @override
  String get handleForgetItOnThis => 'فراموش کردنش روی این گوشی';

  @override
  String get handleForgetItOnThisDesk => 'فراموش کردنش روی این رایانه';

  @override
  String get homeAddAContact => 'افزودن مخاطب';

  @override
  String get commonSettings => 'تنظیمات';

  @override
  String get homeYourKryfo => 'Kryfo شما';

  @override
  String homeDateWeekday(Object weekday) {
    return '⁨$weekday⁩،';
  }

  @override
  String get homeAnHour => 'یک ساعت';

  @override
  String homeHours(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '⁨$countString⁩ ساعت',
      one: '⁨$countString⁩ ساعت',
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
      other: '⁨$countString⁩ دقیقه',
      one: '⁨$countString⁩ دقیقه',
    );
    return '$_temp0';
  }

  @override
  String get homeKryfoIsOffline => 'Kryfo آفلاین است';

  @override
  String homeTorHasNotBeen(Object howLong) {
    return 'Tor در ⁨$howLong⁩ گذشته نتوانسته وصل شود. تا وقتی وصل نشود، هیچ چیز نمی‌تواند برسد یا بیرون برود.';
  }

  @override
  String get homeReconnecting => 'در حال اتصال دوباره';

  @override
  String get homeReconnect => 'اتصال دوباره';

  @override
  String get homeWhatIsWrong => 'مشکل چیست';

  @override
  String get homeKryfoWillCheckIn => 'Kryfo هر ۱۵ دقیقه سرکشی می‌کند';

  @override
  String get homeYourPhoneKeepsStopping => 'گوشی شما مدام Kryfo را متوقف می‌کند';

  @override
  String get homeItHasClosedKryfo => 'امروز سه بار Kryfo را بسته است، برای همین پیام‌ها دیر رسیدند یا منتظر ماندند. سرکشی دوره‌ای از پس این برمی‌آید: Kryfo به‌جای متصل ماندن، هر ۱۵ دقیقه بیدار می‌شود.';

  @override
  String get homeSwitchToCheckIns => 'رفتن به سرکشی دوره‌ای';

  @override
  String get homeNotNow => 'فعلاً نه';

  @override
  String get homeNotificationsAreOff => 'اعلان‌ها خاموش‌اند';

  @override
  String get homeAndroidIsBlockingThem => 'اندروید جلوی آن‌ها را گرفته، پس تا وقتی Kryfo بسته است هیچ چیز به شما نمی‌رسد. وقتی بازش کنید، پیام‌ها همچنان می‌رسند.';

  @override
  String get homeCouldnTOpenIt => 'باز نشد. در تنظیمات گوشی دنبال Kryfo بگردید';

  @override
  String get homeTurnThemOn => 'روشن کردن';

  @override
  String get homeLeaveThemOff => 'خاموش بماند';

  @override
  String get homeKeepWaiting => 'منتظر ماندن';

  @override
  String get homeFirstRunBridgeHint => 'هنوز در حال اتصال است؟ یک بار از طریق VPN وصل شوید، یا پل بچسبانید.';

  @override
  String get homeOffline => 'آفلاین';

  @override
  String get homeWaiting => 'در انتظار';

  @override
  String get homeNothingWaitingToSend => 'چیزی در انتظار ارسال نیست';

  @override
  String homeWaitingSendsWhenYou(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '⁨$countString⁩ در انتظار · وقتی آنلاین شوید فرستاده می‌شود',
    );
    return '$_temp0';
  }

  @override
  String get homeNoKryfosYet => 'گفت‌وگوهای شما اینجا نمایش داده می‌شوند';

  @override
  String get homeScanTheirCodeSend => 'کد او را اسکن کنید، برایش پیوند بفرستید، یا نام کاربری‌ای را که به شما داده وارد کنید.';

  @override
  String get homeScanTheirCodeSendDesk => 'برایش پیوند بفرستید، یا نام کاربری‌ای را که به شما داده وارد کنید.';

  @override
  String get homeAddSomeone => 'افزودن یک نفر';

  @override
  String get homeArchived => 'بایگانی';

  @override
  String home1Chat(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '⁨$countString⁩ گفت‌وگو',
      one: '⁨$countString⁩ گفت‌وگو',
    );
    return '$_temp0';
  }

  @override
  String get homeGroups => 'گروه‌ها';

  @override
  String get homeRoom => 'اتاق';

  @override
  String get homeNew => 'جدید';

  @override
  String homeRoomExpired(Object expiredRoomName) {
    return '⁨$expiredRoomName⁩ · اتاق منقضی شد';
  }

  @override
  String get homeMentionedYou => 'از شما نام برد';

  @override
  String homeMembers(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '⁨$countString⁩ عضو',
      one: '⁨$countString⁩ عضو',
    );
    return '$_temp0';
  }

  @override
  String get homeSupporter => 'هوادار';

  @override
  String get homeUnmute => 'باصدا کردن';

  @override
  String get homeMute => 'بی‌صدا کردن';

  @override
  String get homeArchive => 'بایگانی';

  @override
  String get homeDeleteChat => 'حذف گفت‌وگو';

  @override
  String get homeMessagesAndContactGone => 'پیام‌ها و مخاطب از این گوشی حذف می‌شوند';

  @override
  String get homeMessagesAndContactGoneDesk => 'پیام‌ها و مخاطب از این رایانه حذف می‌شوند';

  @override
  String get homeDeleteThisChat => 'این گفت‌وگو حذف شود؟';

  @override
  String homeEveryMessageWithGoes(Object c) {
    return 'همه‌ی پیام‌های شما با ⁨$c⁩ حذف می‌شود و دیگر مخاطب شما نیست. این کار فقط روی این گوشی است. نسخه‌ی او پیش خودش می‌ماند. اگر دوباره پیام دهد، به درخواست‌ها می‌رود.';
  }

  @override
  String homeEveryMessageWithGoesDesk(Object c) {
    return 'همه‌ی پیام‌های شما با ⁨$c⁩ حذف می‌شود و دیگر مخاطب شما نیست. این کار فقط روی این رایانه است. نسخه‌ی او پیش خودش می‌ماند. اگر دوباره پیام دهد، به درخواست‌ها می‌رود.';
  }

  @override
  String get homeQueued => 'در صف';

  @override
  String get homeBlocked => 'مسدود';

  @override
  String get homeRoomInvite => 'دعوت به اتاق';

  @override
  String get homeNow => 'الان';

  @override
  String homeM(Object inMinutes) {
    return '⁨$inMinutes⁩ دقیقه';
  }

  @override
  String homeH(Object inHours) {
    return '⁨$inHours⁩ ساعت';
  }

  @override
  String get homeYesterday => 'دیروز';

  @override
  String homeD(Object inDays) {
    return '⁨$inDays⁩ روز';
  }

  @override
  String get homeNoteToSelf => 'یادداشت برای خود';

  @override
  String get homeOnlyOnThisPhone => 'فقط روی این گوشی';

  @override
  String get homeOnlyOnThisPhoneDesk => 'فقط روی این رایانه';

  @override
  String get homeSaved => 'ذخیره‌شده‌ها';

  @override
  String get homeKeptFromEveryChat => 'از همه‌ی گفت‌وگوها';

  @override
  String get homeRequests => 'درخواست‌ها';

  @override
  String home1PersonWantsTo(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '⁨$countString⁩ نفر می‌خواهند به شما پیام دهند',
      one: '⁨$countString⁩ نفر می‌خواهد به شما پیام دهد',
    );
    return '$_temp0';
  }

  @override
  String introduceGotItButCould(Object b, Object c) {
    return '⁨$b⁩ آن را گرفت، اما ⁨$c⁩ در دسترس نبود';
  }

  @override
  String introduceGotItButCouldNotBe(Object c, Object b) {
    return '⁨$c⁩ آن را گرفت، اما ⁨$b⁩ در دسترس نبود';
  }

  @override
  String introduceIntroduced(Object b, Object c) {
    return '⁨$b⁩ و ⁨$c⁩ حالا کارت همدیگر را دارند';
  }

  @override
  String get introduceCouldNotReachEither => 'به هیچ‌کدامشان دسترسی نشد. بعداً دوباره امتحان کنید';

  @override
  String introduceIntroduceTo(Object peerName) {
    return 'معرفی ⁨$peerName⁩ به...';
  }

  @override
  String get introduceBothOfThemGet => 'هر دو کارت دیگری را می‌گیرند. هیچ‌کدام نامی را که شما برای دیگری گذاشته‌اید نمی‌بیند.';

  @override
  String get introduceNoOneElseTo => 'هنوز کس دیگری برای معرفی نیست. اول یک مخاطب دیگر اضافه کنید.';

  @override
  String get introduceANoteLikeMy => 'یک یادداشت، مثل «همکارم» (اختیاری)';

  @override
  String introduceOfIntroductionsLeftThis(int max, int left) {
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String maxString = maxNumberFormat.format(max);
    final intl.NumberFormat leftNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String leftString = leftNumberFormat.format(left);

    String _temp0 = intl.Intl.pluralLogic(
      max,
      locale: localeName,
      other: '⁨$leftString⁩ از ⁨$maxString⁩ معرفی این هفته باقی مانده',
      one: '⁨$leftString⁩ از ⁨$maxString⁩ معرفی این هفته باقی مانده',
    );
    return '$_temp0';
  }

  @override
  String introduceNoIntroductionsLeftNext(Object refillPhrase) {
    return 'معرفی‌ای باقی نمانده. بعدی ⁨$refillPhrase⁩ آزاد می‌شود';
  }

  @override
  String get introduceIntroduce => 'معرفی';

  @override
  String get keyVerificationSafetyNumber => 'شماره‌ی امنیتی';

  @override
  String get keyVerificationNewNumber => 'کد امنیتی در حالی که این صفحه باز بود تغییر کرد. این شماره‌ی تازه است، دوباره مقایسه‌اش کنید.';

  @override
  String get keyVerificationKeyMoved => 'کد امنیتی همین حالا تغییر کرد. شماره‌ی تازه را مقایسه کنید.';

  @override
  String keyVerificationNoKeyYet(Object peerName) {
    return 'هنوز کلیدی از ⁨$peerName⁩ نیست. وقتی به شما پیام بدهد، شماره این‌جا نشان داده می‌شود.';
  }

  @override
  String keyVerificationWith(Object peerName) {
    return 'با ⁨$peerName⁩';
  }

  @override
  String keyVerificationCompareAll(Object peerName) {
    return 'هر ۱۲ گروه را با ⁨$peerName⁩ مقایسه کنید، حضوری یا در تماسی که به آن اعتماد دارید. اگر همه‌ی گروه‌ها یکی باشند، کسی در میان نیست و پیام‌های شما فقط برای شما دو نفر است.';
  }

  @override
  String get keyVerificationOtherChannel => 'مقایسه‌ی نوشتاری هم ممکن است: آن را از راهی جز Kryfo بفرستید، مثلاً ایمیل یا پیام‌رسانی دیگر.';

  @override
  String get keyVerificationVerified => 'تأییدشده';

  @override
  String get keyVerificationMarkAsVerified => 'ثبت به‌عنوان تأییدشده';

  @override
  String get lockFileThatPasswordDoesNot => 'این گذرواژه آن را باز نمی‌کند.';

  @override
  String get lockFileThisFileIsDamaged => 'این فایل آسیب دیده است.';

  @override
  String get lockFileThisFileWasLocked => 'این فایل با یک کلید قفل شده، نه با گذرواژه.';

  @override
  String get lockFileThisIsNotA => 'این یک فایل قفل‌شده نیست.';

  @override
  String get lockFileNotEnoughFreeMemory => 'الان حافظه‌ی آزاد کافی نیست.';

  @override
  String get lockFileStopped => 'متوقف شد.';

  @override
  String get lockFileItNeedsAPassword => 'گذرواژه لازم دارد.';

  @override
  String get lockFileKryfoCouldNotRead => 'Kryfo نتوانست فایل را بخواند یا بنویسد.';

  @override
  String get lockFileCheckCapitalsAndSpaces => 'حروف بزرگ و فاصله‌ها را بررسی کنید. هیچ‌کس نمی‌تواند آن را بازنشانی کند.';

  @override
  String get lockFileItMayHaveBeen => 'شاید در راه ناقص شده باشد. بخواهید دوباره فرستاده شود. چیزی ذخیره نشد.';

  @override
  String get lockFileItOpensWithThe => 'با فایل کلید کسی که برایش ساخته شده، در ابزار age روی رایانه باز می‌شود. Kryfo نوع گذرواژه‌دار را باز می‌کند.';

  @override
  String get lockFileKryfoOpensFilesLocked => 'Kryfo فایل‌هایی را که با age قفل شده‌اند باز می‌کند. پسوند این فایل‌ها معمولاً age است.';

  @override
  String get lockFileCloseAFewApps => 'چند برنامه را ببندید و دوباره امتحان کنید. بررسی گذرواژه برای لحظه‌ای چند صد مگابایت حافظه لازم دارد.';

  @override
  String get lockFileNothingWasSaved => 'چیزی ذخیره نشد.';

  @override
  String get lockFileTypeOneOrLet => 'یکی تایپ کنید، یا بگذارید Kryfo چهار واژه پیشنهاد دهد.';

  @override
  String get lockFileTheAppThatHolds => 'شاید برنامه‌ای که آن را نگه می‌دارد، پسش گرفته باشد. دوباره انتخابش کنید.';

  @override
  String get lockFileHidePassword => 'پنهان کردن گذرواژه';

  @override
  String get lockFileShowPassword => 'نمایش گذرواژه';

  @override
  String get lockFileChangeFile => 'تغییر فایل';

  @override
  String get lockFileChange => 'تغییر';

  @override
  String lockFileOf(Object prettySize, Object prettySize2) {
    return '⁨$prettySize⁩ از ⁨$prettySize2⁩';
  }

  @override
  String get lockFileEverythingStaysOnThis => 'همه‌چیز روی این گوشی می‌ماند.';

  @override
  String get lockFileEverythingStaysOnThisDesk => 'همه‌چیز روی این رایانه می‌ماند.';

  @override
  String get lockFileCouldNotMakeOne => 'ساختنش ممکن نشد. خودتان یکی تایپ کنید.';

  @override
  String get lockFileWriteItDownBefore => 'پیش از قفل کردن فایل، آن را یادداشت کنید';

  @override
  String get lockFileNoAppOnThis => 'هیچ برنامه‌ای روی این گوشی فایل را نگرفت.';

  @override
  String get linkNoAppOpens => 'هیچ برنامه‌ای روی این گوشی این پیوند را باز نمی‌کند.';

  @override
  String get linkNoAppOpensDesk => 'هیچ برنامه‌ای روی این رایانه این پیوند را باز نمی‌کند.';

  @override
  String get placeStubLocation => 'موقعیت';

  @override
  String get lockFileSaved => 'ذخیره شد';

  @override
  String get lockFileCouldNotSaveIt => 'آن‌جا ذخیره نشد. پوشه‌ی دیگری را امتحان کنید.';

  @override
  String get lockFileLocked => 'قفل شد';

  @override
  String get lockFileLockAFile => 'قفل کردن یک فایل';

  @override
  String get lockFileMixingThePassword => 'در هم آمیختن گذرواژه';

  @override
  String get lockFileLocking => 'در حال قفل کردن';

  @override
  String get lockFileSaveToFiles => 'ذخیره در فایل‌ها';

  @override
  String get lockFileSaveToFilesDesk => 'ذخیره‌ی فایل';

  @override
  String get lockFileLockFile => 'قفل کردن فایل';

  @override
  String get lockFileOnePassword => 'یک گذرواژه.';

  @override
  String get lockFileNothingElseOpensIt => 'هیچ چیز دیگری بازش نمی‌کند.';

  @override
  String get lockFileFile => 'فایل';

  @override
  String lockFileFromFiles(Object prettySize) {
    return '⁨$prettySize⁩ · از فایل‌ها';
  }

  @override
  String get lockFileFromFiles2 => 'از فایل‌ها';

  @override
  String get lockFilePassword => 'گذرواژه';

  @override
  String get lockFileSuggestFourWords => 'پیشنهاد چهار واژه';

  @override
  String get lockFileTypeItAgain => 'دوباره تایپ کنید';

  @override
  String get lockFileTheTwoDoNot => 'این دو هنوز یکی نیستند.';

  @override
  String get lockFileHideTheFileName => 'پنهان کردن نام فایل';

  @override
  String lockFileItWillBeCalled(Object name) {
    return 'نامش «⁨$name⁩» خواهد بود. به او بگویید چه نوع فایلی است.';
  }

  @override
  String get lockFileTheNameAloneCan => 'خود نام به‌تنهایی می‌تواند بگوید درونش چیست.';

  @override
  String get lockFileAnyoneWithThePassword => 'هر کس گذرواژه را داشته باشد می‌تواند آن را باز کند، در Kryfo یا روی هر رایانه‌ای با ابزار رایگان age. اگر فراموشش کنید، فایل برای همیشه از دست می‌رود. هیچ‌کس نمی‌تواند آن را بازنشانی کند.';

  @override
  String get lockFileLocked2 => 'قفل شد.';

  @override
  String get lockFileOnlyThePasswordOpens => 'فقط گذرواژه آن را باز می‌کند.';

  @override
  String lockFileSafeToEmailOr(Object prettySize) {
    return '⁨$prettySize⁩ · می‌شود با خیال راحت ایمیلش کرد یا روی فلش USB گذاشت';
  }

  @override
  String get lockFileNoKryfoOnThe => 'طرف مقابل Kryfo ندارد؟ روی رایانه:';

  @override
  String get lockFileItAsksForThe => 'گذرواژه را می‌پرسد. age در age-encryption.org رایگان است';

  @override
  String lockTooManyTriesS(Object lockState) {
    return 'تلاش بیش از حد · ⁨$lockState⁩ ثانیه';
  }

  @override
  String get lockNotIt => 'درست نیست';

  @override
  String get lockYourPin => 'PIN شما';

  @override
  String get lockUseFingerprint => 'استفاده از اثر انگشت';

  @override
  String get lockSetupUnlockWithFingerprint => 'باز کردن قفل با اثر انگشت؟';

  @override
  String get lockSetupThePinStillWorks => 'PIN هر وقت بخواهید همچنان کار می‌کند. این فقط سریع‌تر است.';

  @override
  String get lockSetupUseFingerprint => 'استفاده از اثر انگشت';

  @override
  String get lockSetupTurningOn => 'در حال روشن کردن…';

  @override
  String get lockSetupPinOnly => 'فقط PIN';

  @override
  String get lockSetupOnceMore => 'یک بار دیگر';

  @override
  String get lockSetupSetAPin => 'تعیین PIN';

  @override
  String get lockSetupThoseWereDifferentFrom => 'یکی نبودند. از اول.';

  @override
  String get lockSetupTheSameFourDigits => 'همان رقم‌ها را دوباره';

  @override
  String get lockSetupFourDigitsAnythingYou => 'چهار رقم یا بیشتر، هر چه یادتان بماند';

  @override
  String get modesFast => 'سریع';

  @override
  String get modesNotChanged => 'حالت تغییر نکرد. دوباره امتحان کنید.';

  @override
  String get modesSwitching => 'در حال تغییر…';

  @override
  String get modesSpeed => 'سرعت';

  @override
  String get modesPrivacy => 'و حریم خصوصی';

  @override
  String get movedWipeThisPhone => 'Kryfo از این گوشی پاک شود؟';

  @override
  String get movedWipeThisPhoneDesk => 'Kryfo از این رایانه پاک شود؟';

  @override
  String get movedEverythingKryfoHoldsHere => 'هر چه Kryfo این‌جا دارد پاک می‌شود: پیام‌ها، مخاطبان، کلیدها. دستگاه دیگر همه‌اش را نگه می‌دارد. این کار برگشت ندارد.';

  @override
  String get movedWipeIt => 'پاک کردن';

  @override
  String get movedNotMovingAfterAll => 'از انتقال منصرف شدید؟';

  @override
  String get movedOnlyDoThisIf => 'این کار را فقط وقتی بکنید که نسخه‌ی پشتیبان هیچ‌جا وارد نشده باشد. اگر شده، حالا دو دستگاه یک هویت دارند و پیام‌ها روی هر دو کم‌کم گم می‌شوند.';

  @override
  String get movedIMStayingHere => 'همین‌جا می‌مانم';

  @override
  String get movedStayingHere => 'ماندن در همین‌جا';

  @override
  String movedKryfoWillCloseNow(Object myId) {
    return 'Kryfo حالا بسته می‌شود. نماد را بزنید تا دوباره به‌عنوان ⁨$myId⁩ باز شود.';
  }

  @override
  String movedKryfoWillCloseNowDesk(Object myId) {
    return 'Kryfo حالا بسته می‌شود. دوباره اجرایش کنید تا به‌عنوان ⁨$myId⁩ باز شود.';
  }

  @override
  String get movedReopenKryfo => 'بازگشایی Kryfo';

  @override
  String get movedThisKryfoHasMoved => 'این Kryfo منتقل شده';

  @override
  String movedIsNowOnAnother(Object myId) {
    return '⁨$myId⁩ حالا روی دستگاه دیگری است. این گوشی هنوز می‌تواند آنچه این‌جا بود را نشان دهد، اما دیگر چیز تازه‌ای رویش نمی‌رسد، و هر چه از این‌جا بفرستید به دست کسی نمی‌رسد.';
  }

  @override
  String movedIsNowOnAnotherDesk(Object myId) {
    return '⁨$myId⁩ حالا روی دستگاه دیگری است. این رایانه هنوز می‌تواند آنچه این‌جا بود را نشان دهد، اما دیگر چیز تازه‌ای رویش نمی‌رسد، و هر چه از این‌جا بفرستید به دست کسی نمی‌رسد.';
  }

  @override
  String get movedKeepItToRead => 'نگه داشتن برای خواندن';

  @override
  String get movedWipeThisPhone2 => 'پاک‌سازی Kryfo از این گوشی';

  @override
  String get movedWipeThisPhone2Desk => 'پاک‌سازی Kryfo از این رایانه';

  @override
  String get movedIMNotMoving => 'منصرف شدم، منتقل نمی‌شوم';

  @override
  String get myKryfoAHandleIs3 => 'نام کاربری ۳ تا ۲۰ حرف انگلیسی، رقم یا _ است';

  @override
  String get myKryfoInviteCopiedClearsIn => 'دعوت کپی شد · ۶۰ ثانیه‌ی دیگر از بریده‌دان حذف می‌شود';

  @override
  String get myKryfoAddMeOnKryfo2 => 'مرا در Kryfo اضافه کنید';

  @override
  String get myKryfoAddSomeone => 'افزودن یک نفر';

  @override
  String get myKryfoKryfoDoesnTScan => 'Kryfo مخاطبان شما را اسکن نمی‌کند، نکته همین است.';

  @override
  String get myKryfoIfThisLinkEnds => 'اگر این پیوند جایی رفت که نمی‌خواستید، در تنظیمات بازنشانی‌اش کنید. آن وقت هر کس آن را دارد به پیوندی تازه نیاز دارد.';

  @override
  String get myKryfoWayQr => 'نمایش کد QR';

  @override
  String get myKryfoWayQrLine => 'بهترین راه وقتی کنار هم هستید';

  @override
  String get myKryfoWayCode => 'خواندن یک کد';

  @override
  String get myKryfoWayCodeLine => 'هشت رقم، ده دقیقه';

  @override
  String get myKryfoWayLink => 'ارسال پیوند';

  @override
  String get myKryfoWayLinkLine => 'در هر پیام‌رسانی';

  @override
  String get myKryfoWayIntro => 'معرفی از طرف یک دوست';

  @override
  String get myKryfoWayIntroLine => 'دوستی که هر دو می‌شناسید';

  @override
  String get myKryfoWayName => 'تایپ نام کاربری او';

  @override
  String get myKryfoWayNameLine => 'اگر یکی ثبت کرده باشد، کار می‌کند';

  @override
  String get myKryfoMakeACode => 'ساختن کد';

  @override
  String get myKryfoAlreadyShareAFriend => 'دوست مشترکی در Kryfo دارید؟ او می‌تواند از گفت‌وگوی خودش شما دو نفر را به هم معرفی کند، و دیگر درخواست لازم نیست.';

  @override
  String get myKryfoHandleCopied => 'نام کاربری کپی شد';

  @override
  String get myKryfoPointYourPhonesAt => 'گوشی‌هایتان را رو به هم بگیرید. هیچ چیز از سروری عبور نمی‌کند.';

  @override
  String get myKryfoPointYourPhonesAtDesk => 'طرف مقابل این کد را با گوشی‌اش اسکن می‌کند. هیچ چیز از سروری عبور نمی‌کند.';

  @override
  String get myKryfoScanTheirsInstead => 'به‌جایش کد او را اسکن کنید';

  @override
  String get myKryfoTheyReadYouA => 'او یک کد برایتان می‌خواند';

  @override
  String get myKryfoYourLinkAppearsOnce => 'پیوند شما وقتی وصل شوید نمایش داده می‌شود';

  @override
  String get myKryfoTheLinkCarriesYour => 'این پیوند سه واژه‌ی شما، نشانی و کلیدهای شروع گفت‌وگو را با خود دارد. تا وقتی آن را در تنظیمات بازنشانی نکنید کار می‌کند.';

  @override
  String get myKryfoSendTheLink => 'ارسال پیوند';

  @override
  String get myKryfoAsACard => 'به‌صورت کارت';

  @override
  String get myKryfoAnImageWithThe => 'تصویری با QR';

  @override
  String get myKryfoAsAFile => 'به‌صورت فایل';

  @override
  String get myKryfoContactFile => 'فایل مخاطب';

  @override
  String get myKryfoTheLookupAsksFor => 'جست‌وجو فقط همان یک نام را می‌فرستد و هیچ چیزی درباره‌ی شما نمی‌فرستد. اولین پیام شما همچنان به‌صورت درخواست به دستش می‌رسد.';

  @override
  String get myKryfoLooking => 'در حال جست‌وجو…';

  @override
  String get myKryfoFindThem => 'پیدا کردن';

  @override
  String get myKryfoYourAddressAppearsOnce => 'نشانی شما وقتی وصل شوید نمایش داده می‌شود';

  @override
  String get myKryfoAPublicHandle => 'یک نام کاربری عمومی';

  @override
  String get myKryfoPutItInA => 'آن را در بیو بگذارید. هر کس آن را بداند می‌تواند پیدایتان کند.';

  @override
  String get myKryfoANamePeopleCan => 'نامی که دیگران می‌توانند با آن پیدایتان کنند. تا وقتی یکی ثبت نکنید، خاموش است.';

  @override
  String get newGroupCouldNotCreate => 'ساختن ممکن نشد';

  @override
  String get newGroupNewGroup => 'گروه جدید';

  @override
  String get newGroupCreating => 'در حال ساختن…';

  @override
  String get newGroupCreate => 'ساختن';

  @override
  String get newGroupGroupName => 'نام گروه';

  @override
  String get newGroupMembers => 'اعضا';

  @override
  String get newGroupPickAtLeastOne => 'دست‌کم یکی انتخاب کنید';

  @override
  String newGroupSelected(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '⁨$countString⁩ انتخاب‌شده',
    );
    return '$_temp0';
  }

  @override
  String get newGroupAddAtLeastOne => 'پیش از ساختن گروه، دست‌کم یک مخاطب اضافه کنید.';

  @override
  String get newGroupNeedsContacts => 'گروه‌ها با مخاطبان شما ساخته می‌شوند';

  @override
  String get newGroupAddSomeoneFirst => 'اول یک نفر را اضافه کنید. اتاق به مخاطب نیازی ندارد: هر کس پیوندش را داشته باشد می‌تواند وارد شود.';

  @override
  String get notesDeleteThisNote => 'این یادداشت حذف شود؟';

  @override
  String get notesHoldHint => 'برای کپی یا حذف، روی یادداشت نگه دارید.';

  @override
  String get notesMenu => 'منوی یادداشت‌ها';

  @override
  String get notesDeleteAll => 'حذف همه‌ی یادداشت‌ها';

  @override
  String get notesDeleteAllTitle => 'همه‌ی یادداشت‌ها حذف شوند؟';

  @override
  String get notesDeleteAllLine => 'همه‌ی یادداشت‌های این گوشی برای همیشه پاک می‌شوند.';

  @override
  String get notesDeleteAllLineDesk => 'همه‌ی یادداشت‌های این رایانه برای همیشه پاک می‌شوند.';

  @override
  String get notesDeleteAllYes => 'حذف همه';

  @override
  String get notesThisWeek => 'این هفته';

  @override
  String get notesShowMore => 'نمایش بیشتر';

  @override
  String get notesShowLess => 'نمایش کمتر';

  @override
  String get notesGoneFromThisPhone => 'برای همیشه از این گوشی پاک می‌شود.';

  @override
  String get notesGoneFromThisPhoneDesk => 'برای همیشه از این رایانه پاک می‌شود.';

  @override
  String get notesNoteToSelf => 'یادداشت برای خود';

  @override
  String get notesOnlyOnThisPhone => 'فقط روی این گوشی';

  @override
  String get notesOnlyOnThisPhoneDesk => 'فقط روی این رایانه';

  @override
  String get notesAQuietPlace => 'جایی آرام';

  @override
  String get notesJotAnythingDownIt => 'هر چیزی را یادداشت کنید. روی این گوشی می‌ماند و هرگز بیرون نمی‌رود.';

  @override
  String get notesJotAnythingDownItDesk => 'هر چیزی را یادداشت کنید. روی این رایانه می‌ماند و هرگز بیرون نمی‌رود.';

  @override
  String get notesJotSomethingDown => 'چیزی بنویسید…';

  @override
  String get notesExportNotes => 'برون‌بری یادداشت‌ها';

  @override
  String get notesExport => 'برون‌بری';

  @override
  String get notesExportWorking => 'در حال برون‌بری…';

  @override
  String notesExportCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '⁨$countString⁩ یادداشت، از قدیمی‌ترین.',
      one: '⁨$countString⁩ یادداشت، از قدیمی‌ترین.',
    );
    return '$_temp0';
  }

  @override
  String get notesExportZip => 'عکس‌ها و پیام‌های صوتی همراهشان در یک فایل zip می‌روند.';

  @override
  String get notesExportText => 'متن ساده';

  @override
  String get notesExportTextLine => 'فایل ‎.txt که همه‌جا باز می‌شود';

  @override
  String get notesExportMarkdown => 'Markdown';

  @override
  String get notesExportMarkdownLine => 'فایل ‎.md با سرعنوان، برای برنامه‌های یادداشت';

  @override
  String get notesExportLock => 'قفل با عبارت عبور';

  @override
  String get notesExportLockLine => 'از ابزارها با «باز کردن فایل قفل‌شده» بازش کنید، یا با age روی رایانه';

  @override
  String get notesExportPlainTitle => 'بدون عبارت عبور برون‌بری شود؟';

  @override
  String get notesExportPlainLine => 'هر کس این فایل به دستش برسد می‌تواند آن را بخواند.';

  @override
  String get notesExportPlainYes => 'برون‌بری بدون آن';

  @override
  String get notesExportKeepLock => 'عبارت عبور بماند';

  @override
  String get notesExportNotSaved => 'یادداشت‌ها ذخیره نشدند. فایل هنوز اینجاست.';

  @override
  String get notesExportGone => 'فایل وقتی Kryfo قفل شد پاک شد. برای ساختن فایلی تازه دوباره برون‌بری کنید.';

  @override
  String get notesExportHoldsInstaller => 'این برون‌بری فایلِ نصبِ یک برنامه را دارد، پس نمی‌شود هم‌رسانی‌اش کرد. به‌جایش آن را در گوشی‌تان ذخیره کنید.';

  @override
  String get notesExportHoldsInstallerDesk => 'این برون‌بری فایلِ نصبِ یک برنامه را دارد، پس نمی‌شود هم‌رسانی‌اش کرد. به‌جایش آن را روی همین رایانه ذخیره کنید.';

  @override
  String get notesExportSaved => 'یادداشت‌ها ذخیره شدند';

  @override
  String notesExportSavedIn(String place) {
    return 'یادداشت‌ها در ⁨$place⁩ ذخیره شدند';
  }

  @override
  String get notesExportSavedUnchecked => 'یادداشت‌ها ذخیره شدند، ولی Kryfo نتوانست نسخه را بررسی کند';

  @override
  String get notesExportFailed => 'برون‌بری یادداشت‌ها ممکن نشد. چیزی ذخیره نشد.';

  @override
  String get notesExportTooLarge => 'برای برون‌بری بیش از حد بزرگ است. عکس‌ها و پیام‌های صوتی ۴ گیگابایت یا بیشتر می‌شوند.';

  @override
  String get notesExportSubject => 'یادداشت‌های Kryfo';

  @override
  String get onboardingPrivateByDefault => 'به‌طور پیش‌فرض خصوصی';

  @override
  String get onboardingPrivateMessaging => 'پیام‌رسانی خصوصی،\n*بی قید و شرط*.';

  @override
  String get onboardingYourNameIsThree => '*نام شما سه واژه است.*\nنه تلفن، نه ایمیل، نه دفترچه‌ی تلفن.';

  @override
  String get onboardingNobodyGetsInUnless => '*هیچ‌کس وارد نمی‌شود مگر اینکه شما بگذارید.*\nبدون @نام عمومی، هیچ‌کس نمی‌تواند شما را جست‌وجو کند.\nغریبه‌ها فقط می‌توانند در بزنند.';

  @override
  String get onboardingTheFirstConnectionTakes => '*اولین اتصال یک دقیقه طول می‌کشد.*\nKryfo اول یک مسیر خصوصی می‌سازد. بعدش سریع است.';

  @override
  String get onboardingBegin => 'شروع';

  @override
  String get onboardingHaveABackupRestore => 'نسخه‌ی پشتیبان دارید؟ بازیابی ←';

  @override
  String get onboardingKryfoIsOpenSource => 'Kryfo متن‌باز است';

  @override
  String get onboardingYourKryfoId => 'نام شما';

  @override
  String get onboardingGeneratedFromAKey => 'از کلیدی ساخته شده که فقط روی این گوشی است.\n*هیچ‌کس دیگری این واژه‌ها را ندارد.*';

  @override
  String get onboardingGeneratedFromAKeyDesk => 'از کلیدی ساخته شده که فقط روی این رایانه است.\n*هیچ‌کس دیگری این واژه‌ها را ندارد.*';

  @override
  String get onboardingTryAnother => 'یکی دیگر';

  @override
  String get onboardingUseThisName => 'استفاده از این نام ←';

  @override
  String get onboardingThreeWords => 'سه واژه. *فقط مال شما.*';

  @override
  String get onboardingContinue => 'ادامه ←';

  @override
  String get onboardingKryfoBuildsAPrivateRouteBefore => 'Kryfo پیش از ارسال هر چیزی یک مسیر خصوصی می‌سازد. وقتی آفلاین هستید، پیام‌ها منتظر می‌مانند و وقتی برگردید می‌رسند.';

  @override
  String get onboardingYourIdentityLivesOn => 'هویت شما روی این گوشی زندگی می‌کند.\nهر وقت آماده بودید، در تنظیمات از آن پشتیبان بگیرید.';

  @override
  String get onboardingYourIdentityLivesOnDesk => 'هویت شما روی این رایانه زندگی می‌کند.\nهر وقت آماده بودید، در تنظیمات از آن پشتیبان بگیرید.';

  @override
  String get onboardingSilentAndAtThe => 'بی‌صدا، پایین فهرست اعلان‌ها';

  @override
  String get onboardingItNeverBuzzesTurn => 'هرگز نمی‌لرزد.\nاگر خاموشش کنید، پیام‌ها تا وقتی Kryfo را باز کنید منتظر می‌مانند.';

  @override
  String get onboardingGotIt => 'فهمیدم ←';

  @override
  String get onboardingEveryWayToAdd => 'همه‌ی راه‌های افزودن';

  @override
  String get onboardingShowYourCodeSend => 'کدتان را نشان دهید، پیوندی بفرستید، یا @نام او را وارد کنید.';

  @override
  String get onboardingScanTheirs => 'اسکن کد او';

  @override
  String get onboardingPointTheCameraAt => 'دوربین را رو به کد او بگیرید';

  @override
  String get onboardingNotNowAddPeople => 'فعلاً نه · بعداً آدم‌ها را اضافه کنید';

  @override
  String get openLockedOpened => 'باز شد';

  @override
  String get openLockedOpenALockedFile => 'باز کردن فایل قفل‌شده';

  @override
  String get openLockedCheckingThePassword => 'بررسی گذرواژه';

  @override
  String get openLockedOpening => 'در حال باز کردن';

  @override
  String get openLockedFile => 'فایل';

  @override
  String get openLockedOpenFile => 'باز کردن فایل';

  @override
  String get openLockedTypeThePassword => 'گذرواژه را تایپ کنید.';

  @override
  String get openLockedItOpensOnThis => 'روی همین گوشی باز می‌شود.';

  @override
  String get openLockedItOpensOnThisDesk => 'روی همین رایانه باز می‌شود.';

  @override
  String get openLockedLockedFile => 'فایل قفل‌شده';

  @override
  String openLockedFromFiles(Object prettySize) {
    return '⁨$prettySize⁩ · از فایل‌ها';
  }

  @override
  String get openLockedFromFiles2 => 'از فایل‌ها';

  @override
  String get openLockedPassword => 'گذرواژه';

  @override
  String get openLockedThePasswordIsChecked => 'اول گذرواژه بررسی می‌شود. فقط بعد از آن Kryfo می‌پرسد فایل بازشده کجا برود، و مستقیم همان‌جا می‌رود.';

  @override
  String get openLockedOpened2 => 'باز شد.';

  @override
  String get openLockedSavedWhereYouChose => 'همان‌جا که انتخاب کردید ذخیره شد.';

  @override
  String get pairCodePairingCode => 'کد جفت‌سازی';

  @override
  String get pairCodeShowACode => 'نمایش کد';

  @override
  String get pairCodeEnterOne => 'وارد کردن کد';

  @override
  String get pairCodeLooking => 'در حال جست‌وجو…';

  @override
  String get pairCodeNothingThereYetTrying => 'هنوز چیزی نیست · دوباره تلاش می‌کنیم';

  @override
  String get pairCodeNothingAtThatCode => 'زیر این کد چیزی نیست. شاید محو شده باشد، یا او هنوز آن را هم‌رسانی نکرده.';

  @override
  String get pairCodeUnreached => 'به رله‌ها دسترسی نشد. کمی بعد دوباره امتحان کنید.';

  @override
  String get pairCodeFailed => 'انجام نشد. دوباره امتحان کنید.';

  @override
  String get pairCodeAddThem => 'افزودن';

  @override
  String get pairCodeKeyNumber => 'شماره‌ی کلید';

  @override
  String get pairCodeNotAdded => 'افزوده نشد. یک کد تازه بخواهید.';

  @override
  String get pairCodeEightDigits => 'هشت رقم';

  @override
  String get pairCodeTypeTheEightDigits => 'هشت رقمی را که او می‌خواند تایپ کنید.';

  @override
  String get pairCodeOldCode => 'این کد از یک Kryfo قدیمی‌تر است. هر دو گوشی به Kryfo 0.6 یا جدیدتر نیاز دارند.';

  @override
  String get pairCodeOldCodeDesk => 'این کد از یک Kryfo قدیمی‌تر است. هر دو دستگاه به Kryfo 0.6 یا جدیدتر نیاز دارند.';

  @override
  String get pairCodeBothNeed06 => 'هر دو گوشی به Kryfo 0.6 یا جدیدتر نیاز دارند.';

  @override
  String get pairCodeBothNeed06Desk => 'هر دو دستگاه به Kryfo 0.6 یا جدیدتر نیاز دارند.';

  @override
  String get pairCodeWaitingForThem => 'در انتظار طرف مقابل…';

  @override
  String get pairCodeStillWaiting => 'هنوز در انتظاریم. اگر روی صفحهٔ او نوشته شده که کد اشتباهی تایپ شده، رقم‌ها را با هم بررسی کنید.';

  @override
  String get pairCodeUnanswered => 'پاسخی نیامد. کد را با او بررسی کنید و دوباره تایپ کنید.';

  @override
  String get pairCodeTooManyTries => 'این کد سه بار امتحان شد. یک کد تازه بخواهید.';

  @override
  String get pairCodeRanOut => 'زمان این کد تمام شد. یک کد تازه بخواهید.';

  @override
  String get pairCodeMatched => 'کد درست بود. همدیگر را اضافه می‌کنید؟';

  @override
  String get pairCodeNotThem => 'این او نیست';

  @override
  String get pairCodePanelReadEightDigitsOut => 'هشت رقم را بلند بخوانید تا همدیگر را اضافه کنید. هیچ چیز دیگری لازم نیست دست‌به‌دست شود.';

  @override
  String get pairCodePanelOrMakeACode => 'یا یک کد بسازید تا بلند بخوانید';

  @override
  String get pairCodePanelTheyOpenKryfoEight => 'او Kryfo را باز می‌کند، «افزودن» را می‌زند، «کد جفت‌سازی» را انتخاب می‌کند و این هشت رقم را تایپ می‌کند. برای نفر بعدی یک کد تازه بسازید.';

  @override
  String get pairCodePanelWrongTyped => 'کد اشتباهی تایپ شد. دوباره آرام بخوانیدش.';

  @override
  String get pairCodePanelThreeWrong => 'سه بار کد اشتباه تایپ شد، برای همین این کد متوقف شد. یک کد تازه بسازید.';

  @override
  String get pairCodePanelNotAdded => 'افزوده نشد. وقتی طرف مقابل آماده بود، کد تازه‌ای بسازید.';

  @override
  String get panicSetupThoseWereDifferentFrom => 'یکی نبودند. از اول.';

  @override
  String get panicSetupOnceMore => 'یک بار دیگر';

  @override
  String get panicSetupTheSameFourDigits => 'همان رقم‌ها را دوباره';

  @override
  String get photoKnowsEverythingInside => 'همه‌چیزِ درونش';

  @override
  String get photoKnowsVideo => 'ویدیو';

  @override
  String get photoKnowsPhoto => 'عکس';

  @override
  String get photoKnowsVideoCleaner => 'تمیز کردن ویدیو';

  @override
  String get photoKnowsPhotoCleaner => 'تمیز کردن عکس';

  @override
  String get photoKnowsRemoveAllOfIt => 'حذف همه‌اش';

  @override
  String get photoKnowsKeepItAsIt => 'همین‌طور بماند';

  @override
  String get photoKnowsReadingTheFile => 'خواندن فایل';

  @override
  String photoKnowsOf(Object prettySize, Object prettySize2) {
    return '⁨$prettySize⁩ از ⁨$prettySize2⁩';
  }

  @override
  String get photoKnowsEverythingStaysOnThis => 'همه‌چیز روی این گوشی می‌ماند.';

  @override
  String get photoKnowsEverythingStaysOnThisDesk => 'همه‌چیز روی این رایانه می‌ماند.';

  @override
  String photoKnowsMapWithAPin(Object place) {
    return 'نقشه با یک نشانگر. ⁨$place⁩';
  }

  @override
  String get photoKnowsDrawnOffline => 'آفلاین کشیده شده';

  @override
  String photoKnowsShowEverything(Object title) {
    return '⁨$title⁩. نمایش همه';
  }

  @override
  String get pinsAppLock => 'قفل برنامه';

  @override
  String get pinsYourPin => 'PIN شما';

  @override
  String get commonOn => 'روشن';

  @override
  String get commonOff => 'خاموش';

  @override
  String get pinsOpensKryfoFourDigits => 'Kryfo را باز می‌کند. هر بار Kryfo به جلو می‌آید پرسیده می‌شود.';

  @override
  String get pinsChangePin => 'تغییر PIN';

  @override
  String get pinsSetAPin => 'تعیین PIN';

  @override
  String get pinsTurnOff => 'خاموش کردن';

  @override
  String get pinsTurnOffTheApp => 'قفل برنامه خاموش شود؟';

  @override
  String get pinsThePinGoesAnd => 'PIN حذف می‌شود، و PIN پاک‌سازی و هر گفت‌وگوی پنهانی هم با آن. هر کس گوشی شما را در دست داشته باشد، Kryfo را به‌عنوان شما باز می‌کند.';

  @override
  String get pinsThePinGoesAndDesk => 'PIN حذف می‌شود، و PIN پاک‌سازی و هر گفت‌وگوی پنهانی هم با آن. هر کس پشت رایانه‌ی شما بنشیند، Kryfo را به‌عنوان شما باز می‌کند.';

  @override
  String get pinsUnlockWithFingerprint => 'باز کردن قفل با اثر انگشت';

  @override
  String get pinsFingerOpensDecoy => 'تا وقتی PIN فریب تنظیم شده خاموش است: انگشت فقط فریب را باز می‌کند.';

  @override
  String get pinsWipePin => 'PIN پاک‌سازی';

  @override
  String get pinsNeedsAPinFirst => 'اول یک PIN لازم است';

  @override
  String get pinsSet => 'تعیین‌شده';

  @override
  String get pinsChangeWipePin => 'تغییر PIN پاک‌سازی';

  @override
  String get pinsRemove => 'حذف';

  @override
  String get pinsRemoveTheWipePin => 'PIN پاک‌سازی حذف شود؟';

  @override
  String get pinsTheLockScreenKeeps => 'صفحه‌ی قفل PIN شما را نگه می‌دارد. PIN پاک‌سازی دیگر کاری نمی‌کند.';

  @override
  String profileCopied(Object what) {
    return '⁨$what⁩ کپی شد';
  }

  @override
  String get profileProfile => 'نمایه';

  @override
  String get profileKryfoId => 'نام شما';

  @override
  String get profileOnionAddress => 'نشانی onion';

  @override
  String get profileSupporterBadge => 'نشان هوادار';

  @override
  String profileYouAreAThank(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'شما هوادار هستید. ممنونیم.',
        'patron': 'شما حامی هستید. ممنونیم.',
        'guardian': 'شما نگهبان هستید. ممنونیم.',
        'other': 'شما هوادار هستید. ممنونیم.',
      },
    );
    return '$_temp0';
  }

  @override
  String get profileShowMyBadge => 'نمایش نشانم';

  @override
  String get profileOnMyOwnScreens => 'روی صفحه‌های خودم';

  @override
  String get profileLetContactsSeeIt => 'مخاطبان هم ببینند';

  @override
  String get profileOffByDefault => 'به‌طور پیش‌فرض خاموش';

  @override
  String get profileShareConnect => 'هم‌رسانی و ارتباط';

  @override
  String get profileMyKryfoCode => 'کد Kryfo من';

  @override
  String get profileAddContact => 'افزودن مخاطب';

  @override
  String get profileGiveAgain => 'کمک دوباره';

  @override
  String get profileSupportKryfo => 'حمایت از Kryfo';

  @override
  String get profileKryfoRunsOnWhat => 'Kryfo با کمک مردم می‌چرخد';

  @override
  String get profileKeepKryfoIndependent => 'Kryfo را مستقل نگه دارید';

  @override
  String get qrLink => 'پیوند';

  @override
  String get qrYourLinkAsTyped => 'پیوند شما همان‌طور که تایپ شده · بدون تغییر مسیر برای ردیابی';

  @override
  String get qrText => 'متن';

  @override
  String get qrStaysInTheCode => 'در خود کد می‌ماند · هیچ سروری نگهش نمی‌دارد';

  @override
  String get qrWiFi => 'Wi-Fi';

  @override
  String get qrMadeOnThisPhone => 'روی همین گوشی ساخته شد · هیچ وب‌سایتی گذرواژه را ندید';

  @override
  String get qrMadeOnThisPhoneDesk => 'روی همین رایانه ساخته شد · هیچ وب‌سایتی گذرواژه را ندید';

  @override
  String get qrNetworkName => 'نام شبکه';

  @override
  String get qrPassword => 'گذرواژه';

  @override
  String get qrContact => 'مخاطب';

  @override
  String get qrOnlyWhatYouType => 'فقط آنچه تایپ می‌کنید · هیچ چیز از مخاطبانتان';

  @override
  String get qrName => 'نام';

  @override
  String get qrPhone => 'تلفن';

  @override
  String get qrEmail => 'ایمیل';

  @override
  String get qrOpensTheirMailApp => 'برنامه‌ی ایمیل او را باز می‌کند · چیزی از این‌جا فرستاده نمی‌شود';

  @override
  String get qrTo => 'گیرنده';

  @override
  String get qrSubject => 'موضوع';

  @override
  String get qrANumberNothingElse => 'یک شماره · نه چیز دیگر';

  @override
  String get qrNumber => 'شماره';

  @override
  String get qrSms => 'SMS';

  @override
  String get qrOpensTheirMessagesApp => 'برنامه‌ی پیامک او را باز می‌کند · چیزی از این‌جا فرستاده نمی‌شود';

  @override
  String get qrMessage => 'پیام';

  @override
  String get qrLocation => 'مکان';

  @override
  String get qrCoordinatesOnlyNoMap => 'فقط مختصات · از هیچ سرویس نقشه‌ای پرسیده نشد';

  @override
  String get qrLatitude => 'عرض جغرافیایی';

  @override
  String get qrLongitude => 'طول جغرافیایی';

  @override
  String get qrBitcoin => 'Bitcoin';

  @override
  String get qrAddressAndAmountNo => 'نشانی و مبلغ · بدون هیچ سایت پرداختی در میان';

  @override
  String get qrAddress => 'نشانی';

  @override
  String get qrAmountInBtc => 'مبلغ به BTC';

  @override
  String get qrInk => 'جوهری';

  @override
  String get qrAmber => 'کهربایی';

  @override
  String get qrViolet => 'بنفش';

  @override
  String get qrCouldNotDrawThe => 'تصویر کشیده نشد.';

  @override
  String get qrSavedToYourGallery => 'در گالری‌تان ذخیره شد';

  @override
  String get qrCouldNotSaveIt => 'ذخیره نشد. ببینید گوشی جا دارد یا نه.';

  @override
  String get qrCouldNotSaveItDesk => 'ذخیره نشد. ببینید رایانه جا دارد یا نه.';

  @override
  String get qrNoAppOnThis => 'هیچ برنامه‌ای روی این گوشی تصویر را نگرفت.';

  @override
  String get qrTooMuchForOne => 'برای یک کد زیادی است. کوتاه‌ترش کنید.';

  @override
  String get qrThisIsALot => 'این برای یک کد زیاد است. دوربین‌های قدیمی‌تر شاید نتوانند بخوانندش.';

  @override
  String get qrPrivateQrCode => 'کد QR خصوصی';

  @override
  String get qrColour => 'رنگ';

  @override
  String get qrCopiedItLeavesThe => 'کپی شد. تا یک دقیقه‌ی دیگر از بریده‌دان حذف می‌شود';

  @override
  String get qrSecurity => 'امنیت';

  @override
  String get qrNone => 'هیچ';

  @override
  String get qrSaveImage => 'ذخیره‌ی تصویر';

  @override
  String qrColour2(Object name) {
    return 'رنگ ⁨$name⁩';
  }

  @override
  String get qrTypeBelowAndThe => 'پایین تایپ کنید و\nکد خودش کشیده می‌شود';

  @override
  String get qrQrCode => 'کد QR';

  @override
  String get qrHidePassword => 'پنهان کردن گذرواژه';

  @override
  String get qrShowPassword => 'نمایش گذرواژه';

  @override
  String get qrCopyPassword => 'کپی گذرواژه';

  @override
  String get requestsSentAnAttachment => 'یک پیوست فرستاد';

  @override
  String get requestsWantsToConnect => 'می‌خواهد در ارتباط باشد';

  @override
  String get requestsAccepted => 'پذیرفته شد';

  @override
  String get requestsDeclinedNotKept => 'رد شد. پیام‌های تازه‌شان نگه داشته نمی‌شود.';

  @override
  String requestsBlock(Object id) {
    return '⁨$id⁩ مسدود شود؟';
  }

  @override
  String get requestsNothingMoreFromThem => 'دیگر هیچ چیزی از او به شما نمی‌رسد. درخواستش و پیام‌هایش حذف می‌شوند.';

  @override
  String get requestsRequests => 'درخواست‌ها';

  @override
  String get requestsNoRequests => 'درخواستی نیست';

  @override
  String get requestsMessagesFromPeopleYou => 'پیام‌های کسانی که اضافه‌شان نکرده‌اید، اول این‌جا نشان داده می‌شوند.';

  @override
  String get commonAccept => 'پذیرفتن';

  @override
  String get requestsDecline => 'رد کردن';

  @override
  String get restoreThatFileIsNot => 'این فایل نسخه‌ی پشتیبان Kryfo نیست';

  @override
  String get restoreThisFileIsDamaged => 'این فایل آسیب دیده است و خوانده نمی‌شود';

  @override
  String get restoreTypeThePassphraseThe => 'عبارت عبوری را که فایل با آن ساخته شده تایپ کنید';

  @override
  String get restoreReplaceTheAccountOn => 'حساب روی این گوشی جایگزین شود؟';

  @override
  String get restoreReplaceTheAccountOnDesk => 'حساب روی این رایانه جایگزین شود؟';

  @override
  String get restoreWhatIsHereNow => 'آنچه الان این‌جاست، یعنی هویت، مخاطبان و پیام‌هایش، از بین می‌رود. فایل جای آن را می‌گیرد. این کار برگشت ندارد.';

  @override
  String get restoreReplaceIt => 'جایگزین کردن';

  @override
  String restoreCouldNotBeReleased(Object mine) {
    return '⁦@$mine⁩ آزاد نشد';
  }

  @override
  String restoreTheRegistryDidNot(Object mine) {
    return 'دفتر ثبت پاسخ نداد. اگر ادامه دهید، ⁦@$mine⁩ همچنان به هویتی اشاره می‌کند که این گوشی در آستانه‌ی از دست دادنش است. هر کس آن را اضافه کند برای هیچ‌کس می‌نویسد، و دیگر نمی‌شود آن نام را ثبت کرد. بهتر است آنلاین شوید و یک بار دیگر امتحان کنید.';
  }

  @override
  String restoreTheRegistryDidNotDesk(Object mine) {
    return 'دفتر ثبت پاسخ نداد. اگر ادامه دهید، ⁦@$mine⁩ همچنان به هویتی اشاره می‌کند که این رایانه در آستانه‌ی از دست دادنش است. هر کس آن را اضافه کند برای هیچ‌کس می‌نویسد، و دیگر نمی‌شود آن نام را ثبت کرد. بهتر است آنلاین شوید و یک بار دیگر امتحان کنید.';
  }

  @override
  String get restoreRestoreAnyway => 'به هر حال بازیابی';

  @override
  String get restoreNotYet => 'هنوز نه';

  @override
  String get restoreRestored => 'بازیابی شد';

  @override
  String restoreKryfoWillCloseNow(Object haloId) {
    return 'Kryfo حالا بسته می‌شود. نماد را بزنید تا دوباره به‌عنوان ⁨$haloId⁩ باز شود.';
  }

  @override
  String restoreKryfoWillCloseNowDesk(Object haloId) {
    return 'Kryfo حالا بسته می‌شود. دوباره اجرایش کنید تا به‌عنوان ⁨$haloId⁩ باز شود.';
  }

  @override
  String get restorePrivacyKept => 'تنظیمات حریم خصوصی شما همراه پشتیبان برمی‌گردد. PINها هرگز منتقل نمی‌شوند: آن‌ها را دوباره در تنظیمات تعیین کنید.';

  @override
  String get restoreCheckProtections => 'تنظیمات در پشتیبان نیست. وقتی Kryfo دوباره باز شد، «محافظت‌های شما» را در تنظیمات بررسی کنید.';

  @override
  String get restoreReopenKryfo => 'بازگشایی Kryfo';

  @override
  String get restoreTheRestoreDidNot => 'بازیابی تمام نشد. چیزی تغییر نکرد';

  @override
  String get restoreKryfoClosesRestoreAgain => 'بخشی از آنچه اینجا بود جایگزین شده است. Kryfo حالا بسته می‌شود. دوباره بازش کنید و فایل را یک بار دیگر بازیابی کنید.';

  @override
  String get restoreThisIdentity => 'این هویت';

  @override
  String get restoreMoveYourKryfoHere => 'Kryfo خود را به این‌جا بیاورید';

  @override
  String restoreThisBackupIsRestoring(Object name) {
    return 'این نسخه‌ی پشتیبانِ ⁨$name⁩ است. با بازیابی‌اش، آن هویت به این دستگاه منتقل می‌شود.';
  }

  @override
  String restoreThisBackupMadeOn(Object name, Object date, Object time) {
    return 'این نسخه‌ی پشتیبانِ ⁨$name⁩ است، ساخته‌شده در ⁨$date⁩ ساعت ⁨$time⁩. با بازیابی‌اش، آن هویت به این دستگاه منتقل می‌شود.';
  }

  @override
  String restoreItHoldsOfPhotos(Object mb) {
    return 'شامل ⁨$mb⁩ عکس، پیام صوتی و فایل است. ممکن است چند دقیقه طول بکشد. برنامه را باز نگه دارید.';
  }

  @override
  String get restoreWhatFollows => 'آنچه می‌آید';

  @override
  String get restoreYourNameYourCode => 'نام شما، کد شما، و همه‌ی مخاطبان.';

  @override
  String get restoreEveryConversationBackTo => 'همه‌ی گفت‌وگوها، از همان ابتدا.';

  @override
  String get restoreYourPhotosVoiceNotes => 'عکس‌ها، پیام‌های صوتی و فایل‌هایتان.';

  @override
  String restoreYourPhotosVoiceNotesCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'عکس‌ها، پیام‌های صوتی و فایل‌هایتان · ⁨$countString⁩.',
    );
    return '$_temp0';
  }

  @override
  String get restoreYourOnionAddressSo => 'نشانی onion شما، تا کسانی که مستقیم به شما می‌رسند همچنان برسند.';

  @override
  String get restoreAnythingSentToYou => 'هر چه وقتی گوشی قبلی خاموش بود برایتان فرستاده شده، تا چهارده روز پس از ارسال.';

  @override
  String get restoreAnythingSentToYouDesk => 'هر چه وقتی دستگاه قبلی خاموش بود برایتان فرستاده شده، تا چهارده روز پس از ارسال.';

  @override
  String get restoreYourSupporterBadgeIf => 'نشان هوادار شما، اگر داشته باشید.';

  @override
  String get restoreWhatDoesnT => 'آنچه نمی‌آید';

  @override
  String get restoreTheOldPhoneStops => 'گوشی قبلی از همان لحظه‌ای که از این‌جا چیزی بفرستید، دیگر چیزی دریافت نمی‌کند. اولین پیامی که از این دستگاه بفرستید آخرین پیامی است که گوشی قبلی می‌تواند دنبال کند، و هر چه بعد از آن به آن برسد، آن‌جا خوانده نمی‌شود و این‌جا هم منتظر شما نیست.';

  @override
  String get restoreTheOldPhoneStopsDesk => 'دستگاه قبلی از همان لحظه‌ای که از این‌جا چیزی بفرستید، دیگر چیزی دریافت نمی‌کند. اولین پیامی که از این رایانه بفرستید آخرین پیامی است که دستگاه قبلی می‌تواند دنبال کند، و هر چه بعد از آن به آن برسد، آن‌جا خوانده نمی‌شود و این‌جا هم منتظر شما نیست.';

  @override
  String get restoreIfThePhoneThis => 'اگر گوشی‌ای که این فایل از آن آمده هنوز استفاده می‌شود، پیش از ادامه، استفاده از Kryfo را روی آن کنار بگذارید. دو گوشی روی یک Kryfo، روی هر دو پیام گم می‌کنند.';

  @override
  String get restoreIfThePhoneThisDesk => 'اگر دستگاهی که این فایل از آن آمده هنوز استفاده می‌شود، پیش از ادامه، استفاده از Kryfo را روی آن کنار بگذارید. دو دستگاه روی یک Kryfo، روی هر دو پیام گم می‌کنند.';

  @override
  String get restoreNotificationsNeedSettingUp => 'اعلان‌ها باید روی این دستگاه دوباره تنظیم شوند.';

  @override
  String get restoreDeletedComeBack => 'گفت‌وگوهایی که بعد از ساخت این نسخه‌ی پشتیبان پاک کرده‌اید همراه آن برمی‌گردند، و آن مخاطبان ممکن است ببینند که Kryfo را دوباره راه‌اندازی کرده‌اید.';

  @override
  String get restoreRoomsMayShow => 'اتاق‌های یک‌بارمصرف ممکن است تا چند روز پیام‌هایی را نشان دهند که حذف شده بودند.';

  @override
  String get restoreMoveItHere => 'انتقال به این‌جا';

  @override
  String get restoreNotNow => 'فعلاً نه';

  @override
  String get restoreRestore => 'بازیابی';

  @override
  String get restoreFromABackupFile => 'از فایل پشتیبان';

  @override
  String get restoreABackupBringsBack => 'نسخه‌ی پشتیبان هویت و مخاطبان شما را برمی‌گرداند، و پیام‌هایی را که هنگام ساختن فایل روی گوشی بودند. هر چه بعد از آن گفته شده در آن نیست.';

  @override
  String get restoreABackupBringsBackDesk => 'نسخه‌ی پشتیبان هویت و مخاطبان شما را برمی‌گرداند، و پیام‌هایی را که هنگام ساختن فایل روی دستگاه بودند. هر چه بعد از آن گفته شده در آن نیست.';

  @override
  String get restoreTheFile => 'فایل';

  @override
  String get restorePickTheBackupFile => 'انتخاب فایل پشتیبان';

  @override
  String get restoreThePassphrase => 'عبارت عبور';

  @override
  String get restoreTheOneTheFile => 'همانی که فایل با آن ساخته شد';

  @override
  String get restoreWhatComesBack => 'آنچه برمی‌گردد';

  @override
  String get restoreChecking => 'در حال بررسی…';

  @override
  String get restoreCheckTheFile => 'بررسی فایل';

  @override
  String get restoreReleasingYourHandle => 'در حال آزاد کردن نام کاربری‌تان…';

  @override
  String restoreMoving(Object progress) {
    return 'در حال انتقال… ⁨$progress⁩';
  }

  @override
  String get restoreRestoring => 'در حال بازیابی…';

  @override
  String get restoreNotThisOne => 'این یکی نه';

  @override
  String get restoreStopRestore => 'توقف بازیابی';

  @override
  String get restoreDateUnknown => 'تاریخ نامعلوم';

  @override
  String get restoreAnIdentity => 'یک هویت';

  @override
  String get restoreMessagesSentOrReceived => 'پیام‌هایی که پس از آن تاریخ فرستاده یا دریافت شده‌اند در این فایل نیستند.';

  @override
  String restoreGb(Object bytes) {
    return '⁨$bytes⁩ گیگابایت';
  }

  @override
  String restoreMb(Object bytes) {
    return '⁨$bytes⁩ مگابایت';
  }

  @override
  String get roomCreateCouldNotCreateThe => 'اتاق ساخته نشد';

  @override
  String get roomCreateBurnerRoom => 'اتاق یک‌بارمصرف';

  @override
  String get roomCreateARoomThatEnds => 'اتاقی که تمام می‌شود. همه با کلیدی که برای آن ساخته شده وارد می‌شوند، و وقتی تمام شود چیزی روی هیچ گوشی‌ای باقی نمی‌ماند.';

  @override
  String get roomCreateARoomThatEndsDesk => 'اتاقی که تمام می‌شود. همه با کلیدی که برای آن ساخته شده وارد می‌شوند، و وقتی تمام شود چیزی روی هیچ دستگاهی باقی نمی‌ماند.';

  @override
  String get roomCreateRoomName => 'نام اتاق';

  @override
  String get roomCreateEndsAfter => 'پایان پس از';

  @override
  String get roomCreateMemberCap => 'سقف اعضا';

  @override
  String roomCreateNoOnePastThe(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'هیچ‌کس بعد از ⁨$countString⁩ نفر اول',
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
      other: 'خاموش. هر کس پیوند را داشته باشد، تا ⁨$countString⁩ نفر',
    );
    return '$_temp0';
  }

  @override
  String roomCreateThisRoomAndEverything(Object expiryWords) {
    return 'این اتاق و هر چه در آن است، ⁨$expiryWords⁩ دیگر ناپدید می‌شود';
  }

  @override
  String get roomCreateCreating => 'در حال ساختن...';

  @override
  String get roomCreateCreateRoom => 'ساختن اتاق';

  @override
  String get roomLinkSendTheRoomTo => 'فرستادن اتاق برای';

  @override
  String get roomLinkTheyWillKnowThis => 'او می‌فهمد این اتاق از طرف شما آمده. درون آن، او هم مثل بقیه یک کلید است.';

  @override
  String get roomLinkNoContactsYet => 'هنوز مخاطبی نیست';

  @override
  String roomLinkEndsIn(Object time) {
    return 'تا پایان: ⁨$time⁩';
  }

  @override
  String get roomLinkAnyoneWithThisCan => 'هر کس این را داشته باشد می‌تواند تا پایان اتاق به آن بپیوندد. با کلیدی که برای همین اتاق ساخته شده وارد می‌شود، و هیچ چیزی را که پیش از آمدنش فرستاده شده نمی‌بیند.';

  @override
  String get roomLinkRoomLinkCopied => 'پیوند اتاق کپی شد';

  @override
  String get roomLinkSendToAContact => 'فرستادن برای یک مخاطب';

  @override
  String get roomLinkCopyRoomLink => 'کپی پیوند اتاق';

  @override
  String get savedVoiceNote => 'پیام صوتی';

  @override
  String get savedPhoto => 'عکس';

  @override
  String get savedSaved => 'ذخیره‌شده‌ها';

  @override
  String get savedNothingSavedYet => 'هنوز چیزی ذخیره نشده';

  @override
  String get savedChatGone => 'آن گفت‌وگو دیگر روی این گوشی نیست';

  @override
  String get savedChatGoneDesk => 'آن گفت‌وگو دیگر روی این رایانه نیست';

  @override
  String get savedLongPressAnyMessage => 'روی هر پیامی انگشت نگه دارید و «ذخیره» را بزنید تا این‌جا بماند.';

  @override
  String get savedViewInChat => 'دیدن در گفت‌وگو';

  @override
  String get savedPhoto2 => 'عکس';

  @override
  String get scanThatSNotA => 'این کد مال Kryfo نیست · همچنان رو به کد بگیرید';

  @override
  String get scanScanAKryfoQr => 'اسکن کد Kryfo';

  @override
  String get scanFlash => 'فلاش';

  @override
  String get scanPointAtAKryfo => 'رو به یک کد Kryfo بگیرید · چیزی از گوشی‌تان بیرون نمی‌رود';

  @override
  String get scanFromGallery => 'انتخاب از گالری';

  @override
  String get scanChoosePicture => 'انتخاب تصویر';

  @override
  String get scanQrFound => 'کد QR پیدا شد';

  @override
  String get scanPictureNoCode => 'در این تصویر کد QR نیست. تصویر دیگری را امتحان کنید';

  @override
  String get scanPictureNotKryfo => 'این یک کد QR است، اما مال Kryfo نیست';

  @override
  String get seenWhatWeCanSee => 'آنچه ما می‌بینیم';

  @override
  String get seenEveryMessengerClaimsPrivacy => 'این فهرست است، به تفکیک مسیر، همراه با نقاط ضعف. برای دلیلش روی هر ردیف بزنید.';

  @override
  String get seenHonestAboutTheLast => 'قفل برنامه، PIN پاک‌سازی و ذخیره‌سازی رمزگذاری‌شده برای ردیف‌های آخرند، و هیچ ابزاری شما را از کسی که گوشی باز شما را در دست دارد نجات نمی‌دهد. مدل کامل تهدید در THREAT_MODEL.md در مخزن است، که بر پایه‌ی LINDDUN نوشته شده. کد باز است، پس می‌توانید همه‌ی این‌ها را خودتان بررسی کنید.';

  @override
  String get seenHonestAboutTheLastDesk => 'قفل برنامه، PIN پاک‌سازی و ذخیره‌سازی رمزگذاری‌شده برای ردیف‌های آخرند، و هیچ ابزاری شما را از کسی که پشت رایانه‌ی قفل‌نشده‌ی شما نشسته نجات نمی‌دهد. مدل کامل تهدید در THREAT_MODEL.md در مخزن است، که بر پایه‌ی LINDDUN نوشته شده. کد باز است، پس می‌توانید همه‌ی این‌ها را خودتان بررسی کنید.';

  @override
  String get seenHidden => 'پنهان';

  @override
  String get seenNever => 'هرگز';

  @override
  String get seenOnDevice => 'روی گوشی';

  @override
  String get seenYours => 'مال شما';

  @override
  String get seenUnaudited => 'ممیزی‌نشده';

  @override
  String get seenWhoYouTalkTo => 'با چه کسی حرف می‌زنید';

  @override
  String get seenEachConversationGetsIts => 'هر گفت‌وگو نشانی خودش را دارد که از هر دو کلید به دست می‌آید. رله صندوق‌های امانت بی‌ربط می‌بیند، نه یک جفت آدم. در حالت سریع سرورهای ما آدرس IP شما را روی صندوق‌هایی که استفاده می‌کنید می‌بینند، و اگر هر دو نفرِ یک گفت‌وگو سریع را به کار ببرند، می‌بینند که دو آدرس IP یک صندوق مشترک دارند.';

  @override
  String get seenWhatYouSay => 'آنچه می‌گویید';

  @override
  String get seenEndToEndEncrypted => 'سرتاسری رمزگذاری‌شده با الگوریتم Double Ratchet پروتکل Signal، و بعد دوباره درون یک بسته‌ی کادوپیچ مهروموم‌شده. ما نمی‌توانیم آن را بخوانیم.';

  @override
  String get seenYourIpAddress => 'نشانی IP شما';

  @override
  String get seenYourContactGraph => 'شبکه‌ی مخاطبان شما';

  @override
  String get seenKryfoDoesNotScan => 'Kryfo مخاطبان شما را اسکن نمی‌کند. این‌جا هیچ شماره تلفنی وجود ندارد که لو برود. در حالت سریع سرورهای ما می‌توانند بخشی از آن را از این‌که کدام آدرس‌های IP صندوق مشترک دارند کنار هم بگذارند. هیچ سابقه‌ای از آن نگه نمی‌دارند.';

  @override
  String get seenIntroducer => 'معرف';

  @override
  String get seenWhenAContactIntroduces => 'وقتی مخاطبی شما را به کسی معرفی می‌کند، همان مخاطب می‌فهمد که حالا شما دو نفر با هم در ارتباطید. هیچ‌کس دیگری نه. رله متن رمزشده می‌بیند، و هیچ سروری هرگز این شبکه را نمی‌بیند.';

  @override
  String get seenTheScamShield => 'سپر ضدکلاهبرداری';

  @override
  String get seenScamShieldRequestsOnly => 'روی گوشی شما با قواعدی اجرا می‌شود که همراه برنامه می‌آیند. بدون شبکه، بدون دانلود فهرست. فقط درخواست‌های پیام از غریبه‌ها را می‌خواند، هرگز آنچه یک مخاطب یا گروه برایتان می‌فرستد را نمی‌خواند.';

  @override
  String get seenScamShieldRequestsOnlyDesk => 'روی رایانه‌ی شما با قواعدی اجرا می‌شود که همراه برنامه می‌آیند. بدون شبکه، بدون دانلود فهرست. فقط درخواست‌های پیام از غریبه‌ها را می‌خواند، هرگز آنچه یک مخاطب یا گروه برایتان می‌فرستد را نمی‌خواند.';

  @override
  String get seenBurnerRooms => 'اتاق‌های یک‌بارمصرف';

  @override
  String get seenRoomKeys => 'کلیدهای اتاق';

  @override
  String get seenYouJoinARoom => 'با کلیدی که برای همان اتاق ساخته شده به آن می‌پیوندید، پس کسانی که درون آن هستند چیزی نمی‌فهمند که جای دیگری به کار بیاید. کسانی که دیر می‌پیوندند تاریخچه‌ای نمی‌گیرند. با پایان مهلت، کلیدها، پیام‌ها و رسانه‌ها نابود می‌شوند.';

  @override
  String get seenLinkPreviews => 'پیش‌نمایش پیوند';

  @override
  String get seenOverTor => 'از راه Tor';

  @override
  String get seenAPreviewIsFetched => 'پیش‌نمایش را فرستنده، از راه Tor، می‌گیرد و درون پیام رمزگذاری‌شده سفر می‌کند. گوشی گیرنده هیچ درخواستی نمی‌فرستد. وب‌سایت فقط می‌فهمد کسی با Tor صفحه‌ای خواسته، نه چیز دیگری. هیچ تصویری هرگز بارگذاری نمی‌شود، و پیوند یک غریبه متن ساده می‌ماند.';

  @override
  String get seenAPreviewIsFetchedDesk => 'پیش‌نمایش را فرستنده، از راه Tor، می‌گیرد و درون پیام رمزگذاری‌شده سفر می‌کند. دستگاه گیرنده هیچ درخواستی نمی‌فرستد. وب‌سایت فقط می‌فهمد کسی با Tor صفحه‌ای خواسته، نه چیز دیگری. هیچ تصویری هرگز بارگذاری نمی‌شود، و پیوند یک غریبه متن ساده می‌ماند.';

  @override
  String get seenASeizedUnlockedPhone => 'گوشی توقیف‌شده با قفل باز';

  @override
  String get seenASeizedUnlockedPhoneDesk => 'رایانه‌ی توقیف‌شده با قفل باز';

  @override
  String get seenIfSomeoneHoldsYour => 'اگر کسی گوشی باز شما را در دست داشته باشد، پیام‌هایتان را می‌خواند. قفل برنامه، PIN پاک‌سازی و ذخیره‌سازی رمزگذاری‌شده پیش از آن لحظه کمک می‌کنند، نه بعد از آن.';

  @override
  String get seenIfSomeoneHoldsYourDesk => 'اگر کسی پشت رایانه‌ی قفل‌نشده‌ی شما بنشیند، پیام‌هایتان را می‌خواند. قفل برنامه، PIN پاک‌سازی و ذخیره‌سازی رمزگذاری‌شده پیش از آن لحظه کمک می‌کنند، نه بعد از آن.';

  @override
  String get seenTheCryptoItself => 'خود رمزنگاری';

  @override
  String get seenTheRatchetAndStorage => 'لایه‌های ratchet و ذخیره‌سازی استاندارد هستند. لایه‌ای که آن‌ها را به هم وصل می‌کند مال ماست و هیچ‌کس مستقلی آن را بازبینی نکرده. این نرم‌افزار در مرحله‌ی آلفا است.';

  @override
  String get seenFast => 'سریع';

  @override
  String get settingsWipeKryfo => 'Kryfo پاک شود؟';

  @override
  String get settingsIdentityMessagesContactsAnd => 'هویت، پیام‌ها، مخاطبان و تنظیمات روی این گوشی. برای همیشه از بین می‌روند، مگر نسخه‌ی پشتیبان داشته باشید.';

  @override
  String get settingsIdentityMessagesContactsAndDesk => 'هویت، پیام‌ها، مخاطبان و تنظیمات روی این رایانه. برای همیشه از بین می‌روند، مگر نسخه‌ی پشتیبان داشته باشید.';

  @override
  String get commonContinue => 'ادامه';

  @override
  String settingsTypeWipeToConfirm(Object word) {
    return 'برای تأیید، «⁨$word⁩» را تایپ کنید';
  }

  @override
  String get settingsTheLastStepNothing => 'آخرین مرحله. هیچ چیز از آن جان سالم به در نمی‌برد.';

  @override
  String get settingsWipeWord => 'پاک';

  @override
  String get settingsWipeKryfo2 => 'پاک کردن Kryfo';

  @override
  String get settingsYourProtections => 'محافظت‌های شما';

  @override
  String get settingsTorRouting => 'مسیریابی Tor';

  @override
  String get settingsOffFastMode => 'خاموش · حالت سریع';

  @override
  String get settingsAppLock => 'قفل برنامه';

  @override
  String get settingsCoverTraffic => 'ترافیک پوششی سبک';

  @override
  String get settingsCoverTrafficLine => 'هنگام استفاده از Kryfo پیام‌های پرکنندهٔ کوچک به صندوق ورودی خودتان می‌فرستد.';

  @override
  String get settingsBlockedByAndroid => 'مسدود از سوی اندروید';

  @override
  String get settingsSpeedPrivacy => 'سرعت و حریم خصوصی';

  @override
  String get settingsFast => 'سریع';

  @override
  String get settingsOnion3Hops => 'Onion · سه گام';

  @override
  String settingsPreviewHidden(Object deliveryModeName) {
    return '⁨$deliveryModeName⁩ · پیش‌نمایش پنهان';
  }

  @override
  String settingsPreviewShown(Object deliveryModeName) {
    return '⁨$deliveryModeName⁩ · پیش‌نمایش نمایان';
  }

  @override
  String get settingsRunInBackground => 'اجرا در پس‌زمینه';

  @override
  String get settingsSoMessagesArrive => 'تا پیام‌ها برسند';

  @override
  String get settingsTransport => 'انتقال';

  @override
  String get settingsWhatTheNetworkIs => 'شبکه چه می‌کند';

  @override
  String get settingsBlocked => 'مسدودشده‌ها';

  @override
  String get settingsAcceptIntroductions => 'پذیرفتن معرفی‌ها';

  @override
  String get settingsFriendsCanIntroduceYou => 'دوستان می‌توانند شما را به دوستانشان معرفی کنند';

  @override
  String get settingsScamShield => 'سپر ضدکلاهبرداری';

  @override
  String get settingsScamShieldHint => 'فقط روی گوشی شما بررسی می‌شود، چیزی از آن بیرون نمی‌رود';

  @override
  String get settingsScamShieldHintDesk => 'فقط روی رایانه‌ی شما بررسی می‌شود، چیزی از آن بیرون نمی‌رود';

  @override
  String get typingNow => 'در حال نوشتن';

  @override
  String get recordingVoiceNow => 'در حال ضبط پیام صوتی';

  @override
  String get recordingVoiceShort => 'در حال ضبط';

  @override
  String get settingsTypingIndicator => 'نشانگر نوشتن';

  @override
  String get settingsTypingIndicatorHint => 'هر دو می‌بینید کِی دیگری در حال نوشتن یا ضبط پیام صوتی است. این نشانه مستقیم از راه Tor به او می‌رسد و هرگز از رله نمی‌گذرد.';

  @override
  String get settingsTypingOnionOnly => 'در خصوصی در دسترس است';

  @override
  String get settingsTypingBridgesOff => 'تا وقتی از پل‌ها استفاده می‌شود خاموش است: کسی که اتصالت را زیر نظر دارد می‌تواند نشانه‌های نوشتن را با هم تطبیق دهد. با خاموش شدن پل‌ها خودش برمی‌گردد.';

  @override
  String get contactTypingPhoneOnly => 'نوشتن فقط روی گوشی‌تان نشان داده می‌شود.';

  @override
  String get settingsLightTheme => 'پوسته‌ی روشن';

  @override
  String get settingsSameProtectionBrighter => 'همان محافظت، روشن‌تر';

  @override
  String get settingsAppearance => 'ظاهر';

  @override
  String get settingsAccentColour => 'رنگ تأکیدی';

  @override
  String get settingsColoursAndWallpaper => 'رنگ‌ها و تصویر زمینه';

  @override
  String get settingsAppLock2 => 'قفل برنامه';

  @override
  String get settingsYourPinAndA => 'PIN شما و حفاظت پیشرفته';

  @override
  String get settingsPinWipePin => 'PIN · PIN پاک‌سازی';

  @override
  String get settingsBackUpIdentity => 'پشتیبان‌گیری از هویت';

  @override
  String get settingsEncryptedFile => 'فایل رمزگذاری‌شده';

  @override
  String get settingsRestoreFromBackup => 'بازیابی از نسخه‌ی پشتیبان';

  @override
  String get settingsReplaceCurrent => 'جایگزینی حساب فعلی';

  @override
  String get settingsWhyKryfo => 'چرا Kryfo';

  @override
  String get settingsHowItProtectsYou => 'چطور از شما محافظت می‌کند';

  @override
  String get settingsResetMyInviteLink => 'بازنشانی پیوند دعوتم';

  @override
  String get settingsOldLinksAndCodes => 'پیوندها و کدهای قدیمی برای همه از کار می‌افتند';

  @override
  String get settingsResetInviteLink => 'پیوند دعوت بازنشانی شود؟';

  @override
  String get settingsAnyoneWithAnOld => 'هر کس کد یا پیوند قدیمی دارد، دیگر از هیچ مسیری نمی‌تواند به شما برسد. کسانی که آن را دارند ولی هرگز استفاده نکرده‌اند، باید از شما یکی تازه بگیرند. مخاطبان، گفت‌وگوها و تاریخچه می‌مانند.';

  @override
  String get settingsReset => 'بازنشانی';

  @override
  String get settingsInviteResetShareThe => 'دعوت بازنشانی شد · کد تازه را هم‌رسانی کنید';

  @override
  String get settingsWhatWeCanSee => 'آنچه ما می‌بینیم';

  @override
  String get settingsTheHonestList => 'فهرست صادقانه';

  @override
  String get settingsVersion => 'نسخه';

  @override
  String get settingsReportAnIssue => 'گزارش مشکل';

  @override
  String get settingsReportInKryfo => 'نوشتن در Kryfo';

  @override
  String get settingsReportInKryfoSub => 'گفت‌وگو با Marios. می‌توانید ناشناس بنویسید.';

  @override
  String get settingsReportByEmail => 'فرستادن ایمیل';

  @override
  String get settingsReportByEmailSub => 'gnosiworks@proton.me، از برنامه‌ی ایمیل شما';

  @override
  String get settingsBugOrSecurityFlaw => 'باگ یا نقص امنیتی';

  @override
  String get settingsOpenSource => 'متن‌باز';

  @override
  String get settingsLinkCopied => 'پیوند کپی شد';

  @override
  String get settingsTheOfflineMapIn => 'نقشه‌ی آفلاین در ابزارها از Natural Earth (مالکیت عمومی) کشیده شده است. نام شهرها از GeoNames، geonames.org، تحت مجوز CC BY 4.0 است.';

  @override
  String get settingsNotIndependentlyAuditedPre => 'به‌طور مستقل ممیزی نشده. آلفا: برای آزمایش خوب است، هنوز نه برای استفاده‌های پرمخاطره.';

  @override
  String get settingsFollowTitle => 'دنبال کردن GnosiWorks (سازنده)';

  @override
  String get settingsFollowBrowserNote => 'در مرورگر شما، بیرون از Kryfo باز می‌شود.';

  @override
  String get settingsFollowOpen => 'باز کردن';

  @override
  String settingsFollowOn(Object name) {
    return 'دنبال کردن در ⁨$name⁩، بیرون از Kryfo';
  }

  @override
  String get settingsDangerZone => 'منطقه‌ی خطر';

  @override
  String get settingsWipeKryfoFromThis => 'پاک‌سازی کامل Kryfo از این گوشی';

  @override
  String get settingsWipeKryfoFromThisDesk => 'پاک‌سازی کامل Kryfo از این رایانه';

  @override
  String get toolsMoreTools => 'ابزارهای بیشتر';

  @override
  String get toolsMakeAPrivateQr => 'ساختن کد QR خصوصی';

  @override
  String get toolsLinksWiFiContacts => 'پیوندها، Wi-Fi، مخاطبان و بیشتر. آفلاین ساخته می‌شود';

  @override
  String get toolsLockAFile => 'قفل کردن یک فایل';

  @override
  String get toolsWithAPasswordOpens => 'با گذرواژه. با age همه‌جا باز می‌شود';

  @override
  String get toolsOpenALockedFile => 'باز کردن فایل قفل‌شده';

  @override
  String get toolsAnyAgeFileSomeone => 'هر فایل age که کسی برایتان فرستاده';

  @override
  String get toolsWorksOfflineNoContacts => 'آفلاین کار می‌کند · مخاطب لازم نیست';

  @override
  String get toolsUsefulFrom => 'کاربردی از';

  @override
  String get toolsTheFirstMinute => 'همان دقیقه‌ی اول.';

  @override
  String get toolsEverythingHereHappensOn => 'همه‌چیز این‌جا روی همین گوشی انجام می‌شود. هیچ چیز بارگذاری نمی‌شود، و لازم نیست کس دیگری Kryfo داشته باشد.';

  @override
  String get toolsEverythingHereHappensOnDesk => 'همه‌چیز این‌جا روی همین رایانه انجام می‌شود. هیچ چیز بارگذاری نمی‌شود، و لازم نیست کس دیگری Kryfo داشته باشد.';

  @override
  String get toolsPhotoCleaner => 'تمیز کردن عکس';

  @override
  String get toolsRemovesHiddenInfo => 'اطلاعات پنهان (فراداده) مثل مکان، زمان و مدل گوشی را پاک می‌کند';

  @override
  String get toolsPickAPhotoAnd => 'یک عکس یا ویدیو انتخاب کنید تا ببینید چه چیزهایی را لو می‌دهد، بعد همه‌اش را با یک ضربه پاک کنید. می‌توانید آن را از گالری هم با Kryfo هم‌رسانی کنید.';

  @override
  String get toolsPickAPhotoAndDesk => 'یک عکس یا ویدیو انتخاب کنید تا ببینید چه چیزهایی را لو می‌دهد، بعد همه‌اش را با یک کلیک پاک کنید. می‌توانید آن را این‌جا رها یا جای‌گذاری هم کنید.';

  @override
  String get toolsPickAPhoto => 'انتخاب عکس';

  @override
  String get toolsVideo => 'ویدیو';

  @override
  String get transportTransport => 'انتقال';

  @override
  String get transportNothingHereLeavesThe => 'هیچ چیز این‌جا از گوشی بیرون نمی‌رود. همان وضعیتی است که موتور برای تصمیم‌گیری به کار می‌برد.';

  @override
  String get transportNothingHereLeavesTheDesk => 'هیچ چیز این‌جا از رایانه بیرون نمی‌رود. همان وضعیتی است که موتور برای تصمیم‌گیری به کار می‌برد.';

  @override
  String get transportStayingAlive => 'زنده می‌ماند';

  @override
  String get transportCanSend => 'امکان ارسال';

  @override
  String get commonYes => 'بله';

  @override
  String get transportNotYet => 'هنوز نه';

  @override
  String get transportOnline => 'آنلاین';

  @override
  String get transportOffline => 'آفلاین';

  @override
  String get transportQueuedToSend => 'در صف ارسال';

  @override
  String get transportOnionPublished => 'Onion منتشر شد';

  @override
  String transportYes(Object uploads) {
    return 'بله (⁨$uploads⁩)';
  }

  @override
  String transportTryingS(Object pubFor) {
    return '⁨$pubFor⁩ ثانیه در تلاش';
  }

  @override
  String transportBenchedS(Object r) {
    return '⁨$r⁩ ثانیه در مکث';
  }

  @override
  String transportFails(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '⁨$countString⁩ شکست',
      one: '⁨$countString⁩ شکست',
    );
    return '$_temp0';
  }

  @override
  String get transportOk => 'سالم';

  @override
  String get transportRelaySubscriptions => 'اشتراک‌های رله';

  @override
  String get transportLastSent => 'آخرین ارسال';

  @override
  String get transportNever => 'هرگز';

  @override
  String transportSAgo(Object sx) {
    return '⁨$sx⁩ ثانیه پیش';
  }

  @override
  String get transportLastReceived => 'آخرین دریافت';

  @override
  String transportSAgo2(Object rx) {
    return '⁨$rx⁩ ثانیه پیش';
  }

  @override
  String get transportWithNoContactsThe => 'بدون مخاطب، برنامه در هیچ نشانی رله‌ای مشترک نمی‌شود، پس هیچ پیامی نمی‌تواند به شما برسد. برای رفعش، کد کسی را اسکن کنید.';

  @override
  String get transportWithNoContactsTheDesk => 'بدون مخاطب، برنامه در هیچ نشانی رله‌ای مشترک نمی‌شود، پس هیچ پیامی نمی‌تواند به شما برسد. برای رفعش، کسی را اضافه کنید.';

  @override
  String get transportSendAnythingWaitingNow => 'ارسال فوری موارد در انتظار';

  @override
  String get transportSending => 'در حال ارسال…';

  @override
  String get transportNothingLeftWaiting => 'چیزی در انتظار نمانده';

  @override
  String transportStillWaiting(Object count) {
    return 'هنوز در انتظار: $count';
  }

  @override
  String get transportOff => 'خاموش';

  @override
  String get transportStarting => 'در حال شروع';

  @override
  String get transportBootstrapped => 'راه‌اندازی شد';

  @override
  String get transportPublishingAddress => 'انتشار نشانی';

  @override
  String get transportReachable => 'در دسترس';

  @override
  String get transportOurRelayOnion => 'رله‌ی ما (onion)';

  @override
  String get transportNever2 => 'هرگز';

  @override
  String get transportJustNow => 'همین الان';

  @override
  String transportMAgo(Object inMinutes) {
    return '⁨$inMinutes⁩ دقیقه پیش';
  }

  @override
  String transportHAgo(Object inHours) {
    return '⁨$inHours⁩ ساعت پیش';
  }

  @override
  String transportDAgo(Object inDays) {
    return '⁨$inDays⁩ روز پیش';
  }

  @override
  String transportM(Object inMinutes) {
    return '⁨$inMinutes⁩ دقیقه';
  }

  @override
  String transportHM(Object inHours, Object d) {
    return '⁨$inHours⁩ ساعت ⁨$d⁩ دقیقه';
  }

  @override
  String transportD(Object inDays) {
    return '⁨$inDays⁩ روز';
  }

  @override
  String transportMb(Object b) {
    return '⁨$b⁩ مگابایت';
  }

  @override
  String get transportYesCheckedJustNow => 'بله · همین الان بررسی شد';

  @override
  String transportNoLast(Object ago) {
    return 'نه · آخرین بار ⁨$ago⁩';
  }

  @override
  String get transportLastMessageIn => 'آخرین پیام دریافتی';

  @override
  String get transportBatteryExemption => 'استثنای باتری';

  @override
  String get transportUnknown => 'نامعلوم';

  @override
  String get transportExempt => 'مستثنا';

  @override
  String get transportNotExemptTapTo => 'مستثنا نیست · برای رفع بزنید';

  @override
  String get transportProcessUp => 'پردازه روشن';

  @override
  String get transportLastStop => 'آخرین توقف';

  @override
  String get transportStopKilled => 'سیستم به‌اجبار بستش';

  @override
  String get transportStopLowMemory => 'حافظه کم';

  @override
  String get transportStopCrashed => 'از کار افتاد';

  @override
  String get transportStopNotResponding => 'پاسخ نمی‌داد';

  @override
  String get transportStopByYou => 'شما متوقفش کردید';

  @override
  String get transportStopByPhone => 'گوشی متوقفش کرد';

  @override
  String get transportStopBySecurityApp => 'برنامهٔ امنیتی متوقفش کرد';

  @override
  String get transportStopUpdated => 'به‌روز شد';

  @override
  String get transportStopBySystem => 'سیستم متوقفش کرد';

  @override
  String get transportStopTooMuch => 'بیش از حد مصرف کرد';

  @override
  String get transportStopPermission => 'مجوز تغییر کرد';

  @override
  String get transportStopClosedItself => 'خودش بسته شد';

  @override
  String get transportStopOther => 'متوقف شد';

  @override
  String transportEngine(Object mb, Object mb2) {
    return '⁨$mb⁩ · موتور ⁨$mb2⁩';
  }

  @override
  String get transportLastRelayArrival => 'آخرین دریافت از رله';

  @override
  String get transportLastCheckIn => 'آخرین سرکشی';

  @override
  String get transportNoneYet => 'هنوز هیچ';

  @override
  String get transportLastTorReconnect => 'آخرین اتصال دوباره‌ی Tor';

  @override
  String get transportCatchUpByRelay => 'همگام‌سازی هر رله';

  @override
  String get transportControlPort => 'درگاه کنترل';

  @override
  String get transportReconnects => 'اتصال‌های دوباره';

  @override
  String get transportWhyNetwork => 'تغییر شبکه';

  @override
  String get transportWhyHand => 'دستی';

  @override
  String get transportWhyRelays => 'هیچ رله‌ای پاسخ نداد';

  @override
  String get transportWhyStall => 'شروع گیر کرد';

  @override
  String get transportWhyTorOff => 'Tor خاموش بود';

  @override
  String get transportWhyDialer => '۳ دقیقه بدون رله';

  @override
  String get transportWhyOnion => 'بازگشت به Onion';

  @override
  String get transportWhyBridges => 'تغییر پل‌ها';

  @override
  String get transportWhyAuto => 'خودکار';

  @override
  String get transportWhyOffline => 'بدون شبکه';

  @override
  String get transportWhyCircuits => 'مدارهای تازه';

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
      other: '⁨$dialsString⁩ تلاش اتصال',
      one: '⁨$dialsString⁩ تلاش اتصال',
    );
    String _temp1 = intl.Intl.pluralLogic(
      timeouts,
      locale: localeName,
      other: '⁨$timeoutsString⁩ اتمام مهلت',
      one: '⁨$timeoutsString⁩ اتمام مهلت',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get transportJobRuns => 'اجراهای کار';

  @override
  String transportLast(Object jobRuns, Object ago) {
    return '⁨$jobRuns⁩ · آخرین ⁨$ago⁩';
  }

  @override
  String get transportQuietStretches => 'بازه‌های سکوت';

  @override
  String get transportNone => 'هیچ';

  @override
  String get transportClearThisRecord => 'حذف این سابقه';

  @override
  String get transportNothingYetThisProcess => 'در این پردازه هنوز چیزی نیست';

  @override
  String transportM2(Object mins) {
    return '⁨$mins⁩ دقیقه';
  }

  @override
  String transportHM2(Object mins, Object mins2) {
    return '⁨$mins⁩ ساعت ⁨$mins2⁩ دقیقه';
  }

  @override
  String transportTo(Object t, Object t2) {
    return '⁨$t⁩ تا ⁨$t2⁩';
  }

  @override
  String vouchersVouchedBy(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'توصیه‌شده توسط ⁨$countString⁩ نفر',
      one: 'توصیه‌شده توسط ⁨$countString⁩ نفر',
    );
    return '$_temp0';
  }

  @override
  String get wallpaperAtmosphere => 'حال‌وهوا';

  @override
  String get wallpaperJustForYouThey => 'فقط برای شما. او مال خودش را می‌بیند.';

  @override
  String get wallpaperYourPhoto => 'عکس شما';

  @override
  String get wallpaperDefault => 'پیش‌فرض';

  @override
  String get wallpaperDim => 'تیره کردن تصویر زمینه';

  @override
  String get wallpaperNotSet => 'تصویر زمینه تنظیم نشد. دوباره امتحان کنید.';

  @override
  String get wallpaperFromYourPhotos => 'از عکس‌هایتان';

  @override
  String get wallpaperKeepIt => 'همین بماند';

  @override
  String get whyKryfoWhyKryfo => 'چرا Kryfo';

  @override
  String get whyKryfoKryfoKreeFoGreek => 'Kryfo · کری‌فو · در یونانی یعنی پنهان.\nجایی آرام برای حرف زدن، ساخته‌شده طوری که هیچ‌کس تماشا نکند.';

  @override
  String get whyKryfoRoutedThroughTor => 'مسیریابی از راه Tor';

  @override
  String get whyKryfoByDefaultEveryMessage => 'به‌طور پیش‌فرض هر پیام از راه Tor سفر می‌کند، زنجیره‌ای از رله‌ها. هیچ‌کس، نه ما و نه شبکه‌ی شما، نمی‌تواند ببیند با چه کسی حرف می‌زنید یا کجا هستید.';

  @override
  String get whyKryfoEndToEndEncrypted => 'رمزگذاری سرتاسری';

  @override
  String get whyKryfoMessagesAreSealedWith => 'پیام‌ها با کلیدهایی مهروموم می‌شوند که فقط شما و کسی که با او حرف می‌زنید دارید. ما نمی‌توانیم آن‌ها را بخوانیم.';

  @override
  String get whyKryfoNoServersHoldingYour => 'هیچ سروری زندگی شما را نگه نمی‌دارد';

  @override
  String get whyKryfoNoAccountNoPhone => 'نه حساب کاربری، نه شماره تلفن، نه سرور مرکزی‌ای که گفت‌وگوهایتان را ذخیره کند. آن‌ها روی همین گوشی زندگی می‌کنند و در حافظه رمزگذاری‌شده‌اند.';

  @override
  String get whyKryfoNoAccountNoPhoneDesk => 'نه حساب کاربری، نه شماره تلفن، نه سرور مرکزی‌ای که گفت‌وگوهایتان را ذخیره کند. آن‌ها روی همین رایانه زندگی می‌کنند و در حافظه رمزگذاری‌شده‌اند.';

  @override
  String get whyKryfoNothingLeaks => 'هیچ چیز نشت نمی‌کند';

  @override
  String get whyKryfoNoReceiptsTyping => 'نه رسید خواندن، نه بارگذاری فهرست مخاطبان. اینکه در حال نوشتنی را فقط کسی می‌بیند که برایش می‌نویسی، مستقیم از راه Tor و هرگز از راه سرور. بیشتر برنامه‌ها فراداده نشت می‌دهند. Kryfo طوری ساخته شده که ندهد.';

  @override
  String get whyKryfoVerifyItIsReally => 'مطمئن شوید واقعاً خودش است';

  @override
  String get whyKryfoCompareASafetyNumber => 'شماره‌ی امنیتی را حضوری یا از راهی که به آن اعتماد دارید مقایسه کنید، تا بدانید کسی خودش را جای مخاطبتان جا نزده.';

  @override
  String get whyKryfoTheHonestPart => 'بخش صادقانه';

  @override
  String get whyKryfoKryfoIsPreAlpha => 'Kryfo در مرحلهٔ آلفا است و ممیزی نشده. رمزنگاری واقعی است، اما هنوز هیچ متخصص بیرونی آن را بررسی نکرده، پس فعلاً جایی که امنیتتان به آن بستگی دارد به آن تکیه نکنید.';

  @override
  String get cleanerLocation => 'مکان';

  @override
  String get cleanerAlreadyBlankedByAndroid => 'اندروید از قبل خالی‌اش کرده';

  @override
  String get cleanerPhoneModel => 'مدل گوشی';

  @override
  String get cleanerTimeTaken => 'زمان عکاسی';

  @override
  String get cleanerSerialNumber => 'شماره‌ی سریال';

  @override
  String get cleanerOwnerName => 'نام مالک';

  @override
  String get cleanerHiddenThumbnail => 'تصویر کوچک پنهان';

  @override
  String get cleanerContentCredentials => 'اعتبارنامه‌ی محتوا';

  @override
  String get cleanerHdrLayer => 'لایهٔ HDR';

  @override
  String get cleanerDataAfterThePicture => 'داده‌ی بعد از تصویر';

  @override
  String cleaner1OtherField(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '⁨$countString⁩ فیلد دیگر',
      one: '⁨$countString⁩ فیلد دیگر',
    );
    return '$_temp0';
  }

  @override
  String get lockWordsFourRandomWordsBeat => 'چهار واژه‌ی تصادفی از یک واژه‌ی زیرکانه بهتر است.';

  @override
  String lockWordsTooShortAtLeast(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'خیلی کوتاه است. دست‌کم ⁨$countString⁩ کاراکتر.',
      one: 'خیلی کوتاه است. دست‌کم ⁨$countString⁩ کاراکتر.',
    );
    return '$_temp0';
  }

  @override
  String get lockWordsWeakWhoeverGetsThe => 'ضعیف. هر کس فایل را به دست بیاورد، می‌تواند هر قدر سریع که بخواهد حدس بزند.';

  @override
  String get lockWordsFairLongerIsStronger => 'متوسط. بلندتر، قوی‌تر.';

  @override
  String get lockWordsStrongFourRandomWords => 'قوی. چهار واژه‌ی تصادفی از یک واژه‌ی زیرکانه بهتر است.';

  @override
  String photoStoryKm(Object m) {
    return '⁨$m⁩ کیلومتر';
  }

  @override
  String photoStory1Metre(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '⁨$countString⁩ متر',
      one: '⁨$countString⁩ متر',
    );
    return '$_temp0';
  }

  @override
  String get photoStoryFarFromAnyTown => 'دور از هر شهری';

  @override
  String photoStoryNear(Object where) {
    return 'نزدیک ⁨$where⁩';
  }

  @override
  String photoStoryAboutKmFrom(Object near, Object where) {
    return 'حدود ⁨$near⁩ کیلومتری ⁨$where⁩';
  }

  @override
  String photoStoryS(Object s) {
    return '⁨$s⁩ ثانیه';
  }

  @override
  String photoStory1S(Object s) {
    return '۱/⁨$s⁩ ثانیه';
  }

  @override
  String get photoStoryNotAKindKryfo => 'نوعی نیست که Kryfo بتواند بخواند.';

  @override
  String get photoStorySoItWillNot => 'پس حدس نمی‌زند.';

  @override
  String get photoStoryThisFileIsDamaged => 'این فایل آسیب دیده یا ناقص است.';

  @override
  String get photoStoryKryfoCouldNotRead => 'Kryfo نتوانست آن را تا آخر بخواند.';

  @override
  String get photoStoryWhereItWasRecorded => 'کجا ضبط شده';

  @override
  String get photoStoryWhereItWasTaken => 'کجا گرفته شده';

  @override
  String photoStoryLocation(Object coordsLine) {
    return 'مکان: ⁦$coordsLine⁩';
  }

  @override
  String photoStoryHeightAboveTheSea(Object fix) {
    return 'ارتفاع از سطح دریا: ⁨$fix⁩ متر';
  }

  @override
  String get photoStoryLocationHiddenByAndroid => 'مکان را اندروید پنهان کرده';

  @override
  String get photoStoryAndroidBlanksItWhen => 'وقتی عکسی این‌طور انتخاب شود، اندروید آن را خالی می‌کند. هم‌رسانی عکس به Kryfo از گالری معمولاً آن را نگه می‌دارد. نسخه‌ی داخل گالری‌تان شاید هنوز آن را داشته باشد.';

  @override
  String get photoStoryLocationBlankedByAndroid => 'مکان: پیش از آنکه Kryfo آن را ببیند، اندروید خالی‌اش کرده بود';

  @override
  String photoStoryF(Object r) {
    return 'f/⁨$r⁩';
  }

  @override
  String get photoStoryWhatTookIt => 'با چه گرفته شده';

  @override
  String photoStoryPhoneOrCamera(Object phone) {
    return 'گوشی یا دوربین: ⁨$phone⁩';
  }

  @override
  String get photoStoryWhenItWasRecorded => 'کی ضبط شده';

  @override
  String get photoStoryToTheSecondWith => 'دقیق تا ثانیه، با منطقه‌ی زمانی';

  @override
  String get photoStoryToTheSecond => 'دقیق تا ثانیه';

  @override
  String photoStoryTime(Object dateFormat) {
    return 'زمان: ⁨$dateFormat⁩';
  }

  @override
  String get photoStoryLens => 'لنز';

  @override
  String photoStoryLens2(Object lens) {
    return 'لنز: ⁨$lens⁩';
  }

  @override
  String get photoStorySoftware => 'نرم‌افزار';

  @override
  String photoStorySoftware2(Object software) {
    return 'نرم‌افزار: ⁨$software⁩';
  }

  @override
  String get photoStorySerialNumber => 'شماره‌ی سریال';

  @override
  String photoStorySerialNumber2(Object serial) {
    return 'شماره‌ی سریال: ⁨$serial⁩';
  }

  @override
  String get photoStoryOwnerName => 'نام مالک';

  @override
  String photoStoryOwner(Object r) {
    return 'مالک: ⁨$r⁩';
  }

  @override
  String get photoStoryHiddenThumbnail => 'تصویر کوچک پنهان';

  @override
  String get photoStoryASmallCopyOf => 'نسخه‌ای کوچک از تصویر، درون فایل. می‌تواند نشان دهد برش چه چیزی را حذف کرده';

  @override
  String get photoStoryMakerNotes => 'یادداشت‌های سازنده';

  @override
  String get photoStoryMakerNotesABlock => 'یادداشت‌های سازنده: بلوکی که فقط سازنده می‌تواند بخواند';

  @override
  String get photoStoryEditingHistory => 'تاریخچه‌ی ویرایش';

  @override
  String get photoStoryXmpEditingHistoryAnd => 'XMP: تاریخچه‌ی ویرایش و برچسب‌ها';

  @override
  String get photoStoryCaptions => 'شرح‌ها';

  @override
  String get photoStoryIptcCaptionsAndCredits => 'IPTC: شرح‌ها و نام پدیدآورندگان';

  @override
  String get photoStoryComment => 'توضیح';

  @override
  String get photoStoryAWrittenComment => 'یک توضیح نوشته‌شده';

  @override
  String get photoStoryContentCredentials => 'اعتبارنامه‌ی محتوا';

  @override
  String get photoStorySecondPicture => 'تصویر دوم';

  @override
  String get photoStoryASecondPictureInside => 'تصویر دومی درون فایل';

  @override
  String get photoStoryMotionVideo => 'ویدیوی متحرک';

  @override
  String get photoStoryAShortVideoInside => 'یک ویدیوی کوتاه درون فایل';

  @override
  String get photoStorySaveTime => 'زمان ذخیره';

  @override
  String get photoStoryTheTimeItWas => 'آخرین باری که ذخیره شده';

  @override
  String get photoStoryTimeStamps => 'برچسب‌های زمانی';

  @override
  String get photoStoryCreationTimeStamps => 'برچسب‌های زمان ساخت';

  @override
  String get photoStoryDataAfterThePicture => 'داده‌ی بعد از تصویر';

  @override
  String photoStoryDataAfterTheEnd(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'داده بعد از پایان تصویر: ⁨$countString⁩ بایت',
      one: 'داده بعد از پایان تصویر: ⁨$countString⁩ بایت',
    );
    return '$_temp0';
  }

  @override
  String photoStoryTextField(Object k) {
    return 'فیلد متنی: ⁨$k⁩';
  }

  @override
  String photoStoryVideoTag(Object k) {
    return 'برچسب ویدیو: ⁨$k⁩';
  }

  @override
  String photoStoryAlso(Object k) {
    return 'همچنین: ⁨$k⁩';
  }

  @override
  String photoStoryCameraSettingsFlashFocus(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '⁨$countString⁩ تنظیم دوربین (فلاش، فوکوس، نوردهی)',
      one: '⁨$countString⁩ تنظیم دوربین (فلاش، فوکوس، نوردهی)',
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
      other: '⁨$countString⁩ فیلد دیگر',
      one: '⁨$countString⁩ فیلد دیگر',
    );
    return '$_temp0';
  }

  @override
  String get photoStoryCameraSettings => 'تنظیمات دوربین';

  @override
  String photoStoryAccurateToAbout(Object metres) {
    return 'دقیق تا حدود ⁨$metres⁩.';
  }

  @override
  String get photoStoryEnoughToFindThe => 'برای پیدا کردن در خانه کافی است.';

  @override
  String get photoStoryEnoughToFindTheStreet => 'برای پیدا کردن خیابان کافی است.';

  @override
  String get photoStoryEnoughToFindTheArea => 'برای پیدا کردن محله کافی است.';

  @override
  String get photoStoryItKnowsWhereYou => 'می‌داند کجا بودید.';

  @override
  String get photoStoryDownToTheBuilding => 'تا حد ساختمان.';

  @override
  String get photoStoryAndroidHidTheLocation => 'اندروید مکان را پنهان کرد.';

  @override
  String get photoStoryTheOriginalMayStill => 'شاید نسخه‌ی اصلی هنوز آن را داشته باشد.';

  @override
  String get photoStoryNoLocationInThis => 'در این یکی مکانی نیست.';

  @override
  String get photoStoryItStillSaysPlenty => 'باز هم چیزهای زیادی می‌گوید.';

  @override
  String get photoStoryThisOneKnowsNothing => 'این یکی چیزی نمی‌داند.';

  @override
  String get photoStoryNothingToRemove => 'چیزی برای حذف نیست.';

  @override
  String get qrPayloadOpensALink => 'پیوندی را باز می‌کند';

  @override
  String qrPayloadOpens(Object host) {
    return '⁨$host⁩ را باز می‌کند';
  }

  @override
  String get qrPayloadShowsANote => 'یادداشتی نشان می‌دهد';

  @override
  String get qrPayloadScanToJoin => 'برای اتصال اسکن کنید';

  @override
  String qrPayloadScanToJoin2(Object oneLine) {
    return 'برای اتصال اسکن کنید · ⁨$oneLine⁩';
  }

  @override
  String get qrPayloadANetworkNameIs => 'نام شبکه حداکثر ۳۲ کاراکتر است.';

  @override
  String get qrPayloadAWiFiPassword => 'گذرواژه‌ی Wi-Fi دست‌کم ۸ کاراکتر دارد.';

  @override
  String get qrPayloadSavesAContact => 'مخاطبی را ذخیره می‌کند';

  @override
  String get qrPayloadWritesAnEmail => 'ایمیلی می‌نویسد';

  @override
  String get qrPayloadThatDoesNotLook => 'این شبیه نشانی ایمیل نیست.';

  @override
  String get qrPayloadCallsANumber => 'شماره‌ای را می‌گیرد';

  @override
  String get qrPayloadWritesAText => 'پیامکی می‌نویسد';

  @override
  String get qrPayloadOpensAMap => 'نقشه باز می‌کند';

  @override
  String get qrPayloadLatitudeRunsFrom90 => 'عرض جغرافیایی از منفی ۹۰ تا ۹۰ است، و طول جغرافیایی از منفی ۱۸۰ تا ۱۸۰.';

  @override
  String get qrPayloadPayThisAddress => 'به این نشانی پرداخت کنید';

  @override
  String get qrPayloadABitcoinAddressIs => 'نشانی bitcoin فقط از حروف و رقم تشکیل می‌شود.';

  @override
  String get qrPayloadTheAmountIsIn => 'مبلغ به BTC است، با حداکثر ۸ رقم اعشار.';

  @override
  String vouchTextAnd(Object names, Object names2) {
    return '⁨$names⁩ و ⁨$names2⁩';
  }

  @override
  String vouchTextAndOtherYouKnow(Object names, Object names2, int rest) {
    final intl.NumberFormat restNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String restString = restNumberFormat.format(rest);

    String _temp0 = intl.Intl.pluralLogic(
      rest,
      locale: localeName,
      other: '⁨$restString⁩ نفر دیگر',
      one: '⁨$restString⁩ نفر دیگر',
    );
    return '⁨$names⁩، ⁨$names2⁩ و $_temp0 که می‌شناسید';
  }

  @override
  String vouchTextVouchedBy(Object vouchNames) {
    return 'توصیه‌شده توسط ⁨$vouchNames⁩';
  }

  @override
  String vouchTextIntroducedBy(Object vouchNames) {
    return 'معرفی‌شده توسط ⁨$vouchNames⁩';
  }

  @override
  String vouchTextThisSharesSAddress(Object a, Object b) {
    return 'این کار نشانی ⁨$a⁩ را با ⁨$b⁩ هم‌رسانی می‌کند';
  }

  @override
  String get bootFailedKryfoCouldNotStart => 'Kryfo راه‌اندازی نشد';

  @override
  String get bootFailedThisIsAFault => 'این خطایی روی همین دستگاه است، نه در شبکه. Tor در آن نقشی ندارد.';

  @override
  String get bootFailedKeysDidNotAnswer => 'فضای نگهداری کلیدهای گوشی پاسخ نمی‌دهد. بستن و باز کردن دوبارهٔ Kryfo معمولاً مشکل را حل می‌کند.';

  @override
  String get bootFailedKeysDidNotAnswerDesk => 'فضای نگهداری کلیدهای این رایانه پاسخ نمی‌دهد. بستن و باز کردن دوبارهٔ Kryfo معمولاً مشکل را حل می‌کند.';

  @override
  String get bootFailedCloseAndReopen => 'بستن و باز کردن دوبارهٔ Kryfo';

  @override
  String get bootFailedStillStuck => 'اگر تلاش دوباره کمکی نکرد';

  @override
  String get bootFailedRestoreBackup => 'بازیابی نسخه‌ی پشتیبان';

  @override
  String get bootFailedStartFresh => 'شروع از نو';

  @override
  String get bootFailedStartFreshTitle => 'از نو شروع شود؟';

  @override
  String get bootFailedStartFreshLine => 'این کار هر چه Kryfo روی این گوشی نگه می‌دارد را پاک می‌کند: گفت‌وگوها، مخاطبان، رسانه‌ها، گفت‌وگوهای پنهان و سه واژه‌ی شما. فایل پشتیبانی که جای دیگری ذخیره شده دست‌نخورده می‌ماند.';

  @override
  String get bootFailedStartFreshLineDesk => 'این کار هر چه Kryfo روی این رایانه نگه می‌دارد را پاک می‌کند: گفت‌وگوها، مخاطبان، رسانه‌ها، گفت‌وگوهای پنهان و سه واژه‌ی شما. فایل پشتیبانی که جای دیگری ذخیره شده دست‌نخورده می‌ماند.';

  @override
  String get bootFailedStartFreshNext => 'ادامه';

  @override
  String get bootFailedStartFreshSure => 'همه‌چیز روی این گوشی پاک شود؟';

  @override
  String get bootFailedStartFreshSureDesk => 'همه‌چیز روی این رایانه پاک شود؟';

  @override
  String get bootFailedStartFreshSureLine => 'این کار برگشت‌پذیر نیست. Kryfo بسته می‌شود و مثل یک نصب تازه دوباره باز می‌شود.';

  @override
  String get bootFailedStartFreshYes => 'پاک کن و از نو شروع کن';

  @override
  String get kryfoLinkTextThatLinkIsNot => 'این پیوندی نیست که Kryfo بتواند بخواند';

  @override
  String kryfoLinkTextAdd(Object who) {
    return '⁨$who⁩ اضافه شود؟';
  }

  @override
  String kryfoLinkTextThisIsAnInvite(Object who) {
    return 'این دعوتی برای گفت‌وگو با ⁨$who⁩ است. فقط وقتی اضافه‌اش کنید که بدانید پیوند از کجا آمده.';
  }

  @override
  String get kryfoLinkTextAddThem => 'افزودن';

  @override
  String get kryfoLinkTextNotNow => 'فعلاً نه';

  @override
  String kryfoLinkTextYouAlreadyHave(Object who) {
    return '⁨$who⁩ را از قبل دارید';
  }

  @override
  String kryfoLinkTextSomeoneElse(Object who) {
    return 'شما کسی را در گفت‌وگوهایتان ⁨$who⁩ نامیده‌اید. این پیوند از کس دیگری است. فقط وقتی اضافه‌اش کنید که بدانید از کجا آمده.';
  }

  @override
  String kryfoLinkTextJoin(Object roomName) {
    return 'پیوستن به ⁨$roomName⁩';
  }

  @override
  String get kryfoLinkTextKryfoLink => 'پیوند Kryfo';

  @override
  String kryfoLinkTextAdd2(Object who) {
    return 'افزودن ⁨$who⁩';
  }

  @override
  String get kryfoLinkTextBurnerRoom => 'اتاق یک‌بارمصرف';

  @override
  String get kryfoLinkTextThisRoomHasClosed => 'این اتاق بسته شده';

  @override
  String kryfoLinkTextClosesIn(Object time) {
    return 'تا بسته شدن: ⁨$time⁩';
  }

  @override
  String kryfoLinkTextClosesInUpTo(int cap, Object time) {
    final intl.NumberFormat capNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String capString = capNumberFormat.format(cap);

    String _temp0 = intl.Intl.pluralLogic(
      cap,
      locale: localeName,
      other: 'تا بسته شدن: ⁨$time⁩ · حداکثر ⁨$capString⁩ نفر',
    );
    return '$_temp0';
  }

  @override
  String get kryfoLinkTextJoin2 => 'پیوستن';

  @override
  String get kryfoLinkTextYouJoinUnderA => 'با کلیدی که برای این اتاق ساخته شده می‌پیوندید. هیچ‌کس در آن سه واژه‌ی شما را نمی‌بیند.';

  @override
  String get linkStubFetchedOverTorBy => 'از راه Tor گرفته شد · با دستگاه شما';

  @override
  String get linkStubFetchedOverTorByTheirDevice => 'از راه Tor گرفته شد · با دستگاه او';

  @override
  String mediaBubblesB(Object bytes) {
    return '⁨$bytes⁩ بایت';
  }

  @override
  String mediaBubblesKb(Object bytes) {
    return '⁨$bytes⁩ کیلوبایت';
  }

  @override
  String mediaBubblesMb(Object bytes) {
    return '⁨$bytes⁩ مگابایت';
  }

  @override
  String get mediaBubblesFile => 'فایل';

  @override
  String get mediaBubblesAudioUnavailable => 'صدا در دسترس نیست';

  @override
  String get mediaBubblesHidden => 'تغییر صدا';

  @override
  String get mediaBubblesPlaying => 'در حال پخش';

  @override
  String get mediaBubblesSendPhoto => 'ارسال عکس';

  @override
  String get mediaBubblesAddACaption => 'افزودن توضیح…';

  @override
  String get motionStandby => 'آماده‌باش';

  @override
  String get motionConnecting => 'در حال اتصال';

  @override
  String get motionBuilding => 'در حال ساخت';

  @override
  String get motionPublishing => 'در حال انتشار';

  @override
  String get motionReady => 'آماده';

  @override
  String get motionPreparingToConnect => 'آماده شدن برای اتصال';

  @override
  String get motionFindingAPrivatePath => 'یافتن مسیری خصوصی';

  @override
  String get motionCarvingThePath => 'هموار کردن مسیر';

  @override
  String get motionAnnouncingYourArrival => 'اعلام رسیدن شما';

  @override
  String get motionYouReAnonymous => 'ناشناس هستید';

  @override
  String get motionReadyToChat => 'آماده‌ی گفتگو';

  @override
  String get motionTorIsStartingIn => 'Tor در پس‌زمینه راه می‌افتد. این نمودار با شکل گرفتن اتصال روشن می‌شود.';

  @override
  String get motionMakingAFreshRoute => 'ساختن مسیری تازه از میان رله‌های ناشناس.';

  @override
  String get motionBouncingThroughRelaysSo => 'جهیدن از رله‌ای به رله‌ی دیگر تا هیچ‌کس نتواند این را تا شما ردیابی کند.';

  @override
  String get motionTellingTheNetworkYou => 'به شبکه می‌گوید آنلاین هستید، بی‌آنکه فاش کند کجا.';

  @override
  String get motionYourIpIsHidden => 'IP شما پنهان است. فقط کسانی که Kryfo شما را دارند می‌توانند به شما برسند.';

  @override
  String get motionAddressFinishing => 'پیام‌ها همین حالا از راه Tor می‌روند. نشانی خصوصی شما در پس‌زمینه کامل می‌شود.';

  @override
  String get motionBuilding2 => 'در حال ساخت';

  @override
  String get motionOpen => 'باز';

  @override
  String get motionLive => 'فعال';

  @override
  String motionCircuit(Object circuit) {
    return 'مدار · *⁨$circuit⁩*';
  }

  @override
  String get motionDelivered => 'رسید';

  @override
  String get motionSent => 'فرستاده شد';

  @override
  String get motion1Hop => 'یک گام';

  @override
  String get motion3Hops => 'سه گام';

  @override
  String get movedStripThisKryfoHasMoved => 'این Kryfo به دستگاه دیگری منتقل شده. هیچ چیزی که از این‌جا فرستاده شود به دست کسی نمی‌رسد.';

  @override
  String get navBarChats => 'گفت‌وگوها';

  @override
  String get navBarTools => 'ابزارها';

  @override
  String get navBarSupport => 'حمایت';

  @override
  String get navBarMe => 'من';

  @override
  String get pairCodePanelPuttingYourInviteIn => 'در حال آماده کردن دعوت شما';

  @override
  String get pairCodePanelYourInviteIsNot => 'دعوت شما هنوز آماده نیست';

  @override
  String get pairCodePanelWorking => 'در حال کار';

  @override
  String get pairCodePanelBurned => 'این کد محو شد. وقتی طرف مقابل آماده بود، کد تازه‌ای بسازید.';

  @override
  String get pairCodePanelCodeCopied => 'کد کپی شد';

  @override
  String pairCodePanelBurnsIn(Object mm, Object ss) {
    return 'تا محو شدن: ⁨$mm⁩:⁨$ss⁩';
  }

  @override
  String get pairCodePanelTheyTapAddChoose => 'او «افزودن» را می‌زند، «کد» را انتخاب می‌کند و این‌ها را تایپ می‌کند.';

  @override
  String pinsPinnedMessages(Object count) {
    return 'پیام‌های سنجاق‌شده · ⁨$count⁩';
  }

  @override
  String get pinsPinnedMessages2 => 'پیام‌های سنجاق‌شده';

  @override
  String get pinsPhoto => 'عکس';

  @override
  String get pinsVoiceMessage => 'پیام صوتی';

  @override
  String get pinsMessage => 'پیام';

  @override
  String pinsToday(Object hm) {
    return 'امروز · ⁨$hm⁩';
  }

  @override
  String get pinsPinned => 'سنجاق‌شده';

  @override
  String pinsOf(Object pinsLength, Object kMaxPins) {
    return '⁨$pinsLength⁩ از ⁨$kMaxPins⁩';
  }

  @override
  String get pinsNothingPinnedHereYet => 'هنوز چیزی این‌جا سنجاق نشده. پیامی را نگه دارید و «سنجاق» را انتخاب کنید تا این‌جا برای همه‌ی اعضای گفت‌وگو بماند.';

  @override
  String get pinsJump => 'رفتن';

  @override
  String get pinsUnpin => 'برداشتن سنجاق';

  @override
  String previewStripFetchedOverTor(Object domainOf) {
    return '⁨$domainOf⁩ · از راه Tor گرفته شد';
  }

  @override
  String get previewStripDropThePreview => 'حذف پیش‌نمایش';

  @override
  String get previewStripAddPreview => 'افزودن پیش‌نمایش';

  @override
  String get previewStripFetchingOverTor => 'در حال گرفتن از راه Tor…';

  @override
  String toolPartsB(Object bytes) {
    return '⁨$bytes⁩ بایت';
  }

  @override
  String toolPartsKb(Object bytes) {
    return '⁨$bytes⁩ کیلوبایت';
  }

  @override
  String toolPartsMb(Object mb) {
    return '⁨$mb⁩ مگابایت';
  }

  @override
  String get torBootSplashNoShortcutsNoTraces => 'نه میان‌بری، نه ردی';

  @override
  String get torBootSplashTheNetworkThatKeeps => 'شبکه‌ای که حریم خصوصی شما را نگه می‌دارد در حال گرم شدن است';

  @override
  String get torBootSplashMadeOnThisPhone => 'روی همین گوشی ساخته شد. هیچ چیز به جایی فرستاده نمی‌شود.';

  @override
  String get torBootSplashMadeOnThisPhoneDesk => 'روی همین رایانه ساخته شد. هیچ چیز به جایی فرستاده نمی‌شود.';

  @override
  String get torBootSplashFirstLaunchTakesA => 'اولین اجرا کمی طول می‌کشد · فقط هنگام شروع';

  @override
  String get torBootSplashTakingLonger => 'این بیشتر از معمول طول می‌کشد';

  @override
  String get torBootSplashHopEntry => 'ورودی';

  @override
  String get torBootSplashHopMiddle => 'میانی';

  @override
  String get torBootSplashHopExit => 'خروجی';

  @override
  String get videoBubbleNothingHereOpensThat => 'این‌جا چیزی آن را باز نمی‌کند · به‌جایش هم‌رسانی می‌شود';

  @override
  String videoBubbleMb(Object b) {
    return '⁨$b⁩ مگابایت';
  }

  @override
  String videoBubbleKb(Object b) {
    return '⁨$b⁩ کیلوبایت';
  }

  @override
  String get videoBubbleVideo => 'ویدیو';

  @override
  String get notificationsChannelName => 'پیام‌ها';

  @override
  String get cameraClose => 'بستن';

  @override
  String get cameraFlash => 'فلاش';

  @override
  String get cameraPhoto => 'عکس';

  @override
  String get cameraVideo => 'ویدیو';

  @override
  String get cameraRetake => 'گرفتن دوباره';

  @override
  String get seenIntroductions => 'معرفی‌ها';

  @override
  String get donateAddress => 'نشانی';

  @override
  String get donateCopy => 'کپی';

  @override
  String get donateDone => 'تمام';

  @override
  String get donateTierSupporter => 'هوادار';

  @override
  String get donateTierPatron => 'حامی';

  @override
  String get donateTierGuardian => 'نگهبان';

  @override
  String get chatBlock => 'مسدود کردن';

  @override
  String get chatDecline => 'رد کردن';

  @override
  String get chatAccept => 'پذیرفتن';

  @override
  String get bridgesConnecting => 'در حال اتصال';

  @override
  String get restoreMade => 'ساخته‌شده';

  @override
  String get restoreContacts => 'مخاطبان';

  @override
  String get restoreMessages => 'پیام‌ها';

  @override
  String get restoreAttachments => 'پیوست‌ها';

  @override
  String get restoreHiddenChats => 'گفت‌وگوهای پنهان';

  @override
  String get restoreHiddenFollow => 'گفت‌وگوهای پنهان شما، با یک PIN تازه‌ی گفت‌وگوهای پنهان که در پایان انتخاب می‌کنید.';

  @override
  String get restoreChooseHiddenPin => 'این نسخه‌ی پشتیبان گفت‌وگوهای پنهان دارد. برایشان یک PIN گفت‌وگوهای پنهان انتخاب کنید.';

  @override
  String get restoreHiddenLockFirst => 'گفت‌وگوهای پنهان به قفل برنامه نیاز دارند، پس اول Kryfo یک PIN مخصوص خودش می‌گیرد.';

  @override
  String get profileIdentity => 'هویت';

  @override
  String get avatarPickerShape => 'شکل';

  @override
  String get avatarPickerColour => 'رنگ';

  @override
  String get avatarPickerTurn => 'چرخش';

  @override
  String avatarPickerOption(String what, int n, int count) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String nString = nNumberFormat.format(n);
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$what، $nString از $countString';
  }

  @override
  String get avatarPickerYourInitial => 'حرف اول نامتان';

  @override
  String get transportStatus => 'وضعیت';

  @override
  String get transportBootstrap => 'راه‌اندازی';

  @override
  String get transportNetwork => 'شبکه';

  @override
  String get transportConnectivity => 'اتصال‌پذیری';

  @override
  String get transportRelays => 'رله‌ها';

  @override
  String get transportTraffic => 'ترافیک';

  @override
  String get transportContacts => 'مخاطبان';

  @override
  String get transportKnown => 'شناخته‌شده';

  @override
  String get transportListening => 'در حال شنود';

  @override
  String get transportMemory => 'حافظه';

  @override
  String get settingsConnected => 'متصل';

  @override
  String get settingsOn => 'روشن';

  @override
  String get settingsOff => 'خاموش';

  @override
  String get settingsPaused => 'متوقف';

  @override
  String get settingsCoverFast => 'متوقف در حالت سریع';

  @override
  String get settingsCoverAlwaysOn => 'نیاز به همیشه روشن';

  @override
  String get settingsCoverSaver => 'متوقف با صرفه‌جویی داده';

  @override
  String get settingsCoverPush => 'مدتی پس از پوش متوقف';

  @override
  String get settingsCoverOffline => 'متوقف در حالت آفلاین';

  @override
  String get settingsCoverStarting => 'در حال شروع…';

  @override
  String get settingsCoverStartingLine => 'در انتظار آماده شدن سرورهای ما';

  @override
  String get coverInfoLabel => 'دربارهٔ ترافیک پوششی سبک';

  @override
  String get coverInfoBody => 'هنگام استفاده از Kryfo پیام‌های پرکنندهٔ کوچک به صندوق ورودی خودتان می‌فرستد تا پیام‌های واقعی شما سخت‌تر تشخیص داده شوند.';

  @override
  String get coverInfoRunsWhen => 'وقتی اجرا می‌شود که:';

  @override
  String get coverInfoPrivate => 'حالت خصوصی روشن باشد';

  @override
  String get coverInfoSaverOff => 'صرفه‌جویی داده خاموش باشد';

  @override
  String get coverInfoOpen => 'Kryfo باز باشد (یا در سینی سیستم روی رایانه)';

  @override
  String get coverInfoGotIt => 'متوجه شدم';

  @override
  String get coverInfoMet => 'بله';

  @override
  String get coverInfoNotMet => 'فعلاً نه';

  @override
  String get settingsNotifications => 'اعلان‌ها';

  @override
  String get settingsPrivacy => 'حریم خصوصی';

  @override
  String get settingsSecurity => 'امنیت';

  @override
  String get settingsBackup => 'نسخه‌ی پشتیبان';

  @override
  String get settingsProtectBackup => 'نسخه‌ی پشتیبان';

  @override
  String get settingsBackupNotYet => 'هنوز نه';

  @override
  String get settingsBackupToday => 'امروز';

  @override
  String get settingsBackupYesterday => 'دیروز';

  @override
  String settingsBackupDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '⁨$count⁩ روز پیش',
      one: '⁨$count⁩ روز پیش',
    );
    return '$_temp0';
  }

  @override
  String get settingsVoice => 'صدا';

  @override
  String get settingsAbout => 'درباره';

  @override
  String get wallpaperGradients => 'گرادیان‌ها';

  @override
  String get wallpaperPatterns => 'طرح‌ها';

  @override
  String get wallpaperMoods => 'حس‌وحال‌ها';

  @override
  String get confirmSheetKeep => 'نگه داشتن';

  @override
  String get confirmSheetSave => 'ذخیره';

  @override
  String get confirmSheetCancel => 'لغو';

  @override
  String get bridgesFoundAVolunteer => 'داوطلبی پیدا شد، در حال اتصال';

  @override
  String get bridgesScanABridgeCode => 'اسکن کد پل';

  @override
  String get settingsBridgesForNetworksThat => 'پل‌ها، برای شبکه‌هایی که Tor را مسدود می‌کنند';

  @override
  String get bridgesCouldNotReachTheTor => 'دسترسی به پروژه‌ی Tor ممکن نشد';

  @override
  String get torBootSplashConnect => 'اتصال';

  @override
  String get bridgesOffline => 'آفلاین';

  @override
  String get bridgesNothingGotThrough => 'هیچ راهی جواب نداد';

  @override
  String get bridgesPasteABridge => 'چسباندن پل';

  @override
  String get bridgesKryfoCanAskThe => 'Kryfo می‌تواند از پروژه‌ی Tor پلی بخواهد تا این سد را دور بزند.';

  @override
  String get bridgesNotNeededRightNow => 'فعلاً لازم نیست';

  @override
  String get bridgesBuiltInBridges => 'پل‌های داخلی';

  @override
  String get bridgesKryfoCanGetAround => 'Kryfo حالا می‌تواند مسدودسازی Tor را دور بزند';

  @override
  String get bridgesThatSNotABridge => 'این خط پل نیست';

  @override
  String get transportBridgeError => 'آخرین خطا';

  @override
  String get bridgesDirect => 'مستقیم';

  @override
  String get bridgesAskingTheTorProject => 'در حال پرسیدن از پروژه‌ی Tor که این‌جا چه جواب می‌دهد…';

  @override
  String get bridgesNoneOfTheseAre => 'هیچ‌کدام از این‌ها خط پلی نیست که Kryfo بفهمد.';

  @override
  String get bridgesAutomatic => 'خودکار';

  @override
  String get bridgesStraightToTor => 'مستقیم به Tor، بدون نیاز به پل';

  @override
  String get bridgesKryfoConnectsAsSoon => 'Kryfo به محض این‌که دوباره آنلاین شوید وصل می‌شود.';

  @override
  String get bridgesMore => 'بیشتر';

  @override
  String bridgesTryingAnotherWayOf(String attempt, String attempts) {
    return 'در حال امتحان راهی دیگر… (⁨$attempt⁩ از ⁨$attempts⁩)';
  }

  @override
  String get bridgesLookingForAVolunteer => 'در جست‌وجوی یک داوطلب';

  @override
  String get bridgesFastestWhereTorIsnt => 'سریع‌ترین راه، جایی که Tor مسدود نیست. Kryfo هرگز بیرون از Tor وصل نمی‌شود.';

  @override
  String get transportBridgePhase => 'مرحله';

  @override
  String get bridgesAsleepBetweenCheckIns => 'در خواب، بین سرکشی‌ها';

  @override
  String get bridgesThroughABridge => 'از راه یک پل';

  @override
  String get bridgesAskingForAFreshBridge => 'در حال درخواست یک پل تازه از پروژه‌ی Tor';

  @override
  String get bridgesBuiltIn => 'داخلی';

  @override
  String get bridgesPasteOrScanALineDesk => 'خطی از پروژه‌ی Tor یا از کسی مورد اعتمادتان را جای‌گذاری کنید.';

  @override
  String get bridgesDetails => 'جزئیات';

  @override
  String get transportBridgeMode => 'پل‌ها';

  @override
  String get bridgesYourBridgeCouldNot => 'پل شما راه‌اندازی نشد';

  @override
  String get bridgesKryfoStaysOfflineRather => 'Kryfo آفلاین می‌ماند تا بدون آن وصل نشود.';

  @override
  String get bridgesSignInToThisWifi => 'به این Wi-Fi وارد شوید';

  @override
  String get bridgesThisNetworkWantsA => 'این شبکه اول ورود می‌خواهد. وقتی وارد شدید، Kryfo وصل می‌شود.';

  @override
  String get bridgesThisNetworkWantsADesk => 'این شبکه اول ورود می‌خواهد. از مرورگرتان وارد شوید، یا اتصال شبکه‌ی رایانه را بررسی کنید. وقتی وارد شدید، Kryfo وصل می‌شود.';

  @override
  String get bridgesWaitingForWifiSignIn => 'در انتظار ورود به Wi-Fi';

  @override
  String get bridgesOpenWifiSettings => 'باز کردن تنظیمات Wi-Fi';

  @override
  String get bridgesUsingBuiltIn => 'از راه پل‌های داخلی';

  @override
  String get bridgesUsingSnowflake => 'از راه Snowflake';

  @override
  String get bridgesUsingTorProject => 'از راه پل‌های پروژه‌ی Tor';

  @override
  String get bridgesBridgeRemoved => 'پل حذف شد';

  @override
  String get bridgesUndo => 'واگرد';

  @override
  String bridgesRemoveBridgeN(String n) {
    return 'حذف پل ⁨$n⁩';
  }

  @override
  String get bridgesTurnOnAutomatic => 'روشن کردن حالت خودکار';

  @override
  String get bridgesPasteABridgeLine => 'یک خط پل جای‌گذاری کنید';

  @override
  String get bridgesInUse => 'در حال استفاده';

  @override
  String get bridgesPasteTheLineThey => 'یک خط پل جای‌گذاری کنید، یا کدش را اسکن کنید. خط‌ها را از پروژه‌ی Tor یا از کسانی بگیرید که می‌شناسید.';

  @override
  String get bridgesYouReOnAMode => 'حالت فعلی شما از Tor استفاده نمی‌کند. این انتخاب‌ها وقتی برگردید اعمال می‌شوند.';

  @override
  String get bridgesPasteOrScanALine => 'خطی از پروژه‌ی Tor یا از کسی مورد اعتمادتان را جای‌گذاری یا اسکن کنید.';

  @override
  String get bridgesNothingYet => 'هنوز هیچ';

  @override
  String get torBootSplashIfTorIsBlocked => 'اگر جایی که هستید Tor مسدود یا زیر نظر است، Kryfo می‌تواند به‌جایش از راه یک پل شروع کند.';

  @override
  String get bridgesScanACode => 'اسکن کد';

  @override
  String get bridgesSwitchToAutomatic => 'رفتن به حالت خودکار';

  @override
  String get bridgesClockWrong => 'تاریخ یا ساعت گوشی درست به نظر نمی‌رسد';

  @override
  String get bridgesClockWrongDesk => 'تاریخ یا ساعت رایانه درست به نظر نمی‌رسد';

  @override
  String get bridgesClockWrongFix => 'آن را در تنظیمات گوشی درست کنید.';

  @override
  String get bridgesClockWrongFixDesk => 'آن را در تنظیمات رایانه درست کنید.';

  @override
  String get torBootSplashTorIsBlockedHere => 'Tor این‌جا مسدود یا زیر نظر است';

  @override
  String get torBootSplashStartThroughABridge => 'شروع از راه یک پل';

  @override
  String get torBootSplashNeverTriesTorPlainly => 'این‌جا Kryfo هرگز Tor را مستقیم امتحان نمی‌کند. خودش پلی پیدا می‌کند که کار کند، یا می‌توانید در گام بعد پل خودتان را انتخاب کنید.';

  @override
  String get bridgesTryingAnotherWay => 'در حال امتحان راهی دیگر…';

  @override
  String get bridgesFindingAWayIn => 'در حال پیدا کردن راهی برای اتصال…';

  @override
  String get bridgesGoesThroughAVolunteer => 'از رایانه‌ی یک داوطلب می‌گذرد. مسدود کردنش سخت است و شروعش کند.';

  @override
  String get bridgesTorSeemsBlocked => 'به نظر می‌رسد Tor در این شبکه مسدود است';

  @override
  String get bridgesTorIsBlockedOnThis => 'Tor در این شبکه مسدود است';

  @override
  String bridgesKryfoCouldNotRead(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kryfo نتوانست ⁨$countString⁩ مورد از این خط‌ها را بخواند',
      one: 'Kryfo نتوانست ⁨$countString⁩ مورد از این خط‌ها را بخواند',
    );
    return '$_temp0';
  }

  @override
  String get bridgesTorNoBridge => 'Tor، بدون پل';

  @override
  String get bridgesKryfoFindsAWay => 'Kryfo راهی پیدا می‌کند که جایی که هستید جواب بدهد.';

  @override
  String get bridgesTorVpnLine => 'درون یک VPN مربوط به Tor مثل Orbot، Kryfo با یک پل شروع می‌کند.';

  @override
  String get bridgesThisBridgeIsnTGetting => 'این پل راه پیدا نمی‌کند';

  @override
  String get bridgesBridgesTheTorProject => 'پل‌هایی که پروژه‌ی Tor قبلاً به شما داده.';

  @override
  String get bridgesConnectingDots => 'در حال اتصال…';

  @override
  String get bridgesNotNow => 'فعلاً نه';

  @override
  String get bridgesObfs4BridgesThatCome => 'پل‌هایی که همراه Kryfo می‌آیند (obfs4). امتحانشان سریع است، ولی اغلب مسدودند.';

  @override
  String get bridgesYourNetworkMayBe => 'ممکن است شبکه‌ی شما محدود باشد';

  @override
  String get bridgesCheckingForMessages => 'در حال بررسی پیام‌ها…';

  @override
  String get bridgesSavedLines => 'خط‌های ذخیره‌شده';

  @override
  String get bridgesPasteTheLineTheyDesk => 'یک خط پل جای‌گذاری کنید. خط‌ها را از پروژه‌ی Tor یا از کسانی بگیرید که می‌شناسید.';

  @override
  String get bridgesPastedLower => 'چسبانده‌شده';

  @override
  String get bridgesAlmostThere => 'چیزی نمانده';

  @override
  String get bridgesUseThisBridge => 'استفاده از این پل';

  @override
  String bridgesUseTheseBridges(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'استفاده از این ⁨$countString⁩ پل',
    );
    return '$_temp0';
  }

  @override
  String get transportBridgeMethod => 'روش';

  @override
  String get bridgesPointAtTheBridge => 'دوربین را رو به کد QR پل بگیرید';

  @override
  String get bridgesConnectingThroughYourBridge => 'در حال اتصال از راه پل شما…';

  @override
  String get bridgesThisLineIsTooLong => 'این خط برای Tor بیش از حد بلند است.';

  @override
  String get bridgesAutomaticFindsAWay => 'وقتی Tor مسدود است، «خودکار» خودش راهی پیدا می‌کند. برای پیدا کردن پل، اگر موافق باشید، ممکن است Kryfo از پروژه‌ی Tor بپرسد.';

  @override
  String get bridgesFromTheTorProjectLower => 'از پروژه‌ی Tor';

  @override
  String get bridgesBridgesGoDeadWithout => 'پل‌ها ممکن است بی‌خبر از کار بیفتند. «خودکار» می‌تواند راه دیگری پیدا کند.';

  @override
  String get bridgesWhenTorIsBlockedAutomatic => 'وقتی Tor مسدود است، «خودکار» از پروژه‌ی Tor می‌پرسد در کشور شما چه جواب می‌دهد.';

  @override
  String get bridgesPlainAdvice => 'Kryfo پل‌ها را خودکار انتخاب می‌کند. Snowflake و WebTunnel در بیشتر جاها کار می‌کنند. اگر یکی وصل نشد، یکی دیگر را امتحان کنید، یک پل خصوصی از پروژه‌ی Tor بگیرید یا از یک دوست خط پل بخواهید.';

  @override
  String get bridgesPrivateHint => 'خودکار وصل نمی‌شود؟ یک پل خصوصی از پروژه‌ی Tor بگیرید و پایین جای‌گذاری کنید.';

  @override
  String get bridgesPrivateWebsite => 'وب‌سایت';

  @override
  String get bridgesPrivateEmail => 'ایمیل';

  @override
  String get bridgesPrivateEmailFrom => 'از Gmail یا Riseup بفرستید';

  @override
  String bridgesPrivateCopy(Object what) {
    return 'کپی $what';
  }

  @override
  String bridgesPrivateCopied(Object what) {
    return '$what کپی شد';
  }

  @override
  String bridgesPrivateOpen(Object what) {
    return 'باز کردن $what';
  }

  @override
  String get bridgesWatchedTitle => 'شبکه‌ام زیر نظر است';

  @override
  String get bridgesWatchedLine => 'Kryfo هیچ‌وقت Tor را بدون پل امتحان نمی‌کند.';

  @override
  String get bridgesWatchedFastCost => 'شبکه‌تان می‌تواند ببیند که از Kryfo استفاده می‌کنید.';

  @override
  String get bridgesWatchedDirectCost => 'شبکه‌تان می‌تواند ببیند که از Tor استفاده می‌کنید.';

  @override
  String get bridgesWatchedNowAuto => 'حالا روی «خودکار» است، پس Tor همیشه با یک پل شروع می‌شود';

  @override
  String get bridgesAskTorProject => 'پرسیدن از پروژه‌ی Tor';

  @override
  String get bridgesTooLongForTor => 'برای Tor بیش از حد بلند است';

  @override
  String bridgesMethodFrom(String method, String from) {
    return '⁨$method⁩، ⁨$from⁩';
  }

  @override
  String get bridgesKryfoCanTUseThis => 'Kryfo نمی‌تواند از این خط استفاده کند';

  @override
  String get bridgesTryAutomatic => 'امتحان حالت خودکار';

  @override
  String get bridgesNoInternet => 'بدون اینترنت';

  @override
  String get bridgesConnection => 'اتصال';

  @override
  String get bridgesGetABridge => 'گرفتن پل';

  @override
  String get languageTitle => 'زبان';

  @override
  String get languageMatchPhone => 'هماهنگ با گوشی';

  @override
  String get languageMatchPhoneDesk => 'هماهنگ با سیستم';

  @override
  String languageMatchPhoneValue(Object language) {
    return 'هماهنگ با گوشی (⁨$language⁩)';
  }

  @override
  String languageMatchPhoneValueDesk(Object language) {
    return 'هماهنگ با سیستم (⁨$language⁩)';
  }

  @override
  String get languageRedrawLine => 'Kryfo با زبان تازه از نو کشیده می‌شود و روی گفت‌وگوهایتان باز می‌شود.';

  @override
  String languageButton(Object language) {
    return 'زبان: ⁨$language⁩';
  }

  @override
  String get androidServiceTitle => 'Kryfo روشن است';

  @override
  String get androidServiceText => 'خط رمزگذاری‌شده‌ی شما باز می‌ماند تا پیام‌ها برسند';

  @override
  String get androidChannelName => 'متصل ماندن';

  @override
  String get androidChannelDescription => 'Kryfo را متصل نگه می‌دارد تا پیام‌های رمزگذاری‌شده وقتی بسته است هم برسند. خاموش کردنش، رسیدن پیام‌ها را متوقف می‌کند.';

  @override
  String get videoViewerPlay => 'پخش';

  @override
  String get videoViewerPause => 'مکث';

  @override
  String get videoViewerPlayAgain => 'پخش دوباره';

  @override
  String get videoViewerCannotPlay => 'این گوشی نمی‌تواند این ویدیو را این‌جا پخش کند.';

  @override
  String get videoViewerCannotPlayDesk => 'این رایانه نمی‌تواند این ویدیو را این‌جا پخش کند.';

  @override
  String get videoViewerOpenElsewhere => 'باز کردن در برنامه‌ی دیگر';

  @override
  String get photoKnowsLookedFor => 'دنبالشان گشتیم';

  @override
  String get photoKnowsNotInIt => 'در آن نیست';

  @override
  String get languageNameEn => 'انگلیسی';

  @override
  String get languageNameDe => 'آلمانی';

  @override
  String get languageNameFr => 'فرانسوی';

  @override
  String get languageNameEs => 'اسپانیایی';

  @override
  String get languageNamePt => 'پرتغالی (برزیل)';

  @override
  String get languageNameIt => 'ایتالیایی';

  @override
  String get languageNameRu => 'روسی';

  @override
  String get languageNameUk => 'اوکراینی';

  @override
  String get languageNameTr => 'ترکی';

  @override
  String get languageNameZh => 'چینی (ساده‌شده)';

  @override
  String get languageNameZhHant => 'چینی (سنتی)';

  @override
  String get languageNameVi => 'ویتنامی';

  @override
  String get languageNameId => 'اندونزیایی';

  @override
  String get languageNameFa => 'فارسی';

  @override
  String get languageNameAr => 'عربی';

  @override
  String get languageNameHi => 'هندی';

  @override
  String get languageNamePl => 'لهستانی';

  @override
  String get languageNameJa => 'ژاپنی';

  @override
  String get languageNameKo => 'کره‌ای';

  @override
  String get languageNameBn => 'بنگالی';

  @override
  String get languageNameMy => 'برمه‌ای';

  @override
  String get languageNameUr => 'اردو';

  @override
  String get languageNameAm => 'امهری';

  @override
  String get languageLaterLine => 'هر وقت خواستید می‌توانید این را در تنظیمات تغییر دهید.';

  @override
  String get plusAdd => 'افزودن به گفت‌وگو';

  @override
  String get plusPhotos => 'عکس و ویدیو';

  @override
  String get plusFile => 'فایل';

  @override
  String get plusIntroduce => 'معرفی یک نفر';

  @override
  String get plusSendFile => 'ارسال فایل';

  @override
  String get pollAttach => 'نظرسنجی';

  @override
  String get pollNewTitle => 'نظرسنجی تازه';

  @override
  String get pollQuestionHint => 'از گروه چیزی بپرسید';

  @override
  String get pollOptionsLabel => 'گزینه‌ها';

  @override
  String pollOptionHint(Object n) {
    return 'گزینهٔ ⁨$n⁩';
  }

  @override
  String get pollAddOption => 'افزودن گزینه';

  @override
  String get pollMaxLine => 'حداکثر دوازده گزینه.';

  @override
  String get pollMultiple => 'چند پاسخ';

  @override
  String get pollMultipleLine => 'می‌شود بیش از یکی را انتخاب کرد.';

  @override
  String get pollSend => 'فرستادن نظرسنجی';

  @override
  String get pollKind => 'نظرسنجی';

  @override
  String get pollKindMulti => 'نظرسنجی · چند پاسخ';

  @override
  String get pollKindClosed => 'نتیجهٔ نهایی';

  @override
  String pollVotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '⁨$count⁩ رأی',
      one: '⁨$count⁩ رأی',
      zero: 'هنوز رأیی نیست',
    );
    return '$_temp0';
  }

  @override
  String get pollVote => 'رأی دادن';

  @override
  String get pollTakeBack => 'پس گرفتن رأی من';

  @override
  String get pollClose => 'بستن نظرسنجی';

  @override
  String get pollCloseTitle => 'این نظرسنجی بسته شود؟';

  @override
  String get pollCloseLine => 'همه نتیجهٔ نهایی را می‌بینند و پس از این کسی نمی‌تواند رأی بدهد.';

  @override
  String get pollCloseYes => 'بستن';

  @override
  String pollPreview(Object question) {
    return 'نظرسنجی: ⁨$question⁩';
  }

  @override
  String get pollWhoVoted => 'چه کسانی رأی دادند';

  @override
  String get pollNobody => 'هنوز کسی نه';

  @override
  String get pollYou => 'شما';

  @override
  String pollOptionA11y(Object option, Object share) {
    return '⁨$option⁩، ⁨$share⁩';
  }

  @override
  String get pollPickOne => 'یکی را انتخاب کنید';

  @override
  String get pollPickSeveral => 'یک یا چند گزینه را انتخاب کنید';

  @override
  String get searchHint => 'جست‌وجو در گفت‌وگوها و پیام‌ها';

  @override
  String get searchFilterAll => 'همه';

  @override
  String get searchFilterPhotos => 'عکس‌ها';

  @override
  String get searchFilterVideos => 'ویدیوها';

  @override
  String get searchFilterFiles => 'فایل‌ها';

  @override
  String get searchFilterLinks => 'پیوندها';

  @override
  String get searchChats => 'گفت‌وگوها';

  @override
  String get searchMessages => 'پیام‌ها';

  @override
  String get searchIntroTitle => 'در گفت‌وگوهایتان جست‌وجو کنید';

  @override
  String get searchIntroLine => 'نام‌ها، واژه‌ها، عکس‌ها، فایل‌ها و پیوندها. جست‌وجو روی همین گوشی انجام می‌شود و چیزی به جایی نمی‌فرستد.';

  @override
  String get searchIntroLineDesk => 'نام‌ها، واژه‌ها، عکس‌ها، فایل‌ها و پیوندها. جست‌وجو روی همین رایانه انجام می‌شود و چیزی به جایی نمی‌فرستد.';

  @override
  String get searchNothing => 'چیزی پیدا نشد';

  @override
  String get searchNothingLine => 'واژه یا فیلتر دیگری را امتحان کنید.';

  @override
  String searchMatches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '⁨$count⁩ نتیجه',
      one: '⁨$count⁩ نتیجه',
    );
    return '$_temp0';
  }

  @override
  String searchMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '⁨$count⁩ مورد دیگر',
      one: '⁨$count⁩ مورد دیگر',
    );
    return '$_temp0';
  }

  @override
  String searchFilling(Object share) {
    return 'در حال افزودن پیام‌های قدیمی‌تر · ⁨$share⁩';
  }

  @override
  String get searchClear => 'پاک کردن';

  @override
  String get handleShowInSearch => 'نمایش من در جست‌وجو';

  @override
  String handleShownAs(Object name) {
    return 'نمایش با نام ⁨$name⁩';
  }

  @override
  String get handleNameInSearch => 'نام در جست‌وجو';

  @override
  String get handleNameInSearchLine => 'اختیاری. وقتی کسی جست‌وجو می‌کند، کنار نام کاربری شما دیده می‌شود. هر کسی می‌تواند این نام کاربری را پیدا کند و به شما پیام بدهد.';

  @override
  String get handleNameHint => 'نام شما، یا خالی بگذارید';

  @override
  String get handleShowMe => 'نمایش من';

  @override
  String get handleSearchOff => 'دیگر در جست‌وجو نیستید';

  @override
  String handleSearchOn(Object handle) {
    return 'در جست‌وجو با ⁦@$handle⁩ دیده می‌شوید';
  }

  @override
  String get handleRegistryFailed => 'دفتر ثبت پاسخ نداد.\nیک دقیقهٔ دیگر دوباره امتحان کنید.';

  @override
  String get handleStillReaching => 'هنوز در حال رسیدن به دفتر ثبت است.\nاز طریق Tor ممکن است کمی طول بکشد.';

  @override
  String get handleSearchNeedsTor => 'جست‌وجوی نام کاربری به Tor نیاز دارد. تا آن موقع، با QR یا پیوند اضافه کنید.';

  @override
  String get handleNeedsTor => 'نام‌های کاربری از راه Tor می‌روند.\nوقتی Tor وصل شود کار می‌کنند.';

  @override
  String get handleRegistryBusy => 'دفتر ثبت الان شلوغ است.\nیک دقیقهٔ دیگر دوباره امتحان کنید.';

  @override
  String get handleRefusedFull => 'دفتر ثبت نپذیرفت: الان پر است.';

  @override
  String get handleRefusedOlder => 'دفتر ثبت نپذیرفت: تغییر تازه‌تری دارد.\nساعت را بررسی کنید و دوباره امتحان کنید.';

  @override
  String get handleRefusedBadInvite => 'دفتر ثبت نپذیرفت: دعوت شما را نتوانست بخواند.';

  @override
  String get handleRefusedNotYourInvite => 'دفتر ثبت نپذیرفت: این دعوت از کلید شما نیست.';

  @override
  String get handleRefusedUpdate => 'دفتر ثبت نپذیرفت: این نسخهٔ Kryfo خیلی قدیمی است.\nبرای نام کاربری، Kryfo را به‌روز کنید.';

  @override
  String get handleRefused => 'دفتر ثبت نپذیرفت.';

  @override
  String get handleGetABridge => 'گرفتن پل';

  @override
  String get handleCheckClock => 'تاریخ و ساعت گوشی را بررسی کنید و دوباره امتحان کنید.';

  @override
  String get handleCheckClockDesk => 'تاریخ و ساعت رایانه را بررسی کنید و دوباره امتحان کنید.';

  @override
  String get searchPeople => 'افراد';

  @override
  String searchPeopleAsk(Object query) {
    return 'جست‌وجوی «$query» میان نام‌های کاربری عمومی';
  }

  @override
  String get searchPeopleLine => 'از راه Tor پرسیده می‌شود. دفتر ثبت هیچ سابقه‌ای از آن نگه نمی‌دارد.';

  @override
  String get searchPeopleNone => 'هیچ نام کاربری عمومی‌ای مطابقت ندارد';

  @override
  String get searchPeopleOffline => 'Tor هنوز آماده نیست';

  @override
  String get searchPeopleBusy => 'الان جست‌وجوها زیاد است. کمی بعد دوباره امتحان کنید.';

  @override
  String get searchPeopleUnreachable => 'دفتر ثبت پاسخ نداد';

  @override
  String get peopleVerified => 'نام کاربری تأییدشده';

  @override
  String get peopleAdd => 'افزودن';

  @override
  String peopleFingerprint(Object fp) {
    return 'اثر انگشت کلید · ⁨$fp⁩';
  }

  @override
  String get peopleFingerprintLine => 'بررسی کنید با آنچه طرف مقابل در برنامه‌اش می‌بیند یکی باشد.';

  @override
  String get peopleAdding => 'در حال افزودن…';

  @override
  String handleNobodyHasClaimed(Object handle) {
    return 'هیچ‌کس ⁦$handle⁩ را ثبت نکرده است';
  }

  @override
  String get handleThatHandleIsTaken => 'این نام کاربری قبلاً گرفته شده';

  @override
  String get pinPickDifferent => 'PIN دیگری انتخاب کنید';

  @override
  String get lockFingerAfterPin => 'یک بار PIN خود را وارد کنید تا دوباره بتوانید از اثر انگشت استفاده کنید.';

  @override
  String get lockFingerLockedOut => 'تلاش‌های زیادی با اثر انگشت انجام شد. از PIN خود استفاده کنید، یا یک بار قفل گوشی را با قفل صفحهٔ خود گوشی باز کنید تا اثر انگشت دوباره کار کند.';

  @override
  String get lockFingerRefused => 'گوشی شما باز کردن قفل با اثر انگشت را برای Kryfo نگه نداشت، پس خاموش شد. PIN شما همچنان کار می‌کند.';

  @override
  String get lockFingerTryAgain => 'گوشی شما همان لحظه مشغول بود. دوباره با اثر انگشت امتحان کنید یا از PIN خود استفاده کنید.';

  @override
  String get pinsFingerRefused => 'گوشی شما اجازه نداد باز کردن قفل با اثر انگشت برای Kryfo روشن شود. PIN شما همچنان کار می‌کند.';

  @override
  String get pinsAdvanced => 'حفاظت پیشرفته';

  @override
  String get pinsAdvancedLine => 'برای وقتی که کسی شما را وادار می‌کند قفل گوشی‌تان را باز کنید.';

  @override
  String get pinsAdvancedLineDesk => 'برای وقتی که کسی شما را وادار می‌کند قفل رایانه‌تان را باز کنید.';

  @override
  String get pinsWipeLine => 'اگر در صفحه‌ی قفل وارد شود، Kryfo را از این گوشی پاک می‌کند.';

  @override
  String get pinsWipeLineDesk => 'اگر در صفحه‌ی قفل وارد شود، Kryfo را از این رایانه پاک می‌کند.';

  @override
  String get pinsDecoyPin => 'PIN فریب';

  @override
  String get pinsDecoyLine => 'یک Kryfo خالی باز می‌کند، انگار تازه نصب شده.';

  @override
  String get pinsChangeDecoyPin => 'تغییر PIN فریب';

  @override
  String get pinsRemoveTheDecoyPin => 'PIN فریب حذف شود؟';

  @override
  String get pinsTheDecoyGoes => 'Kryfo خالی‌ای که باز می‌کند هم با آن می‌رود.';

  @override
  String get pinsTurnOffWithDecoy => 'همه‌ی PINها حذف می‌شوند، PIN فریب و Kryfo آن و هر گفت‌وگوی پنهانی هم با آن‌ها. هر کس گوشی شما را در دست داشته باشد، Kryfo را به‌عنوان شما باز می‌کند.';

  @override
  String get pinsTurnOffWithDecoyDesk => 'همه‌ی PINها حذف می‌شوند، PIN فریب و Kryfo آن و هر گفت‌وگوی پنهانی هم با آن‌ها. هر کس پشت رایانه‌ی شما بنشیند، Kryfo را به‌عنوان شما باز می‌کند.';

  @override
  String get pinsHowThisWorks => 'این چطور کار می‌کند';

  @override
  String get flowEnterYourPin => 'PIN خود را وارد کنید';

  @override
  String get flowEnterYourPinLine => 'همان که Kryfo را باز می‌کند.';

  @override
  String get flowWipeTitle => 'یک PIN پاک‌سازی';

  @override
  String get flowWipe1 => 'اگر در صفحه‌ی قفل به‌جای PIN شما وارد شود، Kryfo را از این گوشی پاک می‌کند و می‌بندد. از نگاه کسی که تماشا می‌کند، برنامه فقط از کار افتاد.';

  @override
  String get flowWipe1Desk => 'اگر در صفحه‌ی قفل به‌جای PIN شما وارد شود، Kryfo را از این رایانه پاک می‌کند و می‌بندد. از نگاه کسی که تماشا می‌کند، برنامه فقط از کار افتاد.';

  @override
  String get flowWipe2 => 'همه‌ی گفتگوها و هویت شما را با خود می‌برد، و اگر فریبی دارید آن را هم.';

  @override
  String get flowWipeChoose => 'یک PIN پاک‌سازی انتخاب کنید';

  @override
  String get flowWipeDone => 'PIN پاک‌سازی تعیین شد';

  @override
  String get flowWipeDoneLine => 'هیچ چیز در صفحه‌ی قفل نشان نمی‌دهد که وجود دارد.';

  @override
  String get flowDecoyTitle => 'یک PIN فریب';

  @override
  String get flowDecoy1 => 'یک Kryfo خالی باز می‌کند، انگار تازه نصب شده.';

  @override
  String get flowDecoyFinger => 'تا وقتی PIN فریب تنظیم شده، این برنامه فقط با PIN شما باز می‌شود. اگر اثر انگشت در فریب روشن باشد، انگشت فریب را باز می‌کند، هرگز این برنامه را.';

  @override
  String get flowDecoyDigits => 'همان تعداد رقمِ PIN خود را به کار ببرید، چون هر کسی که نگاه می‌کند می‌تواند نقطه‌ها را بشمارد.';

  @override
  String get flowDecoyShade => 'اعلان‌هایی که از قبل در فهرست اعلان‌ها هستند، دیده شده‌اند. تا وقتی فریب باز است، اعلان تازه‌ای نشان داده نمی‌شود.';

  @override
  String get flowDecoyShadeDesk => 'اعلان‌هایی که از قبل روی صفحه هستند، دیده شده‌اند. تا وقتی فریب باز است، اعلان تازه‌ای نشان داده نمی‌شود.';

  @override
  String get flowDecoyChoose => 'یک PIN فریب انتخاب کنید';

  @override
  String get flowDecoyDone => 'PIN فریب تعیین شد';

  @override
  String get flowDecoyDoneLine => 'آن را در صفحه‌ی قفل وارد کنید تا Kryfo خالی باز شود. برای بیرون آمدن، به برنامه‌ی دیگری بروید و PIN خود را وارد کنید.';

  @override
  String get flowLaw => 'در برخی کشورها، خودداری از باز کردن قفل گوشی یا پنهان کردن داده‌ها از مأموران به‌خودی‌خود جرم است. قانون جایی را که به آن سفر می‌کنید بشناسید.';

  @override
  String get flowLawDesk => 'در برخی کشورها، خودداری از باز کردن قفل یک دستگاه یا پنهان کردن داده‌ها از مأموران به‌خودی‌خود جرم است. قانون جایی را که به آن سفر می‌کنید بشناسید.';

  @override
  String get howWipe => 'اگر PIN پاک‌سازی در صفحه‌ی قفل وارد شود، همه‌ی گفتگوها، هویت شما و هر فریبی را پاک می‌کند و سپس Kryfo را می‌بندد. حتی وقتی صفحه‌کلید پس از تلاش‌های نادرست متوقف شده، کار می‌کند.';

  @override
  String get howDecoy => 'PIN فریب یک Kryfo دوم و خالی با سه واژه‌ی خودش باز می‌کند. پیام‌ها به Kryfo واقعی شما در زیر آن بی‌صدا می‌رسند. برای بیرون آمدن از فریب، به برنامه‌ی دیگری بروید و PIN خود را وارد کنید.';

  @override
  String get flowNotSet => 'تعیین نشد. دوباره امتحان کنید.';

  @override
  String get pinsHiddenChats => 'گفت‌وگوهای پنهان';

  @override
  String get pinsHiddenLine => 'گفت‌وگوهای انتخاب‌شده تا وقتی PIN گفت‌وگوهای پنهان را وارد نکنید، دور از چشم می‌مانند: نه در فهرست، نه در جست‌وجو، بدون اعلان.';

  @override
  String get pinsSetUp => 'راه‌اندازی';

  @override
  String get pinsChangeHiddenPin => 'تغییر PIN گفت‌وگوهای پنهان';

  @override
  String get pinsHideMoreChats => 'پنهان کردن گفت‌وگوهای بیشتر';

  @override
  String get pinsRemoveHiddenChats => 'خاموش کردن گفت‌وگوهای پنهان';

  @override
  String get pinsRemoveHiddenTitle => 'گفت‌وگوهای پنهان خاموش شود؟';

  @override
  String get pinsRemoveHiddenLine => 'به فهرست گفت‌وگوهای شما برمی‌گردند و PIN گفت‌وگوهای پنهان دیگر چیزی را باز نمی‌کند.';

  @override
  String get pinsTurnOffHiddenFirst => 'گفت‌وگوهای پنهان به قفل برنامه نیاز دارند. اول آن‌ها را خاموش کنید تا به فهرست گفت‌وگوهای شما برگردند.';

  @override
  String get flowVaultTitle => 'گفت‌وگوهای پنهان';

  @override
  String get flowVault1 => 'گفت‌وگوها و گروه‌هایی را که می‌خواهید پنهان شوند انتخاب کنید. PIN شما Kryfo را بدون آن‌ها باز می‌کند. PIN گفت‌وگوهای پنهان همه‌چیز را باز می‌کند، گفت‌وگوهای پنهان را هم.';

  @override
  String get flowVault2 => 'تا وقتی دور از چشم‌اند، هیچ اعلان یا شمارنده‌ای نشان نمی‌دهند. پیام‌هایشان همچنان می‌رسند و مهروموم‌شده منتظر PIN گفت‌وگوهای پنهان می‌مانند.';

  @override
  String get flowVaultFinger => 'اثر انگشت شما Kryfo را بدون گفت‌وگوهای پنهان باز می‌کند.';

  @override
  String get flowVaultDigits => 'PIN خود را هم شش رقمی یا بیشتر کنید، چون هر کسی که نگاه می‌کند می‌تواند نقطه‌ها را بشمارد.';

  @override
  String get flowVaultReplace => 'قبلاً راه‌اندازی کرده‌اید؟ Kryfo را با PIN گفت‌وگوهای پنهان باز کنید و در منوی هر گفت‌وگو «پنهان کردن گفت‌وگو» را بزنید. این کار جای هر گفت‌وگوی پنهانی را که این گوشی از قبل دارد می‌گیرد.';

  @override
  String get flowVaultReplaceDesk => 'قبلاً راه‌اندازی کرده‌اید؟ Kryfo را با PIN گفت‌وگوهای پنهان باز کنید و در منوی هر گفت‌وگو «پنهان کردن گفت‌وگو» را بزنید. این کار جای هر گفت‌وگوی پنهانی را که این رایانه از قبل دارد می‌گیرد.';

  @override
  String get flowVaultChoose => 'یک PIN گفت‌وگوهای پنهان انتخاب کنید';

  @override
  String get flowVaultChooseLine => 'شش رقم یا بیشتر.';

  @override
  String get flowEnterHiddenPinLine => 'همان که گفت‌وگوهای پنهان شما را باز می‌کند.';

  @override
  String get flowVaultForgetTitle => 'این PIN را به خاطر بسپارید';

  @override
  String get flowVaultForget => 'اگر این PIN را فراموش کنید، گفت‌وگوهای پنهان شما برای همیشه از دست می‌روند. هیچ‌کس نمی‌تواند آن‌ها را برگرداند.';

  @override
  String get flowVaultForgetOk => 'متوجه شدم';

  @override
  String get flowVaultPickTitle => 'گفت‌وگوهایی را برای پنهان کردن انتخاب کنید';

  @override
  String get flowVaultPickLine => 'همین حالا از فهرست گفت‌وگوهای شما بیرون می‌روند. PIN گفت‌وگوهای پنهان آن‌ها را دوباره نشان می‌دهد.';

  @override
  String flowVaultPickButton(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'پنهان کردن ⁨$countString⁩ گفت‌وگو',
      one: 'پنهان کردن ⁨$countString⁩ گفت‌وگو',
      zero: 'فعلاً چیزی پنهان نشود',
    );
    return '$_temp0';
  }

  @override
  String get flowVaultPickEmpty => 'هنوز گفت‌وگویی برای پنهان کردن نیست.';

  @override
  String get flowVaultBackupTitle => 'نسخه‌ی پشتیبان همین حالا گرفته شود؟';

  @override
  String get flowBackupFirst => 'اول نسخه‌ی پشتیبان گرفته شود؟';

  @override
  String get flowVaultBackupLine => 'نسخه‌ی پشتیبانی که حالا گرفته شود، گفت‌وگوهای پنهان شما را هم با عبارت عبور خودش در بر دارد. اگر PIN گفت‌وگوهای پنهان را فراموش کنید، تنها راه بازگشت به آن‌هاست.';

  @override
  String get flowVaultBackupNow => 'گرفتن نسخه‌ی پشتیبان';

  @override
  String get flowVaultNotNow => 'فعلاً نه';

  @override
  String get flowVaultDone => 'گفت‌وگوهای پنهان راه‌اندازی شد';

  @override
  String get flowVaultDoneLine => 'برای دیدنشان، PIN گفت‌وگوهای پنهان را در صفحه‌ی قفل وارد کنید. با رفتن به برنامه‌ای دیگر، دوباره دور از چشم می‌شوند. برای پنهان کردن گفت‌وگوی دیگری در آینده، Kryfo را با همان PIN باز کنید و در منوی آن «پنهان کردن گفت‌وگو» را بزنید.';

  @override
  String get flowVaultChanged => 'PIN گفت‌وگوهای پنهان تغییر کرد';

  @override
  String get flowVaultChangedLine => 'گفت‌وگوهای پنهان شما حالا با PIN تازه باز می‌شوند. PIN قبلی دیگر چیزی را باز نمی‌کند.';

  @override
  String get howVault => 'PIN گفت‌وگوهای پنهان، Kryfo را همراه گفت‌وگوهای پنهان شما باز می‌کند؛ PIN شما و اثر انگشتتان بدون آن‌ها. برای پنهان کردن گفت‌وگوهای بیشتر، Kryfo را با آن باز کنید و «پنهان کردن گفت‌وگو» را بزنید. راه‌اندازی دوباره‌ی گفت‌وگوهای پنهان جای آن‌هایی را که این گوشی دارد می‌گیرد. اگر PIN گفت‌وگوهای پنهان را فراموش کنید، برای همیشه از دست می‌روند.';

  @override
  String get howVaultDesk => 'PIN گفت‌وگوهای پنهان، Kryfo را همراه گفت‌وگوهای پنهان شما باز می‌کند؛ PIN شما بدون آن‌ها. برای پنهان کردن گفت‌وگوهای بیشتر، Kryfo را با آن باز کنید و «پنهان کردن گفت‌وگو» را بزنید. راه‌اندازی دوباره‌ی گفت‌وگوهای پنهان جای آن‌هایی را که این رایانه دارد می‌گیرد. اگر PIN گفت‌وگوهای پنهان را فراموش کنید، برای همیشه از دست می‌روند.';

  @override
  String get chatHide => 'پنهان کردن گفت‌وگو';

  @override
  String get groupHide => 'پنهان کردن گروه';

  @override
  String get chatHidden => 'پنهان';

  @override
  String get chatHiddenToast => 'از فهرست گفت‌وگوهای شما پنهان شد';

  @override
  String get chatShowInList => 'نمایش در فهرست گفت‌وگوها';

  @override
  String get stickerOpen => 'استیکرها';

  @override
  String get stickerRecent => 'اخیر';

  @override
  String stickerA11y(String emoji) {
    return 'استیکر $emoji';
  }

  @override
  String get stickerRemoveRecent => 'حذف از اخیر';

  @override
  String get stickerCouldNotLoad => 'استیکرها بارگیری نشدند';

  @override
  String get stickerLabel => 'استیکر';

  @override
  String get timedMessageLabel => 'پیام زمان‌دار';

  @override
  String get stickerNewer => 'از نسخه‌ی جدیدتر Kryfo';

  @override
  String get devLinkMismatch => 'این پیوند خود را Marios معرفی می‌کند، اما کلیدش مطابقت ندارد. چیزی افزوده نشد.';

  @override
  String get devName => 'Marios';

  @override
  String get devRowTitle => 'Marios · سازنده‌ی Kryfo';

  @override
  String get devWelcome => 'سلام، من Marios هستم و Kryfo را می‌سازم. هر چه می‌خواهید بگویید: باگ، ایده، سؤال. همه را می‌خوانم.';

  @override
  String get devPinned => 'در Kryfo تعبیه‌شده';

  @override
  String get devAnonymous => 'ناشناس';

  @override
  String get devAboutLine => 'کلید Marios درون Kryfo تعبیه شده است. هر پیامی که از او می‌رسد با آن سنجیده می‌شود، پس هیچ‌کس دیگری نمی‌تواند به جای او بنویسد.';

  @override
  String get devKeyLabel => 'کلید او';

  @override
  String get devDeleteLine => 'همه‌ی پیام‌ها حذف می‌شوند و این گفت‌وگو دیگر برنمی‌گردد.';

  @override
  String get devDeleteLineAnon => 'همه‌ی پیام‌ها و نامی که برای این گفت‌وگو ساخته شد حذف می‌شوند و این گفت‌وگو دیگر برنمی‌گردد.';

  @override
  String get devDeleteLineBack => 'همه‌ی پیام‌ها حذف می‌شوند و این گفت‌وگو دیگر برنمی‌گردد. آنچه فرستاده‌اید از گوشی Marios هم پس گرفته می‌شود.';

  @override
  String get devDeleteLineAnonBack => 'همه‌ی پیام‌ها و نامی که برای این گفت‌وگو ساخته شد حذف می‌شوند و این گفت‌وگو دیگر برنمی‌گردد. آنچه فرستاده‌اید از گوشی Marios هم پس گرفته می‌شود.';

  @override
  String devDeleteNotTakenBack(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count پیام از گوشی Marios پس گرفته نشد',
      one: '$count پیام از گوشی Marios پس گرفته نشد',
    );
    return '$_temp0';
  }

  @override
  String get devDeleteFailed => 'گفت‌وگو حذف نشد. دوباره امتحان کنید.';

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
  String get settingsWriteToMarios => 'پیام به Marios';

  @override
  String get settingsWriteToMariosHint => 'باگ، ایده، سؤال';

  @override
  String get seenDevChat => 'گفت‌وگو با Marios';

  @override
  String get seenDevChatCell => 'اگر بنویسید';

  @override
  String get seenDevChatLine => 'تا وقتی ننویسید، هیچ. بعد آنچه می‌فرستید، و سه واژه‌ی شما، مگر اینکه ناشناس بنویسید.';

  @override
  String get devWriteAnonymously => 'ناشناس بنویسید';

  @override
  String get devUseMyWords => 'استفاده از سه واژه‌ی خودم';

  @override
  String get devWhoSeesWhat => 'این چطور کار می‌کند';

  @override
  String get devWhoWords => 'با سه واژه‌ی شما، این گفت‌وگویی مثل بقیه است: Marios می‌تواند پاسخ دهد و چهره و نشان هوادار شما پیش خودتان می‌ماند.';

  @override
  String get devWhoAnon => 'اگر ناشناس بنویسید، Kryfo نام و کلیدهای تازه‌ای فقط برای این گفت‌وگو می‌سازد. این‌ها روی همین گوشی می‌مانند و هرگز جای دیگری به کار نمی‌روند.';

  @override
  String get devWhoAnonDesk => 'اگر ناشناس بنویسید، Kryfo نام و کلیدهای تازه‌ای فقط برای این گفت‌وگو می‌سازد. این‌ها روی همین رایانه می‌مانند و هرگز جای دیگری به کار نمی‌روند.';

  @override
  String get devWhoNothingYet => 'تا وقتی نخستین پیامتان را نفرستید، هیچ چیزی از گوشی شما بیرون نمی‌رود.';

  @override
  String get devWhoNothingYetDesk => 'تا وقتی نخستین پیامتان را نفرستید، هیچ چیزی از رایانه‌ی شما بیرون نمی‌رود.';

  @override
  String get devWhoChoiceStays => 'انتخاب شما با این گفت‌وگو می‌ماند.';

  @override
  String get devUpdateToWrite => 'برای پیام دادن به Marios، Kryfo را به‌روز کنید.';

  @override
  String get devKeyCheckFailed => 'بررسی کلید Marios ممکن نشد. چیزی فرستاده نشد.';

  @override
  String get devLockLine => 'Marios این‌ها را می‌خواند. وقتی پاسخ داد، می‌توانید بیشتر بنویسید.';

  @override
  String get devNewKey => 'Marios کلید تازه‌ای دارد';

  @override
  String get devStartNewChat => 'شروع گفت‌وگوی تازه';

  @override
  String get devKeyRetired => 'این کلید کنار گذاشته شده است. دیگر این‌جا چیزی فرستاده یا دریافت نمی‌شود.';

  @override
  String get devNamelessLine => 'نامی که برای این گفت‌وگو ساخته شد روی همان گوشی‌ای می‌ماند که در آن ساخته شده، پس این‌جا این گفت‌وگو فقط خواندنی است.';

  @override
  String get devNamelessLineDesk => 'نامی که برای این گفت‌وگو ساخته شد روی همان دستگاهی می‌ماند که در آن ساخته شده، پس این‌جا این گفت‌وگو فقط خواندنی است.';

  @override
  String get devStartNewLine => 'همه‌ی پیام‌های این‌جا حذف می‌شوند و گفت‌وگوی تازه‌ای باز می‌شود.';

  @override
  String get devVoiceDisguised => 'صدای شما در این گفت‌وگو تغییر داده می‌شود';

  @override
  String get devChatOptions => 'گزینه‌های گفت‌وگو';

  @override
  String get requestsSomeoneNew => 'فردی تازه';

  @override
  String get nameTakenTitle => 'کس دیگری از این واژه‌ها استفاده می‌کند';

  @override
  String get nameTakenLine => 'کسی اینجا این واژه‌ها را از یک درخواست، یک معرفی یا یک گروه گرفته، با کلیدی دیگر، و کسی آن‌ها را بررسی نکرده است. واژه‌ها را می‌شود کپی کرد. اگر این پیوند از کسی آمده که می‌شناسید، از آن استفاده کنید و بعد شماره‌ی امنیتی را با او مقایسه کنید.';

  @override
  String get nameTakenChatLine => 'گفت‌وگوی شما با این واژه‌ها از یک درخواست، یک معرفی یا یک گروه آمده، با کلیدی دیگر، و کسی آن را بررسی نکرده است. واژه‌ها را می‌شود کپی کرد. اگر این پیوند از کسی آمده که می‌شناسید، از آن استفاده کنید: آن گفت‌وگو پاک می‌شود و شماره‌ی امنیتی را در گفت‌وگوی تازه مقایسه می‌کنید. مطمئن نیستید پیوند از کجا آمده؟ همان قبلی را نگه دارید.';

  @override
  String get nameTakenDeletedLine => 'گفت‌وگویی با این واژه‌ها را پاک کرده‌اید که با کلید دیگری بود. اگر این پیوند از کسی آمده که می‌شناسید، از آن استفاده کنید و بعد شماره‌ی امنیتی را با او مقایسه کنید.';

  @override
  String get nameTakenTombLine => 'کسی را با این واژه‌ها از این گوشی حذف کردید، چون آن کسی نبود که ادعا می‌کرد. اگر این پیوند از کسی آمده که می‌شناسید، از آن استفاده کنید و بعد شماره‌ی امنیتی را با او مقایسه کنید.';

  @override
  String get nameTakenTombLineDesk => 'کسی را با این واژه‌ها از این رایانه حذف کردید، چون آن کسی نبود که ادعا می‌کرد. اگر این پیوند از کسی آمده که می‌شناسید، از آن استفاده کنید و بعد شماره‌ی امنیتی را با او مقایسه کنید.';

  @override
  String get nameTakenUse => 'استفاده از این پیوند';

  @override
  String get nameTakenKeep => 'همان قبلی بماند';

  @override
  String get appYourOwnInvite => 'این دعوت خودتان است. برای ارتباط، آن را با کس دیگری هم‌رسانی کنید.';

  @override
  String appLinkNeedsUpdate(Object id) {
    return '⁨$id⁩ باید Kryfo را به‌روز کند تا بتوانید همدیگر را اضافه کنید.';
  }

  @override
  String appLinkWordsTaken(Object id) {
    return 'کسی از قبل با نام ⁨$id⁩ اینجاست، با کلیدی دیگر. شماره‌ی امنیتی را با او مقایسه کنید تا بدانید چه کسی کیست. چیزی افزوده نشد.';
  }

  @override
  String appLinkWordsVerified(Object id) {
    return 'شما ⁨$id⁩ را با کلیدی دیگر تأیید کرده‌اید. چیزی افزوده نشد.';
  }

  @override
  String appTheyAreBlocked(Object id) {
    return '⁨$id⁩ را مسدود کرده‌اید. برای افزودن دوباره، از «مسدودشده‌ها» در تنظیمات رفع مسدودیت کنید.';
  }

  @override
  String get notThemNumbersDiffer => 'شماره‌ها فرق دارند';

  @override
  String get notThemLine => 'اگر شماره‌ها واقعاً فرق دارند، شاید کس دیگری از نام او استفاده می‌کند یا میان شما نشسته است.';

  @override
  String get notThemButton => 'این او نیست';

  @override
  String get notThemSheetTitle => 'این مخاطب حذف و کلیدش مسدود شود؟';

  @override
  String get notThemSheetLine => 'گفت‌وگو، پیام‌ها و فایل‌هایش از این گوشی حذف می‌شوند. فقط پیوند یا کدی که خودتان بیفزایید سه واژه‌ی او را دوباره می‌گیرد. شماره‌ی امنیتی را با هر کسی که می‌افزایید مقایسه کنید.';

  @override
  String get notThemSheetLineDesk => 'گفت‌وگو، پیام‌ها و فایل‌هایش از این رایانه حذف می‌شوند. فقط پیوند یا کدی که خودتان بیفزایید سه واژه‌ی او را دوباره می‌گیرد. شماره‌ی امنیتی را با هر کسی که می‌افزایید مقایسه کنید.';

  @override
  String get notThemRemove => 'حذف و مسدود کردن';

  @override
  String get notThemDone => 'حذف شد و کلیدش مسدود است';

  @override
  String get groupAdminGoneLine => 'مدیر آن از این گوشی حذف شد. تغییرات گروه دیگر به شما نمی‌رسد.';

  @override
  String get groupAdminGoneLineDesk => 'مدیر آن از این رایانه حذف شد. تغییرات گروه دیگر به شما نمی‌رسد.';

  @override
  String get blockedKey => 'کلید مسدودشده';

  @override
  String get appKeyBlocked => 'این کلید را مسدود کرده‌اید. برای افزودنش، از «مسدودشده‌ها» در تنظیمات رفع مسدودیت کنید.';

  @override
  String get devLinkGone => 'گفتگو با Marios را حذف کرده‌اید. برای شروع گفتگوی تازه، در تنظیمات روی «پیام به Marios» بزنید.';

  @override
  String lockTooManyTriesFor(Object left) {
    return 'تلاش بیش از حد · ⁨$left⁩';
  }

  @override
  String get gifBadge => 'GIF';

  @override
  String get gifPlay => 'پخش گیف';

  @override
  String get gifSentInside => 'داخل پیام شما فرستاده شد';

  @override
  String get gifOptInTitle => 'جست‌وجوی خصوصی گیف';

  @override
  String get gifOptInLead => 'جست‌وجوی گیف به اینترنت نیاز دارد، برای همین تا وقتی نخواهید خاموش می‌ماند.';

  @override
  String get gifOptInOverTor => 'جست‌وجو از راه Tor';

  @override
  String get gifOptInThroughKryfo => 'جست‌وجو از راه Kryfo';

  @override
  String get gifOptInAsksForYou => 'سرور Kryfo به جای شما از سرویس گیف می‌پرسد. سرویس هرگز شما را نمی‌بیند و سرور هیچ سابقه‌ای از جست‌وجوهای شما نگه نمی‌دارد.';

  @override
  String get gifOptInAsksForYouFast => 'سرور Kryfo به جای شما از سرویس گیف می‌پرسد، پس سرویس هرگز شما را نمی‌بیند. روی حالت سریع، سرور ما هنگام جست‌وجو آدرس IP شما را می‌بیند و هیچ سابقه‌ای از آن یا از جست‌وجوهای شما نگه نمی‌دارد.';

  @override
  String get gifOptInLikeAPhoto => 'گیف مثل یک عکس، رمزگذاری‌شده می‌رود. گوشی دوستتان چیزی دانلود نمی‌کند.';

  @override
  String get gifOptInOffWhenever => 'هر وقت خواستید خاموشش کنید';

  @override
  String get gifOptInWhereToTurnOff => 'تنظیمات، حریم خصوصی، جست‌وجوی گیف. گیف‌های روی گوشی شما بدون آن هم همیشه کار می‌کنند.';

  @override
  String get gifOptInWhereToTurnOffDesk => 'تنظیمات، حریم خصوصی، جست‌وجوی گیف. گیف‌های روی رایانه‌ی شما بدون آن هم همیشه کار می‌کنند.';

  @override
  String get gifTurnOn => 'روشن کردن جست‌وجوی گیف';

  @override
  String get gifNotNow => 'حالا نه';

  @override
  String gifAskOverTor(String brand) {
    return 'جست‌وجوی گیف از راه Tor و از طریق سرور Kryfo انجام می‌شود. ⁨$brand⁩ هرگز شما را نمی‌بیند. روشنش کنیم؟';
  }

  @override
  String gifAskThroughKryfo(String brand) {
    return 'جست‌وجوی گیف مستقیم به سرور Kryfo می‌رود که روی حالت سریع آدرس IP شما را می‌بیند. ⁨$brand⁩ هرگز شما را نمی‌بیند. روشنش کنیم؟';
  }

  @override
  String get gifAskTurnOn => 'روشن کردن';

  @override
  String get gifSearchOff => 'جست‌وجوی گیف خاموش است';

  @override
  String get gifSavedOnPhone => 'گیف‌های ذخیره‌شده روی گوشی شما در *روی این گوشی* هستند.';

  @override
  String get gifSavedOnPhoneDesk => 'گیف‌های ذخیره‌شده روی رایانه‌ی شما در *روی این رایانه* هستند.';

  @override
  String get gifTab => 'گیف‌ها';

  @override
  String get gifPhoneTab => 'روی این گوشی';

  @override
  String get gifPhoneTabDesk => 'روی این رایانه';

  @override
  String get gifSearchHint => 'جست‌وجوی گیف';

  @override
  String get gifClear => 'پاک کردن جست‌وجو';

  @override
  String get gifServiceNeverSeesYou => 'سرویس گیف هرگز شما را نمی‌بیند';

  @override
  String get gifTrending => 'پرطرفدار';

  @override
  String get gifOffline => 'Tor هنوز در حال اتصال است. گیف‌ها به محض آماده شدن آن می‌آیند.';

  @override
  String get gifBusy => 'الان جست‌وجوها زیاد است. کمی بعد دوباره امتحان کنید.';

  @override
  String get gifUnreachable => 'سرویس گیف Kryfo پاسخ نداد.';

  @override
  String get gifNothingFound => 'گیفی پیدا نشد. کلمه‌های دیگری امتحان کنید.';

  @override
  String get gifCouldNotLoadMore => 'بیشتر بارگیری نشد';

  @override
  String get gifLoading => 'در حال بارگیری گیف‌ها';

  @override
  String get gifCouldNotGet => 'این گیف دریافت نشد. دوباره امتحان کنید.';

  @override
  String gifPoweredBy(String brand) {
    return 'Powered by $brand';
  }

  @override
  String gifNeverSeesYou(String brand) {
    return 'از راه Kryfo جست‌وجو شد، ⁨$brand⁩ هرگز شما را نمی‌بیند.';
  }

  @override
  String gifTileA11y(String number) {
    return 'گیف ⁨$number⁩';
  }

  @override
  String get gifPhoneLine => 'گیف‌های ذخیره‌شده روی این گوشی. چیزی آنلاین نمی‌شود.';

  @override
  String get gifPhoneLineDesk => 'گیف‌های ذخیره‌شده روی این رایانه. چیزی آنلاین نمی‌شود.';

  @override
  String get gifPhoneChoose => 'انتخاب گیف';

  @override
  String get settingsGifSearch => 'جست‌وجوی گیف';

  @override
  String get settingsGifSearchHint => 'تا وقتی روشنش نکنید خاموش است. سرور Kryfo برای شما جست‌وجو می‌کند، پس سرویس گیف هرگز شما را نمی‌بیند.';

  @override
  String get shareChooseChat => 'انتخاب گفت‌وگو';

  @override
  String get shareNoChats => 'هنوز گفت‌وگویی نیست';

  @override
  String get shareNoOne => 'کسی برای هم‌رسانی نیست';

  @override
  String get shareCheckPhoto => 'بررسی این عکس';

  @override
  String get shareCheckVideo => 'بررسی این ویدیو';

  @override
  String get shareSendCleanLine => 'جزئیات پنهانش اول پاک می‌شود';

  @override
  String get shareCheckLine => 'ببینید چه چیزی در آن هست، همین‌جا روی این گوشی';

  @override
  String shareFileOverLimit(String max) {
    return 'فایل‌ها می‌توانند تا $max باشند. این یکی بزرگ‌تر است.';
  }

  @override
  String get shareSendFile => 'این فایل فرستاده شود؟';

  @override
  String shareSendFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'این $count فایل فرستاده شوند؟',
    );
    return '$_temp0';
  }

  @override
  String sharePhotoTooBig(String size, String max) {
    return 'این عکس $size است. Kryfo عکس‌ها را تا $max آماده می‌کند.';
  }

  @override
  String sharePhotoOverLimit(String size, String max) {
    return 'این عکس کوچک‌شده هم هنوز $size است. فایل‌های این گفتگو می‌توانند تا $max باشند.';
  }

  @override
  String get valveStillConnecting => 'هنوز در حال اتصال… پیام‌های شما به محض برگشتن اتصال فرستاده می‌شوند.';

  @override
  String get valveCouldNotReconnect => 'Kryfo نتوانست دوباره وصل شود. راه‌اندازی دوباره این را درست می‌کند و پیام‌هایتان می‌مانند.';

  @override
  String get valveRestartKryfo => 'راه‌اندازی دوبارهٔ Kryfo';

  @override
  String get updateAvailable => 'به‌روزرسانی موجود است';

  @override
  String updateReady(String version) {
    return 'Kryfo $version آماده‌ی دانلود است';
  }

  @override
  String get settingsCheckForUpdates => 'بررسی به‌روزرسانی';

  @override
  String get settingsCheckForUpdatesHint => 'روزی یک بار از راه Tor. فقط تازه‌ترین نسخه را از kryfo.app می‌پرسد و چیزی درباره‌ی شما نمی‌فرستد.';

  @override
  String get settingsCheckNow => 'الان بررسی کن';

  @override
  String get settingsCheckNowBusy => 'در حال بررسی…';

  @override
  String get updateOpenPage => 'باز کردن صفحه‌ی دانلود';

  @override
  String get updateNewest => 'تازه‌ترین Kryfo را دارید';

  @override
  String get updateCouldNotCheck => 'بررسی نشد. بعداً دوباره امتحان کنید.';

  @override
  String get voiceDisguiseHere => 'تغییر صدای من در اینجا';

  @override
  String get chatBlockScreenshots => 'جلوگیری از اسکرین‌شات';

  @override
  String get chatShotsWhenTheyUpdate => 'وقتی آخرین نسخهٔ Kryfo را روی گوشی به کار ببرد در دسترس است';

  @override
  String get chatShotsWhenTheyUpdateDesk => 'در Kryfo برای اندروید در دسترس است';

  @override
  String get chatShotsBothPhones => 'Kryfo اسکرین‌شات و ضبط صفحه‌ی این گفت‌وگو را در هر دو گوشی مسدود می‌کند، و کپی، بازارسال یا ذخیره‌ی پیام‌های یکدیگر را هم.';

  @override
  String get chatShotsBlocksBoth => 'جلوی اسکرین‌شات و ضبط صفحه را در هر دو گوشی می‌گیرد، و کپی، بازارسال یا ذخیره‌ی پیام‌های یکدیگر را هم.';

  @override
  String get chatShotsBlockedHere => 'Kryfo در این گفت‌وگو جلوی اسکرین‌شات را می‌گیرد';

  @override
  String get chatShotsMenuNote => 'کپی، بازارسال و ذخیره‌ی پیام‌های او در این گفت‌وگو خاموش است';

  @override
  String get chatShotsKeptOpen => 'باز کردن فایل‌های او در برنامه‌های دیگر در این گفت‌وگو خاموش است';

  @override
  String searchKeptMatches(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '⁨$countString⁩ نتیجه · برای دیدن، گفت‌وگو را باز کنید',
      one: '⁨$countString⁩ نتیجه · برای دیدن، گفت‌وگو را باز کنید',
    );
    return '$_temp0';
  }

  @override
  String get savedKeptInChat => 'ذخیره‌شده از گفت‌وگویی که جلوی اسکرین‌شات را می‌گیرد · برای دیدن، گفت‌وگو را باز کنید';

  @override
  String get roomShotsMenuNote => 'کپی، بازارسال و ذخیره‌ی پیام‌های دیگران در این اتاق خاموش است';

  @override
  String get roomShotsKeptOpen => 'باز کردن فایل‌های دیگران در برنامه‌های دیگر در این اتاق خاموش است';

  @override
  String get chatShotsYouTurnedOn => 'شما جلوگیری از اسکرین‌شات را روشن کردید. کپی، بازارسال و ذخیره‌ی پیام‌های یکدیگر هم خاموش است.';

  @override
  String get chatShotsYouTurnedOff => 'شما جلوگیری از اسکرین‌شات را خاموش کردید';

  @override
  String get chatNowPostQuantum => 'پیام‌های این گفت‌وگو اکنون با رمزگذاری پساکوانتومی محافظت می‌شوند';

  @override
  String chatShotsTheyTurnedOn(String name) {
    return '⁨$name⁩ جلوگیری از اسکرین‌شات را روشن کرد. کپی، بازارسال و ذخیره‌ی پیام‌های یکدیگر هم خاموش است.';
  }

  @override
  String chatShotsTheyTurnedOff(String name) {
    return '⁨$name⁩ جلوگیری از اسکرین‌شات را خاموش کرد';
  }

  @override
  String get roomShotsBlocked => 'Kryfo اسکرین‌شات و ضبط صفحه‌ی این اتاق را در همه‌ی گوشی‌های آن مسدود می‌کند، و کپی، بازارسال یا ذخیره‌ی پیام‌های دیگران را هم.';

  @override
  String get roomShotsBlockedDesk => 'کپی، بازارسال و ذخیره‌ی پیام‌های یکدیگر در این اتاق خاموش است. Kryfo برای اندروید جلوی اسکرین‌شات و ضبط صفحه را هم می‌گیرد.';

  @override
  String get roomShotsAlwaysOn => 'در اتاق همیشه روشن است، روی همه‌ی گوشی‌های آن';

  @override
  String get roomShotsAlwaysOnDesk => 'در اتاق همیشه روشن است، در Kryfo برای اندروید';

  @override
  String get homeShotsPerChat => 'جلوگیری از اسکرین‌شات حالا برای هر گفت‌وگو جداست.';

  @override
  String get homeShotsTurnOnForAll => 'برای همه‌ی گفت‌وگوهایتان روشن شود؟';

  @override
  String get homeShotsTurnOn => 'روشن برای همه';

  @override
  String get homeShotsLeaveOff => 'خاموش بماند';

  @override
  String get homeShotsTheySeeIt => 'Kryfo روی گوشی طرف مقابل هم جلوی آن را می‌گیرد و کپی، بازارسال و ذخیره‌ی پیام‌های یکدیگر خاموش می‌شود. او می‌بیند که شما آن را روشن کرده‌اید.';

  @override
  String homeShotsTurnedOn(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kryfo حالا در ⁨$countString⁩ گفت‌وگو جلوی اسکرین‌شات را می‌گیرد',
      one: 'Kryfo حالا در ⁨$countString⁩ گفت‌وگو جلوی اسکرین‌شات را می‌گیرد',
    );
    return '$_temp0';
  }

  @override
  String get voiceDisguisedHere => 'صدای شما در این گفت‌وگو تغییر داده می‌شود';

  @override
  String get voiceSlideUpToLock => 'برای قفل کردن به بالا بکشید';

  @override
  String get voiceStopRecording => 'توقف ضبط';

  @override
  String get voiceDeleteNote => 'حذف پیام صوتی';

  @override
  String get voiceDisguised => 'تغییریافته';

  @override
  String get voiceYourVoice => 'صدای شما';

  @override
  String get voiceDisguiseThisNote => 'تغییر صدای این پیام';

  @override
  String get voiceNotDisguised => 'صدای این پیام تغییر داده نشد، پس ارسال نشد';

  @override
  String get voiceNoRoom => 'فضای خالی کافی روی این گوشی نیست. کمی فضا آزاد کنید و دوباره امتحان کنید.';

  @override
  String get voiceNoRoomDesk => 'فضای خالی کافی روی این رایانه نیست. کمی فضا آزاد کنید و دوباره امتحان کنید.';

  @override
  String get voiceNoRoomNotSent => 'فضای کافی برای تغییر صدای این پیام نبود، پس ارسال نشد';

  @override
  String get voiceDisguising => 'در حال تغییر صدا';

  @override
  String get voiceLockedNotSent => 'پیش از ارسال پیام صوتی شما Kryfo قفل شد، پس ارسال نشد';

  @override
  String get voiceNotSent => 'پیام صوتی شما ارسال نشد';

  @override
  String get settingsDisguiseByDefault => 'تغییر صدای من به‌طور پیش‌فرض';

  @override
  String get settingsDisguiseByDefaultHint => 'هر گفت‌وگو می‌تواند آن را از منوی خودش تغییر دهد';

  @override
  String get fileInstallerLine => 'این فایلِ نصبِ یک برنامه است. برنامه‌ها را فقط از کسانی نصب کنید که به آن‌ها اعتماد دارید.';

  @override
  String get fileAppInstaller => 'فایل نصب برنامه';

  @override
  String get fileSaveToDevice => 'ذخیره در دستگاه';

  @override
  String get fileOpenHint => 'در برنامه‌ی دیگری باز می‌شود';

  @override
  String get fileSaved => 'ذخیره شد';

  @override
  String fileSavedIn(String place) {
    return 'در ⁨$place⁩ ذخیره شد';
  }

  @override
  String get fileSavedUnchecked => 'ذخیره شد، ولی Kryfo نتوانست نسخه را بررسی کند';

  @override
  String get fileNotSaved => 'فایل ذخیره نشد';

  @override
  String get fileNotSavedNoSpace => 'ذخیره نشد: آنجا فضای کافی نیست';

  @override
  String fileTooBig(String size, String max) {
    return 'حجم این فایل ⁨$size⁩ است. فایل‌ها حداکثر می‌توانند ⁨$max⁩ باشند.';
  }

  @override
  String get fileGoesAsItIs => 'این فایل همان‌طور که هست فرستاده می‌شود. Kryfo عکس‌ها، ویدیوها، فایل‌های PDF، Office و OpenDocument و صدا را تمیز می‌کند.';

  @override
  String get fileSomeGoAsTheyAre => 'عکس‌ها، ویدیوها، سندها و صداها پاک‌سازی می‌شوند. فایل‌های دیگر همان‌طور که هستند فرستاده می‌شوند.';

  @override
  String get voiceStoppedAtLimit => 'پیام‌های صوتی در ۳۰ دقیقه متوقف می‌شوند. گوش کنید و بعد بفرستید.';

  @override
  String get gettingMessagesHelperBody => 'سرورش آدرس IP شما و زمان رسیدن پیام‌ها را می‌بیند.\nهرگز محتوایشان را نه. فوری و سبک.';

  @override
  String get gettingMessagesHelperUseOnion => 'رفتن به خصوصی';

  @override
  String get gettingMessagesHelperSetUp => 'راه‌اندازی';

  @override
  String get gettingMessagesHelperNote => 'بیداری‌های جعلی هم قاطی می‌شوند و این کار را برای سرور برنامه‌ی کمکی سخت‌تر می‌کند که بفهمد پیام‌های واقعی کِی می‌رسند. سرور کمکی شخصی‌تان نشانی‌اش را به رله‌ی ما می‌گوید. گفتگوهای پنهان، اتاق‌های بعد از چند تای اول، و گاهی یک مخاطب معمولی، حدوداً یک ماه از هر پنج ماه، منتظر سرکشی‌ای می‌مانند که Kryfo همچنان هر ۱۵ دقیقه انجام می‌دهد.';

  @override
  String get gettingMessagesHelperOnionOnly => 'به خصوصی نیاز دارد';

  @override
  String get gettingMessagesHelperChecking => 'در حال بررسی…';

  @override
  String get gettingMessagesHelperRelayNotYet => 'رله‌ی ما هنوز این را ارائه نمی‌دهد';

  @override
  String get helperSheetNeedTitle => 'به یک برنامه‌ی کمکی نیاز دارید';

  @override
  String get helperSheetNeedLine => 'برنامه‌ی کمکی یک اتصال سبک برای همه‌ی برنامه‌هایتان نگه می‌دارد و وقتی چیزی برسد Kryfo را بیدار می‌کند. هر برنامه‌ی UnifiedPush کار می‌کند، ntfy شروع خوبی است.';

  @override
  String get helperSheetGetNtfy => 'دریافت ntfy';

  @override
  String get helperSheetOtherApps => 'برنامه‌های کمکی دیگر';

  @override
  String get helperSheetPickTitle => 'یک برنامه‌ی کمکی انتخاب کنید';

  @override
  String get helperSheetPickLine => 'Kryfo فقط از آن می‌خواهد برنامه را بیدار کند. پیام‌هایتان هرگز از آن رد نمی‌شوند.';

  @override
  String helperSheetSetUp(Object name) {
    return '⁨$name⁩ آماده است';
  }

  @override
  String helperSheetNoAnswer(Object name) {
    return '⁨$name⁩ جواب نداد. دوباره امتحان کنید.';
  }

  @override
  String get homeHelperGoneTitle => 'برنامه‌ی کمکی شما دیگر نیست';

  @override
  String get homeHelperGoneLine => 'تا وقتی راه دیگری انتخاب کنید، Kryfo هر ۱۵ دقیقه سرکشی می‌کند.';

  @override
  String get homeHelperGoneChoose => 'انتخاب راه دیگر';

  @override
  String get homeHelperRelayTitle => 'رله دیگر Kryfo را بیدار نمی‌کند';

  @override
  String get gettingMessagesHelperRefused => 'رله‌ی ما فعلاً بعضی از ثبت‌های این گوشی را نمی‌پذیرد. آن گفتگوها با سرکشی هر ۱۵ دقیقه می‌رسند و Kryfo همچنان تلاش می‌کند. انتخاب یک برنامه‌ی کمکی یا سرور دیگر هم می‌تواند کمک کند.';

  @override
  String albumLabel(Object count) {
    return 'آلبوم · ⁨$count⁩ مورد';
  }

  @override
  String albumCounter(Object at, Object total) {
    return '⁨$at⁩ از ⁨$total⁩';
  }

  @override
  String albumMore(Object count) {
    return '⁨$count⁩ مورد دیگر';
  }

  @override
  String get albumOnItsWay => 'در راه';

  @override
  String get albumQuoted => 'آلبوم';

  @override
  String get albumUnsendTitle => 'این آلبوم پس گرفته شود؟';

  @override
  String get mediaSendAddMore => 'افزودن بیشتر';

  @override
  String get mediaSendRemove => 'حذف';

  @override
  String get mediaSendProtect => 'محافظت در برابر اسکرین‌شات';

  @override
  String get mediaSendProtectedOn => 'محافظت‌شده · اسکرین‌شات مسدود است';

  @override
  String mediaSendUpTo(Object count) {
    return 'حداکثر ⁨$count⁩ مورد در هر بار';
  }

  @override
  String get mediaSendVideo => 'ارسال ویدیو';

  @override
  String get requestSenderMediaLater => 'عکس‌ها و فایل‌ها بعد از این‌که شما را قبول کند باز می‌شوند، تا هر دو در امان باشید.';

  @override
  String get requestReceiverMediaLater => 'عکس‌ها و فایل‌ها بعد از این‌که او را قبول کنید باز می‌شوند، تا در امان بمانید.';

  @override
  String get groupEndedYou => 'شما این گروه را پایان دادید';

  @override
  String groupEndedBy(Object name) {
    return '⁨$name⁩ این گروه را پایان داد';
  }

  @override
  String get groupEndedBar => 'این گروه پایان یافته';

  @override
  String get groupInfoEndGroup => 'پایان دادن به گروه';

  @override
  String get groupInfoEndThisGroup => 'این گروه برای همه پایان یابد؟';

  @override
  String get groupInfoEndGroupLine => 'برای همه حذف می‌شود: پیام‌ها و رسانه‌هایش از گوشی هر عضوی که به‌روزرسانی کرده پاک می‌شود.';

  @override
  String get groupInfoEndGroupLineDesk => 'برای همه حذف می‌شود: پیام‌ها و رسانه‌هایش از دستگاه هر عضوی که به‌روزرسانی کرده پاک می‌شود.';

  @override
  String get groupInfoDeleteGroup => 'حذف گروه';

  @override
  String get groupInfoDeleteThisGroup => 'این گروه حذف شود؟';

  @override
  String get groupInfoDeleteGroupLine => 'گروهِ پایان‌یافته از فهرست گفت‌وگوهای شما حذف می‌شود.';

  @override
  String get groupEndedOldNotice => 'این گروه را پایان دادم، پس دیگر هیچ‌کس نمی‌تواند در آن پیام بفرستد. Kryfo را به‌روز کنید تا آن را پایان‌یافته ببینید.';

  @override
  String get groupInfoEndGroupDetail => 'Kryfo آن را از گوشی هر عضوی که به‌روزرسانی را دارد پاک می‌کند.';

  @override
  String get groupInfoEndGroupDetailDesk => 'Kryfo آن را از دستگاه هر عضوی که به‌روزرسانی را دارد پاک می‌کند.';

  @override
  String get translateAction => 'ترجمه';

  @override
  String get translateShowOriginal => 'نمایش متن اصلی';

  @override
  String translateBarTo(Object language) {
    return 'ترجمه به $language';
  }

  @override
  String get translateBarMore => 'گزینه‌های ترجمه';

  @override
  String translateBarNever(Object language) {
    return 'ترجمهٔ $language را دیگر پیشنهاد نده';
  }

  @override
  String get translateBarHide => 'پنهان کردن در این گفتگو';

  @override
  String get translateWorking => 'در حال ترجمه…';

  @override
  String get translateFailed => 'ترجمه نشد';

  @override
  String translateNotAvailable(String language) {
    return 'ترجمه برای $language هنوز در دسترس نیست';
  }

  @override
  String translateFrom(Object language) {
    return 'ترجمه از $language';
  }

  @override
  String get translateViaEnglish => 'ترجمه از طریق انگلیسی';

  @override
  String get translateLangZh => 'چینی';

  @override
  String translatePackTitle(Object language) {
    return 'ترجمه روی این گوشی: $language';
  }

  @override
  String translatePackTitleDesk(Object language) {
    return 'ترجمه روی این رایانه: $language';
  }

  @override
  String translatePackLine(Object language, Object size) {
    return 'پیام‌ها روی همین گوشی ترجمه می‌شوند و هرگز از آن بیرون نمی‌روند. برای این کار بستهٔ زبان $language لازم است، حدود $size، که یک بار از راه Tor دانلود می‌شود.';
  }

  @override
  String translatePackLineDesk(Object language, Object size) {
    return 'پیام‌ها روی همین رایانه ترجمه می‌شوند و هرگز از آن بیرون نمی‌روند. برای این کار بستهٔ زبان $language لازم است، حدود $size، که یک بار از راه Tor دانلود می‌شود.';
  }

  @override
  String translatePackLineFast(Object language, Object size) {
    return 'پیام‌ها روی همین گوشی ترجمه می‌شوند و هرگز از آن بیرون نمی‌روند. برای این کار بستهٔ زبان $language لازم است، حدود $size، که یک بار از سرور ما دانلود می‌شود.';
  }

  @override
  String translatePackLineFastDesk(Object language, Object size) {
    return 'پیام‌ها روی همین رایانه ترجمه می‌شوند و هرگز از آن بیرون نمی‌روند. برای این کار بستهٔ زبان $language لازم است، حدود $size، که یک بار از سرور ما دانلود می‌شود.';
  }

  @override
  String get translatePackNoLib => 'ترجمه روی این گوشی کار نمی‌کند.';

  @override
  String get translatePackNoLibDesk => 'ترجمه روی این رایانه کار نمی‌کند.';

  @override
  String translateDownload(Object size) {
    return 'دانلود · حدود $size';
  }

  @override
  String get translateDownloadAnyway => 'با این حال همین حالا دانلود شود';

  @override
  String get translateResume => 'ادامهٔ دانلود';

  @override
  String translateProgress(Object done, Object total) {
    return '$done از $total';
  }

  @override
  String get translateFinishing => 'در حال بررسی فایل‌ها…';

  @override
  String translateInstalled(Object size) {
    return 'روی این گوشی · $size';
  }

  @override
  String translateInstalledDesk(Object size) {
    return 'روی این رایانه · $size';
  }

  @override
  String get translateNeedsWifi => '«فقط با Wi-Fi» روشن است و این گوشی به Wi-Fi وصل نیست.';

  @override
  String get translateNeedsWifiDesk => '«فقط با Wi-Fi» روشن است و این رایانه به Wi-Fi وصل نیست.';

  @override
  String get translateFailNoTor => 'Tor هنوز وصل نشده است. پس از وصل شدن دوباره امتحان کنید.';

  @override
  String get translateFailNetwork => 'دانلود متوقف شد. دوباره امتحان کنید تا از همان جا ادامه پیدا کند.';

  @override
  String get translateFailBadFile => 'یکی از فایل‌ها با آنچه Kryfo انتظار دارد جور نبود و دور ریخته شد. دوباره امتحان کنید.';

  @override
  String get translateFailNoEngine => 'روی این گوشی نمی‌شود بستهٔ زبان دانلود کرد.';

  @override
  String get translateFailNoEngineDesk => 'روی این رایانه نمی‌شود بستهٔ زبان دانلود کرد.';

  @override
  String translatePaused(Object size) {
    return 'متوقف · تا اینجا $size';
  }

  @override
  String get translateSettingsTitle => 'ترجمه';

  @override
  String get translateSettingsRow => 'ترجمهٔ پیام‌ها';

  @override
  String get translateSettingsHint => 'روی این گوشی، هرگز روی سرور';

  @override
  String get translateSettingsHintDesk => 'روی این رایانه، هرگز روی سرور';

  @override
  String get translatePacksSection => 'بسته‌های زبان';

  @override
  String translateNotDownloaded(Object size) {
    return 'دانلود نشده · حدود $size';
  }

  @override
  String get translateDownloading => 'در حال دانلود از راه Tor';

  @override
  String get translateDownloadingFast => 'در حال دانلود...';

  @override
  String get translateLanguagesSection => 'زبان‌ها';

  @override
  String get translateMyLanguages => 'زبان‌هایی که می‌خوانم';

  @override
  String get translateMyLanguagesHint => 'برای پیام‌هایی به این زبان‌ها ترجمه پیشنهاد نمی‌شود.';

  @override
  String get translateInto => 'ترجمه به';

  @override
  String get translateAppLanguage => 'زبان برنامه';

  @override
  String get translateBehaviourSection => 'دانلودها و گفت‌وگوها';

  @override
  String get translateAutoDefault => 'ترجمهٔ خودکار گفت‌وگوها';

  @override
  String get translateAutoDefaultHint => 'برای گفت‌وگوهایی که خودتان تنظیم نکرده‌اید. هر گفت‌وگو می‌تواند آن را روشن یا خاموش کند.';

  @override
  String get translateWifiOnly => 'دانلود بسته‌ها فقط با Wi-Fi';

  @override
  String get translatePrivacyTitle => 'آنچه خصوصی می‌ماند';

  @override
  String get translatePrivacyNote => 'ترجمه روی همین گوشی انجام می‌شود. هیچ پیامی برای ترجمه به جایی فرستاده نمی‌شود. دانلود یک بسته به میزبان می‌گوید کدام بسته است. دانلود از راه Tor انجام می‌شود، پس میزبان نمی‌فهمد چه کسی آن را خواسته است.';

  @override
  String get translatePrivacyNoteDesk => 'ترجمه روی همین رایانه انجام می‌شود. هیچ پیامی برای ترجمه به جایی فرستاده نمی‌شود. دانلود یک بسته به میزبان می‌گوید کدام بسته است. دانلود از راه Tor انجام می‌شود، پس میزبان نمی‌فهمد چه کسی آن را خواسته است.';

  @override
  String get translatePrivacyNoteFast => 'ترجمه روی همین گوشی انجام می‌شود. هیچ پیامی برای ترجمه به جایی فرستاده نمی‌شود. دانلود یک بسته به میزبان می‌گوید کدام بسته است. در حالت سریع، مستقیم از سرور ما می‌آید. ما می‌بینیم کدام بسته است و هیچ سابقه‌ای نگه نمی‌داریم.';

  @override
  String get translatePrivacyNoteFastDesk => 'ترجمه روی همین رایانه انجام می‌شود. هیچ پیامی برای ترجمه به جایی فرستاده نمی‌شود. دانلود یک بسته به میزبان می‌گوید کدام بسته است. در حالت سریع، مستقیم از سرور ما می‌آید. ما می‌بینیم کدام بسته است و هیچ سابقه‌ای نگه نمی‌داریم.';

  @override
  String get translateAutoInChat => 'ترجمهٔ خودکار';

  @override
  String get translateAutoInChatHint => 'پیام‌هایی به زبان‌های دیگر ترجمه‌شده نمایش داده می‌شوند. متن اصلی با یک لمس در دسترس است.';

  @override
  String get translateAlwaysChat => 'همیشه این گفتگو را ترجمه کن';

  @override
  String translateNeverDone(Object language) {
    return 'پیام‌های $language همان‌طور که هستند می‌مانند';
  }

  @override
  String get translateUndo => 'واگرد';

  @override
  String get translateNeverSection => 'هرگز پیشنهاد نمی‌شود';

  @override
  String get translateOfferAllAgain => 'همه را دوباره پیشنهاد بده';

  @override
  String get translateOfferAgain => 'دوباره پیشنهاد بده';

  @override
  String get translateOnHint => 'زیر پیام‌هایی به زبان‌های دیگر پیشنهاد می‌شود';

  @override
  String get translatePrivacyKept => 'ترجمه‌ها رمزگذاری‌شده کنار گفتگوی خود روی همین گوشی می‌مانند و همراه آن پاک می‌شوند.';

  @override
  String get translatePrivacyKeptDesk => 'ترجمه‌ها رمزگذاری‌شده کنار گفتگوی خود روی همین رایانه می‌مانند و همراه آن پاک می‌شوند.';

  @override
  String get translateOffDeletes => 'خاموش کردن این، ترجمه‌های ذخیره‌شده را پاک می‌کند.';

  @override
  String get bridgesNoneUntilOnion => 'هیچ، تا Onion روشن شود';

  @override
  String get bridgesRelayThisNetworkSees => 'حالت سریع جایی که Tor مسدود است رد می‌شود، اما این شبکه می‌تواند ببیند به Kryfo وصل می‌شوید.';

  @override
  String get settingsLicences => 'مجوزها';

  @override
  String get settingsLicencesValue => 'Kryfo از چه ساخته شده';

  @override
  String get licencesKryfoLine => 'Kryfo نرم‌افزاری آزاد تحت پروانهٔ عمومی همگانی گنو، نسخهٔ ۳ یا بالاتر است. هر کسی می‌تواند کد آن را بخواند، تغییر دهد و به اشتراک بگذارد.';

  @override
  String get licencesSourceCode => 'کد منبع';

  @override
  String get licencesSignalTitle => 'پروتکل Signal';

  @override
  String licencesSignalLine(String version) {
    return 'Kryfo شامل libsignal ⁨$version⁩ ساخت Signal است، تحت پروانهٔ عمومی همگانی افرو گنو، نسخهٔ ۳. کد منبع آن در github.com/signalapp/libsignal و کنار هر نسخهٔ Kryfo هست.';
  }

  @override
  String get licencesAgplText => 'متن کامل GNU AGPL 3.0';

  @override
  String get licencesSignalSource => 'کد منبع libsignal';

  @override
  String get licencesParts => 'اجزای متن‌باز';

  @override
  String get licencesInSignal => 'در کتابخانهٔ Signal';

  @override
  String get licencesInApp => 'در برنامه';

  @override
  String licencesPartCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '⁨$countString⁩ جزء',
    );
    return '$_temp0';
  }

  @override
  String get licencesGplText => 'متن کامل GNU GPL 3.0';

  @override
  String get licencesInEngine => 'در موتور شبکه';

  @override
  String get licencesLoadFailed => 'بارگیری نشد';

  @override
  String get licencesInVoice => 'در تبدیل صدا به متن';

  @override
  String get licencesInTranslation => 'در ترجمهٔ پیام‌ها';

  @override
  String get settingsCopyLinkHint => 'کپی پیوند';

  @override
  String get motionNoRelayYet => 'هنوز رله‌ای نیست';

  @override
  String get motionTheRouteIsUp => 'مسیر برقرار است';

  @override
  String get motionMessagesGoOnceARelay => 'پیام‌ها به محض اینکه رله‌ای از این مسیر پاسخ دهد فرستاده می‌شوند.';

  @override
  String get motionOffline => 'آفلاین';

  @override
  String get motionNoNetwork => 'شبکه‌ای نیست';

  @override
  String get motionTorPicksUpAgain => 'بدون شبکه چیزی فرستاده نمی‌شود. Tor به محض برگشتن شبکه ادامه می‌دهد.';

  @override
  String deliveryModeStateLast(String state, Object last) {
    return '⁨$state⁩ · ⁨$last⁩';
  }

  @override
  String homeWaitingState(int count, String state) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '⁨$count⁩ در انتظار · ⁨$state⁩',
    );
    return '$_temp0';
  }

  @override
  String get settingsIconAndNotifications => 'نماد و اعلان‌ها';

  @override
  String iconSettingsValue(String icon) {
    return '$icon، اعلان‌های ساده';
  }

  @override
  String get iconSectionTitle => 'نماد برنامه';

  @override
  String get iconHint => 'صفحهٔ اصلی و فهرست برنامه‌هایتان به جای Kryfo این نماد و این نام را نشان می‌دهند.';

  @override
  String get iconHintKryfo => 'یک نماد و نام معمولی برای صفحهٔ اصلی و فهرست برنامه‌هایتان انتخاب کنید.';

  @override
  String get iconWhatChanges => 'این چه چیزی را تغییر می‌دهد';

  @override
  String iconConfirmTitle(String name) {
    return 'نماد به $name تغییر کند؟';
  }

  @override
  String iconConfirmLine(String name) {
    return 'Kryfo بسته می‌شود و دوباره باز می‌شود. اگر نماد از صفحهٔ اصلی رفت، $name را در برنامه‌هایتان پیدا کنید و دوباره سر جایش بگذارید.';
  }

  @override
  String get iconConfirmButton => 'تغییر نماد';

  @override
  String get iconNoPinLine => 'هر کس رویش بزند Kryfo را می‌بیند. برای برنامه PIN تعیین کنید تا به جای آن صفحه‌کلید PIN را ببیند.';

  @override
  String get iconSetPin => 'تعیین PIN';

  @override
  String iconChanged(String name) {
    return 'نماد به $name تغییر کرد';
  }

  @override
  String iconPreviewLabel(String name) {
    return 'صفحهٔ اصلی شما $name را نشان خواهد داد';
  }

  @override
  String iconButtonLabel(String name) {
    return '$name، نماد برنامه';
  }

  @override
  String get notifShowAll => 'نام و پیام';

  @override
  String get notifShowNew => 'فقط «پیام جدید»';

  @override
  String get notifShowPlain => 'ساده';

  @override
  String get notifPlainHint => 'بدون نام، بدون پیام، بدون رنگ‌های Kryfo. یک نماد خنثی و یک خط.';

  @override
  String get notifPlainLine => 'چیز تازه‌ای هست';

  @override
  String get notifPlainChannel => 'هشدارها';

  @override
  String get notifHeaderLimit => 'بالای هر اعلان همچنان Kryfo نوشته می‌شود. Android اجازه نمی‌دهد برنامه‌ای آن را تغییر دهد.';

  @override
  String get gettingMessagesWhatShows => 'اعلان‌ها چه نشان می‌دهند';

  @override
  String get iconSheetChangesTitle => 'چه چیزهایی تغییر می‌کند';

  @override
  String get iconSheetChanges => 'نماد و نام در صفحهٔ اصلی و فهرست برنامه‌هایتان، منوی هم‌رسانی و صفحهٔ برنامه‌های باز. با «ساده»، آنچه اعلان‌ها نشان می‌دهند هم.';

  @override
  String get iconSheetStaysTitle => 'چه چیزهایی Kryfo می‌ماند';

  @override
  String get iconSheetStays => 'خط بالای هر اعلان، صفحه‌های تنظیمات و باتری گوشی‌تان، فروشگاه برنامه‌ها، و خود Kryfo وقتی کسی بازش کند.';

  @override
  String get iconSheetGlance => 'از پس یک نگاه گذرا به صفحهٔ اصلی‌تان برمی‌آید. Kryfo را از کسی که تنظیمات گوشی‌تان را می‌گردد پنهان نمی‌کند.';

  @override
  String get iconSheetPrivateSpace => 'شاید گوشی‌تان راه خودش را برای پنهان کردن برنامه‌ها داشته باشد: فضای خصوصی، در تنظیماتش.';

  @override
  String get iconSheetSecureFolder => 'شاید گوشی‌تان راه خودش را برای پنهان کردن برنامه‌ها داشته باشد: پوشهٔ امن، در تنظیماتش.';

  @override
  String get iconSheetXiaomi => 'شاید گوشی‌تان راه خودش را برای پنهان کردن برنامه‌ها داشته باشد: برنامه‌های پنهان، در تنظیماتش.';

  @override
  String get androidIconNotes => 'یادداشت‌ها';

  @override
  String get androidIconWeather => 'آب‌وهوا';

  @override
  String get androidIconTasks => 'کارها';

  @override
  String get androidIconNews => 'اخبار';

  @override
  String get androidServiceTitlePlain => 'فعال';

  @override
  String get lockStateUnlockPlain => 'باز کردن قفل';

  @override
  String get iconSheetSaves => 'تا وقتی یک نماد ساده روشن است، عکس‌ها، ویدیوها و فایل‌های تازه با نام‌های معمولی در پوشه‌های همیشگی گوشی‌تان ذخیره می‌شوند. آنچه از قبل ذخیره شده سر جایش می‌ماند.';

  @override
  String get deliveryModeGooglePush => 'اعلان فوری گوگل';

  @override
  String get deliveryModeGoogle => 'گوگل';

  @override
  String get notificationsLead => 'پیام‌های تازه چطور به این گوشی می‌رسند، چه صدایی دارند و چه نشان می‌دهند. هر وقت خواستید می‌توانید عوضش کنید.';

  @override
  String get notificationsLeadDesk => 'پیام‌های تازه چطور به این رایانه می‌رسند، چه صدایی دارند و چه نشان می‌دهند. هر وقت خواستید می‌توانید عوضش کنید.';

  @override
  String get notificationsHowTheyReachYou => 'پیام‌ها چطور به شما می‌رسند';

  @override
  String get notificationsRecommended => 'پیشنهادی';

  @override
  String get notificationsGoogleBody => 'Google می‌بیند گوشی‌تان کِی بیدار می‌شود.\nهرگز نه اینکه چه کسی نوشته یا چه گفته شده.\nفوری و کم‌مصرف.';

  @override
  String get notificationsGoogleOnFast => 'در حالت سریع، سرورهای ما هنگام بیدار کردن گوشی‌تان IP شما را می‌بینند، اما هرگز آن را نگه نمی‌داریم.';

  @override
  String get notificationsGoogleStarting => 'در حال روشن شدن…';

  @override
  String get notificationsGoogleNoStart => 'اعلان فوری گوگل راه نیفتاد. اتصال را بررسی کنید و دوباره امتحان کنید.';

  @override
  String get notificationsGoogleNote => 'بیداری‌های جعلی هم قاطی می‌شوند و این کار را برای گوگل سخت‌تر می‌کند که بفهمد پیام‌های واقعی کِی می‌رسند. رله‌ی ما فقط نشانی‌هایی را نگه می‌دارد که نمی‌تواند به هم ربط دهد. سرویس اعلان فوری روی سرور دوم ما اجرا می‌شود. این دو سرور با هم می‌توانند آن‌ها را به هم ربط دهند، و با کمک گوگل به حساب گوگل شما هم. توقیف یکی از آن‌ها کافی نیست، اما هر دو را ما اداره می‌کنیم، پس ما می‌توانیم. اگر این برایتان مهم است، راه دیگری انتخاب کنید. گفتگوهای پنهان، اتاق‌های بعد از چند تای اول، و گاهی یک مخاطب معمولی، حدوداً یک ماه از هر پنج ماه، منتظر سرکشی‌ای می‌مانند که Kryfo همچنان هر ۱۵ دقیقه انجام می‌دهد.';

  @override
  String get notificationsGoogleRefused => 'رله‌ی ما فعلاً بعضی از ثبت‌های این گوشی را نمی‌پذیرد. آن گفتگوها با سرکشی هر ۱۵ دقیقه می‌رسند و Kryfo همچنان تلاش می‌کند.';

  @override
  String get notificationsSoundAndVibration => 'صدا و لرزش';

  @override
  String get notificationsSoundHint => 'در تنظیمات خود اندروید';

  @override
  String get notificationsEachShows => 'هر اعلان نشان می‌دهد';

  @override
  String get notificationsBatteryTips => 'نکته‌های باتری';

  @override
  String get notificationsBatteryAllowed => 'مجاز';

  @override
  String get notificationsBatteryNotYet => 'مجاز نیست';

  @override
  String get notificationsMakerSwitch => 'کلید سازنده‌ی گوشی‌تان';

  @override
  String get onboardingHowYourMessages => 'پیام‌هایتان چطور *سفر می‌کنند*.';

  @override
  String get onboardingRouteLead => 'هر وقت بخواهید می‌توانید آن را در تنظیمات تغییر دهید.';

  @override
  String get onboardingRoutePrivateCost => 'از طریق Tor. هر پیام چند ثانیه طول می‌کشد.';

  @override
  String get onboardingRoutePrivateGain => 'هیچ‌کس آدرس IP شما را نمی‌فهمد، حتی سرورهای ما.';

  @override
  String get onboardingRouteFastCost => 'تا وقتی وصل هستید، سرورهای ما آدرس IP شما را می‌بینند.\nشبکه‌ی شما می‌تواند ببیند که از Kryfo استفاده می‌کنید.';

  @override
  String get onboardingRouteFastGain => 'از Tor عبور نمی‌کند: سریع‌تر و کم‌مصرف‌تر برای باتری.';

  @override
  String get onboardingRouteBlockedLead => 'Kryfo روی Tor می‌ماند، در صورت نیاز از راه یک پل.\nاگر لازمش داشتید، حالت سریع در تنظیمات است.';

  @override
  String get onboardingRouteBlockedGain => 'خودش راهی برای دور زدن مسدودسازی پیدا می‌کند.';

  @override
  String get onboardingDeliveryHeadline => 'پیام‌ها کِی *می‌رسند*.';

  @override
  String get onboardingDeliveryLead => 'هر وقت بخواهید می‌توانید این را در «اعلان‌ها» عوض کنید.';

  @override
  String get homeGoogleTitle => 'اعلان فوری گوگل آمد';

  @override
  String get homeGoogleLine => 'فوری و کم‌مصرف. گوگل می‌تواند ببیند گوشی‌تان کِی بیدار می‌شود، هرگز نه اینکه چه کسی نوشته یا چه گفته شده.';

  @override
  String get homeGoogleUse => 'استفاده کنید';

  @override
  String get homeGoogleOn => 'اعلان فوری گوگل روشن است';

  @override
  String get homeGoogleGoneTitle => 'اعلان فوری گوگل در دسترس نیست';

  @override
  String get appNotificationsLink => 'اعلان‌ها ←';

  @override
  String devGooglePushes(int got, int low) {
    return 'اعلان‌های گوگل $got · پایین‌آمده $low';
  }

  @override
  String get passFieldLabel => 'عبارت عبور';

  @override
  String get padUseLetters => 'استفاده از حروف';

  @override
  String get padUseDigits => 'استفاده از ارقام';

  @override
  String get passWeak => 'ضعیف';

  @override
  String get passFair => 'متوسط';

  @override
  String get passStrong => 'قوی';

  @override
  String passStrengthIs(Object level) {
    return 'قدرت: ⁨$level⁩';
  }

  @override
  String get lockKeyBusy => 'تراشهٔ امنیتی گوشی الان مشغول است. کمی بعد دوباره امتحان کنید.';

  @override
  String get lockKeyLocked => 'یک بار قفل گوشی را با PIN خود گوشی باز کنید، بعد دوباره امتحان کنید.';

  @override
  String get lockKeyWaiting => 'تراشهٔ امنیتی گوشی هنوز در حال بررسی است';

  @override
  String get lockKeyLost => 'این گوشی کلیدی را که PINهای شما را بررسی می‌کند از دست داده، برای همین ممکن است بعضی PINها باز نکنند. می‌توانید Kryfo را بازنشانی کنید و یک پشتیبان را بازگردانید.';

  @override
  String get lockKeyReset => 'بازنشانی Kryfo';

  @override
  String get lockKeyResetTitle => 'Kryfo بازنشانی شود؟';

  @override
  String get lockKeyResetLine => 'همه‌چیز Kryfo روی این گوشی پاک می‌شود و Kryfo بسته می‌شود. بعد می‌توانید یک پشتیبان را بازگردانید. گفت‌وگوهای پنهان فقط از پشتیبانی برمی‌گردند که وقتی باز بودند گرفته شده باشد.';

  @override
  String get lockKeyResetSureTitle => 'این کار برگشت‌پذیر نیست';

  @override
  String get lockKeyResetSureLine => 'همهٔ گفت‌وگوها، کلیدها و تنظیمات Kryfo روی این گوشی همین حالا پاک می‌شوند.';

  @override
  String get lockKeyResetSure => 'پاک کردن همه‌چیز';

  @override
  String get flowVaultPassLine => 'دست‌کم ۱۲ کاراکتر. صفحه‌کلید گوشی آنچه را تایپ می‌کنید می‌بیند، پس از صفحه‌کلیدی استفاده کنید که واژه‌ها را یاد نمی‌گیرد و همگام نمی‌کند.';

  @override
  String get flowVaultPassLineDesk => 'دست‌کم ۱۲ کاراکتر. عبارتی را به کار ببرید که هیچ جای دیگری از آن استفاده نمی‌کنید.';

  @override
  String get flowVaultPassAgain => 'همان عبارت عبور را دوباره بنویسید';

  @override
  String get cardTitle => 'به‌روزرسانی امنیتی را تمام کنید';

  @override
  String get cardLine => 'اگر از PINهای دیگری استفاده می‌کنید، هر کدام را یک بار اینجا بنویسید.';

  @override
  String get cardType => 'نوشتن PIN';

  @override
  String get cardAnswer => 'انجام شد. یکی دیگر بنویسید، یا وقتی تمام شد روی تمام بزنید.';

  @override
  String get keyLine => 'PINهای شما فقط روی این گوشی کار می‌کنند. اگر گوشی روزی کلیدی را که آن‌ها را بررسی می‌کند از دست بدهد، باید Kryfo را بازنشانی کنید و یک پشتیبان را بازگردانید. گفت‌وگوهای پنهان فقط از پشتیبانی برمی‌گردند که وقتی باز بودند گرفته شده باشد.';

  @override
  String get keyLineUnlocked => 'PINهای شما فقط روی این گوشی کار می‌کنند، و فقط وقتی قفل آن باز است. اگر گوشی روزی کلیدی را که آن‌ها را بررسی می‌کند از دست بدهد، باید Kryfo را بازنشانی کنید و یک پشتیبان را بازگردانید. گفت‌وگوهای پنهان فقط از پشتیبانی برمی‌گردند که وقتی باز بودند گرفته شده باشد.';

  @override
  String get keyLineScreenLock => 'برای گوشی قفل صفحه بگذارید تا این محافظت وقتی گوشی قفل است هم برقرار بماند.';

  @override
  String get fileServerTryLater => 'سرور فایل فعلاً پر است. کمی بعد دوباره امتحان کن.';

  @override
  String fileTooBigUntilUpdate(String size, String max) {
    return 'حجم این فایل ⁨$size⁩ است. در این گفتگو تا وقتی همه Kryfo را به‌روز نکرده‌اند، فایل‌ها حداکثر می‌توانند ⁨$max⁩ باشند.';
  }

  @override
  String fileOverUntilUpdate(String max) {
    return 'در این گفتگو تا وقتی همه Kryfo را به‌روز نکرده‌اند، فایل‌ها حداکثر می‌توانند ⁨$max⁩ باشند. این یکی بزرگ‌تر است.';
  }

  @override
  String get fileDayLimit => 'امروز فایل‌های بزرگ زیادی فرستاده‌ای. فردا دوباره امتحان کن.';

  @override
  String get groupShotsBlocksAll => 'جلوی اسکرین‌شات و ضبط صفحه را در همه‌ی گوشی‌های این گروه می‌گیرد، و کپی، بازارسال یا ذخیره‌ی پیام‌های یکدیگر را هم.';

  @override
  String get groupShotsBlocksAllDesk => 'کپی، بازارسال و ذخیره‌ی پیام‌های یکدیگر را اینجا خاموش می‌کند. Kryfo برای اندروید جلوی اسکرین‌شات و ضبط صفحه را هم می‌گیرد.';

  @override
  String get groupShotsStartsWhenAll => 'در انتظار اینکه همه‌ی اعضا بتوانند روی دستگاهشان جلوی اسکرین‌شات را بگیرند';

  @override
  String get groupShotsOnForAll => 'برای همه‌ی اعضا روشن است';

  @override
  String get groupShotsOnForAllDesk => 'در Kryfo برای اندروید روشن است';

  @override
  String get groupShotsOffAdminOnly => 'خاموش. فقط مدیر می‌تواند این را تغییر دهد';

  @override
  String get groupShotsWaitAdminOnly => 'در انتظار اینکه همه‌ی اعضا بتوانند روی دستگاهشان جلوی اسکرین‌شات را بگیرند. فقط مدیر می‌تواند این را تغییر دهد';

  @override
  String get groupShotsOnAdminOnly => 'برای همه‌ی اعضا روشن است. فقط مدیر می‌تواند این را تغییر دهد';

  @override
  String get groupShotsOnAdminOnlyDesk => 'در Kryfo برای اندروید روشن است. فقط مدیر می‌تواند این را تغییر دهد';

  @override
  String groupShotsWaitingFor(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'در انتظار ⁨$countString⁩ نفر',
      one: 'در انتظار ⁨$countString⁩ نفر',
    );
    return '$_temp0';
  }

  @override
  String get groupShotsWaitingTitle => 'هنوز شامل نمی‌شوند';

  @override
  String get groupShotsWaitingHint => 'جلوگیری از اسکرین‌شات وقتی همه را می‌گیرد که دستگاه این افراد بتواند جلوی اسکرین‌شات را بگیرد. روی کسی بزنید تا از گروه حذفش کنید.';

  @override
  String get groupShotsNeedsUpdate => 'هنوز نمی‌تواند روی دستگاهش جلوی اسکرین‌شات را بگیرد، یا از آن موقع آنلاین نبوده است';

  @override
  String get groupShotsBlockedByYou => 'شما مسدودش کرده‌اید';

  @override
  String get groupShotsYouTurnedOnWait => 'جلوگیری از اسکرین‌شات را روشن کردید. وقتی همه‌ی اعضا بتوانند روی دستگاهشان جلوی اسکرین‌شات را بگیرند، همه را در بر می‌گیرد.';

  @override
  String groupShotsTheyTurnedOnWait(String name) {
    return '$name جلوگیری از اسکرین‌شات را روشن کرد. وقتی همه‌ی اعضا بتوانند روی دستگاهشان جلوی اسکرین‌شات را بگیرند، همه را در بر می‌گیرد.';
  }

  @override
  String get groupShotsStarted => 'جلوگیری از اسکرین‌شات برای همه‌ی اعضا روشن است. کپی، بازارسال و ذخیره‌ی پیام‌های یکدیگر هم خاموش است.';

  @override
  String get groupShotsStartedDesk => 'جلوگیری از اسکرین‌شات در Kryfo برای اندروید روشن است. کپی، بازارسال و ذخیره‌ی پیام‌های یکدیگر هم خاموش است.';

  @override
  String get groupShotsPaused => 'یکی از اعضا هنوز نمی‌تواند روی دستگاهش جلوی اسکرین‌شات را بگیرد. وقتی بتواند، دوباره همه را در بر می‌گیرد.';

  @override
  String get groupShotsCantYet => 'هنوز نمی‌تواند جلوی اسکرین‌شات را بگیرد';

  @override
  String get groupShotsAddTitle => 'باز هم افزوده شود؟';

  @override
  String get groupShotsAddPauses => 'جلوگیری از اسکرین‌شات همه‌ی اعضا را در بر نمی‌گیرد تا وقتی که بتوانند روی دستگاهشان جلوی آن را بگیرند.';

  @override
  String get groupShotsLeaveStays => 'جلوگیری از اسکرین‌شات همان‌طور که هست می‌ماند.';

  @override
  String get groupShotsBlockedHere => 'Kryfo در این گروه جلوی اسکرین‌شات را می‌گیرد';

  @override
  String get groupShotsBlockedHereDesk => 'کپی، بازارسال و ذخیره در این گروه خاموش است';

  @override
  String get groupShotsMenuNote => 'کپی، بازارسال و ذخیره‌ی پیام‌های دیگران در این گروه خاموش است';

  @override
  String get groupShotsKeptOpen => 'باز کردن فایل‌های دیگران در برنامه‌های دیگر در این گروه خاموش است';

  @override
  String get groupShotsOldNotice => 'جلوگیری از اسکرین‌شات را در این گروه روشن کردم. Kryfo شما هنوز این کار را نمی‌کند، لطفاً به‌روزش کنید.';

  @override
  String get captureShotTaken => 'اسکرین‌شات گرفته شد. به هیچ‌کس دیگری خبر داده نشد.';

  @override
  String get captureRecording => 'این صفحه در حال ضبط است. به هیچ‌کس دیگری خبر داده نشد.';

  @override
  String get settingsDevices => 'دستگاه‌ها';

  @override
  String get devicesLinkedDevices => 'دستگاه‌های پیوندخورده';

  @override
  String get devicesThisPhoneOnly => 'فقط همین گوشی';

  @override
  String get devicesThisPhoneOnlyDesk => 'فقط همین رایانه';

  @override
  String get devicesNameSeparator => '، ';

  @override
  String get devicesThisPhone => 'همین گوشی';

  @override
  String get devicesThisPhoneDesk => 'همین رایانه';

  @override
  String get devicesOnlyThisPhone => 'فقط همین گوشی می‌تواند دستگاه پیوند دهد یا حذف کند';

  @override
  String get devicesOnlyThisPhoneDesk => 'فقط همین رایانه می‌تواند دستگاه پیوند دهد یا حذف کند';

  @override
  String devicesLinkedOn(Object date) {
    return 'پیوند در ⁨$date⁩';
  }

  @override
  String get devicesUsedToday => 'امروز استفاده شده';

  @override
  String get devicesUsedThisWeek => 'این هفته استفاده شده';

  @override
  String get devicesUsedThisMonth => 'این ماه استفاده شده';

  @override
  String get devicesNotUsedYet => 'هنوز استفاده نشده';

  @override
  String get devicesUnlinksToday => 'اگر بازش نکنید امروز جدا می‌شود';

  @override
  String get devicesUnlinksTomorrow => 'اگر بازش نکنید فردا جدا می‌شود';

  @override
  String devicesUnlinksSoon(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String daysString = daysNumberFormat.format(days);

    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'اگر بازش نکنید ⁨$daysString⁩ روز دیگر جدا می‌شود',
    );
    return '$_temp0';
  }

  @override
  String get devicesEmptyTitle => 'Kryfo روی رایانه‌تان';

  @override
  String get devicesEmptyLine => 'یک رایانه را پیوند دهید تا پیام‌هایتان را آن‌جا بخوانید و بفرستید.';

  @override
  String get devicesContactsSeeNothing => 'برنامه‌ی مخاطبانتان دستگاه‌های شما را نشان نمی‌دهد.';

  @override
  String get devicesUnusedRule => 'دستگاهی که ۳۰ روز بازش نکنید خودش جدا می‌شود و گفت‌وگوهایتان را از روی خودش پاک می‌کند.';

  @override
  String get devicesFull => 'همهٔ جاهای دستگاه‌هایتان پر است. یکی را حذف کنید تا دستگاه دیگری را پیوند دهید.';

  @override
  String get devicesLinkADevice => 'پیوند دادن دستگاه';

  @override
  String get devicesRemoveAll => 'حذف همه‌ی دستگاه‌های دیگر';

  @override
  String get devicesRemoveAllTitle => 'همه‌ی دستگاه‌های دیگر حذف شوند؟';

  @override
  String get devicesRemoveAllLine => 'وقتی برنامه‌ی مخاطبانتان این تغییر را بگیرد، دیگر پیام تازه نمی‌گیرند و نمی‌توانند به نام شما بفرستند. همه‌چیز روی همین گوشی می‌ماند.';

  @override
  String get devicesRemoveAllYes => 'حذف همه';

  @override
  String get devicesRemovedAll => 'حالا فقط همین گوشی';

  @override
  String devicesRemoveTitle(Object name) {
    return '⁨$name⁩ حذف شود؟';
  }

  @override
  String get devicesRemoveLine => 'وقتی برنامه‌ی مخاطبانتان این تغییر را بگیرد، دیگر پیام تازه نمی‌گیرد و نمی‌تواند به نام شما بفرستد. دفعه‌ی بعد که آنلاین شود گفت‌وگوهایتان را از روی خودش پاک می‌کند.';

  @override
  String get devicesRemove => 'حذف';

  @override
  String devicesRemoved(Object name) {
    return '⁨$name⁩ حذف شد';
  }

  @override
  String get devicesRename => 'تغییر نام';

  @override
  String devicesRenameTitle(Object name) {
    return 'تغییر نام ⁨$name⁩';
  }

  @override
  String get devicesRenameLine => 'این نام را فقط شما می‌بینید. مخاطبانتان هرگز نمی‌بینند.';

  @override
  String get devicesNameComputer => 'رایانه';

  @override
  String get devicesDeviceCode => 'کد دستگاه';

  @override
  String get devicesDeviceCodeLine => 'همین کد روی خود دستگاه هم، در تنظیمات، دیده می‌شود.';

  @override
  String get devicesLinkStep1 => 'Kryfo را روی رایانه‌تان باز کنید. یک کد نشان می‌دهد.';

  @override
  String get devicesLinkStep2 => 'کد را با همین گوشی اسکن کنید.';

  @override
  String get devicesLinkStep3 => 'بررسی کنید هر دو صفحه همان شش رقم را نشان دهند.';

  @override
  String get devicesHistory => 'تاریخچه';

  @override
  String get devicesHistoryCopy => 'کپی گفت‌وگوهایم';

  @override
  String get devicesHistoryCopyHint => 'پیام‌هایتان، با عکس‌ها، ویدیوها و پیام‌های صوتی ۳۰ روز گذشته.';

  @override
  String get devicesHistoryNone => 'فقط مخاطبان و گروه‌ها';

  @override
  String get devicesHistoryNoneHint => 'بدون هیچ پیامی منتقل می‌شوند.';

  @override
  String get devicesSkipMedia => 'بدون عکس و ویدیو';

  @override
  String get devicesSkipMediaHint => 'فقط متن منتقل می‌شود. سریع‌تر، و چیز کمتری روی دستگاه می‌ماند.';

  @override
  String get devicesHiddenStay => 'گفت‌وگوهای پنهان و فریب روی همین گوشی می‌مانند.';

  @override
  String get devicesHiddenStayDesk => 'گفت‌وگوهای پنهان و فریب روی همین رایانه می‌مانند.';

  @override
  String get devicesScanCode => 'اسکن کد';

  @override
  String get devicesLinkReaching => 'در حال رسیدن به دستگاه';

  @override
  String get devicesLinkReachingLine => 'Kryfo را روی هر دو باز نگه دارید. از راه Tor ممکن است یک دقیقه طول بکشد.';

  @override
  String get devicesLinkCompare => 'ارقام یکی هستند؟';

  @override
  String get devicesLinkCompareLine => 'دستگاه تازه هم شش رقم نشان می‌دهد. فقط اگر همان‌ها هستند پیوندش دهید.';

  @override
  String get devicesLinkMatch => 'یکی هستند';

  @override
  String get devicesLinkNoMatch => 'یکی نیستند';

  @override
  String get devicesLinkLinking => 'در حال پیوند';

  @override
  String get devicesLinkLinkingLine => 'دستگاه تازه در حال آماده شدن است. هر دو را باز نگه دارید.';

  @override
  String get devicesLinkDone => 'دستگاه پیوند خورد';

  @override
  String get devicesLinkDoneLine => 'در دستگاه‌های پیوندخورده دیده می‌شود و آنجا می‌توانید نامش را عوض کنید یا حذفش کنید.';

  @override
  String get devicesLinkUnreached => 'به دستگاه نرسیدیم';

  @override
  String get devicesLinkUnreachedLine => 'بررسی کنید Kryfo روی دستگاه تازه باز باشد و کدش را نشان دهد، سپس دوباره تلاش کنید.';

  @override
  String get devicesLinkStopped => 'چیزی پیوند نخورد';

  @override
  String get devicesLinkStoppedLine => 'ارقام باید یکی باشند. با یک کد تازه دوباره شروع کنید.';

  @override
  String get devicesLinkInterruptedLine => 'پیوند نیمه‌کاره ماند. با یک کد تازه دوباره شروع کنید.';

  @override
  String get devicesLinkAlreadyLine => 'این رایانه از قبل پیوند خورده است. آن را در دستگاه‌های پیوندخورده حذف کنید، بعد دوباره پیوند دهید.';

  @override
  String get scanLinkTitle => 'اسکن کد دستگاه';

  @override
  String get scanLinkPoint => 'دوربین را به سمت کد روی دستگاه تازه بگیرید';

  @override
  String get scanLinkNotOne => 'این کد پیوند نیست';

  @override
  String get onboardingLinkToMyPhone => 'پیوند به گوشی‌ام';

  @override
  String get joinTitle => 'پیوند به گوشی‌تان';

  @override
  String get joinStep1 => 'Kryfo را روی گوشی‌تان باز کنید.';

  @override
  String get joinStep2 => 'به تنظیمات بروید، سپس دستگاه‌های پیوندخورده، سپس پیوند دادن دستگاه.';

  @override
  String get joinStep3 => 'این کد را با گوشی‌تان اسکن کنید.';

  @override
  String get joinWaiting => 'در انتظار گوشی‌تان';

  @override
  String get joinPreparing => 'در حال آماده کردن کدتان';

  @override
  String get joinPreparingLine => 'Kryfo در حال وصل شدن است. کدتان همین که این رایانه آنلاین شود نمایش داده می‌شود.';

  @override
  String get joinPreparingSlow => 'اولین اجرا ممکن است یکی دو دقیقه طول بکشد تا Tor وصل شود.';

  @override
  String get homeLinkedChatsComing => 'گفت‌وگوهایتان هنوز از گوشی‌تان در راه‌اند.';

  @override
  String get joinCodeLife => 'این کد ده دقیقه کار می‌کند.';

  @override
  String get joinCompareLine => 'گوشی‌تان هم شش رقم نشان می‌دهد. فقط اگر همان‌ها هستند ادامه دهید.';

  @override
  String get joinLinking => 'در حال پیوند به گوشی‌تان';

  @override
  String get joinLinkingLine => 'تا پایان کار، Kryfo را روی گوشی‌تان باز نگه دارید.';

  @override
  String get joinDone => 'به گوشی‌تان پیوند خورد';

  @override
  String get joinDoneLine => 'پیام‌های تازه حالا به این دستگاه هم می‌رسند. شماره‌ی کلید حساب‌تان:';

  @override
  String get joinOpen => 'باز کردن Kryfo';

  @override
  String get joinUnreached => 'به گوشی‌تان نرسیدیم';

  @override
  String get joinUnreachedLine => 'بررسی کنید گوشی‌تان آنلاین باشد و Kryfo روی آن باز باشد، سپس یک کد تازه امتحان کنید.';

  @override
  String get devicesNewNotice => 'دستگاه تازه پیوند خورد';

  @override
  String devicesNewNoticeLine(Object name, Object date) {
    return '⁨$name⁩ در ⁨$date⁩ به حساب‌تان پیوند خورد. برای دیدنش دستگاه‌های پیوندخورده را باز کنید.';
  }

  @override
  String get devicesNewNoticeMany => 'دستگاه‌های تازه پیوند خوردند';

  @override
  String devicesNewNoticeManyLine(Object names) {
    return '⁨$names⁩ به حساب‌تان پیوند خوردند. برای دیدنشان دستگاه‌های پیوندخورده را باز کنید.';
  }

  @override
  String get devicesNewNoticeOpen => 'باز کردن';

  @override
  String get settingsLinkedToLine => 'به گوشی‌تان پیوند خورده. نسخه‌های پشتیبان و دعوت‌ها روی گوشی می‌مانند.';

  @override
  String get devicesYourPhone => 'گوشی‌تان';

  @override
  String get desktopLockTitle => 'Kryfo قفل است';

  @override
  String get desktopLockBody => 'عبارت عبور این رایانه را بنویسید.';

  @override
  String get desktopLockNewTitle => 'قفل کردن Kryfo روی این رایانه';

  @override
  String get desktopLockNewBody => 'Kryfo هر بار که باز می‌شود این عبارت عبور را می‌پرسد. پیام‌ها، عکس‌ها، پیام‌های صوتی، فایل‌ها، مخاطبان و کلیدهای شما را روی این رایانه قفل می‌کند.';

  @override
  String get desktopLockHonest => 'کسی که پوشهٔ Kryfo را کپی کند می‌تواند روی رایانهٔ خودش، با هر سرعتی که آن رایانه اجازه دهد، عبارت‌های عبور را امتحان کند. چهار کلمهٔ تصادفی یا بیشتر دوام می‌آورد. یک عبارت کوتاه نه.';

  @override
  String get desktopLockForgot => 'بدون عبارت عبور هیچ‌یک از پیام‌ها، فایل‌ها یا کلیدهای شما اینجا باز نمی‌شود، حتی برای ما.';

  @override
  String get desktopLockField => 'عبارت عبور';

  @override
  String get desktopLockRepeat => 'همان عبارت عبور دوباره';

  @override
  String get desktopLockSet => 'قفل با این عبارت';

  @override
  String get desktopLockOpen => 'باز کردن Kryfo';

  @override
  String desktopLockShort(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'دست‌کم $countString کاراکتر';
  }

  @override
  String get desktopLockMismatch => 'عبارت‌های عبور یکی نیستند';

  @override
  String get desktopLockWrong => 'این عبارت عبور درست نیست';

  @override
  String get desktopLockFailed => 'Kryfo نتوانست قفلش را اینجا باز کند. دوباره اجرایش کنید.';

  @override
  String get desktopTrayQuit => 'خروج از Kryfo';

  @override
  String get desktopTrayTip => 'Kryfo در حال اجراست و پیام می‌گیرد';

  @override
  String get desktopTrayLockedTip => 'Kryfo را باز کنید تا پیام‌ها برسند';

  @override
  String get desktopTrayStillRunning => 'Kryfo همچنان در سینی سیستم اجرا می‌شود. برای خروج از نماد آن در سینی سیستم استفاده کنید.';

  @override
  String get desktopRunSection => 'روی این رایانه';

  @override
  String get desktopTrayHint => 'پیام‌ها با پنجره‌ی بسته هم می‌رسند.';

  @override
  String get desktopTrayOffLine => 'با بستن پنجره، Kryfo بسته می‌شود.\nپیام‌ها وقتی دوباره بازش کنید می‌رسند.';

  @override
  String get desktopTrayNoneLine => 'این میزکار نماد سینی سیستم ندارد.\nبا بستن پنجره، Kryfo بسته می‌شود.';

  @override
  String get desktopStartRow => 'اجرا هم‌زمان با روشن شدن رایانه';

  @override
  String get desktopStartHint => 'Kryfo وقتی وارد این رایانه می‌شوید در سینی سیستم شروع به کار می‌کند.';

  @override
  String get desktopStartRefused => 'این رایانه اجازه نداد Kryfo همراهش اجرا شود.\nKryfo هر وقت خودتان اجرایش کنید باز می‌شود.';

  @override
  String get desktopStartHeldOff => 'Windows، ‏Kryfo را در برنامه‌های راه‌اندازی خاموش کرده است.\nآن را در تنظیمات Windows، برنامه‌ها، راه‌اندازی روشن کنید.';

  @override
  String get desktopMicBlocked => 'وقتی Windows به برنامه‌های دسکتاپ اجازه‌ی استفاده از میکروفون بدهد، Kryfo می‌تواند ضبط کند: تنظیمات، حریم خصوصی و امنیت، میکروفون.';

  @override
  String get desktopMicNone => 'برای ضبط پیام صوتی یک میکروفون وصل کنید.';

  @override
  String get desktopNoCamera => 'Kryfo هنوز نمی‌تواند روی این رایانه از دوربین استفاده کند. به‌جایش از پیوند یا کد استفاده کنید.';

  @override
  String get desktopAlreadyOpen => 'Kryfo همین حالا روی این رایانه باز است.';

  @override
  String get desktopFolderNotYours => 'پوشهٔ Kryfo مال حساب دیگری روی این رایانه است، پس Kryfo آن را باز نمی‌کند.';

  @override
  String get desktopFolderNotPrivate => 'Kryfo نتوانست پوشه‌اش را فقط برای شما خصوصی کند، پس باز نمی‌شود.';

  @override
  String get desktopLockOtherVersion => 'این قفل را نسخهٔ دیگری از Kryfo ساخته که این نسخه نمی‌تواند آن را بخواند.';

  @override
  String get desktopNoMemoryFolder => 'Kryfo هنگام اجرا به یک پوشهٔ خصوصی در حافظه نیاز دارد و این رایانه چنین پوشه‌ای ندارد، پس باز نمی‌شود.';

  @override
  String get inviteNotYet => 'این دعوت هنوز معتبر نیست. ساعت گوشی‌تان را بررسی کنید.';

  @override
  String get inviteNotYetDesk => 'این دعوت هنوز معتبر نیست. ساعت رایانه‌تان را بررسی کنید.';

  @override
  String get inviteExpired => 'این دعوت منقضی شده است. یک دعوت تازه بخواهید.';

  @override
  String get inviteDamaged => 'این دعوت خراب است. یک دعوت تازه بخواهید.';

  @override
  String get helloSent => 'درخواست فرستاده شد. وقتی آنلاین شوند آن را می‌بینند.';

  @override
  String get inviteNeeds06 => 'به Kryfo 0.6 یا جدیدتر نیاز دارد.';

  @override
  String get helloSentOld => 'درخواست فرستاده شد. اگر از نسخهٔ قدیمی‌تر Kryfo استفاده می‌کنند، اول باید آن را به‌روز کنند.';

  @override
  String get modesPickHow => 'انتخاب کنید پیام‌هایتان چطور ارسال شوند. هر وقت بخواهید می‌توانید عوضش کنید.';

  @override
  String get modesPrivate => 'خصوصی';

  @override
  String get modesPrivateTag => 'Tor · پل در صورت نیاز';

  @override
  String get modesPrivateLine => 'هیچ‌کس، حتی سرورهای ما، آدرس IP شما یا اینکه چه کسی هستید را نمی‌فهمد. خودش راهی برای دور زدن مسدودسازی پیدا می‌کند.';

  @override
  String get modesDefault => 'پیش‌فرض';

  @override
  String get modesFastTag => 'مستقیم به سرورهای ما';

  @override
  String get modesFastLine => 'از Tor عبور نمی‌کند، پس پیام‌ها زودتر می‌رسند و باتری کمتری مصرف می‌کنند. سرورهای ما آدرس IP شما را فقط تا وقتی وصل هستید می‌بینند و هرگز آن را ثبت یا نگه نمی‌دارند. مخاطبانتان هرگز آن را نمی‌بینند. شبکه‌ی شما می‌تواند ببیند که به Kryfo وصل می‌شوید.';

  @override
  String get modesFastConnected => 'سریع · وصل';

  @override
  String get modesFastConnecting => 'سریع · در حال اتصال';

  @override
  String get modesFastDown => 'سریع · سرورهای ما پاسخ نمی‌دهند';

  @override
  String get modesBackupReady => 'همیشه یک پشتیبان آماده است، پس حتی اگر یکی از کار بیفتد وصل می‌مانید.';

  @override
  String get modesDetails => 'جزئیات';

  @override
  String get modesBothLine => 'هر دو همهٔ پیام‌ها را سرتاسری رمزگذاری می‌کنند. فقط اینکه چه کسی آدرس IP شما را می‌بیند فرق می‌کند.';

  @override
  String get modesConnectionBridges => 'اتصال و پل‌ها';

  @override
  String get modesWhatServersSee => 'سرورهای ما چه چیزی را می‌بینند';

  @override
  String get serversTitle => 'سرورهای حالت سریع';

  @override
  String get serversLine => 'هر پیام هم‌زمان به هر دو سرور می‌رود. هر کدام زودتر پاسخ دهد آن را می‌رساند و اگر یکی بایستد، دیگری جایش را می‌گیرد.';

  @override
  String get serversOne => 'سرور ۱';

  @override
  String get serversTwo => 'سرور ۲ · ارائه‌دهندهٔ دوم';

  @override
  String get serversConnected => 'وصل';

  @override
  String get serversConnecting => 'در حال اتصال';

  @override
  String get serversNotAnswering => 'پاسخ نمی‌دهد';

  @override
  String serversMs(int ms) {
    return '$ms میلی‌ثانیه';
  }

  @override
  String get serversQuicker => 'سریع‌تر';

  @override
  String get serversBackups => 'رله‌های عمومی';

  @override
  String get serversBackupsLine => 'تا وقتی سرور ۱ از کار افتاده استفاده می‌شوند، و فقط از راه Tor، پس هرگز آدرس IP شما را نمی‌بینند.';

  @override
  String get serversStandingBy => 'آماده به کار';

  @override
  String get serversInUse => 'در حال استفاده';

  @override
  String get homeMergedTitle => 'رله و سریع حالا یکی شده‌اند';

  @override
  String get homeMergedLine => 'روی حالت سریع هستید. همیشه یک سرور پشتیبان آماده است، پس حتی اگر یکی از کار بیفتد وصل می‌مانید. سرورهای ما آدرس IP شما را می‌بینند، هرگز چیزی را که می‌گویید.';

  @override
  String get homeMergedGotIt => 'متوجه شدم';

  @override
  String get homeMergedUsePrivate => 'به جایش خصوصی';

  @override
  String get homeOursDownTitle => 'سرورهای ما پاسخ نمی‌دهند';

  @override
  String get homeOursDownLine => 'پس از چند دقیقه، وقتی Tor وصل شود، پیام‌ها از راه رله‌های عمومی هم می‌روند، و به محض اینکه یکی از سرورهای ما پاسخ دهد دوباره از آن‌ها می‌روند.';

  @override
  String get homeUsePrivate => 'خصوصی';

  @override
  String get homeSwitchedToPrivate => 'به خصوصی رفتید';

  @override
  String get homeUseFast => 'سریع';

  @override
  String get homeSwitchedToFastRoute => 'به سریع رفتید';

  @override
  String get bridgesBridgeFirstFastSeen => 'بگذارید Kryfo پلی پیدا کند که رد شود. سریع هم کار می‌کند، اما این شبکه می‌تواند ببیند به Kryfo وصل می‌شوید.';

  @override
  String get appServersNotAnswering => 'سرورها پاسخ نمی‌دهند';

  @override
  String get settingsPrivateTor => 'خصوصی · Tor';

  @override
  String get seenOurServers => 'سرورهای ما';

  @override
  String get seenOurServersCould => 'سرورهای ما می‌توانند';

  @override
  String get seenIpWhy => 'در خصوصی همه‌چیز از راه Tor خارج می‌شود و سرورهای ما یک گره خروجی می‌بینند، نه شما را. در سریع اتصال مستقیم به دو سرور ما می‌رود: تا وقتی وصل هستید آدرس IP شما را می‌بینند و هیچ سابقه‌ای از آن نگه نمی‌دارند. تا وقتی اولی از کار افتاده، سریع از رله‌های عمومی هم استفاده می‌کند، فقط از راه Tor.';

  @override
  String get chatAlbumItDisappearsWithNo => 'برای همه حذف می‌شود.';

  @override
  String get groupChatAlbumItDisappearsWithNo => 'برای همه حذف می‌شود.';

  @override
  String get homeInviteSomeone => 'دعوت از یک دوست به Kryfo';

  @override
  String get onboardingInviteHeadline => 'حالا *یک نفر را دعوت کنید*.';

  @override
  String get onboardingInviteLead => 'یک پیوند در هر پیام‌رسانی بفرستید.\nKryfo را باز می‌کند، یا نشان می‌دهد از کجا آن را بگیرند.';

  @override
  String get onboardingInviteSomeone => 'دعوت از یک نفر ←';

  @override
  String get onboardingInviteGettingReady => 'در حال آماده کردن پیوند شما…';

  @override
  String inviteShareText(Object myId, Object link, Object download) {
    return 'مرا در Kryfo اضافه کنید. نام من آنجا ⁨$myId⁩ است\n\nبرای افزودن من بزنید:\n⁨$link⁩\n\nهنوز Kryfo ندارید؟ از اینجا بگیرید:\n⁨$download⁩\n\nبرنامه‌ی Kryfo یک پیام‌رسان خصوصی است. بدون شماره تلفن، بدون ایمیل.';
  }

  @override
  String get inviteNotReady => 'پیوند شما تقریباً آماده است. کمی بعد دوباره امتحان کنید.';

  @override
  String get photoCropTitle => 'جابه‌جا و اندازه کنید';

  @override
  String get photoCropUse => 'استفاده از عکس';

  @override
  String get photoCropLabel => 'عکس شما داخل دایره. برای بزرگ‌نمایی دو انگشت را باز کنید و برای جابه‌جایی بکشید';

  @override
  String get photoCouldNotUse => 'عکس دیگری را امتحان کنید. این یکی خوانده نشد.';

  @override
  String get photoTake => 'گرفتن عکس';

  @override
  String get photoChoose => 'انتخاب از گالری';

  @override
  String get photoPickFace => 'انتخاب چهره';

  @override
  String get photoView => 'دیدن عکس';

  @override
  String get photoRemove => 'برداشتن عکس';

  @override
  String get photoYourPhoto => 'عکس شما';

  @override
  String get photoYourPhotoLine => 'فقط مخاطبانتان آن را می‌بینند، با رمزگذاری سرتاسری.';

  @override
  String get photoSetTheirs => 'گذاشتن عکس';

  @override
  String get photoChangeTheirs => 'تغییر عکس';

  @override
  String get photoOnlyHere => 'فقط روی این گوشی';

  @override
  String get photoOnlyHereDesk => 'فقط روی این رایانه';

  @override
  String photoForThem(Object name) {
    return 'عکسی برای $name';
  }

  @override
  String get photoOnlyHereLine => 'فقط خودتان آن را می‌بینید. روی این گوشی می‌ماند.';

  @override
  String get photoOnlyHereLineDesk => 'فقط خودتان آن را می‌بینید. روی این رایانه می‌ماند.';

  @override
  String photoOf(Object name) {
    return 'عکس $name';
  }

  @override
  String get groupPhotoTitle => 'عکس گروه';

  @override
  String get groupPhotoLine => 'همه اعضای گروه آن را می‌بینند، با رمزگذاری سرتاسری.';

  @override
  String get historyChatStaysShots => 'این گفت‌وگو روی گوشی شما می‌ماند، چون اسکرین‌شات در آن مسدود است.';

  @override
  String chatDeviceOlderKryfo(String name) {
    return '$name از نسخهٔ قدیمی‌تر Kryfo استفاده می‌کند. تا وقتی به‌روزرسانی کند، از گوشی خود پاسخ دهید.';
  }

  @override
  String chatDeviceNotYet(String name) {
    return '$name هنوز نمی‌تواند از این رایانه پیام بگیرد. از گوشی خود پاسخ دهید.';
  }

  @override
  String chatDeviceWaitingForApp(String name) {
    return 'در انتظار اینکه برنامهٔ $name این رایانه را ببیند. فعلاً از گوشی خود پاسخ دهید.';
  }

  @override
  String chatDeviceQuietAWhile(String name) {
    return '$name مدتی است چیزی ننوشته. فعلاً از گوشی خود پاسخ دهید.';
  }

  @override
  String get linkedClearHereOnly => 'همه‌ی پیام‌های این‌جا فقط از این رایانه حذف می‌شوند. گوشی شما آن‌ها را نگه می‌دارد.';

  @override
  String get linkedDeleteHereOnly => 'همه‌ی پیام‌ها و مخاطب فقط از این رایانه حذف می‌شوند. گوشی شما گفت‌وگو را نگه می‌دارد.';

  @override
  String get linkedBlockHereOnly => 'دیگر پیامی از او به این رایانه نمی‌رسد. به او گفته نمی‌شود. در گوشی‌تان هم مسدودش کنید تا آنجا هم نرسد.';

  @override
  String get historyCopyTitle => 'تاریخچهٔ گفت‌وگوها';

  @override
  String get historyCopyMaking => 'در حال آماده‌کردن گفت‌وگوهایتان';

  @override
  String get historyCopyMakingLine => 'گوشی شما آنچه را باید کپی شود جمع می‌کند. چند لحظه دیگر شروع می‌شود.';

  @override
  String get historyCopyGoing => 'در حال کپی گفت‌وگوهایتان';

  @override
  String get historyCopyGoingLine => 'تا پایان کار، هر دو دستگاه را آنلاین نگه دارید.';

  @override
  String historyCopySize(Object size) {
    return 'روی هم ⁨$size⁩';
  }

  @override
  String get historyCopyWaiting => 'در انتظار دستگاه دیگر';

  @override
  String get historyCopyWaitingLine => 'وقتی هر دو دستگاه آنلاین باشند، کپی خودش ادامه پیدا می‌کند.';

  @override
  String get historyCopyPaused => 'کپی کمی مکث کرده است';

  @override
  String get historyCopyPausedLine => 'یک دقیقهٔ دیگر ادامه می‌دهد.';

  @override
  String get historyCopyWhole => 'همهٔ پیام‌ها و فایل‌ها رسید';

  @override
  String get historyCopyWholeLine => 'چیزی کم نیست.';

  @override
  String get historyCopyRows => 'مخاطبان و گروه‌هایتان رسید';

  @override
  String get historyCopyRowsLine => 'بدون هیچ پیامی رسیدند. پیام‌های تازه از این پس روی دستگاه نشان داده می‌شوند.';

  @override
  String get historyCopyGaps => 'بیشتر گفت‌وگوهایتان رسید';

  @override
  String get historyCopyGapsLine => 'در این گفت‌وگوها روی دستگاه تازه کمتر از گوشی‌تان هست.';

  @override
  String historyCopyGapMessages(Object got, Object want) {
    return 'پیام‌ها: ⁨$got⁩ از ⁨$want⁩';
  }

  @override
  String historyCopyGapFiles(Object got, Object want) {
    return 'فایل‌ها: ⁨$got⁩ از ⁨$want⁩';
  }

  @override
  String historyCopyLeft(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '⁨$countString⁩ مورد روی گوشی شما ماند',
    );
    return '$_temp0';
  }

  @override
  String get historyCopyLeftWhy => 'برای کپی خیلی بزرگ یا ناخوانا است.';

  @override
  String historyCopyLeftChats(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '⁨$countString⁩ گفت‌وگو روی گوشی شما ماند',
    );
    return '$_temp0';
  }

  @override
  String get historyCopyEnded => 'کپی متوقف شد';

  @override
  String get historyCopyEndedLine => 'چیز دیگری نمی‌رسد. برای کپی تازه، دستگاه را دوباره پیوند دهید.';

  @override
  String get historyCopyFailed => 'کپی تمام نشد';

  @override
  String get historyCopyFailedLine => 'برای کپی تازه، دستگاه را دوباره پیوند دهید.';

  @override
  String get historyCopyStays => 'روی گوشی شما ماند';

  @override
  String get historyCopySee => 'دیدن کپی';

  @override
  String a11yPinDigits(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '⁨$countString⁩ رقم',
      zero: 'هیچ رقمی',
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
      other: '⁨$countString⁩ نویسه',
      zero: 'هیچ نویسه‌ای',
    );
    return '$_temp0';
  }

  @override
  String get a11yBackupProgress => 'پیشرفت پشتیبان‌گیری';

  @override
  String get a11yRestoreProgress => 'پیشرفت بازیابی';

  @override
  String get a11yExportProgress => 'پیشرفت برون‌بری';

  @override
  String get a11yLockFileProgress => 'پیشرفت قفل کردن';

  @override
  String get a11yCleanProgress => 'پیشرفت تمیز کردن';

  @override
  String get a11yMessageActions => 'کارهای پیام';

  @override
  String get a11yRecordVoiceNote => 'ضبط پیام صوتی';

  @override
  String get a11yRecording => 'در حال ضبط';

  @override
  String a11yPhotoOn(String date) {
    return 'عکس، ⁨$date⁩';
  }

  @override
  String a11yPhotoFrom(String name, String date) {
    return 'عکس از ⁨$name⁩، ⁨$date⁩';
  }

  @override
  String a11yVideoOn(String date) {
    return 'ویدیو، ⁨$date⁩';
  }

  @override
  String a11yVideoFrom(String name, String date) {
    return 'ویدیو از ⁨$name⁩، ⁨$date⁩';
  }

  @override
  String a11yNewMessages(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '⁨$countString⁩ پیام تازه',
      one: 'پیام تازه',
    );
    return '$_temp0';
  }

  @override
  String get wideSelectChat => 'یک گفت‌وگو انتخاب کنید';

  @override
  String get wideSelectChatLine => 'یک گفت‌وگو را از فهرست انتخاب کنید تا نوشتن را شروع کنید.';

  @override
  String get wideListWidth => 'پهنای فهرست گفت‌وگوها';

  @override
  String transferDoneOf(String done, String total) {
    return '⁨$done⁩ از ⁨$total⁩';
  }

  @override
  String transferDoneLeft(String done, String left) {
    return '⁨$done⁩ · ⁨$left⁩';
  }

  @override
  String get transferLeftSoon => 'کمتر از یک دقیقه مانده';

  @override
  String transferLeftMinutes(String n) {
    return 'حدود ⁨$n⁩ دقیقه مانده';
  }

  @override
  String transferLeftHours(String n) {
    return 'حدود ⁨$n⁩ ساعت مانده';
  }

  @override
  String transferSending(String detail) {
    return 'در حال ارسال · ⁨$detail⁩';
  }

  @override
  String transferReceiving(String detail) {
    return 'در حال دریافت · ⁨$detail⁩';
  }

  @override
  String transferBoth(String detail) {
    return 'در حال ارسال و دریافت · ⁨$detail⁩';
  }

  @override
  String get transferPause => 'مکث';

  @override
  String get transferPauseDownload => 'مکث دانلود';

  @override
  String get transferDownload => 'دانلود';

  @override
  String get transferResume => 'ادامه';

  @override
  String get transferOnWifi => 'با Wi-Fi دانلود می‌شود';

  @override
  String transferPausedAt(String detail) {
    return 'متوقف · ⁨$detail⁩';
  }

  @override
  String transferWaitsWifiAt(String detail) {
    return 'در انتظار Wi-Fi · ⁨$detail⁩';
  }

  @override
  String get transferTapToDownload => 'برای گرفتنش بزنید';

  @override
  String transferSizeLine(String size, String state) {
    return '⁨$size⁩ · ⁨$state⁩';
  }

  @override
  String get transferNoteTitle => 'انتقال فایل';

  @override
  String get transferChannel => 'انتقال فایل‌ها';

  @override
  String get transferChannelLine => 'هنگام ارسال یا دانلود فایل‌ها نمایش داده می‌شود. هرگز نام گفتگو یا فایلی را نمی‌آورد.';

  @override
  String get autoGetTitle => 'دانلود خودکار';

  @override
  String get autoGetLine => 'فایل‌ها طبق تنظیم این‌جا بدون زدن می‌رسند. فایلی که منتظر است برای شما روی سرور فایل می‌ماند، حداکثر یک هفته.';

  @override
  String get autoGetPhotos => 'عکس‌ها';

  @override
  String get autoGetVideos => 'ویدیوها';

  @override
  String get autoGetFiles => 'فایل‌ها';

  @override
  String get autoGetAlways => 'با Wi-Fi و داده همراه';

  @override
  String get autoGetWifi => 'فقط با Wi-Fi';

  @override
  String get autoGetNever => 'هرگز، خودم برای دانلود می‌زنم';

  @override
  String get autoGetVoice => 'پیام‌های صوتی همیشه دانلود می‌شوند.';

  @override
  String get settingsFiles => 'فایل‌ها';

  @override
  String get desktopLockAccountBody => 'هر چیزی که Kryfo روی این رایانه نگه می‌دارد رمزگذاری شده است. با حساب کاربری شما باز می‌شود.';

  @override
  String get desktopLockAddPassphrase => 'افزودن عبارت عبور';

  @override
  String get desktopLockWithoutPassphrase => 'بدون آن، هر کسی که از حساب کاربری شما استفاده کند می‌تواند Kryfo را باز کند.';

  @override
  String get desktopLockKeyringRefused => 'Kryfo نتوانست کلیدش را در جاکلیدی این رایانه نگه دارد. به جای آن یک عبارت عبور بیفزایید.';

  @override
  String get desktopKeyMissing => 'این حساب کاربری کلید داده‌های Kryfo را ندارد. نسخه‌ی پشتیبان Kryfo همه چیز را برمی‌گرداند. اگر پوشه‌ی Kryfo را جابه‌جا کرده‌اید، در حساب کاربری‌ای که از آن آمده یک عبارت عبور بیفزایید، سپس پوشه را دوباره کپی کنید.';

  @override
  String get desktopKeyUnreachable => 'Kryfo الان به کلیدش روی این رایانه دسترسی ندارد. اگر رایانه خواست، قفل جاکلیدی را باز کنید و دوباره تلاش کنید.';

  @override
  String get desktopPassRow => 'عبارت عبور روی این رایانه';

  @override
  String get desktopPassWindowsAccount => 'قفل‌شده با حساب Windows شما';

  @override
  String get desktopPassKeyring => 'قفل‌شده با جاکلیدی شما';

  @override
  String get desktopPassOffBody => 'Kryfo با حساب کاربری شما باز می‌شود.';

  @override
  String get desktopPassOnBody => 'Kryfo هر بار که اجرا می‌شود این عبارت عبور را می‌پرسد.';

  @override
  String get desktopPassChange => 'تغییر عبارت عبور';

  @override
  String get desktopPassRemove => 'برداشتن عبارت عبور';

  @override
  String get desktopPassCurrent => 'عبارت عبور فعلی';

  @override
  String get desktopPassNew => 'عبارت عبور جدید';

  @override
  String get desktopPassStays => 'این رایانه جاکلیدی‌ای ندارد که Kryfo بتواند از آن استفاده کند، پس عبارت عبور می‌ماند.';

  @override
  String get desktopPassAdded => 'عبارت عبور افزوده شد';

  @override
  String get desktopPassRemoved => 'عبارت عبور برداشته شد';

  @override
  String get desktopPassChanged => 'عبارت عبور تغییر کرد';

  @override
  String get desktopPassRemoveBody => 'برای برداشتن عبارت عبور، آن را بنویسید. پس از آن Kryfo با حساب کاربری شما باز می‌شود.';

  @override
  String get desktopKeyUnreachableWindows => 'Kryfo الان به کلیدش در تراشه‌ی امنیتی این رایانه دسترسی ندارد. کمی بعد دوباره تلاش کنید.';

  @override
  String get desktopLockAccountRefused => 'Kryfo نتوانست کلیدش را با حساب Windows شما نگه دارد. به جای آن یک عبارت عبور بیفزایید.';

  @override
  String get desktopPassStaysWindows => 'Kryfo نتوانست کلیدش را با حساب Windows شما نگه دارد، پس عبارت عبور می‌ماند.';

  @override
  String get desktopBackupCardTitle => 'هر از گاهی یک پشتیبان';

  @override
  String get desktopBackupCardLine => 'اگر اتفاقی بیفتد، نسخه‌ی پشتیبان همه چیز را برمی‌گرداند.';

  @override
  String get desktopBackupHint => 'اگر روزی این رایانه بازنشانی شود، همه چیز را برمی‌گرداند.';

  @override
  String chatHealRestored(Object name) {
    return '⁨$name⁩ دوباره Kryfo را راه‌اندازی کرد';
  }

  @override
  String chatHealNewSession(Object name) {
    return 'دستگاه ⁨$name⁩ یک نشست امن تازه شروع کرد';
  }

  @override
  String chatHealHeldLine(Object name) {
    return 'شما پیش‌تر ⁨$name⁩ را تأیید کرده بودید. تا وقتی شماره را بررسی نکنید یا گفتگو را ادامه ندهید، چیزی فرستاده نمی‌شود. پیام‌های او همچنان می‌رسد.';
  }

  @override
  String get chatKeepChatting => 'ادامه‌ی گفتگو';

  @override
  String chatNeedsUpdateToChat(Object name) {
    return '⁨$name⁩ برای ادامه‌ی گفتگو باید Kryfo را به‌روز کند';
  }

  @override
  String get restoreOlderTitle => 'برخی گفتگوها متوقف می‌شوند';

  @override
  String restoreOlderOne(Object name) {
    return '⁨$name⁩ از نسخه‌ی قدیمی‌تر Kryfo استفاده می‌کند. گفتگوی شما تا به‌روزرسانی او متوقف می‌ماند.';
  }

  @override
  String restoreOlderTwo(Object first, Object second) {
    return '⁨$first⁩ و ⁨$second⁩ از نسخه‌ی قدیمی‌تر Kryfo استفاده می‌کنند. گفتگوهای شما با آن‌ها تا به‌روزرسانی‌شان متوقف می‌ماند.';
  }

  @override
  String restoreOlderMany(Object first, Object second, int count) {
    return '⁨$first⁩، ⁨$second⁩ و $count نفر دیگر از نسخه‌ی قدیمی‌تر Kryfo استفاده می‌کنند. گفتگوهای شما با آن‌ها تا به‌روزرسانی‌شان متوقف می‌ماند.';
  }

  @override
  String settingsVersionAlpha(String version) {
    return '$version · آلفا';
  }

  @override
  String get settingsDeskInTray => 'در سینی سیستم در حال اجرا';

  @override
  String get settingsDeskWhileOpen => 'تا وقتی Kryfo باز است';

  @override
  String get onboardingDeskRunTitle => 'Kryfo *روشن* می‌ماند.';

  @override
  String get onboardingDeskRunLead => 'پنجره را ببندید و Kryfo در سینی سیستم منتظر می‌ماند.\nپیام‌ها همچنان می‌رسند.\nهر دو را می‌توانید در تنظیمات، اعلان‌ها تغییر دهید.';

  @override
  String get savedLongPressAnyMessageDesk => 'روی هر پیامی راست‌کلیک کنید و «ذخیره» را انتخاب کنید تا این‌جا بماند.';

  @override
  String get chatFailedTapToRetryDesk => 'ناموفق · برای تلاش دوباره کلیک کنید';

  @override
  String get groupChatTapToRetryDesk => '! برای تکرار کلیک کنید';

  @override
  String get chatDropHereToSend => 'برای فرستادن اینجا رها کنید';

  @override
  String get chatDropHereToAdd => 'برای افزودن اینجا رها کنید';

  @override
  String trayRemove(String name) {
    return 'برداشتن $name';
  }

  @override
  String trayReadyToSend(Object count) {
    return 'آماده فرستادن: $count';
  }

  @override
  String get trayPastedPicture => 'تصویر چسبانده‌شده';

  @override
  String get voiceSeeTranscription => 'دیدن متن';

  @override
  String get voiceTranscribing => 'در حال تبدیل به متن…';

  @override
  String get voiceHideTranscription => 'پنهان کردن';

  @override
  String get voiceShowOriginalOnly => 'فقط متن اصلی';

  @override
  String get voiceCouldNotTranscribe => 'کلمه‌ها تشخیص داده نشد';

  @override
  String get voiceNoSpeech => 'در این پیام صحبتی نیست';

  @override
  String get voiceTxNoMemory => 'الان حافظهٔ آزاد کافی نیست';

  @override
  String get voiceTranscriptLabel => 'متن پیام';

  @override
  String get voiceSettingsTitle => 'تبدیل صدا به متن';

  @override
  String get voiceOnRow => 'تبدیل پیام‌های صوتی به متن';

  @override
  String get voiceOnHint => 'زیر هر پیام صوتی پیشنهاد می‌شود';

  @override
  String get voiceOffDeletes => 'خاموش کردن این، متن‌های ذخیره‌شده را پاک می‌کند.';

  @override
  String get voiceModelTitle => 'مدل گفتار';

  @override
  String voiceModelLine(Object size) {
    return 'یک دانلود حدود $size برای همهٔ زبان‌ها.';
  }

  @override
  String get voiceModelPrivacy => 'از راه Tor دانلود می‌شود و روی همین گوشی می‌ماند. پیام‌های صوتی شما هرگز از آن بیرون نمی‌روند.';

  @override
  String get voiceModelPrivacyDesk => 'از راه Tor دانلود می‌شود و روی همین رایانه می‌ماند. پیام‌های صوتی شما هرگز از آن بیرون نمی‌روند.';

  @override
  String get voiceModelFailNoTor => 'Tor هنوز وصل نشده است. مدل فقط از راه Tor دانلود می‌شود، پس از وصل شدن دوباره امتحان کنید.';

  @override
  String get voiceModelRemoveTitle => 'مدل گفتار حذف شود؟';

  @override
  String get voiceModelRemoveLine => 'متن‌هایی که ساخته شده‌اند می‌مانند. برای متن‌های تازه دوباره به مدل نیاز است.';

  @override
  String get voiceKeptNote => 'متن‌ها رمزگذاری‌شده کنار گفتگوی خود روی همین گوشی می‌مانند و همراه آن پاک می‌شوند.';

  @override
  String get voiceKeptNoteDesk => 'متن‌ها رمزگذاری‌شده کنار گفتگوی خود روی همین رایانه می‌مانند و همراه آن پاک می‌شوند.';

  @override
  String get voiceNotNow => 'فعلاً نه';

  @override
  String get linkCheckWaitLine => 'ارسال منتظر می‌ماند تا پیوند این رایانه تأیید شود.';

  @override
  String get unlinkedTitle => 'این دستگاه جدا شد';

  @override
  String get unlinkedRemovedLine => 'گوشی‌تان آن را از حساب‌تان حذف کرد، پس Kryfo هر چه اینجا نگه داشته بود پاک کرد.';

  @override
  String get unlinkedUnusedLine => '۳۰ روز باز نشد، پس Kryfo هر چه اینجا نگه داشته بود پاک کرد.';

  @override
  String get unlinkedSilentLine => '۳۰ روز هیچ خبری از گوشی‌تان نگرفت، پس Kryfo هر چه اینجا نگه داشته بود پاک کرد.';

  @override
  String get unlinkedClockLine => 'ساعتش به عقب برگردانده شد، پس Kryfo برای امن ماندن گفت‌وگوهایتان هر چه اینجا نگه داشته بود پاک کرد.';

  @override
  String get unlinkedBrokenLine => 'Kryfo نتوانست بفهمد آخرین بار کی باز شده، پس برای امن ماندن گفت‌وگوهایتان هر چه اینجا نگه داشته بود پاک کرد.';

  @override
  String get unlinkedSelfLine => 'خودتان جدایش کردید، پس Kryfo هر چه اینجا نگه داشته بود پاک کرد.';

  @override
  String get unlinkedAgainLine => 'گفت‌وگوهایتان روی گوشی‌تان می‌ماند. برای استفادهٔ دوباره از Kryfo اینجا، این دستگاه را به گوشی‌تان پیوند دهید.';

  @override
  String get unlinkedClose => 'بستن Kryfo';

  @override
  String get devicesLeave => 'جدا کردن این دستگاه';

  @override
  String get devicesLeaveTitle => 'این دستگاه جدا شود؟';

  @override
  String get devicesLeaveLine => 'Kryfo به گوشی‌تان خبر می‌دهد و هر چه اینجا نگه داشته پاک می‌کند. گفت‌وگوهایتان روی گوشی‌تان می‌ماند.';

  @override
  String get devicesLeaveYes => 'جدا کن و پاک کن';

  @override
  String get devicesGoneNotice => 'دستگاه حذف شد';

  @override
  String devicesGoneRemovedLine(Object name, Object date) {
    return '⁨$name⁩ در ⁨$date⁩ از حساب‌تان حذف شد.';
  }

  @override
  String devicesGoneUnusedLine(Object name, Object date) {
    return '⁨$name⁩ ۳۰ روز استفاده نشد، پس در ⁨$date⁩ از حساب‌تان حذف شد.';
  }

  @override
  String devicesGoneItselfLine(Object name, Object date) {
    return '⁨$name⁩ در ⁨$date⁩ خودش جدا شد و هر چه نگه داشته بود پاک کرد.';
  }

  @override
  String get devicesChangedNotice => 'دستگاه‌هایتان تغییر کرد';

  @override
  String get devicesChangedLine => 'برای دیدن تغییرها دستگاه‌های پیوندخورده را باز کنید.';

  @override
  String get devicesUnknownNotice => 'دستگاهی که جای دیگری پیوند خورد';

  @override
  String get devicesUnknownLine => 'نسخهٔ دیگری از Kryfo دستگاهی را به حساب‌تان پیوند داد. این گوشی آن را از فهرست‌تان برداشت.';

  @override
  String get albumPrevious => 'قبلی';

  @override
  String get albumNext => 'بعدی';

  @override
  String get notesHoldHintDesk => 'برای کپی یا حذف، روی یادداشت راست‌کلیک کنید.';

  @override
  String get pinsNothingPinnedHereYetDesk => 'هنوز چیزی این‌جا سنجاق نشده. روی پیامی راست‌کلیک کنید و «سنجاق» را انتخاب کنید تا این‌جا برای همه‌ی اعضای گفت‌وگو بماند.';

  @override
  String get chatGalleryDesk => 'تصویرها';

  @override
  String get groupChatGalleryDesk => 'تصویرها';

  @override
  String get photoChooseDesk => 'انتخاب فایل تصویر';

  @override
  String get wallpaperFromYourPhotosDesk => 'از یک فایل تصویر';

  @override
  String get notificationsSoundAndVibrationDesk => 'صدا';

  @override
  String get notificationsDeskSound => 'صدای اعلان';

  @override
  String get notificationsDeskSoundKryfo => 'صداهای Kryfo';

  @override
  String get notificationsDeskSoundSystem => 'صدای سیستم';

  @override
  String get notificationsPlaySoundHint => 'با هر اعلان روی این رایانه';

  @override
  String bridgesShareBridgeN(String n) {
    return 'اشتراک پل ⁨$n⁩';
  }

  @override
  String get bridgesShareThisBridge => 'این پل را به اشتراک بگذار';

  @override
  String get bridgesShareItPrivately => 'آن را خصوصی و با کسانی که به آن‌ها اعتماد داری به اشتراک بگذار. پلی که در صفحه‌های عمومی نیاید، مدت بیشتری کار می‌کند.';

  @override
  String get bridgesCopyBridge => 'کپی پل';

  @override
  String get bridgesBridgeCopied => 'پل کپی شد';

  @override
  String get bridgesSendBridgeTo => 'فرستادن پل به';

  @override
  String get linkedAddOnPhone => 'افراد را از روی گوشی‌تان اضافه کنید. اینجا هم نشان داده می‌شوند.';

  @override
  String get linkedGroupOnPhone => 'گروه‌ها را از روی گوشی‌تان بسازید. اینجا هم نشان داده می‌شوند.';

  @override
  String get linkedLinkOnPhone => 'این پیوند را روی گوشی‌تان باز کنید.';

  @override
  String get linkedDoOnPhone => 'این کار را روی گوشی‌تان انجام دهید.';

  @override
  String get linkedAskSent => 'به گوشی‌تان فرستاده شد. وقتی گوشی اضافه‌شان کند، اینجا نشان داده می‌شوند.';

  @override
  String linkedAskAdded(String name) {
    return '⁨$name⁩ اکنون در مخاطبان شماست.';
  }

  @override
  String get linkedGroupAskSent => 'به گوشی‌تان فرستاده شد. وقتی گوشی گروه را بسازد، اینجا نشان داده می‌شود.';

  @override
  String get linkedChangeAskSent => 'به گوشی‌تان فرستاده شد. وقتی گوشی تغییر را انجام دهد، اینجا نشان داده می‌شود.';

  @override
  String linkedGroupMade(String name) {
    return '$name حالا در گروه‌های شماست.';
  }

  @override
  String get linkedRemoveOnPhone => 'افراد را از روی گوشی‌تان حذف کنید.';

  @override
  String get groupMadeFromComputer => 'از رایانهٔ شما ساخته شد.';

  @override
  String groupMadeFromNamed(String name) {
    return 'از $name ساخته شد.';
  }

  @override
  String get tipsTitle => 'حمایت از Kryfo';

  @override
  String get tipsHeadline => 'Kryfo را *برای همه رایگان* نگه دارید';

  @override
  String get tipsLine => 'بدون تبلیغ، بدون سرمایه‌گذار، بدون حساب کاربری. انعام به پرداخت هزینه‌ی سرورها و کار روی Kryfo کمک می‌کند.';

  @override
  String get tipsLeave => 'انعام بدهید';

  @override
  String get tipsYours => 'مال شما';

  @override
  String get tipsAsking => 'در حال پرسیدن قیمت‌ها از Google Play';

  @override
  String get tipsBadgeOnly => 'انعام فقط یک نشان هوادار به شما می‌دهد و هیچ چیز دیگری. همه‌چیزِ Kryfo برای همه رایگان می‌ماند، با انعام یا بی انعام.';

  @override
  String get tipsThroughPlay => 'پرداخت از طریق Google Play انجام می‌شود. ما هرگز اطلاعات کارت یا نام شما را نمی‌بینیم.';

  @override
  String get tipsBadgeStays => 'نشان روی همین گوشی می‌ماند. در «من» انتخاب می‌کنید که نمایش داده شود یا نه و مخاطبانتان آن را ببینند یا نه.';

  @override
  String get tipsRestore => 'بازگرداندن نشانم';

  @override
  String get tipsRestoreLine => 'قبلاً انعام داده‌اید؟ نشانتان روی هر گوشی‌ای که با همان حساب Google وارد شده باشد برمی‌گردد.';

  @override
  String tipsRestored(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'نشان هوادار شما برگشت',
        'patron': 'نشان حامی شما برگشت',
        'guardian': 'نشان نگهبان شما برگشت',
        'other': 'نشان هوادار شما برگشت',
      },
    );
    return '$_temp0';
  }

  @override
  String get tipsNothingToRestore => 'این حساب Google هنوز انعامی نداده است';

  @override
  String get tipsUnavailable => 'انعام‌ها از طریق Google Play انجام می‌شوند. به محض اینکه Google Play روی این گوشی کار کند، اینجا نمایش داده می‌شوند.';

  @override
  String get tipsSoon => 'انعام‌ها به‌زودی اینجا باز می‌شوند.';

  @override
  String get tipsPending => 'Google Play هنوز در حال تکمیل پرداخت شماست. نشانتان به محض انجام پرداخت می‌رسد.';

  @override
  String get tipsFailed => 'Google Play پرداخت را تمام نکرد. کمی بعد دوباره امتحان کنید.';

  @override
  String get tipsThanks => 'ممنونیم';

  @override
  String tipsGranted(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'حالا نشان هوادار را دارید. چیز دیگری باز نمی‌کند: همه‌چیزِ Kryfo برای همه رایگان می‌ماند.',
        'patron': 'حالا نشان حامی را دارید. چیز دیگری باز نمی‌کند: همه‌چیزِ Kryfo برای همه رایگان می‌ماند.',
        'guardian': 'حالا نشان نگهبان را دارید. چیز دیگری باز نمی‌کند: همه‌چیزِ Kryfo برای همه رایگان می‌ماند.',
        'other': 'حالا نشان هوادار را دارید. چیز دیگری باز نمی‌کند: همه‌چیزِ Kryfo برای همه رایگان می‌ماند.',
      },
    );
    return '$_temp0';
  }

  @override
  String tipsKept(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'ممنون بابت انعام. نشان هوادار شما که بالاتر است می‌ماند.',
        'patron': 'ممنون بابت انعام. نشان حامی شما که بالاتر است می‌ماند.',
        'guardian': 'ممنون بابت انعام. نشان نگهبان شما که بالاتر است می‌ماند.',
        'other': 'ممنون بابت انعام. نشان هوادار شما که بالاتر است می‌ماند.',
      },
    );
    return '$_temp0';
  }

  @override
  String get tipsProfileCard => 'انعام بدهید تا Kryfo مستقل بماند';

  @override
  String chatDeviceLinked(Object name) {
    return '⁨$name⁩ یک دستگاه تازه پیوند داد';
  }

  @override
  String chatDeviceRemoved(Object name) {
    return '⁨$name⁩ یک دستگاه را برداشت';
  }

  @override
  String chatDeviceListUnchecked(Object name) {
    return 'بررسی فهرست دستگاه‌های ⁨$name⁩ ممکن نشد';
  }

  @override
  String get notesDropToKeep => 'برای نگه داشتن اینجا رها کنید';

  @override
  String get notesKeepAnything => 'نوشته‌ها، عکس‌ها و فایل‌ها را اینجا نگه دارید. روی همه‌ی دستگاه‌هایتان دیده می‌شوند.';

  @override
  String get notesGoneEverywhere => 'برای همیشه از همه‌ی دستگاه‌هایتان پاک می‌شود.';

  @override
  String get notesDeleteAllEverywhere => 'همه‌ی یادداشت‌ها برای همیشه از همه‌ی دستگاه‌هایتان پاک می‌شوند.';

  @override
  String get notesDeleteAllHereOnly => 'همه‌ی یادداشت‌ها فقط از این دستگاه پاک می‌شوند. گوشی‌تان آن‌ها را نگه می‌دارد.';

  @override
  String get notesAddItem => 'افزودن عکس یا فایل';

  @override
  String get notesVoiceNotKept => 'پیام صوتی شما نگه داشته نشد';

  @override
  String get handleOlderKryfo => 'از نسخهٔ قدیمی‌تر Kryfo استفاده می‌کنند. بخواهید به‌روز کنند، بعد اضافه‌شان کنید.';

  @override
  String groupMemberNeedsUpdate(Object name) {
    return '⁨$name⁩ از نسخهٔ قدیمی‌تر Kryfo استفاده می‌کند. برای گرفتن پیام‌ها در اینجا باید آن را به‌روز کند.';
  }

  @override
  String get groupMembersNeedUpdate => 'بعضی از اعضا از نسخهٔ قدیمی‌تر Kryfo استفاده می‌کنند. برای گرفتن پیام‌ها در اینجا باید آن را به‌روز کنند.';

  @override
  String get onboardingAlwaysOnNotice => 'اندروید یک اعلان بی‌صدای ماندگار لازم دارد تا پیام‌ها وقتی Kryfo بسته است هم برسند.';

  @override
  String get toolsSendToAChat => 'فرستادن به یک گفت‌وگو';

  @override
  String get toolsOneFileAtATime => 'هر بار یک فایل';

  @override
  String get toolsLockThisFile => 'قفل کردن این فایل';

  @override
  String get toolsLockThisFileLine => 'Kryfo می‌تواند آن را با گذرواژه قفل کند تا فقط کسی که آن را می‌داند بازش کند.';

  @override
  String get toolsDropHere => 'یک فایل را اینجا رها کنید تا در یک ابزار باز شود';

  @override
  String get toolsCopyPicture => 'کپی تصویر';

  @override
  String get toolsPictureCopied => 'تصویر کپی شد';

  @override
  String get toolsCouldNotCopy => 'تصویر کپی نشد';

  @override
  String get cleanNotYetHere => 'این تصویر هنوز این‌جا تمیز نمی‌شود';

  @override
  String get cleanNotYetHereLine => 'به‌روزرسانی بعدی تصویرهایی مثل این را روی رایانه هم تمیز می‌کند. تصویرتان دقیقاً همان‌طور که بود مانده است.';

  @override
  String get deskLinkRowHint => 'Kryfo گوشی‌تان را اینجا به کار ببرید';

  @override
  String get deskLinkHead => 'Kryfo گوشی‌تان را اینجا به کار ببرید';

  @override
  String get deskLinkLine => 'این رایانه از آن پس گفت‌وگوها و مخاطبان گوشی‌تان را نشان می‌دهد و از طرف شما می‌فرستد.';

  @override
  String get deskLinkGoesTitle => 'اول، این رایانه پاک می‌شود';

  @override
  String get deskLinkGoesLine => 'هویت خودش، گفت‌وگوها و مخاطبانش روی این رایانه حذف می‌شوند. گفت‌وگوهای پنهان، فریب و یادداشت برای خود هم می‌روند. فایل‌هایی که در پوشه‌های خودتان ذخیره کرده‌اید می‌مانند.';

  @override
  String get deskLinkBackupRow => 'اول پشتیبان بگیرید';

  @override
  String get deskLinkBackupHint => 'گفت‌وگوهای این رایانه را در یک فایل نگه می‌دارد، با عبارت عبوری از ۱۲ کاراکتر یا بیشتر';

  @override
  String get deskLinkConfirmLine => 'هویت و گفت‌وگوهای این رایانه پاک می‌شوند. بعد Kryfo دوباره با کدی برای اسکن باز می‌شود.';

  @override
  String get deskLinkConfirmYes => 'پاک کن و پیوند بده';

  @override
  String get deskLinkReplace => 'جایگزینی هویت این رایانه';

  @override
  String get deskLinkErasing => 'در حال پاک کردن این رایانه';

  @override
  String get deskLinkErasingLine => 'Kryfo تا لحظه‌ای دیگر دوباره با کدی برای اسکن باز می‌شود.';

  @override
  String get deskLinkNotStarted => 'پیوند شروع نشد. بعداً دوباره امتحان کنید.';

  @override
  String get settingsLinkedToYourPhone => 'به گوشی‌تان پیوند خورده';

  @override
  String get settingsLinkedPhoneHint => 'نسخه‌های پشتیبان و دعوت‌ها روی گوشی می‌مانند';

  @override
  String get settingsUnlinkComputer => 'جدا کردن این رایانه';

  @override
  String get settingsUnlinkComputerTitle => 'این رایانه جدا شود؟';

  @override
  String get settingsUnlinkComputerLine => 'گفت‌وگوهای روی این رایانه حذف می‌شوند. گوشی‌تان همه چیز را نگه می‌دارد.';

  @override
  String get metaReaderColourProfileName => 'نام نمایه‌ی رنگ';

  @override
  String get cleanPixelMarksStay => 'نشانه‌هایی که در خود پیکسل‌ها پنهان‌اند، مثل واترمارک‌های پنهان سازنده‌های تصویر، و هر چه در تصویر دیده می‌شود، همان‌طور می‌مانند.';

  @override
  String translateOfferDownload(Object language, Object size) {
    return '$language دانلود شود ($size)؟';
  }

  @override
  String translateLineDownloading(Object language) {
    return 'در حال دانلود $language…';
  }

  @override
  String translateLineWaitsWifi(Object language) {
    return 'در انتظار Wi-Fi برای دانلود $language';
  }

  @override
  String translateLineNotYet(Object language) {
    return 'ترجمهٔ پیام از $language هنوز در دسترس نیست';
  }

  @override
  String get translateWaitsWifi => 'در انتظار Wi-Fi. همین که این گوشی به Wi-Fi وصل شود، دانلود خودش شروع می‌شود.';

  @override
  String get translateWaitsWifiDesk => 'در انتظار Wi-Fi. همین که این رایانه به Wi-Fi وصل شود، دانلود خودش شروع می‌شود.';

  @override
  String get translateWaitsWifiShort => 'در انتظار Wi-Fi';

  @override
  String get translateWaitingTor => 'در انتظار Tor';

  @override
  String get translateStalled => 'یک دقیقه است که چیزی نرسیده. همچنان در حال تلاش.';

  @override
  String translatePackLineTwo(Object language, Object other, Object size) {
    return 'پیام‌ها روی همین گوشی ترجمه می‌شوند و هرگز از آن بیرون نمی‌روند. برای این کار بسته‌های زبان $language و $other لازم است، روی هم حدود $size، که یک بار از راه Tor دانلود می‌شوند.';
  }

  @override
  String translatePackLineTwoDesk(Object language, Object other, Object size) {
    return 'پیام‌ها روی همین رایانه ترجمه می‌شوند و هرگز از آن بیرون نمی‌روند. برای این کار بسته‌های زبان $language و $other لازم است، روی هم حدود $size، که یک بار از راه Tor دانلود می‌شوند.';
  }

  @override
  String translatePackLineTwoFast(Object language, Object other, Object size) {
    return 'پیام‌ها روی همین گوشی ترجمه می‌شوند و هرگز از آن بیرون نمی‌روند. برای این کار بسته‌های زبان $language و $other لازم است، روی هم حدود $size، که یک بار از سرور ما دانلود می‌شوند.';
  }

  @override
  String translatePackLineTwoFastDesk(Object language, Object other, Object size) {
    return 'پیام‌ها روی همین رایانه ترجمه می‌شوند و هرگز از آن بیرون نمی‌روند. برای این کار بسته‌های زبان $language و $other لازم است، روی هم حدود $size، که یک بار از سرور ما دانلود می‌شوند.';
  }

  @override
  String get translateLanguagesHint => 'هر کدام یک بار دانلود می‌شود و بعد روی همین گوشی ترجمه می‌کند';

  @override
  String get translateLanguagesHintDesk => 'هر کدام یک بار دانلود می‌شود و بعد روی همین رایانه ترجمه می‌کند';

  @override
  String get translateSuggested => 'پیشنهادی';

  @override
  String get translateMoreLanguages => 'زبان‌های دیگر';

  @override
  String get translateWaysBoth => 'از انگلیسی و به انگلیسی';

  @override
  String get translateWaysInto => 'فقط به انگلیسی ترجمه می‌کند';

  @override
  String get translateWaysFrom => 'فقط از انگلیسی ترجمه می‌کند';

  @override
  String get translateGet => 'دانلود';

  @override
  String get translateRemove => 'برداشتن';

  @override
  String translateRemoveTitle(Object language) {
    return '$language برداشته شود؟';
  }

  @override
  String translateRemoveLine(Object size) {
    return 'این کار $size جا آزاد می‌کند. ترجمه‌هایی که با آن ذخیره شده‌اند هم پاک می‌شوند. هر وقت بخواهید می‌توانید دوباره دانلودش کنید.';
  }

  @override
  String get translateResumeShort => 'ادامه';

  @override
  String get translateTagApp => 'زبان برنامه';

  @override
  String get translateTagRead => 'آن را می‌خوانید';

  @override
  String get chatInboxAnswerFromPhone => 'به این گفتگو از گوشی خود پاسخ دهید.';

  @override
  String get chatInboxSendsWhenPhoneOnline => 'وقتی گوشی‌تان آنلاین شود فرستاده می‌شود.';

  @override
  String get chatInboxFilesFromPhone => 'فایل‌ها را از گوشی خود بفرستید.';

  @override
  String get devicesManyAnswersNotice => 'رایانه‌تان را بررسی کنید';

  @override
  String devicesManyAnswersLine(String name, String count) {
    return '$name خواست در یک ساعت بیش از $count پاسخ بفرستد. اگر شما نبودید، آن را بردارید.';
  }

  @override
  String devicesManyDeletesLine(String name, String count) {
    return '$name خواست در یک ساعت بیش از $count پیام شما را پاک کند. اگر شما نبودید، آن را بردارید.';
  }

  @override
  String get fileViewInKryfo => 'دیدن در Kryfo';

  @override
  String get fileOpenWith => 'باز کردن با…';

  @override
  String get fileOpenWithNote => 'برنامه دیگر می‌تواند این فایل را ببیند. Kryfo تا آن موقع آن را رمزگذاری‌شده نگه می‌دارد.';

  @override
  String get fileOtherAppKeepsCopy => 'برنامه دیگر یک نسخه از آن را نگه می‌دارد.';

  @override
  String fileFrom(String name) {
    return 'از $name';
  }

  @override
  String fileLines(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n خط',
      one: '$n خط',
    );
    return '$_temp0';
  }

  @override
  String get fileNotWords => 'این فایل متن نیست. می‌توانید آن را ذخیره کنید یا با برنامه دیگری باز کنید.';

  @override
  String fileShowsFirst(String size) {
    return 'اینجا $size اول نمایش داده می‌شود. برای خواندن همه، فایل را ذخیره کنید.';
  }

  @override
  String filePages(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n صفحه',
      one: '$n صفحه',
    );
    return '$_temp0';
  }

  @override
  String filePageOf(String page, String total) {
    return '$page / $total';
  }

  @override
  String filePage(String page) {
    return 'صفحه $page';
  }

  @override
  String get fileSearchIn => 'جستجو در فایل';

  @override
  String get fileSearchHint => 'یافتن واژه‌ها در این PDF';

  @override
  String get fileCopyOutside => 'یک نسخه بیرون از Kryfo ذخیره می‌شود.';

  @override
  String fileSheets(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n برگه',
      one: '$n برگه',
    );
    return '$_temp0';
  }

  @override
  String fileSlides(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n اسلاید',
      one: '$n اسلاید',
    );
    return '$_temp0';
  }

  @override
  String get fileFindHint => 'جستجو در این فایل';

  @override
  String fileTableRows(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n ردیف',
      one: '$n ردیف',
    );
    return '$_temp0';
  }

  @override
  String get fileShowTable => 'نمایش به‌صورت جدول';

  @override
  String get fileShowText => 'نمایش به‌صورت متن';

  @override
  String fileTableRow(String n) {
    return 'ردیف $n';
  }

  @override
  String fileTableShowsRows(String n) {
    return 'اینجا $n ردیف اول نمایش داده می‌شود. برنامه دیگری می‌تواند همه را باز کند.';
  }

  @override
  String fileTableShowsColumns(String n) {
    return 'اینجا $n ستون اول نمایش داده می‌شود. برنامه دیگری می‌تواند همه را باز کند.';
  }

  @override
  String get filePictureNotHere => 'Kryfo نمی‌تواند این تصویر را اینجا نمایش دهد. می‌توانید آن را ذخیره کنید یا با برنامه دیگری باز کنید.';

  @override
  String get fileSvgSimple => 'به شکلی ساده نمایش داده می‌شود. برنامه دیگری همه جزئیات را نشان می‌دهد.';

  @override
  String get fileZoomIn => 'بزرگ‌نمایی';

  @override
  String get fileZoomOut => 'کوچک‌نمایی';

  @override
  String get filePdfLocked => 'این PDF رمز دارد. برای خواندن، آن را با برنامه دیگری باز کنید.';

  @override
  String get filePdfUnreadable => 'Kryfo نمی‌تواند این PDF را نمایش دهد. می‌توانید آن را ذخیره کنید یا با برنامه دیگری باز کنید.';

  @override
  String get soundOpenPlayer => 'پخش‌کننده را باز می‌کند';

  @override
  String get soundSpeed => 'سرعت پخش';

  @override
  String get soundClosePlayer => 'بستن پخش‌کننده';

  @override
  String get soundPlayingInKryfo => 'در حال پخش در Kryfo';

  @override
  String get soundBack15 => '۱۵ ثانیه عقب';

  @override
  String get soundForward15 => '۱۵ ثانیه جلو';

  @override
  String get soundRepeat => 'تکرار';

  @override
  String get soundUpNext => 'بعدی';

  @override
  String soundVoiceFrom(String name) {
    return 'پیام صوتی از $name';
  }

  @override
  String get sendSheetTo => 'ارسال به';

  @override
  String get sendSheetCleaned => 'پیش از ارسال پاک‌سازی می‌شود';

  @override
  String get sendSheetCleanedSome => 'عکس‌ها و ویدیوها پاک‌سازی می‌شوند';

  @override
  String get sendSheetFiles => 'فایل‌ها';

  @override
  String get sendSheetRecent => 'اخیر';

  @override
  String get sendSheetChoosePhotos => 'انتخاب عکس و ویدیو';

  @override
  String get sendSheetBrowseFiles => 'مرور همه فایل‌های این گوشی';

  @override
  String get sendSheetNoRecent => 'فایل‌هایی که در گفتگوهایتان می‌فرستید و می‌گیرید اینجا نشان داده می‌شوند.';

  @override
  String sendSheetChosen(String n) {
    return 'انتخاب‌شده، شماره $n';
  }

  @override
  String get sendSheetAsFile => 'ارسال به‌صورت فایل';

  @override
  String get sendSheetAsFileLine => 'کیفیت اصلی، بدون فشرده‌سازی';

  @override
  String sendSheetSend(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ارسال $n',
    );
    return '$_temp0';
  }

  @override
  String sharedWith(String name) {
    return 'مشترک با $name';
  }

  @override
  String sharedIn(String name) {
    return 'مشترک در $name';
  }

  @override
  String get sharedTabMedia => 'رسانه';

  @override
  String get sharedTabFiles => 'فایل‌ها';

  @override
  String get sharedTabVoice => 'صدا';

  @override
  String get sharedTabLinks => 'پیوندها';

  @override
  String get sharedNoPhotos => 'عکس‌هایی که در این گفتگو فرستاده می‌شوند اینجا نشان داده می‌شوند.';

  @override
  String get sharedNoFiles => 'فایل‌هایی که در این گفتگو فرستاده می‌شوند اینجا نشان داده می‌شوند.';

  @override
  String get sharedNoVoice => 'پیام‌های صوتی این گفتگو اینجا نشان داده می‌شوند.';

  @override
  String get sharedNoLinks => 'پیوندهایی که در این گفتگو فرستاده می‌شوند اینجا نشان داده می‌شوند.';

  @override
  String get sharedYourVoice => 'پیام صوتی شما';

  @override
  String get sharedOpensLink => 'پیوند را در برنامه‌ای دیگر باز می‌کند';

  @override
  String voiceSpeedLabel(String speed) {
    return '${speed}x';
  }

  @override
  String voiceSpeedA11y(String speed) {
    return 'سرعت پخش $speed';
  }

  @override
  String voiceSeekValue(String at, String total) {
    return '$at از $total';
  }

  @override
  String get chatReactHeart => 'واکنش با قلب';

  @override
  String get homeDraftLabel => 'پیش‌نویس:';

  @override
  String homeDraftA11y(String text) {
    return 'پیش‌نویس: $text';
  }

  @override
  String handleSuggestFree(String handle) {
    return '@$handle آزاد است، از آن استفاده کن';
  }

  @override
  String get notifRequestsChannel => 'درخواست‌های پیام';

  @override
  String get notifRequestsChannelLine => 'نخستین پیام‌ها از کسانی که هنوز اضافه نکرده‌ای';

  @override
  String get notifRequestPopups => 'پاپ‌آپ برای درخواست‌های پیام';

  @override
  String get notifRequestPopupsHint => 'روشن: درخواست تازه با صدا نمایش داده می‌شود. خاموش: بی‌صدا در اعلان‌هایت می‌ماند.';

  @override
  String homeGroupLine(String name, String preview) {
    return '$name: ⁨$preview⁩';
  }

  @override
  String get bannerOpen => 'باز کردن گفتگو';

  @override
  String bannerOpenWith(String name) {
    return 'باز کردن گفتگو با $name';
  }

  @override
  String bannerNewMessages(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString پیام تازه',
    );
    return '$_temp0';
  }

  @override
  String get composerSendSilent => 'ارسال بی‌صدا';

  @override
  String get composerSendHoldHint => 'برای گزینه‌های بیشتر نگه دارید';

  @override
  String get homeGroupShotsLine => 'پیام';

  @override
  String get autoGetFilesWait => 'فایل‌ها وقتی رویشان بزنی دانلود می‌شوند.';

  @override
  String fileSetGetAll(String size) {
    return 'دریافت همه · $size';
  }

  @override
  String fileSetGetting(String done, String total) {
    return 'در حال دریافت $done از $total';
  }

  @override
  String fileUntil(String date) {
    return 'تا $date';
  }

  @override
  String trayToSend(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n برای ارسال',
    );
    return '$_temp0';
  }

  @override
  String get trayHint => 'برای تغییر نام، فایل را نگه دار. هر فایل پیش از ارسال پاک‌سازی می‌شود.';

  @override
  String get trayHintSome => 'برای تغییر نام، فایل را نگه دار. عکس‌ها و ویدیوها پاک‌سازی می‌شوند. فایل‌های دیگر همان‌طور که هستند فرستاده می‌شوند.';

  @override
  String get trayTimeSoon => 'کمتر از یک دقیقه از طریق Tor';

  @override
  String trayTimeMinutes(String n) {
    return 'حدود $n دقیقه از طریق Tor';
  }

  @override
  String get trayTimeSoonDirect => 'کمتر از یک دقیقه';

  @override
  String trayTimeMinutesDirect(String n) {
    return 'حدود $n دقیقه';
  }

  @override
  String get torNeedsTrying => 'به اتصال Tor نیاز دارد، در حال تلاش…';

  @override
  String trayMost(String size) {
    return 'تا $size برای هر فایل';
  }

  @override
  String get trayRenameHint => 'برای تغییر نام نگه دار';

  @override
  String get trayRenameTitle => 'تغییر نام فایل';

  @override
  String get traySpoiler => 'پنهان';

  @override
  String get filesSearchHint => 'جست‌وجوی فایل با نام';

  @override
  String get filesClearSearch => 'پاک کردن جست‌وجو';

  @override
  String get filesAllTypes => 'همه نوع‌ها';

  @override
  String get filesTypeTitle => 'نمایش فایل‌های از نوع';

  @override
  String get filesTypeDocs => 'اسناد';

  @override
  String get filesTypeCode => 'کد و متن';

  @override
  String get filesTypeAudio => 'صدا';

  @override
  String get filesTypeVideo => 'ویدیوها';

  @override
  String get filesTypeArchives => 'فایل‌های فشرده';

  @override
  String get filesTypeOther => 'فایل‌های دیگر';

  @override
  String get filesFromAnyone => 'از همه';

  @override
  String filesFrom(String name) {
    return 'از: $name';
  }

  @override
  String get filesFromTitle => 'نمایش فایل‌های';

  @override
  String get filesSomeone => 'یک عضو';

  @override
  String get filesNewest => 'جدیدترین';

  @override
  String get filesOldest => 'قدیمی‌ترین';

  @override
  String get filesLargest => 'بزرگ‌ترین';

  @override
  String get filesOrderTitle => 'مرتب‌سازی فایل‌ها بر اساس';

  @override
  String get filesOnPhone => 'روی این گوشی';

  @override
  String filesCount(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n فایل',
    );
    return '$_temp0';
  }

  @override
  String get filesNoMatch => 'نام یا فیلتر دیگری را امتحان کن.';

  @override
  String get filesOpen => 'باز کردن';

  @override
  String get filesShowInChat => 'نمایش در گفت‌وگو';

  @override
  String get spoilerLabel => 'عکس پنهان';

  @override
  String get spoilerTapToSee => 'برای دیدن بزن';

  @override
  String get selectStart => 'انتخاب';

  @override
  String get selectDone => 'پایان انتخاب';

  @override
  String selectCount(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n انتخاب شد',
    );
    return '$_temp0';
  }

  @override
  String get filesRemoveDownload => 'حذف فایل دانلودشده';

  @override
  String get filesRemoveDownloadLine => 'این کار فضای آن را روی این گوشی آزاد می‌کند. پیام می‌ماند. فایل دوباره دانلود نمی‌شود: اگر لازمش داری، بخواه دوباره بفرستند.';

  @override
  String get filesRemoveDownloadYes => 'حذف';

  @override
  String get fileNotHere => 'از این گوشی حذف شد';

  @override
  String sendSheetDiscardTitle(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n فایل کنار گذاشته شود؟',
    );
    return '$_temp0';
  }

  @override
  String get sendSheetDiscardLine => 'هنوز چیزی فرستاده نشده.';

  @override
  String get sendSheetDiscard => 'کنار گذاشتن';

  @override
  String get sendSheetKeep => 'نگه دار';

  @override
  String get fileDocUnreadable => 'این سند اینجا نمایش داده نمی‌شود. می‌توانی ذخیره‌اش کنی یا با برنامهٔ دیگری بازش کنی.';

  @override
  String get fileDocCut => 'بقیهٔ این سند برای نمایش اینجا خیلی طولانی است.';

  @override
  String get mediaProgressPreparingNow => 'در حال آماده‌سازی';

  @override
  String get mediaProgressFinishing => 'در حال تکمیل';

  @override
  String archiveMore(String n) {
    return '+ $n مورد دیگر';
  }

  @override
  String archiveUnpacked(String size) {
    return '$size پس از باز کردن';
  }

  @override
  String get archiveProtected => 'محافظت‌شده';

  @override
  String get settingsShareMenu => 'نمایش گفتگوها در منوی اشتراک‌گذاری';

  @override
  String get settingsShareMenuHint => 'هنگام اشتراک‌گذاری از برنامه‌ای دیگر، گفتگوهای اخیرتان با نامشان نمایش داده می‌شوند.';

  @override
  String get settingsShareMenuHintLocked => 'گفتگوهای اخیرتان فقط وقتی Kryfo باز است با نامشان در منوی اشتراک‌گذاری برنامه‌های دیگر نمایش داده می‌شوند.';

  @override
  String get settingsShareMenuDisguised => 'تا وقتی Kryfo نماد دیگری دارد، گفتگوهایتان بیرون از منوی اشتراک‌گذاری می‌مانند.';

  @override
  String get connCheckTitle => 'بررسی اتصال من';

  @override
  String get connCheckLine => 'این همه چیزی است که به اشتراک گذاشته می‌شود: Tor از اینجا چطور بیرون می‌رود، چقدر طول کشید و چه چیزی رد نشد. بدون نشانی IP، بدون مکان، بدون خطوط پل، بدون شناسه دستگاه. تا وقتی خودتان کپی یا ارسالش نکنید، چیزی بیرون نمی‌رود.';

  @override
  String get connCheckEnglish => 'این گزارش به انگلیسی است تا همه‌جا یکسان خوانده شود.';

  @override
  String get connCheckAgain => 'بررسی دوباره';

  @override
  String get connCheckSend => 'ارسال برای Marios';

  @override
  String get storyRow => 'داستانت را بگو';

  @override
  String get storyHint => 'چرا از Kryfo استفاده می‌کنید، با کلمات خودتان. داستان‌ها فقط با رضایت شما به اشتراک گذاشته می‌شوند.';

  @override
  String get storyHintAnon => 'چرا از Kryfo استفاده می‌کنید، با کلمات خودتان. می‌توانید ناشناس بنویسید و داستان‌ها فقط با رضایت شما به اشتراک گذاشته می‌شوند.';

  @override
  String get storyTemplate => 'چرا از Kryfo استفاده می‌کنم:\n\nچه چیزهایی جایی که زندگی می‌کنم مسدود است:\n\nمنطقه (اختیاری):\n';

  @override
  String get chatFindingMessage => 'در حال یافتن پیام';

  @override
  String get chatMessageGone => 'آن پیام دیگر وجود ندارد.';

  @override
  String get gifFavTab => 'برگزیده‌ها';

  @override
  String get gifFavAdd => 'افزودن به برگزیده‌ها';

  @override
  String get gifFavAdded => 'به برگزیده‌ها افزوده شد';

  @override
  String get gifFavCouldNotAdd => 'افزودن به برگزیده‌ها نشد. دوباره امتحان کنید.';

  @override
  String get gifFavRemove => 'برداشتن از برگزیده‌ها';

  @override
  String get gifFavRemoved => 'از برگزیده‌ها برداشته شد';

  @override
  String get gifFavEdit => 'ویرایش برگزیده‌ها';

  @override
  String get gifFavEditTitle => '*برگزیده‌های* شما';

  @override
  String get gifFavEditHint => 'برای تغییر ترتیب، نگه دارید و بکشید. برای برداشتن، روی ضربدر بزنید.';

  @override
  String get gifFavKept => 'رمزگذاری‌شده روی این گوشی نگه داشته می‌شود. بدون جستجوی GIF هم کار می‌کند.';

  @override
  String get gifFavKeptDesk => 'رمزگذاری‌شده روی این رایانه نگه داشته می‌شود. بدون جستجوی GIF هم کار می‌کند.';

  @override
  String get gifFavEmptyTitle => 'هنوز برگزیده‌ای نیست';

  @override
  String get gifFavEmptyLine => 'برای افزودن به اینجا، یک GIF را در گفتگو یا در GIFها نگه دارید.';

  @override
  String get gifFavMoveEarlier => 'جابه‌جایی به قبل';

  @override
  String get gifFavMoveLater => 'جابه‌جایی به بعد';

  @override
  String gifFavTileA11y(String number) {
    return 'GIF برگزیده $number';
  }

  @override
  String get groupPhotoRowHint => 'همه اعضای گروه آن را می‌بینند';

  @override
  String get groupPhotoYouChanged => 'عکس گروه را عوض کردید';

  @override
  String groupPhotoTheyChanged(String name) {
    return '⁨$name⁩ عکس گروه را عوض کرد';
  }

  @override
  String get groupPhotoYouRemoved => 'عکس گروه را برداشتید';

  @override
  String groupPhotoTheyRemoved(String name) {
    return '⁨$name⁩ عکس گروه را برداشت';
  }

  @override
  String get docTraceNames => 'نام نویسندگان';

  @override
  String get docTraceDates => 'تاریخ‌ها';

  @override
  String get docTraceApp => 'نام برنامه و دستگاه';

  @override
  String get docTraceHistory => 'تاریخچهٔ ویرایش';

  @override
  String get docTracePaths => 'مسیر پوشه‌ها';

  @override
  String get docTracePreview => 'تصویر پیش‌نمایش';

  @override
  String get docTraceTags => 'اطلاعات آهنگ';

  @override
  String get docTracePhotoDetails => 'اطلاعات عکس‌ها';

  @override
  String get docTraceOther => 'جزئیات پنهان دیگر';

  @override
  String get docListSep => '، ';

  @override
  String docCleanedLine(String list) {
    return 'پیش از فرستادن تمیز شد: $list';
  }

  @override
  String get docSendAsItIsTitle => 'همان‌طور که هست فرستاده شود؟';

  @override
  String get docCantCleanLine => 'Kryfo نمی‌تواند این فایل را تمیز کند. همان‌طور که هست فرستاده می‌شود.';

  @override
  String get docCantCleanLocked => 'با رمز محافظت شده است، پس Kryfo نمی‌تواند آن را تمیز کند. همان‌طور که هست فرستاده می‌شود.';

  @override
  String get docCantCleanSigned => 'امضا شده است و تمیز کردنش امضا را می‌شکند. همان‌طور که هست فرستاده می‌شود.';

  @override
  String get docCantCleanPhoto => 'Kryfo نمی‌تواند این عکس را تمیز کند. همان‌طور که هست فرستاده می‌شود.';

  @override
  String get docSendAsItIs => 'همان‌طور که هست بفرست';

  @override
  String get deskBarMinimize => 'کوچک کردن';

  @override
  String get deskBarMaximize => 'بزرگ کردن';

  @override
  String get deskBarRestore => 'بازگردانی اندازه';

  @override
  String get appearanceSystemBar => 'استفاده از نوار عنوان سیستم';

  @override
  String get appearanceSystemBarHint => 'از اجرای بعدی Kryfo اعمال می‌شود';

  @override
  String get reactHeart => 'قلب';

  @override
  String get reactThumbsUp => 'لایک';

  @override
  String get reactLaughing => 'خنده';

  @override
  String get reactSurprised => 'تعجب';

  @override
  String get reactSad => 'غم';

  @override
  String get reactFire => 'آتش';

  @override
  String get reactFokia => 'Fokia';

  @override
  String reactYours(String name) {
    return '$name، واکنش شما';
  }

  @override
  String get reactHoldHint => 'پخش جلوه بزرگ';

  @override
  String reactChipYours(String name, String count) {
    return '$name، $count، شامل واکنش شما. برای برداشتن بزنید';
  }

  @override
  String reactChipTheirs(String name, String count) {
    return '$name، $count. برای افزودن واکنش خود بزنید';
  }

  @override
  String get fmtBarLabel => 'قالب‌بندی';

  @override
  String get fmtBold => 'پررنگ';

  @override
  String get fmtItalic => 'کج';

  @override
  String get fmtUnderline => 'زیرخط';

  @override
  String get fmtStrike => 'خط‌خورده';

  @override
  String get fmtCode => 'کد';

  @override
  String get fmtSpoiler => 'اسپویلر';

  @override
  String get fmtLink => 'پیوند';

  @override
  String get fmtQuote => 'نقل‌قول';

  @override
  String get fmtList => 'فهرست';

  @override
  String get fmtLinkHint => 'پیوندی را بچسبانید یا بنویسید';

  @override
  String get fmtLinkAdd => 'افزودن پیوند';

  @override
  String get fmtLinkCancel => 'کلمات را همین‌طور نگه دارید';

  @override
  String get fmtLinkSheetTitle => 'این پیوند باز شود؟';

  @override
  String fmtLinkSheetLine(String words) {
    return 'متن می‌گوید «$words». مقصد واقعی آن این است:';
  }

  @override
  String get fmtLinkOpen => 'باز کردن';

  @override
  String get fmtLinkCopy => 'کپی نشانی';

  @override
  String get fmtLinkCopied => 'نشانی کپی شد';

  @override
  String get fmtSpoilerHidden => 'کلمات پنهان، برای نمایش بزنید';

  @override
  String get fmtCodeLabel => 'کد';

  @override
  String get fmtCopy => 'کپی';

  @override
  String get fmtCopied => 'کپی شد';

  @override
  String get fmtCopyCode => 'کپی کد';

  @override
  String get reactHoldPill => 'برای جلوه بزرگ، ❤️ 🔥 😂 یا Fokia را نگه دارید';

  @override
  String get fmtTipLead => 'متن را برای قالب‌بندی انتخاب کنید، یا بنویسید';

  @override
  String get fmtTipSamples => '**پررنگ** _کج_ ||پنهان||';

  @override
  String get backupTipPill => 'هر از گاهی یک نسخه‌ی پشتیبان بگیرید، برای وقتی که اتفاقی بیفتد';

  @override
  String get linkCheckPillChecking => 'در حال بررسی پیوند…';

  @override
  String get linkCheckPillRetrying => 'بررسی نشد، تلاش دوباره';

  @override
  String get sendSheetOpenInGallery => 'باز کردن در گالری';

  @override
  String get pickNotOnPhone => 'هیچ عکسی نرسید. اگر فقط در فضای ابری است، اول آن را در Google Photos باز کنید.';

  @override
  String get settingsBlockAi => 'جلوگیری از هوش مصنوعی و اسکرین‌شات';

  @override
  String get settingsBlockAiLine => 'جلوی اسکرین‌شات را می‌گیرد و نمی‌گذارد Gemini و دستیارهای دیگر Kryfo را بخوانند.';

  @override
  String get settingsBlockAiLineDesk => 'جلوی اسکرین‌شات و ضبط صفحه از پنجره‌ی Kryfo را می‌گیرد و آن را از Windows Recall دور نگه می‌دارد.';

  @override
  String get shareOfflineRow => 'هم‌رسانی Kryfo بدون اینترنت';

  @override
  String get shareOfflineRowHint => 'اینترنت لازم نیست';

  @override
  String get shareNoKryfoYet => 'هنوز Kryfo ندارند؟';

  @override
  String get shareGiveOffline => 'بدون اینترنت به آن‌ها بدهید، از گوشی به گوشی';

  @override
  String get sharePickTitle => 'هم‌رسانی Kryfo';

  @override
  String get sharePickHead => 'اینترنت نیست؟\n*دست به دست کنید.*';

  @override
  String get sharePickLine => 'Kryfo را به کسی که کنارتان است بدهید. بدون فروشگاه برنامه، بدون اینترنت، بدون واسطه.';

  @override
  String get shareHow => 'روش';

  @override
  String get sharePhoneToPhone => 'از گوشی به گوشی';

  @override
  String get shareBest => 'بهترین';

  @override
  String get sharePhoneHint => 'گوشی شما یک Wi-Fi کوچک می‌سازد. آن‌ها اسکن می‌کنند و دانلود می‌کنند.';

  @override
  String get sharePhoneHintOwn => 'هات‌اسپات خود را روشن کنید. آن‌ها اسکن می‌کنند و دانلود می‌کنند.';

  @override
  String get shareSendFileHint => 'Quick Share، بلوتوث یا هر برنامه‌ای';

  @override
  String get shareUsb => 'ذخیره روی فلش USB یا کارت SD';

  @override
  String get shareUsbHint => 'برای کسی که بعدا می‌بینید';

  @override
  String get shareYourWords => '۴ واژه‌ی Kryfo شما';

  @override
  String get shareTheirsShowSame => 'Kryfo آن‌ها پس از نصب همین ۴ واژه را نشان می‌دهد.';

  @override
  String sharePickFoot(String version, String size) {
    return 'Kryfo ⁨$version⁩ · ⁨$size⁩ · برای گوشی‌های Android. آیفون فقط از App Store نصب می‌کند.';
  }

  @override
  String shareMb(int mb) {
    final intl.NumberFormat mbNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String mbString = mbNumberFormat.format(mb);

    return '⁨$mbString⁩ مگابایت';
  }

  @override
  String get shareStepOneTheirs => 'گام ۱ از ۲ · گوشی آن‌ها';

  @override
  String get shareMakingWifi => 'در حال ساختن یک Wi-Fi کوچک';

  @override
  String get shareMakingWifiLine => 'فقط برای این گوشی و گوشی آن‌ها. چند ثانیه.';

  @override
  String get shareScanToJoin => 'برای پیوستن به Wi-Fi من اسکن کنید';

  @override
  String get shareQrJoinLabel => 'کد QR برای پیوستن به Wi-Fi';

  @override
  String get shareNetwork => 'شبکه';

  @override
  String get sharePassword => 'گذرواژه';

  @override
  String get shareOnlyTheseTwo => 'فقط برای این گوشی و گوشی آن‌ها. به اینترنت وصل نیست.';

  @override
  String get shareLeftWifi => 'گوشی شما برای این کار از Wi-Fi خودش جدا شد. تا وقتی هم‌رسانی را متوقف کنید، Kryfo از داده‌ی همراه استفاده می‌کند.';

  @override
  String get shareTheyreConnected => 'وصل شدند';

  @override
  String get shareStepOneHotspot => 'گام ۱ از ۲ · هات‌اسپات شما';

  @override
  String get shareTurnOnHotspot => 'هات‌اسپات را روشن کنید';

  @override
  String get shareOwnLine => 'در این نسخه‌ی Android، Kryfo نمی‌تواند خودش Wi-Fi بسازد. فقط یک کلید در تنظیمات است.';

  @override
  String get shareOpenHotspotSettings => 'باز کردن تنظیمات هات‌اسپات';

  @override
  String get shareOwnStep2 => 'هات‌اسپات Wi-Fi را روشن کنید';

  @override
  String get shareOwnStep3 => 'به Kryfo برگردید';

  @override
  String get shareHotspotOn => 'هات‌اسپات شما روشن است';

  @override
  String get shareWaitingHotspot => 'در انتظار هات‌اسپات شما';

  @override
  String get shareOwnJoinLine => 'آن‌ها از تنظیمات Wi-Fi خود، با نام و گذرواژه‌ای که تنظیمات شما نشان می‌دهد، وصل می‌شوند. اگر داده‌ی همراه شما روشن باشد، تا وقتی وصل‌اند می‌توانند از آن استفاده کنند.';

  @override
  String get shareStepTwo => 'گام ۲ از ۲ · دوربین آن‌ها';

  @override
  String get shareScanToDownload => 'برای دانلود اسکن کنید';

  @override
  String get shareQrPageLabel => 'کد QR برای دانلود Kryfo';

  @override
  String shareOrOpen(String link) {
    return 'یا باز کنید: ⁨$link⁩';
  }

  @override
  String get shareWhileOpen => 'این کد تا وقتی این صفحه باز است کار می‌کند.';

  @override
  String shareDownloadsDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'دانلود انجام شد',
      one: 'دانلود انجام شد',
    );
    return '$_temp0';
  }

  @override
  String shareDownloading(int done, int total) {
    final intl.NumberFormat doneNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String doneString = doneNumberFormat.format(done);
    final intl.NumberFormat totalNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'در حال دانلود · ⁨$doneString⁩ از ⁨$totalString⁩ مگابایت';
  }

  @override
  String get shareReadyNext => 'آماده برای نفر بعدی';

  @override
  String get shareWaitingThem => 'در انتظار آن‌ها';

  @override
  String get shareTheirsWillShow => 'Kryfo آن‌ها نشان می‌دهد';

  @override
  String get shareCheckTogether => 'با هم بررسی کنید';

  @override
  String get shareKeepOpen => 'تا کارشان تمام شود این صفحه را باز نگه دارید.';

  @override
  String get shareStop => 'توقف هم‌رسانی';

  @override
  String get shareCheckTitle => 'بررسی ۴ واژه';

  @override
  String get shareSameWords => 'همان *۴ واژه؟*';

  @override
  String get shareSameOk => '۴ واژه کمک می‌کنند جابه‌جایی را تشخیص دهید. برای اطمینان از اصل بودنش، آن را با Wi-Fi خودتان یا با کابل هم‌رسانی کنید.';

  @override
  String get shareSameBad => 'واژه‌های دیگر: بگویید از آن استفاده نکنند و پاکش کنند.';

  @override
  String get shareBackToSharing => 'بازگشت به هم‌رسانی';

  @override
  String get shareDoneHead => 'Kryfo *دست به دست شد*';

  @override
  String shareDoneLine(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '⁨$countString⁩ نفر آن را از شما گرفتند.',
      one: '⁨$countString⁩ نفر آن را از شما گرفت.',
    );
    return '$_temp0 از آن‌ها بخواهید پیش از استفاده ۴ واژه را بررسی کنند.';
  }

  @override
  String get shareDoneOwn => 'هم‌رسانی خاموش است. هات‌اسپات شما هنوز روشن است، وقتی کارتان تمام شد خاموشش کنید.';

  @override
  String get shareNothingKept => 'هیچ چیزی درباره‌ی اینکه چه کسی دانلود کرد نگه داشته نمی‌شود.';

  @override
  String get shareWifiOffKept => 'Wi-Fi کوچک دوباره خاموش است. هیچ چیزی درباره‌ی اینکه چه کسی دانلود کرد نگه داشته نمی‌شود.';

  @override
  String shareCheckVersionLine(String version) {
    return 'روی دستگاه آن‌ها هم باید Kryfo $version نوشته شده باشد. نسخه‌ی قدیمی‌تر؟ از آن‌ها بخواهید پاکش کنند.';
  }

  @override
  String shareRxVersionLine(String version) {
    return 'این نسخه Kryfo $version است. صفحه‌ی دوستتان هم باید همین نسخه را نشان دهد.';
  }

  @override
  String sharePageVersion(String version) {
    return 'این Kryfo $version است. بار اول که باز شود همین نسخه را نشان می‌دهد.';
  }

  @override
  String get sharePageAfter => 'بعد از نصب، فایل دانلودشده را پاک کنید و این Wi-Fi را فراموش کنید.';

  @override
  String get shareDeskOwnUnchecked => 'هنوز با نسخه‌ی رسمی منتشرشده مقایسه نشده. Kryfo وقتی Tor وصل شد بررسی‌اش می‌کند.';

  @override
  String get shareDeskOwnOther => 'با نسخه‌ی رسمی منتشرشده جور نیست، پس Kryfo آن را نمی‌دهد.';

  @override
  String get shareDeskOwnCheckHead => 'Kryfo فقط نصب‌کننده‌هایی را می‌دهد که بررسی کرده است';

  @override
  String get shareWifiOffKryfoKept => 'Wi-Fi کوچک دوباره خاموش است. Kryfo هیچ چیزی درباره‌ی اینکه چه کسی دانلود کرد نگه نمی‌دارد.';

  @override
  String get shareShowMyQr => 'QR من را نشان بده تا من را اضافه کنند';

  @override
  String get shareStopped => 'هم‌رسانی متوقف شد';

  @override
  String get shareStoppedZero => 'این بار کسی دانلود نکرد. Wi-Fi کوچک دوباره خاموش است.';

  @override
  String get shareStoppedZeroOwn => 'این بار کسی دانلود نکرد. هات‌اسپات شما هنوز روشن است، هر وقت خواستید در تنظیمات خاموشش کنید.';

  @override
  String get shareStoppedLeft => 'صفحه‌ی هم‌رسانی بسته شد، پس Kryfo هم‌رسانی را متوقف کرد. دانلودی که در جریان بود ۲ دقیقه فرصت داشت تمام شود.';

  @override
  String get shareStoppedLock => 'Kryfo قفل شد، پس هم‌رسانی متوقف شد. دانلودی که در جریان بود ۲ دقیقه فرصت داشت تمام شود.';

  @override
  String get shareStoppedGuess => 'کسی پیوندهای اشتباه زیادی امتحان کرد، پس Kryfo برای امنیت متوقف شد. برای کد تازه دوباره شروع کنید.';

  @override
  String get shareStartAgain => 'دوباره شروع کنید';

  @override
  String get shareFailedHead => 'گوشی شما Wi-Fi را راه نینداخت';

  @override
  String get shareFailedLine => 'این وقتی پیش می‌آید که هات‌اسپات یا هم‌رسانی Wi-Fi دیگری از قبل روشن باشد. خاموشش کنید و دوباره امتحان کنید.';

  @override
  String get shareFileInstead => 'به جایش فایل برنامه را بفرستید';

  @override
  String shareSignedSize(String size) {
    return '⁨$size⁩ · امضاشده توسط Kryfo';
  }

  @override
  String get shareFileLine => 'Quick Share و بلوتوث بدون اینترنت کار می‌کنند. پس از نصب، با هم ۴ واژه را بررسی کنید.';

  @override
  String get shareChooseApp => 'انتخاب برنامه';

  @override
  String get shareUsbLine => 'فلش را وصل کنید یا کارت را بگذارید، سپس آن را انتخاب کنید. Kryfo فایل برنامه و یادداشتی کوتاه با ۴ واژه را ذخیره می‌کند.';

  @override
  String get shareUsbNoteHint => '۴ واژه و روش بررسی آن‌ها';

  @override
  String get shareChooseWhere => 'انتخاب جا';

  @override
  String get shareUsbPlace => 'فلش یا کارت';

  @override
  String get shareSaveToUsb => 'ذخیره روی USB';

  @override
  String shareCopyingTo(String place) {
    return 'در حال کپی Kryfo روی ⁨$place⁩';
  }

  @override
  String get shareKeepPlugged => 'تا تمام شود وصل نگهش دارید.';

  @override
  String shareSavedTo(String place) {
    return 'ذخیره شد روی *⁨$place⁩*';
  }

  @override
  String get shareSavedLater => 'برای کسی که بعدا آن را می‌گیرد: برنامه را نصب کنید، سپس بررسی کنید که ۴ واژه‌اش با یادداشت یکی باشد.';

  @override
  String shareNoSpace(String place) {
    return 'جای کافی روی ⁨$place⁩ نیست';
  }

  @override
  String shareNoSpaceLine(String need, String free) {
    return 'Kryfo آنجا ⁨$need⁩ لازم دارد. ⁨$free⁩ آزاد است.';
  }

  @override
  String get shareSaveFailed => 'Kryfo نتوانست آنجا ذخیره کند';

  @override
  String get shareSaveFailedLine => 'شاید فلش یا کارت جدا شده. دوباره امتحان کنید یا جای دیگری انتخاب کنید.';

  @override
  String get shareChooseAnother => 'انتخاب جای دیگر';

  @override
  String shareNoteTitle(String version) {
    return 'Kryfo ⁨$version⁩ برای Android';
  }

  @override
  String shareNoteHow(String file) {
    return '⁨$file⁩ را نصب کنید، سپس بازش کنید. Kryfo بار اول ۴ واژه نشان می‌دهد. باید این‌ها باشند:';
  }

  @override
  String get shareNoteSame => 'هر نسخه از F-Droid، GitHub و kryfo.app همین واژه‌ها را نشان می‌دهد. واژه‌های دیگر؟ استفاده نکنید. پاکش کنید.';

  @override
  String shareWordsSaid(String words) {
    return '۴ واژه: ⁨$words⁩';
  }

  @override
  String get sharePageFriend => 'کسی Kryfo را با شما هم‌رسانی می‌کند. اینترنت لازم نیست.';

  @override
  String sharePageDownload(String size) {
    return 'دانلود Kryfo · ⁨$size⁩';
  }

  @override
  String get sharePageForAndroid => 'برای گوشی‌های Android';

  @override
  String get sharePageForAndroidNewer => 'برای گوشی‌های Android. این فایل برای گوشی‌های جدیدتر است. اگر گوشی قدیمی‌تری گفت «برنامه نصب نشد»، بعدا Kryfo را از kryfo.app یا F-Droid بگیرید.';

  @override
  String get sharePageThen => 'بعد';

  @override
  String get sharePageStep1 => 'اگر مرورگر پرسید، «نگه داشتن» را بزنید';

  @override
  String get sharePageStep2 => 'فایل را باز کنید و نصب از این مرورگر را مجاز کنید';

  @override
  String get sharePageStep3 => 'Kryfo را باز کنید و ۴ واژه را با کسی که هم‌رسانی می‌کند بررسی کنید';

  @override
  String get sharePageWordsLabel => 'Kryfo کسی که هم‌رسانی می‌کند این ۴ واژه را نشان می‌دهد';

  @override
  String get sharePageWordsLine => 'Kryfo بار اول که بازش کنید آن‌ها را نشان می‌دهد. واژه‌های دیگر؟ استفاده نکنید. پاکش کنید.';

  @override
  String sharePageVerifier(String start, String end) {
    return 'AppVerifier دارید؟ اثر انگشت با ⁨$start⁩ شروع و با ⁨$end⁩ تمام می‌شود.';
  }

  @override
  String get sharePageIosA => 'این صفحه Kryfo را برای گوشی‌های Android دارد.';

  @override
  String get sharePageIosB => 'آیفون فقط از App Store برنامه نصب می‌کند.';

  @override
  String get shareRxIsReal => 'این Kryfo واقعی است؟';

  @override
  String get shareRxCompare => 'این *۴ واژه* را مقایسه کنید';

  @override
  String get shareRxLine => 'کسی که هم‌رسانی کرد همین ۴ واژه را می‌بیند. این واژه‌ها کمک می‌کنند جابه‌جایی را تشخیص دهید. برای اطمینان از اصل بودنش، آن را با Wi-Fi خود دوستتان یا با کابل بگیرید.';

  @override
  String get shareRxSigned => 'همین واژه‌ها روی هر نسخه‌ی Android از F-Droid، GitHub و kryfo.app';

  @override
  String get shareRxDifferent => 'واژه‌های دیگر؟ استفاده نکنید. پاکش کنید و دوباره Kryfo را بگیرید.';

  @override
  String get shareRxTheyDont => 'یکی نیستند';

  @override
  String get shareRxTheyMatch => 'یکی هستند';

  @override
  String get shareRxWelcome => 'به *Kryfo* خوش آمدید';

  @override
  String get shareRxWelcomeLine => 'واژه‌ها یکی‌اند. بیایید راه‌اندازی‌اش کنیم.';

  @override
  String get shareRxSetUp => 'راه‌اندازی Kryfo';

  @override
  String get shareGiveOfflinePc => 'از این رایانه، بدون اینترنت به آن‌ها بدهید';

  @override
  String get shareKryfoWindows => 'Kryfo برای Windows';

  @override
  String get shareKryfoLinux => 'Kryfo برای Linux';

  @override
  String get shareKryfoAndroid => 'Kryfo برای گوشی‌های Android';

  @override
  String get shareDeskPickLine => 'Kryfo را مستقیم از این رایانه به آدم‌های نزدیکتان بدهید. بدون فروشگاه برنامه، بدون واسطه.';

  @override
  String get shareDeskSmallWifi => 'ساختن یک Wi-Fi کوچک';

  @override
  String get shareDeskSmallHintWin => 'فقط برای این رایانه و آن‌ها، امن‌ترین راه در جاهای عمومی. اگر Windows نتواند بسازد، تنظیمات هات‌اسپات آن را باز می‌کنیم.';

  @override
  String get shareDeskSmallHintLinux => 'فقط برای این رایانه و آن‌ها، امن‌ترین راه در جاهای عمومی.';

  @override
  String get shareDeskLan => 'روی این Wi-Fi یا شبکه';

  @override
  String get shareDeskLanHint => 'برای رایانه‌های دیگر. پیوند را باز می‌کنند، بعد دانلود می‌کنند.';

  @override
  String get shareDeskLanPhones => 'گوشی‌های Android آن را از یک Wi-Fi کوچک یا فلش USB می‌گیرند، پس هیچ‌کس در این شبکه نمی‌تواند فایل را عوض کند.';

  @override
  String get shareDeskLanPhonesUsb => 'گوشی‌های Android آن را از فلش USB می‌گیرند، پس هیچ‌کس در این شبکه نمی‌تواند فایل را عوض کند.';

  @override
  String get sharePageAndroidLan => 'این رایانه Kryfo برای Android را فقط روی Wi-Fi خودش یا فلش USB می‌دهد، پس هیچ‌کس در یک شبکه‌ی مشترک نمی‌تواند فایل را عوض کند. یکی از این دو را از دوستتان بخواهید.';

  @override
  String get shareDeskReplaceHead => 'فایل‌های هم‌نام جایگزین شوند؟';

  @override
  String get shareDeskReplaceLine => 'در این پوشه از قبل فایل‌هایی با این نام‌ها هست. نسخه‌های Kryfo جای آن‌ها را می‌گیرند.';

  @override
  String get shareDeskReplace => 'جایگزین کردن';

  @override
  String get shareDeskUsb => 'ذخیره روی فلش USB یا در پوشه';

  @override
  String get shareDeskWhat => 'آنچه این رایانه هم‌رسانی می‌کند';

  @override
  String get shareDeskReady => 'آماده';

  @override
  String get shareDeskNoCopy => 'هنوز نسخه‌ای از نصب‌کننده روی این رایانه نیست';

  @override
  String get shareDeskAndroidRow => 'گوشی‌های Android';

  @override
  String get shareDeskAndroidGet => 'هنوز روی این رایانه نیست. یک بار از طریق Tor بگیریدش.';

  @override
  String get shareDeskMakingLine => 'فقط برای این رایانه و گوشی آن‌ها. چند ثانیه.';

  @override
  String get shareDeskOnlyTwo => 'فقط برای این رایانه و گوشی آن‌ها. به اینترنت وصل نیست.';

  @override
  String get shareDeskOnlineLine => 'فقط برای این رایانه و گوشی آن‌ها. تا وقتی وصل‌اند، می‌توانند از اینترنت این رایانه استفاده کنند.';

  @override
  String get shareDeskLeftWifi => 'این رایانه برای این کار از Wi-Fi خودش جدا شد. وقتی هم‌رسانی را تمام کنید دوباره وصل می‌شود.';

  @override
  String get shareDeskStepWin => 'گام ۱ از ۲ · هات‌اسپات Windows';

  @override
  String get shareDeskTurnOnWin => 'هات‌اسپات همراه را در Windows روشن کنید';

  @override
  String get shareDeskWinLine => 'Wi-Fi این رایانه نمی‌تواند برای Kryfo شبکه بسازد. Windows می‌تواند، با یک کلید.';

  @override
  String get shareDeskWinStep2 => 'هات‌اسپات همراه را روشن کنید';

  @override
  String get shareDeskWinOn => 'هات‌اسپات همراه روشن است';

  @override
  String get shareDeskWinWaiting => 'در انتظار هات‌اسپات همراه';

  @override
  String get shareDeskWinJoin => 'آن‌ها با نام و رمزی که Windows آنجا نشان می‌دهد وصل می‌شوند. اگر این رایانه آنلاین باشد، تا وقتی وصل‌اند می‌توانند از اینترنتش استفاده کنند.';

  @override
  String get shareDeskOnWifi => 'روی این Wi-Fi';

  @override
  String get shareDeskFirewall => 'Windows می‌پرسد آیا Kryfo به این شبکه دسترسی داشته باشد. شبکه‌های خصوصی را انتخاب کنید.';

  @override
  String get shareDeskOnlyNetwork => 'فقط روی این شبکه. از اینترنت در دسترس نیست.';

  @override
  String get shareDeskOnlySmall => 'فقط روی این Wi-Fi کوچک.';

  @override
  String get shareDeskNewLink => 'هر بار که این را باز کنید، پیوند تازه است.';

  @override
  String get shareDeskPublicHint => 'در کافه یا Wi-Fi عمومی دیگر، به‌جایش یک Wi-Fi کوچک بسازید یا از فلش USB استفاده کنید.';

  @override
  String get shareDeskPublicHintUsb => 'در کافه یا Wi-Fi عمومی دیگر، به‌جایش از فلش USB استفاده کنید.';

  @override
  String get shareDeskCanGet => 'آنچه می‌توانند بگیرند · ۴ واژه را بررسی کنید';

  @override
  String shareDeskStartsWith(String command, String hex) {
    return '⁨$command⁩ با ⁨$hex⁩ شروع می‌شود';
  }

  @override
  String get shareDeskSameAndroid => 'همین واژه‌ها روی هر نسخه‌ی Android از F-Droid، GitHub و kryfo.app';

  @override
  String shareDeskPhonesSee(String name) {
    return 'گوشی‌هایی که پیوند را باز کنند می‌بینند «این رایانه فقط $name دارد».';
  }

  @override
  String get shareDeskKeepOpen => 'تا کارشان تمام شود این پنجره را باز نگه دارید.';

  @override
  String get shareDeskBlockedHead => 'دستگاه دیگر به این رایانه نمی‌رسد';

  @override
  String get shareDeskBlockedWin => 'مطمئن شوید هر دو روی یک Wi-Fi هستید. اگر Windows درباره‌ی Kryfo پرسید، روی شبکه‌های خصوصی اجازه دهید.';

  @override
  String get shareDeskBlockedLinux => 'شاید دیواره‌ی آتش این رایانه Kryfo را مسدود کرده است. اجازه دهید، یا از فلش USB استفاده کنید.';

  @override
  String get shareDeskUseUsb => 'به‌جایش از فلش USB استفاده کنید';

  @override
  String get shareDeskUseUsbShort => 'استفاده از فلش USB';

  @override
  String get shareDeskPublicHead => 'با این شبکه نمی‌شود هم‌رسانی کرد';

  @override
  String get shareDeskPublicLine => 'اینجا این رایانه از اینترنت در دسترس است، پس Kryfo رویش صفحه باز نمی‌کند. به‌جایش یک Wi-Fi کوچک بسازید یا از فلش USB استفاده کنید.';

  @override
  String get shareDeskPublicLineUsb => 'اینجا این رایانه از اینترنت در دسترس است، پس Kryfo رویش صفحه باز نمی‌کند. به‌جایش از فلش USB استفاده کنید.';

  @override
  String get shareDeskOfflineHead => 'این رایانه روی هیچ شبکه‌ای نیست';

  @override
  String get shareDeskOfflineLine => 'به یک Wi-Fi وصل شوید، یک Wi-Fi کوچک بسازید یا از فلش USB استفاده کنید.';

  @override
  String get shareDeskOfflineLineUsb => 'به یک Wi-Fi یا شبکه وصل شوید، یا از فلش USB استفاده کنید.';

  @override
  String get shareDeskFailedHead => 'این رایانه Wi-Fi را راه نینداخت';

  @override
  String get shareDeskFailedLine => 'شاید Wi-Fi آن مشغول یا خاموش است. دوباره امتحان کنید، یا روی همین Wi-Fi هم‌رسانی کنید.';

  @override
  String get shareDeskNoPageHead => 'Kryfo نتوانست صفحه‌اش را باز کند';

  @override
  String get shareDeskNoPageLine => 'دوباره امتحان کنید. اگر تکرار شد، از فلش USB استفاده کنید.';

  @override
  String get shareDeskPageOff => 'صفحه خاموش است و درگاهش بسته شد.';

  @override
  String get shareDeskWinOffLine => 'صفحه‌ی Kryfo خاموش است. وقتی کارتان تمام شد، هات‌اسپات همراه را در تنظیمات Windows خاموش کنید.';

  @override
  String get shareDeskStoppedZero => 'این بار کسی دانلود نکرد. صفحه خاموش است و درگاهش بسته شد.';

  @override
  String get shareDeskUsbLine => 'انتخاب کنید چه چیزی ذخیره شود، بعد فلش یا پوشه را. یک یادداشت کوتاه با ۴ واژه همراهش می‌رود.';

  @override
  String get shareDeskNoteHint => '۴ واژه و فرمان‌های هش';

  @override
  String get shareDeskTotal => 'مجموع';

  @override
  String get shareDeskChooseFolder => 'انتخاب پوشه';

  @override
  String get shareDeskOpenFolder => 'باز کردن پوشه';

  @override
  String get shareDeskSavedLater => 'هر کس بعدا آن را می‌گیرد: پیش از اجرا، ۴ واژه یا هش فایل را با یادداشت مقایسه کند.';

  @override
  String get shareDeskSpaceFewer => 'تیک یک فایل را بردارید یا جای دیگری انتخاب کنید.';

  @override
  String get shareDeskSpaceOther => 'جای دیگری انتخاب کنید.';

  @override
  String get shareDeskPickFewer => 'انتخاب فایل‌های کمتر';

  @override
  String shareDeskNoteTitle(String version) {
    return 'Kryfo ⁨$version⁩، بدون اینترنت دست‌به‌دست شده';
  }

  @override
  String get shareDeskNoteCheck => 'پیش از اجرا یا نصب، فایل را بررسی کنید. هش SHA-256 فایل رایانه با همان نویسه‌های زیر شروع می‌شود. فایل Android وقتی Kryfo نخستین بار باز شود ۴ واژه‌اش را نشان می‌دهد.';

  @override
  String get shareDeskNoCopyHead => 'این رایانه هنوز نسخه‌ای از نصب‌کننده‌اش ندارد';

  @override
  String get shareDeskNoCopyWin => 'وقتی Kryfo با فایل نصب نصب شود، یک نسخه نگه می‌دارد. نصب‌های zip و قدیمی‌تر ندارند.';

  @override
  String get shareDeskNoCopyLinux => 'وقتی install.sh همان tar.gz را بگیرد که Kryfo از آن آمده، یک نسخه نگه می‌دارد.';

  @override
  String get shareDeskStillAndroid => 'باز هم می‌تواند Kryfo برای گوشی‌های Android را بدهد.';

  @override
  String get shareDeskGetAndroidLine => 'وقتی آن را از طریق Tor بگیرید، می‌تواند Kryfo برای گوشی‌های Android را بدهد.';

  @override
  String get shareDeskGetAndroid => 'گرفتن نسخه‌ی Android';

  @override
  String get shareDeskOtherTitle => 'گرفتن نسخه‌های دیگر';

  @override
  String get shareDeskOtherHead => 'آن‌ها را *از طریق Tor* بگیرید';

  @override
  String get shareDeskOtherHeadRunning => 'در حال گرفتن *از طریق Tor*';

  @override
  String get shareDeskOtherLine => 'از صفحه‌ی انتشار Kryfo. هر فایل پیش از نگه‌داشتن با جمع‌های کنترلی و کلید امضای Kryfo بررسی می‌شود.';

  @override
  String get shareDeskOtherKeep => 'در این میان می‌توانید از Kryfo استفاده کنید.';

  @override
  String get shareDeskOtherTor => 'فقط فایل‌های همین نسخه‌ی Kryfo. هیچ‌چیز خودبه‌خود شروع نمی‌شود.';

  @override
  String shareDeskAlready(String size) {
    return 'همین حالا روی این رایانه · ⁨$size⁩';
  }

  @override
  String get shareDeskAndroidMost => 'Android · بیشتر گوشی‌ها';

  @override
  String get shareDeskAndroidOlder => 'Android · گوشی‌های قدیمی‌تر';

  @override
  String get shareDeskMostHint => 'فایل کوچک‌تر، برای بیشتر گوشی‌ها';

  @override
  String get shareDeskChecked => 'بررسی شد';

  @override
  String get shareDeskNext => 'بعدی';

  @override
  String get shareDeskNotKept => 'نگه داشته نشد';

  @override
  String get shareDeskConnecting => 'در حال وصل شدن از طریق Tor';

  @override
  String shareDeskOf(int done, String total) {
    return '⁨$done⁩ از ⁨$total⁩';
  }

  @override
  String get shareDeskFetchSig => 'امضای Kryfo را ندارد، پس حذف شد';

  @override
  String get shareDeskFetchHash => 'با جمع‌های کنترلی Kryfo نخواند، پس حذف شد';

  @override
  String get shareDeskFetchSpace => 'جای کافی روی این رایانه نیست';

  @override
  String get shareDeskFetchNet => 'اتصال قطع شد. دوباره امتحان کنید تا از همان جا ادامه دهد.';

  @override
  String get shareDeskStoppedGetting => 'متوقف شد. دوباره امتحان کنید تا از همان جا ادامه دهد.';

  @override
  String get shareDeskGetThem => 'گرفتن';

  @override
  String get shareDeskStopGetting => 'توقف گرفتن';

  @override
  String sharePageDownloadNamed(String name, String size) {
    return 'دانلود $name · ⁨$size⁩';
  }

  @override
  String get sharePageAlsoHere => 'اینجا هم هست:';

  @override
  String get sharePageBeforeRun => 'پیش از اجرا';

  @override
  String get sharePageCheckPs => 'فایل را در PowerShell بررسی کنید:';

  @override
  String get sharePageCheckTerm => 'فایل را در ترمینال بررسی کنید:';

  @override
  String sharePageHashStarts(String hex) {
    return 'هش با ⁨$hex⁩ شروع می‌شود. صفحه‌ی دوستتان هم همین را نشان می‌دهد، با این ۴ واژه:';
  }

  @override
  String get sharePageSmartScreen => 'شاید Windows بگوید از رایانه‌تان محافظت کرده است. «اطلاعات بیشتر» و بعد «در هر صورت اجرا شود» را انتخاب کنید.';

  @override
  String get sharePageDiffStart => 'شروعش فرق دارد؟ اجرایش نکنید. حذفش کنید.';

  @override
  String sharePageOnlyComputer(String name) {
    return 'این رایانه فقط $name دارد.';
  }

  @override
  String get sharePageAskAndroid => 'از دوستتان بخواهید اول نسخه‌ی Android را بگیرد، یا فایل برنامه را از راه دیگری برایتان بفرستد.';

  @override
  String get shareRxBadHead => 'از این نسخه استفاده نکنید';

  @override
  String get shareRxBadLine => 'همین حالا پاکش کنید. سپس Kryfo را از kryfo.app، F-Droid یا کسی که به او اعتماد دارید بگیرید.';

  @override
  String get shareRxDelete => 'حذف این برنامه';

  @override
  String get shareRxCompareAgain => 'مقایسه‌ی دوباره';

  @override
  String get shareRxRedHead => 'این نسخه را Kryfo امضا نکرده است';

  @override
  String get shareRxRedLine => '۴ واژه‌اش مال Kryfo نیست. استفاده نکنید. پاکش کنید و دوباره Kryfo را بگیرید.';

  @override
  String shareRxRedCard(String words) {
    return 'واژه‌های Kryfo این‌هاست: ⁨$words⁩، روی هر نسخه از F-Droid، GitHub و kryfo.app.';
  }

  @override
  String get shareAppFile => 'فرستادن فایل برنامه';

  @override
  String get shareWordsAskLine => 'از آن‌ها بخواهید ۴ واژه‌ای را که Kryfo شان نشان می‌دهد بخوانند. این‌ها مال شماست.';

  @override
  String mediaSetPhotosSaved(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n عکس ذخیره شد',
      one: '$n عکس ذخیره شد',
    );
    return '$_temp0';
  }

  @override
  String mediaSetVideosSaved(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n ویدیو ذخیره شد',
      one: '$n ویدیو ذخیره شد',
    );
    return '$_temp0';
  }

  @override
  String mediaSetItemsSaved(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n عکس و ویدیو ذخیره شد',
    );
    return '$_temp0';
  }

  @override
  String mediaSetSavedSome(String saved, String total) {
    return '$saved از $total ذخیره شد. بقیه را در نمایشگر باز کنید تا ذخیره شوند.';
  }

  @override
  String photoQualityAbout(String size) {
    return 'حدود $size';
  }

  @override
  String get voiceHowTitle => 'چطور کار می‌کند';

  @override
  String get voiceHowWhat => 'پیام‌های صوتی به متنی تبدیل می‌شوند که درست زیر هرکدام می‌خوانید.';

  @override
  String get voiceHowHere => 'همه‌چیز روی همین گوشی انجام می‌شود، حتی بدون اینترنت. چیزی از آنچه می‌شنوید جایی فرستاده نمی‌شود.';

  @override
  String get voiceHowHereDesk => 'همه‌چیز روی همین رایانه انجام می‌شود، حتی بدون اینترنت. چیزی از آنچه می‌شنوید جایی فرستاده نمی‌شود.';

  @override
  String voiceHowSize(String size) {
    return 'مدل گفتار، Whisper، حدود $size است. همین باعث می‌شود بدون اینترنت زبان‌های زیادی را بفهمد. یک بار دانلود می‌شود، فقط با Wi-Fi مگر اینکه تغییرش دهید.';
  }

  @override
  String voiceHowDelete(String model) {
    return 'برای حذفش، روی سطل زباله کنار «$model» بزنید. متن‌هایی که قبلاً ساخته شده‌اند می‌مانند.';
  }

  @override
  String deskCatchUpOne(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n پیام تازه',
      one: '$n پیام تازه',
    );
    return '$_temp0';
  }

  @override
  String deskCatchUpMany(int count, String m, String c) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$m پیام تازه در $c گفتگو',
    );
    return '$_temp0';
  }

  @override
  String get desktopCloseRow => 'وقتی پنجره را می‌بندم';

  @override
  String get desktopCloseKeep => 'در حال اجرا بماند';

  @override
  String get desktopCloseQuit => 'بستن Kryfo';

  @override
  String get desktopCloseKeepLine => 'Kryfo در سینی سیستم می‌ماند و پیام‌ها همچنان می‌رسند.';

  @override
  String get desktopCloseQuitLine => 'Kryfo بسته می‌شود. وقتی دوباره بازش کنید پیام‌ها می‌رسند.';

  @override
  String get desktopStartRowWindows => 'اجرای Kryfo همراه با Windows';

  @override
  String get shareInChat => 'فرستادن در گفت‌وگوی Kryfo';

  @override
  String get shareInChatHint => 'به مخاطبی که آخرین نسخهٔ Kryfo را دارد و می‌تواند آن را دست به دست کند';

  @override
  String get shareChatLimit => 'فایل‌ها تا ۵۰ مگابایت هستند. فقط فایل خود برنامهٔ Kryfo می‌تواند بزرگ‌تر باشد.';

  @override
  String shareChatAppTitle(String version) {
    return 'Kryfo ⁨$version⁩ برای Android';
  }

  @override
  String get shareChatAppPlain => 'Kryfo برای Android';

  @override
  String get shareChatNeedsLatest => 'آخرین نسخهٔ Kryfo لازم است';

  @override
  String shareChatNeedsLatestLine(String name) {
    return '⁨$name⁩ برای گرفتن این، آخرین نسخهٔ Kryfo را لازم دارد. پس از به‌روزرسانی دوباره امتحان کنید.';
  }

  @override
  String get shareChatUnknown => 'Kryfo نسخهٔ آن‌ها را وقتی برایتان پیام بفرستند می‌بیند';

  @override
  String shareChatUnknownLine(String name) {
    return 'Kryfo وقتی ⁨$name⁩ برایتان پیام بفرستد، نسخه‌اش را می‌بیند. سپس دوباره امتحان کنید.';
  }

  @override
  String get shareChatCantTake => 'Kryfo آن‌ها نمی‌تواند فایل برنامه بگیرد';

  @override
  String get shareChatOnPhone => 'آن را روی گوشی‌تان باز کنید';

  @override
  String get shareChatNotSent => 'Kryfo نتوانست امضای این نسخه را تأیید کند، پس همین‌جا می‌ماند.';

  @override
  String shareChatSending(int done, int total) {
    return 'در حال فرستادن · ⁨$done⁩ از ⁨$total⁩ مگابایت';
  }

  @override
  String shareChatDownload(String size) {
    return 'دانلود · ⁨$size⁩';
  }

  @override
  String shareChatProgress(int done, int total) {
    return '⁨$done⁩ از ⁨$total⁩ مگابایت';
  }

  @override
  String shareChatNoSpace(String need, String free) {
    return 'جای کافی نیست. ⁨$need⁩ لازم است و ⁨$free⁩ آزاد است.';
  }

  @override
  String shareChatWords(String words) {
    return '۴ واژهٔ آن: ⁨$words⁩';
  }

  @override
  String get shareChatSave => 'ذخیره';

  @override
  String get shareChatPass => 'دست به دست کنید';

  @override
  String get shareChatInstallLine => 'فایل‌های ذخیره‌شده از برنامهٔ Files نصب می‌شوند.';

  @override
  String get shareChatRefused => 'این فایل را Kryfo امضا نکرده بود، پس Kryfo آن را پاک کرد.';

  @override
  String get linkConfirmTitle => 'روی گوشی‌تان تأیید کنید';

  @override
  String get linkConfirmLine => 'Kryfo را روی گوشی‌تان باز کنید. وقتی تأیید کند که این رایانه هنوز پیوند دارد، پیام‌هایتان از اینجا فرستاده می‌شوند.';

  @override
  String get devicesLinkOwnWarning => 'فقط رایانه‌ای را پیوند دهید که مال خودتان است و جلوی شماست. هر کسی را پیوند دهید می‌تواند همه‌ی پیام‌هایتان را بخواند و بفرستد.';

  @override
  String get devicesNewComputerNotice => 'رایانه‌ی تازه پیوند خورد';

  @override
  String get devicesNewComputerShade => 'می‌تواند پیام‌هایتان را بخواند و بفرستد. اگر مال شما نیست، Kryfo را باز کنید و حذفش کنید.';

  @override
  String get notesSyncedWithDevices => 'همگام با دستگاه‌هایتان';

  @override
  String pcUpdateReadyTitle(String version) {
    return 'Kryfo $version آماده است';
  }

  @override
  String get pcUpdateReadyLine => 'دانلود و بررسی شد. Kryfo برای به‌روزرسانی دوباره راه‌اندازی می‌شود.';

  @override
  String get pcUpdateNow => 'به‌روزرسانی';

  @override
  String get pcUpdateLater => 'بعداً';

  @override
  String get pcUpdateRefused => 'این دانلود با نسخه‌ی امضاشده جور نبود، پس چیزی نصب نشد. Kryfo را از صفحه‌ی دانلود بگیرید.';

  @override
  String get pcUpdateNoFolder => 'Kryfo اینجا نمی‌تواند پوشه‌ی خودش را به‌روز کند. نسخه‌ی جدید در صفحه‌ی دانلود است.';

  @override
  String get pcUpdateCouldNotStart => 'به‌روزرسانی شروع نشد. چند لحظه بعد دوباره امتحان کنید.';

  @override
  String get findNameRow => 'جستجو با ‎@name';

  @override
  String get findNameRowLine => 'کسی را با نام عمومی‌اش پیدا کنید';

  @override
  String get findNameHint => 'name';

  @override
  String get findNameShort => 'دست‌کم ۳ حرف یا رقم بنویسید';

  @override
  String get settingsCantStop => 'آنچه Kryfo نمی‌تواند جلویش را بگیرد';

  @override
  String get cantStopLede => 'هر قابلیت Kryfo همان کاری را می‌کند که می‌گوید. اینجا آمده که هر کدام کجا تمام می‌شود.';

  @override
  String get cantStopShotsHead => 'جلوگیری از اسکرین‌شات در گفت‌وگوها، گروه‌ها و اتاق‌ها';

  @override
  String get cantStopShotsA11y => 'برنامه‌هایی که به آن‌ها اجازه‌ی خواندن صفحه داده‌اید (برنامه‌های دسترس‌پذیری) همچنان می‌توانند گفت‌وگو را بخوانند.';

  @override
  String get cantStopShotsMod => 'گوشی روت‌شده یا دست‌کاری‌شده، یا نسخه‌ای از Kryfo که طوری تغییر داده شده که جلوگیری را نادیده بگیرد.';

  @override
  String get cantStopShotsDesk => 'روی رایانه‌های لینوکس نمی‌شود جلوی اسکرین‌شات را گرفت. روی ویندوز، «جلوگیری از هوش مصنوعی و اسکرین‌شات» این کار را می‌کند.';

  @override
  String get cantStopAiHead => 'جلوگیری از هوش مصنوعی و اسکرین‌شات';

  @override
  String get cantStopAiA11y => 'در اندروید ۸ تا ۱۳، برنامه‌هایی که به آن‌ها دسترسی به صفحه داده‌اید (دسترس‌پذیری) همچنان می‌توانند Kryfo را بخوانند. از اندروید ۱۴، فقط ابزارهای واقعی دسترس‌پذیری مثل TalkBack می‌توانند.';

  @override
  String get cantStopAiGemini => 'خودکارسازی صفحه‌ی جدیدتر Gemini (اندروید ۱۶، برخی گوشی‌های Pixel و Galaxy) فقط در برنامه‌هایی کار می‌کند که شما انتخاب می‌کنید، و Kryfo یکی از آن‌ها نیست. هنوز نتوانسته‌ایم آن را آزمایش کنیم.';

  @override
  String get cantStopAiKeyboard => 'برنامه‌ی صفحه‌کلید شما آنچه را تایپ می‌کنید می‌بیند، در Kryfo هم مثل هر برنامه‌ی دیگری. از صفحه‌کلیدی استفاده کنید که به آن اعتماد دارید.';

  @override
  String get cantStopAiDesk => 'روی ویندوز، Recall و ضبط صفحه مسدود می‌شوند. لینوکس نمی‌تواند جلوی آن‌ها را بگیرد.';

  @override
  String get cantStopIconHead => 'پنهان کردن آیکون برنامه';

  @override
  String get cantStopIconApps => 'برنامه‌های دیگر گوشی‌تان همچنان می‌توانند ببینند که Kryfo نصب است.';

  @override
  String get cantStopIconAndroid => 'پنجره‌ها و درخواست‌های خود اندروید ممکن است نامش را نشان دهند.';

  @override
  String get cantStopDeviceHead => 'حذف یک دستگاه پیوندشده';

  @override
  String get cantStopDeviceKept => 'دستگاهی که کسی در آن دست برده ممکن است پیام‌هایی را که از قبل دارد نگه دارد.';

  @override
  String get cantStopCleanHead => 'پاک‌سازی عکس‌ها و ویدیوها';

  @override
  String get cantStopCleanMarks => 'واترمارک‌های نامرئی و اثر انگشت خود حسگر دوربین در تصویر می‌مانند.';

  @override
  String get cantStopCleanShown => 'آنچه تصویر نشان می‌دهد (چهره‌ها، مکان‌ها، بازتاب‌ها) هم می‌ماند.';

  @override
  String get cantStopPassHead => 'عبارت عبور روی رایانه';

  @override
  String get cantStopPassGuess => 'کسی که پوشه‌ی Kryfo را کپی کند می‌تواند روی رایانه‌ی خودش عبارت‌های عبور را امتحان کند. چهار کلمه‌ی تصادفی یا بیشتر دوام می‌آورد؛ عبارت عبور کوتاه نه.';

  @override
  String get cantStopOnSite => 'خواندن در kryfo.app';

  @override
  String get trayVideoDeskLine => 'از رایانه، ویدیوها با کیفیت کامل می‌روند.';

  @override
  String get fileNeedsTor => 'فایل‌های بزرگ از طریق Tor می‌روند. وقتی Tor وصل شد، برای ارسال روی آن بزنید.';

  @override
  String get shareKryfoOlder => 'Kryfo برای گوشی‌های قدیمی‌تر';

  @override
  String get sharePickFirst => 'اولی را انتخاب کنید. اگر نصب نشد، دیگری را امتحان کنید.';

  @override
  String shareNameSize(String name, String size) {
    return '$name · ⁨$size⁩';
  }

  @override
  String shareGetFirst(String size) {
    return 'اول آن را بگیرید · ⁨$size⁩';
  }

  @override
  String get shareOlderHint => 'برای گوشی‌هایی که اولی روی آن‌ها نصب نمی‌شود';

  @override
  String get shareFetchSpacePhone => 'فضای کافی روی این گوشی نیست';

  @override
  String shareGetFirstAbout(String size) {
    return 'اول آن را بگیرید · حدود ⁨$size⁩';
  }

  @override
  String get nameOfferTitle => 'گرفتن ‎@name';

  @override
  String get nameOfferLine => 'تا دیگران با نام اضافه‌تان کنند';

  @override
  String get nameOfferYours => '‎@name شما';

  @override
  String handleRemoveLock(Object handle) {
    return 'تا ۳۰ روز هیچ‌کس نمی‌تواند ⁦@$handle⁩ را ثبت کند.';
  }

  @override
  String handleRemoved(Object handle) {
    return '⁦@$handle⁩ برداشته شد';
  }

  @override
  String get handleListOff => 'خاموش: دیگران هنوز می‌توانند با تایپ دقیق ‎@name شما اضافه‌تان کنند.';

  @override
  String get handleListOn => 'روشن: وقتی کسی بخشی از آن را در جستجو تایپ کند، ‎@name شما نشان داده می‌شود.';

  @override
  String get handleTakeBack => 'به‌تازگی آن را رها کرده‌اید. فقط شما می‌توانید آن را پس بگیرید.';

  @override
  String get contactWhoTheyAre => 'او کیست';

  @override
  String get contactWordsAreTheirs => 'سه واژه‌ی او. شماره‌ی امنیتی ثابت می‌کند که خودش است.';
}
