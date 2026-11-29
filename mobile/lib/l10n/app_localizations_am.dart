// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Amharic (`am`).
class AppLocalizationsAm extends AppLocalizations {
  AppLocalizationsAm([String locale = 'am']) : super(locale);

  @override
  String get atmosphereNone => 'ምንም';

  @override
  String get atmosphereEmber => 'ፍም';

  @override
  String get atmosphereDusk => 'ምሽት';

  @override
  String get atmosphereMoss => 'ሙዝ';

  @override
  String get atmosphereRose => 'ጽጌረዳ';

  @override
  String get atmosphereDots => 'ነጥቦች';

  @override
  String get atmosphereGrid => 'ፍርግርግ';

  @override
  String get atmosphereWaves => 'ማዕበሎች';

  @override
  String get atmosphereDoodle => 'ስዕሎች';

  @override
  String get atmosphereRain => 'ዝናብ';

  @override
  String get atmosphereLateNight => 'እኩለ ሌሊት';

  @override
  String get atmosphereWarmAfternoon => 'ሞቃት ከሰዓት';

  @override
  String get atmosphereSnow => 'በረዶ';

  @override
  String get atmosphereDesert => 'በረሃ';

  @override
  String get atmospherePaper => 'ወረቀት';

  @override
  String get accentYellow => 'ቢጫ';

  @override
  String get accentGrey => 'ግራጫ';

  @override
  String get accentPurple => 'ወይን ጠጅ';

  @override
  String get accentLime => 'ሎሚ';

  @override
  String get accentVelvet => 'ቬልቬት';

  @override
  String get accentBlue => 'ሰማያዊ';

  @override
  String get appearancePreview => 'በዚህ ቀለም ውይይቶችዎ ምን እንደሚመስሉ';

  @override
  String get appearanceSampleIn => 'ዛሬ ማታ አሁንም ይሆናል?';

  @override
  String get appearanceSampleOut => 'አዎ። ስምንት ሰዓት፣ በተለመደው ቦታ።';

  @override
  String get appearanceSampleButton => 'መልስ';

  @override
  String get appearanceAccentHint => 'አዝራሮች፣ የራስዎ መልእክቶች እና ሊንኮች ይህን ቀለም ይይዛሉ። የመተግበሪያው አዶ ቢጫ ሆኖ ይቀራል።';

  @override
  String get appearanceChatWallpaper => 'የውይይት ልጣፍ';

  @override
  String get appearanceEveryChat => 'ሁሉም ውይይቶች';

  @override
  String get appearanceWallpaperHint => 'ከውይይቱ ምናሌ የተዘጋጀ የራሱ ልጣፍ ይቀድማል። ፎቶዎች በዚህ ስልክ ላይ ከውይይቶችዎ ጋር ተመስጥረው ይቀመጣሉ።';

  @override
  String get appearanceWallpaperHintDesk => 'ከውይይቱ ምናሌ የተዘጋጀ የራሱ ልጣፍ ይቀድማል። ፎቶዎች በዚህ ኮምፒውተር ላይ ከውይይቶችዎ ጋር ተመስጥረው ይቀመጣሉ።';

  @override
  String get backupThatPassphraseDoesNot => 'ያ የይለፍ ሐረግ ይህን ፋይል አይከፍትም';

  @override
  String get backupThatFileIsNot => 'ያ ፋይል የKryfo ምትኬ አይደለም';

  @override
  String get backupThisBackupIsFrom => 'ይህ ምትኬ ከአዲስ የKryfo ስሪት ነው። መተግበሪያውን ያዘምኑ፣ ከዚያ እንደገና ይሞክሩ';

  @override
  String get backupThisFileIsDamaged => 'ይህ ፋይል ተበላሽቷል፣ ሊነበብ አይችልም';

  @override
  String get backupTheRestoreStoppedPartway => 'መመለሱ በግማሽ መንገድ ቆሟል';

  @override
  String get backupCouldNotMakeThe => 'ቁልፉን መፍጠር አልተቻለም';

  @override
  String get contactCardMessageMeOn => 'መልእክት ይላኩልኝ በ';

  @override
  String get contactCardScanToAdd => 'እኔን ለማከል በKryfo ይቃኙት።\nይህ ካርድ ከዚህ ውጪ ስለእርስዎ ምንም አያውቅም።';

  @override
  String contactCardMessageMeOnKryfo(Object haloId) {
    return 'በKryfo መልእክት ይላኩልኝ · $haloId';
  }

  @override
  String get contactStatusBlocked => 'ታግዷል';

  @override
  String get contactStatusKeysVerifiedInPerson => 'ቁልፎች በአካል ተረጋግጠዋል';

  @override
  String get contactStatusWaitingInRequests => 'በጥያቄዎች ውስጥ እየጠበቀ';

  @override
  String get deliveryModeAlwaysOn => 'ሁልጊዜ በርቷል';

  @override
  String get deliveryModeCheckIns => 'ወቅታዊ ፍተሻዎች';

  @override
  String get deliveryModeThroughAHelperApp => 'በአጋዥ መተግበሪያ በኩል';

  @override
  String get deliveryModeNotYet => 'ገና ነው';

  @override
  String get deliveryModeJustNow => 'አሁን';

  @override
  String deliveryModeMinAgo(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ከ$countString ደቂቃ በፊት',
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
      other: 'ከ$countString ሰዓታት በፊት',
      one: 'ከ$countString ሰዓት በፊት',
    );
    return '$_temp0';
  }

  @override
  String get deliveryModeYesterday => 'ትናንት';

  @override
  String deliveryModeDaysAgo(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ከ$countString ቀናት በፊት',
      one: 'ከ$countString ቀን በፊት',
    );
    return '$_temp0';
  }

  @override
  String get deliveryModeConnected => 'ተገናኝቷል';

  @override
  String get deliveryModeConnecting => 'በመገናኘት ላይ';

  @override
  String get deliveryModeNotConnected => 'አልተገናኘም';

  @override
  String get deliveryModeCheckingNow => 'አሁን በመፈተሽ ላይ';

  @override
  String deliveryModeLastCheckIn(Object agoLine) {
    return 'የመጨረሻ ፍተሻ $agoLine';
  }

  @override
  String get deliveryModeNoCheckInYet => 'ገና ፍተሻ የለም';

  @override
  String deliveryModeConnectedNow(Object last) {
    return 'አሁን ተገናኝቷል · $last';
  }

  @override
  String deliveryModeConnecting2(Object last) {
    return 'በመገናኘት ላይ · $last';
  }

  @override
  String get deliveryModeNoCheckInYet2 => 'ገና ፍተሻ የለም';

  @override
  String deliveryModeLastChecked(Object agoLine) {
    return 'ለመጨረሻ ጊዜ የተፈተሸው $agoLine';
  }

  @override
  String get deliveryModeAHelperApp => 'አጋዥ መተግበሪያ';

  @override
  String deliveryModeWokenByNoWake(Object who) {
    return 'የሚያነቃው $who · ገና አላነቃም';
  }

  @override
  String deliveryModeWokenByLastWake(Object who, Object agoLine) {
    return 'የሚያነቃው $who · የመጨረሻ መንቃት $agoLine';
  }

  @override
  String get introBudgetTomorrow => 'ነገ';

  @override
  String introBudgetInDays(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'በ$countString ቀናት ውስጥ',
      one: 'በ$countString ቀን ውስጥ',
    );
    return '$_temp0';
  }

  @override
  String get introBudgetInAnHour => 'በአንድ ሰዓት ውስጥ';

  @override
  String introBudgetInHours(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'በ$countString ሰዓታት ውስጥ',
      one: 'በ$countString ሰዓት ውስጥ',
    );
    return '$_temp0';
  }

  @override
  String get introBudgetInAFewMinutes => 'በጥቂት ደቂቃዎች ውስጥ';

  @override
  String get lockStateUnlockKryfo => 'Kryfoን ይክፈቱ';

  @override
  String get appInvalidUri => 'ልክ ያልሆነ uri';

  @override
  String appBundleError(Object e) {
    return 'የጥቅል ስህተት፦ $e';
  }

  @override
  String appAlreadySaved(Object parsed) {
    return 'አስቀድሞ ተቀምጧል፦ $parsed';
  }

  @override
  String appLongWindow(Object line) {
    return '$line ረጅም ጊዜ';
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
      other: '$pString ገጾች',
      one: '$pString ገጽ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      e,
      locale: localeName,
      other: '$eString ክስተቶች',
      one: '$eString ክስተት',
    );
    return '$line ($heldString ከ$subsString፣ ግንኙነት $c ሰ፣ $_temp0፣ $_temp1)';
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
      other: '$pString ገጾች',
      one: '$pString ገጽ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      e,
      locale: localeName,
      other: '$eString ክስተቶች',
      one: '$eString ክስተት',
    );
    return '$line (ግንኙነት $c ሰ፣ $_temp0፣ $_temp1)';
  }

  @override
  String appSDropped(Object host, Object secs) {
    return '$host $secs ሰከንድ ተቋርጧል';
  }

  @override
  String appS(Object host, Object secs) {
    return '$host $secs ሰከንድ';
  }

  @override
  String get appTorWouldNotWake => 'Tor አልነቃም';

  @override
  String get appCheckStarted => 'ተጀምሯል';

  @override
  String get appTorNotReadyIn => 'Tor በ75 ሰከንድ ውስጥ ዝግጁ አልሆነም';

  @override
  String get appOk => 'እሺ';

  @override
  String get appOkNoRelayBegan => 'እሺ፣ ምንም አስተላላፊ አልጀመረም';

  @override
  String get appNoRelayReached => 'ምንም አስተላላፊ አልተደረሰም';

  @override
  String get appOkCapped => 'እሺ፣ በገደብ ቆሟል';

  @override
  String appSBy(Object how, int secs, String why) {
    final intl.NumberFormat secsNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String secsString = secsNumberFormat.format(secs);

    String _temp0 = intl.Intl.selectLogic(
      why,
      {
        'push': '$how፣ $secsString ሰከንድ፣ በpush',
        'other': '$how፣ $secsString ሰከንድ፣ በjob',
      },
    );
    return '$_temp0';
  }

  @override
  String get appAnAttachmentCouldNot => 'አንድ አባሪ በዚህ ስልክ ላይ ሊቀመጥ አልቻለም';

  @override
  String get appAnAttachmentCouldNotDesk => 'አንድ አባሪ በዚህ ኮምፒውተር ላይ ሊቀመጥ አልቻለም';

  @override
  String get appGroup2 => 'ቡድን';

  @override
  String get appVoiceMessage => 'የድምፅ መልእክት';

  @override
  String get appPhoto => 'ፎቶ';

  @override
  String get appNewRequest => 'አዲስ ጥያቄ';

  @override
  String get appSomeoneYouHaveNot => 'ያላከሉት ሰው ጽፎልዎታል';

  @override
  String appRequestFrom(String name) {
    return '$name ጽፎልዎታል';
  }

  @override
  String get appSettingUpYourKeys => 'ቁልፎችዎን በማዘጋጀት ላይ';

  @override
  String get appOpeningYourChats => 'ውይይቶችዎን በመክፈት ላይ';

  @override
  String get appStartingTor => 'Torን በማስጀመር ላይ';

  @override
  String get appTimedMessagesAreNot => 'ጊዜ ያላቸው መልእክቶች እየጠፉ አይደሉም። Kryfoን እንደገና ያስጀምሩ';

  @override
  String get appVoiceMessage2 => 'የድምፅ መልእክት';

  @override
  String appYou(Object body) {
    return 'እርስዎ፦ $body';
  }

  @override
  String get appThisRoomHasAlready => 'የዚህ ክፍል ጊዜ አስቀድሞ አልፏል';

  @override
  String get appYouAreAlreadyIn => 'አስቀድመው በዚህ ክፍል ውስጥ ነዎት';

  @override
  String get appCouldNotMakeA => 'የክፍል ቁልፍ መፍጠር አልተቻለም';

  @override
  String appJoined(Object linkName) {
    return '$linkNameን ተቀላቅለዋል';
  }

  @override
  String get roomJoinWaitingToJoin => 'ለመቀላቀል በመጠበቅ ላይ';

  @override
  String get roomJoinNotAnswering => 'ምላሽ እየሰጠ አይደለም';

  @override
  String roomJoinWaitingFor(Object room) {
    return '$room እንዲያስገባዎት በመጠበቅ ላይ…';
  }

  @override
  String get roomJoinWaitingLine => 'ከገቡ በኋላ እዚህ መጻፍ ይችላሉ።';

  @override
  String get roomJoinNoAnswer => 'ይህ ክፍል ምላሽ እየሰጠ አይደለም።';

  @override
  String get roomJoinMayHaveEnded => 'አብቅቶ ሊሆን ይችላል።';

  @override
  String get roomJoinFullShort => 'ክፍሉ ሞልቷል';

  @override
  String get roomJoinFull => 'ይህ ክፍል ሞልቷል።';

  @override
  String get roomJoinFullLine => 'አሁን ምንም ቦታ ክፍት የለም። በኋላ እንደገና ይሞክሩ፣ ወይም ሊንኩን ያጋራውን ሰው ይጠይቁ።';

  @override
  String get appBooting => 'በማስጀመር ላይ...';

  @override
  String get appSettingUpYourIdentity => 'ማንነትዎን በማዘጋጀት ላይ...';

  @override
  String get appAddSomeone => 'ሰው ያክሉ';

  @override
  String get appScanTheirCodeOr => 'ኮዳቸውን ይቃኙ፣ ወይም የሰጡዎትን ይለጥፉ፦ ሊንክ፣ @የተጠቃሚ ስም፣ ወይም የክፍል ሊንክ።';

  @override
  String get appScanTheirCodeOrDesk => 'የሰጡዎትን ይለጥፉ፦ ሊንክ፣ @የተጠቃሚ ስም፣ ወይም የክፍል ሊንክ።';

  @override
  String get appScanTheirCode => 'ኮዳቸውን ይቃኙ';

  @override
  String get appAKryfoLinkA => 'የKryfo ሊንክ፣ የክፍል ሊንክ ወይም @name';

  @override
  String get appAddThem => 'ያክሏቸው';

  @override
  String get appEveryWayToAdd => 'ሰው ለማከል ሁሉም መንገዶች';

  @override
  String get appShowYourCodeSend => 'ኮድዎን ያሳዩ፣ ሊንክ ይላኩ፣ የተጠቃሚ ስም ይያዙ';

  @override
  String get appHelloFromTheOther => 'ከሌላው ወገን ሰላም';

  @override
  String get appIdentityRestored => 'ማንነት ተመልሷል';

  @override
  String get appIdentityCreated => 'ማንነት ተፈጥሯል';

  @override
  String get appStartingTor30s => 'Torን በማስጀመር ላይ (~30 ሰከንድ)...';

  @override
  String get appScanOrImportA => 'መጀመሪያ peer ይቃኙ ወይም ያስገቡ';

  @override
  String get appEncryptingSending30s => 'በማመስጠርና በመላክ ላይ (~30 ሰከንድ)...';

  @override
  String get appTapStartListeningFirst => 'መጀመሪያ ማዳመጥ ጀምር የሚለውን መታ ያድርጉ';

  @override
  String get appYourKryfo => 'የእርስዎ Kryfo';

  @override
  String get appUriCopied => 'uri ተቀድቷል';

  @override
  String get appCopyUri => 'uri ይቅዱ';

  @override
  String get appAddAKryfo => 'Kryfo ያክሉ';

  @override
  String get appScanQr => 'QR ይቃኙ';

  @override
  String get appPairingCode => 'የማጣመሪያ ኮድ';

  @override
  String get appOrPaste => '- ወይም ይለጥፉ -';

  @override
  String get commonCancel => 'ይቅር';

  @override
  String get appImport => 'አስገባ';

  @override
  String get appDev => 'ገንቢ';

  @override
  String get appYourKryfo2 => 'የእርስዎ Kryfo፦';

  @override
  String get appRestoredFromDisk => 'ከዲስክ ተመልሷል';

  @override
  String get appStartListening => 'ማዳመጥ ጀምር';

  @override
  String get appListening => 'በማዳመጥ ላይ';

  @override
  String get appShowMyQr => 'የእኔን QR አሳይ';

  @override
  String get appImportPeer => 'peer አስገባ';

  @override
  String get appPeer => 'peer፦';

  @override
  String get appMessageWillBeEncrypted => 'መልእክት (ይመሰጠራል)';

  @override
  String get appEncryptSend => 'አመስጥረው ይላኩ';

  @override
  String appStatus(Object status) {
    return 'ሁኔታ፦ $status';
  }

  @override
  String get appSpeedPrivacy => 'ፍጥነት እና ግላዊነት →';

  @override
  String get appDisableAppLock => 'የመተግበሪያ መቆለፊያን ያጥፉ?';

  @override
  String get appThePinWillBe => 'PINኑ ይወገዳል። ስልክዎን የያዘ ማንኛውም ሰው ሲከፍተው Kryfoን ያያል።';

  @override
  String get appDisable => 'አጥፋ';

  @override
  String get appAppLockOn => 'የመተግበሪያ መቆለፊያ · በርቷል →';

  @override
  String get appAppLockOff => 'የመተግበሪያ መቆለፊያ · ጠፍቷል →';

  @override
  String get appTorIsOff => 'Tor ጠፍቷል';

  @override
  String get appConnectedRoutedThrough3 => 'ተገናኝቷል · በ3 አስተላላፊዎች በኩል';

  @override
  String get appReadyToChatAddressFinishing => 'ለውይይት ዝግጁ · አድራሻው እየተጠናቀቀ ነው';

  @override
  String get appTor => 'Tor';

  @override
  String get appTorIsOffTurn => 'Tor ጠፍቷል። በግል ለመገናኘት ያብሩት።';

  @override
  String get appTheFirstConnectionTakes => 'Tor የግል መንገድ ሲገነባ የመጀመሪያው ግንኙነት አንድ ወይም ሁለት ደቂቃ ይወስዳል። ከዚያ በኋላ ይታወሳል፣ ስለዚህ Kryfoን በኋላ መክፈት በጣም ፈጣን ነው።';

  @override
  String get appTorNoRelayYet => 'Tor በርቷል፣ ግን ገና ምንም አስተላላፊ ምላሽ እየሰጠ አይደለም። Kryfo መሞከሩን ይቀጥላል፣ አንዱ እስኪመልስ ድረስ መልእክቶች እዚህ ይጠብቃሉ።';

  @override
  String get appRelayAndFastModes => 'ፈጣን Torን ያልፋል እና ፈጣን ነው። በቅንብሮች፣ በፍጥነት እና ግላዊነት ስር ይገኛል፣ እና ዋጋውን ይነግርዎታል።';

  @override
  String get appOffline => 'ከመስመር ውጪ';

  @override
  String get appTorOff => 'Tor ጠፍቷል';

  @override
  String get appTorReady => 'Tor ዝግጁ ነው';

  @override
  String get appConnecting2 => 'በመገናኘት ላይ';

  @override
  String get appWaitingForARelay => 'አስተላላፊ በመጠበቅ ላይ';

  @override
  String appStartingTorPct(Object pct) {
    return 'Torን በማስጀመር ላይ · $pct';
  }

  @override
  String get appGettingNewMessages => 'አዲስ መልእክቶችን በማምጣት ላይ';

  @override
  String mediaProgressPausedOfWaitingFor(Object count, Object count2) {
    return 'ቆሟል · $count ከ$count2 · ቀሪውን በመጠበቅ ላይ';
  }

  @override
  String mediaProgressReceivingMedia(Object v) {
    return 'ሚዲያ በመቀበል ላይ · $v';
  }

  @override
  String get mediaProgressCancelSending => 'መላኩን ይሰርዙ';

  @override
  String get metaReaderEndsBeforeItShould => 'ከሚገባው ቀድሞ ያበቃል';

  @override
  String get metaReaderCouldNotBeRead => 'ሊነበብ አልቻለም';

  @override
  String get metaReaderExifThatCannotBe => 'ሊነበብ የማይችል EXIF';

  @override
  String get metaReaderSamsungTrailer => 'የsamsung ተጨማሪ';

  @override
  String metaReaderChunk(Object type) {
    return 'ክፍል $type';
  }

  @override
  String get metaReaderExifFlagSet => 'የEXIF ምልክት አለ';

  @override
  String get metaReaderXmpFlagSet => 'የXMP ምልክት አለ';

  @override
  String metaReaderAppBlock(Object id) {
    return 'የመተግበሪያ ብሎክ $id';
  }

  @override
  String get metaReaderUuidBox => 'uuid ሳጥን';

  @override
  String metaReaderBox(Object printable) {
    return '$printable ሳጥን';
  }

  @override
  String get metaReaderAttachedData => 'የተያያዘ ውሂብ';

  @override
  String metaReaderItem(Object printable) {
    return '$printable ንጥል';
  }

  @override
  String get miuiAutostartAlreadyAllowedToRun => 'በዳራ እንዲሠራ አስቀድሞ ተፈቅዷል';

  @override
  String get miuiAutostartLetKryfoRunIn => 'Kryfo በዳራ እንዲሠራ ይፍቀዱ';

  @override
  String get miuiAutostartYourPhonePausesApps => 'ስልክዎ ባትሪ ለመቆጠብ መተግበሪያዎችን ያቆማል። ልዩ ፈቃድ ከሌለ Kryfo ተዘግቶ እያለ መልእክቶችን መቀበል አይችልም።';

  @override
  String get commonAllow => 'ፍቀድ';

  @override
  String get commonSkip => 'ዝለል';

  @override
  String get miuiAutostartOpenSettings => 'ቅንብሮችን ይክፈቱ';

  @override
  String get miuiAutostartCouldnTOpenIt => 'ሊከፈት አልቻለም። በስልኩ ቅንብሮች ውስጥ autostartን ይፈልጉ';

  @override
  String get batteryGuideHuawei => 'Huawei እና Honor ራሳቸው የሚያስተዳድሯቸውን መተግበሪያዎች ይዘጋሉ። በሚቀጥለው ማያ Kryfoን ያግኙ፣ Manage automaticallyን ያጥፉ፣ እና Auto-launch፣ Secondary launch እና Run in backgroundን እንደበሩ ይተዉ።';

  @override
  String get batteryGuideOppo => 'Oppo እና Realme በዳራ ያሉ መተግበሪያዎችን ያቆማሉ። በሚቀጥለው ማያ Kryfoን አግኝተው Auto launchን ይፍቀዱ። በBattery ስርም የዳራ እንቅስቃሴ ይፍቀዱለት።';

  @override
  String get batteryGuideVivo => 'Vivo በዳራ ያሉ መተግበሪያዎችን ያቆማል። በሚቀጥለው ማያ Kryfoን አግኝተው በዳራ እንዲጀምር ይፍቀዱ። በBattery ስርም ከፍተኛ የዳራ ኃይል አጠቃቀም ይፍቀዱለት።';

  @override
  String get batteryGuideSamsung => 'Samsung ጥቅም ላይ ያልዋሉ ብሎ የሚያስባቸውን መተግበሪያዎች ያስተኛል። በሚቀጥለው ማያ Background usage limitsን ከፍተው Kryfoን ወደ Never sleeping apps ያክሉ።';

  @override
  String get batteryGuideOnePlus => 'OnePlus በዳራ ያሉ መተግበሪያዎችን ያቆማል። በሚቀጥለው ማያ Kryfoን አግኝተው Auto launchን ይፍቀዱ። በBattery ስር ወደ Don\'t optimize ያዘጋጁት።';

  @override
  String get batteryGuideXiaomiTitle => 'Kryfo እንዲሠራ ያድርጉ';

  @override
  String get batteryGuideXiaomi => 'Xiaomi autostart በርቶ እንኳ በዳራ ያሉ መተግበሪያዎችን ያቆማል። መልእክቶች እንዲመጡ፦';

  @override
  String get batteryGuideXiaomiStep1 => 'Autostart፦ ለKryfo ያብሩት።';

  @override
  String get batteryGuideXiaomiStep2 => 'Battery saver፦ Kryfoን ወደ No restrictions ያዘጋጁ።';

  @override
  String get batteryGuideXiaomiStep3 => 'Recent apps፦ Kryfoን ተጭነው ይያዙና መቆለፊያውን መታ ያድርጉ፣ Clear all እና የስልኩ ማጽዳት እንዲተዉት።';

  @override
  String get batteryGuideXiaomiAfter => 'ስልክዎ ቢሆንም Kryfoን ካቆመ፣ እንደገና እስኪከፍቱት ድረስ ምንም አይደርስም።';

  @override
  String get notificationsNewEncryptedMessagesFrom => 'ከእውቂያዎችዎ አዲስ የተመሰጠሩ መልእክቶች';

  @override
  String get notificationsNewMessage => 'አዲስ መልእክት';

  @override
  String get notificationsNewEncryptedMessagesFromYourContacts => 'ከእውቂያዎችዎ አዲስ የተመሰጠሩ መልእክቶች';

  @override
  String get notificationsNewMessage2 => 'አዲስ መልእክት';

  @override
  String get notificationsSomeone => 'አንድ ሰው';

  @override
  String get notificationsEncrypted => 'የተመሰጠረ';

  @override
  String get rooms24h => '24 ሰ';

  @override
  String roomsD(Object inDays) {
    return '$inDays ቀ';
  }

  @override
  String roomsH(Object inHours) {
    return '$inHours ሰ';
  }

  @override
  String get rooms24Hours => '24 ሰዓታት';

  @override
  String roomsDays(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ቀናት',
      one: '$countString ቀን',
    );
    return '$_temp0';
  }

  @override
  String get roomsAnHour => 'አንድ ሰዓት';

  @override
  String get roomsAboutAnHour => 'ወደ አንድ ሰዓት ገደማ';

  @override
  String roomsHours(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ሰዓታት',
      one: '$countString ሰዓት',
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
      other: 'ወደ $countString ሰዓታት ገደማ',
      one: 'ወደ $countString ሰዓት ገደማ',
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
      other: '$countString ደቂቃዎች',
      one: '$countString ደቂቃ',
    );
    return '$_temp0';
  }

  @override
  String get roomsAMinute => 'አንድ ደቂቃ';

  @override
  String get roomsExpired => 'ጊዜው አልፏል';

  @override
  String roomsDH(Object inDays, Object h) {
    return '$inDays ቀ $h ሰ';
  }

  @override
  String roomsHM(Object inHours, Object m) {
    return '$inHours ሰ $m ደ';
  }

  @override
  String roomsM(Object inMinutes) {
    return '$inMinutes ደ';
  }

  @override
  String scamShieldGivesUsedName(Object shown) {
    return 'ራሱን $shown ይላል፣ እዚህ ያለ ሰው የሚጠራበት ስም ነው';
  }

  @override
  String scamShieldWarning(Object noticed) {
    return '$noticed። ላላገኟቸው ሰዎች ገንዘብ ወይም ኮድ አይላኩ።';
  }

  @override
  String get scamShieldAsksForSecret => 'ኮድ፣ PIN ወይም የመልሶ ማግኛ ቃላትን ይጠይቃል';

  @override
  String get scamShieldAsksForMoneyFast => 'ገንዘብ በችኮላ ይጠይቃል';

  @override
  String get scamShieldPromisesProfit => 'ቀላል ትርፍ ቃል ይገባል';

  @override
  String get scamShieldClaimsSupport => 'ከKryfo ወይም ከድጋፍ ቡድን ነኝ ይላል';

  @override
  String get scamShieldDismiss => 'አሰናብት';

  @override
  String scamShieldNameMatchesYourContact(Object shown) {
    return 'ስሙ ከእውቂያዎ $shown ጋር ይመሳሰላል';
  }

  @override
  String get scamShieldLinksToALookalike => 'የታወቀ ድረ ገጽ ወደሚመስል ገጽ ይወስዳል';

  @override
  String get commonBack => 'ተመለስ';

  @override
  String get archivedArchived => 'በማህደር';

  @override
  String get archivedCount0 => 'ምንም';

  @override
  String get archivedCount1 => 'አንድ';

  @override
  String get archivedCount2 => 'ሁለት';

  @override
  String get archivedCount3 => 'ሦስት';

  @override
  String get archivedCount4 => 'አራት';

  @override
  String get archivedCount5 => 'አምስት';

  @override
  String get archivedCount6 => 'ስድስት';

  @override
  String get archivedCount7 => 'ሰባት';

  @override
  String get archivedCount8 => 'ስምንት';

  @override
  String get archivedCount9 => 'ዘጠኝ';

  @override
  String get archivedCount10 => 'አሥር';

  @override
  String get archivedChatRestingHereIt => 'ውይይቱ እዚህ እያረፈ ነው። እስኪጽፉ ድረስ ጸጥ ይላል፣ ከዚያ ወደ ላይ ይመለሳል።';

  @override
  String get archivedChatsRestingHere => 'ውይይቶች እዚህ እያረፉ ናቸው። አንድ ሰው እስኪጽፍ ድረስ ጸጥ ይላሉ፣ ከዚያ ወደ ላይ ይመለሳሉ።';

  @override
  String get archivedNothingArchived => 'በማህደር ምንም የለም';

  @override
  String get archivedArchivedChatsAreStill => 'በማህደር ያሉ ውይይቶች አሁንም ከጫፍ እስከ ጫፍ የተመሰጠሩ ናቸው';

  @override
  String get archivedUnarchive => 'ከማህደር አውጣ';

  @override
  String get avatarPickerThePeopleYouMessage => 'መልእክት የሚልኩላቸው ሰዎችም ይህን ያያሉ';

  @override
  String get avatarPickerBackToYourInitial => 'ወደ መነሻ ፊደልዎ ይመለሱ';

  @override
  String get avatarPickerThatOneIsYours => 'ያ የእርስዎ ነው';

  @override
  String get avatarPickerPickAFace => 'ፊት ይምረጡ';

  @override
  String get commonSave => 'አስቀምጥ';

  @override
  String get backupPassphraseMustBeAt => 'የይለፍ ሐረጉ ቢያንስ 12 ቁምፊዎች መሆን አለበት';

  @override
  String backupPassphraseAtLeast(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'ቢያንስ $countString ቁምፊዎች';
  }

  @override
  String get backupPassphrasesDonTMatch => 'የይለፍ ሐረጎቹ አይዛመዱም';

  @override
  String get backupBackupSavedKeepThe => 'ምትኬ ተቀምጧል · የይለፍ ሐረጉን በጥንቃቄ ይያዙ';

  @override
  String get backupKryfoBackup => 'የKryfo ምትኬ';

  @override
  String get backupYourEncryptedKryfoBackup => 'የተመሰጠረው የKryfo ምትኬዎ። ይህን ፋይል እና የይለፍ ሐረግዎን በጥንቃቄ ይያዙ። ለመመለስ ሁለቱም ያስፈልጋሉ።';

  @override
  String get backupBackUpKryfo => 'የKryfo ምትኬ ይያዙ';

  @override
  String get backupBackUp => 'ምትኬ ይያዙ';

  @override
  String get backupACopyToKeep => 'የሚቀመጥ ቅጂ። ይህ ስልክ እንዳለ ይቀጥላል።';

  @override
  String get backupACopyToKeepDesk => 'የሚቀመጥ ቅጂ። ይህ ኮምፒውተር እንዳለ ይቀጥላል።';

  @override
  String get backupMoveToAnotherDevice => 'ወደ ሌላ መሣሪያ ያዛውሩ';

  @override
  String get backupTheFileTakesThis => 'ፋይሉ ይህን ማንነት ይዞ ይሄዳል። ከተፈጠረ በኋላ ይህ ስልክ ይቆማል፦ አዲስ ነገር እዚህ አይደርስም፣ ከዚህ የተላከም ለማንም አይደርስም።';

  @override
  String get backupTheFileTakesThisDesk => 'ፋይሉ ይህን ማንነት ይዞ ይሄዳል። ከተፈጠረ በኋላ ይህ ኮምፒውተር ይቆማል፦ አዲስ ነገር እዚህ አይደርስም፣ ከዚህ የተላከም ለማንም አይደርስም።';

  @override
  String get backupOneEncryptedFileYour => 'አንድ የተመሰጠረ ፋይል፦ ማንነትዎ፣ እውቂያዎችዎ፣ እያንዳንዱ መልእክት፣ እና እያንዳንዱ ፎቶ፣ የድምፅ ማስታወሻ እና ፋይል። በሌላው መሣሪያ ላይ በይለፍ ሐረጉ ያስገቡት። እስኪያስገቡት ድረስ ሐሳብዎን ቀይረው በዚህ ስልክ መቆየት ይችላሉ።';

  @override
  String get backupOneEncryptedFileYourIdentityYour => 'አንድ የተመሰጠረ ፋይል፦ ማንነትዎ፣ እውቂያዎችዎ፣ እያንዳንዱ መልእክት፣ እና አሁን በዚህ ስልክ ላይ ያለ እያንዳንዱ ፎቶ፣ የድምፅ ማስታወሻ እና ፋይል። ከዛሬ በኋላ የሚባለው አይካተትም፣ ስለዚህ ሲያስፈልግ ሌላ ይፍጠሩ። ለመመለስ ፋይሉ እና የይለፍ ሐረጉ ሁለቱም ያስፈልጋሉ።';

  @override
  String get backupOneEncryptedFileYourIdentityYourDesk => 'አንድ የተመሰጠረ ፋይል፦ ማንነትዎ፣ እውቂያዎችዎ፣ እያንዳንዱ መልእክት፣ እና አሁን በዚህ ኮምፒውተር ላይ ያለ እያንዳንዱ ፎቶ፣ የድምፅ ማስታወሻ እና ፋይል። ከዛሬ በኋላ የሚባለው አይካተትም፣ ስለዚህ ሲያስፈልግ ሌላ ይፍጠሩ። ለመመለስ ፋይሉ እና የይለፍ ሐረጉ ሁለቱም ያስፈልጋሉ።';

  @override
  String get backupPassphrase => 'የይለፍ ሐረግ';

  @override
  String get backupConfirmPassphrase => 'የይለፍ ሐረጉን ያረጋግጡ';

  @override
  String backupWriting(Object progress) {
    return 'በመጻፍ ላይ… $progress';
  }

  @override
  String get backupSaveComesAfter => 'ሲዘጋጅ የት እንደሚያስቀምጡት ይመርጣሉ።';

  @override
  String get backupSaving => 'በማስቀመጥ ላይ…';

  @override
  String backupSavedIn(String place) {
    return 'ምትኬ በ$place ተቀምጧል · የይለፍ ሐረጉን በጥንቃቄ ይያዙ';
  }

  @override
  String get backupNotSaved => 'ምትኬው አልተቀመጠም። ፋይሉ አሁንም እዚህ አለ።';

  @override
  String get backupNotSavedNoSpace => 'ለማስቀመጥ በመረጡት ቦታ በቂ ቦታ አልነበረም። ፋይሉ አሁንም እዚህ ስላለ ሌላ ቦታ ይምረጡ ወይም ቦታ ያስለቅቁ።';

  @override
  String get backupShareInstead => 'በምትኩ ያጋሩ';

  @override
  String get backupSavedUnchecked => 'ምትኬ ተቀምጧል፣ ግን Kryfo ቅጂውን ማረጋገጥ አልቻለም';

  @override
  String get backupHandedOver => 'ምትኬ ለመረጡት መተግበሪያ ተሰጥቷል · መድረሱን ያረጋግጡ';

  @override
  String get backupMoveReachedTitle => 'ፋይሉ አዲሱ ስልክዎ ደርሷል?';

  @override
  String get backupMoveReachedTitleDesk => 'ፋይሉ አዲሱ መሣሪያዎ ደርሷል?';

  @override
  String get backupMoveReachedLine => 'እዚያ እስኪከፍቱት ድረስ ይህን ስልክ ይያዙ።';

  @override
  String get backupMoveReachedLineDesk => 'እዚያ እስኪከፍቱት ድረስ ይህን ኮምፒውተር ይያዙ።';

  @override
  String get backupFinishTheMove => 'ዝውውሩን ያጠናቅቁ';

  @override
  String get backupNotYet => 'ገና ነው';

  @override
  String get backupCreating => 'በመፍጠር ላይ…';

  @override
  String get backupMakeTheFileAnd => 'ፋይሉን ፈጥረው ያዛውሩ';

  @override
  String get backupCreateBackup => 'ምትኬ ይፍጠሩ';

  @override
  String get backupNotMade => 'ምትኬው ሊፈጠር አልቻለም። እንደገና ይሞክሩ።';

  @override
  String get backupNoSpace => 'ምትኬውን ለመፍጠር በዚህ ስልክ ላይ በቂ ነጻ ቦታ የለም። ቦታ አስለቅቀው እንደገና ይሞክሩ።';

  @override
  String get backupNoSpaceDesk => 'ምትኬውን ለመፍጠር በዚህ ኮምፒውተር ላይ በቂ ነጻ ቦታ የለም። ቦታ አስለቅቀው እንደገና ይሞክሩ።';

  @override
  String get commonPhoneFull => 'ስልኩ ሞልቷል። ቦታ አስለቅቀው እንደገና ይሞክሩ።';

  @override
  String get commonPhoneFullDesk => 'ይህ ኮምፒውተር ሞልቷል። ቦታ አስለቅቀው እንደገና ይሞክሩ።';

  @override
  String get backupHiddenNotIn => 'የተደበቁ ውይይቶች በውስጡ የሉም።';

  @override
  String get backupHiddenIncluded => 'የተደበቁ ውይይቶችዎም በውስጡ አሉ።';

  @override
  String get backupMoveHiddenStay => 'የተደበቁ ውይይቶች በዚህ ስልክ ላይ ይቀራሉ፣ ከእሱ ጋርም ይጠፋሉ።';

  @override
  String get backupMoveHiddenStayDesk => 'የተደበቁ ውይይቶች በዚህ ኮምፒውተር ላይ ይቀራሉ፣ ከእሱ ጋርም ይጠፋሉ።';

  @override
  String get backupHiddenGone => 'Kryfo ሲቆለፍ የተደበቁ ውይይቶችዎ ተዘግተዋል። በPINናቸው ከፍተው ከዚያ ምትኬ ይያዙ።';

  @override
  String get blockedBlocked => 'የታገዱ';

  @override
  String get blockedNoOneIsBlocked => 'ማንም አልታገደም';

  @override
  String get commonUnblock => 'እገዳ አንሳ';

  @override
  String get bridgesConnected => 'ተገናኝቷል';

  @override
  String get bridgesFromTheTorProject => 'ከTor Project';

  @override
  String get bridgesPasteFromClipboard => 'ከቅንጥብ ሰሌዳ ይለጥፉ';

  @override
  String bridges1LineSaved(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString መስመሮች ተቀምጠዋል',
      one: '$countString መስመር ተቀምጧል',
    );
    return '$_temp0';
  }

  @override
  String get bridgesWhenYouAskFor => 'ድልድዮችን ሲጠይቁ Tor Project አድራሻዎን ያያል። ይህ የተለመደ ነው፦ Tor Browser እና እያንዳንዱ የTor መተግበሪያ ድልድዮችን የሚያገኙት እንዲህ ነው፣ የሚነግራቸውም አንድ ሰው ድልድዮችን እንደጠየቀ ብቻ ነው። ስለ ውይይቶችዎ ምንም አይደለም።';

  @override
  String get cameraNoCameraOnThis => 'በዚህ ስልክ ላይ ካሜራ የለም';

  @override
  String get cameraCameraNotAvailable => 'ካሜራ አይገኝም';

  @override
  String get cameraCameraPermissionIsOff => 'የካሜራ ፈቃድ ጠፍቷል';

  @override
  String get cameraOpenSettings => 'ቅንብሮችን ይክፈቱ';

  @override
  String get cameraCouldNotStripThat => 'ከዚያ ፎቶ መረጃውን ማስወገድ አልተቻለም፣ ስለዚህ ተትቷል';

  @override
  String get cameraNoPhotoCameOut => 'ምንም ፎቶ አልወጣም';

  @override
  String get cameraCouldNotStartRecording => 'መቅረጽ መጀመር አልተቻለም';

  @override
  String get cameraTheRecordingWasLost => 'ቀረጻው ጠፍቷል';

  @override
  String get cameraACopyIsIn => 'ቅጂ በፎቶዎችዎ ውስጥ አለ';

  @override
  String get cameraCouldNotSaveA => 'በዚህ ስልክ ላይ ቅጂ ማስቀመጥ አልተቻለም';

  @override
  String get cameraTooLongForA => 'ለመልእክት በጣም ረጅም ነው · ቢበዛ 50 MB';

  @override
  String get cameraNeverSavedToYour => 'በፎቶዎችዎ ውስጥ በጭራሽ አይቀመጥም';

  @override
  String get cameraNoExifNeverSaved => 'EXIF የለም፣ በፎቶዎችዎ ውስጥ በጭራሽ አይቀመጥም';

  @override
  String get cameraRec => 'ቀረጻ';

  @override
  String get cameraSwitchCamera => 'ካሜራ ይቀይሩ';

  @override
  String get cameraStopRecording => 'መቅረጽ ያቁሙ';

  @override
  String get cameraStartRecording => 'መቅረጽ ይጀምሩ';

  @override
  String get cameraTakeAPhoto => 'ፎቶ ያንሱ';

  @override
  String get cameraKeepACopy => 'ቅጂ ያስቀምጡ';

  @override
  String get cameraUseThis => 'ይህን ይጠቀሙ';

  @override
  String get chatYouAreOfflineThis => 'ከመስመር ውጪ ነዎት · እንደገና ሲገናኙ ይህ በራሱ ይላካል';

  @override
  String get chatStillConnectingToTor => 'አሁንም ከTor ጋር በመገናኘት ላይ · በራሱ ይላካል';

  @override
  String chatS(Object seconds) {
    return '$seconds ሰከ';
  }

  @override
  String chatM(Object seconds) {
    return '$seconds ደ';
  }

  @override
  String chatH(Object seconds) {
    return '$seconds ሰ';
  }

  @override
  String chatD(Object seconds) {
    return '$seconds ቀ';
  }

  @override
  String get chat0s => '0 ሰከ';

  @override
  String chatHM(Object h, Object m) {
    return '$h ሰ $m ደ';
  }

  @override
  String chatMS(Object m, Object s) {
    return '$m ደ $s ሰከ';
  }

  @override
  String chatS2(Object s) {
    return '$s ሰከ';
  }

  @override
  String get chatNewMessages => 'አዲስ መልእክቶች';

  @override
  String chatEarlierMessagesArrived(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ቀደም ያሉ መልእክቶች ደርሰዋል',
      one: '$countString ቀደም ያለ መልእክት ደርሷል',
    );
    return '$_temp0';
  }

  @override
  String get chatUnsave => 'ከተቀመጡት አስወግድ';

  @override
  String get chatForward => 'አስተላልፍ';

  @override
  String get commonShare => 'አጋራ';

  @override
  String get commonCopied => 'ተቀድቷል';

  @override
  String get commonCopy => 'ቅዳ';

  @override
  String get chatUnpin => 'ንቀል';

  @override
  String get chatPin => 'ሰካ';

  @override
  String get chatStopSending => 'መላክ አቁም';

  @override
  String get chatUnsend => 'መልስ';

  @override
  String get commonEdit => 'አርትዕ';

  @override
  String get chatYou => 'እርስዎ';

  @override
  String get chatUnsendMessage => 'መልእክቱን ይመልሱ';

  @override
  String get chatItDisappearsWithNo => 'ለሁሉም ይሰረዛል።';

  @override
  String chatThisChatHasPins(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ይህ ውይይት አስቀድሞ $countString የተሰኩ አሉት',
      one: 'ይህ ውይይት አስቀድሞ $countString የተሰካ አለው',
    );
    return '$_temp0';
  }

  @override
  String get chatUnpinThisMessage => 'ይህን መልእክት ይንቀሉ?';

  @override
  String get chatPinThisMessage => 'ይህን መልእክት ይሰኩ?';

  @override
  String get chatItLeavesThePinned => 'ለሁለታችሁም ከተሰኩት ዝርዝር ይወጣል።';

  @override
  String get chatItGoesUnderThe => 'ለሁለታችሁም በውይይቱ አናት ባለው ሰካ ስር ይገባል።';

  @override
  String get chatPinIt => 'ይሰኩት';

  @override
  String get chatNotNow => 'አሁን አይደለም';

  @override
  String get chatEditMessage => 'መልእክት ያርትዑ';

  @override
  String get chat30Seconds => '30 ሰከንድ';

  @override
  String get chat1Minute => '1 ደቂቃ';

  @override
  String get chat5Minutes => '5 ደቂቃ';

  @override
  String get chat1Hour => '1 ሰዓት';

  @override
  String get chat24Hours => '24 ሰዓት';

  @override
  String get chatGhostTimer => 'ጊዜ ያላቸው መልእክቶች';

  @override
  String get chatHowLongAfterReading => 'ከተነበቡ ከምን ያህል ጊዜ በኋላ መልእክቶች ይጥፉ? የእርስዎ ከላኩበት ጊዜ ይቆጠራሉ።';

  @override
  String get chatCamera => 'ካሜራ';

  @override
  String get chatNoExifNeverSaved => 'EXIF የለም፣ በፎቶዎችዎ ውስጥ በጭራሽ አይቀመጥም';

  @override
  String get chatGallery => 'ማዕከለ ስዕላት';

  @override
  String get chatVideo => 'ቪዲዮ';

  @override
  String get chatGifFromPhone => 'GIF ከስልክ';

  @override
  String get chatGifFromPhoneDesk => 'GIF ከኮምፒውተር';

  @override
  String get chatFile2 => 'ፋይል';

  @override
  String chatSendThis(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'እነዚህን ፋይሎች ይላኩ?',
      one: 'እነዚህን ፋይሎች ይላኩ?',
    );
    return '$_temp0';
  }

  @override
  String get chatSendIt => 'ላክ';

  @override
  String get chatCouldNotReadThat => 'ያንን ፋይል ማንበብ አልተቻለም';

  @override
  String get chatFileEmpty => 'ያ ፋይል ባዶ ነው';

  @override
  String get chatCouldNotCleanThat => 'ያንን ቪዲዮ ማጽዳት አልተቻለም';

  @override
  String get chatGifTooBig8 => 'GIF በጣም ትልቅ ነው · ቢበዛ 8 MB';

  @override
  String get chatCouldNotCleanThatGif => 'ያንን GIF ማጽዳት አልተቻለም';

  @override
  String get chatTorIsNotUp => 'Tor ገና አልተገናኘም · የሊንክ ቅድመ እይታ የለም';

  @override
  String get chatCouldnTReachIt => 'ገጹ ሊደረስ አልቻለም · የሊንክ ቅድመ እይታ የለም';

  @override
  String get chatNoTitleCameBack => 'ያ ገጽ ርዕስ የለውም · የሊንክ ቅድመ እይታ የለም';

  @override
  String get chatCouldnTFetchIt => 'ቅድመ እይታ መጫን አልተቻለም';

  @override
  String get chatNoSignalSessionRe => 'የSignal ክፍለ ጊዜ የለም፦ እንደገና ያጣምሩ';

  @override
  String get chatMessageUnavailable => 'መልእክቱ አይገኝም';

  @override
  String get chatYou2 => 'እርስዎ';

  @override
  String get chatThem => 'እነሱ';

  @override
  String get chatVoiceMessage => 'የድምፅ መልእክት';

  @override
  String get chatQuotedPhoto => 'ፎቶ';

  @override
  String get chatViewContact => 'እውቂያ ይመልከቱ';

  @override
  String get chatUnmuteNotifications => 'ማሳወቂያዎችን ድምፅ ያብሩ';

  @override
  String get chatMuteNotifications => 'ማሳወቂያዎችን ድምፅ ያጥፉ';

  @override
  String get chatArchiveChat => 'ውይይቱን በማህደር ያስቀምጡ';

  @override
  String get chatWallpaper => 'ልጣፍ';

  @override
  String get chatNoteOnThisContact => 'ስለዚህ እውቂያ ማስታወሻ';

  @override
  String get chatPinToTop => 'ወደ ላይ ይሰኩ';

  @override
  String get chatBlockContact => 'እውቂያውን ያግዱ';

  @override
  String get chatUnpinned => 'ተነቅሏል';

  @override
  String get chatPinnedToTop => 'ወደ ላይ ተሰክቷል';

  @override
  String get chatJustForYouNever => 'ለእርስዎ ብቻ። በጭራሽ አይላክም፣ ከዚህ ስልክ በጭራሽ አይወጣም።';

  @override
  String get chatJustForYouNeverDesk => 'ለእርስዎ ብቻ። በጭራሽ አይላክም፣ ከዚህ ኮምፒውተር በጭራሽ አይወጣም።';

  @override
  String get chatAQuietReminder => 'ጸጥ ያለ ማስታወሻ…';

  @override
  String get chatNoteSaved => 'ማስታወሻ ተቀምጧል';

  @override
  String get chatEveryMessageHereIs => 'እዚህ ያለ እያንዳንዱ መልእክት ከዚህ ስልክ ይሰረዛል። ይህ የእርስዎን ቅጂ ብቻ ያጸዳል። መሣሪያቸውን አይነካም።';

  @override
  String get chatEveryMessageHereIsDesk => 'እዚህ ያለ እያንዳንዱ መልእክት ከዚህ ኮምፒውተር ይሰረዛል። ይህ የእርስዎን ቅጂ ብቻ ያጸዳል። መሣሪያቸውን አይነካም።';

  @override
  String get chatClear => 'አጽዳ';

  @override
  String get chatClearChatTitle => 'ውይይቱን ያጽዱ';

  @override
  String chatClearAlsoFor(String name) {
    return 'ለ$nameም ያጽዱ';
  }

  @override
  String get chatClearOnlyYou => 'ለእርስዎ ብቻ ያጽዱ?';

  @override
  String get chatClearForBoth => 'ለሁለቱም ወገን ያጽዱ?';

  @override
  String get chatClearNeedsLatest => 'በእነሱ በኩል አዲሱ Kryfo ያስፈልጋል';

  @override
  String get chatBlockThisContact => 'ይህን እውቂያ ያግዱ?';

  @override
  String get chatTheirMessagesStopArriving => 'መልእክቶቻቸው መድረስ ያቆማሉ፣ ከውይይቶችዎም ይጠፋሉ። በጭራሽ አይነገራቸውም። ከቅንብሮች በማንኛውም ጊዜ እገዳውን ማንሳት ይችላሉ።';

  @override
  String get commonBlock => 'አግድ';

  @override
  String get chatSaved => 'የተቀመጡ';

  @override
  String get chatRemovedFromSaved => 'ከተቀመጡት ተወግዷል';

  @override
  String get chatForwardTo => 'አስተላልፍ ለ';

  @override
  String get chatNoContactsToForward => 'የሚያስተላልፉለት እውቂያ የለም';

  @override
  String get chatToday => 'ዛሬ';

  @override
  String get chatYesterday => 'ትናንት';

  @override
  String get chatThisMessageCanT => 'ይህ መልእክት ሊታይ አይችልም';

  @override
  String get chatJumpToTheNewest => 'ወደ አዲሱ ይሂዱ';

  @override
  String get chatBuildingAPrivateRoute => 'የግል መንገድ በመገንባት ላይ · የመጀመሪያው ግንኙነት ቀርፋፋ ነው፣ በኋላ ያሉት ፈጣን ናቸው። አሁን የሚልኩት ይሰለፋል፣ በራሱም ይደርሳል።';

  @override
  String get chatTheNextPhotoYou => 'የሚልኩት ቀጣዩ ፎቶ ተጠብቆ ይከፈታል · Kryfo ስክሪንሾቱን ያግዳል';

  @override
  String get chatPhotoProtectionOff => 'የፎቶ ጥበቃ ጠፍቷል';

  @override
  String get chatAcceptToReplyThey => 'ለመመለስ ይቀበሉ። እስኪቀበሉ ድረስ አንድ ተጨማሪ መልእክት መላክ ይችላሉ።';

  @override
  String chatIntroducedYouAcceptTo(Object introducer) {
    return '$introducer አስተዋውቀዎታል። ለመመለስ ይቀበሉ።';
  }

  @override
  String chatIntroducedYouSayHello(Object vouchNames) {
    return '$vouchNames አስተዋውቀዎታል። ሰላም ይበሉ። እነሱም ካርድዎን አግኝተዋል።';
  }

  @override
  String get chatIntroduceTo => 'ያስተዋውቁ ለ...';

  @override
  String get chatAcceptThemFirst => 'መጀመሪያ ይቀበሏቸው';

  @override
  String get chatMessageRequest => 'የመልእክት ጥያቄ';

  @override
  String get chatSeesInRequests => 'በጥያቄዎቻቸው ውስጥ ያዩታል፣ እዚያም መቀበል ይችላሉ።';

  @override
  String get chatWaitingForThemTo => 'ጥያቄዎን እንዲቀበሉ በመጠበቅ ላይ';

  @override
  String get chatWaitsToSend => 'ለመላክ በመጠበቅ ላይ';

  @override
  String get chatSendsWhenAccepted => 'ሲቀበሉ ይላካል';

  @override
  String get chatTheyMayNotKnow => 'እንደተቀበሉ ላያውቁ ይችላሉ';

  @override
  String get chatYouBlockedThisContact => 'ይህን እውቂያ አግደዋል';

  @override
  String get chatSupporter => 'ደጋፊ';

  @override
  String get chatEncryptedDirect => 'የተመሰጠረ · በቀጥታ';

  @override
  String get chatEncryptedOverTor => 'የተመሰጠረ · በTor';

  @override
  String get chatSearchThisChat => 'በዚህ ውይይት ይፈልጉ';

  @override
  String get chatContactOptions => 'የእውቂያ አማራጮች';

  @override
  String get commonClose => 'ዝጋ';

  @override
  String get chatFindInConversation => 'በውይይቱ ውስጥ ይፈልጉ';

  @override
  String get chatNoMatches => 'ምንም አልተገኘም';

  @override
  String chatOf(int count, int pos) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);
    final intl.NumberFormat posNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String posString = posNumberFormat.format(pos);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '*$posString* ከ$countString',
      one: '*$posString* ከ$countString',
    );
    return '$_temp0';
  }

  @override
  String get chatPreviousMatch => 'ቀዳሚ ውጤት';

  @override
  String get chatNextMatch => 'ቀጣይ ውጤት';

  @override
  String get chatPhotoUnavailable => 'ፎቶው አይገኝም';

  @override
  String get chatDelivered => 'ደርሷል';

  @override
  String get chatEdited => 'ተስተካክሏል';

  @override
  String get chatFailedTapToRetry => 'አልተሳካም · እንደገና ለመሞከር መታ ያድርጉ';

  @override
  String get chatReplyingTo => 'ለእነሱ በመመለስ ላይ';

  @override
  String get chatReplyingToYourself => 'ለራስዎ በመመለስ ላይ';

  @override
  String get chatReply => 'መልስ';

  @override
  String get chatSayHi => 'ሰላም ይበሉ።';

  @override
  String get chatTheirWordsComing => 'መልእክቶቻቸው በመንገድ ላይ ናቸው…';

  @override
  String get chatJustTheTwoOf => 'እርስዎ ሁለታችሁ ብቻ፣ ከጫፍ እስከ ጫፍ የተመሰጠረ።';

  @override
  String get chatSealLine => 'ከጫፍ እስከ ጫፍ የተመሰጠረ';

  @override
  String get chatSayHiSoThey => 'እንዲያዩዎት ሰላም ይበሉ';

  @override
  String get chatTheyWonTKnow => 'የመጀመሪያ መልእክትዎ እስኪደርስ ድረስ እንዳከሏቸው አያውቁም።';

  @override
  String get chatWave => 'እጅ ያውለብልቡ';

  @override
  String get chatMicPermissionNeeded => 'የማይክሮፎን ፈቃድ ያስፈልጋል';

  @override
  String get chatTheMicWouldNot => 'ማይክሮፎኑ አልጀመረም። እንደገና ይሞክሩ';

  @override
  String get chatReleaseToCancel => 'ለመሰረዝ ይልቀቁ';

  @override
  String get chatVoiceHiddenSlideTo => 'ድምፅ ተቀይሯል · ለመሰረዝ ያንሸራትቱ';

  @override
  String get chatSlideToCancel => 'ለመሰረዝ ያንሸራትቱ';

  @override
  String get chatGhostMode => 'ጊዜ ያላቸው መልእክቶች';

  @override
  String chatMessagesBurnAfter(Object humanBurn) {
    return 'ከ$humanBurn በኋላ ይጠፋሉ';
  }

  @override
  String get chatTimedMessages => 'ጊዜ ያላቸው መልእክቶች';

  @override
  String get chatOpenTheCamera => 'ካሜራውን ይክፈቱ';

  @override
  String get chatMessage => 'መልእክት';

  @override
  String get commonSend => 'ላክ';

  @override
  String get chatHoldToRecord => 'የድምፅ ማስታወሻ ለመቅረጽ ተጭነው ይያዙ';

  @override
  String get chatSecurityCodeChanged => 'የደህንነት ኮድ ተቀይሯል';

  @override
  String get chatCompareTitle => 'የደህንነት ቁጥሩን ያነጻጽሩ';

  @override
  String chatCompareLine(Object peerName) {
    return 'ሦስት ቃላት ሊቀዱ ይችላሉ። ይህ ውይይት በእርግጥ ከ$peerName ጋር መሆኑን ለማወቅ፣ በአካል ወይም በጥሪ የደህንነት ቁጥሩን ከእነሱ ጋር ያነጻጽሩ።';
  }

  @override
  String get chatCompareLater => 'በኋላ';

  @override
  String get chatCompareNow => 'አነጻጽር';

  @override
  String chatKeyHeldLine(Object peerName) {
    return 'ከዚህ በፊት $peerNameን አረጋግጠዋል። አዲሱን ቁጥር እስኪያረጋግጡ ወይም አዲሱን ቁልፍ እስኪቀበሉ ድረስ ምንም አይላክም። መልእክቶቻቸው አሁንም ይደርሳሉ።';
  }

  @override
  String get chatCheckTheNumber => 'ቁጥሩን ያረጋግጡ';

  @override
  String get chatAcceptNewKey => 'አዲሱን ቁልፍ ይቀበሉ';

  @override
  String get chatAcceptNewKeyTitle => 'አዲሱን ቁልፋቸውን ይቀበሉ?';

  @override
  String chatAcceptNewKeyLine(Object peerName) {
    return 'ከዚያ Kryfo ያለ ማረጋገጫ ወደ አዲሱ ቁልፍ ይልካል፣ $peerNameም የተረጋገጠ ተብሎ አይመዘገብም። በማንኛውም ጊዜ እንደገና ማረጋገጥ ይችላሉ።';
  }

  @override
  String chatMayHaveReinstalledOr(Object peerName) {
    return '$peerName እንደገና ጭነው ሊሆን ይችላል፣ ወይም አንድ ሰው እነሱን እያስመሰለ ሊሆን ይችላል። እርግጠኛ ለመሆን የደህንነት ቁጥሮችን ያነጻጽሩ።';
  }

  @override
  String get chatOk => 'እሺ';

  @override
  String get chatVerify => 'አረጋግጥ';

  @override
  String get cleanKryfoCanTClean => 'Kryfo ይህን አይነት ፋይል ገና ማጽዳት አይችልም።';

  @override
  String get cleanThisIsAMotion => 'ይህ የሚንቀሳቀስ ፎቶ ነው።';

  @override
  String get cleanThisPictureIsToo => 'ይህ ምስል እዚህ ለማጽዳት በጣም ትልቅ ነው።';

  @override
  String get cleanThisFileIsDamaged => 'ይህ ፋይል ተበላሽቷል ወይም ተቆርጧል።';

  @override
  String get cleanKryfoCouldNotMake => 'Kryfo ይህን ማጽዳት አልቻለም።';

  @override
  String get cleanNotEnoughRoomOn => 'በስልኩ ላይ በቂ ቦታ የለም።';

  @override
  String get cleanNotEnoughRoomOnDesk => 'በኮምፒውተሩ ላይ በቂ ቦታ የለም።';

  @override
  String get cleanKryfoCouldNotOpen => 'Kryfo ያንን ፋይል መክፈት አልቻለም።';

  @override
  String get cleanItCleansJpegPng => 'JPEG፣ PNG፣ WebP፣ HEIC፣ AVIF፣ GIF፣ MP4 እና MOVን ያጸዳል። ምንም አልተቀየረም።';

  @override
  String get cleanItHoldsAShort => 'ከምስሉ አጠገብ አጭር ቪዲዮ ይዟል፣ Kryfo ደግሞ ያንን ክፍል ገና ማጽዳት አይችልም። በካሜራዎ ውስጥ እንቅስቃሴን ያጥፉ፣ ወይም ስክሪንሾቱን ይላኩ።';

  @override
  String get cleanPicturesOver64Mb => 'ከ64 MB በላይ የሆኑ ምስሎች በስልኩ ላይ አይጸዱም። ምንም አልተቀየረም።';

  @override
  String get cleanPicturesOver64MbDesk => 'ከ64 MB በላይ የሆኑ ምስሎች በኮምፒውተር ላይ አይጸዱም። ምንም አልተቀየረም።';

  @override
  String get cleanKryfoCouldNotRead => 'Kryfo እስከ መጨረሻው ማንበብ ስላልቻለ ንጹህ አይለውም። ምንም ቅጂ አልተፈጠረም።';

  @override
  String get cleanSomethingInsideIsOf => 'ውስጡ እንዴት እንደሚያስወግደው የማያውቀው አይነት ነገር አለ፣ ስለዚህ ምንም ቅጂ አልተፈጠረም።';

  @override
  String get cleanFreeSomeSpaceAnd => 'ቦታ አስለቅቀው እንደገና ይሞክሩ። ምንም አልተቀየረም።';

  @override
  String get cleanTheAppThatShared => 'ያጋራው መተግበሪያ መልሶ ወስዶት ሊሆን ይችላል። እንደገና ለማጋራት ይሞክሩ።';

  @override
  String get cleanTheAppThatSharedDesk => 'ተዛውሮ ሊሆን ይችላል፣ ወይም ሌላ መተግበሪያ ይዞት ሊሆን ይችላል። እንደገና ለመምረጥ ይሞክሩ።';

  @override
  String get cleanNoAppOnThis => 'በዚህ ስልክ ላይ ያለ ምንም መተግበሪያ ፋይሉን አልወሰደም።';

  @override
  String get cleanCouldNotSaveIt => 'ማስቀመጥ አልተቻለም። ስልኩ ቦታ እንዳለው ያረጋግጡ።';

  @override
  String get cleanCouldNotSaveItDesk => 'ማስቀመጥ አልተቻለም። ኮምፒውተሩ ቦታ እንዳለው ያረጋግጡ።';

  @override
  String get cleanTheOriginalIsGone => 'ዋናው ጠፍቷል። ንጹሁ ቅጂ ይቀራል።';

  @override
  String get cleanAndroidWouldNotDelete => 'Android አልሰረዘውም። ከማዕከለ ስዕላቱ በእጅዎ ያስወግዱት።';

  @override
  String get cleanCleanCopy => 'ንጹህ ቅጂ';

  @override
  String get cleanShareCleanCopy => 'ንጹህ ቅጂ ያጋሩ';

  @override
  String get cleanSaveToGallery => 'ወደ ማዕከለ ስዕላት ያስቀምጡ';

  @override
  String get cleanSaveToGalleryDesk => 'ንጹህ ቅጂ ያስቀምጡ';

  @override
  String get commonStop => 'አቁም';

  @override
  String get cleanReadingTheFile => 'ፋይሉን በማንበብ ላይ';

  @override
  String get cleanCleaning => 'በማጽዳት ላይ';

  @override
  String cleanOf(Object prettySize, Object prettySize2) {
    return '$prettySize ከ$prettySize2';
  }

  @override
  String get cleanEverythingStaysOnThis => 'ሁሉም ነገር በዚህ ስልክ ላይ ይቀራል።';

  @override
  String get cleanEverythingStaysOnThisDesk => 'ሁሉም ነገር በዚህ ኮምፒውተር ላይ ይቀራል።';

  @override
  String get cleanAlreadyClean => 'አስቀድሞ ንጹህ ነው።';

  @override
  String get cleanClean => 'ንጹህ።';

  @override
  String get cleanThereWasNothingTo => 'የሚገኝ ምንም ነገር አልነበረም።';

  @override
  String get cleanNothingLeftToFind => 'የሚገኝ ምንም አልቀረም።';

  @override
  String get cleanSameVideoSameQuality => 'ያው ቪዲዮ፣ ያው ጥራት';

  @override
  String get cleanSamePictureSameQuality => 'ያው ምስል፣ ያው ጥራት';

  @override
  String get cleanSamePicture => 'ያው ምስል';

  @override
  String cleanRemoved(Object label) {
    return '$label፣ ተወግዷል';
  }

  @override
  String get cleanRemoved2 => 'ተወግዷል';

  @override
  String get cleanWithTheLocationInside => 'አካባቢው በውስጡ እያለ። ያንን የሚያገኝ ሰው መንገድዎን ያገኛል።';

  @override
  String get cleanWithEverythingItKnew => 'የሚያውቀው ሁሉ አሁንም በውስጡ እያለ።';

  @override
  String get cleanOriginal => 'ዋናው';

  @override
  String get cleanClean2 => 'ንጹህ';

  @override
  String get cleanSavedToYourGallery => 'ወደ ማዕከለ ስዕላትዎ ተቀምጧል።';

  @override
  String get cleanSavedToYourGalleryDesk => 'በመረጡት ቦታ ተቀምጧል።';

  @override
  String cleanTheOriginalIsStill(Object what) {
    return 'ዋናውም አሁንም አለ፣ $what';
  }

  @override
  String cleanTheOriginalIsStillWhereIt(Object what) {
    return 'ዋናው አሁንም በነበረበት አለ፣ $what Kryfo ከዚህ ሊያስወግደው አይችልም፣ ስለዚህ በመጣበት መተግበሪያ ውስጥ ይሰርዙት።';
  }

  @override
  String get cleanDeleteTheOriginal => 'ዋናውን ይሰርዙ';

  @override
  String get cleanKeepBoth => 'ሁለቱንም ያስቀምጡ';

  @override
  String get commonDone => 'ተጠናቋል';

  @override
  String get cleanAndroidWillAskYou => 'ANDROID እንዲያረጋግጡ ይጠይቅዎታል';

  @override
  String get contactYourNameForThem => 'ለእነሱ የሰጡት ስም';

  @override
  String get contactStaysOnThisPhone => 'በዚህ ስልክ ላይ ይቀራል። እነሱ በጭራሽ አያዩትም።';

  @override
  String get contactStaysOnThisPhoneDesk => 'በዚህ ኮምፒውተር ላይ ይቀራል። እነሱ በጭራሽ አያዩትም።';

  @override
  String get contactClear => 'አጽዳ';

  @override
  String get contactMessage => 'መልእክት';

  @override
  String get contactKeysVerified => 'ቁልፎች ተረጋግጠዋል';

  @override
  String get contactVerifyKeys => 'ቁልፎችን ያረጋግጡ';

  @override
  String get contactVouches => 'ምስክርነቶች';

  @override
  String get contactUnmute => 'ድምፅ አብራ';

  @override
  String get contactMute => 'ድምፅ አጥፋ';

  @override
  String get contactUnpin => 'ንቀል';

  @override
  String get contactPinToTop => 'ወደ ላይ ይሰኩ';

  @override
  String get contactArchive => 'ማህደር';

  @override
  String get contactOutOfTheList => 'እንደገና እስኪጽፉ ድረስ ከዝርዝሩ ውጪ';

  @override
  String contactBlock(Object name) {
    return '$nameን ያግዱ?';
  }

  @override
  String get contactTheirMessagesStopArriving => 'መልእክቶቻቸው መድረስ ያቆማሉ። አይነገራቸውም።';

  @override
  String get contactDeleteChat => 'ውይይቱን ይሰርዙ';

  @override
  String get contactMessagesAndContactGone => 'መልእክቶችና እውቂያው፣ ከዚህ ስልክ ይጠፋሉ';

  @override
  String get contactMessagesAndContactGoneDesk => 'መልእክቶችና እውቂያው፣ ከዚህ ኮምፒውተር ይጠፋሉ';

  @override
  String get contactDeleteThisChat => 'ይህን ውይይት ይሰርዙ?';

  @override
  String get contactEveryMessageAndThe => 'እያንዳንዱ መልእክትና እውቂያው ከዚህ ስልክ ይጠፋሉ። ለእነሱ ምንም አይላክም።';

  @override
  String get contactEveryMessageAndTheDesk => 'እያንዳንዱ መልእክትና እውቂያው ከዚህ ኮምፒውተር ይጠፋሉ። ለእነሱ ምንም አይላክም።';

  @override
  String get commonDelete => 'ሰርዝ';

  @override
  String get contactDeleted => 'ተሰርዟል';

  @override
  String get contactToday => 'ዛሬ';

  @override
  String contactD(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ቀ',
      one: '$count ቀ',
    );
    return '$_temp0';
  }

  @override
  String contactMo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ወራት',
      one: '$count ወር',
    );
    return '$_temp0';
  }

  @override
  String contactY(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ዓመታት',
      one: '$count ዓመት',
    );
    return '$_temp0';
  }

  @override
  String get contactVerified => 'ተረጋግጧል';

  @override
  String get contactChatting => 'ውይይት';

  @override
  String get contactNothingSharedYet => 'ገና ምንም አልተጋራም';

  @override
  String contactSharedMedia(Object count) {
    return 'የተጋራ ሚዲያ · $count';
  }

  @override
  String get donateBitcoin => 'Bitcoin';

  @override
  String get donateText => '₿';

  @override
  String get donateBadgeUnlocks => 'ባጅ ያስገኛል';

  @override
  String get donateMonero => 'Monero';

  @override
  String get donateManualNoBadge => 'በእጅ · ባጅ የለም';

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
        'supporter': 'ቀደም ሲል ያደረጉት የbitcoin ክፍያ ታይቷል · የደጋፊ ባጅ ተከፍቷል',
        'patron': 'ቀደም ሲል ያደረጉት የbitcoin ክፍያ ታይቷል · የባለውለታ ባጅ ተከፍቷል',
        'guardian': 'ቀደም ሲል ያደረጉት የbitcoin ክፍያ ታይቷል · የጠባቂ ባጅ ተከፍቷል',
        'other': 'ቀደም ሲል ያደረጉት የbitcoin ክፍያ ታይቷል · የደጋፊ ባጅ ተከፍቷል',
      },
    );
    return '$_temp0';
  }

  @override
  String get donateSupport => 'ይደግፉ';

  @override
  String get donateKeepKryfo => 'Kryfoን *ነጻ* ያድርጉት';

  @override
  String get donateNoAdsNoInvestors => 'ማስታወቂያ የለም፣ ባለሀብት የለም፣ የሚሸጥ ነገር የለም። የሚሠራው ደጋፊዎች በሚሰጡት ነው።';

  @override
  String get donateBackItAnonymouslyBadge => 'ማንነትዎን ሳያሳውቁ ይደግፉ። ባጁ በፍላጎትዎ።\n*እያንዳንዱ የግላዊነት ባህሪ ነጻ ነው።*';

  @override
  String get donateAuditTitle => 'የደህንነት ኦዲትን ለመደገፍ ይርዱ';

  @override
  String get donateAuditLine => 'እዚህ የሚደረጉ ልገሳዎች ለገለልተኛ ኦዲት ይውላሉ። ሙሉ ሪፖርቱ ለሕዝብ ይፋ ይሆናል።';

  @override
  String get donateCard => 'ካርድ';

  @override
  String get donateCardOneTime => 'በአሳሽዎ ውስጥ የአንድ ጊዜ ልገሳ። መጠኑን እርስዎ ይመርጣሉ።';

  @override
  String get donateCardMarios => 'የፋይናንስ አስተናጋጃችን እስኪዘጋጅ ድረስ የካርድ ክፍያዎች በቀጥታ ወደ Marios ይሄዳሉ።';

  @override
  String get donateCardSeesName => 'የክፍያ ኩባንያው ስምዎን ያያል። crypto የግል መንገዱ ነው።';

  @override
  String get donateCardPay => 'በካርድ ይክፈሉ';

  @override
  String get donateNoBitcoinCard => 'bitcoin የለዎትም? በካርድ ይክፈሉ';

  @override
  String get donateCardNoBadge => 'የካርድ ልገሳዎች ባጅ አያስገኙም።';

  @override
  String donateAddressCheckItAgainst(Object coinName) {
    return 'የ$coinName አድራሻ · ከኪስ ቦርሳዎ ጋር ያረጋግጡት';
  }

  @override
  String get donateAddressCopiedClearsIn => 'አድራሻ ተቀድቷል · በ60 ሰከንድ ይጠፋል';

  @override
  String get donateCopyAddress => 'አድራሻውን ይቅዱ';

  @override
  String get donateBitcoinIsVerifiedBy => 'bitcoin በራሳችን node ይረጋገጣል፣ ስለዚህ ክፍያው እንደደረሰ ባጅዎ በራሱ ይከፈታል።';

  @override
  String get donateWeCanTVerify => 'ስለእርስዎ የውጭ አገልግሎት ሳንጠይቅ ይህን chain ማረጋገጥ አንችልም፣ ስለዚህ አናደርገውም። ከፈለጉ ይላኩ። ባጅ አያስገኝም።';

  @override
  String get donateBitcoinBadgesNeedOnion => 'የbitcoin ባጆች ግላዊ ያስፈልጋቸዋል';

  @override
  String get donateSwitchToOnion => 'ወደ ግላዊ ይቀይሩ';

  @override
  String get donatePayWithBitcoin => 'በbitcoin ይክፈሉ  →';

  @override
  String get donateBadgesStartAt20 => 'ባጆች ከ\$20 ይጀምራሉ';

  @override
  String get donateShowTheAddress => 'አድራሻውን አሳይ';

  @override
  String donateReviewAmount(String amount) {
    return '$amount በbitcoin';
  }

  @override
  String get donateWhatTheBadgeGives => 'ባጁ የሚሰጠው';

  @override
  String get donateGivesMark => 'ከስምዎ አጠገብ ምልክት። ማን እንደሚያየው፣ ማንም ቢሆን፣ እርስዎ ይመርጣሉ።';

  @override
  String get donateGivesReceipt => 'በዚህ ስልክ ላይ የተቀመጠ የተፈረመ ደረሰኝ። ያለ መለያ ባጁን ያረጋግጣል።';

  @override
  String get donateGivesReceiptDesk => 'በዚህ ኮምፒውተር ላይ የተቀመጠ የተፈረመ ደረሰኝ። ያለ መለያ ባጁን ያረጋግጣል።';

  @override
  String get donateGivesFree => 'ባጅ ቢኖርም ባይኖርም እያንዳንዱ የግላዊነት ባህሪ ነጻ ሆኖ ይቀራል።';

  @override
  String get donateAddressOnTap => 'ከታች መታ ሲያደርጉ አድራሻው ይፈጠራል። ለአንድ ሰዓት የእርስዎ ሆኖ ይቆያል፣ ስለዚህ ሲመለሱ ያንኑ ያገኛሉ።';

  @override
  String get donateBitcoinBusy => 'bitcoin አሁን ተጨናንቋል። በኋላ እንደገና ይሞክሩ ወይም በካርድ ይክፈሉ።';

  @override
  String get donateBusyPlainAddress => 'አሁንም ወደ ታችኛው አድራሻ bitcoin መላክ ይችላሉ። ባጅ አያስገኝም።';

  @override
  String get donateSameAddressAgain => 'ይህ ቀደም ሲል የከፈቱት አድራሻ ነው። አስቀድመው ልከው ከሆነ እዚህ ይጠብቁ።';

  @override
  String get donateReachingThePaymentService => 'በTor በኩል የክፍያ አገልግሎቱን በመድረስ ላይ…';

  @override
  String get donateThisCanTakeUp => 'ይህ አንድ ወይም ሁለት ደቂቃ ሊወስድ ይችላል';

  @override
  String donateSThisCanTake(Object waited) {
    return '$waited ሰከንድ · ይህ አንድ ወይም ሁለት ደቂቃ ሊወስድ ይችላል';
  }

  @override
  String get donateUseTheAddressInstead => 'በምትኩ አድራሻውን ይጠቀሙ';

  @override
  String get donateThePaymentServiceIs => 'የክፍያ አገልግሎቱ Onion ነው፣ የሚደርሰውም በግላዊ ብቻ ነው። ምንም አልተላከም።';

  @override
  String get donateTorWasSlowTo => 'Tor የክፍያ አገልግሎቱን ለመድረስ ዘገየ። ወደ ታችኛው አድራሻ መለገስ ይችላሉ፣ ግን ባጅዎ በራሱ አይከፈትም። ለባጁ በኋላ እንደገና ይሞክሩ።';

  @override
  String get donateThePaymentServiceIsHavingTrouble => 'የክፍያ አገልግሎቱ አሁን ችግር አለበት። አሁንም ወደ ታችኛው አድራሻ መለገስ ይችላሉ፣ ግን ባጅዎ በራሱ አይከፈትም። ለባጁ በኋላ እንደገና ይሞክሩ።';

  @override
  String get commonTryAgain => 'እንደገና ይሞክሩ';

  @override
  String donateBtc(Object btc) {
    return '$btc BTC';
  }

  @override
  String donateSendExactlyThisAmount(Object fmtLeft) {
    return 'በትክክል ይህን መጠን ይላኩ · በ$fmtLeft ጊዜው ያልፋል';
  }

  @override
  String get donateOpenWallet => 'ኪስ ቦርሳ ይክፈቱ';

  @override
  String get donateThisScreenUpdatesItself => 'ክፍያዎ እንደታየ ይህ ማያ በራሱ ይዘምናል።\nክፍት ያድርጉት። ምንም አይቀመጥም፣ ምንም አይለይዎትም።';

  @override
  String get donateWatchingTheChainFor => 'ክፍያዎን በchain ላይ በመከታተል ላይ';

  @override
  String get donateThisInvoiceExpired => 'የዚህ ደረሰኝ ጊዜ አልፏል';

  @override
  String get donateInvoicesTimeOutIf => 'ደረሰኞች ጊዜያቸው ያልፋል። ክፍያውን አስቀድመው ልከው ከሆነ ይህን ክፍት ያድርጉ፦ ለተወሰነ ጊዜ በየደቂቃው አገልግሎቱን እንደገና እንጠይቃለን፣ ቀጣዩን ጊዜ ድጋፍን ሲከፍቱም። በፈለጉ ጊዜ አዲስ ይጀምሩ።';

  @override
  String get donateNewInvoice => 'አዲስ ደረሰኝ';

  @override
  String get donateIPaidCheckAgain => 'ከፍያለሁ፣ እንደገና ያረጋግጡ';

  @override
  String get donateNoWallet => 'እዚህ የbitcoin ሊንኮችን የሚከፍት የኪስ ቦርሳ መተግበሪያ የለም። በምትኩ አድራሻውን ይቅዱ።';

  @override
  String get donateChecking => 'በማረጋገጥ ላይ…';

  @override
  String get donateNotSeenYet => 'ገና አልታየም። ክፍያ ለመታየት ጥቂት ደቂቃዎች ሊወስድ ይችላል።';

  @override
  String get donatePaymentConfirmed => 'ክፍያ ተረጋግጧል';

  @override
  String get donateThankYouForKeeping => 'Kryfoን ነጻ ስላደረጉ እናመሰግናለን።';

  @override
  String donateVerifiedOnChainYou(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'በchain ላይ ተረጋግጧል። አሁን ደጋፊ ነዎት። ይህን ማንም ሊወስድብዎ አይችልም።',
        'patron': 'በchain ላይ ተረጋግጧል። አሁን ባለውለታ ነዎት። ይህን ማንም ሊወስድብዎ አይችልም።',
        'guardian': 'በchain ላይ ተረጋግጧል። አሁን ጠባቂ ነዎት። ይህን ማንም ሊወስድብዎ አይችልም።',
        'other': 'በchain ላይ ተረጋግጧል። አሁን ደጋፊ ነዎት። ይህን ማንም ሊወስድብዎ አይችልም።',
      },
    );
    return '$_temp0';
  }

  @override
  String donateVerifiedBadgeStays(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'በchain ላይ ተረጋግጧል። እንደገና ስለሰጡ እናመሰግናለን። የደጋፊ ባጅዎ ይቀራል።',
        'patron': 'በchain ላይ ተረጋግጧል። እንደገና ስለሰጡ እናመሰግናለን። የባለውለታ ባጅዎ ይቀራል።',
        'guardian': 'በchain ላይ ተረጋግጧል። እንደገና ስለሰጡ እናመሰግናለን። የጠባቂ ባጅዎ ይቀራል።',
        'other': 'በchain ላይ ተረጋግጧል። እንደገና ስለሰጡ እናመሰግናለን። የደጋፊ ባጅዎ ይቀራል።',
      },
    );
    return '$_temp0';
  }

  @override
  String get donateWearMyBadge => 'ባጄን አሳይ';

  @override
  String get donateJustGladToHelp => 'በመርዳቴ ብቻ ደስተኛ ነኝ';

  @override
  String get gettingMessagesAlwaysOn => 'ሁልጊዜ በርቷል';

  @override
  String get gettingMessagesMostPrivate => 'እጅግ ግላዊ';

  @override
  String get gettingMessagesMessagesArriveInstantlyNothing => 'ብዙውን ባትሪ ይጠቀማል።\nወዲያውኑ ይደርሳል፣ ምንም ከTor አይወጣም።';

  @override
  String get gettingMessagesArriveInstantlyFast => 'ብዙውን ባትሪ ይጠቀማል።\nበፈጣን ላይ ወዲያውኑ ይደርሳል።';

  @override
  String get gettingMessagesCheckIns => 'ወቅታዊ ፍተሻዎች';

  @override
  String get gettingMessagesLightest => 'እጅግ ቀላል';

  @override
  String get gettingMessagesKryfoLooksForMessages => 'Kryfo በየ15 ደቂቃው ይፈትሻል፣ ስለዚህ መልእክቶች ሊዘገዩ ይችላሉ።\nባትሪ ይቆጥባል።';

  @override
  String get gettingMessagesAGenericAlertWith => 'ላኪ እና የመልእክት ጽሑፍ የሌለው አጠቃላይ ማንቂያ';

  @override
  String get gettingMessagesShowsMessageTextIn => 'Kryfo ተቆልፎ እያለም በማሳወቂያዎች ውስጥ የመልእክት ጽሑፍን ያሳያል።';

  @override
  String get gettingMessagesWhenThePhoneSits => 'ስልኩ ሳይንቀሳቀስ ሲቆይ Android ፍተሻዎችን ያራርቃል። ከላይ ያለው መስመር ትክክለኛውን የመጨረሻ ፍተሻ ያሳያል። Kryfo ክፍት እያለ እንደተገናኘ ይቆያል።';

  @override
  String get groupChatJumpToTheNewest => 'ወደ አዲሱ ይሂዱ';

  @override
  String get groupChatYou => 'እርስዎ';

  @override
  String get groupChatVoiceMessage => 'የድምፅ መልእክት';

  @override
  String get groupChatQuotedPhoto => 'ፎቶ';

  @override
  String get groupChatMessageUnavailable => 'መልእክቱ አይገኝም';

  @override
  String get groupChatTorIsNotUp => 'Tor ገና አልተገናኘም · የሊንክ ቅድመ እይታ የለም';

  @override
  String get groupChatCouldnTReachIt => 'ገጹ ሊደረስ አልቻለም · የሊንክ ቅድመ እይታ የለም';

  @override
  String get groupChatNoTitleCameBack => 'ያ ገጽ ርዕስ የለውም · የሊንክ ቅድመ እይታ የለም';

  @override
  String get groupChatCouldnTFetchIt => 'ቅድመ እይታ መጫን አልተቻለም';

  @override
  String get groupChatCamera => 'ካሜራ';

  @override
  String get groupChatGallery => 'ማዕከለ ስዕላት';

  @override
  String get groupChatVideo => 'ቪዲዮ';

  @override
  String get groupChatGifFromPhone => 'GIF ከስልክ';

  @override
  String get groupChatGifFromPhoneDesk => 'GIF ከኮምፒውተር';

  @override
  String get groupChatCouldNotReadThat => 'ያንን ፋይል ማንበብ አልተቻለም';

  @override
  String get groupChatGifTooBig8 => 'GIF በጣም ትልቅ ነው · ቢበዛ 8 MB';

  @override
  String get groupChatCouldNotCleanThat => 'ያንን GIF ማጽዳት አልተቻለም';

  @override
  String get groupChatCouldNotCleanThatVideo => 'ያንን ቪዲዮ ማጽዳት አልተቻለም';

  @override
  String get groupChatToday => 'ዛሬ';

  @override
  String get groupChatYesterday => 'ትናንት';

  @override
  String get groupChatYou2 => 'እርስዎ';

  @override
  String groupChatThisChatHasPins(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ይህ ውይይት አስቀድሞ $countString የተሰኩ አሉት',
      one: 'ይህ ውይይት አስቀድሞ $countString የተሰካ አለው',
    );
    return '$_temp0';
  }

  @override
  String get groupChatUnpinThisMessage => 'ይህን መልእክት ይንቀሉ?';

  @override
  String get groupChatPinThisMessage => 'ይህን መልእክት ይሰኩ?';

  @override
  String get groupChatItLeavesThePinned => 'እዚህ ላለ ሁሉ ከተሰኩት ዝርዝር ይወጣል።';

  @override
  String get groupChatItGoesUnderThe => 'እዚህ ላለ ሁሉ በውይይቱ አናት ባለው ሰካ ስር ይገባል።';

  @override
  String get groupChatUnpin => 'ንቀል';

  @override
  String get groupChatPinIt => 'ይሰኩት';

  @override
  String get groupChatNotNow => 'አሁን አይደለም';

  @override
  String get groupChatSaved => 'የተቀመጡ';

  @override
  String get groupChatRemovedFromSaved => 'ከተቀመጡት ተወግዷል';

  @override
  String get groupChatForwardTo => 'አስተላልፍ ለ';

  @override
  String get groupChatNoContactsToForward => 'የሚያስተላልፉለት እውቂያ የለም';

  @override
  String get groupChatEditMessage => 'መልእክት ያርትዑ';

  @override
  String get groupChatUnsendMessage => 'መልእክቱን ይመልሱ';

  @override
  String get groupChatItDisappearsWithNo => 'ለሁሉም ይሰረዛል።';

  @override
  String get groupChatUnsend => 'መልስ';

  @override
  String groupChatThisRoomAndEverything(Object expiryWords) {
    return 'ይህ ክፍልና በውስጡ ያለው ሁሉ በ$expiryWords ውስጥ ይጠፋል';
  }

  @override
  String groupChatGhostModeOnBurns(Object fmtBurn) {
    return 'ጊዜ ያላቸው መልእክቶች · ከ$fmtBurn በኋላ ይጠፋሉ';
  }

  @override
  String get groupChatGroupCreatedSayHi => 'ቡድን ተፈጥሯል። ሰላም ይበሉ።';

  @override
  String get groupChatNoMessagesYet => 'ገና መልእክቶች የሉም።';

  @override
  String get groupChatEveryoneHereReads => 'እዚህ ያለ ሁሉ የሚጽፉትን ያነባል።';

  @override
  String get groupChatNobodyHereYet => 'ገና እዚህ ማንም የለም።';

  @override
  String get groupChatShareTheRoomLink => 'የክፍሉን ሊንክ ያጋሩ። የሚቀላቀል ሁሉ ከዚያ በኋላ የሚጻፈውን ያነባል።';

  @override
  String get groupChatNobodyToReadIt => 'የሚያነበው ሌላ ሰው እዚህ የለም።';

  @override
  String get groupChatThisMessageCanT => 'ይህ መልእክት ሊታይ አይችልም';

  @override
  String groupChatS(Object s) {
    return '$s ሰከ';
  }

  @override
  String groupChatM(Object s) {
    return '$s ደ';
  }

  @override
  String groupChatH(Object s) {
    return '$s ሰ';
  }

  @override
  String groupChatD(Object s) {
    return '$s ቀ';
  }

  @override
  String groupChatHere(int count, Object time) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$time · $countString እዚህ',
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
      other: '$countString አባላት',
      one: '$countString አባል',
    );
    return '$_temp0';
  }

  @override
  String get groupChatSearchThisChat => 'በዚህ ውይይት ይፈልጉ';

  @override
  String groupChatReplyingTo(Object name) {
    return 'ለ$name በመመለስ ላይ';
  }

  @override
  String get groupChatReplyingToYou => 'ለእርስዎ በመመለስ ላይ';

  @override
  String get groupChatOpenTheCamera => 'ካሜራውን ይክፈቱ';

  @override
  String get groupChatMessage => 'መልእክት';

  @override
  String get groupChatSupporter => 'ደጋፊ';

  @override
  String get groupChatEdited => 'ተስተካክሏል';

  @override
  String get groupChatTapToRetry => '! እንደገና ለመሞከር መታ ያድርጉ';

  @override
  String groupChatFileReach(int have, int count) {
    final intl.NumberFormat haveNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String haveString = haveNumberFormat.format(have);
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      have,
      locale: localeName,
      other: 'ተልኳል · $haveString ከ$countString ደርሷቸዋል',
      one: 'ተልኳል · $haveString ከ$countString ደርሶታል',
      zero: 'ተልኳል · በመንገድ ላይ',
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
      other: 'ተልኳል · $countString አልደረሳቸውም',
      one: 'ተልኳል · $countString አልደረሰውም',
    );
    return '$_temp0';
  }

  @override
  String get groupChatReply => 'መልስ';

  @override
  String get groupChatPin => 'ሰካ';

  @override
  String get groupChatUnsave => 'ከተቀመጡት አስወግድ';

  @override
  String get groupChatForward => 'አስተላልፍ';

  @override
  String get groupInfoGroup => 'ቡድን';

  @override
  String get groupInfoRenameGroup => 'ቡድኑን እንደገና ይሰይሙ';

  @override
  String get groupInfoRename => 'እንደገና ሰይም';

  @override
  String get groupInfoNoContactsToAdd => 'የሚታከል እውቂያ የለም';

  @override
  String get groupInfoCouldNotAdd => 'ማከል አልተቻለም';

  @override
  String groupInfoRemove(Object haloId) {
    return '$haloIdን ያስወግዱ?';
  }

  @override
  String get groupInfoTheyWillStopReceiving => 'ከዚህ ቡድን መልእክቶችን መቀበል ያቆማሉ።';

  @override
  String get groupInfoResetLink => 'ሊንኩን ዳግም አስጀምር';

  @override
  String get groupInfoResetTheRoomLink => 'የክፍሉን ሊንክ ዳግም ያስጀምሩ?';

  @override
  String get groupInfoResetLinkLine => 'አሮጌው ሊንክ መሥራት ያቆማል። በክፍሉ ያሉ ሰዎች ይቀራሉ፣ አዲሱንም ሊንክ ያገኛሉ።';

  @override
  String get groupInfoRemoveRoomLine => 'በክፍሉ ሊንክ እንደገና መቀላቀል ይችላሉ። እንዳይገቡ ሊንኩን ዳግም ያስጀምሩ። አሁንም በክፍሉ ያሉ ሰዎች አዲሱን ያገኛሉ።';

  @override
  String get groupInfoRemoveAndResetLink => 'አስወግድ እና ሊንኩን ዳግም አስጀምር';

  @override
  String get groupInfoCouldNotResetLink => 'ሊንኩን ዳግም ማስጀመር አልተቻለም';

  @override
  String get roomLinkNewLinkTheOld => 'አዲስ ሊንክ። አሮጌው ከአሁን በኋላ አይሠራም።';

  @override
  String appGroupHoldsUpTo(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'አንድ ቡድን እስከ $countString ሰዎች ይይዛል',
      one: 'አንድ ቡድን እስከ $countString ሰው ይይዛል',
    );
    return '$_temp0';
  }

  @override
  String get commonRemove => 'አስወግድ';

  @override
  String get groupInfoClearChat => 'ውይይቱን ያጽዱ?';

  @override
  String get groupInfoEveryMessageHereIs => 'እዚህ ያለ እያንዳንዱ መልእክት ከዚህ ስልክ ይሰረዛል። ይህ የእርስዎን ቅጂ ብቻ ያጸዳል፣ ሌሎች አባላት የራሳቸውን ይይዛሉ።';

  @override
  String get groupInfoEveryMessageHereIsDesk => 'እዚህ ያለ እያንዳንዱ መልእክት ከዚህ ኮምፒውተር ይሰረዛል። ይህ የእርስዎን ቅጂ ብቻ ያጸዳል፣ ሌሎች አባላት የራሳቸውን ይይዛሉ።';

  @override
  String get groupInfoClear => 'አጽዳ';

  @override
  String get groupInfoChatCleared => 'ውይይቱ ጸድቷል';

  @override
  String get groupInfoLeaveRoom => 'ክፍሉን ይልቀቁ?';

  @override
  String get groupInfoLeaveGroup => 'ቡድኑን ይልቀቁ?';

  @override
  String get groupInfoEverythingInItIs => 'በውስጡ ያለው ሁሉ አሁን ከዚህ ስልክ ይጠፋል፣ እዚህ የተጠቀሙበት ቁልፍም ለዘለቄታው ይጠፋል።';

  @override
  String get groupInfoEverythingInItIsDesk => 'በውስጡ ያለው ሁሉ አሁን ከዚህ ኮምፒውተር ይጠፋል፣ እዚህ የተጠቀሙበት ቁልፍም ለዘለቄታው ይጠፋል።';

  @override
  String groupChatYouWereRemovedFrom(Object name) {
    return 'ከ$name ተወግደዋል';
  }

  @override
  String get groupInfoLeaveGroupLine => 'የእሱን መልእክቶች መቀበል ያቆማሉ፣ በውስጡ ያለው ሁሉም ከዚህ ስልክ ይጠፋል።';

  @override
  String get groupInfoLeaveGroupLineDesk => 'የእሱን መልእክቶች መቀበል ያቆማሉ፣ በውስጡ ያለው ሁሉም ከዚህ ኮምፒውተር ይጠፋል።';

  @override
  String get groupInfoLeaveGroupAdmin => 'የእሱን መልእክቶች መቀበል ያቆማሉ፣ በውስጡ ያለው ሁሉም ከዚህ ስልክ ይጠፋል። እርስዎ አስተዳዳሪው ስለሆኑ ከለቀቁ በኋላ አባላቱን ወይም ስሙን ማንም መቀየር አይችልም።';

  @override
  String get groupInfoLeaveGroupAdminDesk => 'የእሱን መልእክቶች መቀበል ያቆማሉ፣ በውስጡ ያለው ሁሉም ከዚህ ኮምፒውተር ይጠፋል። እርስዎ አስተዳዳሪው ስለሆኑ ከለቀቁ በኋላ አባላቱን ወይም ስሙን ማንም መቀየር አይችልም።';

  @override
  String get groupInfoLeaveRoomMaker => 'በውስጡ ያለው ሁሉ አሁን ከዚህ ስልክ ይጠፋል፣ እዚህ የተጠቀሙበት ቁልፍም ለዘለቄታው ይጠፋል። ይህን ክፍል የፈጠሩት እርስዎ ስለሆኑ ሊንኩ ማንንም ማስገባት ያቆማል።';

  @override
  String get groupInfoLeaveRoomMakerDesk => 'በውስጡ ያለው ሁሉ አሁን ከዚህ ኮምፒውተር ይጠፋል፣ እዚህ የተጠቀሙበት ቁልፍም ለዘለቄታው ይጠፋል። ይህን ክፍል የፈጠሩት እርስዎ ስለሆኑ ሊንኩ ማንንም ማስገባት ያቆማል።';

  @override
  String get groupInfoLeave => 'ልቀቅ';

  @override
  String get groupInfoGroupInfo => 'የቡድን መረጃ';

  @override
  String groupInfo1Member(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString አባላት',
      one: '$countString አባል',
    );
    return '$_temp0';
  }

  @override
  String get groupInfoAdmin => 'አስተዳዳሪ';

  @override
  String get groupInfoMembers2 => 'አባላት';

  @override
  String get groupInfoInvite => 'ጋብዝ';

  @override
  String get commonAdd => 'አክል';

  @override
  String get groupInfoYou => 'እርስዎ';

  @override
  String get groupInfoRemoveFromGroup => 'ከቡድኑ ያስወግዱ';

  @override
  String get groupInfoWallpaper => 'ልጣፍ';

  @override
  String get groupInfoSharedMedia => 'የተጋራ ሚዲያ';

  @override
  String get groupInfoLeaveRoom2 => 'ክፍሉን ይልቀቁ';

  @override
  String get groupInfoLeaveGroup2 => 'ቡድኑን ይልቀቁ';

  @override
  String get groupInfoAddMembers => 'አባላትን ያክሉ';

  @override
  String groupInfoAdd(Object pickedLength) {
    return '$pickedLength ያክሉ';
  }

  @override
  String handleYouAre(Object h) {
    return 'እርስዎ @$h ነዎት';
  }

  @override
  String get handlePublicHandle => 'ይፋዊ የተጠቃሚ ስም';

  @override
  String get handleOptionalYourThreeWords => 'አማራጭ ነው። ሦስቱ ቃላትዎ በማንኛውም ሁኔታ መሥራታቸውን ይቀጥላሉ።';

  @override
  String get handleHintName => 'name';

  @override
  String get handleALineAboutYou => 'ስለእርስዎ አንድ መስመር · አማራጭ';

  @override
  String get handleClaiming => 'በመያዝ ላይ…';

  @override
  String get handleClaimThisHandle => 'ይህን የተጠቃሚ ስም ይያዙ';

  @override
  String get handleAnyoneWithThisLink => 'ይህ ሊንክ ያለው ማንኛውም ሰው ከእርስዎ ጋር የግል ውይይት መጀመር ይችላል። ከግብዣዎ በቀር ምንም አይይዝም።';

  @override
  String get handleLinkCopied => 'ሊንኩ ተቀድቷል';

  @override
  String get handleDeleteThisHandle => '@nameዬን አስወግድ';

  @override
  String handleDeleteTitle(Object handle) {
    return '@$handleን ያስወግዱ?';
  }

  @override
  String get handleDeleteLine => 'Kryfo መላኩን ያቆማል። ስልካቸው ሲያረጋግጥ እውቂያዎችዎ የሰጡዎትን ስም ወይም ሦስቱን ቃላትዎን ያያሉ።';

  @override
  String get handleDeleteYes => '@nameዬን አስወግድ';

  @override
  String get handleDeleting => 'በማስወገድ ላይ…';

  @override
  String get handleChecking => 'በማረጋገጥ ላይ…';

  @override
  String get handleAvailable => 'ይገኛል';

  @override
  String get handleAlreadyTaken => 'አስቀድሞ ተይዟል';

  @override
  String get handleNameRule => 'ከ5 እስከ 20 ቁምፊዎች፦ a-z፣ 0-9 ወይም _';

  @override
  String get handleWhatAHandleDoes => 'የተጠቃሚ ስም የሚሠራው';

  @override
  String get handleAnyoneWhoKnowsIt => 'የሚያውቀው ማንኛውም ሰው መልእክት ለመላክ መጠየቅ ይችላል። ገጹ ግብዣዎን እና የጻፉትን መስመር ብቻ ይይዛል፣ ማን እንደሚያነበውም አይመዘግብም። በፈለጉ ጊዜ መሰረዝ ይችላሉ።';

  @override
  String handleIsNotYoursOn(Object handle) {
    return '@$handle በዚህ ስልክ ላይ የእርስዎ አይደለም';
  }

  @override
  String handleIsNotYoursOnDesk(Object handle) {
    return '@$handle በዚህ ኮምፒውተር ላይ የእርስዎ አይደለም';
  }

  @override
  String handleTheRegistryHoldsIt(Object handle) {
    return 'መዝገቡ በሌላ ቁልፍ ይዞታል፣ ምናልባትም ከመመለሱ በፊት ይህ ስልክ የነበረው ማንነት ነው። @$handleን የሚያክሉ ሰዎች እርስዎን አይደርሱም። ከዚህ ሊለቀቅ ወይም ሊዘመን አይችልም። ሌላ ስም ይምረጡ።';
  }

  @override
  String handleTheRegistryHoldsItDesk(Object handle) {
    return 'መዝገቡ በሌላ ቁልፍ ይዞታል፣ ምናልባትም ከመመለሱ በፊት ይህ ኮምፒውተር የነበረው ማንነት ነው። @$handleን የሚያክሉ ሰዎች እርስዎን አይደርሱም። ከዚህ ሊለቀቅ ወይም ሊዘመን አይችልም። ሌላ ስም ይምረጡ።';
  }

  @override
  String get handleForgetItOnThis => 'በዚህ ስልክ ላይ ይርሱት';

  @override
  String get handleForgetItOnThisDesk => 'በዚህ ኮምፒውተር ላይ ይርሱት';

  @override
  String get homeAddAContact => 'እውቂያ ያክሉ';

  @override
  String get commonSettings => 'ቅንብሮች';

  @override
  String get homeYourKryfo => 'የእርስዎ Kryfo';

  @override
  String homeDateWeekday(Object weekday) {
    return '$weekday፣';
  }

  @override
  String get homeAnHour => 'አንድ ሰዓት';

  @override
  String homeHours(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ሰዓታት',
      one: '$countString ሰዓት',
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
      other: '$countString ደቂቃዎች',
      one: '$countString ደቂቃ',
    );
    return '$_temp0';
  }

  @override
  String get homeKryfoIsOffline => 'Kryfo ከመስመር ውጪ ነው';

  @override
  String homeTorHasNotBeen(Object howLong) {
    return 'Tor ለ$howLong መገናኘት አልቻለም። እስኪገናኝ ድረስ ምንም ሊደርስም ሊወጣም አይችልም።';
  }

  @override
  String get homeReconnecting => 'እንደገና በመገናኘት ላይ';

  @override
  String get homeReconnect => 'እንደገና ተገናኝ';

  @override
  String get homeWhatIsWrong => 'ምን ችግር አለ';

  @override
  String get homeKryfoWillCheckIn => 'Kryfo በየ15 ደቂቃው ይፈትሻል';

  @override
  String get homeYourPhoneKeepsStopping => 'ስልክዎ Kryfoን ደጋግሞ እያቆመ ነው';

  @override
  String get homeItHasClosedKryfo => 'ዛሬ Kryfoን ሦስት ጊዜ ዘግቷል፣ ስለዚህ መልእክቶች ዘግይተዋል ወይም ጠብቀዋል። ወቅታዊ ፍተሻዎች ይህን ይቋቋማሉ፦ Kryfo ተገናኝቶ ከመቆየት ይልቅ በየ15 ደቂቃው ይነቃል።';

  @override
  String get homeSwitchToCheckIns => 'ወደ ወቅታዊ ፍተሻዎች ይቀይሩ';

  @override
  String get homeNotNow => 'አሁን አይደለም';

  @override
  String get homeNotificationsAreOff => 'ማሳወቂያዎች ጠፍተዋል';

  @override
  String get homeAndroidIsBlockingThem => 'Android እያገዳቸው ነው፣ ስለዚህ Kryfo ተዘግቶ እያለ ምንም አይደርስዎትም። ሲከፍቱት መልእክቶች አሁንም ይደርሳሉ።';

  @override
  String get homeCouldnTOpenIt => 'ሊከፈት አልቻለም። በስልኩ ቅንብሮች ውስጥ Kryfoን ይፈልጉ';

  @override
  String get homeTurnThemOn => 'ያብሯቸው';

  @override
  String get homeLeaveThemOff => 'እንደጠፉ ይተዉ';

  @override
  String get homeKeepWaiting => 'መጠበቁን ይቀጥሉ';

  @override
  String get homeFirstRunBridgeHint => 'አሁንም እየተገናኘ ነው? አንድ ጊዜ በVPN በኩል ይገናኙ፣ ወይም ድልድዮችን ይለጥፉ።';

  @override
  String get homeOffline => 'ከመስመር ውጪ';

  @override
  String get homeWaiting => 'በመጠበቅ ላይ';

  @override
  String get homeNothingWaitingToSend => 'ለመላክ የሚጠብቅ ምንም የለም';

  @override
  String homeWaitingSendsWhenYou(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString በመጠበቅ ላይ · ሲመለሱ ይላካሉ',
    );
    return '$_temp0';
  }

  @override
  String get homeNoKryfosYet => 'ውይይቶችዎ እዚህ ይታያሉ';

  @override
  String get homeScanTheirCodeSend => 'ኮዳቸውን ይቃኙ፣ ሊንክ ይላኩላቸው፣ ወይም የሰጡዎትን @የተጠቃሚ ስም ይተይቡ።';

  @override
  String get homeScanTheirCodeSendDesk => 'ሊንክ ይላኩላቸው፣ ወይም የሰጡዎትን @የተጠቃሚ ስም ይተይቡ።';

  @override
  String get homeAddSomeone => 'ሰው ያክሉ';

  @override
  String get homeArchived => 'በማህደር';

  @override
  String home1Chat(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ውይይቶች',
      one: '$countString ውይይት',
    );
    return '$_temp0';
  }

  @override
  String get homeGroups => 'ቡድኖች';

  @override
  String get homeRoom => 'ክፍል';

  @override
  String get homeNew => 'አዲስ';

  @override
  String homeRoomExpired(Object expiredRoomName) {
    return '$expiredRoomName · የክፍሉ ጊዜ አልፏል';
  }

  @override
  String get homeMentionedYou => 'ጠቅሰዎታል';

  @override
  String homeMembers(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString አባላት',
      one: '$countString አባል',
    );
    return '$_temp0';
  }

  @override
  String get homeSupporter => 'ደጋፊ';

  @override
  String get homeUnmute => 'ድምፅ አብራ';

  @override
  String get homeMute => 'ድምፅ አጥፋ';

  @override
  String get homeArchive => 'ማህደር';

  @override
  String get homeDeleteChat => 'ውይይቱን ይሰርዙ';

  @override
  String get homeMessagesAndContactGone => 'መልእክቶችና እውቂያው፣ ከዚህ ስልክ ይጠፋሉ';

  @override
  String get homeMessagesAndContactGoneDesk => 'መልእክቶችና እውቂያው፣ ከዚህ ኮምፒውተር ይጠፋሉ';

  @override
  String get homeDeleteThisChat => 'ይህን ውይይት ይሰርዙ?';

  @override
  String homeEveryMessageWithGoes(Object c) {
    return 'ከ$c ጋር ያለ እያንዳንዱ መልእክት ይጠፋል፣ እውቂያም መሆናቸው ያበቃል። ይህ ይህን ስልክ ብቻ ያጸዳል። የእነሱ ቅጂ ከእነሱ ጋር ይቀራል። እንደገና መልእክት ከላኩ ወደ ጥያቄዎች ይገባል።';
  }

  @override
  String homeEveryMessageWithGoesDesk(Object c) {
    return 'ከ$c ጋር ያለ እያንዳንዱ መልእክት ይጠፋል፣ እውቂያም መሆናቸው ያበቃል። ይህ ይህን ኮምፒውተር ብቻ ያጸዳል። የእነሱ ቅጂ ከእነሱ ጋር ይቀራል። እንደገና መልእክት ከላኩ ወደ ጥያቄዎች ይገባል።';
  }

  @override
  String get homeQueued => 'ተሰልፏል';

  @override
  String get homeBlocked => 'ታግዷል';

  @override
  String get homeRoomInvite => 'የክፍል ግብዣ';

  @override
  String get homeNow => 'አሁን';

  @override
  String homeM(Object inMinutes) {
    return '$inMinutes ደ';
  }

  @override
  String homeH(Object inHours) {
    return '$inHours ሰ';
  }

  @override
  String get homeYesterday => 'ትናንት';

  @override
  String homeD(Object inDays) {
    return '$inDays ቀ';
  }

  @override
  String get homeNoteToSelf => 'ለራስ ማስታወሻ';

  @override
  String get homeOnlyOnThisPhone => 'በዚህ ስልክ ላይ ብቻ';

  @override
  String get homeOnlyOnThisPhoneDesk => 'በዚህ ኮምፒውተር ላይ ብቻ';

  @override
  String get homeSaved => 'የተቀመጡ';

  @override
  String get homeKeptFromEveryChat => 'ከእያንዳንዱ ውይይት የተቀመጡ';

  @override
  String get homeRequests => 'ጥያቄዎች';

  @override
  String home1PersonWantsTo(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ሰዎች ሊያገኙዎት ይፈልጋሉ',
      one: '$countString ሰው ሊያገኝዎት ይፈልጋል',
    );
    return '$_temp0';
  }

  @override
  String introduceGotItButCould(Object b, Object c) {
    return '$b አግኝተዋል፣ ግን $c ሊደረሱ አልቻሉም';
  }

  @override
  String introduceGotItButCouldNotBe(Object c, Object b) {
    return '$c አግኝተዋል፣ ግን $b ሊደረሱ አልቻሉም';
  }

  @override
  String introduceIntroduced(Object b, Object c) {
    return '$b እና $c አሁን የእርስ በርሳቸውን ካርድ አላቸው';
  }

  @override
  String get introduceCouldNotReachEither => 'ሁለቱንም መድረስ አልተቻለም። በኋላ እንደገና ይሞክሩ';

  @override
  String introduceIntroduceTo(Object peerName) {
    return '$peerNameን ያስተዋውቁ ለ...';
  }

  @override
  String get introduceBothOfThemGet => 'ሁለቱም የሌላውን ካርድ ያገኛሉ። አንዳቸውም ለሌላው የሰጡትን ስም አያዩም።';

  @override
  String get introduceNoOneElseTo => 'ገና የሚያስተዋውቁት ሌላ ሰው የለም። መጀመሪያ ሌላ እውቂያ ያክሉ።';

  @override
  String get introduceANoteLikeMy => 'ማስታወሻ፣ እንደ «የአጎቴ ልጅ» (አማራጭ)';

  @override
  String introduceOfIntroductionsLeftThis(int max, int left) {
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String maxString = maxNumberFormat.format(max);
    final intl.NumberFormat leftNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String leftString = leftNumberFormat.format(left);

    String _temp0 = intl.Intl.pluralLogic(
      max,
      locale: localeName,
      other: 'በዚህ ሳምንት ከ$maxString ማስተዋወቂያዎች $leftString ቀርተዋል',
      one: 'በዚህ ሳምንት ከ$maxString ማስተዋወቂያ $leftString ቀርቷል',
    );
    return '$_temp0';
  }

  @override
  String introduceNoIntroductionsLeftNext(Object refillPhrase) {
    return 'ምንም ማስተዋወቂያ አልቀረም። ቀጣዩ $refillPhrase ይገኛል';
  }

  @override
  String get introduceIntroduce => 'አስተዋውቅ';

  @override
  String get keyVerificationSafetyNumber => 'የደህንነት ቁጥር';

  @override
  String get keyVerificationNewNumber => 'ይህ ክፍት እያለ የደህንነት ኮዳቸው ተቀይሯል። ይህ አዲሱ ቁጥር ነው፦ እንደገና ያነጻጽሩት።';

  @override
  String get keyVerificationKeyMoved => 'የደህንነት ኮዳቸው አሁን ተቀይሯል። አዲሱን ቁጥር ያነጻጽሩ።';

  @override
  String keyVerificationNoKeyYet(Object peerName) {
    return 'ገና ከ$peerName ቁልፍ የለም። ቁጥራቸው ሲጽፉልዎት እዚህ ይታያል።';
  }

  @override
  String keyVerificationWith(Object peerName) {
    return 'ከ$peerName ጋር';
  }

  @override
  String keyVerificationCompareAll(Object peerName) {
    return 'ሁሉንም 12 ቡድኖች ከ$peerName ጋር በአካል ወይም በሚያምኑት ጥሪ ያነጻጽሩ። እያንዳንዱ ቡድን ከተዛመደ መካከል ማንም የለም፣ መልእክቶችዎም ለሁለታችሁ ብቻ ናቸው።';
  }

  @override
  String get keyVerificationOtherChannel => 'በጽሑፍ ማነጻጸርም ይሠራል፦ ከKryfo ውጪ በሌላ መንገድ ይላኩት፣ እንደ ኢሜይል ወይም ሌላ የመልእክት መተግበሪያ።';

  @override
  String get keyVerificationVerified => 'ተረጋግጧል';

  @override
  String get keyVerificationMarkAsVerified => 'እንደተረጋገጠ ምልክት ያድርጉ';

  @override
  String get lockFileThatPasswordDoesNot => 'ያ የይለፍ ቃል አይከፍተውም።';

  @override
  String get lockFileThisFileIsDamaged => 'ይህ ፋይል ተበላሽቷል።';

  @override
  String get lockFileThisFileWasLocked => 'ይህ ፋይል የተቆለፈው በይለፍ ቃል ሳይሆን በቁልፍ ነው።';

  @override
  String get lockFileThisIsNotA => 'ይህ የተቆለፈ ፋይል አይደለም።';

  @override
  String get lockFileNotEnoughFreeMemory => 'አሁን በቂ ነጻ ማህደረ ትውስታ የለም።';

  @override
  String get lockFileStopped => 'ቆሟል።';

  @override
  String get lockFileItNeedsAPassword => 'የይለፍ ቃል ያስፈልገዋል።';

  @override
  String get lockFileKryfoCouldNotRead => 'Kryfo ፋይሉን ማንበብ ወይም መጻፍ አልቻለም።';

  @override
  String get lockFileCheckCapitalsAndSpaces => 'ትልልቅ ፊደላትን እና ክፍተቶችን ያረጋግጡ። ማንም ዳግም ሊያስጀምረው አይችልም።';

  @override
  String get lockFileItMayHaveBeen => 'በመንገድ ላይ ተቆርጦ ሊሆን ይችላል። እንደገና እንዲላክ ይጠይቁ። ምንም አልተቀመጠም።';

  @override
  String get lockFileItOpensWithThe => 'የሚከፈተው በተዘጋጀለት ሰው የቁልፍ ፋይል፣ በኮምፒውተር ላይ ባለው age መሣሪያ ውስጥ ነው። Kryfo የይለፍ ቃል ዓይነቱን ይከፍታል።';

  @override
  String get lockFileKryfoOpensFilesLocked => 'Kryfo በage የተቆለፉ ፋይሎችን ይከፍታል። ብዙውን ጊዜ በ.age ያበቃሉ።';

  @override
  String get lockFileCloseAFewApps => 'ጥቂት መተግበሪያዎችን ዘግተው እንደገና ይሞክሩ። የይለፍ ቃል ማረጋገጫው ለአፍታ በመቶዎች የሚቆጠሩ ሜጋባይቶች ያስፈልገዋል።';

  @override
  String get lockFileNothingWasSaved => 'ምንም አልተቀመጠም።';

  @override
  String get lockFileTypeOneOrLet => 'አንድ ይተይቡ፣ ወይም Kryfo አራት ቃላትን እንዲጠቁም ያድርጉ።';

  @override
  String get lockFileTheAppThatHolds => 'የያዘው መተግበሪያ መልሶ ወስዶት ሊሆን ይችላል። እንደገና ይምረጡት።';

  @override
  String get lockFileHidePassword => 'የይለፍ ቃሉን ደብቅ';

  @override
  String get lockFileShowPassword => 'የይለፍ ቃሉን አሳይ';

  @override
  String get lockFileChangeFile => 'ፋይል ቀይር';

  @override
  String get lockFileChange => 'ቀይር';

  @override
  String lockFileOf(Object prettySize, Object prettySize2) {
    return '$prettySize ከ$prettySize2';
  }

  @override
  String get lockFileEverythingStaysOnThis => 'ሁሉም ነገር በዚህ ስልክ ላይ ይቀራል።';

  @override
  String get lockFileEverythingStaysOnThisDesk => 'ሁሉም ነገር በዚህ ኮምፒውተር ላይ ይቀራል።';

  @override
  String get lockFileCouldNotMakeOne => 'መፍጠር አልተቻለም። የራስዎን ይተይቡ።';

  @override
  String get lockFileWriteItDownBefore => 'ፋይሉን ከመቆለፍዎ በፊት ይጻፉት';

  @override
  String get lockFileNoAppOnThis => 'በዚህ ስልክ ላይ ያለ ምንም መተግበሪያ ፋይሉን አልወሰደም።';

  @override
  String get linkNoAppOpens => 'በዚህ ስልክ ላይ ያለ ምንም መተግበሪያ ይህን ሊንክ አይከፍትም።';

  @override
  String get linkNoAppOpensDesk => 'በዚህ ኮምፒውተር ላይ ያለ ምንም መተግበሪያ ይህን ሊንክ አይከፍትም።';

  @override
  String get placeStubLocation => 'አካባቢ';

  @override
  String get lockFileSaved => 'ተቀምጧል';

  @override
  String get lockFileCouldNotSaveIt => 'እዚያ ማስቀመጥ አልተቻለም። ሌላ አቃፊ ይሞክሩ።';

  @override
  String get lockFileLocked => 'ተቆልፏል';

  @override
  String get lockFileLockAFile => 'ፋይል ይቆልፉ';

  @override
  String get lockFileMixingThePassword => 'የይለፍ ቃሉን በማደባለቅ ላይ';

  @override
  String get lockFileLocking => 'በመቆለፍ ላይ';

  @override
  String get lockFileSaveToFiles => 'ወደ Files ያስቀምጡ';

  @override
  String get lockFileSaveToFilesDesk => 'ፋይል ያስቀምጡ';

  @override
  String get lockFileLockFile => 'ፋይል ቆልፍ';

  @override
  String get lockFileOnePassword => 'አንድ የይለፍ ቃል።';

  @override
  String get lockFileNothingElseOpensIt => 'ሌላ ምንም አይከፍተውም።';

  @override
  String get lockFileFile => 'ፋይል';

  @override
  String lockFileFromFiles(Object prettySize) {
    return '$prettySize · ከFiles';
  }

  @override
  String get lockFileFromFiles2 => 'ከFiles';

  @override
  String get lockFilePassword => 'የይለፍ ቃል';

  @override
  String get lockFileSuggestFourWords => 'አራት ቃላት ጠቁም';

  @override
  String get lockFileTypeItAgain => 'እንደገና ይተይቡ';

  @override
  String get lockFileTheTwoDoNot => 'ሁለቱ ገና አይዛመዱም።';

  @override
  String get lockFileHideTheFileName => 'የፋይሉን ስም ደብቅ';

  @override
  String lockFileItWillBeCalled(Object name) {
    return '«$name» ተብሎ ይጠራል። ምን አይነት ፋይል እንደሆነ ይንገሯቸው።';
  }

  @override
  String get lockFileTheNameAloneCan => 'ስሙ ብቻውን በውስጡ ያለውን ሊናገር ይችላል።';

  @override
  String get lockFileAnyoneWithThePassword => 'የይለፍ ቃሉ ያለው ማንኛውም ሰው በKryfo ወይም ነጻው age መሣሪያ ባለው በማንኛውም ኮምፒውተር ሊከፍተው ይችላል። ከረሱት ፋይሉ ለዘለቄታው ይጠፋል። ማንም ዳግም ሊያስጀምረው አይችልም።';

  @override
  String get lockFileLocked2 => 'ተቆልፏል።';

  @override
  String get lockFileOnlyThePasswordOpens => 'የሚከፍተው የይለፍ ቃሉ ብቻ ነው።';

  @override
  String lockFileSafeToEmailOr(Object prettySize) {
    return '$prettySize · በኢሜይል ለመላክ ወይም በUSB ለማስቀመጥ ይቻላል';
  }

  @override
  String get lockFileNoKryfoOnThe => 'በሌላው ወገን Kryfo የለም? በኮምፒውተር ላይ፦';

  @override
  String get lockFileItAsksForThe => 'የይለፍ ቃሉን ይጠይቃል። age በage-encryption.org ነጻ ነው';

  @override
  String lockTooManyTriesS(Object lockState) {
    return 'በጣም ብዙ ሙከራዎች · $lockState ሰከንድ';
  }

  @override
  String get lockNotIt => 'ትክክል አይደለም';

  @override
  String get lockYourPin => 'የእርስዎ PIN';

  @override
  String get lockUseFingerprint => 'የጣት አሻራ ይጠቀሙ';

  @override
  String get lockSetupUnlockWithFingerprint => 'በጣት አሻራ ይክፈቱ?';

  @override
  String get lockSetupThePinStillWorks => 'PINኑ በፈለጉ ጊዜ አሁንም ይሠራል። ይህ ፈጣን ብቻ ነው።';

  @override
  String get lockSetupUseFingerprint => 'የጣት አሻራ ይጠቀሙ';

  @override
  String get lockSetupTurningOn => 'በማብራት ላይ…';

  @override
  String get lockSetupPinOnly => 'PIN ብቻ';

  @override
  String get lockSetupOnceMore => 'አንድ ጊዜ ደግሞ';

  @override
  String get lockSetupSetAPin => 'PIN ያዘጋጁ';

  @override
  String get lockSetupThoseWereDifferentFrom => 'እነዚያ የተለያዩ ነበሩ። ከመጀመሪያው።';

  @override
  String get lockSetupTheSameFourDigits => 'ያንኑ አሃዞች እንደገና';

  @override
  String get lockSetupFourDigitsAnythingYou => 'አራት አሃዞች ወይም ከዚያ በላይ፣ የሚያስታውሱት ማንኛውም';

  @override
  String get modesFast => 'ፈጣን';

  @override
  String get modesNotChanged => 'ሁነታው አልተቀየረም። እንደገና ይሞክሩ።';

  @override
  String get modesSwitching => 'በመቀየር ላይ…';

  @override
  String get modesSpeed => 'ፍጥነት';

  @override
  String get modesPrivacy => 'እና ግላዊነት';

  @override
  String get movedWipeThisPhone => 'Kryfoን ከዚህ ስልክ ሙሉ በሙሉ ያጥፉ?';

  @override
  String get movedWipeThisPhoneDesk => 'Kryfoን ከዚህ ኮምፒውተር ሙሉ በሙሉ ያጥፉ?';

  @override
  String get movedEverythingKryfoHoldsHere => 'Kryfo እዚህ የያዘው ሁሉ ይጠፋል፦ መልእክቶቹ፣ እውቂያዎቹ፣ ቁልፎቹ። ሌላው መሣሪያ ሁሉንም ይይዛል። ይህ ሊቀለበስ አይችልም።';

  @override
  String get movedWipeIt => 'ሙሉ በሙሉ ያጥፉት';

  @override
  String get movedNotMovingAfterAll => 'ለካ አይዛወሩም?';

  @override
  String get movedOnlyDoThisIf => 'ይህን የሚያደርጉት ምትኬው የትም ካልገባ ብቻ ነው። ገብቶ ከሆነ አሁን ሁለት መሣሪያዎች አንድ ማንነት ይዘዋል፣ በሁለቱም ላይ መልእክቶች መጥፋት ይጀምራሉ።';

  @override
  String get movedIMStayingHere => 'እዚሁ እቆያለሁ';

  @override
  String get movedStayingHere => 'እዚሁ መቆየት';

  @override
  String movedKryfoWillCloseNow(Object myId) {
    return 'Kryfo አሁን ይዘጋል። እንደ $myId እንደገና ለመክፈት አዶውን መታ ያድርጉ።';
  }

  @override
  String movedKryfoWillCloseNowDesk(Object myId) {
    return 'Kryfo አሁን ይዘጋል። እንደ $myId ለመክፈት እንደገና ያስጀምሩት።';
  }

  @override
  String get movedReopenKryfo => 'Kryfoን እንደገና ይክፈቱ';

  @override
  String get movedThisKryfoHasMoved => 'ይህ Kryfo ተዛውሯል';

  @override
  String movedIsNowOnAnother(Object myId) {
    return '$myId አሁን በሌላ መሣሪያ ላይ ነው። ይህ ስልክ እዚህ የነበረውን አሁንም ማሳየት ይችላል፣ ግን አዲስ ነገር አይደርሰውም፣ ከዚህ የሚልኩትም ለማንም አይደርስም።';
  }

  @override
  String movedIsNowOnAnotherDesk(Object myId) {
    return '$myId አሁን በሌላ መሣሪያ ላይ ነው። ይህ ኮምፒውተር እዚህ የነበረውን አሁንም ማሳየት ይችላል፣ ግን አዲስ ነገር አይደርሰውም፣ ከዚህ የሚልኩትም ለማንም አይደርስም።';
  }

  @override
  String get movedKeepItToRead => 'ለማንበብ ያስቀምጡት';

  @override
  String get movedWipeThisPhone2 => 'Kryfoን ከዚህ ስልክ ሙሉ በሙሉ ያጥፉ';

  @override
  String get movedWipeThisPhone2Desk => 'Kryfoን ከዚህ ኮምፒውተር ሙሉ በሙሉ ያጥፉ';

  @override
  String get movedIMNotMoving => 'ለካ አልዛወርም';

  @override
  String get myKryfoAHandleIs3 => 'የተጠቃሚ ስም ከ3 እስከ 20 ፊደላት፣ አሃዞች ወይም _ ነው';

  @override
  String get myKryfoInviteCopiedClearsIn => 'ግብዣ ተቀድቷል · በ60 ሰከንድ ይጠፋል';

  @override
  String get myKryfoAddMeOnKryfo2 => 'በKryfo ያክሉኝ';

  @override
  String get myKryfoAddSomeone => 'ሰው ያክሉ';

  @override
  String get myKryfoKryfoDoesnTScan => 'Kryfo እውቂያዎችዎን አይቃኝም፣ ዋናው ነጥብም ይህ ነው።';

  @override
  String get myKryfoIfThisLinkEnds => 'ይህ ሊንክ ያላሰቡት ቦታ ከደረሰ በቅንብሮች ውስጥ ዳግም ያስጀምሩት። ከዚያ ያለው ሁሉ አዲስ ያስፈልገዋል።';

  @override
  String get myKryfoWayQr => 'QR ኮድ ያሳዩ';

  @override
  String get myKryfoWayQrLine => 'አብራችሁ ስትሆኑ ምርጥ';

  @override
  String get myKryfoWayCode => 'ኮድ ያንብቡ';

  @override
  String get myKryfoWayCodeLine => 'ስምንት አሃዞች፣ አሥር ደቂቃዎች';

  @override
  String get myKryfoWayLink => 'ሊንክ ይላኩ';

  @override
  String get myKryfoWayLinkLine => 'በማንኛውም የመልእክት መተግበሪያ';

  @override
  String get myKryfoWayIntro => 'ይተዋወቁ';

  @override
  String get myKryfoWayIntroLine => 'ሁለታችሁም የምታውቁት ጓደኛ';

  @override
  String get myKryfoWayName => '@nameቸውን ይተይቡ';

  @override
  String get myKryfoWayNameLine => 'አንድ ከያዙ ይሠራል';

  @override
  String get myKryfoMakeACode => 'ኮድ ፍጠር';

  @override
  String get myKryfoAlreadyShareAFriend => 'በKryfo የጋራ ጓደኛ አለዎት? ከውይይታቸው ሁለታችሁንም ሊያስተዋውቁ ይችላሉ፣ ጥያቄውም አያስፈልግም።';

  @override
  String get myKryfoHandleCopied => 'የተጠቃሚ ስሙ ተቀድቷል';

  @override
  String get myKryfoPointYourPhonesAt => 'ስልኮቻችሁን እርስ በርስ ያቅኑ። ምንም በአገልጋይ በኩል አያልፍም።';

  @override
  String get myKryfoPointYourPhonesAtDesk => 'ይህን ኮድ በስልካቸው ይቃኛሉ። ምንም በአገልጋይ በኩል አያልፍም።';

  @override
  String get myKryfoScanTheirsInstead => 'በምትኩ የእነሱን ይቃኙ';

  @override
  String get myKryfoTheyReadYouA => 'ኮድ ያነቡልዎታል';

  @override
  String get myKryfoYourLinkAppearsOnce => 'ሲገናኙ ሊንክዎ ይታያል';

  @override
  String get myKryfoTheLinkCarriesYour => 'ሊንኩ ሦስቱን ቃላትዎን፣ አድራሻዎን እና ውይይት ለመጀመር የሚያስፈልጉ ቁልፎችን ይይዛል። በቅንብሮች ዳግም እስኪያስጀምሩት ድረስ ይሠራል።';

  @override
  String get myKryfoSendTheLink => 'ሊንኩን ይላኩ';

  @override
  String get myKryfoAsACard => 'እንደ ካርድ';

  @override
  String get myKryfoAnImageWithThe => 'QR ያለበት ምስል';

  @override
  String get myKryfoAsAFile => 'እንደ ፋይል';

  @override
  String get myKryfoContactFile => 'የእውቂያ ፋይል';

  @override
  String get myKryfoTheLookupAsksFor => 'ፍለጋው ያንን አንድ ስም ብቻ ይልካል፣ ስለእርስዎ ምንም አይልክም። ለእነሱ የሚልኩት የመጀመሪያ መልእክት አሁንም እንደ ጥያቄ ይደርሳል።';

  @override
  String get myKryfoLooking => 'በመፈለግ ላይ…';

  @override
  String get myKryfoFindThem => 'ያግኟቸው';

  @override
  String get myKryfoYourAddressAppearsOnce => 'ሲገናኙ አድራሻዎ ይታያል';

  @override
  String get myKryfoAPublicHandle => 'ይፋዊ የተጠቃሚ ስም';

  @override
  String get myKryfoPutItInA => 'በbio ውስጥ ያስቀምጡት። የሚያውቀው ማንኛውም ሰው ሊያገኝዎት ይችላል።';

  @override
  String get myKryfoANamePeopleCan => 'ሰዎች የሚያገኙዎት ስም። እስኪይዙ ድረስ ጠፍቷል።';

  @override
  String get newGroupCouldNotCreate => 'መፍጠር አልተቻለም';

  @override
  String get newGroupNewGroup => 'አዲስ ቡድን';

  @override
  String get newGroupCreating => 'በመፍጠር ላይ…';

  @override
  String get newGroupCreate => 'ፍጠር';

  @override
  String get newGroupGroupName => 'የቡድን ስም';

  @override
  String get newGroupMembers => 'አባላት';

  @override
  String get newGroupPickAtLeastOne => 'ቢያንስ አንድ ይምረጡ';

  @override
  String newGroupSelected(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ተመርጠዋል',
    );
    return '$_temp0';
  }

  @override
  String get newGroupAddAtLeastOne => 'ቡድን ከመፍጠርዎ በፊት ቢያንስ አንድ እውቂያ ያክሉ።';

  @override
  String get newGroupNeedsContacts => 'ቡድኖች የሚፈጠሩት ከእውቂያዎችዎ ጋር ነው';

  @override
  String get newGroupAddSomeoneFirst => 'መጀመሪያ ሰው ያክሉ። ክፍል እውቂያ አያስፈልገውም፦ ሊንኩ ያለው ማንኛውም ሰው መቀላቀል ይችላል።';

  @override
  String get notesDeleteThisNote => 'ይህን ማስታወሻ ይሰርዙ?';

  @override
  String get notesHoldHint => 'ለመቅዳት ወይም ለመሰረዝ ማስታወሻውን ተጭነው ይያዙ።';

  @override
  String get notesMenu => 'የማስታወሻዎች ምናሌ';

  @override
  String get notesDeleteAll => 'ሁሉንም ማስታወሻዎች ይሰርዙ';

  @override
  String get notesDeleteAllTitle => 'ሁሉንም ማስታወሻዎች ይሰርዙ?';

  @override
  String get notesDeleteAllLine => 'በዚህ ስልክ ላይ ያለ እያንዳንዱ ማስታወሻ ለዘለቄታው ይጠፋል።';

  @override
  String get notesDeleteAllLineDesk => 'በዚህ ኮምፒውተር ላይ ያለ እያንዳንዱ ማስታወሻ ለዘለቄታው ይጠፋል።';

  @override
  String get notesDeleteAllYes => 'ሁሉንም ሰርዝ';

  @override
  String get notesThisWeek => 'በዚህ ሳምንት';

  @override
  String get notesShowMore => 'ተጨማሪ አሳይ';

  @override
  String get notesShowLess => 'ያነሰ አሳይ';

  @override
  String get notesGoneFromThisPhone => 'ከዚህ ስልክ ለዘለቄታው ጠፍቷል።';

  @override
  String get notesGoneFromThisPhoneDesk => 'ከዚህ ኮምፒውተር ለዘለቄታው ጠፍቷል።';

  @override
  String get notesNoteToSelf => 'ለራስ ማስታወሻ';

  @override
  String get notesOnlyOnThisPhone => 'በዚህ ስልክ ላይ ብቻ';

  @override
  String get notesOnlyOnThisPhoneDesk => 'በዚህ ኮምፒውተር ላይ ብቻ';

  @override
  String get notesAQuietPlace => 'ጸጥ ያለ ቦታ';

  @override
  String get notesJotAnythingDownIt => 'ማንኛውንም ነገር ይጻፉ። በዚህ ስልክ ላይ ይቀራል፣ በጭራሽ አይወጣም።';

  @override
  String get notesJotAnythingDownItDesk => 'ማንኛውንም ነገር ይጻፉ። በዚህ ኮምፒውተር ላይ ይቀራል፣ በጭራሽ አይወጣም።';

  @override
  String get notesJotSomethingDown => 'አንድ ነገር ይጻፉ…';

  @override
  String get notesExportNotes => 'ማስታወሻዎችን ወደ ውጪ ይላኩ';

  @override
  String get notesExport => 'ወደ ውጪ ላክ';

  @override
  String get notesExportWorking => 'ወደ ውጪ በመላክ ላይ…';

  @override
  String notesExportCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ማስታወሻዎች፣ ከአሮጌው ጀምሮ።',
      one: '$countString ማስታወሻ፣ ከአሮጌው ጀምሮ።',
    );
    return '$_temp0';
  }

  @override
  String get notesExportZip => 'ፎቶዎች እና የድምፅ ማስታወሻዎች ከእነሱ ጋር በzip ውስጥ ይገባሉ።';

  @override
  String get notesExportText => 'ተራ ጽሑፍ';

  @override
  String get notesExportTextLine => 'በየትኛውም ቦታ የሚከፈት .txt ፋይል';

  @override
  String get notesExportMarkdown => 'Markdown';

  @override
  String get notesExportMarkdownLine => 'ርዕሶች ያሉት .md ፋይል፣ ለማስታወሻ መተግበሪያዎች';

  @override
  String get notesExportLock => 'በይለፍ ሐረግ ይቆልፉ';

  @override
  String get notesExportLockLine => 'በመሣሪያዎች ውስጥ «የተቆለፈ ፋይል ይክፈቱ» ይክፈቱት፣ ወይም በኮምፒውተር ላይ በage';

  @override
  String get notesExportPlainTitle => 'ያለ የይለፍ ሐረግ ወደ ውጪ ይላኩ?';

  @override
  String get notesExportPlainLine => 'ይህን ፋይል የሚያገኝ ማንኛውም ሰው ሊያነበው ይችላል።';

  @override
  String get notesExportPlainYes => 'ያለ እሱ ወደ ውጪ ይላኩ';

  @override
  String get notesExportKeepLock => 'የይለፍ ሐረጉን ይያዙ';

  @override
  String get notesExportNotSaved => 'ማስታወሻዎቹ አልተቀመጡም። ፋይሉ አሁንም እዚህ አለ።';

  @override
  String get notesExportGone => 'Kryfo ሲቆለፍ ፋይሉ ጸድቷል። አዲስ ለመፍጠር እንደገና ወደ ውጪ ይላኩ።';

  @override
  String get notesExportHoldsInstaller => 'ይህ ወደ ውጪ የተላከው የመተግበሪያ መጫኛ ይዟል፣ ስለዚህ ሊጋራ አይችልም። በምትኩ ወደ ስልክዎ ያስቀምጡት።';

  @override
  String get notesExportHoldsInstallerDesk => 'ይህ ወደ ውጪ የተላከው የመተግበሪያ መጫኛ ይዟል፣ ስለዚህ ሊጋራ አይችልም። በምትኩ ወደዚህ ኮምፒውተር ያስቀምጡት።';

  @override
  String get notesExportSaved => 'ማስታወሻዎች ተቀምጠዋል';

  @override
  String notesExportSavedIn(String place) {
    return 'ማስታወሻዎች በ$place ተቀምጠዋል';
  }

  @override
  String get notesExportSavedUnchecked => 'ማስታወሻዎች ተቀምጠዋል፣ ግን Kryfo ቅጂውን ማረጋገጥ አልቻለም';

  @override
  String get notesExportFailed => 'ማስታወሻዎቹን ወደ ውጪ መላክ አልተቻለም። ምንም አልተቀመጠም።';

  @override
  String get notesExportTooLarge => 'ወደ ውጪ ለመላክ በጣም ትልቅ ነው። ፎቶዎቹ እና የድምፅ ማስታወሻዎቹ 4 GB ወይም ከዚያ በላይ ናቸው።';

  @override
  String get notesExportSubject => 'የKryfo ማስታወሻዎች';

  @override
  String get onboardingPrivateByDefault => 'ከመጀመሪያው ግላዊ';

  @override
  String get onboardingPrivateMessaging => 'የግል መልእክት፣\n*ያለ ድብቅ ዋጋ*።';

  @override
  String get onboardingYourNameIsThree => '*ስምዎ ሦስት ቃላት ነው።*\nስልክ ቁጥር የለም፣ ኢሜይል የለም፣ የአድራሻ ደብተር የለም።';

  @override
  String get onboardingNobodyGetsInUnless => '*ካልፈቀዱ ማንም አይገባም።*\nይፋዊ @name ከሌለ ማንም ሊፈልግዎ አይችልም።\nእንግዶች ማንኳኳት ብቻ ይችላሉ።';

  @override
  String get onboardingTheFirstConnectionTakes => '*የመጀመሪያው ግንኙነት አንድ ደቂቃ ይወስዳል።*\nKryfo መጀመሪያ የግል መንገድ ይገነባል። ከዚያ ፈጣን ነው።';

  @override
  String get onboardingBegin => 'ጀምር';

  @override
  String get onboardingHaveABackupRestore => 'ምትኬ አለዎት? ይመልሱ →';

  @override
  String get onboardingKryfoIsOpenSource => 'Kryfo ክፍት ምንጭ ነው';

  @override
  String get onboardingYourKryfoId => 'ስምዎ';

  @override
  String get onboardingGeneratedFromAKey => 'ይህ ስልክ ብቻ ከያዘው ቁልፍ የተሠራ።\n*እነዚህ ቃላት ለሌላ ማንም የሉም።*';

  @override
  String get onboardingGeneratedFromAKeyDesk => 'ይህ ኮምፒውተር ብቻ ከያዘው ቁልፍ የተሠራ።\n*እነዚህ ቃላት ለሌላ ማንም የሉም።*';

  @override
  String get onboardingTryAnother => 'ሌላ ይሞክሩ';

  @override
  String get onboardingUseThisName => 'ይህን ስም ይጠቀሙ →';

  @override
  String get onboardingThreeWords => 'ሦስት ቃላት። *የእርስዎ ብቻ።*';

  @override
  String get onboardingContinue => 'ቀጥል →';

  @override
  String get onboardingKryfoBuildsAPrivateRouteBefore => 'Kryfo ማንኛውንም ነገር ከመላኩ በፊት የግል መንገድ ይገነባል። ከመስመር ውጪ ሲሆኑ መልእክቶች ይጠብቃሉ፣ ሲመለሱም ይደርሳሉ።';

  @override
  String get onboardingYourIdentityLivesOn => 'ማንነትዎ በዚህ ስልክ ላይ ይኖራል።\nሲዘጋጁ በቅንብሮች ውስጥ ምትኬ ይያዙለት።';

  @override
  String get onboardingYourIdentityLivesOnDesk => 'ማንነትዎ በዚህ ኮምፒውተር ላይ ይኖራል።\nሲዘጋጁ በቅንብሮች ውስጥ ምትኬ ይያዙለት።';

  @override
  String get onboardingSilentAndAtThe => 'ጸጥ ያለ፣ በማሳወቂያ ዝርዝሩ ታች';

  @override
  String get onboardingItNeverBuzzesTurn => 'በጭራሽ አይንዘረዘርም።\nካጠፉት Kryfoን እስኪከፍቱ ድረስ መልእክቶች ይጠብቃሉ።';

  @override
  String get onboardingGotIt => 'ገባኝ →';

  @override
  String get onboardingEveryWayToAdd => 'ሰው ለማከል ሁሉም መንገዶች';

  @override
  String get onboardingShowYourCodeSend => 'ኮድዎን ያሳዩ፣ ሊንክ ያጋሩ፣ ወይም @nameቸውን ይተይቡ።';

  @override
  String get onboardingScanTheirs => 'የእነሱን ይቃኙ';

  @override
  String get onboardingPointTheCameraAt => 'ካሜራውን ወደ ኮዳቸው ያቅኑ';

  @override
  String get onboardingNotNowAddPeople => 'አሁን አይደለም · ሰዎችን በኋላ ያክሉ';

  @override
  String get openLockedOpened => 'ተከፍቷል';

  @override
  String get openLockedOpenALockedFile => 'የተቆለፈ ፋይል ይክፈቱ';

  @override
  String get openLockedCheckingThePassword => 'የይለፍ ቃሉን በማረጋገጥ ላይ';

  @override
  String get openLockedOpening => 'በመክፈት ላይ';

  @override
  String get openLockedFile => 'ፋይል';

  @override
  String get openLockedOpenFile => 'ፋይል ክፈት';

  @override
  String get openLockedTypeThePassword => 'የይለፍ ቃሉን ይተይቡ።';

  @override
  String get openLockedItOpensOnThis => 'በዚህ ስልክ ላይ ይከፈታል።';

  @override
  String get openLockedItOpensOnThisDesk => 'በዚህ ኮምፒውተር ላይ ይከፈታል።';

  @override
  String get openLockedLockedFile => 'የተቆለፈ ፋይል';

  @override
  String openLockedFromFiles(Object prettySize) {
    return '$prettySize · ከFiles';
  }

  @override
  String get openLockedFromFiles2 => 'ከFiles';

  @override
  String get openLockedPassword => 'የይለፍ ቃል';

  @override
  String get openLockedThePasswordIsChecked => 'የይለፍ ቃሉ መጀመሪያ ይረጋገጣል። ከዚያ በኋላ ብቻ Kryfo የተከፈተውን ፋይል የት እንደሚያስቀምጥ ይጠይቃል፣ በቀጥታም ወደዚያ ይሄዳል።';

  @override
  String get openLockedOpened2 => 'ተከፍቷል።';

  @override
  String get openLockedSavedWhereYouChose => 'በመረጡት ቦታ ተቀምጧል።';

  @override
  String get pairCodePairingCode => 'የማጣመሪያ ኮድ';

  @override
  String get pairCodeShowACode => 'ኮድ አሳይ';

  @override
  String get pairCodeEnterOne => 'ኮድ ያስገቡ';

  @override
  String get pairCodeLooking => 'በመፈለግ ላይ…';

  @override
  String get pairCodeNothingThereYetTrying => 'ገና ምንም የለም · እንደገና በመሞከር ላይ';

  @override
  String get pairCodeNothingAtThatCode => 'በዚያ ኮድ ምንም የለም። ጊዜው አልፎ ሊሆን ይችላል፣ ወይም ገና አላጋሩትም።';

  @override
  String get pairCodeUnreached => 'አስተላላፊዎቹን መድረስ አልተቻለም። ትንሽ ቆይተው እንደገና ይሞክሩ።';

  @override
  String get pairCodeFailed => 'አልሠራም። እንደገና ይሞክሩ።';

  @override
  String get pairCodeAddThem => 'ያክሏቸው';

  @override
  String get pairCodeKeyNumber => 'የቁልፍ ቁጥር';

  @override
  String get pairCodeNotAdded => 'አልታከለም። አዲስ ኮድ ይጠይቋቸው።';

  @override
  String get pairCodeEightDigits => 'ስምንት አሃዞች';

  @override
  String get pairCodeTypeTheEightDigits => 'ያነበቡልዎትን ስምንት አሃዞች ይተይቡ።';

  @override
  String get pairCodeOldCode => 'ያ ኮድ ከአሮጌ የKryfo ስሪት ነው። ሁለቱም ስልኮች Kryfo 0.6 ወይም አዲስ ያስፈልጋቸዋል።';

  @override
  String get pairCodeOldCodeDesk => 'ያ ኮድ ከአሮጌ የKryfo ስሪት ነው። ሁለቱም መሣሪያዎች Kryfo 0.6 ወይም አዲስ ያስፈልጋቸዋል።';

  @override
  String get pairCodeBothNeed06 => 'ሁለቱም ስልኮች Kryfo 0.6 ወይም አዲስ ያስፈልጋቸዋል።';

  @override
  String get pairCodeBothNeed06Desk => 'ሁለቱም መሣሪያዎች Kryfo 0.6 ወይም አዲስ ያስፈልጋቸዋል።';

  @override
  String get pairCodeWaitingForThem => 'እነሱን በመጠበቅ ላይ…';

  @override
  String get pairCodeStillWaiting => 'አሁንም በመጠበቅ ላይ። ማያቸው የተሳሳተ ኮድ ተተይቧል ካለ አሃዞቹን አብራችሁ ያረጋግጡ።';

  @override
  String get pairCodeUnanswered => 'ምንም ምላሽ አልመጣም። ኮዱን ከእነሱ ጋር አረጋግጠው እንደገና ይተይቡ።';

  @override
  String get pairCodeTooManyTries => 'ይህ ኮድ ሦስት ጊዜ ተሞክሯል። አዲስ ይጠይቋቸው።';

  @override
  String get pairCodeRanOut => 'የዚያ ኮድ ጊዜ አልፏል። አዲስ ይጠይቋቸው።';

  @override
  String get pairCodeMatched => 'ኮዱ ተዛምዷል። እርስ በርሳችሁ ትጨማመራላችሁ?';

  @override
  String get pairCodeNotThem => 'እነሱ አይደሉም';

  @override
  String get pairCodePanelReadEightDigitsOut => 'ስምንት አሃዞችን ጮክ ብለው ያንብቡ፣ እርስ በርሳችሁ ትጨማመራላችሁ። ሌላ ምንም መለዋወጥ አያስፈልግም።';

  @override
  String get pairCodePanelOrMakeACode => 'ወይም ለማንበብ ኮድ ይፍጠሩ';

  @override
  String get pairCodePanelTheyOpenKryfoEight => 'Kryfoን ከፍተው፣ አክል የሚለውን መታ አድርገው፣ የማጣመሪያ ኮድ መርጠው እነዚህን ስምንት አሃዞች ይተይባሉ። ለቀጣዩ ሰው አዲስ ይፍጠሩ።';

  @override
  String get pairCodePanelWrongTyped => 'የተሳሳተ ኮድ ተተይቧል። ቀስ ብለው እንደገና ያንብቡት።';

  @override
  String get pairCodePanelThreeWrong => 'የተሳሳተ ኮድ ሦስት ጊዜ ተተይቧል፣ ስለዚህ ይህ ቆሟል። አዲስ ይፍጠሩ።';

  @override
  String get pairCodePanelNotAdded => 'አልታከለም። ሲዘጋጁ አዲስ ኮድ ይፍጠሩ።';

  @override
  String get panicSetupThoseWereDifferentFrom => 'እነዚያ የተለያዩ ነበሩ። ከመጀመሪያው።';

  @override
  String get panicSetupOnceMore => 'አንድ ጊዜ ደግሞ';

  @override
  String get panicSetupTheSameFourDigits => 'ያንኑ አሃዞች እንደገና';

  @override
  String get photoKnowsEverythingInside => 'በውስጡ ያለው ሁሉ';

  @override
  String get photoKnowsVideo => 'ቪዲዮ';

  @override
  String get photoKnowsPhoto => 'ፎቶ';

  @override
  String get photoKnowsVideoCleaner => 'የቪዲዮ ማጽጃ';

  @override
  String get photoKnowsPhotoCleaner => 'የፎቶ ማጽጃ';

  @override
  String get photoKnowsRemoveAllOfIt => 'ሁሉንም አስወግድ';

  @override
  String get photoKnowsKeepItAsIt => 'እንዳለ ያስቀምጡት';

  @override
  String get photoKnowsReadingTheFile => 'ፋይሉን በማንበብ ላይ';

  @override
  String photoKnowsOf(Object prettySize, Object prettySize2) {
    return '$prettySize ከ$prettySize2';
  }

  @override
  String get photoKnowsEverythingStaysOnThis => 'ሁሉም ነገር በዚህ ስልክ ላይ ይቀራል።';

  @override
  String get photoKnowsEverythingStaysOnThisDesk => 'ሁሉም ነገር በዚህ ኮምፒውተር ላይ ይቀራል።';

  @override
  String photoKnowsMapWithAPin(Object place) {
    return 'ምልክት ያለበት ካርታ። $place';
  }

  @override
  String get photoKnowsDrawnOffline => 'ከመስመር ውጪ የተሳለ';

  @override
  String photoKnowsShowEverything(Object title) {
    return '$title። ሁሉንም አሳይ';
  }

  @override
  String get pinsAppLock => 'የመተግበሪያ መቆለፊያ';

  @override
  String get pinsYourPin => 'የእርስዎ PIN';

  @override
  String get commonOn => 'በርቷል';

  @override
  String get commonOff => 'ጠፍቷል';

  @override
  String get pinsOpensKryfoFourDigits => 'Kryfoን ይከፍታል። ወደ ፊት ሲመጣ ይጠየቃል።';

  @override
  String get pinsChangePin => 'PIN ቀይር';

  @override
  String get pinsSetAPin => 'PIN ያዘጋጁ';

  @override
  String get pinsTurnOff => 'አጥፋ';

  @override
  String get pinsTurnOffTheApp => 'የመተግበሪያ መቆለፊያን ያጥፉ?';

  @override
  String get pinsThePinGoesAnd => 'PINኑ ይጠፋል፣ ከእሱም ጋር የማጥፊያ PINኑ እና ማንኛውም የተደበቀ ውይይት። ስልክዎን የያዘ ማንኛውም ሰው Kryfoን እንደ እርስዎ ይከፍታል።';

  @override
  String get pinsThePinGoesAndDesk => 'PINኑ ይጠፋል፣ ከእሱም ጋር የማጥፊያ PINኑ እና ማንኛውም የተደበቀ ውይይት። በኮምፒውተርዎ ላይ ያለ ማንኛውም ሰው Kryfoን እንደ እርስዎ ይከፍታል።';

  @override
  String get pinsUnlockWithFingerprint => 'በጣት አሻራ ይክፈቱ';

  @override
  String get pinsFingerOpensDecoy => 'የማታለያ PIN ሲኖር ጠፍቷል፦ ጣት የሚከፍተው ማታለያውን ብቻ ነው።';

  @override
  String get pinsWipePin => 'የማጥፊያ PIN';

  @override
  String get pinsNeedsAPinFirst => 'መጀመሪያ PIN ያስፈልጋል';

  @override
  String get pinsSet => 'አዘጋጅ';

  @override
  String get pinsChangeWipePin => 'የማጥፊያ PIN ቀይር';

  @override
  String get pinsRemove => 'አስወግድ';

  @override
  String get pinsRemoveTheWipePin => 'የማጥፊያ PINኑን ያስወግዱ?';

  @override
  String get pinsTheLockScreenKeeps => 'የመቆለፊያ ማያው PINዎን ይይዛል። የማጥፊያ PINኑ ምንም አያደርግም።';

  @override
  String profileCopied(Object what) {
    return '$what ተቀድቷል';
  }

  @override
  String get profileProfile => 'መገለጫ';

  @override
  String get profileKryfoId => 'ስምዎ';

  @override
  String get profileOnionAddress => 'የOnion አድራሻ';

  @override
  String get profileSupporterBadge => 'የደጋፊ ባጅ';

  @override
  String profileYouAreAThank(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'ደጋፊ ነዎት። እናመሰግናለን።',
        'patron': 'ባለውለታ ነዎት። እናመሰግናለን።',
        'guardian': 'ጠባቂ ነዎት። እናመሰግናለን።',
        'other': 'ደጋፊ ነዎት። እናመሰግናለን።',
      },
    );
    return '$_temp0';
  }

  @override
  String get profileShowMyBadge => 'ባጄን አሳይ';

  @override
  String get profileOnMyOwnScreens => 'በራሴ ማያዎች ላይ';

  @override
  String get profileLetContactsSeeIt => 'እውቂያዎች እንዲያዩት ፍቀድ';

  @override
  String get profileOffByDefault => 'በነባሪ ጠፍቷል';

  @override
  String get profileShareConnect => 'ያጋሩ እና ይገናኙ';

  @override
  String get profileMyKryfoCode => 'የእኔ Kryfo ኮድ';

  @override
  String get profileAddContact => 'እውቂያ ያክሉ';

  @override
  String get profileGiveAgain => 'እንደገና ይስጡ';

  @override
  String get profileSupportKryfo => 'Kryfoን ይደግፉ';

  @override
  String get profileKryfoRunsOnWhat => 'Kryfo ሰዎች በሚሰጡት ይሠራል';

  @override
  String get profileKeepKryfoIndependent => 'Kryfoን ነጻ ያድርጉት';

  @override
  String get qrLink => 'ሊንክ';

  @override
  String get qrYourLinkAsTyped => 'ሊንክዎ እንደተተየበ · የመከታተያ ማዛወሪያ የለም';

  @override
  String get qrText => 'ጽሑፍ';

  @override
  String get qrStaysInTheCode => 'በኮዱ ውስጥ ይቀራል · ምንም አገልጋይ አይይዘውም';

  @override
  String get qrWiFi => 'Wi-Fi';

  @override
  String get qrMadeOnThisPhone => 'በዚህ ስልክ የተሠራ · ምንም ድረ ገጽ የይለፍ ቃሉን አላየም';

  @override
  String get qrMadeOnThisPhoneDesk => 'በዚህ ኮምፒውተር የተሠራ · ምንም ድረ ገጽ የይለፍ ቃሉን አላየም';

  @override
  String get qrNetworkName => 'የአውታረ መረብ ስም';

  @override
  String get qrPassword => 'የይለፍ ቃል';

  @override
  String get qrContact => 'እውቂያ';

  @override
  String get qrOnlyWhatYouType => 'የሚተይቡት ብቻ · ከእውቂያዎችዎ ምንም';

  @override
  String get qrName => 'ስም';

  @override
  String get qrPhone => 'ስልክ';

  @override
  String get qrEmail => 'ኢሜይል';

  @override
  String get qrOpensTheirMailApp => 'የኢሜይል መተግበሪያቸውን ይከፍታል · ከዚህ ምንም አይላክም';

  @override
  String get qrTo => 'ለ';

  @override
  String get qrSubject => 'ርዕስ';

  @override
  String get qrANumberNothingElse => 'ቁጥር · ሌላ ምንም';

  @override
  String get qrNumber => 'ቁጥር';

  @override
  String get qrSms => 'SMS';

  @override
  String get qrOpensTheirMessagesApp => 'የመልእክት መተግበሪያቸውን ይከፍታል · ከዚህ ምንም አይላክም';

  @override
  String get qrMessage => 'መልእክት';

  @override
  String get qrLocation => 'አካባቢ';

  @override
  String get qrCoordinatesOnlyNoMap => 'መጋጠሚያዎች ብቻ · ምንም የካርታ አገልግሎት አልተጠየቀም';

  @override
  String get qrLatitude => 'ኬክሮስ';

  @override
  String get qrLongitude => 'ኬንትሮስ';

  @override
  String get qrBitcoin => 'Bitcoin';

  @override
  String get qrAddressAndAmountNo => 'አድራሻ እና መጠን · በመካከል የክፍያ ጣቢያ የለም';

  @override
  String get qrAddress => 'አድራሻ';

  @override
  String get qrAmountInBtc => 'መጠን በBTC';

  @override
  String get qrInk => 'ቀለም';

  @override
  String get qrAmber => 'አምበር';

  @override
  String get qrViolet => 'ሐምራዊ';

  @override
  String get qrCouldNotDrawThe => 'ምስሉን መሳል አልተቻለም።';

  @override
  String get qrSavedToYourGallery => 'ወደ ማዕከለ ስዕላትዎ ተቀምጧል';

  @override
  String get qrCouldNotSaveIt => 'ማስቀመጥ አልተቻለም። ስልኩ ቦታ እንዳለው ያረጋግጡ።';

  @override
  String get qrCouldNotSaveItDesk => 'ማስቀመጥ አልተቻለም። ኮምፒውተሩ ቦታ እንዳለው ያረጋግጡ።';

  @override
  String get qrNoAppOnThis => 'በዚህ ስልክ ላይ ያለ ምንም መተግበሪያ ምስሉን አልወሰደም።';

  @override
  String get qrTooMuchForOne => 'ለአንድ ኮድ በጣም ብዙ ነው። ያሳጥሩት።';

  @override
  String get qrThisIsALot => 'ይህ ለአንድ ኮድ ብዙ ነው። አሮጌ ካሜራዎች ላያነቡት ይችላሉ።';

  @override
  String get qrPrivateQrCode => 'የግል QR ኮድ';

  @override
  String get qrColour => 'ቀለም';

  @override
  String get qrCopiedItLeavesThe => 'ተቀድቷል። በአንድ ደቂቃ ውስጥ ከቅንጥብ ሰሌዳው ይወጣል';

  @override
  String get qrSecurity => 'ደህንነት';

  @override
  String get qrNone => 'ምንም';

  @override
  String get qrSaveImage => 'ምስል አስቀምጥ';

  @override
  String qrColour2(Object name) {
    return '$name ቀለም';
  }

  @override
  String get qrTypeBelowAndThe => 'ከታች ይተይቡ፣\nኮዱ በራሱ ይሳላል';

  @override
  String get qrQrCode => 'QR ኮድ';

  @override
  String get qrHidePassword => 'የይለፍ ቃሉን ደብቅ';

  @override
  String get qrShowPassword => 'የይለፍ ቃሉን አሳይ';

  @override
  String get qrCopyPassword => 'የይለፍ ቃሉን ቅዳ';

  @override
  String get requestsSentAnAttachment => 'አባሪ ልከዋል';

  @override
  String get requestsWantsToConnect => 'መገናኘት ይፈልጋሉ';

  @override
  String get requestsAccepted => 'ተቀባይነት አግኝቷል';

  @override
  String get requestsDeclinedNotKept => 'ውድቅ ተደርጓል። አዲሶቹ መልእክቶቻቸው አይቀመጡም።';

  @override
  String requestsBlock(Object id) {
    return '$idን ያግዱ?';
  }

  @override
  String get requestsNothingMoreFromThem => 'ከእነሱ ምንም ተጨማሪ አይደርስዎትም። ጥያቄያቸውና መልእክቶቹ ይጠፋሉ።';

  @override
  String get requestsRequests => 'ጥያቄዎች';

  @override
  String get requestsNoRequests => 'ምንም ጥያቄ የለም';

  @override
  String get requestsMessagesFromPeopleYou => 'ካላከሏቸው ሰዎች የሚመጡ መልእክቶች መጀመሪያ እዚህ ይታያሉ።';

  @override
  String get commonAccept => 'ተቀበል';

  @override
  String get requestsDecline => 'አትቀበል';

  @override
  String get restoreThatFileIsNot => 'ያ ፋይል የKryfo ምትኬ አይደለም';

  @override
  String get restoreThisFileIsDamaged => 'ይህ ፋይል ተበላሽቷል፣ ሊነበብ አይችልም';

  @override
  String get restoreTypeThePassphraseThe => 'ፋይሉ የተሠራበትን የይለፍ ሐረግ ይተይቡ';

  @override
  String get restoreReplaceTheAccountOn => 'በዚህ ስልክ ላይ ያለውን መለያ ይተኩ?';

  @override
  String get restoreReplaceTheAccountOnDesk => 'በዚህ ኮምፒውተር ላይ ያለውን መለያ ይተኩ?';

  @override
  String get restoreWhatIsHereNow => 'አሁን እዚህ ያለው፣ ማንነቱ፣ እውቂያዎቹ እና መልእክቶቹ ይጠፋሉ። ፋይሉ ቦታውን ይይዛል። ይህ ሊቀለበስ አይችልም።';

  @override
  String get restoreReplaceIt => 'ተካው';

  @override
  String restoreCouldNotBeReleased(Object mine) {
    return '@$mine ሊለቀቅ አልቻለም';
  }

  @override
  String restoreTheRegistryDidNot(Object mine) {
    return 'መዝገቡ ምላሽ አልሰጠም። ከቀጠሉ @$mine ይህ ስልክ ሊያጣው ወዳለው ማንነት እያመለከተ ይቀራል። የሚያክለው ማንኛውም ሰው ለማንም አይጽፍም፣ ስሙም እንደገና ሊያዝ አይችልም። መስመር ላይ ወጥተው አንድ ጊዜ ቢሞክሩ ይሻላል።';
  }

  @override
  String restoreTheRegistryDidNotDesk(Object mine) {
    return 'መዝገቡ ምላሽ አልሰጠም። ከቀጠሉ @$mine ይህ ኮምፒውተር ሊያጣው ወዳለው ማንነት እያመለከተ ይቀራል። የሚያክለው ማንኛውም ሰው ለማንም አይጽፍም፣ ስሙም እንደገና ሊያዝ አይችልም። መስመር ላይ ወጥተው አንድ ጊዜ ቢሞክሩ ይሻላል።';
  }

  @override
  String get restoreRestoreAnyway => 'ቢሆንም ይመልሱ';

  @override
  String get restoreNotYet => 'ገና ነው';

  @override
  String get restoreRestored => 'ተመልሷል';

  @override
  String restoreKryfoWillCloseNow(Object haloId) {
    return 'Kryfo አሁን ይዘጋል። እንደ $haloId እንደገና ለመክፈት አዶውን መታ ያድርጉ።';
  }

  @override
  String restoreKryfoWillCloseNowDesk(Object haloId) {
    return 'Kryfo አሁን ይዘጋል። እንደ $haloId ለመክፈት እንደገና ያስጀምሩት።';
  }

  @override
  String get restorePrivacyKept => 'የግላዊነት ቅንብሮችዎ አብረው ይመለሳሉ። PINዎች በጭራሽ አይዛወሩም፦ በቅንብሮች እንደገና ያዘጋጇቸው።';

  @override
  String get restoreCheckProtections => 'ቅንብሮች በምትኬ ውስጥ አይቀመጡም። Kryfo እንደገና ሲከፈት በቅንብሮች ውስጥ ጥበቃዎችዎን ያረጋግጡ።';

  @override
  String get restoreReopenKryfo => 'Kryfoን እንደገና ይክፈቱ';

  @override
  String get restoreTheRestoreDidNot => 'መመለሱ አልተጠናቀቀም። ምንም አልተቀየረም';

  @override
  String get restoreKryfoClosesRestoreAgain => 'እዚህ የነበረው ከፊሉ አስቀድሞ ተተክቷል። Kryfo አሁን ይዘጋል። እንደገና ከፍተው ፋይሉን አንድ ጊዜ ደግሞ ይመልሱ።';

  @override
  String get restoreThisIdentity => 'ይህ ማንነት';

  @override
  String get restoreMoveYourKryfoHere => 'Kryfoዎን ወደዚህ ያዛውሩ';

  @override
  String restoreThisBackupIsRestoring(Object name) {
    return 'ይህ ምትኬ $name ነው። መመለሱ ያንን ማንነት ወደዚህ መሣሪያ ያዛውራል።';
  }

  @override
  String restoreThisBackupMadeOn(Object name, Object date, Object time) {
    return 'ይህ ምትኬ $name ነው፣ በ$date በ$time የተሠራ። መመለሱ ያንን ማንነት ወደዚህ መሣሪያ ያዛውራል።';
  }

  @override
  String restoreItHoldsOfPhotos(Object mb) {
    return '$mb ፎቶዎች፣ የድምፅ ማስታወሻዎች እና ፋይሎች ይዟል። ይህ ጥቂት ደቂቃዎች ሊወስድ ይችላል። መተግበሪያውን ክፍት ያድርጉት።';
  }

  @override
  String get restoreWhatFollows => 'አብሮ የሚመጣው';

  @override
  String get restoreYourNameYourCode => 'ስምዎ፣ ኮድዎ እና እያንዳንዱ እውቂያ።';

  @override
  String get restoreEveryConversationBackTo => 'እያንዳንዱ ውይይት፣ ከመጀመሪያው።';

  @override
  String get restoreYourPhotosVoiceNotes => 'ፎቶዎችዎ፣ የድምፅ ማስታወሻዎችዎ እና ፋይሎችዎ።';

  @override
  String restoreYourPhotosVoiceNotesCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ፎቶዎችዎ፣ የድምፅ ማስታወሻዎችዎ እና ፋይሎችዎ · $countString።',
    );
    return '$_temp0';
  }

  @override
  String get restoreYourOnionAddressSo => 'የOnion አድራሻዎ፣ በቀጥታ የሚደርሱዎት ሰዎች መድረሳቸውን እንዲቀጥሉ።';

  @override
  String get restoreAnythingSentToYou => 'አሮጌው ስልክ ጠፍቶ እያለ የተላከልዎት ማንኛውም ነገር፣ ከተላከ በኋላ እስከ አሥራ አራት ቀናት።';

  @override
  String get restoreAnythingSentToYouDesk => 'አሮጌው መሣሪያ ጠፍቶ እያለ የተላከልዎት ማንኛውም ነገር፣ ከተላከ በኋላ እስከ አሥራ አራት ቀናት።';

  @override
  String get restoreYourSupporterBadgeIf => 'የደጋፊ ባጅዎ፣ ካለዎት።';

  @override
  String get restoreWhatDoesnT => 'የማይመጣው';

  @override
  String get restoreTheOldPhoneStops => 'ከዚህ ማንኛውንም ነገር እንደላኩ አሮጌው ስልክ መቀበል ያቆማል። ከዚህ መሣሪያ የሚልኩት የመጀመሪያ መልእክት አሮጌው ስልክ ሊከተለው የሚችለው የመጨረሻው ነው፣ ከዚያ በኋላ የሚደርሰው እዚያ ሊነበብ አይችልም፣ እዚህም አይጠብቅዎትም።';

  @override
  String get restoreTheOldPhoneStopsDesk => 'ከዚህ ማንኛውንም ነገር እንደላኩ አሮጌው መሣሪያ መቀበል ያቆማል። ከዚህ ኮምፒውተር የሚልኩት የመጀመሪያ መልእክት አሮጌው መሣሪያ ሊከተለው የሚችለው የመጨረሻው ነው፣ ከዚያ በኋላ የሚደርሰው እዚያ ሊነበብ አይችልም፣ እዚህም አይጠብቅዎትም።';

  @override
  String get restoreIfThePhoneThis => 'ይህ ፋይል የመጣበት ስልክ አሁንም ጥቅም ላይ ከሆነ ከመቀጠልዎ በፊት በእሱ ላይ Kryfoን መጠቀም ያቁሙ። በአንድ Kryfo ላይ ሁለት ስልኮች በሁለቱም ላይ መልእክቶችን ያጣሉ።';

  @override
  String get restoreIfThePhoneThisDesk => 'ይህ ፋይል የመጣበት መሣሪያ አሁንም ጥቅም ላይ ከሆነ ከመቀጠልዎ በፊት በእሱ ላይ Kryfoን መጠቀም ያቁሙ። በአንድ Kryfo ላይ ሁለት መሣሪያዎች በሁለቱም ላይ መልእክቶችን ያጣሉ።';

  @override
  String get restoreNotificationsNeedSettingUp => 'በዚህ መሣሪያ ላይ ማሳወቂያዎች እንደገና መዘጋጀት አለባቸው።';

  @override
  String get restoreDeletedComeBack => 'ይህ ምትኬ ከተሠራ በኋላ የሰረዟቸው ውይይቶች አብረው ይመለሳሉ፣ እነዚያ እውቂያዎችም Kryfoን እንደገና እንዳዘጋጁ ሊያዩ ይችላሉ።';

  @override
  String get restoreRoomsMayShow => 'ጊዜያዊ ክፍሎች የተወገዱ መልእክቶችን ለጥቂት ቀናት ሊያሳዩ ይችላሉ።';

  @override
  String get restoreMoveItHere => 'ወደዚህ ያዛውሩት';

  @override
  String get restoreNotNow => 'አሁን አይደለም';

  @override
  String get restoreRestore => 'መልስ';

  @override
  String get restoreFromABackupFile => 'ከምትኬ ፋይል';

  @override
  String get restoreABackupBringsBack => 'ምትኬ ማንነትዎን፣ እውቂያዎችዎን እና ፋይሉ ሲሠራ በስልኩ ላይ የነበሩትን መልእክቶች ይመልሳል። ከዚያ በኋላ የተባለው በውስጡ የለም።';

  @override
  String get restoreABackupBringsBackDesk => 'ምትኬ ማንነትዎን፣ እውቂያዎችዎን እና ፋይሉ ሲሠራ በመሣሪያው ላይ የነበሩትን መልእክቶች ይመልሳል። ከዚያ በኋላ የተባለው በውስጡ የለም።';

  @override
  String get restoreTheFile => 'ፋይሉ';

  @override
  String get restorePickTheBackupFile => 'የምትኬ ፋይሉን ይምረጡ';

  @override
  String get restoreThePassphrase => 'የይለፍ ሐረጉ';

  @override
  String get restoreTheOneTheFile => 'ፋይሉ የተሠራበት';

  @override
  String get restoreWhatComesBack => 'የሚመለሰው';

  @override
  String get restoreChecking => 'በማረጋገጥ ላይ…';

  @override
  String get restoreCheckTheFile => 'ፋይሉን አረጋግጥ';

  @override
  String get restoreReleasingYourHandle => 'የተጠቃሚ ስምዎን በመልቀቅ ላይ…';

  @override
  String restoreMoving(Object progress) {
    return 'በማዛወር ላይ… $progress';
  }

  @override
  String get restoreRestoring => 'በመመለስ ላይ…';

  @override
  String get restoreNotThisOne => 'ይህ አይደለም';

  @override
  String get restoreStopRestore => 'መመለሱን አቁም';

  @override
  String get restoreDateUnknown => 'ቀኑ አይታወቅም';

  @override
  String get restoreAnIdentity => 'አንድ ማንነት';

  @override
  String get restoreMessagesSentOrReceived => 'ከዚያ ቀን በኋላ የተላኩ ወይም የደረሱ መልእክቶች በዚህ ፋይል ውስጥ የሉም።';

  @override
  String restoreGb(Object bytes) {
    return '$bytes GB';
  }

  @override
  String restoreMb(Object bytes) {
    return '$bytes MB';
  }

  @override
  String get roomCreateCouldNotCreateThe => 'ክፍሉን መፍጠር አልተቻለም';

  @override
  String get roomCreateBurnerRoom => 'ጊዜያዊ ክፍል';

  @override
  String get roomCreateARoomThatEnds => 'የሚያበቃ ክፍል። ሁሉም ለእሱ በተሠራ ቁልፍ ይቀላቀላሉ፣ ሲያበቃም በማንኛውም ስልክ ላይ ምንም አይቀርም።';

  @override
  String get roomCreateARoomThatEndsDesk => 'የሚያበቃ ክፍል። ሁሉም ለእሱ በተሠራ ቁልፍ ይቀላቀላሉ፣ ሲያበቃም በማንኛውም መሣሪያ ላይ ምንም አይቀርም።';

  @override
  String get roomCreateRoomName => 'የክፍል ስም';

  @override
  String get roomCreateEndsAfter => 'የሚያበቃው ከ';

  @override
  String get roomCreateMemberCap => 'የአባላት ገደብ';

  @override
  String roomCreateNoOnePastThe(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ከመጀመሪያዎቹ $countString በኋላ ማንም',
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
      other: 'ጠፍቷል። ሊንኩ ያለው ማንኛውም ሰው፣ እስከ $countString',
    );
    return '$_temp0';
  }

  @override
  String roomCreateThisRoomAndEverything(Object expiryWords) {
    return 'ይህ ክፍልና በውስጡ ያለው ሁሉ በ$expiryWords ውስጥ ይጠፋል';
  }

  @override
  String get roomCreateCreating => 'በመፍጠር ላይ...';

  @override
  String get roomCreateCreateRoom => 'ክፍል ፍጠር';

  @override
  String get roomLinkSendTheRoomTo => 'ክፍሉን ይላኩ ለ';

  @override
  String get roomLinkTheyWillKnowThis => 'ይህ ክፍል ከእርስዎ እንደመጣ ያውቃሉ። በውስጡ እንደሌሎች ሁሉ አንድ ቁልፍ ናቸው።';

  @override
  String get roomLinkNoContactsYet => 'ገና እውቂያዎች የሉም';

  @override
  String roomLinkEndsIn(Object time) {
    return 'በ$time ውስጥ ያበቃል';
  }

  @override
  String get roomLinkAnyoneWithThisCan => 'ይህ ያለው ማንኛውም ሰው ክፍሉ እስኪያበቃ ድረስ መቀላቀል ይችላል። ለዚህ ክፍል በተሠራ ቁልፍ ይገባሉ፣ ከመምጣታቸው በፊት የተላከውን ምንም አያዩም።';

  @override
  String get roomLinkRoomLinkCopied => 'የክፍሉ ሊንክ ተቀድቷል';

  @override
  String get roomLinkSendToAContact => 'ለእውቂያ ይላኩ';

  @override
  String get roomLinkCopyRoomLink => 'የክፍሉን ሊንክ ቅዳ';

  @override
  String get savedVoiceNote => 'የድምፅ ማስታወሻ';

  @override
  String get savedPhoto => 'ፎቶ';

  @override
  String get savedSaved => 'የተቀመጡ';

  @override
  String get savedNothingSavedYet => 'ገና ምንም አልተቀመጠም';

  @override
  String get savedChatGone => 'ያ ውይይት ከአሁን በኋላ በዚህ ስልክ ላይ የለም';

  @override
  String get savedChatGoneDesk => 'ያ ውይይት ከአሁን በኋላ በዚህ ኮምፒውተር ላይ የለም';

  @override
  String get savedLongPressAnyMessage => 'እዚህ ለማስቀመጥ ማንኛውንም መልእክት ተጭነው ይያዙና አስቀምጥ የሚለውን መታ ያድርጉ።';

  @override
  String get savedViewInChat => 'በውይይቱ ውስጥ ይመልከቱ';

  @override
  String get savedPhoto2 => 'ፎቶ';

  @override
  String get scanThatSNotA => 'ያ የKryfo QR አይደለም · ማቅናቱን ይቀጥሉ';

  @override
  String get scanScanAKryfoQr => 'የKryfo QR ይቃኙ';

  @override
  String get scanFlash => 'ብልጭታ';

  @override
  String get scanPointAtAKryfo => 'ወደ Kryfo QR ያቅኑ · ከስልክዎ ምንም አይወጣም';

  @override
  String get scanFromGallery => 'ከማዕከለ ስዕላት ይምረጡ';

  @override
  String get scanChoosePicture => 'ምስል ይምረጡ';

  @override
  String get scanQrFound => 'QR ኮድ ተገኝቷል';

  @override
  String get scanPictureNoCode => 'በዚህ ምስል ውስጥ QR ኮድ የለም። ሌላ ይሞክሩ';

  @override
  String get scanPictureNotKryfo => 'ያ QR ኮድ ነው፣ ግን የKryfo አይደለም';

  @override
  String get seenWhatWeCanSee => 'እኛ ማየት የምንችለው';

  @override
  String get seenEveryMessengerClaimsPrivacy => 'ዝርዝሩ ይኸው፣ በመንገድ፣ ደካማ ጎኖቹን ጨምሮ። ምክንያቱን ለማየት አንድ ረድፍ መታ ያድርጉ።';

  @override
  String get seenHonestAboutTheLast => 'የመጨረሻዎቹ ረድፎች የመተግበሪያ መቆለፊያ፣ የማጥፊያ PIN እና የተመሰጠረ ማከማቻ የተሠሩላቸው ናቸው፣ ክፍት ስልክዎን ከያዘ ሰው የሚያድንዎት ምንም መሣሪያ የለም። ሙሉው የስጋት ሞዴል በrepo ውስጥ በTHREAT_MODEL.md አለ፣ በLINDDUN መሠረት የተጻፈ። ኮዱ ክፍት ነው፣ ስለዚህ ይህን ሁሉ ራስዎ ማረጋገጥ ይችላሉ።';

  @override
  String get seenHonestAboutTheLastDesk => 'የመጨረሻዎቹ ረድፎች የመተግበሪያ መቆለፊያ፣ የማጥፊያ PIN እና የተመሰጠረ ማከማቻ የተሠሩላቸው ናቸው፣ ክፍት በሆነው ኮምፒውተርዎ ላይ ከተቀመጠ ሰው የሚያድንዎት ምንም መሣሪያ የለም። ሙሉው የስጋት ሞዴል በrepo ውስጥ በTHREAT_MODEL.md አለ፣ በLINDDUN መሠረት የተጻፈ። ኮዱ ክፍት ነው፣ ስለዚህ ይህን ሁሉ ራስዎ ማረጋገጥ ይችላሉ።';

  @override
  String get seenHidden => 'የተደበቀ';

  @override
  String get seenNever => 'በጭራሽ';

  @override
  String get seenOnDevice => 'በመሣሪያው ላይ';

  @override
  String get seenYours => 'የእርስዎ';

  @override
  String get seenUnaudited => 'ኦዲት አልተደረገም';

  @override
  String get seenWhoYouTalkTo => 'ከማን ጋር እንደሚያወሩ';

  @override
  String get seenEachConversationGetsIts => 'እያንዳንዱ ውይይት ከሁለቱም ቁልፎች የተገኘ የራሱ አድራሻ ያገኛል። አስተላላፊው የሚያየው የማይገናኙ የማስቀመጫ ሳጥኖችን እንጂ የሁለት ሰዎች ጥንድን አይደለም። በፈጣን ላይ አገልጋዮቻችን በሚጠቀሙባቸው ሳጥኖች ላይ የIP አድራሻዎን ያያሉ፣ በአንድ ውይይት ያሉ ሁለቱም ፈጣንን ሲጠቀሙ ደግሞ ሁለት የIP አድራሻዎች አንድ ሳጥን እንደሚጋሩ ያያሉ።';

  @override
  String get seenWhatYouSay => 'የሚሉት';

  @override
  String get seenEndToEndEncrypted => 'በSignal double ratchet ከጫፍ እስከ ጫፍ የተመሰጠረ፣ ከዚያ በgift wrap ውስጥ እንደገና የታሸገ። ልናነበው አንችልም።';

  @override
  String get seenYourIpAddress => 'የIP አድራሻዎ';

  @override
  String get seenYourContactGraph => 'የእውቂያዎችዎ ትስስር';

  @override
  String get seenKryfoDoesNotScan => 'Kryfo እውቂያዎችዎን አይቃኝም። እዚህ የሚያፈስ ስልክ ቁጥር የለም። በፈጣን ላይ አገልጋዮቻችን የትኞቹ የIP አድራሻዎች ሳጥኖችን እንደሚጋሩ በማየት ከፊሉን ሊያገናኙ ይችሉ ነበር። ምንም መዝገብ አይይዙም።';

  @override
  String get seenIntroducer => 'አስተዋዋቂ';

  @override
  String get seenWhenAContactIntroduces => 'አንድ እውቂያ ከአንድ ሰው ጋር ሲያስተዋውቅዎት ያ እውቂያ ሁለታችሁ አሁን እንደተገናኛችሁ ያውቃል። ሌላ ማንም አያውቅም። አስተላላፊው የሚያየው የተመሰጠረ ጽሑፍ ብቻ ነው፣ ምንም አገልጋይ ትስስሩን በጭራሽ አያይም።';

  @override
  String get seenTheScamShield => 'የማጭበርበር መከላከያ';

  @override
  String get seenScamShieldRequestsOnly => 'ከመተግበሪያው ጋር በሚመጡ ደንቦች በስልክዎ ላይ ይሠራል። አውታረ መረብ የለም፣ የዝርዝር ማውረድ የለም። የሚያነበው ከእንግዶች የሚመጡ የመልእክት ጥያቄዎችን ብቻ ነው፣ እውቂያ ወይም ቡድን የሚልክልዎትን በጭራሽ።';

  @override
  String get seenScamShieldRequestsOnlyDesk => 'ከመተግበሪያው ጋር በሚመጡ ደንቦች በኮምፒውተርዎ ላይ ይሠራል። አውታረ መረብ የለም፣ የዝርዝር ማውረድ የለም። የሚያነበው ከእንግዶች የሚመጡ የመልእክት ጥያቄዎችን ብቻ ነው፣ እውቂያ ወይም ቡድን የሚልክልዎትን በጭራሽ።';

  @override
  String get seenBurnerRooms => 'ጊዜያዊ ክፍሎች';

  @override
  String get seenRoomKeys => 'የክፍል ቁልፎች';

  @override
  String get seenYouJoinARoom => 'ክፍልን የሚቀላቀሉት ለእሱ በተሠራ ቁልፍ ነው፣ ስለዚህ በውስጡ ያሉ ሰዎች ሌላ ቦታ የሚሠራ ምንም አያውቁም። ዘግይተው የሚገቡ ታሪክ አያገኙም። ጊዜው ሲያልፍ ቁልፎቹ፣ መልእክቶቹ እና ሚዲያው ይወድማሉ።';

  @override
  String get seenLinkPreviews => 'የሊንክ ቅድመ እይታዎች';

  @override
  String get seenOverTor => 'በTor';

  @override
  String get seenAPreviewIsFetched => 'ቅድመ እይታ በላኪው በTor ይመጣል፣ በተመሰጠረው መልእክት ውስጥም ይጓዛል። የሚቀበለው ስልክ ምንም ጥያቄ አያቀርብም። ድረ ገጹ የሚያውቀው Tor የሚጠቀም ሰው ገጽ እንደጠየቀ ብቻ ነው። ምንም ምስል በጭራሽ አይጫንም፣ የእንግዳ ሊንክም ተራ ጽሑፍ ሆኖ ይቀራል።';

  @override
  String get seenAPreviewIsFetchedDesk => 'ቅድመ እይታ በላኪው በTor ይመጣል፣ በተመሰጠረው መልእክት ውስጥም ይጓዛል። የሚቀበለው መሣሪያ ምንም ጥያቄ አያቀርብም። ድረ ገጹ የሚያውቀው Tor የሚጠቀም ሰው ገጽ እንደጠየቀ ብቻ ነው። ምንም ምስል በጭራሽ አይጫንም፣ የእንግዳ ሊንክም ተራ ጽሑፍ ሆኖ ይቀራል።';

  @override
  String get seenASeizedUnlockedPhone => 'የተያዘ ክፍት ስልክ';

  @override
  String get seenASeizedUnlockedPhoneDesk => 'የተያዘ ክፍት ኮምፒውተር';

  @override
  String get seenIfSomeoneHoldsYour => 'አንድ ሰው ስልክዎን ክፍት አድርጎ ከያዘ መልእክቶችዎን ያነባል። የመተግበሪያ መቆለፊያ፣ የማጥፊያ PIN እና የተመሰጠረ ማከማቻ የሚረዱት ከዚያ በፊት ነው፣ በኋላ አይደለም።';

  @override
  String get seenIfSomeoneHoldsYourDesk => 'አንድ ሰው ክፍት በሆነው ኮምፒውተርዎ ላይ ከተቀመጠ መልእክቶችዎን ያነባል። የመተግበሪያ መቆለፊያ፣ የማጥፊያ PIN እና የተመሰጠረ ማከማቻ የሚረዱት ከዚያ በፊት ነው፣ በኋላ አይደለም።';

  @override
  String get seenTheCryptoItself => 'ምስጠራው ራሱ';

  @override
  String get seenTheRatchetAndStorage => 'የratchet እና የማከማቻ ንብርብሮቹ መደበኛ ናቸው። እነሱን የሚያገናኘው ንብርብር የእኛ ነው፣ ምንም ገለልተኛ አካል አልገመገመውም። የአልፋ ሶፍትዌር ነው።';

  @override
  String get seenFast => 'ፈጣን';

  @override
  String get settingsWipeKryfo => 'Kryfoን ሙሉ በሙሉ ያጥፉ?';

  @override
  String get settingsIdentityMessagesContactsAnd => 'በዚህ ስልክ ላይ ያሉ ማንነት፣ መልእክቶች፣ እውቂያዎች እና ቅንብሮች። ምትኬ ከሌለዎት ለዘለቄታው ይጠፋሉ።';

  @override
  String get settingsIdentityMessagesContactsAndDesk => 'በዚህ ኮምፒውተር ላይ ያሉ ማንነት፣ መልእክቶች፣ እውቂያዎች እና ቅንብሮች። ምትኬ ከሌለዎት ለዘለቄታው ይጠፋሉ።';

  @override
  String get commonContinue => 'ቀጥል';

  @override
  String settingsTypeWipeToConfirm(Object word) {
    return 'ለማረጋገጥ \'$word\' ብለው ይተይቡ';
  }

  @override
  String get settingsTheLastStepNothing => 'የመጨረሻው ደረጃ። ምንም አይተርፍም።';

  @override
  String get settingsWipeWord => 'አጥፋ';

  @override
  String get settingsWipeKryfo2 => 'Kryfoን ሙሉ በሙሉ ያጥፉ';

  @override
  String get settingsYourProtections => 'ጥበቃዎችዎ';

  @override
  String get settingsTorRouting => 'የTor መስመር';

  @override
  String get settingsOffFastMode => 'ጠፍቷል · ፈጣን ሁነታ';

  @override
  String get settingsAppLock => 'የመተግበሪያ መቆለፊያ';

  @override
  String get settingsCoverTraffic => 'ቀላል የሽፋን ትራፊክ';

  @override
  String get settingsCoverTrafficLine => 'Kryfo በጥቅም ላይ እያለ ትናንሽ ባዶ መልዕክቶችን ወደ ራስዎ የመልዕክት ሳጥን ይልካል።';

  @override
  String get settingsBlockedByAndroid => 'በAndroid ታግዷል';

  @override
  String get settingsSpeedPrivacy => 'ፍጥነት እና ግላዊነት';

  @override
  String get settingsFast => 'ፈጣን';

  @override
  String get settingsOnion3Hops => 'Onion · 3 እርከኖች';

  @override
  String settingsPreviewHidden(Object deliveryModeName) {
    return '$deliveryModeName · ቅድመ እይታ ተደብቋል';
  }

  @override
  String settingsPreviewShown(Object deliveryModeName) {
    return '$deliveryModeName · ቅድመ እይታ ይታያል';
  }

  @override
  String get settingsRunInBackground => 'በዳራ ይሥራ';

  @override
  String get settingsSoMessagesArrive => 'መልእክቶች እንዲደርሱ';

  @override
  String get settingsTransport => 'ትራንስፖርት';

  @override
  String get settingsWhatTheNetworkIs => 'አውታረ መረቡ የሚያደርገው';

  @override
  String get settingsBlocked => 'የታገዱ';

  @override
  String get settingsAcceptIntroductions => 'ማስተዋወቂያዎችን ተቀበል';

  @override
  String get settingsFriendsCanIntroduceYou => 'ጓደኞች ከሚያውቋቸው ጋር ሊያስተዋውቁዎት ይችላሉ';

  @override
  String get settingsScamShield => 'የማጭበርበር መከላከያ';

  @override
  String get settingsScamShieldHint => 'በስልክዎ ላይ ብቻ ይፈተሻል፣ ምንም አይወጣም';

  @override
  String get settingsScamShieldHintDesk => 'በኮምፒውተርዎ ላይ ብቻ ይፈተሻል፣ ምንም አይወጣም';

  @override
  String get typingNow => 'እየጻፉ ነው';

  @override
  String get recordingVoiceNow => 'የድምፅ መልእክት እየቀዱ ነው';

  @override
  String get recordingVoiceShort => 'እየቀዱ ነው';

  @override
  String get settingsTypingIndicator => 'የመጻፍ አመልካች';

  @override
  String get settingsTypingIndicatorHint => 'ሌላው ሲጽፍ ወይም የድምፅ መልእክት ሲቀዳ ሁለታችሁም ታያላችሁ። በቀጥታ በTor ወደ እነሱ ይሄዳል፣ በአስተላላፊ በጭራሽ አያልፍም።';

  @override
  String get settingsTypingOnionOnly => 'በግላዊ ይገኛል';

  @override
  String get settingsTypingBridgesOff => 'ድልድዮች ሲጠቀሙ ጠፍቷል፦ ግንኙነትዎን የሚከታተል ሰው የመጻፍ ምልክቶቹን ሊያዛምድ ይችላል። ድልድዮች ሲጠፉ በራሱ ይመለሳል።';

  @override
  String get contactTypingPhoneOnly => 'መጻፍ የሚታየው በስልክዎ ላይ ብቻ ነው።';

  @override
  String get settingsLightTheme => 'ፈካ ያለ ገጽታ';

  @override
  String get settingsSameProtectionBrighter => 'ያው ጥበቃ፣ የበለጠ ብሩህ';

  @override
  String get settingsAppearance => 'መልክ';

  @override
  String get settingsAccentColour => 'የትኩረት ቀለም';

  @override
  String get settingsColoursAndWallpaper => 'ቀለሞች እና ልጣፍ';

  @override
  String get settingsAppLock2 => 'የመተግበሪያ መቆለፊያ';

  @override
  String get settingsYourPinAndA => 'PINዎ እና የላቀ ጥበቃ';

  @override
  String get settingsPinWipePin => 'PIN · የማጥፊያ PIN';

  @override
  String get settingsBackUpIdentity => 'ለማንነት ምትኬ ይያዙ';

  @override
  String get settingsEncryptedFile => 'የተመሰጠረ ፋይል';

  @override
  String get settingsRestoreFromBackup => 'ከምትኬ ይመልሱ';

  @override
  String get settingsReplaceCurrent => 'ያለውን ይተካል';

  @override
  String get settingsWhyKryfo => 'ለምን Kryfo';

  @override
  String get settingsHowItProtectsYou => 'እንዴት እንደሚጠብቅዎት';

  @override
  String get settingsResetMyInviteLink => 'የግብዣ ሊንኬን ዳግም አስጀምር';

  @override
  String get settingsOldLinksAndCodes => 'አሮጌ ሊንኮች እና ኮዶች ለሁሉም መሥራት ያቆማሉ';

  @override
  String get settingsResetInviteLink => 'የግብዣ ሊንኩን ዳግም ያስጀምሩ?';

  @override
  String get settingsAnyoneWithAnOld => 'አሮጌ ኮድ ወይም ሊንክ ያለው ማንኛውም ሰው በየትኛውም መንገድ ሊደርስዎ አይችልም። ኖሯቸው ያልተጠቀሙበት ሰዎች ከእርስዎ አዲስ ያስፈልጋቸዋል። እውቂያዎች፣ ውይይቶች እና ታሪክ ይቀራሉ።';

  @override
  String get settingsReset => 'ዳግም አስጀምር';

  @override
  String get settingsInviteResetShareThe => 'ግብዣ ዳግም ተጀምሯል · አዲሱን ኮድ ያጋሩ';

  @override
  String get settingsWhatWeCanSee => 'እኛ ማየት የምንችለው';

  @override
  String get settingsTheHonestList => 'ሐቀኛው ዝርዝር';

  @override
  String get settingsVersion => 'ስሪት';

  @override
  String get settingsReportAnIssue => 'ችግር ያሳውቁ';

  @override
  String get settingsReportInKryfo => 'በKryfo ይጻፉ';

  @override
  String get settingsReportInKryfoSub => 'ከMarios ጋር ያለው ውይይት። ማንነትዎን ሳያሳውቁ መጻፍ ይችላሉ።';

  @override
  String get settingsReportByEmail => 'ኢሜይል ይላኩ';

  @override
  String get settingsReportByEmailSub => 'gnosiworks@proton.me፣ ከኢሜይል መተግበሪያዎ';

  @override
  String get settingsBugOrSecurityFlaw => 'ስህተት ወይም የደህንነት ጉድለት';

  @override
  String get settingsOpenSource => 'ክፍት ምንጭ';

  @override
  String get settingsLinkCopied => 'ሊንኩ ተቀድቷል';

  @override
  String get settingsTheOfflineMapIn => 'በመሣሪያዎች ውስጥ ያለው ከመስመር ውጪ ካርታ ከNatural Earth (የሕዝብ ንብረት) የተሳለ ነው። የከተማ ስሞች ከGeoNames፣ geonames.org፣ በCC BY 4.0 ስር ናቸው።';

  @override
  String get settingsNotIndependentlyAuditedPre => 'በገለልተኛ ወገን ኦዲት አልተደረገም። አልፋ፦ ለሙከራ ጥሩ፣ ለከፍተኛ አደጋ አጠቃቀም ገና አይደለም።';

  @override
  String get settingsFollowTitle => 'GnosiWorksን (ገንቢውን) ይከተሉ';

  @override
  String get settingsFollowBrowserNote => 'በአሳሽዎ ውስጥ፣ ከKryfo ውጪ ይከፈታል።';

  @override
  String get settingsFollowOpen => 'ክፈት';

  @override
  String settingsFollowOn(Object name) {
    return 'በ$name ይከተሉ፣ ከKryfo ውጪ';
  }

  @override
  String get settingsDangerZone => 'የአደጋ ቀጠና';

  @override
  String get settingsWipeKryfoFromThis => 'Kryfoን ከዚህ ስልክ ሙሉ በሙሉ ያጥፉ';

  @override
  String get settingsWipeKryfoFromThisDesk => 'Kryfoን ከዚህ ኮምፒውተር ሙሉ በሙሉ ያጥፉ';

  @override
  String get toolsMoreTools => 'ተጨማሪ መሣሪያዎች';

  @override
  String get toolsMakeAPrivateQr => 'የግል QR ኮድ ይሥሩ';

  @override
  String get toolsLinksWiFiContacts => 'ሊንኮች፣ Wi-Fi፣ እውቂያዎች እና ሌሎችም። ከመስመር ውጪ የሚሠሩ';

  @override
  String get toolsLockAFile => 'ፋይል ይቆልፉ';

  @override
  String get toolsWithAPasswordOpens => 'በይለፍ ቃል። በage የትም ይከፈታል';

  @override
  String get toolsOpenALockedFile => 'የተቆለፈ ፋይል ይክፈቱ';

  @override
  String get toolsAnyAgeFileSomeone => 'አንድ ሰው የላከልዎት ማንኛውም .age ፋይል';

  @override
  String get toolsWorksOfflineNoContacts => 'ከመስመር ውጪ ይሠራል · እውቂያ አያስፈልግም';

  @override
  String get toolsUsefulFrom => 'ጠቃሚ ከ';

  @override
  String get toolsTheFirstMinute => 'የመጀመሪያው ደቂቃ ጀምሮ።';

  @override
  String get toolsEverythingHereHappensOn => 'እዚህ ያለው ሁሉ በዚህ ስልክ ላይ ይከናወናል። ምንም አይሰቀልም፣ ሌላ ማንም Kryfo ላይ መሆን አያስፈልገውም።';

  @override
  String get toolsEverythingHereHappensOnDesk => 'እዚህ ያለው ሁሉ በዚህ ኮምፒውተር ላይ ይከናወናል። ምንም አይሰቀልም፣ ሌላ ማንም Kryfo ላይ መሆን አያስፈልገውም።';

  @override
  String get toolsPhotoCleaner => 'የፎቶ ማጽጃ';

  @override
  String get toolsRemovesHiddenInfo => 'እንደ ቦታ፣ ሰዓት እና የስልክ ሞዴል ያሉ የተደበቀ መረጃዎችን (ሜታዳታ) ያስወግዳል';

  @override
  String get toolsPickAPhotoAnd => 'የሚገልጠውን ለማየት ፎቶ ወይም ቪዲዮ ይምረጡ፣ ከዚያ በአንድ መታ ሁሉንም ያስወግዱ። ከማዕከለ ስዕላትዎም ወደ Kryfo ማጋራት ይችላሉ።';

  @override
  String get toolsPickAPhotoAndDesk => 'የሚገልጠውን ለማየት ፎቶ ወይም ቪዲዮ ይምረጡ፣ ከዚያ በአንድ ጠቅታ ሁሉንም ያስወግዱ። እዚህ መጣልም ወይም መለጠፍም ይችላሉ።';

  @override
  String get toolsPickAPhoto => 'ፎቶ ይምረጡ';

  @override
  String get toolsVideo => 'ቪዲዮ';

  @override
  String get transportTransport => 'ትራንስፖርት';

  @override
  String get transportNothingHereLeavesThe => 'እዚህ ያለ ምንም ነገር ከስልኩ አይወጣም። ሞተሩ ምን እንደሚያደርግ ለመወሰን የሚጠቀምበት ያው ሁኔታ ነው።';

  @override
  String get transportNothingHereLeavesTheDesk => 'እዚህ ያለ ምንም ነገር ከኮምፒውተሩ አይወጣም። ሞተሩ ምን እንደሚያደርግ ለመወሰን የሚጠቀምበት ያው ሁኔታ ነው።';

  @override
  String get transportStayingAlive => 'ንቁ ሆኖ መቆየት';

  @override
  String get transportCanSend => 'መላክ ይችላል';

  @override
  String get commonYes => 'አዎ';

  @override
  String get transportNotYet => 'ገና ነው';

  @override
  String get transportOnline => 'በመስመር ላይ';

  @override
  String get transportOffline => 'ከመስመር ውጪ';

  @override
  String get transportQueuedToSend => 'ለመላክ ተሰልፏል';

  @override
  String get transportOnionPublished => 'Onion ታትሟል';

  @override
  String transportYes(Object uploads) {
    return 'አዎ ($uploads)';
  }

  @override
  String transportTryingS(Object pubFor) {
    return 'በመሞከር ላይ $pubFor ሰከንድ';
  }

  @override
  String transportBenchedS(Object r) {
    return 'ለ$r ሰከንድ ቆሟል';
  }

  @override
  String transportFails(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ውድቀቶች',
      one: '$countString ውድቀት',
    );
    return '$_temp0';
  }

  @override
  String get transportOk => 'እሺ';

  @override
  String get transportRelaySubscriptions => 'የአስተላላፊ ምዝገባዎች';

  @override
  String get transportLastSent => 'ለመጨረሻ ጊዜ የተላከ';

  @override
  String get transportNever => 'በጭራሽ';

  @override
  String transportSAgo(Object sx) {
    return 'ከ$sx ሰከንድ በፊት';
  }

  @override
  String get transportLastReceived => 'ለመጨረሻ ጊዜ የደረሰ';

  @override
  String transportSAgo2(Object rx) {
    return 'ከ$rx ሰከንድ በፊት';
  }

  @override
  String get transportWithNoContactsThe => 'እውቂያ ከሌለ መተግበሪያው ለምንም የአስተላላፊ አድራሻ አይመዘገብም፣ ስለዚህ ምንም መልእክት ሊደርስዎ አይችልም። ለማስተካከል አንድ ሰው ይቃኙ።';

  @override
  String get transportWithNoContactsTheDesk => 'እውቂያ ከሌለ መተግበሪያው ለምንም የአስተላላፊ አድራሻ አይመዘገብም፣ ስለዚህ ምንም መልእክት ሊደርስዎ አይችልም። ለማስተካከል አንድ ሰው ያክሉ።';

  @override
  String get transportSendAnythingWaitingNow => 'የሚጠብቀውን ሁሉ አሁን ላክ';

  @override
  String get transportSending => 'በመላክ ላይ…';

  @override
  String get transportNothingLeftWaiting => 'የሚጠብቅ ምንም አልቀረም';

  @override
  String transportStillWaiting(Object count) {
    return 'አሁንም በመጠበቅ ላይ፦ $count';
  }

  @override
  String get transportOff => 'ጠፍቷል';

  @override
  String get transportStarting => 'በመጀመር ላይ';

  @override
  String get transportBootstrapped => 'ተጀምሯል';

  @override
  String get transportPublishingAddress => 'አድራሻ በማሳተም ላይ';

  @override
  String get transportReachable => 'ሊደረስ ይችላል';

  @override
  String get transportOurRelayOnion => 'የእኛ አስተላላፊ (Onion)';

  @override
  String get transportNever2 => 'በጭራሽ';

  @override
  String get transportJustNow => 'አሁን';

  @override
  String transportMAgo(Object inMinutes) {
    return 'ከ$inMinutes ደ በፊት';
  }

  @override
  String transportHAgo(Object inHours) {
    return 'ከ$inHours ሰ በፊት';
  }

  @override
  String transportDAgo(Object inDays) {
    return 'ከ$inDays ቀ በፊት';
  }

  @override
  String transportM(Object inMinutes) {
    return '$inMinutes ደ';
  }

  @override
  String transportHM(Object inHours, Object d) {
    return '$inHours ሰ $d ደ';
  }

  @override
  String transportD(Object inDays) {
    return '$inDays ቀ';
  }

  @override
  String transportMb(Object b) {
    return '$b MB';
  }

  @override
  String get transportYesCheckedJustNow => 'አዎ · አሁን ተፈትሿል';

  @override
  String transportNoLast(Object ago) {
    return 'አይ · የመጨረሻ $ago';
  }

  @override
  String get transportLastMessageIn => 'የመጨረሻው የገባ መልእክት';

  @override
  String get transportBatteryExemption => 'የባትሪ ልዩ ፈቃድ';

  @override
  String get transportUnknown => 'አይታወቅም';

  @override
  String get transportExempt => 'ልዩ ፈቃድ አለው';

  @override
  String get transportNotExemptTapTo => 'ልዩ ፈቃድ የለውም · ለማስተካከል መታ ያድርጉ';

  @override
  String get transportProcessUp => 'ሂደቱ እየሠራ ነው';

  @override
  String get transportLastStop => 'የመጨረሻ ማቆም';

  @override
  String get transportStopKilled => 'በሥርዓቱ ተዘግቷል';

  @override
  String get transportStopLowMemory => 'ማህደረ ትውስታ አንሷል';

  @override
  String get transportStopCrashed => 'ተበላሽቷል';

  @override
  String get transportStopNotResponding => 'ምላሽ እየሰጠ አይደለም';

  @override
  String get transportStopByYou => 'በእርስዎ ቆሟል';

  @override
  String get transportStopByPhone => 'በስልኩ ቆሟል';

  @override
  String get transportStopBySecurityApp => 'በደህንነት መተግበሪያ ቆሟል';

  @override
  String get transportStopUpdated => 'ተዘምኗል';

  @override
  String get transportStopBySystem => 'በሥርዓቱ ቆሟል';

  @override
  String get transportStopTooMuch => 'ከልክ በላይ ተጠቅሟል';

  @override
  String get transportStopPermission => 'ፈቃድ ተቀይሯል';

  @override
  String get transportStopClosedItself => 'ራሱን ዘግቷል';

  @override
  String get transportStopOther => 'ቆሟል';

  @override
  String transportEngine(Object mb, Object mb2) {
    return '$mb · ሞተር $mb2';
  }

  @override
  String get transportLastRelayArrival => 'ከአስተላላፊ የመጨረሻ መድረስ';

  @override
  String get transportLastCheckIn => 'የመጨረሻ ፍተሻ';

  @override
  String get transportNoneYet => 'ገና የለም';

  @override
  String get transportLastTorReconnect => 'የTor የመጨረሻ ዳግም ግንኙነት';

  @override
  String get transportCatchUpByRelay => 'በአስተላላፊ ማካካሻ';

  @override
  String get transportControlPort => 'የቁጥጥር port';

  @override
  String get transportReconnects => 'ዳግም ግንኙነቶች';

  @override
  String get transportWhyNetwork => 'የአውታረ መረብ ለውጥ';

  @override
  String get transportWhyHand => 'በእጅ';

  @override
  String get transportWhyRelays => 'ምንም አስተላላፊ አልመለሰም';

  @override
  String get transportWhyStall => 'ጅምሩ ቆሟል';

  @override
  String get transportWhyTorOff => 'Tor ጠፍቶ ነበር';

  @override
  String get transportWhyDialer => 'ለ3 ደቂቃዎች አስተላላፊ የለም';

  @override
  String get transportWhyOnion => 'ወደ Onion ተመልሷል';

  @override
  String get transportWhyBridges => 'የድልድይ ለውጥ';

  @override
  String get transportWhyAuto => 'ራስ-ሰር';

  @override
  String get transportWhyOffline => 'አውታረ መረብ የለም';

  @override
  String get transportWhyCircuits => 'አዲስ ሰርኪቶች';

  @override
  String get transportWhyOther => 'ሌላ';

  @override
  String transportDialsTimeouts(int dials, int timeouts) {
    final intl.NumberFormat dialsNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String dialsString = dialsNumberFormat.format(dials);
    final intl.NumberFormat timeoutsNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String timeoutsString = timeoutsNumberFormat.format(timeouts);

    String _temp0 = intl.Intl.pluralLogic(
      dials,
      locale: localeName,
      other: '$dialsString ሙከራዎች',
      one: '$dialsString ሙከራ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      timeouts,
      locale: localeName,
      other: '$timeoutsString ጊዜ ማለፎች',
      one: '$timeoutsString ጊዜ ማለፍ',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get transportJobRuns => 'የjob ሩጫዎች';

  @override
  String transportLast(Object jobRuns, Object ago) {
    return '$jobRuns · የመጨረሻ $ago';
  }

  @override
  String get transportQuietStretches => 'ጸጥ ያሉ ጊዜያት';

  @override
  String get transportNone => 'የለም';

  @override
  String get transportClearThisRecord => 'ይህን መዝገብ አጽዳ';

  @override
  String get transportNothingYetThisProcess => 'በዚህ ሂደት ገና ምንም የለም';

  @override
  String transportM2(Object mins) {
    return '$mins ደ';
  }

  @override
  String transportHM2(Object mins, Object mins2) {
    return '$mins ሰ $mins2 ደ';
  }

  @override
  String transportTo(Object t, Object t2) {
    return '$t እስከ $t2';
  }

  @override
  String vouchersVouchedBy(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString የመሰከሩለት',
      one: 'የመሰከሩለት',
    );
    return '$_temp0';
  }

  @override
  String get wallpaperAtmosphere => 'ድባብ';

  @override
  String get wallpaperJustForYouThey => 'ለእርስዎ ብቻ። እነሱ የራሳቸውን ያያሉ።';

  @override
  String get wallpaperYourPhoto => 'የእርስዎ ፎቶ';

  @override
  String get wallpaperDefault => 'ነባሪ';

  @override
  String get wallpaperDim => 'ልጣፉን አደብዝዝ';

  @override
  String get wallpaperNotSet => 'ልጣፉ አልተዘጋጀም። እንደገና ይሞክሩ።';

  @override
  String get wallpaperFromYourPhotos => 'ከፎቶዎችዎ';

  @override
  String get wallpaperKeepIt => 'ያስቀምጡት';

  @override
  String get whyKryfoWhyKryfo => 'ለምን Kryfo';

  @override
  String get whyKryfoKryfoKreeFoGreek => 'Kryfo · ክሪ-ፎ · በግሪክኛ «የተደበቀ»።\nማንም እንዳይከታተል ተደርጎ የተሠራ የጸጥታ መወያያ ቦታ።';

  @override
  String get whyKryfoRoutedThroughTor => 'በTor በኩል';

  @override
  String get whyKryfoByDefaultEveryMessage => 'በነባሪ እያንዳንዱ መልእክት በTor፣ በአስተላላፊዎች ሰንሰለት በኩል ይጓዛል። ማንም፣ እኛም ሆንን አውታረ መረብዎ፣ ከማን ጋር እንደሚያወሩ ወይም የት እንዳሉ ማየት አይችልም።';

  @override
  String get whyKryfoEndToEndEncrypted => 'ከጫፍ እስከ ጫፍ የተመሰጠረ';

  @override
  String get whyKryfoMessagesAreSealedWith => 'መልእክቶች እርስዎ እና የሚያወሩት ሰው ብቻ በያዟቸው ቁልፎች ይታሸጋሉ። ልናነባቸው አንችልም።';

  @override
  String get whyKryfoNoServersHoldingYour => 'ሕይወትዎን የሚይዙ አገልጋዮች የሉም';

  @override
  String get whyKryfoNoAccountNoPhone => 'መለያ የለም፣ ስልክ ቁጥር የለም፣ ውይይቶችዎን የሚያከማች ማዕከላዊ አገልጋይ የለም። በዚህ ስልክ ላይ ተመስጥረው ይኖራሉ።';

  @override
  String get whyKryfoNoAccountNoPhoneDesk => 'መለያ የለም፣ ስልክ ቁጥር የለም፣ ውይይቶችዎን የሚያከማች ማዕከላዊ አገልጋይ የለም። በዚህ ኮምፒውተር ላይ ተመስጥረው ይኖራሉ።';

  @override
  String get whyKryfoNothingLeaks => 'ምንም አያፈስም';

  @override
  String get whyKryfoNoReceiptsTyping => 'የንባብ ደረሰኝ የለም፣ የእውቂያ ዝርዝር አይሰቀልም። መጻፍዎ የሚታየው ለሚጽፉለት ሰው ብቻ ነው፣ በቀጥታ በTor፣ በአገልጋይ በጭራሽ። አብዛኞቹ መተግበሪያዎች ሜታዳታ ያፈሳሉ። Kryfo እንዳያፈስ ተደርጎ ተሠርቷል።';

  @override
  String get whyKryfoVerifyItIsReally => 'በእርግጥ እነሱ መሆናቸውን ያረጋግጡ';

  @override
  String get whyKryfoCompareASafetyNumber => 'ማንም እውቂያዎን እንደማያስመስል ለማወቅ የደህንነት ቁጥርን በአካል ወይም በሚያምኑት መንገድ ያነጻጽሩ።';

  @override
  String get whyKryfoTheHonestPart => 'ሐቀኛው ክፍል';

  @override
  String get whyKryfoKryfoIsPreAlpha => 'Kryfo በአልፋ ደረጃ ላይ ነው፣ ኦዲትም አልተደረገም። ምስጠራው እውነተኛ ነው ግን ገና ማንም የውጭ ባለሙያ አላረጋገጠውም፣ ስለዚህ ደህንነትዎ በእሱ ላይ በሚመሠረትበት ቦታ ገና አይታመኑበት።';

  @override
  String get cleanerLocation => 'አካባቢ';

  @override
  String get cleanerAlreadyBlankedByAndroid => 'በAndroid አስቀድሞ ባዶ ተደርጓል';

  @override
  String get cleanerPhoneModel => 'የስልክ ሞዴል';

  @override
  String get cleanerTimeTaken => 'የተነሳበት ጊዜ';

  @override
  String get cleanerSerialNumber => 'መለያ ቁጥር';

  @override
  String get cleanerOwnerName => 'የባለቤቱ ስም';

  @override
  String get cleanerHiddenThumbnail => 'የተደበቀ ትንሽ ምስል';

  @override
  String get cleanerContentCredentials => 'የይዘት ማረጋገጫዎች';

  @override
  String get cleanerHdrLayer => 'የHDR ንብርብር';

  @override
  String get cleanerDataAfterThePicture => 'ከምስሉ በኋላ ያለ ውሂብ';

  @override
  String cleaner1OtherField(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ሌሎች መስኮች',
      one: '$countString ሌላ መስክ',
    );
    return '$_temp0';
  }

  @override
  String get lockWordsFourRandomWordsBeat => 'አራት የዘፈቀደ ቃላት ከአንድ ብልህ ቃል ይበልጣሉ።';

  @override
  String lockWordsTooShortAtLeast(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'በጣም አጭር። ቢያንስ $countString ቁምፊዎች።',
      one: 'በጣም አጭር። ቢያንስ $countString ቁምፊ።',
    );
    return '$_temp0';
  }

  @override
  String get lockWordsWeakWhoeverGetsThe => 'ደካማ። ፋይሉን ያገኘ ማንኛውም ሰው የፈለገውን ያህል በፍጥነት መገመት ይችላል።';

  @override
  String get lockWordsFairLongerIsStronger => 'መካከለኛ። ረዘም ያለ ጠንካራ ነው።';

  @override
  String get lockWordsStrongFourRandomWords => 'ጠንካራ። አራት የዘፈቀደ ቃላት ከአንድ ብልህ ቃል ይበልጣሉ።';

  @override
  String photoStoryKm(Object m) {
    return '$m ኪ.ሜ';
  }

  @override
  String photoStory1Metre(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ሜትር',
      one: '$countString ሜትር',
    );
    return '$_temp0';
  }

  @override
  String get photoStoryFarFromAnyTown => 'ከማንኛውም ከተማ የራቀ';

  @override
  String photoStoryNear(Object where) {
    return 'በ$where አቅራቢያ';
  }

  @override
  String photoStoryAboutKmFrom(Object near, Object where) {
    return 'ከ$where ወደ $near ኪ.ሜ ገደማ';
  }

  @override
  String photoStoryS(Object s) {
    return '$s ሰከንድ';
  }

  @override
  String photoStory1S(Object s) {
    return '1/$s ሰከንድ';
  }

  @override
  String get photoStoryNotAKindKryfo => 'Kryfo ሊያነበው የማይችል ዓይነት።';

  @override
  String get photoStorySoItWillNot => 'ስለዚህ አይገምትም።';

  @override
  String get photoStoryThisFileIsDamaged => 'ይህ ፋይል ተበላሽቷል ወይም ተቆርጧል።';

  @override
  String get photoStoryKryfoCouldNotRead => 'Kryfo እስከ መጨረሻው ማንበብ አልቻለም።';

  @override
  String get photoStoryWhereItWasRecorded => 'የተቀረጸበት ቦታ';

  @override
  String get photoStoryWhereItWasTaken => 'የተነሳበት ቦታ';

  @override
  String photoStoryLocation(Object coordsLine) {
    return 'አካባቢ፦ $coordsLine';
  }

  @override
  String photoStoryHeightAboveTheSea(Object fix) {
    return 'ከባሕር ጠለል በላይ ከፍታ፦ $fix ሜ';
  }

  @override
  String get photoStoryLocationHiddenByAndroid => 'አካባቢው በAndroid ተደብቋል';

  @override
  String get photoStoryAndroidBlanksItWhen => 'ፎቶ በዚህ መንገድ ሲመረጥ Android ባዶ ያደርገዋል። ከማዕከለ ስዕላትዎ ወደ Kryfo ማጋራት ብዙውን ጊዜ ያስቀረዋል። በማዕከለ ስዕላትዎ ያለው አሁንም ሊይዘው ይችላል።';

  @override
  String get photoStoryLocationBlankedByAndroid => 'አካባቢ፦ Kryfo ከማየቱ በፊት በAndroid ባዶ ተደርጓል';

  @override
  String photoStoryF(Object r) {
    return 'f/$r';
  }

  @override
  String get photoStoryWhatTookIt => 'ምን አነሳው';

  @override
  String photoStoryPhoneOrCamera(Object phone) {
    return 'ስልክ ወይም ካሜራ፦ $phone';
  }

  @override
  String get photoStoryWhenItWasRecorded => 'የተቀረጸበት ጊዜ';

  @override
  String get photoStoryToTheSecondWith => 'እስከ ሰከንድ፣ ከሰዓት ዞኑ ጋር';

  @override
  String get photoStoryToTheSecond => 'እስከ ሰከንድ';

  @override
  String photoStoryTime(Object dateFormat) {
    return 'ሰዓት፦ $dateFormat';
  }

  @override
  String get photoStoryLens => 'ሌንስ';

  @override
  String photoStoryLens2(Object lens) {
    return 'ሌንስ፦ $lens';
  }

  @override
  String get photoStorySoftware => 'ሶፍትዌር';

  @override
  String photoStorySoftware2(Object software) {
    return 'ሶፍትዌር፦ $software';
  }

  @override
  String get photoStorySerialNumber => 'መለያ ቁጥር';

  @override
  String photoStorySerialNumber2(Object serial) {
    return 'መለያ ቁጥር፦ $serial';
  }

  @override
  String get photoStoryOwnerName => 'የባለቤቱ ስም';

  @override
  String photoStoryOwner(Object r) {
    return 'ባለቤት፦ $r';
  }

  @override
  String get photoStoryHiddenThumbnail => 'የተደበቀ ትንሽ ምስል';

  @override
  String get photoStoryASmallCopyOf => 'በፋይሉ ውስጥ ያለ የምስሉ ትንሽ ቅጂ። መከርከም ያስወገደውን ሊያሳይ ይችላል';

  @override
  String get photoStoryMakerNotes => 'የአምራች ማስታወሻዎች';

  @override
  String get photoStoryMakerNotesABlock => 'የአምራች ማስታወሻዎች፦ አምራቹ ብቻ ሊያነበው የሚችል ክፍል';

  @override
  String get photoStoryEditingHistory => 'የአርትዖት ታሪክ';

  @override
  String get photoStoryXmpEditingHistoryAnd => 'XMP፦ የአርትዖት ታሪክ እና መለያዎች';

  @override
  String get photoStoryCaptions => 'መግለጫዎች';

  @override
  String get photoStoryIptcCaptionsAndCredits => 'IPTC፦ መግለጫዎች እና ምስጋናዎች';

  @override
  String get photoStoryComment => 'አስተያየት';

  @override
  String get photoStoryAWrittenComment => 'የተጻፈ አስተያየት';

  @override
  String get photoStoryContentCredentials => 'የይዘት ማረጋገጫዎች';

  @override
  String get photoStorySecondPicture => 'ሁለተኛ ምስል';

  @override
  String get photoStoryASecondPictureInside => 'በፋይሉ ውስጥ ሁለተኛ ምስል';

  @override
  String get photoStoryMotionVideo => 'የእንቅስቃሴ ቪዲዮ';

  @override
  String get photoStoryAShortVideoInside => 'በፋይሉ ውስጥ አጭር ቪዲዮ';

  @override
  String get photoStorySaveTime => 'የተቀመጠበት ጊዜ';

  @override
  String get photoStoryTheTimeItWas => 'ለመጨረሻ ጊዜ የተቀመጠበት ጊዜ';

  @override
  String get photoStoryTimeStamps => 'የጊዜ ማህተሞች';

  @override
  String get photoStoryCreationTimeStamps => 'የፍጥረት ጊዜ ማህተሞች';

  @override
  String get photoStoryDataAfterThePicture => 'ከምስሉ በኋላ ያለ ውሂብ';

  @override
  String photoStoryDataAfterTheEnd(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ከምስሉ መጨረሻ በኋላ ያለ ውሂብ፦ $countString ባይቶች',
      one: 'ከምስሉ መጨረሻ በኋላ ያለ ውሂብ፦ $countString ባይት',
    );
    return '$_temp0';
  }

  @override
  String photoStoryTextField(Object k) {
    return 'የጽሑፍ መስክ፦ $k';
  }

  @override
  String photoStoryVideoTag(Object k) {
    return 'የቪዲዮ መለያ፦ $k';
  }

  @override
  String photoStoryAlso(Object k) {
    return 'እንዲሁም፦ $k';
  }

  @override
  String photoStoryCameraSettingsFlashFocus(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString የካሜራ ቅንብሮች (ብልጭታ፣ ትኩረት፣ ተጋላጭነት)',
      one: '$countString የካሜራ ቅንብር (ብልጭታ፣ ትኩረት፣ ተጋላጭነት)',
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
      other: '$countString ተጨማሪ መስኮች',
      one: '$countString ተጨማሪ መስክ',
    );
    return '$_temp0';
  }

  @override
  String get photoStoryCameraSettings => 'የካሜራ ቅንብሮች';

  @override
  String photoStoryAccurateToAbout(Object metres) {
    return 'እስከ $metres ገደማ ትክክለኛ።';
  }

  @override
  String get photoStoryEnoughToFindThe => 'በሩን ለማግኘት በቂ ነው።';

  @override
  String get photoStoryEnoughToFindTheStreet => 'መንገዱን ለማግኘት በቂ ነው።';

  @override
  String get photoStoryEnoughToFindTheArea => 'አካባቢውን ለማግኘት በቂ ነው።';

  @override
  String get photoStoryItKnowsWhereYou => 'የት እንደነበሩ ያውቃል።';

  @override
  String get photoStoryDownToTheBuilding => 'እስከ ሕንጻው ድረስ።';

  @override
  String get photoStoryAndroidHidTheLocation => 'Android አካባቢውን ደብቋል።';

  @override
  String get photoStoryTheOriginalMayStill => 'ዋናው አሁንም ሊይዘው ይችላል።';

  @override
  String get photoStoryNoLocationInThis => 'በዚህ ውስጥ አካባቢ የለም።';

  @override
  String get photoStoryItStillSaysPlenty => 'አሁንም ብዙ ይናገራል።';

  @override
  String get photoStoryThisOneKnowsNothing => 'ይህ ምንም አያውቅም።';

  @override
  String get photoStoryNothingToRemove => 'የሚወገድ ምንም የለም።';

  @override
  String get qrPayloadOpensALink => 'ሊንክ ይከፍታል';

  @override
  String qrPayloadOpens(Object host) {
    return '$hostን ይከፍታል';
  }

  @override
  String get qrPayloadShowsANote => 'ማስታወሻ ያሳያል';

  @override
  String get qrPayloadScanToJoin => 'ለመቀላቀል ይቃኙ';

  @override
  String qrPayloadScanToJoin2(Object oneLine) {
    return 'ለመቀላቀል ይቃኙ · $oneLine';
  }

  @override
  String get qrPayloadANetworkNameIs => 'የአውታረ መረብ ስም ቢበዛ 32 ቁምፊዎች ነው።';

  @override
  String get qrPayloadAWiFiPassword => 'የWi-Fi የይለፍ ቃል ቢያንስ 8 ቁምፊዎች አሉት።';

  @override
  String get qrPayloadSavesAContact => 'እውቂያ ያስቀምጣል';

  @override
  String get qrPayloadWritesAnEmail => 'ኢሜይል ይጽፋል';

  @override
  String get qrPayloadThatDoesNotLook => 'ያ የኢሜይል አድራሻ አይመስልም።';

  @override
  String get qrPayloadCallsANumber => 'ቁጥር ይደውላል';

  @override
  String get qrPayloadWritesAText => 'SMS ይጽፋል';

  @override
  String get qrPayloadOpensAMap => 'ካርታ ይከፍታል';

  @override
  String get qrPayloadLatitudeRunsFrom90 => 'ኬክሮስ ከ-90 እስከ 90፣ ኬንትሮስ ከ-180 እስከ 180 ነው።';

  @override
  String get qrPayloadPayThisAddress => 'ለዚህ አድራሻ ይክፈሉ';

  @override
  String get qrPayloadABitcoinAddressIs => 'የbitcoin አድራሻ ፊደላትና አሃዞች ብቻ ነው።';

  @override
  String get qrPayloadTheAmountIsIn => 'መጠኑ በBTC ነው፣ እስከ 8 የአስርዮሽ ቦታዎች።';

  @override
  String vouchTextAnd(Object names, Object names2) {
    return '$names እና $names2';
  }

  @override
  String vouchTextAndOtherYouKnow(Object names, Object names2, int rest) {
    final intl.NumberFormat restNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String restString = restNumberFormat.format(rest);

    String _temp0 = intl.Intl.pluralLogic(
      rest,
      locale: localeName,
      other: '$restString ሌሎች',
      one: '$restString ሌላ',
    );
    return '$names፣ $names2 እና የሚያውቋቸው $_temp0';
  }

  @override
  String vouchTextVouchedBy(Object vouchNames) {
    return '$vouchNames መስክረዋል';
  }

  @override
  String vouchTextIntroducedBy(Object vouchNames) {
    return 'በ$vouchNames የተዋወቀ';
  }

  @override
  String vouchTextThisSharesSAddress(Object a, Object b) {
    return 'ይህ የ$aን አድራሻ ለ$b ያጋራል';
  }

  @override
  String get bootFailedKryfoCouldNotStart => 'Kryfo መጀመር አልቻለም';

  @override
  String get bootFailedThisIsAFault => 'ይህ የዚህ መሣሪያ ችግር ነው፣ የአውታረ መረቡ አይደለም። Tor አልተሳተፈም።';

  @override
  String get bootFailedKeysDidNotAnswer => 'የስልክዎ የቁልፍ ማከማቻ ምላሽ መስጠት አቆመ። Kryfoን ዘግቶ እንደገና መክፈት ብዙውን ጊዜ ያስተካክለዋል።';

  @override
  String get bootFailedKeysDidNotAnswerDesk => 'የዚህ ኮምፒውተር የቁልፍ ማከማቻ ምላሽ መስጠት አቆመ። Kryfoን ዘግቶ እንደገና መክፈት ብዙውን ጊዜ ያስተካክለዋል።';

  @override
  String get bootFailedCloseAndReopen => 'Kryfoን ዘግተው እንደገና ይክፈቱ';

  @override
  String get bootFailedStillStuck => 'እንደገና መሞከር ካልረዳ';

  @override
  String get bootFailedRestoreBackup => 'ምትኬ ይመልሱ';

  @override
  String get bootFailedStartFresh => 'እንደ አዲስ ይጀምሩ';

  @override
  String get bootFailedStartFreshTitle => 'እንደ አዲስ ይጀምሩ?';

  @override
  String get bootFailedStartFreshLine => 'ይህ Kryfo በዚህ ስልክ ላይ የያዘውን ሁሉ ይሰርዛል፦ ውይይቶች፣ እውቂያዎች፣ ሚዲያ፣ የተደበቁ ውይይቶች እና ሦስቱ ቃላትዎ። ሌላ ቦታ የተቀመጠ የምትኬ ፋይል አይነካም።';

  @override
  String get bootFailedStartFreshLineDesk => 'ይህ Kryfo በዚህ ኮምፒውተር ላይ የያዘውን ሁሉ ይሰርዛል፦ ውይይቶች፣ እውቂያዎች፣ ሚዲያ፣ የተደበቁ ውይይቶች እና ሦስቱ ቃላትዎ። ሌላ ቦታ የተቀመጠ የምትኬ ፋይል አይነካም።';

  @override
  String get bootFailedStartFreshNext => 'ቀጥል';

  @override
  String get bootFailedStartFreshSure => 'በዚህ ስልክ ላይ ያለውን ሁሉ ይሰርዙ?';

  @override
  String get bootFailedStartFreshSureDesk => 'በዚህ ኮምፒውተር ላይ ያለውን ሁሉ ይሰርዙ?';

  @override
  String get bootFailedStartFreshSureLine => 'ይህ ሊቀለበስ አይችልም። Kryfo ተዘግቶ እንደ አዲስ ጭነት ይከፈታል።';

  @override
  String get bootFailedStartFreshYes => 'ሰርዘው እንደ አዲስ ይጀምሩ';

  @override
  String get kryfoLinkTextThatLinkIsNot => 'ያ ሊንክ Kryfo ሊያነበው የሚችል አይደለም';

  @override
  String kryfoLinkTextAdd(Object who) {
    return '$whoን ያክሉ?';
  }

  @override
  String kryfoLinkTextThisIsAnInvite(Object who) {
    return 'ይህ ከ$who ጋር ለመነጋገር ግብዣ ነው። ሊንኩ ከየት እንደመጣ ካወቁ ብቻ ያክሏቸው።';
  }

  @override
  String get kryfoLinkTextAddThem => 'ያክሏቸው';

  @override
  String get kryfoLinkTextNotNow => 'አሁን አይደለም';

  @override
  String kryfoLinkTextYouAlreadyHave(Object who) {
    return '$who አስቀድመው አለዎት';
  }

  @override
  String kryfoLinkTextSomeoneElse(Object who) {
    return 'በውይይቶችዎ ውስጥ አንድን ሰው $who ብለው ይጠሩታል። ይህ ሊንክ ከሌላ ሰው ነው። ከየት እንደመጣ ካወቁ ብቻ ያክሏቸው።';
  }

  @override
  String kryfoLinkTextJoin(Object roomName) {
    return '$roomNameን ይቀላቀሉ';
  }

  @override
  String get kryfoLinkTextKryfoLink => 'የKryfo ሊንክ';

  @override
  String kryfoLinkTextAdd2(Object who) {
    return '$whoን ያክሉ';
  }

  @override
  String get kryfoLinkTextBurnerRoom => 'ጊዜያዊ ክፍል';

  @override
  String get kryfoLinkTextThisRoomHasClosed => 'ይህ ክፍል ተዘግቷል';

  @override
  String kryfoLinkTextClosesIn(Object time) {
    return 'በ$time ውስጥ ይዘጋል';
  }

  @override
  String kryfoLinkTextClosesInUpTo(int cap, Object time) {
    final intl.NumberFormat capNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String capString = capNumberFormat.format(cap);

    String _temp0 = intl.Intl.pluralLogic(
      cap,
      locale: localeName,
      other: 'በ$time ውስጥ ይዘጋል · እስከ $capString',
    );
    return '$_temp0';
  }

  @override
  String get kryfoLinkTextJoin2 => 'ተቀላቀል';

  @override
  String get kryfoLinkTextYouJoinUnderA => 'ለዚህ ክፍል በተሠራ ቁልፍ ይቀላቀላሉ። በውስጡ ማንም ሦስቱን ቃላትዎን አያይም።';

  @override
  String get linkStubFetchedOverTorBy => 'በTor የመጣ · በመሣሪያዎ';

  @override
  String get linkStubFetchedOverTorByTheirDevice => 'በTor የመጣ · በመሣሪያቸው';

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
  String get mediaBubblesFile => 'ፋይል';

  @override
  String get mediaBubblesAudioUnavailable => 'ድምፁ አይገኝም';

  @override
  String get mediaBubblesHidden => 'የተደበቀ';

  @override
  String get mediaBubblesPlaying => 'በመጫወት ላይ';

  @override
  String get mediaBubblesSendPhoto => 'ፎቶ ላክ';

  @override
  String get mediaBubblesAddACaption => 'መግለጫ ያክሉ…';

  @override
  String get motionStandby => 'በተጠባባቂ';

  @override
  String get motionConnecting => 'በመገናኘት ላይ';

  @override
  String get motionBuilding => 'በመገንባት ላይ';

  @override
  String get motionPublishing => 'በማሳተም ላይ';

  @override
  String get motionReady => 'ዝግጁ';

  @override
  String get motionPreparingToConnect => 'ለመገናኘት በመዘጋጀት ላይ';

  @override
  String get motionFindingAPrivatePath => 'የግል መንገድ በመፈለግ ላይ';

  @override
  String get motionCarvingThePath => 'መንገዱን በመቅረጽ ላይ';

  @override
  String get motionAnnouncingYourArrival => 'መድረስዎን በማሳወቅ ላይ';

  @override
  String get motionYouReAnonymous => 'ማንነትዎ አይታወቅም';

  @override
  String get motionReadyToChat => 'ለውይይት ዝግጁ';

  @override
  String get motionTorIsStartingIn => 'Tor በዳራ እየጀመረ ነው። ግንኙነቱ ሲፈጠር ይህ ግራፍ ይበራል።';

  @override
  String get motionMakingAFreshRoute => 'ማንነታቸው በማይታወቅ አስተላላፊዎች በኩል አዲስ መንገድ በመሥራት ላይ።';

  @override
  String get motionBouncingThroughRelaysSo => 'ማንም ይህን ወደ እርስዎ መልሶ እንዳይከታተል በአስተላላፊዎች በኩል በመዘዋወር ላይ።';

  @override
  String get motionTellingTheNetworkYou => 'የት እንዳሉ ሳይገለጥ በመስመር ላይ መሆንዎን ለአውታረ መረቡ በማሳወቅ ላይ።';

  @override
  String get motionYourIpIsHidden => 'የIP አድራሻዎ ተደብቋል። ሊደርሱዎት የሚችሉት የእርስዎ Kryfo ያላቸው ብቻ ናቸው።';

  @override
  String get motionAddressFinishing => 'መልእክቶች አስቀድመው በTor ይወጣሉ። የግል አድራሻዎ በዳራ እየተጠናቀቀ ነው።';

  @override
  String get motionBuilding2 => 'በመገንባት ላይ';

  @override
  String get motionOpen => 'ክፍት';

  @override
  String get motionLive => 'ቀጥታ';

  @override
  String motionCircuit(Object circuit) {
    return 'ሰርኪት · *$circuit*';
  }

  @override
  String get motionDelivered => 'ደርሷል';

  @override
  String get motionSent => 'ተልኳል';

  @override
  String get motion1Hop => '1 እርከን';

  @override
  String get motion3Hops => '3 እርከኖች';

  @override
  String get movedStripThisKryfoHasMoved => 'ይህ Kryfo ወደ ሌላ መሣሪያ ተዛውሯል። ከዚህ የተላከ ምንም ነገር ለማንም አይደርስም።';

  @override
  String get navBarChats => 'ውይይቶች';

  @override
  String get navBarTools => 'መሣሪያዎች';

  @override
  String get navBarSupport => 'ይደግፉ';

  @override
  String get navBarMe => 'እኔ';

  @override
  String get pairCodePanelPuttingYourInviteIn => 'ግብዣዎን በቦታው በማስቀመጥ ላይ';

  @override
  String get pairCodePanelYourInviteIsNot => 'ግብዣዎ ገና ዝግጁ አይደለም';

  @override
  String get pairCodePanelWorking => 'በመሥራት ላይ';

  @override
  String get pairCodePanelBurned => 'የዚያ ኮድ ጊዜ አልፏል። ሲዘጋጁ አዲስ ይፍጠሩ።';

  @override
  String get pairCodePanelCodeCopied => 'ኮዱ ተቀድቷል';

  @override
  String pairCodePanelBurnsIn(Object mm, Object ss) {
    return 'በ$mm:$ss ውስጥ ይጠፋል';
  }

  @override
  String get pairCodePanelTheyTapAddChoose => 'አክል የሚለውን መታ አድርገው፣ ኮድ መርጠው፣ እነዚህን ይተይባሉ።';

  @override
  String pinsPinnedMessages(Object count) {
    return 'የተሰኩ መልእክቶች · $count';
  }

  @override
  String get pinsPinnedMessages2 => 'የተሰኩ መልእክቶች';

  @override
  String get pinsPhoto => 'ፎቶ';

  @override
  String get pinsVoiceMessage => 'የድምፅ መልእክት';

  @override
  String get pinsMessage => 'መልእክት';

  @override
  String pinsToday(Object hm) {
    return 'ዛሬ · $hm';
  }

  @override
  String get pinsPinned => 'ተሰክቷል';

  @override
  String pinsOf(Object pinsLength, Object kMaxPins) {
    return '$pinsLength ከ$kMaxPins';
  }

  @override
  String get pinsNothingPinnedHereYet => 'እዚህ ገና ምንም አልተሰካም። መልእክት ተጭነው ይያዙና ሰካ የሚለውን ይምረጡ፣ በውይይቱ ላለ ሁሉ እዚህ ይጠብቃል።';

  @override
  String get pinsJump => 'ሂድ';

  @override
  String get pinsUnpin => 'ንቀል';

  @override
  String previewStripFetchedOverTor(Object domainOf) {
    return '$domainOf · በTor የመጣ';
  }

  @override
  String get previewStripDropThePreview => 'ቅድመ እይታውን ተው';

  @override
  String get previewStripAddPreview => 'ቅድመ እይታ አክል';

  @override
  String get previewStripFetchingOverTor => 'በTor በማምጣት ላይ…';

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
  String get torBootSplashNoShortcutsNoTraces => 'አቋራጭ የለም፣ ዱካ የለም';

  @override
  String get torBootSplashTheNetworkThatKeeps => 'እርስዎን ግላዊ የሚያደርገው አውታረ መረብ እየተዘጋጀ ነው';

  @override
  String get torBootSplashMadeOnThisPhone => 'በዚህ ስልክ የተሠራ። ምንም ወደየትም አይላክም።';

  @override
  String get torBootSplashMadeOnThisPhoneDesk => 'በዚህ ኮምፒውተር የተሠራ። ምንም ወደየትም አይላክም።';

  @override
  String get torBootSplashFirstLaunchTakesA => 'የመጀመሪያው ጅምር ትንሽ ጊዜ ይወስዳል · በጅምር ብቻ';

  @override
  String get torBootSplashTakingLonger => 'ከተለመደው በላይ እየወሰደ ነው';

  @override
  String get torBootSplashHopEntry => 'መግቢያ';

  @override
  String get torBootSplashHopMiddle => 'መካከል';

  @override
  String get torBootSplashHopExit => 'መውጫ';

  @override
  String get videoBubbleNothingHereOpensThat => 'እዚህ ያንን የሚከፍት የለም · በምትኩ በማጋራት ላይ';

  @override
  String videoBubbleMb(Object b) {
    return '$b MB';
  }

  @override
  String videoBubbleKb(Object b) {
    return '$b KB';
  }

  @override
  String get videoBubbleVideo => 'ቪዲዮ';

  @override
  String get notificationsChannelName => 'መልእክቶች';

  @override
  String get cameraClose => 'ዝጋ';

  @override
  String get cameraFlash => 'ብልጭታ';

  @override
  String get cameraPhoto => 'ፎቶ';

  @override
  String get cameraVideo => 'ቪዲዮ';

  @override
  String get cameraRetake => 'እንደገና አንሳ';

  @override
  String get seenIntroductions => 'ማስተዋወቂያዎች';

  @override
  String get donateAddress => 'አድራሻ';

  @override
  String get donateCopy => 'ቅዳ';

  @override
  String get donateDone => 'ተጠናቋል';

  @override
  String get donateTierSupporter => 'ደጋፊ';

  @override
  String get donateTierPatron => 'ባለውለታ';

  @override
  String get donateTierGuardian => 'ጠባቂ';

  @override
  String get chatBlock => 'አግድ';

  @override
  String get chatDecline => 'አትቀበል';

  @override
  String get chatAccept => 'ተቀበል';

  @override
  String get bridgesConnecting => 'በመገናኘት ላይ';

  @override
  String get restoreMade => 'የተሠራው';

  @override
  String get restoreContacts => 'እውቂያዎች';

  @override
  String get restoreMessages => 'መልእክቶች';

  @override
  String get restoreAttachments => 'አባሪዎች';

  @override
  String get restoreHiddenChats => 'የተደበቁ ውይይቶች';

  @override
  String get restoreHiddenFollow => 'የተደበቁ ውይይቶችዎ፣ በመጨረሻ በሚመርጡት አዲስ የተደበቁ ውይይቶች PIN ስር።';

  @override
  String get restoreChooseHiddenPin => 'ይህ ምትኬ የተደበቁ ውይይቶችን ይዟል። ለእነሱ የተደበቁ ውይይቶች PIN ይምረጡ።';

  @override
  String get restoreHiddenLockFirst => 'የተደበቁ ውይይቶች የመተግበሪያ መቆለፊያ ያስፈልጋቸዋል፣ ስለዚህ Kryfo መጀመሪያ የራሱን PIN ያገኛል።';

  @override
  String get profileIdentity => 'ማንነት';

  @override
  String get avatarPickerShape => 'ቅርጽ';

  @override
  String get avatarPickerColour => 'ቀለም';

  @override
  String get avatarPickerTurn => 'አዙር';

  @override
  String avatarPickerOption(String what, int n, int count) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String nString = nNumberFormat.format(n);
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$what፣ $nString ከ$countString';
  }

  @override
  String get avatarPickerYourInitial => 'የመነሻ ፊደልዎ';

  @override
  String get transportStatus => 'ሁኔታ';

  @override
  String get transportBootstrap => 'ጅምር';

  @override
  String get transportNetwork => 'አውታረ መረብ';

  @override
  String get transportConnectivity => 'ግንኙነት';

  @override
  String get transportRelays => 'አስተላላፊዎች';

  @override
  String get transportTraffic => 'ትራፊክ';

  @override
  String get transportContacts => 'እውቂያዎች';

  @override
  String get transportKnown => 'የሚታወቁ';

  @override
  String get transportListening => 'በማዳመጥ ላይ';

  @override
  String get transportMemory => 'ማህደረ ትውስታ';

  @override
  String get settingsConnected => 'ተገናኝቷል';

  @override
  String get settingsOn => 'በርቷል';

  @override
  String get settingsOff => 'ጠፍቷል';

  @override
  String get settingsPaused => 'ቆሟል';

  @override
  String get settingsCoverFast => 'በፈጣን ሁነታ ቆሟል';

  @override
  String get settingsCoverAlwaysOn => 'ሁልጊዜ በርቷል ያስፈልጋል';

  @override
  String get settingsCoverSaver => 'ውሂብ ቆጣቢ ሲበራ ቆሟል';

  @override
  String get settingsCoverPush => 'ከፑሽ በኋላ ለጊዜው ቆሟል';

  @override
  String get settingsCoverOffline => 'ከመስመር ውጭ ስለሆነ ቆሟል';

  @override
  String get settingsCoverStarting => 'በመጀመር ላይ…';

  @override
  String get settingsCoverStartingLine => 'አገልጋዮቻችን እስኪዘጋጁ በመጠበቅ ላይ';

  @override
  String get coverInfoLabel => 'ስለ ቀላል የሽፋን ትራፊክ';

  @override
  String get coverInfoBody => 'Kryfo በጥቅም ላይ እያለ ትናንሽ ባዶ መልዕክቶችን ወደ ራስዎ የመልዕክት ሳጥን ይልካል፣ ስለዚህ እውነተኛ መልዕክቶችዎን መለየት ይከብዳል።';

  @override
  String get coverInfoRunsWhen => 'የሚሠራው፦';

  @override
  String get coverInfoPrivate => 'ግላዊ ሁነታ ሲበራ';

  @override
  String get coverInfoSaverOff => 'ውሂብ ቆጣቢ ሲጠፋ';

  @override
  String get coverInfoOpen => 'Kryfo ሲከፈት (ወይም በPC ላይ በትሬይ ውስጥ)';

  @override
  String get coverInfoGotIt => 'ገብቶኛል';

  @override
  String get coverInfoMet => 'አዎ';

  @override
  String get coverInfoNotMet => 'አሁን አይደለም';

  @override
  String get settingsNotifications => 'ማሳወቂያዎች';

  @override
  String get settingsPrivacy => 'ግላዊነት';

  @override
  String get settingsSecurity => 'ደህንነት';

  @override
  String get settingsBackup => 'ምትኬ';

  @override
  String get settingsProtectBackup => 'ምትኬ';

  @override
  String get settingsBackupNotYet => 'ገና ነው';

  @override
  String get settingsBackupToday => 'ዛሬ';

  @override
  String get settingsBackupYesterday => 'ትናንት';

  @override
  String settingsBackupDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ከ$count ቀናት በፊት',
      one: 'ከ$count ቀን በፊት',
    );
    return '$_temp0';
  }

  @override
  String get settingsVoice => 'ድምፅ';

  @override
  String get settingsAbout => 'ስለ Kryfo';

  @override
  String get wallpaperGradients => 'ቅልመቶች';

  @override
  String get wallpaperPatterns => 'ንድፎች';

  @override
  String get wallpaperMoods => 'ስሜቶች';

  @override
  String get confirmSheetKeep => 'አቆይ';

  @override
  String get confirmSheetSave => 'አስቀምጥ';

  @override
  String get confirmSheetCancel => 'ይቅር';

  @override
  String get bridgesFoundAVolunteer => 'በጎ ፈቃደኛ ተገኝቷል፣ በመገናኘት ላይ';

  @override
  String get bridgesScanABridgeCode => 'የድልድይ ኮድ ይቃኙ';

  @override
  String get settingsBridgesForNetworksThat => 'ድልድዮች፣ Torን ለሚያግዱ አውታረ መረቦች';

  @override
  String get bridgesCouldNotReachTheTor => 'Tor Projectን መድረስ አልተቻለም';

  @override
  String get torBootSplashConnect => 'ይገናኙ';

  @override
  String get bridgesOffline => 'ከመስመር ውጪ';

  @override
  String get bridgesNothingGotThrough => 'ምንም ማለፍ አልቻለም';

  @override
  String get bridgesPasteABridge => 'ድልድይ ይለጥፉ';

  @override
  String get bridgesKryfoCanAskThe => 'Kryfo ይህን ለማለፍ Tor Projectን ድልድይ ሊጠይቅ ይችላል።';

  @override
  String get bridgesNotNeededRightNow => 'አሁን አያስፈልግም';

  @override
  String get bridgesBuiltInBridges => 'አብሮ የተሠሩ ድልድዮች';

  @override
  String get bridgesKryfoCanGetAround => 'Kryfo አሁን የTor እገዳዎችን ማለፍ ይችላል';

  @override
  String get bridgesThatSNotABridge => 'ያ የድልድይ መስመር አይደለም';

  @override
  String get transportBridgeError => 'የመጨረሻ ስህተት';

  @override
  String get bridgesDirect => 'ቀጥታ';

  @override
  String get bridgesAskingTheTorProject => 'እዚህ የሚሠራውን Tor Projectን በመጠየቅ ላይ…';

  @override
  String get bridgesNoneOfTheseAre => 'ከእነዚህ ውስጥ Kryfo የሚረዳው የድልድይ መስመር የለም።';

  @override
  String get bridgesAutomatic => 'ራስ-ሰር';

  @override
  String get bridgesStraightToTor => 'በቀጥታ ወደ Tor፣ ድልድይ አያስፈልግም';

  @override
  String get bridgesKryfoConnectsAsSoon => 'ወደ መስመር እንደተመለሱ Kryfo ይገናኛል።';

  @override
  String get bridgesMore => 'ተጨማሪ';

  @override
  String bridgesTryingAnotherWayOf(String attempt, String attempts) {
    return 'ሌላ መንገድ በመሞከር ላይ… ($attempt ከ$attempts)';
  }

  @override
  String get bridgesLookingForAVolunteer => 'በጎ ፈቃደኛ በመፈለግ ላይ';

  @override
  String get bridgesFastestWhereTorIsnt => 'Tor ባልታገደበት ቦታ ፈጣኑ። Kryfo ከTor ውጪ በጭራሽ አይገናኝም።';

  @override
  String get transportBridgePhase => 'ደረጃ';

  @override
  String get bridgesAsleepBetweenCheckIns => 'በፍተሻዎች መካከል ተኝቷል';

  @override
  String get bridgesThroughABridge => 'በድልድይ በኩል';

  @override
  String get bridgesAskingForAFreshBridge => 'Tor Projectን አዲስ ድልድይ በመጠየቅ ላይ';

  @override
  String get bridgesBuiltIn => 'አብሮ የተሠራ';

  @override
  String get bridgesPasteOrScanALineDesk => 'ከTor Project ወይም ከሚያምኑት ሰው የተገኘ መስመር ይለጥፉ።';

  @override
  String get bridgesDetails => 'ዝርዝሮች';

  @override
  String get transportBridgeMode => 'ድልድዮች';

  @override
  String get bridgesYourBridgeCouldNot => 'ድልድይዎ መጀመር አልቻለም';

  @override
  String get bridgesKryfoStaysOfflineRather => 'Kryfo ያለ እሱ ከመገናኘት ይልቅ ከመስመር ውጪ ይቆያል።';

  @override
  String get bridgesSignInToThisWifi => 'ወደዚህ Wi-Fi ይግቡ';

  @override
  String get bridgesThisNetworkWantsA => 'ይህ አውታረ መረብ መጀመሪያ መግባትን ይፈልጋል። እንደገቡ Kryfo ይገናኛል።';

  @override
  String get bridgesThisNetworkWantsADesk => 'ይህ አውታረ መረብ መጀመሪያ መግባትን ይፈልጋል። ከአሳሽዎ ይግቡ፣ ወይም የኮምፒውተሩን የአውታረ መረብ ግንኙነት ያረጋግጡ። እንደገቡ Kryfo ይገናኛል።';

  @override
  String get bridgesWaitingForWifiSignIn => 'የWi-Fi መግቢያን በመጠበቅ ላይ';

  @override
  String get bridgesOpenWifiSettings => 'የWi-Fi ቅንብሮችን ይክፈቱ';

  @override
  String get bridgesUsingBuiltIn => 'አብሮ የተሠሩ ድልድዮችን በመጠቀም ላይ';

  @override
  String get bridgesUsingSnowflake => 'Snowflakeን በመጠቀም ላይ';

  @override
  String get bridgesUsingTorProject => 'የTor Project ድልድዮችን በመጠቀም ላይ';

  @override
  String get bridgesBridgeRemoved => 'ድልድዩ ተወግዷል';

  @override
  String get bridgesUndo => 'ቀልብስ';

  @override
  String bridgesRemoveBridgeN(String n) {
    return 'ድልድይ $nን አስወግድ';
  }

  @override
  String get bridgesTurnOnAutomatic => 'ራስ-ሰርን አብራ';

  @override
  String get bridgesPasteABridgeLine => 'የድልድይ መስመር ይለጥፉ';

  @override
  String get bridgesInUse => 'በጥቅም ላይ';

  @override
  String get bridgesPasteTheLineThey => 'የድልድይ መስመር ይለጥፉ፣ ወይም ኮዱን ይቃኙ። መስመሮችን ከTor Project ወይም ከሚያውቋቸው ሰዎች ይውሰዱ።';

  @override
  String get bridgesYouReOnAMode => 'ሁነታዎ Torን አይጠቀምም። እነዚህ ምርጫዎች ሲመለሱ ይሠራሉ።';

  @override
  String get bridgesPasteOrScanALine => 'ከTor Project ወይም ከሚያምኑት ሰው የተገኘ መስመር ይለጥፉ ወይም ይቃኙ።';

  @override
  String get bridgesNothingYet => 'ገና ምንም የለም';

  @override
  String get torBootSplashIfTorIsBlocked => 'ባሉበት Tor ከታገደ ወይም ክትትል ካለበት Kryfo በምትኩ በድልድይ በኩል ሊጀምር ይችላል።';

  @override
  String get bridgesScanACode => 'ኮድ ይቃኙ';

  @override
  String get bridgesSwitchToAutomatic => 'ወደ ራስ-ሰር ይቀይሩ';

  @override
  String get bridgesClockWrong => 'የስልኩ ቀን ወይም ሰዓት የተሳሳተ ይመስላል';

  @override
  String get bridgesClockWrongDesk => 'የኮምፒውተሩ ቀን ወይም ሰዓት የተሳሳተ ይመስላል';

  @override
  String get bridgesClockWrongFix => 'በስልኩ ቅንብሮች ውስጥ ያስተካክሉት።';

  @override
  String get bridgesClockWrongFixDesk => 'በኮምፒውተሩ ቅንብሮች ውስጥ ያስተካክሉት።';

  @override
  String get torBootSplashTorIsBlockedHere => 'Tor እዚህ ታግዷል ወይም ክትትል አለበት';

  @override
  String get torBootSplashStartThroughABridge => 'በድልድይ በኩል ይጀምሩ';

  @override
  String get torBootSplashNeverTriesTorPlainly => 'እዚህ Kryfo Torን በቀጥታ በጭራሽ አይሞክርም። የሚሠራ ድልድይ ያገኛል፣ ወይም በሚቀጥለው ደረጃ የራስዎን መምረጥ ይችላሉ።';

  @override
  String get bridgesTryingAnotherWay => 'ሌላ መንገድ በመሞከር ላይ…';

  @override
  String get bridgesFindingAWayIn => 'የመግቢያ መንገድ በመፈለግ ላይ…';

  @override
  String get bridgesGoesThroughAVolunteer => 'በበጎ ፈቃደኛ ኮምፒውተር በኩል ያልፋል። ለማገድ ከባድ፣ ለመጀመር ቀርፋፋ።';

  @override
  String get bridgesTorSeemsBlocked => 'Tor በዚህ አውታረ መረብ ላይ የታገደ ይመስላል';

  @override
  String get bridgesTorIsBlockedOnThis => 'Tor በዚህ አውታረ መረብ ላይ ታግዷል';

  @override
  String bridgesKryfoCouldNotRead(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kryfo ከእነዚህ መስመሮች $countStringን ማንበብ አልቻለም',
      one: 'Kryfo ከእነዚህ መስመሮች $countStringን ማንበብ አልቻለም',
    );
    return '$_temp0';
  }

  @override
  String get bridgesTorNoBridge => 'Tor፣ ያለ ድልድይ';

  @override
  String get bridgesKryfoFindsAWay => 'Kryfo ባሉበት የሚሠራ መንገድ ያገኛል።';

  @override
  String get bridgesTorVpnLine => 'እንደ Orbot ባለ Tor VPN ውስጥ Kryfo በድልድይ ይጀምራል።';

  @override
  String get bridgesThisBridgeIsnTGetting => 'ይህ ድልድይ ማለፍ አልቻለም';

  @override
  String get bridgesBridgesTheTorProject => 'Tor Project ቀደም ሲል የሰጠዎት ድልድዮች።';

  @override
  String get bridgesConnectingDots => 'በመገናኘት ላይ…';

  @override
  String get bridgesNotNow => 'አሁን አይደለም';

  @override
  String get bridgesObfs4BridgesThatCome => 'ከKryfo ጋር የሚመጡ ድልድዮች (obfs4)። ለመሞከር ፈጣን፣ ብዙ ጊዜ የታገዱ።';

  @override
  String get bridgesYourNetworkMayBe => 'አውታረ መረብዎ የተገደበ ሊሆን ይችላል';

  @override
  String get bridgesCheckingForMessages => 'መልእክቶችን በመፈተሽ ላይ…';

  @override
  String get bridgesSavedLines => 'የተቀመጡ መስመሮች';

  @override
  String get bridgesPasteTheLineTheyDesk => 'የድልድይ መስመር ይለጥፉ። መስመሮችን ከTor Project ወይም ከሚያውቋቸው ሰዎች ይውሰዱ።';

  @override
  String get bridgesPastedLower => 'የተለጠፈ';

  @override
  String get bridgesAlmostThere => 'ሊደርስ ነው';

  @override
  String get bridgesUseThisBridge => 'ይህን ድልድይ ይጠቀሙ';

  @override
  String bridgesUseTheseBridges(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'እነዚህን $countString ድልድዮች ይጠቀሙ',
    );
    return '$_temp0';
  }

  @override
  String get transportBridgeMethod => 'ዘዴ';

  @override
  String get bridgesPointAtTheBridge => 'ወደ ድልድዩ QR ኮድ ያቅኑ';

  @override
  String get bridgesConnectingThroughYourBridge => 'በድልድይዎ በኩል በመገናኘት ላይ…';

  @override
  String get bridgesThisLineIsTooLong => 'ይህ መስመር Tor እንዲጠቀምበት በጣም ረጅም ነው።';

  @override
  String get bridgesAutomaticFindsAWay => 'Tor ሲታገድ ራስ-ሰር በራሱ መንገድ ያገኛል። ድልድይ ለማግኘት፣ ከተስማሙ Kryfo Tor Projectን ሊጠይቅ ይችላል።';

  @override
  String get bridgesFromTheTorProjectLower => 'ከTor Project';

  @override
  String get bridgesBridgesGoDeadWithout => 'ድልድዮች ያለ ማስጠንቀቂያ መሥራት ሊያቆሙ ይችላሉ። ራስ-ሰር ሌላ መንገድ ሊያገኝ ይችላል።';

  @override
  String get bridgesWhenTorIsBlockedAutomatic => 'Tor ሲታገድ ራስ-ሰር በአገርዎ የሚሠራውን Tor Projectን ይጠይቃል።';

  @override
  String get bridgesPlainAdvice => 'Kryfo ድልድዮችን በራሱ ይመርጣል። Snowflake እና WebTunnel በአብዛኛው ቦታ ይሠራሉ። አንዱ ካልተገናኘ ሌላ ይሞክሩ፣ ከTor Project የግል ድልድይ ያግኙ፣ ወይም ጓደኛን የድልድይ መስመር ይጠይቁ።';

  @override
  String get bridgesPrivateHint => 'በራሱ መገናኘት አልተቻለም? ከTor Project የግል ድልድይ ያግኙ፣ ከዚያ ከታች ይለጥፉት።';

  @override
  String get bridgesPrivateWebsite => 'ድረ ገጽ';

  @override
  String get bridgesPrivateEmail => 'ኢሜይል';

  @override
  String get bridgesPrivateEmailFrom => 'ከGmail ወይም ከRiseup ይላኩት';

  @override
  String bridgesPrivateCopy(Object what) {
    return '$what ቅዳ';
  }

  @override
  String bridgesPrivateCopied(Object what) {
    return '$what ተቀድቷል';
  }

  @override
  String bridgesPrivateOpen(Object what) {
    return '$what ክፈት';
  }

  @override
  String get bridgesWatchedTitle => 'አውታረ መረቤ ክትትል አለበት';

  @override
  String get bridgesWatchedLine => 'Kryfo ያለ ድልድይ Torን በጭራሽ አይሞክርም።';

  @override
  String get bridgesWatchedFastCost => 'አውታረ መረብዎ Kryfoን እንደሚጠቀሙ ማየት ይችላል።';

  @override
  String get bridgesWatchedDirectCost => 'አውታረ መረብዎ Torን እንደሚጠቀሙ ማየት ይችላል።';

  @override
  String get bridgesWatchedNowAuto => 'አሁን በራስ-ሰር ላይ ነው፣ ስለዚህ Tor ሁልጊዜ በድልድይ ይጀምራል';

  @override
  String get bridgesAskTorProject => 'Tor Projectን ይጠይቁ';

  @override
  String get bridgesTooLongForTor => 'ለTor በጣም ረጅም';

  @override
  String bridgesMethodFrom(String method, String from) {
    return '$method፣ $from';
  }

  @override
  String get bridgesKryfoCanTUseThis => 'Kryfo ይህን መስመር መጠቀም አይችልም';

  @override
  String get bridgesTryAutomatic => 'ራስ-ሰርን ይሞክሩ';

  @override
  String get bridgesNoInternet => 'ኢንተርኔት የለም';

  @override
  String get bridgesConnection => 'ግንኙነት';

  @override
  String get bridgesGetABridge => 'ድልድይ ያግኙ';

  @override
  String get languageTitle => 'ቋንቋ';

  @override
  String get languageMatchPhone => 'እንደ ስልኩ';

  @override
  String get languageMatchPhoneDesk => 'እንደ ሥርዓቱ';

  @override
  String languageMatchPhoneValue(Object language) {
    return 'እንደ ስልኩ ($language)';
  }

  @override
  String languageMatchPhoneValueDesk(Object language) {
    return 'እንደ ሥርዓቱ ($language)';
  }

  @override
  String get languageRedrawLine => 'Kryfo በአዲሱ ቋንቋ እንደገና ይሳላል፣ በውይይቶችዎም ይከፈታል።';

  @override
  String languageButton(Object language) {
    return 'ቋንቋ፦ $language';
  }

  @override
  String get androidServiceTitle => 'Kryfo በርቷል';

  @override
  String get androidServiceText => 'መልእክቶች እንዲደርሱ የተመሰጠረው መስመርዎ ክፍት ሆኖ ይቆያል';

  @override
  String get androidChannelName => 'ተገናኝቶ መቆየት';

  @override
  String get androidChannelDescription => 'Kryfo ተዘግቶ እያለ የተመሰጠሩ መልእክቶች እንዲደርሱ እንደተገናኘ ያቆየዋል። ይህን ማጥፋት መድረስን ያቆማል።';

  @override
  String get videoViewerPlay => 'አጫውት';

  @override
  String get videoViewerPause => 'ለአፍታ አቁም';

  @override
  String get videoViewerPlayAgain => 'እንደገና አጫውት';

  @override
  String get videoViewerCannotPlay => 'ይህ ስልክ ይህን ቪዲዮ እዚህ ማጫወት አይችልም።';

  @override
  String get videoViewerCannotPlayDesk => 'ይህ ኮምፒውተር ይህን ቪዲዮ እዚህ ማጫወት አይችልም።';

  @override
  String get videoViewerOpenElsewhere => 'በሌላ መተግበሪያ ይክፈቱ';

  @override
  String get photoKnowsLookedFor => 'የተፈለገው';

  @override
  String get photoKnowsNotInIt => 'በውስጡ የለም';

  @override
  String get languageNameEn => 'እንግሊዝኛ';

  @override
  String get languageNameDe => 'ጀርመንኛ';

  @override
  String get languageNameFr => 'ፈረንሳይኛ';

  @override
  String get languageNameEs => 'ስፓኒሽ';

  @override
  String get languageNamePt => 'ፖርቱጋልኛ (ብራዚል)';

  @override
  String get languageNameIt => 'ጣሊያንኛ';

  @override
  String get languageNameRu => 'ሩስያኛ';

  @override
  String get languageNameUk => 'ዩክሬንኛ';

  @override
  String get languageNameTr => 'ቱርክኛ';

  @override
  String get languageNameZh => 'ቻይንኛ (ቀላል)';

  @override
  String get languageNameZhHant => 'ቻይንኛ (ባሕላዊ)';

  @override
  String get languageNameVi => 'ቬትናምኛ';

  @override
  String get languageNameId => 'ኢንዶኔዥኛ';

  @override
  String get languageNameFa => 'ፋርስኛ';

  @override
  String get languageNameAr => 'ዓረብኛ';

  @override
  String get languageNameHi => 'ሂንዲ';

  @override
  String get languageNamePl => 'ፖሊሽኛ';

  @override
  String get languageNameJa => 'ጃፓንኛ';

  @override
  String get languageNameKo => 'ኮሪያኛ';

  @override
  String get languageNameBn => 'ቤንጋሊኛ';

  @override
  String get languageNameMy => 'በርምኛ';

  @override
  String get languageNameUr => 'ኡርዱ';

  @override
  String get languageNameAm => 'አማርኛ';

  @override
  String get languageLaterLine => 'በቅንብሮች ውስጥ በማንኛውም ጊዜ ይህን መቀየር ይችላሉ።';

  @override
  String get plusAdd => 'ወደ ውይይቱ ያክሉ';

  @override
  String get plusPhotos => 'ፎቶዎች እና ቪዲዮዎች';

  @override
  String get plusFile => 'ፋይል';

  @override
  String get plusIntroduce => 'ሰው ያስተዋውቁ';

  @override
  String get plusSendFile => 'ፋይል ይላኩ';

  @override
  String get pollAttach => 'የድምፅ መስጫ';

  @override
  String get pollNewTitle => 'አዲስ የድምፅ መስጫ';

  @override
  String get pollQuestionHint => 'ቡድኑን አንድ ነገር ይጠይቁ';

  @override
  String get pollOptionsLabel => 'አማራጮች';

  @override
  String pollOptionHint(Object n) {
    return 'አማራጭ $n';
  }

  @override
  String get pollAddOption => 'አማራጭ ያክሉ';

  @override
  String get pollMaxLine => 'ቢበዛ አሥራ ሁለት አማራጮች።';

  @override
  String get pollMultiple => 'በርካታ መልሶች';

  @override
  String get pollMultipleLine => 'ሰዎች ከአንድ በላይ መምረጥ ይችላሉ።';

  @override
  String get pollSend => 'የድምፅ መስጫ ይላኩ';

  @override
  String get pollKind => 'የድምፅ መስጫ';

  @override
  String get pollKindMulti => 'የድምፅ መስጫ · በርካታ መልሶች';

  @override
  String get pollKindClosed => 'የመጨረሻ ውጤት';

  @override
  String pollVotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ድምፆች',
      one: '$count ድምፅ',
      zero: 'ገና ድምፅ የለም',
    );
    return '$_temp0';
  }

  @override
  String get pollVote => 'ድምፅ ይስጡ';

  @override
  String get pollTakeBack => 'ድምፄን መልስ';

  @override
  String get pollClose => 'የድምፅ መስጫውን ዝጋ';

  @override
  String get pollCloseTitle => 'ይህን የድምፅ መስጫ ይዝጉ?';

  @override
  String get pollCloseLine => 'ሁሉም የመጨረሻውን ውጤት ያያሉ፣ ከዚህ በኋላም ማንም ድምፅ መስጠት አይችልም።';

  @override
  String get pollCloseYes => 'ዝጋው';

  @override
  String pollPreview(Object question) {
    return 'የድምፅ መስጫ፦ $question';
  }

  @override
  String get pollWhoVoted => 'ድምፅ የሰጡ';

  @override
  String get pollNobody => 'ገና ማንም';

  @override
  String get pollYou => 'እርስዎ';

  @override
  String pollOptionA11y(Object option, Object share) {
    return '$option፣ $share';
  }

  @override
  String get pollPickOne => 'አንድ ይምረጡ';

  @override
  String get pollPickSeveral => 'አንድ ወይም ከዚያ በላይ ይምረጡ';

  @override
  String get searchHint => 'ውይይቶችንና መልእክቶችን ይፈልጉ';

  @override
  String get searchFilterAll => 'ሁሉም';

  @override
  String get searchFilterPhotos => 'ፎቶዎች';

  @override
  String get searchFilterVideos => 'ቪዲዮዎች';

  @override
  String get searchFilterFiles => 'ፋይሎች';

  @override
  String get searchFilterLinks => 'ሊንኮች';

  @override
  String get searchChats => 'ውይይቶች';

  @override
  String get searchMessages => 'መልእክቶች';

  @override
  String get searchIntroTitle => 'ውይይቶችዎን ይፈልጉ';

  @override
  String get searchIntroLine => 'ስሞች፣ ቃላት፣ ፎቶዎች፣ ፋይሎች እና ሊንኮች። ፍለጋው በዚህ ስልክ ላይ ይሠራል፣ ምንም ወደየትም አይልክም።';

  @override
  String get searchIntroLineDesk => 'ስሞች፣ ቃላት፣ ፎቶዎች፣ ፋይሎች እና ሊንኮች። ፍለጋው በዚህ ኮምፒውተር ላይ ይሠራል፣ ምንም ወደየትም አይልክም።';

  @override
  String get searchNothing => 'ምንም አልተገኘም';

  @override
  String get searchNothingLine => 'ሌላ ቃል ወይም ሌላ ማጣሪያ ይሞክሩ።';

  @override
  String searchMatches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ውጤቶች',
      one: '$count ውጤት',
    );
    return '$_temp0';
  }

  @override
  String searchMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ተጨማሪ',
      one: '$count ተጨማሪ',
    );
    return '$_temp0';
  }

  @override
  String searchFilling(Object share) {
    return 'የቆዩ መልእክቶችን በማከል ላይ · $share';
  }

  @override
  String get searchClear => 'አጽዳ';

  @override
  String get handleShowInSearch => 'በፍለጋ ላይ አሳየኝ';

  @override
  String handleShownAs(Object name) {
    return 'እንደ $name ይታያል';
  }

  @override
  String get handleNameInSearch => 'በፍለጋ ላይ ስም';

  @override
  String get handleNameInSearchLine => 'አማራጭ። አንድ ሰው ሲፈልግ ከተጠቃሚ ስምዎ አጠገብ ይታያል። ማንኛውም ሰው ይህን የተጠቃሚ ስም አግኝቶ መልእክት ሊልክልዎ ይችላል።';

  @override
  String get handleNameHint => 'ስምዎ፣ ወይም ባዶ ይተዉት';

  @override
  String get handleShowMe => 'አሳየኝ';

  @override
  String get handleSearchOff => 'ከፍለጋ ወጥተዋል';

  @override
  String handleSearchOn(Object handle) {
    return 'በፍለጋ ላይ እንደ @$handle አሉ';
  }

  @override
  String get handleRegistryFailed => 'መዝገቡን መድረስ አልተቻለም።\nከአንድ ደቂቃ በኋላ እንደገና ይሞክሩ።';

  @override
  String get handleStillReaching => 'አሁንም መዝገቡን በመድረስ ላይ።\nበTor ይህ ትንሽ ጊዜ ሊወስድ ይችላል።';

  @override
  String get handleSearchNeedsTor => 'የተጠቃሚ ስም ፍለጋ Tor ያስፈልገዋል። እስከዚያ በQR ወይም በሊንክ ያክሉ።';

  @override
  String get handleNeedsTor => 'የተጠቃሚ ስሞች በTor ይሄዳሉ።\nTor እንደተገናኘ ይሠራሉ።';

  @override
  String get handleRegistryBusy => 'መዝገቡ ተጨናንቋል።\nከአንድ ደቂቃ በኋላ እንደገና ይሞክሩ።';

  @override
  String get handleRefusedFull => 'መዝገቡ እምቢ አለ፦ አሁን ሞልቷል።';

  @override
  String get handleRefusedOlder => 'መዝገቡ እምቢ አለ፦ አስቀድሞ አዲስ ለውጥ አለው።\nሰዓቱን አረጋግጠው እንደገና ይሞክሩ።';

  @override
  String get handleRefusedBadInvite => 'መዝገቡ እምቢ አለ፦ ግብዣዎን ማንበብ አልቻለም።';

  @override
  String get handleRefusedNotYourInvite => 'መዝገቡ እምቢ አለ፦ ግብዣው ከቁልፍዎ አይደለም።';

  @override
  String get handleRefusedUpdate => 'መዝገቡ እምቢ አለ፦ ይህ የKryfo ስሪት በጣም አሮጌ ነው።\nየተጠቃሚ ስሞችን ለመጠቀም Kryfoን ያዘምኑ።';

  @override
  String get handleRefused => 'መዝገቡ እምቢ አለ።';

  @override
  String get handleGetABridge => 'ድልድይ ያግኙ';

  @override
  String get handleCheckClock => 'የስልኩን ቀን እና ሰዓት አረጋግጠው እንደገና ይሞክሩ።';

  @override
  String get handleCheckClockDesk => 'የኮምፒውተሩን ቀን እና ሰዓት አረጋግጠው እንደገና ይሞክሩ።';

  @override
  String get searchPeople => 'ሰዎች';

  @override
  String searchPeopleAsk(Object query) {
    return 'በይፋዊ የተጠቃሚ ስሞች መካከል «$query»ን ይፈልጉ';
  }

  @override
  String get searchPeopleLine => 'በTor ይጠየቃል። መዝገቡ ምንም አይመዘግብም።';

  @override
  String get searchPeopleNone => 'የሚዛመድ ይፋዊ የተጠቃሚ ስም የለም';

  @override
  String get searchPeopleOffline => 'Tor ገና ዝግጁ አይደለም';

  @override
  String get searchPeopleBusy => 'አሁን በጣም ብዙ ፍለጋዎች አሉ። ትንሽ ቆይተው እንደገና ይሞክሩ።';

  @override
  String get searchPeopleUnreachable => 'መዝገቡን መድረስ አልተቻለም';

  @override
  String get peopleVerified => 'የተረጋገጠ የተጠቃሚ ስም';

  @override
  String get peopleAdd => 'አክል';

  @override
  String peopleFingerprint(Object fp) {
    return 'የቁልፍ አሻራ · $fp';
  }

  @override
  String get peopleFingerprintLine => 'በመተግበሪያቸው ከሚያዩት ጋር መዛመዱን ያረጋግጡ።';

  @override
  String get peopleAdding => 'በማከል ላይ…';

  @override
  String handleNobodyHasClaimed(Object handle) {
    return 'ማንም $handleን አልያዘም';
  }

  @override
  String get handleThatHandleIsTaken => 'ያ የተጠቃሚ ስም ተይዟል';

  @override
  String get pinPickDifferent => 'ሌላ PIN ይምረጡ';

  @override
  String get lockFingerAfterPin => 'የጣት አሻራዎን እንደገና ለመጠቀም PINዎን አንድ ጊዜ ይተይቡ።';

  @override
  String get lockFingerLockedOut => 'በጣት አሻራ በጣም ብዙ ሙከራዎች። PINዎን ይጠቀሙ፣ ወይም የጣት አሻራውን እንደገና ለመጠቀም ስልክዎን በራሱ የማያ መቆለፊያ አንድ ጊዜ ይክፈቱ።';

  @override
  String get lockFingerRefused => 'ስልክዎ ለKryfo የጣት አሻራ መክፈቻን አላስቀመጠም፣ ስለዚህ ጠፍቷል። PINዎ አሁንም ይሠራል።';

  @override
  String get lockFingerTryAgain => 'ስልክዎ በዚያ ጊዜ ተጠምዶ ነበር። የጣት አሻራዎን እንደገና ይሞክሩ፣ ወይም PINዎን ይጠቀሙ።';

  @override
  String get pinsFingerRefused => 'ስልክዎ ለKryfo የጣት አሻራ መክፈቻን አላበራም። PINዎ አሁንም ይሠራል።';

  @override
  String get pinsAdvanced => 'የላቀ ጥበቃ';

  @override
  String get pinsAdvancedLine => 'አንድ ሰው ስልክዎን እንዲከፍቱ ሲያስገድድዎት።';

  @override
  String get pinsAdvancedLineDesk => 'አንድ ሰው ኮምፒውተርዎን እንዲከፍቱ ሲያስገድድዎት።';

  @override
  String get pinsWipeLine => 'በመቆለፊያ ማያው ላይ ሲተየብ Kryfoን ከዚህ ስልክ ሙሉ በሙሉ ያጠፋል።';

  @override
  String get pinsWipeLineDesk => 'በመቆለፊያ ማያው ላይ ሲተየብ Kryfoን ከዚህ ኮምፒውተር ሙሉ በሙሉ ያጠፋል።';

  @override
  String get pinsDecoyPin => 'የማታለያ PIN';

  @override
  String get pinsDecoyLine => 'ልክ እንደተጫነ ባዶ Kryfo ይከፍታል።';

  @override
  String get pinsChangeDecoyPin => 'የማታለያ PIN ቀይር';

  @override
  String get pinsRemoveTheDecoyPin => 'የማታለያ PINኑን ያስወግዱ?';

  @override
  String get pinsTheDecoyGoes => 'የሚከፍተው ባዶ Kryfo አብሮ ይጠፋል።';

  @override
  String get pinsTurnOffWithDecoy => 'እያንዳንዱ PIN ይጠፋል፣ ማታለያው እና የእሱ Kryfo እና ማንኛውም የተደበቀ ውይይት አብረው። ስልክዎን የያዘ ማንኛውም ሰው Kryfoን እንደ እርስዎ ይከፍታል።';

  @override
  String get pinsTurnOffWithDecoyDesk => 'እያንዳንዱ PIN ይጠፋል፣ ማታለያው እና የእሱ Kryfo እና ማንኛውም የተደበቀ ውይይት አብረው። በኮምፒውተርዎ ላይ ያለ ማንኛውም ሰው Kryfoን እንደ እርስዎ ይከፍታል።';

  @override
  String get pinsHowThisWorks => 'ይህ እንዴት እንደሚሠራ';

  @override
  String get flowEnterYourPin => 'PINዎን ያስገቡ';

  @override
  String get flowEnterYourPinLine => 'Kryfoን የሚከፍተው።';

  @override
  String get flowWipeTitle => 'የማጥፊያ PIN';

  @override
  String get flowWipe1 => 'በመቆለፊያ ማያው ላይ በPINዎ ምትክ ሲተየብ Kryfoን ከዚህ ስልክ ሙሉ በሙሉ አጥፍቶ ይዘጋዋል። ለሚመለከተው ሰው መተግበሪያው ዝም ብሎ የቆመ ይመስላል።';

  @override
  String get flowWipe1Desk => 'በመቆለፊያ ማያው ላይ በPINዎ ምትክ ሲተየብ Kryfoን ከዚህ ኮምፒውተር ሙሉ በሙሉ አጥፍቶ ይዘጋዋል። ለሚመለከተው ሰው መተግበሪያው ዝም ብሎ የቆመ ይመስላል።';

  @override
  String get flowWipe2 => 'እያንዳንዱን ውይይት እና ማንነትዎን ይዞ ይሄዳል፣ ማታለያም ካለዎት እሱንም።';

  @override
  String get flowWipeChoose => 'የማጥፊያ PIN ይምረጡ';

  @override
  String get flowWipeDone => 'የማጥፊያ PIN ተዘጋጅቷል';

  @override
  String get flowWipeDoneLine => 'በመቆለፊያ ማያው ላይ መኖሩን የሚያሳይ ምንም የለም።';

  @override
  String get flowDecoyTitle => 'የማታለያ PIN';

  @override
  String get flowDecoy1 => 'ልክ እንደተጫነ ባዶ Kryfo ይከፍታል።';

  @override
  String get flowDecoyFinger => 'የማታለያ PIN እስካለ ድረስ ይህ መተግበሪያ በPINዎ ብቻ ይከፈታል። በማታለያው ውስጥ የጣት አሻራ ከበራ ጣት ማታለያውን ይከፍታል፣ ይህን መተግበሪያ በጭራሽ።';

  @override
  String get flowDecoyDigits => 'የሚመለከተው ሰው ነጥቦቹን መቁጠር ስለሚችል ከPINዎ ጋር እኩል የአሃዝ ብዛት ይጠቀሙ።';

  @override
  String get flowDecoyShade => 'በማሳወቂያ ዝርዝሩ ያሉ ማሳወቂያዎች አስቀድመው ታይተዋል። ማታለያው ክፍት እያለ አዲስ አይታዩም።';

  @override
  String get flowDecoyShadeDesk => 'በማያው ላይ ያሉ ማሳወቂያዎች አስቀድመው ታይተዋል። ማታለያው ክፍት እያለ አዲስ አይታዩም።';

  @override
  String get flowDecoyChoose => 'የማታለያ PIN ይምረጡ';

  @override
  String get flowDecoyDone => 'የማታለያ PIN ተዘጋጅቷል';

  @override
  String get flowDecoyDoneLine => 'ባዶውን Kryfo ለመክፈት በመቆለፊያ ማያው ላይ ይተይቡት። ለመውጣት ወደ ሌላ ይቀይሩና PINዎን ያስገቡ።';

  @override
  String get flowLaw => 'በአንዳንድ አገሮች ስልክ ለመክፈት እምቢ ማለት ወይም ከባለሥልጣናት ውሂብ መደበቅ በራሱ ወንጀል ነው። በሚጓዙበት ቦታ ያለውን ሕግ ይወቁ።';

  @override
  String get flowLawDesk => 'በአንዳንድ አገሮች መሣሪያ ለመክፈት እምቢ ማለት ወይም ከባለሥልጣናት ውሂብ መደበቅ በራሱ ወንጀል ነው። በሚጓዙበት ቦታ ያለውን ሕግ ይወቁ።';

  @override
  String get howWipe => 'በመቆለፊያ ማያው ላይ ሲተየብ የማጥፊያ PIN እያንዳንዱን ውይይት፣ ማንነትዎን እና ማንኛውንም ማታለያ ያጠፋል፣ ከዚያ Kryfoን ይዘጋል። ከተሳሳቱ ሙከራዎች በኋላ ሰሌዳው ታግዶ እያለም ይሠራል።';

  @override
  String get howDecoy => 'የማታለያ PIN የራሱ ሦስት ቃላት ያሉት ሁለተኛ ባዶ Kryfo ይከፍታል። ወደ እውነተኛው Kryfoዎ የሚመጡ መልእክቶች ከስር በጸጥታ መድረሳቸውን ይቀጥላሉ። ከማታለያው ለመውጣት ወደ ሌላ ይቀይሩና PINዎን ያስገቡ።';

  @override
  String get flowNotSet => 'ማዘጋጀት አልተቻለም። እንደገና ይሞክሩ።';

  @override
  String get pinsHiddenChats => 'የተደበቁ ውይይቶች';

  @override
  String get pinsHiddenLine => 'የተመረጡ ውይይቶች የተደበቁ ውይይቶች PINዎን እስኪያስገቡ ድረስ ከእይታ ውጪ ይቆያሉ፦ በዝርዝሩ የሉም፣ በፍለጋ የሉም፣ ማሳወቂያ የለም።';

  @override
  String get pinsSetUp => 'አዘጋጅ';

  @override
  String get pinsChangeHiddenPin => 'የተደበቁ ውይይቶች PIN ቀይር';

  @override
  String get pinsHideMoreChats => 'ተጨማሪ ውይይቶችን ደብቅ';

  @override
  String get pinsRemoveHiddenChats => 'የተደበቁ ውይይቶችን አስወግድ';

  @override
  String get pinsRemoveHiddenTitle => 'የተደበቁ ውይይቶችን ያስወግዱ?';

  @override
  String get pinsRemoveHiddenLine => 'ወደ ውይይት ዝርዝርዎ ይመለሳሉ፣ የተደበቁ ውይይቶች PINም ምንም መክፈት ያቆማል።';

  @override
  String get pinsTurnOffHiddenFirst => 'የተደበቁ ውይይቶች የመተግበሪያ መቆለፊያ ያስፈልጋቸዋል። መጀመሪያ ያስወግዷቸው፣ ወደ ውይይት ዝርዝርዎም ይመለሳሉ።';

  @override
  String get flowVaultTitle => 'የተደበቁ ውይይቶች';

  @override
  String get flowVault1 => 'የሚደበቁ ውይይቶችንና ቡድኖችን ይምረጡ። PINዎ ያለ እነሱ Kryfoን ይከፍታል። የተደበቁ ውይይቶች PIN የተደበቁትን ጨምሮ ሁሉንም ይከፍታል።';

  @override
  String get flowVault2 => 'ከእይታ ውጪ እያሉ በጭራሽ ማሳወቂያ ወይም ባጅ አያሳዩም። መልእክቶቻቸው መድረሳቸውን ይቀጥላሉ፣ ታሽገውም የተደበቁ ውይይቶች PINዎን ይጠብቃሉ።';

  @override
  String get flowVaultFinger => 'የጣት አሻራዎ ያለ የተደበቁ ውይይቶች Kryfoን ይከፍታል።';

  @override
  String get flowVaultDigits => 'የሚመለከተው ሰው ነጥቦቹን መቁጠር ስለሚችል PINዎንም ስድስት አሃዝ ወይም ከዚያ በላይ ያድርጉት።';

  @override
  String get flowVaultReplace => 'አስቀድመው አዘጋጅተዋል? Kryfoን በተደበቁ ውይይቶች PINዎ ይክፈቱ እና በማንኛውም ውይይት ምናሌ ውስጥ ውይይቱን ደብቅ የሚለውን ይምረጡ። ይህ ስልክ አስቀድሞ የያዛቸውን የተደበቁ ውይይቶች ይተካል።';

  @override
  String get flowVaultReplaceDesk => 'አስቀድመው አዘጋጅተዋል? Kryfoን በተደበቁ ውይይቶች PINዎ ይክፈቱ እና በማንኛውም ውይይት ምናሌ ውስጥ ውይይቱን ደብቅ የሚለውን ይምረጡ። ይህ ኮምፒውተር አስቀድሞ የያዛቸውን የተደበቁ ውይይቶች ይተካል።';

  @override
  String get flowVaultChoose => 'የተደበቁ ውይይቶች PIN ይምረጡ';

  @override
  String get flowVaultChooseLine => 'ስድስት አሃዝ ወይም ከዚያ በላይ።';

  @override
  String get flowEnterHiddenPinLine => 'የተደበቁ ውይይቶችዎን የሚከፍተው።';

  @override
  String get flowVaultForgetTitle => 'ይህን PIN ያስታውሱ';

  @override
  String get flowVaultForget => 'ይህን PIN ከረሱት የተደበቁ ውይይቶችዎ ለዘለቄታው ይጠፋሉ። ማንም ሊመልሳቸው አይችልም።';

  @override
  String get flowVaultForgetOk => 'ገብቶኛል';

  @override
  String get flowVaultPickTitle => 'የሚደበቁ ውይይቶችን ይምረጡ';

  @override
  String get flowVaultPickLine => 'አሁን ከውይይት ዝርዝርዎ ይወጣሉ። የተደበቁ ውይይቶች PINዎ እንደገና ያሳያቸዋል።';

  @override
  String flowVaultPickButton(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ውይይቶችን ደብቅ',
      one: '$countString ውይይት ደብቅ',
      zero: 'ገና ምንም አይደብቁ',
    );
    return '$_temp0';
  }

  @override
  String get flowVaultPickEmpty => 'ገና የሚደበቅ ውይይት የለም።';

  @override
  String get flowVaultBackupTitle => 'አሁን ምትኬ ይያዙ?';

  @override
  String get flowBackupFirst => 'መጀመሪያ ምትኬ ይያዙ?';

  @override
  String get flowVaultBackupLine => 'አሁን የተሠራ ምትኬ የተደበቁ ውይይቶችዎንም በራሱ የይለፍ ሐረግ ስር ይይዛል። የተደበቁ ውይይቶች PINን ከረሱ ወደ እነሱ የሚመለሱበት ብቸኛው መንገድ ይህ ነው።';

  @override
  String get flowVaultBackupNow => 'ምትኬ ይያዙ';

  @override
  String get flowVaultNotNow => 'አሁን አይደለም';

  @override
  String get flowVaultDone => 'የተደበቁ ውይይቶች ተዘጋጅተዋል';

  @override
  String get flowVaultDoneLine => 'እነሱን ለማየት በመቆለፊያ ማያው ላይ የተደበቁ ውይይቶች PINዎን ይተይቡ። ወደ ሌላ ሲቀይሩ እንደገና ከእይታ ውጪ ይሆናሉ። በኋላ ሌላ ውይይት ለመደበቅ Kryfoን በዚያ PIN ይክፈቱ እና በውይይቱ ምናሌ ውስጥ ውይይቱን ደብቅ የሚለውን ይምረጡ።';

  @override
  String get flowVaultChanged => 'የተደበቁ ውይይቶች PIN ተቀይሯል';

  @override
  String get flowVaultChangedLine => 'የተደበቁ ውይይቶችዎ በአዲሱ ይከፈታሉ። አሮጌው አሁን ምንም አይከፍትም።';

  @override
  String get howVault => 'የተደበቁ ውይይቶች PINዎ Kryfoን ከተደበቁ ውይይቶችዎ ጋር ይከፍታል፣ PINዎ እና የጣት አሻራዎ ያለ እነሱ። ተጨማሪ ውይይቶችን ለመደበቅ Kryfoን በእሱ ይክፈቱ እና ውይይቱን ደብቅ የሚለውን ይምረጡ። የተደበቁ ውይይቶችን እንደገና ማዘጋጀት ይህ ስልክ የያዛቸውን ይተካል። የተደበቁ ውይይቶች PINን ከረሱ ለዘለቄታው ይጠፋሉ።';

  @override
  String get howVaultDesk => 'የተደበቁ ውይይቶች PINዎ Kryfoን ከተደበቁ ውይይቶችዎ ጋር ይከፍታል፣ PINዎ ያለ እነሱ። ተጨማሪ ውይይቶችን ለመደበቅ Kryfoን በእሱ ይክፈቱ እና ውይይቱን ደብቅ የሚለውን ይምረጡ። የተደበቁ ውይይቶችን እንደገና ማዘጋጀት ይህ ኮምፒውተር የያዛቸውን ይተካል። የተደበቁ ውይይቶች PINን ከረሱ ለዘለቄታው ይጠፋሉ።';

  @override
  String get chatHide => 'ውይይቱን ደብቅ';

  @override
  String get groupHide => 'ቡድኑን ደብቅ';

  @override
  String get chatHidden => 'የተደበቀ';

  @override
  String get chatHiddenToast => 'ከውይይት ዝርዝርዎ ተደብቋል';

  @override
  String get chatShowInList => 'በውይይት ዝርዝሩ አሳይ';

  @override
  String get stickerOpen => 'ተለጣፊዎች';

  @override
  String get stickerRecent => 'የቅርብ ጊዜ';

  @override
  String stickerA11y(String emoji) {
    return 'ተለጣፊ $emoji';
  }

  @override
  String get stickerRemoveRecent => 'ከቅርብ ጊዜ አስወግድ';

  @override
  String get stickerCouldNotLoad => 'ተለጣፊዎች ሊጫኑ አልቻሉም';

  @override
  String get stickerLabel => 'ተለጣፊ';

  @override
  String get timedMessageLabel => 'ጊዜ ያለው መልእክት';

  @override
  String get stickerNewer => 'ከአዲስ የKryfo ስሪት';

  @override
  String get devLinkMismatch => 'ይህ ሊንክ Marios ነኝ ይላል፣ ግን ቁልፉ አይዛመድም። አልታከለም።';

  @override
  String get devName => 'Marios';

  @override
  String get devRowTitle => 'Marios · Kryfoን የሠራው';

  @override
  String get devWelcome => 'ሰላም፣ Marios ነኝ፣ Kryfoን እሠራለሁ። ማንኛውንም ነገር ይንገሩኝ፦ ስህተቶች፣ ሐሳቦች፣ ጥያቄዎች። ሁሉንም አነባለሁ።';

  @override
  String get devPinned => 'በKryfo ውስጥ የተሰካ';

  @override
  String get devAnonymous => 'ማንነት ያልታወቀ';

  @override
  String get devAboutLine => 'የMarios ቁልፍ በKryfo ውስጥ ተሠርቷል። ከእሱ የሚመጣ እያንዳንዱ መልእክት ከእሱ ጋር ይረጋገጣል፣ ስለዚህ ሌላ ማንም እንደ እሱ ሊጽፍ አይችልም።';

  @override
  String get devKeyLabel => 'የእሱ ቁልፍ';

  @override
  String get devDeleteLine => 'እያንዳንዱ መልእክት ይጠፋል፣ ውይይቱም አይመለስም።';

  @override
  String get devDeleteLineAnon => 'እያንዳንዱ መልእክት እና ለዚህ ውይይት የተሠራው ስም ይጠፋሉ፣ ውይይቱም አይመለስም።';

  @override
  String get devDeleteLineBack => 'እያንዳንዱ መልእክት ይጠፋል፣ ውይይቱም አይመለስም። የላኩት ከMarios ስልክም ይመለሳል።';

  @override
  String get devDeleteLineAnonBack => 'እያንዳንዱ መልእክት እና ለዚህ ውይይት የተሠራው ስም ይጠፋሉ፣ ውይይቱም አይመለስም። የላኩት ከMarios ስልክም ይመለሳል።';

  @override
  String devDeleteNotTakenBack(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count መልእክቶች ከMarios ስልክ ሊመለሱ አልቻሉም',
      one: '$count መልእክት ከMarios ስልክ ሊመለስ አልቻለም',
    );
    return '$_temp0';
  }

  @override
  String get devDeleteFailed => 'ውይይቱ ሊሰረዝ አልቻለም። እንደገና ይሞክሩ።';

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
  String get settingsWriteToMarios => 'ለMarios ይጻፉ';

  @override
  String get settingsWriteToMariosHint => 'ስህተቶች፣ ሐሳቦች፣ ጥያቄዎች';

  @override
  String get seenDevChat => 'የMarios ውይይት';

  @override
  String get seenDevChatCell => 'ከጻፉ';

  @override
  String get seenDevChatLine => 'እስኪጽፉ ድረስ ምንም። ከዚያ የሚልኩት፣ እና ማንነትዎን ሳያሳውቁ ካልጻፉ ሦስቱ ቃላትዎ።';

  @override
  String get devWriteAnonymously => 'ማንነቴን ሳላሳውቅ ልጻፍ';

  @override
  String get devUseMyWords => 'ሦስቱን ቃላቴን ተጠቀም';

  @override
  String get devWhoSeesWhat => 'ይህ እንዴት እንደሚሠራ';

  @override
  String get devWhoWords => 'በሦስቱ ቃላትዎ እንደማንኛውም ውይይት ነው፦ Marios መልሶ ሊጽፍ ይችላል፣ ፊትዎ እና የደጋፊ ባጅዎ ከእርስዎ ጋር ይቆያሉ።';

  @override
  String get devWhoAnon => 'ማንነትዎን ሳያሳውቁ ሲሆን Kryfo ለዚህ ውይይት ብቻ አዲስ ስም እና ቁልፎች ይሠራል። በዚህ ስልክ ላይ ይቆያሉ፣ ሌላ ቦታም በጭራሽ አይውሉም።';

  @override
  String get devWhoAnonDesk => 'ማንነትዎን ሳያሳውቁ ሲሆን Kryfo ለዚህ ውይይት ብቻ አዲስ ስም እና ቁልፎች ይሠራል። በዚህ ኮምፒውተር ላይ ይቆያሉ፣ ሌላ ቦታም በጭራሽ አይውሉም።';

  @override
  String get devWhoNothingYet => 'የመጀመሪያ መልእክትዎን እስኪልኩ ድረስ ምንም ከስልክዎ አይወጣም።';

  @override
  String get devWhoNothingYetDesk => 'የመጀመሪያ መልእክትዎን እስኪልኩ ድረስ ምንም ከኮምፒውተርዎ አይወጣም።';

  @override
  String get devWhoChoiceStays => 'ምርጫዎ ከዚህ ውይይት ጋር ይቆያል።';

  @override
  String get devUpdateToWrite => 'ለMarios መልእክት ለመላክ Kryfoን ያዘምኑ።';

  @override
  String get devKeyCheckFailed => 'የMarios ቁልፍ ሊረጋገጥ አልቻለም። ምንም አልተላከም።';

  @override
  String get devLockLine => 'Marios እነዚህን ያነባል። ሲመልስ ተጨማሪ መጻፍ ይችላሉ።';

  @override
  String get devNewKey => 'Marios አዲስ ቁልፍ አለው';

  @override
  String get devStartNewChat => 'አዲስ ውይይት ጀምር';

  @override
  String get devKeyRetired => 'ይህ ቁልፍ ጡረታ ወጥቷል። እዚህ ምንም ተጨማሪ መላክም መቀበልም አይቻልም።';

  @override
  String get devNamelessLine => 'ለዚህ ውይይት የተሠራው ስም በተሠራበት ስልክ ላይ ይቆያል፣ ስለዚህ እዚህ ማንበብ ብቻ ይቻላል።';

  @override
  String get devNamelessLineDesk => 'ለዚህ ውይይት የተሠራው ስም በተሠራበት መሣሪያ ላይ ይቆያል፣ ስለዚህ እዚህ ማንበብ ብቻ ይቻላል።';

  @override
  String get devStartNewLine => 'እዚህ ያለ እያንዳንዱ መልእክት ይጠፋል፣ አዲስ ውይይትም ይከፈታል።';

  @override
  String get devVoiceDisguised => 'በዚህ ውይይት ድምፅዎ ተቀይሯል';

  @override
  String get devChatOptions => 'የውይይት አማራጮች';

  @override
  String get requestsSomeoneNew => 'አዲስ ሰው';

  @override
  String get nameTakenTitle => 'ሌላ ሰው እነዚህን ቃላት ይጠቀማል';

  @override
  String get nameTakenLine => 'እዚህ ያለ አንድ ሰው እነዚህን ቃላት ከጥያቄ፣ ከማስተዋወቂያ ወይም ከቡድን በሌላ ቁልፍ አግኝቷል፣ ማንም አላረጋገጣቸውም። ቃላት ሊቀዱ ይችላሉ። ይህ ሊንክ ከሚያውቁት ሰው ከመጣ ይጠቀሙበት፣ ከዚያ የደህንነት ቁጥሩን ከእነሱ ጋር ያነጻጽሩ።';

  @override
  String get nameTakenChatLine => 'በእነዚህ ቃላት ያለው ውይይትዎ ከጥያቄ፣ ከማስተዋወቂያ ወይም ከቡድን በሌላ ቁልፍ መጥቷል፣ ማንም አላረጋገጠውም። ቃላት ሊቀዱ ይችላሉ። ይህ ሊንክ ከሚያውቁት ሰው ከመጣ ይጠቀሙበት፦ ያ ውይይት ይሰረዛል፣ በአዲሱም የደህንነት ቁጥሩን ያነጻጽራሉ። ሊንኩ ከየት እንደመጣ እርግጠኛ አይደሉም? ያለዎትን ይያዙ።';

  @override
  String get nameTakenDeletedLine => 'በእነዚህ ቃላት በሌላ ቁልፍ የሚሠራ ውይይት ሰርዘዋል። ይህ ሊንክ ከሚያውቁት ሰው ከመጣ ይጠቀሙበት፣ ከዚያ የደህንነት ቁጥሩን ከእነሱ ጋር ያነጻጽሩ።';

  @override
  String get nameTakenTombLine => 'በእነዚህ ቃላት የነበረን ሰው የሚሉት ስላልሆኑ ከዚህ ስልክ አስወግደዋል። ይህ ሊንክ ከሚያውቁት ሰው ከመጣ ይጠቀሙበት፣ ከዚያ የደህንነት ቁጥሩን ከእነሱ ጋር ያነጻጽሩ።';

  @override
  String get nameTakenTombLineDesk => 'በእነዚህ ቃላት የነበረን ሰው የሚሉት ስላልሆኑ ከዚህ ኮምፒውተር አስወግደዋል። ይህ ሊንክ ከሚያውቁት ሰው ከመጣ ይጠቀሙበት፣ ከዚያ የደህንነት ቁጥሩን ከእነሱ ጋር ያነጻጽሩ።';

  @override
  String get nameTakenUse => 'ይህን ሊንክ ይጠቀሙ';

  @override
  String get nameTakenKeep => 'ያለኝን ያቆዩ';

  @override
  String get appYourOwnInvite => 'ይህ የራስዎ ግብዣ ነው። ለመገናኘት ለሌላ ሰው ያጋሩት።';

  @override
  String appLinkNeedsUpdate(Object id) {
    return 'እርስ በርሳችሁ ከመጨማመራችሁ በፊት $id Kryfoን ማዘመን አለባቸው።';
  }

  @override
  String appLinkWordsTaken(Object id) {
    return 'እዚህ ያለ ሰው አስቀድሞ $id በሚል በሌላ ቁልፍ ይጠራል። ማን ማን እንደሆነ ለማወቅ የደህንነት ቁጥሩን ከእነሱ ጋር ያነጻጽሩ። ምንም አልታከለም።';
  }

  @override
  String appLinkWordsVerified(Object id) {
    return '$idን በሌላ ቁልፍ አረጋግጠዋል። ምንም አልታከለም።';
  }

  @override
  String appTheyAreBlocked(Object id) {
    return '$idን አግደዋል። እንደገና ለማከል በቅንብሮች ውስጥ በየታገዱ ስር እገዳውን ያንሱ።';
  }

  @override
  String get notThemNumbersDiffer => 'ቁጥሮቹ የተለያዩ ናቸው';

  @override
  String get notThemLine => 'ቁጥሮቹ በእርግጥ ከተለያዩ ሌላ ሰው ስማቸውን እየተጠቀመ ወይም በመካከላችሁ እየተቀመጠ ሊሆን ይችላል።';

  @override
  String get notThemButton => 'እነሱ አይደሉም';

  @override
  String get notThemSheetTitle => 'ይህን እውቂያ አስወግደው ቁልፉን ያግዱ?';

  @override
  String get notThemSheetLine => 'ውይይቱ፣ መልእክቶቹ እና ፋይሎቹ ከዚህ ስልክ ይጠፋሉ። ሦስቱን ቃላታቸውን እንደገና የሚወስደው እርስዎ የሚያክሉት ሊንክ ወይም ኮድ ብቻ ነው። ከሚያክሉት ሰው ጋር የደህንነት ቁጥሩን ያነጻጽሩ።';

  @override
  String get notThemSheetLineDesk => 'ውይይቱ፣ መልእክቶቹ እና ፋይሎቹ ከዚህ ኮምፒውተር ይጠፋሉ። ሦስቱን ቃላታቸውን እንደገና የሚወስደው እርስዎ የሚያክሉት ሊንክ ወይም ኮድ ብቻ ነው። ከሚያክሉት ሰው ጋር የደህንነት ቁጥሩን ያነጻጽሩ።';

  @override
  String get notThemRemove => 'አስወግድ እና አግድ';

  @override
  String get notThemDone => 'ተወግዷል፣ ቁልፋቸውም ታግዷል';

  @override
  String get groupAdminGoneLine => 'አስተዳዳሪው ከዚህ ስልክ ተወግዷል። የቡድን ለውጦች ከአሁን በኋላ አይደርሱዎትም።';

  @override
  String get groupAdminGoneLineDesk => 'አስተዳዳሪው ከዚህ ኮምፒውተር ተወግዷል። የቡድን ለውጦች ከአሁን በኋላ አይደርሱዎትም።';

  @override
  String get blockedKey => 'የታገደ ቁልፍ';

  @override
  String get appKeyBlocked => 'ይህን ቁልፍ አግደዋል። ለማከል በቅንብሮች ውስጥ በየታገዱ ስር እገዳውን ያንሱ።';

  @override
  String get devLinkGone => 'ከMarios ጋር ያለውን ውይይት ሰርዘዋል። አዲስ ለመጀመር በቅንብሮች ውስጥ ለMarios ይጻፉ የሚለውን መታ ያድርጉ።';

  @override
  String lockTooManyTriesFor(Object left) {
    return 'በጣም ብዙ ሙከራዎች · $left';
  }

  @override
  String get gifBadge => 'GIF';

  @override
  String get gifPlay => 'GIF አጫውት';

  @override
  String get gifSentInside => 'በመልእክትዎ ውስጥ ይላካል';

  @override
  String get gifOptInTitle => 'GIFዎችን በግል ይፈልጉ';

  @override
  String get gifOptInLead => 'የGIF ፍለጋ ኢንተርኔት ያስፈልገዋል፣ ስለዚህ እስኪፈልጉት ድረስ ጠፍቶ ይቆያል።';

  @override
  String get gifOptInOverTor => 'በTor ይፈለጋል';

  @override
  String get gifOptInThroughKryfo => 'በKryfo በኩል ይፈለጋል';

  @override
  String get gifOptInAsksForYou => 'የKryfo አገልጋይ በእርስዎ ምትክ የGIF አገልግሎቱን ይጠይቃል። አገልግሎቱ በጭራሽ አያይዎትም፣ አገልጋዩም የፈለጉትን አይመዘግብም።';

  @override
  String get gifOptInAsksForYouFast => 'የKryfo አገልጋይ በእርስዎ ምትክ የGIF አገልግሎቱን ይጠይቃል፣ ስለዚህ አገልግሎቱ በጭራሽ አያይዎትም። በፈጣን ላይ ሲፈልጉ አገልጋያችን የIP አድራሻዎን ያያል፣ እሱንም ሆነ የፈለጉትን አይመዘግብም።';

  @override
  String get gifOptInLikeAPhoto => 'GIF እንደ ፎቶ ተመስጥሮ ይጓዛል። የጓደኛዎ ስልክ ምንም አያመጣም።';

  @override
  String get gifOptInOffWhenever => 'በፈለጉ ጊዜ ያጥፉት';

  @override
  String get gifOptInWhereToTurnOff => 'ቅንብሮች፣ ግላዊነት፣ የGIF ፍለጋ። በስልክዎ ላይ ያሉ GIFዎች ያለ እሱ ሁልጊዜ ይሠራሉ።';

  @override
  String get gifOptInWhereToTurnOffDesk => 'ቅንብሮች፣ ግላዊነት፣ የGIF ፍለጋ። በኮምፒውተርዎ ላይ ያሉ GIFዎች ያለ እሱ ሁልጊዜ ይሠራሉ።';

  @override
  String get gifTurnOn => 'የGIF ፍለጋን ያብሩ';

  @override
  String get gifNotNow => 'አሁን አይደለም';

  @override
  String gifAskOverTor(String brand) {
    return 'የGIF ፍለጋ በTor በKryfo አገልጋይ በኩል ያልፋል። $brand በጭራሽ አያይዎትም። ይብራ?';
  }

  @override
  String gifAskThroughKryfo(String brand) {
    return 'የGIF ፍለጋ በቀጥታ ወደ Kryfo አገልጋይ ይሄዳል፣ እሱም በፈጣን ላይ የIP አድራሻዎን ያያል። $brand በጭራሽ አያይዎትም። ይብራ?';
  }

  @override
  String get gifAskTurnOn => 'አብራ';

  @override
  String get gifSearchOff => 'የGIF ፍለጋ ጠፍቷል';

  @override
  String get gifSavedOnPhone => 'በስልክዎ ላይ የተቀመጡ GIFዎች በ*በዚህ ስልክ* ውስጥ ናቸው።';

  @override
  String get gifSavedOnPhoneDesk => 'በኮምፒውተርዎ ላይ የተቀመጡ GIFዎች በ*በዚህ ኮምፒውተር* ውስጥ ናቸው።';

  @override
  String get gifTab => 'GIFዎች';

  @override
  String get gifPhoneTab => 'በዚህ ስልክ';

  @override
  String get gifPhoneTabDesk => 'በዚህ ኮምፒውተር';

  @override
  String get gifSearchHint => 'GIFዎችን ይፈልጉ';

  @override
  String get gifClear => 'ፍለጋውን አጽዳ';

  @override
  String get gifServiceNeverSeesYou => 'የGIF አገልግሎቱ በጭራሽ አያይዎትም';

  @override
  String get gifTrending => 'ተወዳጅ';

  @override
  String get gifOffline => 'Tor አሁንም እየተገናኘ ነው። እንደተገናኘ GIFዎች ይመጣሉ።';

  @override
  String get gifBusy => 'አሁን ብዙ ፍለጋዎች አሉ። ትንሽ ቆይተው እንደገና ይሞክሩ።';

  @override
  String get gifUnreachable => 'የKryfo GIF አገልግሎትን መድረስ አልተቻለም።';

  @override
  String get gifNothingFound => 'ምንም GIF አልተገኘም። ሌሎች ቃላትን ይሞክሩ።';

  @override
  String get gifCouldNotLoadMore => 'ተጨማሪ መጫን አልተቻለም';

  @override
  String get gifLoading => 'GIFዎችን በመጫን ላይ';

  @override
  String get gifCouldNotGet => 'ያንን GIF ማግኘት አልተቻለም። እንደገና ይሞክሩ።';

  @override
  String gifPoweredBy(String brand) {
    return 'Powered by $brand';
  }

  @override
  String gifNeverSeesYou(String brand) {
    return 'በKryfo በኩል ይፈለጋል፣ $brand በጭራሽ አያይዎትም።';
  }

  @override
  String gifTileA11y(String number) {
    return 'GIF $number';
  }

  @override
  String get gifPhoneLine => 'በዚህ ስልክ ላይ የተቀመጡ GIFዎች። ምንም ወደ መስመር አይወጣም።';

  @override
  String get gifPhoneLineDesk => 'በዚህ ኮምፒውተር ላይ የተቀመጡ GIFዎች። ምንም ወደ መስመር አይወጣም።';

  @override
  String get gifPhoneChoose => 'GIF ይምረጡ';

  @override
  String get settingsGifSearch => 'የGIF ፍለጋ';

  @override
  String get settingsGifSearchHint => 'እስኪያበሩት ድረስ ጠፍቷል። የKryfo አገልጋይ በእርስዎ ምትክ ይፈልጋል፣ ስለዚህ የGIF አገልግሎቱ በጭራሽ አያይዎትም።';

  @override
  String get shareChooseChat => 'ውይይት ይምረጡ';

  @override
  String get shareNoChats => 'ገና ውይይቶች የሉም';

  @override
  String get shareNoOne => 'የሚያጋሩለት ማንም የለም';

  @override
  String get shareCheckPhoto => 'ይህን ፎቶ ያረጋግጡ';

  @override
  String get shareCheckVideo => 'ይህን ቪዲዮ ያረጋግጡ';

  @override
  String get shareSendCleanLine => 'የተደበቁ ዝርዝሮቹ መጀመሪያ ይወገዳሉ';

  @override
  String get shareCheckLine => 'የያዘውን በዚሁ ስልክ ላይ ይመልከቱ';

  @override
  String shareFileOverLimit(String max) {
    return 'ፋይሎች እስከ $max ሊሆኑ ይችላሉ። ይህ የበለጠ ትልቅ ነው።';
  }

  @override
  String get shareSendFile => 'ይህን ፋይል ይላኩ?';

  @override
  String shareSendFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'እነዚህን $count ፋይሎች ይላኩ?',
    );
    return '$_temp0';
  }

  @override
  String sharePhotoTooBig(String size, String max) {
    return 'ይህ ፎቶ $size ነው። Kryfo እስከ $max ያሉ ፎቶዎችን ያዘጋጃል።';
  }

  @override
  String sharePhotoOverLimit(String size, String max) {
    return 'ይህ ፎቶ ከተቀነሰም በኋላ $size ነው። በዚህ ውይይት ፋይሎች እስከ $max ሊሆኑ ይችላሉ።';
  }

  @override
  String get valveStillConnecting => 'አሁንም በመገናኘት ላይ… ግንኙነቱ እንደተመለሰ መልእክቶችዎ ይወጣሉ።';

  @override
  String get valveCouldNotReconnect => 'Kryfo እንደገና መገናኘት አልቻለም። እንደገና ማስጀመር ያስተካክለዋል፣ መልእክቶችዎንም ያቆያል።';

  @override
  String get valveRestartKryfo => 'Kryfoን እንደገና አስጀምር';

  @override
  String get updateAvailable => 'ዝማኔ አለ';

  @override
  String updateReady(String version) {
    return 'Kryfo $version ለማውረድ ዝግጁ ነው';
  }

  @override
  String get settingsCheckForUpdates => 'ዝማኔዎችን ይፈትሹ';

  @override
  String get settingsCheckForUpdatesHint => 'በቀን አንድ ጊዜ በTor። kryfo.appን አዲሱን ስሪት ይጠይቃል፣ ስለእርስዎ ምንም አይልክም።';

  @override
  String get settingsCheckNow => 'አሁን ያረጋግጡ';

  @override
  String get settingsCheckNowBusy => 'በማረጋገጥ ላይ…';

  @override
  String get updateOpenPage => 'የማውረጃ ገጹን ይክፈቱ';

  @override
  String get updateNewest => 'አዲሱ Kryfo አለዎት';

  @override
  String get updateCouldNotCheck => 'ማረጋገጥ አልተቻለም። በኋላ እንደገና ይሞክሩ።';

  @override
  String get voiceDisguiseHere => 'እዚህ ድምፄን ቀይር';

  @override
  String get chatBlockScreenshots => 'ስክሪንሾቶችን አግድ';

  @override
  String get chatShotsWhenTheyUpdate => 'በስልክ ላይ አዲሱን Kryfo ሲጠቀሙ ይገኛል';

  @override
  String get chatShotsWhenTheyUpdateDesk => 'በAndroid Kryfo ውስጥ ይገኛል';

  @override
  String get chatShotsBothPhones => 'Kryfo በሁለቱም ስልኮች ላይ የዚህን ውይይት ስክሪንሾቶች እና የማያ ቀረጻ ያግዳል፣ የእርስ በርስ መልእክቶችን መቅዳት፣ ማስተላለፍ ወይም ማስቀመጥንም።';

  @override
  String get chatShotsBlocksBoth => 'በሁለቱም ስልኮች ላይ ስክሪንሾቶችን እና የማያ ቀረጻን ያግዳል፣ የእርስ በርስ መልእክቶችን መቅዳት፣ ማስተላለፍ ወይም ማስቀመጥንም።';

  @override
  String get chatShotsBlockedHere => 'Kryfo በዚህ ውይይት ስክሪንሾቶችን ያግዳል';

  @override
  String get chatShotsMenuNote => 'በዚህ ውይይት የእነሱን መልእክቶች መቅዳት፣ ማስተላለፍ እና ማስቀመጥ ጠፍቷል';

  @override
  String get chatShotsKeptOpen => 'በዚህ ውይይት የእነሱን ፋይሎች በሌሎች መተግበሪያዎች መክፈት ጠፍቷል';

  @override
  String searchKeptMatches(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ውጤቶች · ለማየት ውይይቱን ይክፈቱ',
      one: '$countString ውጤት · ለማየት ውይይቱን ይክፈቱ',
    );
    return '$_temp0';
  }

  @override
  String get savedKeptInChat => 'ስክሪንሾቶችን ከሚያግድ ውይይት የተቀመጠ · ለማየት ውይይቱን ይክፈቱ';

  @override
  String get roomShotsMenuNote => 'በዚህ ክፍል የሌሎችን መልእክቶች መቅዳት፣ ማስተላለፍ እና ማስቀመጥ ጠፍቷል';

  @override
  String get roomShotsKeptOpen => 'በዚህ ክፍል የሌሎችን ፋይሎች በሌሎች መተግበሪያዎች መክፈት ጠፍቷል';

  @override
  String get chatShotsYouTurnedOn => 'የስክሪንሾት እገዳን አብርተዋል። የእርስ በርስ መልእክቶችን መቅዳት፣ ማስተላለፍ እና ማስቀመጥም ጠፍቷል።';

  @override
  String get chatShotsYouTurnedOff => 'የስክሪንሾት እገዳን አጥፍተዋል';

  @override
  String get chatNowPostQuantum => 'በዚህ ውይይት ያሉ መልእክቶች አሁን ድኅረ-ኳንተም ምስጠራ ይጠቀማሉ';

  @override
  String chatShotsTheyTurnedOn(String name) {
    return '$name የስክሪንሾት እገዳን አብርተዋል። የእርስ በርስ መልእክቶችን መቅዳት፣ ማስተላለፍ እና ማስቀመጥም ጠፍቷል።';
  }

  @override
  String chatShotsTheyTurnedOff(String name) {
    return '$name የስክሪንሾት እገዳን አጥፍተዋል';
  }

  @override
  String get roomShotsBlocked => 'Kryfo በዚህ ክፍል ባለ እያንዳንዱ ስልክ ላይ የክፍሉን ስክሪንሾቶች እና የማያ ቀረጻ ያግዳል፣ የእርስ በርስ መልእክቶችን መቅዳት፣ ማስተላለፍ ወይም ማስቀመጥንም።';

  @override
  String get roomShotsBlockedDesk => 'በዚህ ክፍል የእርስ በርስ መልእክቶችን መቅዳት፣ ማስተላለፍ እና ማስቀመጥ ጠፍቷል። የAndroid Kryfo ስክሪንሾቶቹን እና የማያ ቀረጻውንም ያግዳል።';

  @override
  String get roomShotsAlwaysOn => 'በክፍል ውስጥ ሁልጊዜ በርቷል፣ በእያንዳንዱ ስልክ ላይ';

  @override
  String get roomShotsAlwaysOnDesk => 'በክፍል ውስጥ ሁልጊዜ በርቷል፣ በAndroid Kryfo';

  @override
  String get homeShotsPerChat => 'የስክሪንሾት እገዳ አሁን በየውይይቱ ነው።';

  @override
  String get homeShotsTurnOnForAll => 'ለሁሉም ውይይቶችዎ ይብራ?';

  @override
  String get homeShotsTurnOn => 'ለሁሉም አብራ';

  @override
  String get homeShotsLeaveOff => 'እንደጠፉ ይተዉ';

  @override
  String get homeShotsTheySeeIt => 'Kryfo በሌላው ስልክ ላይም ያግዳቸዋል፣ የእርስ በርስ መልእክቶችን መቅዳት፣ ማስተላለፍ እና ማስቀመጥም ይጠፋል። እንዳበሩት ያያሉ።';

  @override
  String homeShotsTurnedOn(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kryfo አሁን በ$countString ውይይቶች ስክሪንሾቶችን ያግዳል',
      one: 'Kryfo አሁን በ$countString ውይይት ስክሪንሾቶችን ያግዳል',
    );
    return '$_temp0';
  }

  @override
  String get voiceDisguisedHere => 'በዚህ ውይይት ድምፅዎ ተቀይሯል';

  @override
  String get voiceSlideUpToLock => 'ለመቆለፍ ወደ ላይ ያንሸራትቱ';

  @override
  String get voiceStopRecording => 'መቅረጽ አቁም';

  @override
  String get voiceDeleteNote => 'የድምፅ ማስታወሻውን ሰርዝ';

  @override
  String get voiceDisguised => 'ተቀይሯል';

  @override
  String get voiceYourVoice => 'ድምፅዎ';

  @override
  String get voiceDisguiseThisNote => 'የዚህን ማስታወሻ ድምፅ ቀይር';

  @override
  String get voiceNotDisguised => 'የዚህ ማስታወሻ ድምፅ ሊቀየር አልቻለም፣ ስለዚህ አልተላከም';

  @override
  String get voiceNoRoom => 'በዚህ ስልክ ላይ በቂ ነጻ ቦታ የለም። ቦታ አስለቅቀው እንደገና ይሞክሩ።';

  @override
  String get voiceNoRoomDesk => 'በዚህ ኮምፒውተር ላይ በቂ ነጻ ቦታ የለም። ቦታ አስለቅቀው እንደገና ይሞክሩ።';

  @override
  String get voiceNoRoomNotSent => 'የዚህን ማስታወሻ ድምፅ ለመቀየር በቂ ነጻ ቦታ አልነበረም፣ ስለዚህ አልተላከም';

  @override
  String get voiceDisguising => 'ድምፅ በመቀየር ላይ';

  @override
  String get voiceLockedNotSent => 'የድምፅ ማስታወሻዎ ከመውጣቱ በፊት Kryfo ተቆልፏል፣ ስለዚህ አልተላከም';

  @override
  String get voiceNotSent => 'የድምፅ ማስታወሻዎ አልተላከም';

  @override
  String get settingsDisguiseByDefault => 'በነባሪ ድምፄን ቀይር';

  @override
  String get settingsDisguiseByDefaultHint => 'እያንዳንዱ ውይይት በምናሌው ሊቀይረው ይችላል';

  @override
  String get fileInstallerLine => 'ይህ የመተግበሪያ መጫኛ ነው። ከሚያምኗቸው ሰዎች የሚመጡ መተግበሪያዎችን ብቻ ይጫኑ።';

  @override
  String get fileAppInstaller => 'የመተግበሪያ መጫኛ';

  @override
  String get fileSaveToDevice => 'ወደ መሣሪያ አስቀምጥ';

  @override
  String get fileOpenHint => 'በሌላ መተግበሪያ ይከፈታል';

  @override
  String get fileSaved => 'ተቀምጧል';

  @override
  String fileSavedIn(String place) {
    return 'በ$place ተቀምጧል';
  }

  @override
  String get fileSavedUnchecked => 'ተቀምጧል፣ ግን Kryfo ቅጂውን ማረጋገጥ አልቻለም';

  @override
  String get fileNotSaved => 'ፋይሉን ማስቀመጥ አልተቻለም';

  @override
  String get fileNotSavedNoSpace => 'አልተቀመጠም፦ እዚያ በቂ ቦታ የለም';

  @override
  String fileTooBig(String size, String max) {
    return 'ይህ ፋይል $size ነው። ፋይሎች እስከ $max ሊሆኑ ይችላሉ።';
  }

  @override
  String get fileGoesAsItIs => 'ይህ ፋይል በትክክል እንዳለ ይሄዳል። Kryfo ፎቶዎችን፣ ቪዲዮዎችን፣ PDFን፣ የOffice እና OpenDocument ፋይሎችን እና ድምፅን ያጸዳል።';

  @override
  String get fileSomeGoAsTheyAre => 'ፎቶዎች፣ ቪዲዮዎች፣ ሰነዶች እና ድምፅ ይጸዳሉ። ሌሎች ፋይሎች እንዳሉ ይሄዳሉ።';

  @override
  String get voiceStoppedAtLimit => 'የድምፅ ማስታወሻዎች በ30 ደቂቃ ይቆማሉ። ያዳምጡት፣ ከዚያ ይላኩት።';

  @override
  String get gettingMessagesHelperBody => 'አገልጋዩ የIP አድራሻዎን እና መልእክቶች የሚመጡበትን ጊዜ ያያል።\nምን እንደሚሉ በጭራሽ። ፈጣን እና ቀላል።';

  @override
  String get gettingMessagesHelperUseOnion => 'ወደ ግላዊ ይቀይሩ';

  @override
  String get gettingMessagesHelperSetUp => 'አዘጋጅ';

  @override
  String get gettingMessagesHelperNote => 'የሐሰት ማንቂያዎች ይደባለቃሉ፣ ይህም የአጋዡ አገልጋይ እውነተኛ መልእክቶች መቼ እንደሚደርሱ እንዲለይ ያከብደዋል። የራስዎ አጋዥ አገልጋይ አድራሻውን ለአስተላላፊያችን ይነግራል። የተደበቁ ውይይቶች፣ ከመጀመሪያዎቹ ጥቂቶች በኋላ ያሉ ክፍሎች፣ እና አልፎ አልፎ አንድ ተራ እውቂያ፣ ከአምስት ወር አንድ ወር ገደማ፣ Kryfo አሁንም በየ15 ደቂቃው የሚያደርገውን ፍተሻ ይጠብቃሉ።';

  @override
  String get gettingMessagesHelperOnionOnly => 'ግላዊ ያስፈልገዋል';

  @override
  String get gettingMessagesHelperChecking => 'በማረጋገጥ ላይ…';

  @override
  String get gettingMessagesHelperRelayNotYet => 'አስተላላፊያችን ይህን ገና አያቀርብም';

  @override
  String get helperSheetNeedTitle => 'አጋዥ መተግበሪያ ያስፈልግዎታል';

  @override
  String get helperSheetNeedLine => 'አጋዥ መተግበሪያ ለሁሉም መተግበሪያዎችዎ አንድ ቀላል ግንኙነት ይይዛል፣ አንድ ነገር ሲመጣም Kryfoን ያነቃል። ማንኛውም የUnifiedPush አጋዥ ይሠራል፣ ntfy ጥሩ መነሻ ነው።';

  @override
  String get helperSheetGetNtfy => 'ntfy ያግኙ';

  @override
  String get helperSheetOtherApps => 'ሌሎች አጋዥ መተግበሪያዎች';

  @override
  String get helperSheetPickTitle => 'አጋዥ መተግበሪያ ይምረጡ';

  @override
  String get helperSheetPickLine => 'Kryfo መተግበሪያውን እንዲያነቃ ብቻ ይጠይቀዋል። መልእክቶችዎ በእሱ በኩል በጭራሽ አያልፉም።';

  @override
  String helperSheetSetUp(Object name) {
    return '$name ተዘጋጅቷል';
  }

  @override
  String helperSheetNoAnswer(Object name) {
    return '$name አልመለሰም። እንደገና ይሞክሩ።';
  }

  @override
  String get homeHelperGoneTitle => 'አጋዥ መተግበሪያዎ የለም';

  @override
  String get homeHelperGoneLine => 'ሌላ መንገድ እስኪመርጡ ድረስ Kryfo በየ15 ደቂቃው ይፈትሻል።';

  @override
  String get homeHelperGoneChoose => 'ሌላ መንገድ ይምረጡ';

  @override
  String get homeHelperRelayTitle => 'አስተላላፊው Kryfoን ማንቃት አቁሟል';

  @override
  String get gettingMessagesHelperRefused => 'አስተላላፊያችን በአሁኑ ጊዜ የዚህን ስልክ አንዳንድ ምዝገባዎች አይቀበልም። እነዚያ ውይይቶች በየ15 ደቂቃው ፍተሻ ይደርሳሉ፣ Kryfoም መሞከሩን ይቀጥላል። ሌላ አጋዥ መተግበሪያ ወይም አገልጋይ መምረጥም ሊረዳ ይችላል።';

  @override
  String albumLabel(Object count) {
    return 'አልበም፣ $count ንጥሎች';
  }

  @override
  String albumCounter(Object at, Object total) {
    return '$at ከ$total';
  }

  @override
  String albumMore(Object count) {
    return '$count ተጨማሪ';
  }

  @override
  String get albumOnItsWay => 'በመንገድ ላይ';

  @override
  String get albumQuoted => 'አልበም';

  @override
  String get albumUnsendTitle => 'ይህን አልበም ይመልሱ?';

  @override
  String get mediaSendAddMore => 'ተጨማሪ አክል';

  @override
  String get mediaSendRemove => 'አስወግድ';

  @override
  String get mediaSendProtect => 'ከስክሪንሾት ጠብቅ';

  @override
  String get mediaSendProtectedOn => 'ተጠብቋል · ስክሪንሾቶች ታግደዋል';

  @override
  String mediaSendUpTo(Object count) {
    return 'በአንድ ጊዜ እስከ $count';
  }

  @override
  String get mediaSendVideo => 'ቪዲዮ ላክ';

  @override
  String get requestSenderMediaLater => 'ሁለታችሁንም ደህንነታችሁን ለመጠበቅ ፎቶዎች እና ፋይሎች የሚከፈቱት ከተቀበሉዎት በኋላ ነው።';

  @override
  String get requestReceiverMediaLater => 'ደህንነትዎን ለመጠበቅ ፎቶዎች እና ፋይሎች የሚከፈቱት እርስዎ ከተቀበሏቸው በኋላ ነው።';

  @override
  String get groupEndedYou => 'ይህን ቡድን አብቅተዋል';

  @override
  String groupEndedBy(Object name) {
    return '$name ይህን ቡድን አብቅተዋል';
  }

  @override
  String get groupEndedBar => 'ይህ ቡድን አብቅቷል';

  @override
  String get groupInfoEndGroup => 'ቡድኑን አብቃ';

  @override
  String get groupInfoEndThisGroup => 'ይህን ቡድን ለሁሉም ያብቁ?';

  @override
  String get groupInfoEndGroupLine => 'ለሁሉም ይሰረዛል፦ መልእክቶቹ እና ሚዲያው ከእያንዳንዱ የተዘመነ አባል ስልክ ይወገዳሉ።';

  @override
  String get groupInfoEndGroupLineDesk => 'ለሁሉም ይሰረዛል፦ መልእክቶቹ እና ሚዲያው ከእያንዳንዱ የተዘመነ አባል መሣሪያ ይወገዳሉ።';

  @override
  String get groupInfoDeleteGroup => 'ቡድኑን ሰርዝ';

  @override
  String get groupInfoDeleteThisGroup => 'ይህን ቡድን ይሰርዙ?';

  @override
  String get groupInfoDeleteGroupLine => 'ያበቃው ቡድን ከውይይት ዝርዝርዎ ይወጣል።';

  @override
  String get groupEndedOldNotice => 'ይህን ቡድን አብቅቻለሁ፣ ስለዚህ ማንም እዚህ ከአሁን በኋላ መላክ አይችልም። እንዳበቃ ለማየት Kryfoን ያዘምኑ።';

  @override
  String get groupInfoEndGroupDetail => 'Kryfo ዝማኔው ካለው እያንዳንዱ አባል ስልክ ያስወግደዋል።';

  @override
  String get groupInfoEndGroupDetailDesk => 'Kryfo ዝማኔው ካለው እያንዳንዱ አባል መሣሪያ ያስወግደዋል።';

  @override
  String get translateAction => 'ተርጉም';

  @override
  String get translateShowOriginal => 'ዋናውን አሳይ';

  @override
  String translateBarTo(Object language) {
    return 'ወደ $language ተርጉም';
  }

  @override
  String get translateBarMore => 'የትርጉም አማራጮች';

  @override
  String translateBarNever(Object language) {
    return 'ለ$language በጭራሽ አታቅርብ';
  }

  @override
  String get translateBarHide => 'በዚህ ውይይት ደብቅ';

  @override
  String get translateWorking => 'በመተርጎም ላይ…';

  @override
  String get translateFailed => 'መተርጎም አልተቻለም';

  @override
  String translateNotAvailable(String language) {
    return 'ለ$language ትርጉም ገና አይገኝም';
  }

  @override
  String translateFrom(Object language) {
    return 'ከ$language የተተረጎመ';
  }

  @override
  String get translateViaEnglish => 'በእንግሊዝኛ በኩል የተተረጎመ';

  @override
  String get translateLangZh => 'ቻይንኛ';

  @override
  String translatePackTitle(Object language) {
    return '$languageን በዚህ ስልክ ላይ ይተርጉሙ';
  }

  @override
  String translatePackTitleDesk(Object language) {
    return '$languageን በዚህ ኮምፒውተር ላይ ይተርጉሙ';
  }

  @override
  String translatePackLine(Object language, Object size) {
    return 'መልእክቶች በዚህ ስልክ ላይ ይተረጎማሉ፣ በጭራሽም አይወጡም። ለዚህ የ$language የቋንቋ ጥቅል ያስፈልጋል፣ ወደ $size ገደማ፣ በTor አንድ ጊዜ የሚወርድ።';
  }

  @override
  String translatePackLineDesk(Object language, Object size) {
    return 'መልእክቶች በዚህ ኮምፒውተር ላይ ይተረጎማሉ፣ በጭራሽም አይወጡም። ለዚህ የ$language የቋንቋ ጥቅል ያስፈልጋል፣ ወደ $size ገደማ፣ በTor አንድ ጊዜ የሚወርድ።';
  }

  @override
  String translatePackLineFast(Object language, Object size) {
    return 'መልእክቶች በዚህ ስልክ ላይ ይተረጎማሉ፣ በጭራሽም አይወጡም። ለዚህ የ$language የቋንቋ ጥቅል ያስፈልጋል፣ ወደ $size ገደማ፣ ከአገልጋያችን አንድ ጊዜ የሚወርድ።';
  }

  @override
  String translatePackLineFastDesk(Object language, Object size) {
    return 'መልእክቶች በዚህ ኮምፒውተር ላይ ይተረጎማሉ፣ በጭራሽም አይወጡም። ለዚህ የ$language የቋንቋ ጥቅል ያስፈልጋል፣ ወደ $size ገደማ፣ ከአገልጋያችን አንድ ጊዜ የሚወርድ።';
  }

  @override
  String get translatePackNoLib => 'በዚህ ስልክ ላይ ትርጉም አይሠራም።';

  @override
  String get translatePackNoLibDesk => 'በዚህ ኮምፒውተር ላይ ትርጉም አይሠራም።';

  @override
  String translateDownload(Object size) {
    return 'አውርድ · ወደ $size ገደማ';
  }

  @override
  String get translateDownloadAnyway => 'ቢሆንም አሁን አውርድ';

  @override
  String get translateResume => 'ማውረዱን ቀጥል';

  @override
  String translateProgress(Object done, Object total) {
    return '$done ከ$total';
  }

  @override
  String get translateFinishing => 'ፋይሎቹን በማረጋገጥ ላይ…';

  @override
  String translateInstalled(Object size) {
    return 'በዚህ ስልክ ላይ · $size';
  }

  @override
  String translateInstalledDesk(Object size) {
    return 'በዚህ ኮምፒውተር ላይ · $size';
  }

  @override
  String get translateNeedsWifi => 'Wi-Fi ብቻ በርቷል፣ ይህ ስልክ ደግሞ Wi-Fi ላይ አይደለም።';

  @override
  String get translateNeedsWifiDesk => 'Wi-Fi ብቻ በርቷል፣ ይህ ኮምፒውተር ደግሞ Wi-Fi ላይ አይደለም።';

  @override
  String get translateFailNoTor => 'Tor ገና አልተገናኘም። ሲገናኝ እንደገና ይሞክሩ።';

  @override
  String get translateFailNetwork => 'ማውረዱ ቆሟል። እንደገና ይሞክሩ፣ ካቆመበት ይቀጥላል።';

  @override
  String get translateFailBadFile => 'አንድ ፋይል Kryfo ከሚጠብቀው ጋር አልተዛመደም፣ ስለዚህ ተጥሏል። እንደገና ይሞክሩ።';

  @override
  String get translateFailNoEngine => 'በዚህ ስልክ ላይ የቋንቋ ጥቅሎች ሊወርዱ አይችሉም።';

  @override
  String get translateFailNoEngineDesk => 'በዚህ ኮምፒውተር ላይ የቋንቋ ጥቅሎች ሊወርዱ አይችሉም።';

  @override
  String translatePaused(Object size) {
    return 'ቆሟል · እስካሁን $size';
  }

  @override
  String get translateSettingsTitle => 'ትርጉም';

  @override
  String get translateSettingsRow => 'መልእክቶችን ተርጉም';

  @override
  String get translateSettingsHint => 'በዚህ ስልክ ላይ፣ በአገልጋይ በጭራሽ';

  @override
  String get translateSettingsHintDesk => 'በዚህ ኮምፒውተር ላይ፣ በአገልጋይ በጭራሽ';

  @override
  String get translatePacksSection => 'የቋንቋ ጥቅሎች';

  @override
  String translateNotDownloaded(Object size) {
    return 'አልወረደም · ወደ $size ገደማ';
  }

  @override
  String get translateDownloading => 'በTor በማውረድ ላይ';

  @override
  String get translateDownloadingFast => 'በማውረድ ላይ...';

  @override
  String get translateLanguagesSection => 'ቋንቋዎች';

  @override
  String get translateMyLanguages => 'የማነባቸው ቋንቋዎች';

  @override
  String get translateMyLanguagesHint => 'በእነዚህ ያሉ መልእክቶች ለትርጉም አይቀርቡም።';

  @override
  String get translateInto => 'ተርጉም ወደ';

  @override
  String get translateAppLanguage => 'የመተግበሪያው ቋንቋ';

  @override
  String get translateBehaviourSection => 'ማውረዶች እና ውይይቶች';

  @override
  String get translateAutoDefault => 'ውይይቶችን በራስ-ሰር ተርጉም';

  @override
  String get translateAutoDefaultHint => 'ራስዎ ላላዘጋጇቸው ውይይቶች። እያንዳንዱ ውይይት ሊያበራው ወይም ሊያጠፋው ይችላል።';

  @override
  String get translateWifiOnly => 'ጥቅሎችን በWi-Fi ብቻ አውርድ';

  @override
  String get translatePrivacyTitle => 'ግላዊ የሚቆየው';

  @override
  String get translatePrivacyNote => 'ትርጉም የሚከናወነው በዚህ ስልክ ላይ ነው። ምንም መልእክት ለትርጉም ወደየትም በጭራሽ አይላክም። ጥቅል ማውረድ ለአስተናጋጁ የትኛው ጥቅል እንደሆነ ይነግረዋል። በTor ስለሚመጣ አስተናጋጁ ማን እንደጠየቀ አያውቅም።';

  @override
  String get translatePrivacyNoteDesk => 'ትርጉም የሚከናወነው በዚህ ኮምፒውተር ላይ ነው። ምንም መልእክት ለትርጉም ወደየትም በጭራሽ አይላክም። ጥቅል ማውረድ ለአስተናጋጁ የትኛው ጥቅል እንደሆነ ይነግረዋል። በTor ስለሚመጣ አስተናጋጁ ማን እንደጠየቀ አያውቅም።';

  @override
  String get translatePrivacyNoteFast => 'ትርጉም የሚከናወነው በዚህ ስልክ ላይ ነው። ምንም መልእክት ለትርጉም ወደየትም በጭራሽ አይላክም። ጥቅል ማውረድ ለአስተናጋጁ የትኛው ጥቅል እንደሆነ ይነግረዋል። በፈጣን ላይ በቀጥታ ከአገልጋያችን ይመጣል። የትኛው ጥቅል እንደሆነ እናያለን፣ ምንም መዝገብ አንይዝም።';

  @override
  String get translatePrivacyNoteFastDesk => 'ትርጉም የሚከናወነው በዚህ ኮምፒውተር ላይ ነው። ምንም መልእክት ለትርጉም ወደየትም በጭራሽ አይላክም። ጥቅል ማውረድ ለአስተናጋጁ የትኛው ጥቅል እንደሆነ ይነግረዋል። በፈጣን ላይ በቀጥታ ከአገልጋያችን ይመጣል። የትኛው ጥቅል እንደሆነ እናያለን፣ ምንም መዝገብ አንይዝም።';

  @override
  String get translateAutoInChat => 'በራስ-ሰር ተርጉም';

  @override
  String get translateAutoInChatHint => 'በሌሎች ቋንቋዎች ያሉ መልእክቶች ተተርጉመው ይታያሉ። ዋናው በአንድ መታ ይገኛል።';

  @override
  String get translateAlwaysChat => 'ይህን ውይይት ሁልጊዜ ተርጉም';

  @override
  String translateNeverDone(Object language) {
    return 'በ$language ያሉ መልእክቶች እንዳሉ ይቆያሉ';
  }

  @override
  String get translateUndo => 'ቀልብስ';

  @override
  String get translateNeverSection => 'በጭራሽ የማይቀርቡ';

  @override
  String get translateOfferAllAgain => 'ሁሉንም እንደገና አቅርብ';

  @override
  String get translateOfferAgain => 'እንደገና አቅርብ';

  @override
  String get translateOnHint => 'በሌሎች ቋንቋዎች ካሉ መልእክቶች ስር ይቀርባል';

  @override
  String get translatePrivacyKept => 'ትርጉሞች ከውይይታቸው ጋር በዚህ ስልክ ላይ ተመስጥረው ይቀመጣሉ፣ ከእሱም ጋር ይሰረዛሉ።';

  @override
  String get translatePrivacyKeptDesk => 'ትርጉሞች ከውይይታቸው ጋር በዚህ ኮምፒውተር ላይ ተመስጥረው ይቀመጣሉ፣ ከእሱም ጋር ይሰረዛሉ።';

  @override
  String get translateOffDeletes => 'ይህን ማጥፋት የተቀመጡ ትርጉሞችን ይሰርዛል።';

  @override
  String get bridgesNoneUntilOnion => 'Onion እስኪበራ ድረስ የለም';

  @override
  String get bridgesRelayThisNetworkSees => 'Tor በታገደበት ፈጣን ያልፋል፣ ግን ይህ አውታረ መረብ ከKryfo ጋር እንደሚገናኙ ማየት ይችላል።';

  @override
  String get settingsLicences => 'ፈቃዶች';

  @override
  String get settingsLicencesValue => 'Kryfo የተገነባበት';

  @override
  String get licencesKryfoLine => 'Kryfo በGNU General Public License ስሪት 3 ወይም ከዚያ በኋላ ስር ነጻ ሶፍትዌር ነው። ማንኛውም ሰው ኮዱን ማንበብ፣ መቀየር እና ማጋራት ይችላል።';

  @override
  String get licencesSourceCode => 'የምንጭ ኮድ';

  @override
  String get licencesSignalTitle => 'የSignal ፕሮቶኮል';

  @override
  String licencesSignalLine(String version) {
    return 'Kryfo በSignal የተሠራውን libsignal $versionን በGNU Affero General Public License ስሪት 3 ስር ያካትታል። የምንጭ ኮዱ በgithub.com/signalapp/libsignal እና ከእያንዳንዱ የKryfo ልቀት አጠገብ ይገኛል።';
  }

  @override
  String get licencesAgplText => 'GNU AGPL 3.0፣ ሙሉ ጽሑፍ';

  @override
  String get licencesSignalSource => 'የlibsignal የምንጭ ኮድ';

  @override
  String get licencesParts => 'የክፍት ምንጭ ክፍሎች';

  @override
  String get licencesInSignal => 'በSignal ቤተ መጽሐፍት ውስጥ';

  @override
  String get licencesInApp => 'በመተግበሪያው ውስጥ';

  @override
  String licencesPartCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ክፍሎች',
      one: '$countString ክፍል',
    );
    return '$_temp0';
  }

  @override
  String get licencesGplText => 'GNU GPL 3.0፣ ሙሉ ጽሑፍ';

  @override
  String get licencesInEngine => 'በአውታረ መረብ ሞተሩ ውስጥ';

  @override
  String get licencesLoadFailed => 'መጫን አልተቻለም';

  @override
  String get licencesInVoice => 'በድምፅ ወደ ጽሑፍ ውስጥ';

  @override
  String get licencesInTranslation => 'በመልእክት ትርጉም ውስጥ';

  @override
  String get settingsCopyLinkHint => 'ሊንክ ቅዳ';

  @override
  String get motionNoRelayYet => 'ገና አስተላላፊ የለም';

  @override
  String get motionTheRouteIsUp => 'መንገዱ ተዘርግቷል';

  @override
  String get motionMessagesGoOnceARelay => 'በዚህ መንገድ አንድ አስተላላፊ እንደመለሰ መልእክቶች ይወጣሉ።';

  @override
  String get motionOffline => 'ከመስመር ውጪ';

  @override
  String get motionNoNetwork => 'አውታረ መረብ የለም';

  @override
  String get motionTorPicksUpAgain => 'ያለ አውታረ መረብ ምንም አይወጣም። አውታረ መረብ ሲመለስ Tor እንደገና ይቀጥላል።';

  @override
  String deliveryModeStateLast(String state, Object last) {
    return '$state · $last';
  }

  @override
  String homeWaitingState(int count, String state) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count በመጠበቅ ላይ · $state',
    );
    return '$_temp0';
  }

  @override
  String get settingsIconAndNotifications => 'አዶ እና ማሳወቂያዎች';

  @override
  String iconSettingsValue(String icon) {
    return '$icon፣ ቀላል ማሳወቂያዎች';
  }

  @override
  String get iconSectionTitle => 'የመተግበሪያ አዶ';

  @override
  String get iconHint => 'የመነሻ ማያዎ እና የመተግበሪያ ዝርዝርዎ በKryfo ምትክ ይህን አዶ እና ስም ያሳያሉ።';

  @override
  String get iconHintKryfo => 'ለመነሻ ማያዎ እና ለመተግበሪያ ዝርዝርዎ የተለመደ አዶ እና ስም ይምረጡ።';

  @override
  String get iconWhatChanges => 'ይህ የሚቀይረው';

  @override
  String iconConfirmTitle(String name) {
    return 'አዶውን ወደ $name ይቀይሩ?';
  }

  @override
  String iconConfirmLine(String name) {
    return 'Kryfo ተዘግቶ እንደገና ይከፈታል። አዶው ከመነሻ ማያዎ ከጠፋ በመተግበሪያዎችዎ ውስጥ $nameን አግኝተው እንደገና ያስቀምጡት።';
  }

  @override
  String get iconConfirmButton => 'አዶ ቀይር';

  @override
  String get iconNoPinLine => 'መታ የሚያደርገው ማንኛውም ሰው Kryfoን ያያል። በምትኩ የPIN ሰሌዳ እንዲያዩ የመተግበሪያ PIN ያዘጋጁ።';

  @override
  String get iconSetPin => 'PIN ያዘጋጁ';

  @override
  String iconChanged(String name) {
    return 'አዶው ወደ $name ተቀይሯል';
  }

  @override
  String iconPreviewLabel(String name) {
    return 'የመነሻ ማያዎ $nameን ያሳያል';
  }

  @override
  String iconButtonLabel(String name) {
    return '$name፣ የመተግበሪያ አዶ';
  }

  @override
  String get notifShowAll => 'ስም እና መልእክት';

  @override
  String get notifShowNew => '«አዲስ መልእክት» ብቻ';

  @override
  String get notifShowPlain => 'ቀላል';

  @override
  String get notifPlainHint => 'ስም የለም፣ መልእክት የለም፣ የKryfo ቀለሞች የሉም። ገለልተኛ አዶ እና አንድ መስመር።';

  @override
  String get notifPlainLine => 'አዲስ ነገር';

  @override
  String get notifPlainChannel => 'ማንቂያዎች';

  @override
  String get notifHeaderLimit => 'የእያንዳንዱ ማሳወቂያ አናት አሁንም Kryfo ይላል። Android መተግበሪያዎች ይህን እንዲቀይሩ አይፈቅድም።';

  @override
  String get gettingMessagesWhatShows => 'ማሳወቂያዎች የሚያሳዩት';

  @override
  String get iconSheetChangesTitle => 'የሚቀየረው';

  @override
  String get iconSheetChanges => 'በመነሻ ማያዎ፣ በመተግበሪያ ዝርዝርዎ፣ በማጋሪያ ምናሌው እና በመተግበሪያ መቀየሪያው ያለው አዶ እና ስም። በቀላል፣ ማሳወቂያዎች የሚያሳዩትም።';

  @override
  String get iconSheetStaysTitle => 'Kryfo ሆኖ የሚቀረው';

  @override
  String get iconSheetStays => 'የእያንዳንዱ ማሳወቂያ የላይኛው መስመር፣ የስልክዎ ቅንብሮች እና የባትሪ ገጾች፣ የመተግበሪያ መደብሩ፣ እና አንድ ሰው ሲከፍተው Kryfo ራሱ።';

  @override
  String get iconSheetGlance => 'የመነሻ ማያን በጨረፍታ ለሚያይ ይቋቋማል። የስልክዎን ቅንብሮች ከሚመረምር ሰው Kryfoን አይደብቅም።';

  @override
  String get iconSheetPrivateSpace => 'ስልክዎ መተግበሪያዎችን የሚደብቅበት የራሱ መንገድ ሊኖረው ይችላል፦ በቅንብሮቹ ውስጥ private space።';

  @override
  String get iconSheetSecureFolder => 'ስልክዎ መተግበሪያዎችን የሚደብቅበት የራሱ መንገድ ሊኖረው ይችላል፦ በቅንብሮቹ ውስጥ Secure Folder።';

  @override
  String get iconSheetXiaomi => 'ስልክዎ መተግበሪያዎችን የሚደብቅበት የራሱ መንገድ ሊኖረው ይችላል፦ በቅንብሮቹ ውስጥ hidden apps።';

  @override
  String get androidIconNotes => 'ማስታወሻዎች';

  @override
  String get androidIconWeather => 'የአየር ሁኔታ';

  @override
  String get androidIconTasks => 'ተግባራት';

  @override
  String get androidIconNews => 'ዜና';

  @override
  String get androidServiceTitlePlain => 'ንቁ';

  @override
  String get lockStateUnlockPlain => 'ክፈት';

  @override
  String get iconSheetSaves => 'ቀላል አዶ በርቶ እያለ አዲስ ፎቶዎች፣ ቪዲዮዎች እና ፋይሎች በተራ ስሞች በስልክዎ የተለመዱ አቃፊዎች ይቀመጣሉ። ከዚህ በፊት የተቀመጠው ባለበት ይቆያል።';

  @override
  String get deliveryModeGooglePush => 'Google ፑሽ';

  @override
  String get deliveryModeGoogle => 'Google';

  @override
  String get notificationsLead => 'አዲስ መልእክቶች እንዴት ወደዚህ ስልክ እንደሚደርሱ፣ እንዴት እንደሚጮሁ እና ምን እንደሚያሳዩ። በፈለጉ ጊዜ መቀየር ይችላሉ።';

  @override
  String get notificationsLeadDesk => 'አዲስ መልእክቶች እንዴት ወደዚህ ኮምፒውተር እንደሚደርሱ፣ እንዴት እንደሚጮሁ እና ምን እንደሚያሳዩ። በፈለጉ ጊዜ መቀየር ይችላሉ።';

  @override
  String get notificationsHowTheyReachYou => 'መልእክቶች እንዴት እንደሚደርሱዎት';

  @override
  String get notificationsRecommended => 'የሚመከር';

  @override
  String get notificationsGoogleBody => 'Google ስልክዎ መቼ እንደሚነቃ ያያል።\nማን እንደጻፈ ወይም ምን እንደተባለ በጭራሽ።\nፈጣን እና ባትሪ ቆጣቢ።';

  @override
  String get notificationsGoogleOnFast => 'በፈጣን ላይ ስልክዎን ሲያነቁ አገልጋዮቻችን የIP አድራሻዎን ያያሉ፣ ግን በጭራሽ አናስቀምጠውም።';

  @override
  String get notificationsGoogleStarting => 'በማብራት ላይ…';

  @override
  String get notificationsGoogleNoStart => 'Google ፑሽ መጀመር አልቻለም። ግንኙነቱን አረጋግጠው እንደገና ይሞክሩ።';

  @override
  String get notificationsGoogleNote => 'የሐሰት ማንቂያዎች ይደባለቃሉ፣ ይህም Google እውነተኛ መልእክቶች መቼ እንደሚደርሱ እንዲለይ ያከብደዋል። አስተላላፊያችን የሚያከማቸው ሊያገናኛቸው የማይችላቸውን አድራሻዎች ብቻ ነው። የፑሽ አገልግሎቱ በሁለተኛው አገልጋያችን ላይ ይሠራል። ሁለቱ አገልጋዮች አብረው ሊያገናኟቸው ይችሉ ነበር፣ በGoogle እርዳታ ደግሞ ከGoogle መለያዎ ጋር። አንዱን መያዝ በቂ አይደለም፣ ግን ሁለቱንም የምናስተዳድረው እኛ ስለሆንን እኛ እንችል ነበር። ይህ ለእርስዎ አስፈላጊ ከሆነ ሌላ መንገድ ይምረጡ። የተደበቁ ውይይቶች፣ ከመጀመሪያዎቹ ጥቂቶች በኋላ ያሉ ክፍሎች፣ እና አልፎ አልፎ አንድ ተራ እውቂያ፣ ከአምስት ወር አንድ ወር ገደማ፣ Kryfo አሁንም በየ15 ደቂቃው የሚያደርገውን ፍተሻ ይጠብቃሉ።';

  @override
  String get notificationsGoogleRefused => 'አስተላላፊያችን በአሁኑ ጊዜ የዚህን ስልክ አንዳንድ ምዝገባዎች አይቀበልም። እነዚያ ውይይቶች በየ15 ደቂቃው ፍተሻ ይደርሳሉ፣ Kryfoም መሞከሩን ይቀጥላል።';

  @override
  String get notificationsSoundAndVibration => 'ድምፅ እና ንዝረት';

  @override
  String get notificationsSoundHint => 'በAndroid የራሱ ቅንብሮች ውስጥ ይዘጋጃል';

  @override
  String get notificationsEachShows => 'እያንዳንዱ ማሳወቂያ የሚያሳየው';

  @override
  String get notificationsBatteryTips => 'የባትሪ ምክሮች';

  @override
  String get notificationsBatteryAllowed => 'ተፈቅዷል';

  @override
  String get notificationsBatteryNotYet => 'አልተፈቀደም';

  @override
  String get notificationsMakerSwitch => 'የስልክዎ አምራች ማብሪያ';

  @override
  String get onboardingHowYourMessages => 'መልእክቶችዎ እንዴት *እንደሚጓዙ*።';

  @override
  String get onboardingRouteLead => 'በቅንብሮች ውስጥ በማንኛውም ጊዜ መቀየር ይችላሉ።';

  @override
  String get onboardingRoutePrivateCost => 'በTor። አንድ መልእክት ጥቂት ሰከንዶች ይወስዳል።';

  @override
  String get onboardingRoutePrivateGain => 'ማንም የIP አድራሻዎን አያውቅም፣ አገልጋዮቻችንም ቢሆኑ።';

  @override
  String get onboardingRouteFastCost => 'ተገናኝተው እያሉ አገልጋዮቻችን የIP አድራሻዎን ያያሉ።\nአውታረ መረብዎ Kryfoን እንደሚጠቀሙ ማየት ይችላል።';

  @override
  String get onboardingRouteFastGain => 'Torን ያልፋል፦ ፈጣን እና ባትሪ ቆጣቢ።';

  @override
  String get onboardingRouteBlockedLead => 'Kryfo በTor ላይ ይቆያል፣ ሲያስፈልግ በድልድይ በኩል።\nካስፈለገዎት ፈጣን በቅንብሮች ውስጥ አለ።';

  @override
  String get onboardingRouteBlockedGain => 'እገዳዎችን የሚያልፍበትን መንገድ በራሱ ያገኛል።';

  @override
  String get onboardingDeliveryHeadline => 'መልእክቶች መቼ *እንደሚደርሱ*።';

  @override
  String get onboardingDeliveryLead => 'በማሳወቂያዎች ውስጥ በማንኛውም ጊዜ ይህን መቀየር ይችላሉ።';

  @override
  String get homeGoogleTitle => 'Google ፑሽ መጥቷል';

  @override
  String get homeGoogleLine => 'ፈጣን እና ባትሪ ቆጣቢ። Google ስልክዎ መቼ እንደሚነቃ ማየት ይችላል፣ ማን እንደጻፈ ወይም ምን እንደተባለ በጭራሽ።';

  @override
  String get homeGoogleUse => 'ይጠቀሙበት';

  @override
  String get homeGoogleOn => 'Google ፑሽ በርቷል';

  @override
  String get homeGoogleGoneTitle => 'Google ፑሽ አይገኝም';

  @override
  String get appNotificationsLink => 'ማሳወቂያዎች →';

  @override
  String devGooglePushes(int got, int low) {
    return 'የGoogle ፑሾች $got · የተቀነሱ $low';
  }

  @override
  String get passFieldLabel => 'የይለፍ ሐረግ';

  @override
  String get padUseLetters => 'ፊደላትን ተጠቀም';

  @override
  String get padUseDigits => 'አሃዞችን ተጠቀም';

  @override
  String get passWeak => 'ደካማ';

  @override
  String get passFair => 'መካከለኛ';

  @override
  String get passStrong => 'ጠንካራ';

  @override
  String passStrengthIs(Object level) {
    return 'ጥንካሬ፦ $level';
  }

  @override
  String get lockKeyBusy => 'የስልኩ የደህንነት ቺፕ ተጠምዷል። ትንሽ ቆይተው እንደገና ይሞክሩ።';

  @override
  String get lockKeyLocked => 'ስልክዎን በራሱ PIN አንድ ጊዜ ይክፈቱ፣ ከዚያ እንደገና ይሞክሩ።';

  @override
  String get lockKeyWaiting => 'አሁንም ከስልኩ የደህንነት ቺፕ ጋር በማረጋገጥ ላይ';

  @override
  String get lockKeyLost => 'ይህ ስልክ PINዎችዎን የሚያረጋግጠውን ቁልፍ አጥቷል፣ ስለዚህ አንዳንድ PINዎች ላይከፍቱ ይችላሉ። Kryfoን ዳግም አስጀምረው ምትኬ መመለስ ይቻላል።';

  @override
  String get lockKeyReset => 'Kryfoን ዳግም አስጀምር';

  @override
  String get lockKeyResetTitle => 'Kryfoን ዳግም ያስጀምሩ?';

  @override
  String get lockKeyResetLine => 'በዚህ ስልክ ላይ በKryfo ያለው ሁሉ ይሰረዛል፣ Kryfoም ይዘጋል። ከዚያ ምትኬ መመለስ ይችላሉ። የተደበቁ ውይይቶች የሚመለሱት ክፍት እያሉ ከተሠራ ምትኬ ብቻ ነው።';

  @override
  String get lockKeyResetSureTitle => 'ይህ ሊቀለበስ አይችልም';

  @override
  String get lockKeyResetSureLine => 'በዚህ ስልክ ላይ በKryfo ያሉ ሁሉም ውይይቶች፣ ቁልፎች እና ቅንብሮች አሁን ይጠፋሉ።';

  @override
  String get lockKeyResetSure => 'ሁሉንም ሰርዝ';

  @override
  String get flowVaultPassLine => 'ቢያንስ 12 ቁምፊዎች። የስልኩ ቁልፍ ሰሌዳ የሚተይቡትን ያያል፣ ስለዚህ ቃላትን የማይማር ወይም የማያመሳስል ይጠቀሙ።';

  @override
  String get flowVaultPassLineDesk => 'ቢያንስ 12 ቁምፊዎች። ሌላ ቦታ የማይጠቀሙበትን ይምረጡ።';

  @override
  String get flowVaultPassAgain => 'ያው የይለፍ ሐረግ እንደገና';

  @override
  String get cardTitle => 'የደህንነት ዝማኔውን ያጠናቅቁ';

  @override
  String get cardLine => 'ሌሎች PINዎችን የሚጠቀሙ ከሆነ እዚህ አንድ ጊዜ ይተይቧቸው።';

  @override
  String get cardType => 'PIN ይተይቡ';

  @override
  String get cardAnswer => 'ተጠናቋል። ሌላ ይተይቡ፣ ወይም ሲጨርሱ ተጠናቋል የሚለውን መታ ያድርጉ።';

  @override
  String get keyLine => 'PINዎችዎ የሚሠሩት በዚህ ስልክ ላይ ብቻ ነው። ስልኩ እነሱን የሚያረጋግጠውን ቁልፍ ቢያጣ Kryfoን ዳግም አስጀምረው ምትኬ መመለስ ይኖርብዎታል። የተደበቁ ውይይቶች የሚመለሱት ክፍት እያሉ ከተሠራ ምትኬ ብቻ ነው።';

  @override
  String get keyLineUnlocked => 'PINዎችዎ የሚሠሩት በዚህ ስልክ ላይ ብቻ ነው፣ እሱም ሲከፈት ብቻ። ስልኩ እነሱን የሚያረጋግጠውን ቁልፍ ቢያጣ Kryfoን ዳግም አስጀምረው ምትኬ መመለስ ይኖርብዎታል። የተደበቁ ውይይቶች የሚመለሱት ክፍት እያሉ ከተሠራ ምትኬ ብቻ ነው።';

  @override
  String get keyLineScreenLock => 'ስልኩ ሲቆለፍ ይህ ጥበቃ እንዲቆይ በስልክዎ ላይ የማያ መቆለፊያ ያዘጋጁ።';

  @override
  String get fileServerTryLater => 'የፋይል አገልጋዩ ለጊዜው ሞልቷል። ትንሽ ቆይተው እንደገና ይሞክሩ።';

  @override
  String fileTooBigUntilUpdate(String size, String max) {
    return 'ይህ ፋይል $size ነው። በዚህ ውይይት ያለ ሁሉ Kryfoን እስኪያዘምን ድረስ ይህ ውይይት እስከ $max ያሉ ፋይሎችን ይቀበላል።';
  }

  @override
  String fileOverUntilUpdate(String max) {
    return 'በዚህ ውይይት ያለ ሁሉ Kryfoን እስኪያዘምን ድረስ ይህ ውይይት እስከ $max ያሉ ፋይሎችን ይቀበላል። ይህ የበለጠ ትልቅ ነው።';
  }

  @override
  String get fileDayLimit => 'ዛሬ ብዙ ትልልቅ ፋይሎችን ልከዋል። ነገ እንደገና ይሞክሩ።';

  @override
  String get groupShotsBlocksAll => 'በዚህ ቡድን ባለ እያንዳንዱ ስልክ ላይ ስክሪንሾቶችን እና የማያ ቀረጻን ያግዳል፣ የእርስ በርስ መልእክቶችን መቅዳት፣ ማስተላለፍ ወይም ማስቀመጥንም።';

  @override
  String get groupShotsBlocksAllDesk => 'እዚህ የእርስ በርስ መልእክቶችን መቅዳት፣ ማስተላለፍ እና ማስቀመጥን ያጠፋል። የAndroid Kryfo ስክሪንሾቶችን እና የማያ ቀረጻንም ያግዳል።';

  @override
  String get groupShotsStartsWhenAll => 'እዚህ ያለ ሁሉ በመሣሪያው ስክሪንሾቶችን ማገድ እስኪችል በመጠበቅ ላይ';

  @override
  String get groupShotsOnForAll => 'እዚህ ላለ ሁሉ በርቷል';

  @override
  String get groupShotsOnForAllDesk => 'በAndroid Kryfo በርቷል';

  @override
  String get groupShotsOffAdminOnly => 'ጠፍቷል። ይህን መቀየር የሚችለው አስተዳዳሪው ብቻ ነው';

  @override
  String get groupShotsWaitAdminOnly => 'እዚህ ያለ ሁሉ በመሣሪያው ስክሪንሾቶችን ማገድ እስኪችል በመጠበቅ ላይ። ይህን መቀየር የሚችለው አስተዳዳሪው ብቻ ነው';

  @override
  String get groupShotsOnAdminOnly => 'እዚህ ላለ ሁሉ በርቷል። ይህን መቀየር የሚችለው አስተዳዳሪው ብቻ ነው';

  @override
  String get groupShotsOnAdminOnlyDesk => 'በAndroid Kryfo በርቷል። ይህን መቀየር የሚችለው አስተዳዳሪው ብቻ ነው';

  @override
  String groupShotsWaitingFor(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ሰዎችን በመጠበቅ ላይ',
      one: '$countString ሰው በመጠበቅ ላይ',
    );
    return '$_temp0';
  }

  @override
  String get groupShotsWaitingTitle => 'ገና አልተካተቱም';

  @override
  String get groupShotsWaitingHint => 'የእነዚህ ሰዎች መሣሪያዎች ስክሪንሾቶችን ማገድ ሲችሉ የስክሪንሾት እገዳ ሁሉንም ያካትታል። ከቡድኑ ለማስወገድ አንድ ሰው መታ ያድርጉ።';

  @override
  String get groupShotsNeedsUpdate => 'በመሣሪያቸው ገና ስክሪንሾቶችን ማገድ አይችሉም፣ ወይም ከዚያ ወዲህ በመስመር ላይ አልነበሩም';

  @override
  String get groupShotsBlockedByYou => 'በእርስዎ ታግዷል';

  @override
  String get groupShotsYouTurnedOnWait => 'የስክሪንሾት እገዳን አብርተዋል። እዚህ ያለ ሁሉ በመሣሪያው ስክሪንሾቶችን ማገድ ሲችል ሁሉንም ያካትታል።';

  @override
  String groupShotsTheyTurnedOnWait(String name) {
    return '$name የስክሪንሾት እገዳን አብርተዋል። እዚህ ያለ ሁሉ በመሣሪያው ስክሪንሾቶችን ማገድ ሲችል ሁሉንም ያካትታል።';
  }

  @override
  String get groupShotsStarted => 'የስክሪንሾት እገዳ እዚህ ላለ ሁሉ በርቷል። የእርስ በርስ መልእክቶችን መቅዳት፣ ማስተላለፍ እና ማስቀመጥም ጠፍቷል።';

  @override
  String get groupShotsStartedDesk => 'የስክሪንሾት እገዳ በAndroid Kryfo በርቷል። የእርስ በርስ መልእክቶችን መቅዳት፣ ማስተላለፍ እና ማስቀመጥም ጠፍቷል።';

  @override
  String get groupShotsPaused => 'እዚህ ያለ አንድ ሰው በመሣሪያው ገና ስክሪንሾቶችን ማገድ አይችልም። ሲችሉ እንደገና ሁሉንም ያካትታል።';

  @override
  String get groupShotsCantYet => 'ገና ስክሪንሾቶችን ማገድ አይችልም';

  @override
  String get groupShotsAddTitle => 'ቢሆንም ያክሉ?';

  @override
  String get groupShotsAddPauses => 'በመሣሪያቸው ስክሪንሾቶችን ማገድ እስኪችሉ ድረስ የስክሪንሾት እገዳ እዚህ ያሉትን ሁሉ አያካትትም።';

  @override
  String get groupShotsLeaveStays => 'የስክሪንሾት እገዳ እንዳለ ይቆያል።';

  @override
  String get groupShotsBlockedHere => 'Kryfo በዚህ ቡድን ስክሪንሾቶችን ያግዳል';

  @override
  String get groupShotsBlockedHereDesk => 'በዚህ ቡድን መቅዳት፣ ማስተላለፍ እና ማስቀመጥ ጠፍቷል';

  @override
  String get groupShotsMenuNote => 'በዚህ ቡድን የሌሎችን መልእክቶች መቅዳት፣ ማስተላለፍ እና ማስቀመጥ ጠፍቷል';

  @override
  String get groupShotsKeptOpen => 'በዚህ ቡድን የሌሎችን ፋይሎች በሌሎች መተግበሪያዎች መክፈት ጠፍቷል';

  @override
  String get groupShotsOldNotice => 'በዚህ ቡድን የስክሪንሾት እገዳን አብርቻለሁ። የእርስዎ Kryfo ገና ይህን ማድረግ አይችልም፣ ስለዚህ እባክዎ ያዘምኑ።';

  @override
  String get captureShotTaken => 'ስክሪንሾት ተነስቷል። ለሌላ ማንም አልተነገረም።';

  @override
  String get captureRecording => 'ይህ ማያ እየተቀረጸ ነው። ለሌላ ማንም አልተነገረም።';

  @override
  String get settingsDevices => 'መሣሪያዎች';

  @override
  String get devicesLinkedDevices => 'የተገናኙ መሣሪያዎች';

  @override
  String get devicesThisPhoneOnly => 'ይህ ስልክ ብቻ';

  @override
  String get devicesThisPhoneOnlyDesk => 'ይህ ኮምፒውተር ብቻ';

  @override
  String get devicesNameSeparator => '፣ ';

  @override
  String get devicesThisPhone => 'ይህ ስልክ';

  @override
  String get devicesThisPhoneDesk => 'ይህ ኮምፒውተር';

  @override
  String get devicesOnlyThisPhone => 'መሣሪያዎችን ማገናኘት ወይም ማስወገድ የሚችለው ይህ ስልክ ብቻ ነው';

  @override
  String get devicesOnlyThisPhoneDesk => 'መሣሪያዎችን ማገናኘት ወይም ማስወገድ የሚችለው ይህ ኮምፒውተር ብቻ ነው';

  @override
  String devicesLinkedOn(Object date) {
    return '$date ተገናኝቷል';
  }

  @override
  String get devicesUsedToday => 'ዛሬ ጥቅም ላይ ውሏል';

  @override
  String get devicesUsedThisWeek => 'በዚህ ሳምንት ጥቅም ላይ ውሏል';

  @override
  String get devicesUsedThisMonth => 'በዚህ ወር ጥቅም ላይ ውሏል';

  @override
  String get devicesNotUsedYet => 'ገና ጥቅም ላይ አልዋለም';

  @override
  String get devicesUnlinksToday => 'ካልከፈቱት ዛሬ ይለያያል';

  @override
  String get devicesUnlinksTomorrow => 'ካልከፈቱት ነገ ይለያያል';

  @override
  String devicesUnlinksSoon(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String daysString = daysNumberFormat.format(days);

    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'ካልከፈቱት በ$daysString ቀናት ውስጥ ይለያያል',
    );
    return '$_temp0';
  }

  @override
  String get devicesEmptyTitle => 'Kryfo በኮምፒውተርዎ ላይ';

  @override
  String get devicesEmptyLine => 'መልእክቶችዎን እዚያ ለማንበብና ለመላክ ኮምፒውተር ያገናኙ።';

  @override
  String get devicesContactsSeeNothing => 'የእውቂያዎችዎ መተግበሪያዎች መሣሪያዎችዎን አያሳዩም።';

  @override
  String get devicesUnusedRule => 'ለ30 ቀናት ያልከፈቱት መሣሪያ ራሱን ይለያል፣ ውይይቶችዎንም ከራሱ ያጠፋል።';

  @override
  String get devicesFull => 'ሁሉም የመሣሪያ ቦታዎችዎ በጥቅም ላይ ናቸው። ሌላ ለማገናኘት አንዱን ያስወግዱ።';

  @override
  String get devicesLinkADevice => 'መሣሪያ ያገናኙ';

  @override
  String get devicesRemoveAll => 'ሌሎች መሣሪያዎችን ሁሉ አስወግድ';

  @override
  String get devicesRemoveAllTitle => 'ሌሎች መሣሪያዎችን ሁሉ ያስወግዱ?';

  @override
  String get devicesRemoveAllLine => 'የእውቂያዎችዎ መተግበሪያዎች ለውጡን እንዳገኙ አዲስ መልእክቶችን ማግኘት ያቆማሉ፣ እንደ እርስዎም መላክ አይችሉም። ይህ ስልክ ሁሉንም ያቆያል።';

  @override
  String get devicesRemoveAllYes => 'ሁሉንም አስወግድ';

  @override
  String get devicesRemovedAll => 'አሁን ይህ ስልክ ብቻ';

  @override
  String devicesRemoveTitle(Object name) {
    return '$nameን ያስወግዱ?';
  }

  @override
  String get devicesRemoveLine => 'የእውቂያዎችዎ መተግበሪያዎች ለውጡን እንዳገኙ አዲስ መልእክቶችን ማግኘት ያቆማል፣ እንደ እርስዎም መላክ አይችልም። በሚቀጥለው ጊዜ በመስመር ላይ ሲሆን ውይይቶችዎን ከራሱ ያጠፋል።';

  @override
  String get devicesRemove => 'አስወግድ';

  @override
  String devicesRemoved(Object name) {
    return '$name ተወግዷል';
  }

  @override
  String get devicesRename => 'እንደገና ሰይም';

  @override
  String devicesRenameTitle(Object name) {
    return '$nameን እንደገና ይሰይሙ';
  }

  @override
  String get devicesRenameLine => 'ይህን ስም የሚያዩት እርስዎ ብቻ ነዎት። እውቂያዎችዎ በጭራሽ አያዩትም።';

  @override
  String get devicesNameComputer => 'ኮምፒውተር';

  @override
  String get devicesDeviceCode => 'የመሣሪያ ኮድ';

  @override
  String get devicesDeviceCodeLine => 'ያው ኮድ በመሣሪያው ራሱ ላይ፣ በቅንብሮች ውስጥ ይታያል።';

  @override
  String get devicesLinkStep1 => 'በኮምፒውተርዎ ላይ Kryfoን ይክፈቱ። ኮድ ያሳያል።';

  @override
  String get devicesLinkStep2 => 'ኮዱን በዚህ ስልክ ይቃኙ።';

  @override
  String get devicesLinkStep3 => 'ሁለቱም ማያዎች ተመሳሳይ ስድስት ቁጥሮች እንደሚያሳዩ ያረጋግጡ።';

  @override
  String get devicesHistory => 'ታሪክ';

  @override
  String get devicesHistoryCopy => 'ውይይቶቼን ቅዳ';

  @override
  String get devicesHistoryCopyHint => 'መልእክቶችዎ፣ ካለፉት 30 ቀናት ፎቶዎች፣ ቪዲዮዎች እና የድምፅ ማስታወሻዎች ጋር።';

  @override
  String get devicesHistoryNone => 'እውቂያዎች እና ቡድኖች ብቻ';

  @override
  String get devicesHistoryNoneHint => 'ያለ ምንም መልእክት ይመጣሉ።';

  @override
  String get devicesSkipMedia => 'ፎቶዎችንና ቪዲዮዎችን ዝለል';

  @override
  String get devicesSkipMediaHint => 'ጽሑፉ ብቻ ይመጣል። ፈጣን ነው፣ በመሣሪያው ላይ የሚቀመጠውም ያነሰ ነው።';

  @override
  String get devicesHiddenStay => 'የተደበቁ ውይይቶች እና ማታለያው በዚህ ስልክ ላይ ይቆያሉ።';

  @override
  String get devicesHiddenStayDesk => 'የተደበቁ ውይይቶች እና ማታለያው በዚህ ኮምፒውተር ላይ ይቆያሉ።';

  @override
  String get devicesScanCode => 'ኮዱን ይቃኙ';

  @override
  String get devicesLinkReaching => 'መሣሪያውን በመድረስ ላይ';

  @override
  String get devicesLinkReachingLine => 'Kryfoን በሁለቱም ላይ ክፍት ያድርጉ። በTor ይህ አንድ ደቂቃ ሊወስድ ይችላል።';

  @override
  String get devicesLinkCompare => 'ቁጥሮቹ ይዛመዳሉ?';

  @override
  String get devicesLinkCompareLine => 'አዲሱ መሣሪያም ስድስት ቁጥሮች ያሳያል። ተመሳሳይ ከሆኑ ብቻ ያገናኙት።';

  @override
  String get devicesLinkMatch => 'ይዛመዳሉ';

  @override
  String get devicesLinkNoMatch => 'አይዛመዱም';

  @override
  String get devicesLinkLinking => 'በማገናኘት ላይ';

  @override
  String get devicesLinkLinkingLine => 'አዲሱን መሣሪያ በማዘጋጀት ላይ። ሁለቱንም ክፍት ያድርጉ።';

  @override
  String get devicesLinkDone => 'መሣሪያው ተገናኝቷል';

  @override
  String get devicesLinkDoneLine => 'በየተገናኙ መሣሪያዎች ውስጥ ይታያል፣ እዚያም እንደገና መሰየም ወይም ማስወገድ ይችላሉ።';

  @override
  String get devicesLinkUnreached => 'መሣሪያውን መድረስ አልተቻለም';

  @override
  String get devicesLinkUnreachedLine => 'Kryfo በአዲሱ መሣሪያ ላይ ክፍት ሆኖ ኮዱን እንደሚያሳይ ያረጋግጡ፣ ከዚያ እንደገና ይሞክሩ።';

  @override
  String get devicesLinkStopped => 'ምንም አልተገናኘም';

  @override
  String get devicesLinkStoppedLine => 'ቁጥሮቹ መዛመድ አለባቸው። በአዲስ ኮድ እንደገና ይጀምሩ።';

  @override
  String get devicesLinkInterruptedLine => 'አንድ ነገር ግንኙነቱን አቋርጧል። በአዲስ ኮድ እንደገና ይጀምሩ።';

  @override
  String get devicesLinkAlreadyLine => 'ይህ ኮምፒውተር አስቀድሞ ተገናኝቷል። በየተገናኙ መሣሪያዎች ውስጥ ያስወግዱት፣ ከዚያ እንደገና ያገናኙት።';

  @override
  String get scanLinkTitle => 'የመሣሪያውን ኮድ ይቃኙ';

  @override
  String get scanLinkPoint => 'በአዲሱ መሣሪያ ላይ ወዳለው ኮድ ያቅኑ';

  @override
  String get scanLinkNotOne => 'ያ የማገናኛ ኮድ አይደለም';

  @override
  String get onboardingLinkToMyPhone => 'ከስልኬ ጋር አገናኝ';

  @override
  String get joinTitle => 'ከስልክዎ ጋር ያገናኙ';

  @override
  String get joinStep1 => 'በስልክዎ ላይ Kryfoን ይክፈቱ።';

  @override
  String get joinStep2 => 'ወደ ቅንብሮች፣ ከዚያ የተገናኙ መሣሪያዎች፣ ከዚያ መሣሪያ ያገናኙ ይሂዱ።';

  @override
  String get joinStep3 => 'ይህን ኮድ በስልክዎ ይቃኙ።';

  @override
  String get joinWaiting => 'ስልክዎን በመጠበቅ ላይ';

  @override
  String get joinPreparing => 'ኮድዎን በማዘጋጀት ላይ';

  @override
  String get joinPreparingLine => 'Kryfo እየተገናኘ ነው። ይህ ኮምፒውተር በመስመር ላይ እንደሆነ ኮድዎ ይታያል።';

  @override
  String get joinPreparingSlow => 'Tor ሲገናኝ የመጀመሪያው ጅምር አንድ ወይም ሁለት ደቂቃ ሊወስድ ይችላል።';

  @override
  String get homeLinkedChatsComing => 'ውይይቶችዎ አሁንም ከስልክዎ እየመጡ ነው።';

  @override
  String get joinCodeLife => 'ኮዱ ለአሥር ደቂቃዎች ይሠራል።';

  @override
  String get joinCompareLine => 'ስልክዎም ስድስት ቁጥሮች ያሳያል። ተመሳሳይ ከሆኑ ብቻ ይቀጥሉ።';

  @override
  String get joinLinking => 'ከስልክዎ ጋር በማገናኘት ላይ';

  @override
  String get joinLinkingLine => 'ይህ እስኪጠናቀቅ ድረስ Kryfoን በስልክዎ ላይ ክፍት ያድርጉ።';

  @override
  String get joinDone => 'ከስልክዎ ጋር ተገናኝቷል';

  @override
  String get joinDoneLine => 'አዲስ መልእክቶች ወደዚህ መሣሪያም ይደርሳሉ። የመለያዎ የቁልፍ ቁጥር፦';

  @override
  String get joinOpen => 'Kryfoን ክፈት';

  @override
  String get joinUnreached => 'ስልክዎን መድረስ አልተቻለም';

  @override
  String get joinUnreachedLine => 'ስልክዎ Kryfo ክፍት ሆኖ በመስመር ላይ እንዳለ ያረጋግጡ፣ ከዚያ አዲስ ኮድ ይሞክሩ።';

  @override
  String get devicesNewNotice => 'አዲስ መሣሪያ ተገናኝቷል';

  @override
  String devicesNewNoticeLine(Object name, Object date) {
    return '$name በ$date ከመለያዎ ጋር ተገናኝቷል። ለማየት የተገናኙ መሣሪያዎችን ይክፈቱ።';
  }

  @override
  String get devicesNewNoticeMany => 'አዲስ መሣሪያዎች ተገናኝተዋል';

  @override
  String devicesNewNoticeManyLine(Object names) {
    return '$names ከመለያዎ ጋር ተገናኝተዋል። ለማየት የተገናኙ መሣሪያዎችን ይክፈቱ።';
  }

  @override
  String get devicesNewNoticeOpen => 'ክፈት';

  @override
  String get settingsLinkedToLine => 'ከስልክዎ ጋር ተገናኝቷል። ምትኬዎች እና ግብዣዎች በስልኩ ላይ ይቆያሉ።';

  @override
  String get devicesYourPhone => 'ስልክዎ';

  @override
  String get desktopLockTitle => 'Kryfo ተቆልፏል';

  @override
  String get desktopLockBody => 'የዚህን ኮምፒውተር የይለፍ ሐረግ ይተይቡ።';

  @override
  String get desktopLockNewTitle => 'በዚህ ኮምፒውተር ላይ Kryfoን ይቆልፉ';

  @override
  String get desktopLockNewBody => 'Kryfo በጀመረ ቁጥር ይህን የይለፍ ሐረግ ይጠይቃል። በዚህ ኮምፒውተር ላይ ያሉ መልእክቶችዎን፣ ፎቶዎችዎን፣ የድምፅ ማስታወሻዎችዎን፣ ፋይሎችዎን፣ እውቂያዎችዎን እና ቁልፎችዎን ይቆልፋል።';

  @override
  String get desktopLockHonest => 'የKryfoን አቃፊ የሚቀዳ ሰው በራሱ ኮምፒውተር ላይ ኮምፒውተሩ በሚፈቅደው ፍጥነት የይለፍ ሐረጎችን መሞከር ይችላል። አራት ወይም ከዚያ በላይ የዘፈቀደ ቃላት ይቋቋማሉ። አጭር የይለፍ ሐረግ አይቋቋምም።';

  @override
  String get desktopLockForgot => 'ያለ የይለፍ ሐረጉ እዚህ ያሉ መልእክቶችዎ፣ ፋይሎችዎ ወይም ቁልፎችዎ አንዳቸውም ሊከፈቱ አይችሉም፣ በእኛም ቢሆን።';

  @override
  String get desktopLockField => 'የይለፍ ሐረግ';

  @override
  String get desktopLockRepeat => 'ያው የይለፍ ሐረግ እንደገና';

  @override
  String get desktopLockSet => 'በዚህ የይለፍ ሐረግ ቆልፍ';

  @override
  String get desktopLockOpen => 'Kryfoን ክፈት';

  @override
  String desktopLockShort(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'ቢያንስ $countString ቁምፊዎች';
  }

  @override
  String get desktopLockMismatch => 'ሁለቱ የይለፍ ሐረጎች ተመሳሳይ አይደሉም';

  @override
  String get desktopLockWrong => 'ያ የይለፍ ሐረጉ አይደለም';

  @override
  String get desktopLockFailed => 'Kryfo እዚህ መቆለፊያውን መክፈት አልቻለም። እንደገና ለማስጀመር ይሞክሩ።';

  @override
  String get desktopTrayQuit => 'ከKryfo ውጣ';

  @override
  String get desktopTrayTip => 'Kryfo እየሠራ ነው፣ መልእክቶችንም እየተቀበለ ነው';

  @override
  String get desktopTrayLockedTip => 'መልእክቶችን መቀበል ለመጀመር Kryfoን ይክፈቱ';

  @override
  String get desktopTrayStillRunning => 'Kryfo አሁንም በtray ውስጥ እየሠራ ነው። ከtray አዶው ይውጡ።';

  @override
  String get desktopRunSection => 'በዚህ ኮምፒውተር ላይ';

  @override
  String get desktopTrayHint => 'መስኮቱ ተዘግቶ እያለም መልእክቶች መድረሳቸውን ይቀጥላሉ።';

  @override
  String get desktopTrayOffLine => 'መስኮቱን መዝጋት ከKryfo ያስወጣል።\nእንደገና ሲከፍቱት መልእክቶች ይደርሳሉ።';

  @override
  String get desktopTrayNoneLine => 'ይህ ዴስክቶፕ የtray አዶ የለውም።\nመስኮቱን መዝጋት ከKryfo ያስወጣል።';

  @override
  String get desktopStartRow => 'ከኮምፒውተሬ ጋር ጀምር';

  @override
  String get desktopStartHint => 'ወደዚህ ኮምፒውተር ሲገቡ Kryfo በtray ውስጥ ይጀምራል።';

  @override
  String get desktopStartRefused => 'ይህ ኮምፒውተር Kryfo አብሮት እንዲጀምር አልፈቀደም።\nራስዎ ሲጀምሩት Kryfo ይከፈታል።';

  @override
  String get desktopStartHeldOff => 'Windows Kryfoን በጅምር መተግበሪያዎቹ ውስጥ አጥፍቶታል።\nበWindows Settings፣ Apps፣ Startup ውስጥ ያብሩት።';

  @override
  String get desktopMicBlocked => 'Windows የዴስክቶፕ መተግበሪያዎች ማይክሮፎኑን እንዲጠቀሙ በSettings፣ Privacy and security፣ Microphone ውስጥ ሲፈቅድ Kryfo መቅረጽ ይችላል።';

  @override
  String get desktopMicNone => 'የድምፅ ማስታወሻ ለመቅረጽ ማይክሮፎን ያገናኙ።';

  @override
  String get desktopNoCamera => 'Kryfo በዚህ ኮምፒውተር ላይ ገና ካሜራ መጠቀም አይችልም። በምትኩ ሊንኩን ወይም ኮዱን ይጠቀሙ።';

  @override
  String get desktopAlreadyOpen => 'Kryfo በዚህ ኮምፒውተር ላይ አስቀድሞ ክፍት ነው።';

  @override
  String get desktopFolderNotYours => 'የKryfo አቃፊ በዚህ ኮምፒውተር ላይ የሌላ መለያ ነው፣ ስለዚህ Kryfo አይከፍተውም።';

  @override
  String get desktopFolderNotPrivate => 'Kryfo አቃፊውን ለእርስዎ ብቻ ማድረግ አልቻለም፣ ስለዚህ አይከፈትም።';

  @override
  String get desktopLockOtherVersion => 'ይህ መቆለፊያ ይህኛው ሊያነበው በማይችለው በሌላ የKryfo ስሪት ነው የተሠራው።';

  @override
  String get desktopNoMemoryFolder => 'Kryfo በሚሠራበት ጊዜ በማህደረ ትውስታ ውስጥ የግል አቃፊ ያስፈልገዋል፣ ይህ ኮምፒውተር ደግሞ አያቀርብም፣ ስለዚህ አይከፈትም።';

  @override
  String get inviteNotYet => 'ይህ ግብዣ ገና አይሠራም። በስልክዎ ላይ ያለውን ሰዓት ያረጋግጡ።';

  @override
  String get inviteNotYetDesk => 'ይህ ግብዣ ገና አይሠራም። በኮምፒውተርዎ ላይ ያለውን ሰዓት ያረጋግጡ።';

  @override
  String get inviteExpired => 'የዚህ ግብዣ ጊዜ አልፏል። አዲስ ይጠይቁ።';

  @override
  String get inviteDamaged => 'ይህ ግብዣ ተበላሽቷል። አዲስ ይጠይቁ።';

  @override
  String get helloSent => 'ጥያቄው ተልኳል። በመስመር ላይ ሲሆኑ ያዩታል።';

  @override
  String get inviteNeeds06 => 'Kryfo 0.6 ወይም ከዚያ በኋላ ያስፈልገዋል።';

  @override
  String get helloSentOld => 'ጥያቄው ተልኳል። የቆየ Kryfo የሚጠቀሙ ከሆነ መጀመሪያ ማዘመን አለባቸው።';

  @override
  String get modesPickHow => 'መልእክቶችዎ እንዴት እንደሚጓዙ ይምረጡ። በማንኛውም ጊዜ መቀየር ይችላሉ።';

  @override
  String get modesPrivate => 'ግላዊ';

  @override
  String get modesPrivateTag => 'Tor · ሲያስፈልግ ድልድዮች';

  @override
  String get modesPrivateLine => 'ማንም የIP አድራሻዎን ወይም ማን እንደሆኑ አያውቅም፣ አገልጋዮቻችንም ቢሆኑ። እገዳዎችን የሚያልፍበትን መንገድ በራሱ ያገኛል።';

  @override
  String get modesDefault => 'ነባሪ';

  @override
  String get modesFastTag => 'በቀጥታ ወደ አገልጋዮቻችን';

  @override
  String get modesFastLine => 'Torን ያልፋል፣ ስለዚህ መልእክቶች ፈጥነው ይደርሳሉ፣ ባትሪም ያነሰ ይጠቀማሉ። አገልጋዮቻችን የIP አድራሻዎን የሚያዩት ተገናኝተው እያሉ ብቻ ነው፣ በጭራሽም አይመዘግቡትም ወይም አያስቀምጡትም። እውቂያዎችዎ በጭራሽ አያዩትም። አውታረ መረብዎ ከKryfo ጋር እንደሚገናኙ ማየት ይችላል።';

  @override
  String get modesFastConnected => 'ፈጣን · ተገናኝቷል';

  @override
  String get modesFastConnecting => 'ፈጣን · በመገናኘት ላይ';

  @override
  String get modesFastDown => 'ፈጣን · አገልጋዮቻችን እየመለሱ አይደሉም';

  @override
  String get modesBackupReady => 'ምትኬ ሁልጊዜ ዝግጁ ነው፣ ስለዚህ አንዱ ቢቋረጥም እንደተገናኙ ይቆያሉ።';

  @override
  String get modesDetails => 'ዝርዝሮች';

  @override
  String get modesBothLine => 'ሁለቱም እያንዳንዱን መልእክት ከጫፍ እስከ ጫፍ ተመስጥሮ ያቆያሉ። የሚቀየረው የIP አድራሻዎን ማን ማየት እንደሚችል ብቻ ነው።';

  @override
  String get modesConnectionBridges => 'ግንኙነት እና ድልድዮች';

  @override
  String get modesWhatServersSee => 'አገልጋዮቻችን ሊያዩ የሚችሉት';

  @override
  String get serversTitle => 'ፈጣን አገልጋዮች';

  @override
  String get serversLine => 'እያንዳንዱ መልእክት በአንድ ጊዜ ወደ ሁለቱም አገልጋዮች ይሄዳል። መጀመሪያ የመለሰው ይሸከመዋል፣ አንዱ ቢቆም ሌላኛው ይረከባል።';

  @override
  String get serversOne => 'አገልጋይ 1';

  @override
  String get serversTwo => 'አገልጋይ 2 · ሁለተኛ አቅራቢ';

  @override
  String get serversConnected => 'ተገናኝቷል';

  @override
  String get serversConnecting => 'በመገናኘት ላይ';

  @override
  String get serversNotAnswering => 'እየመለሰ አይደለም';

  @override
  String serversMs(int ms) {
    return '$ms ሚሴ';
  }

  @override
  String get serversQuicker => 'ፈጣኑ';

  @override
  String get serversBackups => 'ይፋዊ አስተላላፊዎች';

  @override
  String get serversBackupsLine => 'አገልጋይ 1 ሲቋረጥ ብቻ፣ በTor በኩል ብቻ ይጠቀማሉ፣ ስለዚህ የIP አድራሻዎን በጭራሽ አያዩም።';

  @override
  String get serversStandingBy => 'በተጠባባቂ';

  @override
  String get serversInUse => 'በጥቅም ላይ';

  @override
  String get homeMergedTitle => 'አስተላላፊ እና ፈጣን አሁን አንድ ናቸው';

  @override
  String get homeMergedLine => 'በፈጣን ላይ ነዎት። ተጠባባቂ አገልጋይ ሁልጊዜ ዝግጁ ነው፣ ስለዚህ አንዱ ቢቋረጥም እንደተገናኙ ይቆያሉ። አገልጋዮቻችን የIP አድራሻዎን ያያሉ፣ የሚሉትን በጭራሽ።';

  @override
  String get homeMergedGotIt => 'ገብቶኛል';

  @override
  String get homeMergedUsePrivate => 'በምትኩ ግላዊን ይጠቀሙ';

  @override
  String get homeOursDownTitle => 'አገልጋዮቻችን እየመለሱ አይደሉም';

  @override
  String get homeOursDownLine => 'ከጥቂት ደቂቃዎች በኋላ Tor ሲያልፍ መልእክቶች በይፋዊ አስተላላፊዎችም ይሄዳሉ፣ አንዱ እንደመለሰም እንደገና በአገልጋዮቻችን በኩል።';

  @override
  String get homeUsePrivate => 'ግላዊን ይጠቀሙ';

  @override
  String get homeSwitchedToPrivate => 'ወደ ግላዊ ተቀይሯል';

  @override
  String get homeUseFast => 'ፈጣንን ይጠቀሙ';

  @override
  String get homeSwitchedToFastRoute => 'ወደ ፈጣን ተቀይሯል';

  @override
  String get bridgesBridgeFirstFastSeen => 'Kryfo የሚያልፍ ድልድይ እንዲያገኝ ይፍቀዱለት። ፈጣንም ይሠራል፣ ግን ይህ አውታረ መረብ ከKryfo ጋር እንደሚገናኙ ማየት ይችላል።';

  @override
  String get appServersNotAnswering => 'አገልጋዮች እየመለሱ አይደሉም';

  @override
  String get settingsPrivateTor => 'ግላዊ · Tor';

  @override
  String get seenOurServers => 'አገልጋዮቻችን';

  @override
  String get seenOurServersCould => 'አገልጋዮቻችን ሊያዩ የሚችሉት';

  @override
  String get seenIpWhy => 'በግላዊ ላይ ሁሉም ነገር በTor በኩል ይወጣል፣ አገልጋዮቻችንም የሚያዩት የመውጫ node ነው፣ እርስዎን በጭራሽ። በፈጣን ላይ ግንኙነቱ በቀጥታ ወደ ሁለቱ አገልጋዮቻችን ይሄዳል፦ ተገናኝተው እያሉ የIP አድራሻዎን ያያሉ፣ ምንም መዝገብም አያስቀምጡም። የመጀመሪያው ሲቋረጥ ፈጣን ይፋዊ አስተላላፊዎችንም ይጠቀማል፣ በTor በኩል ብቻ።';

  @override
  String get chatAlbumItDisappearsWithNo => 'ለሁሉም ይሰረዛል።';

  @override
  String get groupChatAlbumItDisappearsWithNo => 'ለሁሉም ይሰረዛል።';

  @override
  String get homeInviteSomeone => 'ጓደኛን ወደ Kryfo ይጋብዙ';

  @override
  String get onboardingInviteHeadline => 'አሁን *ሰው ይጋብዙ*።';

  @override
  String get onboardingInviteLead => 'በማንኛውም መልእክተኛ ሊንክ ይላኩ።\nKryfoን ይከፍታል፣ ወይም ከየት እንደሚገኝ ያሳያል።';

  @override
  String get onboardingInviteSomeone => 'ሰው ይጋብዙ →';

  @override
  String get onboardingInviteGettingReady => 'ሊንክዎን በማዘጋጀት ላይ…';

  @override
  String inviteShareText(Object myId, Object link, Object download) {
    return 'በKryfo ላይ ያክሉኝ። እዚያ ስሜ $myId ነው\n\nለማከል መታ ያድርጉ፦\n$link\n\nገና Kryfo የለዎትም? እዚህ ያግኙት፦\n$download\n\nKryfo ግላዊ መልእክተኛ ነው። ስልክ ቁጥር የለም፣ ኢሜይል የለም።';
  }

  @override
  String get inviteNotReady => 'ሊንክዎ ሊዘጋጅ ነው። ትንሽ ቆይተው እንደገና ይሞክሩ።';

  @override
  String get photoCropTitle => 'ያንቀሳቅሱ እና ያስተካክሉ';

  @override
  String get photoCropUse => 'ፎቶውን ተጠቀም';

  @override
  String get photoCropLabel => 'ፎቶዎ በክቡ ውስጥ። ለማጉላት ይቆንጥጡ፣ ለማንቀሳቀስ ይጎትቱ';

  @override
  String get photoCouldNotUse => 'ሌላ ፎቶ ይሞክሩ። ይህ ሊነበብ አልቻለም።';

  @override
  String get photoTake => 'ፎቶ አንሳ';

  @override
  String get photoChoose => 'ከማዕከለ ስዕላት ምረጥ';

  @override
  String get photoPickFace => 'ፊት ምረጥ';

  @override
  String get photoView => 'ፎቶውን እይ';

  @override
  String get photoRemove => 'ፎቶውን አስወግድ';

  @override
  String get photoYourPhoto => 'ፎቶዎ';

  @override
  String get photoYourPhotoLine => 'የሚያዩት እውቂያዎችዎ ብቻ ናቸው፣ ከጫፍ እስከ ጫፍ የተመሰጠረ።';

  @override
  String get photoSetTheirs => 'ፎቶ ያዘጋጁ';

  @override
  String get photoChangeTheirs => 'ፎቶ ቀይር';

  @override
  String get photoOnlyHere => 'በዚህ ስልክ ላይ ብቻ';

  @override
  String get photoOnlyHereDesk => 'በዚህ ኮምፒውተር ላይ ብቻ';

  @override
  String photoForThem(Object name) {
    return 'ለ$name ፎቶ';
  }

  @override
  String get photoOnlyHereLine => 'የሚያዩት እርስዎ ብቻ ነዎት። በዚህ ስልክ ላይ ይቆያል።';

  @override
  String get photoOnlyHereLineDesk => 'የሚያዩት እርስዎ ብቻ ነዎት። በዚህ ኮምፒውተር ላይ ይቆያል።';

  @override
  String photoOf(Object name) {
    return 'የ$name ፎቶ';
  }

  @override
  String get groupPhotoTitle => 'የቡድን ፎቶ';

  @override
  String get groupPhotoLine => 'በቡድኑ ያለ ሁሉ ያየዋል፣ ከጫፍ እስከ ጫፍ የተመሰጠረ።';

  @override
  String get historyChatStaysShots => 'በዚህ ውይይት ስክሪንሾቶች ስለታገዱ ውይይቱ በስልክዎ ላይ ይቆያል።';

  @override
  String chatDeviceOlderKryfo(String name) {
    return '$name የቆየ Kryfo ይጠቀማሉ። እስኪያዘምኑ ድረስ ከስልክዎ ይመልሱ።';
  }

  @override
  String chatDeviceNotYet(String name) {
    return '$name ገና ከዚህ ኮምፒውተር መልእክቶችን ማግኘት አይችሉም። ከስልክዎ ይመልሱ።';
  }

  @override
  String chatDeviceWaitingForApp(String name) {
    return 'የ$name መተግበሪያ ይህን ኮምፒውተር እስኪያይ በመጠበቅ ላይ። ለአሁን ከስልክዎ ይመልሱ።';
  }

  @override
  String chatDeviceQuietAWhile(String name) {
    return '$name ለተወሰነ ጊዜ አልጻፉም። ለአሁን ከስልክዎ ይመልሱ።';
  }

  @override
  String get linkedClearHereOnly => 'እዚህ ያለ እያንዳንዱ መልእክት ከዚህ ኮምፒውተር ብቻ ይጠፋል። ስልክዎ ያቆያቸዋል።';

  @override
  String get linkedDeleteHereOnly => 'እያንዳንዱ መልእክት እና እውቂያው ከዚህ ኮምፒውተር ብቻ ይጠፋሉ። ስልክዎ ውይይቱን ያቆያል።';

  @override
  String get linkedBlockHereOnly => 'መልእክቶቻቸው በዚህ ኮምፒውተር ላይ መድረስ ያቆማሉ። አይነገራቸውም። እዚያም ለማስቆም በስልክዎ ላይ ያግዷቸው።';

  @override
  String get historyCopyTitle => 'የውይይት ታሪክ';

  @override
  String get historyCopyMaking => 'ውይይቶችዎን በማዘጋጀት ላይ';

  @override
  String get historyCopyMakingLine => 'ስልክዎ የሚቀዳውን ይሰበስባል። በቅርቡ ይጀምራል።';

  @override
  String get historyCopyGoing => 'ውይይቶችዎን በመቅዳት ላይ';

  @override
  String get historyCopyGoingLine => 'እስኪጠናቀቅ ድረስ ሁለቱንም መሣሪያዎች በመስመር ላይ ያቆዩ።';

  @override
  String historyCopySize(Object size) {
    return 'በአጠቃላይ $size';
  }

  @override
  String get historyCopyWaiting => 'ሌላውን መሣሪያ በመጠበቅ ላይ';

  @override
  String get historyCopyWaitingLine => 'ሁለቱም መሣሪያዎች በመስመር ላይ ሲሆኑ መቅዳቱ በራሱ ይቀጥላል።';

  @override
  String get historyCopyPaused => 'መቅዳቱ አጭር ዕረፍት ይወስዳል';

  @override
  String get historyCopyPausedLine => 'በአንድ ደቂቃ ውስጥ ይቀጥላል።';

  @override
  String get historyCopyWhole => 'እያንዳንዱ መልእክት እና ፋይል መጥቷል';

  @override
  String get historyCopyWholeLine => 'ምንም የጎደለ የለም።';

  @override
  String get historyCopyRows => 'እውቂያዎችዎ እና ቡድኖችዎ መጥተዋል';

  @override
  String get historyCopyRowsLine => 'ያለ ምንም መልእክት መጥተዋል። ከአሁን ጀምሮ አዲስ መልእክቶች በመሣሪያው ላይ ይታያሉ።';

  @override
  String get historyCopyGaps => 'አብዛኞቹ ውይይቶችዎ መጥተዋል';

  @override
  String get historyCopyGapsLine => 'እነዚህ ውይይቶች በአዲሱ መሣሪያ ላይ ከስልክዎ ያነሰ አላቸው።';

  @override
  String historyCopyGapMessages(Object got, Object want) {
    return 'መልእክቶች፦ $got ከ$want';
  }

  @override
  String historyCopyGapFiles(Object got, Object want) {
    return 'ፋይሎች፦ $got ከ$want';
  }

  @override
  String historyCopyLeft(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ንጥሎች በስልክዎ ላይ ቀርተዋል',
      one: '$countString ንጥል በስልክዎ ላይ ቀርቷል',
    );
    return '$_temp0';
  }

  @override
  String get historyCopyLeftWhy => 'ለመቅዳት በጣም ትልቅ ወይም የማይነበብ።';

  @override
  String historyCopyLeftChats(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ውይይቶች በስልክዎ ላይ ቀርተዋል',
      one: '$countString ውይይት በስልክዎ ላይ ቀርቷል',
    );
    return '$_temp0';
  }

  @override
  String get historyCopyEnded => 'መቅዳቱ ቆሟል';

  @override
  String get historyCopyEndedLine => 'ከዚህ በኋላ ምንም አይመጣም። ለአዲስ ቅጂ መሣሪያውን እንደገና ያገናኙ።';

  @override
  String get historyCopyFailed => 'መቅዳቱ ሊጠናቀቅ አልቻለም';

  @override
  String get historyCopyFailedLine => 'ለአዲስ ቅጂ መሣሪያውን እንደገና ያገናኙ።';

  @override
  String get historyCopyStays => 'በስልክዎ ላይ የቀረ';

  @override
  String get historyCopySee => 'ቅጂውን እይ';

  @override
  String a11yPinDigits(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString አሃዞች',
      one: '$countString አሃዝ',
      zero: 'አሃዝ የለም',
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
      other: '$countString ቁምፊዎች',
      one: '$countString ቁምፊ',
      zero: 'ቁምፊ የለም',
    );
    return '$_temp0';
  }

  @override
  String get a11yBackupProgress => 'የምትኬ ሂደት';

  @override
  String get a11yRestoreProgress => 'የመመለስ ሂደት';

  @override
  String get a11yExportProgress => 'የመላክ ሂደት';

  @override
  String get a11yLockFileProgress => 'የመቆለፍ ሂደት';

  @override
  String get a11yCleanProgress => 'የማጽዳት ሂደት';

  @override
  String get a11yMessageActions => 'የመልእክት ድርጊቶች';

  @override
  String get a11yRecordVoiceNote => 'የድምፅ ማስታወሻ ቅረጽ';

  @override
  String get a11yRecording => 'በመቅረጽ ላይ';

  @override
  String a11yPhotoOn(String date) {
    return 'ፎቶ፣ $date';
  }

  @override
  String a11yPhotoFrom(String name, String date) {
    return 'ከ$name የመጣ ፎቶ፣ $date';
  }

  @override
  String a11yVideoOn(String date) {
    return 'ቪዲዮ፣ $date';
  }

  @override
  String a11yVideoFrom(String name, String date) {
    return 'ከ$name የመጣ ቪዲዮ፣ $date';
  }

  @override
  String a11yNewMessages(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString አዲስ መልእክቶች',
      one: '$countString አዲስ መልእክት',
    );
    return '$_temp0';
  }

  @override
  String get wideSelectChat => 'ውይይት ይምረጡ';

  @override
  String get wideSelectChatLine => 'መጻፍ ለመጀመር ከዝርዝሩ ውይይት ይምረጡ።';

  @override
  String get wideListWidth => 'የውይይት ዝርዝር ስፋት';

  @override
  String transferDoneOf(String done, String total) {
    return '$done ከ$total';
  }

  @override
  String transferDoneLeft(String done, String left) {
    return '$done · $left';
  }

  @override
  String get transferLeftSoon => 'ከአንድ ደቂቃ ያነሰ ቀርቷል';

  @override
  String transferLeftMinutes(String n) {
    return 'ወደ $n ደቂቃ ገደማ ቀርቷል';
  }

  @override
  String transferLeftHours(String n) {
    return 'ወደ $n ሰዓት ገደማ ቀርቷል';
  }

  @override
  String transferSending(String detail) {
    return 'በመላክ ላይ · $detail';
  }

  @override
  String transferReceiving(String detail) {
    return 'በመቀበል ላይ · $detail';
  }

  @override
  String transferBoth(String detail) {
    return 'በመላክ እና በመቀበል ላይ · $detail';
  }

  @override
  String get transferPause => 'ለአፍታ አቁም';

  @override
  String get transferPauseDownload => 'ማውረዱን ለአፍታ አቁም';

  @override
  String get transferDownload => 'አውርድ';

  @override
  String get transferResume => 'ቀጥል';

  @override
  String get transferOnWifi => 'በWi-Fi ይወርዳል';

  @override
  String transferPausedAt(String detail) {
    return 'ቆሟል · $detail';
  }

  @override
  String transferWaitsWifiAt(String detail) {
    return 'Wi-Fiን በመጠበቅ ላይ · $detail';
  }

  @override
  String get transferTapToDownload => 'ለማግኘት መታ ያድርጉ';

  @override
  String transferSizeLine(String size, String state) {
    return '$size · $state';
  }

  @override
  String get transferNoteTitle => 'የፋይል ዝውውር';

  @override
  String get transferChannel => 'የፋይል ዝውውሮች';

  @override
  String get transferChannelLine => 'ፋይሎች ሲላኩ ወይም ሲወርዱ ይታያል። ውይይትን ወይም ፋይልን በጭራሽ በስም አይጠቅስም።';

  @override
  String get autoGetTitle => 'ራስ-ሰር ማውረድ';

  @override
  String get autoGetLine => 'ፋይሎች እዚህ እንደተዘጋጀው ያለ መታ ይመጣሉ። የሚጠብቅ ፋይል በፋይል አገልጋዩ ላይ ይጠብቅዎታል፣ ቢበዛ አንድ ሳምንት።';

  @override
  String get autoGetPhotos => 'ፎቶዎች';

  @override
  String get autoGetVideos => 'ቪዲዮዎች';

  @override
  String get autoGetFiles => 'ፋይሎች';

  @override
  String get autoGetAlways => 'በWi-Fi እና በሞባይል ዳታ';

  @override
  String get autoGetWifi => 'በWi-Fi ብቻ';

  @override
  String get autoGetNever => 'በጭራሽ፣ ለማውረድ መታ አደርጋለሁ';

  @override
  String get autoGetVoice => 'የድምፅ ማስታወሻዎች ሁልጊዜ ይወርዳሉ።';

  @override
  String get settingsFiles => 'ፋይሎች';

  @override
  String get desktopLockAccountBody => 'Kryfo በዚህ ኮምፒውተር ላይ የሚያስቀምጠው ሁሉ ተመስጥሯል። በኮምፒውተር መለያዎ ይከፈታል።';

  @override
  String get desktopLockAddPassphrase => 'የይለፍ ሐረግ ያክሉ';

  @override
  String get desktopLockWithoutPassphrase => 'ያለ እሱ የኮምፒውተር መለያዎን የሚጠቀም ማንኛውም ሰው Kryfoን መክፈት ይችላል።';

  @override
  String get desktopLockKeyringRefused => 'Kryfo ቁልፉን በዚህ ኮምፒውተር keyring ውስጥ ማስቀመጥ አልቻለም። በምትኩ የይለፍ ሐረግ ያክሉ።';

  @override
  String get desktopKeyMissing => 'ይህ የኮምፒውተር መለያ የKryfo ውሂብ ቁልፍ የለውም። የKryfo ምትኬ ሁሉንም ይመልሳል። የKryfoን አቃፊ ካንቀሳቀሱት በመጣበት የኮምፒውተር መለያ ላይ የይለፍ ሐረግ ያክሉ፣ ከዚያ እንደገና ይቅዱት።';

  @override
  String get desktopKeyUnreachable => 'Kryfo አሁን በዚህ ኮምፒውተር ላይ ቁልፉን መድረስ አይችልም። ኮምፒውተርዎ ከጠየቀ keyringዎን ይክፈቱ፣ ከዚያ እንደገና ይሞክሩ።';

  @override
  String get desktopPassRow => 'በዚህ ኮምፒውተር ላይ የይለፍ ሐረግ';

  @override
  String get desktopPassWindowsAccount => 'በWindows መለያዎ ተቆልፏል';

  @override
  String get desktopPassKeyring => 'በkeyringዎ ተቆልፏል';

  @override
  String get desktopPassOffBody => 'Kryfo በኮምፒውተር መለያዎ ይከፈታል።';

  @override
  String get desktopPassOnBody => 'Kryfo በጀመረ ቁጥር ይህን የይለፍ ሐረግ ይጠይቃል።';

  @override
  String get desktopPassChange => 'የይለፍ ሐረጉን ቀይር';

  @override
  String get desktopPassRemove => 'የይለፍ ሐረጉን አስወግድ';

  @override
  String get desktopPassCurrent => 'የአሁኑ የይለፍ ሐረግ';

  @override
  String get desktopPassNew => 'አዲስ የይለፍ ሐረግ';

  @override
  String get desktopPassStays => 'ይህ ኮምፒውተር Kryfo ሊጠቀምበት የሚችል keyring የለውም፣ ስለዚህ የይለፍ ሐረጉ ይቆያል።';

  @override
  String get desktopPassAdded => 'የይለፍ ሐረግ ታክሏል';

  @override
  String get desktopPassRemoved => 'የይለፍ ሐረጉ ተወግዷል';

  @override
  String get desktopPassChanged => 'የይለፍ ሐረጉ ተቀይሯል';

  @override
  String get desktopPassRemoveBody => 'ለማስወገድ የይለፍ ሐረግዎን ይተይቡ። ከዚያ Kryfo በኮምፒውተር መለያዎ ይከፈታል።';

  @override
  String get desktopKeyUnreachableWindows => 'Kryfo አሁን በዚህ ኮምፒውተር የደህንነት ቺፕ ውስጥ ያለውን ቁልፉን መድረስ አይችልም። ትንሽ ቆይተው እንደገና ይሞክሩ።';

  @override
  String get desktopLockAccountRefused => 'Kryfo ቁልፉን ከWindows መለያዎ ጋር ማስቀመጥ አልቻለም። በምትኩ የይለፍ ሐረግ ያክሉ።';

  @override
  String get desktopPassStaysWindows => 'Kryfo ቁልፉን ከWindows መለያዎ ጋር ማስቀመጥ አልቻለም፣ ስለዚህ የይለፍ ሐረጉ ይቆያል።';

  @override
  String get desktopBackupCardTitle => 'በየጊዜው ምትኬ ይያዙ';

  @override
  String get desktopBackupCardLine => 'ማንኛውም ነገር ቢከሰት ምትኬ ሁሉንም ይመልሳል።';

  @override
  String get desktopBackupHint => 'ይህ ኮምፒውተር ዳግም ቢጀመር ሁሉንም ይመልሳል።';

  @override
  String chatHealRestored(Object name) {
    return '$name Kryfoን እንደገና አዘጋጅተዋል';
  }

  @override
  String chatHealNewSession(Object name) {
    return 'የ$name መሣሪያ አዲስ ደህንነቱ የተጠበቀ ክፍለ ጊዜ ጀምሯል';
  }

  @override
  String chatHealHeldLine(Object name) {
    return 'ከዚህ በፊት $nameን አረጋግጠዋል። ቁጥሩን እስኪያረጋግጡ ወይም ውይይቱን እስኪቀጥሉ ድረስ ምንም አይላክም። መልእክቶቻቸው አሁንም ይደርሳሉ።';
  }

  @override
  String get chatKeepChatting => 'ውይይቱን ቀጥል';

  @override
  String chatNeedsUpdateToChat(Object name) {
    return 'ውይይቱን ለመቀጠል $name Kryfoን ማዘመን አለባቸው';
  }

  @override
  String get restoreOlderTitle => 'አንዳንድ ውይይቶች ይቆማሉ';

  @override
  String restoreOlderOne(Object name) {
    return '$name የቆየ Kryfo ይጠቀማሉ። እስኪያዘምኑ ድረስ ከእነሱ ጋር ያለው ውይይትዎ ይቆማል።';
  }

  @override
  String restoreOlderTwo(Object first, Object second) {
    return '$first እና $second የቆየ Kryfo ይጠቀማሉ። እስኪያዘምኑ ድረስ ከእነሱ ጋር ያሉ ውይይቶችዎ ይቆማሉ።';
  }

  @override
  String restoreOlderMany(Object first, Object second, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ሌሎች',
      one: '$count ሌላ',
    );
    return '$first፣ $second እና $_temp0 የቆየ Kryfo ይጠቀማሉ። እስኪያዘምኑ ድረስ ከእነሱ ጋር ያሉ ውይይቶችዎ ይቆማሉ።';
  }

  @override
  String settingsVersionAlpha(String version) {
    return '$version · አልፋ';
  }

  @override
  String get settingsDeskInTray => 'በtray ውስጥ እየሠራ';

  @override
  String get settingsDeskWhileOpen => 'Kryfo ክፍት እስካለ ድረስ';

  @override
  String get onboardingDeskRunTitle => 'Kryfo *መሥራቱን ይቀጥላል*።';

  @override
  String get onboardingDeskRunLead => 'መስኮቱን ይዝጉ፣ Kryfo በtray ውስጥ ይጠብቃል።\nመልእክቶች መድረሳቸውን ይቀጥላሉ።\nሁለቱንም በቅንብሮች፣ ማሳወቂያዎች ውስጥ መቀየር ይችላሉ።';

  @override
  String get savedLongPressAnyMessageDesk => 'እዚህ ለማቆየት በማንኛውም መልእክት ላይ በቀኝ ጠቅ አድርገው አስቀምጥን ይምረጡ።';

  @override
  String get chatFailedTapToRetryDesk => 'አልተሳካም · እንደገና ለመሞከር ጠቅ ያድርጉ';

  @override
  String get groupChatTapToRetryDesk => '! እንደገና ለመሞከር ጠቅ ያድርጉ';

  @override
  String get chatDropHereToSend => 'ለመላክ እዚህ ይጣሉ';

  @override
  String get chatDropHereToAdd => 'ለማከል እዚህ ይጣሉ';

  @override
  String trayRemove(String name) {
    return '$nameን አስወግድ';
  }

  @override
  String trayReadyToSend(Object count) {
    return 'ለመላክ ዝግጁ፦ $count';
  }

  @override
  String get trayPastedPicture => 'የተለጠፈ ምስል';

  @override
  String get voiceSeeTranscription => 'ግልባጩን እይ';

  @override
  String get voiceTranscribing => 'በመገልበጥ ላይ…';

  @override
  String get voiceHideTranscription => 'ደብቅ';

  @override
  String get voiceShowOriginalOnly => 'ዋናውን ብቻ አሳይ';

  @override
  String get voiceCouldNotTranscribe => 'ቃላቱን መለየት አልተቻለም';

  @override
  String get voiceNoSpeech => 'በዚህ መልእክት ንግግር የለም';

  @override
  String get voiceTxNoMemory => 'አሁን በቂ ነጻ ማህደረ ትውስታ የለም';

  @override
  String get voiceTranscriptLabel => 'ግልባጭ';

  @override
  String get voiceSettingsTitle => 'የድምፅ ግልባጭ';

  @override
  String get voiceOnRow => 'የድምፅ መልእክቶችን ገልብጥ';

  @override
  String get voiceOnHint => 'ከእያንዳንዱ የድምፅ መልእክት ስር ይቀርባል';

  @override
  String get voiceOffDeletes => 'ይህን ማጥፋት የተቀመጡ ግልባጮችን ይሰርዛል።';

  @override
  String get voiceModelTitle => 'የንግግር ሞዴል';

  @override
  String voiceModelLine(Object size) {
    return 'ወደ $size ገደማ አንድ ጊዜ ማውረድ፣ ለሁሉም ቋንቋዎች።';
  }

  @override
  String get voiceModelPrivacy => 'በTor የወረደ፣ በዚህ ስልክ ላይም የሚቀመጥ። የድምፅ መልእክቶችዎ በጭራሽ ከእሱ አይወጡም።';

  @override
  String get voiceModelPrivacyDesk => 'በTor የወረደ፣ በዚህ ኮምፒውተር ላይም የሚቀመጥ። የድምፅ መልእክቶችዎ በጭራሽ ከእሱ አይወጡም።';

  @override
  String get voiceModelFailNoTor => 'Tor ገና አልተገናኘም። ሞዴሉ የሚወርደው በTor ብቻ ነው፣ ስለዚህ ሲገናኝ እንደገና ይሞክሩ።';

  @override
  String get voiceModelRemoveTitle => 'የንግግር ሞዴሉን ያስወግዱ?';

  @override
  String get voiceModelRemoveLine => 'አስቀድመው የተሠሩ ግልባጮች ይቆያሉ። አዲሶቹ ሞዴሉን እንደገና ያስፈልጋቸዋል።';

  @override
  String get voiceKeptNote => 'ግልባጮች ከውይይታቸው ጋር በዚህ ስልክ ላይ ተመስጥረው ይቀመጣሉ፣ ከእሱም ጋር ይሰረዛሉ።';

  @override
  String get voiceKeptNoteDesk => 'ግልባጮች ከውይይታቸው ጋር በዚህ ኮምፒውተር ላይ ተመስጥረው ይቀመጣሉ፣ ከእሱም ጋር ይሰረዛሉ።';

  @override
  String get voiceNotNow => 'አሁን አይደለም';

  @override
  String get linkCheckWaitLine => 'ይህ ኮምፒውተር መገናኘቱ እስኪረጋገጥ ድረስ መላክ ይጠብቃል።';

  @override
  String get unlinkedTitle => 'ይህ መሣሪያ ተለያይቷል';

  @override
  String get unlinkedRemovedLine => 'ስልክዎ ከመለያዎ አስወግዶታል፣ ስለዚህ Kryfo እዚህ ያስቀመጠውን ሁሉ አጥፍቷል።';

  @override
  String get unlinkedUnusedLine => 'ለ30 ቀናት አልተከፈተም፣ ስለዚህ Kryfo እዚህ ያስቀመጠውን ሁሉ አጥፍቷል።';

  @override
  String get unlinkedSilentLine => 'ለ30 ቀናት ከስልክዎ ምንም አልሰማም፣ ስለዚህ Kryfo እዚህ ያስቀመጠውን ሁሉ አጥፍቷል።';

  @override
  String get unlinkedClockLine => 'ሰዓቱ ወደ ኋላ ተመልሷል፣ ስለዚህ Kryfo ውይይቶችዎን ለመጠበቅ እዚህ ያስቀመጠውን ሁሉ አጥፍቷል።';

  @override
  String get unlinkedBrokenLine => 'Kryfo መቼ ለመጨረሻ ጊዜ እንደተከፈተ ማወቅ አልቻለም፣ ስለዚህ ውይይቶችዎን ለመጠበቅ እዚህ ያስቀመጠውን ሁሉ አጥፍቷል።';

  @override
  String get unlinkedSelfLine => 'እርስዎ ለይተውታል፣ ስለዚህ Kryfo እዚህ ያስቀመጠውን ሁሉ አጥፍቷል።';

  @override
  String get unlinkedAgainLine => 'ስልክዎ ውይይቶችዎን ያቆያል። Kryfoን እዚህ እንደገና ለመጠቀም ይህን መሣሪያ ከስልክዎ ጋር ያገናኙ።';

  @override
  String get unlinkedClose => 'Kryfoን ዝጋ';

  @override
  String get devicesLeave => 'ይህን መሣሪያ ለይ';

  @override
  String get devicesLeaveTitle => 'ይህን መሣሪያ ይለዩ?';

  @override
  String get devicesLeaveLine => 'Kryfo ለስልክዎ ይነግራል፣ እዚህ ያስቀመጠውንም ሁሉ ያጠፋል። ስልክዎ ውይይቶችዎን ያቆያል።';

  @override
  String get devicesLeaveYes => 'ለይ እና አጥፋ';

  @override
  String get devicesGoneNotice => 'መሣሪያው ተወግዷል';

  @override
  String devicesGoneRemovedLine(Object name, Object date) {
    return '$name በ$date ከመለያዎ ተወግዷል።';
  }

  @override
  String devicesGoneUnusedLine(Object name, Object date) {
    return '$name ለ30 ቀናት ጥቅም ላይ አልዋለም፣ ስለዚህ በ$date ከመለያዎ ተወግዷል።';
  }

  @override
  String devicesGoneItselfLine(Object name, Object date) {
    return '$name በ$date ራሱን ለይቷል፣ ያስቀመጠውንም አጥፍቷል።';
  }

  @override
  String get devicesChangedNotice => 'መሣሪያዎችዎ ተቀይረዋል';

  @override
  String get devicesChangedLine => 'ምን እንደተቀየረ ለማየት የተገናኙ መሣሪያዎችን ይክፈቱ።';

  @override
  String get devicesUnknownNotice => 'መሣሪያ በሌላ ቦታ ተገናኝቷል';

  @override
  String get devicesUnknownLine => 'ሌላ የKryfo ቅጂ ከመለያዎ ጋር መሣሪያ አገናኝቷል። ይህ ስልክ ከዝርዝርዎ አስወግዶታል።';

  @override
  String get albumPrevious => 'ቀዳሚ';

  @override
  String get albumNext => 'ቀጣይ';

  @override
  String get notesHoldHintDesk => 'ማስታወሻን ለመቅዳት ወይም ለመሰረዝ በቀኝ ጠቅ ያድርጉ።';

  @override
  String get pinsNothingPinnedHereYetDesk => 'እዚህ ገና ምንም አልተሰካም። በመልእክት ላይ በቀኝ ጠቅ አድርገው ሰካ የሚለውን ይምረጡ፣ በውይይቱ ላለ ሁሉ እዚህ ይጠብቃል።';

  @override
  String get chatGalleryDesk => 'ምስሎች';

  @override
  String get groupChatGalleryDesk => 'ምስሎች';

  @override
  String get photoChooseDesk => 'የምስል ፋይል ይምረጡ';

  @override
  String get wallpaperFromYourPhotosDesk => 'ከምስል ፋይል';

  @override
  String get notificationsSoundAndVibrationDesk => 'ድምፅ';

  @override
  String get notificationsDeskSound => 'የማሳወቂያ ድምፅ';

  @override
  String get notificationsDeskSoundKryfo => 'የKryfo ድምፆች';

  @override
  String get notificationsDeskSoundSystem => 'የስርዓት ድምፅ';

  @override
  String get notificationsPlaySoundHint => 'በዚህ ኮምፒውተር ላይ ከእያንዳንዱ ማሳወቂያ ጋር';

  @override
  String bridgesShareBridgeN(String n) {
    return 'ድልድይ $nን አጋራ';
  }

  @override
  String get bridgesShareThisBridge => 'ይህን ድልድይ አጋራ';

  @override
  String get bridgesShareItPrivately => 'በግል፣ ለሚያምኗቸው ሰዎች ያጋሩት። ከይፋዊ ገጾች የራቀ ድልድይ ረዘም ላለ ጊዜ ይሠራል።';

  @override
  String get bridgesCopyBridge => 'ድልድዩን ቅዳ';

  @override
  String get bridgesBridgeCopied => 'ድልድዩ ተቀድቷል';

  @override
  String get bridgesSendBridgeTo => 'ድልድዩን ላክ ለ';

  @override
  String get linkedAddOnPhone => 'ሰዎችን በስልክዎ ላይ ያክሉ። እዚህም ይታያሉ።';

  @override
  String get linkedGroupOnPhone => 'ቡድኖችን በስልክዎ ላይ ይፍጠሩ። እዚህም ይታያሉ።';

  @override
  String get linkedLinkOnPhone => 'ይህን ሊንክ በስልክዎ ላይ ይክፈቱ።';

  @override
  String get linkedDoOnPhone => 'ይህን በስልክዎ ላይ ያድርጉ።';

  @override
  String get linkedAskSent => 'ወደ ስልክዎ ተልኳል። ስልኩ ሲያክላቸው እዚህ ይታያሉ።';

  @override
  String linkedAskAdded(String name) {
    return '$name አሁን በእውቂያዎችዎ ውስጥ ናቸው።';
  }

  @override
  String get linkedGroupAskSent => 'ወደ ስልክዎ ተልኳል። ስልኩ ሲፈጥረው ቡድኑ እዚህ ይታያል።';

  @override
  String get linkedChangeAskSent => 'ወደ ስልክዎ ተልኳል። ስልኩ ሲያደርገው ለውጡ እዚህ ይታያል።';

  @override
  String linkedGroupMade(String name) {
    return '$name አሁን በቡድኖችዎ ውስጥ ነው።';
  }

  @override
  String get linkedRemoveOnPhone => 'ሰዎችን በስልክዎ ላይ ያስወግዱ።';

  @override
  String get groupMadeFromComputer => 'ከኮምፒውተርዎ የተፈጠረ።';

  @override
  String groupMadeFromNamed(String name) {
    return 'ከ$name የተፈጠረ።';
  }

  @override
  String get tipsTitle => 'Kryfoን ይደግፉ';

  @override
  String get tipsHeadline => 'Kryfoን *ለሁሉም ነጻ* ያቆዩ';

  @override
  String get tipsLine => 'ማስታወቂያ የለም፣ ባለሀብቶች የሉም፣ መለያዎች የሉም። ስጦታ ለአገልጋዮቹ እና በKryfo ላይ ለሚሠራው ሥራ ለመክፈል ይረዳል።';

  @override
  String get tipsLeave => 'ስጦታ ይስጡ';

  @override
  String get tipsYours => 'የእርስዎ';

  @override
  String get tipsAsking => 'Google Playን ዋጋዎቹን በመጠየቅ ላይ';

  @override
  String get tipsBadgeOnly => 'ስጦታ የደጋፊ ባጅ ብቻ ይሰጥዎታል፣ ሌላ ምንም። በKryfo ውስጥ ያለው ሁሉ ከባጅም ሆነ ያለ ባጅ ለሁሉም ነጻ ሆኖ ይቆያል።';

  @override
  String get tipsThroughPlay => 'ክፍያው በGoogle Play በኩል ያልፋል። የካርድ ዝርዝሮችዎን ወይም ስምዎን በጭራሽ አናይም።';

  @override
  String get tipsBadgeStays => 'ባጁ በዚህ ስልክ ላይ ይኖራል። በእኔ ውስጥ መታየቱን እና እውቂያዎችዎ ማየታቸውን ይመርጣሉ።';

  @override
  String get tipsRestore => 'ባጄን መልስ';

  @override
  String get tipsRestoreLine => 'ከዚህ በፊት ስጦታ ሰጥተዋል? በዚያው የGoogle መለያ በገባ ማንኛውም ስልክ ላይ ባጅዎ ይመለሳል።';

  @override
  String tipsRestored(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'የደጋፊ ባጅዎ ተመልሷል',
        'patron': 'የባለውለታ ባጅዎ ተመልሷል',
        'guardian': 'የጠባቂ ባጅዎ ተመልሷል',
        'other': 'የደጋፊ ባጅዎ ተመልሷል',
      },
    );
    return '$_temp0';
  }

  @override
  String get tipsNothingToRestore => 'በዚህ የGoogle መለያ ገና ስጦታ የለም';

  @override
  String get tipsUnavailable => 'ስጦታዎች በGoogle Play በኩል ያልፋሉ። Google Play በዚህ ስልክ ላይ ሲሠራ እዚህ ይታያሉ።';

  @override
  String get tipsSoon => 'ስጦታዎች በቅርቡ እዚህ ይከፈታሉ።';

  @override
  String get tipsPending => 'Google Play አሁንም ክፍያዎን በማጠናቀቅ ላይ ነው። እንዳለፈ ባጅዎ ይመጣል።';

  @override
  String get tipsFailed => 'Google Play ክፍያውን አላጠናቀቀም። ትንሽ ቆይተው እንደገና ይሞክሩ።';

  @override
  String get tipsThanks => 'እናመሰግናለን';

  @override
  String tipsGranted(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'አሁን የደጋፊ ባጅ አለዎት። ሌላ ምንም አይከፍትም፦ በKryfo ውስጥ ያለው ሁሉ ለሁሉም ነጻ ሆኖ ይቆያል።',
        'patron': 'አሁን የባለውለታ ባጅ አለዎት። ሌላ ምንም አይከፍትም፦ በKryfo ውስጥ ያለው ሁሉ ለሁሉም ነጻ ሆኖ ይቆያል።',
        'guardian': 'አሁን የጠባቂ ባጅ አለዎት። ሌላ ምንም አይከፍትም፦ በKryfo ውስጥ ያለው ሁሉ ለሁሉም ነጻ ሆኖ ይቆያል።',
        'other': 'አሁን የደጋፊ ባጅ አለዎት። ሌላ ምንም አይከፍትም፦ በKryfo ውስጥ ያለው ሁሉ ለሁሉም ነጻ ሆኖ ይቆያል።',
      },
    );
    return '$_temp0';
  }

  @override
  String tipsKept(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'ለስጦታው እናመሰግናለን። ከፍ ያለውን የደጋፊ ባጅዎን ያቆያሉ።',
        'patron': 'ለስጦታው እናመሰግናለን። ከፍ ያለውን የባለውለታ ባጅዎን ያቆያሉ።',
        'guardian': 'ለስጦታው እናመሰግናለን። ከፍ ያለውን የጠባቂ ባጅዎን ያቆያሉ።',
        'other': 'ለስጦታው እናመሰግናለን። ከፍ ያለውን የደጋፊ ባጅዎን ያቆያሉ።',
      },
    );
    return '$_temp0';
  }

  @override
  String get tipsProfileCard => 'Kryfo ነጻ ሆኖ እንዲቀጥል ስጦታ ይስጡ';

  @override
  String chatDeviceLinked(Object name) {
    return '$name አዲስ መሣሪያ አገናኝተዋል';
  }

  @override
  String chatDeviceRemoved(Object name) {
    return '$name መሣሪያ አስወግደዋል';
  }

  @override
  String chatDeviceListUnchecked(Object name) {
    return 'የ$name የመሣሪያ ዝርዝር ሊረጋገጥ አልቻለም';
  }

  @override
  String get notesDropToKeep => 'ለማቆየት እዚህ ይጣሉ';

  @override
  String get notesKeepAnything => 'ቃላትን፣ ፎቶዎችን እና ፋይሎችን እዚህ ያቆዩ። በሁሉም መሣሪያዎችዎ ላይ ይታያሉ።';

  @override
  String get notesGoneEverywhere => 'ከሁሉም መሣሪያዎችዎ ለዘለቄታው ይጠፋል።';

  @override
  String get notesDeleteAllEverywhere => 'እያንዳንዱ ማስታወሻ ከሁሉም መሣሪያዎችዎ ለዘለቄታው ይጠፋል።';

  @override
  String get notesDeleteAllHereOnly => 'እያንዳንዱ ማስታወሻ ከዚህ መሣሪያ ብቻ ይጠፋል። ስልክዎ ያቆያቸዋል።';

  @override
  String get notesAddItem => 'ፎቶ ወይም ፋይል ያክሉ';

  @override
  String get notesVoiceNotKept => 'የድምፅ ማስታወሻዎ አልተቀመጠም';

  @override
  String get handleOlderKryfo => 'የቆየ Kryfo ይጠቀማሉ። እንዲያዘምኑ ይጠይቋቸው፣ ከዚያ ያክሏቸው።';

  @override
  String groupMemberNeedsUpdate(Object name) {
    return '$name የቆየ Kryfo ይጠቀማሉ። እዚህ መልእክቶችን ለማግኘት ማዘመን አለባቸው።';
  }

  @override
  String get groupMembersNeedUpdate => 'አንዳንድ አባላት የቆየ Kryfo ይጠቀማሉ። እዚህ መልእክቶችን ለማግኘት ማዘመን አለባቸው።';

  @override
  String get onboardingAlwaysOnNotice => 'Kryfo ተዘግቶ እያለ መልእክቶች እንዲደርሱ Android የሚቆይ አንድ ጸጥ ያለ ማሳወቂያ ያስፈልገዋል።';

  @override
  String get toolsSendToAChat => 'ወደ ውይይት ላክ';

  @override
  String get toolsOneFileAtATime => 'በአንድ ጊዜ አንድ ፋይል';

  @override
  String get toolsLockThisFile => 'ይህን ፋይል ቆልፍ';

  @override
  String get toolsLockThisFileLine => 'Kryfo በይለፍ ቃል ሊቆልፈው ይችላል፣ ስለዚህ የሚያውቀው ብቻ ሊከፍተው ይችላል።';

  @override
  String get toolsDropHere => 'በመሣሪያ ለመክፈት ፋይል እዚህ ይጣሉ';

  @override
  String get toolsCopyPicture => 'ምስሉን ቅዳ';

  @override
  String get toolsPictureCopied => 'ምስሉ ተቀድቷል';

  @override
  String get toolsCouldNotCopy => 'ምስሉን መቅዳት አልተቻለም';

  @override
  String get cleanNotYetHere => 'ይህ ምስል ገና እዚህ ሊጸዳ አይችልም';

  @override
  String get cleanNotYetHereLine => 'የሚመጣ ዝማኔ እንደዚህ ያሉ ምስሎችን በኮምፒውተር ላይ ያጸዳል። ምስልዎ እንደነበረ ነው።';

  @override
  String get deskLinkRowHint => 'በስልክዎ ያለውን Kryfo እዚህ ይጠቀሙ';

  @override
  String get deskLinkHead => 'የስልክዎን Kryfo እዚህ ይጠቀሙ';

  @override
  String get deskLinkLine => 'ከዚያ ይህ ኮምፒውተር በስልክዎ ያሉ ውይይቶችን እና እውቂያዎችን ያሳያል፣ እንደ እርስዎም ይልካል።';

  @override
  String get deskLinkGoesTitle => 'መጀመሪያ ይህ ኮምፒውተር ይጠፋል';

  @override
  String get deskLinkGoesLine => 'በዚህ ኮምፒውተር ላይ ያለው የራሱ ማንነት፣ ውይይቶቹ እና እውቂያዎቹ ይወገዳሉ። የተደበቁ ውይይቶች፣ ማታለያው እና ለራሴ ማስታወሻም ይሄዳሉ። በራስዎ አቃፊዎች ያስቀመጧቸው ፋይሎች ይቆያሉ።';

  @override
  String get deskLinkBackupRow => 'መጀመሪያ ምትኬ ይያዙ';

  @override
  String get deskLinkBackupHint => 'የዚህን ኮምፒውተር ውይይቶች 12 ወይም ከዚያ በላይ ቁምፊዎች ባሉት የይለፍ ሐረግ ስር በፋይል ያቆያል';

  @override
  String get deskLinkConfirmLine => 'የዚህ ኮምፒውተር ማንነት እና ውይይቶች ይጠፋሉ። ከዚያ Kryfo የሚቃኘውን ኮድ ይዞ እንደገና ይከፈታል።';

  @override
  String get deskLinkConfirmYes => 'አጥፋ እና አገናኝ';

  @override
  String get deskLinkReplace => 'የዚህን ኮምፒውተር ማንነት ይተኩ';

  @override
  String get deskLinkErasing => 'ይህን ኮምፒውተር በማጥፋት ላይ';

  @override
  String get deskLinkErasingLine => 'Kryfo የሚቃኘውን ኮድ ይዞ በቅርቡ እንደገና ይከፈታል።';

  @override
  String get deskLinkNotStarted => 'ግንኙነቱን መጀመር አልተቻለም። በኋላ እንደገና ይሞክሩ።';

  @override
  String get settingsLinkedToYourPhone => 'ከስልክዎ ጋር ተገናኝቷል';

  @override
  String get settingsLinkedPhoneHint => 'ምትኬዎች እና ግብዣዎች በስልኩ ላይ ይቆያሉ';

  @override
  String get settingsUnlinkComputer => 'ይህን ኮምፒውተር ለይ';

  @override
  String get settingsUnlinkComputerTitle => 'ይህን ኮምፒውተር ይለዩ?';

  @override
  String get settingsUnlinkComputerLine => 'በዚህ ኮምፒውተር ላይ ያሉ ውይይቶች ይወገዳሉ። ስልክዎ ሁሉንም ያቆያል።';

  @override
  String get metaReaderColourProfileName => 'የቀለም መገለጫ ስም';

  @override
  String get cleanPixelMarksStay => 'በፒክሰሎቹ ውስጥ የተደበቁ ምልክቶች፣ ለምሳሌ የምስል አመንጪዎች እዚያ የሚደብቋቸው የውሃ ምልክቶች፣ እና በምስሉ ላይ የሚያዩት ማንኛውም ነገር እንዳሉ ይቆያሉ።';

  @override
  String translateOfferDownload(Object language, Object size) {
    return '$languageን ያውርዱ ($size)?';
  }

  @override
  String translateLineDownloading(Object language) {
    return '$languageን በማውረድ ላይ…';
  }

  @override
  String translateLineWaitsWifi(Object language) {
    return '$languageን ለማውረድ Wi-Fiን በመጠበቅ ላይ';
  }

  @override
  String translateLineNotYet(Object language) {
    return 'ለ$language የመልእክት ትርጉም ገና አይገኝም';
  }

  @override
  String get translateWaitsWifi => 'Wi-Fiን በመጠበቅ ላይ። ይህ ስልክ Wi-Fi ላይ እንደሆነ ማውረዱ በራሱ ይጀምራል።';

  @override
  String get translateWaitsWifiDesk => 'Wi-Fiን በመጠበቅ ላይ። ይህ ኮምፒውተር Wi-Fi ላይ እንደሆነ ማውረዱ በራሱ ይጀምራል።';

  @override
  String get translateWaitsWifiShort => 'Wi-Fiን በመጠበቅ ላይ';

  @override
  String get translateWaitingTor => 'Torን በመጠበቅ ላይ';

  @override
  String get translateStalled => 'ለአንድ ደቂቃ ምንም አልመጣም። አሁንም እየሞከረ ነው።';

  @override
  String translatePackLineTwo(Object language, Object other, Object size) {
    return 'መልእክቶች በዚህ ስልክ ላይ ይተረጎማሉ፣ በጭራሽም አይወጡም። ለዚህ የ$language እና የ$other የቋንቋ ጥቅሎች ያስፈልጋሉ፣ በአንድ ላይ ወደ $size ገደማ፣ በTor አንድ ጊዜ የሚወርዱ።';
  }

  @override
  String translatePackLineTwoDesk(Object language, Object other, Object size) {
    return 'መልእክቶች በዚህ ኮምፒውተር ላይ ይተረጎማሉ፣ በጭራሽም አይወጡም። ለዚህ የ$language እና የ$other የቋንቋ ጥቅሎች ያስፈልጋሉ፣ በአንድ ላይ ወደ $size ገደማ፣ በTor አንድ ጊዜ የሚወርዱ።';
  }

  @override
  String translatePackLineTwoFast(Object language, Object other, Object size) {
    return 'መልእክቶች በዚህ ስልክ ላይ ይተረጎማሉ፣ በጭራሽም አይወጡም። ለዚህ የ$language እና የ$other የቋንቋ ጥቅሎች ያስፈልጋሉ፣ በአንድ ላይ ወደ $size ገደማ፣ ከአገልጋያችን አንድ ጊዜ የሚወርዱ።';
  }

  @override
  String translatePackLineTwoFastDesk(Object language, Object other, Object size) {
    return 'መልእክቶች በዚህ ኮምፒውተር ላይ ይተረጎማሉ፣ በጭራሽም አይወጡም። ለዚህ የ$language እና የ$other የቋንቋ ጥቅሎች ያስፈልጋሉ፣ በአንድ ላይ ወደ $size ገደማ፣ ከአገልጋያችን አንድ ጊዜ የሚወርዱ።';
  }

  @override
  String get translateLanguagesHint => 'እያንዳንዱ አንድ ጊዜ ይወርዳል፣ ከዚያ በዚህ ስልክ ላይ ይተረጉማል';

  @override
  String get translateLanguagesHintDesk => 'እያንዳንዱ አንድ ጊዜ ይወርዳል፣ ከዚያ በዚህ ኮምፒውተር ላይ ይተረጉማል';

  @override
  String get translateSuggested => 'የሚመከሩ';

  @override
  String get translateMoreLanguages => 'ተጨማሪ ቋንቋዎች';

  @override
  String get translateWaysBoth => 'ወደ እንግሊዝኛ እና ከእንግሊዝኛ';

  @override
  String get translateWaysInto => 'ወደ እንግሊዝኛ ብቻ ይተረጉማል';

  @override
  String get translateWaysFrom => 'ከእንግሊዝኛ ብቻ ይተረጉማል';

  @override
  String get translateGet => 'አውርድ';

  @override
  String get translateRemove => 'አስወግድ';

  @override
  String translateRemoveTitle(Object language) {
    return '$languageን ያስወግዱ?';
  }

  @override
  String translateRemoveLine(Object size) {
    return 'ይህ $size ያስለቅቃል። ከእሱ ጋር የተቀመጡ ትርጉሞችም ይሰረዛሉ። በማንኛውም ጊዜ እንደገና ማውረድ ይችላሉ።';
  }

  @override
  String get translateResumeShort => 'ቀጥል';

  @override
  String get translateTagApp => 'የመተግበሪያው ቋንቋ';

  @override
  String get translateTagRead => 'ያነቡታል';

  @override
  String get chatInboxAnswerFromPhone => 'ይህን ውይይት ከስልክዎ ይመልሱ።';

  @override
  String get chatInboxSendsWhenPhoneOnline => 'ስልክዎ በመስመር ላይ ሲሆን ይላካል።';

  @override
  String get chatInboxFilesFromPhone => 'ፋይሎችን ከስልክዎ ይላኩ።';

  @override
  String get devicesManyAnswersNotice => 'ኮምፒውተርዎን ያረጋግጡ';

  @override
  String devicesManyAnswersLine(String name, String count) {
    return '$name በአንድ ሰዓት ውስጥ ከ$count በላይ መልሶችን ለመላክ ሞክሯል። እርስዎ ካልነበሩ ያስወግዱት።';
  }

  @override
  String devicesManyDeletesLine(String name, String count) {
    return '$name በአንድ ሰዓት ውስጥ ከ$count በላይ መልእክቶችዎን ለመሰረዝ ሞክሯል። እርስዎ ካልነበሩ ያስወግዱት።';
  }

  @override
  String get fileViewInKryfo => 'በKryfo ውስጥ እይ';

  @override
  String get fileOpenWith => 'በ… ክፈት';

  @override
  String get fileOpenWithNote => 'ሌላኛው መተግበሪያ ይህን ፋይል ማየት ይችላል። እስከዚያ Kryfo ተመስጥሮ ያቆየዋል።';

  @override
  String get fileOtherAppKeepsCopy => 'ሌላኛው መተግበሪያ ቅጂ ያቆያል።';

  @override
  String fileFrom(String name) {
    return 'ከ$name';
  }

  @override
  String fileLines(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n መስመሮች',
      one: '$n መስመር',
    );
    return '$_temp0';
  }

  @override
  String get fileNotWords => 'ይህ ፋይል ጽሑፍ አይደለም። ማስቀመጥ ወይም በሌላ መተግበሪያ መክፈት ይችላሉ።';

  @override
  String fileShowsFirst(String size) {
    return 'ይህ የመጀመሪያውን $size ያሳያል። ሁሉንም ለማንበብ ፋይሉን ያስቀምጡ።';
  }

  @override
  String filePages(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n ገጾች',
      one: '$n ገጽ',
    );
    return '$_temp0';
  }

  @override
  String filePageOf(String page, String total) {
    return '$page / $total';
  }

  @override
  String filePage(String page) {
    return 'ገጽ $page';
  }

  @override
  String get fileSearchIn => 'በፋይሉ ውስጥ ፈልግ';

  @override
  String get fileSearchHint => 'በዚህ PDF ውስጥ ቃላትን ያግኙ';

  @override
  String get fileCopyOutside => 'አንድ ቅጂ ከKryfo ውጭ ይቀመጣል።';

  @override
  String fileSheets(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n ሉሆች',
      one: '$n ሉህ',
    );
    return '$_temp0';
  }

  @override
  String fileSlides(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n ስላይዶች',
      one: '$n ስላይድ',
    );
    return '$_temp0';
  }

  @override
  String get fileFindHint => 'በዚህ ፋይል ውስጥ ፈልግ';

  @override
  String fileTableRows(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n ረድፎች',
      one: '$n ረድፍ',
    );
    return '$_temp0';
  }

  @override
  String get fileShowTable => 'እንደ ሰንጠረዥ አሳይ';

  @override
  String get fileShowText => 'እንደ ጽሑፍ አሳይ';

  @override
  String fileTableRow(String n) {
    return 'ረድፍ $n';
  }

  @override
  String fileTableShowsRows(String n) {
    return 'ይህ የመጀመሪያዎቹን $n ረድፎች ያሳያል። ሌላ መተግበሪያ ሁሉንም መክፈት ይችላል።';
  }

  @override
  String fileTableShowsColumns(String n) {
    return 'ይህ የመጀመሪያዎቹን $n አምዶች ያሳያል። ሌላ መተግበሪያ ሁሉንም መክፈት ይችላል።';
  }

  @override
  String get filePictureNotHere => 'Kryfo ይህን ምስል እዚህ ማሳየት አይችልም። ማስቀመጥ ወይም በሌላ መተግበሪያ መክፈት ይችላሉ።';

  @override
  String get fileSvgSimple => 'በቀላል መልክ ይታያል። ሌላ መተግበሪያ እያንዳንዱን ዝርዝር ያሳያል።';

  @override
  String get fileZoomIn => 'አጉላ';

  @override
  String get fileZoomOut => 'አሳንስ';

  @override
  String get filePdfLocked => 'ይህ PDF የይለፍ ቃል አለው። ለማንበብ በሌላ መተግበሪያ ይክፈቱት።';

  @override
  String get filePdfUnreadable => 'Kryfo ይህን PDF ማሳየት አይችልም። ማስቀመጥ ወይም በሌላ መተግበሪያ መክፈት ይችላሉ።';

  @override
  String get soundOpenPlayer => 'ማጫወቻውን ይከፍታል';

  @override
  String get soundSpeed => 'የማጫወት ፍጥነት';

  @override
  String get soundClosePlayer => 'ማጫወቻውን ዝጋ';

  @override
  String get soundPlayingInKryfo => 'በKryfo ውስጥ በመጫወት ላይ';

  @override
  String get soundBack15 => '15 ሰከንድ ወደ ኋላ';

  @override
  String get soundForward15 => '15 ሰከንድ ወደ ፊት';

  @override
  String get soundRepeat => 'ድገም';

  @override
  String get soundUpNext => 'ቀጣዩ';

  @override
  String soundVoiceFrom(String name) {
    return 'ከ$name የመጣ የድምፅ መልእክት';
  }

  @override
  String get sendSheetTo => 'ላክ ለ';

  @override
  String get sendSheetCleaned => 'ከመላኩ በፊት ጸድቷል';

  @override
  String get sendSheetCleanedSome => 'ፎቶዎች እና ቪዲዮዎች ይጸዳሉ';

  @override
  String get sendSheetFiles => 'ፋይሎች';

  @override
  String get sendSheetRecent => 'የቅርብ ጊዜ';

  @override
  String get sendSheetChoosePhotos => 'ፎቶዎችንና ቪዲዮዎችን ይምረጡ';

  @override
  String get sendSheetBrowseFiles => 'በዚህ ስልክ ላይ ያሉ ፋይሎችን ሁሉ ያስሱ';

  @override
  String get sendSheetNoRecent => 'በውይይቶችዎ የሚልኳቸው እና የሚያገኟቸው ፋይሎች እዚህ ይታያሉ።';

  @override
  String sendSheetChosen(String n) {
    return 'ተመርጧል፣ ቁጥር $n';
  }

  @override
  String get sendSheetAsFile => 'እንደ ፋይል ላክ';

  @override
  String get sendSheetAsFileLine => 'ዋናው ጥራት፣ ያለ ማመቅ';

  @override
  String sendSheetSend(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n ላክ',
      one: '$n ላክ',
    );
    return '$_temp0';
  }

  @override
  String sharedWith(String name) {
    return 'ከ$name ጋር የተጋራ';
  }

  @override
  String sharedIn(String name) {
    return 'በ$name የተጋራ';
  }

  @override
  String get sharedTabMedia => 'ሚዲያ';

  @override
  String get sharedTabFiles => 'ፋይሎች';

  @override
  String get sharedTabVoice => 'ድምፅ';

  @override
  String get sharedTabLinks => 'ሊንኮች';

  @override
  String get sharedNoPhotos => 'በዚህ ውይይት የተላኩ ፎቶዎች እዚህ ይታያሉ።';

  @override
  String get sharedNoFiles => 'በዚህ ውይይት የተላኩ ፋይሎች እዚህ ይታያሉ።';

  @override
  String get sharedNoVoice => 'በዚህ ውይይት የተላኩ የድምፅ መልእክቶች እዚህ ይታያሉ።';

  @override
  String get sharedNoLinks => 'በዚህ ውይይት የተላኩ ሊንኮች እዚህ ይታያሉ።';

  @override
  String get sharedYourVoice => 'የእርስዎ የድምፅ መልእክት';

  @override
  String get sharedOpensLink => 'ሊንኩን በሌላ መተግበሪያ ይከፍታል';

  @override
  String voiceSpeedLabel(String speed) {
    return '${speed}x';
  }

  @override
  String voiceSpeedA11y(String speed) {
    return 'የማጫወት ፍጥነት $speed';
  }

  @override
  String voiceSeekValue(String at, String total) {
    return '$at ከ$total';
  }

  @override
  String get chatReactHeart => 'በልብ ምላሽ ይስጡ';

  @override
  String get homeDraftLabel => 'ረቂቅ፦';

  @override
  String homeDraftA11y(String text) {
    return 'ረቂቅ፦ $text';
  }

  @override
  String handleSuggestFree(String handle) {
    return '@$handle ነጻ ነው፣ ይጠቀሙበት';
  }

  @override
  String get notifRequestsChannel => 'የመልእክት ጥያቄዎች';

  @override
  String get notifRequestsChannelLine => 'ገና ካላከሏቸው ሰዎች የሚመጡ የመጀመሪያ መልእክቶች';

  @override
  String get notifRequestPopups => 'ለመልእክት ጥያቄዎች ብቅ-ባዮች';

  @override
  String get notifRequestPopupsHint => 'ሲበራ አዲስ ጥያቄ በድምፅ ብቅ ይላል። ሲጠፋ በማሳወቂያዎችዎ ውስጥ በጸጥታ ይጠብቃል።';

  @override
  String homeGroupLine(String name, String preview) {
    return '$name፦ $preview';
  }

  @override
  String get bannerOpen => 'ውይይቱን ክፈት';

  @override
  String bannerOpenWith(String name) {
    return 'ከ$name ጋር ያለውን ውይይት ክፈት';
  }

  @override
  String bannerNewMessages(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString አዲስ መልእክቶች',
      one: '$countString አዲስ መልእክት',
    );
    return '$_temp0';
  }

  @override
  String get composerSendSilent => 'ያለ ድምፅ ላክ';

  @override
  String get composerSendHoldHint => 'ለተጨማሪ አማራጮች ተጭነው ይያዙ';

  @override
  String get homeGroupShotsLine => 'መልእክት';

  @override
  String get autoGetFilesWait => 'ፋይሎች መታ ሲያደርጓቸው ይወርዳሉ።';

  @override
  String fileSetGetAll(String size) {
    return 'ሁሉንም አግኝ · $size';
  }

  @override
  String fileSetGetting(String done, String total) {
    return '$done ከ$total በማግኘት ላይ';
  }

  @override
  String fileUntil(String date) {
    return 'እስከ $date';
  }

  @override
  String trayToSend(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'የሚላኩ $n',
    );
    return '$_temp0';
  }

  @override
  String get trayHint => 'ፋይልን እንደገና ለመሰየም ተጭነው ይያዙ። እያንዳንዱ ፋይል ከመላኩ በፊት ይጸዳል።';

  @override
  String get trayHintSome => 'ፋይልን እንደገና ለመሰየም ተጭነው ይያዙ። ፎቶዎች እና ቪዲዮዎች ይጸዳሉ። ሌሎች ፋይሎች እንዳሉ ይሄዳሉ።';

  @override
  String get trayTimeSoon => 'በTor ከአንድ ደቂቃ በታች';

  @override
  String trayTimeMinutes(String n) {
    return 'በTor ወደ $n ደቂቃ ገደማ';
  }

  @override
  String get trayTimeSoonDirect => 'ከአንድ ደቂቃ በታች';

  @override
  String trayTimeMinutesDirect(String n) {
    return 'ወደ $n ደቂቃ ገደማ';
  }

  @override
  String get torNeedsTrying => 'የTor ግንኙነት ያስፈልጋል፣ እየሞከረ ነው…';

  @override
  String trayMost(String size) {
    return 'በአንድ ፋይል እስከ $size';
  }

  @override
  String get trayRenameHint => 'እንደገና ለመሰየም ተጭነው ይያዙ';

  @override
  String get trayRenameTitle => 'ፋይሉን እንደገና ሰይም';

  @override
  String get traySpoiler => 'የተሸፈነ';

  @override
  String get filesSearchHint => 'ፋይሎችን በስም ይፈልጉ';

  @override
  String get filesClearSearch => 'ፍለጋውን አጽዳ';

  @override
  String get filesAllTypes => 'ሁሉም ዓይነቶች';

  @override
  String get filesTypeTitle => 'የዚህን ዓይነት ፋይሎች አሳይ';

  @override
  String get filesTypeDocs => 'ሰነዶች';

  @override
  String get filesTypeCode => 'ኮድ እና ጽሑፍ';

  @override
  String get filesTypeAudio => 'ድምፅ';

  @override
  String get filesTypeVideo => 'ቪዲዮዎች';

  @override
  String get filesTypeArchives => 'ማህደሮች';

  @override
  String get filesTypeOther => 'ሌሎች ፋይሎች';

  @override
  String get filesFromAnyone => 'ከማንኛውም ሰው';

  @override
  String filesFrom(String name) {
    return 'ከ፦ $name';
  }

  @override
  String get filesFromTitle => 'ፋይሎችን አሳይ ከ';

  @override
  String get filesSomeone => 'አንድ አባል';

  @override
  String get filesNewest => 'አዲሱ';

  @override
  String get filesOldest => 'የቆየው';

  @override
  String get filesLargest => 'ትልቁ';

  @override
  String get filesOrderTitle => 'ፋይሎችን ደርድር በ';

  @override
  String get filesOnPhone => 'በዚህ ስልክ ላይ';

  @override
  String filesCount(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n ፋይሎች',
      one: '$n ፋይል',
    );
    return '$_temp0';
  }

  @override
  String get filesNoMatch => 'ሌላ ስም ወይም ማጣሪያ ይሞክሩ።';

  @override
  String get filesOpen => 'ክፈት';

  @override
  String get filesShowInChat => 'በውይይቱ ውስጥ አሳይ';

  @override
  String get spoilerLabel => 'የተሸፈነ ፎቶ';

  @override
  String get spoilerTapToSee => 'ለማየት መታ ያድርጉ';

  @override
  String get selectStart => 'ምረጥ';

  @override
  String get selectDone => 'መምረጥ አቁም';

  @override
  String selectCount(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n ተመርጠዋል',
    );
    return '$_temp0';
  }

  @override
  String get filesRemoveDownload => 'የወረደውን አስወግድ';

  @override
  String get filesRemoveDownloadLine => 'ይህ በዚህ ስልክ ላይ ቦታውን ያስለቅቃል። መልእክቱ ይቆያል። ፋይሉ እንደገና ሊወርድ አይችልም፦ ካስፈለገዎት እንደገና እንዲላክ ይጠይቁ።';

  @override
  String get filesRemoveDownloadYes => 'አስወግድ';

  @override
  String get fileNotHere => 'ከዚህ ስልክ ተወግዷል';

  @override
  String sendSheetDiscardTitle(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n ፋይሎች ይጣሉ?',
      one: '$n ፋይል ይጣል?',
    );
    return '$_temp0';
  }

  @override
  String get sendSheetDiscardLine => 'ገና ምንም አልተላከም።';

  @override
  String get sendSheetDiscard => 'ጣል';

  @override
  String get sendSheetKeep => 'ያቆዩአቸው';

  @override
  String get fileDocUnreadable => 'ይህ ሰነድ እዚህ ሊታይ አይችልም። ማስቀመጥ ወይም በሌላ መተግበሪያ መክፈት ይችላሉ።';

  @override
  String get fileDocCut => 'የዚህ ሰነድ ቀሪ ክፍል እዚህ ለማሳየት በጣም ረጅም ነው።';

  @override
  String get mediaProgressPreparingNow => 'በማዘጋጀት ላይ';

  @override
  String get mediaProgressFinishing => 'በማጠናቀቅ ላይ';

  @override
  String archiveMore(String n) {
    return '+ $n ተጨማሪ';
  }

  @override
  String archiveUnpacked(String size) {
    return 'ሲፈታ $size';
  }

  @override
  String get archiveProtected => 'የተጠበቀ';

  @override
  String get settingsShareMenu => 'ውይይቶችን በማጋሪያ ምናሌው አሳይ';

  @override
  String get settingsShareMenuHint => 'ከሌላ መተግበሪያ ሲያጋሩ የቅርብ ጊዜ ውይይቶችዎ በስም ይታያሉ።';

  @override
  String get settingsShareMenuHintLocked => 'የቅርብ ጊዜ ውይይቶችዎ በሌሎች መተግበሪያዎች የማጋሪያ ምናሌዎች በስም የሚታዩት Kryfo ተከፍቶ እያለ ብቻ ነው።';

  @override
  String get settingsShareMenuDisguised => 'Kryfo ሌላ አዶ ለብሶ እያለ ውይይቶችዎ ከማጋሪያ ምናሌው ውጪ ይቆያሉ።';

  @override
  String get connCheckTitle => 'ግንኙነቴን ፈትሽ';

  @override
  String get connCheckLine => 'የሚጋራው ሁሉ ይህ ነው፦ Tor እዚህ እንዴት እንደሚወጣ፣ ምን ያህል ጊዜ እንደወሰደ እና ምን እንዳላለፈ። የIP አድራሻ የለም፣ አካባቢ የለም፣ የድልድይ መስመሮች የሉም፣ መሣሪያዎን የሚጠቅስ ምንም የለም። እስኪቀዱት ወይም እስኪልኩት ድረስ ምንም አይወጣም።';

  @override
  String get connCheckEnglish => 'ፍተሻው በእንግሊዝኛ ነው፣ ስለዚህ በሁሉም ቦታ በተመሳሳይ ይነበባል።';

  @override
  String get connCheckAgain => 'እንደገና ፈትሽ';

  @override
  String get connCheckSend => 'ለMarios ላክ';

  @override
  String get storyRow => 'ታሪክዎን ያጋሩ';

  @override
  String get storyHint => 'Kryfoን ለምን እንደሚጠቀሙ፣ በራስዎ ቃላት። ታሪኮች የሚጋሩት በፈቃድዎ ብቻ ነው።';

  @override
  String get storyHintAnon => 'Kryfoን ለምን እንደሚጠቀሙ፣ በራስዎ ቃላት። ማንነትዎን ሳያሳውቁ መጻፍ ይችላሉ፣ ታሪኮችም የሚጋሩት በፈቃድዎ ብቻ ነው።';

  @override
  String get storyTemplate => 'Kryfoን የምጠቀመው ለምን እንደሆነ፦\n\nበምኖርበት ቦታ የታገደው፦\n\nክልል (አማራጭ)፦\n';

  @override
  String get chatFindingMessage => 'መልእክቱን በመፈለግ ላይ';

  @override
  String get chatMessageGone => 'ያ መልእክት የለም።';

  @override
  String get gifFavTab => 'ተወዳጆች';

  @override
  String get gifFavAdd => 'ወደ ተወዳጆች አክል';

  @override
  String get gifFavAdded => 'ወደ ተወዳጆች ታክሏል';

  @override
  String get gifFavCouldNotAdd => 'ወደ ተወዳጆች ማከል አልተቻለም። እንደገና ይሞክሩ።';

  @override
  String get gifFavRemove => 'ከተወዳጆች አስወግድ';

  @override
  String get gifFavRemoved => 'ከተወዳጆች ተወግዷል';

  @override
  String get gifFavEdit => 'ተወዳጆችን አርትዕ';

  @override
  String get gifFavEditTitle => 'የእርስዎ *ተወዳጆች*';

  @override
  String get gifFavEditHint => 'ቅደም ተከተሉን ለመቀየር ተጭነው ይጎትቱ። ለማስወገድ መስቀሉን መታ ያድርጉ።';

  @override
  String get gifFavKept => 'በዚህ ስልክ ላይ ተመስጥሮ ይቀመጣል። ያለ GIF ፍለጋ ይሠራል።';

  @override
  String get gifFavKeptDesk => 'በዚህ ኮምፒውተር ላይ ተመስጥሮ ይቀመጣል። ያለ GIF ፍለጋ ይሠራል።';

  @override
  String get gifFavEmptyTitle => 'ገና ተወዳጆች የሉም';

  @override
  String get gifFavEmptyLine => 'እዚህ ለማከል በውይይት ወይም በGIFዎች ውስጥ GIF ተጭነው ይያዙ።';

  @override
  String get gifFavMoveEarlier => 'ወደ ፊት አንቀሳቅስ';

  @override
  String get gifFavMoveLater => 'ወደ ኋላ አንቀሳቅስ';

  @override
  String gifFavTileA11y(String number) {
    return 'ተወዳጅ GIF $number';
  }

  @override
  String get groupPhotoRowHint => 'በቡድኑ ያለ ሁሉ ያየዋል';

  @override
  String get groupPhotoYouChanged => 'የቡድኑን ፎቶ ቀይረዋል';

  @override
  String groupPhotoTheyChanged(String name) {
    return '$name የቡድኑን ፎቶ ቀይረዋል';
  }

  @override
  String get groupPhotoYouRemoved => 'የቡድኑን ፎቶ አስወግደዋል';

  @override
  String groupPhotoTheyRemoved(String name) {
    return '$name የቡድኑን ፎቶ አስወግደዋል';
  }

  @override
  String get docTraceNames => 'የደራሲ ስሞች';

  @override
  String get docTraceDates => 'ቀናት';

  @override
  String get docTraceApp => 'የመተግበሪያ እና የመሣሪያ ስሞች';

  @override
  String get docTraceHistory => 'የአርትዖት ታሪክ';

  @override
  String get docTracePaths => 'የአቃፊ መንገዶች';

  @override
  String get docTracePreview => 'የቅድመ እይታ ምስል';

  @override
  String get docTraceTags => 'የዘፈን ዝርዝሮች';

  @override
  String get docTracePhotoDetails => 'የፎቶ ዝርዝሮች';

  @override
  String get docTraceOther => 'ሌሎች የተደበቁ ዝርዝሮች';

  @override
  String get docListSep => '፣ ';

  @override
  String docCleanedLine(String list) {
    return 'ከመላኩ በፊት የጸዳ፦ $list';
  }

  @override
  String get docSendAsItIsTitle => 'እንዳለ ይላክ?';

  @override
  String get docCantCleanLine => 'Kryfo ይህን ፋይል ማጽዳት አይችልም። በትክክል እንዳለ ይሄዳል።';

  @override
  String get docCantCleanLocked => 'በይለፍ ቃል የተጠበቀ ስለሆነ Kryfo ሊያጸዳው አይችልም። በትክክል እንዳለ ይሄዳል።';

  @override
  String get docCantCleanSigned => 'ተፈርሟል፣ ማጽዳቱም ፊርማውን ያበላሻል። በትክክል እንዳለ ይሄዳል።';

  @override
  String get docCantCleanPhoto => 'Kryfo ይህን ፎቶ ማጽዳት አይችልም። በትክክል እንዳለ ይሄዳል።';

  @override
  String get docSendAsItIs => 'እንዳለ ላክ';

  @override
  String get deskBarMinimize => 'አሳንስ';

  @override
  String get deskBarMaximize => 'አስፋ';

  @override
  String get deskBarRestore => 'ወደ ቀድሞ መጠን መልስ';

  @override
  String get appearanceSystemBar => 'የሥርዓቱን የርዕስ አሞሌ ተጠቀም';

  @override
  String get appearanceSystemBarHint => 'Kryfo በሚቀጥለው ጊዜ ሲጀምር ይሠራል';

  @override
  String get reactHeart => 'ልብ';

  @override
  String get reactThumbsUp => 'አውራ ጣት ወደ ላይ';

  @override
  String get reactLaughing => 'መሳቅ';

  @override
  String get reactSurprised => 'መገረም';

  @override
  String get reactSad => 'ማዘን';

  @override
  String get reactFire => 'እሳት';

  @override
  String get reactFokia => 'Fokia';

  @override
  String reactYours(String name) {
    return '$name፣ የእርስዎ';
  }

  @override
  String get reactHoldHint => 'ትልቁን ውጤት አጫውት';

  @override
  String reactChipYours(String name, String count) {
    return '$name፣ $count፣ የእርስዎ። ለመመለስ መታ ያድርጉ';
  }

  @override
  String reactChipTheirs(String name, String count) {
    return '$name፣ $count። የእርስዎን ለማከል መታ ያድርጉ';
  }

  @override
  String get fmtBarLabel => 'ቅርጸት';

  @override
  String get fmtBold => 'ደማቅ';

  @override
  String get fmtItalic => 'ሰያፍ';

  @override
  String get fmtUnderline => 'ከስር አስምር';

  @override
  String get fmtStrike => 'በላዩ ላይ አስምር';

  @override
  String get fmtCode => 'ኮድ';

  @override
  String get fmtSpoiler => 'የተሸፈነ';

  @override
  String get fmtLink => 'ሊንክ';

  @override
  String get fmtQuote => 'ጥቅስ';

  @override
  String get fmtList => 'ዝርዝር';

  @override
  String get fmtLinkHint => 'ሊንክ ይለጥፉ ወይም ይተይቡ';

  @override
  String get fmtLinkAdd => 'ሊንክ አክል';

  @override
  String get fmtLinkCancel => 'ቃላቱን እንዳሉ ተዋቸው';

  @override
  String get fmtLinkSheetTitle => 'ይህን ሊንክ ይክፈቱ?';

  @override
  String fmtLinkSheetLine(String words) {
    return 'ጽሑፉ «$words» ይላል። በእርግጥ የሚሄደው እዚህ ነው፦';
  }

  @override
  String get fmtLinkOpen => 'ክፈት';

  @override
  String get fmtLinkCopy => 'አድራሻውን ቅዳ';

  @override
  String get fmtLinkCopied => 'አድራሻው ተቀድቷል';

  @override
  String get fmtSpoilerHidden => 'የተደበቁ ቃላት፣ ለማሳየት መታ ያድርጉ';

  @override
  String get fmtCodeLabel => 'ኮድ';

  @override
  String get fmtCopy => 'ቅዳ';

  @override
  String get fmtCopied => 'ተቀድቷል';

  @override
  String get fmtCopyCode => 'ኮዱን ቅዳ';

  @override
  String get reactHoldPill => 'ለትልቁ ውጤት ❤️ 🔥 😂 ወይም Fokiaን ተጭነው ይያዙ';

  @override
  String get fmtTipLead => 'ለመቅረጽ ጽሑፍ ይምረጡ፣ ወይም ይተይቡ';

  @override
  String get fmtTipSamples => '**ደማቅ** _ሰያፍ_ ||የተሸፈነ||';

  @override
  String get backupTipPill => 'ማንኛውም ነገር ቢከሰት በየጊዜው ምትኬ ይያዙ';

  @override
  String get linkCheckPillChecking => 'ሊንኩን በማረጋገጥ ላይ…';

  @override
  String get linkCheckPillRetrying => 'ማረጋገጥ አልተቻለም፣ እንደገና በመሞከር ላይ';

  @override
  String get sendSheetOpenInGallery => 'በማዕከለ ስዕላት ክፈት';

  @override
  String get pickNotOnPhone => 'ምንም ፎቶ አልደረሰም። በደመና ላይ ብቻ ከሆነ፣ መጀመሪያ በGoogle ፎቶዎች ይክፈቱት።';

  @override
  String get settingsBlockAi => 'AIን እና ስክሪንሾቶችን አግድ';

  @override
  String get settingsBlockAiLine => 'ስክሪንሾቶችን ያግዳል፣ Gemini እና ሌሎች ረዳቶችም Kryfoን እንዳያነቡ ያደርጋል።';

  @override
  String get settingsBlockAiLineDesk => 'የKryfo መስኮት ስክሪንሾቶችን እና የማያ ቀረጻን ያግዳል፣ ከWindows Recall ውጭም ያደርገዋል።';

  @override
  String get shareOfflineRow => 'Kryfoን ያለ ኢንተርኔት አጋራ';

  @override
  String get shareOfflineRowHint => 'ኢንተርኔት አያስፈልግም';

  @override
  String get shareNoKryfoYet => 'እስካሁን Kryfo የላቸውም?';

  @override
  String get shareGiveOffline => 'ያለ ኢንተርኔት ስጧቸው፣ ከስልክ ወደ ስልክ';

  @override
  String get sharePickTitle => 'Kryfoን አጋራ';

  @override
  String get sharePickHead => 'ኢንተርኔት የለም?\n*አስተላልፉት።*';

  @override
  String get sharePickLine => 'Kryfoን አጠገብዎ ላለ ሰው ይስጡ። የመተግበሪያ መደብር የለም፣ ኢንተርኔት የለም፣ መሃል ላይ ማንም የለም።';

  @override
  String get shareHow => 'እንዴት';

  @override
  String get sharePhoneToPhone => 'ከስልክ ወደ ስልክ';

  @override
  String get shareBest => 'ምርጥ';

  @override
  String get sharePhoneHint => 'ስልክዎ ትንሽ Wi-Fi ይፈጥራል። እነሱ ይቃኛሉ፣ ከዚያ ያወርዳሉ።';

  @override
  String get sharePhoneHintOwn => 'ሆትስፖትዎን ያብሩ። እነሱ ይቃኛሉ፣ ከዚያ ያወርዳሉ።';

  @override
  String get shareSendFileHint => 'Quick Share፣ ብሉቱዝ ወይም ማንኛውም መተግበሪያ';

  @override
  String get shareUsb => 'በUSB ፍላሽ ወይም በSD ካርድ ላይ አስቀምጥ';

  @override
  String get shareUsbHint => 'በኋላ ለሚያገኙት ሰው';

  @override
  String get shareYourWords => 'የእርስዎ Kryfo 4 ቃላት';

  @override
  String get shareTheirsShowSame => 'የእነሱ Kryfo ሲጫን እነዚሁኑ 4 ቃላት ያሳያል።';

  @override
  String sharePickFoot(String version, String size) {
    return 'Kryfo $version · $size · ለAndroid ስልኮች። iPhone ከApp Store ብቻ ነው የሚጭነው።';
  }

  @override
  String shareMb(int mb) {
    final intl.NumberFormat mbNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String mbString = mbNumberFormat.format(mb);

    return '$mbString MB';
  }

  @override
  String get shareStepOneTheirs => 'ደረጃ 1 ከ2 · የእነሱ ስልክ';

  @override
  String get shareMakingWifi => 'ትንሽ Wi-Fi እየተፈጠረ ነው';

  @override
  String get shareMakingWifiLine => 'ለዚህ ስልክ እና ለእነሱ ብቻ። ጥቂት ሰከንዶች።';

  @override
  String get shareScanToJoin => 'የእኔን Wi-Fi ለመቀላቀል ይቃኙ';

  @override
  String get shareQrJoinLabel => 'Wi-Fiን ለመቀላቀል QR ኮድ';

  @override
  String get shareNetwork => 'አውታረ መረብ';

  @override
  String get sharePassword => 'የይለፍ ቃል';

  @override
  String get shareOnlyTheseTwo => 'ለዚህ ስልክ እና ለእነሱ ብቻ። ከኢንተርኔት ጋር አልተገናኘም።';

  @override
  String get shareLeftWifi => 'ለዚህ ሲባል ስልክዎ የራሱን Wi-Fi ለቋል። ማጋራቱን እስኪያቆሙ ድረስ Kryfo የሞባይል ዳታ ይጠቀማል።';

  @override
  String get shareTheyreConnected => 'ተገናኝተዋል';

  @override
  String get shareStepOneHotspot => 'ደረጃ 1 ከ2 · የእርስዎ ሆትስፖት';

  @override
  String get shareTurnOnHotspot => 'ሆትስፖትዎን ያብሩ';

  @override
  String get shareOwnLine => 'በዚህ የAndroid ስሪት ላይ Kryfo Wi-Fiን ራሱ መፍጠር አይችልም። በቅንብሮች ውስጥ አንድ ማብሪያ ብቻ ነው።';

  @override
  String get shareOpenHotspotSettings => 'የሆትስፖት ቅንብሮችን ክፈት';

  @override
  String get shareOwnStep2 => 'የWi-Fi ሆትስፖትን ያብሩ';

  @override
  String get shareOwnStep3 => 'ወደ Kryfo ይመለሱ';

  @override
  String get shareHotspotOn => 'ሆትስፖትዎ በርቷል';

  @override
  String get shareWaitingHotspot => 'ሆትስፖትዎን በመጠበቅ ላይ';

  @override
  String get shareOwnJoinLine => 'እነሱ ከራሳቸው የWi-Fi ቅንብሮች፣ በቅንብሮችዎ ላይ በሚታየው ስም እና የይለፍ ቃል ይቀላቀላሉ። የሞባይል ዳታዎ ከበራ፣ ተገናኝተው እስካሉ ድረስ ሊጠቀሙበት ይችላሉ።';

  @override
  String get shareStepTwo => 'ደረጃ 2 ከ2 · የእነሱ ካሜራ';

  @override
  String get shareScanToDownload => 'ለማውረድ ይቃኙ';

  @override
  String get shareQrPageLabel => 'Kryfoን ለማውረድ QR ኮድ';

  @override
  String shareOrOpen(String link) {
    return 'ወይም ይክፈቱ፦ $link';
  }

  @override
  String get shareWhileOpen => 'ይህ ኮድ የሚሰራው ይህ ማያ ገጽ ክፍት እስካለ ድረስ ነው።';

  @override
  String shareDownloadsDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ማውረዶች ተጠናቀዋል',
      one: 'ማውረድ ተጠናቋል',
    );
    return '$_temp0';
  }

  @override
  String shareDownloading(int done, int total) {
    final intl.NumberFormat doneNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String doneString = doneNumberFormat.format(done);
    final intl.NumberFormat totalNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'በማውረድ ላይ · $doneString ከ$totalString MB';
  }

  @override
  String get shareReadyNext => 'ለሚቀጥለው ሰው ዝግጁ';

  @override
  String get shareWaitingThem => 'እነሱን በመጠበቅ ላይ';

  @override
  String get shareTheirsWillShow => 'የእነሱ Kryfo የሚያሳየው';

  @override
  String get shareCheckTogether => 'አብረው ያረጋግጡ';

  @override
  String get shareKeepOpen => 'እስኪጨርሱ ድረስ ይህን ማያ ገጽ ክፍት ያድርጉት።';

  @override
  String get shareStop => 'ማጋራት አቁም';

  @override
  String get shareCheckTitle => '4ቱን ቃላት ያረጋግጡ';

  @override
  String get shareSameWords => 'ተመሳሳይ *4 ቃላት?*';

  @override
  String get shareSameOk => '4ቱ ቃላት መምታታትን ለማስተዋል ይረዳሉ። እውነተኛ መሆኑን እርግጠኛ ለመሆን፣ በራስዎ Wi-Fi ወይም በኬብል ያጋሩት።';

  @override
  String get shareSameBad => 'የተለያዩ ቃላት፦ እንዳይጠቀሙበት እና እንዲሰርዙት ይንገሯቸው።';

  @override
  String get shareBackToSharing => 'ወደ ማጋራት ተመለስ';

  @override
  String get shareDoneHead => 'Kryfo *ተላልፏል*';

  @override
  String shareDoneLine(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ሰዎች ከእርስዎ አግኝተዋል።',
      one: '$countString ሰው ከእርስዎ አግኝቷል።',
    );
    return '$_temp0 ከመጠቀማቸው በፊት 4ቱን ቃላት እንዲያረጋግጡ ይጠይቁ።';
  }

  @override
  String get shareDoneOwn => 'ማጋራት ጠፍቷል። ሆትስፖትዎ አሁንም በርቷል፣ ሲጨርሱ ያጥፉት።';

  @override
  String get shareNothingKept => 'ማን እንዳወረደ ምንም አይቀመጥም።';

  @override
  String get shareWifiOffKept => 'ትንሹ Wi-Fi እንደገና ጠፍቷል። ማን እንዳወረደ ምንም አይቀመጥም።';

  @override
  String shareCheckVersionLine(String version) {
    return 'በእነሱም ላይ Kryfo $version መታየት አለበት። የቆየ ስሪት? እንዲሰርዙት ይጠይቁ።';
  }

  @override
  String shareRxVersionLine(String version) {
    return 'ይህ ቅጂ Kryfo $version ነው። የጓደኛዎ ማያ ገጽ ተመሳሳይ ስሪት ማሳየት አለበት።';
  }

  @override
  String sharePageVersion(String version) {
    return 'ይህ Kryfo $version ነው። መጀመሪያ ሲከፈት ተመሳሳይ ስሪት ያሳያል።';
  }

  @override
  String get sharePageAfter => 'ከጫኑ በኋላ የወረደውን ፋይል ይሰርዙ እና ይህን Wi-Fi ይርሱት።';

  @override
  String get shareDeskOwnUnchecked => 'እስካሁን ከይፋዊው ልቀት ጋር አልተመሳከረም። Tor ሲገናኝ Kryfo ያረጋግጠዋል።';

  @override
  String get shareDeskOwnOther => 'ከይፋዊው ልቀት ጋር አይዛመድም፣ ስለዚህ Kryfo አያጋራውም።';

  @override
  String get shareDeskOwnCheckHead => 'Kryfo የሚያጋራው ያረጋገጣቸውን ጫኚዎች ብቻ ነው';

  @override
  String get shareWifiOffKryfoKept => 'ትንሹ Wi-Fi እንደገና ጠፍቷል። Kryfo ማን እንዳወረደ ምንም አያስቀምጥም።';

  @override
  String get shareShowMyQr => 'እኔን ለማከል የእኔን QR አሳይ';

  @override
  String get shareStopped => 'ማጋራት ቆሟል';

  @override
  String get shareStoppedZero => 'በዚህ ጊዜ ማንም አላወረደም። ትንሹ Wi-Fi እንደገና ጠፍቷል።';

  @override
  String get shareStoppedZeroOwn => 'በዚህ ጊዜ ማንም አላወረደም። ሆትስፖትዎ አሁንም በርቷል፣ ሲፈልጉ በቅንብሮች ያጥፉት።';

  @override
  String get shareStoppedLeft => 'የማጋራት ማያ ገጹ ተዘግቷል፣ ስለዚህ Kryfo ማጋራቱን አቁሟል። በሂደት ላይ የነበረ ማውረድ ለመጨረስ 2 ደቂቃ አግኝቷል።';

  @override
  String get shareStoppedLock => 'Kryfo ተቆልፏል፣ ስለዚህ ማጋራቱ ቆሟል። በሂደት ላይ የነበረ ማውረድ ለመጨረስ 2 ደቂቃ አግኝቷል።';

  @override
  String get shareStoppedGuess => 'አንድ ሰው በጣም ብዙ የተሳሳቱ ሊንኮችን ሞክሯል፣ ስለዚህ Kryfo ለደህንነት ቆሟል። አዲስ ኮድ ለማግኘት እንደገና ይጀምሩ።';

  @override
  String get shareStartAgain => 'እንደገና ጀምር';

  @override
  String get shareFailedHead => 'ስልክዎ Wi-Fiን አላስጀመረም';

  @override
  String get shareFailedLine => 'ይህ የሚሆነው ሆትስፖትዎ ወይም ሌላ የWi-Fi ማጋራት ቀድሞ ሲበራ ነው። ያጥፉት፣ ከዚያ እንደገና ይሞክሩ።';

  @override
  String get shareFileInstead => 'በምትኩ የመተግበሪያ ፋይሉን ላክ';

  @override
  String shareSignedSize(String size) {
    return '$size · በKryfo የተፈረመ';
  }

  @override
  String get shareFileLine => 'Quick Share እና ብሉቱዝ ያለ ኢንተርኔት ይሰራሉ። ከጫኑ በኋላ 4ቱን ቃላት አብረው ያረጋግጡ።';

  @override
  String get shareChooseApp => 'መተግበሪያ ይምረጡ';

  @override
  String get shareUsbLine => 'ፍላሹን ይሰኩ ወይም ካርዱን ያስገቡ፣ ከዚያ ይምረጡት። Kryfo የመተግበሪያ ፋይሉን እና 4ቱ ቃላት ያሉበት አጭር ማስታወሻ ያስቀምጣል።';

  @override
  String get shareUsbNoteHint => '4ቱ ቃላት እና እንዴት እንደሚረጋገጡ';

  @override
  String get shareChooseWhere => 'ቦታ ይምረጡ';

  @override
  String get shareUsbPlace => 'ፍላሹ ወይም ካርዱ';

  @override
  String get shareSaveToUsb => 'በUSB ላይ አስቀምጥ';

  @override
  String shareCopyingTo(String place) {
    return 'Kryfo እየተቀዳ ነው፦ $place';
  }

  @override
  String get shareKeepPlugged => 'እስኪጨርስ ድረስ ተሰክቶ ይቆይ።';

  @override
  String shareSavedTo(String place) {
    return 'ተቀምጧል፦ *$place*';
  }

  @override
  String get shareSavedLater => 'በኋላ ለሚያገኘው፦ መተግበሪያውን ይጫኑ፣ ከዚያ 4ቱ ቃላቱ ከማስታወሻው ጋር መመሳሰላቸውን ያረጋግጡ።';

  @override
  String shareNoSpace(String place) {
    return 'በቂ ቦታ የለም፦ $place';
  }

  @override
  String shareNoSpaceLine(String need, String free) {
    return 'Kryfo እዚያ $need ያስፈልገዋል። ነፃ ያለው $free ነው።';
  }

  @override
  String get shareSaveFailed => 'Kryfo እዚያ ማስቀመጥ አልቻለም';

  @override
  String get shareSaveFailedLine => 'ፍላሹ ወይም ካርዱ ተነቅሎ ሊሆን ይችላል። እንደገና ይሞክሩ ወይም ሌላ ቦታ ይምረጡ።';

  @override
  String get shareChooseAnother => 'ሌላ ቦታ ይምረጡ';

  @override
  String shareNoteTitle(String version) {
    return 'Kryfo $version ለAndroid';
  }

  @override
  String shareNoteHow(String file) {
    return '$fileን ይጫኑ፣ ከዚያ ይክፈቱት። Kryfo መጀመሪያ ሲከፈት 4 ቃላት ያሳያል። እነዚህ መሆን አለባቸው፦';
  }

  @override
  String get shareNoteSame => 'ከF-Droid፣ GitHub እና kryfo.app የሚመጣ እያንዳንዱ ቅጂ እነዚሁኑ ቃላት ያሳያል። የተለያዩ ቃላት? አይጠቀሙበት። ይሰርዙት።';

  @override
  String shareWordsSaid(String words) {
    return '4ቱ ቃላት፦ $words';
  }

  @override
  String get sharePageFriend => 'አንድ ሰው Kryfoን ከእርስዎ ጋር እያጋራ ነው። ኢንተርኔት አያስፈልግም።';

  @override
  String sharePageDownload(String size) {
    return 'Kryfoን አውርድ · $size';
  }

  @override
  String get sharePageForAndroid => 'ለAndroid ስልኮች';

  @override
  String get sharePageForAndroidNewer => 'ለAndroid ስልኮች። ይህ ፋይል ለአዳዲስ ስልኮች ነው። የቆየ ስልክ “መተግበሪያው አልተጫነም” ካለ፣ በኋላ Kryfoን ከkryfo.app ወይም ከF-Droid ያግኙ።';

  @override
  String get sharePageThen => 'ከዚያ';

  @override
  String get sharePageStep1 => 'አሳሽዎ ከጠየቀ አቆይ የሚለውን ይንኩ';

  @override
  String get sharePageStep2 => 'ፋይሉን ይክፈቱ እና ከዚህ አሳሽ መጫንን ይፍቀዱ';

  @override
  String get sharePageStep3 => 'Kryfoን ይክፈቱ እና 4ቱን ቃላት ከሚያጋራው ሰው ጋር ያረጋግጡ';

  @override
  String get sharePageWordsLabel => 'የሚያጋራው ሰው Kryfo እነዚህን 4 ቃላት ያሳያል';

  @override
  String get sharePageWordsLine => 'Kryfo መጀመሪያ ሲከፍቱት ያሳያቸዋል። የተለያዩ ቃላት? አይጠቀሙበት። ይሰርዙት።';

  @override
  String sharePageVerifier(String start, String end) {
    return 'AppVerifier አለዎት? አሻራው በ$start ይጀምራል፣ በ$end ያበቃል።';
  }

  @override
  String get sharePageIosA => 'ይህ ገጽ ለAndroid ስልኮች Kryfo አለው።';

  @override
  String get sharePageIosB => 'iPhone መተግበሪያዎችን የሚጭነው ከApp Store ብቻ ነው።';

  @override
  String get shareRxIsReal => 'ይህ እውነተኛው Kryfo ነው?';

  @override
  String get shareRxCompare => 'እነዚህን *4 ቃላት* ያነጻጽሩ';

  @override
  String get shareRxLine => 'ያጋራዎት ሰው ተመሳሳይ 4 ቃላት ያያል። ቃላቱ መምታታትን ለማስተዋል ይረዳሉ። እውነተኛ መሆኑን እርግጠኛ ለመሆን፣ በጓደኛዎ የራሱ Wi-Fi ወይም በኬብል ያግኙት።';

  @override
  String get shareRxSigned => 'ከF-Droid፣ GitHub እና kryfo.app በሚመጣ በእያንዳንዱ የAndroid ቅጂ ላይ ተመሳሳይ ቃላት';

  @override
  String get shareRxDifferent => 'የተለያዩ ቃላት? አይጠቀሙበት። ይሰርዙት እና Kryfoን እንደገና ያግኙ።';

  @override
  String get shareRxTheyDont => 'አይመሳሰሉም';

  @override
  String get shareRxTheyMatch => 'ይመሳሰላሉ';

  @override
  String get shareRxWelcome => 'እንኳን ወደ *Kryfo* በደህና መጡ';

  @override
  String get shareRxWelcomeLine => 'ቃላቱ ይመሳሰላሉ። እናዘጋጀው።';

  @override
  String get shareRxSetUp => 'Kryfoን አዘጋጅ';

  @override
  String get shareGiveOfflinePc => 'ከዚህ ኮምፒውተር ያለ ኢንተርኔት ይስጧቸው';

  @override
  String get shareKryfoWindows => 'Kryfo ለWindows';

  @override
  String get shareKryfoLinux => 'Kryfo ለLinux';

  @override
  String get shareKryfoAndroid => 'Kryfo ለAndroid ስልኮች';

  @override
  String get shareDeskPickLine => 'Kryfoን ከዚህ ኮምፒውተር በቀጥታ በአጠገብዎ ላሉ ሰዎች ይስጡ። የመተግበሪያ መደብር የለም፣ መሃል ማንም የለም።';

  @override
  String get shareDeskSmallWifi => 'ትንሽ Wi-Fi ይፍጠሩ';

  @override
  String get shareDeskSmallHintWin => 'ለዚህ ኮምፒውተር እና ለእነሱ ብቻ፣ በሕዝብ ቦታዎች ውስጥ በጣም ደህንነቱ የተጠበቀ መንገድ። Windows መፍጠር ካልቻለ የሆትስፖት ቅንብሮቹን እንከፍታለን።';

  @override
  String get shareDeskSmallHintLinux => 'ለዚህ ኮምፒውተር እና ለእነሱ ብቻ፣ በሕዝብ ቦታዎች ውስጥ በጣም ደህንነቱ የተጠበቀ መንገድ።';

  @override
  String get shareDeskLan => 'በዚህ Wi-Fi ወይም አውታረ መረብ ላይ';

  @override
  String get shareDeskLanHint => 'ለሌሎች ኮምፒውተሮች። ሊንክ ይከፍታሉ፣ ከዚያ ያወርዳሉ።';

  @override
  String get shareDeskLanPhones => 'የAndroid ስልኮች በትንሽ Wi-Fi ወይም በUSB ፍላሽ ያገኙታል፤ ስለዚህ በዚህ ኔትወርክ ላይ ያለ ማንም ፋይሉን መቀየር አይችልም።';

  @override
  String get shareDeskLanPhonesUsb => 'የAndroid ስልኮች በUSB ፍላሽ ያገኙታል፤ ስለዚህ በዚህ ኔትወርክ ላይ ያለ ማንም ፋይሉን መቀየር አይችልም።';

  @override
  String get sharePageAndroidLan => 'ይህ ኮምፒውተር Kryfo ለAndroidን የሚሰጠው በራሱ Wi-Fi ወይም በUSB ፍላሽ ብቻ ነው፤ ስለዚህ በጋራ ኔትወርክ ላይ ያለ ማንም ፋይሉን መቀየር አይችልም። ጓደኛዎን ከእነዚህ አንዱን ይጠይቁ።';

  @override
  String get shareDeskReplaceHead => 'ተመሳሳይ ስም ያላቸውን ፋይሎች ይተኩ?';

  @override
  String get shareDeskReplaceLine => 'ይህ አቃፊ እነዚህ ስሞች ያሏቸው ፋይሎች አሉት። የKryfo ቅጂዎች ቦታቸውን ይይዛሉ።';

  @override
  String get shareDeskReplace => 'ተካ';

  @override
  String get shareDeskUsb => 'በUSB ፍላሽ ወይም በአቃፊ ውስጥ አስቀምጥ';

  @override
  String get shareDeskWhat => 'ይህ ኮምፒውተር የሚያጋራው';

  @override
  String get shareDeskReady => 'ዝግጁ';

  @override
  String get shareDeskNoCopy => 'በዚህ ኮምፒውተር ላይ እስካሁን የጫኚው ቅጂ የለም';

  @override
  String get shareDeskAndroidRow => 'Android ስልኮች';

  @override
  String get shareDeskAndroidGet => 'እስካሁን በዚህ ኮምፒውተር ላይ የለም። አንድ ጊዜ በTor ያግኙት።';

  @override
  String get shareDeskMakingLine => 'ለዚህ ኮምፒውተር እና ለስልካቸው ብቻ። ጥቂት ሰከንዶች።';

  @override
  String get shareDeskOnlyTwo => 'ለዚህ ኮምፒውተር እና ለስልካቸው ብቻ። ከኢንተርኔት ጋር አልተገናኘም።';

  @override
  String get shareDeskOnlineLine => 'ለዚህ ኮምፒውተር እና ለስልካቸው ብቻ። ተገናኝተው ሳሉ የዚህን ኮምፒውተር ኢንተርኔት መጠቀም ይችላሉ።';

  @override
  String get shareDeskLeftWifi => 'ይህ ኮምፒውተር ለዚህ ሲል የራሱን Wi-Fi ለቅቋል። ማጋራቱን ሲያቆሙ እንደገና ይገናኛል።';

  @override
  String get shareDeskStepWin => 'ደረጃ 1 ከ2 · የWindows ሆትስፖት';

  @override
  String get shareDeskTurnOnWin => 'በWindows ውስጥ የሞባይል ሆትስፖትን ያብሩ';

  @override
  String get shareDeskWinLine => 'የዚህ ኮምፒውተር Wi-Fi ለKryfo አውታረ መረብ መፍጠር አይችልም። Windows ግን በአንድ ማብሪያ ይችላል።';

  @override
  String get shareDeskWinStep2 => 'የሞባይል ሆትስፖትን ያብሩ';

  @override
  String get shareDeskWinOn => 'የሞባይል ሆትስፖት በርቷል';

  @override
  String get shareDeskWinWaiting => 'የሞባይል ሆትስፖትን በመጠበቅ ላይ';

  @override
  String get shareDeskWinJoin => 'Windows እዚያ በሚያሳየው ስም እና የይለፍ ቃል ይገናኛሉ። ይህ ኮምፒውተር መስመር ላይ ከሆነ፣ ተገናኝተው ሳሉ ኢንተርኔቱን መጠቀም ይችላሉ።';

  @override
  String get shareDeskOnWifi => 'በዚህ Wi-Fi ላይ';

  @override
  String get shareDeskFirewall => 'Windows Kryfo ይህን አውታረ መረብ እንዲደርስ ይፈቀድ እንደሆነ ይጠይቃል። የግል አውታረ መረቦችን ይምረጡ።';

  @override
  String get shareDeskOnlyNetwork => 'በዚህ አውታረ መረብ ላይ ብቻ። ከኢንተርኔት አይደረስበትም።';

  @override
  String get shareDeskOnlySmall => 'በዚህ ትንሽ Wi-Fi ላይ ብቻ።';

  @override
  String get shareDeskNewLink => 'ይህን በከፈቱ ቁጥር ሊንኩ አዲስ ነው።';

  @override
  String get shareDeskPublicHint => 'በካፌ ወይም በሌላ የሕዝብ Wi-Fi ላይ በምትኩ ትንሽ Wi-Fi ይፍጠሩ ወይም USB ፍላሽ ይጠቀሙ።';

  @override
  String get shareDeskPublicHintUsb => 'በካፌ ወይም በሌላ የሕዝብ Wi-Fi ላይ በምትኩ USB ፍላሽ ይጠቀሙ።';

  @override
  String get shareDeskCanGet => 'ሊያገኙ የሚችሉት · 4ቱን ቃላት ያረጋግጡ';

  @override
  String shareDeskStartsWith(String command, String hex) {
    return '$command በ$hex ይጀምራል';
  }

  @override
  String get shareDeskSameAndroid => 'ከF-Droid፣ GitHub እና kryfo.app በሚመጣ በእያንዳንዱ የAndroid ቅጂ ላይ ተመሳሳይ ቃላት';

  @override
  String shareDeskPhonesSee(String name) {
    return 'ሊንኩን የሚከፍቱ ስልኮች «ይህ ኮምፒውተር $name ብቻ አለው» ያያሉ።';
  }

  @override
  String get shareDeskKeepOpen => 'እስኪጨርሱ ድረስ ይህን መስኮት ክፍት ያድርጉት።';

  @override
  String get shareDeskBlockedHead => 'ሌላው መሣሪያ ይህን ኮምፒውተር መድረስ አልቻለም';

  @override
  String get shareDeskBlockedWin => 'ሁለታችሁም በአንድ Wi-Fi ላይ መሆናችሁን ያረጋግጡ። Windows ስለKryfo ከጠየቀ በግል አውታረ መረቦች ላይ ይፍቀዱለት።';

  @override
  String get shareDeskBlockedLinux => 'በዚህ ኮምፒውተር ላይ ያለ ፋየርዎል Kryfoን እየከለከለ ሊሆን ይችላል። ይፍቀዱለት፣ ወይም USB ፍላሽ ይጠቀሙ።';

  @override
  String get shareDeskUseUsb => 'በምትኩ USB ፍላሽ ይጠቀሙ';

  @override
  String get shareDeskUseUsbShort => 'USB ፍላሽ ይጠቀሙ';

  @override
  String get shareDeskPublicHead => 'ይህ አውታረ መረብ ለማጋራት ሊያገለግል አይችልም';

  @override
  String get shareDeskPublicLine => 'እዚህ ይህ ኮምፒውተር ከኢንተርኔት ሊደረስበት ስለሚችል Kryfo ገጽ አይከፍትበትም። በምትኩ ትንሽ Wi-Fi ይፍጠሩ ወይም USB ፍላሽ ይጠቀሙ።';

  @override
  String get shareDeskPublicLineUsb => 'እዚህ ይህ ኮምፒውተር ከኢንተርኔት ሊደረስበት ስለሚችል Kryfo ገጽ አይከፍትበትም። በምትኩ USB ፍላሽ ይጠቀሙ።';

  @override
  String get shareDeskOfflineHead => 'ይህ ኮምፒውተር በምንም አውታረ መረብ ላይ የለም';

  @override
  String get shareDeskOfflineLine => 'ከWi-Fi ጋር ይገናኙ፣ ትንሽ Wi-Fi ይፍጠሩ ወይም USB ፍላሽ ይጠቀሙ።';

  @override
  String get shareDeskOfflineLineUsb => 'ከWi-Fi ወይም ከአውታረ መረብ ጋር ይገናኙ፣ ወይም USB ፍላሽ ይጠቀሙ።';

  @override
  String get shareDeskFailedHead => 'ይህ ኮምፒውተር Wi-Fiን አልጀመረም';

  @override
  String get shareDeskFailedLine => 'Wi-Fiው ሥራ ላይ ወይም ጠፍቶ ሊሆን ይችላል። እንደገና ይሞክሩ፣ ወይም በዚህ Wi-Fi ላይ ያጋሩ።';

  @override
  String get shareDeskNoPageHead => 'Kryfo ገጹን መክፈት አልቻለም';

  @override
  String get shareDeskNoPageLine => 'እንደገና ይሞክሩ። መደጋገሙ ከቀጠለ USB ፍላሽ ይጠቀሙ።';

  @override
  String get shareDeskPageOff => 'ገጹ ጠፍቷል፣ ፖርቱም ተዘግቷል።';

  @override
  String get shareDeskWinOffLine => 'የKryfo ገጽ ጠፍቷል። ሲጨርሱ በWindows ቅንብሮች ውስጥ የሞባይል ሆትስፖትን ያጥፉ።';

  @override
  String get shareDeskStoppedZero => 'በዚህ ጊዜ ማንም አላወረደም። ገጹ ጠፍቷል፣ ፖርቱም ተዘግቷል።';

  @override
  String get shareDeskUsbLine => 'የሚቀመጠውን ይምረጡ፣ ከዚያ ፍላሹን ወይም አቃፊውን። 4ቱን ቃላት የያዘ አጭር ማስታወሻ አብሮ ይሄዳል።';

  @override
  String get shareDeskNoteHint => '4ቱ ቃላት እና የሃሽ ትዕዛዞቹ';

  @override
  String get shareDeskTotal => 'ድምር';

  @override
  String get shareDeskChooseFolder => 'አቃፊ ይምረጡ';

  @override
  String get shareDeskOpenFolder => 'አቃፊውን ክፈት';

  @override
  String get shareDeskSavedLater => 'በኋላ የሚያገኘው ሰው፦ ከማስኬዱ በፊት የፋይሉን 4 ቃላት ወይም ሃሽ ከማስታወሻው ጋር ያነጻጽር።';

  @override
  String get shareDeskSpaceFewer => 'የአንድ ፋይል ምልክት ያንሡ ወይም ሌላ ቦታ ይምረጡ።';

  @override
  String get shareDeskSpaceOther => 'ሌላ ቦታ ይምረጡ።';

  @override
  String get shareDeskPickFewer => 'ያነሱ ፋይሎችን ይምረጡ';

  @override
  String shareDeskNoteTitle(String version) {
    return 'Kryfo $version፣ ያለ ኢንተርኔት የተላለፈ';
  }

  @override
  String get shareDeskNoteCheck => 'ፋይልን ከማስኬድዎ ወይም ከመጫንዎ በፊት ያረጋግጡ። የኮምፒውተር ፋይል SHA-256 ሃሽ ከታች ባሉት ተመሳሳይ ፊደሎች ይጀምራል። የAndroid ፋይል Kryfo መጀመሪያ ሲከፈት 4 ቃላቱን ያሳያል።';

  @override
  String get shareDeskNoCopyHead => 'ይህ ኮምፒውተር እስካሁን የጫኚው ቅጂ የለውም';

  @override
  String get shareDeskNoCopyWin => 'Kryfo በማዋቀሪያ ፋይል ሲጫን አንድ ቅጂ ያስቀምጣል። የzip እና የቆዩ ጭነቶች የላቸውም።';

  @override
  String get shareDeskNoCopyLinux => 'install.sh የመጣበትን tar.gz ሲሰጠው Kryfo አንድ ቅጂ ያስቀምጣል።';

  @override
  String get shareDeskStillAndroid => 'አሁንም Kryfo ለAndroid ስልኮች መስጠት ይችላል።';

  @override
  String get shareDeskGetAndroidLine => 'በTor ካገኙት በኋላ Kryfo ለAndroid ስልኮች መስጠት ይችላል።';

  @override
  String get shareDeskGetAndroid => 'የAndroid ስሪቱን ያግኙ';

  @override
  String get shareDeskOtherTitle => 'ሌሎቹን ስሪቶች ያግኙ';

  @override
  String get shareDeskOtherHead => '*በTor* ያግኟቸው';

  @override
  String get shareDeskOtherHeadRunning => '*በTor* በማግኘት ላይ';

  @override
  String get shareDeskOtherLine => 'ከKryfo የልቀት ገጽ። እያንዳንዱ ፋይል ከመቀመጡ በፊት በKryfo ቼክሰሞች እና የፊርማ ቁልፍ ይረጋገጣል።';

  @override
  String get shareDeskOtherKeep => 'እስከዚያው Kryfoን መጠቀም መቀጠል ይችላሉ።';

  @override
  String get shareDeskOtherTor => 'የዚህ የKryfo ስሪት ፋይሎች ብቻ። ምንም ነገር በራሱ አይጀምርም።';

  @override
  String shareDeskAlready(String size) {
    return 'አስቀድሞ በዚህ ኮምፒውተር ላይ · $size';
  }

  @override
  String get shareDeskAndroidMost => 'Android · አብዛኞቹ ስልኮች';

  @override
  String get shareDeskAndroidOlder => 'Android · የቆዩ ስልኮች';

  @override
  String get shareDeskMostHint => 'ትንሹ ፋይል፣ ለአብዛኞቹ ስልኮች';

  @override
  String get shareDeskChecked => 'ተረጋግጧል';

  @override
  String get shareDeskNext => 'ቀጣይ';

  @override
  String get shareDeskNotKept => 'አልተቀመጠም';

  @override
  String get shareDeskConnecting => 'በTor በመገናኘት ላይ';

  @override
  String shareDeskOf(int done, String total) {
    return '$done ከ$total';
  }

  @override
  String get shareDeskFetchSig => 'በKryfo አልተፈረመም፣ ስለዚህ ተሰርዟል';

  @override
  String get shareDeskFetchHash => 'ከKryfo ቼክሰሞች ጋር አልተዛመደም፣ ስለዚህ ተሰርዟል';

  @override
  String get shareDeskFetchSpace => 'በዚህ ኮምፒውተር ላይ በቂ ቦታ የለም';

  @override
  String get shareDeskFetchNet => 'ግንኙነቱ ተቋርጧል። ካቆመበት ለመቀጠል እንደገና ይሞክሩ።';

  @override
  String get shareDeskStoppedGetting => 'ቆሟል። ካቆመበት ለመቀጠል እንደገና ይሞክሩ።';

  @override
  String get shareDeskGetThem => 'ያግኙ';

  @override
  String get shareDeskStopGetting => 'ማግኘቱን ያቁሙ';

  @override
  String sharePageDownloadNamed(String name, String size) {
    return '$name አውርድ · $size';
  }

  @override
  String get sharePageAlsoHere => 'እዚህም፦';

  @override
  String get sharePageBeforeRun => 'ከማስኬድዎ በፊት';

  @override
  String get sharePageCheckPs => 'ፋይሉን በPowerShell ውስጥ ያረጋግጡ፦';

  @override
  String get sharePageCheckTerm => 'ፋይሉን በተርሚናል ውስጥ ያረጋግጡ፦';

  @override
  String sharePageHashStarts(String hex) {
    return 'ሃሹ በ$hex ይጀምራል። የጓደኛዎ ማያ ገጽ ተመሳሳዩን ከእነዚህ 4 ቃላት ጋር ያሳያል፦';
  }

  @override
  String get sharePageSmartScreen => 'Windows ኮምፒውተርዎን እንደጠበቀ ሊናገር ይችላል። «ተጨማሪ መረጃ»ን፣ ከዚያ «ለማንኛውም አሂድ»ን ይምረጡ።';

  @override
  String get sharePageDiffStart => 'አጀማመሩ የተለየ ነው? አያስኪዱት። ይሰርዙት።';

  @override
  String sharePageOnlyComputer(String name) {
    return 'ይህ ኮምፒውተር $name ብቻ አለው።';
  }

  @override
  String get sharePageAskAndroid => 'ጓደኛዎ መጀመሪያ የAndroid ስሪቱን እንዲያገኝ ወይም የመተግበሪያውን ፋይል በሌላ መንገድ እንዲልክልዎ ይጠይቁ።';

  @override
  String get shareRxBadHead => 'ይህን ቅጂ አይጠቀሙ';

  @override
  String get shareRxBadLine => 'አሁኑኑ ይሰርዙት። ከዚያ Kryfoን ከkryfo.app፣ ከF-Droid ወይም ከሚያምኑት ሰው ያግኙ።';

  @override
  String get shareRxDelete => 'ይህን መተግበሪያ ሰርዝ';

  @override
  String get shareRxCompareAgain => 'እንደገና አነጻጽር';

  @override
  String get shareRxRedHead => 'ይህ ቅጂ በKryfo አልተፈረመም';

  @override
  String get shareRxRedLine => '4ቱ ቃላቱ የKryfo አይደሉም። አይጠቀሙበት። ይሰርዙት እና Kryfoን እንደገና ያግኙ።';

  @override
  String shareRxRedCard(String words) {
    return 'የKryfo ቃላት $words ናቸው፤ ከF-Droid፣ GitHub እና kryfo.app በሚመጣ እያንዳንዱ ቅጂ ላይ።';
  }

  @override
  String get shareAppFile => 'የመተግበሪያ ፋይሉን ላክ';

  @override
  String get shareWordsAskLine => 'Kryfoቸው የሚያሳያቸውን 4 ቃላት እንዲያነቡልዎ ይጠይቁ። እነዚህ የእርስዎ ናቸው።';

  @override
  String mediaSetPhotosSaved(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n ፎቶዎች ተቀምጠዋል',
      one: '$n ፎቶ ተቀምጧል',
    );
    return '$_temp0';
  }

  @override
  String mediaSetVideosSaved(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n ቪዲዮዎች ተቀምጠዋል',
      one: '$n ቪዲዮ ተቀምጧል',
    );
    return '$_temp0';
  }

  @override
  String mediaSetItemsSaved(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n ፎቶዎችና ቪዲዮዎች ተቀምጠዋል',
    );
    return '$_temp0';
  }

  @override
  String mediaSetSavedSome(String saved, String total) {
    return 'ከ$total ውስጥ $saved ተቀምጠዋል። የቀሩትን ለማስቀመጥ በመመልከቻው ይክፈቷቸው።';
  }

  @override
  String photoQualityAbout(String size) {
    return 'በግምት $size';
  }

  @override
  String get voiceHowTitle => 'እንዴት እንደሚሰራ';

  @override
  String get voiceHowWhat => 'የድምፅ መልዕክቶች ከእያንዳንዳቸው ስር ሊያነቡት ወደሚችሉት ጽሑፍ ይቀየራሉ።';

  @override
  String get voiceHowHere => 'ሁሉም ነገር በዚህ ስልክ ላይ ይሰራል፣ ኢንተርኔት ባይኖርም። የሚሰሙት ምንም ነገር ወደየትም አይላክም።';

  @override
  String get voiceHowHereDesk => 'ሁሉም ነገር በዚህ ኮምፒውተር ላይ ይሰራል፣ ኢንተርኔት ባይኖርም። የሚሰሙት ምንም ነገር ወደየትም አይላክም።';

  @override
  String voiceHowSize(String size) {
    return 'የንግግር ሞዴሉ Whisper በግምት $size ነው። ብዙ ቋንቋዎችን ያለ ኢንተርኔት እንዲረዳ የሚያስችለው ይህ ነው። አንድ ጊዜ ይወርዳል፣ ካልቀየሩት በስተቀር በWi-Fi ብቻ።';
  }

  @override
  String voiceHowDelete(String model) {
    return 'ለማጥፋት ከ$model አጠገብ ያለውን የቆሻሻ መጣያ ይንኩ። አስቀድመው የተሰሩ ግልባጮች ይቆያሉ።';
  }

  @override
  String deskCatchUpOne(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n አዲስ መልዕክቶች',
      one: '$n አዲስ መልዕክት',
    );
    return '$_temp0';
  }

  @override
  String deskCatchUpMany(int count, String m, String c) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'በ$c ውይይቶች ውስጥ $m አዲስ መልዕክቶች',
    );
    return '$_temp0';
  }

  @override
  String get desktopCloseRow => 'መስኮቱን ስዘጋ';

  @override
  String get desktopCloseKeep => 'መስራቱን ቀጥል';

  @override
  String get desktopCloseQuit => 'Kryfoን ዝጋ';

  @override
  String get desktopCloseKeepLine => 'Kryfo በትሬይ ውስጥ ይቆያል፣ መልዕክቶችም መምጣታቸውን ይቀጥላሉ።';

  @override
  String get desktopCloseQuitLine => 'Kryfo ይዘጋል። እንደገና ሲከፍቱት መልዕክቶች ይደርሳሉ።';

  @override
  String get desktopStartRowWindows => 'Kryfoን ከWindows ጋር አስጀምር';

  @override
  String get shareInChat => 'በKryfo ውይይት ይላኩ';

  @override
  String get shareInChatHint => 'አዲሱ Kryfo ላለው እና ሊያስተላልፈው ለሚችል እውቂያ';

  @override
  String get shareChatLimit => 'ፋይሎች እስከ 50 MB ናቸው። ከዚያ ማለፍ የሚችለው የKryfo የራሱ የመተግበሪያ ፋይል ብቻ ነው።';

  @override
  String shareChatAppTitle(String version) {
    return 'Kryfo $version ለAndroid';
  }

  @override
  String get shareChatAppPlain => 'Kryfo ለAndroid';

  @override
  String get shareChatNeedsLatest => 'አዲሱ Kryfo ያስፈልጋል';

  @override
  String shareChatNeedsLatestLine(String name) {
    return '$name ይህን ለመቀበል አዲሱ Kryfo ያስፈልጋቸዋል። ካዘመኑ በኋላ እንደገና ይሞክሩ።';
  }

  @override
  String get shareChatUnknown => 'መልዕክት ሲልኩልዎ Kryfo ስሪታቸውን ያያል';

  @override
  String shareChatUnknownLine(String name) {
    return '$name መልዕክት ሲልኩልዎ Kryfo ስሪታቸውን ያያል። ከዚያ እንደገና ይሞክሩ።';
  }

  @override
  String get shareChatCantTake => 'የእነሱ Kryfo የመተግበሪያ ፋይሎችን መቀበል አይችልም';

  @override
  String get shareChatOnPhone => 'በስልክዎ ላይ ይክፈቱት';

  @override
  String get shareChatNotSent => 'Kryfo የዚህን ቅጂ ፊርማ ማረጋገጥ አልቻለም፣ ስለዚህ እዚህ ይቆያል።';

  @override
  String shareChatSending(int done, int total) {
    return 'በመላክ ላይ · $done ከ$total MB';
  }

  @override
  String shareChatDownload(String size) {
    return 'ያውርዱ · $size';
  }

  @override
  String shareChatProgress(int done, int total) {
    return '$done ከ$total MB';
  }

  @override
  String shareChatNoSpace(String need, String free) {
    return 'በቂ ቦታ የለም። $need ያስፈልጋል፣ ነፃ ያለው $free ነው።';
  }

  @override
  String shareChatWords(String words) {
    return '4ቱ ቃላቱ፦ $words';
  }

  @override
  String get shareChatSave => 'ያስቀምጡ';

  @override
  String get shareChatPass => 'አስተላልፉት';

  @override
  String get shareChatInstallLine => 'የተቀመጡ ፋይሎች ከፋይሎች መተግበሪያዎ ይጫናሉ።';

  @override
  String get shareChatRefused => 'ይህ ፋይል በKryfo የተፈረመ አልነበረም፣ ስለዚህ Kryfo ሰርዞታል።';

  @override
  String get linkConfirmTitle => 'በስልክዎ ላይ ያረጋግጡ';

  @override
  String get linkConfirmLine => 'Kryfoን በስልክዎ ላይ ይክፈቱ። ይህ ኮምፒውተር አሁንም መገናኘቱን ሲያረጋግጥ መልዕክቶችዎ ከዚህ ይላካሉ።';

  @override
  String get devicesLinkOwnWarning => 'የእርስዎ የሆነና ፊትዎ ያለ ኮምፒውተር ብቻ ያገናኙ። ያገናኙት ማንኛውም ሰው ሁሉንም መልዕክቶችዎን ማንበብና መላክ ይችላል።';

  @override
  String get devicesNewComputerNotice => 'አዲስ ኮምፒውተር ተገናኝቷል';

  @override
  String get devicesNewComputerShade => 'መልዕክቶችዎን ማንበብና መላክ ይችላል። የእርስዎ ካልሆነ Kryfoን ከፍተው ያስወግዱት።';

  @override
  String get notesSyncedWithDevices => 'ከመሣሪያዎችዎ ጋር ተመሳስሏል';

  @override
  String pcUpdateReadyTitle(String version) {
    return 'Kryfo $version ዝግጁ ነው';
  }

  @override
  String get pcUpdateReadyLine => 'ወርዷል እና ተረጋግጧል። Kryfo ለማዘመን እንደገና ይጀምራል።';

  @override
  String get pcUpdateNow => 'አዘምን';

  @override
  String get pcUpdateLater => 'በኋላ';

  @override
  String get pcUpdateRefused => 'ይህ ውርድ ከተፈረመው ልቀት ጋር አልተዛመደም፣ ስለዚህ ምንም አልተጫነም። Kryfoን ከማውረጃ ገጹ ያግኙ።';

  @override
  String get pcUpdateNoFolder => 'Kryfo እዚህ የራሱን አቃፊ ማዘመን አይችልም። አዲሱ ስሪት በማውረጃ ገጹ ላይ አለ።';

  @override
  String get pcUpdateCouldNotStart => 'ማዘመኑን መጀመር አልተቻለም። ትንሽ ቆይተው እንደገና ይሞክሩ።';

  @override
  String get findNameRow => 'በ@name ፈልግ';

  @override
  String get findNameRowLine => 'ሰውን በይፋዊ ስማቸው ይፈልጉ';

  @override
  String get findNameHint => 'name';

  @override
  String get findNameShort => 'ቢያንስ 3 ፊደሎች ወይም አሃዞች ይተይቡ';

  @override
  String get settingsCantStop => 'Kryfo ማስቆም የማይችለው';

  @override
  String get cantStopLede => 'በKryfo ውስጥ ያለ እያንዳንዱ ባህሪ የሚለውን ያደርጋል። እያንዳንዱ የት እንደሚያበቃ እዚህ ተጽፏል።';

  @override
  String get cantStopShotsHead => 'በውይይቶች፣ በቡድኖች እና በክፍሎች ውስጥ ስክሪንሾትን ማገድ';

  @override
  String get cantStopShotsA11y => 'ስክሪኑን እንዲያነቡ የፈቀዱላቸው መተግበሪያዎች (የተደራሽነት መተግበሪያዎች) አሁንም ውይይቱን ማንበብ ይችላሉ።';

  @override
  String get cantStopShotsMod => 'ሩት የተደረገ ወይም የተቀየረ ስልክ፣ ወይም እገዳውን ችላ እንዲል የተቀየረ የKryfo ቅጂ።';

  @override
  String get cantStopShotsDesk => 'በLinux ኮምፒውተሮች ላይ ስክሪንሾቶች ሊታገዱ አይችሉም። በWindows ላይ AIን እና ስክሪንሾቶችን አግድ ይሸፍነዋል።';

  @override
  String get cantStopAiHead => 'AIን እና ስክሪንሾቶችን አግድ';

  @override
  String get cantStopAiA11y => 'በAndroid 8 እስከ 13፣ የስክሪን መዳረሻ የሰጧቸው መተግበሪያዎች (ተደራሽነት) አሁንም Kryfoን ማንበብ ይችላሉ። ከAndroid 14 ጀምሮ እንደ TalkBack ያሉ እውነተኛ የተደራሽነት መሣሪያዎች ብቻ ይችላሉ።';

  @override
  String get cantStopAiGemini => 'የGemini አዲሱ የስክሪን አውቶሜሽን (Android 16፣ አንዳንድ Pixel እና Galaxy ስልኮች) እርስዎ በሚመርጧቸው መተግበሪያዎች ብቻ ይሠራል፣ Kryfo ደግሞ ከእነሱ አንዱ አይደለም። እስካሁን ልንሞክረው አልቻልንም።';

  @override
  String get cantStopAiKeyboard => 'የቁልፍ ሰሌዳ መተግበሪያዎ እንደማንኛውም መተግበሪያ በKryfo ውስጥም የሚተይቡትን ያያል። የሚያምኑትን የቁልፍ ሰሌዳ ይጠቀሙ።';

  @override
  String get cantStopAiDesk => 'በWindows ላይ Recall እና የስክሪን ቀረጻ ታግደዋል። Linux ሊያግዳቸው አይችልም።';

  @override
  String get cantStopIconHead => 'የመተግበሪያውን አዶ መደበቅ';

  @override
  String get cantStopIconApps => 'በስልክዎ ላይ ያሉ ሌሎች መተግበሪያዎች አሁንም Kryfo መጫኑን ማየት ይችላሉ።';

  @override
  String get cantStopIconAndroid => 'የAndroid የራሱ መገናኛዎች እና ጥያቄዎች ስሙን ሊያሳዩ ይችላሉ።';

  @override
  String get cantStopDeviceHead => 'የተገናኘ መሣሪያን ማስወገድ';

  @override
  String get cantStopDeviceKept => 'አንድ ሰው የነካካው መሣሪያ አስቀድሞ ያሉትን መልእክቶች ሊይዝ ይችላል።';

  @override
  String get cantStopCleanHead => 'ፎቶዎችን እና ቪዲዮዎችን ማጽዳት';

  @override
  String get cantStopCleanMarks => 'የማይታዩ የውሃ ምልክቶች እና የካሜራው ሴንሰር የራሱ አሻራ በምስሉ ውስጥ ይቀራሉ።';

  @override
  String get cantStopCleanShown => 'ምስሉ የሚያሳየውም (ፊቶች፣ ቦታዎች፣ ነጸብራቆች) ይቀራል።';

  @override
  String get cantStopPassHead => 'በኮምፒውተር ላይ የይለፍ ሐረግ';

  @override
  String get cantStopPassGuess => 'የKryfoን አቃፊ የሚቀዳ ሰው በራሱ ኮምፒውተር ላይ የይለፍ ሐረጎችን መሞከር ይችላል። አራት ወይም ከዚያ በላይ የዘፈቀደ ቃላት ይቋቋማሉ፤ አጭር የይለፍ ሐረግ ግን አይቋቋምም።';

  @override
  String get cantStopOnSite => 'በkryfo.app ላይ ያንብቡ';

  @override
  String get trayVideoDeskLine => 'ከኮምፒውተር ቪዲዮዎች በሙሉ ጥራት ይሄዳሉ።';

  @override
  String get fileNeedsTor => 'ትላልቅ ፋይሎች በTor ይሄዳሉ። Tor ሲገናኝ ለመላክ ይንኩት።';

  @override
  String get shareKryfoOlder => 'Kryfo ለቆዩ ስልኮች';

  @override
  String get sharePickFirst => 'የመጀመሪያውን ይምረጡ። ካልተጫነ ሌላውን ይሞክሩ።';

  @override
  String shareNameSize(String name, String size) {
    return '$name · $size';
  }

  @override
  String shareGetFirst(String size) {
    return 'መጀመሪያ ያግኙት · $size';
  }

  @override
  String get shareOlderHint => 'የመጀመሪያው ላይጫንባቸው ለሚችሉ ስልኮች';

  @override
  String get shareFetchSpacePhone => 'በዚህ ስልክ ላይ በቂ ቦታ የለም';

  @override
  String shareGetFirstAbout(String size) {
    return 'መጀመሪያ ያግኙት · $size ገደማ';
  }

  @override
  String get nameOfferTitle => '@name ያግኙ';

  @override
  String get nameOfferLine => 'ሰዎች በስም እንዲያክሉዎት';

  @override
  String get nameOfferYours => 'የእርስዎ @name';

  @override
  String handleRemoveLock(Object handle) {
    return 'ለ30 ቀናት ማንም @$handleን መያዝ አይችልም።';
  }

  @override
  String handleRemoved(Object handle) {
    return '@$handle ተወግዷል';
  }

  @override
  String get handleListOff => 'ጠፍቷል፦ ትክክለኛውን @nameዎን በመጻፍ አሁንም ሊያክሉዎት ይችላሉ።';

  @override
  String get handleListOn => 'በርቷል፦ በፍለጋ ውስጥ ከፊሉን ሲጽፉ @nameዎ ይታያል።';

  @override
  String get handleTakeBack => 'በቅርቡ ለቀቁት። መልሰው ሊወስዱት የሚችሉት እርስዎ ብቻ ነዎት።';

  @override
  String get contactWhoTheyAre => 'ማን ናቸው';

  @override
  String get contactWordsAreTheirs => 'ሶስቱ ቃላቸው። የደህንነት ቁጥሩ እነሱ መሆናቸውን ያረጋግጣል።';
}
