// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get atmosphereNone => 'Yok';

  @override
  String get atmosphereEmber => 'Kor';

  @override
  String get atmosphereDusk => 'Akşam';

  @override
  String get atmosphereMoss => 'Yosun';

  @override
  String get atmosphereRose => 'Gül';

  @override
  String get atmosphereDots => 'Noktalar';

  @override
  String get atmosphereGrid => 'Izgara';

  @override
  String get atmosphereWaves => 'Dalgalar';

  @override
  String get atmosphereDoodle => 'Karalama';

  @override
  String get atmosphereRain => 'Yağmur';

  @override
  String get atmosphereLateNight => 'Gece yarısı';

  @override
  String get atmosphereWarmAfternoon => 'Sıcak ikindi';

  @override
  String get atmosphereSnow => 'Kar';

  @override
  String get atmosphereDesert => 'Çöl';

  @override
  String get atmospherePaper => 'Kağıt';

  @override
  String get accentYellow => 'Sarı';

  @override
  String get accentGrey => 'Gri';

  @override
  String get accentPurple => 'Mor';

  @override
  String get accentLime => 'Limon yeşili';

  @override
  String get accentVelvet => 'Kadife';

  @override
  String get accentBlue => 'Mavi';

  @override
  String get appearancePreview => 'Sohbetlerinin bu renkteki önizlemesi';

  @override
  String get appearanceSampleIn => 'Bu akşam hâlâ geçerli mi?';

  @override
  String get appearanceSampleOut => 'Evet. Sekizde, her zamanki yerde.';

  @override
  String get appearanceSampleButton => 'Yanıtla';

  @override
  String get appearanceAccentHint => 'Düğmeler, kendi mesajların ve bağlantılar bu rengi alır. Uygulama simgesi sarı kalır.';

  @override
  String get appearanceChatWallpaper => 'Sohbet duvar kağıdı';

  @override
  String get appearanceEveryChat => 'Tüm sohbetler';

  @override
  String get appearanceWallpaperHint => 'Bir sohbetin kendi menüsünden seçilen duvar kağıdı önce gelir. Fotoğraflar bu telefonda, sohbetlerinle birlikte şifreli kalır.';

  @override
  String get appearanceWallpaperHintDesk => 'Bir sohbetin kendi menüsünden seçilen duvar kağıdı önce gelir. Fotoğraflar bu bilgisayarda, sohbetlerinle birlikte şifreli kalır.';

  @override
  String get backupThatPassphraseDoesNot => 'Bu parola ifadesi bu dosyayı açmıyor';

  @override
  String get backupThatFileIsNot => 'Bu dosya bir Kryfo yedeği değil';

  @override
  String get backupThisBackupIsFrom => 'Bu yedek daha yeni bir Kryfo sürümünden. Uygulamayı güncelle, sonra tekrar dene';

  @override
  String get backupThisFileIsDamaged => 'Bu dosya hasarlı ve okunamıyor';

  @override
  String get backupTheRestoreStoppedPartway => 'Geri yükleme yarıda kaldı';

  @override
  String get backupCouldNotMakeThe => 'Anahtar oluşturulamadı';

  @override
  String get contactCardMessageMeOn => 'Bana şuradan yaz';

  @override
  String get contactCardScanToAdd => 'Beni eklemek için kodu Kryfo ile tara.\nBu kart senin hakkında bundan başka bir şey bilmiyor.';

  @override
  String contactCardMessageMeOnKryfo(Object haloId) {
    return 'Bana Kryfo’dan yaz · $haloId';
  }

  @override
  String get contactStatusBlocked => 'Engellendi';

  @override
  String get contactStatusKeysVerifiedInPerson => 'Anahtarlar yüz yüze doğrulandı';

  @override
  String get contactStatusWaitingInRequests => 'İsteklerde bekliyor';

  @override
  String get deliveryModeAlwaysOn => 'Hep açık';

  @override
  String get deliveryModeCheckIns => 'Kontroller';

  @override
  String get deliveryModeThroughAHelperApp => 'Yardımcı uygulama ile';

  @override
  String get deliveryModeNotYet => 'henüz yok';

  @override
  String get deliveryModeJustNow => 'az önce';

  @override
  String deliveryModeMinAgo(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString dk önce',
      one: '$countString dk önce',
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
      other: '$countString saat önce',
      one: '$countString saat önce',
    );
    return '$_temp0';
  }

  @override
  String get deliveryModeYesterday => 'dün';

  @override
  String deliveryModeDaysAgo(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString gün önce',
      one: '$countString gün önce',
    );
    return '$_temp0';
  }

  @override
  String get deliveryModeConnected => 'Bağlı';

  @override
  String get deliveryModeConnecting => 'Bağlanıyor';

  @override
  String get deliveryModeNotConnected => 'Bağlı değil';

  @override
  String get deliveryModeCheckingNow => 'Kontrol ediliyor';

  @override
  String deliveryModeLastCheckIn(Object agoLine) {
    return 'son kontrol $agoLine';
  }

  @override
  String get deliveryModeNoCheckInYet => 'henüz kontrol yok';

  @override
  String deliveryModeConnectedNow(Object last) {
    return 'Şu an bağlı · $last';
  }

  @override
  String deliveryModeConnecting2(Object last) {
    return 'Bağlanıyor · $last';
  }

  @override
  String get deliveryModeNoCheckInYet2 => 'Henüz kontrol yok';

  @override
  String deliveryModeLastChecked(Object agoLine) {
    return 'Son kontrol $agoLine';
  }

  @override
  String get deliveryModeAHelperApp => 'yardımcı uygulama';

  @override
  String deliveryModeWokenByNoWake(Object who) {
    return 'Uyandıran: $who · henüz uyandırma yok';
  }

  @override
  String deliveryModeWokenByLastWake(Object who, Object agoLine) {
    return 'Uyandıran: $who · son uyandırma $agoLine';
  }

  @override
  String get introBudgetTomorrow => 'yarın';

  @override
  String introBudgetInDays(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString gün sonra',
      one: '$countString gün sonra',
    );
    return '$_temp0';
  }

  @override
  String get introBudgetInAnHour => 'bir saat sonra';

  @override
  String introBudgetInHours(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString saat sonra',
      one: '$countString saat sonra',
    );
    return '$_temp0';
  }

  @override
  String get introBudgetInAFewMinutes => 'birkaç dakika sonra';

  @override
  String get lockStateUnlockKryfo => 'Kryfo kilidini aç';

  @override
  String get appInvalidUri => 'Geçersiz uri';

  @override
  String appBundleError(Object e) {
    return 'Paket hatası: $e';
  }

  @override
  String appAlreadySaved(Object parsed) {
    return 'Zaten kayıtlı: $parsed';
  }

  @override
  String appLongWindow(Object line) {
    return '$line uzun aralık';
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
      other: '$pString sayfa',
      one: '$pString sayfa',
    );
    String _temp1 = intl.Intl.pluralLogic(
      e,
      locale: localeName,
      other: '$eString olay',
      one: '$eString olay',
    );
    return '$line ($heldString/$subsString, bağlanma $c sn, $_temp0, $_temp1)';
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
      other: '$pString sayfa',
      one: '$pString sayfa',
    );
    String _temp1 = intl.Intl.pluralLogic(
      e,
      locale: localeName,
      other: '$eString olay',
      one: '$eString olay',
    );
    return '$line (bağlanma $c sn, $_temp0, $_temp1)';
  }

  @override
  String appSDropped(Object host, Object secs) {
    return '$host $secs sn koptu';
  }

  @override
  String appS(Object host, Object secs) {
    return '$host $secs sn';
  }

  @override
  String get appTorWouldNotWake => 'Tor uyanmadı';

  @override
  String get appCheckStarted => 'Başladı';

  @override
  String get appTorNotReadyIn => 'Tor 75 sn içinde hazır olmadı';

  @override
  String get appOk => 'Tamam';

  @override
  String get appOkNoRelayBegan => 'Tamam, aktarıcı başlamadı';

  @override
  String get appNoRelayReached => 'Hiçbir aktarıcıya ulaşılamadı';

  @override
  String get appOkCapped => 'Tamam, kesildi';

  @override
  String appSBy(Object how, int secs, String why) {
    final intl.NumberFormat secsNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String secsString = secsNumberFormat.format(secs);

    String _temp0 = intl.Intl.selectLogic(
      why,
      {
        'push': '$how, $secsString sn, yardımcı ile',
        'other': '$how, $secsString sn, görev ile',
      },
    );
    return '$_temp0';
  }

  @override
  String get appAnAttachmentCouldNot => 'Bir ek bu telefona kaydedilemedi';

  @override
  String get appAnAttachmentCouldNotDesk => 'Bir ek bu bilgisayara kaydedilemedi';

  @override
  String get appGroup2 => 'Grup';

  @override
  String get appVoiceMessage => 'Sesli mesaj';

  @override
  String get appPhoto => 'Fotoğraf';

  @override
  String get appNewRequest => 'Yeni istek';

  @override
  String get appSomeoneYouHaveNot => 'Eklemediğin biri sana yazdı';

  @override
  String appRequestFrom(String name) {
    return '$name sana yazdı';
  }

  @override
  String get appSettingUpYourKeys => 'Anahtarların hazırlanıyor';

  @override
  String get appOpeningYourChats => 'Sohbetlerin açılıyor';

  @override
  String get appStartingTor => 'Tor başlatılıyor';

  @override
  String get appTimedMessagesAreNot => 'Süreli mesajlar silinmiyor. Kryfo’yu yeniden başlat';

  @override
  String get appVoiceMessage2 => 'Sesli mesaj';

  @override
  String appYou(Object body) {
    return 'Sen: $body';
  }

  @override
  String get appThisRoomHasAlready => 'Bu odanın süresi zaten doldu';

  @override
  String get appYouAreAlreadyIn => 'Zaten bu odadasın';

  @override
  String get appCouldNotMakeA => 'Oda anahtarı oluşturulamadı';

  @override
  String appJoined(Object linkName) {
    return 'Katıldın: $linkName';
  }

  @override
  String get roomJoinWaitingToJoin => 'Katılmayı bekliyor';

  @override
  String get roomJoinNotAnswering => 'Yanıt vermiyor';

  @override
  String roomJoinWaitingFor(Object room) {
    return '$room seni içeri alana kadar bekleniyor…';
  }

  @override
  String get roomJoinWaitingLine => 'İçeri girince buraya yazabilirsin.';

  @override
  String get roomJoinNoAnswer => 'Bu oda yanıt vermiyor.';

  @override
  String get roomJoinMayHaveEnded => 'Sona ermiş olabilir.';

  @override
  String get roomJoinFullShort => 'Oda dolu';

  @override
  String get roomJoinFull => 'Bu oda dolu.';

  @override
  String get roomJoinFullLine => 'Şu an boş yer yok. Daha sonra yeniden dene ya da bağlantıyı paylaşan kişiye sor.';

  @override
  String get appBooting => 'Açılıyor...';

  @override
  String get appSettingUpYourIdentity => 'Kimliğin hazırlanıyor...';

  @override
  String get appAddSomeone => 'Birini ekle';

  @override
  String get appScanTheirCodeOr => 'Onun kodunu tara ya da sana verdiğini yapıştır: bir bağlantı, bir @kullanıcı adı ya da bir oda bağlantısı.';

  @override
  String get appScanTheirCodeOrDesk => 'Sana verdiğini yapıştır: bir bağlantı, bir @kullanıcı adı ya da bir oda bağlantısı.';

  @override
  String get appScanTheirCode => 'Onun kodunu tara';

  @override
  String get appAKryfoLinkA => 'Bir Kryfo bağlantısı, oda bağlantısı ya da @name';

  @override
  String get appAddThem => 'Ekle';

  @override
  String get appEveryWayToAdd => 'Birini eklemenin her yolu';

  @override
  String get appShowYourCodeSend => 'Kodunu göster, bağlantı gönder, kullanıcı adı al';

  @override
  String get appHelloFromTheOther => 'Öbür taraftan merhaba';

  @override
  String get appIdentityRestored => 'Kimlik geri yüklendi';

  @override
  String get appIdentityCreated => 'Kimlik oluşturuldu';

  @override
  String get appStartingTor30s => 'Tor başlatılıyor (~30 sn)...';

  @override
  String get appScanOrImportA => 'Önce bir eş tara ya da içe aktar';

  @override
  String get appEncryptingSending30s => 'Şifreleniyor + gönderiliyor (~30 sn)...';

  @override
  String get appTapStartListeningFirst => 'Önce “Dinlemeye başla” düğmesine dokun';

  @override
  String get appYourKryfo => 'Senin Kryfo’n';

  @override
  String get appUriCopied => 'Uri kopyalandı';

  @override
  String get appCopyUri => 'Uri’yi kopyala';

  @override
  String get appAddAKryfo => 'Bir Kryfo ekle';

  @override
  String get appScanQr => 'QR tara';

  @override
  String get appPairingCode => 'Eşleştirme kodu';

  @override
  String get appOrPaste => '- Ya da yapıştır -';

  @override
  String get commonCancel => 'İptal';

  @override
  String get appImport => 'İçe aktar';

  @override
  String get appDev => 'Geliştirici';

  @override
  String get appYourKryfo2 => 'Senin Kryfo’n:';

  @override
  String get appRestoredFromDisk => 'Diskten geri yüklendi';

  @override
  String get appStartListening => 'Dinlemeye başla';

  @override
  String get appListening => 'Dinleniyor';

  @override
  String get appShowMyQr => 'QR kodumu göster';

  @override
  String get appImportPeer => 'Eşi içe aktar';

  @override
  String get appPeer => 'Eş:';

  @override
  String get appMessageWillBeEncrypted => 'Mesaj (şifrelenecek)';

  @override
  String get appEncryptSend => 'Şifrele + gönder';

  @override
  String appStatus(Object status) {
    return 'Durum: $status';
  }

  @override
  String get appSpeedPrivacy => 'Hız ve gizlilik →';

  @override
  String get appDisableAppLock => 'Uygulama kilidi kapatılsın mı?';

  @override
  String get appThePinWillBe => 'PIN kaldırılacak. Telefonun kimin elindeyse Kryfo’yu açtığında içini görecek.';

  @override
  String get appDisable => 'Kapat';

  @override
  String get appAppLockOn => 'Kilit · açık →';

  @override
  String get appAppLockOff => 'Kilit · kapalı →';

  @override
  String get appTorIsOff => 'Tor kapalı';

  @override
  String get appConnectedRoutedThrough3 => 'Bağlı · 3 aktarıcı üzerinden yönlendiriliyor';

  @override
  String get appReadyToChatAddressFinishing => 'Sohbete hazır · adresin hazırlanıyor';

  @override
  String get appTor => 'Tor';

  @override
  String get appTorIsOffTurn => 'Tor kapalı. Gizli bağlanmak için aç.';

  @override
  String get appTheFirstConnectionTakes => 'İlk bağlantı, Tor gizli bir rota kurarken bir iki dakika sürer. Sonra önbelleğe alınır, bu yüzden Kryfo’yu sonradan açmak çok daha hızlıdır.';

  @override
  String get appTorNoRelayYet => 'Tor açık ama henüz hiçbir aktarıcı yanıt vermiyor. Kryfo denemeye devam ediyor; mesajlar biri yanıt verene kadar burada bekliyor.';

  @override
  String get appRelayAndFastModes => 'Hızlı, Tor’u atlar ve daha çabuktur. Ayarlarda, hız ve gizlilik altında; neye mal olduğunu da söyler.';

  @override
  String get appOffline => 'Çevrimdışı';

  @override
  String get appTorOff => 'Tor kapalı';

  @override
  String get appTorReady => 'Tor hazır';

  @override
  String get appConnecting2 => 'Bağlanıyor';

  @override
  String get appWaitingForARelay => 'Aktarıcı bekleniyor';

  @override
  String appStartingTorPct(Object pct) {
    return 'Tor açılıyor · $pct';
  }

  @override
  String get appGettingNewMessages => 'Yeni mesajlar alınıyor';

  @override
  String mediaProgressPausedOfWaitingFor(Object count, Object count2) {
    return 'Duraklatıldı · $count/$count2 · kalanı bekleniyor';
  }

  @override
  String mediaProgressReceivingMedia(Object v) {
    return 'Medya alınıyor · $v';
  }

  @override
  String get mediaProgressCancelSending => 'Gönderimi iptal et';

  @override
  String get metaReaderEndsBeforeItShould => 'erken bitiyor';

  @override
  String get metaReaderCouldNotBeRead => 'okunamadı';

  @override
  String get metaReaderExifThatCannotBe => 'okunamayan exif';

  @override
  String get metaReaderSamsungTrailer => 'samsung eki';

  @override
  String metaReaderChunk(Object type) {
    return '$type parçası';
  }

  @override
  String get metaReaderExifFlagSet => 'exif bayrağı açık';

  @override
  String get metaReaderXmpFlagSet => 'xmp bayrağı açık';

  @override
  String metaReaderAppBlock(Object id) {
    return 'uygulama bloğu $id';
  }

  @override
  String get metaReaderUuidBox => 'uuid kutusu';

  @override
  String metaReaderBox(Object printable) {
    return '$printable kutusu';
  }

  @override
  String get metaReaderAttachedData => 'ekli veri';

  @override
  String metaReaderItem(Object printable) {
    return '$printable öğesi';
  }

  @override
  String get miuiAutostartAlreadyAllowedToRun => 'Arka planda çalışmasına zaten izin var';

  @override
  String get miuiAutostartLetKryfoRunIn => 'Kryfo arka planda çalışsın';

  @override
  String get miuiAutostartYourPhonePausesApps => 'Telefonun pil tasarrufu için uygulamaları duraklatır. Bir istisna olmadan Kryfo kapalıyken mesaj alamaz.';

  @override
  String get commonAllow => 'İzin ver';

  @override
  String get commonSkip => 'Atla';

  @override
  String get miuiAutostartOpenSettings => 'Ayarları aç';

  @override
  String get miuiAutostartCouldnTOpenIt => 'Açılamadı. Telefon ayarlarında otomatik başlatmayı ara';

  @override
  String get batteryGuideHuawei => 'Huawei ve Honor kendi yönettikleri uygulamaları kapatır. Sonraki ekranda Kryfo’yu bul, “Otomatik olarak yönet” seçeneğini kapat; otomatik başlatma, ikincil başlatma ve arka planda çalışma açık kalsın.';

  @override
  String get batteryGuideOppo => 'Oppo ve Realme arka plandaki uygulamaları durdurur. Sonraki ekranda Kryfo’yu bul ve otomatik başlatmaya izin ver. Pil bölümünde arka plan etkinliğine de izin ver.';

  @override
  String get batteryGuideVivo => 'Vivo arka plandaki uygulamaları durdurur. Sonraki ekranda Kryfo’yu bul ve arka planda başlamasına izin ver. Pil bölümünde arka planda yüksek güç kullanımına da izin ver.';

  @override
  String get batteryGuideSamsung => 'Samsung kullanılmadığını düşündüğü uygulamaları uyku moduna alır. Sonraki ekranda “Arka plan kullanım sınırları”nı aç ve Kryfo’yu “Asla uyumayan uygulamalar”a ekle.';

  @override
  String get batteryGuideOnePlus => 'OnePlus arka plandaki uygulamaları durdurur. Sonraki ekranda Kryfo’yu bul ve otomatik başlatmaya izin ver. Pil bölümünde “Optimize etme” seçeneğini seç.';

  @override
  String get batteryGuideXiaomiTitle => 'Kryfo çalışmaya devam etsin';

  @override
  String get batteryGuideXiaomi => 'Xiaomi, otomatik başlatma açık olsa bile arka plandaki uygulamaları durdurur. Mesajların gelmeye devam etmesi için:';

  @override
  String get batteryGuideXiaomiStep1 => 'Otomatik başlatma: Kryfo için aç.';

  @override
  String get batteryGuideXiaomiStep2 => 'Pil tasarrufu: Kryfo’yu “Kısıtlama yok” olarak ayarla.';

  @override
  String get batteryGuideXiaomiStep3 => 'Son uygulamalar: Kryfo’ya basılı tut ve kilide dokun, böylece “Tümünü temizle” ve telefonun temizliği onu açık bırakır.';

  @override
  String get batteryGuideXiaomiAfter => 'Telefonun Kryfo’yu yine de durdurursa, onu yeniden açana kadar hiçbir şey gelmez.';

  @override
  String get notificationsNewEncryptedMessagesFrom => 'Kişilerinden yeni şifreli mesajlar';

  @override
  String get notificationsNewMessage => 'Yeni mesaj';

  @override
  String get notificationsNewEncryptedMessagesFromYourContacts => 'Kişilerinden yeni şifreli mesajlar';

  @override
  String get notificationsNewMessage2 => 'Yeni mesaj';

  @override
  String get notificationsSomeone => 'Birisi';

  @override
  String get notificationsEncrypted => 'Şifreli';

  @override
  String get rooms24h => '24 sa';

  @override
  String roomsD(Object inDays) {
    return '$inDays g';
  }

  @override
  String roomsH(Object inHours) {
    return '$inHours sa';
  }

  @override
  String get rooms24Hours => '24 saat';

  @override
  String roomsDays(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString gün',
      one: '$countString gün',
    );
    return '$_temp0';
  }

  @override
  String get roomsAnHour => 'bir saat';

  @override
  String get roomsAboutAnHour => 'yaklaşık bir saat';

  @override
  String roomsHours(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString saat',
      one: '$countString saat',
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
      other: 'yaklaşık $countString saat',
      one: 'yaklaşık $countString saat',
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
      other: '$countString dakika',
      one: '$countString dakika',
    );
    return '$_temp0';
  }

  @override
  String get roomsAMinute => 'bir dakika';

  @override
  String get roomsExpired => 'Süresi doldu';

  @override
  String roomsDH(Object inDays, Object h) {
    return '$inDays g $h sa';
  }

  @override
  String roomsHM(Object inHours, Object m) {
    return '$inHours sa $m dk';
  }

  @override
  String roomsM(Object inMinutes) {
    return '$inMinutes dk';
  }

  @override
  String scamShieldGivesUsedName(Object shown) {
    return '$shown olduğunu söylüyor, bu adı burada zaten başka biri kullanıyor';
  }

  @override
  String scamShieldWarning(Object noticed) {
    return '$noticed. Tanışmadığın kişilere para ya da kod gönderme.';
  }

  @override
  String get scamShieldAsksForSecret => 'Kod, PIN ya da kurtarma kelimeleri istiyor';

  @override
  String get scamShieldAsksForMoneyFast => 'Aceleyle para istiyor';

  @override
  String get scamShieldPromisesProfit => 'Kolay kazanç vaat ediyor';

  @override
  String get scamShieldClaimsSupport => 'Kryfo ya da bir destek ekibi olduğunu söylüyor';

  @override
  String get scamShieldDismiss => 'Gizle';

  @override
  String scamShieldNameMatchesYourContact(Object shown) {
    return 'Ad, kişin $shown ile aynı';
  }

  @override
  String get scamShieldLinksToALookalike => 'Tanınmış bir sitenin taklidine bağlantı veriyor';

  @override
  String get commonBack => 'Geri';

  @override
  String get archivedArchived => 'Arşiv';

  @override
  String get archivedCount0 => 'Hiç';

  @override
  String get archivedCount1 => 'Bir';

  @override
  String get archivedCount2 => 'İki';

  @override
  String get archivedCount3 => 'Üç';

  @override
  String get archivedCount4 => 'Dört';

  @override
  String get archivedCount5 => 'Beş';

  @override
  String get archivedCount6 => 'Altı';

  @override
  String get archivedCount7 => 'Yedi';

  @override
  String get archivedCount8 => 'Sekiz';

  @override
  String get archivedCount9 => 'Dokuz';

  @override
  String get archivedCount10 => 'On';

  @override
  String get archivedChatRestingHereIt => 'Sohbet burada dinleniyor. O kişi yazana kadar sessiz kalır, sonra en üste döner.';

  @override
  String get archivedChatsRestingHere => 'Sohbet burada dinleniyor. Biri yazana kadar sessiz kalırlar, sonra en üste dönerler.';

  @override
  String get archivedNothingArchived => 'Arşiv boş';

  @override
  String get archivedArchivedChatsAreStill => 'Arşivdeki sohbetler hâlâ uçtan uca şifreli';

  @override
  String get archivedUnarchive => 'Arşivden çıkar';

  @override
  String get avatarPickerThePeopleYouMessage => 'Yazıştığın kişiler de bunu görür';

  @override
  String get avatarPickerBackToYourInitial => 'Baş harfine dön';

  @override
  String get avatarPickerThatOneIsYours => 'Bu senin';

  @override
  String get avatarPickerPickAFace => 'Bir yüz seç';

  @override
  String get commonSave => 'Kaydet';

  @override
  String get backupPassphraseMustBeAt => 'Parola ifadesi en az 12 karakter olmalı';

  @override
  String backupPassphraseAtLeast(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'En az $countString karakter';
  }

  @override
  String get backupPassphrasesDonTMatch => 'Parola ifadeleri eşleşmiyor';

  @override
  String get backupBackupSavedKeepThe => 'Yedek kaydedildi · parola ifadesini güvende tut';

  @override
  String get backupKryfoBackup => 'Kryfo yedeği';

  @override
  String get backupYourEncryptedKryfoBackup => 'Şifreli Kryfo yedeğin. Hem bu dosyayı hem de parola ifadeni güvende tut. Geri yüklemek için ikisi de gerekir.';

  @override
  String get backupBackUpKryfo => 'Kryfo’yu yedekle';

  @override
  String get backupBackUp => 'Yedekle';

  @override
  String get backupACopyToKeep => 'Saklanacak bir kopya. Bu telefon olduğu gibi çalışmaya devam eder.';

  @override
  String get backupACopyToKeepDesk => 'Saklanacak bir kopya. Bu bilgisayar olduğu gibi çalışmaya devam eder.';

  @override
  String get backupMoveToAnotherDevice => 'Başka cihaza taşı';

  @override
  String get backupTheFileTakesThis => 'Dosya bu kimliği yanında götürür. Oluşturulduğu anda bu telefon durur: buraya yeni hiçbir şey gelmez, buradan gönderilen hiçbir şey de kimseye ulaşmaz.';

  @override
  String get backupTheFileTakesThisDesk => 'Dosya bu kimliği yanında götürür. Oluşturulduğu anda bu bilgisayar durur: buraya yeni hiçbir şey gelmez, buradan gönderilen hiçbir şey de kimseye ulaşmaz.';

  @override
  String get backupOneEncryptedFileYour => 'Tek bir şifreli dosya: kimliğin, kişilerin, her mesaj ve her fotoğraf, sesli not ve dosya. Diğer cihazda parola ifadesiyle içe aktar. O zamana kadar fikrini değiştirip bu telefonda kalabilirsin.';

  @override
  String get backupOneEncryptedFileYourIdentityYour => 'Tek bir şifreli dosya: kimliğin, kişilerin, her mesaj ve şu an bu telefonda olan her fotoğraf, sesli not ve dosya. Bugünden sonra söylenenler içinde olmaz, önemli olduğunda yenisini yap. Geri yüklemek için dosya ve parola ifadesi, ikisi de gerekir.';

  @override
  String get backupOneEncryptedFileYourIdentityYourDesk => 'Tek bir şifreli dosya: kimliğin, kişilerin, her mesaj ve şu an bu bilgisayarda olan her fotoğraf, sesli not ve dosya. Bugünden sonra söylenenler içinde olmaz, önemli olduğunda yenisini yap. Geri yüklemek için dosya ve parola ifadesi, ikisi de gerekir.';

  @override
  String get backupPassphrase => 'Parola ifadesi';

  @override
  String get backupConfirmPassphrase => 'Parola ifadesini doğrula';

  @override
  String backupWriting(Object progress) {
    return 'Yazılıyor… $progress';
  }

  @override
  String get backupSaveComesAfter => 'Dosya hazır olduğunda nereye kaydedeceğini seçeceksin.';

  @override
  String get backupSaving => 'Kaydediliyor…';

  @override
  String backupSavedIn(String place) {
    return 'Yedek kaydedildi: $place · parola ifadesini güvende tut';
  }

  @override
  String get backupNotSaved => 'Yedek kaydedilmedi. Dosya hâlâ burada.';

  @override
  String get backupNotSavedNoSpace => 'Kaydetmek için seçtiğin yerde yeterli alan yoktu. Dosya hâlâ burada, başka bir yer seç ya da yer aç.';

  @override
  String get backupShareInstead => 'Bunun yerine paylaş';

  @override
  String get backupSavedUnchecked => 'Yedek kaydedildi ama Kryfo kopyayı kontrol edemedi';

  @override
  String get backupHandedOver => 'Yedek seçtiğin uygulamaya verildi · ulaştığını kontrol et';

  @override
  String get backupMoveReachedTitle => 'Dosya yeni telefonuna ulaştı mı?';

  @override
  String get backupMoveReachedTitleDesk => 'Dosya yeni cihazına ulaştı mı?';

  @override
  String get backupMoveReachedLine => 'Dosyayı orada açana kadar bu telefonu bırakma.';

  @override
  String get backupMoveReachedLineDesk => 'Dosyayı orada açana kadar bu bilgisayarı bırakma.';

  @override
  String get backupFinishTheMove => 'Taşımayı bitir';

  @override
  String get backupNotYet => 'Henüz değil';

  @override
  String get backupCreating => 'Oluşturuluyor…';

  @override
  String get backupMakeTheFileAnd => 'Dosyayı oluştur ve taşı';

  @override
  String get backupCreateBackup => 'Yedek oluştur';

  @override
  String get backupNotMade => 'Yedek oluşturulamadı. Tekrar dene.';

  @override
  String get backupNoSpace => 'Bu telefonda yedeği oluşturmaya yetecek boş alan yok. Biraz yer aç ve tekrar dene.';

  @override
  String get backupNoSpaceDesk => 'Bu bilgisayarda yedeği oluşturmaya yetecek boş alan yok. Biraz yer aç ve tekrar dene.';

  @override
  String get commonPhoneFull => 'Telefonun dolu. Biraz yer aç, sonra yeniden dene.';

  @override
  String get commonPhoneFullDesk => 'Bu bilgisayarda boş yer kalmadı. Biraz yer aç, sonra yeniden dene.';

  @override
  String get backupHiddenNotIn => 'Gizli sohbetler bu dosyada yok.';

  @override
  String get backupHiddenIncluded => 'Gizli sohbetlerin de bu dosyada.';

  @override
  String get backupMoveHiddenStay => 'Gizli sohbetler bu telefonda kalır ve onunla birlikte silinir.';

  @override
  String get backupMoveHiddenStayDesk => 'Gizli sohbetler bu bilgisayarda kalır ve onunla birlikte silinir.';

  @override
  String get backupHiddenGone => 'Kryfo kilitlenince gizli sohbetlerin kapandı. Onları gizli sohbet PIN’inle aç ve yedeği oradan al.';

  @override
  String get blockedBlocked => 'Engellenenler';

  @override
  String get blockedNoOneIsBlocked => 'Engellenen kimse yok';

  @override
  String get commonUnblock => 'Engeli kaldır';

  @override
  String get bridgesConnected => 'Bağlı';

  @override
  String get bridgesFromTheTorProject => 'Tor Projesinden';

  @override
  String get bridgesPasteFromClipboard => 'Panodan yapıştır';

  @override
  String bridges1LineSaved(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString satır kaydedildi',
      one: '$countString satır kaydedildi',
    );
    return '$_temp0';
  }

  @override
  String get bridgesWhenYouAskFor => 'Köprü istediğinde Tor Projesi IP adresini görür. Bu normal: Tor Browser ve tüm Tor uygulamaları köprüleri böyle alır ve bu onlara yalnızca birinin köprü istediğini söyler. Sohbetlerin hakkında hiçbir şey söylemez.';

  @override
  String get cameraNoCameraOnThis => 'Bu telefonda kamera yok';

  @override
  String get cameraCameraNotAvailable => 'Kamera kullanılamıyor';

  @override
  String get cameraCameraPermissionIsOff => 'Kamera izni kapalı';

  @override
  String get cameraOpenSettings => 'Ayarları aç';

  @override
  String get cameraCouldNotStripThat => 'Bu fotoğraf temizlenemedi, atıldı';

  @override
  String get cameraNoPhotoCameOut => 'Fotoğraf çıkmadı';

  @override
  String get cameraCouldNotStartRecording => 'Kayıt başlatılamadı';

  @override
  String get cameraTheRecordingWasLost => 'Kayıt kayboldu';

  @override
  String get cameraACopyIsIn => 'Fotoğraflarında bir kopyası var';

  @override
  String get cameraCouldNotSaveA => 'Bu telefona kopya kaydedilemedi';

  @override
  String get cameraTooLongForA => 'Mesaj için çok uzun · en fazla 50 MB';

  @override
  String get cameraNeverSavedToYour => 'Fotoğraflarına asla kaydedilmez';

  @override
  String get cameraNoExifNeverSaved => 'EXIF yok, fotoğraflarına asla kaydedilmez';

  @override
  String get cameraRec => 'Kayıt';

  @override
  String get cameraSwitchCamera => 'Kamerayı değiştir';

  @override
  String get cameraStopRecording => 'Kaydı durdur';

  @override
  String get cameraStartRecording => 'Kaydı başlat';

  @override
  String get cameraTakeAPhoto => 'Fotoğraf çek';

  @override
  String get cameraKeepACopy => 'Kopya sakla';

  @override
  String get cameraUseThis => 'Bunu kullan';

  @override
  String get chatYouAreOfflineThis => 'Çevrimdışısın · yeniden bağlanınca kendiliğinden gider';

  @override
  String get chatStillConnectingToTor => 'Hâlâ Tor’a bağlanıyor · kendiliğinden gidecek';

  @override
  String chatS(Object seconds) {
    return '$seconds sn';
  }

  @override
  String chatM(Object seconds) {
    return '$seconds dk';
  }

  @override
  String chatH(Object seconds) {
    return '$seconds sa';
  }

  @override
  String chatD(Object seconds) {
    return '$seconds g';
  }

  @override
  String get chat0s => '0 sn';

  @override
  String chatHM(Object h, Object m) {
    return '$h sa $m dk';
  }

  @override
  String chatMS(Object m, Object s) {
    return '$m dk $s sn';
  }

  @override
  String chatS2(Object s) {
    return '$s sn';
  }

  @override
  String get chatNewMessages => 'Yeni mesajlar';

  @override
  String chatEarlierMessagesArrived(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString önceki mesaj geldi',
      one: '$countString önceki mesaj geldi',
    );
    return '$_temp0';
  }

  @override
  String get chatUnsave => 'Kaydı kaldır';

  @override
  String get chatForward => 'İlet';

  @override
  String get commonShare => 'Paylaş';

  @override
  String get commonCopied => 'Kopyalandı';

  @override
  String get commonCopy => 'Kopyala';

  @override
  String get chatUnpin => 'Sabitlemeyi kaldır';

  @override
  String get chatPin => 'Sabitle';

  @override
  String get chatStopSending => 'Göndermeyi durdur';

  @override
  String get chatUnsend => 'Geri çek';

  @override
  String get commonEdit => 'Düzenle';

  @override
  String get chatYou => 'Sen';

  @override
  String get chatUnsendMessage => 'Mesajı geri çek';

  @override
  String get chatItDisappearsWithNo => 'Herkes için silinir.';

  @override
  String chatThisChatHasPins(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bu sohbette zaten $countString sabitlenmiş mesaj var',
      one: 'Bu sohbette zaten $countString sabitlenmiş mesaj var',
    );
    return '$_temp0';
  }

  @override
  String get chatUnpinThisMessage => 'Sabitleme kaldırılsın mı?';

  @override
  String get chatPinThisMessage => 'Bu mesaj sabitlensin mi?';

  @override
  String get chatItLeavesThePinned => 'İkiniz için de sabitlenenler listesinden çıkar.';

  @override
  String get chatItGoesUnderThe => 'Sohbetin en üstündeki raptiyenin altına girer, ikiniz için de.';

  @override
  String get chatPinIt => 'Sabitle';

  @override
  String get chatNotNow => 'Şimdi değil';

  @override
  String get chatEditMessage => 'Mesajı düzenle';

  @override
  String get chat30Seconds => '30 saniye';

  @override
  String get chat1Minute => '1 dakika';

  @override
  String get chat5Minutes => '5 dakika';

  @override
  String get chat1Hour => '1 saat';

  @override
  String get chat24Hours => '24 saat';

  @override
  String get chatGhostTimer => 'Süreli mesajlar';

  @override
  String get chatHowLongAfterReading => 'Mesajlar okunduktan ne kadar sonra silinsin? Seninkiler gönderdiğin andan itibaren sayılır.';

  @override
  String get chatCamera => 'Kamera';

  @override
  String get chatNoExifNeverSaved => 'Exif yok, fotoğraflarına asla kaydedilmez';

  @override
  String get chatGallery => 'Galeri';

  @override
  String get chatVideo => 'Video';

  @override
  String get chatGifFromPhone => 'Telefondan gif';

  @override
  String get chatGifFromPhoneDesk => 'Bilgisayardan gif';

  @override
  String get chatFile2 => 'Dosya';

  @override
  String chatSendThis(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bu dosyalar gönderilsin mi?',
      one: 'Bu dosya gönderilsin mi?',
    );
    return '$_temp0';
  }

  @override
  String get chatSendIt => 'Gönder';

  @override
  String get chatCouldNotReadThat => 'Bu dosya okunamadı';

  @override
  String get chatFileEmpty => 'Bu dosya boş';

  @override
  String get chatCouldNotCleanThat => 'Bu video temizlenemedi';

  @override
  String get chatGifTooBig8 => 'Gif çok büyük · en fazla 8 mb';

  @override
  String get chatCouldNotCleanThatGif => 'Bu gif temizlenemedi';

  @override
  String get chatTorIsNotUp => 'Tor henüz bağlı değil · bağlantı önizlemesi yok';

  @override
  String get chatCouldnTReachIt => 'Sayfaya ulaşılamadı · bağlantı önizlemesi yok';

  @override
  String get chatNoTitleCameBack => 'Bu sayfanın başlığı yok · bağlantı önizlemesi yok';

  @override
  String get chatCouldnTFetchIt => 'Önizleme yüklenemedi';

  @override
  String get chatNoSignalSessionRe => 'Signal oturumu yok. Yeniden eşleştir';

  @override
  String get chatMessageUnavailable => 'Mesaj kullanılamıyor';

  @override
  String get chatYou2 => 'Sen';

  @override
  String get chatThem => 'O';

  @override
  String get chatVoiceMessage => 'Sesli mesaj';

  @override
  String get chatQuotedPhoto => 'Fotoğraf';

  @override
  String get chatViewContact => 'Kişiyi gör';

  @override
  String get chatUnmuteNotifications => 'Bildirimleri sessizden çıkar';

  @override
  String get chatMuteNotifications => 'Bildirimleri sessize al';

  @override
  String get chatArchiveChat => 'Sohbeti arşivle';

  @override
  String get chatWallpaper => 'Duvar kağıdı';

  @override
  String get chatNoteOnThisContact => 'Bu kişi hakkında not';

  @override
  String get chatPinToTop => 'En üste sabitle';

  @override
  String get chatBlockContact => 'Kişiyi engelle';

  @override
  String get chatUnpinned => 'Sabitleme kaldırıldı';

  @override
  String get chatPinnedToTop => 'En üste sabitlendi';

  @override
  String get chatJustForYouNever => 'Sadece senin için. Asla gönderilmez, bu telefondan hiç çıkmaz.';

  @override
  String get chatJustForYouNeverDesk => 'Sadece senin için. Asla gönderilmez, bu bilgisayardan hiç çıkmaz.';

  @override
  String get chatAQuietReminder => 'Sessiz bir hatırlatma…';

  @override
  String get chatNoteSaved => 'Not kaydedildi';

  @override
  String get chatEveryMessageHereIs => 'Buradaki her mesaj bu telefondan silinir. Bu yalnızca senin kopyanı temizler. Onun cihazına dokunmaz.';

  @override
  String get chatEveryMessageHereIsDesk => 'Buradaki her mesaj bu bilgisayardan silinir. Bu yalnızca senin kopyanı temizler. Onun cihazına dokunmaz.';

  @override
  String get chatClear => 'Temizle';

  @override
  String get chatClearChatTitle => 'Sohbeti temizle';

  @override
  String chatClearAlsoFor(String name) {
    return '$name için de temizle';
  }

  @override
  String get chatClearOnlyYou => 'Yalnızca senin için temizlensin mi?';

  @override
  String get chatClearForBoth => 'İkiniz için de temizlensin mi?';

  @override
  String get chatClearNeedsLatest => 'Karşı tarafta Kryfo\'nun son sürümü gerekir';

  @override
  String get chatBlockThisContact => 'Bu kişi engellensin mi?';

  @override
  String get chatTheirMessagesStopArriving => 'Mesajları artık gelmez ve sohbetlerinden kaybolur. Ona asla haber verilmez. Engeli istediğin zaman ayarlardan kaldırabilirsin.';

  @override
  String get commonBlock => 'Engelle';

  @override
  String get chatSaved => 'Kaydedildi';

  @override
  String get chatRemovedFromSaved => 'Kaydedilenlerden çıkarıldı';

  @override
  String get chatForwardTo => 'Kime iletilsin';

  @override
  String get chatNoContactsToForward => 'İletilecek kişi yok';

  @override
  String get chatToday => 'Bugün';

  @override
  String get chatYesterday => 'Dün';

  @override
  String get chatThisMessageCanT => 'Bu mesaj gösterilemiyor';

  @override
  String get chatJumpToTheNewest => 'En yeniye git';

  @override
  String get chatBuildingAPrivateRoute => 'Gizli bir rota kuruluyor · ilk bağlantı yavaştır, sonrakiler hızlı. Şimdi gönderdiğin her şey sıraya girer ve kendiliğinden iletilir.';

  @override
  String get chatTheNextPhotoYou => 'Göndereceğin sonraki fotoğraf korumalı açılır · Kryfo ekran görüntüsünü engeller';

  @override
  String get chatPhotoProtectionOff => 'Fotoğraf koruması kapalı';

  @override
  String get chatAcceptToReplyThey => 'Yanıt vermek için kabul et. Sen kabul edene kadar bir mesaj daha gönderebilir.';

  @override
  String chatIntroducedYouAcceptTo(Object introducer) {
    return '$introducer sizi tanıştırdı. Yanıt vermek için kabul et.';
  }

  @override
  String chatIntroducedYouSayHello(Object vouchNames) {
    return '$vouchNames sizi tanıştırdı. Merhaba de. Senin kartını da aldı.';
  }

  @override
  String get chatIntroduceTo => 'Tanıştır...';

  @override
  String get chatAcceptThemFirst => 'Önce onu kabul et';

  @override
  String get chatMessageRequest => 'Mesaj isteği';

  @override
  String get chatSeesInRequests => 'İsteklerinde görecek ve kabul edebilecek.';

  @override
  String get chatWaitingForThemTo => 'İsteğini kabul etmesi bekleniyor';

  @override
  String get chatWaitsToSend => 'Gönderilmeyi bekliyor';

  @override
  String get chatSendsWhenAccepted => 'Kabul edince gönderilir';

  @override
  String get chatTheyMayNotKnow => 'Kabul ettiğini bilmiyor olabilir';

  @override
  String get chatYouBlockedThisContact => 'Bu kişiyi engelledin';

  @override
  String get chatSupporter => 'Destekçi';

  @override
  String get chatEncryptedDirect => 'Şifreli · doğrudan';

  @override
  String get chatEncryptedOverTor => 'Şifreli · Tor üzerinden';

  @override
  String get chatSearchThisChat => 'Bu sohbette ara';

  @override
  String get chatContactOptions => 'Kişi seçenekleri';

  @override
  String get commonClose => 'Kapat';

  @override
  String get chatFindInConversation => 'Sohbette bul';

  @override
  String get chatNoMatches => 'Eşleşme yok';

  @override
  String chatOf(int count, int pos) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);
    final intl.NumberFormat posNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String posString = posNumberFormat.format(pos);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '*$posString* / $countString eşleşme',
      one: '*$posString* / $countString eşleşme',
    );
    return '$_temp0';
  }

  @override
  String get chatPreviousMatch => 'Önceki eşleşme';

  @override
  String get chatNextMatch => 'Sonraki eşleşme';

  @override
  String get chatPhotoUnavailable => 'Fotoğraf kullanılamıyor';

  @override
  String get chatDelivered => 'İletildi';

  @override
  String get chatEdited => 'Düzenlendi';

  @override
  String get chatFailedTapToRetry => 'Başarısız · tekrar için dokun';

  @override
  String get chatReplyingTo => 'Ona yanıt veriyorsun';

  @override
  String get chatReplyingToYourself => 'Kendine yanıt veriyorsun';

  @override
  String get chatReply => 'Yanıtla';

  @override
  String get chatSayHi => 'Selam ver.';

  @override
  String get chatTheirWordsComing => 'Mesajları yolda…';

  @override
  String get chatJustTheTwoOf => 'Yalnızca ikiniz, uçtan uca şifreli.';

  @override
  String get chatSealLine => 'Uçtan uca şifreli';

  @override
  String get chatSayHiSoThey => 'Selam ver ki seni görsün';

  @override
  String get chatTheyWonTKnow => 'İlk mesajın ulaşana kadar onu eklediğini bilmeyecek.';

  @override
  String get chatWave => 'El salla';

  @override
  String get chatMicPermissionNeeded => 'Mikrofon izni gerekli';

  @override
  String get chatTheMicWouldNot => 'Mikrofon başlamadı. Tekrar dene';

  @override
  String get chatReleaseToCancel => 'İptal için bırak';

  @override
  String get chatVoiceHiddenSlideTo => 'Ses gizli · iptal için kaydır';

  @override
  String get chatSlideToCancel => 'İptal için kaydır';

  @override
  String get chatGhostMode => 'Süreli mesajlar';

  @override
  String chatMessagesBurnAfter(Object humanBurn) {
    return '$humanBurn sonra silinir';
  }

  @override
  String get chatTimedMessages => 'Süreli mesajlar';

  @override
  String get chatOpenTheCamera => 'Kamerayı aç';

  @override
  String get chatMessage => 'Mesaj';

  @override
  String get commonSend => 'Gönder';

  @override
  String get chatHoldToRecord => 'Sesli mesaj kaydetmek için basılı tut';

  @override
  String get chatSecurityCodeChanged => 'Güvenlik kodu değişti';

  @override
  String get chatCompareTitle => 'Güvenlik numarasını karşılaştır';

  @override
  String chatCompareLine(Object peerName) {
    return 'Üç kelime kopyalanabilir. Bu sohbetin gerçekten $peerName ile olduğunu bilmek için güvenlik numarasını onunla yüz yüze ya da bir aramada karşılaştır.';
  }

  @override
  String get chatCompareLater => 'Sonra';

  @override
  String get chatCompareNow => 'Karşılaştır';

  @override
  String chatKeyHeldLine(Object peerName) {
    return '$peerName kişisini daha önce doğruladın. Yeni numarayı kontrol edene ya da yeni anahtarı kabul edene kadar hiçbir şey gönderilmez. Onun mesajları gelmeye devam eder.';
  }

  @override
  String get chatCheckTheNumber => 'Numarayı kontrol et';

  @override
  String get chatAcceptNewKey => 'Yeni anahtarı kabul et';

  @override
  String get chatAcceptNewKeyTitle => 'Yeni anahtarı kabul edilsin mi?';

  @override
  String chatAcceptNewKeyLine(Object peerName) {
    return 'Kryfo bundan sonra kontrol etmeden yeni anahtara gönderir ve $peerName için doğrulama işareti kalkar. İstediğin zaman yeniden doğrulayabilirsin.';
  }

  @override
  String chatMayHaveReinstalledOr(Object peerName) {
    return '$peerName uygulamayı yeniden kurmuş olabilir ya da biri onu taklit ediyor olabilir. Emin olmak için güvenlik numaralarını karşılaştır.';
  }

  @override
  String get chatOk => 'Tamam';

  @override
  String get chatVerify => 'Doğrula';

  @override
  String get cleanKryfoCanTClean => 'Kryfo bu tür dosyaları henüz temizleyemiyor.';

  @override
  String get cleanThisIsAMotion => 'Bu bir hareketli fotoğraf.';

  @override
  String get cleanThisPictureIsToo => 'Bu resim burada temizlenemeyecek kadar büyük.';

  @override
  String get cleanThisFileIsDamaged => 'Bu dosya hasarlı ya da yarım kalmış.';

  @override
  String get cleanKryfoCouldNotMake => 'Kryfo bunu temizleyemedi.';

  @override
  String get cleanNotEnoughRoomOn => 'Telefonda yeterli yer yok.';

  @override
  String get cleanNotEnoughRoomOnDesk => 'Bilgisayarda yeterli yer yok.';

  @override
  String get cleanKryfoCouldNotOpen => 'Kryfo bu dosyayı açamadı.';

  @override
  String get cleanItCleansJpegPng => 'JPEG, PNG, WebP, HEIC, AVIF, GIF, MP4 ve MOV dosyalarını temizler. Hiçbir şey değiştirilmedi.';

  @override
  String get cleanItHoldsAShort => 'Resmin yanında kısa bir video da taşır ve Kryfo o kısmı henüz temizleyemiyor. Kamerada hareketli fotoğrafı kapat ya da ekran görüntüsünü gönder.';

  @override
  String get cleanPicturesOver64Mb => '64 MB üzerindeki resimler telefonda temizlenmez. Hiçbir şey değiştirilmedi.';

  @override
  String get cleanPicturesOver64MbDesk => '64 MB üzerindeki resimler bilgisayarda temizlenmez. Hiçbir şey değiştirilmedi.';

  @override
  String get cleanKryfoCouldNotRead => 'Kryfo dosyayı sonuna kadar okuyamadı, bu yüzden ona temiz demeyecek. Kopya oluşturulmadı.';

  @override
  String get cleanSomethingInsideIsOf => 'İçinde nasıl kaldıracağını bilmediği türden bir şey var, bu yüzden kopya oluşturulmadı.';

  @override
  String get cleanFreeSomeSpaceAnd => 'Biraz yer aç ve tekrar dene. Hiçbir şey değiştirilmedi.';

  @override
  String get cleanTheAppThatShared => 'Paylaşan uygulama dosyayı geri almış olabilir. Yeniden paylaşmayı dene.';

  @override
  String get cleanTheAppThatSharedDesk => 'Taşınmış olabilir ya da başka bir uygulama açık tutuyor olabilir. Yeniden seçmeyi dene.';

  @override
  String get cleanNoAppOnThis => 'Bu telefondaki hiçbir uygulama dosyayı almadı.';

  @override
  String get cleanCouldNotSaveIt => 'Kaydedilemedi. Telefonda yer olup olmadığına bak.';

  @override
  String get cleanCouldNotSaveItDesk => 'Kaydedilemedi. Bilgisayarda yer olup olmadığına bak.';

  @override
  String get cleanTheOriginalIsGone => 'Orijinal gitti. Temiz kopya kalıyor.';

  @override
  String get cleanAndroidWouldNotDelete => 'Android onu silmedi. Galeriden elle kaldır.';

  @override
  String get cleanCleanCopy => 'Temiz kopya';

  @override
  String get cleanShareCleanCopy => 'Temiz kopyayı paylaş';

  @override
  String get cleanSaveToGallery => 'Galeriye kaydet';

  @override
  String get cleanSaveToGalleryDesk => 'Temiz kopyayı kaydet';

  @override
  String get commonStop => 'Durdur';

  @override
  String get cleanReadingTheFile => 'Dosya okunuyor';

  @override
  String get cleanCleaning => 'Temizleniyor';

  @override
  String cleanOf(Object prettySize, Object prettySize2) {
    return '$prettySize / $prettySize2';
  }

  @override
  String get cleanEverythingStaysOnThis => 'Her şey bu telefonda kalır.';

  @override
  String get cleanEverythingStaysOnThisDesk => 'Her şey bu bilgisayarda kalır.';

  @override
  String get cleanAlreadyClean => 'Zaten temiz.';

  @override
  String get cleanClean => 'Temiz.';

  @override
  String get cleanThereWasNothingTo => 'Bulunacak bir şey yoktu.';

  @override
  String get cleanNothingLeftToFind => 'Bulunacak bir şey kalmadı.';

  @override
  String get cleanSameVideoSameQuality => 'Aynı video, aynı kalite';

  @override
  String get cleanSamePictureSameQuality => 'Aynı resim, aynı kalite';

  @override
  String get cleanSamePicture => 'Aynı resim';

  @override
  String cleanRemoved(Object label) {
    return '$label, kaldırıldı';
  }

  @override
  String get cleanRemoved2 => 'KALDIRILDI';

  @override
  String get cleanWithTheLocationInside => 'konum hâlâ içinde. O dosyayı alan herkes sokağını öğrenir.';

  @override
  String get cleanWithEverythingItKnew => 'bildiği her şey hâlâ içinde.';

  @override
  String get cleanOriginal => 'ORİJİNAL';

  @override
  String get cleanClean2 => 'TEMİZ';

  @override
  String get cleanSavedToYourGallery => 'Galerine kaydedildi.';

  @override
  String get cleanSavedToYourGalleryDesk => 'Seçtiğin yere kaydedildi.';

  @override
  String cleanTheOriginalIsStill(Object what) {
    return 'Orijinal de hâlâ orada, $what';
  }

  @override
  String cleanTheOriginalIsStillWhereIt(Object what) {
    return 'Orijinal hâlâ yerinde, $what Kryfo onu buradan silemez, o yüzden geldiği uygulamadan sil.';
  }

  @override
  String get cleanDeleteTheOriginal => 'Orijinali sil';

  @override
  String get cleanKeepBoth => 'İkisini de tut';

  @override
  String get commonDone => 'Bitti';

  @override
  String get cleanAndroidWillAskYou => 'ANDROID ONAYLAMANI İSTEYECEK';

  @override
  String get contactYourNameForThem => 'Ona verdiğin takma ad';

  @override
  String get contactStaysOnThisPhone => 'Bu telefonda kalır. O asla görmez.';

  @override
  String get contactStaysOnThisPhoneDesk => 'Bu bilgisayarda kalır. O asla görmez.';

  @override
  String get contactClear => 'Temizle';

  @override
  String get contactMessage => 'Mesaj';

  @override
  String get contactKeysVerified => 'Anahtarlar doğrulandı';

  @override
  String get contactVerifyKeys => 'Anahtarları doğrula';

  @override
  String get contactVouches => 'Referanslar';

  @override
  String get contactUnmute => 'Sesi aç';

  @override
  String get contactMute => 'Sessize al';

  @override
  String get contactUnpin => 'Sabitlemeyi kaldır';

  @override
  String get contactPinToTop => 'En üste sabitle';

  @override
  String get contactArchive => 'Arşivle';

  @override
  String get contactOutOfTheList => 'Tekrar yazana kadar listeden çıkar';

  @override
  String contactBlock(Object name) {
    return '$name engellensin mi?';
  }

  @override
  String get contactTheirMessagesStopArriving => 'Mesajları artık gelmez. Ona haber verilmez.';

  @override
  String get contactDeleteChat => 'Sohbeti sil';

  @override
  String get contactMessagesAndContactGone => 'Mesajlar ve kişi bu telefondan silinir';

  @override
  String get contactMessagesAndContactGoneDesk => 'Mesajlar ve kişi bu bilgisayardan silinir';

  @override
  String get contactDeleteThisChat => 'Bu sohbet silinsin mi?';

  @override
  String get contactEveryMessageAndThe => 'Her mesaj ve kişi bu telefondan silinir. Ona hiçbir şey gönderilmez.';

  @override
  String get contactEveryMessageAndTheDesk => 'Her mesaj ve kişi bu bilgisayardan silinir. Ona hiçbir şey gönderilmez.';

  @override
  String get commonDelete => 'Sil';

  @override
  String get contactDeleted => 'Silindi';

  @override
  String get contactToday => 'Bugün';

  @override
  String contactD(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gün',
    );
    return '$_temp0';
  }

  @override
  String contactMo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ay',
    );
    return '$_temp0';
  }

  @override
  String contactY(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count yıl',
    );
    return '$_temp0';
  }

  @override
  String get contactVerified => 'Doğrulandı';

  @override
  String get contactChatting => 'Yazışıyorsunuz';

  @override
  String get contactNothingSharedYet => 'Henüz paylaşılan bir şey yok';

  @override
  String contactSharedMedia(Object count) {
    return 'Paylaşılan medya · $count';
  }

  @override
  String get donateBitcoin => 'Bitcoin';

  @override
  String get donateText => '₿';

  @override
  String get donateBadgeUnlocks => 'Rozet açılır';

  @override
  String get donateMonero => 'Monero';

  @override
  String get donateManualNoBadge => 'Elle · rozet yok';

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
        'supporter': 'Önceki bitcoin ödemen görüldü · destekçi rozeti açıldı',
        'patron': 'Önceki bitcoin ödemen görüldü · hami rozeti açıldı',
        'guardian': 'Önceki bitcoin ödemen görüldü · koruyucu rozeti açıldı',
        'other': 'Önceki bitcoin ödemen görüldü · destekçi rozeti açıldı',
      },
    );
    return '$_temp0';
  }

  @override
  String get donateSupport => 'Destekle';

  @override
  String get donateKeepKryfo => 'Kryfo *bağımsız* kalsın';

  @override
  String get donateNoAdsNoInvestors => 'Reklam yok, yatırımcı yok, satılacak bir şey yok. Bağışçıların verdikleriyle ayakta duruyor.';

  @override
  String get donateBackItAnonymouslyBadge => 'Anonim olarak destekle. Rozet isteğe bağlı.\n*Her gizlilik özelliği ücretsiz.*';

  @override
  String get donateAuditTitle => 'Bir güvenlik denetimini finanse etmeye yardım et';

  @override
  String get donateAuditLine => 'Buradaki bağışlar bağımsız bir denetime gider. Raporun tamamı herkese açık olacak.';

  @override
  String get donateCard => 'Kart';

  @override
  String get donateCardOneTime => 'Tarayıcında tek seferlik bir bağış. Tutarı sen seçersin.';

  @override
  String get donateCardMarios => 'Mali sponsorumuz hazır olana kadar kart ödemeleri doğrudan Marios’a gider.';

  @override
  String get donateCardSeesName => 'Ödeme şirketi adını görür. Gizli seçenek kriptodur.';

  @override
  String get donateCardPay => 'Kartla öde';

  @override
  String get donateNoBitcoinCard => 'Bitcoin yok mu? Kartla öde';

  @override
  String get donateCardNoBadge => 'Kartla bağışlar rozet açmaz.';

  @override
  String donateAddressCheckItAgainst(Object coinName) {
    return '$coinName adresi · cüzdanındakiyle karşılaştır';
  }

  @override
  String get donateAddressCopiedClearsIn => 'Adres kopyalandı · 60 sn içinde silinir';

  @override
  String get donateCopyAddress => 'Adresi kopyala';

  @override
  String get donateBitcoinIsVerifiedBy => 'Bitcoin ödemeleri kendi düğümümüzde doğrulanır, bu yüzden ödeme ulaşınca rozetin kendiliğinden açılır.';

  @override
  String get donateWeCanTVerify => 'Bu zinciri, senin hakkında dışarıdaki bir servise sormadan doğrulayamayız, o yüzden doğrulamıyoruz. İstersen gönder. Rozet açmaz.';

  @override
  String get donateBitcoinBadgesNeedOnion => 'Bitcoin rozetleri için Özel gerekir';

  @override
  String get donateSwitchToOnion => 'Özel’e geç';

  @override
  String get donatePayWithBitcoin => 'Bitcoin ile öde  →';

  @override
  String get donateBadgesStartAt20 => 'Rozet için en az 20 \$';

  @override
  String get donateShowTheAddress => 'Adresi göster';

  @override
  String donateReviewAmount(String amount) {
    return 'Bitcoin ile $amount';
  }

  @override
  String get donateWhatTheBadgeGives => 'Rozet sana ne verir';

  @override
  String get donateGivesMark => 'Adının yanında bir işaret. Kimin göreceğini, hatta görüp görmeyeceğini sen seçersin.';

  @override
  String get donateGivesReceipt => 'Bu telefonda saklanan imzalı bir makbuz. Rozeti hesap olmadan kanıtlar.';

  @override
  String get donateGivesReceiptDesk => 'Bu bilgisayarda saklanan imzalı bir makbuz. Rozeti hesap olmadan kanıtlar.';

  @override
  String get donateGivesFree => 'Tüm gizlilik özellikleri rozetli de rozetsiz de ücretsiz kalır.';

  @override
  String get donateAddressOnTap => 'Adres, aşağıya dokunduğunda oluşur. Bir saat boyunca senindir, geri dönersen aynısını alırsın.';

  @override
  String get donateBitcoinBusy => 'Bitcoin şu an yoğun. Daha sonra tekrar dene ya da kartla öde.';

  @override
  String get donateBusyPlainAddress => 'Aşağıdaki adrese yine de bitcoin gönderebilirsin. Rozet vermez.';

  @override
  String get donateSameAddressAgain => 'Bu, daha önce açtığın adres. Zaten gönderdiysen burada bekle.';

  @override
  String get donateReachingThePaymentService => 'Ödeme servisine Tor üzerinden ulaşılıyor…';

  @override
  String get donateThisCanTakeUp => 'Bu bir iki dakika sürebilir';

  @override
  String donateSThisCanTake(Object waited) {
    return '$waited sn · bu bir iki dakika sürebilir';
  }

  @override
  String get donateUseTheAddressInstead => 'Onun yerine adresi kullan';

  @override
  String get donateThePaymentServiceIs => 'Ödeme servisi bir onion adresi ve ona yalnızca Özel ulaşabilir. Hiçbir şey gönderilmedi.';

  @override
  String get donateTorWasSlowTo => 'Tor ödeme servisine ulaşmakta yavaş kaldı. Aşağıdaki adrese bağış yapabilirsin. Sadece rozetin otomatik açılmaz. Rozet için daha sonra tekrar dene.';

  @override
  String get donateThePaymentServiceIsHavingTrouble => 'Ödeme servisinde şu an sorun var. Yine de aşağıdaki adrese bağış yapabilirsin. Sadece rozetin otomatik açılmaz. Rozet için daha sonra tekrar dene.';

  @override
  String get commonTryAgain => 'Tekrar dene';

  @override
  String donateBtc(Object btc) {
    return '$btc BTC';
  }

  @override
  String donateSendExactlyThisAmount(Object fmtLeft) {
    return 'Tam olarak bu tutarı gönder · kalan süre $fmtLeft';
  }

  @override
  String get donateOpenWallet => 'Cüzdanı aç';

  @override
  String get donateThisScreenUpdatesItself => 'Ödemen görüldüğü anda bu ekran kendini günceller.\nAçık tut. Hiçbir şey saklanmaz, hiçbir şey seni tanımlamaz.';

  @override
  String get donateWatchingTheChainFor => 'Ödemen için zincir izleniyor';

  @override
  String get donateThisInvoiceExpired => 'Bu faturanın süresi doldu';

  @override
  String get donateInvoicesTimeOutIf => 'Faturaların süresi dolar. Ödemeyi zaten gönderdiysen bunu açık tut: bir süre her dakika servise yeniden soruyoruz, destek ekranını bir sonraki açışında da. İstediğin zaman yenisini başlat.';

  @override
  String get donateNewInvoice => 'Yeni fatura';

  @override
  String get donateIPaidCheckAgain => 'Ödedim, tekrar bak';

  @override
  String get donateNoWallet => 'Bu telefonda bitcoin bağlantılarını açan bir uygulama yok. Bunun yerine adresi kopyala.';

  @override
  String get donateChecking => 'Kontrol ediliyor…';

  @override
  String get donateNotSeenYet => 'Henüz görünmüyor. Bir ödemenin görünmesi birkaç dakika sürebilir.';

  @override
  String get donatePaymentConfirmed => 'Ödeme onaylandı';

  @override
  String get donateThankYouForKeeping => 'Kryfo’yu bağımsız tuttuğun için teşekkürler.';

  @override
  String donateVerifiedOnChainYou(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'Zincirde doğrulandı. Artık bir destekçisin. Bunu kimse elinden alamaz.',
        'patron': 'Zincirde doğrulandı. Artık bir hamisin. Bunu kimse elinden alamaz.',
        'guardian': 'Zincirde doğrulandı. Artık bir koruyucusun. Bunu kimse elinden alamaz.',
        'other': 'Zincirde doğrulandı. Artık bir destekçisin. Bunu kimse elinden alamaz.',
      },
    );
    return '$_temp0';
  }

  @override
  String donateVerifiedBadgeStays(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'Zincirde doğrulandı. Yeniden destek verdiğin için teşekkürler. Destekçi rozetin seninle kalıyor.',
        'patron': 'Zincirde doğrulandı. Yeniden destek verdiğin için teşekkürler. Hami rozetin seninle kalıyor.',
        'guardian': 'Zincirde doğrulandı. Yeniden destek verdiğin için teşekkürler. Koruyucu rozetin seninle kalıyor.',
        'other': 'Zincirde doğrulandı. Yeniden destek verdiğin için teşekkürler. Destekçi rozetin seninle kalıyor.',
      },
    );
    return '$_temp0';
  }

  @override
  String get donateWearMyBadge => 'Rozetimi tak';

  @override
  String get donateJustGladToHelp => 'Yardım etmek yeter';

  @override
  String get gettingMessagesAlwaysOn => 'Hep açık';

  @override
  String get gettingMessagesMostPrivate => 'En gizli';

  @override
  String get gettingMessagesMessagesArriveInstantlyNothing => 'En çok pili bu harcar.\nAnında ve hiçbir şey Tor’un dışına çıkmaz.';

  @override
  String get gettingMessagesArriveInstantlyFast => 'En çok pili bu harcar.\nHızlı’da anında.';

  @override
  String get gettingMessagesCheckIns => 'Kontroller';

  @override
  String get gettingMessagesLightest => 'En hafif';

  @override
  String get gettingMessagesKryfoLooksForMessages => 'Kryfo 15 dakikada bir bakar, bu yüzden mesajlar gecikebilir.\nPili yormaz.';

  @override
  String get gettingMessagesAGenericAlertWith => 'Gönderen ve mesaj metni olmadan genel bir uyarı';

  @override
  String get gettingMessagesShowsMessageTextIn => 'Kryfo kilitliyken bile mesaj metnini bildirimlerde gösterir.';

  @override
  String get gettingMessagesWhenThePhoneSits => 'Telefon hareketsiz durduğunda Android kontrollerin arasını açar. Yukarıdaki satır gerçek son kontrolü gösterir. Kryfo açıkken bağlı kalır.';

  @override
  String get groupChatJumpToTheNewest => 'En yeniye git';

  @override
  String get groupChatYou => 'Sen';

  @override
  String get groupChatVoiceMessage => 'Sesli mesaj';

  @override
  String get groupChatQuotedPhoto => 'Fotoğraf';

  @override
  String get groupChatMessageUnavailable => 'Mesaj kullanılamıyor';

  @override
  String get groupChatTorIsNotUp => 'Tor henüz bağlı değil · bağlantı önizlemesi yok';

  @override
  String get groupChatCouldnTReachIt => 'Sayfaya ulaşılamadı · bağlantı önizlemesi yok';

  @override
  String get groupChatNoTitleCameBack => 'Bu sayfanın başlığı yok · bağlantı önizlemesi yok';

  @override
  String get groupChatCouldnTFetchIt => 'Önizleme yüklenemedi';

  @override
  String get groupChatCamera => 'Kamera';

  @override
  String get groupChatGallery => 'Galeri';

  @override
  String get groupChatVideo => 'Video';

  @override
  String get groupChatGifFromPhone => 'Telefondan gif';

  @override
  String get groupChatGifFromPhoneDesk => 'Bilgisayardan gif';

  @override
  String get groupChatCouldNotReadThat => 'Bu dosya okunamadı';

  @override
  String get groupChatGifTooBig8 => 'Gif çok büyük · en fazla 8 mb';

  @override
  String get groupChatCouldNotCleanThat => 'Bu gif temizlenemedi';

  @override
  String get groupChatCouldNotCleanThatVideo => 'Bu video temizlenemedi';

  @override
  String get groupChatToday => 'Bugün';

  @override
  String get groupChatYesterday => 'Dün';

  @override
  String get groupChatYou2 => 'Sen';

  @override
  String groupChatThisChatHasPins(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bu sohbette zaten $countString sabitlenmiş mesaj var',
      one: 'Bu sohbette zaten $countString sabitlenmiş mesaj var',
    );
    return '$_temp0';
  }

  @override
  String get groupChatUnpinThisMessage => 'Sabitleme kaldırılsın mı?';

  @override
  String get groupChatPinThisMessage => 'Bu mesaj sabitlensin mi?';

  @override
  String get groupChatItLeavesThePinned => 'Buradaki herkes için sabitlenenler listesinden çıkar.';

  @override
  String get groupChatItGoesUnderThe => 'Sohbetin en üstündeki raptiyenin altına girer, buradaki herkes için.';

  @override
  String get groupChatUnpin => 'Sabitlemeyi kaldır';

  @override
  String get groupChatPinIt => 'Sabitle';

  @override
  String get groupChatNotNow => 'Şimdi değil';

  @override
  String get groupChatSaved => 'Kaydedildi';

  @override
  String get groupChatRemovedFromSaved => 'Kaydedilenlerden çıkarıldı';

  @override
  String get groupChatForwardTo => 'Kime iletilsin';

  @override
  String get groupChatNoContactsToForward => 'İletilecek kişi yok';

  @override
  String get groupChatEditMessage => 'Mesajı düzenle';

  @override
  String get groupChatUnsendMessage => 'Mesajı geri çek';

  @override
  String get groupChatItDisappearsWithNo => 'Herkes için silinir.';

  @override
  String get groupChatUnsend => 'Geri çek';

  @override
  String groupChatThisRoomAndEverything(Object expiryWords) {
    return 'Bu oda ve içindeki her şey $expiryWords sonra kaybolur';
  }

  @override
  String groupChatGhostModeOnBurns(Object fmtBurn) {
    return 'Süreli mesajlar · $fmtBurn sonra silinir';
  }

  @override
  String get groupChatGroupCreatedSayHi => 'Grup kuruldu. Selam ver.';

  @override
  String get groupChatNoMessagesYet => 'Henüz mesaj yok.';

  @override
  String get groupChatEveryoneHereReads => 'Buradaki herkes yazdıklarını okur.';

  @override
  String get groupChatNobodyHereYet => 'Henüz burada kimse yok.';

  @override
  String get groupChatShareTheRoomLink => 'Oda bağlantısını paylaş. Katılan herkes o andan itibaren yazılanları okur.';

  @override
  String get groupChatNobodyToReadIt => 'Burada bunu okuyacak başka kimse yok.';

  @override
  String get groupChatThisMessageCanT => 'Bu mesaj gösterilemiyor';

  @override
  String groupChatS(Object s) {
    return '$s sn';
  }

  @override
  String groupChatM(Object s) {
    return '$s dk';
  }

  @override
  String groupChatH(Object s) {
    return '$s sa';
  }

  @override
  String groupChatD(Object s) {
    return '$s g';
  }

  @override
  String groupChatHere(int count, Object time) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$time · $countString kişi burada',
      one: '$time · $countString kişi burada',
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
      other: '$countString üye',
      one: '$countString üye',
    );
    return '$_temp0';
  }

  @override
  String get groupChatSearchThisChat => 'Bu sohbette ara';

  @override
  String groupChatReplyingTo(Object name) {
    return 'Yanıtlanan: $name';
  }

  @override
  String get groupChatReplyingToYou => 'Kendine yanıt veriyorsun';

  @override
  String get groupChatOpenTheCamera => 'Kamerayı aç';

  @override
  String get groupChatMessage => 'Mesaj';

  @override
  String get groupChatSupporter => 'Destekçi';

  @override
  String get groupChatEdited => 'Düzenlendi';

  @override
  String get groupChatTapToRetry => '! Tekrar için dokun';

  @override
  String groupChatFileReach(int have, int count) {
    final intl.NumberFormat haveNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String haveString = haveNumberFormat.format(have);
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      have,
      locale: localeName,
      other: 'Gönderildi · $countString kişiden $haveString kişiye ulaştı',
      one: 'Gönderildi · $countString kişiden $haveString kişiye ulaştı',
      zero: 'Gönderildi · yolda',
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
      other: 'Gönderildi · $countString kişiye ulaşmadı',
      one: 'Gönderildi · $countString kişiye ulaşmadı',
    );
    return '$_temp0';
  }

  @override
  String get groupChatReply => 'Yanıtla';

  @override
  String get groupChatPin => 'Sabitle';

  @override
  String get groupChatUnsave => 'Kaydı kaldır';

  @override
  String get groupChatForward => 'İlet';

  @override
  String get groupInfoGroup => 'Grup';

  @override
  String get groupInfoRenameGroup => 'Grup adını değiştir';

  @override
  String get groupInfoRename => 'Adı değiştir';

  @override
  String get groupInfoNoContactsToAdd => 'Eklenecek kişi yok';

  @override
  String get groupInfoCouldNotAdd => 'Eklenemedi';

  @override
  String groupInfoRemove(Object haloId) {
    return '$haloId çıkarılsın mı?';
  }

  @override
  String get groupInfoTheyWillStopReceiving => 'Artık bu gruptan mesaj almayacak.';

  @override
  String get groupInfoResetLink => 'Bağlantıyı sıfırla';

  @override
  String get groupInfoResetTheRoomLink => 'Oda bağlantısı sıfırlansın mı?';

  @override
  String get groupInfoResetLinkLine => 'Eski bağlantı artık çalışmaz. Odadakiler kalır ve yeni bağlantıyı alır.';

  @override
  String get groupInfoRemoveRoomLine => 'Oda bağlantısıyla yeniden katılabilir. Dışarıda kalması için bağlantıyı sıfırla. Odada kalanlar yenisini alır.';

  @override
  String get groupInfoRemoveAndResetLink => 'Çıkar ve bağlantıyı sıfırla';

  @override
  String get groupInfoCouldNotResetLink => 'Bağlantı sıfırlanamadı';

  @override
  String get roomLinkNewLinkTheOld => 'Yeni bağlantı. Eskisi artık çalışmıyor.';

  @override
  String appGroupHoldsUpTo(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bir grupta en fazla $countString kişi olabilir',
      one: 'Bir grupta en fazla $countString kişi olabilir',
    );
    return '$_temp0';
  }

  @override
  String get commonRemove => 'Kaldır';

  @override
  String get groupInfoClearChat => 'Sohbet temizlensin mi?';

  @override
  String get groupInfoEveryMessageHereIs => 'Buradaki her mesaj bu telefondan silinir. Bu yalnızca senin kopyanı temizler, diğer üyeler kendi kopyalarını tutar.';

  @override
  String get groupInfoEveryMessageHereIsDesk => 'Buradaki her mesaj bu bilgisayardan silinir. Bu yalnızca senin kopyanı temizler, diğer üyeler kendi kopyalarını tutar.';

  @override
  String get groupInfoClear => 'Temizle';

  @override
  String get groupInfoChatCleared => 'Sohbet temizlendi';

  @override
  String get groupInfoLeaveRoom => 'Odadan çıkılsın mı?';

  @override
  String get groupInfoLeaveGroup => 'Gruptan çıkılsın mı?';

  @override
  String get groupInfoEverythingInItIs => 'İçindeki her şey şimdi bu telefondan silinir ve burada kullandığın anahtar sonsuza dek kaybolur.';

  @override
  String get groupInfoEverythingInItIsDesk => 'İçindeki her şey şimdi bu bilgisayardan silinir ve burada kullandığın anahtar sonsuza dek kaybolur.';

  @override
  String groupChatYouWereRemovedFrom(Object name) {
    return 'Çıkarıldın: $name';
  }

  @override
  String get groupInfoLeaveGroupLine => 'Artık mesajlarını almayacaksın ve içindeki her şey bu telefondan silinir.';

  @override
  String get groupInfoLeaveGroupLineDesk => 'Artık mesajlarını almayacaksın ve içindeki her şey bu bilgisayardan silinir.';

  @override
  String get groupInfoLeaveGroupAdmin => 'Artık mesajlarını almayacaksın ve içindeki her şey bu telefondan silinir. Yöneticisi sensin, bu yüzden sen ayrıldıktan sonra kimse üyeleri ya da adını değiştiremez.';

  @override
  String get groupInfoLeaveGroupAdminDesk => 'Artık mesajlarını almayacaksın ve içindeki her şey bu bilgisayardan silinir. Yöneticisi sensin, bu yüzden sen ayrıldıktan sonra kimse üyeleri ya da adını değiştiremez.';

  @override
  String get groupInfoLeaveRoomMaker => 'İçindeki her şey şimdi bu telefondan silinir ve burada kullandığın anahtar sonsuza dek kaybolur. Bu odayı sen kurdun, bu yüzden bağlantısıyla artık kimse giremez.';

  @override
  String get groupInfoLeaveRoomMakerDesk => 'İçindeki her şey şimdi bu bilgisayardan silinir ve burada kullandığın anahtar sonsuza dek kaybolur. Bu odayı sen kurdun, bu yüzden bağlantısıyla artık kimse giremez.';

  @override
  String get groupInfoLeave => 'Çık';

  @override
  String get groupInfoGroupInfo => 'Grup bilgisi';

  @override
  String groupInfo1Member(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString üye',
      one: '$countString üye',
    );
    return '$_temp0';
  }

  @override
  String get groupInfoAdmin => 'Yönetici';

  @override
  String get groupInfoMembers2 => 'Üyeler';

  @override
  String get groupInfoInvite => 'Davet et';

  @override
  String get commonAdd => 'Ekle';

  @override
  String get groupInfoYou => 'Sen';

  @override
  String get groupInfoRemoveFromGroup => 'Gruptan çıkar';

  @override
  String get groupInfoWallpaper => 'Duvar kağıdı';

  @override
  String get groupInfoSharedMedia => 'Paylaşılan medya';

  @override
  String get groupInfoLeaveRoom2 => 'Odadan çık';

  @override
  String get groupInfoLeaveGroup2 => 'Gruptan çık';

  @override
  String get groupInfoAddMembers => 'Üye ekle';

  @override
  String groupInfoAdd(Object pickedLength) {
    return '$pickedLength kişiyi ekle';
  }

  @override
  String handleYouAre(Object h) {
    return 'Kullanıcı adın: @$h';
  }

  @override
  String get handlePublicHandle => 'Genel kullanıcı adı';

  @override
  String get handleOptionalYourThreeWords => 'İsteğe bağlı. Üç kelimen her durumda çalışmaya devam eder.';

  @override
  String get handleHintName => 'name';

  @override
  String get handleALineAboutYou => 'Hakkında bir satır · isteğe bağlı';

  @override
  String get handleClaiming => 'Alınıyor…';

  @override
  String get handleClaimThisHandle => 'Bu kullanıcı adını al';

  @override
  String get handleAnyoneWithThisLink => 'Bu bağlantıya sahip herkes seninle özel bir sohbet başlatabilir. İçinde davetin var, başka hiçbir şey yok.';

  @override
  String get handleLinkCopied => 'Bağlantı kopyalandı';

  @override
  String get handleDeleteThisHandle => '@name adımı kaldır';

  @override
  String handleDeleteTitle(Object handle) {
    return '@$handle kaldırılsın mı?';
  }

  @override
  String get handleDeleteLine => 'Kryfo bunu göndermeyi bırakır. Kişilerin, telefonları kontrol ettiğinde sana verdikleri adı ya da üç kelimeni görür.';

  @override
  String get handleDeleteYes => '@name adımı kaldır';

  @override
  String get handleDeleting => 'Kaldırılıyor…';

  @override
  String get handleChecking => 'Kontrol ediliyor…';

  @override
  String get handleAvailable => 'Uygun';

  @override
  String get handleAlreadyTaken => 'Zaten alınmış';

  @override
  String get handleNameRule => '5 ile 20 karakter: a-z, 0-9 veya _';

  @override
  String get handleWhatAHandleDoes => 'Kullanıcı adı ne işe yarar';

  @override
  String get handleAnyoneWhoKnowsIt => 'Onu bilen herkes sana mesaj atmak için istek gönderebilir. Sayfada davetin ve yazdığın satır var, başka hiçbir şey yok; kimin okuduğunun kaydını da tutmaz. İstediğin zaman silebilirsin.';

  @override
  String handleIsNotYoursOn(Object handle) {
    return '@$handle bu telefonda sana ait değil';
  }

  @override
  String handleIsNotYoursOnDesk(Object handle) {
    return '@$handle bu bilgisayarda sana ait değil';
  }

  @override
  String handleTheRegistryHoldsIt(Object handle) {
    return 'Kayıt defteri onu farklı bir anahtarla tutuyor; büyük ihtimalle bu telefonun bir geri yüklemeden önceki kimliği. @$handle kullanıcı adını ekleyenler sana ulaşmıyor. Buradan bırakılamaz ya da güncellenemez. Başka bir ad seç.';
  }

  @override
  String handleTheRegistryHoldsItDesk(Object handle) {
    return 'Kayıt defteri onu farklı bir anahtarla tutuyor; büyük ihtimalle bu bilgisayarın bir geri yüklemeden önceki kimliği. @$handle kullanıcı adını ekleyenler sana ulaşmıyor. Buradan bırakılamaz ya da güncellenemez. Başka bir ad seç.';
  }

  @override
  String get handleForgetItOnThis => 'Bu telefonda unut';

  @override
  String get handleForgetItOnThisDesk => 'Bu bilgisayarda unut';

  @override
  String get homeAddAContact => 'Kişi ekle';

  @override
  String get commonSettings => 'Ayarlar';

  @override
  String get homeYourKryfo => 'Senin Kryfo’n';

  @override
  String homeDateWeekday(Object weekday) {
    return '$weekday,';
  }

  @override
  String get homeAnHour => 'bir saat';

  @override
  String homeHours(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString saat',
      one: '$countString saat',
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
      other: '$countString dakika',
      one: '$countString dakika',
    );
    return '$_temp0';
  }

  @override
  String get homeKryfoIsOffline => 'Kryfo çevrimdışı';

  @override
  String homeTorHasNotBeen(Object howLong) {
    return 'Tor $howLong süredir bağlanamıyor. Bağlanana kadar hiçbir şey gelemez ya da gidemez.';
  }

  @override
  String get homeReconnecting => 'Yeniden bağlanıyor';

  @override
  String get homeReconnect => 'Yeniden bağlan';

  @override
  String get homeWhatIsWrong => 'Sorun ne';

  @override
  String get homeKryfoWillCheckIn => 'Kryfo 15 dakikada bir kontrol edecek';

  @override
  String get homeYourPhoneKeepsStopping => 'Telefonun Kryfo’yu durdurup duruyor';

  @override
  String get homeItHasClosedKryfo => 'Bugün Kryfo’yu üç kez kapattı, bu yüzden mesajlar geç geldi ya da bekledi. Kontroller bundan etkilenmez: Kryfo bağlı kalmak yerine 15 dakikada bir uyanır.';

  @override
  String get homeSwitchToCheckIns => 'Kontrollere geç';

  @override
  String get homeNotNow => 'Şimdi değil';

  @override
  String get homeNotificationsAreOff => 'Bildirimler kapalı';

  @override
  String get homeAndroidIsBlockingThem => 'Android onları engelliyor, bu yüzden Kryfo kapalıyken sana hiçbir şey ulaşmaz. Açtığında mesajlar yine de gelir.';

  @override
  String get homeCouldnTOpenIt => 'Açılamadı. Telefon ayarlarında Kryfo’yu ara';

  @override
  String get homeTurnThemOn => 'Bildirimleri aç';

  @override
  String get homeLeaveThemOff => 'Kapalı kalsın';

  @override
  String get homeKeepWaiting => 'Beklemeye devam et';

  @override
  String get homeFirstRunBridgeHint => 'Hâlâ bağlanıyor mu? Bir kez VPN üzerinden bağlan ya da köprü yapıştır.';

  @override
  String get homeOffline => 'Çevrimdışı';

  @override
  String get homeWaiting => 'Bekliyor';

  @override
  String get homeNothingWaitingToSend => 'Bekleyen mesaj yok';

  @override
  String homeWaitingSendsWhenYou(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString bekliyor · bağlanınca gider',
      one: '$countString bekliyor · bağlanınca gider',
    );
    return '$_temp0';
  }

  @override
  String get homeNoKryfosYet => 'Sohbetlerin burada görünecek';

  @override
  String get homeScanTheirCodeSend => 'Onun kodunu tara, ona bir bağlantı gönder ya da sana verdiği @kullanıcı adını yaz.';

  @override
  String get homeScanTheirCodeSendDesk => 'Ona bir bağlantı gönder ya da sana verdiği @kullanıcı adını yaz.';

  @override
  String get homeAddSomeone => 'Birini ekle';

  @override
  String get homeArchived => 'Arşiv';

  @override
  String home1Chat(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString sohbet',
      one: '$countString sohbet',
    );
    return '$_temp0';
  }

  @override
  String get homeGroups => 'Gruplar';

  @override
  String get homeRoom => 'Oda';

  @override
  String get homeNew => 'Yeni';

  @override
  String homeRoomExpired(Object expiredRoomName) {
    return '$expiredRoomName · odanın süresi doldu';
  }

  @override
  String get homeMentionedYou => 'Senden bahsetti';

  @override
  String homeMembers(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString üye',
      one: '$countString üye',
    );
    return '$_temp0';
  }

  @override
  String get homeSupporter => 'Destekçi';

  @override
  String get homeUnmute => 'Sesi aç';

  @override
  String get homeMute => 'Sessize al';

  @override
  String get homeArchive => 'Arşivle';

  @override
  String get homeDeleteChat => 'Sohbeti sil';

  @override
  String get homeMessagesAndContactGone => 'Mesajlar ve kişi bu telefondan silinir';

  @override
  String get homeMessagesAndContactGoneDesk => 'Mesajlar ve kişi bu bilgisayardan silinir';

  @override
  String get homeDeleteThisChat => 'Bu sohbet silinsin mi?';

  @override
  String homeEveryMessageWithGoes(Object c) {
    return '$c ile olan her mesaj gider ve artık kişilerinde olmaz. Yalnızca bu telefonu temizler. Onun kopyası onda kalır. Yeniden yazarsa istekler arasına düşer.';
  }

  @override
  String homeEveryMessageWithGoesDesk(Object c) {
    return '$c ile olan her mesaj gider ve artık kişilerinde olmaz. Yalnızca bu bilgisayarı temizler. Onun kopyası onda kalır. Yeniden yazarsa istekler arasına düşer.';
  }

  @override
  String get homeQueued => 'Sırada';

  @override
  String get homeBlocked => 'Engellendi';

  @override
  String get homeRoomInvite => 'Oda daveti';

  @override
  String get homeNow => 'Şimdi';

  @override
  String homeM(Object inMinutes) {
    return '$inMinutes dk';
  }

  @override
  String homeH(Object inHours) {
    return '$inHours sa';
  }

  @override
  String get homeYesterday => 'Dün';

  @override
  String homeD(Object inDays) {
    return '$inDays g';
  }

  @override
  String get homeNoteToSelf => 'Kendime not';

  @override
  String get homeOnlyOnThisPhone => 'Yalnızca bu telefonda';

  @override
  String get homeOnlyOnThisPhoneDesk => 'Yalnızca bu bilgisayarda';

  @override
  String get homeSaved => 'Kaydedilenler';

  @override
  String get homeKeptFromEveryChat => 'Tüm sohbetlerden saklananlar';

  @override
  String get homeRequests => 'İstekler';

  @override
  String home1PersonWantsTo(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString kişi sana ulaşmak istiyor',
      one: '$countString kişi sana ulaşmak istiyor',
    );
    return '$_temp0';
  }

  @override
  String introduceGotItButCould(Object b, Object c) {
    return '$b aldı ama $c ulaşılamaz durumdaydı';
  }

  @override
  String introduceGotItButCouldNotBe(Object c, Object b) {
    return '$c aldı ama $b ulaşılamaz durumdaydı';
  }

  @override
  String introduceIntroduced(Object b, Object c) {
    return '$b ve $c artık birbirinin kartına sahip';
  }

  @override
  String get introduceCouldNotReachEither => 'İkisine de ulaşılamadı. Daha sonra tekrar dene';

  @override
  String introduceIntroduceTo(Object peerName) {
    return 'Tanıştır: $peerName ve...';
  }

  @override
  String get introduceBothOfThemGet => 'İkisi de diğerinin kartını alır. Hiçbiri, diğerine verdiğin takma adı görmez.';

  @override
  String get introduceNoOneElseTo => 'Henüz tanıştıracak başka kimse yok. Önce başka bir kişi ekle.';

  @override
  String get introduceANoteLikeMy => 'Bir not, örneğin “kuzenim” (isteğe bağlı)';

  @override
  String introduceOfIntroductionsLeftThis(int max, int left) {
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String maxString = maxNumberFormat.format(max);
    final intl.NumberFormat leftNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String leftString = leftNumberFormat.format(left);

    String _temp0 = intl.Intl.pluralLogic(
      max,
      locale: localeName,
      other: 'Bu hafta $leftString/$maxString tanıştırma hakkın kaldı',
      one: 'Bu hafta $leftString/$maxString tanıştırma hakkın kaldı',
    );
    return '$_temp0';
  }

  @override
  String introduceNoIntroductionsLeftNext(Object refillPhrase) {
    return 'Tanıştırma hakkın kalmadı. Sonraki $refillPhrase açılır';
  }

  @override
  String get introduceIntroduce => 'Tanıştır';

  @override
  String get keyVerificationSafetyNumber => 'Güvenlik numarası';

  @override
  String get keyVerificationNewNumber => 'Bu sayfa açıkken güvenlik kodu değişti. Yeni numara bu, tekrar karşılaştır.';

  @override
  String get keyVerificationKeyMoved => 'Güvenlik kodu az önce değişti. Yeni numarayı karşılaştır.';

  @override
  String keyVerificationNoKeyYet(Object peerName) {
    return '$peerName kişisinden henüz anahtar yok. Sana yazdığında numara burada görünür.';
  }

  @override
  String keyVerificationWith(Object peerName) {
    return '$peerName ile';
  }

  @override
  String keyVerificationCompareAll(Object peerName) {
    return '12 grubun hepsini $peerName ile yüz yüze ya da güvendiğin bir aramada karşılaştır. Her grup aynıysa aranızda kimse yoktur ve mesajlarınız yalnızca ikinize özeldir.';
  }

  @override
  String get keyVerificationOtherChannel => 'Yazılı olarak da karşılaştırabilirsin: Kryfo dışında bir kanaldan gönder, örneğin e-postayla ya da başka bir mesajlaşma uygulamasıyla.';

  @override
  String get keyVerificationVerified => 'Doğrulandı';

  @override
  String get keyVerificationMarkAsVerified => 'Doğrulanmış işaretle';

  @override
  String get lockFileThatPasswordDoesNot => 'Bu şifre onu açmıyor.';

  @override
  String get lockFileThisFileIsDamaged => 'Bu dosya hasarlı.';

  @override
  String get lockFileThisFileWasLocked => 'Bu dosya şifreyle değil, bir anahtarla kilitlenmiş.';

  @override
  String get lockFileThisIsNotA => 'Bu kilitli bir dosya değil.';

  @override
  String get lockFileNotEnoughFreeMemory => 'Şu an yeterli boş bellek yok.';

  @override
  String get lockFileStopped => 'Durduruldu.';

  @override
  String get lockFileItNeedsAPassword => 'Şifre gerekiyor.';

  @override
  String get lockFileKryfoCouldNotRead => 'Kryfo dosyayı okuyamadı ya da yazamadı.';

  @override
  String get lockFileCheckCapitalsAndSpaces => 'Büyük harflere ve boşluklara bak. Onu kimse sıfırlayamaz.';

  @override
  String get lockFileItMayHaveBeen => 'Yolda yarım kalmış olabilir. Yeniden gönderilmesini iste. Hiçbir şey kaydedilmedi.';

  @override
  String get lockFileItOpensWithThe => 'Kimin için yapıldıysa onun anahtar dosyasıyla, bilgisayardaki age aracında açılır. Kryfo şifreyle kilitlenen türü açar.';

  @override
  String get lockFileKryfoOpensFilesLocked => 'Kryfo, age ile kilitlenmiş dosyaları açar. Bunlar genelde .age ile biter.';

  @override
  String get lockFileCloseAFewApps => 'Birkaç uygulamayı kapatıp tekrar dene. Şifre kontrolü kısa bir süre için birkaç yüz megabayt ister.';

  @override
  String get lockFileNothingWasSaved => 'Hiçbir şey kaydedilmedi.';

  @override
  String get lockFileTypeOneOrLet => 'Bir tane yaz ya da Kryfo dört kelime önersin.';

  @override
  String get lockFileTheAppThatHolds => 'Dosyayı tutan uygulama onu geri almış olabilir. Yeniden seç.';

  @override
  String get lockFileHidePassword => 'Şifreyi gizle';

  @override
  String get lockFileShowPassword => 'Şifreyi göster';

  @override
  String get lockFileChangeFile => 'Dosyayı değiştir';

  @override
  String get lockFileChange => 'Değiştir';

  @override
  String lockFileOf(Object prettySize, Object prettySize2) {
    return '$prettySize / $prettySize2';
  }

  @override
  String get lockFileEverythingStaysOnThis => 'Her şey bu telefonda kalır.';

  @override
  String get lockFileEverythingStaysOnThisDesk => 'Her şey bu bilgisayarda kalır.';

  @override
  String get lockFileCouldNotMakeOne => 'Oluşturulamadı. Kendin yaz.';

  @override
  String get lockFileWriteItDownBefore => 'Dosyayı kilitlemeden önce şifreyi bir yere yaz';

  @override
  String get lockFileNoAppOnThis => 'Bu telefondaki hiçbir uygulama dosyayı almadı.';

  @override
  String get linkNoAppOpens => 'Bu telefonda bu bağlantıyı açan bir uygulama yok.';

  @override
  String get linkNoAppOpensDesk => 'Bu bilgisayarda bu bağlantıyı açan bir uygulama yok.';

  @override
  String get placeStubLocation => 'Konum';

  @override
  String get lockFileSaved => 'Kaydedildi';

  @override
  String get lockFileCouldNotSaveIt => 'Oraya kaydedilemedi. Başka bir klasör dene.';

  @override
  String get lockFileLocked => 'Kilitlendi';

  @override
  String get lockFileLockAFile => 'Dosya kilitle';

  @override
  String get lockFileMixingThePassword => 'Şifre karıştırılıyor';

  @override
  String get lockFileLocking => 'Kilitleniyor';

  @override
  String get lockFileSaveToFiles => 'Dosyalar’a kaydet';

  @override
  String get lockFileSaveToFilesDesk => 'Dosyayı kaydet';

  @override
  String get lockFileLockFile => 'Dosyayı kilitle';

  @override
  String get lockFileOnePassword => 'Tek şifre.';

  @override
  String get lockFileNothingElseOpensIt => 'Başka hiçbir şey onu açmaz.';

  @override
  String get lockFileFile => 'Dosya';

  @override
  String lockFileFromFiles(Object prettySize) {
    return '$prettySize · Dosyalar’dan';
  }

  @override
  String get lockFileFromFiles2 => 'Dosyalar’dan';

  @override
  String get lockFilePassword => 'Şifre';

  @override
  String get lockFileSuggestFourWords => 'Dört kelime öner';

  @override
  String get lockFileTypeItAgain => 'Tekrar yaz';

  @override
  String get lockFileTheTwoDoNot => 'İkisi henüz eşleşmiyor.';

  @override
  String get lockFileHideTheFileName => 'Dosya adını gizle';

  @override
  String lockFileItWillBeCalled(Object name) {
    return 'Adı “$name” olacak. Karşı tarafa bunun ne tür bir dosya olduğunu söyle.';
  }

  @override
  String get lockFileTheNameAloneCan => 'Ad tek başına içinde ne olduğunu söyleyebilir.';

  @override
  String get lockFileAnyoneWithThePassword => 'Şifreye sahip olan herkes onu açabilir; Kryfo’da ya da ücretsiz age aracının olduğu herhangi bir bilgisayarda. Şifreyi unutursan dosya sonsuza dek kaybolur. Onu kimse sıfırlayamaz.';

  @override
  String get lockFileLocked2 => 'Kilitlendi.';

  @override
  String get lockFileOnlyThePasswordOpens => 'Onu yalnızca şifre açar.';

  @override
  String lockFileSafeToEmailOr(Object prettySize) {
    return '$prettySize · e-postayla göndermek ya da USB belleğe koymak güvenli';
  }

  @override
  String get lockFileNoKryfoOnThe => 'Karşı tarafta Kryfo yok mu? Bilgisayarda:';

  @override
  String get lockFileItAsksForThe => 'Şifreyi sorar. age ücretsizdir: age-encryption.org';

  @override
  String lockTooManyTriesS(Object lockState) {
    return 'Çok fazla deneme · $lockState sn';
  }

  @override
  String get lockNotIt => 'Bu değil';

  @override
  String get lockYourPin => 'PIN kodun';

  @override
  String get lockUseFingerprint => 'Parmak izi kullan';

  @override
  String get lockSetupUnlockWithFingerprint => 'Parmak iziyle kilit açılsın mı?';

  @override
  String get lockSetupThePinStillWorks => 'PIN istediğin zaman yine çalışır. Bu sadece daha hızlı.';

  @override
  String get lockSetupUseFingerprint => 'Parmak izi kullan';

  @override
  String get lockSetupTurningOn => 'Açılıyor…';

  @override
  String get lockSetupPinOnly => 'Yalnızca PIN';

  @override
  String get lockSetupOnceMore => 'Bir kez daha';

  @override
  String get lockSetupSetAPin => 'PIN belirle';

  @override
  String get lockSetupThoseWereDifferentFrom => 'İkisi farklıydı. Baştan alalım.';

  @override
  String get lockSetupTheSameFourDigits => 'Aynı rakamları bir kez daha';

  @override
  String get lockSetupFourDigitsAnythingYou => 'Dört rakam veya daha fazlası, hatırlayacağın herhangi bir şey';

  @override
  String get modesFast => 'Hızlı';

  @override
  String get modesNotChanged => 'Mod değişmedi. Yeniden dene.';

  @override
  String get modesSwitching => 'Değiştiriliyor…';

  @override
  String get modesSpeed => 'Hız';

  @override
  String get modesPrivacy => 've gizlilik';

  @override
  String get movedWipeThisPhone => 'Kryfo bu telefondan silinsin mi?';

  @override
  String get movedWipeThisPhoneDesk => 'Kryfo bu bilgisayardan silinsin mi?';

  @override
  String get movedEverythingKryfoHoldsHere => 'Kryfo’nun burada tuttuğu her şey gider: mesajlar, kişiler, anahtarlar. Diğer cihaz hepsini korur. Bu geri alınamaz.';

  @override
  String get movedWipeIt => 'Sil';

  @override
  String get movedNotMovingAfterAll => 'Taşınmaktan vaz mı geçtin?';

  @override
  String get movedOnlyDoThisIf => 'Bunu yalnızca yedek hiçbir yere içe aktarılmadıysa yap. Aktarıldıysa artık iki cihaz tek bir kimliği taşıyor ve iki cihazda da mesajlar kaybolmaya başlayacak.';

  @override
  String get movedIMStayingHere => 'Burada kalıyorum';

  @override
  String get movedStayingHere => 'Burada kalıyorsun';

  @override
  String movedKryfoWillCloseNow(Object myId) {
    return 'Kryfo şimdi kapanacak. $myId olarak yeniden açmak için simgeye dokun.';
  }

  @override
  String movedKryfoWillCloseNowDesk(Object myId) {
    return 'Kryfo şimdi kapanacak. $myId olarak açmak için onu yeniden başlat.';
  }

  @override
  String get movedReopenKryfo => 'Kryfo’yu yeniden aç';

  @override
  String get movedThisKryfoHasMoved => 'Bu Kryfo taşındı';

  @override
  String movedIsNowOnAnother(Object myId) {
    return '$myId artık başka bir cihazda. Bu telefon burada olanı hâlâ gösterebilir ama buraya yeni hiçbir şey gelmeyecek, buradan gönderdiğin hiçbir şey de kimseye ulaşmayacak.';
  }

  @override
  String movedIsNowOnAnotherDesk(Object myId) {
    return '$myId artık başka bir cihazda. Bu bilgisayar burada olanı hâlâ gösterebilir ama buraya yeni hiçbir şey gelmeyecek, buradan gönderdiğin hiçbir şey de kimseye ulaşmayacak.';
  }

  @override
  String get movedKeepItToRead => 'Okumak için tut';

  @override
  String get movedWipeThisPhone2 => 'Kryfo’yu bu telefondan sil';

  @override
  String get movedWipeThisPhone2Desk => 'Kryfo’yu bu bilgisayardan sil';

  @override
  String get movedIMNotMoving => 'Taşınmaktan vazgeçtim';

  @override
  String get myKryfoAHandleIs3 => 'Kullanıcı adı 3 ile 20 arası harf, rakam ya da _ olur';

  @override
  String get myKryfoInviteCopiedClearsIn => 'Davet kopyalandı · 60 sn içinde silinir';

  @override
  String get myKryfoAddMeOnKryfo2 => 'Beni Kryfo’da ekle';

  @override
  String get myKryfoAddSomeone => 'Birini ekle';

  @override
  String get myKryfoKryfoDoesnTScan => 'Kryfo rehberini taramaz, bütün mesele bu.';

  @override
  String get myKryfoIfThisLinkEnds => 'Bu bağlantı istemediğin bir yere düşerse ayarlardan sıfırla. O zaman ona sahip herkesin yenisine ihtiyacı olur.';

  @override
  String get myKryfoWayQr => 'QR kodu göster';

  @override
  String get myKryfoWayQrLine => 'Yan yanayken en iyisi';

  @override
  String get myKryfoWayCode => 'Bir kod oku';

  @override
  String get myKryfoWayCodeLine => 'Sekiz rakam, on dakika';

  @override
  String get myKryfoWayLink => 'Bağlantı gönder';

  @override
  String get myKryfoWayLinkLine => 'Herhangi bir mesajlaşma uygulamasında';

  @override
  String get myKryfoWayIntro => 'Biri tanıştırsın';

  @override
  String get myKryfoWayIntroLine => 'İkinizin de tanıdığı biri';

  @override
  String get myKryfoWayName => '@adını yaz';

  @override
  String get myKryfoWayNameLine => 'Bir tane aldıysa çalışır';

  @override
  String get myKryfoMakeACode => 'Kod oluştur';

  @override
  String get myKryfoAlreadyShareAFriend => 'Kryfo’da ortak bir arkadaşınız mı var? O, kendi sohbetinden ikinizi tanıştırabilir, siz de istek adımını atlarsınız.';

  @override
  String get myKryfoHandleCopied => 'Kullanıcı adı kopyalandı';

  @override
  String get myKryfoPointYourPhonesAt => 'Telefonlarınızı birbirine doğrult. Hiçbir şey bir sunucudan geçmez.';

  @override
  String get myKryfoPointYourPhonesAtDesk => 'Karşındaki kişi bu kodu telefonuyla tarar. Hiçbir şey bir sunucudan geçmez.';

  @override
  String get myKryfoScanTheirsInstead => 'Onunkini tara';

  @override
  String get myKryfoTheyReadYouA => 'Sana bir kod okuyor';

  @override
  String get myKryfoYourLinkAppearsOnce => 'Çevrimiçi olunca bağlantın burada görünür';

  @override
  String get myKryfoTheLinkCarriesYour => 'Bağlantı üç kelimeni, adresini ve sohbet başlatmak için gereken anahtarları taşır. Ayarlardan sıfırlayana kadar çalışır.';

  @override
  String get myKryfoSendTheLink => 'Bağlantıyı gönder';

  @override
  String get myKryfoAsACard => 'Kart olarak';

  @override
  String get myKryfoAnImageWithThe => 'QR kodlu bir resim';

  @override
  String get myKryfoAsAFile => 'Dosya olarak';

  @override
  String get myKryfoContactFile => 'Kişi dosyası';

  @override
  String get myKryfoTheLookupAsksFor => 'Arama yalnızca o adı gönderir, senin hakkında hiçbir şey göndermez. İlk mesajın yine de ona istek olarak ulaşır.';

  @override
  String get myKryfoLooking => 'Aranıyor…';

  @override
  String get myKryfoFindThem => 'Bul';

  @override
  String get myKryfoYourAddressAppearsOnce => 'Çevrimiçi olunca adresin burada görünür';

  @override
  String get myKryfoAPublicHandle => 'Genel kullanıcı adı';

  @override
  String get myKryfoPutItInA => 'Profil açıklamana koy. Onu bilen herkes seni bulabilir.';

  @override
  String get myKryfoANamePeopleCan => 'İnsanların seni bulabileceği bir ad. Bir tane alana kadar kapalı.';

  @override
  String get newGroupCouldNotCreate => 'Oluşturulamadı';

  @override
  String get newGroupNewGroup => 'Yeni grup';

  @override
  String get newGroupCreating => 'Oluşturuluyor…';

  @override
  String get newGroupCreate => 'Oluştur';

  @override
  String get newGroupGroupName => 'Grup adı';

  @override
  String get newGroupMembers => 'Üyeler';

  @override
  String get newGroupPickAtLeastOne => 'En az birini seç';

  @override
  String newGroupSelected(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString seçildi',
      one: '$countString seçildi',
    );
    return '$_temp0';
  }

  @override
  String get newGroupAddAtLeastOne => 'Grup oluşturmadan önce en az bir kişi ekle.';

  @override
  String get newGroupNeedsContacts => 'Gruplar kişilerinle kurulur';

  @override
  String get newGroupAddSomeoneFirst => 'Önce birini ekle. Oda için kişi gerekmez: bağlantısı olan herkes katılabilir.';

  @override
  String get notesDeleteThisNote => 'Bu not silinsin mi?';

  @override
  String get notesHoldHint => 'Kopyalamak ya da silmek için bir notun üstüne basılı tut.';

  @override
  String get notesMenu => 'Not menüsü';

  @override
  String get notesDeleteAll => 'Tüm notları sil';

  @override
  String get notesDeleteAllTitle => 'Tüm notlar silinsin mi?';

  @override
  String get notesDeleteAllLine => 'Bu telefondaki tüm notlar kalıcı olarak gider.';

  @override
  String get notesDeleteAllLineDesk => 'Bu bilgisayardaki tüm notlar kalıcı olarak gider.';

  @override
  String get notesDeleteAllYes => 'Tümünü sil';

  @override
  String get notesThisWeek => 'Bu hafta';

  @override
  String get notesShowMore => 'Daha fazla göster';

  @override
  String get notesShowLess => 'Daha az göster';

  @override
  String get notesGoneFromThisPhone => 'Bu telefondan kalıcı olarak silinir.';

  @override
  String get notesGoneFromThisPhoneDesk => 'Bu bilgisayardan kalıcı olarak silinir.';

  @override
  String get notesNoteToSelf => 'Kendime not';

  @override
  String get notesOnlyOnThisPhone => 'Yalnızca bu telefonda';

  @override
  String get notesOnlyOnThisPhoneDesk => 'Yalnızca bu bilgisayarda';

  @override
  String get notesAQuietPlace => 'Sessiz bir köşe';

  @override
  String get notesJotAnythingDownIt => 'Aklına geleni not al. Bu telefonda kalır, hiç dışarı çıkmaz.';

  @override
  String get notesJotAnythingDownItDesk => 'Aklına geleni not al. Bu bilgisayarda kalır, hiç dışarı çıkmaz.';

  @override
  String get notesJotSomethingDown => 'Bir şey not al…';

  @override
  String get notesExportNotes => 'Notları dışa aktar';

  @override
  String get notesExport => 'Dışa aktar';

  @override
  String get notesExportWorking => 'Dışa aktarılıyor…';

  @override
  String notesExportCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString not, en eskisi önce.',
      one: 'Bir not, en eskisi önce.',
    );
    return '$_temp0';
  }

  @override
  String get notesExportZip => 'Fotoğraflar ve sesli notlar onlarla birlikte bir zip’e girer.';

  @override
  String get notesExportText => 'Düz metin';

  @override
  String get notesExportTextLine => 'Her yerde açılan bir .txt dosyası';

  @override
  String get notesExportMarkdown => 'Markdown';

  @override
  String get notesExportMarkdownLine => 'Not uygulamaları için başlıklı bir .md dosyası';

  @override
  String get notesExportLock => 'Parola ifadesiyle kilitle';

  @override
  String get notesExportLockLine => 'Araçlar’da “Kilitli dosya aç” ile ya da bilgisayarda age ile aç';

  @override
  String get notesExportPlainTitle => 'Parola ifadesi olmadan dışa aktarılsın mı?';

  @override
  String get notesExportPlainLine => 'Bu dosyayı ele geçiren herkes okuyabilir.';

  @override
  String get notesExportPlainYes => 'Parolasız dışa aktar';

  @override
  String get notesExportKeepLock => 'Parola ifadesini koru';

  @override
  String get notesExportNotSaved => 'Notlar kaydedilmedi. Dosya hâlâ burada.';

  @override
  String get notesExportGone => 'Kryfo kilitlenince dosya silindi. Yenisini oluşturmak için tekrar dışa aktar.';

  @override
  String get notesExportHoldsInstaller => 'Bu dışa aktarımda bir uygulama yükleyicisi var, bu yüzden paylaşılamaz. Bunun yerine telefonuna kaydet.';

  @override
  String get notesExportHoldsInstallerDesk => 'Bu dışa aktarımda bir uygulama yükleyicisi var, bu yüzden paylaşılamaz. Bunun yerine bu bilgisayara kaydet.';

  @override
  String get notesExportSaved => 'Notlar kaydedildi';

  @override
  String notesExportSavedIn(String place) {
    return 'Notlar kaydedildi: $place';
  }

  @override
  String get notesExportSavedUnchecked => 'Notlar kaydedildi ama Kryfo kopyayı kontrol edemedi';

  @override
  String get notesExportFailed => 'Notlar dışa aktarılamadı. Hiçbir şey kaydedilmedi.';

  @override
  String get notesExportTooLarge => 'Dışa aktarmak için çok büyük. Fotoğraflar ve sesli notlar 4 GB ya da daha fazla tutuyor.';

  @override
  String get notesExportSubject => 'Kryfo notları';

  @override
  String get onboardingPrivateByDefault => 'Varsayılan olarak gizli';

  @override
  String get onboardingPrivateMessaging => 'Gizli mesajlaşma,\n*bit yeniği olmadan*.';

  @override
  String get onboardingYourNameIsThree => '*Adın üç kelime.*\nTelefon yok, e-posta yok, rehber yok.';

  @override
  String get onboardingNobodyGetsInUnless => '*Sen izin vermedikçe kimse giremez.*\nHerkese açık bir @adın yoksa kimse seni arayamaz.\nYabancılar yalnızca kapını çalabilir.';

  @override
  String get onboardingTheFirstConnectionTakes => '*İlk bağlantı bir dakika sürer.*\nKryfo önce gizli bir rota kurar. Sonrası hızlı.';

  @override
  String get onboardingBegin => 'Başla';

  @override
  String get onboardingHaveABackupRestore => 'Yedeğin mi var? Geri yükle →';

  @override
  String get onboardingKryfoIsOpenSource => 'Kryfo açık kaynaklı';

  @override
  String get onboardingYourKryfoId => 'Adın';

  @override
  String get onboardingGeneratedFromAKey => 'Yalnızca bu telefonda duran bir anahtardan üretildi.\n*Bu kelimeler başka kimsede yok.*';

  @override
  String get onboardingGeneratedFromAKeyDesk => 'Yalnızca bu bilgisayarda duran bir anahtardan üretildi.\n*Bu kelimeler başka kimsede yok.*';

  @override
  String get onboardingTryAnother => 'Başka dene';

  @override
  String get onboardingUseThisName => 'Bu adı kullan →';

  @override
  String get onboardingThreeWords => 'Üç kelime. *Yalnızca senin.*';

  @override
  String get onboardingContinue => 'Devam →';

  @override
  String get onboardingKryfoBuildsAPrivateRouteBefore => 'Kryfo bir şey göndermeden önce gizli bir rota kurar. Sen çevrimdışıyken mesajlar bekler, döndüğünde gelir.';

  @override
  String get onboardingYourIdentityLivesOn => 'Kimliğin bu telefonda yaşar.\nHazır olduğunda Ayarlar’dan yedekle.';

  @override
  String get onboardingYourIdentityLivesOnDesk => 'Kimliğin bu bilgisayarda yaşar.\nHazır olduğunda Ayarlar’dan yedekle.';

  @override
  String get onboardingSilentAndAtThe => 'Sessiz, bildirim panelinin en altında';

  @override
  String get onboardingItNeverBuzzesTurn => 'Asla titremez.\nKapatırsan mesajlar Kryfo’yu açana kadar bekler.';

  @override
  String get onboardingGotIt => 'Anladım →';

  @override
  String get onboardingEveryWayToAdd => 'Birini eklemenin her yolu';

  @override
  String get onboardingShowYourCodeSend => 'Kodunu göster, bir bağlantı paylaş ya da onun @adını yaz.';

  @override
  String get onboardingScanTheirs => 'Onunkini tara';

  @override
  String get onboardingPointTheCameraAt => 'Kamerayı onun koduna tut';

  @override
  String get onboardingNotNowAddPeople => 'Şimdi değil · kişileri sonra ekle';

  @override
  String get openLockedOpened => 'Açıldı';

  @override
  String get openLockedOpenALockedFile => 'Kilitli dosya aç';

  @override
  String get openLockedCheckingThePassword => 'Şifre kontrol ediliyor';

  @override
  String get openLockedOpening => 'Açılıyor';

  @override
  String get openLockedFile => 'Dosya';

  @override
  String get openLockedOpenFile => 'Dosyayı aç';

  @override
  String get openLockedTypeThePassword => 'Şifreyi yaz.';

  @override
  String get openLockedItOpensOnThis => 'Bu telefonda açılır.';

  @override
  String get openLockedItOpensOnThisDesk => 'Bu bilgisayarda açılır.';

  @override
  String get openLockedLockedFile => 'Kilitli dosya';

  @override
  String openLockedFromFiles(Object prettySize) {
    return '$prettySize · Dosyalar’dan';
  }

  @override
  String get openLockedFromFiles2 => 'Dosyalar’dan';

  @override
  String get openLockedPassword => 'Şifre';

  @override
  String get openLockedThePasswordIsChecked => 'Önce şifre kontrol edilir. Ancak ondan sonra Kryfo açılan dosyanın nereye konacağını sorar ve dosya doğrudan oraya gider.';

  @override
  String get openLockedOpened2 => 'Açıldı.';

  @override
  String get openLockedSavedWhereYouChose => 'Seçtiğin yere kaydedildi.';

  @override
  String get pairCodePairingCode => 'Eşleştirme kodu';

  @override
  String get pairCodeShowACode => 'Kod göster';

  @override
  String get pairCodeEnterOne => 'Kod gir';

  @override
  String get pairCodeLooking => 'Aranıyor…';

  @override
  String get pairCodeNothingThereYetTrying => 'Henüz bir şey yok · tekrar deneniyor';

  @override
  String get pairCodeNothingAtThatCode => 'Bu kodda bir şey yok. Silinmiş olabilir ya da henüz paylaşmamış olabilir.';

  @override
  String get pairCodeUnreached => 'Aktarıcılara ulaşılamadı. Birazdan yeniden dene.';

  @override
  String get pairCodeFailed => 'Olmadı. Yeniden dene.';

  @override
  String get pairCodeAddThem => 'Ekle';

  @override
  String get pairCodeKeyNumber => 'Anahtar numarası';

  @override
  String get pairCodeNotAdded => 'Eklenmedi. Yeni bir kod iste.';

  @override
  String get pairCodeEightDigits => 'Sekiz rakam';

  @override
  String get pairCodeTypeTheEightDigits => 'Sana okuduğu sekiz rakamı yaz.';

  @override
  String get pairCodeOldCode => 'Bu kod daha eski bir Kryfo’dan. İki telefonda da Kryfo 0.6 veya daha yenisi gerekir.';

  @override
  String get pairCodeOldCodeDesk => 'Bu kod daha eski bir Kryfo’dan. İki cihazda da Kryfo 0.6 veya daha yenisi gerekir.';

  @override
  String get pairCodeBothNeed06 => 'İki telefonda da Kryfo 0.6 veya daha yenisi gerekir.';

  @override
  String get pairCodeBothNeed06Desk => 'İki cihazda da Kryfo 0.6 veya daha yenisi gerekir.';

  @override
  String get pairCodeWaitingForThem => 'Karşı taraf bekleniyor…';

  @override
  String get pairCodeStillWaiting => 'Hâlâ bekleniyor. Karşı tarafın ekranı yanlış kod yazıldığını söylüyorsa rakamları birlikte kontrol edin.';

  @override
  String get pairCodeUnanswered => 'Yanıt gelmedi. Kodu karşı tarafla kontrol et ve yeniden yaz.';

  @override
  String get pairCodeTooManyTries => 'Bu kod üç kez denendi. Yeni bir kod iste.';

  @override
  String get pairCodeRanOut => 'O kodun süresi doldu. Yeni bir kod iste.';

  @override
  String get pairCodeMatched => 'Kod eşleşti. Birbirinizi ekleyin mi?';

  @override
  String get pairCodeNotThem => 'Bu o değil';

  @override
  String get pairCodePanelReadEightDigitsOut => 'Sekiz rakamı yüksek sesle oku, birbirinizi ekleyin. Başka hiçbir şeyin el değiştirmesi gerekmez.';

  @override
  String get pairCodePanelOrMakeACode => 'Ya da okumak için bir kod oluştur';

  @override
  String get pairCodePanelTheyOpenKryfoEight => 'Karşındaki Kryfo’yu açar, ekleme ekranında eşleştirme kodunu seçer ve bu sekiz rakamı yazar. Sonraki kişi için yenisini oluştur.';

  @override
  String get pairCodePanelWrongTyped => 'Yanlış bir kod yazıldı. Yavaşça yeniden oku.';

  @override
  String get pairCodePanelThreeWrong => 'Üç kez yanlış kod yazıldı, bu yüzden bu kod durdu. Yenisini oluştur.';

  @override
  String get pairCodePanelNotAdded => 'Eklenmedi. Karşı taraf hazır olduğunda yeni bir kod oluştur.';

  @override
  String get panicSetupThoseWereDifferentFrom => 'İkisi farklıydı. Baştan alalım.';

  @override
  String get panicSetupOnceMore => 'Bir kez daha';

  @override
  String get panicSetupTheSameFourDigits => 'Aynı rakamları bir kez daha';

  @override
  String get photoKnowsEverythingInside => 'İçindeki her şey';

  @override
  String get photoKnowsVideo => 'Video';

  @override
  String get photoKnowsPhoto => 'Fotoğraf';

  @override
  String get photoKnowsVideoCleaner => 'Video temizleyici';

  @override
  String get photoKnowsPhotoCleaner => 'Fotoğraf temizleyici';

  @override
  String get photoKnowsRemoveAllOfIt => 'Hepsini kaldır';

  @override
  String get photoKnowsKeepItAsIt => 'Olduğu gibi kalsın';

  @override
  String get photoKnowsReadingTheFile => 'Dosya okunuyor';

  @override
  String photoKnowsOf(Object prettySize, Object prettySize2) {
    return '$prettySize / $prettySize2';
  }

  @override
  String get photoKnowsEverythingStaysOnThis => 'Her şey bu telefonda kalır.';

  @override
  String get photoKnowsEverythingStaysOnThisDesk => 'Her şey bu bilgisayarda kalır.';

  @override
  String photoKnowsMapWithAPin(Object place) {
    return 'İşaretli harita. $place';
  }

  @override
  String get photoKnowsDrawnOffline => 'ÇEVRİMDIŞI ÇİZİLDİ';

  @override
  String photoKnowsShowEverything(Object title) {
    return '$title. Hepsini göster';
  }

  @override
  String get pinsAppLock => 'Uygulama kilidi';

  @override
  String get pinsYourPin => 'PIN kodun';

  @override
  String get commonOn => 'Açık';

  @override
  String get commonOff => 'Kapalı';

  @override
  String get pinsOpensKryfoFourDigits => 'Kryfo’yu açar. Uygulama öne geldiğinde sorulur.';

  @override
  String get pinsChangePin => 'PIN’i değiştir';

  @override
  String get pinsSetAPin => 'PIN belirle';

  @override
  String get pinsTurnOff => 'Kapat';

  @override
  String get pinsTurnOffTheApp => 'Uygulama kilidi kapatılsın mı?';

  @override
  String get pinsThePinGoesAnd => 'PIN kaldırılır, silme PIN’i ve varsa gizli sohbetler de onunla birlikte. Telefonun kimin elindeyse Kryfo’yu senmiş gibi açar.';

  @override
  String get pinsThePinGoesAndDesk => 'PIN kaldırılır, silme PIN’i ve varsa gizli sohbetler de onunla birlikte. Bilgisayarının başına kim oturursa Kryfo’yu senmiş gibi açar.';

  @override
  String get pinsUnlockWithFingerprint => 'Parmak iziyle kilidi aç';

  @override
  String get pinsFingerOpensDecoy => 'Yem PIN’i ayarlıyken kapalı: parmak yalnızca yemi açar.';

  @override
  String get pinsWipePin => 'Silme PIN’i';

  @override
  String get pinsNeedsAPinFirst => 'Önce PIN gerekir';

  @override
  String get pinsSet => 'Belirlendi';

  @override
  String get pinsChangeWipePin => 'Silme PIN’ini değiştir';

  @override
  String get pinsRemove => 'Kaldır';

  @override
  String get pinsRemoveTheWipePin => 'Silme PIN’i kaldırılsın mı?';

  @override
  String get pinsTheLockScreenKeeps => 'Kilit ekranı PIN’ini korur. Silme PIN’i artık hiçbir şey yapmaz.';

  @override
  String profileCopied(Object what) {
    return '$what kopyalandı';
  }

  @override
  String get profileProfile => 'Profil';

  @override
  String get profileKryfoId => 'Adın';

  @override
  String get profileOnionAddress => 'Onion adresi';

  @override
  String get profileSupporterBadge => 'Destekçi rozeti';

  @override
  String profileYouAreAThank(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'Bir destekçisin. Teşekkürler.',
        'patron': 'Bir hamisin. Teşekkürler.',
        'guardian': 'Bir koruyucusun. Teşekkürler.',
        'other': 'Bir destekçisin. Teşekkürler.',
      },
    );
    return '$_temp0';
  }

  @override
  String get profileShowMyBadge => 'Rozetimi göster';

  @override
  String get profileOnMyOwnScreens => 'Kendi ekranlarımda';

  @override
  String get profileLetContactsSeeIt => 'Kişiler görebilsin';

  @override
  String get profileOffByDefault => 'Varsayılan: kapalı';

  @override
  String get profileShareConnect => 'Paylaş ve bağlan';

  @override
  String get profileMyKryfoCode => 'Kryfo kodum';

  @override
  String get profileAddContact => 'Kişi ekle';

  @override
  String get profileGiveAgain => 'Yeniden bağış yap';

  @override
  String get profileSupportKryfo => 'Kryfo’yu destekle';

  @override
  String get profileKryfoRunsOnWhat => 'Kryfo insanların verdikleriyle ayakta duruyor';

  @override
  String get profileKeepKryfoIndependent => 'Kryfo bağımsız kalsın';

  @override
  String get qrLink => 'Bağlantı';

  @override
  String get qrYourLinkAsTyped => 'Bağlantın yazdığın gibi · izleyen yönlendirme yok';

  @override
  String get qrText => 'Metin';

  @override
  String get qrStaysInTheCode => 'Kodun içinde kalır · hiçbir sunucu tutmaz';

  @override
  String get qrWiFi => 'Wi-Fi';

  @override
  String get qrMadeOnThisPhone => 'Bu telefonda yapıldı · şifreyi hiçbir site görmedi';

  @override
  String get qrMadeOnThisPhoneDesk => 'Bu bilgisayarda yapıldı · şifreyi hiçbir site görmedi';

  @override
  String get qrNetworkName => 'Ağ adı';

  @override
  String get qrPassword => 'Şifre';

  @override
  String get qrContact => 'Kişi';

  @override
  String get qrOnlyWhatYouType => 'Yalnızca yazdığın · kişilerinden hiçbir şey';

  @override
  String get qrName => 'Ad';

  @override
  String get qrPhone => 'Telefon';

  @override
  String get qrEmail => 'E-posta';

  @override
  String get qrOpensTheirMailApp => 'Karşı tarafın e-posta uygulamasını açar · buradan hiçbir şey gitmez';

  @override
  String get qrTo => 'Kime';

  @override
  String get qrSubject => 'Konu';

  @override
  String get qrANumberNothingElse => 'Bir numara · başka hiçbir şey';

  @override
  String get qrNumber => 'Numara';

  @override
  String get qrSms => 'SMS';

  @override
  String get qrOpensTheirMessagesApp => 'Karşı tarafın mesaj uygulamasını açar · buradan hiçbir şey gitmez';

  @override
  String get qrMessage => 'Mesaj';

  @override
  String get qrLocation => 'Konum';

  @override
  String get qrCoordinatesOnlyNoMap => 'Yalnızca koordinat · hiçbir harita servisine sorulmadı';

  @override
  String get qrLatitude => 'Enlem';

  @override
  String get qrLongitude => 'Boylam';

  @override
  String get qrBitcoin => 'Bitcoin';

  @override
  String get qrAddressAndAmountNo => 'Adres ve tutar · arada ödeme sitesi yok';

  @override
  String get qrAddress => 'Adres';

  @override
  String get qrAmountInBtc => 'BTC cinsinden tutar';

  @override
  String get qrInk => 'Mürekkep';

  @override
  String get qrAmber => 'Kehribar';

  @override
  String get qrViolet => 'Mor';

  @override
  String get qrCouldNotDrawThe => 'Resim çizilemedi.';

  @override
  String get qrSavedToYourGallery => 'Galerine kaydedildi';

  @override
  String get qrCouldNotSaveIt => 'Kaydedilemedi. Telefonda yer olup olmadığına bak.';

  @override
  String get qrCouldNotSaveItDesk => 'Kaydedilemedi. Bilgisayarda yer olup olmadığına bak.';

  @override
  String get qrNoAppOnThis => 'Bu telefondaki hiçbir uygulama resmi almadı.';

  @override
  String get qrTooMuchForOne => 'Tek bir kod için çok fazla. Kısalt.';

  @override
  String get qrThisIsALot => 'Bu, tek bir kod için epey fazla. Eski kameralar okuyamayabilir.';

  @override
  String get qrPrivateQrCode => 'Gizli QR kodu';

  @override
  String get qrColour => 'Renk';

  @override
  String get qrCopiedItLeavesThe => 'Kopyalandı. Bir dakika içinde panodan silinir';

  @override
  String get qrSecurity => 'Güvenlik';

  @override
  String get qrNone => 'Yok';

  @override
  String get qrSaveImage => 'Resmi kaydet';

  @override
  String qrColour2(Object name) {
    return 'Renk: $name';
  }

  @override
  String get qrTypeBelowAndThe => 'Aşağıya yaz,\nkod kendini çizsin';

  @override
  String get qrQrCode => 'QR kodu';

  @override
  String get qrHidePassword => 'Şifreyi gizle';

  @override
  String get qrShowPassword => 'Şifreyi göster';

  @override
  String get qrCopyPassword => 'Şifreyi kopyala';

  @override
  String get requestsSentAnAttachment => 'Bir ek gönderdi';

  @override
  String get requestsWantsToConnect => 'Bağlanmak istiyor';

  @override
  String get requestsAccepted => 'Kabul edildi';

  @override
  String get requestsDeclinedNotKept => 'Reddedildi. Yeni mesajları saklanmayacak.';

  @override
  String requestsBlock(Object id) {
    return '$id engellensin mi?';
  }

  @override
  String get requestsNothingMoreFromThem => 'Ondan artık hiçbir şey sana ulaşmaz. İsteği ve mesajları silinir.';

  @override
  String get requestsRequests => 'İstekler';

  @override
  String get requestsNoRequests => 'İstek yok';

  @override
  String get requestsMessagesFromPeopleYou => 'Eklemediğin kişilerden gelen mesajlar önce burada görünür.';

  @override
  String get commonAccept => 'Kabul et';

  @override
  String get requestsDecline => 'Reddet';

  @override
  String get restoreThatFileIsNot => 'Bu dosya bir Kryfo yedeği değil';

  @override
  String get restoreThisFileIsDamaged => 'Bu dosya hasarlı ve okunamıyor';

  @override
  String get restoreTypeThePassphraseThe => 'Dosya oluşturulurken kullanılan parola ifadesini yaz';

  @override
  String get restoreReplaceTheAccountOn => 'Bu telefondaki hesap değiştirilsin mi?';

  @override
  String get restoreReplaceTheAccountOnDesk => 'Bu bilgisayardaki hesap değiştirilsin mi?';

  @override
  String get restoreWhatIsHereNow => 'Şu an burada olan her şey, kimliği, kişileri ve mesajlarıyla gider. Yerini dosya alır. Bu geri alınamaz.';

  @override
  String get restoreReplaceIt => 'Değiştir';

  @override
  String restoreCouldNotBeReleased(Object mine) {
    return '@$mine bırakılamadı';
  }

  @override
  String restoreTheRegistryDidNot(Object mine) {
    return 'Kayıt defteri yanıt vermedi. Devam edersen @$mine, bu telefonun birazdan kaybedeceği kimliği göstermeye devam eder. Onu ekleyen herkes aslında hiç kimseye yazıyor olacak ve bu ad bir daha alınamaz. En iyisi çevrimiçi olup bir kez daha denemek.';
  }

  @override
  String restoreTheRegistryDidNotDesk(Object mine) {
    return 'Kayıt defteri yanıt vermedi. Devam edersen @$mine, bu bilgisayarın birazdan kaybedeceği kimliği göstermeye devam eder. Onu ekleyen herkes aslında hiç kimseye yazıyor olacak ve bu ad bir daha alınamaz. En iyisi çevrimiçi olup bir kez daha denemek.';
  }

  @override
  String get restoreRestoreAnyway => 'Yine de geri yükle';

  @override
  String get restoreNotYet => 'Henüz değil';

  @override
  String get restoreRestored => 'Geri yüklendi';

  @override
  String restoreKryfoWillCloseNow(Object haloId) {
    return 'Kryfo şimdi kapanacak. $haloId olarak yeniden açmak için simgeye dokun.';
  }

  @override
  String restoreKryfoWillCloseNowDesk(Object haloId) {
    return 'Kryfo şimdi kapanacak. $haloId olarak açmak için onu yeniden başlat.';
  }

  @override
  String get restorePrivacyKept => 'Gizlilik ayarların da yedekle geri gelir. PIN’ler asla taşınmaz: onları Ayarlar’da yeniden belirle.';

  @override
  String get restoreCheckProtections => 'Ayarlar yedekte yer almaz. Kryfo yeniden açılınca Ayarlar\'da “Korumaların” bölümüne bak.';

  @override
  String get restoreReopenKryfo => 'Kryfo’yu yeniden aç';

  @override
  String get restoreTheRestoreDidNot => 'Geri yükleme tamamlanmadı. Hiçbir şey değiştirilmedi';

  @override
  String get restoreKryfoClosesRestoreAgain => 'Buradakilerin bir kısmı zaten değiştirildi. Kryfo şimdi kapanacak. Yeniden aç ve dosyayı bir kez daha geri yükle.';

  @override
  String get restoreThisIdentity => 'bu kimlik';

  @override
  String get restoreMoveYourKryfoHere => 'Kryfo’nu buraya taşı';

  @override
  String restoreThisBackupIsRestoring(Object name) {
    return 'Bu yedek: $name. Geri yüklemek o kimliği bu cihaza taşır.';
  }

  @override
  String restoreThisBackupMadeOn(Object name, Object date, Object time) {
    return 'Bu yedek: $name, oluşturulma zamanı $date $time. Geri yüklemek o kimliği bu cihaza taşır.';
  }

  @override
  String restoreItHoldsOfPhotos(Object mb) {
    return 'İçinde $mb boyutunda fotoğraf, sesli not ve dosya var. Bu birkaç dakika sürebilir. Uygulamayı açık tut.';
  }

  @override
  String get restoreWhatFollows => 'Neler gelir';

  @override
  String get restoreYourNameYourCode => 'Adın, kodun ve her kişi.';

  @override
  String get restoreEveryConversationBackTo => 'Her sohbet, en başından itibaren.';

  @override
  String get restoreYourPhotosVoiceNotes => 'Fotoğrafların, sesli notların ve dosyaların.';

  @override
  String restoreYourPhotosVoiceNotesCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Fotoğrafların, sesli notların ve dosyaların · $countString.',
      one: 'Fotoğrafların, sesli notların ve dosyaların · $countString.',
    );
    return '$_temp0';
  }

  @override
  String get restoreYourOnionAddressSo => 'Onion adresin; böylece sana doğrudan ulaşanlar ulaşmaya devam eder.';

  @override
  String get restoreAnythingSentToYou => 'Eski telefon kapalıyken sana gönderilen her şey, gönderildikten sonraki on dört gün boyunca.';

  @override
  String get restoreAnythingSentToYouDesk => 'Eski cihaz kapalıyken sana gönderilen her şey, gönderildikten sonraki on dört gün boyunca.';

  @override
  String get restoreYourSupporterBadgeIf => 'Varsa destekçi rozetin.';

  @override
  String get restoreWhatDoesnT => 'Neler gelmez';

  @override
  String get restoreTheOldPhoneStops => 'Buradan bir şey gönderdiğin anda eski telefon mesaj almayı bırakır. Bu cihazdan gönderdiğin ilk mesaj, eski telefonun takip edebileceği son mesajdır; ondan sonra ona ulaşan her şey orada okunamaz ve burada da seni beklemiyor olur.';

  @override
  String get restoreTheOldPhoneStopsDesk => 'Buradan bir şey gönderdiğin anda eski cihaz mesaj almayı bırakır. Bu bilgisayardan gönderdiğin ilk mesaj, eski cihazın takip edebileceği son mesajdır; ondan sonra ona ulaşan her şey orada okunamaz ve burada da seni beklemiyor olur.';

  @override
  String get restoreIfThePhoneThis => 'Bu dosyanın geldiği telefon hâlâ kullanılıyorsa devam etmeden önce orada Kryfo’yu kullanmayı bırak. Tek bir Kryfo’yu kullanan iki telefonda da mesajlar kaybolur.';

  @override
  String get restoreIfThePhoneThisDesk => 'Bu dosyanın geldiği cihaz hâlâ kullanılıyorsa devam etmeden önce orada Kryfo’yu kullanmayı bırak. Tek bir Kryfo’yu kullanan iki cihazda da mesajlar kaybolur.';

  @override
  String get restoreNotificationsNeedSettingUp => 'Bildirimlerin bu cihazda yeniden ayarlanması gerekir.';

  @override
  String get restoreDeletedComeBack => 'Bu yedek oluşturulduktan sonra sildiğin sohbetler onunla geri gelir ve o kişiler Kryfo’yu yeniden kurduğunu görebilir.';

  @override
  String get restoreRoomsMayShow => 'Geçici odalar birkaç gün boyunca kaldırılan mesajları gösterebilir.';

  @override
  String get restoreMoveItHere => 'Buraya taşı';

  @override
  String get restoreNotNow => 'Şimdi değil';

  @override
  String get restoreRestore => 'Geri yükle';

  @override
  String get restoreFromABackupFile => 'Bir yedek dosyasından';

  @override
  String get restoreABackupBringsBack => 'Yedek; kimliğini, kişilerini ve dosya oluşturulduğunda telefonda olan mesajları geri getirir. O zamandan beri söylenenler içinde yok.';

  @override
  String get restoreABackupBringsBackDesk => 'Yedek; kimliğini, kişilerini ve dosya oluşturulduğunda cihazda olan mesajları geri getirir. O zamandan beri söylenenler içinde yok.';

  @override
  String get restoreTheFile => 'Dosya';

  @override
  String get restorePickTheBackupFile => 'Yedek dosyasını seç';

  @override
  String get restoreThePassphrase => 'Parola ifadesi';

  @override
  String get restoreTheOneTheFile => 'Dosya oluşturulurken kullanılan';

  @override
  String get restoreWhatComesBack => 'Neler geri gelir';

  @override
  String get restoreChecking => 'Kontrol ediliyor…';

  @override
  String get restoreCheckTheFile => 'Dosyayı kontrol et';

  @override
  String get restoreReleasingYourHandle => 'Kullanıcı adın bırakılıyor…';

  @override
  String restoreMoving(Object progress) {
    return 'Taşınıyor… $progress';
  }

  @override
  String get restoreRestoring => 'Geri yükleniyor…';

  @override
  String get restoreNotThisOne => 'Bu değil';

  @override
  String get restoreStopRestore => 'Geri yüklemeyi durdur';

  @override
  String get restoreDateUnknown => 'Tarih bilinmiyor';

  @override
  String get restoreAnIdentity => 'Bir kimlik';

  @override
  String get restoreMessagesSentOrReceived => 'O tarihten sonra gönderilen ya da alınan mesajlar bu dosyada yok.';

  @override
  String restoreGb(Object bytes) {
    return '$bytes GB';
  }

  @override
  String restoreMb(Object bytes) {
    return '$bytes MB';
  }

  @override
  String get roomCreateCouldNotCreateThe => 'Oda oluşturulamadı';

  @override
  String get roomCreateBurnerRoom => 'Geçici oda';

  @override
  String get roomCreateARoomThatEnds => 'Sona eren bir oda. Herkes ona özel üretilmiş bir anahtarla katılır ve oda bitince hiçbir telefonda hiçbir şey kalmaz.';

  @override
  String get roomCreateARoomThatEndsDesk => 'Sona eren bir oda. Herkes ona özel üretilmiş bir anahtarla katılır ve oda bitince hiçbir cihazda hiçbir şey kalmaz.';

  @override
  String get roomCreateRoomName => 'Oda adı';

  @override
  String get roomCreateEndsAfter => 'Bitiş süresi';

  @override
  String get roomCreateMemberCap => 'Üye sınırı';

  @override
  String roomCreateNoOnePastThe(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'İlk $countString kişiden sonra kimse giremez',
      one: 'İlk $countString kişiden sonra kimse giremez',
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
      other: 'Kapalı. Bağlantıya sahip herkes, en fazla $countString kişi',
    );
    return '$_temp0';
  }

  @override
  String roomCreateThisRoomAndEverything(Object expiryWords) {
    return 'Bu oda ve içindeki her şey $expiryWords sonra kaybolur';
  }

  @override
  String get roomCreateCreating => 'Oluşturuluyor...';

  @override
  String get roomCreateCreateRoom => 'Oda oluştur';

  @override
  String get roomLinkSendTheRoomTo => 'Oda kime gönderilsin';

  @override
  String get roomLinkTheyWillKnowThis => 'Bu odanın senden geldiğini bilecek. İçeride o da herkes gibi bir anahtardır.';

  @override
  String get roomLinkNoContactsYet => 'Henüz kişi yok';

  @override
  String roomLinkEndsIn(Object time) {
    return '$time sonra biter';
  }

  @override
  String get roomLinkAnyoneWithThisCan => 'Buna sahip herkes oda bitene kadar katılabilir. Bu oda için üretilmiş bir anahtarla girerler ve gelmeden önce gönderilen hiçbir şeyi görmezler.';

  @override
  String get roomLinkRoomLinkCopied => 'Oda bağlantısı kopyalandı';

  @override
  String get roomLinkSendToAContact => 'Bir kişiye gönder';

  @override
  String get roomLinkCopyRoomLink => 'Bağlantıyı kopyala';

  @override
  String get savedVoiceNote => 'Sesli not';

  @override
  String get savedPhoto => 'Fotoğraf';

  @override
  String get savedSaved => 'Kaydedilenler';

  @override
  String get savedNothingSavedYet => 'Henüz kaydedilen yok';

  @override
  String get savedChatGone => 'O sohbet artık bu telefonda değil';

  @override
  String get savedChatGoneDesk => 'O sohbet artık bu bilgisayarda değil';

  @override
  String get savedLongPressAnyMessage => 'Herhangi bir mesaja uzun bas ve burada tutmak için kaydet.';

  @override
  String get savedViewInChat => 'Sohbette gör';

  @override
  String get savedPhoto2 => 'Fotoğraf';

  @override
  String get scanThatSNotA => 'Bu bir Kryfo QR kodu değil · tutmaya devam et';

  @override
  String get scanScanAKryfoQr => 'Kryfo QR kodu tara';

  @override
  String get scanFlash => 'Flaş';

  @override
  String get scanPointAtAKryfo => 'Bir Kryfo QR koduna tut · hiçbir şey telefonundan çıkmaz';

  @override
  String get scanFromGallery => 'Galeriden seç';

  @override
  String get scanChoosePicture => 'Resim seç';

  @override
  String get scanQrFound => 'QR kodu bulundu';

  @override
  String get scanPictureNoCode => 'Bu resimde QR kodu yok. Başka bir resim dene';

  @override
  String get scanPictureNotKryfo => 'Bu bir QR kodu ama Kryfo\'nun değil';

  @override
  String get seenWhatWeCanSee => 'Neleri görebiliyoruz';

  @override
  String get seenEveryMessengerClaimsPrivacy => 'Bu, rota rota, zayıf noktalar dahil liste. Nedenini görmek için bir satıra dokun.';

  @override
  String get seenHonestAboutTheLast => 'Son satırlar için uygulama kilidi, silme PIN’i ve şifreli depolama var ve hiçbir araç seni, açık telefonunu elinde tutan birinden kurtarmaz. Tehdit modelinin tamamı depodaki THREAT_MODEL.md dosyasında, LINDDUN çerçevesine göre yazıldı. Kod açık, yani bunların hepsini kendin kontrol edebilirsin.';

  @override
  String get seenHonestAboutTheLastDesk => 'Son satırlar için uygulama kilidi, silme PIN’i ve şifreli depolama var ve hiçbir araç seni, kilidi açık bilgisayarının başına oturan birinden kurtarmaz. Tehdit modelinin tamamı depodaki THREAT_MODEL.md dosyasında, LINDDUN çerçevesine göre yazıldı. Kod açık, yani bunların hepsini kendin kontrol edebilirsin.';

  @override
  String get seenHidden => 'Gizli';

  @override
  String get seenNever => 'Asla';

  @override
  String get seenOnDevice => 'Cihazda';

  @override
  String get seenYours => 'Senin';

  @override
  String get seenUnaudited => 'Denetimsiz';

  @override
  String get seenWhoYouTalkTo => 'Kiminle konuştuğun';

  @override
  String get seenEachConversationGetsIts => 'Her sohbet, iki anahtardan türetilen kendi adresini alır. Aktarıcı bir çift insan değil, birbiriyle ilgisiz bırakma noktaları görür. Hızlı’da sunucularımız kullandığın bırakma noktalarında IP adresini görür; bir sohbetteki iki kişi de Hızlı kullanıyorsa iki IP adresinin aynı noktayı paylaştığını da görür.';

  @override
  String get seenWhatYouSay => 'Ne söylediğin';

  @override
  String get seenEndToEndEncrypted => 'Signal double ratchet ile uçtan uca şifrelenir, sonra bir “hediye paketi” (gift wrap) içinde yeniden mühürlenir. Okuyamayız.';

  @override
  String get seenYourIpAddress => 'IP adresin';

  @override
  String get seenYourContactGraph => 'Kişi ağın';

  @override
  String get seenKryfoDoesNotScan => 'Kryfo rehberini taramaz. Burada sızacak bir telefon numarası yok. Hızlı’da sunucularımız hangi IP adreslerinin bırakma noktalarını paylaştığından bir kısmını çıkarabilir. Bunun kaydını tutmaz.';

  @override
  String get seenIntroducer => 'Tanıştıran';

  @override
  String get seenWhenAContactIntroduces => 'Bir kişi seni biriyle tanıştırdığında, o kişi artık ikinizin bağlantılı olduğunu öğrenir. Başka kimse öğrenmez. Aktarıcı şifreli metin görür ve hiçbir sunucu bu ağı hiçbir zaman görmez.';

  @override
  String get seenTheScamShield => 'Dolandırıcılık kalkanı';

  @override
  String get seenScamShieldRequestsOnly => 'Uygulamayla gelen kurallarla telefonunda çalışır. Ağ yok, liste indirme yok. Yalnızca yabancılardan gelen mesaj isteklerini okur, bir kişinin ya da grubun sana gönderdiklerini asla okumaz.';

  @override
  String get seenScamShieldRequestsOnlyDesk => 'Uygulamayla gelen kurallarla bilgisayarında çalışır. Ağ yok, liste indirme yok. Yalnızca yabancılardan gelen mesaj isteklerini okur, bir kişinin ya da grubun sana gönderdiklerini asla okumaz.';

  @override
  String get seenBurnerRooms => 'Geçici odalar';

  @override
  String get seenRoomKeys => 'Oda anahtarı';

  @override
  String get seenYouJoinARoom => 'Bir odaya ona özel üretilmiş bir anahtarla katılırsın, böylece içerideki insanlar başka yerde işe yarayacak hiçbir şey öğrenmez. Geç katılanlar geçmişi almaz. Süre dolduğunda anahtarlar, mesajlar ve medya yok edilir.';

  @override
  String get seenLinkPreviews => 'Bağlantı önizlemeleri';

  @override
  String get seenOverTor => 'Tor üzerinden';

  @override
  String get seenAPreviewIsFetched => 'Önizlemeyi gönderen, Tor üzerinden alır ve önizleme şifreli mesajın içinde gider. Alan telefon hiçbir istek yapmaz. Web sitesi yalnızca Tor kullanan birinin bir sayfa istediğini öğrenir, başka hiçbir şey öğrenmez. Hiçbir resim asla yüklenmez ve bir yabancının bağlantısı düz metin olarak kalır.';

  @override
  String get seenAPreviewIsFetchedDesk => 'Önizlemeyi gönderen, Tor üzerinden alır ve önizleme şifreli mesajın içinde gider. Alan cihaz hiçbir istek yapmaz. Web sitesi yalnızca Tor kullanan birinin bir sayfa istediğini öğrenir, başka hiçbir şey öğrenmez. Hiçbir resim asla yüklenmez ve bir yabancının bağlantısı düz metin olarak kalır.';

  @override
  String get seenASeizedUnlockedPhone => 'El konulmuş, kilidi açık telefon';

  @override
  String get seenASeizedUnlockedPhoneDesk => 'El konulmuş, kilidi açık bilgisayar';

  @override
  String get seenIfSomeoneHoldsYour => 'Biri telefonunu açık haldeyken elinde tutarsa mesajlarını okur. Uygulama kilidi, silme PIN’i ve şifreli depolama o noktadan önce işe yarar, sonra değil.';

  @override
  String get seenIfSomeoneHoldsYourDesk => 'Biri kilidi açık bilgisayarının başına oturursa mesajlarını okur. Uygulama kilidi, silme PIN’i ve şifreli depolama o noktadan önce işe yarar, sonra değil.';

  @override
  String get seenTheCryptoItself => 'Kriptografinin kendisi';

  @override
  String get seenTheRatchetAndStorage => 'Ratchet ve depolama katmanları standarttır. Onları birleştiren katman bizim ve bağımsız hiç kimse onu incelemedi. Bu bir alfa sürüm.';

  @override
  String get seenFast => 'Hızlı';

  @override
  String get settingsWipeKryfo => 'Kryfo silinsin mi?';

  @override
  String get settingsIdentityMessagesContactsAnd => 'Bu telefondaki kimlik, mesajlar, kişiler ve ayarlar. Yedeğin yoksa sonsuza dek kaybolur.';

  @override
  String get settingsIdentityMessagesContactsAndDesk => 'Bu bilgisayardaki kimlik, mesajlar, kişiler ve ayarlar. Yedeğin yoksa sonsuza dek kaybolur.';

  @override
  String get commonContinue => 'Devam';

  @override
  String settingsTypeWipeToConfirm(Object word) {
    return 'Onaylamak için “$word” yaz';
  }

  @override
  String get settingsTheLastStepNothing => 'Son adım. Ondan sonra hiçbir şey kalmaz.';

  @override
  String get settingsWipeWord => 'sil';

  @override
  String get settingsWipeKryfo2 => 'Kryfo’yu sil';

  @override
  String get settingsYourProtections => 'Korumaların';

  @override
  String get settingsTorRouting => 'Tor yönlendirme';

  @override
  String get settingsOffFastMode => 'Kapalı · hızlı mod';

  @override
  String get settingsAppLock => 'Uygulama kilidi';

  @override
  String get settingsCoverTraffic => 'Hafif örtü trafiği';

  @override
  String get settingsCoverTrafficLine => 'Kryfo kullanılırken kendi gelen kutunuza küçük dolgu mesajları gönderir.';

  @override
  String get settingsBlockedByAndroid => 'Android engelliyor';

  @override
  String get settingsSpeedPrivacy => 'Hız ve gizlilik';

  @override
  String get settingsFast => 'Hızlı';

  @override
  String get settingsOnion3Hops => 'Onion · 3 atlama';

  @override
  String settingsPreviewHidden(Object deliveryModeName) {
    return '$deliveryModeName · önizleme gizli';
  }

  @override
  String settingsPreviewShown(Object deliveryModeName) {
    return '$deliveryModeName · önizleme açık';
  }

  @override
  String get settingsRunInBackground => 'Arka planda çalış';

  @override
  String get settingsSoMessagesArrive => 'Mesajlar gelsin diye';

  @override
  String get settingsTransport => 'Aktarım';

  @override
  String get settingsWhatTheNetworkIs => 'Ağın ne yaptığı';

  @override
  String get settingsBlocked => 'Engellenenler';

  @override
  String get settingsAcceptIntroductions => 'Tanıştırmaları kabul et';

  @override
  String get settingsFriendsCanIntroduceYou => 'Arkadaşların seni kendi arkadaşlarıyla tanıştırabilir';

  @override
  String get settingsScamShield => 'Dolandırıcılık kalkanı';

  @override
  String get settingsScamShieldHint => 'Yalnızca telefonunda kontrol edilir, hiçbir şey dışarı çıkmaz';

  @override
  String get settingsScamShieldHintDesk => 'Yalnızca bilgisayarında kontrol edilir, hiçbir şey dışarı çıkmaz';

  @override
  String get typingNow => 'Yazıyor';

  @override
  String get recordingVoiceNow => 'Sesli mesaj kaydediyor';

  @override
  String get recordingVoiceShort => 'Kaydediyor';

  @override
  String get settingsTypingIndicator => 'Yazıyor göstergesi';

  @override
  String get settingsTypingIndicatorHint => 'Karşı taraf yazarken ya da sesli mesaj kaydederken ikiniz de görürsünüz. Doğrudan Tor üzerinden ona gider, asla bir aktarıcıdan geçmez.';

  @override
  String get settingsTypingOnionOnly => 'Özel’de kullanılabilir';

  @override
  String get settingsTypingBridgesOff => 'Köprüler kullanılırken kapalı: bağlantını izleyen biri yazıyor sinyallerini eşleştirebilir. Köprüler kapanınca kendiliğinden geri gelir.';

  @override
  String get contactTypingPhoneOnly => 'Yazıyor bilgisi yalnızca telefonunda görünür.';

  @override
  String get settingsLightTheme => 'Açık tema';

  @override
  String get settingsSameProtectionBrighter => 'Aynı koruma, daha aydınlık';

  @override
  String get settingsAppearance => 'Görünüm';

  @override
  String get settingsAccentColour => 'Vurgu rengi';

  @override
  String get settingsColoursAndWallpaper => 'Renkler ve duvar kağıdı';

  @override
  String get settingsAppLock2 => 'Uygulama kilidi';

  @override
  String get settingsYourPinAndA => 'PIN kodun ve gelişmiş koruma';

  @override
  String get settingsPinWipePin => 'PIN · silme PIN’i';

  @override
  String get settingsBackUpIdentity => 'Kimliği yedekle';

  @override
  String get settingsEncryptedFile => 'Şifreli dosya';

  @override
  String get settingsRestoreFromBackup => 'Yedekten geri yükle';

  @override
  String get settingsReplaceCurrent => 'Mevcudun yerine geçer';

  @override
  String get settingsWhyKryfo => 'Neden Kryfo';

  @override
  String get settingsHowItProtectsYou => 'Seni nasıl korur';

  @override
  String get settingsResetMyInviteLink => 'Davet bağlantımı sıfırla';

  @override
  String get settingsOldLinksAndCodes => 'Eski bağlantılar ve kodlar herkes için çalışmaz olur';

  @override
  String get settingsResetInviteLink => 'Davet sıfırlansın mı?';

  @override
  String get settingsAnyoneWithAnOld => 'Eski bir kod ya da bağlantıya sahip olan herkes, hiçbir rotadan sana ulaşamaz olur. Ona sahip olup hiç kullanmamış olanların senden yenisini alması gerekecek. Kişiler, sohbetler ve geçmiş kalır.';

  @override
  String get settingsReset => 'Sıfırla';

  @override
  String get settingsInviteResetShareThe => 'Davet sıfırlandı · yeni kodu paylaş';

  @override
  String get settingsWhatWeCanSee => 'Neleri görebiliyoruz';

  @override
  String get settingsTheHonestList => 'Dürüst liste';

  @override
  String get settingsVersion => 'Sürüm';

  @override
  String get settingsReportAnIssue => 'Sorun bildir';

  @override
  String get settingsReportInKryfo => 'Kryfo\'da yaz';

  @override
  String get settingsReportInKryfoSub => 'Marios ile sohbet. Anonim yazabilirsin.';

  @override
  String get settingsReportByEmail => 'E-posta gönder';

  @override
  String get settingsReportByEmailSub => 'gnosiworks@proton.me, e-posta uygulamandan';

  @override
  String get settingsBugOrSecurityFlaw => 'Hata ya da güvenlik açığı';

  @override
  String get settingsOpenSource => 'Açık kaynak';

  @override
  String get settingsLinkCopied => 'Bağlantı kopyalandı';

  @override
  String get settingsTheOfflineMapIn => 'Araçlar sekmesindeki çevrimdışı harita Natural Earth (kamu malı) verisinden çizilir. Yer adları GeoNames (geonames.org) kaynağından, CC BY 4.0 lisansıyla alınmıştır.';

  @override
  String get settingsNotIndependentlyAuditedPre => 'Bağımsız bir denetimden geçmedi. Alfa: test için iyi, ama henüz yüksek riskli kullanım için değil.';

  @override
  String get settingsFollowTitle => 'GnosiWorks\'ü takip et (geliştirici)';

  @override
  String get settingsFollowBrowserNote => 'Tarayıcında, Kryfo dışında açılır.';

  @override
  String get settingsFollowOpen => 'Aç';

  @override
  String settingsFollowOn(Object name) {
    return '$name üzerinde takip et, Kryfo dışında';
  }

  @override
  String get settingsDangerZone => 'Tehlikeli bölge';

  @override
  String get settingsWipeKryfoFromThis => 'Kryfo’yu bu telefondan sil';

  @override
  String get settingsWipeKryfoFromThisDesk => 'Kryfo’yu bu bilgisayardan sil';

  @override
  String get toolsMoreTools => 'Diğer araçlar';

  @override
  String get toolsMakeAPrivateQr => 'Gizli bir QR kodu oluştur';

  @override
  String get toolsLinksWiFiContacts => 'Bağlantılar, Wi-Fi, kişiler ve dahası. Çevrimdışı yapılır';

  @override
  String get toolsLockAFile => 'Dosya kilitle';

  @override
  String get toolsWithAPasswordOpens => 'Şifreyle. age olan her yerde açılır';

  @override
  String get toolsOpenALockedFile => 'Kilitli dosya aç';

  @override
  String get toolsAnyAgeFileSomeone => 'Birinin sana gönderdiği herhangi bir .age dosyası';

  @override
  String get toolsWorksOfflineNoContacts => 'Çevrimdışı çalışır · kişi gerekmez';

  @override
  String get toolsUsefulFrom => 'İşe yarar,';

  @override
  String get toolsTheFirstMinute => 'ilk dakikadan.';

  @override
  String get toolsEverythingHereHappensOn => 'Buradaki her şey bu telefonda olur. Hiçbir şey yüklenmez ve başka kimsenin Kryfo kullanması gerekmez.';

  @override
  String get toolsEverythingHereHappensOnDesk => 'Buradaki her şey bu bilgisayarda olur. Hiçbir şey yüklenmez ve başka kimsenin Kryfo kullanması gerekmez.';

  @override
  String get toolsPhotoCleaner => 'Fotoğraf temizleyici';

  @override
  String get toolsRemovesHiddenInfo => 'Yer, zaman ve telefon modeli gibi gizli bilgileri (meta veri) siler';

  @override
  String get toolsPickAPhotoAnd => 'Bir fotoğraf ya da video seç, neleri ele verdiğini gör, sonra hepsini tek dokunuşla kaldır. Galerinden Kryfo’ya paylaşarak da açabilirsin.';

  @override
  String get toolsPickAPhotoAndDesk => 'Bir fotoğraf ya da video seç, neleri ele verdiğini gör, sonra hepsini tek tıkla kaldır. Buraya bırakabilir ya da yapıştırabilirsin de.';

  @override
  String get toolsPickAPhoto => 'Fotoğraf seç';

  @override
  String get toolsVideo => 'Video';

  @override
  String get transportTransport => 'Aktarım';

  @override
  String get transportNothingHereLeavesThe => 'Buradaki hiçbir şey telefondan çıkmaz. Motorun ne yapacağına karar verirken kullandığı durumun aynısı.';

  @override
  String get transportNothingHereLeavesTheDesk => 'Buradaki hiçbir şey bilgisayardan çıkmaz. Motorun ne yapacağına karar verirken kullandığı durumun aynısı.';

  @override
  String get transportStayingAlive => 'Canlı kalma';

  @override
  String get transportCanSend => 'Gönderebilir';

  @override
  String get commonYes => 'Evet';

  @override
  String get transportNotYet => 'Henüz değil';

  @override
  String get transportOnline => 'Çevrimiçi';

  @override
  String get transportOffline => 'Çevrimdışı';

  @override
  String get transportQueuedToSend => 'Gönderim sırasında';

  @override
  String get transportOnionPublished => 'Onion yayımlandı';

  @override
  String transportYes(Object uploads) {
    return 'Evet ($uploads)';
  }

  @override
  String transportTryingS(Object pubFor) {
    return 'Deneniyor $pubFor sn';
  }

  @override
  String transportBenchedS(Object r) {
    return 'Beklemede $r sn';
  }

  @override
  String transportFails(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString hata',
      one: '$countString hata',
    );
    return '$_temp0';
  }

  @override
  String get transportOk => 'Tamam';

  @override
  String get transportRelaySubscriptions => 'Aktarıcı abonelikleri';

  @override
  String get transportLastSent => 'Son gönderim';

  @override
  String get transportNever => 'Hiç';

  @override
  String transportSAgo(Object sx) {
    return '$sx sn önce';
  }

  @override
  String get transportLastReceived => 'Son alım';

  @override
  String transportSAgo2(Object rx) {
    return '$rx sn önce';
  }

  @override
  String get transportWithNoContactsThe => 'Hiç kişi yokken uygulama hiçbir aktarıcı adresine abone olmaz, bu yüzden sana hiçbir mesaj ulaşamaz. Düzeltmek için birinin kodunu tara.';

  @override
  String get transportWithNoContactsTheDesk => 'Hiç kişi yokken uygulama hiçbir aktarıcı adresine abone olmaz, bu yüzden sana hiçbir mesaj ulaşamaz. Düzeltmek için birini ekle.';

  @override
  String get transportSendAnythingWaitingNow => 'Bekleyen her şeyi şimdi gönder';

  @override
  String get transportSending => 'Gönderiliyor…';

  @override
  String get transportNothingLeftWaiting => 'Bekleyen bir şey kalmadı';

  @override
  String transportStillWaiting(Object count) {
    return 'Hâlâ bekleyen: $count';
  }

  @override
  String get transportOff => 'Kapalı';

  @override
  String get transportStarting => 'Başlıyor';

  @override
  String get transportBootstrapped => 'Önyüklendi';

  @override
  String get transportPublishingAddress => 'Adres yayımlanıyor';

  @override
  String get transportReachable => 'Ulaşılabilir';

  @override
  String get transportOurRelayOnion => 'Aktarıcımız (onion)';

  @override
  String get transportNever2 => 'hiç';

  @override
  String get transportJustNow => 'Az önce';

  @override
  String transportMAgo(Object inMinutes) {
    return '$inMinutes dk önce';
  }

  @override
  String transportHAgo(Object inHours) {
    return '$inHours sa önce';
  }

  @override
  String transportDAgo(Object inDays) {
    return '$inDays g önce';
  }

  @override
  String transportM(Object inMinutes) {
    return '$inMinutes dk';
  }

  @override
  String transportHM(Object inHours, Object d) {
    return '$inHours sa $d dk';
  }

  @override
  String transportD(Object inDays) {
    return '$inDays g';
  }

  @override
  String transportMb(Object b) {
    return '$b MB';
  }

  @override
  String get transportYesCheckedJustNow => 'Evet · az önce kontrol edildi';

  @override
  String transportNoLast(Object ago) {
    return 'Hayır · son $ago';
  }

  @override
  String get transportLastMessageIn => 'Son gelen mesaj';

  @override
  String get transportBatteryExemption => 'Pil muafiyeti';

  @override
  String get transportUnknown => 'Bilinmiyor';

  @override
  String get transportExempt => 'Muaf';

  @override
  String get transportNotExemptTapTo => 'Muaf değil · düzeltmek için dokun';

  @override
  String get transportProcessUp => 'Süreç ayakta';

  @override
  String get transportLastStop => 'Son duruş';

  @override
  String get transportStopKilled => 'Sistem zorla kapattı';

  @override
  String get transportStopLowMemory => 'Bellek az';

  @override
  String get transportStopCrashed => 'Çöktü';

  @override
  String get transportStopNotResponding => 'Yanıt vermedi';

  @override
  String get transportStopByYou => 'Sen durdurdun';

  @override
  String get transportStopByPhone => 'Telefon durdurdu';

  @override
  String get transportStopBySecurityApp => 'Güvenlik uygulaması durdurdu';

  @override
  String get transportStopUpdated => 'Güncellendi';

  @override
  String get transportStopBySystem => 'Sistem durdurdu';

  @override
  String get transportStopTooMuch => 'Çok fazla kaynak kullandı';

  @override
  String get transportStopPermission => 'İzin değişti';

  @override
  String get transportStopClosedItself => 'Kendiliğinden kapandı';

  @override
  String get transportStopOther => 'Durduruldu';

  @override
  String transportEngine(Object mb, Object mb2) {
    return '$mb · motor $mb2';
  }

  @override
  String get transportLastRelayArrival => 'Aktarıcıdan son gelen';

  @override
  String get transportLastCheckIn => 'Son kontrol';

  @override
  String get transportNoneYet => 'Henüz yok';

  @override
  String get transportLastTorReconnect => 'Son Tor yeniden bağlanması';

  @override
  String get transportCatchUpByRelay => 'Aktarıcı bazında telafi';

  @override
  String get transportControlPort => 'Kontrol portu';

  @override
  String get transportReconnects => 'Yeniden bağlanmalar';

  @override
  String get transportWhyNetwork => 'Ağ değişti';

  @override
  String get transportWhyHand => 'Elle';

  @override
  String get transportWhyRelays => 'Hiçbir aktarıcı yanıt vermedi';

  @override
  String get transportWhyStall => 'Başlatma takıldı';

  @override
  String get transportWhyTorOff => 'Tor kapalıydı';

  @override
  String get transportWhyDialer => '3 dakikadır aktarıcı yok';

  @override
  String get transportWhyOnion => 'Yeniden Onion';

  @override
  String get transportWhyBridges => 'Köprü değişti';

  @override
  String get transportWhyAuto => 'Otomatik';

  @override
  String get transportWhyOffline => 'Ağ yok';

  @override
  String get transportWhyCircuits => 'Yeni devreler';

  @override
  String get transportWhyOther => 'Diğer';

  @override
  String transportDialsTimeouts(int dials, int timeouts) {
    final intl.NumberFormat dialsNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String dialsString = dialsNumberFormat.format(dials);
    final intl.NumberFormat timeoutsNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String timeoutsString = timeoutsNumberFormat.format(timeouts);

    String _temp0 = intl.Intl.pluralLogic(
      dials,
      locale: localeName,
      other: '$dialsString deneme',
      one: '$dialsString deneme',
    );
    String _temp1 = intl.Intl.pluralLogic(
      timeouts,
      locale: localeName,
      other: '$timeoutsString zaman aşımı',
      one: '$timeoutsString zaman aşımı',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get transportJobRuns => 'Görev turları';

  @override
  String transportLast(Object jobRuns, Object ago) {
    return '$jobRuns · son $ago';
  }

  @override
  String get transportQuietStretches => 'Sessiz aralıklar';

  @override
  String get transportNone => 'Yok';

  @override
  String get transportClearThisRecord => 'Bu kaydı temizle';

  @override
  String get transportNothingYetThisProcess => 'Bu süreçte henüz bir şey yok';

  @override
  String transportM2(Object mins) {
    return '$mins dk';
  }

  @override
  String transportHM2(Object mins, Object mins2) {
    return '$mins sa $mins2 dk';
  }

  @override
  String transportTo(Object t, Object t2) {
    return '$t - $t2';
  }

  @override
  String vouchersVouchedBy(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Referans veren $countString kişi',
      one: 'Referans veren',
    );
    return '$_temp0';
  }

  @override
  String get wallpaperAtmosphere => 'Atmosfer';

  @override
  String get wallpaperJustForYouThey => 'Yalnızca senin için. O kendi seçtiğini görür.';

  @override
  String get wallpaperYourPhoto => 'Fotoğrafın';

  @override
  String get wallpaperDefault => 'Varsayılan';

  @override
  String get wallpaperDim => 'Duvar kağıdını karart';

  @override
  String get wallpaperNotSet => 'Duvar kağıdı ayarlanmadı. Yeniden dene.';

  @override
  String get wallpaperFromYourPhotos => 'Fotoğraflarından';

  @override
  String get wallpaperKeepIt => 'Böyle kalsın';

  @override
  String get whyKryfoWhyKryfo => 'Neden Kryfo';

  @override
  String get whyKryfoKryfoKreeFoGreek => 'Kryfo · KRİ-fo · Yunanca “gizli”.\nKonuşmak için sessiz bir yer; kimse izlemesin diye yapıldı.';

  @override
  String get whyKryfoRoutedThroughTor => 'Tor üzerinden yönlendirilir';

  @override
  String get whyKryfoByDefaultEveryMessage => 'Varsayılan olarak her mesaj Tor üzerinden, yani bir aktarıcı zinciri boyunca gider. Kimse, ne biz ne de ağın, kiminle konuştuğunu ya da nerede olduğunu göremez.';

  @override
  String get whyKryfoEndToEndEncrypted => 'Uçtan uca şifreli';

  @override
  String get whyKryfoMessagesAreSealedWith => 'Mesajlar yalnızca senin ve konuştuğun kişinin elindeki anahtarlarla mühürlenir. Onları okuyamayız.';

  @override
  String get whyKryfoNoServersHoldingYour => 'Hayatını tutan sunucular yok';

  @override
  String get whyKryfoNoAccountNoPhone => 'Hesap yok, telefon numarası yok, sohbetlerini saklayan merkezi bir sunucu yok. Sohbetlerin bu telefonda, depolamada şifreli olarak durur.';

  @override
  String get whyKryfoNoAccountNoPhoneDesk => 'Hesap yok, telefon numarası yok, sohbetlerini saklayan merkezi bir sunucu yok. Sohbetlerin bu bilgisayarda, depolamada şifreli olarak durur.';

  @override
  String get whyKryfoNothingLeaks => 'Hiçbir şey sızmaz';

  @override
  String get whyKryfoNoReceiptsTyping => 'Okundu bilgisi yok, kişi listesi yüklenmez. Yazdığını yalnızca yazdığın kişi görür, doğrudan Tor üzerinden, asla bir sunucudan geçmeden. Çoğu uygulama meta veri sızdırır. Kryfo sızdırmayacak şekilde yapıldı.';

  @override
  String get whyKryfoVerifyItIsReally => 'Gerçekten o olduğunu doğrula';

  @override
  String get whyKryfoCompareASafetyNumber => 'Güvenlik numarasını yüz yüze ya da güvendiğin bir kanaldan karşılaştır, böylece kimsenin kişini taklit etmediğini bilirsin.';

  @override
  String get whyKryfoTheHonestPart => 'Dürüst kısım';

  @override
  String get whyKryfoKryfoIsPreAlpha => 'Kryfo alfa aşamasında ve denetlenmedi. Kriptografi gerçek ama henüz dışarıdan hiçbir uzman kontrol etmedi; bu yüzden güvenliğin ona bağlıysa henüz ona güvenme.';

  @override
  String get cleanerLocation => 'Konum';

  @override
  String get cleanerAlreadyBlankedByAndroid => 'Android tarafından zaten silinmiş';

  @override
  String get cleanerPhoneModel => 'Telefon modeli';

  @override
  String get cleanerTimeTaken => 'Çekim zamanı';

  @override
  String get cleanerSerialNumber => 'Seri numarası';

  @override
  String get cleanerOwnerName => 'Sahibinin adı';

  @override
  String get cleanerHiddenThumbnail => 'Gizli küçük resim';

  @override
  String get cleanerContentCredentials => 'İçerik kimlik bilgileri';

  @override
  String get cleanerHdrLayer => 'HDR katmanı';

  @override
  String get cleanerDataAfterThePicture => 'Resimden sonraki veri';

  @override
  String cleaner1OtherField(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString diğer alan',
      one: '$countString diğer alan',
    );
    return '$_temp0';
  }

  @override
  String get lockWordsFourRandomWordsBeat => 'Dört rastgele kelime, tek bir zekice kelimeden iyidir.';

  @override
  String lockWordsTooShortAtLeast(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Çok kısa. En az $countString karakter.',
      one: 'Çok kısa. En az $countString karakter.',
    );
    return '$_temp0';
  }

  @override
  String get lockWordsWeakWhoeverGetsThe => 'Zayıf. Dosyayı ele geçiren istediği hızda tahmin edebilir.';

  @override
  String get lockWordsFairLongerIsStronger => 'İdare eder. Daha uzun, daha güçlü.';

  @override
  String get lockWordsStrongFourRandomWords => 'Güçlü. Dört rastgele kelime, tek bir zekice kelimeden iyidir.';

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
      other: '$countString metre',
      one: '$countString metre',
    );
    return '$_temp0';
  }

  @override
  String get photoStoryFarFromAnyTown => 'Hiçbir kasabaya yakın değil';

  @override
  String photoStoryNear(Object where) {
    return '$where yakınında';
  }

  @override
  String photoStoryAboutKmFrom(Object near, Object where) {
    return '$where ile arası yaklaşık $near km';
  }

  @override
  String photoStoryS(Object s) {
    return '$s sn';
  }

  @override
  String photoStory1S(Object s) {
    return '1/$s sn';
  }

  @override
  String get photoStoryNotAKindKryfo => 'Kryfo’nun okuyabildiği bir tür değil.';

  @override
  String get photoStorySoItWillNot => 'O yüzden tahmin yürütmeyecek.';

  @override
  String get photoStoryThisFileIsDamaged => 'Bu dosya hasarlı ya da yarım kalmış.';

  @override
  String get photoStoryKryfoCouldNotRead => 'Kryfo dosyayı sonuna kadar okuyamadı.';

  @override
  String get photoStoryWhereItWasRecorded => 'Nerede kaydedildiği';

  @override
  String get photoStoryWhereItWasTaken => 'Nerede çekildiği';

  @override
  String photoStoryLocation(Object coordsLine) {
    return 'Konum: $coordsLine';
  }

  @override
  String photoStoryHeightAboveTheSea(Object fix) {
    return 'Deniz seviyesinden yükseklik: $fix m';
  }

  @override
  String get photoStoryLocationHiddenByAndroid => 'Konum Android tarafından gizlendi';

  @override
  String get photoStoryAndroidBlanksItWhen => 'Fotoğraf bu yolla seçildiğinde Android konumu siler. Galerinden Kryfo’ya paylaşmak çoğu zaman konumu korur. Galerindeki fotoğrafta hâlâ olabilir.';

  @override
  String get photoStoryLocationBlankedByAndroid => 'Konum: Kryfo görmeden önce Android tarafından silindi';

  @override
  String photoStoryF(Object r) {
    return 'f/$r';
  }

  @override
  String get photoStoryWhatTookIt => 'Neyle çekildi';

  @override
  String photoStoryPhoneOrCamera(Object phone) {
    return 'Telefon ya da kamera: $phone';
  }

  @override
  String get photoStoryWhenItWasRecorded => 'Ne zaman kaydedildiği';

  @override
  String get photoStoryToTheSecondWith => 'Saniyesine kadar, saat dilimiyle';

  @override
  String get photoStoryToTheSecond => 'Saniyesine kadar';

  @override
  String photoStoryTime(Object dateFormat) {
    return 'Zaman: $dateFormat';
  }

  @override
  String get photoStoryLens => 'Objektif';

  @override
  String photoStoryLens2(Object lens) {
    return 'Objektif: $lens';
  }

  @override
  String get photoStorySoftware => 'Yazılım';

  @override
  String photoStorySoftware2(Object software) {
    return 'Yazılım: $software';
  }

  @override
  String get photoStorySerialNumber => 'Seri numarası';

  @override
  String photoStorySerialNumber2(Object serial) {
    return 'Seri numarası: $serial';
  }

  @override
  String get photoStoryOwnerName => 'Sahibinin adı';

  @override
  String photoStoryOwner(Object r) {
    return 'Sahibi: $r';
  }

  @override
  String get photoStoryHiddenThumbnail => 'Gizli küçük resim';

  @override
  String get photoStoryASmallCopyOf => 'Dosyanın içinde resmin küçük bir kopyası. Kırpmanın kestiği yeri gösterebilir';

  @override
  String get photoStoryMakerNotes => 'Üretici notları';

  @override
  String get photoStoryMakerNotesABlock => 'Üretici notları: yalnızca üreticinin okuyabildiği bir blok';

  @override
  String get photoStoryEditingHistory => 'Düzenleme geçmişi';

  @override
  String get photoStoryXmpEditingHistoryAnd => 'XMP: düzenleme geçmişi ve etiketler';

  @override
  String get photoStoryCaptions => 'Açıklamalar';

  @override
  String get photoStoryIptcCaptionsAndCredits => 'IPTC: açıklamalar ve künye';

  @override
  String get photoStoryComment => 'Yorum';

  @override
  String get photoStoryAWrittenComment => 'Yazılı bir yorum';

  @override
  String get photoStoryContentCredentials => 'İçerik kimlik bilgileri';

  @override
  String get photoStorySecondPicture => 'İkinci resim';

  @override
  String get photoStoryASecondPictureInside => 'Dosyanın içinde ikinci bir resim';

  @override
  String get photoStoryMotionVideo => 'Hareketli video';

  @override
  String get photoStoryAShortVideoInside => 'Dosyanın içinde kısa bir video';

  @override
  String get photoStorySaveTime => 'Kayıt zamanı';

  @override
  String get photoStoryTheTimeItWas => 'Son kaydedildiği zaman';

  @override
  String get photoStoryTimeStamps => 'Zaman damgaları';

  @override
  String get photoStoryCreationTimeStamps => 'Oluşturma zaman damgaları';

  @override
  String get photoStoryDataAfterThePicture => 'Resimden sonraki veri';

  @override
  String photoStoryDataAfterTheEnd(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Resmin bitişinden sonraki veri: $countString bayt',
      one: 'Resmin bitişinden sonraki veri: $countString bayt',
    );
    return '$_temp0';
  }

  @override
  String photoStoryTextField(Object k) {
    return 'Metin alanı: $k';
  }

  @override
  String photoStoryVideoTag(Object k) {
    return 'Video etiketi: $k';
  }

  @override
  String photoStoryAlso(Object k) {
    return 'Ayrıca: $k';
  }

  @override
  String photoStoryCameraSettingsFlashFocus(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString kamera ayarı (flaş, odak, pozlama)',
      one: '$countString kamera ayarı (flaş, odak, pozlama)',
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
      other: '$countString alan daha',
      one: '$countString alan daha',
    );
    return '$_temp0';
  }

  @override
  String get photoStoryCameraSettings => 'Kamera ayarları';

  @override
  String photoStoryAccurateToAbout(Object metres) {
    return 'Yaklaşık $metres hassasiyetle.';
  }

  @override
  String get photoStoryEnoughToFindThe => 'Kapıyı bulmaya yeter.';

  @override
  String get photoStoryEnoughToFindTheStreet => 'Sokağı bulmaya yeter.';

  @override
  String get photoStoryEnoughToFindTheArea => 'Bölgeyi bulmaya yeter.';

  @override
  String get photoStoryItKnowsWhereYou => 'Nerede olduğunu biliyor.';

  @override
  String get photoStoryDownToTheBuilding => 'Binasına kadar.';

  @override
  String get photoStoryAndroidHidTheLocation => 'Android konumu gizledi.';

  @override
  String get photoStoryTheOriginalMayStill => 'Orijinalinde hâlâ olabilir.';

  @override
  String get photoStoryNoLocationInThis => 'Bunda konum yok.';

  @override
  String get photoStoryItStillSaysPlenty => 'Yine de çok şey söylüyor.';

  @override
  String get photoStoryThisOneKnowsNothing => 'Bu hiçbir şey bilmiyor.';

  @override
  String get photoStoryNothingToRemove => 'Kaldırılacak bir şey yok.';

  @override
  String get qrPayloadOpensALink => 'BİR BAĞLANTI AÇAR';

  @override
  String qrPayloadOpens(Object host) {
    return 'AÇAR: $host';
  }

  @override
  String get qrPayloadShowsANote => 'BİR NOT GÖSTERİR';

  @override
  String get qrPayloadScanToJoin => 'KATILMAK İÇİN TARA';

  @override
  String qrPayloadScanToJoin2(Object oneLine) {
    return 'KATILMAK İÇİN TARA · $oneLine';
  }

  @override
  String get qrPayloadANetworkNameIs => 'Ağ adı en fazla 32 karakter olabilir.';

  @override
  String get qrPayloadAWiFiPassword => 'Wi-Fi şifresi en az 8 karakterdir.';

  @override
  String get qrPayloadSavesAContact => 'BİR KİŞİ KAYDEDER';

  @override
  String get qrPayloadWritesAnEmail => 'E-POSTA YAZAR';

  @override
  String get qrPayloadThatDoesNotLook => 'Bu bir e-posta adresine benzemiyor.';

  @override
  String get qrPayloadCallsANumber => 'BİR NUMARAYI ARAR';

  @override
  String get qrPayloadWritesAText => 'MESAJ YAZAR';

  @override
  String get qrPayloadOpensAMap => 'HARİTA AÇAR';

  @override
  String get qrPayloadLatitudeRunsFrom90 => 'Enlem -90 ile 90, boylam -180 ile 180 arasındadır.';

  @override
  String get qrPayloadPayThisAddress => 'BU ADRESE ÖDE';

  @override
  String get qrPayloadABitcoinAddressIs => 'Bitcoin adresi yalnızca harf ve rakamdan oluşur.';

  @override
  String get qrPayloadTheAmountIsIn => 'Tutar BTC cinsindendir, en fazla 8 ondalık basamakla.';

  @override
  String vouchTextAnd(Object names, Object names2) {
    return '$names ve $names2';
  }

  @override
  String vouchTextAndOtherYouKnow(Object names, Object names2, int rest) {
    final intl.NumberFormat restNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String restString = restNumberFormat.format(rest);

    String _temp0 = intl.Intl.pluralLogic(
      rest,
      locale: localeName,
      other: '$restString kişi daha',
      one: '$restString kişi daha',
    );
    return '$names, $names2 ve tanıdığın $_temp0';
  }

  @override
  String vouchTextVouchedBy(Object vouchNames) {
    return 'Referans veren: $vouchNames';
  }

  @override
  String vouchTextIntroducedBy(Object vouchNames) {
    return 'Tanıştıran: $vouchNames';
  }

  @override
  String vouchTextThisSharesSAddress(Object a, Object b) {
    return 'Bu, $a adlı kişinin adresini $b ile paylaşır';
  }

  @override
  String get bootFailedKryfoCouldNotStart => 'Kryfo başlatılamadı';

  @override
  String get bootFailedThisIsAFault => 'Bu, ağdaki değil bu cihazdaki bir arıza. Tor’un bununla ilgisi yok.';

  @override
  String get bootFailedKeysDidNotAnswer => 'Telefonunun anahtar deposu yanıt vermiyor. Kryfo’yu kapatıp yeniden açmak genellikle sorunu çözer.';

  @override
  String get bootFailedKeysDidNotAnswerDesk => 'Bu bilgisayarın anahtar deposu yanıt vermiyor. Kryfo’yu kapatıp yeniden açmak genellikle sorunu çözer.';

  @override
  String get bootFailedCloseAndReopen => 'Kryfo’yu kapat ve yeniden aç';

  @override
  String get bootFailedStillStuck => 'Yeniden denemek işe yaramazsa';

  @override
  String get bootFailedRestoreBackup => 'Yedekten geri yükle';

  @override
  String get bootFailedStartFresh => 'Sıfırdan başla';

  @override
  String get bootFailedStartFreshTitle => 'Sıfırdan başlansın mı?';

  @override
  String get bootFailedStartFreshLine => 'Bu, Kryfo’nun bu telefonda tuttuğu her şeyi siler: sohbetler, kişiler, medya, gizli sohbetler ve üç kelimen. Başka bir yere kaydedilmiş yedek dosyasına dokunulmaz.';

  @override
  String get bootFailedStartFreshLineDesk => 'Bu, Kryfo’nun bu bilgisayarda tuttuğu her şeyi siler: sohbetler, kişiler, medya, gizli sohbetler ve üç kelimen. Başka bir yere kaydedilmiş yedek dosyasına dokunulmaz.';

  @override
  String get bootFailedStartFreshNext => 'Devam et';

  @override
  String get bootFailedStartFreshSure => 'Bu telefondaki her şey silinsin mi?';

  @override
  String get bootFailedStartFreshSureDesk => 'Bu bilgisayardaki her şey silinsin mi?';

  @override
  String get bootFailedStartFreshSureLine => 'Bu geri alınamaz. Kryfo kapanır ve yeni kurulmuş gibi yeniden açılır.';

  @override
  String get bootFailedStartFreshYes => 'Sil ve sıfırdan başla';

  @override
  String get kryfoLinkTextThatLinkIsNot => 'Bu bağlantı Kryfo’nun okuyabileceği bir bağlantı değil';

  @override
  String kryfoLinkTextAdd(Object who) {
    return '$who eklensin mi?';
  }

  @override
  String kryfoLinkTextThisIsAnInvite(Object who) {
    return 'Bu, $who ile konuşmak için bir davet. Yalnızca bağlantının nereden geldiğini biliyorsan ekle.';
  }

  @override
  String get kryfoLinkTextAddThem => 'Ekle';

  @override
  String get kryfoLinkTextNotNow => 'Şimdi değil';

  @override
  String kryfoLinkTextYouAlreadyHave(Object who) {
    return '$who zaten sohbetlerinde var';
  }

  @override
  String kryfoLinkTextSomeoneElse(Object who) {
    return 'Sohbetlerindeki birine $who diyorsun. Bu bağlantı başka birinden. Yalnızca nereden geldiğini biliyorsan ekle.';
  }

  @override
  String kryfoLinkTextJoin(Object roomName) {
    return 'Katıl: $roomName';
  }

  @override
  String get kryfoLinkTextKryfoLink => 'Kryfo bağlantısı';

  @override
  String kryfoLinkTextAdd2(Object who) {
    return 'Ekle: $who';
  }

  @override
  String get kryfoLinkTextBurnerRoom => 'Geçici oda';

  @override
  String get kryfoLinkTextThisRoomHasClosed => 'Bu oda kapandı';

  @override
  String kryfoLinkTextClosesIn(Object time) {
    return '$time sonra kapanır';
  }

  @override
  String kryfoLinkTextClosesInUpTo(int cap, Object time) {
    final intl.NumberFormat capNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String capString = capNumberFormat.format(cap);

    String _temp0 = intl.Intl.pluralLogic(
      cap,
      locale: localeName,
      other: '$time sonra kapanır · en fazla $capString kişi',
      one: '$time sonra kapanır · en fazla $capString kişi',
    );
    return '$_temp0';
  }

  @override
  String get kryfoLinkTextJoin2 => 'Katıl';

  @override
  String get kryfoLinkTextYouJoinUnderA => 'Bu oda için üretilmiş bir anahtarla katılırsın. İçerideki hiç kimse üç kelimeni görmez.';

  @override
  String get linkStubFetchedOverTorBy => 'Tor üzerinden alındı · senin cihazın tarafından';

  @override
  String get linkStubFetchedOverTorByTheirDevice => 'Tor üzerinden alındı · onun cihazı tarafından';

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
  String get mediaBubblesFile => 'DOSYA';

  @override
  String get mediaBubblesAudioUnavailable => 'Ses kullanılamıyor';

  @override
  String get mediaBubblesHidden => 'Gizli';

  @override
  String get mediaBubblesPlaying => 'Oynatılıyor';

  @override
  String get mediaBubblesSendPhoto => 'Fotoğraf gönder';

  @override
  String get mediaBubblesAddACaption => 'Açıklama ekle…';

  @override
  String get motionStandby => 'BEKLEMEDE';

  @override
  String get motionConnecting => 'BAĞLANIYOR';

  @override
  String get motionBuilding => 'KURULUYOR';

  @override
  String get motionPublishing => 'YAYIMLANIYOR';

  @override
  String get motionReady => 'HAZIR';

  @override
  String get motionPreparingToConnect => 'Bağlanmaya hazırlanıyor';

  @override
  String get motionFindingAPrivatePath => 'Gizli bir yol aranıyor';

  @override
  String get motionCarvingThePath => 'Yol açılıyor';

  @override
  String get motionAnnouncingYourArrival => 'Gelişin duyuruluyor';

  @override
  String get motionYouReAnonymous => 'Anonimsin';

  @override
  String get motionReadyToChat => 'Sohbete hazır';

  @override
  String get motionTorIsStartingIn => 'Tor arka planda başlıyor. Bağlantı kuruldukça bu grafik yanar.';

  @override
  String get motionMakingAFreshRoute => 'Anonim aktarıcılar üzerinden yeni bir rota kuruluyor.';

  @override
  String get motionBouncingThroughRelaysSo => 'Kimse bunu sana kadar izleyemesin diye aktarıcılar arasında sekiyor.';

  @override
  String get motionTellingTheNetworkYou => 'Ağa çevrimiçi olduğun söyleniyor, nerede olduğun açığa çıkmadan.';

  @override
  String get motionYourIpIsHidden => 'IP adresin gizli. Sana yalnızca Kryfo’nu bilenler ulaşabilir.';

  @override
  String get motionAddressFinishing => 'Mesajlar zaten Tor üzerinden gidiyor. Özel adresin arka planda hazırlanıyor.';

  @override
  String get motionBuilding2 => 'kuruluyor';

  @override
  String get motionOpen => 'açık';

  @override
  String get motionLive => 'canlı';

  @override
  String motionCircuit(Object circuit) {
    return 'Devre · *$circuit*';
  }

  @override
  String get motionDelivered => 'İletildi';

  @override
  String get motionSent => 'Gönderildi';

  @override
  String get motion1Hop => '1 atlama';

  @override
  String get motion3Hops => '3 atlama';

  @override
  String get movedStripThisKryfoHasMoved => 'Bu Kryfo başka bir cihaza taşındı. Buradan gönderilen hiçbir şey kimseye ulaşmaz.';

  @override
  String get navBarChats => 'Sohbetler';

  @override
  String get navBarTools => 'Araçlar';

  @override
  String get navBarSupport => 'Destekle';

  @override
  String get navBarMe => 'Ben';

  @override
  String get pairCodePanelPuttingYourInviteIn => 'Davetin hazırlanıyor';

  @override
  String get pairCodePanelYourInviteIsNot => 'Davetin henüz hazır değil';

  @override
  String get pairCodePanelWorking => 'Hazırlanıyor';

  @override
  String get pairCodePanelBurned => 'O kod yandı. Karşı taraf hazır olduğunda yenisini oluştur.';

  @override
  String get pairCodePanelCodeCopied => 'Kod kopyalandı';

  @override
  String pairCodePanelBurnsIn(Object mm, Object ss) {
    return '$mm:$ss sonra silinir';
  }

  @override
  String get pairCodePanelTheyTapAddChoose => 'Karşındaki ekleme ekranını açar, kodu seçer ve bunları yazar.';

  @override
  String pinsPinnedMessages(Object count) {
    return 'Sabitlenen mesajlar · $count';
  }

  @override
  String get pinsPinnedMessages2 => 'Sabitlenen mesajlar';

  @override
  String get pinsPhoto => 'Fotoğraf';

  @override
  String get pinsVoiceMessage => 'Sesli mesaj';

  @override
  String get pinsMessage => 'Mesaj';

  @override
  String pinsToday(Object hm) {
    return 'Bugün · $hm';
  }

  @override
  String get pinsPinned => 'Sabitlendi';

  @override
  String pinsOf(Object pinsLength, Object kMaxPins) {
    return '$pinsLength/$kMaxPins';
  }

  @override
  String get pinsNothingPinnedHereYet => 'Henüz sabitlenen bir şey yok. Bir mesaja basılı tut ve Sabitle’yi seç; sohbetteki herkes için burada durur.';

  @override
  String get pinsJump => 'Git';

  @override
  String get pinsUnpin => 'Kaldır';

  @override
  String previewStripFetchedOverTor(Object domainOf) {
    return '$domainOf · Tor üzerinden alındı';
  }

  @override
  String get previewStripDropThePreview => 'Önizlemeyi kaldır';

  @override
  String get previewStripAddPreview => 'Önizleme ekle';

  @override
  String get previewStripFetchingOverTor => 'Tor üzerinden alınıyor…';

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
  String get torBootSplashNoShortcutsNoTraces => 'Kestirme yok, iz yok';

  @override
  String get torBootSplashTheNetworkThatKeeps => 'Seni gizli tutan ağ ısınıyor';

  @override
  String get torBootSplashMadeOnThisPhone => 'Bu telefonda yapıldı. Hiçbir yere hiçbir şey gönderilmez.';

  @override
  String get torBootSplashMadeOnThisPhoneDesk => 'Bu bilgisayarda yapıldı. Hiçbir yere hiçbir şey gönderilmez.';

  @override
  String get torBootSplashFirstLaunchTakesA => 'İlk açılış biraz sürer · yalnızca başlangıçta';

  @override
  String get torBootSplashTakingLonger => 'Bu, her zamankinden uzun sürüyor';

  @override
  String get torBootSplashHopEntry => 'Giriş';

  @override
  String get torBootSplashHopMiddle => 'Orta';

  @override
  String get torBootSplashHopExit => 'Çıkış';

  @override
  String get videoBubbleNothingHereOpensThat => 'Burada bunu açan bir şey yok · onun yerine paylaşılıyor';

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
  String get notificationsChannelName => 'Mesajlar';

  @override
  String get cameraClose => 'Kapat';

  @override
  String get cameraFlash => 'Flaş';

  @override
  String get cameraPhoto => 'Fotoğraf';

  @override
  String get cameraVideo => 'Video';

  @override
  String get cameraRetake => 'Yeniden çek';

  @override
  String get seenIntroductions => 'Tanıştırmalar';

  @override
  String get donateAddress => 'Adres';

  @override
  String get donateCopy => 'Kopyala';

  @override
  String get donateDone => 'Bitti';

  @override
  String get donateTierSupporter => 'Destekçi';

  @override
  String get donateTierPatron => 'Hami';

  @override
  String get donateTierGuardian => 'Koruyucu';

  @override
  String get chatBlock => 'Engelle';

  @override
  String get chatDecline => 'Reddet';

  @override
  String get chatAccept => 'Kabul et';

  @override
  String get bridgesConnecting => 'Bağlanıyor';

  @override
  String get restoreMade => 'Oluşturuldu';

  @override
  String get restoreContacts => 'Kişiler';

  @override
  String get restoreMessages => 'Mesajlar';

  @override
  String get restoreAttachments => 'Ekler';

  @override
  String get restoreHiddenChats => 'Gizli sohbetler';

  @override
  String get restoreHiddenFollow => 'Gizli sohbetlerin, sonda seçeceğin yeni bir gizli sohbet PIN’iyle.';

  @override
  String get restoreChooseHiddenPin => 'Bu yedekte gizli sohbetler var. Onlar için bir gizli sohbet PIN’i seç.';

  @override
  String get restoreHiddenLockFirst => 'Gizli sohbetler uygulama kilidine ihtiyaç duyar, bu yüzden önce Kryfo’ya kendi PIN’i verilir.';

  @override
  String get profileIdentity => 'Kimlik';

  @override
  String get avatarPickerShape => 'Şekil';

  @override
  String get avatarPickerColour => 'Renk';

  @override
  String get avatarPickerTurn => 'Döndür';

  @override
  String avatarPickerOption(String what, int n, int count) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String nString = nNumberFormat.format(n);
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$what, $countString seçenekten $nString';
  }

  @override
  String get avatarPickerYourInitial => 'Baş harfin';

  @override
  String get transportStatus => 'Durum';

  @override
  String get transportBootstrap => 'Önyükleme';

  @override
  String get transportNetwork => 'Ağ';

  @override
  String get transportConnectivity => 'Bağlantı';

  @override
  String get transportRelays => 'Aktarıcılar';

  @override
  String get transportTraffic => 'Trafik';

  @override
  String get transportContacts => 'Kişiler';

  @override
  String get transportKnown => 'Bilinen';

  @override
  String get transportListening => 'Dinleniyor';

  @override
  String get transportMemory => 'Bellek';

  @override
  String get settingsConnected => 'Bağlı';

  @override
  String get settingsOn => 'Açık';

  @override
  String get settingsOff => 'Kapalı';

  @override
  String get settingsPaused => 'Duraklatıldı';

  @override
  String get settingsCoverFast => 'Hızlı modda duraklatıldı';

  @override
  String get settingsCoverAlwaysOn => 'Hep açık gerekir';

  @override
  String get settingsCoverSaver => 'Veri Tasarrufu açıkken duraklatıldı';

  @override
  String get settingsCoverPush => 'Push sonrası bir süre duraklatıldı';

  @override
  String get settingsCoverOffline => 'Çevrimdışıyken duraklatıldı';

  @override
  String get settingsCoverStarting => 'Başlıyor…';

  @override
  String get settingsCoverStartingLine => 'Sunucularımızın hazır olması bekleniyor';

  @override
  String get coverInfoLabel => 'Hafif örtü trafiği hakkında';

  @override
  String get coverInfoBody => 'Kryfo kullanılırken kendi gelen kutunuza küçük dolgu mesajları gönderir, böylece gerçek mesajlarınızı fark etmek zorlaşır.';

  @override
  String get coverInfoRunsWhen => 'Şu durumlarda çalışır:';

  @override
  String get coverInfoPrivate => 'Özel mod açık';

  @override
  String get coverInfoSaverOff => 'Veri Tasarrufu kapalı';

  @override
  String get coverInfoOpen => 'Kryfo açık (veya PC’de sistem tepsisinde)';

  @override
  String get coverInfoGotIt => 'Anladım';

  @override
  String get coverInfoMet => 'Evet';

  @override
  String get coverInfoNotMet => 'Şu an değil';

  @override
  String get settingsNotifications => 'Bildirimler';

  @override
  String get settingsPrivacy => 'Gizlilik';

  @override
  String get settingsSecurity => 'Güvenlik';

  @override
  String get settingsBackup => 'Yedek';

  @override
  String get settingsProtectBackup => 'Yedek';

  @override
  String get settingsBackupNotYet => 'Henüz yok';

  @override
  String get settingsBackupToday => 'Bugün';

  @override
  String get settingsBackupYesterday => 'Dün';

  @override
  String settingsBackupDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gün önce',
      one: '$count gün önce',
    );
    return '$_temp0';
  }

  @override
  String get settingsVoice => 'Ses';

  @override
  String get settingsAbout => 'Hakkında';

  @override
  String get wallpaperGradients => 'Geçişler';

  @override
  String get wallpaperPatterns => 'Desenler';

  @override
  String get wallpaperMoods => 'Ruh halleri';

  @override
  String get confirmSheetKeep => 'Kalsın';

  @override
  String get confirmSheetSave => 'Kaydet';

  @override
  String get confirmSheetCancel => 'İptal';

  @override
  String get bridgesFoundAVolunteer => 'Gönüllü bulundu, bağlanıyor';

  @override
  String get bridgesScanABridgeCode => 'Köprü kodu tara';

  @override
  String get settingsBridgesForNetworksThat => 'Köprüler, Tor’u engelleyen ağlar için';

  @override
  String get bridgesCouldNotReachTheTor => 'Tor Projesine ulaşılamadı';

  @override
  String get torBootSplashConnect => 'Bağlan';

  @override
  String get bridgesOffline => 'Çevrimdışı';

  @override
  String get bridgesNothingGotThrough => 'Hiçbiri geçemedi';

  @override
  String get bridgesPasteABridge => 'Köprü yapıştır';

  @override
  String get bridgesKryfoCanAskThe => 'Kryfo bunu aşmak için Tor Projesinden bir köprü isteyebilir.';

  @override
  String get bridgesNotNeededRightNow => 'Şu an gerekmiyor';

  @override
  String get bridgesBuiltInBridges => 'Yerleşik köprüler';

  @override
  String get bridgesKryfoCanGetAround => 'Kryfo artık Tor engellerini aşabiliyor';

  @override
  String get bridgesThatSNotABridge => 'Bu bir köprü satırı değil';

  @override
  String get transportBridgeError => 'Son hata';

  @override
  String get bridgesDirect => 'Doğrudan';

  @override
  String get bridgesAskingTheTorProject => 'Tor Projesine burada neyin işe yaradığı soruluyor…';

  @override
  String get bridgesNoneOfTheseAre => 'Bunların hiçbiri Kryfo’nun anladığı bir köprü satırı değil.';

  @override
  String get bridgesAutomatic => 'Otomatik';

  @override
  String get bridgesStraightToTor => 'Doğrudan Tor’a, köprüye gerek yok';

  @override
  String get bridgesKryfoConnectsAsSoon => 'Kryfo yeniden çevrimiçi olduğun anda bağlanır.';

  @override
  String get bridgesMore => 'Daha fazla';

  @override
  String bridgesTryingAnotherWayOf(String attempt, String attempts) {
    return 'Başka bir yol deneniyor… ($attempt/$attempts)';
  }

  @override
  String get bridgesLookingForAVolunteer => 'Gönüllü aranıyor';

  @override
  String get bridgesFastestWhereTorIsnt => 'Tor’un engellenmediği yerde en hızlısı. Kryfo asla Tor dışından bağlanmaz.';

  @override
  String get transportBridgePhase => 'Aşama';

  @override
  String get bridgesAsleepBetweenCheckIns => 'Kontroller arasında uykuda';

  @override
  String get bridgesThroughABridge => 'Bir köprü üzerinden';

  @override
  String get bridgesAskingForAFreshBridge => 'Tor Projesinden yeni bir köprü isteniyor';

  @override
  String get bridgesBuiltIn => 'yerleşik';

  @override
  String get bridgesPasteOrScanALineDesk => 'Tor Projesinden ya da güvendiğin birinden gelen bir satırı yapıştır.';

  @override
  String get bridgesDetails => 'Ayrıntılar';

  @override
  String get transportBridgeMode => 'Köprüler';

  @override
  String get bridgesYourBridgeCouldNot => 'Köprün başlatılamadı';

  @override
  String get bridgesKryfoStaysOfflineRather => 'Kryfo onsuz bağlanmaktansa çevrimdışı kalır.';

  @override
  String get bridgesSignInToThisWifi => 'Bu Wi-Fi ağına giriş yap';

  @override
  String get bridgesThisNetworkWantsA => 'Bu ağ önce giriş yapmanı istiyor. Giriş yaptığında Kryfo bağlanır.';

  @override
  String get bridgesThisNetworkWantsADesk => 'Bu ağ önce giriş yapmanı istiyor. Tarayıcından giriş yap ya da bilgisayarın ağ bağlantısını kontrol et. Giriş yaptığında Kryfo bağlanır.';

  @override
  String get bridgesWaitingForWifiSignIn => 'Wi-Fi girişi bekleniyor';

  @override
  String get bridgesOpenWifiSettings => 'Wi-Fi ayarlarını aç';

  @override
  String get bridgesUsingBuiltIn => 'Yerleşik köprüler kullanılıyor';

  @override
  String get bridgesUsingSnowflake => 'Snowflake kullanılıyor';

  @override
  String get bridgesUsingTorProject => 'Tor Projesinin köprüleri kullanılıyor';

  @override
  String get bridgesBridgeRemoved => 'Köprü kaldırıldı';

  @override
  String get bridgesUndo => 'Geri al';

  @override
  String bridgesRemoveBridgeN(String n) {
    return '$n. köprüyü kaldır';
  }

  @override
  String get bridgesTurnOnAutomatic => 'Otomatiği aç';

  @override
  String get bridgesPasteABridgeLine => 'Bir köprü satırı yapıştır';

  @override
  String get bridgesInUse => 'Kullanılan';

  @override
  String get bridgesPasteTheLineThey => 'Bir köprü satırı yapıştır ya da kodunu tara. Satırları Tor Projesinden ya da tanıdığın kişilerden al.';

  @override
  String get bridgesYouReOnAMode => 'Modun Tor kullanmıyor. Bu seçimler geri geçtiğinde geçerli olur.';

  @override
  String get bridgesPasteOrScanALine => 'Tor Projesinden ya da güvendiğin birinden gelen bir satırı yapıştır veya tara.';

  @override
  String get bridgesNothingYet => 'Henüz yok';

  @override
  String get torBootSplashIfTorIsBlocked => 'Bulunduğun yerde Tor engelliyse ya da izleniyorsa, Kryfo bunun yerine bir köprü üzerinden başlayabilir.';

  @override
  String get bridgesScanACode => 'Kod tara';

  @override
  String get bridgesSwitchToAutomatic => 'Otomatiğe geç';

  @override
  String get bridgesClockWrong => 'Telefonunun tarihi veya saati yanlış görünüyor';

  @override
  String get bridgesClockWrongDesk => 'Bilgisayarının tarihi veya saati yanlış görünüyor';

  @override
  String get bridgesClockWrongFix => 'Telefonunun ayarlarından düzelt.';

  @override
  String get bridgesClockWrongFixDesk => 'Bilgisayarının ayarlarından düzelt.';

  @override
  String get torBootSplashTorIsBlockedHere => 'Tor burada engelli ya da izleniyor';

  @override
  String get torBootSplashStartThroughABridge => 'Bir köprü üzerinden başla';

  @override
  String get torBootSplashNeverTriesTorPlainly => 'Kryfo burada Tor\'u asla doğrudan denemez. Çalışan bir köprüyü kendisi bulur ya da bir sonraki adımda kendi köprünü seçebilirsin.';

  @override
  String get bridgesTryingAnotherWay => 'Başka bir yol deneniyor…';

  @override
  String get bridgesFindingAWayIn => 'Bir yol aranıyor…';

  @override
  String get bridgesGoesThroughAVolunteer => 'Bir gönüllünün bilgisayarından geçer. Engellemesi zor, başlaması yavaş.';

  @override
  String get bridgesTorSeemsBlocked => 'Tor bu ağda engellenmiş gibi';

  @override
  String get bridgesTorIsBlockedOnThis => 'Tor bu ağda engelli';

  @override
  String bridgesKryfoCouldNotRead(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kryfo bu satırlardan $countString tanesini okuyamadı',
      one: 'Kryfo bu satırlardan $countString tanesini okuyamadı',
    );
    return '$_temp0';
  }

  @override
  String get bridgesTorNoBridge => 'Tor, köprüsüz';

  @override
  String get bridgesKryfoFindsAWay => 'Kryfo bulunduğun yerde işe yarayan bir yol bulur.';

  @override
  String get bridgesTorVpnLine => 'Orbot gibi bir Tor VPN’inin içinde Kryfo bir köprüyle başlar.';

  @override
  String get bridgesThisBridgeIsnTGetting => 'Bu köprü geçemiyor';

  @override
  String get bridgesBridgesTheTorProject => 'Tor Projesinin sana daha önce verdiği köprüler.';

  @override
  String get bridgesConnectingDots => 'Bağlanıyor…';

  @override
  String get bridgesNotNow => 'Şimdi değil';

  @override
  String get bridgesObfs4BridgesThatCome => 'Kryfo ile gelen köprüler (obfs4). Denemesi hızlı, sık sık engellenir.';

  @override
  String get bridgesYourNetworkMayBe => 'Ağın kısıtlı olabilir';

  @override
  String get bridgesCheckingForMessages => 'Mesajlara bakılıyor…';

  @override
  String get bridgesSavedLines => 'Kayıtlı satırlar';

  @override
  String get bridgesPasteTheLineTheyDesk => 'Bir köprü satırı yapıştır. Satırları Tor Projesinden ya da tanıdığın kişilerden al.';

  @override
  String get bridgesPastedLower => 'yapıştırılan';

  @override
  String get bridgesAlmostThere => 'Az kaldı';

  @override
  String get bridgesUseThisBridge => 'Bu köprüyü kullan';

  @override
  String bridgesUseTheseBridges(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bu $countString köprüyü kullan',
    );
    return '$_temp0';
  }

  @override
  String get transportBridgeMethod => 'Yöntem';

  @override
  String get bridgesPointAtTheBridge => 'Kamerayı köprünün QR koduna tut';

  @override
  String get bridgesConnectingThroughYourBridge => 'Köprün üzerinden bağlanıyor…';

  @override
  String get bridgesThisLineIsTooLong => 'Bu satır, Tor’un kullanması için fazla uzun.';

  @override
  String get bridgesAutomaticFindsAWay => 'Tor engellendiğinde Otomatik kendiliğinden bir yol bulur. Köprü bulmak için Kryfo, izin verirsen Tor Projesine sorabilir.';

  @override
  String get bridgesFromTheTorProjectLower => 'Tor Projesinden';

  @override
  String get bridgesBridgesGoDeadWithout => 'Köprüler haber vermeden çalışmayı bırakabilir. Otomatik başka bir yol bulabilir.';

  @override
  String get bridgesWhenTorIsBlockedAutomatic => 'Tor engellendiğinde Otomatik, Tor Projesine ülkende neyin işe yaradığını sorar.';

  @override
  String get bridgesPlainAdvice => 'Kryfo köprüleri otomatik seçer. Snowflake ve WebTunnel çoğu yerde çalışır. Biri bağlanmazsa başka birini dene, Tor Projesinden özel bir köprü al ya da bir arkadaşından köprü satırı iste.';

  @override
  String get bridgesPrivateHint => 'Otomatik bağlanamıyor musun? Tor Projesinden özel bir köprü al, sonra aşağıya yapıştır.';

  @override
  String get bridgesPrivateWebsite => 'Web sitesi';

  @override
  String get bridgesPrivateEmail => 'E-posta';

  @override
  String get bridgesPrivateEmailFrom => 'Gmail veya Riseup\'tan gönder';

  @override
  String bridgesPrivateCopy(Object what) {
    return 'Kopyala: $what';
  }

  @override
  String bridgesPrivateCopied(Object what) {
    return '$what kopyalandı';
  }

  @override
  String bridgesPrivateOpen(Object what) {
    return 'Aç: $what';
  }

  @override
  String get bridgesWatchedTitle => 'Ağım izleniyor';

  @override
  String get bridgesWatchedLine => 'Kryfo, Tor\'u asla köprüsüz denemez.';

  @override
  String get bridgesWatchedFastCost => 'Ağın Kryfo kullandığını görebilir.';

  @override
  String get bridgesWatchedDirectCost => 'Ağın Tor kullandığını görebilir.';

  @override
  String get bridgesWatchedNowAuto => 'Artık Otomatik: Tor her zaman bir köprüyle başlar';

  @override
  String get bridgesAskTorProject => 'Tor Projesine sor';

  @override
  String get bridgesTooLongForTor => 'Tor’un kullanması için fazla uzun';

  @override
  String bridgesMethodFrom(String method, String from) {
    return '$method, $from';
  }

  @override
  String get bridgesKryfoCanTUseThis => 'Kryfo bu satırı kullanamıyor';

  @override
  String get bridgesTryAutomatic => 'Otomatiği dene';

  @override
  String get bridgesNoInternet => 'İnternet yok';

  @override
  String get bridgesConnection => 'Bağlantı';

  @override
  String get bridgesGetABridge => 'Köprü al';

  @override
  String get languageTitle => 'Dil';

  @override
  String get languageMatchPhone => 'Telefonla aynı';

  @override
  String get languageMatchPhoneDesk => 'Sistemle aynı';

  @override
  String languageMatchPhoneValue(Object language) {
    return 'Telefonla aynı ($language)';
  }

  @override
  String languageMatchPhoneValueDesk(Object language) {
    return 'Sistemle aynı ($language)';
  }

  @override
  String get languageRedrawLine => 'Kryfo yeni dilde yeniden çizilir ve sohbetlerinde açılır.';

  @override
  String languageButton(Object language) {
    return 'Dil: $language';
  }

  @override
  String get androidServiceTitle => 'Kryfo açık';

  @override
  String get androidServiceText => 'Mesajlar gelsin diye şifreli hattın açık kalıyor';

  @override
  String get androidChannelName => 'Bağlı kalma';

  @override
  String get androidChannelDescription => 'Kryfo kapalıyken şifreli mesajlar gelsin diye onu bağlı tutar. Bunu kapatmak teslimatı durdurur.';

  @override
  String get videoViewerPlay => 'Oynat';

  @override
  String get videoViewerPause => 'Duraklat';

  @override
  String get videoViewerPlayAgain => 'Tekrar oynat';

  @override
  String get videoViewerCannotPlay => 'Bu telefon bu videoyu burada oynatamıyor.';

  @override
  String get videoViewerCannotPlayDesk => 'Bu bilgisayar bu videoyu burada oynatamıyor.';

  @override
  String get videoViewerOpenElsewhere => 'Başka uygulamada aç';

  @override
  String get photoKnowsLookedFor => 'Aranan';

  @override
  String get photoKnowsNotInIt => 'Yok';

  @override
  String get languageNameEn => 'İngilizce';

  @override
  String get languageNameDe => 'Almanca';

  @override
  String get languageNameFr => 'Fransızca';

  @override
  String get languageNameEs => 'İspanyolca';

  @override
  String get languageNamePt => 'Portekizce (Brezilya)';

  @override
  String get languageNameIt => 'İtalyanca';

  @override
  String get languageNameRu => 'Rusça';

  @override
  String get languageNameUk => 'Ukraynaca';

  @override
  String get languageNameTr => 'Türkçe';

  @override
  String get languageNameZh => 'Çince (Basitleştirilmiş)';

  @override
  String get languageNameZhHant => 'Çince (Geleneksel)';

  @override
  String get languageNameVi => 'Vietnamca';

  @override
  String get languageNameId => 'Endonezce';

  @override
  String get languageNameFa => 'Farsça';

  @override
  String get languageNameAr => 'Arapça';

  @override
  String get languageNameHi => 'Hintçe';

  @override
  String get languageNamePl => 'Lehçe';

  @override
  String get languageNameJa => 'Japonca';

  @override
  String get languageNameKo => 'Korece';

  @override
  String get languageNameBn => 'Bengalce';

  @override
  String get languageNameMy => 'Birmanca';

  @override
  String get languageNameUr => 'Urduca';

  @override
  String get languageNameAm => 'Amharca';

  @override
  String get languageLaterLine => 'Bunu istediğin zaman ayarlardan değiştirebilirsin.';

  @override
  String get plusAdd => 'Sohbete ekle';

  @override
  String get plusPhotos => 'Fotoğraf ve video';

  @override
  String get plusFile => 'Dosya';

  @override
  String get plusIntroduce => 'Birini tanıştır';

  @override
  String get plusSendFile => 'Dosya gönder';

  @override
  String get pollAttach => 'Anket';

  @override
  String get pollNewTitle => 'Yeni anket';

  @override
  String get pollQuestionHint => 'Gruba bir şey sor';

  @override
  String get pollOptionsLabel => 'Seçenekler';

  @override
  String pollOptionHint(Object n) {
    return 'Seçenek $n';
  }

  @override
  String get pollAddOption => 'Seçenek ekle';

  @override
  String get pollMaxLine => 'En fazla on iki seçenek.';

  @override
  String get pollMultiple => 'Birden fazla yanıt';

  @override
  String get pollMultipleLine => 'Birden fazlası seçilebilir.';

  @override
  String get pollSend => 'Anketi gönder';

  @override
  String get pollKind => 'Anket';

  @override
  String get pollKindMulti => 'Anket · birden fazla yanıt';

  @override
  String get pollKindClosed => 'Sonuç';

  @override
  String pollVotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count oy',
      one: '$count oy',
      zero: 'Henüz oy yok',
    );
    return '$_temp0';
  }

  @override
  String get pollVote => 'Oy ver';

  @override
  String get pollTakeBack => 'Oyumu geri al';

  @override
  String get pollClose => 'Anketi kapat';

  @override
  String get pollCloseTitle => 'Bu anket kapatılsın mı?';

  @override
  String get pollCloseLine => 'Herkes nihai sonucu görür ve bundan sonra kimse oy veremez.';

  @override
  String get pollCloseYes => 'Kapat';

  @override
  String pollPreview(Object question) {
    return 'Anket: $question';
  }

  @override
  String get pollWhoVoted => 'Kimler oy verdi';

  @override
  String get pollNobody => 'Henüz kimse yok';

  @override
  String get pollYou => 'Sen';

  @override
  String pollOptionA11y(Object option, Object share) {
    return '$option, $share';
  }

  @override
  String get pollPickOne => 'Birini seç';

  @override
  String get pollPickSeveral => 'Bir veya daha fazlasını seç';

  @override
  String get searchHint => 'Sohbetlerde ve mesajlarda ara';

  @override
  String get searchFilterAll => 'Tümü';

  @override
  String get searchFilterPhotos => 'Fotoğraflar';

  @override
  String get searchFilterVideos => 'Videolar';

  @override
  String get searchFilterFiles => 'Dosyalar';

  @override
  String get searchFilterLinks => 'Bağlantılar';

  @override
  String get searchChats => 'Sohbetler';

  @override
  String get searchMessages => 'Mesajlar';

  @override
  String get searchIntroTitle => 'Sohbetlerinde ara';

  @override
  String get searchIntroLine => 'İsimler, kelimeler, fotoğraflar, dosyalar ve bağlantılar. Arama bu telefonda yapılır ve hiçbir yere bir şey göndermez.';

  @override
  String get searchIntroLineDesk => 'İsimler, kelimeler, fotoğraflar, dosyalar ve bağlantılar. Arama bu bilgisayarda yapılır ve hiçbir yere bir şey göndermez.';

  @override
  String get searchNothing => 'Hiçbir şey bulunamadı';

  @override
  String get searchNothingLine => 'Başka bir kelime ya da başka bir filtre dene.';

  @override
  String searchMatches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count eşleşme',
      one: '$count eşleşme',
    );
    return '$_temp0';
  }

  @override
  String searchMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tane daha',
      one: '$count tane daha',
    );
    return '$_temp0';
  }

  @override
  String searchFilling(Object share) {
    return 'Eski mesajlar ekleniyor · $share';
  }

  @override
  String get searchClear => 'Temizle';

  @override
  String get handleShowInSearch => 'Beni aramada göster';

  @override
  String handleShownAs(Object name) {
    return '$name olarak görünüyor';
  }

  @override
  String get handleNameInSearch => 'Aramadaki ad';

  @override
  String get handleNameInSearchLine => 'İsteğe bağlı. Biri arama yaptığında kullanıcı adının yanında görünür. Herkes bu kullanıcı adını bulup sana yazabilir.';

  @override
  String get handleNameHint => 'Adın ya da boş bırak';

  @override
  String get handleShowMe => 'Göster';

  @override
  String get handleSearchOff => 'Artık aramada değilsin';

  @override
  String handleSearchOn(Object handle) {
    return 'Aramada @$handle olarak görünüyorsun';
  }

  @override
  String get handleRegistryFailed => 'Kayıt defterine ulaşılamadı.\nBir dakika sonra yeniden dene.';

  @override
  String get handleStillReaching => 'Kayıt defterine hâlâ ulaşılıyor.\nTor üzerinden bu biraz sürebilir.';

  @override
  String get handleSearchNeedsTor => 'Kullanıcı adı araması Tor gerektirir. Bu arada QR ya da bağlantıyla ekle.';

  @override
  String get handleNeedsTor => 'Kullanıcı adları Tor üzerinden gider.\nTor bağlanınca çalışır.';

  @override
  String get handleRegistryBusy => 'Kayıt defteri şu an meşgul.\nBir dakika sonra yeniden dene.';

  @override
  String get handleRefusedFull => 'Kayıt defteri reddetti: şu an dolu.';

  @override
  String get handleRefusedOlder => 'Kayıt defteri reddetti: zaten daha yeni bir değişikliği var.\nSaati kontrol edip yeniden dene.';

  @override
  String get handleRefusedBadInvite => 'Kayıt defteri reddetti: davetini okuyamadı.';

  @override
  String get handleRefusedNotYourInvite => 'Kayıt defteri reddetti: davet senin anahtarından değil.';

  @override
  String get handleRefusedUpdate => 'Kayıt defteri reddetti: bu Kryfo sürümü çok eski.\nKullanıcı adları için Kryfo\'yu güncelle.';

  @override
  String get handleRefused => 'Kayıt defteri reddetti.';

  @override
  String get handleGetABridge => 'Köprü al';

  @override
  String get handleCheckClock => 'Telefonun tarih ve saatini kontrol et, sonra yeniden dene.';

  @override
  String get handleCheckClockDesk => 'Bilgisayarın tarih ve saatini kontrol et, sonra yeniden dene.';

  @override
  String get searchPeople => 'Kişiler';

  @override
  String searchPeopleAsk(Object query) {
    return 'Herkese açık kullanıcı adlarında “$query” ara';
  }

  @override
  String get searchPeopleLine => 'Tor üzerinden soruluyor. Kayıt defteri bunun kaydını tutmaz.';

  @override
  String get searchPeopleNone => 'Eşleşen herkese açık kullanıcı adı yok';

  @override
  String get searchPeopleOffline => 'Tor henüz hazır değil';

  @override
  String get searchPeopleBusy => 'Şu an çok fazla arama var. Birazdan yeniden dene.';

  @override
  String get searchPeopleUnreachable => 'Kayıt defterine ulaşılamadı';

  @override
  String get peopleVerified => 'Doğrulanmış kullanıcı adı';

  @override
  String get peopleAdd => 'Ekle';

  @override
  String peopleFingerprint(Object fp) {
    return 'Anahtar parmak izi · $fp';
  }

  @override
  String get peopleFingerprintLine => 'Karşı tarafın uygulamasında gördüğüyle aynı olduğunu kontrol et.';

  @override
  String get peopleAdding => 'Ekleniyor…';

  @override
  String handleNobodyHasClaimed(Object handle) {
    return '$handle adını kimse almamış';
  }

  @override
  String get handleThatHandleIsTaken => 'Bu kullanıcı adı zaten alınmış';

  @override
  String get pinPickDifferent => 'Başka bir PIN seç';

  @override
  String get lockFingerAfterPin => 'Parmak izini yeniden kullanmak için PIN\'ini bir kez gir.';

  @override
  String get lockFingerLockedOut => 'Parmak iziyle çok fazla deneme yapıldı. PIN’ini kullan ya da parmak izini yeniden kullanmak için telefonunun kilidini bir kez kendi ekran kilidiyle aç.';

  @override
  String get lockFingerRefused => 'Telefonun Kryfo için parmak iziyle kilit açmayı tutmadı, bu yüzden kapalı. PIN’in hâlâ çalışıyor.';

  @override
  String get lockFingerTryAgain => 'Telefonun o an meşguldü. Parmak izini yeniden dene ya da PIN’ini kullan.';

  @override
  String get pinsFingerRefused => 'Telefonun, Kryfo için parmak iziyle kilit açmaya izin vermedi. PIN’in hâlâ çalışıyor.';

  @override
  String get pinsAdvanced => 'Gelişmiş koruma';

  @override
  String get pinsAdvancedLine => 'Biri seni telefonunun kilidini açmaya zorladığında.';

  @override
  String get pinsAdvancedLineDesk => 'Biri seni bilgisayarının kilidini açmaya zorladığında.';

  @override
  String get pinsWipeLine => 'Kilit ekranında girildiğinde Kryfo’yu bu telefondan siler.';

  @override
  String get pinsWipeLineDesk => 'Kilit ekranında girildiğinde Kryfo’yu bu bilgisayardan siler.';

  @override
  String get pinsDecoyPin => 'Yem PIN’i';

  @override
  String get pinsDecoyLine => 'Yeni kurulmuş gibi boş bir Kryfo açar.';

  @override
  String get pinsChangeDecoyPin => 'Yem PIN’ini değiştir';

  @override
  String get pinsRemoveTheDecoyPin => 'Yem PIN’i kaldırılsın mı?';

  @override
  String get pinsTheDecoyGoes => 'Açtığı boş Kryfo da onunla birlikte gider.';

  @override
  String get pinsTurnOffWithDecoy => 'Bütün PIN’ler kaldırılır, yem, onun Kryfo’su ve varsa gizli sohbetler de onlarla birlikte. Telefonun kimin elindeyse Kryfo’yu senmiş gibi açar.';

  @override
  String get pinsTurnOffWithDecoyDesk => 'Bütün PIN’ler kaldırılır, yem, onun Kryfo’su ve varsa gizli sohbetler de onlarla birlikte. Bilgisayarının başına kim oturursa Kryfo’yu senmiş gibi açar.';

  @override
  String get pinsHowThisWorks => 'Nasıl çalışır';

  @override
  String get flowEnterYourPin => 'PIN’ini gir';

  @override
  String get flowEnterYourPinLine => 'Kryfo’yu açan PIN.';

  @override
  String get flowWipeTitle => 'Bir silme PIN’i';

  @override
  String get flowWipe1 => 'Kilit ekranında PIN’inin yerine girildiğinde Kryfo’yu bu telefondan siler ve kapatır. İzleyen kişiye göre uygulama sadece durdu.';

  @override
  String get flowWipe1Desk => 'Kilit ekranında PIN’inin yerine girildiğinde Kryfo’yu bu bilgisayardan siler ve kapatır. İzleyen kişiye göre uygulama sadece durdu.';

  @override
  String get flowWipe2 => 'Her sohbeti ve kimliğini, varsa yemi de beraberinde götürür.';

  @override
  String get flowWipeChoose => 'Bir silme PIN’i seç';

  @override
  String get flowWipeDone => 'Silme PIN’i belirlendi';

  @override
  String get flowWipeDoneLine => 'Kilit ekranında varlığını belli eden hiçbir şey yok.';

  @override
  String get flowDecoyTitle => 'Bir yem PIN’i';

  @override
  String get flowDecoy1 => 'Yeni kurulmuş gibi boş bir Kryfo açar.';

  @override
  String get flowDecoyFinger => 'Yem PIN’i ayarlıyken bu uygulama yalnızca PIN’inle açılır. Yemde parmak izi açıksa parmak yemi açar, bu uygulamayı asla açmaz.';

  @override
  String get flowDecoyDigits => 'PIN’indeki kadar rakam kullan, çünkü izleyen biri noktaları sayabilir.';

  @override
  String get flowDecoyShade => 'Bildirim panelinde zaten olan bildirimler zaten görüldü. Yem açıkken yeni bildirim gelmez.';

  @override
  String get flowDecoyShadeDesk => 'Ekranda zaten olan bildirimler zaten görüldü. Yem açıkken yeni bildirim gelmez.';

  @override
  String get flowDecoyChoose => 'Bir yem PIN’i seç';

  @override
  String get flowDecoyDone => 'Yem PIN’i belirlendi';

  @override
  String get flowDecoyDoneLine => 'Boş Kryfo’yu açmak için kilit ekranında gir. Çıkmak için başka bir uygulamaya geç ve PIN’ini gir.';

  @override
  String get flowLaw => 'Bazı ülkelerde bir telefonun kilidini açmayı reddetmek ya da verileri yetkililerden gizlemek başlı başına suçtur. Seyahat ettiğin yerlerin yasalarını bil.';

  @override
  String get flowLawDesk => 'Bazı ülkelerde bir cihazın kilidini açmayı reddetmek ya da verileri yetkililerden gizlemek başlı başına suçtur. Seyahat ettiğin yerlerin yasalarını bil.';

  @override
  String get howWipe => 'Kilit ekranında girildiğinde silme PIN’i her sohbeti, kimliğini ve varsa yemi siler, sonra Kryfo’yu kapatır. Yanlış denemelerden sonra tuş takımı beklemedeyken bile çalışır.';

  @override
  String get howDecoy => 'Yem PIN’i, kendi üç kelimesi olan ikinci ve boş bir Kryfo açar. Gerçek Kryfo’na gelen mesajlar altta sessizce gelmeye devam eder. Yemden çıkmak için başka bir uygulamaya geç ve PIN’ini gir.';

  @override
  String get flowNotSet => 'Belirlenemedi. Tekrar dene.';

  @override
  String get pinsHiddenChats => 'Gizli sohbetler';

  @override
  String get pinsHiddenLine => 'Seçtiğin sohbetler, gizli sohbet PIN’ini girene kadar gözden uzak kalır: listede yok, aramada yok, bildirim yok.';

  @override
  String get pinsSetUp => 'Kur';

  @override
  String get pinsChangeHiddenPin => 'Gizli sohbet PIN’ini değiştir';

  @override
  String get pinsHideMoreChats => 'Daha fazla sohbet gizle';

  @override
  String get pinsRemoveHiddenChats => 'Gizli sohbetleri kaldır';

  @override
  String get pinsRemoveHiddenTitle => 'Gizli sohbetler kaldırılsın mı?';

  @override
  String get pinsRemoveHiddenLine => 'Sohbet listene geri dönerler ve gizli sohbet PIN’i artık hiçbir şey açmaz.';

  @override
  String get pinsTurnOffHiddenFirst => 'Gizli sohbetler uygulama kilidine ihtiyaç duyar. Önce onları kaldır, sohbet listene geri dönerler.';

  @override
  String get flowVaultTitle => 'Gizli sohbetler';

  @override
  String get flowVault1 => 'Gizlenecek sohbetleri ve grupları seç. PIN’in Kryfo’yu onlar olmadan açar. Gizli sohbet PIN’i ise gizli sohbetler dahil her şeyi açar.';

  @override
  String get flowVault2 => 'Gözden uzakken asla bildirim göndermez, sayaç da göstermezler. Mesajları gelmeye devam eder ve mühürlü olarak gizli sohbet PIN’ini bekler.';

  @override
  String get flowVaultFinger => 'Parmak izin Kryfo’yu gizli sohbetler olmadan açar.';

  @override
  String get flowVaultDigits => 'PIN’ine de altı ya da daha fazla rakam ver, çünkü izleyen biri noktaları sayabilir.';

  @override
  String get flowVaultReplace => 'Zaten kurdun mu? Kryfo’yu gizli sohbet PIN’inle aç ve bir sohbetin menüsünden Sohbeti gizle’yi seç. Bu işlem, bu telefonda zaten olan tüm gizli sohbetlerin yerini alır.';

  @override
  String get flowVaultReplaceDesk => 'Zaten kurdun mu? Kryfo’yu gizli sohbet PIN’inle aç ve bir sohbetin menüsünden Sohbeti gizle’yi seç. Bu işlem, bu bilgisayarda zaten olan tüm gizli sohbetlerin yerini alır.';

  @override
  String get flowVaultChoose => 'Bir gizli sohbet PIN’i seç';

  @override
  String get flowVaultChooseLine => 'Altı rakam ya da daha fazlası.';

  @override
  String get flowEnterHiddenPinLine => 'Gizli sohbetlerini açan PIN.';

  @override
  String get flowVaultForgetTitle => 'Bu PIN’i unutma';

  @override
  String get flowVaultForget => 'Bu PIN’i unutursan gizli sohbetlerin sonsuza dek gider. Kimse onları geri getiremez.';

  @override
  String get flowVaultForgetOk => 'Anladım';

  @override
  String get flowVaultPickTitle => 'Gizlenecek sohbetleri seç';

  @override
  String get flowVaultPickLine => 'Şimdi sohbet listenden çıkarlar. Gizli sohbet PIN’in onları yeniden gösterir.';

  @override
  String flowVaultPickButton(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString sohbeti gizle',
      one: '$countString sohbeti gizle',
      zero: 'Şimdilik hiçbir şey gizleme',
    );
    return '$_temp0';
  }

  @override
  String get flowVaultPickEmpty => 'Henüz gizlenecek sohbet yok.';

  @override
  String get flowVaultBackupTitle => 'Şimdi yedek alınsın mı?';

  @override
  String get flowBackupFirst => 'Önce yedek alınsın mı?';

  @override
  String get flowVaultBackupLine => 'Şimdi alınan bir yedek, kendi parola ifadesiyle gizli sohbetlerini de içerir. Gizli sohbet PIN’ini unutursan onlara dönmenin tek yolu budur.';

  @override
  String get flowVaultBackupNow => 'Yedek al';

  @override
  String get flowVaultNotNow => 'Şimdi değil';

  @override
  String get flowVaultDone => 'Gizli sohbetler kuruldu';

  @override
  String get flowVaultDoneLine => 'Görmek için gizli sohbet PIN’ini kilit ekranında gir. Başka bir uygulamaya geçince yine gözden uzak olurlar. Sonradan bir sohbet daha gizlemek için Kryfo’yu bu PIN’le aç ve sohbetin menüsünden Sohbeti gizle’yi seç.';

  @override
  String get flowVaultChanged => 'Gizli sohbet PIN’i değişti';

  @override
  String get flowVaultChangedLine => 'Gizli sohbetlerin artık yenisiyle açılır. Eskisi artık hiçbir şey açmaz.';

  @override
  String get howVault => 'Gizli sohbet PIN’in Kryfo’yu gizli sohbetlerinle açar; PIN’in ve parmak izin ise onlar olmadan. Daha fazla sohbet gizlemek için Kryfo’yu bu PIN’le aç ve Sohbeti gizle’yi seç. Gizli sohbetleri yeniden kurmak, bu telefondakilerin yerini alır. Gizli sohbet PIN’ini unutursan sonsuza dek giderler.';

  @override
  String get howVaultDesk => 'Gizli sohbet PIN’in Kryfo’yu gizli sohbetlerinle açar; PIN’in ise onlar olmadan. Daha fazla sohbet gizlemek için Kryfo’yu bu PIN’le aç ve Sohbeti gizle’yi seç. Gizli sohbetleri yeniden kurmak, bu bilgisayardakilerin yerini alır. Gizli sohbet PIN’ini unutursan sonsuza dek giderler.';

  @override
  String get chatHide => 'Sohbeti gizle';

  @override
  String get groupHide => 'Grubu gizle';

  @override
  String get chatHidden => 'Gizli';

  @override
  String get chatHiddenToast => 'Sohbet listenden gizlendi';

  @override
  String get chatShowInList => 'Sohbet listesinde göster';

  @override
  String get stickerOpen => 'Çıkartmalar';

  @override
  String get stickerRecent => 'Son kullanılanlar';

  @override
  String stickerA11y(String emoji) {
    return 'Çıkartma $emoji';
  }

  @override
  String get stickerRemoveRecent => 'Son kullanılanlardan kaldır';

  @override
  String get stickerCouldNotLoad => 'Çıkartmalar yüklenemedi';

  @override
  String get stickerLabel => 'Çıkartma';

  @override
  String get timedMessageLabel => 'Süreli mesaj';

  @override
  String get stickerNewer => 'Daha yeni bir Kryfo’dan';

  @override
  String get devLinkMismatch => 'Bu bağlantı Marios olduğunu söylüyor ama anahtarı eşleşmiyor. Eklenmedi.';

  @override
  String get devName => 'Marios';

  @override
  String get devRowTitle => 'Marios · Kryfo’yu yaptı';

  @override
  String get devWelcome => 'Merhaba, ben Marios, Kryfo’yu ben yapıyorum. Bana ne istersen yaz: hatalar, fikirler, sorular. Hepsini okurum.';

  @override
  String get devPinned => 'Kryfo’ya gömülü';

  @override
  String get devAnonymous => 'Anonim';

  @override
  String get devAboutLine => 'Marios’un anahtarı Kryfo’ya gömülü. Ondan gelen her mesaj bu anahtarla kontrol edilir, yani başka kimse onun adına yazamaz.';

  @override
  String get devKeyLabel => 'Onun anahtarı';

  @override
  String get devDeleteLine => 'Her mesaj gider ve sohbet geri gelmez.';

  @override
  String get devDeleteLineAnon => 'Her mesaj ve bu sohbet için oluşturulan ad gider, sohbet de geri gelmez.';

  @override
  String get devDeleteLineBack => 'Her mesaj gider ve sohbet geri gelmez. Gönderdiklerin Marios’un telefonundan da geri çekilir.';

  @override
  String get devDeleteLineAnonBack => 'Her mesaj ve bu sohbet için oluşturulan ad gider, sohbet de geri gelmez. Gönderdiklerin Marios’un telefonundan da geri çekilir.';

  @override
  String devDeleteNotTakenBack(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mesaj Marios’un telefonundan geri çekilemedi',
      one: '$count mesaj Marios’un telefonundan geri çekilemedi',
    );
    return '$_temp0';
  }

  @override
  String get devDeleteFailed => 'Sohbet silinemedi. Yeniden dene.';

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
  String get settingsWriteToMarios => 'Marios’a yaz';

  @override
  String get settingsWriteToMariosHint => 'Hatalar, fikirler, sorular';

  @override
  String get seenDevChat => 'Marios sohbeti';

  @override
  String get seenDevChatCell => 'Yazarsan';

  @override
  String get seenDevChatLine => 'Sen yazana kadar hiçbir şey. Sonra gönderdiklerin ve anonim yazmadıkça üç kelimen.';

  @override
  String get devWriteAnonymously => 'Anonim yaz';

  @override
  String get devUseMyWords => 'Üç kelimemi kullan';

  @override
  String get devWhoSeesWhat => 'Nasıl çalışır';

  @override
  String get devWhoWords => 'Üç kelimenle bu, diğerleri gibi bir sohbet: Marios sana yanıt verebilir, yüzün ve destekçi rozetin sende kalır.';

  @override
  String get devWhoAnon => 'Anonim yazarsan Kryfo yalnızca bu sohbet için yeni bir ad ve anahtarlar oluşturur. Bunlar bu telefonda kalır ve başka hiçbir yerde kullanılmaz.';

  @override
  String get devWhoAnonDesk => 'Anonim yazarsan Kryfo yalnızca bu sohbet için yeni bir ad ve anahtarlar oluşturur. Bunlar bu bilgisayarda kalır ve başka hiçbir yerde kullanılmaz.';

  @override
  String get devWhoNothingYet => 'İlk mesajını gönderene kadar telefonundan hiçbir şey çıkmaz.';

  @override
  String get devWhoNothingYetDesk => 'İlk mesajını gönderene kadar bilgisayarından hiçbir şey çıkmaz.';

  @override
  String get devWhoChoiceStays => 'Seçimin bu sohbette kalır.';

  @override
  String get devUpdateToWrite => 'Marios’a yazmak için Kryfo’yu güncelle.';

  @override
  String get devKeyCheckFailed => 'Marios’un anahtarı kontrol edilemedi. Hiçbir şey gönderilmedi.';

  @override
  String get devLockLine => 'Marios bunları okuyacak. O yanıt verince daha fazla yazabilirsin.';

  @override
  String get devNewKey => 'Marios’un yeni bir anahtarı var';

  @override
  String get devStartNewChat => 'Yeni bir sohbet başlat';

  @override
  String get devKeyRetired => 'Bu anahtar kullanımdan kaldırıldı. Burada artık hiçbir şey gönderilemez veya alınamaz.';

  @override
  String get devNamelessLine => 'Bu sohbet için oluşturulan ad, oluşturulduğu telefonda kalır; bu yüzden sohbet burada yalnızca okunabilir.';

  @override
  String get devNamelessLineDesk => 'Bu sohbet için oluşturulan ad, oluşturulduğu cihazda kalır; bu yüzden sohbet burada yalnızca okunabilir.';

  @override
  String get devStartNewLine => 'Buradaki her mesaj gider ve yeni bir sohbet açılır.';

  @override
  String get devVoiceDisguised => 'Bu sohbette sesin gizleniyor';

  @override
  String get devChatOptions => 'Sohbet seçenekleri';

  @override
  String get requestsSomeoneNew => 'Yeni biri';

  @override
  String get nameTakenTitle => 'Bu kelimeleri başka biri kullanıyor';

  @override
  String get nameTakenLine => 'Buradaki biri bu kelimeleri bir istek, bir tanıştırma ya da bir gruptan, farklı bir anahtarla aldı ve kimse kontrol etmedi. Kelimeler kopyalanabilir. Bu bağlantı tanıdığın kişiden geldiyse kullan, sonra onunla güvenlik numarasını karşılaştır.';

  @override
  String get nameTakenChatLine => 'Bu kelimelerle olan sohbetin bir istek, bir tanıştırma ya da bir gruptan, farklı bir anahtarla geldi ve kimse kontrol etmedi. Kelimeler kopyalanabilir. Bu bağlantı tanıdığın kişiden geldiyse kullan: o sohbet silinir, güvenlik numarasını yenisinde karşılaştırırsın. Bağlantının nereden geldiğinden emin değil misin? Mevcut olanı tut.';

  @override
  String get nameTakenDeletedLine => 'Bu kelimelerle, farklı bir anahtarla çalışan bir sohbeti sildin. Bu bağlantı tanıdığın kişiden geldiyse kullan, sonra güvenlik numarasını onunla karşılaştır.';

  @override
  String get nameTakenTombLine => 'Bu kelimelerle olan birini, söylediği kişi olmadığı için bu telefondan kaldırdın. Bu bağlantı tanıdığın kişiden geldiyse kullan, sonra güvenlik numarasını onunla karşılaştır.';

  @override
  String get nameTakenTombLineDesk => 'Bu kelimelerle olan birini, söylediği kişi olmadığı için bu bilgisayardan kaldırdın. Bu bağlantı tanıdığın kişiden geldiyse kullan, sonra güvenlik numarasını onunla karşılaştır.';

  @override
  String get nameTakenUse => 'Bu bağlantıyı kullan';

  @override
  String get nameTakenKeep => 'Mevcut olanı tut';

  @override
  String get appYourOwnInvite => 'Bu senin kendi davetin. Bağlanmak için başka biriyle paylaş.';

  @override
  String appLinkNeedsUpdate(Object id) {
    return 'Birbirinizi eklemeden önce $id Kryfo\'yu güncellemeli.';
  }

  @override
  String appLinkWordsTaken(Object id) {
    return 'Burada zaten $id adıyla biri var, farklı bir anahtarla. Kimin kim olduğunu anlamak için güvenlik numarasını onunla karşılaştır. Hiçbir şey eklenmedi.';
  }

  @override
  String appLinkWordsVerified(Object id) {
    return '$id kişisini farklı bir anahtarla doğruladın. Hiçbir şey eklenmedi.';
  }

  @override
  String appTheyAreBlocked(Object id) {
    return '$id engellendi. Yeniden eklemek için Ayarlar’daki “Engellenenler”den engelini kaldır.';
  }

  @override
  String get notThemNumbersDiffer => 'Numaralar farklı';

  @override
  String get notThemLine => 'Numaralar gerçekten farklıysa, belki başka biri onun adını kullanıyor ya da aranıza giriyor.';

  @override
  String get notThemButton => 'Bu o değil';

  @override
  String get notThemSheetTitle => 'Bu kişi kaldırılsın ve anahtarı engellensin mi?';

  @override
  String get notThemSheetLine => 'Sohbet, mesajları ve dosyaları bu telefondan silinir. Üç kelimesini yeniden ancak senin eklediğin bir bağlantı ya da kod alır. Eklediğin kişiyle güvenlik numarasını karşılaştır.';

  @override
  String get notThemSheetLineDesk => 'Sohbet, mesajları ve dosyaları bu bilgisayardan silinir. Üç kelimesini yeniden ancak senin eklediğin bir bağlantı ya da kod alır. Eklediğin kişiyle güvenlik numarasını karşılaştır.';

  @override
  String get notThemRemove => 'Kaldır ve engelle';

  @override
  String get notThemDone => 'Kaldırıldı, anahtarı engellendi';

  @override
  String get groupAdminGoneLine => 'Yöneticisi bu telefondan kaldırıldı. Gruptaki değişiklikler artık sana ulaşmıyor.';

  @override
  String get groupAdminGoneLineDesk => 'Yöneticisi bu bilgisayardan kaldırıldı. Gruptaki değişiklikler artık sana ulaşmıyor.';

  @override
  String get blockedKey => 'Engellenen anahtar';

  @override
  String get appKeyBlocked => 'Bu anahtarı engelledin. Eklemek için Ayarlar’daki “Engellenenler”den engelini kaldır.';

  @override
  String get devLinkGone => 'Marios ile sohbeti sildin. Yenisini başlatmak için Ayarlar’da “Marios’a yaz”a dokun.';

  @override
  String lockTooManyTriesFor(Object left) {
    return 'Çok fazla deneme · $left';
  }

  @override
  String get gifBadge => 'GIF';

  @override
  String get gifPlay => 'GIF’i oynat';

  @override
  String get gifSentInside => 'Mesajının içinde gönderildi';

  @override
  String get gifOptInTitle => 'Gizlice GIF ara';

  @override
  String get gifOptInLead => 'GIF arama internete ihtiyaç duyar, bu yüzden sen isteyene kadar kapalı kalır.';

  @override
  String get gifOptInOverTor => 'Tor üzerinden aranır';

  @override
  String get gifOptInThroughKryfo => 'Kryfo üzerinden aranır';

  @override
  String get gifOptInAsksForYou => 'Kryfo’nun sunucusu GIF servisine senin yerine sorar. Servis seni asla görmez, sunucu da ne aradığının kaydını tutmaz.';

  @override
  String get gifOptInAsksForYouFast => 'Kryfo’nun sunucusu GIF servisine senin yerine sorar, böylece servis seni asla görmez. Hızlı’da sunucumuz arama sırasında IP adresini görür, ne onun ne de aradıklarının kaydını tutar.';

  @override
  String get gifOptInLikeAPhoto => 'GIF, bir fotoğraf gibi şifreli gider. Arkadaşının telefonu hiçbir şey indirmez.';

  @override
  String get gifOptInOffWhenever => 'İstediğin an kapat';

  @override
  String get gifOptInWhereToTurnOff => 'Ayarlar, Gizlilik, GIF arama. Telefonundaki GIF’ler onsuz da her zaman çalışır.';

  @override
  String get gifOptInWhereToTurnOffDesk => 'Ayarlar, Gizlilik, GIF arama. Bilgisayarındaki GIF’ler onsuz da her zaman çalışır.';

  @override
  String get gifTurnOn => 'GIF aramayı aç';

  @override
  String get gifNotNow => 'Şimdi değil';

  @override
  String gifAskOverTor(String brand) {
    return 'GIF arama, Tor üzerinden Kryfo’nun sunucusundan geçer. $brand seni asla görmez. Açılsın mı?';
  }

  @override
  String gifAskThroughKryfo(String brand) {
    return 'GIF arama doğrudan Kryfo’nun sunucusuna gider, sunucu Hızlı’da IP adresini görür. $brand seni asla görmez. Açılsın mı?';
  }

  @override
  String get gifAskTurnOn => 'Aç';

  @override
  String get gifSearchOff => 'GIF arama kapalı';

  @override
  String get gifSavedOnPhone => 'Telefonuna kaydedilen GIF’ler *Bu telefonda* sekmesinde.';

  @override
  String get gifSavedOnPhoneDesk => 'Bilgisayarına kaydedilen GIF’ler *Bu bilgisayarda* sekmesinde.';

  @override
  String get gifTab => 'GIF’ler';

  @override
  String get gifPhoneTab => 'Bu telefonda';

  @override
  String get gifPhoneTabDesk => 'Bu bilgisayarda';

  @override
  String get gifSearchHint => 'GIF ara';

  @override
  String get gifClear => 'Aramayı temizle';

  @override
  String get gifServiceNeverSeesYou => 'GIF servisi seni asla görmez';

  @override
  String get gifTrending => 'Gündemde';

  @override
  String get gifOffline => 'Tor hâlâ bağlanıyor. Hazır olunca GIF’ler gelir.';

  @override
  String get gifBusy => 'Şu an çok fazla arama var. Birazdan yeniden dene.';

  @override
  String get gifUnreachable => 'Kryfo’nun GIF servisine ulaşılamadı.';

  @override
  String get gifNothingFound => 'GIF bulunamadı. Başka kelimeler dene.';

  @override
  String get gifCouldNotLoadMore => 'Daha fazlası yüklenemedi';

  @override
  String get gifLoading => 'GIF’ler yükleniyor';

  @override
  String get gifCouldNotGet => 'Bu GIF alınamadı. Yeniden dene.';

  @override
  String gifPoweredBy(String brand) {
    return 'Powered by $brand';
  }

  @override
  String gifNeverSeesYou(String brand) {
    return 'Kryfo üzerinden arandı, $brand seni asla görmez.';
  }

  @override
  String gifTileA11y(String number) {
    return 'GIF $number';
  }

  @override
  String get gifPhoneLine => 'Bu telefonda kayıtlı GIF’ler. Hiçbir şey internete çıkmaz.';

  @override
  String get gifPhoneLineDesk => 'Bu bilgisayarda kayıtlı GIF’ler. Hiçbir şey internete çıkmaz.';

  @override
  String get gifPhoneChoose => 'GIF seç';

  @override
  String get settingsGifSearch => 'GIF arama';

  @override
  String get settingsGifSearchHint => 'Sen açana kadar kapalı. Kryfo’nun sunucusu senin için arar, böylece GIF servisi seni asla görmez.';

  @override
  String get shareChooseChat => 'Sohbet seç';

  @override
  String get shareNoChats => 'Henüz sohbet yok';

  @override
  String get shareNoOne => 'Paylaşılacak kimse yok';

  @override
  String get shareCheckPhoto => 'Bu fotoğrafı kontrol et';

  @override
  String get shareCheckVideo => 'Bu videoyu kontrol et';

  @override
  String get shareSendCleanLine => 'Gizli bilgileri önce silinir';

  @override
  String get shareCheckLine => 'İçinde ne olduğunu bu telefonda gör';

  @override
  String shareFileOverLimit(String max) {
    return 'Dosyalar en fazla $max olabilir. Bu daha büyük.';
  }

  @override
  String get shareSendFile => 'Bu dosya gönderilsin mi?';

  @override
  String shareSendFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bu $count dosya gönderilsin mi?',
    );
    return '$_temp0';
  }

  @override
  String sharePhotoTooBig(String size, String max) {
    return 'Bu fotoğraf $size. Kryfo fotoğrafları $max boyutuna kadar hazırlar.';
  }

  @override
  String sharePhotoOverLimit(String size, String max) {
    return 'Bu fotoğraf küçültülünce bile $size. Bu sohbette dosyalar en fazla $max olabilir.';
  }

  @override
  String get valveStillConnecting => 'Hâlâ bağlanıyor… Bağlantı geri gelir gelmez mesajların gidecek.';

  @override
  String get valveCouldNotReconnect => 'Kryfo yeniden bağlanamadı. Yeniden başlatmak bunu düzeltir, mesajların korunur.';

  @override
  String get valveRestartKryfo => 'Kryfo’yu yeniden başlat';

  @override
  String get updateAvailable => 'Güncelleme var';

  @override
  String updateReady(String version) {
    return 'Kryfo $version indirilmeye hazır';
  }

  @override
  String get settingsCheckForUpdates => 'Güncellemeleri denetle';

  @override
  String get settingsCheckForUpdatesHint => 'Günde bir kez Tor üzerinden en yeni sürümü kryfo.app’e sorar. Senin hakkında hiçbir şey göndermez.';

  @override
  String get settingsCheckNow => 'Şimdi denetle';

  @override
  String get settingsCheckNowBusy => 'Kontrol ediliyor…';

  @override
  String get updateOpenPage => 'İndirme sayfasını aç';

  @override
  String get updateNewest => 'En yeni Kryfo sende';

  @override
  String get updateCouldNotCheck => 'Denetlenemedi. Daha sonra tekrar dene.';

  @override
  String get voiceDisguiseHere => 'Burada sesimi gizle';

  @override
  String get chatBlockScreenshots => 'Ekran görüntüsünü engelle';

  @override
  String get chatShotsWhenTheyUpdate => 'Karşı taraf telefonda Kryfo\'nun son sürümünü kullanınca kullanılabilir';

  @override
  String get chatShotsWhenTheyUpdateDesk => 'Android için Kryfo\'da kullanılabilir';

  @override
  String get chatShotsBothPhones => 'Kryfo bu sohbetin ekran görüntüsünü ve ekran kaydını iki telefonda da engeller; birbirinizin mesajlarını kopyalamayı, iletmeyi ve kaydetmeyi de.';

  @override
  String get chatShotsBlocksBoth => 'İki telefonda da ekran görüntüsünü ve ekran kaydını engeller; birbirinizin mesajlarını kopyalamayı, iletmeyi ve kaydetmeyi de.';

  @override
  String get chatShotsBlockedHere => 'Kryfo bu sohbette ekran görüntüsünü engeller';

  @override
  String get chatShotsMenuNote => 'Bu sohbette onun mesajlarını kopyalamak, iletmek ve kaydetmek kapalı';

  @override
  String get chatShotsKeptOpen => 'Bu sohbette onun dosyalarını başka uygulamalarda açmak kapalı';

  @override
  String searchKeptMatches(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString sonuç · görmek için sohbeti aç',
      one: '$countString sonuç · görmek için sohbeti aç',
    );
    return '$_temp0';
  }

  @override
  String get savedKeptInChat => 'Ekran görüntüsünü engelleyen bir sohbetten · görmek için sohbeti aç';

  @override
  String get roomShotsMenuNote => 'Bu odada başkalarının mesajlarını kopyalamak, iletmek ve kaydetmek kapalı';

  @override
  String get roomShotsKeptOpen => 'Bu odada başkalarının dosyalarını başka uygulamalarda açmak kapalı';

  @override
  String get chatShotsYouTurnedOn => 'Ekran görüntüsü engelini açtın. Birbirinizin mesajlarını kopyalamak, iletmek ve kaydetmek de kapalı.';

  @override
  String get chatShotsYouTurnedOff => 'Ekran görüntüsü engelini kapattın';

  @override
  String get chatNowPostQuantum => 'Bu sohbetteki mesajlar artık kuantum sonrası şifreleme kullanıyor';

  @override
  String chatShotsTheyTurnedOn(String name) {
    return '$name ekran görüntüsü engelini açtı. Birbirinizin mesajlarını kopyalamak, iletmek ve kaydetmek de kapalı.';
  }

  @override
  String chatShotsTheyTurnedOff(String name) {
    return '$name ekran görüntüsü engelini kapattı';
  }

  @override
  String get roomShotsBlocked => 'Kryfo bu odanın ekran görüntüsünü ve ekran kaydını içindeki her telefonda engeller; başkalarının mesajlarını kopyalamayı, iletmeyi ve kaydetmeyi de.';

  @override
  String get roomShotsBlockedDesk => 'Bu odada birbirinizin mesajlarını kopyalamak, iletmek ve kaydetmek kapalı. Android için Kryfo ekran görüntüsünü ve ekran kaydını da engeller.';

  @override
  String get roomShotsAlwaysOn => 'Odada her zaman açık, içindeki her telefonda';

  @override
  String get roomShotsAlwaysOnDesk => 'Odada her zaman açık, Android için Kryfo\'da';

  @override
  String get homeShotsPerChat => 'Ekran görüntüsü engeli artık sohbet başına.';

  @override
  String get homeShotsTurnOnForAll => 'Tüm sohbetlerinde açılsın mı?';

  @override
  String get homeShotsTurnOn => 'Hepsinde aç';

  @override
  String get homeShotsLeaveOff => 'Kapalı kalsın';

  @override
  String get homeShotsTheySeeIt => 'Kryfo karşı telefonda da engeller; birbirinizin mesajlarını kopyalamak, iletmek ve kaydetmek de kapanır. Karşı taraf bunu senin açtığını görür.';

  @override
  String homeShotsTurnedOn(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kryfo artık $countString sohbette ekran görüntüsünü engelliyor',
      one: 'Kryfo artık $countString sohbette ekran görüntüsünü engelliyor',
    );
    return '$_temp0';
  }

  @override
  String get voiceDisguisedHere => 'Bu sohbette sesin gizleniyor';

  @override
  String get voiceSlideUpToLock => 'Kilitlemek için yukarı kaydır';

  @override
  String get voiceStopRecording => 'Kaydı durdur';

  @override
  String get voiceDeleteNote => 'Sesli notu sil';

  @override
  String get voiceDisguised => 'Gizli';

  @override
  String get voiceYourVoice => 'Kendi sesin';

  @override
  String get voiceDisguiseThisNote => 'Bu notta sesi gizle';

  @override
  String get voiceNotDisguised => 'Bu notta ses gizlenemedi, bu yüzden gönderilmedi';

  @override
  String get voiceNoRoom => 'Bu telefonda yeterli boş alan yok. Biraz yer aç ve tekrar dene.';

  @override
  String get voiceNoRoomDesk => 'Bu bilgisayarda yeterli boş alan yok. Biraz yer aç ve tekrar dene.';

  @override
  String get voiceNoRoomNotSent => 'Sesi gizlemek için yeterli boş alan yoktu, bu yüzden not gönderilmedi';

  @override
  String get voiceDisguising => 'Ses gizleniyor';

  @override
  String get voiceLockedNotSent => 'Sesli mesajın gitmeden önce Kryfo kilitlendi, bu yüzden gönderilmedi';

  @override
  String get voiceNotSent => 'Sesli mesajın gönderilmedi';

  @override
  String get settingsDisguiseByDefault => 'Sesimi varsayılan olarak gizle';

  @override
  String get settingsDisguiseByDefaultHint => 'Her sohbet bunu kendi menüsünden değiştirebilir';

  @override
  String get fileInstallerLine => 'Bu bir uygulama yükleyicisi. Uygulamaları yalnızca güvendiğin kişilerden yükle.';

  @override
  String get fileAppInstaller => 'Uygulama yükleyicisi';

  @override
  String get fileSaveToDevice => 'Cihaza kaydet';

  @override
  String get fileOpenHint => 'Başka bir uygulamada açılır';

  @override
  String get fileSaved => 'Kaydedildi';

  @override
  String fileSavedIn(String place) {
    return 'Kaydedildi: $place';
  }

  @override
  String get fileSavedUnchecked => 'Kaydedildi ama Kryfo kopyayı kontrol edemedi';

  @override
  String get fileNotSaved => 'Dosya kaydedilemedi';

  @override
  String get fileNotSavedNoSpace => 'Kaydedilmedi: orada yeterli alan yok';

  @override
  String fileTooBig(String size, String max) {
    return 'Bu dosya $size. Dosyalar en fazla $max olabilir.';
  }

  @override
  String get fileGoesAsItIs => 'Bu dosya olduğu gibi gider. Kryfo fotoğrafları, videoları, PDF, Office ve OpenDocument dosyalarını ve sesi temizler.';

  @override
  String get fileSomeGoAsTheyAre => 'Fotoğraflar, videolar, belgeler ve ses temizlenir. Diğer dosyalar olduğu gibi gönderilir.';

  @override
  String get voiceStoppedAtLimit => 'Sesli mesajlar 30 dakikada durur. Dinle, sonra gönder.';

  @override
  String get gettingMessagesHelperBody => 'Sunucusu IP adresini ve mesajların ne zaman geldiğini görür.\nİçeriğini asla. Anında ve hafif.';

  @override
  String get gettingMessagesHelperUseOnion => 'Özel’e geç';

  @override
  String get gettingMessagesHelperSetUp => 'Kur';

  @override
  String get gettingMessagesHelperNote => 'Araya sahte uyandırmalar karışır; bu, yardımcının sunucusunun gerçek mesajların ne zaman geldiğini anlamasını zorlaştırır. Kendi yardımcı sunucun, adresini aktarıcımıza bildirir. Gizli sohbetler, ilk birkaçından sonraki odalar ve ara sıra, aşağı yukarı beş ayda bir ay, sıradan bir kişi, Kryfo’nun yine de 15 dakikada bir yaptığı kontrolü bekler.';

  @override
  String get gettingMessagesHelperOnionOnly => 'Özel gerekir';

  @override
  String get gettingMessagesHelperChecking => 'Kontrol ediliyor…';

  @override
  String get gettingMessagesHelperRelayNotYet => 'Aktarıcımız bunu henüz sunmuyor';

  @override
  String get helperSheetNeedTitle => 'Bir yardımcı uygulama gerekiyor';

  @override
  String get helperSheetNeedLine => 'Yardımcı uygulama tüm uygulamaların için tek bir hafif bağlantı tutar ve bir şey geldiğinde Kryfo’yu uyandırır. Her UnifiedPush yardımcısı olur, ntfy iyi bir başlangıç.';

  @override
  String get helperSheetGetNtfy => 'ntfy’yi indir';

  @override
  String get helperSheetOtherApps => 'Diğer yardımcı uygulamalar';

  @override
  String get helperSheetPickTitle => 'Bir yardımcı uygulama seç';

  @override
  String get helperSheetPickLine => 'Kryfo ondan yalnızca uygulamayı uyandırmasını ister. Mesajların asla onun üzerinden geçmez.';

  @override
  String helperSheetSetUp(Object name) {
    return '$name hazır';
  }

  @override
  String helperSheetNoAnswer(Object name) {
    return '$name yanıt vermedi. Tekrar dene.';
  }

  @override
  String get homeHelperGoneTitle => 'Yardımcı uygulaman artık yok';

  @override
  String get homeHelperGoneLine => 'Kryfo, başka bir yol seçene kadar 15 dakikada bir kontrol eder.';

  @override
  String get homeHelperGoneChoose => 'Başka yol seç';

  @override
  String get homeHelperRelayTitle => 'Aktarıcı artık Kryfo’yu uyandırmıyor';

  @override
  String get gettingMessagesHelperRefused => 'Aktarıcımız şu an bu telefonun bazı kayıtlarını almıyor. O sohbetler 15 dakikada bir yapılan kontrolle gelir ve Kryfo denemeye devam eder. Başka bir yardımcı uygulama ya da sunucu seçmek de işe yarayabilir.';

  @override
  String albumLabel(Object count) {
    return 'Albüm, $count öğe';
  }

  @override
  String albumCounter(Object at, Object total) {
    return '$at/$total';
  }

  @override
  String albumMore(Object count) {
    return '$count tane daha';
  }

  @override
  String get albumOnItsWay => 'Yolda';

  @override
  String get albumQuoted => 'Albüm';

  @override
  String get albumUnsendTitle => 'Bu albüm geri çekilsin mi?';

  @override
  String get mediaSendAddMore => 'Daha fazla ekle';

  @override
  String get mediaSendRemove => 'Kaldır';

  @override
  String get mediaSendProtect => 'Ekran görüntüsüne karşı koru';

  @override
  String get mediaSendProtectedOn => 'Korumalı · ekran görüntüsü engellendi';

  @override
  String mediaSendUpTo(Object count) {
    return 'Bir seferde en fazla $count';
  }

  @override
  String get mediaSendVideo => 'Video gönder';

  @override
  String get requestSenderMediaLater => 'Fotoğraflar ve dosyalar seni kabul ettikten sonra açılır, ikiniz de güvende olun diye.';

  @override
  String get requestReceiverMediaLater => 'Fotoğraflar ve dosyalar onu kabul ettikten sonra açılır, güvende kal diye.';

  @override
  String get groupEndedYou => 'Bu grubu sonlandırdın';

  @override
  String groupEndedBy(Object name) {
    return '$name bu grubu sonlandırdı';
  }

  @override
  String get groupEndedBar => 'Bu grup sonlandı';

  @override
  String get groupInfoEndGroup => 'Grubu sonlandır';

  @override
  String get groupInfoEndThisGroup => 'Bu grup herkes için sonlandırılsın mı?';

  @override
  String get groupInfoEndGroupLine => 'Herkes için silinir: mesajları ve medyası, güncellemeyi almış her üyenin telefonundan kaldırılır.';

  @override
  String get groupInfoEndGroupLineDesk => 'Herkes için silinir: mesajları ve medyası, güncellemeyi almış her üyenin cihazından kaldırılır.';

  @override
  String get groupInfoDeleteGroup => 'Grubu sil';

  @override
  String get groupInfoDeleteThisGroup => 'Bu grup silinsin mi?';

  @override
  String get groupInfoDeleteGroupLine => 'Sonlanan grup sohbet listenden kalkar.';

  @override
  String get groupEndedOldNotice => 'Bu grubu sonlandırdım, artık kimse buraya mesaj gönderemez. Sonlandığını görmek için Kryfo\'yu güncelle.';

  @override
  String get groupInfoEndGroupDetail => 'Kryfo onu, güncellemeyi almış her üyenin telefonundan kaldırır.';

  @override
  String get groupInfoEndGroupDetailDesk => 'Kryfo onu, güncellemeyi almış her üyenin cihazından kaldırır.';

  @override
  String get translateAction => 'Çevir';

  @override
  String get translateShowOriginal => 'Orijinali göster';

  @override
  String translateBarTo(Object language) {
    return 'Çevir · $language';
  }

  @override
  String get translateBarMore => 'Çeviri seçenekleri';

  @override
  String translateBarNever(Object language) {
    return 'Bir daha önerme · $language';
  }

  @override
  String get translateBarHide => 'Bu sohbette gizle';

  @override
  String get translateWorking => 'Çevriliyor…';

  @override
  String get translateFailed => 'Çevrilemedi';

  @override
  String translateNotAvailable(String language) {
    return '$language için çeviri henüz yok';
  }

  @override
  String translateFrom(Object language) {
    return 'Çeviri · $language';
  }

  @override
  String get translateViaEnglish => 'İngilizce üzerinden çevrildi';

  @override
  String get translateLangZh => 'Çince';

  @override
  String translatePackTitle(Object language) {
    return 'Bu telefonda çeviri: $language';
  }

  @override
  String translatePackTitleDesk(Object language) {
    return 'Bu bilgisayarda çeviri: $language';
  }

  @override
  String translatePackLine(Object language, Object size) {
    return 'Mesajlar bu telefonda çevrilir ve telefondan hiç çıkmaz. Bunun için yaklaşık $size boyutundaki $language dil paketi gerekir ve Tor üzerinden bir kez indirilir.';
  }

  @override
  String translatePackLineDesk(Object language, Object size) {
    return 'Mesajlar bu bilgisayarda çevrilir ve bilgisayardan hiç çıkmaz. Bunun için yaklaşık $size boyutundaki $language dil paketi gerekir ve Tor üzerinden bir kez indirilir.';
  }

  @override
  String translatePackLineFast(Object language, Object size) {
    return 'Mesajlar bu telefonda çevrilir ve telefondan hiç çıkmaz. Bunun için yaklaşık $size boyutundaki $language dil paketi gerekir ve sunucumuzdan bir kez indirilir.';
  }

  @override
  String translatePackLineFastDesk(Object language, Object size) {
    return 'Mesajlar bu bilgisayarda çevrilir ve bilgisayardan hiç çıkmaz. Bunun için yaklaşık $size boyutundaki $language dil paketi gerekir ve sunucumuzdan bir kez indirilir.';
  }

  @override
  String get translatePackNoLib => 'Çeviri bu telefonda çalışmıyor.';

  @override
  String get translatePackNoLibDesk => 'Çeviri bu bilgisayarda çalışmıyor.';

  @override
  String translateDownload(Object size) {
    return 'İndir · yaklaşık $size';
  }

  @override
  String get translateDownloadAnyway => 'Yine de şimdi indir';

  @override
  String get translateResume => 'İndirmeye devam et';

  @override
  String translateProgress(Object done, Object total) {
    return '$done / $total';
  }

  @override
  String get translateFinishing => 'Dosyalar kontrol ediliyor…';

  @override
  String translateInstalled(Object size) {
    return 'Bu telefonda · $size';
  }

  @override
  String translateInstalledDesk(Object size) {
    return 'Bu bilgisayarda · $size';
  }

  @override
  String get translateNeedsWifi => '“Yalnızca Wi-Fi” açık ve bu telefon Wi-Fi\'ye bağlı değil.';

  @override
  String get translateNeedsWifiDesk => '“Yalnızca Wi-Fi” açık ve bu bilgisayar Wi-Fi\'ye bağlı değil.';

  @override
  String get translateFailNoTor => 'Tor henüz bağlanmadı. Bağlanınca tekrar dene.';

  @override
  String get translateFailNetwork => 'İndirme durdu. Tekrar dene, kaldığı yerden devam eder.';

  @override
  String get translateFailBadFile => 'Bir dosya Kryfo\'nun beklediğiyle eşleşmedi ve silindi. Tekrar dene.';

  @override
  String get translateFailNoEngine => 'Bu telefona dil paketi indirilemiyor.';

  @override
  String get translateFailNoEngineDesk => 'Bu bilgisayara dil paketi indirilemiyor.';

  @override
  String translatePaused(Object size) {
    return 'Duraklatıldı · şimdiye kadar $size';
  }

  @override
  String get translateSettingsTitle => 'Çeviri';

  @override
  String get translateSettingsRow => 'Mesajları çevir';

  @override
  String get translateSettingsHint => 'Bu telefonda, asla bir sunucuda değil';

  @override
  String get translateSettingsHintDesk => 'Bu bilgisayarda, asla bir sunucuda değil';

  @override
  String get translatePacksSection => 'Dil paketleri';

  @override
  String translateNotDownloaded(Object size) {
    return 'İndirilmedi · yaklaşık $size';
  }

  @override
  String get translateDownloading => 'Tor üzerinden iniyor';

  @override
  String get translateDownloadingFast => 'İndiriliyor...';

  @override
  String get translateLanguagesSection => 'Diller';

  @override
  String get translateMyLanguages => 'Okuduğum diller';

  @override
  String get translateMyLanguagesHint => 'Bu dillerdeki mesajlar için çeviri önerilmez.';

  @override
  String get translateInto => 'Çeviri dili';

  @override
  String get translateAppLanguage => 'Uygulamanın dili';

  @override
  String get translateBehaviourSection => 'İndirmeler ve sohbetler';

  @override
  String get translateAutoDefault => 'Sohbetleri otomatik çevir';

  @override
  String get translateAutoDefaultHint => 'Kendin ayarlamadığın sohbetler için. Her sohbet bunu açıp kapatabilir.';

  @override
  String get translateWifiOnly => 'Paketleri yalnızca Wi-Fi ile indir';

  @override
  String get translatePrivacyTitle => 'Gizli kalanlar';

  @override
  String get translatePrivacyNote => 'Çeviri bu telefonda yapılır. Hiçbir mesaj çevrilmek için bir yere gönderilmez. Bir paketi indirmek sunucuya hangi paket olduğunu söyler. İndirme Tor üzerinden yapılır, bu yüzden sunucu kimin istediğini bilmez.';

  @override
  String get translatePrivacyNoteDesk => 'Çeviri bu bilgisayarda yapılır. Hiçbir mesaj çevrilmek için bir yere gönderilmez. Bir paketi indirmek sunucuya hangi paket olduğunu söyler. İndirme Tor üzerinden yapılır, bu yüzden sunucu kimin istediğini bilmez.';

  @override
  String get translatePrivacyNoteFast => 'Çeviri bu telefonda yapılır. Hiçbir mesaj çevrilmek için bir yere gönderilmez. Bir paketi indirmek sunucuya hangi paket olduğunu söyler. Hızlı’da doğrudan sunucumuzdan gelir. Hangi paket olduğunu görürüz ve hiçbir kayıt tutmayız.';

  @override
  String get translatePrivacyNoteFastDesk => 'Çeviri bu bilgisayarda yapılır. Hiçbir mesaj çevrilmek için bir yere gönderilmez. Bir paketi indirmek sunucuya hangi paket olduğunu söyler. Hızlı’da doğrudan sunucumuzdan gelir. Hangi paket olduğunu görürüz ve hiçbir kayıt tutmayız.';

  @override
  String get translateAutoInChat => 'Otomatik çevir';

  @override
  String get translateAutoInChatHint => 'Başka dillerdeki mesajlar çevrilmiş görünür. Orijinali bir dokunuş uzakta.';

  @override
  String get translateAlwaysChat => 'Bu sohbeti her zaman çevir';

  @override
  String translateNeverDone(Object language) {
    return 'Mesajlar olduğu gibi kalır · $language';
  }

  @override
  String get translateUndo => 'Geri al';

  @override
  String get translateNeverSection => 'Hiç önerilmeyenler';

  @override
  String get translateOfferAllAgain => 'Tümünü yeniden öner';

  @override
  String get translateOfferAgain => 'Yeniden öner';

  @override
  String get translateOnHint => 'Başka dillerdeki mesajların altında sunulur';

  @override
  String get translatePrivacyKept => 'Çeviriler bu telefonda sohbetleriyle birlikte şifreli tutulur ve sohbetle birlikte silinir.';

  @override
  String get translatePrivacyKeptDesk => 'Çeviriler bu bilgisayarda sohbetleriyle birlikte şifreli tutulur ve sohbetle birlikte silinir.';

  @override
  String get translateOffDeletes => 'Kapatınca kayıtlı çeviriler silinir.';

  @override
  String get bridgesNoneUntilOnion => 'Onion açılana kadar yok';

  @override
  String get bridgesRelayThisNetworkSees => 'Hızlı, Tor’un engellendiği yerden geçer ama bu ağ Kryfo’ya bağlandığını görebilir.';

  @override
  String get settingsLicences => 'Lisanslar';

  @override
  String get settingsLicencesValue => 'Kryfo neyle yapıldı';

  @override
  String get licencesKryfoLine => 'Kryfo, GNU Genel Kamu Lisansı sürüm 3 veya sonrası altında özgür bir yazılımdır. Kodunu herkes okuyabilir, değiştirebilir ve paylaşabilir.';

  @override
  String get licencesSourceCode => 'Kaynak kodu';

  @override
  String get licencesSignalTitle => 'Signal protokolü';

  @override
  String licencesSignalLine(String version) {
    return 'Kryfo, Signal\'in yaptığı libsignal $version sürümünü GNU Affero Genel Kamu Lisansı sürüm 3 altında içerir. Kaynak kodu github.com/signalapp/libsignal adresinde ve her Kryfo sürümünün yanında bulunur.';
  }

  @override
  String get licencesAgplText => 'GNU AGPL 3.0, tam metin';

  @override
  String get licencesSignalSource => 'libsignal kaynak kodu';

  @override
  String get licencesParts => 'Açık kaynak parçalar';

  @override
  String get licencesInSignal => 'Signal kitaplığında';

  @override
  String get licencesInApp => 'Uygulamada';

  @override
  String licencesPartCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString parça',
    );
    return '$_temp0';
  }

  @override
  String get licencesGplText => 'GNU GPL 3.0, tam metin';

  @override
  String get licencesInEngine => 'Ağ motorunda';

  @override
  String get licencesLoadFailed => 'Yüklenemedi';

  @override
  String get licencesInVoice => 'Ses yazıya dökmede';

  @override
  String get licencesInTranslation => 'Mesaj çevirisinde';

  @override
  String get settingsCopyLinkHint => 'Bağlantıyı kopyala';

  @override
  String get motionNoRelayYet => 'HENÜZ AKTARICI YOK';

  @override
  String get motionTheRouteIsUp => 'Rota kuruldu';

  @override
  String get motionMessagesGoOnceARelay => 'Bir aktarıcı bu rota üzerinden yanıt verir vermez mesajlar gider.';

  @override
  String get motionOffline => 'ÇEVRİMDIŞI';

  @override
  String get motionNoNetwork => 'Ağ yok';

  @override
  String get motionTorPicksUpAgain => 'Ağ olmadan hiçbir şey gitmez. Ağ geri gelince Tor kaldığı yerden devam eder.';

  @override
  String deliveryModeStateLast(String state, Object last) {
    return '$state · $last';
  }

  @override
  String homeWaitingState(int count, String state) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bekliyor · $state',
      one: '$count bekliyor · $state',
    );
    return '$_temp0';
  }

  @override
  String get settingsIconAndNotifications => 'Simge ve bildirimler';

  @override
  String iconSettingsValue(String icon) {
    return '$icon, sade bildirimler';
  }

  @override
  String get iconSectionTitle => 'Uygulama simgesi';

  @override
  String get iconHint => 'Ana ekranın ve uygulama listen Kryfo yerine bu simgeyi ve adı gösterir.';

  @override
  String get iconHintKryfo => 'Ana ekranın ve uygulama listen için sıradan bir simge ve ad seç.';

  @override
  String get iconWhatChanges => 'Bu neyi değiştirir';

  @override
  String iconConfirmTitle(String name) {
    return 'Simge $name olarak değişsin mi?';
  }

  @override
  String iconConfirmLine(String name) {
    return 'Kryfo kapanıp yeniden açılır. Simge ana ekrandan kalkarsa uygulamalarında $name simgesini bul ve yeniden yerleştir.';
  }

  @override
  String get iconConfirmButton => 'Simgeyi değiştir';

  @override
  String get iconNoPinLine => 'Ona dokunan Kryfo’yu görür. Uygulamaya PIN koyarsan onun yerine PIN tuş takımını görür.';

  @override
  String get iconSetPin => 'PIN belirle';

  @override
  String iconChanged(String name) {
    return 'Simge $name olarak değişti';
  }

  @override
  String iconPreviewLabel(String name) {
    return 'Ana ekranın $name gösterecek';
  }

  @override
  String iconButtonLabel(String name) {
    return '$name, uygulama simgesi';
  }

  @override
  String get notifShowAll => 'Ad ve mesaj';

  @override
  String get notifShowNew => 'Yalnızca “Yeni mesaj”';

  @override
  String get notifShowPlain => 'Sade';

  @override
  String get notifPlainHint => 'Ad yok, mesaj yok, Kryfo renkleri yok. Nötr bir simge ve tek satır.';

  @override
  String get notifPlainLine => 'Yeni bir şey var';

  @override
  String get notifPlainChannel => 'Uyarılar';

  @override
  String get notifHeaderLimit => 'Her bildirimin en üstünde yine Kryfo yazar. Android bir uygulamanın bunu değiştirmesine izin vermez.';

  @override
  String get gettingMessagesWhatShows => 'Bildirimler ne gösterir';

  @override
  String get iconSheetChangesTitle => 'Neler değişir';

  @override
  String get iconSheetChanges => 'Ana ekranındaki ve uygulama listendeki simge ve ad, paylaşma menüsü ve açık uygulamalar ekranı. Sade ile bildirimlerin gösterdikleri de.';

  @override
  String get iconSheetStaysTitle => 'Ne Kryfo olarak kalır';

  @override
  String get iconSheetStays => 'Her bildirimin üst satırı, telefonunun ayarlar ve pil sayfaları, uygulama mağazası ve biri açtığında Kryfo’nun kendisi.';

  @override
  String get iconSheetGlance => 'Ana ekranına bir göz atmaya dayanır. Telefonunun ayarlarına bakan birinden Kryfo’yu gizlemez.';

  @override
  String get iconSheetPrivateSpace => 'Telefonunun uygulamaları gizlemek için kendi yolu olabilir: ayarlarındaki özel alan.';

  @override
  String get iconSheetSecureFolder => 'Telefonunun uygulamaları gizlemek için kendi yolu olabilir: ayarlarındaki Güvenli Klasör.';

  @override
  String get iconSheetXiaomi => 'Telefonunun uygulamaları gizlemek için kendi yolu olabilir: ayarlarındaki gizli uygulamalar.';

  @override
  String get androidIconNotes => 'Notlar';

  @override
  String get androidIconWeather => 'Hava durumu';

  @override
  String get androidIconTasks => 'Görevler';

  @override
  String get androidIconNews => 'Haberler';

  @override
  String get androidServiceTitlePlain => 'Etkin';

  @override
  String get lockStateUnlockPlain => 'Kilidi aç';

  @override
  String get iconSheetSaves => 'Sade bir simge açıkken yeni fotoğraflar, videolar ve dosyalar telefonunun olağan klasörlerine sıradan adlarla kaydedilir. Daha önce kaydedilenler olduğu yerde kalır.';

  @override
  String get deliveryModeGooglePush => 'Google bildirimi';

  @override
  String get deliveryModeGoogle => 'Google';

  @override
  String get notificationsLead => 'Yeni mesajlar bu telefona nasıl ulaşır, nasıl ses verir ve ne gösterir. İstediğin zaman değiştirebilirsin.';

  @override
  String get notificationsLeadDesk => 'Yeni mesajlar bu bilgisayara nasıl ulaşır, nasıl ses verir ve ne gösterir. İstediğin zaman değiştirebilirsin.';

  @override
  String get notificationsHowTheyReachYou => 'Mesajlar sana nasıl ulaşır';

  @override
  String get notificationsRecommended => 'Önerilen';

  @override
  String get notificationsGoogleBody => 'Google telefonunun ne zaman uyandığını görür.\nKimin yazdığını ya da ne yazıldığını asla.\nAnında ve pili yormaz.';

  @override
  String get notificationsGoogleOnFast => 'Hızlı’da sunucularımız telefonunu uyandırırken IP adresini görür, ama onu asla saklamayız.';

  @override
  String get notificationsGoogleStarting => 'Açılıyor…';

  @override
  String get notificationsGoogleNoStart => 'Google bildirimi başlatılamadı. Bağlantıyı kontrol edip yeniden dene.';

  @override
  String get notificationsGoogleNote => 'Araya sahte uyandırmalar karışır; bu, Google’ın gerçek mesajların ne zaman geldiğini anlamasını zorlaştırır. Aktarıcımız yalnızca birbirine bağlayamadığı adresleri saklar. Bildirim hizmeti ikinci sunucumuzda çalışır. İki sunucu birlikte onları, Google’ın yardımıyla Google hesabına kadar, bağlayabilir. Birine el koymak yetmez, ama ikisini de biz işletiyoruz, yani biz bağlayabiliriz. Bu senin için önemliyse başka bir yol seç. Gizli sohbetler, ilk birkaçından sonraki odalar ve ara sıra, aşağı yukarı beş ayda bir ay, sıradan bir kişi, Kryfo’nun yine de 15 dakikada bir yaptığı kontrolü bekler.';

  @override
  String get notificationsGoogleRefused => 'Aktarıcımız şu an bu telefonun bazı kayıtlarını almıyor. O sohbetler 15 dakikada bir yapılan kontrolle gelir ve Kryfo denemeye devam eder.';

  @override
  String get notificationsSoundAndVibration => 'Ses ve titreşim';

  @override
  String get notificationsSoundHint => 'Android’in kendi ayarlarında';

  @override
  String get notificationsEachShows => 'Her bildirim gösterir';

  @override
  String get notificationsBatteryTips => 'Pil ipuçları';

  @override
  String get notificationsBatteryAllowed => 'İzin verildi';

  @override
  String get notificationsBatteryNotYet => 'İzin verilmedi';

  @override
  String get notificationsMakerSwitch => 'Telefon üreticinin anahtarı';

  @override
  String get onboardingHowYourMessages => 'Mesajların nasıl *yol aldığı*.';

  @override
  String get onboardingRouteLead => 'Bunu istediğin zaman Ayarlar’dan değiştirebilirsin.';

  @override
  String get onboardingRoutePrivateCost => 'Tor üzerinden. Bir mesaj birkaç saniye sürer.';

  @override
  String get onboardingRoutePrivateGain => 'IP adresini kimse öğrenmez, sunucularımız bile.';

  @override
  String get onboardingRouteFastCost => 'Bağlıyken sunucularımız IP adresini görür.\nAğın Kryfo kullandığını görebilir.';

  @override
  String get onboardingRouteFastGain => 'Tor’u atlar: daha hızlı ve pili daha az yorar.';

  @override
  String get onboardingRouteBlockedLead => 'Kryfo Tor’da kalır, gerekirse bir köprü üzerinden.\nİhtiyacın olursa Hızlı, Ayarlar’da.';

  @override
  String get onboardingRouteBlockedGain => 'Engelleri aşmanın yolunu kendisi bulur.';

  @override
  String get onboardingDeliveryHeadline => 'Mesajlar ne zaman *gelir*.';

  @override
  String get onboardingDeliveryLead => 'Bunu istediğin zaman Bildirimler’den değiştirebilirsin.';

  @override
  String get homeGoogleTitle => 'Google bildirimi geldi';

  @override
  String get homeGoogleLine => 'Anında ve pili yormaz. Google telefonunun ne zaman uyandırıldığını görebilir, kimin yazdığını ya da ne yazıldığını asla.';

  @override
  String get homeGoogleUse => 'Kullan';

  @override
  String get homeGoogleOn => 'Google bildirimi açık';

  @override
  String get homeGoogleGoneTitle => 'Google bildirimi kullanılamıyor';

  @override
  String get appNotificationsLink => 'Bildirimler →';

  @override
  String devGooglePushes(int got, int low) {
    return 'Google bildirimleri $got · düşürülen $low';
  }

  @override
  String get passFieldLabel => 'Parola ifadesi';

  @override
  String get padUseLetters => 'Harf kullan';

  @override
  String get padUseDigits => 'Rakam kullan';

  @override
  String get passWeak => 'Zayıf';

  @override
  String get passFair => 'Orta';

  @override
  String get passStrong => 'Güçlü';

  @override
  String passStrengthIs(Object level) {
    return 'Güç: $level';
  }

  @override
  String get lockKeyBusy => 'Telefonun güvenlik çipi şu an meşgul. Birazdan yeniden dene.';

  @override
  String get lockKeyLocked => 'Telefonunun kilidini bir kez kendi PIN’iyle aç, sonra yeniden dene.';

  @override
  String get lockKeyWaiting => 'Telefonun güvenlik çipi hâlâ denetliyor';

  @override
  String get lockKeyLost => 'Bu telefon PIN’lerini denetleyen anahtarı kaybetti, bu yüzden bazı PIN’ler açmayabilir. Kryfo sıfırlanıp bir yedek geri yüklenebilir.';

  @override
  String get lockKeyReset => 'Kryfo’yu sıfırla';

  @override
  String get lockKeyResetTitle => 'Kryfo sıfırlansın mı?';

  @override
  String get lockKeyResetLine => 'Bu telefondaki Kryfo’da ne varsa silinir ve Kryfo kapanır. Sonra bir yedeği geri yükleyebilirsin. Gizli sohbetler yalnızca açıkken alınmış bir yedekten geri gelir.';

  @override
  String get lockKeyResetSureTitle => 'Bu geri alınamaz';

  @override
  String get lockKeyResetSureLine => 'Bu telefondaki Kryfo’nun tüm sohbetleri, anahtarları ve ayarları şimdi silinir.';

  @override
  String get lockKeyResetSure => 'Her şeyi sil';

  @override
  String get flowVaultPassLine => 'En az 12 karakter. Telefonun klavyesi yazdığını görür, bu yüzden kelime öğrenmeyen ve eşitlemeyen bir klavye kullan.';

  @override
  String get flowVaultPassLineDesk => 'En az 12 karakter. Başka hiçbir yerde kullanmadığın birini seç.';

  @override
  String get flowVaultPassAgain => 'Aynı parola ifadesi bir kez daha';

  @override
  String get cardTitle => 'Güvenlik güncellemesini tamamla';

  @override
  String get cardLine => 'Başka PIN’ler kullanıyorsan her birini burada bir kez yaz.';

  @override
  String get cardType => 'PIN yaz';

  @override
  String get cardAnswer => 'Tamam. Bir tane daha yaz ya da bitince Bitti’ye dokun.';

  @override
  String get keyLine => 'PIN’lerin yalnızca bu telefonda çalışır. Telefon onları denetleyen anahtarı bir gün kaybederse Kryfo’yu sıfırlayıp bir yedeği geri yüklemen gerekir. Gizli sohbetler yalnızca açıkken alınmış bir yedekten geri gelir.';

  @override
  String get keyLineUnlocked => 'PIN’lerin yalnızca bu telefonda ve yalnızca telefonun kilidi açıkken çalışır. Telefon onları denetleyen anahtarı bir gün kaybederse Kryfo’yu sıfırlayıp bir yedeği geri yüklemen gerekir. Gizli sohbetler yalnızca açıkken alınmış bir yedekten geri gelir.';

  @override
  String get keyLineScreenLock => 'Telefonuna bir ekran kilidi koy ki bu koruma telefon kilitliyken de sürsün.';

  @override
  String get fileServerTryLater => 'Dosya sunucusu şu an dolu. Biraz sonra tekrar dene.';

  @override
  String fileTooBigUntilUpdate(String size, String max) {
    return 'Bu dosya $size. Herkes Kryfo\'yu güncelleyene kadar bu sohbette dosyalar en fazla $max olabilir.';
  }

  @override
  String fileOverUntilUpdate(String max) {
    return 'Herkes Kryfo\'yu güncelleyene kadar bu sohbette dosyalar en fazla $max olabilir. Bu daha büyük.';
  }

  @override
  String get fileDayLimit => 'Bugün çok sayıda büyük dosya gönderdin. Yarın tekrar dene.';

  @override
  String get groupShotsBlocksAll => 'Bu gruptaki her telefonda ekran görüntüsünü ve ekran kaydını engeller; birbirinizin mesajlarını kopyalamayı, iletmeyi ve kaydetmeyi de.';

  @override
  String get groupShotsBlocksAllDesk => 'Burada birbirinizin mesajlarını kopyalamayı, iletmeyi ve kaydetmeyi kapatır. Android için Kryfo ekran görüntüsünü ve ekran kaydını da engeller.';

  @override
  String get groupShotsStartsWhenAll => 'Buradaki herkesin cihazında ekran görüntüsünü engelleyebilmesi bekleniyor';

  @override
  String get groupShotsOnForAll => 'Buradaki herkes için açık';

  @override
  String get groupShotsOnForAllDesk => 'Android için Kryfo\'da açık';

  @override
  String get groupShotsOffAdminOnly => 'Kapalı. Bunu yalnızca yönetici değiştirebilir';

  @override
  String get groupShotsWaitAdminOnly => 'Buradaki herkesin cihazında ekran görüntüsünü engelleyebilmesi bekleniyor. Bunu yalnızca yönetici değiştirebilir';

  @override
  String get groupShotsOnAdminOnly => 'Buradaki herkes için açık. Bunu yalnızca yönetici değiştirebilir';

  @override
  String get groupShotsOnAdminOnlyDesk => 'Android için Kryfo\'da açık. Bunu yalnızca yönetici değiştirebilir';

  @override
  String groupShotsWaitingFor(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString kişi bekleniyor',
      one: '$countString kişi bekleniyor',
    );
    return '$_temp0';
  }

  @override
  String get groupShotsWaitingTitle => 'Henüz kapsanmıyor';

  @override
  String get groupShotsWaitingHint => 'Bu kişilerin cihazları ekran görüntüsünü engelleyebildiğinde ekran görüntüsü engeli herkesi kapsar. Gruptan çıkarmak için birine dokun.';

  @override
  String get groupShotsNeedsUpdate => 'Cihazında henüz ekran görüntüsünü engelleyemiyor veya o zamandan beri çevrim içi olmadı';

  @override
  String get groupShotsBlockedByYou => 'Senin engellediğin';

  @override
  String get groupShotsYouTurnedOnWait => 'Ekran görüntüsü engelini açtın. Buradaki herkes cihazında ekran görüntüsünü engelleyebildiğinde herkesi kapsar.';

  @override
  String groupShotsTheyTurnedOnWait(String name) {
    return '$name ekran görüntüsü engelini açtı. Buradaki herkes cihazında ekran görüntüsünü engelleyebildiğinde herkesi kapsar.';
  }

  @override
  String get groupShotsStarted => 'Ekran görüntüsü engeli buradaki herkes için açık. Birbirinizin mesajlarını kopyalamak, iletmek ve kaydetmek de kapalı.';

  @override
  String get groupShotsStartedDesk => 'Ekran görüntüsü engeli Android için Kryfo\'da açık. Birbirinizin mesajlarını kopyalamak, iletmek ve kaydetmek de kapalı.';

  @override
  String get groupShotsPaused => 'Buradaki biri cihazında henüz ekran görüntüsünü engelleyemiyor. Engelleyebildiğinde yine herkesi kapsar.';

  @override
  String get groupShotsCantYet => 'Henüz ekran görüntüsünü engelleyemiyor';

  @override
  String get groupShotsAddTitle => 'Yine de eklensin mi?';

  @override
  String get groupShotsAddPauses => 'Ekran görüntüsü engeli, bu kişiler cihazlarında engelleyebilene kadar buradaki herkesi kapsamaz.';

  @override
  String get groupShotsLeaveStays => 'Ekran görüntüsü engeli olduğu gibi kalır.';

  @override
  String get groupShotsBlockedHere => 'Kryfo bu grupta ekran görüntüsünü engeller';

  @override
  String get groupShotsBlockedHereDesk => 'Bu grupta kopyalamak, iletmek ve kaydetmek kapalı';

  @override
  String get groupShotsMenuNote => 'Bu grupta başkalarının mesajlarını kopyalamak, iletmek ve kaydetmek kapalı';

  @override
  String get groupShotsKeptOpen => 'Bu grupta başkalarının dosyalarını başka uygulamalarda açmak kapalı';

  @override
  String get groupShotsOldNotice => 'Bu grupta ekran görüntüsü engelini açtım. Senin Kryfo\'n bunu henüz yapamıyor, lütfen güncelle.';

  @override
  String get captureShotTaken => 'Ekran görüntüsü alındı. Başka kimseye haber verilmedi.';

  @override
  String get captureRecording => 'Bu ekran kaydediliyor. Başka kimseye haber verilmedi.';

  @override
  String get settingsDevices => 'Cihazlar';

  @override
  String get devicesLinkedDevices => 'Bağlı cihazlar';

  @override
  String get devicesThisPhoneOnly => 'Yalnızca bu telefon';

  @override
  String get devicesThisPhoneOnlyDesk => 'Yalnızca bu bilgisayar';

  @override
  String get devicesNameSeparator => ', ';

  @override
  String get devicesThisPhone => 'Bu telefon';

  @override
  String get devicesThisPhoneDesk => 'Bu bilgisayar';

  @override
  String get devicesOnlyThisPhone => 'Cihaz bağlayıp kaldırabilen tek yer bu telefon';

  @override
  String get devicesOnlyThisPhoneDesk => 'Cihaz bağlayıp kaldırabilen tek yer bu bilgisayar';

  @override
  String devicesLinkedOn(Object date) {
    return '$date tarihinde bağlandı';
  }

  @override
  String get devicesUsedToday => 'Bugün kullanıldı';

  @override
  String get devicesUsedThisWeek => 'Bu hafta kullanıldı';

  @override
  String get devicesUsedThisMonth => 'Bu ay kullanıldı';

  @override
  String get devicesNotUsedYet => 'Henüz kullanılmadı';

  @override
  String get devicesUnlinksToday => 'Açmazsan bugün bağlantısı kesilir';

  @override
  String get devicesUnlinksTomorrow => 'Açmazsan yarın bağlantısı kesilir';

  @override
  String devicesUnlinksSoon(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String daysString = daysNumberFormat.format(days);

    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Açmazsan $daysString gün içinde bağlantısı kesilir',
    );
    return '$_temp0';
  }

  @override
  String get devicesEmptyTitle => 'Bilgisayarında Kryfo';

  @override
  String get devicesEmptyLine => 'Mesajlarını orada okuyup göndermek için bir bilgisayar bağla.';

  @override
  String get devicesContactsSeeNothing => 'Kişilerinin uygulamaları cihazlarını göstermez.';

  @override
  String get devicesUnusedRule => '30 gün açmadığın bir cihazın bağlantısı kendiliğinden kesilir ve sohbetlerin ondan silinir.';

  @override
  String get devicesFull => 'Cihaz yerlerinin hepsi dolu. Başka birini bağlamak için birini kaldır.';

  @override
  String get devicesLinkADevice => 'Cihaz bağla';

  @override
  String get devicesRemoveAll => 'Diğer tüm cihazları kaldır';

  @override
  String get devicesRemoveAllTitle => 'Diğer tüm cihazlar kaldırılsın mı?';

  @override
  String get devicesRemoveAllLine => 'Kişilerinin uygulamaları değişikliği aldığında yeni mesaj almayı bırakırlar ve senin adına gönderemezler. Bu telefon her şeyi saklar.';

  @override
  String get devicesRemoveAllYes => 'Hepsini kaldır';

  @override
  String get devicesRemovedAll => 'Artık yalnızca bu telefon';

  @override
  String devicesRemoveTitle(Object name) {
    return '$name kaldırılsın mı?';
  }

  @override
  String get devicesRemoveLine => 'Kişilerinin uygulamaları değişikliği aldığında yeni mesaj almayı bırakır ve senin adına gönderemez. Bir sonraki çevrimiçi oluşunda sohbetlerini kendinden siler.';

  @override
  String get devicesRemove => 'Kaldır';

  @override
  String devicesRemoved(Object name) {
    return '$name kaldırıldı';
  }

  @override
  String get devicesRename => 'Adı değiştir';

  @override
  String devicesRenameTitle(Object name) {
    return '$name adını değiştir';
  }

  @override
  String get devicesRenameLine => 'Bu adı yalnızca sen görürsün. Kişilerin asla görmez.';

  @override
  String get devicesNameComputer => 'Bilgisayar';

  @override
  String get devicesDeviceCode => 'Cihaz kodu';

  @override
  String get devicesDeviceCodeLine => 'Aynı kod cihazın kendisinde, Ayarlar’da görünür.';

  @override
  String get devicesLinkStep1 => 'Bilgisayarında Kryfo’yu aç. Bir kod gösterir.';

  @override
  String get devicesLinkStep2 => 'Kodu bu telefonla tara.';

  @override
  String get devicesLinkStep3 => 'İki ekranda da aynı altı rakamın göründüğünü kontrol et.';

  @override
  String get devicesHistory => 'Geçmiş';

  @override
  String get devicesHistoryCopy => 'Sohbetlerimi aktar';

  @override
  String get devicesHistoryCopyHint => 'Mesajların, son 30 günün fotoğraf, video ve sesli mesajlarıyla.';

  @override
  String get devicesHistoryNone => 'Yalnızca kişiler ve gruplar';

  @override
  String get devicesHistoryNoneHint => 'Hiçbir mesaj olmadan gelirler.';

  @override
  String get devicesSkipMedia => 'Fotoğraf ve videoları atla';

  @override
  String get devicesSkipMediaHint => 'Yalnızca metin aktarılır. Daha hızlı ve cihazda daha az şey kalır.';

  @override
  String get devicesHiddenStay => 'Gizli sohbetler ve yem bu telefonda kalır.';

  @override
  String get devicesHiddenStayDesk => 'Gizli sohbetler ve yem bu bilgisayarda kalır.';

  @override
  String get devicesScanCode => 'Kodu tara';

  @override
  String get devicesLinkReaching => 'Cihaza ulaşılıyor';

  @override
  String get devicesLinkReachingLine => 'Kryfo’yu ikisinde de açık tut. Tor üzerinden bu bir dakika sürebilir.';

  @override
  String get devicesLinkCompare => 'Rakamlar aynı mı?';

  @override
  String get devicesLinkCompareLine => 'Yeni cihaz da altı rakam gösteriyor. Yalnızca aynıysa bağla.';

  @override
  String get devicesLinkMatch => 'Aynı';

  @override
  String get devicesLinkNoMatch => 'Aynı değil';

  @override
  String get devicesLinkLinking => 'Bağlanıyor';

  @override
  String get devicesLinkLinkingLine => 'Yeni cihaz hazırlanıyor. İkisini de açık tut.';

  @override
  String get devicesLinkDone => 'Cihaz bağlandı';

  @override
  String get devicesLinkDoneLine => 'Bağlı cihazlar’da görünüyor. Oradan adını değiştirebilir ya da kaldırabilirsin.';

  @override
  String get devicesLinkUnreached => 'Cihaza ulaşılamadı';

  @override
  String get devicesLinkUnreachedLine => 'Kryfo’nun yeni cihazda açık olduğunu ve kodunu gösterdiğini kontrol et, sonra tekrar dene.';

  @override
  String get devicesLinkStopped => 'Hiçbir şey bağlanmadı';

  @override
  String get devicesLinkStoppedLine => 'Rakamlar aynı olmalı. Yeni bir kodla baştan başla.';

  @override
  String get devicesLinkInterruptedLine => 'Bağlama yarıda kesildi. Yeni bir kodla baştan başla.';

  @override
  String get devicesLinkAlreadyLine => 'Bu bilgisayar zaten bağlı. Bağlı cihazlar’dan kaldır, sonra yeniden bağla.';

  @override
  String get scanLinkTitle => 'Cihazın kodunu tara';

  @override
  String get scanLinkPoint => 'Yeni cihazdaki koda doğrult';

  @override
  String get scanLinkNotOne => 'Bu bir bağlama kodu değil';

  @override
  String get onboardingLinkToMyPhone => 'Telefonuma bağla';

  @override
  String get joinTitle => 'Telefonuna bağla';

  @override
  String get joinStep1 => 'Telefonunda Kryfo’yu aç.';

  @override
  String get joinStep2 => 'Ayarlar’a, sonra Bağlı cihazlar’a, sonra Cihaz bağla’ya git.';

  @override
  String get joinStep3 => 'Bu kodu telefonunla tara.';

  @override
  String get joinWaiting => 'Telefonun bekleniyor';

  @override
  String get joinPreparing => 'Kodun hazırlanıyor';

  @override
  String get joinPreparingLine => 'Kryfo bağlanıyor. Bu bilgisayar çevrimiçi olur olmaz kodun görünür.';

  @override
  String get joinPreparingSlow => 'İlk açılış, Tor bağlanırken bir iki dakika sürebilir.';

  @override
  String get homeLinkedChatsComing => 'Sohbetlerin hâlâ telefonundan geliyor.';

  @override
  String get joinCodeLife => 'Kod on dakika geçerli.';

  @override
  String get joinCompareLine => 'Telefonun da altı rakam gösteriyor. Yalnızca aynıysa devam et.';

  @override
  String get joinLinking => 'Telefonuna bağlanıyor';

  @override
  String get joinLinkingLine => 'Bu bitene kadar telefonunda Kryfo’yu açık tut.';

  @override
  String get joinDone => 'Telefonuna bağlandı';

  @override
  String get joinDoneLine => 'Yeni mesajlar artık bu cihaza da geliyor. Hesabının anahtar numarası:';

  @override
  String get joinOpen => 'Kryfo’yu aç';

  @override
  String get joinUnreached => 'Telefonuna ulaşılamadı';

  @override
  String get joinUnreachedLine => 'Telefonunun çevrimiçi olduğunu ve Kryfo’nun açık olduğunu kontrol et, sonra yeni bir kod dene.';

  @override
  String get devicesNewNotice => 'Yeni cihaz bağlandı';

  @override
  String devicesNewNoticeLine(Object name, Object date) {
    return '$name $date tarihinde hesabına bağlandı. Görmek için Bağlı cihazlar’ı aç.';
  }

  @override
  String get devicesNewNoticeMany => 'Yeni cihazlar bağlandı';

  @override
  String devicesNewNoticeManyLine(Object names) {
    return '$names hesabına bağlandı. Görmek için Bağlı cihazlar’ı aç.';
  }

  @override
  String get devicesNewNoticeOpen => 'Aç';

  @override
  String get settingsLinkedToLine => 'Telefonuna bağlı. Yedekler ve davetler telefonda kalır.';

  @override
  String get devicesYourPhone => 'Telefonun';

  @override
  String get desktopLockTitle => 'Kryfo kilitli';

  @override
  String get desktopLockBody => 'Bu bilgisayarın parola ifadesini yaz.';

  @override
  String get desktopLockNewTitle => 'Kryfo\'yu bu bilgisayarda kilitle';

  @override
  String get desktopLockNewBody => 'Kryfo her açılışta bu parola ifadesini sorar. Mesajlarını, fotoğraflarını, sesli mesajlarını, dosyalarını, kişilerini ve anahtarlarını bu bilgisayarda kilitler.';

  @override
  String get desktopLockHonest => 'Kryfo klasörünü kopyalayan biri, kendi bilgisayarında onun izin verdiği hızda parola ifadesi deneyebilir. Dört ya da daha fazla rastgele kelime dayanır. Kısa bir parola ifadesi dayanmaz.';

  @override
  String get desktopLockForgot => 'Parola ifadesi olmadan buradaki mesajlarının, dosyalarının ya da anahtarlarının hiçbiri açılamaz, bizim tarafımızdan bile.';

  @override
  String get desktopLockField => 'Parola ifadesi';

  @override
  String get desktopLockRepeat => 'Aynı parola ifadesi bir daha';

  @override
  String get desktopLockSet => 'Bu parola ifadesiyle kilitle';

  @override
  String get desktopLockOpen => 'Kryfo\'yu aç';

  @override
  String desktopLockShort(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'En az $countString karakter';
  }

  @override
  String get desktopLockMismatch => 'İki parola ifadesi aynı değil';

  @override
  String get desktopLockWrong => 'Bu parola ifadesi doğru değil';

  @override
  String get desktopLockFailed => 'Kryfo buradaki kilidini açamadı. Yeniden başlatmayı dene.';

  @override
  String get desktopTrayQuit => 'Kryfo\'dan çık';

  @override
  String get desktopTrayTip => 'Kryfo açık ve mesaj alıyor';

  @override
  String get desktopTrayLockedTip => 'Mesaj almaya başlamak için Kryfo\'yu aç';

  @override
  String get desktopTrayStillRunning => 'Kryfo sistem tepsisinde çalışmaya devam ediyor. Çıkmak için tepsideki simgesini kullan.';

  @override
  String get desktopRunSection => 'Bu bilgisayarda';

  @override
  String get desktopTrayHint => 'Pencere kapalıyken de mesajlar gelmeye devam eder.';

  @override
  String get desktopTrayOffLine => 'Pencereyi kapatınca Kryfo kapanır.\nMesajlar onu yeniden açtığında gelir.';

  @override
  String get desktopTrayNoneLine => 'Bu masaüstünde tepsi simgesi yok.\nPencereyi kapatmak Kryfo’yu kapatır.';

  @override
  String get desktopStartRow => 'Bilgisayarla birlikte başlat';

  @override
  String get desktopStartHint => 'Bu bilgisayarda oturum açtığında Kryfo sistem tepsisinde başlar.';

  @override
  String get desktopStartRefused => 'Bu bilgisayar Kryfo’nun kendisiyle başlamasına izin vermedi.\nKryfo’yu kendin başlattığında açılır.';

  @override
  String get desktopStartHeldOff => 'Windows, Kryfo’yu başlangıç uygulamalarında kapalı tutuyor.\nWindows Ayarları, Uygulamalar, Başlangıç’tan aç.';

  @override
  String get desktopMicBlocked => 'Windows masaüstü uygulamalarının mikrofonu kullanmasına izin verdiğinde Kryfo kayıt yapabilir: Ayarlar, Gizlilik ve güvenlik, Mikrofon.';

  @override
  String get desktopMicNone => 'Sesli not kaydetmek için bir mikrofon bağla.';

  @override
  String get desktopNoCamera => 'Kryfo bu bilgisayarda henüz kamera kullanamıyor. Bunun yerine bağlantıyı ya da kodu kullan.';

  @override
  String get desktopAlreadyOpen => 'Kryfo bu bilgisayarda zaten açık.';

  @override
  String get desktopFolderNotYours => 'Kryfo klasörü bu bilgisayardaki başka bir hesaba ait, bu yüzden Kryfo onu açmayacak.';

  @override
  String get desktopFolderNotPrivate => 'Kryfo klasörünü yalnızca sana özel yapamadı, bu yüzden açılmayacak.';

  @override
  String get desktopLockOtherVersion => 'Bu kilidi Kryfo\'nun bu sürümün okuyamadığı başka bir sürümü oluşturdu.';

  @override
  String get desktopNoMemoryFolder => 'Kryfo çalışırken bellekte özel bir klasöre ihtiyaç duyar, bu bilgisayar böyle bir klasör sunmuyor, bu yüzden açılmayacak.';

  @override
  String get inviteNotYet => 'Bu davet henüz geçerli değil. Telefonundaki saati kontrol et.';

  @override
  String get inviteNotYetDesk => 'Bu davet henüz geçerli değil. Bilgisayarındaki saati kontrol et.';

  @override
  String get inviteExpired => 'Bu davetin süresi doldu. Yenisini iste.';

  @override
  String get inviteDamaged => 'Bu davet bozuk. Yenisini iste.';

  @override
  String get helloSent => 'İstek gönderildi. Çevrimiçi olduğunda görecek.';

  @override
  String get inviteNeeds06 => 'Kryfo 0.6 veya daha yenisi gerekir.';

  @override
  String get helloSentOld => 'İstek gönderildi. Kryfo\'nun eski bir sürümünü kullanıyorsa önce güncellemesi gerekecek.';

  @override
  String get modesPickHow => 'Mesajlarının nasıl gideceğini seç. İstediğin zaman değiştirebilirsin.';

  @override
  String get modesPrivate => 'Özel';

  @override
  String get modesPrivateTag => 'Tor · gerekince köprüler';

  @override
  String get modesPrivateLine => 'IP adresini ya da kim olduğunu kimse öğrenmez, sunucularımız bile. Engelleri aşmanın yolunu kendisi bulur.';

  @override
  String get modesDefault => 'Varsayılan';

  @override
  String get modesFastTag => 'Doğrudan sunucularımıza';

  @override
  String get modesFastLine => 'Tor’u atlar, böylece mesajlar daha hızlı ulaşır ve daha az pil harcar. Sunucularımız IP adresini yalnızca bağlıyken görür, asla kaydetmez ya da saklamaz. Kişilerin onu asla görmez. Ağın Kryfo’ya bağlandığını görebilir.';

  @override
  String get modesFastConnected => 'Hızlı · bağlı';

  @override
  String get modesFastConnecting => 'Hızlı · bağlanıyor';

  @override
  String get modesFastDown => 'Hızlı · sunucularımız yanıt vermiyor';

  @override
  String get modesBackupReady => 'Bir yedek her zaman hazır, biri çökse bile bağlı kalırsın.';

  @override
  String get modesDetails => 'Ayrıntılar';

  @override
  String get modesBothLine => 'İkisi de her mesajı uçtan uca şifreler. Değişen tek şey IP adresini kimin görebildiği.';

  @override
  String get modesConnectionBridges => 'Bağlantı ve köprüler';

  @override
  String get modesWhatServersSee => 'Sunucularımız neyi görebilir';

  @override
  String get serversTitle => 'Hızlı sunucuları';

  @override
  String get serversLine => 'Her mesaj aynı anda iki sunucuya da gider. Önce yanıt veren taşır, biri durursa diğeri devralır.';

  @override
  String get serversOne => 'Sunucu 1';

  @override
  String get serversTwo => 'Sunucu 2 · ikinci sağlayıcı';

  @override
  String get serversConnected => 'Bağlı';

  @override
  String get serversConnecting => 'Bağlanıyor';

  @override
  String get serversNotAnswering => 'Yanıt vermiyor';

  @override
  String serversMs(int ms) {
    return '$ms ms';
  }

  @override
  String get serversQuicker => 'Daha hızlı';

  @override
  String get serversBackups => 'Herkese açık aktarıcılar';

  @override
  String get serversBackupsLine => 'Sunucu 1 çalışmadığı sürece ve yalnızca Tor üzerinden kullanılır, bu yüzden IP adresini asla görmezler.';

  @override
  String get serversStandingBy => 'Beklemede';

  @override
  String get serversInUse => 'Kullanımda';

  @override
  String get homeMergedTitle => 'Aktarıcı ve Hızlı artık tek';

  @override
  String get homeMergedLine => 'Hızlı’dasın. Yedek bir sunucu her zaman hazır, biri çökse bile bağlı kalırsın. Sunucularımız IP adresini görür, ne söylediğini asla görmez.';

  @override
  String get homeMergedGotIt => 'Anladım';

  @override
  String get homeMergedUsePrivate => 'Bunun yerine Özel’i kullan';

  @override
  String get homeOursDownTitle => 'Sunucularımız yanıt vermiyor';

  @override
  String get homeOursDownLine => 'Birkaç dakika sonra, Tor bağlanınca mesajlar herkese açık aktarıcılardan da gider, sunucularımızdan biri yanıt verir vermez yine oradan.';

  @override
  String get homeUsePrivate => 'Özel’i kullan';

  @override
  String get homeSwitchedToPrivate => 'Özel’e geçildi';

  @override
  String get homeUseFast => 'Hızlı’yı kullan';

  @override
  String get homeSwitchedToFastRoute => 'Hızlı’ya geçildi';

  @override
  String get bridgesBridgeFirstFastSeen => 'Kryfo geçen bir köprü bulsun. Hızlı da çalışır ama bu ağ Kryfo’ya bağlandığını görebilir.';

  @override
  String get appServersNotAnswering => 'Sunucular yanıt vermiyor';

  @override
  String get settingsPrivateTor => 'Özel · Tor';

  @override
  String get seenOurServers => 'Sunucularımız';

  @override
  String get seenOurServersCould => 'Sunucularımız görebilir';

  @override
  String get seenIpWhy => 'Özel’de her şey Tor üzerinden çıkar ve sunucularımız seni değil, bir çıkış düğümünü görür. Hızlı’da bağlantı doğrudan iki sunucumuza gider: bağlıyken IP adresini görürler ve hiçbir kaydını tutmazlar. İlki çalışmadığı sürece Hızlı herkese açık aktarıcıları da kullanır, yalnızca Tor üzerinden.';

  @override
  String get chatAlbumItDisappearsWithNo => 'Herkes için silinir.';

  @override
  String get groupChatAlbumItDisappearsWithNo => 'Herkes için silinir.';

  @override
  String get homeInviteSomeone => 'Bir arkadaşını Kryfo’ya davet et';

  @override
  String get onboardingInviteHeadline => 'Şimdi *birini davet et*.';

  @override
  String get onboardingInviteLead => 'Herhangi bir mesajlaşma uygulamasında bir bağlantı gönder.\nKryfo’yu açar ya da nereden indirileceğini gösterir.';

  @override
  String get onboardingInviteSomeone => 'Birini davet et →';

  @override
  String get onboardingInviteGettingReady => 'Bağlantın hazırlanıyor…';

  @override
  String inviteShareText(Object myId, Object link, Object download) {
    return 'Beni Kryfo’da ekle. Oradaki adım: $myId\n\nBeni eklemek için dokun:\n$link\n\nHenüz Kryfo yok mu? Buradan indir:\n$download\n\nKryfo gizli bir mesajlaşma uygulaması. Telefon numarası yok, e-posta yok.';
  }

  @override
  String get inviteNotReady => 'Bağlantın neredeyse hazır. Birazdan tekrar dene.';

  @override
  String get photoCropTitle => 'Taşı ve ölçekle';

  @override
  String get photoCropUse => 'Fotoğrafı kullan';

  @override
  String get photoCropLabel => 'Daire içindeki fotoğrafın. Yakınlaştırmak için iki parmakla aç, taşımak için sürükle';

  @override
  String get photoCouldNotUse => 'Başka bir fotoğraf dene. Bu okunamadı.';

  @override
  String get photoTake => 'Fotoğraf çek';

  @override
  String get photoChoose => 'Galeriden seç';

  @override
  String get photoPickFace => 'Bir yüz seç';

  @override
  String get photoView => 'Fotoğrafı gör';

  @override
  String get photoRemove => 'Fotoğrafı kaldır';

  @override
  String get photoYourPhoto => 'Fotoğrafın';

  @override
  String get photoYourPhotoLine => 'Yalnızca kişilerin görür, uçtan uca şifreli.';

  @override
  String get photoSetTheirs => 'Fotoğraf koy';

  @override
  String get photoChangeTheirs => 'Fotoğrafı değiştir';

  @override
  String get photoOnlyHere => 'Yalnızca bu telefonda';

  @override
  String get photoOnlyHereDesk => 'Yalnızca bu bilgisayarda';

  @override
  String photoForThem(Object name) {
    return '$name için bir fotoğraf';
  }

  @override
  String get photoOnlyHereLine => 'Yalnızca sen görürsün. Bu telefonda kalır.';

  @override
  String get photoOnlyHereLineDesk => 'Yalnızca sen görürsün. Bu bilgisayarda kalır.';

  @override
  String photoOf(Object name) {
    return '$name fotoğrafı';
  }

  @override
  String get groupPhotoTitle => 'Grup fotoğrafı';

  @override
  String get groupPhotoLine => 'Gruptaki herkes görür, uçtan uca şifreli.';

  @override
  String get historyChatStaysShots => 'Bu sohbet telefonunda kalır, çünkü içinde ekran görüntüsü engelli.';

  @override
  String chatDeviceOlderKryfo(String name) {
    return '$name daha eski bir Kryfo kullanıyor. Güncelleyene kadar telefonundan yanıtla.';
  }

  @override
  String chatDeviceNotYet(String name) {
    return '$name henüz bu bilgisayardan mesaj alamıyor. Telefonundan yanıtla.';
  }

  @override
  String chatDeviceWaitingForApp(String name) {
    return '$name kişisinin uygulamasının bu bilgisayarı görmesi bekleniyor. Şimdilik telefonundan yanıt ver.';
  }

  @override
  String chatDeviceQuietAWhile(String name) {
    return '$name bir süredir yazmadı. Şimdilik telefonundan yanıt ver.';
  }

  @override
  String get linkedClearHereOnly => 'Buradaki her mesaj yalnızca bu bilgisayardan silinir. Telefonun onları saklar.';

  @override
  String get linkedDeleteHereOnly => 'Tüm mesajlar ve kişi yalnızca bu bilgisayardan gider. Telefonun sohbeti saklar.';

  @override
  String get linkedBlockHereOnly => 'Mesajları artık bu bilgisayara gelmez. Ona haber verilmez. Telefonunda da gelmemesi için onu orada da engelle.';

  @override
  String get historyCopyTitle => 'Sohbet geçmişi';

  @override
  String get historyCopyMaking => 'Sohbetlerin hazırlanıyor';

  @override
  String get historyCopyMakingLine => 'Telefonun kopyalanacakları topluyor. Birazdan başlıyor.';

  @override
  String get historyCopyGoing => 'Sohbetlerin kopyalanıyor';

  @override
  String get historyCopyGoingLine => 'Bitene kadar iki cihazı da çevrimiçi tut.';

  @override
  String historyCopySize(Object size) {
    return 'Toplam $size';
  }

  @override
  String get historyCopyWaiting => 'Diğer cihaz bekleniyor';

  @override
  String get historyCopyWaitingLine => 'İki cihaz da çevrimiçi olduğunda kopyalama kendiliğinden sürer.';

  @override
  String get historyCopyPaused => 'Kopyalama kısa bir mola veriyor';

  @override
  String get historyCopyPausedLine => 'Bir dakika içinde sürüyor.';

  @override
  String get historyCopyWhole => 'Tüm mesajlar ve dosyalar geldi';

  @override
  String get historyCopyWholeLine => 'Eksik bir şey yok.';

  @override
  String get historyCopyRows => 'Kişilerin ve grupların geldi';

  @override
  String get historyCopyRowsLine => 'Hiçbir mesaj olmadan geldiler. Yeni mesajlar bundan sonra cihazda görünür.';

  @override
  String get historyCopyGaps => 'Sohbetlerinin çoğu geldi';

  @override
  String get historyCopyGapsLine => 'Bu sohbetlerde yeni cihazda telefonundakinden daha az şey var.';

  @override
  String historyCopyGapMessages(Object got, Object want) {
    return 'Mesajlar: $want içinden $got';
  }

  @override
  String historyCopyGapFiles(Object got, Object want) {
    return 'Dosyalar: $want içinden $got';
  }

  @override
  String historyCopyLeft(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString öge telefonunda kaldı',
    );
    return '$_temp0';
  }

  @override
  String get historyCopyLeftWhy => 'Kopyalamak için çok büyük ya da okunamıyor.';

  @override
  String historyCopyLeftChats(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString sohbet telefonunda kaldı',
    );
    return '$_temp0';
  }

  @override
  String get historyCopyEnded => 'Kopyalama durdu';

  @override
  String get historyCopyEndedLine => 'Başka bir şey gelmeyecek. Yeni bir kopya için cihazı yeniden bağla.';

  @override
  String get historyCopyFailed => 'Kopyalama bitirilemedi';

  @override
  String get historyCopyFailedLine => 'Yeni bir kopya için cihazı yeniden bağla.';

  @override
  String get historyCopyStays => 'Telefonunda kaldı';

  @override
  String get historyCopySee => 'Kopyayı gör';

  @override
  String a11yPinDigits(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString rakam',
      zero: 'Rakam yok',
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
      other: '$countString karakter',
      zero: 'Karakter yok',
    );
    return '$_temp0';
  }

  @override
  String get a11yBackupProgress => 'Yedekleme ilerlemesi';

  @override
  String get a11yRestoreProgress => 'Geri yükleme ilerlemesi';

  @override
  String get a11yExportProgress => 'Dışa aktarma ilerlemesi';

  @override
  String get a11yLockFileProgress => 'Kilitleme ilerlemesi';

  @override
  String get a11yCleanProgress => 'Temizleme ilerlemesi';

  @override
  String get a11yMessageActions => 'Mesaj işlemleri';

  @override
  String get a11yRecordVoiceNote => 'Sesli mesaj kaydet';

  @override
  String get a11yRecording => 'Kaydediliyor';

  @override
  String a11yPhotoOn(String date) {
    return 'Fotoğraf, $date';
  }

  @override
  String a11yPhotoFrom(String name, String date) {
    return '$name kişisinden fotoğraf, $date';
  }

  @override
  String a11yVideoOn(String date) {
    return 'Video, $date';
  }

  @override
  String a11yVideoFrom(String name, String date) {
    return '$name kişisinden video, $date';
  }

  @override
  String a11yNewMessages(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString yeni mesaj',
      one: 'Yeni mesaj',
    );
    return '$_temp0';
  }

  @override
  String get wideSelectChat => 'Bir sohbet seçin';

  @override
  String get wideSelectChatLine => 'Yazmaya başlamak için listeden bir sohbet seçin.';

  @override
  String get wideListWidth => 'Sohbet listesi genişliği';

  @override
  String transferDoneOf(String done, String total) {
    return '$done / $total';
  }

  @override
  String transferDoneLeft(String done, String left) {
    return '$done · $left';
  }

  @override
  String get transferLeftSoon => 'bir dakikadan az kaldı';

  @override
  String transferLeftMinutes(String n) {
    return 'yaklaşık $n dk kaldı';
  }

  @override
  String transferLeftHours(String n) {
    return 'yaklaşık $n sa kaldı';
  }

  @override
  String transferSending(String detail) {
    return 'Gönderiliyor · $detail';
  }

  @override
  String transferReceiving(String detail) {
    return 'Alınıyor · $detail';
  }

  @override
  String transferBoth(String detail) {
    return 'Gönderiliyor ve alınıyor · $detail';
  }

  @override
  String get transferPause => 'Duraklat';

  @override
  String get transferPauseDownload => 'İndirmeyi duraklat';

  @override
  String get transferDownload => 'İndir';

  @override
  String get transferResume => 'Sürdür';

  @override
  String get transferOnWifi => 'Wi-Fi’da iner';

  @override
  String transferPausedAt(String detail) {
    return 'Duraklatıldı · $detail';
  }

  @override
  String transferWaitsWifiAt(String detail) {
    return 'Wi-Fi bekleniyor · $detail';
  }

  @override
  String get transferTapToDownload => 'Almak için dokun';

  @override
  String transferSizeLine(String size, String state) {
    return '$size · $state';
  }

  @override
  String get transferNoteTitle => 'Dosya aktarımı';

  @override
  String get transferChannel => 'Dosya aktarımları';

  @override
  String get transferChannelLine => 'Dosyalar gönderilirken veya inerken görünür. Hiçbir sohbetin ya da dosyanın adını vermez.';

  @override
  String get autoGetTitle => 'Otomatik indirme';

  @override
  String get autoGetLine => 'Dosyalar burada seçtiğin gibi dokunmadan gelir. Bekleyen bir dosya senin için dosya sunucusunda kalır, en fazla bir hafta.';

  @override
  String get autoGetPhotos => 'Fotoğraflar';

  @override
  String get autoGetVideos => 'Videolar';

  @override
  String get autoGetFiles => 'Dosyalar';

  @override
  String get autoGetAlways => 'Wi-Fi ve mobil veride';

  @override
  String get autoGetWifi => 'Yalnızca Wi-Fi’da';

  @override
  String get autoGetNever => 'Asla, indirmek için dokunurum';

  @override
  String get autoGetVoice => 'Sesli mesajlar her zaman iner.';

  @override
  String get settingsFiles => 'Dosyalar';

  @override
  String get desktopLockAccountBody => 'Kryfo\'nun bu bilgisayarda tuttuğu her şey şifreli. Kullanıcı hesabınla açılır.';

  @override
  String get desktopLockAddPassphrase => 'Parola ifadesi ekle';

  @override
  String get desktopLockWithoutPassphrase => 'O olmadan, kullanıcı hesabını kullanan herkes Kryfo\'yu açabilir.';

  @override
  String get desktopLockKeyringRefused => 'Kryfo anahtarını bu bilgisayarın anahtarlığında tutamadı. Bunun yerine bir parola ifadesi ekle.';

  @override
  String get desktopKeyMissing => 'Bu kullanıcı hesabında Kryfo\'nun verilerinin anahtarı yok. Bir Kryfo yedeği her şeyi geri getirir. Kryfo\'nun klasörünü taşıdıysan, geldiği kullanıcı hesabında bir parola ifadesi ekle, sonra klasörü yeniden kopyala.';

  @override
  String get desktopKeyUnreachable => 'Kryfo şu anda bu bilgisayardaki anahtarına ulaşamıyor. Bilgisayarın isterse anahtarlığının kilidini aç, sonra yeniden dene.';

  @override
  String get desktopPassRow => 'Bu bilgisayardaki parola ifadesi';

  @override
  String get desktopPassWindowsAccount => 'Windows hesabınla kilitli';

  @override
  String get desktopPassKeyring => 'Anahtarlığınla kilitli';

  @override
  String get desktopPassOffBody => 'Kryfo kullanıcı hesabınla açılır.';

  @override
  String get desktopPassOnBody => 'Kryfo her açılışta bu parola ifadesini sorar.';

  @override
  String get desktopPassChange => 'Parola ifadesini değiştir';

  @override
  String get desktopPassRemove => 'Parola ifadesini kaldır';

  @override
  String get desktopPassCurrent => 'Şu anki parola ifadesi';

  @override
  String get desktopPassNew => 'Yeni parola ifadesi';

  @override
  String get desktopPassStays => 'Bu bilgisayarda Kryfo\'nun kullanabileceği bir anahtarlık yok, bu yüzden parola ifadesi kalıyor.';

  @override
  String get desktopPassAdded => 'Parola ifadesi eklendi';

  @override
  String get desktopPassRemoved => 'Parola ifadesi kaldırıldı';

  @override
  String get desktopPassChanged => 'Parola ifadesi değiştirildi';

  @override
  String get desktopPassRemoveBody => 'Kaldırmak için parola ifadeni yaz. Ardından Kryfo kullanıcı hesabınla açılır.';

  @override
  String get desktopKeyUnreachableWindows => 'Kryfo şu anda bu bilgisayarın güvenlik çipindeki anahtarına ulaşamıyor. Biraz sonra yeniden dene.';

  @override
  String get desktopLockAccountRefused => 'Kryfo anahtarını Windows hesabında tutamadı. Bunun yerine bir parola ifadesi ekle.';

  @override
  String get desktopPassStaysWindows => 'Kryfo anahtarını Windows hesabında tutamadı, bu yüzden parola ifadesi kalıyor.';

  @override
  String get desktopBackupCardTitle => 'Ara sıra bir yedek';

  @override
  String get desktopBackupCardLine => 'Bir şey olursa, bir yedek her şeyi geri getirir.';

  @override
  String get desktopBackupHint => 'Bu bilgisayar bir gün sıfırlanırsa her şeyi geri getirir.';

  @override
  String chatHealRestored(Object name) {
    return '$name Kryfo’yu yeniden kurdu';
  }

  @override
  String chatHealNewSession(Object name) {
    return '$name kişisinin cihazı yeni bir güvenli oturum başlattı';
  }

  @override
  String chatHealHeldLine(Object name) {
    return '$name kişisini daha önce doğruladın. Numarayı kontrol edene ya da sohbete devam edene kadar hiçbir şey gönderilmez. Onun mesajları gelmeye devam eder.';
  }

  @override
  String get chatKeepChatting => 'Sohbete devam et';

  @override
  String chatNeedsUpdateToChat(Object name) {
    return 'Sohbete devam etmek için $name kişisinin Kryfo’yu güncellemesi gerekiyor';
  }

  @override
  String get restoreOlderTitle => 'Bazı sohbetler duraklayacak';

  @override
  String restoreOlderOne(Object name) {
    return '$name Kryfo’nun eski bir sürümünü kullanıyor. Güncelleyene kadar sohbetiniz duraklar.';
  }

  @override
  String restoreOlderTwo(Object first, Object second) {
    return '$first ve $second Kryfo’nun eski bir sürümünü kullanıyor. Güncelleyene kadar onlarla sohbetlerin duraklar.';
  }

  @override
  String restoreOlderMany(Object first, Object second, int count) {
    return '$first, $second ve $count kişi daha Kryfo’nun eski bir sürümünü kullanıyor. Güncelleyene kadar onlarla sohbetlerin duraklar.';
  }

  @override
  String settingsVersionAlpha(String version) {
    return '$version · alfa';
  }

  @override
  String get settingsDeskInTray => 'Sistem tepsisinde çalışıyor';

  @override
  String get settingsDeskWhileOpen => 'Kryfo açıkken';

  @override
  String get onboardingDeskRunTitle => 'Kryfo *çalışmaya* devam eder.';

  @override
  String get onboardingDeskRunLead => 'Pencereyi kapatınca Kryfo sistem tepsisinde bekler.\nMesajlar gelmeye devam eder.\nİkisini de Ayarlar, Bildirimler’de değiştirebilirsin.';

  @override
  String get savedLongPressAnyMessageDesk => 'Herhangi bir mesaja sağ tıkla ve burada tutmak için kaydet\'i seç.';

  @override
  String get chatFailedTapToRetryDesk => 'Başarısız · tekrar için tıkla';

  @override
  String get groupChatTapToRetryDesk => '! Tekrar için tıkla';

  @override
  String get chatDropHereToSend => 'Göndermek için buraya bırak';

  @override
  String get chatDropHereToAdd => 'Eklemek için buraya bırakın';

  @override
  String trayRemove(String name) {
    return '$name öğesini kaldır';
  }

  @override
  String trayReadyToSend(Object count) {
    return 'Göndermeye hazır: $count';
  }

  @override
  String get trayPastedPicture => 'Yapıştırılan resim';

  @override
  String get voiceSeeTranscription => 'Metni gör';

  @override
  String get voiceTranscribing => 'Metne çevriliyor…';

  @override
  String get voiceHideTranscription => 'Gizle';

  @override
  String get voiceShowOriginalOnly => 'Yalnızca orijinali göster';

  @override
  String get voiceCouldNotTranscribe => 'Sözcükler anlaşılamadı';

  @override
  String get voiceNoSpeech => 'Bu mesajda konuşma yok';

  @override
  String get voiceTxNoMemory => 'Şu anda yeterli boş bellek yok';

  @override
  String get voiceTranscriptLabel => 'Mesajın metni';

  @override
  String get voiceSettingsTitle => 'Sesten metne';

  @override
  String get voiceOnRow => 'Sesli mesajları metne çevir';

  @override
  String get voiceOnHint => 'Her sesli mesajın altında sunulur';

  @override
  String get voiceOffDeletes => 'Kapatınca kayıtlı metinler silinir.';

  @override
  String get voiceModelTitle => 'Konuşma modeli';

  @override
  String voiceModelLine(Object size) {
    return 'Tüm diller için yaklaşık $size tek bir indirme.';
  }

  @override
  String get voiceModelPrivacy => 'Tor üzerinden iner ve bu telefonda kalır. Sesli mesajların telefondan hiç çıkmaz.';

  @override
  String get voiceModelPrivacyDesk => 'Tor üzerinden iner ve bu bilgisayarda kalır. Sesli mesajların bilgisayardan hiç çıkmaz.';

  @override
  String get voiceModelFailNoTor => 'Tor henüz bağlanmadı. Model yalnızca Tor üzerinden iner, bağlanınca tekrar dene.';

  @override
  String get voiceModelRemoveTitle => 'Konuşma modeli kaldırılsın mı?';

  @override
  String get voiceModelRemoveLine => 'Hazır metinler kalır. Yenileri için model yeniden gerekir.';

  @override
  String get voiceKeptNote => 'Metinler bu telefonda sohbetleriyle birlikte şifreli tutulur ve sohbetle birlikte silinir.';

  @override
  String get voiceKeptNoteDesk => 'Metinler bu bilgisayarda sohbetleriyle birlikte şifreli tutulur ve sohbetle birlikte silinir.';

  @override
  String get voiceNotNow => 'Şimdi değil';

  @override
  String get linkCheckWaitLine => 'Gönderme, bu bilgisayarın bağlı olduğu doğrulanana kadar bekler.';

  @override
  String get unlinkedTitle => 'Bu cihazın bağlantısı kesildi';

  @override
  String get unlinkedRemovedLine => 'Telefonun onu hesabından kaldırdı, bu yüzden Kryfo burada tuttuğu her şeyi sildi.';

  @override
  String get unlinkedUnusedLine => '30 gün boyunca açılmadı, bu yüzden Kryfo burada tuttuğu her şeyi sildi.';

  @override
  String get unlinkedSilentLine => '30 gün boyunca telefonundan hiçbir şey almadı, bu yüzden Kryfo burada tuttuğu her şeyi sildi.';

  @override
  String get unlinkedClockLine => 'Saati geri alındı, bu yüzden Kryfo sohbetlerini korumak için burada tuttuğu her şeyi sildi.';

  @override
  String get unlinkedBrokenLine => 'Kryfo en son ne zaman açıldığını anlayamadı, bu yüzden sohbetlerini korumak için burada tuttuğu her şeyi sildi.';

  @override
  String get unlinkedSelfLine => 'Bağlantısını sen kestin, bu yüzden Kryfo burada tuttuğu her şeyi sildi.';

  @override
  String get unlinkedAgainLine => 'Sohbetlerin telefonunda kalır. Kryfo’yu burada yeniden kullanmak için bu cihazı telefonuna bağla.';

  @override
  String get unlinkedClose => 'Kryfo’yu kapat';

  @override
  String get devicesLeave => 'Bu cihazın bağlantısını kes';

  @override
  String get devicesLeaveTitle => 'Bu cihazın bağlantısı kesilsin mi?';

  @override
  String get devicesLeaveLine => 'Kryfo telefonuna haber verir ve burada tuttuğu her şeyi siler. Sohbetlerin telefonunda kalır.';

  @override
  String get devicesLeaveYes => 'Bağlantıyı kes ve sil';

  @override
  String get devicesGoneNotice => 'Cihaz kaldırıldı';

  @override
  String devicesGoneRemovedLine(Object name, Object date) {
    return '$name $date tarihinde hesabından kaldırıldı.';
  }

  @override
  String devicesGoneUnusedLine(Object name, Object date) {
    return '$name 30 gün kullanılmadı, bu yüzden $date tarihinde hesabından kaldırıldı.';
  }

  @override
  String devicesGoneItselfLine(Object name, Object date) {
    return '$name $date tarihinde bağlantısını kendisi kesti ve tuttuklarını sildi.';
  }

  @override
  String get devicesChangedNotice => 'Cihazların değişti';

  @override
  String get devicesChangedLine => 'Neyin değiştiğini görmek için Bağlı cihazlar’ı aç.';

  @override
  String get devicesUnknownNotice => 'Başka yerde bağlanan cihaz';

  @override
  String get devicesUnknownLine => 'Kryfo’nun başka bir kopyası hesabına bir cihaz bağladı. Bu telefon onu listenden çıkardı.';

  @override
  String get albumPrevious => 'Önceki';

  @override
  String get albumNext => 'Sonraki';

  @override
  String get notesHoldHintDesk => 'Kopyalamak ya da silmek için bir nota sağ tıkla.';

  @override
  String get pinsNothingPinnedHereYetDesk => 'Henüz sabitlenen bir şey yok. Bir mesaja sağ tıkla ve Sabitle’yi seç; sohbetteki herkes için burada durur.';

  @override
  String get chatGalleryDesk => 'Resimler';

  @override
  String get groupChatGalleryDesk => 'Resimler';

  @override
  String get photoChooseDesk => 'Bir resim dosyası seç';

  @override
  String get wallpaperFromYourPhotosDesk => 'Bir resim dosyasından';

  @override
  String get notificationsSoundAndVibrationDesk => 'Ses';

  @override
  String get notificationsDeskSound => 'Bildirim sesi';

  @override
  String get notificationsDeskSoundKryfo => 'Kryfo sesleri';

  @override
  String get notificationsDeskSoundSystem => 'Sistem sesi';

  @override
  String get notificationsPlaySoundHint => 'Bu bilgisayardaki her bildirimde';

  @override
  String bridgesShareBridgeN(String n) {
    return '$n. köprüyü paylaş';
  }

  @override
  String get bridgesShareThisBridge => 'Bu köprüyü paylaş';

  @override
  String get bridgesShareItPrivately => 'Güvendiğin kişilerle özel olarak paylaş. Herkese açık sayfalarda yer almayan bir köprü daha uzun süre çalışır.';

  @override
  String get bridgesCopyBridge => 'Köprüyü kopyala';

  @override
  String get bridgesBridgeCopied => 'Köprü kopyalandı';

  @override
  String get bridgesSendBridgeTo => 'Köprüyü gönder';

  @override
  String get linkedAddOnPhone => 'Kişileri telefonundan ekle. Burada da görünürler.';

  @override
  String get linkedGroupOnPhone => 'Grupları telefonundan oluştur. Burada da görünürler.';

  @override
  String get linkedLinkOnPhone => 'Bu bağlantıyı telefonunda aç.';

  @override
  String get linkedDoOnPhone => 'Bunu telefonundan yap.';

  @override
  String get linkedAskSent => 'Telefonuna gönderildi. Telefonun ekleyince burada görünür.';

  @override
  String linkedAskAdded(String name) {
    return '$name artık kişilerinde.';
  }

  @override
  String get linkedGroupAskSent => 'Telefonuna gönderildi. Telefonun grubu oluşturunca burada görünür.';

  @override
  String get linkedChangeAskSent => 'Telefonuna gönderildi. Telefonun değişikliği yapınca burada görünür.';

  @override
  String linkedGroupMade(String name) {
    return '$name artık gruplarında.';
  }

  @override
  String get linkedRemoveOnPhone => 'Kişileri telefonundan çıkar.';

  @override
  String get groupMadeFromComputer => 'Bilgisayarından oluşturuldu.';

  @override
  String groupMadeFromNamed(String name) {
    return '$name üzerinden oluşturuldu.';
  }

  @override
  String get tipsTitle => 'Kryfo’yu destekle';

  @override
  String get tipsHeadline => 'Kryfo *herkes için ücretsiz* kalsın';

  @override
  String get tipsLine => 'Reklam yok, yatırımcı yok, hesap yok. Bahşiş, sunucuların ve Kryfo üzerindeki emeğin ödenmesine yardım eder.';

  @override
  String get tipsLeave => 'Bahşiş bırak';

  @override
  String get tipsYours => 'Senin';

  @override
  String get tipsAsking => 'Fiyatlar Google Play’den alınıyor';

  @override
  String get tipsBadgeOnly => 'Bahşiş sana bir destekçi rozeti verir, başka hiçbir şey vermez. Kryfo’daki her şey, bahşişle ya da bahşişsiz, herkes için ücretsiz kalır.';

  @override
  String get tipsThroughPlay => 'Ödeme Google Play üzerinden yapılır. Kart bilgilerini de adını da asla görmeyiz.';

  @override
  String get tipsBadgeStays => 'Rozet bu telefonda durur. Ben bölümünde görünüp görünmeyeceğini ve kişilerinin görüp görmeyeceğini sen seçersin.';

  @override
  String get tipsRestore => 'Rozetimi geri getir';

  @override
  String get tipsRestoreLine => 'Daha önce bahşiş bıraktın mı? Rozetin aynı Google hesabıyla oturum açılmış her telefona geri gelir.';

  @override
  String tipsRestored(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'Destekçi rozetin geri geldi',
        'patron': 'Hami rozetin geri geldi',
        'guardian': 'Koruyucu rozetin geri geldi',
        'other': 'Destekçi rozetin geri geldi',
      },
    );
    return '$_temp0';
  }

  @override
  String get tipsNothingToRestore => 'Bu Google hesabından henüz bahşiş yok';

  @override
  String get tipsUnavailable => 'Bahşişler Google Play üzerinden yapılır. Google Play bu telefonda çalışır çalışmaz burada görünürler.';

  @override
  String get tipsSoon => 'Bahşişler yakında burada.';

  @override
  String get tipsPending => 'Google Play ödemeni hâlâ tamamlıyor. Rozetin, ödeme geçer geçmez gelir.';

  @override
  String get tipsFailed => 'Google Play ödemeyi tamamlamadı. Birazdan yeniden dene.';

  @override
  String get tipsThanks => 'Teşekkürler';

  @override
  String tipsGranted(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'Artık destekçi rozetin var. Başka hiçbir şeyin kilidini açmaz: Kryfo’daki her şey herkes için ücretsiz kalır.',
        'patron': 'Artık hami rozetin var. Başka hiçbir şeyin kilidini açmaz: Kryfo’daki her şey herkes için ücretsiz kalır.',
        'guardian': 'Artık koruyucu rozetin var. Başka hiçbir şeyin kilidini açmaz: Kryfo’daki her şey herkes için ücretsiz kalır.',
        'other': 'Artık destekçi rozetin var. Başka hiçbir şeyin kilidini açmaz: Kryfo’daki her şey herkes için ücretsiz kalır.',
      },
    );
    return '$_temp0';
  }

  @override
  String tipsKept(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'Bahşiş için teşekkürler. Daha yüksek olan destekçi rozetin sende kalır.',
        'patron': 'Bahşiş için teşekkürler. Daha yüksek olan hami rozetin sende kalır.',
        'guardian': 'Bahşiş için teşekkürler. Daha yüksek olan koruyucu rozetin sende kalır.',
        'other': 'Bahşiş için teşekkürler. Daha yüksek olan destekçi rozetin sende kalır.',
      },
    );
    return '$_temp0';
  }

  @override
  String get tipsProfileCard => 'Kryfo bağımsız kalsın diye bahşiş bırak';

  @override
  String chatDeviceLinked(Object name) {
    return '$name yeni bir cihaz bağladı';
  }

  @override
  String chatDeviceRemoved(Object name) {
    return '$name bir cihazı kaldırdı';
  }

  @override
  String chatDeviceListUnchecked(Object name) {
    return '$name kişisinin cihaz listesi denetlenemedi';
  }

  @override
  String get notesDropToKeep => 'Saklamak için buraya bırak';

  @override
  String get notesKeepAnything => 'Yazılarını, fotoğraflarını ve dosyalarını burada sakla. Tüm cihazlarında görünürler.';

  @override
  String get notesGoneEverywhere => 'Tüm cihazlarından kalıcı olarak silinir.';

  @override
  String get notesDeleteAllEverywhere => 'Tüm notlar tüm cihazlarından kalıcı olarak silinir.';

  @override
  String get notesDeleteAllHereOnly => 'Tüm notlar yalnızca bu cihazdan silinir. Telefonun onları saklar.';

  @override
  String get notesAddItem => 'Fotoğraf ya da dosya ekle';

  @override
  String get notesVoiceNotKept => 'Sesli mesajın saklanmadı';

  @override
  String get handleOlderKryfo => 'Kryfo\'nun eski bir sürümünü kullanıyor. Güncellemesini isteyin, sonra ekleyin.';

  @override
  String groupMemberNeedsUpdate(Object name) {
    return '$name Kryfo\'nun eski bir sürümünü kullanıyor. Buradaki mesajları alması için güncellemesi gerekecek.';
  }

  @override
  String get groupMembersNeedUpdate => 'Bazı üyeler Kryfo\'nun eski bir sürümünü kullanıyor. Buradaki mesajları almaları için güncellemeleri gerekecek.';

  @override
  String get onboardingAlwaysOnNotice => 'Kryfo kapalıyken de mesajların gelmesi için Android’in sessiz ve kalıcı bir bildirime ihtiyacı var.';

  @override
  String get toolsSendToAChat => 'Bir sohbete gönder';

  @override
  String get toolsOneFileAtATime => 'Her seferinde bir dosya';

  @override
  String get toolsLockThisFile => 'Bu dosyayı kilitle';

  @override
  String get toolsLockThisFileLine => 'Kryfo onu bir şifreyle kilitleyebilir; böylece yalnızca şifreyi bilen biri açabilir.';

  @override
  String get toolsDropHere => 'Bir araçta açmak için dosyayı buraya bırak';

  @override
  String get toolsCopyPicture => 'Resmi kopyala';

  @override
  String get toolsPictureCopied => 'Resim kopyalandı';

  @override
  String get toolsCouldNotCopy => 'Resim kopyalanamadı';

  @override
  String get cleanNotYetHere => 'Bu resim henüz burada temizlenemiyor';

  @override
  String get cleanNotYetHereLine => 'Gelecek bir güncelleme bunun gibi resimleri bilgisayarda da temizleyecek. Resmin olduğu gibi duruyor.';

  @override
  String get deskLinkRowHint => 'Telefonundaki Kryfo’yu burada kullan';

  @override
  String get deskLinkHead => 'Telefonundaki Kryfo’yu burada kullan';

  @override
  String get deskLinkLine => 'Bu bilgisayar bundan sonra telefonundaki sohbetleri ve kişileri gösterir ve senin adına gönderir.';

  @override
  String get deskLinkGoesTitle => 'Önce bu bilgisayar silinir';

  @override
  String get deskLinkGoesLine => 'Bu bilgisayardaki kendi kimliği, sohbetleri ve kişileri kaldırılır. Gizli sohbetler, yem ve Kendime not da gider. Kendi klasörlerine kaydettiğin dosyalar kalır.';

  @override
  String get deskLinkBackupRow => 'Önce yedekle';

  @override
  String get deskLinkBackupHint => 'Bu bilgisayarın sohbetlerini en az 12 karakterlik bir parola ifadesiyle bir dosyada saklar';

  @override
  String get deskLinkConfirmLine => 'Bu bilgisayarın kimliği ve sohbetleri silinir. Sonra Kryfo taranacak kodla yeniden açılır.';

  @override
  String get deskLinkConfirmYes => 'Sil ve bağla';

  @override
  String get deskLinkReplace => 'Bu bilgisayarın kimliğini değiştir';

  @override
  String get deskLinkErasing => 'Bu bilgisayar siliniyor';

  @override
  String get deskLinkErasingLine => 'Kryfo birazdan taranacak kodla yeniden açılır.';

  @override
  String get deskLinkNotStarted => 'Bağlama başlatılamadı. Daha sonra tekrar dene.';

  @override
  String get settingsLinkedToYourPhone => 'Telefonuna bağlı';

  @override
  String get settingsLinkedPhoneHint => 'Yedekler ve davetler telefonda kalır';

  @override
  String get settingsUnlinkComputer => 'Bu bilgisayarın bağlantısını kes';

  @override
  String get settingsUnlinkComputerTitle => 'Bu bilgisayarın bağlantısı kesilsin mi?';

  @override
  String get settingsUnlinkComputerLine => 'Bu bilgisayardaki sohbetler kaldırılır. Telefonun her şeyi saklar.';

  @override
  String get metaReaderColourProfileName => 'renk profili adı';

  @override
  String get cleanPixelMarksStay => 'Piksellerin içine gizlenmiş işaretler, örneğin görsel oluşturucuların gizli filigranları, ve resimde görülen her şey olduğu gibi kalır.';

  @override
  String translateOfferDownload(Object language, Object size) {
    return 'İndir · $language ($size)?';
  }

  @override
  String translateLineDownloading(Object language) {
    return 'İndiriliyor · $language…';
  }

  @override
  String translateLineWaitsWifi(Object language) {
    return 'Wi-Fi bekleniyor · $language';
  }

  @override
  String translateLineNotYet(Object language) {
    return 'Mesaj çevirisi henüz kullanılamıyor · $language';
  }

  @override
  String get translateWaitsWifi => 'Wi-Fi bekleniyor. Bu telefon Wi-Fi\'ye bağlanınca indirme kendiliğinden başlar.';

  @override
  String get translateWaitsWifiDesk => 'Wi-Fi bekleniyor. Bu bilgisayar Wi-Fi\'ye bağlanınca indirme kendiliğinden başlar.';

  @override
  String get translateWaitsWifiShort => 'Wi-Fi bekleniyor';

  @override
  String get translateWaitingTor => 'Tor bekleniyor';

  @override
  String get translateStalled => 'Bir dakikadır hiçbir şey gelmedi. Denemeye devam ediliyor.';

  @override
  String translatePackLineTwo(Object language, Object other, Object size) {
    return 'Mesajlar bu telefonda çevrilir ve telefondan hiç çıkmaz. Bunun için $language ve $other dil paketleri gerekir; toplam yaklaşık $size, Tor üzerinden bir kez indirilir.';
  }

  @override
  String translatePackLineTwoDesk(Object language, Object other, Object size) {
    return 'Mesajlar bu bilgisayarda çevrilir ve bilgisayardan hiç çıkmaz. Bunun için $language ve $other dil paketleri gerekir; toplam yaklaşık $size, Tor üzerinden bir kez indirilir.';
  }

  @override
  String translatePackLineTwoFast(Object language, Object other, Object size) {
    return 'Mesajlar bu telefonda çevrilir ve telefondan hiç çıkmaz. Bunun için $language ve $other dil paketleri gerekir; toplam yaklaşık $size, sunucumuzdan bir kez indirilir.';
  }

  @override
  String translatePackLineTwoFastDesk(Object language, Object other, Object size) {
    return 'Mesajlar bu bilgisayarda çevrilir ve bilgisayardan hiç çıkmaz. Bunun için $language ve $other dil paketleri gerekir; toplam yaklaşık $size, sunucumuzdan bir kez indirilir.';
  }

  @override
  String get translateLanguagesHint => 'Her biri bir kez indirilir, sonra bu telefonda çevirir';

  @override
  String get translateLanguagesHintDesk => 'Her biri bir kez indirilir, sonra bu bilgisayarda çevirir';

  @override
  String get translateSuggested => 'Önerilenler';

  @override
  String get translateMoreLanguages => 'Diğer diller';

  @override
  String get translateWaysBoth => 'İngilizceden ve İngilizceye';

  @override
  String get translateWaysInto => 'Yalnızca İngilizceye çevirir';

  @override
  String get translateWaysFrom => 'Yalnızca İngilizceden çevirir';

  @override
  String get translateGet => 'İndir';

  @override
  String get translateRemove => 'Kaldır';

  @override
  String translateRemoveTitle(Object language) {
    return 'Kaldırılsın mı · $language?';
  }

  @override
  String translateRemoveLine(Object size) {
    return 'Bu, $size yer açar. Onunla kaydedilen çeviriler de silinir. İstediğin zaman yeniden indirebilirsin.';
  }

  @override
  String get translateResumeShort => 'Devam et';

  @override
  String get translateTagApp => 'Uygulama dili';

  @override
  String get translateTagRead => 'Okuduğun dil';

  @override
  String get chatInboxAnswerFromPhone => 'Bu sohbete telefonundan yanıt ver.';

  @override
  String get chatInboxSendsWhenPhoneOnline => 'Telefonun çevrimiçi olunca gider.';

  @override
  String get chatInboxFilesFromPhone => 'Dosyaları telefonundan gönder.';

  @override
  String get devicesManyAnswersNotice => 'Bilgisayarını kontrol et';

  @override
  String devicesManyAnswersLine(String name, String count) {
    return '$name bir saatte $count yanıttan fazlasını göndermeye çalıştı. Sen değilsen onu kaldır.';
  }

  @override
  String devicesManyDeletesLine(String name, String count) {
    return '$name bir saatte $count mesajından fazlasını silmeye çalıştı. Sen değilsen onu kaldır.';
  }

  @override
  String get fileViewInKryfo => 'Kryfo\'da görüntüle';

  @override
  String get fileOpenWith => 'Birlikte aç…';

  @override
  String get fileOpenWithNote => 'Diğer uygulama bu dosyayı görebilir. O ana kadar Kryfo onu şifreli tutar.';

  @override
  String get fileOtherAppKeepsCopy => 'Diğer uygulama bir kopyasını saklar.';

  @override
  String fileFrom(String name) {
    return '$name gönderdi';
  }

  @override
  String fileLines(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n satır',
    );
    return '$_temp0';
  }

  @override
  String get fileNotWords => 'Bu dosya metin değil. Kaydedebilir ya da başka bir uygulamayla açabilirsin.';

  @override
  String fileShowsFirst(String size) {
    return 'Burada ilk $size görünüyor. Tamamını okumak için dosyayı kaydet.';
  }

  @override
  String filePages(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n sayfa',
    );
    return '$_temp0';
  }

  @override
  String filePageOf(String page, String total) {
    return '$page / $total';
  }

  @override
  String filePage(String page) {
    return 'Sayfa $page';
  }

  @override
  String get fileSearchIn => 'Dosyada ara';

  @override
  String get fileSearchHint => 'Bu PDF\'te kelime bul';

  @override
  String get fileCopyOutside => 'Kryfo\'nun dışına bir kopya kaydedilir.';

  @override
  String fileSheets(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n sayfa',
    );
    return '$_temp0';
  }

  @override
  String fileSlides(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n slayt',
    );
    return '$_temp0';
  }

  @override
  String get fileFindHint => 'Bu dosyada ara';

  @override
  String fileTableRows(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n satır',
    );
    return '$_temp0';
  }

  @override
  String get fileShowTable => 'Tablo olarak göster';

  @override
  String get fileShowText => 'Metin olarak göster';

  @override
  String fileTableRow(String n) {
    return 'Satır $n';
  }

  @override
  String fileTableShowsRows(String n) {
    return 'Burada ilk $n satır görünüyor. Başka bir uygulama hepsini açabilir.';
  }

  @override
  String fileTableShowsColumns(String n) {
    return 'Burada ilk $n sütun görünüyor. Başka bir uygulama hepsini açabilir.';
  }

  @override
  String get filePictureNotHere => 'Kryfo bu resmi burada gösteremiyor. Kaydedebilir ya da başka bir uygulamayla açabilirsin.';

  @override
  String get fileSvgSimple => 'Basit bir biçimde gösteriliyor. Başka bir uygulama her ayrıntıyı gösterir.';

  @override
  String get fileZoomIn => 'Yakınlaştır';

  @override
  String get fileZoomOut => 'Uzaklaştır';

  @override
  String get filePdfLocked => 'Bu PDF\'in parolası var. Okumak için başka bir uygulamayla aç.';

  @override
  String get filePdfUnreadable => 'Kryfo bu PDF\'i gösteremiyor. Kaydedebilir ya da başka bir uygulamayla açabilirsin.';

  @override
  String get soundOpenPlayer => 'Oynatıcıyı açar';

  @override
  String get soundSpeed => 'Oynatma hızı';

  @override
  String get soundClosePlayer => 'Oynatıcıyı kapat';

  @override
  String get soundPlayingInKryfo => 'Kryfo\'da çalıyor';

  @override
  String get soundBack15 => '15 saniye geri';

  @override
  String get soundForward15 => '15 saniye ileri';

  @override
  String get soundRepeat => 'Tekrarla';

  @override
  String get soundUpNext => 'Sıradaki';

  @override
  String soundVoiceFrom(String name) {
    return '$name adlı kişiden sesli mesaj';
  }

  @override
  String get sendSheetTo => 'Gönder:';

  @override
  String get sendSheetCleaned => 'Göndermeden önce temizlenir';

  @override
  String get sendSheetCleanedSome => 'Fotoğraflar ve videolar temizlenir';

  @override
  String get sendSheetFiles => 'Dosyalar';

  @override
  String get sendSheetRecent => 'Son';

  @override
  String get sendSheetChoosePhotos => 'Fotoğraf ve video seç';

  @override
  String get sendSheetBrowseFiles => 'Bu telefondaki tüm dosyalara göz at';

  @override
  String get sendSheetNoRecent => 'Sohbetlerinde gönderdiğin ve aldığın dosyalar burada görünür.';

  @override
  String sendSheetChosen(String n) {
    return 'Seçildi, sıra $n';
  }

  @override
  String get sendSheetAsFile => 'Dosya olarak gönder';

  @override
  String get sendSheetAsFileLine => 'Orijinal kalite, sıkıştırma yok';

  @override
  String sendSheetSend(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n gönder',
    );
    return '$_temp0';
  }

  @override
  String sharedWith(String name) {
    return '$name ile paylaşılanlar';
  }

  @override
  String sharedIn(String name) {
    return '$name içinde paylaşılanlar';
  }

  @override
  String get sharedTabMedia => 'Medya';

  @override
  String get sharedTabFiles => 'Dosyalar';

  @override
  String get sharedTabVoice => 'Ses';

  @override
  String get sharedTabLinks => 'Bağlantılar';

  @override
  String get sharedNoPhotos => 'Bu sohbette gönderilen fotoğraflar burada görünür.';

  @override
  String get sharedNoFiles => 'Bu sohbette gönderilen dosyalar burada görünür.';

  @override
  String get sharedNoVoice => 'Bu sohbetteki sesli mesajlar burada görünür.';

  @override
  String get sharedNoLinks => 'Bu sohbette gönderilen bağlantılar burada görünür.';

  @override
  String get sharedYourVoice => 'Sesli mesajın';

  @override
  String get sharedOpensLink => 'Bağlantıyı başka bir uygulamada açar';

  @override
  String voiceSpeedLabel(String speed) {
    return '${speed}x';
  }

  @override
  String voiceSpeedA11y(String speed) {
    return 'Oynatma hızı $speed';
  }

  @override
  String voiceSeekValue(String at, String total) {
    return '$total içinde $at';
  }

  @override
  String get chatReactHeart => 'Kalple tepki ver';

  @override
  String get homeDraftLabel => 'Taslak:';

  @override
  String homeDraftA11y(String text) {
    return 'Taslak: $text';
  }

  @override
  String handleSuggestFree(String handle) {
    return '@$handle boşta, bunu kullan';
  }

  @override
  String get notifRequestsChannel => 'Mesaj istekleri';

  @override
  String get notifRequestsChannelLine => 'Henüz eklemediğin kişilerden gelen ilk mesajlar';

  @override
  String get notifRequestPopups => 'Mesaj istekleri için açılır bildirim';

  @override
  String get notifRequestPopupsHint => 'Açıkken yeni bir istek sesle belirir. Kapalıyken bildirimlerinde sessizce bekler.';

  @override
  String homeGroupLine(String name, String preview) {
    return '$name: $preview';
  }

  @override
  String get bannerOpen => 'Sohbeti aç';

  @override
  String bannerOpenWith(String name) {
    return '$name ile sohbeti aç';
  }

  @override
  String bannerNewMessages(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString yeni mesaj',
    );
    return '$_temp0';
  }

  @override
  String get composerSendSilent => 'Sessiz gönder';

  @override
  String get composerSendHoldHint => 'Daha fazla seçenek için basılı tutun';

  @override
  String get homeGroupShotsLine => 'Mesaj';

  @override
  String get autoGetFilesWait => 'Dosyalar, onlara dokunduğunda iner.';

  @override
  String fileSetGetAll(String size) {
    return 'Tümünü al · $size';
  }

  @override
  String fileSetGetting(String done, String total) {
    return '$total dosyadan $done alındı';
  }

  @override
  String fileUntil(String date) {
    return '$date tarihine kadar';
  }

  @override
  String trayToSend(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Gönderilecek: $n',
    );
    return '$_temp0';
  }

  @override
  String get trayHint => 'Yeniden adlandırmak için bir dosyaya basılı tut. Her dosya gönderilmeden önce temizlenir.';

  @override
  String get trayHintSome => 'Yeniden adlandırmak için bir dosyaya basılı tut. Fotoğraflar ve videolar temizlenir. Diğer dosyalar olduğu gibi gönderilir.';

  @override
  String get trayTimeSoon => 'Tor üzerinden bir dakikadan az';

  @override
  String trayTimeMinutes(String n) {
    return 'Tor üzerinden yaklaşık $n dk';
  }

  @override
  String get trayTimeSoonDirect => 'Bir dakikadan az';

  @override
  String trayTimeMinutesDirect(String n) {
    return 'Yaklaşık $n dk';
  }

  @override
  String get torNeedsTrying => 'Tor bağlantısı gerekiyor, deneniyor…';

  @override
  String trayMost(String size) {
    return 'dosya başına $size kadar';
  }

  @override
  String get trayRenameHint => 'Yeniden adlandırmak için basılı tut';

  @override
  String get trayRenameTitle => 'Dosyayı yeniden adlandır';

  @override
  String get traySpoiler => 'Spoiler';

  @override
  String get filesSearchHint => 'Dosyaları ada göre ara';

  @override
  String get filesClearSearch => 'Aramayı temizle';

  @override
  String get filesAllTypes => 'Tüm türler';

  @override
  String get filesTypeTitle => 'Bu türdeki dosyaları göster';

  @override
  String get filesTypeDocs => 'Belgeler';

  @override
  String get filesTypeCode => 'Kod ve metin';

  @override
  String get filesTypeAudio => 'Ses';

  @override
  String get filesTypeVideo => 'Videolar';

  @override
  String get filesTypeArchives => 'Arşivler';

  @override
  String get filesTypeOther => 'Diğer dosyalar';

  @override
  String get filesFromAnyone => 'Herkesten';

  @override
  String filesFrom(String name) {
    return 'Gönderen: $name';
  }

  @override
  String get filesFromTitle => 'Şu kişiden dosyaları göster';

  @override
  String get filesSomeone => 'Bir üye';

  @override
  String get filesNewest => 'En yeni';

  @override
  String get filesOldest => 'En eski';

  @override
  String get filesLargest => 'En büyük';

  @override
  String get filesOrderTitle => 'Dosyaları sırala';

  @override
  String get filesOnPhone => 'Bu telefonda';

  @override
  String filesCount(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n dosya',
    );
    return '$_temp0';
  }

  @override
  String get filesNoMatch => 'Başka bir ad ya da filtre dene.';

  @override
  String get filesOpen => 'Aç';

  @override
  String get filesShowInChat => 'Sohbette göster';

  @override
  String get spoilerLabel => 'Spoiler fotoğraf';

  @override
  String get spoilerTapToSee => 'Görmek için dokun';

  @override
  String get selectStart => 'Seç';

  @override
  String get selectDone => 'Seçimi bitir';

  @override
  String selectCount(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n seçildi',
    );
    return '$_temp0';
  }

  @override
  String get filesRemoveDownload => 'İndirmeyi kaldır';

  @override
  String get filesRemoveDownloadLine => 'Bu, bu telefondaki yerini boşaltır. Mesaj kalır. Dosya yeniden indirilemez: gerekirse yeniden göndermesini iste.';

  @override
  String get filesRemoveDownloadYes => 'Kaldır';

  @override
  String get fileNotHere => 'Bu telefondan kaldırıldı';

  @override
  String sendSheetDiscardTitle(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n dosya atılsın mı?',
    );
    return '$_temp0';
  }

  @override
  String get sendSheetDiscardLine => 'Henüz hiçbir şey gönderilmedi.';

  @override
  String get sendSheetDiscard => 'At';

  @override
  String get sendSheetKeep => 'Tut';

  @override
  String get fileDocUnreadable => 'Bu belge burada gösterilemiyor. Kaydedebilir ya da başka bir uygulamayla açabilirsin.';

  @override
  String get fileDocCut => 'Bu belgenin geri kalanı burada gösterilemeyecek kadar uzun.';

  @override
  String get mediaProgressPreparingNow => 'Hazırlanıyor';

  @override
  String get mediaProgressFinishing => 'Tamamlanıyor';

  @override
  String archiveMore(String n) {
    return '+ $n tane daha';
  }

  @override
  String archiveUnpacked(String size) {
    return 'açılınca $size';
  }

  @override
  String get archiveProtected => 'Korumalı';

  @override
  String get settingsShareMenu => 'Sohbetleri paylaşım menüsünde göster';

  @override
  String get settingsShareMenuHint => 'Başka bir uygulamadan paylaşırken son sohbetlerin adlarıyla görünür.';

  @override
  String get settingsShareMenuHintLocked => 'Son sohbetlerin, diğer uygulamaların paylaşım menüsünde yalnızca Kryfo\'nun kilidi açıkken adlarıyla görünür.';

  @override
  String get settingsShareMenuDisguised => 'Kryfo başka bir simge taşırken sohbetlerin paylaşım menüsünün dışında kalır.';

  @override
  String get connCheckTitle => 'Bağlantımı kontrol et';

  @override
  String get connCheckLine => 'Paylaşılacak olan yalnızca bu: Tor buradan nasıl çıkıyor, ne kadar sürdü ve neyin geçemediği. IP adresi yok, konum yok, köprü satırı yok, cihaz kimliği yok. Sen kopyalayana ya da gönderene kadar hiçbir şey çıkmaz.';

  @override
  String get connCheckEnglish => 'Kontrol İngilizce, böylece her yerde aynı okunur.';

  @override
  String get connCheckAgain => 'Tekrar kontrol et';

  @override
  String get connCheckSend => 'Marios’a gönder';

  @override
  String get storyRow => 'Hikâyeni paylaş';

  @override
  String get storyHint => 'Kryfo’yu neden kullandığını kendi sözlerinle anlat. Hikâyeler yalnızca senin onayınla paylaşılır.';

  @override
  String get storyHintAnon => 'Kryfo’yu neden kullandığını kendi sözlerinle anlat. Anonim yazabilirsin, hikâyeler yalnızca senin onayınla paylaşılır.';

  @override
  String get storyTemplate => 'Kryfo’yu neden kullanıyorum:\n\nYaşadığım yerde neler engelli:\n\nBölge (isteğe bağlı):\n';

  @override
  String get chatFindingMessage => 'Mesaj aranıyor';

  @override
  String get chatMessageGone => 'O mesaj artık yok.';

  @override
  String get gifFavTab => 'Favoriler';

  @override
  String get gifFavAdd => 'Favorilere ekle';

  @override
  String get gifFavAdded => 'Favorilere eklendi';

  @override
  String get gifFavCouldNotAdd => 'Favorilere eklenemedi. Tekrar dene.';

  @override
  String get gifFavRemove => 'Favorilerden çıkar';

  @override
  String get gifFavRemoved => 'Favorilerden çıkarıldı';

  @override
  String get gifFavEdit => 'Favorileri düzenle';

  @override
  String get gifFavEditTitle => '*Favorilerin*';

  @override
  String get gifFavEditHint => 'Sıralamak için basılı tutup sürükle. Çıkarmak için çarpıya dokun.';

  @override
  String get gifFavKept => 'Bu telefonda şifreli saklanır. GIF araması kapalıyken de çalışır.';

  @override
  String get gifFavKeptDesk => 'Bu bilgisayarda şifreli saklanır. GIF araması kapalıyken de çalışır.';

  @override
  String get gifFavEmptyTitle => 'Henüz favori yok';

  @override
  String get gifFavEmptyLine => 'Buraya eklemek için bir sohbette ya da GIF’lerde bir GIF’e basılı tut.';

  @override
  String get gifFavMoveEarlier => 'Öne al';

  @override
  String get gifFavMoveLater => 'Arkaya al';

  @override
  String gifFavTileA11y(String number) {
    return 'Favori GIF $number';
  }

  @override
  String get groupPhotoRowHint => 'Gruptaki herkes görür';

  @override
  String get groupPhotoYouChanged => 'Grup fotoğrafını değiştirdin';

  @override
  String groupPhotoTheyChanged(String name) {
    return '$name grup fotoğrafını değiştirdi';
  }

  @override
  String get groupPhotoYouRemoved => 'Grup fotoğrafını kaldırdın';

  @override
  String groupPhotoTheyRemoved(String name) {
    return '$name grup fotoğrafını kaldırdı';
  }

  @override
  String get docTraceNames => 'yazar adları';

  @override
  String get docTraceDates => 'tarihler';

  @override
  String get docTraceApp => 'uygulama ve cihaz adları';

  @override
  String get docTraceHistory => 'düzenleme geçmişi';

  @override
  String get docTracePaths => 'klasör yolları';

  @override
  String get docTracePreview => 'önizleme resmi';

  @override
  String get docTraceTags => 'şarkı bilgileri';

  @override
  String get docTracePhotoDetails => 'fotoğraf bilgileri';

  @override
  String get docTraceOther => 'diğer gizli bilgiler';

  @override
  String get docListSep => ', ';

  @override
  String docCleanedLine(String list) {
    return 'Göndermeden önce temizlendi: $list';
  }

  @override
  String get docSendAsItIsTitle => 'Olduğu gibi gönderilsin mi?';

  @override
  String get docCantCleanLine => 'Kryfo bu dosyayı temizleyemiyor. Olduğu gibi gider.';

  @override
  String get docCantCleanLocked => 'Parolayla korunuyor, bu yüzden Kryfo onu temizleyemiyor. Olduğu gibi gider.';

  @override
  String get docCantCleanSigned => 'İmzalı ve temizlemek imzayı bozar. Olduğu gibi gider.';

  @override
  String get docCantCleanPhoto => 'Kryfo bu fotoğrafı temizleyemiyor. Olduğu gibi gider.';

  @override
  String get docSendAsItIs => 'Olduğu gibi gönder';

  @override
  String get deskBarMinimize => 'Küçült';

  @override
  String get deskBarMaximize => 'Büyüt';

  @override
  String get deskBarRestore => 'Önceki boyut';

  @override
  String get appearanceSystemBar => 'Sistemin başlık çubuğunu kullan';

  @override
  String get appearanceSystemBarHint => 'Kryfo bir sonraki açılışında geçerli olur';

  @override
  String get reactHeart => 'Kalp';

  @override
  String get reactThumbsUp => 'Beğeni';

  @override
  String get reactLaughing => 'Kahkaha';

  @override
  String get reactSurprised => 'Şaşkınlık';

  @override
  String get reactSad => 'Hüzün';

  @override
  String get reactFire => 'Ateş';

  @override
  String get reactFokia => 'Fokia';

  @override
  String reactYours(String name) {
    return '$name, sizin';
  }

  @override
  String get reactHoldHint => 'Büyük efekti oynat';

  @override
  String reactChipYours(String name, String count) {
    return '$name, $count, sizinki de var. Geri almak için dokunun';
  }

  @override
  String reactChipTheirs(String name, String count) {
    return '$name, $count. Kendinizinkini eklemek için dokunun';
  }

  @override
  String get fmtBarLabel => 'Biçimlendirme';

  @override
  String get fmtBold => 'Kalın';

  @override
  String get fmtItalic => 'İtalik';

  @override
  String get fmtUnderline => 'Altı çizili';

  @override
  String get fmtStrike => 'Üstü çizili';

  @override
  String get fmtCode => 'Kod';

  @override
  String get fmtSpoiler => 'Spoiler';

  @override
  String get fmtLink => 'Bağlantı';

  @override
  String get fmtQuote => 'Alıntı';

  @override
  String get fmtList => 'Liste';

  @override
  String get fmtLinkHint => 'Bağlantı yapıştırın ya da yazın';

  @override
  String get fmtLinkAdd => 'Bağlantıyı ekle';

  @override
  String get fmtLinkCancel => 'Kelimeleri olduğu gibi bırak';

  @override
  String get fmtLinkSheetTitle => 'Bu bağlantı açılsın mı?';

  @override
  String fmtLinkSheetLine(String words) {
    return 'Metin “$words” diyor. Gerçekte buraya gidiyor:';
  }

  @override
  String get fmtLinkOpen => 'Aç';

  @override
  String get fmtLinkCopy => 'Adresi kopyala';

  @override
  String get fmtLinkCopied => 'Adres kopyalandı';

  @override
  String get fmtSpoilerHidden => 'Gizli kelimeler, göstermek için dokunun';

  @override
  String get fmtCodeLabel => 'Kod';

  @override
  String get fmtCopy => 'Kopyala';

  @override
  String get fmtCopied => 'Kopyalandı';

  @override
  String get fmtCopyCode => 'Kodu kopyala';

  @override
  String get reactHoldPill => 'Büyük efekt için ❤️ 🔥 😂 ya da Fokia’yı basılı tutun';

  @override
  String get fmtTipLead => 'Biçimlendirmek için metni seçin ya da yazın';

  @override
  String get fmtTipSamples => '**kalın** _italik_ ||spoiler||';

  @override
  String get backupTipPill => 'Ara sıra bir yedek al, bir şey olursa diye';

  @override
  String get linkCheckPillChecking => 'Bağlantı denetleniyor…';

  @override
  String get linkCheckPillRetrying => 'Denetlenemedi, yeniden deneniyor';

  @override
  String get sendSheetOpenInGallery => 'Galeride aç';

  @override
  String get pickNotOnPhone => 'Hiç fotoğraf gelmedi. Yalnızca buluttaysa önce Google Fotoğraflar\'da aç.';

  @override
  String get settingsBlockAi => 'Yapay zekâyı ve ekran görüntüsünü engelle';

  @override
  String get settingsBlockAiLine => 'Ekran görüntüsünü engeller ve Gemini ile diğer asistanların Kryfo\'yu okumasını durdurur.';

  @override
  String get settingsBlockAiLineDesk => 'Kryfo penceresinin ekran görüntüsünü ve ekran kaydını engeller, pencereyi Windows Recall\'ın dışında tutar.';

  @override
  String get shareOfflineRow => 'Kryfo’yu çevrimdışı paylaş';

  @override
  String get shareOfflineRowHint => 'İnternet gerekmez';

  @override
  String get shareNoKryfoYet => 'Henüz Kryfo’su yok mu?';

  @override
  String get shareGiveOffline => 'Çevrimdışı ver, telefondan telefona';

  @override
  String get sharePickTitle => 'Kryfo’yu paylaş';

  @override
  String get sharePickHead => 'İnternet yok mu?\n*Elden ele ver.*';

  @override
  String get sharePickLine => 'Kryfo’yu yanındaki birine ver. Uygulama mağazası yok, internet yok, arada kimse yok.';

  @override
  String get shareHow => 'Nasıl';

  @override
  String get sharePhoneToPhone => 'Telefondan telefona';

  @override
  String get shareBest => 'En iyisi';

  @override
  String get sharePhoneHint => 'Telefonun küçük bir Wi-Fi kurar. Onlar tarar, sonra indirir.';

  @override
  String get sharePhoneHintOwn => 'Hotspot’unu aç. Onlar tarar, sonra indirir.';

  @override
  String get shareSendFileHint => 'Quick Share, Bluetooth veya başka bir uygulama';

  @override
  String get shareUsb => 'USB belleğe veya SD karta kaydet';

  @override
  String get shareUsbHint => 'Sonra göreceğin biri için';

  @override
  String get shareYourWords => 'Senin Kryfo’nun 4 kelimesi';

  @override
  String get shareTheirsShowSame => 'Onların Kryfo’su kurulunca aynı 4 kelimeyi gösterir.';

  @override
  String sharePickFoot(String version, String size) {
    return 'Kryfo $version · $size · Android telefonlar için. iPhone’lar yalnızca App Store’dan kurar.';
  }

  @override
  String shareMb(int mb) {
    final intl.NumberFormat mbNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String mbString = mbNumberFormat.format(mb);

    return '$mbString MB';
  }

  @override
  String get shareStepOneTheirs => 'Adım 1 / 2 · onların telefonu';

  @override
  String get shareMakingWifi => 'Küçük bir Wi-Fi kuruluyor';

  @override
  String get shareMakingWifiLine => 'Sadece bu telefon ve onlarınki için. Birkaç saniye.';

  @override
  String get shareScanToJoin => 'Wi-Fi’ıma katılmak için tara';

  @override
  String get shareQrJoinLabel => 'Wi-Fi’a katılmak için QR kodu';

  @override
  String get shareNetwork => 'Ağ';

  @override
  String get sharePassword => 'Şifre';

  @override
  String get shareOnlyTheseTwo => 'Sadece bu telefon ve onlarınki için. İnternete bağlı değil.';

  @override
  String get shareLeftWifi => 'Telefonun bunun için kendi Wi-Fi’ından ayrıldı. Paylaşımı durdurana kadar Kryfo mobil veri kullanır.';

  @override
  String get shareTheyreConnected => 'Bağlandılar';

  @override
  String get shareStepOneHotspot => 'Adım 1 / 2 · hotspot’un';

  @override
  String get shareTurnOnHotspot => 'Hotspot’unu aç';

  @override
  String get shareOwnLine => 'Bu Android sürümünde Kryfo Wi-Fi’ı kendisi kuramaz. Ayarlarda tek bir anahtar.';

  @override
  String get shareOpenHotspotSettings => 'Hotspot ayarlarını aç';

  @override
  String get shareOwnStep2 => 'Wi-Fi hotspot’u aç';

  @override
  String get shareOwnStep3 => 'Kryfo’ya geri dön';

  @override
  String get shareHotspotOn => 'Hotspot’un açık';

  @override
  String get shareWaitingHotspot => 'Hotspot’un bekleniyor';

  @override
  String get shareOwnJoinLine => 'Kendi Wi-Fi ayarlarından, senin ayarlarında görünen ad ve şifreyle katılırlar. Mobil verin açıksa, bağlı oldukları sürece onu kullanabilirler.';

  @override
  String get shareStepTwo => 'Adım 2 / 2 · onların kamerası';

  @override
  String get shareScanToDownload => 'İndirmek için tara';

  @override
  String get shareQrPageLabel => 'Kryfo’yu indirmek için QR kodu';

  @override
  String shareOrOpen(String link) {
    return 'Ya da $link adresini aç';
  }

  @override
  String get shareWhileOpen => 'Bu kod, bu ekran açık kaldığı sürece çalışır.';

  @override
  String shareDownloadsDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'indirme tamamlandı',
      one: 'indirme tamamlandı',
    );
    return '$_temp0';
  }

  @override
  String shareDownloading(int done, int total) {
    final intl.NumberFormat doneNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String doneString = doneNumberFormat.format(done);
    final intl.NumberFormat totalNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'İndiriliyor · $doneString / $totalString MB';
  }

  @override
  String get shareReadyNext => 'Sıradaki kişi için hazır';

  @override
  String get shareWaitingThem => 'Onlar bekleniyor';

  @override
  String get shareTheirsWillShow => 'Onların Kryfo’su gösterecek';

  @override
  String get shareCheckTogether => 'Birlikte kontrol et';

  @override
  String get shareKeepOpen => 'İşleri bitene kadar bu ekranı açık tut.';

  @override
  String get shareStop => 'Paylaşımı durdur';

  @override
  String get shareCheckTitle => '4 kelimeyi kontrol et';

  @override
  String get shareSameWords => 'Aynı *4 kelime mi?*';

  @override
  String get shareSameOk => '4 kelime bir karışıklığı fark etmene yardım eder. Kopyanın gerçek olduğundan emin olmak için kendi Wi-Fi’ın ya da bir kabloyla paylaş.';

  @override
  String get shareSameBad => 'Farklı kelimeler: kullanmamalarını ve silmelerini söyle.';

  @override
  String get shareBackToSharing => 'Paylaşıma dön';

  @override
  String get shareDoneHead => 'Kryfo *elden ele geçti*';

  @override
  String shareDoneLine(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString kişi senden aldı.',
      one: '1 kişi senden aldı.',
    );
    return '$_temp0 Kullanmadan önce 4 kelimeyi kontrol etmelerini iste.';
  }

  @override
  String get shareDoneOwn => 'Paylaşım kapalı. Hotspot’un hâlâ açık, işin bitince kapat.';

  @override
  String get shareNothingKept => 'Kimin indirdiğine dair hiçbir şey saklanmaz.';

  @override
  String get shareWifiOffKept => 'Küçük Wi-Fi yine kapalı. Kimin indirdiğine dair hiçbir şey saklanmaz.';

  @override
  String shareCheckVersionLine(String version) {
    return 'Onlarınki de Kryfo $version göstermeli. Daha eski bir sürüm mü? Silmelerini iste.';
  }

  @override
  String shareRxVersionLine(String version) {
    return 'Bu kopya Kryfo $version. Arkadaşının ekranı da aynı sürümü göstermeli.';
  }

  @override
  String sharePageVersion(String version) {
    return 'Bu Kryfo $version. İlk açılışta aynı sürümü gösterir.';
  }

  @override
  String get sharePageAfter => 'Kurduktan sonra indirilen dosyayı sil ve bu Wi-Fi’yi unut.';

  @override
  String get shareDeskOwnUnchecked => 'Henüz yayımlanan sürümle karşılaştırılmadı. Kryfo, Tor bağlanınca kontrol eder.';

  @override
  String get shareDeskOwnOther => 'Yayımlanan sürümle eşleşmiyor, bu yüzden Kryfo onu vermiyor.';

  @override
  String get shareDeskOwnCheckHead => 'Kryfo yalnızca kontrol ettiği yükleyicileri verir';

  @override
  String get shareWifiOffKryfoKept => 'Küçük Wi-Fi yine kapalı. Kryfo kimin indirdiğine dair hiçbir şey saklamaz.';

  @override
  String get shareShowMyQr => 'Beni eklemeleri için QR’ımı göster';

  @override
  String get shareStopped => 'Paylaşım durdu';

  @override
  String get shareStoppedZero => 'Bu sefer kimse indirmedi. Küçük Wi-Fi yine kapalı.';

  @override
  String get shareStoppedZeroOwn => 'Bu sefer kimse indirmedi. Hotspot’un hâlâ açık, istediğinde ayarlardan kapat.';

  @override
  String get shareStoppedLeft => 'Paylaşım ekranından çıktın, bu yüzden Kryfo paylaşımı durdurdu. Süren bir indirmenin bitmesi için 2 dakika vardı.';

  @override
  String get shareStoppedLock => 'Kryfo kilitlendi, bu yüzden paylaşım durdu. Süren bir indirmenin bitmesi için 2 dakika vardı.';

  @override
  String get shareStoppedGuess => 'Biri çok fazla yanlış bağlantı denedi, bu yüzden Kryfo güvenlik için durdu. Yeni bir kod için yeniden başlat.';

  @override
  String get shareStartAgain => 'Yeniden başlat';

  @override
  String get shareFailedHead => 'Telefonun Wi-Fi’ı başlatmadı';

  @override
  String get shareFailedLine => 'Bu, hotspot’un veya başka bir Wi-Fi paylaşımı zaten açıkken olur. Kapat, sonra tekrar dene.';

  @override
  String get shareFileInstead => 'Onun yerine uygulama dosyasını gönder';

  @override
  String shareSignedSize(String size) {
    return '$size · Kryfo imzalı';
  }

  @override
  String get shareFileLine => 'Quick Share ve Bluetooth internetsiz çalışır. Kurduktan sonra 4 kelimeyi birlikte kontrol edin.';

  @override
  String get shareChooseApp => 'Uygulama seç';

  @override
  String get shareUsbLine => 'Belleği tak veya kartı yerleştir, sonra onu seç. Kryfo uygulama dosyasını ve 4 kelimeli kısa bir notu kaydeder.';

  @override
  String get shareUsbNoteHint => '4 kelime ve nasıl kontrol edilir';

  @override
  String get shareChooseWhere => 'Yer seç';

  @override
  String get shareUsbPlace => 'bellek veya kart';

  @override
  String get shareSaveToUsb => 'USB’ye kaydet';

  @override
  String shareCopyingTo(String place) {
    return 'Kryfo kopyalanıyor: $place';
  }

  @override
  String get shareKeepPlugged => 'Bitene kadar takılı bırak.';

  @override
  String shareSavedTo(String place) {
    return 'Kaydedildi: *$place*';
  }

  @override
  String get shareSavedLater => 'Sonra alacak kişi için: uygulamayı kur, sonra 4 kelimesinin notla aynı olduğunu kontrol et.';

  @override
  String shareNoSpace(String place) {
    return 'Yeterli yer yok: $place';
  }

  @override
  String shareNoSpaceLine(String need, String free) {
    return 'Kryfo’nun orada $need alana ihtiyacı var. $free boş.';
  }

  @override
  String get shareSaveFailed => 'Kryfo oraya kaydedemedi';

  @override
  String get shareSaveFailedLine => 'Bellek veya kart çıkarılmış olabilir. Tekrar dene ya da başka bir yer seç.';

  @override
  String get shareChooseAnother => 'Başka bir yer seç';

  @override
  String shareNoteTitle(String version) {
    return 'Android için Kryfo $version';
  }

  @override
  String shareNoteHow(String file) {
    return '$file dosyasını kur, sonra aç. Kryfo ilk açılışta 4 kelime gösterir. Bunlar olmalı:';
  }

  @override
  String get shareNoteSame => 'F-Droid, GitHub ve kryfo.app’ten gelen her kopya bu kelimeleri gösterir. Farklı kelimeler mi? Kullanma. Sil.';

  @override
  String shareWordsSaid(String words) {
    return '4 kelime: $words';
  }

  @override
  String get sharePageFriend => 'Biri seninle Kryfo paylaşıyor. İnternet gerekmez.';

  @override
  String sharePageDownload(String size) {
    return 'Kryfo’yu indir · $size';
  }

  @override
  String get sharePageForAndroid => 'Android telefonlar için';

  @override
  String get sharePageForAndroidNewer => 'Android telefonlar için. Bu dosya yeni telefonlar için. Eski bir telefon “Uygulama yüklenmedi” derse, Kryfo’yu sonra kryfo.app’ten veya F-Droid’den al.';

  @override
  String get sharePageThen => 'Sonra';

  @override
  String get sharePageStep1 => 'Tarayıcın sorarsa Sakla’ya dokun';

  @override
  String get sharePageStep2 => 'Dosyayı aç ve bu tarayıcıdan yüklemeye izin ver';

  @override
  String get sharePageStep3 => 'Kryfo’yu aç ve 4 kelimeyi paylaşan kişiyle kontrol et';

  @override
  String get sharePageWordsLabel => 'Paylaşan kişinin Kryfo’su bu 4 kelimeyi gösterir';

  @override
  String get sharePageWordsLine => 'Kryfo bunları ilk açtığında gösterir. Farklı kelimeler mi? Kullanma. Sil.';

  @override
  String sharePageVerifier(String start, String end) {
    return 'AppVerifier var mı? Parmak izi $start ile başlar ve $end ile biter.';
  }

  @override
  String get sharePageIosA => 'Bu sayfada Android telefonlar için Kryfo var.';

  @override
  String get sharePageIosB => 'iPhone’lar uygulamaları yalnızca App Store’dan kurabilir.';

  @override
  String get shareRxIsReal => 'Bu gerçek Kryfo mu?';

  @override
  String get shareRxCompare => 'Bu *4 kelimeyi* karşılaştır';

  @override
  String get shareRxLine => 'Paylaşan kişi aynı 4 kelimeyi görüyor. Bu kelimeler bir karışıklığı fark etmene yardım eder. Kopyanın gerçek olduğundan emin olmak için arkadaşının kendi Wi-Fi’ı ya da bir kabloyla al.';

  @override
  String get shareRxSigned => 'F-Droid, GitHub ve kryfo.app’ten gelen her Android kopyasında aynı kelimeler';

  @override
  String get shareRxDifferent => 'Farklı kelimeler mi? Kullanma. Sil ve Kryfo’yu yeniden al.';

  @override
  String get shareRxTheyDont => 'Eşleşmiyor';

  @override
  String get shareRxTheyMatch => 'Eşleşiyor';

  @override
  String get shareRxWelcome => '*Kryfo*’ya hoş geldin';

  @override
  String get shareRxWelcomeLine => 'Kelimeler eşleşiyor. Hadi kuralım.';

  @override
  String get shareRxSetUp => 'Kryfo’yu kur';

  @override
  String get shareGiveOfflinePc => 'Bu bilgisayardan, internetsiz ver';

  @override
  String get shareKryfoWindows => 'Windows için Kryfo';

  @override
  String get shareKryfoLinux => 'Linux için Kryfo';

  @override
  String get shareKryfoAndroid => 'Android telefonlar için Kryfo';

  @override
  String get shareDeskPickLine => 'Kryfo’yu yakınındaki insanlara doğrudan bu bilgisayardan ver. Uygulama mağazası yok, arada kimse yok.';

  @override
  String get shareDeskSmallWifi => 'Küçük bir Wi-Fi kur';

  @override
  String get shareDeskSmallHintWin => 'Sadece bu bilgisayar ve onlarınki için, halka açık yerlerde en güvenli yol. Windows kuramazsa hotspot ayarlarını açarız.';

  @override
  String get shareDeskSmallHintLinux => 'Sadece bu bilgisayar ve onlarınki için, halka açık yerlerde en güvenli yol.';

  @override
  String get shareDeskLan => 'Bu Wi-Fi’da veya ağda';

  @override
  String get shareDeskLanHint => 'Diğer bilgisayarlar için. Bağlantıyı açarlar, sonra indirirler.';

  @override
  String get shareDeskLanPhones => 'Android telefonlar onu küçük bir Wi-Fi’dan ya da USB bellekten alır; böylece bu ağdaki kimse dosyayı değiştiremez.';

  @override
  String get shareDeskLanPhonesUsb => 'Android telefonlar onu USB bellekten alır; böylece bu ağdaki kimse dosyayı değiştiremez.';

  @override
  String get sharePageAndroidLan => 'Bu bilgisayar Android için Kryfo’yu yalnızca kendi Wi-Fi’ı ya da USB bellekle verir; böylece ortak bir ağdaki kimse dosyayı değiştiremez. Arkadaşından bunlardan birini iste.';

  @override
  String get shareDeskReplaceHead => 'Aynı adlı dosyalar değiştirilsin mi?';

  @override
  String get shareDeskReplaceLine => 'Bu klasörde bu adlarla dosyalar zaten var. Kryfo’nun kopyaları onların yerini alır.';

  @override
  String get shareDeskReplace => 'Değiştir';

  @override
  String get shareDeskUsb => 'USB belleğe veya klasöre kaydet';

  @override
  String get shareDeskWhat => 'Bu bilgisayarın paylaştıkları';

  @override
  String get shareDeskReady => 'Hazır';

  @override
  String get shareDeskNoCopy => 'Bu bilgisayarda henüz yükleyicinin kopyası yok';

  @override
  String get shareDeskAndroidRow => 'Android telefonlar';

  @override
  String get shareDeskAndroidGet => 'Henüz bu bilgisayarda yok. Bir kez Tor üzerinden al.';

  @override
  String get shareDeskMakingLine => 'Sadece bu bilgisayar ve onların telefonu için. Birkaç saniye.';

  @override
  String get shareDeskOnlyTwo => 'Sadece bu bilgisayar ve onların telefonu için. İnternete bağlı değil.';

  @override
  String get shareDeskOnlineLine => 'Sadece bu bilgisayar ve onların telefonu için. Bağlı oldukları sürece bu bilgisayarın internetini kullanabilirler.';

  @override
  String get shareDeskLeftWifi => 'Bu bilgisayar bunun için kendi Wi-Fi’ından ayrıldı. Paylaşmayı bitirince yeniden bağlanır.';

  @override
  String get shareDeskStepWin => 'Adım 1 / 2 · Windows hotspot’u';

  @override
  String get shareDeskTurnOnWin => 'Windows’ta Mobil etkin nokta’yı aç';

  @override
  String get shareDeskWinLine => 'Bu bilgisayarın Wi-Fi’ı Kryfo için bir ağ kuramıyor. Windows tek bir düğmeyle kurabilir.';

  @override
  String get shareDeskWinStep2 => 'Mobil etkin nokta’yı aç';

  @override
  String get shareDeskWinOn => 'Mobil etkin nokta açık';

  @override
  String get shareDeskWinWaiting => 'Mobil etkin nokta bekleniyor';

  @override
  String get shareDeskWinJoin => 'Windows’un orada gösterdiği ad ve şifreyle bağlanırlar. Bu bilgisayar çevrimiçiyse bağlıyken onun internetini kullanabilirler.';

  @override
  String get shareDeskOnWifi => 'Bu Wi-Fi’da';

  @override
  String get shareDeskFirewall => 'Windows, Kryfo’nun bu ağa erişmesine izin verilip verilmeyeceğini soruyor. Özel ağları seç.';

  @override
  String get shareDeskOnlyNetwork => 'Sadece bu ağda. İnternetten erişilemez.';

  @override
  String get shareDeskOnlySmall => 'Sadece bu küçük Wi-Fi’da.';

  @override
  String get shareDeskNewLink => 'Bağlantı bunu her açtığında yenidir.';

  @override
  String get shareDeskPublicHint => 'Kafede veya başka bir halka açık Wi-Fi’da bunun yerine küçük bir Wi-Fi kur veya USB bellek kullan.';

  @override
  String get shareDeskPublicHintUsb => 'Kafede veya başka bir halka açık Wi-Fi’da bunun yerine USB bellek kullan.';

  @override
  String get shareDeskCanGet => 'Alabilecekleri · 4 kelimeyi kontrol edin';

  @override
  String shareDeskStartsWith(String command, String hex) {
    return '$command, $hex ile başlar';
  }

  @override
  String get shareDeskSameAndroid => 'F-Droid, GitHub ve kryfo.app’ten gelen her Android kopyasında aynı kelimeler';

  @override
  String shareDeskPhonesSee(String name) {
    return 'Bağlantıyı açan telefonlar “Bu bilgisayarda sadece $name var” görür.';
  }

  @override
  String get shareDeskKeepOpen => 'İşleri bitene kadar bu pencereyi açık tut.';

  @override
  String get shareDeskBlockedHead => 'Diğer cihaz bu bilgisayara ulaşamıyor';

  @override
  String get shareDeskBlockedWin => 'Aynı Wi-Fi’da olduğunuzu kontrol edin. Windows Kryfo’yu sorduysa özel ağlarda izin ver.';

  @override
  String get shareDeskBlockedLinux => 'Bu bilgisayardaki bir güvenlik duvarı Kryfo’yu engelliyor olabilir. İzin ver veya USB bellek kullan.';

  @override
  String get shareDeskUseUsb => 'Bunun yerine USB bellek kullan';

  @override
  String get shareDeskUseUsbShort => 'USB bellek kullan';

  @override
  String get shareDeskPublicHead => 'Bu ağ paylaşım için kullanılamaz';

  @override
  String get shareDeskPublicLine => 'Burada bu bilgisayara internetten ulaşılabiliyor, bu yüzden Kryfo burada sayfa açmaz. Bunun yerine küçük bir Wi-Fi kur veya USB bellek kullan.';

  @override
  String get shareDeskPublicLineUsb => 'Burada bu bilgisayara internetten ulaşılabiliyor, bu yüzden Kryfo burada sayfa açmaz. Bunun yerine USB bellek kullan.';

  @override
  String get shareDeskOfflineHead => 'Bu bilgisayar hiçbir ağda değil';

  @override
  String get shareDeskOfflineLine => 'Bir Wi-Fi’a bağlan, küçük bir Wi-Fi kur veya USB bellek kullan.';

  @override
  String get shareDeskOfflineLineUsb => 'Bir Wi-Fi’a veya ağa bağlan, ya da USB bellek kullan.';

  @override
  String get shareDeskFailedHead => 'Bu bilgisayar Wi-Fi’ı başlatmadı';

  @override
  String get shareDeskFailedLine => 'Wi-Fi’ı meşgul veya kapalı olabilir. Tekrar dene veya bu Wi-Fi’da paylaş.';

  @override
  String get shareDeskNoPageHead => 'Kryfo sayfasını açamadı';

  @override
  String get shareDeskNoPageLine => 'Tekrar dene. Yine olursa USB bellek kullan.';

  @override
  String get shareDeskPageOff => 'Sayfa kapalı ve portu kapandı.';

  @override
  String get shareDeskWinOffLine => 'Kryfo’nun sayfası kapalı. İşin bitince Windows ayarlarında Mobil etkin nokta’yı kapat.';

  @override
  String get shareDeskStoppedZero => 'Bu sefer kimse indirmedi. Sayfa kapalı ve portu kapandı.';

  @override
  String get shareDeskUsbLine => 'Neyi kaydedeceğini seç, sonra belleği veya klasörü. Yanına 4 kelimeli kısa bir not eklenir.';

  @override
  String get shareDeskNoteHint => '4 kelime ve hash komutları';

  @override
  String get shareDeskTotal => 'Toplam';

  @override
  String get shareDeskChooseFolder => 'Klasör seç';

  @override
  String get shareDeskOpenFolder => 'Klasörü aç';

  @override
  String get shareDeskSavedLater => 'Sonra alan kişi: çalıştırmadan önce dosyanın 4 kelimesini veya hash’ini notla karşılaştırsın.';

  @override
  String get shareDeskSpaceFewer => 'Bir dosyanın işaretini kaldır veya başka bir yer seç.';

  @override
  String get shareDeskSpaceOther => 'Başka bir yer seç.';

  @override
  String get shareDeskPickFewer => 'Daha az dosya seç';

  @override
  String shareDeskNoteTitle(String version) {
    return 'Kryfo $version, internetsiz aktarıldı';
  }

  @override
  String get shareDeskNoteCheck => 'Bir dosyayı çalıştırmadan veya yüklemeden önce kontrol et. Bir bilgisayar dosyasının SHA-256 hash’i aşağıdakiyle aynı karakterlerle başlar. Bir Android dosyası, Kryfo ilk açıldığında 4 kelimesini gösterir.';

  @override
  String get shareDeskNoCopyHead => 'Bu bilgisayarda henüz yükleyicisinin kopyası yok';

  @override
  String get shareDeskNoCopyWin => 'Kryfo, kurulum dosyasıyla yüklendiğinde bir kopya tutar. Zip ve daha eski kurulumlarda yoktur.';

  @override
  String get shareDeskNoCopyLinux => 'Kryfo, install.sh geldiği tar.gz’yi aldığında bir kopya tutar.';

  @override
  String get shareDeskStillAndroid => 'Yine de Android telefonlar için Kryfo’yu verebilir.';

  @override
  String get shareDeskGetAndroidLine => 'Tor üzerinden aldığında Android telefonlar için Kryfo’yu verebilir.';

  @override
  String get shareDeskGetAndroid => 'Android sürümünü al';

  @override
  String get shareDeskOtherTitle => 'Diğer sürümleri al';

  @override
  String get shareDeskOtherHead => 'Onları *Tor üzerinden* al';

  @override
  String get shareDeskOtherHeadRunning => '*Tor üzerinden* alınıyor';

  @override
  String get shareDeskOtherLine => 'Kryfo’nun sürüm sayfasından. Her dosya, saklanmadan önce Kryfo’nun sağlama toplamları ve imza anahtarıyla kontrol edilir.';

  @override
  String get shareDeskOtherKeep => 'Bu sırada Kryfo’yu kullanmaya devam edebilirsin.';

  @override
  String get shareDeskOtherTor => 'Sadece bu Kryfo sürümünün dosyaları. Hiçbir şey kendiliğinden başlamaz.';

  @override
  String shareDeskAlready(String size) {
    return 'Zaten bu bilgisayarda · $size';
  }

  @override
  String get shareDeskAndroidMost => 'Android · çoğu telefon';

  @override
  String get shareDeskAndroidOlder => 'Android · eski telefonlar';

  @override
  String get shareDeskMostHint => 'Küçük dosya, çoğu telefon için';

  @override
  String get shareDeskChecked => 'Kontrol edildi';

  @override
  String get shareDeskNext => 'Sıradaki';

  @override
  String get shareDeskNotKept => 'Saklanmadı';

  @override
  String get shareDeskConnecting => 'Tor üzerinden bağlanılıyor';

  @override
  String shareDeskOf(int done, String total) {
    return '$done / $total';
  }

  @override
  String get shareDeskFetchSig => 'Kryfo imzalı değil, bu yüzden silindi';

  @override
  String get shareDeskFetchHash => 'Kryfo’nun sağlama toplamlarıyla eşleşmedi, bu yüzden silindi';

  @override
  String get shareDeskFetchSpace => 'Bu bilgisayarda yeterli yer yok';

  @override
  String get shareDeskFetchNet => 'Bağlantı koptu. Kaldığı yerden devam etmek için tekrar dene.';

  @override
  String get shareDeskStoppedGetting => 'Durduruldu. Kaldığı yerden devam etmek için tekrar dene.';

  @override
  String get shareDeskGetThem => 'Al';

  @override
  String get shareDeskStopGetting => 'Almayı durdur';

  @override
  String sharePageDownloadNamed(String name, String size) {
    return '$name indir · $size';
  }

  @override
  String get sharePageAlsoHere => 'Burada ayrıca:';

  @override
  String get sharePageBeforeRun => 'Çalıştırmadan önce';

  @override
  String get sharePageCheckPs => 'Dosyayı PowerShell’de kontrol et:';

  @override
  String get sharePageCheckTerm => 'Dosyayı bir terminalde kontrol et:';

  @override
  String sharePageHashStarts(String hex) {
    return 'Hash $hex ile başlar. Arkadaşının ekranı da aynısını bu 4 kelimeyle gösterir:';
  }

  @override
  String get sharePageSmartScreen => 'Windows bilgisayarını koruduğunu söyleyebilir. “Ek bilgi”yi, sonra “Yine de çalıştır”ı seç.';

  @override
  String get sharePageDiffStart => 'Başlangıç farklı mı? Çalıştırma. Sil.';

  @override
  String sharePageOnlyComputer(String name) {
    return 'Bu bilgisayarda sadece $name var.';
  }

  @override
  String get sharePageAskAndroid => 'Arkadaşından önce Android sürümünü almasını veya uygulama dosyasını sana başka bir yolla göndermesini iste.';

  @override
  String get shareRxBadHead => 'Bu kopyayı kullanma';

  @override
  String get shareRxBadLine => 'Şimdi sil. Sonra Kryfo’yu kryfo.app’ten, F-Droid’den veya güvendiğin birinden al.';

  @override
  String get shareRxDelete => 'Bu uygulamayı sil';

  @override
  String get shareRxCompareAgain => 'Yeniden karşılaştır';

  @override
  String get shareRxRedHead => 'Bu kopya Kryfo tarafından imzalanmamış';

  @override
  String get shareRxRedLine => '4 kelimesi Kryfo’nunkiler değil. Kullanma. Sil ve Kryfo’yu yeniden al.';

  @override
  String shareRxRedCard(String words) {
    return 'Kryfo’nun kelimeleri F-Droid, GitHub ve kryfo.app’ten gelen her kopyada $words.';
  }

  @override
  String get shareAppFile => 'Uygulama dosyasını gönder';

  @override
  String get shareWordsAskLine => 'Kryfo’larının gösterdiği 4 kelimeyi okumalarını iste. Bunlar seninkiler.';

  @override
  String mediaSetPhotosSaved(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n fotoğraf kaydedildi',
      one: '$n fotoğraf kaydedildi',
    );
    return '$_temp0';
  }

  @override
  String mediaSetVideosSaved(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n video kaydedildi',
      one: '$n video kaydedildi',
    );
    return '$_temp0';
  }

  @override
  String mediaSetItemsSaved(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n fotoğraf ve video kaydedildi',
    );
    return '$_temp0';
  }

  @override
  String mediaSetSavedSome(String saved, String total) {
    return '$total öğeden $saved tanesi kaydedildi. Diğerlerini kaydetmek için görüntüleyicide aç.';
  }

  @override
  String photoQualityAbout(String size) {
    return 'yaklaşık $size';
  }

  @override
  String get voiceHowTitle => 'Nasıl çalışır';

  @override
  String get voiceHowWhat => 'Sesli mesajlar, her birinin hemen altında okuyabileceğin yazıya dönüşür.';

  @override
  String get voiceHowHere => 'Her şey bu telefonda çalışır, internet olmasa bile. Dinlediğin hiçbir şey bir yere gönderilmez.';

  @override
  String get voiceHowHereDesk => 'Her şey bu bilgisayarda çalışır, internet olmasa bile. Dinlediğin hiçbir şey bir yere gönderilmez.';

  @override
  String voiceHowSize(String size) {
    return 'Konuşma modeli Whisper yaklaşık $size. Bu sayede internetsiz birçok dili anlayabilir. Bir kez indirilir, sen değiştirmedikçe yalnızca Wi-Fi ile.';
  }

  @override
  String voiceHowDelete(String model) {
    return 'Silmek için $model yanındaki çöp kutusuna dokun. Önceden yapılan dökümler kalır.';
  }

  @override
  String deskCatchUpOne(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n yeni mesaj',
      one: '$n yeni mesaj',
    );
    return '$_temp0';
  }

  @override
  String deskCatchUpMany(int count, String m, String c) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$c sohbette $m yeni mesaj',
    );
    return '$_temp0';
  }

  @override
  String get desktopCloseRow => 'Pencereyi kapattığımda';

  @override
  String get desktopCloseKeep => 'Çalışmaya devam et';

  @override
  String get desktopCloseQuit => 'Kryfo\'dan çık';

  @override
  String get desktopCloseKeepLine => 'Kryfo sistem tepsisinde kalır ve mesajlar gelmeye devam eder.';

  @override
  String get desktopCloseQuitLine => 'Kryfo kapanır. Tekrar açtığında mesajlar gelir.';

  @override
  String get desktopStartRowWindows => 'Kryfo\'yu Windows ile başlat';

  @override
  String get shareInChat => 'Kryfo sohbetinde gönder';

  @override
  String get shareInChatHint => 'Kryfo’nun son sürümünü kullanan ve elden ele verebilecek bir kişiye';

  @override
  String get shareChatLimit => 'Dosyalar en fazla 50 MB olabilir. Yalnızca Kryfo’nun kendi uygulama dosyası bunu aşabilir.';

  @override
  String shareChatAppTitle(String version) {
    return 'Android için Kryfo $version';
  }

  @override
  String get shareChatAppPlain => 'Android için Kryfo';

  @override
  String get shareChatNeedsLatest => 'Kryfo’nun son sürümü gerekir';

  @override
  String shareChatNeedsLatestLine(String name) {
    return '$name: bunu almak için Kryfo’nun son sürümü gerekir. Güncelleme sonrası yeniden dene.';
  }

  @override
  String get shareChatUnknown => 'Kryfo, sana yazdıklarında sürümlerini görür';

  @override
  String shareChatUnknownLine(String name) {
    return 'Kryfo, $name sana yazınca hangi sürümü kullandığını görür. Sonra yeniden dene.';
  }

  @override
  String get shareChatCantTake => 'Onların Kryfo’su uygulama dosyası alamaz';

  @override
  String get shareChatOnPhone => 'Telefonunda aç';

  @override
  String get shareChatNotSent => 'Kryfo bu kopyanın imzasını doğrulayamadı, bu yüzden burada kalıyor.';

  @override
  String shareChatSending(int done, int total) {
    return 'Gönderiliyor · $done / $total MB';
  }

  @override
  String shareChatDownload(String size) {
    return 'İndir · $size';
  }

  @override
  String shareChatProgress(int done, int total) {
    return '$done / $total MB';
  }

  @override
  String shareChatNoSpace(String need, String free) {
    return 'Yeterli yer yok. $need gerekiyor, $free boş.';
  }

  @override
  String shareChatWords(String words) {
    return '4 kelimesi: $words';
  }

  @override
  String get shareChatSave => 'Kaydet';

  @override
  String get shareChatPass => 'Elden ele ver';

  @override
  String get shareChatInstallLine => 'Kaydedilen dosyalar Dosyalar uygulamasından kurulur.';

  @override
  String get shareChatRefused => 'Bu dosya Kryfo tarafından imzalanmamıştı, bu yüzden Kryfo onu sildi.';

  @override
  String get linkConfirmTitle => 'Telefonundan onayla';

  @override
  String get linkConfirmLine => 'Telefonunda Kryfo’yu aç. Bu bilgisayarın hâlâ bağlı olduğunu doğruladığında mesajların buradan gider.';

  @override
  String get devicesLinkOwnWarning => 'Yalnızca sana ait ve önünde duran bir bilgisayarı bağla. Bağladığın herkes tüm mesajlarını okuyabilir ve gönderebilir.';

  @override
  String get devicesNewComputerNotice => 'Yeni bilgisayar bağlandı';

  @override
  String get devicesNewComputerShade => 'Mesajlarını okuyabilir ve gönderebilir. Senin değilse Kryfo’yu açıp kaldır.';

  @override
  String get notesSyncedWithDevices => 'Cihazlarınla eşitlendi';

  @override
  String pcUpdateReadyTitle(String version) {
    return 'Kryfo $version hazır';
  }

  @override
  String get pcUpdateReadyLine => 'İndirildi ve doğrulandı. Kryfo güncellemek için yeniden başlar.';

  @override
  String get pcUpdateNow => 'Güncelle';

  @override
  String get pcUpdateLater => 'Sonra';

  @override
  String get pcUpdateRefused => 'Bu indirme imzalı sürümle eşleşmedi, bu yüzden hiçbir şey yüklenmedi. Kryfo\'yu indirme sayfasından alın.';

  @override
  String get pcUpdateNoFolder => 'Kryfo burada kendi klasörünü güncelleyemiyor. Yeni sürüm indirme sayfasında.';

  @override
  String get pcUpdateCouldNotStart => 'Güncelleme başlatılamadı. Birazdan tekrar deneyin.';

  @override
  String get findNameRow => '@name ile bul';

  @override
  String get findNameRowLine => 'Birini herkese açık adıyla bulun';

  @override
  String get findNameHint => 'name';

  @override
  String get findNameShort => 'En az 3 harf ya da rakam yazın';

  @override
  String get settingsCantStop => 'Kryfo\'nun durduramadıkları';

  @override
  String get cantStopLede => 'Kryfo\'daki her özellik söylediğini yapar. Burada her birinin nerede bittiği yazıyor.';

  @override
  String get cantStopShotsHead => 'Sohbetlerde, gruplarda ve odalarda ekran görüntüsü engeli';

  @override
  String get cantStopShotsA11y => 'Ekranı okumasına izin verdiğin uygulamalar (erişilebilirlik uygulamaları) sohbeti yine de okuyabilir.';

  @override
  String get cantStopShotsMod => 'Root\'lu ya da değiştirilmiş bir telefon veya engeli yok sayacak şekilde değiştirilmiş bir Kryfo kopyası.';

  @override
  String get cantStopShotsDesk => 'Linux bilgisayarlarda ekran görüntüsü engellenemez. Windows\'ta bunu Yapay zekâyı ve ekran görüntüsünü engelle karşılar.';

  @override
  String get cantStopAiHead => 'Yapay zekâyı ve ekran görüntüsünü engelle';

  @override
  String get cantStopAiA11y => 'Android 8 ile 13 arasında, ekran erişimi verdiğin uygulamalar (erişilebilirlik) Kryfo\'yu yine de okuyabilir. Android 14\'ten itibaren bunu yalnızca TalkBack gibi gerçek erişilebilirlik araçları yapabilir.';

  @override
  String get cantStopAiGemini => 'Gemini\'nin yeni ekran otomasyonu (Android 16, bazı Pixel ve Galaxy telefonlar) yalnızca senin seçtiğin uygulamalarda çalışır ve Kryfo bunlardan biri değil. Henüz test edemedik.';

  @override
  String get cantStopAiKeyboard => 'Klavye uygulaman, her uygulamada olduğu gibi Kryfo\'da da yazdığını görür. Güvendiğin bir klavye kullan.';

  @override
  String get cantStopAiDesk => 'Windows\'ta Recall ve ekran yakalama engellenir. Linux bunları engelleyemez.';

  @override
  String get cantStopIconHead => 'Uygulama simgesini gizlemek';

  @override
  String get cantStopIconApps => 'Telefonundaki diğer uygulamalar Kryfo\'nun yüklü olduğunu yine de görebilir.';

  @override
  String get cantStopIconAndroid => 'Android\'in kendi pencereleri ve istemleri adını gösterebilir.';

  @override
  String get cantStopDeviceHead => 'Bağlı bir cihazı kaldırmak';

  @override
  String get cantStopDeviceKept => 'Biri tarafından kurcalanmış bir cihaz elindeki mesajları saklayabilir.';

  @override
  String get cantStopCleanHead => 'Fotoğraf ve videoları temizlemek';

  @override
  String get cantStopCleanMarks => 'Görünmez filigranlar ve kamera sensörünün kendi parmak izi resimde kalır.';

  @override
  String get cantStopCleanShown => 'Resmin gösterdikleri (yüzler, yerler, yansımalar) de kalır.';

  @override
  String get cantStopPassHead => 'Bilgisayarda parola cümlesi';

  @override
  String get cantStopPassGuess => 'Kryfo\'nun klasörünü kopyalayan biri kendi bilgisayarında parola cümleleri deneyebilir. Dört ya da daha fazla rastgele kelime dayanır, kısa bir parola cümlesi dayanmaz.';

  @override
  String get cantStopOnSite => 'kryfo.app\'te oku';

  @override
  String get trayVideoDeskLine => 'Bilgisayardan videolar tam kalitede gider.';

  @override
  String get fileNeedsTor => 'Büyük dosyalar Tor üzerinden gider. Tor bağlanınca göndermek için dokun.';

  @override
  String get shareKryfoOlder => 'Eski telefonlar için Kryfo';

  @override
  String get sharePickFirst => 'İlkini seç. Yüklenmezse diğerini dene.';

  @override
  String shareNameSize(String name, String size) {
    return '$name · $size';
  }

  @override
  String shareGetFirst(String size) {
    return 'Önce indir · $size';
  }

  @override
  String get shareOlderHint => 'İlkinin yüklenmediği telefonlar için';

  @override
  String get shareFetchSpacePhone => 'Bu telefonda yeterli alan yok';

  @override
  String shareGetFirstAbout(String size) {
    return 'Önce indir · yaklaşık $size';
  }

  @override
  String get nameOfferTitle => 'Bir @name al';

  @override
  String get nameOfferLine => 'Seni adınla ekleyebilsinler';

  @override
  String get nameOfferYours => '@name adın';

  @override
  String handleRemoveLock(Object handle) {
    return '30 gün boyunca kimse @$handle adını alamaz.';
  }

  @override
  String handleRemoved(Object handle) {
    return '@$handle kaldırıldı';
  }

  @override
  String get handleListOff => 'Kapalı: tam @name adını yazarak seni yine ekleyebilirler.';

  @override
  String get handleListOn => 'Açık: biri aramada bir kısmını yazınca @name adın çıkar.';

  @override
  String get handleTakeBack => 'Bunu yakın zamanda bıraktın. Sadece sen geri alabilirsin.';

  @override
  String get contactWhoTheyAre => 'Kim olduğu';

  @override
  String get contactWordsAreTheirs => 'Üç kelimesi. Güvenlik numarası onun olduğunu kanıtlar.';
}
