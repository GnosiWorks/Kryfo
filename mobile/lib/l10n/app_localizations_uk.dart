// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class AppLocalizationsUk extends AppLocalizations {
  AppLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get atmosphereNone => 'Немає';

  @override
  String get atmosphereEmber => 'Жар';

  @override
  String get atmosphereDusk => 'Сутінки';

  @override
  String get atmosphereMoss => 'Мох';

  @override
  String get atmosphereRose => 'Троянда';

  @override
  String get atmosphereDots => 'Крапки';

  @override
  String get atmosphereGrid => 'Сітка';

  @override
  String get atmosphereWaves => 'Хвилі';

  @override
  String get atmosphereDoodle => 'Малюнки';

  @override
  String get atmosphereRain => 'Дощ';

  @override
  String get atmosphereLateNight => 'Пізня ніч';

  @override
  String get atmosphereWarmAfternoon => 'Тепле пообіддя';

  @override
  String get atmosphereSnow => 'Сніг';

  @override
  String get atmosphereDesert => 'Пустеля';

  @override
  String get atmospherePaper => 'Папір';

  @override
  String get accentYellow => 'Жовтий';

  @override
  String get accentGrey => 'Сірий';

  @override
  String get accentPurple => 'Фіолетовий';

  @override
  String get accentLime => 'Лайм';

  @override
  String get accentVelvet => 'Оксамитовий';

  @override
  String get accentBlue => 'Синій';

  @override
  String get appearancePreview => 'Так виглядатимуть твої чати в цьому кольорі';

  @override
  String get appearanceSampleIn => 'Сьогодні ввечері в силі?';

  @override
  String get appearanceSampleOut => 'Так. О восьмій, на тому ж місці.';

  @override
  String get appearanceSampleButton => 'Відповісти';

  @override
  String get appearanceAccentHint => 'Цим кольором будуть кнопки, твої повідомлення й посилання. Значок застосунку лишиться жовтим.';

  @override
  String get appearanceChatWallpaper => 'Фон чатів';

  @override
  String get appearanceEveryChat => 'Усі чати';

  @override
  String get appearanceWallpaperHint => 'Власний фон чату, вибраний у його меню, важливіший. Фото лишаються на цьому телефоні, зашифровані разом із твоїми чатами.';

  @override
  String get appearanceWallpaperHintDesk => 'Власний фон чату, вибраний у його меню, важливіший. Фото лишаються на цьому комп’ютері, зашифровані разом із твоїми чатами.';

  @override
  String get backupThatPassphraseDoesNot => 'Ця парольна фраза не відкриває цей файл';

  @override
  String get backupThatFileIsNot => 'Цей файл не є резервною копією Kryfo';

  @override
  String get backupThisBackupIsFrom => 'Ця резервна копія з новішої версії Kryfo. Онови застосунок і спробуй ще раз';

  @override
  String get backupThisFileIsDamaged => 'Цей файл пошкоджений, і його неможливо прочитати';

  @override
  String get backupTheRestoreStoppedPartway => 'Відновлення перервалося на півдорозі';

  @override
  String get backupCouldNotMakeThe => 'Не вдалося створити ключ';

  @override
  String get contactCardMessageMeOn => 'Напиши мені в';

  @override
  String get contactCardScanToAdd => 'Відскануй у Kryfo, щоб додати мене.\nНічого іншого про тебе ця картка не знає.';

  @override
  String contactCardMessageMeOnKryfo(Object haloId) {
    return 'Напиши мені в Kryfo · $haloId';
  }

  @override
  String get contactStatusBlocked => 'Заблоковано';

  @override
  String get contactStatusKeysVerifiedInPerson => 'Ключі звірено особисто';

  @override
  String get contactStatusWaitingInRequests => 'Чекає в запитах';

  @override
  String get deliveryModeAlwaysOn => 'Завжди на зв’язку';

  @override
  String get deliveryModeCheckIns => 'Перевірки';

  @override
  String get deliveryModeThroughAHelperApp => 'Через застосунок-помічник';

  @override
  String get deliveryModeNotYet => 'ще ні';

  @override
  String get deliveryModeJustNow => 'щойно';

  @override
  String deliveryModeMinAgo(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString хв тому',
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
      other: '$countString години тому',
      many: '$countString годин тому',
      few: '$countString години тому',
      one: '$countString годину тому',
    );
    return '$_temp0';
  }

  @override
  String get deliveryModeYesterday => 'учора';

  @override
  String deliveryModeDaysAgo(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString дня тому',
      many: '$countString днів тому',
      few: '$countString дні тому',
      one: '$countString день тому',
    );
    return '$_temp0';
  }

  @override
  String get deliveryModeConnected => 'Підключено';

  @override
  String get deliveryModeConnecting => 'Підключення';

  @override
  String get deliveryModeNotConnected => 'Не підключено';

  @override
  String get deliveryModeCheckingNow => 'Іде перевірка';

  @override
  String deliveryModeLastCheckIn(Object agoLine) {
    return 'остання перевірка $agoLine';
  }

  @override
  String get deliveryModeNoCheckInYet => 'ще жодної перевірки';

  @override
  String deliveryModeConnectedNow(Object last) {
    return 'Зараз підключено · $last';
  }

  @override
  String deliveryModeConnecting2(Object last) {
    return 'Підключення · $last';
  }

  @override
  String get deliveryModeNoCheckInYet2 => 'Ще жодної перевірки';

  @override
  String deliveryModeLastChecked(Object agoLine) {
    return 'Остання перевірка $agoLine';
  }

  @override
  String get deliveryModeAHelperApp => 'застосунок-помічник';

  @override
  String deliveryModeWokenByNoWake(Object who) {
    return 'Будить $who · пробуджень ще не було';
  }

  @override
  String deliveryModeWokenByLastWake(Object who, Object agoLine) {
    return 'Будить $who · востаннє $agoLine';
  }

  @override
  String get introBudgetTomorrow => 'завтра';

  @override
  String introBudgetInDays(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'через $countString дня',
      many: 'через $countString днів',
      few: 'через $countString дні',
      one: 'через $countString день',
    );
    return '$_temp0';
  }

  @override
  String get introBudgetInAnHour => 'через годину';

  @override
  String introBudgetInHours(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'через $countString години',
      many: 'через $countString годин',
      few: 'через $countString години',
      one: 'через $countString годину',
    );
    return '$_temp0';
  }

  @override
  String get introBudgetInAFewMinutes => 'через кілька хвилин';

  @override
  String get lockStateUnlockKryfo => 'Розблокувати Kryfo';

  @override
  String get appInvalidUri => 'Недійсний uri';

  @override
  String appBundleError(Object e) {
    return 'Помилка пакета: $e';
  }

  @override
  String appAlreadySaved(Object parsed) {
    return 'Уже збережено: $parsed';
  }

  @override
  String appLongWindow(Object line) {
    return '$line довге вікно';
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
      other: '$pString сторінки',
      many: '$pString сторінок',
      few: '$pString сторінки',
      one: '$pString сторінка',
    );
    String _temp1 = intl.Intl.pluralLogic(
      e,
      locale: localeName,
      other: '$eString події',
      many: '$eString подій',
      few: '$eString події',
      one: '$eString подія',
    );
    return '$line ($heldString з $subsString, підключення $c с, $_temp0, $_temp1)';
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
      other: '$pString сторінки',
      many: '$pString сторінок',
      few: '$pString сторінки',
      one: '$pString сторінка',
    );
    String _temp1 = intl.Intl.pluralLogic(
      e,
      locale: localeName,
      other: '$eString події',
      many: '$eString подій',
      few: '$eString події',
      one: '$eString подія',
    );
    return '$line (підключення $c с, $_temp0, $_temp1)';
  }

  @override
  String appSDropped(Object host, Object secs) {
    return '$host $secs с, обірвано';
  }

  @override
  String appS(Object host, Object secs) {
    return '$host $secs с';
  }

  @override
  String get appTorWouldNotWake => 'Tor не прокинувся';

  @override
  String get appCheckStarted => 'Почалася';

  @override
  String get appTorNotReadyIn => 'Tor не готовий за 75 с';

  @override
  String get appOk => 'ОК';

  @override
  String get appOkNoRelayBegan => 'ОК, ретранслятори мовчать';

  @override
  String get appNoRelayReached => 'Ретранслятори недоступні';

  @override
  String get appOkCapped => 'ОК, перервано';

  @override
  String appSBy(Object how, int secs, String why) {
    final intl.NumberFormat secsNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String secsString = secsNumberFormat.format(secs);

    String _temp0 = intl.Intl.selectLogic(
      why,
      {
        'push': '$how, $secsString с, через push',
        'other': '$how, $secsString с, фонове завдання',
      },
    );
    return '$_temp0';
  }

  @override
  String get appAnAttachmentCouldNot => 'Не вдалося зберегти вкладення на цьому телефоні';

  @override
  String get appAnAttachmentCouldNotDesk => 'Не вдалося зберегти вкладення на цьому комп’ютері';

  @override
  String get appGroup2 => 'Група';

  @override
  String get appVoiceMessage => 'Голосове повідомлення';

  @override
  String get appPhoto => 'Фото';

  @override
  String get appNewRequest => 'Новий запит';

  @override
  String get appSomeoneYouHaveNot => 'Тобі написав хтось не з твоїх контактів';

  @override
  String appRequestFrom(String name) {
    return 'Повідомлення від $name';
  }

  @override
  String get appSettingUpYourKeys => 'Готуємо твої ключі';

  @override
  String get appOpeningYourChats => 'Відкриваємо твої чати';

  @override
  String get appStartingTor => 'Запускаємо Tor';

  @override
  String get appTimedMessagesAreNot => 'Зникаючі повідомлення не видаляються. Перезапусти Kryfo';

  @override
  String get appVoiceMessage2 => 'Голосове повідомлення';

  @override
  String appYou(Object body) {
    return 'Ти: $body';
  }

  @override
  String get appThisRoomHasAlready => 'Час цієї кімнати вже минув';

  @override
  String get appYouAreAlreadyIn => 'Ти вже в цій кімнаті';

  @override
  String get appCouldNotMakeA => 'Не вдалося створити ключ кімнати';

  @override
  String appJoined(Object linkName) {
    return 'Ти в кімнаті «$linkName»';
  }

  @override
  String get roomJoinWaitingToJoin => 'Очікування входу';

  @override
  String get roomJoinNotAnswering => 'Не відповідає';

  @override
  String roomJoinWaitingFor(Object room) {
    return 'Чекаємо, поки «$room» тебе впустить…';
  }

  @override
  String get roomJoinWaitingLine => 'Писати тут можна буде, щойно тебе впустять.';

  @override
  String get roomJoinNoAnswer => 'Ця кімната не відповідає.';

  @override
  String get roomJoinMayHaveEnded => 'Можливо, вона вже закінчилася.';

  @override
  String get roomJoinFullShort => 'Кімната заповнена';

  @override
  String get roomJoinFull => 'Ця кімната заповнена.';

  @override
  String get roomJoinFullLine => 'Вільних місць зараз немає. Спробуй пізніше або спитай того, хто поділився посиланням.';

  @override
  String get appBooting => 'Запуск...';

  @override
  String get appSettingUpYourIdentity => 'Готуємо твою ідентичність...';

  @override
  String get appAddSomeone => 'Додати когось';

  @override
  String get appScanTheirCodeOr => 'Відскануй код або встав те, що тобі дали: посилання, @ім’я користувача чи посилання на кімнату.';

  @override
  String get appScanTheirCodeOrDesk => 'Встав те, що тобі дали: посилання, @ім’я користувача чи посилання на кімнату.';

  @override
  String get appScanTheirCode => 'Відсканувати код';

  @override
  String get appAKryfoLinkA => 'Посилання Kryfo, посилання на кімнату або @name';

  @override
  String get appAddThem => 'Додати';

  @override
  String get appEveryWayToAdd => 'Усі способи додати когось';

  @override
  String get appShowYourCodeSend => 'Покажи свій код, надішли посилання, займи ім’я користувача';

  @override
  String get appHelloFromTheOther => 'Привіт з іншого боку';

  @override
  String get appIdentityRestored => 'Ідентичність відновлено';

  @override
  String get appIdentityCreated => 'Ідентичність створено';

  @override
  String get appStartingTor30s => 'Запуск Tor (~30 с)...';

  @override
  String get appScanOrImportA => 'Спершу відскануй або імпортуй контакт';

  @override
  String get appEncryptingSending30s => 'Шифрування + надсилання (~30 с)...';

  @override
  String get appTapStartListeningFirst => 'Спершу натисни «Почати слухати»';

  @override
  String get appYourKryfo => 'Твій Kryfo';

  @override
  String get appUriCopied => 'Uri скопійовано';

  @override
  String get appCopyUri => 'Копіювати uri';

  @override
  String get appAddAKryfo => 'Додати Kryfo';

  @override
  String get appScanQr => 'Сканувати QR';

  @override
  String get appPairingCode => 'Код з’єднання';

  @override
  String get appOrPaste => '- Або встав -';

  @override
  String get commonCancel => 'Скасувати';

  @override
  String get appImport => 'Імпортувати';

  @override
  String get appDev => 'Розробка';

  @override
  String get appYourKryfo2 => 'Твій Kryfo:';

  @override
  String get appRestoredFromDisk => 'Відновлено з диска';

  @override
  String get appStartListening => 'Почати слухати';

  @override
  String get appListening => 'Слухає';

  @override
  String get appShowMyQr => 'Показати мій QR';

  @override
  String get appImportPeer => 'Імпортувати контакт';

  @override
  String get appPeer => 'Контакт:';

  @override
  String get appMessageWillBeEncrypted => 'Повідомлення (буде зашифровано)';

  @override
  String get appEncryptSend => 'Шифрувати + надіслати';

  @override
  String appStatus(Object status) {
    return 'Стан: $status';
  }

  @override
  String get appSpeedPrivacy => 'Швидкість і приватність →';

  @override
  String get appDisableAppLock => 'Вимкнути блокування Kryfo?';

  @override
  String get appThePinWillBe => 'PIN-код буде видалено. Будь-хто, у кого опиниться твій телефон, побачить Kryfo, щойно відкриє його.';

  @override
  String get appDisable => 'Вимкнути';

  @override
  String get appAppLockOn => 'Блокування · увімкнено →';

  @override
  String get appAppLockOff => 'Блокування · вимкнено →';

  @override
  String get appTorIsOff => 'Tor вимкнено';

  @override
  String get appConnectedRoutedThrough3 => 'Підключено · маршрут через 3 ретранслятори';

  @override
  String get appReadyToChatAddressFinishing => 'Можна спілкуватися · адреса майже готова';

  @override
  String get appTor => 'Tor';

  @override
  String get appTorIsOffTurn => 'Tor вимкнено. Увімкни його, щоб підключатися приватно.';

  @override
  String get appTheFirstConnectionTakes => 'Перше підключення триває хвилину-дві, поки Tor будує приватний маршрут. Потім це зберігається в кеші, тож надалі Kryfo відкривається набагато швидше.';

  @override
  String get appTorNoRelayYet => 'Tor запущено, але жоден ретранслятор поки не відповідає. Kryfo пробує далі, а повідомлення чекають тут, доки якийсь не відповість.';

  @override
  String get appRelayAndFastModes => 'Режим «Швидкий» обходиться без Tor і працює швидше. Він у налаштуваннях, у розділі швидкості й приватності, і там сказано, чим за це платиш.';

  @override
  String get appOffline => 'Офлайн';

  @override
  String get appTorOff => 'Tor вимкнено';

  @override
  String get appTorReady => 'Tor готовий';

  @override
  String get appConnecting2 => 'Підключення';

  @override
  String get appWaitingForARelay => 'Чекаємо ретранслятор';

  @override
  String appStartingTorPct(Object pct) {
    return 'Запускаємо Tor · $pct';
  }

  @override
  String get appGettingNewMessages => 'Отримуємо нові повідомлення';

  @override
  String mediaProgressPausedOfWaitingFor(Object count, Object count2) {
    return 'Пауза · $count з $count2 · чекаємо решту';
  }

  @override
  String mediaProgressReceivingMedia(Object v) {
    return 'Отримання медіа · $v';
  }

  @override
  String get mediaProgressCancelSending => 'Скасувати надсилання';

  @override
  String get metaReaderEndsBeforeItShould => 'обривається передчасно';

  @override
  String get metaReaderCouldNotBeRead => 'не вдалося прочитати';

  @override
  String get metaReaderExifThatCannotBe => 'exif, який неможливо прочитати';

  @override
  String get metaReaderSamsungTrailer => 'хвіст samsung';

  @override
  String metaReaderChunk(Object type) {
    return 'блок $type';
  }

  @override
  String get metaReaderExifFlagSet => 'є прапорець exif';

  @override
  String get metaReaderXmpFlagSet => 'є прапорець xmp';

  @override
  String metaReaderAppBlock(Object id) {
    return 'блок app $id';
  }

  @override
  String get metaReaderUuidBox => 'контейнер uuid';

  @override
  String metaReaderBox(Object printable) {
    return 'контейнер $printable';
  }

  @override
  String get metaReaderAttachedData => 'долучені дані';

  @override
  String metaReaderItem(Object printable) {
    return 'елемент $printable';
  }

  @override
  String get miuiAutostartAlreadyAllowedToRun => 'Уже може працювати у фоні';

  @override
  String get miuiAutostartLetKryfoRunIn => 'Дозволь Kryfo працювати у фоні';

  @override
  String get miuiAutostartYourPhonePausesApps => 'Твій телефон призупиняє застосунки, щоб заощадити батарею. Без винятку Kryfo не може отримувати повідомлення, поки він закритий.';

  @override
  String get commonAllow => 'Дозволити';

  @override
  String get commonSkip => 'Пропустити';

  @override
  String get miuiAutostartOpenSettings => 'Відкрити налаштування';

  @override
  String get miuiAutostartCouldnTOpenIt => 'Не вдалося відкрити. Пошукай автозапуск у налаштуваннях телефону';

  @override
  String get batteryGuideHuawei => 'Huawei та Honor закривають застосунки, якими керують самі. На наступному екрані знайди Kryfo, вимкни «Керувати автоматично» й залиш увімкненими автозапуск, вторинний запуск і роботу у фоні.';

  @override
  String get batteryGuideOppo => 'Oppo та Realme зупиняють застосунки у фоні. На наступному екрані знайди Kryfo й дозволь автозапуск. У розділі «Батарея» дозволь йому й роботу у фоні.';

  @override
  String get batteryGuideVivo => 'Vivo зупиняє застосунки у фоні. На наступному екрані знайди Kryfo й дозволь йому запускатися у фоні. У розділі «Батарея» дозволь йому й високе споживання енергії у фоні.';

  @override
  String get batteryGuideSamsung => 'Samsung присипляє застосунки, які вважає невикористовуваними. На наступному екрані відкрий «Обмеження використання у фоні» й додай Kryfo до «Застосунків, що ніколи не сплять».';

  @override
  String get batteryGuideOnePlus => 'OnePlus зупиняє застосунки у фоні. На наступному екрані знайди Kryfo й дозволь автозапуск. У розділі «Батарея» вибери для нього «Не оптимізувати».';

  @override
  String get batteryGuideXiaomiTitle => 'Нехай Kryfo працює';

  @override
  String get batteryGuideXiaomi => 'Xiaomi зупиняє застосунки у фоні, навіть з увімкненим автозапуском. Щоб повідомлення надходили:';

  @override
  String get batteryGuideXiaomiStep1 => 'Автозапуск: увімкни його для Kryfo.';

  @override
  String get batteryGuideXiaomiStep2 => 'Контроль активності: вибери для Kryfo «Без обмежень».';

  @override
  String get batteryGuideXiaomiStep3 => 'Нещодавні застосунки: утримуй Kryfo й натисни на замок, щоб «Очистити все» й очищення телефона його не закривали.';

  @override
  String get batteryGuideXiaomiAfter => 'Якщо телефон усе одно зупинить Kryfo, нічого не надійде, доки ти знову його не відкриєш.';

  @override
  String get notificationsNewEncryptedMessagesFrom => 'Нові зашифровані повідомлення від твоїх контактів';

  @override
  String get notificationsNewMessage => 'Нове повідомлення';

  @override
  String get notificationsNewEncryptedMessagesFromYourContacts => 'Нові зашифровані повідомлення від твоїх контактів';

  @override
  String get notificationsNewMessage2 => 'Нове повідомлення';

  @override
  String get notificationsSomeone => 'Хтось';

  @override
  String get notificationsEncrypted => 'Зашифровано';

  @override
  String get rooms24h => '24 год';

  @override
  String roomsD(Object inDays) {
    return '$inDays дн';
  }

  @override
  String roomsH(Object inHours) {
    return '$inHours год';
  }

  @override
  String get rooms24Hours => 'через 24 години';

  @override
  String roomsDays(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'через $countString дня',
      many: 'через $countString днів',
      few: 'через $countString дні',
      one: 'через $countString день',
    );
    return '$_temp0';
  }

  @override
  String get roomsAnHour => 'через годину';

  @override
  String get roomsAboutAnHour => 'десь через годину';

  @override
  String roomsHours(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'через $countString години',
      many: 'через $countString годин',
      few: 'через $countString години',
      one: 'через $countString годину',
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
      other: 'десь через $countString години',
      many: 'десь через $countString годин',
      few: 'десь через $countString години',
      one: 'десь через $countString годину',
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
      other: 'через $countString хвилини',
      many: 'через $countString хвилин',
      few: 'через $countString хвилини',
      one: 'через $countString хвилину',
    );
    return '$_temp0';
  }

  @override
  String get roomsAMinute => 'через хвилину';

  @override
  String get roomsExpired => 'Час вийшов';

  @override
  String roomsDH(Object inDays, Object h) {
    return '$inDays дн $h год';
  }

  @override
  String roomsHM(Object inHours, Object m) {
    return '$inHours год $m хв';
  }

  @override
  String roomsM(Object inMinutes) {
    return '$inMinutes хв';
  }

  @override
  String scamShieldGivesUsedName(Object shown) {
    return 'Представляється як $shown, але це ім’я тут уже зайняте';
  }

  @override
  String scamShieldWarning(Object noticed) {
    return '$noticed. Не надсилай гроші й коди тим, з ким не знайомий особисто.';
  }

  @override
  String get scamShieldAsksForSecret => 'Просить код, PIN-код або слова відновлення';

  @override
  String get scamShieldAsksForMoneyFast => 'Просить грошей і квапить';

  @override
  String get scamShieldPromisesProfit => 'Обіцяє легкий прибуток';

  @override
  String get scamShieldClaimsSupport => 'Видає себе за Kryfo чи службу підтримки';

  @override
  String get scamShieldDismiss => 'Сховати';

  @override
  String scamShieldNameMatchesYourContact(Object shown) {
    return 'Ім’я збігається з твоїм контактом $shown';
  }

  @override
  String get scamShieldLinksToALookalike => 'Веде на двійника відомого сайту';

  @override
  String get commonBack => 'Назад';

  @override
  String get archivedArchived => 'Архів';

  @override
  String get archivedCount0 => 'Жодного';

  @override
  String get archivedCount1 => 'Один';

  @override
  String get archivedCount2 => 'Два';

  @override
  String get archivedCount3 => 'Три';

  @override
  String get archivedCount4 => 'Чотири';

  @override
  String get archivedCount5 => 'П’ять';

  @override
  String get archivedCount6 => 'Шість';

  @override
  String get archivedCount7 => 'Сім';

  @override
  String get archivedCount8 => 'Вісім';

  @override
  String get archivedCount9 => 'Дев’ять';

  @override
  String get archivedCount10 => 'Десять';

  @override
  String get archivedChatRestingHereIt => 'Чат тут дрімає. Він мовчить, доки тобі не напишуть, а тоді знову спливає нагору.';

  @override
  String get archivedChatsRestingHere => 'Чати тут дрімають. Вони мовчать, доки хтось не напише, а тоді знову спливають нагору.';

  @override
  String get archivedNothingArchived => 'В архіві порожньо';

  @override
  String get archivedArchivedChatsAreStill => 'Чати в архіві й далі наскрізно зашифровані';

  @override
  String get archivedUnarchive => 'Розархівувати';

  @override
  String get avatarPickerThePeopleYouMessage => 'Люди, яким ти пишеш, теж це бачать';

  @override
  String get avatarPickerBackToYourInitial => 'Повернути ініціал';

  @override
  String get avatarPickerThatOneIsYours => 'Це твоє';

  @override
  String get avatarPickerPickAFace => 'Обери обличчя';

  @override
  String get commonSave => 'Зберегти';

  @override
  String get backupPassphraseMustBeAt => 'У парольній фразі має бути щонайменше 12 символів';

  @override
  String backupPassphraseAtLeast(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Мінімум символів: $countString';
  }

  @override
  String get backupPassphrasesDonTMatch => 'Парольні фрази не збігаються';

  @override
  String get backupBackupSavedKeepThe => 'Резервну копію збережено · бережи парольну фразу';

  @override
  String get backupKryfoBackup => 'Резервна копія Kryfo';

  @override
  String get backupYourEncryptedKryfoBackup => 'Твоя зашифрована резервна копія Kryfo. Бережи і цей файл, і парольну фразу. Для відновлення потрібне і те, і те.';

  @override
  String get backupBackUpKryfo => 'Резервна копія Kryfo';

  @override
  String get backupBackUp => 'Резервна копія';

  @override
  String get backupACopyToKeep => 'Копія про запас. Цей телефон працює далі, як і раніше.';

  @override
  String get backupACopyToKeepDesk => 'Копія про запас. Цей комп’ютер працює далі, як і раніше.';

  @override
  String get backupMoveToAnotherDevice => 'Перенести на інший пристрій';

  @override
  String get backupTheFileTakesThis => 'Файл забирає цю ідентичність із собою. Щойно його створено, цей телефон зупиняється: нічого нового сюди не надходить, і ніщо, надіслане звідси, ні до кого не доходить.';

  @override
  String get backupTheFileTakesThisDesk => 'Файл забирає цю ідентичність із собою. Щойно його створено, цей комп’ютер зупиняється: нічого нового сюди не надходить, і ніщо, надіслане звідси, ні до кого не доходить.';

  @override
  String get backupOneEncryptedFileYour => 'Один зашифрований файл: твоя ідентичність, твої контакти, кожне повідомлення і кожне фото, голосове та файл. Імпортуй його на іншому пристрої з парольною фразою. Доти ще можна передумати й лишитися на цьому телефоні.';

  @override
  String get backupOneEncryptedFileYourIdentityYour => 'Один зашифрований файл: твоя ідентичність, твої контакти, кожне повідомлення і кожне фото, голосове та файл, які є на цьому телефоні зараз. Усього, що буде сказано після сьогодні, у ньому немає, тож роби нову копію, коли це важливо. Для відновлення потрібні і файл, і парольна фраза.';

  @override
  String get backupOneEncryptedFileYourIdentityYourDesk => 'Один зашифрований файл: твоя ідентичність, твої контакти, кожне повідомлення і кожне фото, голосове та файл, які є на цьому комп’ютері зараз. Усього, що буде сказано після сьогодні, у ньому немає, тож роби нову копію, коли це важливо. Для відновлення потрібні і файл, і парольна фраза.';

  @override
  String get backupPassphrase => 'Парольна фраза';

  @override
  String get backupConfirmPassphrase => 'Повтори парольну фразу';

  @override
  String backupWriting(Object progress) {
    return 'Запис… $progress';
  }

  @override
  String get backupSaveComesAfter => 'Коли файл буде готовий, ти обереш, куди його зберегти.';

  @override
  String get backupSaving => 'Збереження…';

  @override
  String backupSavedIn(String place) {
    return 'Резервну копію збережено в $place · бережи парольну фразу';
  }

  @override
  String get backupNotSaved => 'Резервну копію не збережено. Файл усе ще тут.';

  @override
  String get backupNotSavedNoSpace => 'У вибраному місці забракло вільного місця. Файл усе ще тут: обери інше місце або звільни пам’ять.';

  @override
  String get backupShareInstead => 'Поділитися натомість';

  @override
  String get backupSavedUnchecked => 'Резервну копію збережено, але Kryfo не зміг її перевірити';

  @override
  String get backupHandedOver => 'Резервну копію передано вибраному застосунку · перевір, що вона дійшла';

  @override
  String get backupMoveReachedTitle => 'Файл дійшов до нового телефона?';

  @override
  String get backupMoveReachedTitleDesk => 'Файл дійшов до нового пристрою?';

  @override
  String get backupMoveReachedLine => 'Не розлучайся з цим телефоном, доки не відкриєш файл там.';

  @override
  String get backupMoveReachedLineDesk => 'Не розлучайся з цим комп’ютером, доки не відкриєш файл там.';

  @override
  String get backupFinishTheMove => 'Завершити переїзд';

  @override
  String get backupNotYet => 'Ще ні';

  @override
  String get backupCreating => 'Створення…';

  @override
  String get backupMakeTheFileAnd => 'Створити файл і переїхати';

  @override
  String get backupCreateBackup => 'Створити копію';

  @override
  String get backupNotMade => 'Не вдалося створити резервну копію. Спробуй ще раз.';

  @override
  String get backupNoSpace => 'На телефоні замало вільного місця для резервної копії. Звільни місце і спробуй ще раз.';

  @override
  String get backupNoSpaceDesk => 'На комп’ютері замало вільного місця для резервної копії. Звільни місце і спробуй ще раз.';

  @override
  String get commonPhoneFull => 'Пам’ять телефона заповнена. Звільни місце і спробуй ще раз.';

  @override
  String get commonPhoneFullDesk => 'На комп’ютері не залишилося місця. Звільни місце і спробуй ще раз.';

  @override
  String get backupHiddenNotIn => 'Прихованих чатів у ньому немає.';

  @override
  String get backupHiddenIncluded => 'Приховані чати в ньому теж є.';

  @override
  String get backupMoveHiddenStay => 'Приховані чати лишаються на цьому телефоні й стираються разом із ним.';

  @override
  String get backupMoveHiddenStayDesk => 'Приховані чати лишаються на цьому комп’ютері й стираються разом із ним.';

  @override
  String get backupHiddenGone => 'Приховані чати закрилися, коли Kryfo заблокувався. Відкрий їх PIN-кодом прихованих чатів і зроби копію звідти.';

  @override
  String get blockedBlocked => 'Заблоковані';

  @override
  String get blockedNoOneIsBlocked => 'Нікого не заблоковано';

  @override
  String get commonUnblock => 'Розблокувати';

  @override
  String get bridgesConnected => 'Підключено';

  @override
  String get bridgesFromTheTorProject => 'Від проєкту Tor';

  @override
  String get bridgesPasteFromClipboard => 'Вставити з буфера';

  @override
  String bridges1LineSaved(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString рядка збережено',
      many: '$countString рядків збережено',
      few: '$countString рядки збережено',
      one: '$countString рядок збережено',
    );
    return '$_temp0';
  }

  @override
  String get bridgesWhenYouAskFor => 'Коли ти запитуєш мости, проєкт Tor бачить твою IP-адресу. Це нормально: так мости отримують Tor Browser і кожен застосунок Tor, і все, що він із цього дізнається, — що хтось попросив мости. Нічого про твої чати.';

  @override
  String get cameraNoCameraOnThis => 'На цьому телефоні немає камери';

  @override
  String get cameraCameraNotAvailable => 'Камера недоступна';

  @override
  String get cameraCameraPermissionIsOff => 'Немає дозволу на камеру';

  @override
  String get cameraOpenSettings => 'Відкрити налаштування';

  @override
  String get cameraCouldNotStripThat => 'Не вдалося очистити це фото, його відкинуто';

  @override
  String get cameraNoPhotoCameOut => 'Фото не вийшло';

  @override
  String get cameraCouldNotStartRecording => 'Не вдалося почати запис';

  @override
  String get cameraTheRecordingWasLost => 'Запис втрачено';

  @override
  String get cameraACopyIsIn => 'Копія є у твоїх фото';

  @override
  String get cameraCouldNotSaveA => 'Не вдалося зберегти копію на цьому телефоні';

  @override
  String get cameraTooLongForA => 'Задовге для повідомлення · макс. 50 МБ';

  @override
  String get cameraNeverSavedToYour => 'Ніколи не зберігається у твоїх фото';

  @override
  String get cameraNoExifNeverSaved => 'Без EXIF, ніколи не зберігається у твоїх фото';

  @override
  String get cameraRec => 'Запис';

  @override
  String get cameraSwitchCamera => 'Змінити камеру';

  @override
  String get cameraStopRecording => 'Зупинити запис';

  @override
  String get cameraStartRecording => 'Почати запис';

  @override
  String get cameraTakeAPhoto => 'Зробити фото';

  @override
  String get cameraKeepACopy => 'Зберегти копію';

  @override
  String get cameraUseThis => 'Використати';

  @override
  String get chatYouAreOfflineThis => 'Ти офлайн · надішлеться само, щойно знову підключишся';

  @override
  String get chatStillConnectingToTor => 'Ще підключаємося до Tor · піде само';

  @override
  String chatS(Object seconds) {
    return '$seconds с';
  }

  @override
  String chatM(Object seconds) {
    return '$seconds хв';
  }

  @override
  String chatH(Object seconds) {
    return '$seconds год';
  }

  @override
  String chatD(Object seconds) {
    return '$seconds дн';
  }

  @override
  String get chat0s => '0 с';

  @override
  String chatHM(Object h, Object m) {
    return '$h год $m хв';
  }

  @override
  String chatMS(Object m, Object s) {
    return '$m хв $s с';
  }

  @override
  String chatS2(Object s) {
    return '$s с';
  }

  @override
  String get chatNewMessages => 'Нові повідомлення';

  @override
  String chatEarlierMessagesArrived(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Надійшло $countString попереднього повідомлення',
      many: 'Надійшло $countString попередніх повідомлень',
      few: 'Надійшли $countString попередні повідомлення',
      one: 'Надійшло $countString попереднє повідомлення',
    );
    return '$_temp0';
  }

  @override
  String get chatUnsave => 'Не зберігати';

  @override
  String get chatForward => 'Переслати';

  @override
  String get commonShare => 'Поділитися';

  @override
  String get commonCopied => 'Скопійовано';

  @override
  String get commonCopy => 'Копіювати';

  @override
  String get chatUnpin => 'Відкріпити';

  @override
  String get chatPin => 'Закріпити';

  @override
  String get chatStopSending => 'Зупинити надсилання';

  @override
  String get chatUnsend => 'Відкликати';

  @override
  String get commonEdit => 'Редагувати';

  @override
  String get chatYou => 'Ти';

  @override
  String get chatUnsendMessage => 'Відкликати повідомлення';

  @override
  String get chatItDisappearsWithNo => 'Буде видалено для всіх.';

  @override
  String chatThisChatHasPins(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'У цьому чаті вже $countString закріпленого повідомлення',
      many: 'У цьому чаті вже $countString закріплених повідомлень',
      few: 'У цьому чаті вже $countString закріплені повідомлення',
      one: 'У цьому чаті вже $countString закріплене повідомлення',
    );
    return '$_temp0';
  }

  @override
  String get chatUnpinThisMessage => 'Відкріпити повідомлення?';

  @override
  String get chatPinThisMessage => 'Закріпити повідомлення?';

  @override
  String get chatItLeavesThePinned => 'Воно зникне зі списку закріплених для вас обох.';

  @override
  String get chatItGoesUnderThe => 'Воно з’явиться серед закріплених угорі чату, для вас обох.';

  @override
  String get chatPinIt => 'Закріпити';

  @override
  String get chatNotNow => 'Не зараз';

  @override
  String get chatEditMessage => 'Редагування';

  @override
  String get chat30Seconds => '30 секунд';

  @override
  String get chat1Minute => '1 хвилина';

  @override
  String get chat5Minutes => '5 хвилин';

  @override
  String get chat1Hour => '1 година';

  @override
  String get chat24Hours => '24 години';

  @override
  String get chatGhostTimer => 'Зникаючі повідомлення';

  @override
  String get chatHowLongAfterReading => 'Через скільки після прочитання повідомлення зникатимуть? Твої рахуються з моменту надсилання.';

  @override
  String get chatCamera => 'Камера';

  @override
  String get chatNoExifNeverSaved => 'Без exif, ніколи не зберігається у твоїх фото';

  @override
  String get chatGallery => 'Галерея';

  @override
  String get chatVideo => 'Відео';

  @override
  String get chatGifFromPhone => 'GIF з телефону';

  @override
  String get chatGifFromPhoneDesk => 'GIF з комп’ютера';

  @override
  String get chatFile2 => 'Файл';

  @override
  String chatSendThis(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Надіслати ці файли?',
      one: 'Надіслати файл?',
    );
    return '$_temp0';
  }

  @override
  String get chatSendIt => 'Надіслати';

  @override
  String get chatCouldNotReadThat => 'Не вдалося прочитати файл';

  @override
  String get chatFileEmpty => 'Файл порожній';

  @override
  String get chatCouldNotCleanThat => 'Не вдалося очистити це відео';

  @override
  String get chatGifTooBig8 => 'GIF завеликий · макс. 8 МБ';

  @override
  String get chatCouldNotCleanThatGif => 'Не вдалося очистити цей GIF';

  @override
  String get chatTorIsNotUp => 'Tor ще не під’єднано · без прев’ю посилання';

  @override
  String get chatCouldnTReachIt => 'Не вдалося відкрити сторінку · без прев’ю посилання';

  @override
  String get chatNoTitleCameBack => 'Сторінка не має заголовка · без прев’ю посилання';

  @override
  String get chatCouldnTFetchIt => 'Не вдалося завантажити прев’ю';

  @override
  String get chatNoSignalSessionRe => 'Немає сесії Signal. З’єднайся заново';

  @override
  String get chatMessageUnavailable => 'Повідомлення недоступне';

  @override
  String get chatYou2 => 'Ти';

  @override
  String get chatThem => 'Співрозмовник';

  @override
  String get chatVoiceMessage => 'Голосове повідомлення';

  @override
  String get chatQuotedPhoto => 'Фото';

  @override
  String get chatViewContact => 'Переглянути контакт';

  @override
  String get chatUnmuteNotifications => 'Увімкнути сповіщення';

  @override
  String get chatMuteNotifications => 'Вимкнути сповіщення';

  @override
  String get chatArchiveChat => 'Архівувати чат';

  @override
  String get chatWallpaper => 'Фон';

  @override
  String get chatNoteOnThisContact => 'Нотатка про контакт';

  @override
  String get chatPinToTop => 'Закріпити вгорі';

  @override
  String get chatBlockContact => 'Заблокувати контакт';

  @override
  String get chatUnpinned => 'Відкріплено';

  @override
  String get chatPinnedToTop => 'Закріплено вгорі';

  @override
  String get chatJustForYouNever => 'Лише для тебе. Ніколи не надсилається і ніколи не залишає цей телефон.';

  @override
  String get chatJustForYouNeverDesk => 'Лише для тебе. Ніколи не надсилається і ніколи не залишає цей комп’ютер.';

  @override
  String get chatAQuietReminder => 'Тихе нагадування…';

  @override
  String get chatNoteSaved => 'Нотатку збережено';

  @override
  String get chatEveryMessageHereIs => 'Кожне повідомлення тут буде стерто з цього телефону. Це очищає лише твою копію. Пристрою співрозмовника це не торкається.';

  @override
  String get chatEveryMessageHereIsDesk => 'Кожне повідомлення тут буде стерто з цього комп’ютера. Це очищає лише твою копію. Пристрою співрозмовника це не торкається.';

  @override
  String get chatClear => 'Очистити';

  @override
  String get chatClearChatTitle => 'Очистити чат';

  @override
  String chatClearAlsoFor(String name) {
    return 'Очистити й у $name';
  }

  @override
  String get chatClearOnlyYou => 'Очистити лише в тебе?';

  @override
  String get chatClearForBoth => 'Очистити в обох?';

  @override
  String get chatClearNeedsLatest => 'Потрібна остання версія Kryfo у співрозмовника';

  @override
  String get chatBlockThisContact => 'Заблокувати цей контакт?';

  @override
  String get chatTheirMessagesStopArriving => 'Повідомлення від цього контакту перестануть надходити, а сам він зникне з твоїх чатів. Йому про це ніколи не скажуть. Розблокувати можна будь-коли в налаштуваннях.';

  @override
  String get commonBlock => 'Заблокувати';

  @override
  String get chatSaved => 'Збережено';

  @override
  String get chatRemovedFromSaved => 'Прибрано зі збережених';

  @override
  String get chatForwardTo => 'Кому переслати';

  @override
  String get chatNoContactsToForward => 'Немає контактів, кому переслати';

  @override
  String get chatToday => 'Сьогодні';

  @override
  String get chatYesterday => 'Учора';

  @override
  String get chatThisMessageCanT => 'Це повідомлення неможливо показати';

  @override
  String get chatJumpToTheNewest => 'До найновіших';

  @override
  String get chatBuildingAPrivateRoute => 'Будуємо приватний маршрут · перше підключення найдовше, наступні швидкі. Усе, що надішлеш зараз, стане в чергу й доставиться само.';

  @override
  String get chatTheNextPhotoYou => 'Наступне фото, яке ти надішлеш, відкриється захищеним · Kryfo блокує його знімки екрана';

  @override
  String get chatPhotoProtectionOff => 'Захист фото вимкнено';

  @override
  String get chatAcceptToReplyThey => 'Прийми, щоб відповісти. Доти співрозмовник може надіслати ще одне повідомлення.';

  @override
  String chatIntroducedYouAcceptTo(Object introducer) {
    return 'Вас познайомили через $introducer. Прийми, щоб відповісти.';
  }

  @override
  String chatIntroducedYouSayHello(Object vouchNames) {
    return 'Вас познайомили через $vouchNames. Привітайся. Співрозмовник теж отримав твою картку.';
  }

  @override
  String get chatIntroduceTo => 'Познайомити з...';

  @override
  String get chatAcceptThemFirst => 'Спершу прийми запит';

  @override
  String get chatMessageRequest => 'Запит на листування';

  @override
  String get chatSeesInRequests => 'Співрозмовник побачить його в запитах і зможе прийняти.';

  @override
  String get chatWaitingForThemTo => 'Чекаємо, поки співрозмовник прийме твій запит';

  @override
  String get chatWaitsToSend => 'Чекає на надсилання';

  @override
  String get chatSendsWhenAccepted => 'Надішлеться, коли тебе приймуть';

  @override
  String get chatTheyMayNotKnow => 'Співрозмовник може не знати, що запит прийнято';

  @override
  String get chatYouBlockedThisContact => 'Цей контакт заблоковано';

  @override
  String get chatSupporter => 'Прихильник';

  @override
  String get chatEncryptedDirect => 'Зашифровано · напряму';

  @override
  String get chatEncryptedOverTor => 'Зашифровано · через Tor';

  @override
  String get chatSearchThisChat => 'Пошук у цьому чаті';

  @override
  String get chatContactOptions => 'Параметри контакту';

  @override
  String get commonClose => 'Закрити';

  @override
  String get chatFindInConversation => 'Пошук у розмові';

  @override
  String get chatNoMatches => 'Нічого не знайдено';

  @override
  String chatOf(int count, int pos) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);
    final intl.NumberFormat posNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String posString = posNumberFormat.format(pos);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '*$posString* з $countString збігу',
      many: '*$posString* з $countString збігів',
      few: '*$posString* з $countString збігів',
      one: '*$posString* з $countString збігу',
    );
    return '$_temp0';
  }

  @override
  String get chatPreviousMatch => 'Попередній збіг';

  @override
  String get chatNextMatch => 'Наступний збіг';

  @override
  String get chatPhotoUnavailable => 'Фото недоступне';

  @override
  String get chatDelivered => 'Доставлено';

  @override
  String get chatEdited => 'Змінено';

  @override
  String get chatFailedTapToRetry => 'Помилка · натисни ще раз';

  @override
  String get chatReplyingTo => 'Відповідь співрозмовнику';

  @override
  String get chatReplyingToYourself => 'Відповідь собі';

  @override
  String get chatReply => 'Відповісти';

  @override
  String get chatSayHi => 'Привітайся.';

  @override
  String get chatTheirWordsComing => 'Повідомлення вже в дорозі…';

  @override
  String get chatJustTheTwoOf => 'Лише ви двоє, з наскрізним шифруванням.';

  @override
  String get chatSealLine => 'Наскрізне шифрування';

  @override
  String get chatSayHiSoThey => 'Привітайся, щоб тебе помітили';

  @override
  String get chatTheyWonTKnow => 'Людина не дізнається про тебе, доки не дійде твоє перше повідомлення.';

  @override
  String get chatWave => 'Помахати';

  @override
  String get chatMicPermissionNeeded => 'Потрібен дозвіл на мікрофон';

  @override
  String get chatTheMicWouldNot => 'Мікрофон не запустився. Спробуй ще раз';

  @override
  String get chatReleaseToCancel => 'Відпусти, щоб скасувати';

  @override
  String get chatVoiceHiddenSlideTo => 'Голос приховано · проведи, щоб скасувати';

  @override
  String get chatSlideToCancel => 'Проведи, щоб скасувати';

  @override
  String get chatGhostMode => 'Зникаючі повідомлення';

  @override
  String chatMessagesBurnAfter(Object humanBurn) {
    return 'зникають через $humanBurn';
  }

  @override
  String get chatTimedMessages => 'Зникаючі повідомлення';

  @override
  String get chatOpenTheCamera => 'Відкрити камеру';

  @override
  String get chatMessage => 'Повідомлення';

  @override
  String get commonSend => 'Надіслати';

  @override
  String get chatHoldToRecord => 'Утримуй, щоб записати голосове повідомлення';

  @override
  String get chatSecurityCodeChanged => 'Код безпеки змінився';

  @override
  String get chatCompareTitle => 'Звір номер безпеки';

  @override
  String chatCompareLine(Object peerName) {
    return 'Три слова можна скопіювати. Щоб знати, що цей чат справді з $peerName, звір із ним номер безпеки особисто або під час дзвінка.';
  }

  @override
  String get chatCompareLater => 'Пізніше';

  @override
  String get chatCompareNow => 'Звірити';

  @override
  String chatKeyHeldLine(Object peerName) {
    return 'Ти вже перевіряв(-ла) $peerName. Нічого не надсилається, доки ти не звіриш новий номер або не приймеш новий ключ. Повідомлення від $peerName і далі надходять.';
  }

  @override
  String get chatCheckTheNumber => 'Звірити номер';

  @override
  String get chatAcceptNewKey => 'Прийняти новий ключ';

  @override
  String get chatAcceptNewKeyTitle => 'Прийняти новий ключ?';

  @override
  String chatAcceptNewKeyLine(Object peerName) {
    return 'Тоді Kryfo надсилатиме на новий ключ без перевірки, а $peerName більше не буде позначено як перевірений контакт. Перевірити знову можна будь-коли.';
  }

  @override
  String chatMayHaveReinstalledOr(Object peerName) {
    return '$peerName: можливо, застосунок перевстановили, а можливо, хтось видає себе за цю людину. Щоб переконатися, звір номери безпеки.';
  }

  @override
  String get chatOk => 'Гаразд';

  @override
  String get chatVerify => 'Звірити';

  @override
  String get cleanKryfoCanTClean => 'Kryfo поки не вміє очищати такі файли.';

  @override
  String get cleanThisIsAMotion => 'Це рухоме фото.';

  @override
  String get cleanThisPictureIsToo => 'Це зображення завелике, щоб очистити його тут.';

  @override
  String get cleanThisFileIsDamaged => 'Цей файл пошкоджений або обрізаний.';

  @override
  String get cleanKryfoCouldNotMake => 'Kryfo не вдалося очистити цей файл.';

  @override
  String get cleanNotEnoughRoomOn => 'На телефоні замало місця.';

  @override
  String get cleanNotEnoughRoomOnDesk => 'На комп’ютері замало місця.';

  @override
  String get cleanKryfoCouldNotOpen => 'Kryfo не вдалося відкрити цей файл.';

  @override
  String get cleanItCleansJpegPng => 'Kryfo очищає JPEG, PNG, WebP, HEIC, AVIF, GIF, MP4 і MOV. Нічого не змінено.';

  @override
  String get cleanItHoldsAShort => 'Поруч із зображенням у ньому є коротке відео, а цю частину Kryfo поки не вміє очищати. Вимкни рухомі фото в камері або надішли знімок екрана.';

  @override
  String get cleanPicturesOver64Mb => 'Зображення понад 64 МБ на телефоні не очищаються. Нічого не змінено.';

  @override
  String get cleanPicturesOver64MbDesk => 'Зображення понад 64 МБ на комп’ютері не очищаються. Нічого не змінено.';

  @override
  String get cleanKryfoCouldNotRead => 'Kryfo не зміг дочитати файл до кінця, тож не називатиме його чистим. Копію не створено.';

  @override
  String get cleanSomethingInsideIsOf => 'Усередині є щось такого типу, що Kryfo не вміє прибирати, тож копію не створено.';

  @override
  String get cleanFreeSomeSpaceAnd => 'Звільни місце і спробуй ще раз. Нічого не змінено.';

  @override
  String get cleanTheAppThatShared => 'Можливо, застосунок, з якого ним поділилися, забрав його назад. Спробуй поділитися ще раз.';

  @override
  String get cleanTheAppThatSharedDesk => 'Можливо, файл перемістили або його тримає відкритим інший застосунок. Спробуй вибрати його ще раз.';

  @override
  String get cleanNoAppOnThis => 'Жоден застосунок на цьому телефоні не прийняв файл.';

  @override
  String get cleanCouldNotSaveIt => 'Не вдалося зберегти. Перевір, чи є місце на телефоні.';

  @override
  String get cleanCouldNotSaveItDesk => 'Не вдалося зберегти. Перевір, чи є місце на комп’ютері.';

  @override
  String get cleanTheOriginalIsGone => 'Оригіналу більше немає. Чиста копія залишається.';

  @override
  String get cleanAndroidWouldNotDelete => 'Android не дав його видалити. Прибери його з галереї вручну.';

  @override
  String get cleanCleanCopy => 'Чиста копія';

  @override
  String get cleanShareCleanCopy => 'Поділитися чистою копією';

  @override
  String get cleanSaveToGallery => 'Зберегти в галерею';

  @override
  String get cleanSaveToGalleryDesk => 'Зберегти чисту копію';

  @override
  String get commonStop => 'Зупинити';

  @override
  String get cleanReadingTheFile => 'Читаємо файл';

  @override
  String get cleanCleaning => 'Очищаємо';

  @override
  String cleanOf(Object prettySize, Object prettySize2) {
    return '$prettySize з $prettySize2';
  }

  @override
  String get cleanEverythingStaysOnThis => 'Усе залишається на цьому телефоні.';

  @override
  String get cleanEverythingStaysOnThisDesk => 'Усе залишається на цьому комп’ютері.';

  @override
  String get cleanAlreadyClean => 'Уже чисто.';

  @override
  String get cleanClean => 'Чисто.';

  @override
  String get cleanThereWasNothingTo => 'Нічого не знайшлося.';

  @override
  String get cleanNothingLeftToFind => 'Більше нічого не знайти.';

  @override
  String get cleanSameVideoSameQuality => 'Те саме відео, та сама якість';

  @override
  String get cleanSamePictureSameQuality => 'Те саме зображення, та сама якість';

  @override
  String get cleanSamePicture => 'Те саме зображення';

  @override
  String cleanRemoved(Object label) {
    return '$label, видалено';
  }

  @override
  String get cleanRemoved2 => 'ВИДАЛЕНО';

  @override
  String get cleanWithTheLocationInside => 'з місцезнаходженням усередині. Будь-хто, хто його отримає, дізнається твою вулицю.';

  @override
  String get cleanWithEverythingItKnew => 'з усім, що він знав, усередині.';

  @override
  String get cleanOriginal => 'ОРИГІНАЛ';

  @override
  String get cleanClean2 => 'ЧИСТИЙ';

  @override
  String get cleanSavedToYourGallery => 'Збережено в галерею.';

  @override
  String get cleanSavedToYourGalleryDesk => 'Збережено туди, куди ти обрав.';

  @override
  String cleanTheOriginalIsStill(Object what) {
    return 'Оригінал теж досі там, $what';
  }

  @override
  String cleanTheOriginalIsStillWhereIt(Object what) {
    return 'Оригінал досі там, де був, $what Kryfo не може прибрати його звідси, тож видали його в застосунку, з якого він прийшов.';
  }

  @override
  String get cleanDeleteTheOriginal => 'Видалити оригінал';

  @override
  String get cleanKeepBoth => 'Залишити обидва';

  @override
  String get commonDone => 'Готово';

  @override
  String get cleanAndroidWillAskYou => 'ANDROID ПОПРОСИТЬ ПІДТВЕРДИТИ';

  @override
  String get contactYourNameForThem => 'Ім’я контакту';

  @override
  String get contactStaysOnThisPhone => 'Залишається на цьому телефоні. Контакт його ніколи не бачить.';

  @override
  String get contactStaysOnThisPhoneDesk => 'Залишається на цьому комп’ютері. Контакт його ніколи не бачить.';

  @override
  String get contactClear => 'Очистити';

  @override
  String get contactMessage => 'Написати';

  @override
  String get contactKeysVerified => 'Ключі звірено';

  @override
  String get contactVerifyKeys => 'Звірити ключі';

  @override
  String get contactVouches => 'Рекомендації';

  @override
  String get contactUnmute => 'Увімкнути звук';

  @override
  String get contactMute => 'Без звуку';

  @override
  String get contactUnpin => 'Відкріпити';

  @override
  String get contactPinToTop => 'Закріпити вгорі';

  @override
  String get contactArchive => 'Архівувати';

  @override
  String get contactOutOfTheList => 'Зникне зі списку, доки контакт не напише знову';

  @override
  String contactBlock(Object name) {
    return 'Заблокувати $name?';
  }

  @override
  String get contactTheirMessagesStopArriving => 'Повідомлення від контакту перестануть надходити. Йому про це не скажуть.';

  @override
  String get contactDeleteChat => 'Видалити чат';

  @override
  String get contactMessagesAndContactGone => 'Повідомлення й контакт зникнуть із цього телефону';

  @override
  String get contactMessagesAndContactGoneDesk => 'Повідомлення й контакт зникнуть із цього комп’ютера';

  @override
  String get contactDeleteThisChat => 'Видалити цей чат?';

  @override
  String get contactEveryMessageAndThe => 'Усі повідомлення й сам контакт зникнуть із цього телефону. Контакту нічого не надсилається.';

  @override
  String get contactEveryMessageAndTheDesk => 'Усі повідомлення й сам контакт зникнуть із цього комп’ютера. Контакту нічого не надсилається.';

  @override
  String get commonDelete => 'Видалити';

  @override
  String get contactDeleted => 'Видалено';

  @override
  String get contactToday => 'Сьогодні';

  @override
  String contactD(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дня',
      many: '$count днів',
      few: '$count дні',
      one: '$count день',
    );
    return '$_temp0';
  }

  @override
  String contactMo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count міс',
      many: '$count міс',
      few: '$count міс',
      one: '$count міс',
    );
    return '$_temp0';
  }

  @override
  String contactY(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count року',
      many: '$count років',
      few: '$count роки',
      one: '$count рік',
    );
    return '$_temp0';
  }

  @override
  String get contactVerified => 'Звірено';

  @override
  String get contactChatting => 'Спілкуєтеся';

  @override
  String get contactNothingSharedYet => 'Спільних медіа ще немає';

  @override
  String contactSharedMedia(Object count) {
    return 'Спільні медіа · $count';
  }

  @override
  String get donateBitcoin => 'Bitcoin';

  @override
  String get donateText => '₿';

  @override
  String get donateBadgeUnlocks => 'Відкриває значок';

  @override
  String get donateMonero => 'Monero';

  @override
  String get donateManualNoBadge => 'Вручну · без значка';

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
        'supporter': 'Твій попередній платіж у bitcoin помічено · значок прихильника відкрито',
        'patron': 'Твій попередній платіж у bitcoin помічено · значок мецената відкрито',
        'guardian': 'Твій попередній платіж у bitcoin помічено · значок хранителя відкрито',
        'other': 'Твій попередній платіж у bitcoin помічено · значок прихильника відкрито',
      },
    );
    return '$_temp0';
  }

  @override
  String get donateSupport => 'Підтримати';

  @override
  String get donateKeepKryfo => 'Збережи Kryfo *незалежним*';

  @override
  String get donateNoAdsNoInvestors => 'Без реклами, без інвесторів, нічого на продаж. Kryfo живе на внески тих, хто його підтримує.';

  @override
  String get donateBackItAnonymouslyBadge => 'Підтримай анонімно. Значок за бажанням.\n*Усі функції приватності безкоштовні.*';

  @override
  String get donateAuditTitle => 'Допоможи оплатити аудит безпеки';

  @override
  String get donateAuditLine => 'Внески тут ідуть на незалежний аудит. Повний звіт буде опубліковано.';

  @override
  String get donateCard => 'Картка';

  @override
  String get donateCardOneTime => 'Разова пожертва через браузер. Сума на твій вибір.';

  @override
  String get donateCardMarios => 'Поки в нас немає фіскального спонсора, платежі карткою йдуть напряму на рахунок Marios.';

  @override
  String get donateCardSeesName => 'Платіжна компанія бачить твоє ім’я. Якщо потрібна приватність, обирай криптовалюту.';

  @override
  String get donateCardPay => 'Оплатити карткою';

  @override
  String get donateNoBitcoinCard => 'Немає Bitcoin? Оплати карткою';

  @override
  String get donateCardNoBadge => 'Пожертви карткою не відкривають значок.';

  @override
  String donateAddressCheckItAgainst(Object coinName) {
    return 'Адреса $coinName · звір її з гаманцем';
  }

  @override
  String get donateAddressCopiedClearsIn => 'Адресу скопійовано · зникне з буфера через 60 с';

  @override
  String get donateCopyAddress => 'Копіювати адресу';

  @override
  String get donateBitcoinIsVerifiedBy => 'Bitcoin перевіряє наш власний вузол, тож значок відкриється сам, щойно надійде платіж.';

  @override
  String get donateWeCanTVerify => 'Ми не можемо перевірити цей блокчейн, не розпитуючи про тебе сторонній сервіс, тож і не перевіряємо. Надсилай, якщо хочеш. Значка це не відкриє.';

  @override
  String get donateBitcoinBadgesNeedOnion => 'Для значків за bitcoin потрібен «Приватний»';

  @override
  String get donateSwitchToOnion => 'Перейти на «Приватний»';

  @override
  String get donatePayWithBitcoin => 'Оплатити в bitcoin  →';

  @override
  String get donateBadgesStartAt20 => 'Значки від \$20';

  @override
  String get donateShowTheAddress => 'Показати адресу';

  @override
  String donateReviewAmount(String amount) {
    return '$amount у bitcoin';
  }

  @override
  String get donateWhatTheBadgeGives => 'Що дає значок';

  @override
  String get donateGivesMark => 'Знак біля твого імені. Ти вирішуєш, хто його бачить, якщо взагалі хтось.';

  @override
  String get donateGivesReceipt => 'Підписана квитанція на цьому телефоні. Вона підтверджує значок без жодного акаунта.';

  @override
  String get donateGivesReceiptDesk => 'Підписана квитанція на цьому комп’ютері. Вона підтверджує значок без жодного акаунта.';

  @override
  String get donateGivesFree => 'Усі функції приватності лишаються безкоштовними, зі значком чи без.';

  @override
  String get donateAddressOnTap => 'Адреса з\'являється, лише коли ти натиснеш нижче. Вона лишається твоєю цілу годину, тож якщо повернешся, отримаєш ту саму.';

  @override
  String get donateBitcoinBusy => 'Bitcoin зараз перевантажений. Спробуй пізніше або оплати карткою.';

  @override
  String get donateBusyPlainAddress => 'Bitcoin усе одно можна надіслати на адресу нижче. Значка вона не дає.';

  @override
  String get donateSameAddressAgain => 'Це адреса, яку ти відкривав раніше. Якщо вже надіслав, чекай тут.';

  @override
  String get donateReachingThePaymentService => 'Звертаємося до платіжного сервісу через Tor…';

  @override
  String get donateThisCanTakeUp => 'Це може тривати хвилину-дві';

  @override
  String donateSThisCanTake(Object waited) {
    return '$waited с · це може тривати хвилину-дві';
  }

  @override
  String get donateUseTheAddressInstead => 'Використати адресу';

  @override
  String get donateThePaymentServiceIs => 'Платіжний сервіс - це onion-адреса, і дістатися до нього можна лише в режимі «Приватний». Нічого не надіслано.';

  @override
  String get donateTorWasSlowTo => 'Tor надто довго добирався до платіжного сервісу. Можна зробити внесок на адресу нижче, просто значок не відкриється автоматично. Щоб отримати значок, спробуй пізніше.';

  @override
  String get donateThePaymentServiceIsHavingTrouble => 'У платіжного сервісу зараз проблеми. Ти все одно можеш зробити внесок на адресу нижче, просто значок не відкриється автоматично. Щоб отримати значок, спробуй пізніше.';

  @override
  String get commonTryAgain => 'Спробувати ще раз';

  @override
  String donateBtc(Object btc) {
    return '$btc BTC';
  }

  @override
  String donateSendExactlyThisAmount(Object fmtLeft) {
    return 'Надішли рівно цю суму · діє ще $fmtLeft';
  }

  @override
  String get donateOpenWallet => 'Відкрити гаманець';

  @override
  String get donateThisScreenUpdatesItself => 'Цей екран оновиться сам, щойно платіж буде помічено.\nНе закривай його. Нічого не зберігається, ніщо тебе не ідентифікує.';

  @override
  String get donateWatchingTheChainFor => 'Стежимо за блокчейном, чекаємо на твій платіж';

  @override
  String get donateThisInvoiceExpired => 'Термін рахунку минув';

  @override
  String get donateInvoicesTimeOutIf => 'Рахунки діють обмежений час. Якщо платіж уже надіслано, не закривай екран: ми ще якийсь час щохвилини перепитуємо сервіс, а також наступного разу, коли ти відкриєш «Підтримати». Новий рахунок можна створити будь-коли.';

  @override
  String get donateNewInvoice => 'Новий рахунок';

  @override
  String get donateIPaidCheckAgain => 'Оплачено, перевір ще раз';

  @override
  String get donateNoWallet => 'На цьому телефоні немає застосунку, що відкриває посилання bitcoin. Скопіюй адресу.';

  @override
  String get donateChecking => 'Перевіряємо…';

  @override
  String get donateNotSeenYet => 'Поки не видно. Платіж може з’явитися за кілька хвилин.';

  @override
  String get donatePaymentConfirmed => 'Платіж підтверджено';

  @override
  String get donateThankYouForKeeping => 'Дякуємо, що допомагаєш Kryfo лишатися незалежним.';

  @override
  String donateVerifiedOnChainYou(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'Перевірено в блокчейні. Тепер у тебе статус прихильника. Ніхто не може цього в тебе забрати.',
        'patron': 'Перевірено в блокчейні. Тепер у тебе статус мецената. Ніхто не може цього в тебе забрати.',
        'guardian': 'Перевірено в блокчейні. Тепер у тебе статус хранителя. Ніхто не може цього в тебе забрати.',
        'other': 'Перевірено в блокчейні. Тепер у тебе статус прихильника. Ніхто не може цього в тебе забрати.',
      },
    );
    return '$_temp0';
  }

  @override
  String donateVerifiedBadgeStays(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'Перевірено в блокчейні. Дякуємо, що підтримав ще раз. Твій значок «прихильник» лишається з тобою.',
        'patron': 'Перевірено в блокчейні. Дякуємо, що підтримав ще раз. Твій значок «меценат» лишається з тобою.',
        'guardian': 'Перевірено в блокчейні. Дякуємо, що підтримав ще раз. Твій значок «хранитель» лишається з тобою.',
        'other': 'Перевірено в блокчейні. Дякуємо, що підтримав ще раз. Твій значок «прихильник» лишається з тобою.',
      },
    );
    return '$_temp0';
  }

  @override
  String get donateWearMyBadge => 'Носити значок';

  @override
  String get donateJustGladToHelp => 'Просто хочу допомогти';

  @override
  String get gettingMessagesAlwaysOn => 'Завжди на зв’язку';

  @override
  String get gettingMessagesMostPrivate => 'Найприватніше';

  @override
  String get gettingMessagesMessagesArriveInstantlyNothing => 'Витрачає найбільше заряду.\nОдразу, і ніщо не виходить за межі Tor.';

  @override
  String get gettingMessagesArriveInstantlyFast => 'Витрачає найбільше заряду.\nОдразу на режимі «Швидкий».';

  @override
  String get gettingMessagesCheckIns => 'Перевірки';

  @override
  String get gettingMessagesLightest => 'Найощадливіше';

  @override
  String get gettingMessagesKryfoLooksForMessages => 'Kryfo перевіряє кожні 15 хвилин, тож повідомлення можуть запізнюватися.\nОщадно для батареї.';

  @override
  String get gettingMessagesAGenericAlertWith => 'Загальне сповіщення, без відправника й тексту повідомлення';

  @override
  String get gettingMessagesShowsMessageTextIn => 'Показує текст повідомлень у сповіщеннях, навіть коли Kryfo заблоковано.';

  @override
  String get gettingMessagesWhenThePhoneSits => 'Коли телефон лежить нерухомо, Android робить перевірки рідше. Рядок вище показує, коли насправді була остання. Поки Kryfo відкритий, він лишається на зв’язку.';

  @override
  String get groupChatJumpToTheNewest => 'До найновіших';

  @override
  String get groupChatYou => 'Ти';

  @override
  String get groupChatVoiceMessage => 'Голосове повідомлення';

  @override
  String get groupChatQuotedPhoto => 'Фото';

  @override
  String get groupChatMessageUnavailable => 'Повідомлення недоступне';

  @override
  String get groupChatTorIsNotUp => 'Tor ще не під’єднано · без прев’ю посилання';

  @override
  String get groupChatCouldnTReachIt => 'Не вдалося відкрити сторінку · без прев’ю посилання';

  @override
  String get groupChatNoTitleCameBack => 'Сторінка не має заголовка · без прев’ю посилання';

  @override
  String get groupChatCouldnTFetchIt => 'Не вдалося завантажити прев’ю';

  @override
  String get groupChatCamera => 'Камера';

  @override
  String get groupChatGallery => 'Галерея';

  @override
  String get groupChatVideo => 'Відео';

  @override
  String get groupChatGifFromPhone => 'GIF з телефону';

  @override
  String get groupChatGifFromPhoneDesk => 'GIF з комп’ютера';

  @override
  String get groupChatCouldNotReadThat => 'Не вдалося прочитати файл';

  @override
  String get groupChatGifTooBig8 => 'GIF завеликий · макс. 8 МБ';

  @override
  String get groupChatCouldNotCleanThat => 'Не вдалося очистити цей GIF';

  @override
  String get groupChatCouldNotCleanThatVideo => 'Не вдалося очистити це відео';

  @override
  String get groupChatToday => 'Сьогодні';

  @override
  String get groupChatYesterday => 'Учора';

  @override
  String get groupChatYou2 => 'Ти';

  @override
  String groupChatThisChatHasPins(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'У цьому чаті вже $countString закріпленого повідомлення',
      many: 'У цьому чаті вже $countString закріплених повідомлень',
      few: 'У цьому чаті вже $countString закріплені повідомлення',
      one: 'У цьому чаті вже $countString закріплене повідомлення',
    );
    return '$_temp0';
  }

  @override
  String get groupChatUnpinThisMessage => 'Відкріпити повідомлення?';

  @override
  String get groupChatPinThisMessage => 'Закріпити повідомлення?';

  @override
  String get groupChatItLeavesThePinned => 'Воно зникне зі списку закріплених для всіх тут.';

  @override
  String get groupChatItGoesUnderThe => 'Воно з’явиться серед закріплених угорі чату, для всіх тут.';

  @override
  String get groupChatUnpin => 'Відкріпити';

  @override
  String get groupChatPinIt => 'Закріпити';

  @override
  String get groupChatNotNow => 'Не зараз';

  @override
  String get groupChatSaved => 'Збережено';

  @override
  String get groupChatRemovedFromSaved => 'Прибрано зі збережених';

  @override
  String get groupChatForwardTo => 'Кому переслати';

  @override
  String get groupChatNoContactsToForward => 'Немає контактів, кому переслати';

  @override
  String get groupChatEditMessage => 'Редагування';

  @override
  String get groupChatUnsendMessage => 'Відкликати повідомлення';

  @override
  String get groupChatItDisappearsWithNo => 'Буде видалено для всіх.';

  @override
  String get groupChatUnsend => 'Відкликати';

  @override
  String groupChatThisRoomAndEverything(Object expiryWords) {
    return 'Ця кімната і все, що в ній, зникне $expiryWords';
  }

  @override
  String groupChatGhostModeOnBurns(Object fmtBurn) {
    return 'Зникаючі повідомлення · зникають через $fmtBurn';
  }

  @override
  String get groupChatGroupCreatedSayHi => 'Групу створено. Привітайся.';

  @override
  String get groupChatNoMessagesYet => 'Ще немає повідомлень.';

  @override
  String get groupChatEveryoneHereReads => 'Усі тут читають те, що ти пишеш.';

  @override
  String get groupChatNobodyHereYet => 'Тут поки нікого немає.';

  @override
  String get groupChatShareTheRoomLink => 'Поділися посиланням на кімнату. Хто приєднається, читатиме те, що пишуть відтоді.';

  @override
  String get groupChatNobodyToReadIt => 'Тут більше нікого немає, щоб це прочитати.';

  @override
  String get groupChatThisMessageCanT => 'Це повідомлення неможливо показати';

  @override
  String groupChatS(Object s) {
    return '$s с';
  }

  @override
  String groupChatM(Object s) {
    return '$s хв';
  }

  @override
  String groupChatH(Object s) {
    return '$s год';
  }

  @override
  String groupChatD(Object s) {
    return '$s дн';
  }

  @override
  String groupChatHere(int count, Object time) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$time · тут $countString',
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
      other: '$countString учасника',
      many: '$countString учасників',
      few: '$countString учасники',
      one: '$countString учасник',
    );
    return '$_temp0';
  }

  @override
  String get groupChatSearchThisChat => 'Пошук у цьому чаті';

  @override
  String groupChatReplyingTo(Object name) {
    return 'Відповідь для $name';
  }

  @override
  String get groupChatReplyingToYou => 'Відповідь собі';

  @override
  String get groupChatOpenTheCamera => 'Відкрити камеру';

  @override
  String get groupChatMessage => 'Повідомлення';

  @override
  String get groupChatSupporter => 'Прихильник';

  @override
  String get groupChatEdited => 'Змінено';

  @override
  String get groupChatTapToRetry => '! Натисни ще раз';

  @override
  String groupChatFileReach(int have, int count) {
    final intl.NumberFormat haveNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String haveString = haveNumberFormat.format(have);
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      have,
      locale: localeName,
      other: 'Надіслано · є у $haveString з $countString',
      many: 'Надіслано · є у $haveString з $countString',
      few: 'Надіслано · є у $haveString з $countString',
      one: 'Надіслано · є у $haveString з $countString',
      zero: 'Надіслано · у дорозі',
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
      other: 'Надіслано · $countString не отримали',
      many: 'Надіслано · $countString не отримали',
      few: 'Надіслано · $countString не отримали',
      one: 'Надіслано · $countString не отримав',
    );
    return '$_temp0';
  }

  @override
  String get groupChatReply => 'Відповісти';

  @override
  String get groupChatPin => 'Закріпити';

  @override
  String get groupChatUnsave => 'Не зберігати';

  @override
  String get groupChatForward => 'Переслати';

  @override
  String get groupInfoGroup => 'Група';

  @override
  String get groupInfoRenameGroup => 'Перейменувати групу';

  @override
  String get groupInfoRename => 'Перейменувати';

  @override
  String get groupInfoNoContactsToAdd => 'Немає кого додати';

  @override
  String get groupInfoCouldNotAdd => 'Не вдалося додати';

  @override
  String groupInfoRemove(Object haloId) {
    return 'Прибрати $haloId з групи?';
  }

  @override
  String get groupInfoTheyWillStopReceiving => 'Цей учасник більше не отримуватиме повідомлень із цієї групи.';

  @override
  String get groupInfoResetLink => 'Скинути посилання';

  @override
  String get groupInfoResetTheRoomLink => 'Скинути посилання на кімнату?';

  @override
  String get groupInfoResetLinkLine => 'Старе посилання перестане працювати. Ті, хто в кімнаті, залишаться й отримають нове посилання.';

  @override
  String get groupInfoRemoveRoomLine => 'Учасник зможе знову ввійти за посиланням на кімнату. Скинь посилання, щоб він не повернувся. Ті, хто лишився в кімнаті, отримають нове.';

  @override
  String get groupInfoRemoveAndResetLink => 'Прибрати й скинути посилання';

  @override
  String get groupInfoCouldNotResetLink => 'Не вдалося скинути посилання';

  @override
  String get roomLinkNewLinkTheOld => 'Нове посилання. Старе більше не працює.';

  @override
  String appGroupHoldsUpTo(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'У групі може бути не більше $countString учасника',
      many: 'У групі може бути не більше $countString учасників',
      few: 'У групі може бути не більше $countString учасників',
      one: 'У групі може бути не більше $countString учасника',
    );
    return '$_temp0';
  }

  @override
  String get commonRemove => 'Прибрати';

  @override
  String get groupInfoClearChat => 'Очистити чат?';

  @override
  String get groupInfoEveryMessageHereIs => 'Кожне повідомлення тут буде стерто з цього телефону. Це очищає лише твою копію, інші учасники зберігають свої.';

  @override
  String get groupInfoEveryMessageHereIsDesk => 'Кожне повідомлення тут буде стерто з цього комп’ютера. Це очищає лише твою копію, інші учасники зберігають свої.';

  @override
  String get groupInfoClear => 'Очистити';

  @override
  String get groupInfoChatCleared => 'Чат очищено';

  @override
  String get groupInfoLeaveRoom => 'Вийти з кімнати?';

  @override
  String get groupInfoLeaveGroup => 'Вийти з групи?';

  @override
  String get groupInfoEverythingInItIs => 'Усе, що в ній є, одразу буде стерто з цього телефону, а твій ключ від неї зникне назавжди.';

  @override
  String get groupInfoEverythingInItIsDesk => 'Усе, що в ній є, одразу буде стерто з цього комп’ютера, а твій ключ від неї зникне назавжди.';

  @override
  String groupChatYouWereRemovedFrom(Object name) {
    return 'Тебе видалили з «$name»';
  }

  @override
  String get groupInfoLeaveGroupLine => 'Ти перестанеш отримувати її повідомлення, а все, що в ній є, буде стерто з цього телефону.';

  @override
  String get groupInfoLeaveGroupLineDesk => 'Ти перестанеш отримувати її повідомлення, а все, що в ній є, буде стерто з цього комп’ютера.';

  @override
  String get groupInfoLeaveGroupAdmin => 'Ти перестанеш отримувати її повідомлення, а все, що в ній є, буде стерто з цього телефону. Ти її адмін, тож після твого виходу ніхто не зможе змінювати склад групи чи перейменувати її.';

  @override
  String get groupInfoLeaveGroupAdminDesk => 'Ти перестанеш отримувати її повідомлення, а все, що в ній є, буде стерто з цього комп’ютера. Ти її адмін, тож після твого виходу ніхто не зможе змінювати склад групи чи перейменувати її.';

  @override
  String get groupInfoLeaveRoomMaker => 'Усе, що в ній є, одразу буде стерто з цього телефону, а твій ключ від неї зникне назавжди. Це твоя кімната, тож за її посиланням більше ніхто не ввійде.';

  @override
  String get groupInfoLeaveRoomMakerDesk => 'Усе, що в ній є, одразу буде стерто з цього комп’ютера, а твій ключ від неї зникне назавжди. Це твоя кімната, тож за її посиланням більше ніхто не ввійде.';

  @override
  String get groupInfoLeave => 'Вийти';

  @override
  String get groupInfoGroupInfo => 'Про групу';

  @override
  String groupInfo1Member(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString учасника',
      many: '$countString учасників',
      few: '$countString учасники',
      one: '$countString учасник',
    );
    return '$_temp0';
  }

  @override
  String get groupInfoAdmin => 'Адмін';

  @override
  String get groupInfoMembers2 => 'Учасники';

  @override
  String get groupInfoInvite => 'Запросити';

  @override
  String get commonAdd => 'Додати';

  @override
  String get groupInfoYou => 'Ти';

  @override
  String get groupInfoRemoveFromGroup => 'Прибрати з групи';

  @override
  String get groupInfoWallpaper => 'Фон';

  @override
  String get groupInfoSharedMedia => 'Спільні медіа';

  @override
  String get groupInfoLeaveRoom2 => 'Вийти з кімнати';

  @override
  String get groupInfoLeaveGroup2 => 'Вийти з групи';

  @override
  String get groupInfoAddMembers => 'Додати учасників';

  @override
  String groupInfoAdd(Object pickedLength) {
    return 'Додати $pickedLength';
  }

  @override
  String handleYouAre(Object h) {
    return 'Ти - @$h';
  }

  @override
  String get handlePublicHandle => 'Публічне ім’я користувача';

  @override
  String get handleOptionalYourThreeWords => 'Необов’язково. Твої три слова працюють у будь-якому разі.';

  @override
  String get handleHintName => 'name';

  @override
  String get handleALineAboutYou => 'Рядок про тебе · необов’язково';

  @override
  String get handleClaiming => 'Займаємо…';

  @override
  String get handleClaimThisHandle => 'Зайняти ім’я користувача';

  @override
  String get handleAnyoneWithThisLink => 'Будь-хто з цим посиланням може почати з тобою приватний чат. У ньому лише твоє запрошення і нічого більше.';

  @override
  String get handleLinkCopied => 'Посилання скопійовано';

  @override
  String get handleDeleteThisHandle => 'Видалити мій @name';

  @override
  String handleDeleteTitle(Object handle) {
    return 'Видалити @$handle?';
  }

  @override
  String get handleDeleteLine => 'Kryfo перестає його надсилати. Контакти побачать ім’я, яке вони тобі дали, або твої три слова, коли їхній телефон перевірить.';

  @override
  String get handleDeleteYes => 'Видалити мій @name';

  @override
  String get handleDeleting => 'Видаляємо…';

  @override
  String get handleChecking => 'Перевіряємо…';

  @override
  String get handleAvailable => 'Вільне';

  @override
  String get handleAlreadyTaken => 'Уже зайняте';

  @override
  String get handleNameRule => 'Від 5 до 20 символів: a-z, 0-9 або _';

  @override
  String get handleWhatAHandleDoes => 'Що дає ім’я користувача';

  @override
  String get handleAnyoneWhoKnowsIt => 'Будь-хто, хто його знає, може попросити дозволу тобі написати. На сторінці лише твоє запрошення і твій рядок, більше нічого, і вона не записує, хто її читає. Видалити його можна будь-коли.';

  @override
  String handleIsNotYoursOn(Object handle) {
    return '@$handle не належить тобі на цьому телефоні';
  }

  @override
  String handleIsNotYoursOnDesk(Object handle) {
    return '@$handle не належить тобі на цьому комп’ютері';
  }

  @override
  String handleTheRegistryHoldsIt(Object handle) {
    return 'Реєстр тримає його під іншим ключем - найімовірніше, під ідентичністю, яка була на цьому телефоні до відновлення. Ті, хто додає @$handle, потрапляють не до тебе. Звільнити чи оновити його звідси неможливо. Обери інше ім’я.';
  }

  @override
  String handleTheRegistryHoldsItDesk(Object handle) {
    return 'Реєстр тримає його під іншим ключем - найімовірніше, під ідентичністю, яка була на цьому комп’ютері до відновлення. Ті, хто додає @$handle, потрапляють не до тебе. Звільнити чи оновити його звідси неможливо. Обери інше ім’я.';
  }

  @override
  String get handleForgetItOnThis => 'Забути на цьому телефоні';

  @override
  String get handleForgetItOnThisDesk => 'Забути на цьому комп’ютері';

  @override
  String get homeAddAContact => 'Додати контакт';

  @override
  String get commonSettings => 'Налаштування';

  @override
  String get homeYourKryfo => 'Твій Kryfo';

  @override
  String homeDateWeekday(Object weekday) {
    return '$weekday,';
  }

  @override
  String get homeAnHour => 'годину';

  @override
  String homeHours(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString години',
      many: '$countString годин',
      few: '$countString години',
      one: '$countString годину',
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
      other: '$countString хвилини',
      many: '$countString хвилин',
      few: '$countString хвилини',
      one: '$countString хвилину',
    );
    return '$_temp0';
  }

  @override
  String get homeKryfoIsOffline => 'Kryfo офлайн';

  @override
  String homeTorHasNotBeen(Object howLong) {
    return 'Tor не може підключитися вже $howLong. Доки це не станеться, нічого не прийде й не піде.';
  }

  @override
  String get homeReconnecting => 'Перепідключення';

  @override
  String get homeReconnect => 'Перепідключити';

  @override
  String get homeWhatIsWrong => 'Що не так';

  @override
  String get homeKryfoWillCheckIn => 'Kryfo перевірятиме повідомлення кожні 15 хвилин';

  @override
  String get homeYourPhoneKeepsStopping => 'Твій телефон раз у раз зупиняє Kryfo';

  @override
  String get homeItHasClosedKryfo => 'Сьогодні він уже тричі закривав Kryfo, тож повідомлення запізнювалися або чекали. Перевірки це витримують: Kryfo прокидається кожні 15 хвилин замість того, щоб постійно бути на зв’язку.';

  @override
  String get homeSwitchToCheckIns => 'Перейти на перевірки';

  @override
  String get homeNotNow => 'Не зараз';

  @override
  String get homeNotificationsAreOff => 'Сповіщення вимкнено';

  @override
  String get homeAndroidIsBlockingThem => 'Android їх блокує, тож поки Kryfo закритий, до тебе нічого не доходить. Повідомлення все одно прийдуть, коли ти його відкриєш.';

  @override
  String get homeCouldnTOpenIt => 'Не вдалося відкрити. Пошукай Kryfo в налаштуваннях телефону';

  @override
  String get homeTurnThemOn => 'Увімкнути';

  @override
  String get homeLeaveThemOff => 'Залишити вимкненими';

  @override
  String get homeKeepWaiting => 'Чекати далі';

  @override
  String get homeFirstRunBridgeHint => 'Досі підключається? Підключись один раз через VPN або встав мости.';

  @override
  String get homeOffline => 'Офлайн';

  @override
  String get homeWaiting => 'Очікування';

  @override
  String get homeNothingWaitingToSend => 'Черга порожня';

  @override
  String homeWaitingSendsWhenYou(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString в черзі · надішлемо, коли будеш онлайн',
    );
    return '$_temp0';
  }

  @override
  String get homeNoKryfosYet => 'Тут з’являться твої чати';

  @override
  String get homeScanTheirCodeSend => 'Відскануй код, надішли посилання або введи @ім’я користувача, яке тобі дали.';

  @override
  String get homeScanTheirCodeSendDesk => 'Надішли посилання або введи @ім’я користувача, яке тобі дали.';

  @override
  String get homeAddSomeone => 'Додати когось';

  @override
  String get homeArchived => 'Архів';

  @override
  String home1Chat(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString чату',
      many: '$countString чатів',
      few: '$countString чати',
      one: '$countString чат',
    );
    return '$_temp0';
  }

  @override
  String get homeGroups => 'Групи';

  @override
  String get homeRoom => 'Кімната';

  @override
  String get homeNew => 'Нова';

  @override
  String homeRoomExpired(Object expiredRoomName) {
    return '$expiredRoomName · час кімнати минув';
  }

  @override
  String get homeMentionedYou => 'Тебе згадали';

  @override
  String homeMembers(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString учасника',
      many: '$countString учасників',
      few: '$countString учасники',
      one: '$countString учасник',
    );
    return '$_temp0';
  }

  @override
  String get homeSupporter => 'Прихильник';

  @override
  String get homeUnmute => 'Увімкнути звук';

  @override
  String get homeMute => 'Без звуку';

  @override
  String get homeArchive => 'Архівувати';

  @override
  String get homeDeleteChat => 'Видалити чат';

  @override
  String get homeMessagesAndContactGone => 'Повідомлення й контакт зникнуть із цього телефону';

  @override
  String get homeMessagesAndContactGoneDesk => 'Повідомлення й контакт зникнуть із цього комп’ютера';

  @override
  String get homeDeleteThisChat => 'Видалити цей чат?';

  @override
  String homeEveryMessageWithGoes(Object c) {
    return '$c: усе листування зникне, а контакт буде видалено. Це очищає лише цей телефон. У співрозмовника його копія залишиться. Якщо тобі знову напишуть, повідомлення потрапить у запити.';
  }

  @override
  String homeEveryMessageWithGoesDesk(Object c) {
    return '$c: усе листування зникне, а контакт буде видалено. Це очищає лише цей комп’ютер. У співрозмовника його копія залишиться. Якщо тобі знову напишуть, повідомлення потрапить у запити.';
  }

  @override
  String get homeQueued => 'У черзі';

  @override
  String get homeBlocked => 'Заблоковано';

  @override
  String get homeRoomInvite => 'Запрошення в кімнату';

  @override
  String get homeNow => 'Зараз';

  @override
  String homeM(Object inMinutes) {
    return '$inMinutes хв';
  }

  @override
  String homeH(Object inHours) {
    return '$inHours год';
  }

  @override
  String get homeYesterday => 'Учора';

  @override
  String homeD(Object inDays) {
    return '$inDays дн';
  }

  @override
  String get homeNoteToSelf => 'Нотатки для себе';

  @override
  String get homeOnlyOnThisPhone => 'Лише на цьому телефоні';

  @override
  String get homeOnlyOnThisPhoneDesk => 'Лише на цьому комп’ютері';

  @override
  String get homeSaved => 'Збережені';

  @override
  String get homeKeptFromEveryChat => 'Збережене з усіх чатів';

  @override
  String get homeRequests => 'Запити';

  @override
  String home1PersonWantsTo(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString людини хочуть з тобою зв’язатися',
      many: '$countString людей хочуть з тобою зв’язатися',
      few: '$countString людини хочуть з тобою зв’язатися',
      one: '$countString людина хоче з тобою зв’язатися',
    );
    return '$_temp0';
  }

  @override
  String introduceGotItButCould(Object b, Object c) {
    return '$b - доставлено, $c - не вдалося зв’язатися';
  }

  @override
  String introduceGotItButCouldNotBe(Object c, Object b) {
    return '$c - доставлено, $b - не вдалося зв’язатися';
  }

  @override
  String introduceIntroduced(Object b, Object c) {
    return '$b і $c отримали картки одне одного';
  }

  @override
  String get introduceCouldNotReachEither => 'Не вдалося зв’язатися з жодним із них. Спробуй пізніше';

  @override
  String introduceIntroduceTo(Object peerName) {
    return 'Познайомити $peerName з...';
  }

  @override
  String get introduceBothOfThemGet => 'Кожен отримає картку іншого. Ніхто з них не побачить, як ти називаєш іншого.';

  @override
  String get introduceNoOneElseTo => 'Поки нема кого знайомити. Спершу додай ще один контакт.';

  @override
  String get introduceANoteLikeMy => 'Примітка, як-от «мій двоюрідний брат» (необов’язково)';

  @override
  String introduceOfIntroductionsLeftThis(int max, int left) {
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String maxString = maxNumberFormat.format(max);
    final intl.NumberFormat leftNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String leftString = leftNumberFormat.format(left);

    String _temp0 = intl.Intl.pluralLogic(
      max,
      locale: localeName,
      other: 'Цього тижня лишилося $leftString з $maxString знайомства',
      many: 'Цього тижня лишилося $leftString з $maxString знайомств',
      few: 'Цього тижня лишилося $leftString з $maxString знайомств',
      one: 'Цього тижня лишилося $leftString з $maxString знайомства',
    );
    return '$_temp0';
  }

  @override
  String introduceNoIntroductionsLeftNext(Object refillPhrase) {
    return 'Знайомства закінчилися. Наступне буде доступне $refillPhrase';
  }

  @override
  String get introduceIntroduce => 'Познайомити';

  @override
  String get keyVerificationSafetyNumber => 'Номер безпеки';

  @override
  String get keyVerificationNewNumber => 'Код безпеки змінився, поки ця сторінка була відкрита. Це новий номер: порівняй його ще раз.';

  @override
  String get keyVerificationKeyMoved => 'Код безпеки щойно змінився. Порівняй новий номер.';

  @override
  String keyVerificationNoKeyYet(Object peerName) {
    return 'Ключа від $peerName ще немає. Номер з’явиться тут, щойно $peerName тобі напише.';
  }

  @override
  String keyVerificationWith(Object peerName) {
    return 'Контакт: $peerName';
  }

  @override
  String keyVerificationCompareAll(Object peerName) {
    return 'Звір усі 12 груп із $peerName особисто або під час дзвінка, якому ти довіряєш. Якщо збігається кожна група, між вами нікого немає і ваші повідомлення лише для вас двох.';
  }

  @override
  String get keyVerificationOtherChannel => 'Звірити можна й письмово: надішли його каналом поза Kryfo, наприклад поштою або в іншому месенджері.';

  @override
  String get keyVerificationVerified => 'Звірено';

  @override
  String get keyVerificationMarkAsVerified => 'Позначити як звірений';

  @override
  String get lockFileThatPasswordDoesNot => 'Цей пароль його не відкриває.';

  @override
  String get lockFileThisFileIsDamaged => 'Цей файл пошкоджений.';

  @override
  String get lockFileThisFileWasLocked => 'Цей файл замкнено ключем, а не паролем.';

  @override
  String get lockFileThisIsNotA => 'Це не замкнений файл.';

  @override
  String get lockFileNotEnoughFreeMemory => 'Зараз замало вільної пам’яті.';

  @override
  String get lockFileStopped => 'Зупинено.';

  @override
  String get lockFileItNeedsAPassword => 'Потрібен пароль.';

  @override
  String get lockFileKryfoCouldNotRead => 'Kryfo не зміг прочитати або записати файл.';

  @override
  String get lockFileCheckCapitalsAndSpaces => 'Перевір великі літери й пробіли. Ніхто не може його скинути.';

  @override
  String get lockFileItMayHaveBeen => 'Можливо, він обрізався дорогою. Попроси надіслати його ще раз. Нічого не збережено.';

  @override
  String get lockFileItOpensWithThe => 'Він відкривається файлом ключа людини, для якої його створено, в інструменті age на комп’ютері. Kryfo відкриває ті, що з паролем.';

  @override
  String get lockFileKryfoOpensFilesLocked => 'Kryfo відкриває файли, замкнені за допомогою age. Зазвичай їхні назви закінчуються на .age.';

  @override
  String get lockFileCloseAFewApps => 'Закрий кілька застосунків і спробуй ще раз. Перевірці пароля ненадовго потрібно кілька сотень мегабайтів.';

  @override
  String get lockFileNothingWasSaved => 'Нічого не збережено.';

  @override
  String get lockFileTypeOneOrLet => 'Введи свій або дозволь Kryfo запропонувати чотири слова.';

  @override
  String get lockFileTheAppThatHolds => 'Можливо, застосунок, де він зберігається, забрав його назад. Вибери його ще раз.';

  @override
  String get lockFileHidePassword => 'Сховати пароль';

  @override
  String get lockFileShowPassword => 'Показати пароль';

  @override
  String get lockFileChangeFile => 'Змінити файл';

  @override
  String get lockFileChange => 'Змінити';

  @override
  String lockFileOf(Object prettySize, Object prettySize2) {
    return '$prettySize з $prettySize2';
  }

  @override
  String get lockFileEverythingStaysOnThis => 'Усе залишається на цьому телефоні.';

  @override
  String get lockFileEverythingStaysOnThisDesk => 'Усе залишається на цьому комп’ютері.';

  @override
  String get lockFileCouldNotMakeOne => 'Не вдалося створити. Введи свій.';

  @override
  String get lockFileWriteItDownBefore => 'Запиши його, перш ніж замкнути файл';

  @override
  String get lockFileNoAppOnThis => 'Жоден застосунок на цьому телефоні не прийняв файл.';

  @override
  String get linkNoAppOpens => 'На цьому телефоні немає застосунку, який відкриє це посилання.';

  @override
  String get linkNoAppOpensDesk => 'На цьому комп’ютері немає застосунку, який відкриє це посилання.';

  @override
  String get placeStubLocation => 'Геопозиція';

  @override
  String get lockFileSaved => 'Збережено';

  @override
  String get lockFileCouldNotSaveIt => 'Не вдалося зберегти туди. Спробуй іншу папку.';

  @override
  String get lockFileLocked => 'Замкнено';

  @override
  String get lockFileLockAFile => 'Замкнути файл';

  @override
  String get lockFileMixingThePassword => 'Перемішуємо пароль';

  @override
  String get lockFileLocking => 'Замикаємо';

  @override
  String get lockFileSaveToFiles => 'Зберегти у Файли';

  @override
  String get lockFileSaveToFilesDesk => 'Зберегти файл';

  @override
  String get lockFileLockFile => 'Замкнути файл';

  @override
  String get lockFileOnePassword => 'Один пароль.';

  @override
  String get lockFileNothingElseOpensIt => 'Більше ніщо його не відкриє.';

  @override
  String get lockFileFile => 'Файл';

  @override
  String lockFileFromFiles(Object prettySize) {
    return '$prettySize · з Файлів';
  }

  @override
  String get lockFileFromFiles2 => 'З Файлів';

  @override
  String get lockFilePassword => 'Пароль';

  @override
  String get lockFileSuggestFourWords => 'Запропонувати чотири слова';

  @override
  String get lockFileTypeItAgain => 'Введи ще раз';

  @override
  String get lockFileTheTwoDoNot => 'Паролі поки не збігаються.';

  @override
  String get lockFileHideTheFileName => 'Приховати назву файлу';

  @override
  String lockFileItWillBeCalled(Object name) {
    return 'Він називатиметься «$name». Скажи отримувачу, що це за файл.';
  }

  @override
  String get lockFileTheNameAloneCan => 'Сама назва може видати, що всередині.';

  @override
  String get lockFileAnyoneWithThePassword => 'Будь-хто з паролем може його відкрити - у Kryfo або на будь-якому комп’ютері з безкоштовним інструментом age. Забудеш пароль - і файл утрачено назавжди. Ніхто не може його скинути.';

  @override
  String get lockFileLocked2 => 'Замкнено.';

  @override
  String get lockFileOnlyThePasswordOpens => 'Відкрити його може лише пароль.';

  @override
  String lockFileSafeToEmailOr(Object prettySize) {
    return '$prettySize · можна безпечно надіслати поштою чи записати на флешку';
  }

  @override
  String get lockFileNoKryfoOnThe => 'В отримувача немає Kryfo? На комп’ютері:';

  @override
  String get lockFileItAsksForThe => 'Він попросить пароль. age безкоштовний на age-encryption.org';

  @override
  String lockTooManyTriesS(Object lockState) {
    return 'Забагато спроб · $lockState с';
  }

  @override
  String get lockNotIt => 'Не той';

  @override
  String get lockYourPin => 'Твій PIN-код';

  @override
  String get lockUseFingerprint => 'Використати відбиток';

  @override
  String get lockSetupUnlockWithFingerprint => 'Розблоковувати відбитком?';

  @override
  String get lockSetupThePinStillWorks => 'PIN-код і далі працюватиме, коли захочеш. Так просто швидше.';

  @override
  String get lockSetupUseFingerprint => 'Використати відбиток';

  @override
  String get lockSetupTurningOn => 'Вмикання…';

  @override
  String get lockSetupPinOnly => 'Лише PIN-код';

  @override
  String get lockSetupOnceMore => 'Ще раз';

  @override
  String get lockSetupSetAPin => 'Задати PIN-код';

  @override
  String get lockSetupThoseWereDifferentFrom => 'Коди не збіглися. Спочатку.';

  @override
  String get lockSetupTheSameFourDigits => 'Ті самі цифри ще раз';

  @override
  String get lockSetupFourDigitsAnythingYou => 'Чотири цифри або більше, які ти запам’ятаєш';

  @override
  String get modesFast => 'Швидкий';

  @override
  String get modesNotChanged => 'Режим не змінився. Спробуй ще раз.';

  @override
  String get modesSwitching => 'Перемикаємо…';

  @override
  String get modesSpeed => 'Швидкість';

  @override
  String get modesPrivacy => 'і приватність';

  @override
  String get movedWipeThisPhone => 'Стерти Kryfo з цього телефона?';

  @override
  String get movedWipeThisPhoneDesk => 'Стерти Kryfo з цього комп’ютера?';

  @override
  String get movedEverythingKryfoHoldsHere => 'Усе, що Kryfo зберігає тут, зникне: повідомлення, контакти, ключі. На іншому пристрої все це залишиться. Цю дію не можна скасувати.';

  @override
  String get movedWipeIt => 'Стерти';

  @override
  String get movedNotMovingAfterAll => 'Усе-таки не переїжджаєш?';

  @override
  String get movedOnlyDoThisIf => 'Роби це, лише якщо резервну копію ніколи й ніде не імпортували. Якщо імпортували, то тепер одна ідентичність є на двох пристроях, і повідомлення почнуть губитися на обох.';

  @override
  String get movedIMStayingHere => 'Я лишаюся тут';

  @override
  String get movedStayingHere => 'Лишаєшся тут';

  @override
  String movedKryfoWillCloseNow(Object myId) {
    return 'Kryfo зараз закриється. Натисни іконку, щоб знову відкрити його як $myId.';
  }

  @override
  String movedKryfoWillCloseNowDesk(Object myId) {
    return 'Kryfo зараз закриється. Запусти його знову, щоб відкрити як $myId.';
  }

  @override
  String get movedReopenKryfo => 'Відкрити Kryfo знову';

  @override
  String get movedThisKryfoHasMoved => 'Цей Kryfo переїхав';

  @override
  String movedIsNowOnAnother(Object myId) {
    return '$myId тепер на іншому пристрої. Цей телефон ще може показати те, що тут було, але нічого нового сюди не прийде, а все, що ти надішлеш звідси, ні до кого не дійде.';
  }

  @override
  String movedIsNowOnAnotherDesk(Object myId) {
    return '$myId тепер на іншому пристрої. Цей комп’ютер ще може показати те, що тут було, але нічого нового сюди не прийде, а все, що ти надішлеш звідси, ні до кого не дійде.';
  }

  @override
  String get movedKeepItToRead => 'Лишити для читання';

  @override
  String get movedWipeThisPhone2 => 'Стерти Kryfo з цього телефона';

  @override
  String get movedWipeThisPhone2Desk => 'Стерти Kryfo з цього комп’ютера';

  @override
  String get movedIMNotMoving => 'Я все-таки не переїжджаю';

  @override
  String get myKryfoAHandleIs3 => 'Ім’я користувача - це від 3 до 20 літер, цифр або _';

  @override
  String get myKryfoInviteCopiedClearsIn => 'Запрошення скопійовано · зникне з буфера через 60 с';

  @override
  String get myKryfoAddMeOnKryfo2 => 'Додай мене в Kryfo';

  @override
  String get myKryfoAddSomeone => 'Додати когось';

  @override
  String get myKryfoKryfoDoesnTScan => 'Kryfo не сканує твої контакти, у цьому й суть.';

  @override
  String get myKryfoIfThisLinkEnds => 'Якщо це посилання опиниться не там, де треба, скинь його в налаштуваннях. Тоді всім, у кого воно є, знадобиться нове.';

  @override
  String get myKryfoWayQr => 'Показати QR-код';

  @override
  String get myKryfoWayQrLine => 'Найкраще, коли ви поруч';

  @override
  String get myKryfoWayCode => 'Продиктувати код';

  @override
  String get myKryfoWayCodeLine => 'Вісім цифр, десять хвилин';

  @override
  String get myKryfoWayLink => 'Надіслати посилання';

  @override
  String get myKryfoWayLinkLine => 'У будь-якому месенджері';

  @override
  String get myKryfoWayIntro => 'Нехай вас познайомлять';

  @override
  String get myKryfoWayIntroLine => 'Спільний знайомий';

  @override
  String get myKryfoWayName => 'Ввести @ім’я';

  @override
  String get myKryfoWayNameLine => 'Спрацює, якщо в людини воно є';

  @override
  String get myKryfoMakeACode => 'Створити код';

  @override
  String get myKryfoAlreadyShareAFriend => 'Є спільний друг у Kryfo? Нехай познайомить вас у своєму чаті - і запит не знадобиться.';

  @override
  String get myKryfoHandleCopied => 'Ім’я скопійовано';

  @override
  String get myKryfoPointYourPhonesAt => 'Наведіть телефони один на одного. Ніщо не йде через сервер.';

  @override
  String get myKryfoPointYourPhonesAtDesk => 'Співрозмовник сканує цей код своїм телефоном. Ніщо не йде через сервер.';

  @override
  String get myKryfoScanTheirsInstead => 'Або відскануй код';

  @override
  String get myKryfoTheyReadYouA => 'Тобі диктують код';

  @override
  String get myKryfoYourLinkAppearsOnce => 'Твоє посилання з’явиться, щойно ти підключишся';

  @override
  String get myKryfoTheLinkCarriesYour => 'У посиланні твої три слова, твоя адреса і ключі, щоб почати чат. Воно діє, доки ти не скинеш його в налаштуваннях.';

  @override
  String get myKryfoSendTheLink => 'Надіслати посилання';

  @override
  String get myKryfoAsACard => 'Як картку';

  @override
  String get myKryfoAnImageWithThe => 'Зображення з QR';

  @override
  String get myKryfoAsAFile => 'Як файл';

  @override
  String get myKryfoContactFile => 'Файл контакту';

  @override
  String get myKryfoTheLookupAsksFor => 'Пошук надсилає лише це одне ім’я і нічого про тебе. Твоє перше повідомлення все одно надійде як запит.';

  @override
  String get myKryfoLooking => 'Шукаємо…';

  @override
  String get myKryfoFindThem => 'Знайти';

  @override
  String get myKryfoYourAddressAppearsOnce => 'Твоя адреса з’явиться, щойно ти підключишся';

  @override
  String get myKryfoAPublicHandle => 'Публічне ім’я користувача';

  @override
  String get myKryfoPutItInA => 'Додай його в біо. Будь-хто, хто його знає, може тебе знайти.';

  @override
  String get myKryfoANamePeopleCan => 'Ім’я, за яким тебе можна знайти. Вимкнено, доки ти його не займеш.';

  @override
  String get newGroupCouldNotCreate => 'Не вдалося створити';

  @override
  String get newGroupNewGroup => 'Нова група';

  @override
  String get newGroupCreating => 'Створення…';

  @override
  String get newGroupCreate => 'Створити';

  @override
  String get newGroupGroupName => 'Назва групи';

  @override
  String get newGroupMembers => 'Учасники';

  @override
  String get newGroupPickAtLeastOne => 'Обери хоча б одного';

  @override
  String newGroupSelected(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString вибрано',
    );
    return '$_temp0';
  }

  @override
  String get newGroupAddAtLeastOne => 'Щоб створити групу, спершу додай хоча б один контакт.';

  @override
  String get newGroupNeedsContacts => 'Групи створюються з твоїх контактів';

  @override
  String get newGroupAddSomeoneFirst => 'Спершу додай когось. Кімнаті контакти не потрібні: увійти може будь-хто, хто має посилання.';

  @override
  String get notesDeleteThisNote => 'Видалити цю нотатку?';

  @override
  String get notesHoldHint => 'Утримуй нотатку, щоб скопіювати або видалити її.';

  @override
  String get notesMenu => 'Меню нотаток';

  @override
  String get notesDeleteAll => 'Видалити всі нотатки';

  @override
  String get notesDeleteAllTitle => 'Видалити всі нотатки?';

  @override
  String get notesDeleteAllLine => 'Усі нотатки на цьому телефоні зникнуть назавжди.';

  @override
  String get notesDeleteAllLineDesk => 'Усі нотатки на цьому комп’ютері зникнуть назавжди.';

  @override
  String get notesDeleteAllYes => 'Видалити все';

  @override
  String get notesThisWeek => 'Цього тижня';

  @override
  String get notesShowMore => 'Показати повністю';

  @override
  String get notesShowLess => 'Згорнути';

  @override
  String get notesGoneFromThisPhone => 'Її буде стерто з цього телефону назавжди.';

  @override
  String get notesGoneFromThisPhoneDesk => 'Її буде стерто з цього комп’ютера назавжди.';

  @override
  String get notesNoteToSelf => 'Нотатки для себе';

  @override
  String get notesOnlyOnThisPhone => 'Лише на цьому телефоні';

  @override
  String get notesOnlyOnThisPhoneDesk => 'Лише на цьому комп’ютері';

  @override
  String get notesAQuietPlace => 'Тихе місце';

  @override
  String get notesJotAnythingDownIt => 'Записуй будь-що. Усе залишається на цьому телефоні й ніколи його не покидає.';

  @override
  String get notesJotAnythingDownItDesk => 'Записуй будь-що. Усе залишається на цьому комп’ютері й ніколи його не покидає.';

  @override
  String get notesJotSomethingDown => 'Запиши щось…';

  @override
  String get notesExportNotes => 'Експорт нотаток';

  @override
  String get notesExport => 'Експортувати';

  @override
  String get notesExportWorking => 'Експорт…';

  @override
  String notesExportCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString нотатки, від старих до нових.',
      many: '$countString нотаток, від старих до нових.',
      few: '$countString нотатки, від старих до нових.',
      one: '$countString нотатка, від старих до нових.',
    );
    return '$_temp0';
  }

  @override
  String get notesExportZip => 'Фото й голосові підуть разом із ними в zip.';

  @override
  String get notesExportText => 'Простий текст';

  @override
  String get notesExportTextLine => 'Файл .txt, що відкривається будь-де';

  @override
  String get notesExportMarkdown => 'Markdown';

  @override
  String get notesExportMarkdownLine => 'Файл .md із заголовками, для застосунків нотаток';

  @override
  String get notesExportLock => 'Замкнути парольною фразою';

  @override
  String get notesExportLockLine => 'Відкрий в Інструментах через «Відкрити замкнений файл» або програмою age на комп’ютері';

  @override
  String get notesExportPlainTitle => 'Експортувати без парольної фрази?';

  @override
  String get notesExportPlainLine => 'Будь-хто, до кого потрапить цей файл, зможе його прочитати.';

  @override
  String get notesExportPlainYes => 'Експортувати без неї';

  @override
  String get notesExportKeepLock => 'Залишити парольну фразу';

  @override
  String get notesExportNotSaved => 'Нотатки не збережено. Файл усе ще тут.';

  @override
  String get notesExportGone => 'Файл видалено, коли Kryfo заблокувався. Експортуй ще раз, щоб створити новий.';

  @override
  String get notesExportHoldsInstaller => 'У цьому експорті є інсталятор застосунку, тому ним не можна поділитися. Збережи його на телефон.';

  @override
  String get notesExportHoldsInstallerDesk => 'У цьому експорті є інсталятор застосунку, тому ним не можна поділитися. Збережи його на цей комп’ютер.';

  @override
  String get notesExportSaved => 'Нотатки збережено';

  @override
  String notesExportSavedIn(String place) {
    return 'Нотатки збережено в $place';
  }

  @override
  String get notesExportSavedUnchecked => 'Нотатки збережено, але Kryfo не зміг перевірити копію';

  @override
  String get notesExportFailed => 'Не вдалося експортувати нотатки. Нічого не збережено.';

  @override
  String get notesExportTooLarge => 'Завелико для експорту. Фото й голосові займають 4 ГБ або більше.';

  @override
  String get notesExportSubject => 'Нотатки Kryfo';

  @override
  String get onboardingPrivateByDefault => 'Приватно за замовчуванням';

  @override
  String get onboardingPrivateMessaging => 'Приватне листування,\n*без підступу*.';

  @override
  String get onboardingYourNameIsThree => '*Твоє ім’я складається з трьох слів.*\nБез телефону, без пошти, без адресної книги.';

  @override
  String get onboardingNobodyGetsInUnless => '*Ніхто не ввійде без твого дозволу.*\nБез публічного @імені тебе ніхто не знайде.\nНезнайомці можуть лише постукати.';

  @override
  String get onboardingTheFirstConnectionTakes => '*Перше підключення триває хвилину.*\nСпершу Kryfo будує приватний маршрут. Далі швидко.';

  @override
  String get onboardingBegin => 'Почати';

  @override
  String get onboardingHaveABackupRestore => 'Є резервна копія? Відновити →';

  @override
  String get onboardingKryfoIsOpenSource => 'Kryfo має відкритий код';

  @override
  String get onboardingYourKryfoId => 'Твоє ім’я';

  @override
  String get onboardingGeneratedFromAKey => 'Створено з ключа, який є лише на цьому телефоні.\n*Більше ні в кого немає цих слів.*';

  @override
  String get onboardingGeneratedFromAKeyDesk => 'Створено з ключа, який є лише на цьому комп’ютері.\n*Більше ні в кого немає цих слів.*';

  @override
  String get onboardingTryAnother => 'Спробувати інше';

  @override
  String get onboardingUseThisName => 'Обрати це ім’я →';

  @override
  String get onboardingThreeWords => 'Три слова. *Лише твої.*';

  @override
  String get onboardingContinue => 'Далі →';

  @override
  String get onboardingKryfoBuildsAPrivateRouteBefore => 'Kryfo будує приватний маршрут, перш ніж щось надіслати. Поки ти офлайн, повідомлення чекають і приходять, коли ти повертаєшся.';

  @override
  String get onboardingYourIdentityLivesOn => 'Твоя ідентичність живе на цьому телефоні.\nЗроби резервну копію в налаштуваннях, коли захочеш.';

  @override
  String get onboardingYourIdentityLivesOnDesk => 'Твоя ідентичність живе на цьому комп’ютері.\nЗроби резервну копію в налаштуваннях, коли захочеш.';

  @override
  String get onboardingSilentAndAtThe => 'Беззвучне, у самому низу шторки';

  @override
  String get onboardingItNeverBuzzesTurn => 'Воно ніколи не вібрує.\nВимкнеш його, і повідомлення чекатимуть, доки ти не відкриєш Kryfo.';

  @override
  String get onboardingGotIt => 'Ясно →';

  @override
  String get onboardingEveryWayToAdd => 'Усі способи додати когось';

  @override
  String get onboardingShowYourCodeSend => 'Покажи свій код, поділися посиланням або введи @ім’я людини.';

  @override
  String get onboardingScanTheirs => 'Відсканувати код';

  @override
  String get onboardingPointTheCameraAt => 'Наведи камеру на код';

  @override
  String get onboardingNotNowAddPeople => 'Не зараз · додам людей пізніше';

  @override
  String get openLockedOpened => 'Відкрито';

  @override
  String get openLockedOpenALockedFile => 'Відкрити замкнений файл';

  @override
  String get openLockedCheckingThePassword => 'Перевіряємо пароль';

  @override
  String get openLockedOpening => 'Відкриваємо';

  @override
  String get openLockedFile => 'Файл';

  @override
  String get openLockedOpenFile => 'Відкрити файл';

  @override
  String get openLockedTypeThePassword => 'Введи пароль.';

  @override
  String get openLockedItOpensOnThis => 'Він відкриється на цьому телефоні.';

  @override
  String get openLockedItOpensOnThisDesk => 'Він відкриється на цьому комп’ютері.';

  @override
  String get openLockedLockedFile => 'Замкнений файл';

  @override
  String openLockedFromFiles(Object prettySize) {
    return '$prettySize · з Файлів';
  }

  @override
  String get openLockedFromFiles2 => 'З Файлів';

  @override
  String get openLockedPassword => 'Пароль';

  @override
  String get openLockedThePasswordIsChecked => 'Спершу перевіряється пароль. Лише тоді Kryfo запитає, куди покласти відкритий файл, і він піде одразу туди.';

  @override
  String get openLockedOpened2 => 'Відкрито.';

  @override
  String get openLockedSavedWhereYouChose => 'Збережено у вибраному місці.';

  @override
  String get pairCodePairingCode => 'Код з’єднання';

  @override
  String get pairCodeShowACode => 'Показати код';

  @override
  String get pairCodeEnterOne => 'Ввести код';

  @override
  String get pairCodeLooking => 'Шукаємо…';

  @override
  String get pairCodeNothingThereYetTrying => 'Поки нічого · пробуємо ще раз';

  @override
  String get pairCodeNothingAtThatCode => 'За цим кодом нічого немає. Можливо, він уже зник або ним ще не поділилися.';

  @override
  String get pairCodeUnreached => 'Ретранслятори не відповіли. Спробуй трохи згодом.';

  @override
  String get pairCodeFailed => 'Не вийшло. Спробуй ще раз.';

  @override
  String get pairCodeAddThem => 'Додати';

  @override
  String get pairCodeKeyNumber => 'Номер ключа';

  @override
  String get pairCodeNotAdded => 'Не додано. Попроси новий код.';

  @override
  String get pairCodeEightDigits => 'Вісім цифр';

  @override
  String get pairCodeTypeTheEightDigits => 'Введи вісім цифр, які тобі продиктували.';

  @override
  String get pairCodeOldCode => 'Цей код зі старішого Kryfo. На обох телефонах потрібен Kryfo 0.6 або новіший.';

  @override
  String get pairCodeOldCodeDesk => 'Цей код зі старішого Kryfo. На обох пристроях потрібен Kryfo 0.6 або новіший.';

  @override
  String get pairCodeBothNeed06 => 'На обох телефонах потрібен Kryfo 0.6 або новіший.';

  @override
  String get pairCodeBothNeed06Desk => 'На обох пристроях потрібен Kryfo 0.6 або новіший.';

  @override
  String get pairCodeWaitingForThem => 'Чекаємо на співрозмовника…';

  @override
  String get pairCodeStillWaiting => 'Досі чекаємо. Якщо на його екрані написано, що введено неправильний код, звірте цифри разом.';

  @override
  String get pairCodeUnanswered => 'Відповідь не надійшла. Звір код зі співрозмовником і введи його ще раз.';

  @override
  String get pairCodeTooManyTries => 'Цей код пробували тричі. Попроси новий.';

  @override
  String get pairCodeRanOut => 'Час цього коду минув. Попроси новий.';

  @override
  String get pairCodeMatched => 'Код збігся. Додати одне одного?';

  @override
  String get pairCodeNotThem => 'Це не та людина';

  @override
  String get pairCodePanelReadEightDigitsOut => 'Продиктуй вісім цифр, і ви додасте одне одного. Більше нічим обмінюватися не треба.';

  @override
  String get pairCodePanelOrMakeACode => 'Або створи код, щоб продиктувати';

  @override
  String get pairCodePanelTheyOpenKryfoEight => 'Хай відкриють Kryfo, натиснуть «Додати», оберуть «Код з’єднання» і введуть ці вісім цифр. Для наступної людини створи новий.';

  @override
  String get pairCodePanelWrongTyped => 'Введено неправильний код. Продиктуй його ще раз, повільно.';

  @override
  String get pairCodePanelThreeWrong => 'Неправильний код ввели тричі, тож цей код більше не діє. Створи новий.';

  @override
  String get pairCodePanelNotAdded => 'Не додано. Створи новий код, коли людина буде готова.';

  @override
  String get panicSetupThoseWereDifferentFrom => 'Коди не збіглися. Спочатку.';

  @override
  String get panicSetupOnceMore => 'Ще раз';

  @override
  String get panicSetupTheSameFourDigits => 'Ті самі цифри ще раз';

  @override
  String get photoKnowsEverythingInside => 'Усе, що всередині';

  @override
  String get photoKnowsVideo => 'Відео';

  @override
  String get photoKnowsPhoto => 'Фото';

  @override
  String get photoKnowsVideoCleaner => 'Очищення відео';

  @override
  String get photoKnowsPhotoCleaner => 'Очищення фото';

  @override
  String get photoKnowsRemoveAllOfIt => 'Прибрати все';

  @override
  String get photoKnowsKeepItAsIt => 'Лишити як є';

  @override
  String get photoKnowsReadingTheFile => 'Читаємо файл';

  @override
  String photoKnowsOf(Object prettySize, Object prettySize2) {
    return '$prettySize з $prettySize2';
  }

  @override
  String get photoKnowsEverythingStaysOnThis => 'Усе залишається на цьому телефоні.';

  @override
  String get photoKnowsEverythingStaysOnThisDesk => 'Усе залишається на цьому комп’ютері.';

  @override
  String photoKnowsMapWithAPin(Object place) {
    return 'Мапа з позначкою. $place';
  }

  @override
  String get photoKnowsDrawnOffline => 'НАМАЛЬОВАНО ОФЛАЙН';

  @override
  String photoKnowsShowEverything(Object title) {
    return '$title. Показати все';
  }

  @override
  String get pinsAppLock => 'Блокування Kryfo';

  @override
  String get pinsYourPin => 'Твій PIN-код';

  @override
  String get commonOn => 'Увімкнено';

  @override
  String get commonOff => 'Вимкнено';

  @override
  String get pinsOpensKryfoFourDigits => 'Відкриває Kryfo. Kryfo просить його щоразу, коли виходить на передній план.';

  @override
  String get pinsChangePin => 'Змінити PIN-код';

  @override
  String get pinsSetAPin => 'Задати PIN-код';

  @override
  String get pinsTurnOff => 'Вимкнути';

  @override
  String get pinsTurnOffTheApp => 'Вимкнути блокування Kryfo?';

  @override
  String get pinsThePinGoesAnd => 'PIN-код зникне, а разом із ним і PIN для стирання та всі приховані чати. Будь-хто з твоїм телефоном у руках відкриє Kryfo від твого імені.';

  @override
  String get pinsThePinGoesAndDesk => 'PIN-код зникне, а разом із ним і PIN для стирання та всі приховані чати. Будь-хто за твоїм комп’ютером відкриє Kryfo від твого імені.';

  @override
  String get pinsUnlockWithFingerprint => 'Розблокування відбитком';

  @override
  String get pinsFingerOpensDecoy => 'Вимкнено, поки встановлено PIN-приманку: палець відкриває лише приманку.';

  @override
  String get pinsWipePin => 'PIN для стирання';

  @override
  String get pinsNeedsAPinFirst => 'Спершу потрібен PIN-код';

  @override
  String get pinsSet => 'Задано';

  @override
  String get pinsChangeWipePin => 'Змінити PIN для стирання';

  @override
  String get pinsRemove => 'Прибрати';

  @override
  String get pinsRemoveTheWipePin => 'Прибрати PIN для стирання?';

  @override
  String get pinsTheLockScreenKeeps => 'Екран блокування залишає твій PIN-код. PIN для стирання більше нічого не робитиме.';

  @override
  String profileCopied(Object what) {
    return '$what: скопійовано';
  }

  @override
  String get profileProfile => 'Профіль';

  @override
  String get profileKryfoId => 'Твоє ім’я';

  @override
  String get profileOnionAddress => 'Onion-адреса';

  @override
  String get profileSupporterBadge => 'Значок прихильника';

  @override
  String profileYouAreAThank(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'У тебе статус прихильника. Дякуємо.',
        'patron': 'У тебе статус мецената. Дякуємо.',
        'guardian': 'У тебе статус хранителя. Дякуємо.',
        'other': 'У тебе статус прихильника. Дякуємо.',
      },
    );
    return '$_temp0';
  }

  @override
  String get profileShowMyBadge => 'Показувати мій значок';

  @override
  String get profileOnMyOwnScreens => 'На моїх екранах';

  @override
  String get profileLetContactsSeeIt => 'Показувати контактам';

  @override
  String get profileOffByDefault => 'Типово вимкнено';

  @override
  String get profileShareConnect => 'Обмін і зв’язок';

  @override
  String get profileMyKryfoCode => 'Мій код Kryfo';

  @override
  String get profileAddContact => 'Додати контакт';

  @override
  String get profileGiveAgain => 'Підтримати ще раз';

  @override
  String get profileSupportKryfo => 'Підтримати Kryfo';

  @override
  String get profileKryfoRunsOnWhat => 'Kryfo живе на внески людей';

  @override
  String get profileKeepKryfoIndependent => 'Збережи Kryfo незалежним';

  @override
  String get qrLink => 'Посилання';

  @override
  String get qrYourLinkAsTyped => 'Посилання як є · жодних перенаправлень для стеження';

  @override
  String get qrText => 'Текст';

  @override
  String get qrStaysInTheCode => 'Лишається в коді · жоден сервер його не зберігає';

  @override
  String get qrWiFi => 'Wi-Fi';

  @override
  String get qrMadeOnThisPhone => 'Створено на цьому телефоні · жоден сайт не бачив пароля';

  @override
  String get qrMadeOnThisPhoneDesk => 'Створено на цьому комп’ютері · жоден сайт не бачив пароля';

  @override
  String get qrNetworkName => 'Назва мережі';

  @override
  String get qrPassword => 'Пароль';

  @override
  String get qrContact => 'Контакт';

  @override
  String get qrOnlyWhatYouType => 'Лише те, що ти введеш · нічого з твоїх контактів';

  @override
  String get qrName => 'Ім’я';

  @override
  String get qrPhone => 'Телефон';

  @override
  String get qrEmail => 'Ел. пошта';

  @override
  String get qrOpensTheirMailApp => 'Відкриває пошту того, хто сканує · звідси нічого не надсилається';

  @override
  String get qrTo => 'Кому';

  @override
  String get qrSubject => 'Тема';

  @override
  String get qrANumberNothingElse => 'Номер · більше нічого';

  @override
  String get qrNumber => 'Номер';

  @override
  String get qrSms => 'SMS';

  @override
  String get qrOpensTheirMessagesApp => 'Відкриває повідомлення того, хто сканує · звідси нічого не надсилається';

  @override
  String get qrMessage => 'Повідомлення';

  @override
  String get qrLocation => 'Місцезнаходження';

  @override
  String get qrCoordinatesOnlyNoMap => 'Лише координати · без запитів до сервісів мап';

  @override
  String get qrLatitude => 'Широта';

  @override
  String get qrLongitude => 'Довгота';

  @override
  String get qrBitcoin => 'Bitcoin';

  @override
  String get qrAddressAndAmountNo => 'Адреса й сума · без платіжних сайтів посередині';

  @override
  String get qrAddress => 'Адреса';

  @override
  String get qrAmountInBtc => 'Сума в BTC';

  @override
  String get qrInk => 'Чорнило';

  @override
  String get qrAmber => 'Бурштин';

  @override
  String get qrViolet => 'Фіалка';

  @override
  String get qrCouldNotDrawThe => 'Не вдалося намалювати зображення.';

  @override
  String get qrSavedToYourGallery => 'Збережено в галерею';

  @override
  String get qrCouldNotSaveIt => 'Не вдалося зберегти. Перевір, чи є місце на телефоні.';

  @override
  String get qrCouldNotSaveItDesk => 'Не вдалося зберегти. Перевір, чи є місце на комп’ютері.';

  @override
  String get qrNoAppOnThis => 'Жоден застосунок на цьому телефоні не прийняв зображення.';

  @override
  String get qrTooMuchForOne => 'Забагато для одного коду. Скороти.';

  @override
  String get qrThisIsALot => 'Це багато для одного коду. Старі камери можуть його не прочитати.';

  @override
  String get qrPrivateQrCode => 'Приватний QR-код';

  @override
  String get qrColour => 'Колір';

  @override
  String get qrCopiedItLeavesThe => 'Скопійовано. Через хвилину зникне з буфера';

  @override
  String get qrSecurity => 'Захист';

  @override
  String get qrNone => 'Немає';

  @override
  String get qrSaveImage => 'Зберегти картинку';

  @override
  String qrColour2(Object name) {
    return 'Колір: $name';
  }

  @override
  String get qrTypeBelowAndThe => 'Введи текст нижче,\nі код намалюється сам';

  @override
  String get qrQrCode => 'QR-код';

  @override
  String get qrHidePassword => 'Сховати пароль';

  @override
  String get qrShowPassword => 'Показати пароль';

  @override
  String get qrCopyPassword => 'Копіювати пароль';

  @override
  String get requestsSentAnAttachment => 'Надіслано вкладення';

  @override
  String get requestsWantsToConnect => 'Хоче зв’язатися';

  @override
  String get requestsAccepted => 'Прийнято';

  @override
  String get requestsDeclinedNotKept => 'Відхилено. Нові повідомлення від цієї людини не зберігатимуться.';

  @override
  String requestsBlock(Object id) {
    return 'Заблокувати $id?';
  }

  @override
  String get requestsNothingMoreFromThem => 'Від цієї людини до тебе більше нічого не дійде. Її запит і повідомлення зникнуть.';

  @override
  String get requestsRequests => 'Запити';

  @override
  String get requestsNoRequests => 'Немає запитів';

  @override
  String get requestsMessagesFromPeopleYou => 'Повідомлення від людей не з твоїх контактів спершу з’являються тут.';

  @override
  String get commonAccept => 'Прийняти';

  @override
  String get requestsDecline => 'Відхилити';

  @override
  String get restoreThatFileIsNot => 'Цей файл не є резервною копією Kryfo';

  @override
  String get restoreThisFileIsDamaged => 'Цей файл пошкоджений, і його неможливо прочитати';

  @override
  String get restoreTypeThePassphraseThe => 'Введи парольну фразу, з якою створено файл';

  @override
  String get restoreReplaceTheAccountOn => 'Замінити обліковий запис на цьому телефоні?';

  @override
  String get restoreReplaceTheAccountOnDesk => 'Замінити обліковий запис на цьому комп’ютері?';

  @override
  String get restoreWhatIsHereNow => 'Те, що тут є зараз, - ідентичність, контакти й повідомлення - зникне. Його місце займе файл. Цю дію не можна скасувати.';

  @override
  String get restoreReplaceIt => 'Замінити';

  @override
  String restoreCouldNotBeReleased(Object mine) {
    return 'Не вдалося звільнити @$mine';
  }

  @override
  String restoreTheRegistryDidNot(Object mine) {
    return 'Реєстр не відповів. Якщо продовжиш, @$mine і далі вказуватиме на ідентичність, яку цей телефон ось-ось утратить. Хто додасть це ім’я, писатиме нікому, а саме ім’я вже не можна буде зайняти знову. Краще вийди в мережу і спробуй ще раз.';
  }

  @override
  String restoreTheRegistryDidNotDesk(Object mine) {
    return 'Реєстр не відповів. Якщо продовжиш, @$mine і далі вказуватиме на ідентичність, яку цей комп’ютер ось-ось утратить. Хто додасть це ім’я, писатиме нікому, а саме ім’я вже не можна буде зайняти знову. Краще вийди в мережу і спробуй ще раз.';
  }

  @override
  String get restoreRestoreAnyway => 'Усе одно відновити';

  @override
  String get restoreNotYet => 'Ще ні';

  @override
  String get restoreRestored => 'Відновлено';

  @override
  String restoreKryfoWillCloseNow(Object haloId) {
    return 'Kryfo зараз закриється. Натисни іконку, щоб знову відкрити його як $haloId.';
  }

  @override
  String restoreKryfoWillCloseNowDesk(Object haloId) {
    return 'Kryfo зараз закриється. Запусти його знову, щоб відкрити як $haloId.';
  }

  @override
  String get restorePrivacyKept => 'Налаштування приватності повернуться разом із копією. PIN-коди ніколи не переносяться: задай їх знову в налаштуваннях.';

  @override
  String get restoreCheckProtections => 'Налаштування не входять у резервну копію. Коли Kryfo відкриється, перевір «Твій захист» у налаштуваннях.';

  @override
  String get restoreReopenKryfo => 'Відкрити Kryfo знову';

  @override
  String get restoreTheRestoreDidNot => 'Відновлення не завершилося. Нічого не змінено';

  @override
  String get restoreKryfoClosesRestoreAgain => 'Частину даних тут уже замінено. Kryfo зараз закриється. Відкрий його знову й віднови файл ще раз.';

  @override
  String get restoreThisIdentity => 'ідентичність із файлу';

  @override
  String get restoreMoveYourKryfoHere => 'Перенести Kryfo сюди';

  @override
  String restoreThisBackupIsRestoring(Object name) {
    return 'Резервна копія: $name. Відновлення перенесе цю ідентичність на цей пристрій.';
  }

  @override
  String restoreThisBackupMadeOn(Object name, Object date, Object time) {
    return 'Резервна копія: $name, створена $date о $time. Відновлення перенесе цю ідентичність на цей пристрій.';
  }

  @override
  String restoreItHoldsOfPhotos(Object mb) {
    return 'У ній $mb фото, голосових і файлів. Це може тривати кілька хвилин. Не закривай застосунок.';
  }

  @override
  String get restoreWhatFollows => 'Що перенесеться';

  @override
  String get restoreYourNameYourCode => 'Твоє ім’я, твій код і всі контакти.';

  @override
  String get restoreEveryConversationBackTo => 'Усі розмови, від самого початку.';

  @override
  String get restoreYourPhotosVoiceNotes => 'Твої фото, голосові та файли.';

  @override
  String restoreYourPhotosVoiceNotesCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Твої фото, голосові та файли · $countString.',
    );
    return '$_temp0';
  }

  @override
  String get restoreYourOnionAddressSo => 'Твоя onion-адреса, щоб ті, хто зв’язується з тобою напряму, і далі могли до тебе достукатися.';

  @override
  String get restoreAnythingSentToYou => 'Усе, що тобі надіслали, поки старий телефон був вимкнений, - протягом чотирнадцяти днів після надсилання.';

  @override
  String get restoreAnythingSentToYouDesk => 'Усе, що тобі надіслали, поки старий пристрій був вимкнений, - протягом чотирнадцяти днів після надсилання.';

  @override
  String get restoreYourSupporterBadgeIf => 'Твій значок прихильника, якщо він є.';

  @override
  String get restoreWhatDoesnT => 'Що не перенесеться';

  @override
  String get restoreTheOldPhoneStops => 'Старий телефон перестає отримувати повідомлення, щойно ти щось надішлеш звідси. Перше повідомлення, яке ти надішлеш з цього пристрою, - останнє, яке старий телефон ще зможе розібрати, а все, що дійде до нього після цього, там не прочитати, і тут воно на тебе теж не чекатиме.';

  @override
  String get restoreTheOldPhoneStopsDesk => 'Старий пристрій перестає отримувати повідомлення, щойно ти щось надішлеш звідси. Перше повідомлення, яке ти надішлеш з цього комп’ютера, - останнє, яке старий пристрій ще зможе розібрати, а все, що дійде до нього після цього, там не прочитати, і тут воно на тебе теж не чекатиме.';

  @override
  String get restoreIfThePhoneThis => 'Якщо телефон, з якого цей файл, ще використовується, перестань користуватися на ньому Kryfo, перш ніж продовжити. Два телефони на одному Kryfo гублять повідомлення на обох.';

  @override
  String get restoreIfThePhoneThisDesk => 'Якщо пристрій, з якого цей файл, ще використовується, перестань користуватися на ньому Kryfo, перш ніж продовжити. Два пристрої на одному Kryfo гублять повідомлення на обох.';

  @override
  String get restoreNotificationsNeedSettingUp => 'Сповіщення на цьому пристрої треба налаштувати заново.';

  @override
  String get restoreDeletedComeBack => 'Чати, видалені після створення цієї копії, повернуться разом із нею, і ці контакти можуть побачити, що ти знову налаштував(-ла) Kryfo.';

  @override
  String get restoreRoomsMayShow => 'Одноразові кімнати можуть кілька днів показувати вилучені повідомлення.';

  @override
  String get restoreMoveItHere => 'Перенести сюди';

  @override
  String get restoreNotNow => 'Не зараз';

  @override
  String get restoreRestore => 'Відновити';

  @override
  String get restoreFromABackupFile => 'З резервної копії';

  @override
  String get restoreABackupBringsBack => 'Резервна копія повертає твою ідентичність, контакти й повідомлення, які були на телефоні, коли створювали файл. Усього, що було сказано після цього, у ній немає.';

  @override
  String get restoreABackupBringsBackDesk => 'Резервна копія повертає твою ідентичність, контакти й повідомлення, які були на пристрої, коли створювали файл. Усього, що було сказано після цього, у ній немає.';

  @override
  String get restoreTheFile => 'Файл';

  @override
  String get restorePickTheBackupFile => 'Вибрати файл копії';

  @override
  String get restoreThePassphrase => 'Парольна фраза';

  @override
  String get restoreTheOneTheFile => 'Та, з якою створено файл';

  @override
  String get restoreWhatComesBack => 'Що повернеться';

  @override
  String get restoreChecking => 'Перевіряємо…';

  @override
  String get restoreCheckTheFile => 'Перевірити файл';

  @override
  String get restoreReleasingYourHandle => 'Звільняємо ім’я користувача…';

  @override
  String restoreMoving(Object progress) {
    return 'Переносимо… $progress';
  }

  @override
  String get restoreRestoring => 'Відновлюємо…';

  @override
  String get restoreNotThisOne => 'Не цей';

  @override
  String get restoreStopRestore => 'Зупинити відновлення';

  @override
  String get restoreDateUnknown => 'Дата невідома';

  @override
  String get restoreAnIdentity => 'Ідентичність';

  @override
  String get restoreMessagesSentOrReceived => 'Повідомлень, надісланих чи отриманих після цієї дати, у файлі немає.';

  @override
  String restoreGb(Object bytes) {
    return '$bytes ГБ';
  }

  @override
  String restoreMb(Object bytes) {
    return '$bytes МБ';
  }

  @override
  String get roomCreateCouldNotCreateThe => 'Не вдалося створити кімнату';

  @override
  String get roomCreateBurnerRoom => 'Одноразова кімната';

  @override
  String get roomCreateARoomThatEnds => 'Кімната, яка закінчується. Кожен заходить під ключем, створеним саме для неї, а коли вона закінчиться, ні на жодному телефоні нічого не лишиться.';

  @override
  String get roomCreateARoomThatEndsDesk => 'Кімната, яка закінчується. Кожен заходить під ключем, створеним саме для неї, а коли вона закінчиться, ні на жодному пристрої нічого не лишиться.';

  @override
  String get roomCreateRoomName => 'Назва кімнати';

  @override
  String get roomCreateEndsAfter => 'Закінчиться через';

  @override
  String get roomCreateMemberCap => 'Ліміт учасників';

  @override
  String roomCreateNoOnePastThe(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Не більше $countString учасника',
      many: 'Не більше $countString учасників',
      few: 'Не більше $countString учасників',
      one: 'Не більше $countString учасника',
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
      other: 'Вимкнено. Будь-хто з посиланням, максимум $countString',
    );
    return '$_temp0';
  }

  @override
  String roomCreateThisRoomAndEverything(Object expiryWords) {
    return 'Ця кімната і все, що в ній, зникне $expiryWords';
  }

  @override
  String get roomCreateCreating => 'Створення...';

  @override
  String get roomCreateCreateRoom => 'Створити кімнату';

  @override
  String get roomLinkSendTheRoomTo => 'Кому надіслати кімнату';

  @override
  String get roomLinkTheyWillKnowThis => 'Отримувач знатиме, що кімната від тебе. Усередині він - такий самий ключ, як усі інші.';

  @override
  String get roomLinkNoContactsYet => 'Ще немає контактів';

  @override
  String roomLinkEndsIn(Object time) {
    return 'Кінець через $time';
  }

  @override
  String get roomLinkAnyoneWithThisCan => 'Будь-хто з цим посиланням може приєднатися, доки кімната не закінчиться. Люди заходять під ключем, створеним для цієї кімнати, і не бачать нічого, що було надіслано до їхнього приходу.';

  @override
  String get roomLinkRoomLinkCopied => 'Посилання скопійовано';

  @override
  String get roomLinkSendToAContact => 'Надіслати контакту';

  @override
  String get roomLinkCopyRoomLink => 'Копіювати посилання';

  @override
  String get savedVoiceNote => 'Голосове';

  @override
  String get savedPhoto => 'Фото';

  @override
  String get savedSaved => 'Збережені';

  @override
  String get savedNothingSavedYet => 'Ще нічого не збережено';

  @override
  String get savedChatGone => 'Цього чату більше немає на цьому телефоні';

  @override
  String get savedChatGoneDesk => 'Цього чату більше немає на цьому комп’ютері';

  @override
  String get savedLongPressAnyMessage => 'Затисни будь-яке повідомлення й натисни «Зберегти», щоб воно було тут.';

  @override
  String get savedViewInChat => 'Показати в чаті';

  @override
  String get savedPhoto2 => 'Фото';

  @override
  String get scanThatSNotA => 'Це не QR Kryfo · наводь далі';

  @override
  String get scanScanAKryfoQr => 'Сканувати QR Kryfo';

  @override
  String get scanFlash => 'Спалах';

  @override
  String get scanPointAtAKryfo => 'Наведи на QR Kryfo · ніщо не залишає твій телефон';

  @override
  String get scanFromGallery => 'Вибрати з галереї';

  @override
  String get scanChoosePicture => 'Вибрати зображення';

  @override
  String get scanQrFound => 'QR-код знайдено';

  @override
  String get scanPictureNoCode => 'На цьому зображенні немає QR-коду. Спробуй інше';

  @override
  String get scanPictureNotKryfo => 'Це QR-код, але не від Kryfo';

  @override
  String get seenWhatWeCanSee => 'Що ми можемо бачити';

  @override
  String get seenEveryMessengerClaimsPrivacy => 'Ось список, за маршрутами, зокрема й слабкі місця. Натисни рядок, щоб дізнатися чому.';

  @override
  String get seenHonestAboutTheLast => 'Для останніх рядків і є блокування Kryfo, PIN для стирання та зашифроване сховище, і жоден інструмент не врятує від того, хто тримає в руках твій розблокований телефон. Повна модель загроз є в THREAT_MODEL.md у репозиторії, складена за LINDDUN. Код відкритий, тож усе це можна перевірити самому.';

  @override
  String get seenHonestAboutTheLastDesk => 'Для останніх рядків і є блокування Kryfo, PIN для стирання та зашифроване сховище, і жоден інструмент не врятує від того, хто сидить за твоїм розблокованим комп’ютером. Повна модель загроз є в THREAT_MODEL.md у репозиторії, складена за LINDDUN. Код відкритий, тож усе це можна перевірити самому.';

  @override
  String get seenHidden => 'Приховано';

  @override
  String get seenNever => 'Ніколи';

  @override
  String get seenOnDevice => 'На пристрої';

  @override
  String get seenYours => 'Твій ризик';

  @override
  String get seenUnaudited => 'Без аудиту';

  @override
  String get seenWhoYouTalkTo => 'З ким ти говориш';

  @override
  String get seenEachConversationGetsIts => 'Кожна розмова має власну адресу, виведену з обох ключів. Ретранслятор бачить не пов’язані між собою схованки, а не пару людей. У режимі «Швидкий» наші сервери бачать твою IP-адресу на схованках, якими ти користуєшся, а якщо обидва співрозмовники у «Швидкому», то й що дві IP-адреси ділять одну схованку.';

  @override
  String get seenWhatYouSay => 'Що ти кажеш';

  @override
  String get seenEndToEndEncrypted => 'Наскрізно зашифровано алгоритмом double ratchet від Signal, а потім ще раз запечатано в «подарункову обгортку» (gift wrap). Ми не можемо це прочитати.';

  @override
  String get seenYourIpAddress => 'Твоя IP-адреса';

  @override
  String get seenYourContactGraph => 'Твій граф контактів';

  @override
  String get seenKryfoDoesNotScan => 'Kryfo не сканує твої контакти. Тут немає номера телефону, який міг би витекти. У режимі «Швидкий» наші сервери могли б скласти його частину з того, які IP-адреси ділять схованки. Вони нічого про це не записують.';

  @override
  String get seenIntroducer => 'Посередник';

  @override
  String get seenWhenAContactIntroduces => 'Коли контакт знайомить тебе з кимось, він дізнається, що ви тепер на зв’язку. Більше ніхто. Ретранслятор бачить шифротекст, і жоден сервер ніколи не бачить графа.';

  @override
  String get seenTheScamShield => 'Захист від шахраїв';

  @override
  String get seenScamShieldRequestsOnly => 'Працює на твоєму телефоні за правилами, вбудованими в застосунок. Без мережі, без завантаження списків. Він читає лише запити від незнайомців, ніколи те, що тобі надсилає контакт чи група.';

  @override
  String get seenScamShieldRequestsOnlyDesk => 'Працює на твоєму комп’ютері за правилами, вбудованими в застосунок. Без мережі, без завантаження списків. Він читає лише запити від незнайомців, ніколи те, що тобі надсилає контакт чи група.';

  @override
  String get seenBurnerRooms => 'Одноразові кімнати';

  @override
  String get seenRoomKeys => 'Ключі кімнати';

  @override
  String get seenYouJoinARoom => 'Ти заходиш у кімнату під ключем, створеним для неї, тож люди всередині не дізнаються нічого, що працювало б деінде. Ті, хто приєднався пізніше, не отримують історії. Коли час спливає, ключі, повідомлення й медіа знищуються.';

  @override
  String get seenLinkPreviews => 'Прев’ю посилань';

  @override
  String get seenOverTor => 'Через Tor';

  @override
  String get seenAPreviewIsFetched => 'Прев’ю завантажує відправник, через Tor, і воно їде всередині зашифрованого повідомлення. Телефон отримувача не робить жодного запиту. Сайт дізнається лише, що хтось через Tor запросив сторінку, і більше нічого. Жодне зображення ніколи не завантажується, а посилання від незнайомця лишається звичайним текстом.';

  @override
  String get seenAPreviewIsFetchedDesk => 'Прев’ю завантажує відправник, через Tor, і воно їде всередині зашифрованого повідомлення. Пристрій отримувача не робить жодного запиту. Сайт дізнається лише, що хтось через Tor запросив сторінку, і більше нічого. Жодне зображення ніколи не завантажується, а посилання від незнайомця лишається звичайним текстом.';

  @override
  String get seenASeizedUnlockedPhone => 'Вилучений розблокований телефон';

  @override
  String get seenASeizedUnlockedPhoneDesk => 'Вилучений розблокований комп’ютер';

  @override
  String get seenIfSomeoneHoldsYour => 'Якщо хтось тримає твій телефон розблокованим, він читає твої повідомлення. Блокування Kryfo, PIN для стирання і зашифроване сховище допомагають до цього моменту, а не після.';

  @override
  String get seenIfSomeoneHoldsYourDesk => 'Якщо хтось сидить за твоїм розблокованим комп’ютером, він читає твої повідомлення. Блокування Kryfo, PIN для стирання і зашифроване сховище допомагають до цього моменту, а не після.';

  @override
  String get seenTheCryptoItself => 'Сама криптографія';

  @override
  String get seenTheRatchetAndStorage => 'Шар ratchet-шифрування і шар сховища стандартні. Шар, що їх поєднує, наш, і ніхто незалежний його не перевіряв. Це альфа-версія.';

  @override
  String get seenFast => 'Швидкий';

  @override
  String get settingsWipeKryfo => 'Стерти Kryfo?';

  @override
  String get settingsIdentityMessagesContactsAnd => 'Ідентичність, повідомлення, контакти й налаштування на цьому телефоні. Зникнуть назавжди, якщо в тебе немає резервної копії.';

  @override
  String get settingsIdentityMessagesContactsAndDesk => 'Ідентичність, повідомлення, контакти й налаштування на цьому комп’ютері. Зникнуть назавжди, якщо в тебе немає резервної копії.';

  @override
  String get commonContinue => 'Продовжити';

  @override
  String settingsTypeWipeToConfirm(Object word) {
    return 'Введи «$word», щоб підтвердити';
  }

  @override
  String get settingsTheLastStepNothing => 'Останній крок. Після нього нічого не лишиться.';

  @override
  String get settingsWipeWord => 'стерти';

  @override
  String get settingsWipeKryfo2 => 'Стерти Kryfo';

  @override
  String get settingsYourProtections => 'Твій захист';

  @override
  String get settingsTorRouting => 'Маршрутизація Tor';

  @override
  String get settingsOffFastMode => 'Вимкнено · швидкий режим';

  @override
  String get settingsAppLock => 'Блокування Kryfo';

  @override
  String get settingsCoverTraffic => 'Легкий маскувальний трафік';

  @override
  String get settingsCoverTrafficLine => 'Надсилає невеликі порожні повідомлення до вашої власної скриньки, поки ви користуєтеся Kryfo.';

  @override
  String get settingsBlockedByAndroid => 'Блокує Android';

  @override
  String get settingsSpeedPrivacy => 'Швидкість і приватність';

  @override
  String get settingsFast => 'Швидкий';

  @override
  String get settingsOnion3Hops => 'Onion · 3 вузли';

  @override
  String settingsPreviewHidden(Object deliveryModeName) {
    return '$deliveryModeName · текст приховано';
  }

  @override
  String settingsPreviewShown(Object deliveryModeName) {
    return '$deliveryModeName · текст видно';
  }

  @override
  String get settingsRunInBackground => 'Робота у фоні';

  @override
  String get settingsSoMessagesArrive => 'Щоб повідомлення приходили';

  @override
  String get settingsTransport => 'Транспорт';

  @override
  String get settingsWhatTheNetworkIs => 'Що відбувається з мережею';

  @override
  String get settingsBlocked => 'Заблоковані';

  @override
  String get settingsAcceptIntroductions => 'Приймати знайомства';

  @override
  String get settingsFriendsCanIntroduceYou => 'Друзі можуть знайомити тебе зі своїми';

  @override
  String get settingsScamShield => 'Захист від шахраїв';

  @override
  String get settingsScamShieldHint => 'Перевірка лише на твоєму телефоні, нічого не залишає його';

  @override
  String get settingsScamShieldHintDesk => 'Перевірка лише на твоєму комп’ютері, нічого не залишає його';

  @override
  String get typingNow => 'Друкує';

  @override
  String get recordingVoiceNow => 'Записує голосове повідомлення';

  @override
  String get recordingVoiceShort => 'Записує';

  @override
  String get settingsTypingIndicator => 'Індикатор набору';

  @override
  String get settingsTypingIndicatorHint => 'Ви обоє бачите, коли співрозмовник друкує або записує голосове повідомлення. Це йде до нього напряму через Tor, ніколи через ретранслятор.';

  @override
  String get settingsTypingOnionOnly => 'Доступно в режимі «Приватний»';

  @override
  String get settingsTypingBridgesOff => 'Вимкнено, поки використовуються мости: той, хто стежить за вашим з’єднанням, міг би зіставити сигнали набору. Увімкнеться саме, коли мости вимкнено.';

  @override
  String get contactTypingPhoneOnly => 'Набір тексту видно лише на телефоні.';

  @override
  String get settingsLightTheme => 'Світла тема';

  @override
  String get settingsSameProtectionBrighter => 'Той самий захист, але світліше';

  @override
  String get settingsAppearance => 'Вигляд';

  @override
  String get settingsAccentColour => 'Колір акценту';

  @override
  String get settingsColoursAndWallpaper => 'Кольори й фон';

  @override
  String get settingsAppLock2 => 'Блокування Kryfo';

  @override
  String get settingsYourPinAndA => 'Твій PIN-код і додатковий захист';

  @override
  String get settingsPinWipePin => 'PIN · PIN для стирання';

  @override
  String get settingsBackUpIdentity => 'Копія ідентичності';

  @override
  String get settingsEncryptedFile => 'Зашифрований файл';

  @override
  String get settingsRestoreFromBackup => 'Відновити з копії';

  @override
  String get settingsReplaceCurrent => 'Замінює поточну';

  @override
  String get settingsWhyKryfo => 'Чому Kryfo';

  @override
  String get settingsHowItProtectsYou => 'Як він тебе захищає';

  @override
  String get settingsResetMyInviteLink => 'Скинути моє посилання';

  @override
  String get settingsOldLinksAndCodes => 'Старі посилання й коди перестануть працювати для всіх';

  @override
  String get settingsResetInviteLink => 'Скинути посилання?';

  @override
  String get settingsAnyoneWithAnOld => 'Будь-хто зі старим кодом чи посиланням більше не зможе з тобою зв’язатися жодним маршрутом. Тим, у кого воно є, але хто ним ніколи не користувався, знадобиться від тебе нове. Контакти, чати й історія залишаються.';

  @override
  String get settingsReset => 'Скинути';

  @override
  String get settingsInviteResetShareThe => 'Запрошення скинуто · поділися новим кодом';

  @override
  String get settingsWhatWeCanSee => 'Що ми можемо бачити';

  @override
  String get settingsTheHonestList => 'Чесний список';

  @override
  String get settingsVersion => 'Версія';

  @override
  String get settingsReportAnIssue => 'Повідомити про проблему';

  @override
  String get settingsReportInKryfo => 'Написати в Kryfo';

  @override
  String get settingsReportInKryfoSub => 'Чат із Marios. Можна писати анонімно.';

  @override
  String get settingsReportByEmail => 'Надіслати лист';

  @override
  String get settingsReportByEmailSub => 'gnosiworks@proton.me, з поштового застосунку';

  @override
  String get settingsBugOrSecurityFlaw => 'Помилка чи вразливість';

  @override
  String get settingsOpenSource => 'Відкритий код';

  @override
  String get settingsLinkCopied => 'Посилання скопійовано';

  @override
  String get settingsTheOfflineMapIn => 'Офлайн-мапу в «Інструментах» намальовано за даними Natural Earth (суспільне надбання). Назви міст - з GeoNames, geonames.org, за ліцензією CC BY 4.0.';

  @override
  String get settingsNotIndependentlyAuditedPre => 'Незалежного аудиту не було. Альфа-версія — добре для тестування, але ще не для випадків, коли на кону багато.';

  @override
  String get settingsFollowTitle => 'Стежити за GnosiWorks (розробник)';

  @override
  String get settingsFollowBrowserNote => 'Відкриється в браузері, поза Kryfo.';

  @override
  String get settingsFollowOpen => 'Відкрити';

  @override
  String settingsFollowOn(Object name) {
    return 'Стежити в $name, поза Kryfo';
  }

  @override
  String get settingsDangerZone => 'Небезпечна зона';

  @override
  String get settingsWipeKryfoFromThis => 'Стерти Kryfo з цього телефону';

  @override
  String get settingsWipeKryfoFromThisDesk => 'Стерти Kryfo з цього комп’ютера';

  @override
  String get toolsMoreTools => 'Ще інструменти';

  @override
  String get toolsMakeAPrivateQr => 'Створити приватний QR-код';

  @override
  String get toolsLinksWiFiContacts => 'Посилання, Wi-Fi, контакти та інше. Створюється офлайн';

  @override
  String get toolsLockAFile => 'Замкнути файл';

  @override
  String get toolsWithAPasswordOpens => 'Паролем. Відкривається будь-де за допомогою age';

  @override
  String get toolsOpenALockedFile => 'Відкрити замкнений файл';

  @override
  String get toolsAnyAgeFileSomeone => 'Будь-який файл .age, який тобі надіслали';

  @override
  String get toolsWorksOfflineNoContacts => 'Працює офлайн · контакти не потрібні';

  @override
  String get toolsUsefulFrom => 'Корисні з';

  @override
  String get toolsTheFirstMinute => 'першої хвилини.';

  @override
  String get toolsEverythingHereHappensOn => 'Усе тут відбувається на цьому телефоні. Нічого не вивантажується, і нікому іншому не треба мати Kryfo.';

  @override
  String get toolsEverythingHereHappensOnDesk => 'Усе тут відбувається на цьому комп’ютері. Нічого не вивантажується, і нікому іншому не треба мати Kryfo.';

  @override
  String get toolsPhotoCleaner => 'Очищення фото';

  @override
  String get toolsRemovesHiddenInfo => 'Видаляє приховані дані (метадані): місце, час і модель телефону';

  @override
  String get toolsPickAPhotoAnd => 'Вибери фото чи відео, щоб побачити, що воно видає, а потім прибери все одним дотиком. Можна й поділитися ним із Kryfo з галереї.';

  @override
  String get toolsPickAPhotoAndDesk => 'Вибери фото чи відео, щоб побачити, що воно видає, а потім прибери все одним клацанням. Його можна й перетягнути сюди або вставити.';

  @override
  String get toolsPickAPhoto => 'Вибрати фото';

  @override
  String get toolsVideo => 'Відео';

  @override
  String get transportTransport => 'Транспорт';

  @override
  String get transportNothingHereLeavesThe => 'Ніщо звідси не залишає телефон. Це той самий стан, за яким рушій вирішує, що робити.';

  @override
  String get transportNothingHereLeavesTheDesk => 'Ніщо звідси не залишає комп’ютер. Це той самий стан, за яким рушій вирішує, що робити.';

  @override
  String get transportStayingAlive => 'Підтримка зв’язку';

  @override
  String get transportCanSend => 'Може надсилати';

  @override
  String get commonYes => 'Так';

  @override
  String get transportNotYet => 'Ще ні';

  @override
  String get transportOnline => 'Онлайн';

  @override
  String get transportOffline => 'Офлайн';

  @override
  String get transportQueuedToSend => 'У черзі на надсилання';

  @override
  String get transportOnionPublished => 'Onion опубліковано';

  @override
  String transportYes(Object uploads) {
    return 'Так ($uploads)';
  }

  @override
  String transportTryingS(Object pubFor) {
    return 'Спроба $pubFor с';
  }

  @override
  String transportBenchedS(Object r) {
    return 'На паузі $r с';
  }

  @override
  String transportFails(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString збою',
      many: '$countString збоїв',
      few: '$countString збої',
      one: '$countString збій',
    );
    return '$_temp0';
  }

  @override
  String get transportOk => 'ОК';

  @override
  String get transportRelaySubscriptions => 'Підписки на ретранслятори';

  @override
  String get transportLastSent => 'Надіслано';

  @override
  String get transportNever => 'Ніколи';

  @override
  String transportSAgo(Object sx) {
    return '$sx с тому';
  }

  @override
  String get transportLastReceived => 'Отримано';

  @override
  String transportSAgo2(Object rx) {
    return '$rx с тому';
  }

  @override
  String get transportWithNoContactsThe => 'Без контактів застосунок не підписується на жодну адресу ретранслятора, тож жодне повідомлення не може до тебе дійти. Відскануй когось, щоб це виправити.';

  @override
  String get transportWithNoContactsTheDesk => 'Без контактів застосунок не підписується на жодну адресу ретранслятора, тож жодне повідомлення не може до тебе дійти. Додай когось, щоб це виправити.';

  @override
  String get transportSendAnythingWaitingNow => 'Надіслати все з черги зараз';

  @override
  String get transportSending => 'Надсилаємо…';

  @override
  String get transportNothingLeftWaiting => 'Більше нічого не чекає';

  @override
  String transportStillWaiting(Object count) {
    return 'Ще чекає: $count';
  }

  @override
  String get transportOff => 'Вимкнено';

  @override
  String get transportStarting => 'Запускається';

  @override
  String get transportBootstrapped => 'Запущено';

  @override
  String get transportPublishingAddress => 'Публікуємо адресу';

  @override
  String get transportReachable => 'Досяжний';

  @override
  String get transportOurRelayOnion => 'Наш ретранслятор (onion)';

  @override
  String get transportNever2 => 'ніколи';

  @override
  String get transportJustNow => 'Щойно';

  @override
  String transportMAgo(Object inMinutes) {
    return '$inMinutes хв тому';
  }

  @override
  String transportHAgo(Object inHours) {
    return '$inHours год тому';
  }

  @override
  String transportDAgo(Object inDays) {
    return '$inDays дн тому';
  }

  @override
  String transportM(Object inMinutes) {
    return '$inMinutes хв';
  }

  @override
  String transportHM(Object inHours, Object d) {
    return '$inHours год $d хв';
  }

  @override
  String transportD(Object inDays) {
    return '$inDays дн';
  }

  @override
  String transportMb(Object b) {
    return '$b МБ';
  }

  @override
  String get transportYesCheckedJustNow => 'Так · перевірено щойно';

  @override
  String transportNoLast(Object ago) {
    return 'Ні · востаннє $ago';
  }

  @override
  String get transportLastMessageIn => 'Останнє вхідне';

  @override
  String get transportBatteryExemption => 'Виняток для батареї';

  @override
  String get transportUnknown => 'Невідомо';

  @override
  String get transportExempt => 'Є виняток';

  @override
  String get transportNotExemptTapTo => 'Без винятку · виправити';

  @override
  String get transportProcessUp => 'Процес працює';

  @override
  String get transportLastStop => 'Остання зупинка';

  @override
  String get transportStopKilled => 'Примусово завершено системою';

  @override
  String get transportStopLowMemory => 'Мало пам’яті';

  @override
  String get transportStopCrashed => 'Збій';

  @override
  String get transportStopNotResponding => 'Не відповідав';

  @override
  String get transportStopByYou => 'Зупинено вами';

  @override
  String get transportStopByPhone => 'Зупинено телефоном';

  @override
  String get transportStopBySecurityApp => 'Зупинено застосунком безпеки';

  @override
  String get transportStopUpdated => 'Оновлено';

  @override
  String get transportStopBySystem => 'Зупинено системою';

  @override
  String get transportStopTooMuch => 'Забагато ресурсів';

  @override
  String get transportStopPermission => 'Дозвіл змінено';

  @override
  String get transportStopClosedItself => 'Закрився сам';

  @override
  String get transportStopOther => 'Зупинено';

  @override
  String transportEngine(Object mb, Object mb2) {
    return '$mb · рушій $mb2';
  }

  @override
  String get transportLastRelayArrival => 'Останнє від ретранслятора';

  @override
  String get transportLastCheckIn => 'Остання перевірка';

  @override
  String get transportNoneYet => 'Ще жодної';

  @override
  String get transportLastTorReconnect => 'Останнє перепідключення Tor';

  @override
  String get transportCatchUpByRelay => 'Наздоганяння';

  @override
  String get transportControlPort => 'Порт керування';

  @override
  String get transportReconnects => 'Перепідключення';

  @override
  String get transportWhyNetwork => 'Зміна мережі';

  @override
  String get transportWhyHand => 'Вручну';

  @override
  String get transportWhyRelays => 'Жоден ретранслятор не відповів';

  @override
  String get transportWhyStall => 'Запуск застряг';

  @override
  String get transportWhyTorOff => 'Tor був вимкнений';

  @override
  String get transportWhyDialer => '3 хвилини без ретрансляторів';

  @override
  String get transportWhyOnion => 'Знову на Onion';

  @override
  String get transportWhyBridges => 'Зміна мостів';

  @override
  String get transportWhyAuto => 'Авто';

  @override
  String get transportWhyOffline => 'Немає мережі';

  @override
  String get transportWhyCircuits => 'Нові ланцюжки';

  @override
  String get transportWhyOther => 'Інше';

  @override
  String transportDialsTimeouts(int dials, int timeouts) {
    final intl.NumberFormat dialsNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String dialsString = dialsNumberFormat.format(dials);
    final intl.NumberFormat timeoutsNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String timeoutsString = timeoutsNumberFormat.format(timeouts);

    String _temp0 = intl.Intl.pluralLogic(
      dials,
      locale: localeName,
      other: '$dialsString спроби',
      many: '$dialsString спроб',
      few: '$dialsString спроби',
      one: '$dialsString спроба',
    );
    String _temp1 = intl.Intl.pluralLogic(
      timeouts,
      locale: localeName,
      other: '$timeoutsString тайм-ауту',
      many: '$timeoutsString тайм-аутів',
      few: '$timeoutsString тайм-аути',
      one: '$timeoutsString тайм-аут',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get transportJobRuns => 'Запуски завдання';

  @override
  String transportLast(Object jobRuns, Object ago) {
    return '$jobRuns · востаннє $ago';
  }

  @override
  String get transportQuietStretches => 'Періоди тиші';

  @override
  String get transportNone => 'Немає';

  @override
  String get transportClearThisRecord => 'Очистити цей запис';

  @override
  String get transportNothingYetThisProcess => 'Поки нічого в цьому процесі';

  @override
  String transportM2(Object mins) {
    return '$mins хв';
  }

  @override
  String transportHM2(Object mins, Object mins2) {
    return '$mins год $mins2 хв';
  }

  @override
  String transportTo(Object t, Object t2) {
    return 'з $t до $t2';
  }

  @override
  String vouchersVouchedBy(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString рекомендують',
      many: '$countString рекомендують',
      few: '$countString рекомендують',
      one: '$countString рекомендує',
    );
    return '$_temp0';
  }

  @override
  String get wallpaperAtmosphere => 'Атмосфера';

  @override
  String get wallpaperJustForYouThey => 'Лише для тебе. Співрозмовник бачить свій.';

  @override
  String get wallpaperYourPhoto => 'Твоє фото';

  @override
  String get wallpaperDefault => 'Типовий';

  @override
  String get wallpaperDim => 'Затемнити фон';

  @override
  String get wallpaperNotSet => 'Фон не встановлено. Спробуй ще раз.';

  @override
  String get wallpaperFromYourPhotos => 'З твоїх фото';

  @override
  String get wallpaperKeepIt => 'Залишити';

  @override
  String get whyKryfoWhyKryfo => 'Чому Kryfo';

  @override
  String get whyKryfoKryfoKreeFoGreek => 'Kryfo · КРІ-фо · грецькою «прихований».\nТихе місце для розмов, створене так, щоб ніхто не стежив.';

  @override
  String get whyKryfoRoutedThroughTor => 'Маршрут через Tor';

  @override
  String get whyKryfoByDefaultEveryMessage => 'За замовчуванням кожне повідомлення йде через Tor, ланцюжок ретрансляторів. Ніхто, ні ми, ні твоя мережа, не може бачити, з ким ти говориш і де ти.';

  @override
  String get whyKryfoEndToEndEncrypted => 'Наскрізне шифрування';

  @override
  String get whyKryfoMessagesAreSealedWith => 'Повідомлення запечатані ключами, які є лише в тебе і в того, з ким ти говориш. Ми не можемо їх прочитати.';

  @override
  String get whyKryfoNoServersHoldingYour => 'Жодних серверів, що тримають твоє життя';

  @override
  String get whyKryfoNoAccountNoPhone => 'Без облікового запису, без номера телефону, без центрального сервера, що зберігає твої чати. Вони живуть на цьому телефоні, зашифровані у сховищі.';

  @override
  String get whyKryfoNoAccountNoPhoneDesk => 'Без облікового запису, без номера телефону, без центрального сервера, що зберігає твої чати. Вони живуть на цьому комп’ютері, зашифровані у сховищі.';

  @override
  String get whyKryfoNothingLeaks => 'Нічого не витікає';

  @override
  String get whyKryfoNoReceiptsTyping => 'Жодних звітів про прочитання, список контактів нікуди не вивантажується. Те, що ви друкуєте, бачить лише той, кому ви пишете, і лише напряму через Tor, ніколи через сервер. З більшості застосунків витікають метадані. Kryfo створено так, щоб цього не було.';

  @override
  String get whyKryfoVerifyItIsReally => 'Перевір, що це справді та людина';

  @override
  String get whyKryfoCompareASafetyNumber => 'Звір номер безпеки особисто або каналом, якому довіряєш, щоб знати, що ніхто не видає себе за твій контакт.';

  @override
  String get whyKryfoTheHonestPart => 'Чесно кажучи';

  @override
  String get whyKryfoKryfoIsPreAlpha => 'Kryfo — альфа-версія, і аудиту ще не було. Криптографія справжня, але жоден сторонній експерт її ще не перевіряв, тож поки не покладайся на нього, якщо від цього залежить твоя безпека.';

  @override
  String get cleanerLocation => 'Місцезнаходження';

  @override
  String get cleanerAlreadyBlankedByAndroid => 'уже очищено самим Android';

  @override
  String get cleanerPhoneModel => 'Модель телефону';

  @override
  String get cleanerTimeTaken => 'Час зйомки';

  @override
  String get cleanerSerialNumber => 'Серійний номер';

  @override
  String get cleanerOwnerName => 'Ім’я власника';

  @override
  String get cleanerHiddenThumbnail => 'Прихована мініатюра';

  @override
  String get cleanerContentCredentials => 'Дані про походження';

  @override
  String get cleanerHdrLayer => 'HDR-шар';

  @override
  String get cleanerDataAfterThePicture => 'Дані після зображення';

  @override
  String cleaner1OtherField(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ще $countString поля',
      many: 'ще $countString полів',
      few: 'ще $countString поля',
      one: 'ще $countString поле',
    );
    return '$_temp0';
  }

  @override
  String get lockWordsFourRandomWordsBeat => 'Чотири випадкові слова кращі за одне хитре.';

  @override
  String lockWordsTooShortAtLeast(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Закороткий. Щонайменше $countString символу.',
      many: 'Закороткий. Щонайменше $countString символів.',
      few: 'Закороткий. Щонайменше $countString символи.',
      one: 'Закороткий. Щонайменше $countString символ.',
    );
    return '$_temp0';
  }

  @override
  String get lockWordsWeakWhoeverGetsThe => 'Слабкий. Той, хто отримає файл, може вгадувати так швидко, як захоче.';

  @override
  String get lockWordsFairLongerIsStronger => 'Непоганий. Довший - надійніший.';

  @override
  String get lockWordsStrongFourRandomWords => 'Надійний. Чотири випадкові слова кращі за одне хитре.';

  @override
  String photoStoryKm(Object m) {
    return '$m км';
  }

  @override
  String photoStory1Metre(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString метра',
      many: '$countString метрів',
      few: '$countString метрів',
      one: '$countString метра',
    );
    return '$_temp0';
  }

  @override
  String get photoStoryFarFromAnyTown => 'Далеко від будь-якого міста';

  @override
  String photoStoryNear(Object where) {
    return 'Поблизу $where';
  }

  @override
  String photoStoryAboutKmFrom(Object near, Object where) {
    return 'Приблизно $near км від $where';
  }

  @override
  String photoStoryS(Object s) {
    return '$s с';
  }

  @override
  String photoStory1S(Object s) {
    return '1/$s с';
  }

  @override
  String get photoStoryNotAKindKryfo => 'Kryfo не вміє читати файли такого типу.';

  @override
  String get photoStorySoItWillNot => 'Тож вгадувати не буде.';

  @override
  String get photoStoryThisFileIsDamaged => 'Цей файл пошкоджений або обрізаний.';

  @override
  String get photoStoryKryfoCouldNotRead => 'Kryfo не зміг дочитати його до кінця.';

  @override
  String get photoStoryWhereItWasRecorded => 'Де записано';

  @override
  String get photoStoryWhereItWasTaken => 'Де знято';

  @override
  String photoStoryLocation(Object coordsLine) {
    return 'Місцезнаходження: $coordsLine';
  }

  @override
  String photoStoryHeightAboveTheSea(Object fix) {
    return 'Висота над рівнем моря: $fix м';
  }

  @override
  String get photoStoryLocationHiddenByAndroid => 'Місцезнаходження приховав Android';

  @override
  String get photoStoryAndroidBlanksItWhen => 'Android очищає його, коли фото вибирають у такий спосіб. Якщо поділитися ним із Kryfo з галереї, воно часто зберігається. У фото в галереї воно може досі бути.';

  @override
  String get photoStoryLocationBlankedByAndroid => 'Місцезнаходження: Android очистив його ще до Kryfo';

  @override
  String photoStoryF(Object r) {
    return 'f/$r';
  }

  @override
  String get photoStoryWhatTookIt => 'Чим знято';

  @override
  String photoStoryPhoneOrCamera(Object phone) {
    return 'Телефон чи камера: $phone';
  }

  @override
  String get photoStoryWhenItWasRecorded => 'Коли записано';

  @override
  String get photoStoryToTheSecondWith => 'До секунди, з часовим поясом';

  @override
  String get photoStoryToTheSecond => 'До секунди';

  @override
  String photoStoryTime(Object dateFormat) {
    return 'Час: $dateFormat';
  }

  @override
  String get photoStoryLens => 'Об’єктив';

  @override
  String photoStoryLens2(Object lens) {
    return 'Об’єктив: $lens';
  }

  @override
  String get photoStorySoftware => 'Програма';

  @override
  String photoStorySoftware2(Object software) {
    return 'Програма: $software';
  }

  @override
  String get photoStorySerialNumber => 'Серійний номер';

  @override
  String photoStorySerialNumber2(Object serial) {
    return 'Серійний номер: $serial';
  }

  @override
  String get photoStoryOwnerName => 'Ім’я власника';

  @override
  String photoStoryOwner(Object r) {
    return 'Власник: $r';
  }

  @override
  String get photoStoryHiddenThumbnail => 'Прихована мініатюра';

  @override
  String get photoStoryASmallCopyOf => 'Маленька копія зображення всередині файлу. Вона може показати те, що прибрало кадрування';

  @override
  String get photoStoryMakerNotes => 'Нотатки виробника';

  @override
  String get photoStoryMakerNotesABlock => 'Нотатки виробника: блок, який може прочитати лише виробник';

  @override
  String get photoStoryEditingHistory => 'Історія редагування';

  @override
  String get photoStoryXmpEditingHistoryAnd => 'XMP: історія редагування й теги';

  @override
  String get photoStoryCaptions => 'Підписи';

  @override
  String get photoStoryIptcCaptionsAndCredits => 'IPTC: підписи й авторство';

  @override
  String get photoStoryComment => 'Коментар';

  @override
  String get photoStoryAWrittenComment => 'Текстовий коментар';

  @override
  String get photoStoryContentCredentials => 'Дані про походження';

  @override
  String get photoStorySecondPicture => 'Друге зображення';

  @override
  String get photoStoryASecondPictureInside => 'Друге зображення всередині файлу';

  @override
  String get photoStoryMotionVideo => 'Відео руху';

  @override
  String get photoStoryAShortVideoInside => 'Коротке відео всередині файлу';

  @override
  String get photoStorySaveTime => 'Час збереження';

  @override
  String get photoStoryTheTimeItWas => 'Коли його востаннє зберігали';

  @override
  String get photoStoryTimeStamps => 'Мітки часу';

  @override
  String get photoStoryCreationTimeStamps => 'Мітки часу створення';

  @override
  String get photoStoryDataAfterThePicture => 'Дані після зображення';

  @override
  String photoStoryDataAfterTheEnd(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Дані після кінця зображення: $countString байта',
      many: 'Дані після кінця зображення: $countString байтів',
      few: 'Дані після кінця зображення: $countString байти',
      one: 'Дані після кінця зображення: $countString байт',
    );
    return '$_temp0';
  }

  @override
  String photoStoryTextField(Object k) {
    return 'Текстове поле: $k';
  }

  @override
  String photoStoryVideoTag(Object k) {
    return 'Тег відео: $k';
  }

  @override
  String photoStoryAlso(Object k) {
    return 'Також: $k';
  }

  @override
  String photoStoryCameraSettingsFlashFocus(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString налаштування камери (спалах, фокус, експозиція)',
      many: '$countString налаштувань камери (спалах, фокус, експозиція)',
      few: '$countString налаштування камери (спалах, фокус, експозиція)',
      one: '$countString налаштування камери (спалах, фокус, експозиція)',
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
      other: 'ще $countString поля',
      many: 'ще $countString полів',
      few: 'ще $countString поля',
      one: 'ще $countString поле',
    );
    return '$_temp0';
  }

  @override
  String get photoStoryCameraSettings => 'Налаштування камери';

  @override
  String photoStoryAccurateToAbout(Object metres) {
    return 'З точністю приблизно до $metres.';
  }

  @override
  String get photoStoryEnoughToFindThe => 'Досить, щоб знайти двері.';

  @override
  String get photoStoryEnoughToFindTheStreet => 'Досить, щоб знайти вулицю.';

  @override
  String get photoStoryEnoughToFindTheArea => 'Досить, щоб знайти район.';

  @override
  String get photoStoryItKnowsWhereYou => 'Воно знає, де це знято.';

  @override
  String get photoStoryDownToTheBuilding => 'Аж до будинку.';

  @override
  String get photoStoryAndroidHidTheLocation => 'Android приховав місцезнаходження.';

  @override
  String get photoStoryTheOriginalMayStill => 'В оригіналі воно ще може бути.';

  @override
  String get photoStoryNoLocationInThis => 'Тут немає місцезнаходження.';

  @override
  String get photoStoryItStillSaysPlenty => 'Та все одно каже чимало.';

  @override
  String get photoStoryThisOneKnowsNothing => 'Це фото нічого не знає.';

  @override
  String get photoStoryNothingToRemove => 'Нічого прибирати.';

  @override
  String get qrPayloadOpensALink => 'ВІДКРИВАЄ ПОСИЛАННЯ';

  @override
  String qrPayloadOpens(Object host) {
    return 'ВІДКРИВАЄ $host';
  }

  @override
  String get qrPayloadShowsANote => 'ПОКАЗУЄ НОТАТКУ';

  @override
  String get qrPayloadScanToJoin => 'СКАНУЙ І ПІДКЛЮЧАЙСЯ';

  @override
  String qrPayloadScanToJoin2(Object oneLine) {
    return 'СКАНУЙ І ПІДКЛЮЧАЙСЯ · $oneLine';
  }

  @override
  String get qrPayloadANetworkNameIs => 'Назва мережі - щонайбільше 32 символи.';

  @override
  String get qrPayloadAWiFiPassword => 'Пароль Wi-Fi має щонайменше 8 символів.';

  @override
  String get qrPayloadSavesAContact => 'ЗБЕРІГАЄ КОНТАКТ';

  @override
  String get qrPayloadWritesAnEmail => 'ПИШЕ ЛИСТ';

  @override
  String get qrPayloadThatDoesNotLook => 'Це не схоже на адресу ел. пошти.';

  @override
  String get qrPayloadCallsANumber => 'ТЕЛЕФОНУЄ НА НОМЕР';

  @override
  String get qrPayloadWritesAText => 'ПИШЕ SMS';

  @override
  String get qrPayloadOpensAMap => 'ВІДКРИВАЄ МАПУ';

  @override
  String get qrPayloadLatitudeRunsFrom90 => 'Широта - від -90 до 90, довгота - від -180 до 180.';

  @override
  String get qrPayloadPayThisAddress => 'ОПЛАТА НА ЦЮ АДРЕСУ';

  @override
  String get qrPayloadABitcoinAddressIs => 'Адреса bitcoin містить лише літери й цифри.';

  @override
  String get qrPayloadTheAmountIsIn => 'Сума - в BTC, до 8 знаків після коми.';

  @override
  String vouchTextAnd(Object names, Object names2) {
    return '$names і $names2';
  }

  @override
  String vouchTextAndOtherYouKnow(Object names, Object names2, int rest) {
    final intl.NumberFormat restNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String restString = restNumberFormat.format(rest);

    String _temp0 = intl.Intl.pluralLogic(
      rest,
      locale: localeName,
      other: '$restString твого знайомого',
      many: '$restString твоїх знайомих',
      few: '$restString твої знайомі',
      one: '$restString твій знайомий',
    );
    return '$names, $names2 і ще $_temp0';
  }

  @override
  String vouchTextVouchedBy(Object vouchNames) {
    return 'Рекомендації: $vouchNames';
  }

  @override
  String vouchTextIntroducedBy(Object vouchNames) {
    return 'Познайомили через $vouchNames';
  }

  @override
  String vouchTextThisSharesSAddress(Object a, Object b) {
    return 'Контакт $b отримає адресу контакту $a';
  }

  @override
  String get bootFailedKryfoCouldNotStart => 'Kryfo не зміг запуститися';

  @override
  String get bootFailedThisIsAFault => 'Це збій на цьому пристрої, а не в мережі. Tor тут ні до чого.';

  @override
  String get bootFailedKeysDidNotAnswer => 'Сховище ключів телефона перестало відповідати. Зазвичай допомагає закрити й знову відкрити Kryfo.';

  @override
  String get bootFailedKeysDidNotAnswerDesk => 'Сховище ключів цього комп’ютера перестало відповідати. Зазвичай допомагає закрити й знову відкрити Kryfo.';

  @override
  String get bootFailedCloseAndReopen => 'Закрити й знову відкрити Kryfo';

  @override
  String get bootFailedStillStuck => 'Якщо повторна спроба не допомагає';

  @override
  String get bootFailedRestoreBackup => 'Відновити з копії';

  @override
  String get bootFailedStartFresh => 'Почати заново';

  @override
  String get bootFailedStartFreshTitle => 'Почати заново?';

  @override
  String get bootFailedStartFreshLine => 'Це зітре все, що Kryfo зберігає на цьому телефоні: чати, контакти, медіа, приховані чати й твої три слова. Файл резервної копії, збережений деінде, не постраждає.';

  @override
  String get bootFailedStartFreshLineDesk => 'Це зітре все, що Kryfo зберігає на цьому комп’ютері: чати, контакти, медіа, приховані чати й твої три слова. Файл резервної копії, збережений деінде, не постраждає.';

  @override
  String get bootFailedStartFreshNext => 'Продовжити';

  @override
  String get bootFailedStartFreshSure => 'Стерти все на цьому телефоні?';

  @override
  String get bootFailedStartFreshSureDesk => 'Стерти все на цьому комп’ютері?';

  @override
  String get bootFailedStartFreshSureLine => 'Це не можна скасувати. Kryfo закриється й відкриється як після нового встановлення.';

  @override
  String get bootFailedStartFreshYes => 'Стерти й почати заново';

  @override
  String get kryfoLinkTextThatLinkIsNot => 'Це посилання Kryfo не може прочитати';

  @override
  String kryfoLinkTextAdd(Object who) {
    return 'Додати $who?';
  }

  @override
  String kryfoLinkTextThisIsAnInvite(Object who) {
    return 'Це запрошення до розмови: $who. Додавай, лише якщо знаєш, звідки взялося посилання.';
  }

  @override
  String get kryfoLinkTextAddThem => 'Додати';

  @override
  String get kryfoLinkTextNotNow => 'Не зараз';

  @override
  String kryfoLinkTextYouAlreadyHave(Object who) {
    return '$who вже є у твоїх чатах';
  }

  @override
  String kryfoLinkTextSomeoneElse(Object who) {
    return 'У твоїх чатах під іменем $who записана інша людина. Це посилання від когось іншого. Додавай, лише якщо знаєш, звідки воно.';
  }

  @override
  String kryfoLinkTextJoin(Object roomName) {
    return 'Увійти в «$roomName»';
  }

  @override
  String get kryfoLinkTextKryfoLink => 'Посилання Kryfo';

  @override
  String kryfoLinkTextAdd2(Object who) {
    return 'Додати $who';
  }

  @override
  String get kryfoLinkTextBurnerRoom => 'Одноразова кімната';

  @override
  String get kryfoLinkTextThisRoomHasClosed => 'Цю кімнату закрито';

  @override
  String kryfoLinkTextClosesIn(Object time) {
    return 'Закриється через $time';
  }

  @override
  String kryfoLinkTextClosesInUpTo(int cap, Object time) {
    final intl.NumberFormat capNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String capString = capNumberFormat.format(cap);

    String _temp0 = intl.Intl.pluralLogic(
      cap,
      locale: localeName,
      other: 'Закриється через $time · до $capString учасника',
      many: 'Закриється через $time · до $capString учасників',
      few: 'Закриється через $time · до $capString учасників',
      one: 'Закриється через $time · до $capString учасника',
    );
    return '$_temp0';
  }

  @override
  String get kryfoLinkTextJoin2 => 'Увійти';

  @override
  String get kryfoLinkTextYouJoinUnderA => 'Ти входиш під ключем, створеним для цієї кімнати. Ніхто в ній не бачить твої три слова.';

  @override
  String get linkStubFetchedOverTorBy => 'Завантажено через Tor · твоїм пристроєм';

  @override
  String get linkStubFetchedOverTorByTheirDevice => 'Завантажено через Tor · пристроєм співрозмовника';

  @override
  String mediaBubblesB(Object bytes) {
    return '$bytes Б';
  }

  @override
  String mediaBubblesKb(Object bytes) {
    return '$bytes КБ';
  }

  @override
  String mediaBubblesMb(Object bytes) {
    return '$bytes МБ';
  }

  @override
  String get mediaBubblesFile => 'ФАЙЛ';

  @override
  String get mediaBubblesAudioUnavailable => 'Аудіо недоступне';

  @override
  String get mediaBubblesHidden => 'Приховано';

  @override
  String get mediaBubblesPlaying => 'Відтворюється';

  @override
  String get mediaBubblesSendPhoto => 'Надіслати фото';

  @override
  String get mediaBubblesAddACaption => 'Додай підпис…';

  @override
  String get motionStandby => 'ОЧІКУВАННЯ';

  @override
  String get motionConnecting => 'ПІДКЛЮЧЕННЯ';

  @override
  String get motionBuilding => 'ПОБУДОВА';

  @override
  String get motionPublishing => 'ПУБЛІКАЦІЯ';

  @override
  String get motionReady => 'ГОТОВО';

  @override
  String get motionPreparingToConnect => 'Готуємося до підключення';

  @override
  String get motionFindingAPrivatePath => 'Шукаємо приватний шлях';

  @override
  String get motionCarvingThePath => 'Прокладаємо шлях';

  @override
  String get motionAnnouncingYourArrival => 'Повідомляємо про твою появу';

  @override
  String get motionYouReAnonymous => 'Анонімно';

  @override
  String get motionReadyToChat => 'Можна спілкуватися';

  @override
  String get motionTorIsStartingIn => 'Tor запускається у фоні. Цей граф засвічується, поки формується з’єднання.';

  @override
  String get motionMakingAFreshRoute => 'Прокладаємо новий маршрут через анонімні ретранслятори.';

  @override
  String get motionBouncingThroughRelaysSo => 'Стрибаємо між ретрансляторами, щоб ніхто не міг вистежити це до тебе.';

  @override
  String get motionTellingTheNetworkYou => 'Повідомляємо мережі, що ти онлайн, не розкриваючи, де ти.';

  @override
  String get motionYourIpIsHidden => 'Твою IP-адресу приховано. Зв’язатися з тобою можуть лише ті, хто має твій Kryfo.';

  @override
  String get motionAddressFinishing => 'Повідомлення вже йдуть через Tor. Твоя приватна адреса налаштовується у фоні.';

  @override
  String get motionBuilding2 => 'будується';

  @override
  String get motionOpen => 'відкритий';

  @override
  String get motionLive => 'активний';

  @override
  String motionCircuit(Object circuit) {
    return 'Ланцюжок · *$circuit*';
  }

  @override
  String get motionDelivered => 'Доставлено';

  @override
  String get motionSent => 'Надіслано';

  @override
  String get motion1Hop => '1 вузол';

  @override
  String get motion3Hops => '3 вузли';

  @override
  String get movedStripThisKryfoHasMoved => 'Цей Kryfo переїхав на інший пристрій. Ніщо, надіслане звідси, ні до кого не дійде.';

  @override
  String get navBarChats => 'Чати';

  @override
  String get navBarTools => 'Інструменти';

  @override
  String get navBarSupport => 'Підтримати';

  @override
  String get navBarMe => 'Я';

  @override
  String get pairCodePanelPuttingYourInviteIn => 'Готуємо твоє запрошення';

  @override
  String get pairCodePanelYourInviteIsNot => 'Твоє запрошення ще не готове';

  @override
  String get pairCodePanelWorking => 'Працюємо';

  @override
  String get pairCodePanelBurned => 'Цей код зник. Створи новий, коли людина буде готова.';

  @override
  String get pairCodePanelCodeCopied => 'Код скопійовано';

  @override
  String pairCodePanelBurnsIn(Object mm, Object ss) {
    return 'Зникне через $mm:$ss';
  }

  @override
  String get pairCodePanelTheyTapAddChoose => 'Хай натиснуть «Додати», оберуть код і введуть ці цифри.';

  @override
  String pinsPinnedMessages(Object count) {
    return 'Закріплені повідомлення · $count';
  }

  @override
  String get pinsPinnedMessages2 => 'Закріплені повідомлення';

  @override
  String get pinsPhoto => 'Фото';

  @override
  String get pinsVoiceMessage => 'Голосове повідомлення';

  @override
  String get pinsMessage => 'Повідомлення';

  @override
  String pinsToday(Object hm) {
    return 'Сьогодні · $hm';
  }

  @override
  String get pinsPinned => 'Закріплено';

  @override
  String pinsOf(Object pinsLength, Object kMaxPins) {
    return '$pinsLength з $kMaxPins';
  }

  @override
  String get pinsNothingPinnedHereYet => 'Тут ще нічого не закріплено. Затисни повідомлення й вибери «Закріпити» - і воно чекатиме тут для всіх у чаті.';

  @override
  String get pinsJump => 'Перейти';

  @override
  String get pinsUnpin => 'Відкріпити';

  @override
  String previewStripFetchedOverTor(Object domainOf) {
    return '$domainOf · завантажено через Tor';
  }

  @override
  String get previewStripDropThePreview => 'Прибрати прев’ю';

  @override
  String get previewStripAddPreview => 'Додати прев’ю';

  @override
  String get previewStripFetchingOverTor => 'Завантажуємо через Tor…';

  @override
  String toolPartsB(Object bytes) {
    return '$bytes Б';
  }

  @override
  String toolPartsKb(Object bytes) {
    return '$bytes КБ';
  }

  @override
  String toolPartsMb(Object mb) {
    return '$mb МБ';
  }

  @override
  String get torBootSplashNoShortcutsNoTraces => 'Без коротких шляхів, без слідів';

  @override
  String get torBootSplashTheNetworkThatKeeps => 'Мережа, що береже твою приватність, розігрівається';

  @override
  String get torBootSplashMadeOnThisPhone => 'Створено на цьому телефоні. Нічого нікуди не надсилається.';

  @override
  String get torBootSplashMadeOnThisPhoneDesk => 'Створено на цьому комп’ютері. Нічого нікуди не надсилається.';

  @override
  String get torBootSplashFirstLaunchTakesA => 'Перший запуск триває трохи довше · лише під час старту';

  @override
  String get torBootSplashTakingLonger => 'Це триває довше, ніж зазвичай';

  @override
  String get torBootSplashHopEntry => 'Вхід';

  @override
  String get torBootSplashHopMiddle => 'Середина';

  @override
  String get torBootSplashHopExit => 'Вихід';

  @override
  String get videoBubbleNothingHereOpensThat => 'Тут це нема чим відкрити · пропонуємо поділитися';

  @override
  String videoBubbleMb(Object b) {
    return '$b МБ';
  }

  @override
  String videoBubbleKb(Object b) {
    return '$b КБ';
  }

  @override
  String get videoBubbleVideo => 'Відео';

  @override
  String get notificationsChannelName => 'Повідомлення';

  @override
  String get cameraClose => 'Закрити';

  @override
  String get cameraFlash => 'Спалах';

  @override
  String get cameraPhoto => 'Фото';

  @override
  String get cameraVideo => 'Відео';

  @override
  String get cameraRetake => 'Перезняти';

  @override
  String get seenIntroductions => 'Знайомства';

  @override
  String get donateAddress => 'Адреса';

  @override
  String get donateCopy => 'Копіювати';

  @override
  String get donateDone => 'Готово';

  @override
  String get donateTierSupporter => 'Прихильник';

  @override
  String get donateTierPatron => 'Меценат';

  @override
  String get donateTierGuardian => 'Хранитель';

  @override
  String get chatBlock => 'Заблокувати';

  @override
  String get chatDecline => 'Відхилити';

  @override
  String get chatAccept => 'Прийняти';

  @override
  String get bridgesConnecting => 'Підключення';

  @override
  String get restoreMade => 'Створено';

  @override
  String get restoreContacts => 'Контакти';

  @override
  String get restoreMessages => 'Повідомлення';

  @override
  String get restoreAttachments => 'Вкладення';

  @override
  String get restoreHiddenChats => 'Приховані чати';

  @override
  String get restoreHiddenFollow => 'Приховані чати, з новим PIN-кодом прихованих чатів, який ти вибереш наприкінці.';

  @override
  String get restoreChooseHiddenPin => 'У цій копії є приховані чати. Вибери для них PIN-код прихованих чатів.';

  @override
  String get restoreHiddenLockFirst => 'Прихованим чатам потрібне блокування, тому спершу Kryfo отримає власний PIN-код.';

  @override
  String get profileIdentity => 'Ідентичність';

  @override
  String get avatarPickerShape => 'Форма';

  @override
  String get avatarPickerColour => 'Колір';

  @override
  String get avatarPickerTurn => 'Поворот';

  @override
  String avatarPickerOption(String what, int n, int count) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String nString = nNumberFormat.format(n);
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$what, $nString з $countString';
  }

  @override
  String get avatarPickerYourInitial => 'Твій ініціал';

  @override
  String get transportStatus => 'Стан';

  @override
  String get transportBootstrap => 'Запуск';

  @override
  String get transportNetwork => 'Мережа';

  @override
  String get transportConnectivity => 'Зв’язок';

  @override
  String get transportRelays => 'Ретранслятори';

  @override
  String get transportTraffic => 'Трафік';

  @override
  String get transportContacts => 'Контакти';

  @override
  String get transportKnown => 'Відомі';

  @override
  String get transportListening => 'Слухає';

  @override
  String get transportMemory => 'Пам’ять';

  @override
  String get settingsConnected => 'Підключено';

  @override
  String get settingsOn => 'Увімкнено';

  @override
  String get settingsOff => 'Вимкнено';

  @override
  String get settingsPaused => 'Пауза';

  @override
  String get settingsCoverFast => 'Пауза у швидкому режимі';

  @override
  String get settingsCoverAlwaysOn => 'Потрібен режим «Завжди на зв’язку»';

  @override
  String get settingsCoverSaver => 'Пауза під час заощадження трафіку';

  @override
  String get settingsCoverPush => 'Пауза на певний час після push';

  @override
  String get settingsCoverOffline => 'Пауза без мережі';

  @override
  String get settingsCoverStarting => 'Запуск…';

  @override
  String get settingsCoverStartingLine => 'Чекаємо, поки наші сервери будуть готові';

  @override
  String get coverInfoLabel => 'Про легкий маскувальний трафік';

  @override
  String get coverInfoBody => 'Надсилає невеликі порожні повідомлення до вашої власної скриньки, поки ви користуєтеся Kryfo, щоб ваші справжні повідомлення було важче помітити.';

  @override
  String get coverInfoRunsWhen => 'Працює, коли:';

  @override
  String get coverInfoPrivate => 'Увімкнено приватний режим';

  @override
  String get coverInfoSaverOff => 'Заощадження трафіку вимкнено';

  @override
  String get coverInfoOpen => 'Kryfo відкрито (або в треї на ПК)';

  @override
  String get coverInfoGotIt => 'Зрозуміло';

  @override
  String get coverInfoMet => 'Так';

  @override
  String get coverInfoNotMet => 'Зараз ні';

  @override
  String get settingsNotifications => 'Сповіщення';

  @override
  String get settingsPrivacy => 'Приватність';

  @override
  String get settingsSecurity => 'Безпека';

  @override
  String get settingsBackup => 'Резервна копія';

  @override
  String get settingsProtectBackup => 'Резервна копія';

  @override
  String get settingsBackupNotYet => 'Ще ні';

  @override
  String get settingsBackupToday => 'Сьогодні';

  @override
  String get settingsBackupYesterday => 'Учора';

  @override
  String settingsBackupDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дня тому',
      many: '$count днів тому',
      few: '$count дні тому',
      one: '$count день тому',
    );
    return '$_temp0';
  }

  @override
  String get settingsVoice => 'Голос';

  @override
  String get settingsAbout => 'Про Kryfo';

  @override
  String get wallpaperGradients => 'Градієнти';

  @override
  String get wallpaperPatterns => 'Візерунки';

  @override
  String get wallpaperMoods => 'Настрої';

  @override
  String get confirmSheetKeep => 'Залишити';

  @override
  String get confirmSheetSave => 'Зберегти';

  @override
  String get confirmSheetCancel => 'Скасувати';

  @override
  String get bridgesFoundAVolunteer => 'Волонтера знайдено, підключаємося';

  @override
  String get bridgesScanABridgeCode => 'Сканувати код моста';

  @override
  String get settingsBridgesForNetworksThat => 'Мости для мереж, що блокують Tor';

  @override
  String get bridgesCouldNotReachTheTor => 'Не вдалося зв’язатися з проєктом Tor';

  @override
  String get torBootSplashConnect => 'Підключитися';

  @override
  String get bridgesOffline => 'Офлайн';

  @override
  String get bridgesNothingGotThrough => 'Пробитися не вдалося';

  @override
  String get bridgesPasteABridge => 'Вставити міст';

  @override
  String get bridgesKryfoCanAskThe => 'Kryfo може попросити в проєкту Tor міст, щоб обійти блокування.';

  @override
  String get bridgesNotNeededRightNow => 'Зараз не потрібно';

  @override
  String get bridgesBuiltInBridges => 'Вбудовані мости';

  @override
  String get bridgesKryfoCanGetAround => 'Kryfo тепер уміє обходити блокування Tor';

  @override
  String get bridgesThatSNotABridge => 'Це не рядок моста';

  @override
  String get transportBridgeError => 'Остання помилка';

  @override
  String get bridgesDirect => 'Напряму';

  @override
  String get bridgesAskingTheTorProject => 'Питаємо в проєкту Tor, що тут працює…';

  @override
  String get bridgesNoneOfTheseAre => 'Серед цих рядків немає мостів, які розуміє Kryfo.';

  @override
  String get bridgesAutomatic => 'Авто';

  @override
  String get bridgesStraightToTor => 'Напряму до Tor, міст не потрібен';

  @override
  String get bridgesKryfoConnectsAsSoon => 'Kryfo підключиться, щойно ти знову будеш онлайн.';

  @override
  String get bridgesMore => 'Більше';

  @override
  String bridgesTryingAnotherWayOf(String attempt, String attempts) {
    return 'Пробуємо інший спосіб… ($attempt з $attempts)';
  }

  @override
  String get bridgesLookingForAVolunteer => 'Шукаємо волонтера';

  @override
  String get bridgesFastestWhereTorIsnt => 'Найшвидше, якщо Tor не заблоковано. Kryfo ніколи не підключається в обхід Tor.';

  @override
  String get transportBridgePhase => 'Етап';

  @override
  String get bridgesAsleepBetweenCheckIns => 'Спить між перевірками';

  @override
  String get bridgesThroughABridge => 'Через міст';

  @override
  String get bridgesAskingForAFreshBridge => 'Просимо в проєкту Tor новий міст';

  @override
  String get bridgesBuiltIn => 'вбудований';

  @override
  String get bridgesPasteOrScanALineDesk => 'Встав рядок від проєкту Tor або від того, кому довіряєш.';

  @override
  String get bridgesDetails => 'Докладніше';

  @override
  String get transportBridgeMode => 'Мости';

  @override
  String get bridgesYourBridgeCouldNot => 'Міст не запустився';

  @override
  String get bridgesKryfoStaysOfflineRather => 'Kryfo лишається офлайн, щоб не підключатися без нього.';

  @override
  String get bridgesSignInToThisWifi => 'Увійди в цю мережу Wi-Fi';

  @override
  String get bridgesThisNetworkWantsA => 'Ця мережа спершу просить увійти. Щойно ввійдеш, Kryfo підключиться.';

  @override
  String get bridgesThisNetworkWantsADesk => 'Ця мережа спершу просить увійти. Увійди через браузер або перевір мережеве з’єднання комп’ютера. Щойно ввійдеш, Kryfo підключиться.';

  @override
  String get bridgesWaitingForWifiSignIn => 'Чекаємо на вхід у Wi-Fi';

  @override
  String get bridgesOpenWifiSettings => 'Відкрити налаштування Wi-Fi';

  @override
  String get bridgesUsingBuiltIn => 'Через вбудовані мости';

  @override
  String get bridgesUsingSnowflake => 'Через Snowflake';

  @override
  String get bridgesUsingTorProject => 'Через мости від проєкту Tor';

  @override
  String get bridgesBridgeRemoved => 'Міст прибрано';

  @override
  String get bridgesUndo => 'Скасувати';

  @override
  String bridgesRemoveBridgeN(String n) {
    return 'Прибрати міст $n';
  }

  @override
  String get bridgesTurnOnAutomatic => 'Увімкнути «Авто»';

  @override
  String get bridgesPasteABridgeLine => 'Встав рядок моста';

  @override
  String get bridgesInUse => 'Використовується';

  @override
  String get bridgesPasteTheLineThey => 'Встав рядок моста або відскануй його код. Бери рядки від проєкту Tor або від тих, кого знаєш.';

  @override
  String get bridgesYouReOnAMode => 'Твій режим не використовує Tor. Ці налаштування запрацюють, коли ти перемкнешся назад.';

  @override
  String get bridgesPasteOrScanALine => 'Встав або відскануй рядок від проєкту Tor або від того, кому довіряєш.';

  @override
  String get bridgesNothingYet => 'Поки нічого';

  @override
  String get torBootSplashIfTorIsBlocked => 'Якщо там, де ти є, Tor заблоковано або він під наглядом, Kryfo може запуститися через міст.';

  @override
  String get bridgesScanACode => 'Сканувати код';

  @override
  String get bridgesSwitchToAutomatic => 'Перейти на «Авто»';

  @override
  String get bridgesClockWrong => 'Схоже, дата або час на телефоні неправильні';

  @override
  String get bridgesClockWrongDesk => 'Схоже, дата або час на комп’ютері неправильні';

  @override
  String get bridgesClockWrongFix => 'Виправ їх у налаштуваннях телефона.';

  @override
  String get bridgesClockWrongFixDesk => 'Виправ їх у налаштуваннях комп’ютера.';

  @override
  String get torBootSplashTorIsBlockedHere => 'Tor тут заблокований або під наглядом';

  @override
  String get torBootSplashStartThroughABridge => 'Запуск через міст';

  @override
  String get torBootSplashNeverTriesTorPlainly => 'Тут Kryfo ніколи не пробує Tor напряму. Він сам знайде робочий міст, або ти вибереш свій на наступному кроці.';

  @override
  String get bridgesTryingAnotherWay => 'Пробуємо інший спосіб…';

  @override
  String get bridgesFindingAWayIn => 'Шукаємо спосіб підключитися…';

  @override
  String get bridgesGoesThroughAVolunteer => 'Іде через комп’ютер волонтера. Важко заблокувати, але довго запускається.';

  @override
  String get bridgesTorSeemsBlocked => 'Схоже, Tor заблоковано в цій мережі';

  @override
  String get bridgesTorIsBlockedOnThis => 'Tor заблоковано в цій мережі';

  @override
  String bridgesKryfoCouldNotRead(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kryfo не зміг прочитати $countString із цих рядків',
      many: 'Kryfo не зміг прочитати $countString із цих рядків',
      few: 'Kryfo не зміг прочитати $countString із цих рядків',
      one: 'Kryfo не зміг прочитати $countString із цих рядків',
    );
    return '$_temp0';
  }

  @override
  String get bridgesTorNoBridge => 'Tor, без моста';

  @override
  String get bridgesKryfoFindsAWay => 'Kryfo сам знаходить спосіб, що працює там, де ти є.';

  @override
  String get bridgesTorVpnLine => 'Усередині Tor-VPN на кшталт Orbot Kryfo починає з мосту.';

  @override
  String get bridgesThisBridgeIsnTGetting => 'Через цей міст не пробитися';

  @override
  String get bridgesBridgesTheTorProject => 'Мости, які проєкт Tor дав тобі раніше.';

  @override
  String get bridgesConnectingDots => 'Підключення…';

  @override
  String get bridgesNotNow => 'Не зараз';

  @override
  String get bridgesObfs4BridgesThatCome => 'Мости, що постачаються з Kryfo (obfs4). Швидко спробувати, але часто заблоковані.';

  @override
  String get bridgesYourNetworkMayBe => 'Можливо, твоя мережа обмежена';

  @override
  String get bridgesCheckingForMessages => 'Перевіряємо повідомлення…';

  @override
  String get bridgesSavedLines => 'Збережені рядки';

  @override
  String get bridgesPasteTheLineTheyDesk => 'Встав рядок моста. Бери рядки від проєкту Tor або від тих, кого знаєш.';

  @override
  String get bridgesPastedLower => 'вставлений';

  @override
  String get bridgesAlmostThere => 'Майже готово';

  @override
  String get bridgesUseThisBridge => 'Використати цей міст';

  @override
  String bridgesUseTheseBridges(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Використати ці $countString моста',
      many: 'Використати ці $countString мостів',
      few: 'Використати ці $countString мости',
      one: 'Використати ці $countString міст',
    );
    return '$_temp0';
  }

  @override
  String get transportBridgeMethod => 'Спосіб';

  @override
  String get bridgesPointAtTheBridge => 'Наведи камеру на QR-код моста';

  @override
  String get bridgesConnectingThroughYourBridge => 'Підключаємося через твій міст…';

  @override
  String get bridgesThisLineIsTooLong => 'Цей рядок задовгий для Tor.';

  @override
  String get bridgesAutomaticFindsAWay => 'Режим «Авто» сам знаходить шлях, коли Tor заблоковано. Щоб знайти міст, Kryfo може з твоєї згоди звернутися до проєкту Tor.';

  @override
  String get bridgesFromTheTorProjectLower => 'від проєкту Tor';

  @override
  String get bridgesBridgesGoDeadWithout => 'Мости можуть перестати працювати без попередження. Режим «Авто» може знайти інший шлях.';

  @override
  String get bridgesWhenTorIsBlockedAutomatic => 'Коли Tor заблоковано, режим «Авто» питає в проєкту Tor, що працює у твоїй країні.';

  @override
  String get bridgesPlainAdvice => 'Kryfo вибирає мости сам. Snowflake і WebTunnel працюють майже всюди. Якщо один не підключається, спробуй інший, отримай особистий міст від проєкту Tor або попроси в друга рядок моста.';

  @override
  String get bridgesPrivateHint => 'Не підключається автоматично? Отримай особистий міст від проєкту Tor і встав його нижче.';

  @override
  String get bridgesPrivateWebsite => 'Сайт';

  @override
  String get bridgesPrivateEmail => 'Пошта';

  @override
  String get bridgesPrivateEmailFrom => 'Надішли з Gmail або Riseup';

  @override
  String bridgesPrivateCopy(Object what) {
    return 'Копіювати $what';
  }

  @override
  String bridgesPrivateCopied(Object what) {
    return '$what скопійовано';
  }

  @override
  String bridgesPrivateOpen(Object what) {
    return 'Відкрити $what';
  }

  @override
  String get bridgesWatchedTitle => 'Моя мережа під наглядом';

  @override
  String get bridgesWatchedLine => 'Kryfo ніколи не пробує Tor без моста.';

  @override
  String get bridgesWatchedFastCost => 'Твоя мережа може бачити, що ти користуєшся Kryfo.';

  @override
  String get bridgesWatchedDirectCost => 'Твоя мережа може бачити, що ти користуєшся Tor.';

  @override
  String get bridgesWatchedNowAuto => 'Тепер «Авто»: Tor завжди починає через міст';

  @override
  String get bridgesAskTorProject => 'Запитати проєкт Tor';

  @override
  String get bridgesTooLongForTor => 'Задовгий для Tor';

  @override
  String bridgesMethodFrom(String method, String from) {
    return '$method, $from';
  }

  @override
  String get bridgesKryfoCanTUseThis => 'Kryfo не може використати цей рядок';

  @override
  String get bridgesTryAutomatic => 'Спробувати «Авто»';

  @override
  String get bridgesNoInternet => 'Немає інтернету';

  @override
  String get bridgesConnection => 'Підключення';

  @override
  String get bridgesGetABridge => 'Отримати міст';

  @override
  String get languageTitle => 'Мова';

  @override
  String get languageMatchPhone => 'Як на телефоні';

  @override
  String get languageMatchPhoneDesk => 'Як у системі';

  @override
  String languageMatchPhoneValue(Object language) {
    return 'Як на телефоні ($language)';
  }

  @override
  String languageMatchPhoneValueDesk(Object language) {
    return 'Як у системі ($language)';
  }

  @override
  String get languageRedrawLine => 'Kryfo перемалюється новою мовою і відкриється на твоїх чатах.';

  @override
  String languageButton(Object language) {
    return 'Мова: $language';
  }

  @override
  String get androidServiceTitle => 'Kryfo увімкнено';

  @override
  String get androidServiceText => 'Твоя зашифрована лінія лишається відкритою, щоб повідомлення надходили';

  @override
  String get androidChannelName => 'На зв’язку';

  @override
  String get androidChannelDescription => 'Тримає Kryfo на зв’язку, щоб зашифровані повідомлення надходили, навіть коли він закритий. Якщо це вимкнути, доставка зупиниться.';

  @override
  String get videoViewerPlay => 'Відтворити';

  @override
  String get videoViewerPause => 'Пауза';

  @override
  String get videoViewerPlayAgain => 'Переглянути ще раз';

  @override
  String get videoViewerCannotPlay => 'Цей телефон не може відтворити це відео тут.';

  @override
  String get videoViewerCannotPlayDesk => 'Цей комп’ютер не може відтворити це відео тут.';

  @override
  String get videoViewerOpenElsewhere => 'Відкрити в іншому застосунку';

  @override
  String get photoKnowsLookedFor => 'Що шукали';

  @override
  String get photoKnowsNotInIt => 'Немає';

  @override
  String get languageNameEn => 'Англійська';

  @override
  String get languageNameDe => 'Німецька';

  @override
  String get languageNameFr => 'Французька';

  @override
  String get languageNameEs => 'Іспанська';

  @override
  String get languageNamePt => 'Португальська (Бразилія)';

  @override
  String get languageNameIt => 'Італійська';

  @override
  String get languageNameRu => 'Російська';

  @override
  String get languageNameUk => 'Українська';

  @override
  String get languageNameTr => 'Турецька';

  @override
  String get languageNameZh => 'Китайська (спрощена)';

  @override
  String get languageNameZhHant => 'Китайська (традиційна)';

  @override
  String get languageNameVi => 'В’єтнамська';

  @override
  String get languageNameId => 'Індонезійська';

  @override
  String get languageNameFa => 'Перська';

  @override
  String get languageNameAr => 'Арабська';

  @override
  String get languageNameHi => 'Гінді';

  @override
  String get languageNamePl => 'Польська';

  @override
  String get languageNameJa => 'Японська';

  @override
  String get languageNameKo => 'Корейська';

  @override
  String get languageNameBn => 'Бенгальська';

  @override
  String get languageNameMy => 'Бірманська';

  @override
  String get languageNameUr => 'Урду';

  @override
  String get languageNameAm => 'Амхарська';

  @override
  String get languageLaterLine => 'Мову можна будь-коли змінити в налаштуваннях.';

  @override
  String get plusAdd => 'Додати до чату';

  @override
  String get plusPhotos => 'Фото й відео';

  @override
  String get plusFile => 'Файл';

  @override
  String get plusIntroduce => 'Познайомити з кимось';

  @override
  String get plusSendFile => 'Надіслати файл';

  @override
  String get pollAttach => 'Опитування';

  @override
  String get pollNewTitle => 'Нове опитування';

  @override
  String get pollQuestionHint => 'Запитай щось у групи';

  @override
  String get pollOptionsLabel => 'Варіанти';

  @override
  String pollOptionHint(Object n) {
    return 'Варіант $n';
  }

  @override
  String get pollAddOption => 'Додати варіант';

  @override
  String get pollMaxLine => 'Не більше дванадцяти варіантів.';

  @override
  String get pollMultiple => 'Кілька відповідей';

  @override
  String get pollMultipleLine => 'Можна вибрати більше одного.';

  @override
  String get pollSend => 'Надіслати опитування';

  @override
  String get pollKind => 'Опитування';

  @override
  String get pollKindMulti => 'Опитування · кілька відповідей';

  @override
  String get pollKindClosed => 'Підсумки';

  @override
  String pollVotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count голосу',
      many: '$count голосів',
      few: '$count голоси',
      one: '$count голос',
      zero: 'Ще ніхто не голосував',
    );
    return '$_temp0';
  }

  @override
  String get pollVote => 'Проголосувати';

  @override
  String get pollTakeBack => 'Відкликати мій голос';

  @override
  String get pollClose => 'Завершити опитування';

  @override
  String get pollCloseTitle => 'Завершити це опитування?';

  @override
  String get pollCloseLine => 'Усі побачать підсумки, і голосувати більше буде не можна.';

  @override
  String get pollCloseYes => 'Завершити';

  @override
  String pollPreview(Object question) {
    return 'Опитування: $question';
  }

  @override
  String get pollWhoVoted => 'Хто голосував';

  @override
  String get pollNobody => 'Поки нікого';

  @override
  String get pollYou => 'Ти';

  @override
  String pollOptionA11y(Object option, Object share) {
    return '$option, $share';
  }

  @override
  String get pollPickOne => 'Вибери один';

  @override
  String get pollPickSeveral => 'Вибери один або кілька';

  @override
  String get searchHint => 'Шукати в чатах і повідомленнях';

  @override
  String get searchFilterAll => 'Усе';

  @override
  String get searchFilterPhotos => 'Фото';

  @override
  String get searchFilterVideos => 'Відео';

  @override
  String get searchFilterFiles => 'Файли';

  @override
  String get searchFilterLinks => 'Посилання';

  @override
  String get searchChats => 'Чати';

  @override
  String get searchMessages => 'Повідомлення';

  @override
  String get searchIntroTitle => 'Шукай у своїх чатах';

  @override
  String get searchIntroLine => 'Імена, слова, фото, файли й посилання. Пошук відбувається на цьому телефоні й нічого нікуди не надсилає.';

  @override
  String get searchIntroLineDesk => 'Імена, слова, фото, файли й посилання. Пошук відбувається на цьому комп’ютері й нічого нікуди не надсилає.';

  @override
  String get searchNothing => 'Нічого не знайдено';

  @override
  String get searchNothingLine => 'Спробуй інше слово або інший фільтр.';

  @override
  String searchMatches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count збігу',
      many: '$count збігів',
      few: '$count збіги',
      one: '$count збіг',
    );
    return '$_temp0';
  }

  @override
  String searchMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ще $count',
      many: 'ще $count',
      few: 'ще $count',
      one: 'ще $count',
    );
    return '$_temp0';
  }

  @override
  String searchFilling(Object share) {
    return 'Додаю старіші повідомлення · $share';
  }

  @override
  String get searchClear => 'Очистити';

  @override
  String get handleShowInSearch => 'Показувати мене в пошуку';

  @override
  String handleShownAs(Object name) {
    return 'Показується як $name';
  }

  @override
  String get handleNameInSearch => 'Ім’я в пошуку';

  @override
  String get handleNameInSearchLine => 'Необов’язково. Воно видно поруч з іменем користувача, коли хтось шукає. Будь-хто зможе знайти це ім’я користувача й написати тобі.';

  @override
  String get handleNameHint => 'Твоє ім’я, або залиш порожнім';

  @override
  String get handleShowMe => 'Показувати';

  @override
  String get handleSearchOff => 'Тебе більше немає в пошуку';

  @override
  String handleSearchOn(Object handle) {
    return 'Ти в пошуку як @$handle';
  }

  @override
  String get handleRegistryFailed => 'Реєстр не відповів.\nСпробуй за хвилину.';

  @override
  String get handleStillReaching => 'Ще звертаємося до реєстру.\nЧерез Tor це може зайняти час.';

  @override
  String get handleSearchNeedsTor => 'Пошуку за ім’ям користувача потрібен Tor. Поки що додавай за QR або посиланням.';

  @override
  String get handleNeedsTor => 'Імена користувачів ідуть через Tor.\nУсе запрацює, щойно Tor під’єднається.';

  @override
  String get handleRegistryBusy => 'Реєстр зараз зайнятий.\nСпробуй за хвилину.';

  @override
  String get handleRefusedFull => 'Реєстр відмовив: зараз він заповнений.';

  @override
  String get handleRefusedOlder => 'Реєстр відмовив: у нього вже є новіша зміна.\nПеревір годинник і спробуй знову.';

  @override
  String get handleRefusedBadInvite => 'Реєстр відмовив: не зміг прочитати твоє запрошення.';

  @override
  String get handleRefusedNotYourInvite => 'Реєстр відмовив: запрошення не від твого ключа.';

  @override
  String get handleRefusedUpdate => 'Реєстр відмовив: ця версія Kryfo застара.\nОнови Kryfo, щоб користуватися іменами.';

  @override
  String get handleRefused => 'Реєстр відмовив.';

  @override
  String get handleGetABridge => 'Отримати міст';

  @override
  String get handleCheckClock => 'Перевір дату й час на телефоні та спробуй ще раз.';

  @override
  String get handleCheckClockDesk => 'Перевір дату й час на комп’ютері та спробуй ще раз.';

  @override
  String get searchPeople => 'Люди';

  @override
  String searchPeopleAsk(Object query) {
    return 'Шукати «$query» серед публічних імен користувачів';
  }

  @override
  String get searchPeopleLine => 'Запит іде через Tor. Реєстр нічого про нього не зберігає.';

  @override
  String get searchPeopleNone => 'Жодне публічне ім’я не підходить';

  @override
  String get searchPeopleOffline => 'Tor ще не готовий';

  @override
  String get searchPeopleBusy => 'Зараз забагато запитів. Спробуй трохи згодом.';

  @override
  String get searchPeopleUnreachable => 'Реєстр не відповів';

  @override
  String get peopleVerified => 'Підтверджене ім’я користувача';

  @override
  String get peopleAdd => 'Додати';

  @override
  String peopleFingerprint(Object fp) {
    return 'Відбиток ключа · $fp';
  }

  @override
  String get peopleFingerprintLine => 'Перевір, що він збігається з тим, що бачить співрозмовник у своєму застосунку.';

  @override
  String get peopleAdding => 'Додаю…';

  @override
  String handleNobodyHasClaimed(Object handle) {
    return 'Ніхто не зайняв $handle';
  }

  @override
  String get handleThatHandleIsTaken => 'Це ім’я користувача вже зайняте';

  @override
  String get pinPickDifferent => 'Вибери інший PIN-код';

  @override
  String get lockFingerAfterPin => 'Введи PIN-код один раз, щоб знову входити за відбитком.';

  @override
  String get lockFingerLockedOut => 'Забагато спроб із відбитком. Введи PIN-код або один раз розблокуй телефон його власним блокуванням екрана, щоб знову входити за відбитком.';

  @override
  String get lockFingerRefused => 'Телефон не зберіг вхід за відбитком для Kryfo, тому його вимкнено. PIN-код і далі працює.';

  @override
  String get lockFingerTryAgain => 'Телефон був зайнятий тієї миті. Спробуйте відбиток ще раз або введіть PIN-код.';

  @override
  String get pinsFingerRefused => 'Телефон не дозволив увімкнути вхід за відбитком для Kryfo. PIN-код і далі працює.';

  @override
  String get pinsAdvanced => 'Додатковий захист';

  @override
  String get pinsAdvancedLine => 'На випадок, якщо тебе змусять розблокувати телефон.';

  @override
  String get pinsAdvancedLineDesk => 'На випадок, якщо тебе змусять розблокувати комп’ютер.';

  @override
  String get pinsWipeLine => 'Якщо ввести його на екрані блокування, він зітре Kryfo з цього телефона.';

  @override
  String get pinsWipeLineDesk => 'Якщо ввести його на екрані блокування, він зітре Kryfo з цього комп’ютера.';

  @override
  String get pinsDecoyPin => 'PIN-приманка';

  @override
  String get pinsDecoyLine => 'Відкриває порожній Kryfo, наче його щойно встановили.';

  @override
  String get pinsChangeDecoyPin => 'Змінити PIN-приманку';

  @override
  String get pinsRemoveTheDecoyPin => 'Видалити PIN-приманку?';

  @override
  String get pinsTheDecoyGoes => 'Порожній Kryfo, який вона відкриває, зникне разом із нею.';

  @override
  String get pinsTurnOffWithDecoy => 'Усі PIN-коди зникнуть, а разом із ними приманка, її Kryfo та всі приховані чати. Будь-хто з твоїм телефоном у руках відкриє Kryfo від твого імені.';

  @override
  String get pinsTurnOffWithDecoyDesk => 'Усі PIN-коди зникнуть, а разом із ними приманка, її Kryfo та всі приховані чати. Будь-хто за твоїм комп’ютером відкриє Kryfo від твого імені.';

  @override
  String get pinsHowThisWorks => 'Як це працює';

  @override
  String get flowEnterYourPin => 'Введи свій PIN-код';

  @override
  String get flowEnterYourPinLine => 'Той, яким відкривається Kryfo.';

  @override
  String get flowWipeTitle => 'PIN для стирання';

  @override
  String get flowWipe1 => 'Якщо ввести його на екрані блокування замість твого PIN-коду, він зітре Kryfo з цього телефона й закриє його. Для того, хто дивиться, застосунок просто зупинився.';

  @override
  String get flowWipe1Desk => 'Якщо ввести його на екрані блокування замість твого PIN-коду, він зітре Kryfo з цього комп’ютера й закриє його. Для того, хто дивиться, застосунок просто зупинився.';

  @override
  String get flowWipe2 => 'Разом із ним зникнуть усі чати й твоя особа, а якщо є приманка, то й вона.';

  @override
  String get flowWipeChoose => 'Вибери PIN для стирання';

  @override
  String get flowWipeDone => 'PIN для стирання задано';

  @override
  String get flowWipeDoneLine => 'На екрані блокування ніщо не видає, що він є.';

  @override
  String get flowDecoyTitle => 'PIN-приманка';

  @override
  String get flowDecoy1 => 'Відкриває порожній Kryfo, наче його щойно встановили.';

  @override
  String get flowDecoyFinger => 'Поки встановлено PIN-приманку, цей застосунок відкривається лише за PIN-кодом. Якщо в приманці ввімкнено відбиток, палець відкриє приманку, але ніколи не цей застосунок.';

  @override
  String get flowDecoyDigits => 'Візьми стільки ж цифр, скільки у твоєму PIN-коді: будь-хто, хто дивиться, може порахувати крапки.';

  @override
  String get flowDecoyShade => 'Сповіщення, що вже є в шторці, вже бачили. Поки відкрита приманка, нові не з’являються.';

  @override
  String get flowDecoyShadeDesk => 'Сповіщення, що вже є на екрані, вже бачили. Поки відкрита приманка, нові не з’являються.';

  @override
  String get flowDecoyChoose => 'Вибери PIN-приманку';

  @override
  String get flowDecoyDone => 'PIN-приманку задано';

  @override
  String get flowDecoyDoneLine => 'Введи її на екрані блокування, щоб відкрити порожній Kryfo. Щоб вийти, перемкнися на інший застосунок і введи свій PIN-код.';

  @override
  String get flowLaw => 'У деяких країнах відмова розблокувати телефон або приховування даних від влади вже саме собою правопорушення. Знай закони тих місць, куди їдеш.';

  @override
  String get flowLawDesk => 'У деяких країнах відмова розблокувати пристрій або приховування даних від влади вже саме собою правопорушення. Знай закони тих місць, куди їдеш.';

  @override
  String get howWipe => 'Якщо ввести PIN для стирання на екрані блокування, він зітре всі чати, твою особу й будь-яку приманку, а потім закриє Kryfo. Він працює, навіть коли клавіатуру заблоковано після хибних спроб.';

  @override
  String get howDecoy => 'PIN-приманка відкриває другий, порожній Kryfo з власними трьома словами. Повідомлення для справжнього Kryfo далі тихо надходять під ним. Щоб вийти з приманки, перемкнися на інший застосунок і введи свій PIN-код.';

  @override
  String get flowNotSet => 'Не вдалося задати. Спробуй ще раз.';

  @override
  String get pinsHiddenChats => 'Приховані чати';

  @override
  String get pinsHiddenLine => 'Вибрані чати сховані від очей, доки ти не введеш PIN-код прихованих чатів: їх немає ні в списку, ні в пошуку, і сповіщень теж немає.';

  @override
  String get pinsSetUp => 'Налаштувати';

  @override
  String get pinsChangeHiddenPin => 'Змінити PIN-код прихованих чатів';

  @override
  String get pinsHideMoreChats => 'Приховати ще чати';

  @override
  String get pinsRemoveHiddenChats => 'Вимкнути приховані чати';

  @override
  String get pinsRemoveHiddenTitle => 'Вимкнути приховані чати?';

  @override
  String get pinsRemoveHiddenLine => 'Вони повернуться до списку чатів, а PIN-код прихованих чатів більше нічого не відкриватиме.';

  @override
  String get pinsTurnOffHiddenFirst => 'Прихованим чатам потрібне блокування. Спершу вимкни їх, і вони повернуться до списку чатів.';

  @override
  String get flowVaultTitle => 'Приховані чати';

  @override
  String get flowVault1 => 'Вибери чати й групи, які треба приховати. Твій PIN-код відкриває Kryfo без них. PIN-код прихованих чатів відкриває все, разом із прихованими чатами.';

  @override
  String get flowVault2 => 'Поки вони приховані, від них немає сповіщень і лічильників. Їхні повідомлення далі надходять і чекають, запечатані, на твій PIN-код прихованих чатів.';

  @override
  String get flowVaultFinger => 'Твій відбиток відкриває Kryfo без прихованих чатів.';

  @override
  String get flowVaultDigits => 'Зроби й свій PIN-код не коротшим за шість цифр: будь-хто, хто дивиться, може порахувати крапки.';

  @override
  String get flowVaultReplace => 'Уже налаштовано? Відкрий Kryfo PIN-кодом прихованих чатів і вибери «Приховати чат» у меню будь-якого чату. Це замінить усі приховані чати, що вже є на цьому телефоні.';

  @override
  String get flowVaultReplaceDesk => 'Уже налаштовано? Відкрий Kryfo PIN-кодом прихованих чатів і вибери «Приховати чат» у меню будь-якого чату. Це замінить усі приховані чати, що вже є на цьому комп’ютері.';

  @override
  String get flowVaultChoose => 'Вибери PIN-код прихованих чатів';

  @override
  String get flowVaultChooseLine => 'Шість цифр або більше.';

  @override
  String get flowEnterHiddenPinLine => 'Той, яким відкриваються приховані чати.';

  @override
  String get flowVaultForgetTitle => 'Запам’ятай цей PIN-код';

  @override
  String get flowVaultForget => 'Якщо ти забудеш цей PIN-код, приховані чати зникнуть назавжди. Ніхто не зможе їх повернути.';

  @override
  String get flowVaultForgetOk => 'Зрозуміло';

  @override
  String get flowVaultPickTitle => 'Вибери, які чати приховати';

  @override
  String get flowVaultPickLine => 'Вони зараз підуть зі списку чатів. PIN-код прихованих чатів знову їх покаже.';

  @override
  String flowVaultPickButton(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Приховати $countString чату',
      many: 'Приховати $countString чатів',
      few: 'Приховати $countString чати',
      one: 'Приховати $countString чат',
      zero: 'Поки нічого не приховувати',
    );
    return '$_temp0';
  }

  @override
  String get flowVaultPickEmpty => 'Поки немає чатів, які можна приховати.';

  @override
  String get flowVaultBackupTitle => 'Зробити резервну копію зараз?';

  @override
  String get flowBackupFirst => 'Спершу зробити резервну копію?';

  @override
  String get flowVaultBackupLine => 'Резервна копія, зроблена зараз, збереже й приховані чати, під власною парольною фразою. Якщо ти забудеш PIN-код прихованих чатів, це єдиний шлях до них.';

  @override
  String get flowVaultBackupNow => 'Зробити копію';

  @override
  String get flowVaultNotNow => 'Не зараз';

  @override
  String get flowVaultDone => 'Приховані чати налаштовано';

  @override
  String get flowVaultDoneLine => 'Введи PIN-код прихованих чатів на екрані блокування, щоб їх побачити. Перемкнися на інший застосунок, і вони знову будуть приховані. Щоб згодом приховати ще один чат, відкрий Kryfo цим PIN-кодом і вибери «Приховати чат» у його меню.';

  @override
  String get flowVaultChanged => 'PIN-код прихованих чатів змінено';

  @override
  String get flowVaultChangedLine => 'Приховані чати тепер відкриваються новим. Старий більше нічого не відкриває.';

  @override
  String get howVault => 'PIN-код прихованих чатів відкриває Kryfo з прихованими чатами, а твій PIN-код і відбиток відкривають його без них. Щоб приховати більше чатів, відкрий ним Kryfo і вибери «Приховати чат». Якщо налаштувати приховані чати заново, вони замінять ті, що є на цьому телефоні. Забудеш PIN-код прихованих чатів, і вони зникнуть назавжди.';

  @override
  String get howVaultDesk => 'PIN-код прихованих чатів відкриває Kryfo з прихованими чатами, а твій PIN-код відкриває його без них. Щоб приховати більше чатів, відкрий ним Kryfo і вибери «Приховати чат». Якщо налаштувати приховані чати заново, вони замінять ті, що є на цьому комп’ютері. Забудеш PIN-код прихованих чатів, і вони зникнуть назавжди.';

  @override
  String get chatHide => 'Приховати чат';

  @override
  String get groupHide => 'Приховати групу';

  @override
  String get chatHidden => 'Приховано';

  @override
  String get chatHiddenToast => 'Приховано зі списку чатів';

  @override
  String get chatShowInList => 'Показати в списку чатів';

  @override
  String get stickerOpen => 'Стікери';

  @override
  String get stickerRecent => 'Нещодавні';

  @override
  String stickerA11y(String emoji) {
    return 'Стікер $emoji';
  }

  @override
  String get stickerRemoveRecent => 'Прибрати з нещодавніх';

  @override
  String get stickerCouldNotLoad => 'Не вдалося завантажити стікери';

  @override
  String get stickerLabel => 'Стікер';

  @override
  String get timedMessageLabel => 'Зникаюче повідомлення';

  @override
  String get stickerNewer => 'З новішої версії Kryfo';

  @override
  String get devLinkMismatch => 'У цьому посиланні вказано Marios, але його ключ не збігається. Нічого не додано.';

  @override
  String get devName => 'Marios';

  @override
  String get devRowTitle => 'Marios · створив Kryfo';

  @override
  String get devWelcome => 'Привіт, я Marios, я роблю Kryfo. Пиши мені про що завгодно: помилки, ідеї, питання. Я читаю все.';

  @override
  String get devPinned => 'Вбудовано в Kryfo';

  @override
  String get devAnonymous => 'Анонімно';

  @override
  String get devAboutLine => 'Ключ Marios вбудовано в Kryfo. Кожне його повідомлення перевіряється за цим ключем, тож ніхто інший не може писати від його імені.';

  @override
  String get devKeyLabel => 'Його ключ';

  @override
  String get devDeleteLine => 'Усі повідомлення зникнуть, і чат більше не повернеться.';

  @override
  String get devDeleteLineAnon => 'Усі повідомлення та ім’я, створене для цього чату, зникнуть, і чат більше не повернеться.';

  @override
  String get devDeleteLineBack => 'Усі повідомлення зникнуть, і чат більше не повернеться. Надіслане вами теж відкликається з телефона Marios.';

  @override
  String get devDeleteLineAnonBack => 'Усі повідомлення та ім’я, створене для цього чату, зникнуть, і чат більше не повернеться. Надіслане вами теж відкликається з телефона Marios.';

  @override
  String devDeleteNotTakenBack(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count повідомлення не вдалося відкликати з телефона Marios',
      many: '$count повідомлень не вдалося відкликати з телефона Marios',
      few: '$count повідомлення не вдалося відкликати з телефона Marios',
      one: '$count повідомлення не вдалося відкликати з телефона Marios',
    );
    return '$_temp0';
  }

  @override
  String get devDeleteFailed => 'Не вдалося видалити чат. Спробуйте ще раз.';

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
  String get settingsWriteToMarios => 'Написати Marios';

  @override
  String get settingsWriteToMariosHint => 'Помилки, ідеї, питання';

  @override
  String get seenDevChat => 'Чат із Marios';

  @override
  String get seenDevChatCell => 'Якщо напишеш';

  @override
  String get seenDevChatLine => 'Нічого, доки ти не напишеш. Потім те, що ти надсилаєш, і твої три слова, якщо тільки ти не пишеш анонімно.';

  @override
  String get devWriteAnonymously => 'Написати анонімно';

  @override
  String get devUseMyWords => 'Використати мої три слова';

  @override
  String get devWhoSeesWhat => 'Як це працює';

  @override
  String get devWhoWords => 'З твоїми трьома словами це звичайний чат: Marios може відповісти тобі, а твоє обличчя й значок прихильника залишаються в тебе.';

  @override
  String get devWhoAnon => 'Якщо писати анонімно, Kryfo створює нове ім’я та ключі лише для цього чату. Вони залишаються на цьому телефоні й ніде більше не використовуються.';

  @override
  String get devWhoAnonDesk => 'Якщо писати анонімно, Kryfo створює нове ім’я та ключі лише для цього чату. Вони залишаються на цьому комп’ютері й ніде більше не використовуються.';

  @override
  String get devWhoNothingYet => 'Ніщо не залишає твій телефон, доки ти не надішлеш перше повідомлення.';

  @override
  String get devWhoNothingYetDesk => 'Ніщо не залишає твій комп’ютер, доки ти не надішлеш перше повідомлення.';

  @override
  String get devWhoChoiceStays => 'Твій вибір збережеться для цього чату.';

  @override
  String get devUpdateToWrite => 'Онови Kryfo, щоб написати Marios.';

  @override
  String get devKeyCheckFailed => 'Не вдалося перевірити ключ Marios. Нічого не надіслано.';

  @override
  String get devLockLine => 'Marios їх прочитає. Ти зможеш написати ще, щойно він відповість.';

  @override
  String get devNewKey => 'У Marios новий ключ';

  @override
  String get devStartNewChat => 'Почати новий чат';

  @override
  String get devKeyRetired => 'Цей ключ більше не використовується. Тут уже нічого не можна надіслати чи отримати.';

  @override
  String get devNamelessLine => 'Ім’я, створене для цього чату, залишається на телефоні, де його створили, тож тут чат можна лише читати.';

  @override
  String get devNamelessLineDesk => 'Ім’я, створене для цього чату, залишається на пристрої, де його створили, тож тут чат можна лише читати.';

  @override
  String get devStartNewLine => 'Усі повідомлення тут зникнуть, і відкриється новий чат.';

  @override
  String get devVoiceDisguised => 'Твій голос у цьому чаті змінено';

  @override
  String get devChatOptions => 'Налаштування чату';

  @override
  String get requestsSomeoneNew => 'Хтось новий';

  @override
  String get nameTakenTitle => 'Ці слова використовує хтось інший';

  @override
  String get nameTakenLine => 'Хтось тут отримав ці слова через запит, знайомство чи групу, з іншим ключем, і їх ніхто не перевіряв. Слова можна скопіювати. Якщо це посилання від людини, яку ти знаєш, скористайся ним, а потім звір із нею номер безпеки.';

  @override
  String get nameTakenChatLine => 'Твій чат із цими словами з’явився через запит, знайомство чи групу, з іншим ключем, і його ніхто не перевіряв. Слова можна скопіювати. Якщо це посилання від людини, яку ти знаєш, скористайся ним: той чат видалиться, а номер безпеки ти звіриш у новому. Не впевнений, звідки посилання? Залиш того, хто є.';

  @override
  String get nameTakenDeletedLine => 'Ти видалив чат із цими словами, який працював з іншим ключем. Якщо це посилання від людини, яку ти знаєш, скористайся ним, а потім звір із нею номер безпеки.';

  @override
  String get nameTakenTombLine => 'Ти видалив із цього телефону того, хто був під цими словами, бо це була не та людина. Якщо це посилання від людини, яку ти знаєш, скористайся ним, а потім звір із нею номер безпеки.';

  @override
  String get nameTakenTombLineDesk => 'Ти видалив із цього комп’ютера того, хто був під цими словами, бо це була не та людина. Якщо це посилання від людини, яку ти знаєш, скористайся ним, а потім звір із нею номер безпеки.';

  @override
  String get nameTakenUse => 'Використати посилання';

  @override
  String get nameTakenKeep => 'Залишити того, хто є';

  @override
  String get appYourOwnInvite => 'Це твоє власне запрошення. Поділися ним з кимось, щоб зв’язатися.';

  @override
  String appLinkNeedsUpdate(Object id) {
    return '$id треба оновити Kryfo, перш ніж ви зможете додати одне одного.';
  }

  @override
  String appLinkWordsTaken(Object id) {
    return 'Тут уже є $id з іншим ключем. Звір із ним номер безпеки, щоб зрозуміти, хто є хто. Нічого не додано.';
  }

  @override
  String appLinkWordsVerified(Object id) {
    return 'Контакт $id уже звірено з іншим ключем. Нічого не додано.';
  }

  @override
  String appTheyAreBlocked(Object id) {
    return '$id у списку заблокованих. Розблокуй у налаштуваннях, у розділі «Заблоковані», щоб додати знову.';
  }

  @override
  String get notThemNumbersDiffer => 'Номери не збігаються';

  @override
  String get notThemLine => 'Якщо номери справді не збігаються, можливо, хтось інший використовує її ім’я або стоїть між вами.';

  @override
  String get notThemButton => 'Це не та людина';

  @override
  String get notThemSheetTitle => 'Видалити цей контакт і заблокувати його ключ?';

  @override
  String get notThemSheetLine => 'Чат, його повідомлення й файли зникнуть із цього телефону. Його три слова знову отримає лише посилання чи код, які ти додаси сам. Звір номер безпеки з тим, кого додаси.';

  @override
  String get notThemSheetLineDesk => 'Чат, його повідомлення й файли зникнуть із цього комп’ютера. Його три слова знову отримає лише посилання чи код, які ти додаси сам. Звір номер безпеки з тим, кого додаси.';

  @override
  String get notThemRemove => 'Видалити й заблокувати';

  @override
  String get notThemDone => 'Видалено, ключ заблоковано';

  @override
  String get groupAdminGoneLine => 'Її адміна видалено з цього телефону. Зміни в групі до тебе більше не надходять.';

  @override
  String get groupAdminGoneLineDesk => 'Її адміна видалено з цього комп’ютера. Зміни в групі до тебе більше не надходять.';

  @override
  String get blockedKey => 'Заблокований ключ';

  @override
  String get appKeyBlocked => 'Цей ключ заблоковано. Розблокуй його в налаштуваннях, у розділі «Заблоковані», щоб додати.';

  @override
  String get devLinkGone => 'Чат із Marios видалено. Щоб почати новий, натисни «Написати Marios» у налаштуваннях.';

  @override
  String lockTooManyTriesFor(Object left) {
    return 'Забагато спроб · $left';
  }

  @override
  String get gifBadge => 'GIF';

  @override
  String get gifPlay => 'Відтворити GIF';

  @override
  String get gifSentInside => 'Надіслано всередині повідомлення';

  @override
  String get gifOptInTitle => 'Шукай GIF приватно';

  @override
  String get gifOptInLead => 'Пошуку GIF потрібен інтернет, тож він вимкнений, доки ти його не захочеш.';

  @override
  String get gifOptInOverTor => 'Пошук через Tor';

  @override
  String get gifOptInThroughKryfo => 'Пошук через Kryfo';

  @override
  String get gifOptInAsksForYou => 'Сервер Kryfo запитує GIF-сервіс замість тебе. Сервіс ніколи тебе не бачить, а сервер не зберігає твої запити.';

  @override
  String get gifOptInAsksForYouFast => 'Сервер Kryfo запитує GIF-сервіс замість тебе, тож сервіс ніколи тебе не бачить. На режимі «Швидкий» наш сервер бачить твою IP-адресу під час пошуку і не зберігає ні її, ні твої запити.';

  @override
  String get gifOptInLikeAPhoto => 'GIF іде зашифрованим, як фото. Телефон співрозмовника нічого не завантажує.';

  @override
  String get gifOptInOffWhenever => 'Вимикається будь-коли';

  @override
  String get gifOptInWhereToTurnOff => 'Налаштування, Приватність, Пошук GIF. GIF з телефону завжди працюють і без нього.';

  @override
  String get gifOptInWhereToTurnOffDesk => 'Налаштування, Приватність, Пошук GIF. GIF з комп’ютера завжди працюють і без нього.';

  @override
  String get gifTurnOn => 'Увімкнути пошук GIF';

  @override
  String get gifNotNow => 'Не зараз';

  @override
  String gifAskOverTor(String brand) {
    return 'Пошук GIF іде через сервер Kryfo мережею Tor. $brand ніколи тебе не бачить. Увімкнути?';
  }

  @override
  String gifAskThroughKryfo(String brand) {
    return 'Пошук GIF іде напряму на сервер Kryfo, який на режимі «Швидкий» бачить твою IP-адресу. $brand ніколи тебе не бачить. Увімкнути?';
  }

  @override
  String get gifAskTurnOn => 'Увімкнути';

  @override
  String get gifSearchOff => 'Пошук GIF вимкнено';

  @override
  String get gifSavedOnPhone => 'GIF, збережені на телефоні, є у вкладці *На цьому телефоні*.';

  @override
  String get gifSavedOnPhoneDesk => 'GIF, збережені на комп’ютері, є у вкладці *На цьому комп’ютері*.';

  @override
  String get gifTab => 'GIF';

  @override
  String get gifPhoneTab => 'На цьому телефоні';

  @override
  String get gifPhoneTabDesk => 'На цьому комп’ютері';

  @override
  String get gifSearchHint => 'Пошук GIF';

  @override
  String get gifClear => 'Очистити пошук';

  @override
  String get gifServiceNeverSeesYou => 'GIF-сервіс ніколи тебе не бачить';

  @override
  String get gifTrending => 'Популярне';

  @override
  String get gifOffline => 'Tor ще підключається. GIF з’являться, щойно він буде готовий.';

  @override
  String get gifBusy => 'Зараз забагато запитів. Спробуй трохи згодом.';

  @override
  String get gifUnreachable => 'GIF-сервіс Kryfo не відповів.';

  @override
  String get gifNothingFound => 'GIF не знайдено. Спробуй інші слова.';

  @override
  String get gifCouldNotLoadMore => 'Не вдалося завантажити ще';

  @override
  String get gifLoading => 'Завантаження GIF';

  @override
  String get gifCouldNotGet => 'Не вдалося отримати цей GIF. Спробуй ще раз.';

  @override
  String gifPoweredBy(String brand) {
    return 'Powered by $brand';
  }

  @override
  String gifNeverSeesYou(String brand) {
    return 'Пошук через Kryfo, $brand ніколи тебе не бачить.';
  }

  @override
  String gifTileA11y(String number) {
    return 'GIF $number';
  }

  @override
  String get gifPhoneLine => 'GIF, збережені на цьому телефоні. Нічого не йде в мережу.';

  @override
  String get gifPhoneLineDesk => 'GIF, збережені на цьому комп’ютері. Нічого не йде в мережу.';

  @override
  String get gifPhoneChoose => 'Вибрати GIF';

  @override
  String get settingsGifSearch => 'Пошук GIF';

  @override
  String get settingsGifSearchHint => 'Вимкнений, доки ти його не ввімкнеш. Сервер Kryfo шукає замість тебе, тож GIF-сервіс ніколи тебе не бачить.';

  @override
  String get shareChooseChat => 'Вибрати чат';

  @override
  String get shareNoChats => 'Чатів поки немає';

  @override
  String get shareNoOne => 'Немає з ким поділитися';

  @override
  String get shareCheckPhoto => 'Перевірити це фото';

  @override
  String get shareCheckVideo => 'Перевірити це відео';

  @override
  String get shareSendCleanLine => 'Приховані дані спершу видаляються';

  @override
  String get shareCheckLine => 'Подивіться, що в ньому є, просто на цьому телефоні';

  @override
  String shareFileOverLimit(String max) {
    return 'Файли можуть бути до $max. Цей більший.';
  }

  @override
  String get shareSendFile => 'Надіслати цей файл?';

  @override
  String shareSendFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Надіслати ці $count файлу?',
      many: 'Надіслати ці $count файлів?',
      few: 'Надіслати ці $count файли?',
      one: 'Надіслати ці $count файл?',
    );
    return '$_temp0';
  }

  @override
  String sharePhotoTooBig(String size, String max) {
    return 'Це фото важить $size. Kryfo готує фото до $max.';
  }

  @override
  String sharePhotoOverLimit(String size, String max) {
    return 'Навіть зменшене, це фото важить $size. Файли в цьому чаті можуть бути до $max.';
  }

  @override
  String get valveStillConnecting => 'Ще підключаємося… Твої повідомлення підуть, щойно зв’язок повернеться.';

  @override
  String get valveCouldNotReconnect => 'Kryfo не зміг перепідключитися. Перезапуск це виправить, а повідомлення збережуться.';

  @override
  String get valveRestartKryfo => 'Перезапустити Kryfo';

  @override
  String get updateAvailable => 'Доступне оновлення';

  @override
  String updateReady(String version) {
    return 'Kryfo $version можна завантажити';
  }

  @override
  String get settingsCheckForUpdates => 'Перевіряти оновлення';

  @override
  String get settingsCheckForUpdatesHint => 'Раз на день через Tor. Питає в kryfo.app номер нової версії й нічого не надсилає про тебе.';

  @override
  String get settingsCheckNow => 'Перевірити зараз';

  @override
  String get settingsCheckNowBusy => 'Перевіряємо…';

  @override
  String get updateOpenPage => 'Відкрити сторінку завантаження';

  @override
  String get updateNewest => 'У тебе найновіший Kryfo';

  @override
  String get updateCouldNotCheck => 'Не вдалося перевірити. Спробуй пізніше.';

  @override
  String get voiceDisguiseHere => 'Змінювати мій голос тут';

  @override
  String get chatBlockScreenshots => 'Блокувати знімки екрана';

  @override
  String get chatShotsWhenTheyUpdate => 'Стане доступно, коли співрозмовник користуватиметься останньою версією Kryfo на телефоні';

  @override
  String get chatShotsWhenTheyUpdateDesk => 'Доступно в Kryfo для Android';

  @override
  String get chatShotsBothPhones => 'Kryfo блокує знімки екрана й запис екрана цього чату на обох телефонах, а також копіювання, пересилання й збереження повідомлень одне одного.';

  @override
  String get chatShotsBlocksBoth => 'Блокує знімки екрана й запис екрана на обох телефонах, а також копіювання, пересилання й збереження повідомлень одне одного.';

  @override
  String get chatShotsBlockedHere => 'Kryfo блокує знімки екрана в цьому чаті';

  @override
  String get chatShotsMenuNote => 'У цьому чаті не можна копіювати, пересилати й зберігати чужі повідомлення';

  @override
  String get chatShotsKeptOpen => 'У цьому чаті не можна відкривати чужі файли в інших застосунках';

  @override
  String searchKeptMatches(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString збігу · відкрий чат, щоб побачити',
      many: '$countString збігів · відкрий чат, щоб побачити',
      few: '$countString збіги · відкрий чат, щоб побачити',
      one: '$countString збіг · відкрий чат, щоб побачити',
    );
    return '$_temp0';
  }

  @override
  String get savedKeptInChat => 'З чату, де заблоковано знімки екрана · відкрий чат, щоб побачити';

  @override
  String get roomShotsMenuNote => 'У цій кімнаті не можна копіювати, пересилати й зберігати чужі повідомлення';

  @override
  String get roomShotsKeptOpen => 'У цій кімнаті не можна відкривати чужі файли в інших застосунках';

  @override
  String get chatShotsYouTurnedOn => 'Ти увімкнув(-ла) блокування знімків екрана. Копіювати, пересилати й зберігати повідомлення одне одного теж не можна.';

  @override
  String get chatShotsYouTurnedOff => 'Ти вимкнув(-ла) блокування знімків екрана';

  @override
  String get chatNowPostQuantum => 'Повідомлення в цьому чаті тепер захищені постквантовим шифруванням';

  @override
  String chatShotsTheyTurnedOn(String name) {
    return '$name увімкнув(-ла) блокування знімків екрана. Копіювати, пересилати й зберігати повідомлення одне одного теж не можна.';
  }

  @override
  String chatShotsTheyTurnedOff(String name) {
    return '$name вимкнув(-ла) блокування знімків екрана';
  }

  @override
  String get roomShotsBlocked => 'Kryfo блокує знімки екрана й запис екрана цієї кімнати на кожному телефоні в ній, а також копіювання, пересилання й збереження чужих повідомлень.';

  @override
  String get roomShotsBlockedDesk => 'У цій кімнаті не можна копіювати, пересилати й зберігати повідомлення одне одного. Kryfo для Android також блокує знімки й запис екрана.';

  @override
  String get roomShotsAlwaysOn => 'У кімнаті ввімкнено завжди, на кожному телефоні';

  @override
  String get roomShotsAlwaysOnDesk => 'У кімнаті ввімкнено завжди, у Kryfo для Android';

  @override
  String get homeShotsPerChat => 'Блокування знімків екрана тепер налаштовується в кожному чаті.';

  @override
  String get homeShotsTurnOnForAll => 'Увімкнути в усіх твоїх чатах?';

  @override
  String get homeShotsTurnOn => 'Увімкнути всюди';

  @override
  String get homeShotsLeaveOff => 'Залишити вимкненим';

  @override
  String get homeShotsTheySeeIt => 'Kryfo заблокує їх і на другому телефоні, а копіювати, пересилати й зберігати повідомлення одне одного стане неможливо. Співрозмовник побачить, що це увімкнув(-ла) ти.';

  @override
  String homeShotsTurnedOn(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kryfo тепер блокує знімки екрана в $countString чату',
      many: 'Kryfo тепер блокує знімки екрана в $countString чатах',
      few: 'Kryfo тепер блокує знімки екрана в $countString чатах',
      one: 'Kryfo тепер блокує знімки екрана в $countString чаті',
    );
    return '$_temp0';
  }

  @override
  String get voiceDisguisedHere => 'Твій голос у цьому чаті змінено';

  @override
  String get voiceSlideUpToLock => 'Проведи вгору, щоб закріпити';

  @override
  String get voiceStopRecording => 'Зупинити запис';

  @override
  String get voiceDeleteNote => 'Видалити голосове';

  @override
  String get voiceDisguised => 'Змінено';

  @override
  String get voiceYourVoice => 'Твій голос';

  @override
  String get voiceDisguiseThisNote => 'Змінити голос у цьому повідомленні';

  @override
  String get voiceNotDisguised => 'Не вдалося змінити голос, тому повідомлення не надіслано';

  @override
  String get voiceNoRoom => 'На телефоні недостатньо вільного місця. Звільни трохи місця і спробуй ще раз.';

  @override
  String get voiceNoRoomDesk => 'На комп’ютері недостатньо вільного місця. Звільни трохи місця і спробуй ще раз.';

  @override
  String get voiceNoRoomNotSent => 'Не вистачило місця, щоб змінити голос, тому повідомлення не надіслано';

  @override
  String get voiceDisguising => 'Голос змінюється';

  @override
  String get voiceLockedNotSent => 'Kryfo заблокувався до надсилання голосового повідомлення, тому його не надіслано';

  @override
  String get voiceNotSent => 'Голосове повідомлення не надіслано';

  @override
  String get settingsDisguiseByDefault => 'Змінювати мій голос за замовчуванням';

  @override
  String get settingsDisguiseByDefaultHint => 'У кожному чаті це можна змінити в його меню';

  @override
  String get fileInstallerLine => 'Це інсталятор застосунку. Встановлюй застосунки лише від тих, кому довіряєш.';

  @override
  String get fileAppInstaller => 'Інсталятор застосунку';

  @override
  String get fileSaveToDevice => 'Зберегти на пристрій';

  @override
  String get fileOpenHint => 'Відкриється в іншому застосунку';

  @override
  String get fileSaved => 'Збережено';

  @override
  String fileSavedIn(String place) {
    return 'Збережено в $place';
  }

  @override
  String get fileSavedUnchecked => 'Збережено, але Kryfo не зміг перевірити копію';

  @override
  String get fileNotSaved => 'Не вдалося зберегти файл';

  @override
  String get fileNotSavedNoSpace => 'Не збережено: там замало місця';

  @override
  String fileTooBig(String size, String max) {
    return 'Цей файл важить $size. Файли можуть бути до $max.';
  }

  @override
  String get fileGoesAsItIs => 'Цей файл піде як є. Kryfo очищує фото, відео, файли PDF, Office і OpenDocument, а також аудіо.';

  @override
  String get fileSomeGoAsTheyAre => 'Фото, відео, документи й аудіо очищуються. Інші файли надсилаються як є.';

  @override
  String get voiceStoppedAtLimit => 'Голосові повідомлення зупиняються на 30 хвилинах. Прослухай і надішли.';

  @override
  String get gettingMessagesHelperBody => 'Його сервер бачить твою IP-адресу і коли приходять повідомлення.\nАле не їхній зміст. Одразу й легко.';

  @override
  String get gettingMessagesHelperUseOnion => 'Перейти на «Приватний»';

  @override
  String get gettingMessagesHelperSetUp => 'Налаштувати';

  @override
  String get gettingMessagesHelperNote => 'До справжніх пробуджень домішуються фальшиві, тож серверу помічника важче зрозуміти, коли приходять справжні повідомлення. Власний сервер помічника повідомляє нашому ретранслятору свою адресу. Приховані чати, кімнати понад перші кілька і час від часу звичайний контакт, приблизно один місяць із п’яти, чекають на перевірку, яку Kryfo однаково робить кожні 15 хвилин.';

  @override
  String get gettingMessagesHelperOnionOnly => 'Потрібен «Приватний»';

  @override
  String get gettingMessagesHelperChecking => 'Перевіряємо…';

  @override
  String get gettingMessagesHelperRelayNotYet => 'Наш ретранслятор поки цього не пропонує';

  @override
  String get helperSheetNeedTitle => 'Потрібен застосунок-помічник';

  @override
  String get helperSheetNeedLine => 'Помічник тримає одне легке з’єднання для всіх застосунків і будить Kryfo, коли щось приходить. Підійде будь-який помічник UnifiedPush, наприклад ntfy.';

  @override
  String get helperSheetGetNtfy => 'Встановити ntfy';

  @override
  String get helperSheetOtherApps => 'Інші помічники';

  @override
  String get helperSheetPickTitle => 'Обери помічника';

  @override
  String get helperSheetPickLine => 'Kryfo просить його лише розбудити застосунок. Твої повідомлення ніколи не проходять через нього.';

  @override
  String helperSheetSetUp(Object name) {
    return '$name налаштовано';
  }

  @override
  String helperSheetNoAnswer(Object name) {
    return '$name не відповів. Спробуй ще раз.';
  }

  @override
  String get homeHelperGoneTitle => 'Твій помічник зник';

  @override
  String get homeHelperGoneLine => 'Kryfo робить перевірку кожні 15 хвилин, доки ти не обереш інший спосіб.';

  @override
  String get homeHelperGoneChoose => 'Обрати інший спосіб';

  @override
  String get homeHelperRelayTitle => 'Ретранслятор більше не будить Kryfo';

  @override
  String get gettingMessagesHelperRefused => 'Наш ретранслятор зараз не приймає частину реєстрацій цього телефона. Ці чати приходять із перевіркою кожні 15 хвилин, а Kryfo далі пробує. Може допомогти й інший помічник або інший сервер.';

  @override
  String albumLabel(Object count) {
    return 'Альбом · об’єктів: $count';
  }

  @override
  String albumCounter(Object at, Object total) {
    return '$at з $total';
  }

  @override
  String albumMore(Object count) {
    return 'Ще $count';
  }

  @override
  String get albumOnItsWay => 'У дорозі';

  @override
  String get albumQuoted => 'Альбом';

  @override
  String get albumUnsendTitle => 'Відкликати цей альбом?';

  @override
  String get mediaSendAddMore => 'Додати ще';

  @override
  String get mediaSendRemove => 'Прибрати';

  @override
  String get mediaSendProtect => 'Захистити від знімків екрана';

  @override
  String get mediaSendProtectedOn => 'Захищено · знімки екрана заблоковано';

  @override
  String mediaSendUpTo(Object count) {
    return 'Не більше $count за раз';
  }

  @override
  String get mediaSendVideo => 'Надіслати відео';

  @override
  String get requestSenderMediaLater => 'Фото й файли відкриються, коли співрозмовник прийме тебе: так безпечніше для вас обох.';

  @override
  String get requestReceiverMediaLater => 'Фото й файли відкриються, коли ти приймеш співрозмовника: так безпечніше для тебе.';

  @override
  String get groupEndedYou => 'Ти завершив(-ла) цю групу';

  @override
  String groupEndedBy(Object name) {
    return '$name завершив(-ла) цю групу';
  }

  @override
  String get groupEndedBar => 'Цю групу завершено';

  @override
  String get groupInfoEndGroup => 'Завершити групу';

  @override
  String get groupInfoEndThisGroup => 'Завершити цю групу для всіх?';

  @override
  String get groupInfoEndGroupLine => 'Її буде видалено для всіх: її повідомлення й медіа зникнуть з телефона кожного учасника з оновленням.';

  @override
  String get groupInfoEndGroupLineDesk => 'Її буде видалено для всіх: її повідомлення й медіа зникнуть з пристрою кожного учасника з оновленням.';

  @override
  String get groupInfoDeleteGroup => 'Видалити групу';

  @override
  String get groupInfoDeleteThisGroup => 'Видалити цю групу?';

  @override
  String get groupInfoDeleteGroupLine => 'Завершена група зникне зі списку чатів.';

  @override
  String get groupEndedOldNotice => 'Я завершив(-ла) цю групу, тож писати в ній більше не можна. Онови Kryfo, щоб бачити її завершеною.';

  @override
  String get groupInfoEndGroupDetail => 'Kryfo видаляє її з телефона кожного учасника, у якого є оновлення.';

  @override
  String get groupInfoEndGroupDetailDesk => 'Kryfo видаляє її з пристрою кожного учасника, у якого є оновлення.';

  @override
  String get translateAction => 'Перекласти';

  @override
  String get translateShowOriginal => 'Показати оригінал';

  @override
  String translateBarTo(Object language) {
    return 'Перекласти · $language';
  }

  @override
  String get translateBarMore => 'Параметри перекладу';

  @override
  String translateBarNever(Object language) {
    return 'Не пропонувати · $language';
  }

  @override
  String get translateBarHide => 'Сховати в цьому чаті';

  @override
  String get translateWorking => 'Переклад…';

  @override
  String get translateFailed => 'Не вдалося перекласти';

  @override
  String translateNotAvailable(String language) {
    return 'Переклад для мови «$language» поки недоступний';
  }

  @override
  String translateFrom(Object language) {
    return 'Переклад · $language';
  }

  @override
  String get translateViaEnglish => 'Перекладено через англійську';

  @override
  String get translateLangZh => 'Китайська';

  @override
  String translatePackTitle(Object language) {
    return 'Переклад на цьому телефоні: $language';
  }

  @override
  String translatePackTitleDesk(Object language) {
    return 'Переклад на цьому комп’ютері: $language';
  }

  @override
  String translatePackLine(Object language, Object size) {
    return 'Повідомлення перекладаються на цьому телефоні й нікуди з нього не йдуть. Для цього потрібен мовний пакет «$language», близько $size, який один раз завантажується через Tor.';
  }

  @override
  String translatePackLineDesk(Object language, Object size) {
    return 'Повідомлення перекладаються на цьому комп’ютері й нікуди з нього не йдуть. Для цього потрібен мовний пакет «$language», близько $size, який один раз завантажується через Tor.';
  }

  @override
  String translatePackLineFast(Object language, Object size) {
    return 'Повідомлення перекладаються на цьому телефоні й нікуди з нього не йдуть. Для цього потрібен мовний пакет «$language», близько $size, який один раз завантажується з нашого сервера.';
  }

  @override
  String translatePackLineFastDesk(Object language, Object size) {
    return 'Повідомлення перекладаються на цьому комп’ютері й нікуди з нього не йдуть. Для цього потрібен мовний пакет «$language», близько $size, який один раз завантажується з нашого сервера.';
  }

  @override
  String get translatePackNoLib => 'Переклад не працює на цьому телефоні.';

  @override
  String get translatePackNoLibDesk => 'Переклад не працює на цьому комп’ютері.';

  @override
  String translateDownload(Object size) {
    return 'Завантажити · близько $size';
  }

  @override
  String get translateDownloadAnyway => 'Усе одно завантажити зараз';

  @override
  String get translateResume => 'Продовжити завантаження';

  @override
  String translateProgress(Object done, Object total) {
    return '$done з $total';
  }

  @override
  String get translateFinishing => 'Перевірка файлів…';

  @override
  String translateInstalled(Object size) {
    return 'На цьому телефоні · $size';
  }

  @override
  String translateInstalledDesk(Object size) {
    return 'На цьому комп’ютері · $size';
  }

  @override
  String get translateNeedsWifi => 'Увімкнено «Лише через Wi-Fi», а телефон не підключений до Wi-Fi.';

  @override
  String get translateNeedsWifiDesk => 'Увімкнено «Лише через Wi-Fi», а комп’ютер не підключений до Wi-Fi.';

  @override
  String get translateFailNoTor => 'Tor ще не підключений. Спробуйте знову, коли він підключиться.';

  @override
  String get translateFailNetwork => 'Завантаження перервалося. Спробуйте знову, і воно продовжиться з того ж місця.';

  @override
  String get translateFailBadFile => 'Файл не збігся з тим, що очікує Kryfo, і його видалено. Спробуйте знову.';

  @override
  String get translateFailNoEngine => 'На цьому телефоні не можна завантажити мовні пакети.';

  @override
  String get translateFailNoEngineDesk => 'На цьому комп’ютері не можна завантажити мовні пакети.';

  @override
  String translatePaused(Object size) {
    return 'Пауза · завантажено $size';
  }

  @override
  String get translateSettingsTitle => 'Переклад';

  @override
  String get translateSettingsRow => 'Переклад повідомлень';

  @override
  String get translateSettingsHint => 'На цьому телефоні, ніколи на сервері';

  @override
  String get translateSettingsHintDesk => 'На цьому комп’ютері, ніколи на сервері';

  @override
  String get translatePacksSection => 'Мовні пакети';

  @override
  String translateNotDownloaded(Object size) {
    return 'Не завантажено · близько $size';
  }

  @override
  String get translateDownloading => 'Завантажується через Tor';

  @override
  String get translateDownloadingFast => 'Завантажується...';

  @override
  String get translateLanguagesSection => 'Мови';

  @override
  String get translateMyLanguages => 'Мови, які я читаю';

  @override
  String get translateMyLanguagesHint => 'Повідомлення цими мовами не пропонується перекладати.';

  @override
  String get translateInto => 'Перекладати на';

  @override
  String get translateAppLanguage => 'Мова застосунку';

  @override
  String get translateBehaviourSection => 'Завантаження та чати';

  @override
  String get translateAutoDefault => 'Перекладати чати автоматично';

  @override
  String get translateAutoDefaultHint => 'Для чатів, де ви не налаштували це самі. У кожному чаті можна ввімкнути чи вимкнути.';

  @override
  String get translateWifiOnly => 'Завантажувати пакети лише через Wi-Fi';

  @override
  String get translatePrivacyTitle => 'Що лишається приватним';

  @override
  String get translatePrivacyNote => 'Переклад відбувається на цьому телефоні. Повідомлення нікуди не надсилаються для перекладу. Під час завантаження пакета сервер дізнається, який це пакет. Завантаження йде через Tor, тож сервер не знає, хто його запросив.';

  @override
  String get translatePrivacyNoteDesk => 'Переклад відбувається на цьому комп’ютері. Повідомлення нікуди не надсилаються для перекладу. Під час завантаження пакета сервер дізнається, який це пакет. Завантаження йде через Tor, тож сервер не знає, хто його запросив.';

  @override
  String get translatePrivacyNoteFast => 'Переклад відбувається на цьому телефоні. Повідомлення нікуди не надсилаються для перекладу. Під час завантаження пакета сервер дізнається, який це пакет. На режимі «Швидкий» він приходить прямо з нашого сервера. Ми бачимо, який це пакет, і нічого не записуємо.';

  @override
  String get translatePrivacyNoteFastDesk => 'Переклад відбувається на цьому комп’ютері. Повідомлення нікуди не надсилаються для перекладу. Під час завантаження пакета сервер дізнається, який це пакет. На режимі «Швидкий» він приходить прямо з нашого сервера. Ми бачимо, який це пакет, і нічого не записуємо.';

  @override
  String get translateAutoInChat => 'Перекладати автоматично';

  @override
  String get translateAutoInChatHint => 'Повідомлення іншими мовами показуються в перекладі. Оригінал за один дотик.';

  @override
  String get translateAlwaysChat => 'Завжди перекладати цей чат';

  @override
  String translateNeverDone(Object language) {
    return 'Повідомлення лишаються як є · $language';
  }

  @override
  String get translateUndo => 'Скасувати';

  @override
  String get translateNeverSection => 'Не пропонувати';

  @override
  String get translateOfferAllAgain => 'Пропонувати знову всі';

  @override
  String get translateOfferAgain => 'Пропонувати знову';

  @override
  String get translateOnHint => 'Пропонується під повідомленнями іншими мовами';

  @override
  String get translatePrivacyKept => 'Переклади зберігаються зашифрованими разом із чатом на цьому телефоні й видаляються разом із ним.';

  @override
  String get translatePrivacyKeptDesk => 'Переклади зберігаються зашифрованими разом із чатом на цьому комп’ютері й видаляються разом із ним.';

  @override
  String get translateOffDeletes => 'Якщо вимкнути, збережені переклади видаляться.';

  @override
  String get bridgesNoneUntilOnion => 'Нічого, доки не ввімкнено Onion';

  @override
  String get bridgesRelayThisNetworkSees => 'Режим «Швидкий» проходить там, де Tor заблоковано, але ця мережа може бачити, що ти підключаєшся до Kryfo.';

  @override
  String get settingsLicences => 'Ліцензії';

  @override
  String get settingsLicencesValue => 'З чого зроблено Kryfo';

  @override
  String get licencesKryfoLine => 'Kryfo є вільною програмою за ліцензією GNU General Public License версії 3 або новішої. Будь-хто може читати, змінювати й поширювати її код.';

  @override
  String get licencesSourceCode => 'Вихідний код';

  @override
  String get licencesSignalTitle => 'Протокол Signal';

  @override
  String licencesSignalLine(String version) {
    return 'Kryfo містить libsignal $version від Signal за ліцензією GNU Affero General Public License версії 3. Її вихідний код є на github.com/signalapp/libsignal і поруч із кожним випуском Kryfo.';
  }

  @override
  String get licencesAgplText => 'GNU AGPL 3.0, повний текст';

  @override
  String get licencesSignalSource => 'Вихідний код libsignal';

  @override
  String get licencesParts => 'Складники з відкритим кодом';

  @override
  String get licencesInSignal => 'У бібліотеці Signal';

  @override
  String get licencesInApp => 'У застосунку';

  @override
  String licencesPartCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString складника',
      many: '$countString складників',
      few: '$countString складники',
      one: '$countString складник',
    );
    return '$_temp0';
  }

  @override
  String get licencesGplText => 'GNU GPL 3.0, повний текст';

  @override
  String get licencesInEngine => 'У мережевому рушії';

  @override
  String get licencesLoadFailed => 'Не вдалося завантажити';

  @override
  String get licencesInVoice => 'У розпізнаванні голосу';

  @override
  String get licencesInTranslation => 'У перекладі повідомлень';

  @override
  String get settingsCopyLinkHint => 'Скопіювати посилання';

  @override
  String get motionNoRelayYet => 'РЕТРАНСЛЯТОРА ПОКИ НЕМАЄ';

  @override
  String get motionTheRouteIsUp => 'Маршрут побудовано';

  @override
  String get motionMessagesGoOnceARelay => 'Повідомлення підуть, щойно ретранслятор відповість цим маршрутом.';

  @override
  String get motionOffline => 'ОФЛАЙН';

  @override
  String get motionNoNetwork => 'Немає мережі';

  @override
  String get motionTorPicksUpAgain => 'Без мережі нічого не йде. Tor продовжить, щойно вона з’явиться.';

  @override
  String deliveryModeStateLast(String state, Object last) {
    return '$state · $last';
  }

  @override
  String homeWaitingState(int count, String state) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count в черзі · $state',
    );
    return '$_temp0';
  }

  @override
  String get settingsIconAndNotifications => 'Значок і сповіщення';

  @override
  String iconSettingsValue(String icon) {
    return '$icon, прості сповіщення';
  }

  @override
  String get iconSectionTitle => 'Значок застосунку';

  @override
  String get iconHint => 'Головний екран і список застосунків показують цей значок і цю назву замість Kryfo.';

  @override
  String get iconHintKryfo => 'Обери звичайний значок і назву для головного екрана та списку застосунків.';

  @override
  String get iconWhatChanges => 'Що це змінює';

  @override
  String iconConfirmTitle(String name) {
    return 'Змінити значок на «$name»?';
  }

  @override
  String iconConfirmLine(String name) {
    return 'Kryfo закриється й відкриється знову. Якщо значок зникне з головного екрана, знайди «$name» серед застосунків і постав його назад.';
  }

  @override
  String get iconConfirmButton => 'Змінити значок';

  @override
  String get iconNoPinLine => 'Хто натисне на нього, побачить Kryfo. Задай PIN-код застосунку, і замість цього буде поле для PIN-коду.';

  @override
  String get iconSetPin => 'Задати PIN-код';

  @override
  String iconChanged(String name) {
    return 'Значок змінено на «$name»';
  }

  @override
  String iconPreviewLabel(String name) {
    return 'На головному екрані буде «$name»';
  }

  @override
  String iconButtonLabel(String name) {
    return '$name, значок застосунку';
  }

  @override
  String get notifShowAll => 'Ім’я і повідомлення';

  @override
  String get notifShowNew => 'Лише «Нове повідомлення»';

  @override
  String get notifShowPlain => 'Прості';

  @override
  String get notifPlainHint => 'Без імені, без повідомлення, без кольорів Kryfo. Нейтральний значок і один рядок.';

  @override
  String get notifPlainLine => 'Щось нове';

  @override
  String get notifPlainChannel => 'Оповіщення';

  @override
  String get notifHeaderLimit => 'Угорі кожного сповіщення й далі написано Kryfo. Android не дає застосункам це змінювати.';

  @override
  String get gettingMessagesWhatShows => 'Що видно у сповіщеннях';

  @override
  String get iconSheetChangesTitle => 'Що змінюється';

  @override
  String get iconSheetChanges => 'Значок і назва на головному екрані та в списку застосунків, меню «Поділитися» й екран недавніх застосунків. З простими сповіщеннями ще й те, що в них видно.';

  @override
  String get iconSheetStaysTitle => 'Що лишається Kryfo';

  @override
  String get iconSheetStays => 'Верхній рядок кожного сповіщення, сторінки налаштувань і батареї телефона, магазин застосунків і сам Kryfo, коли його хтось відкриває.';

  @override
  String get iconSheetGlance => 'Це витримає погляд на головний екран. Від того, хто переглядає налаштування телефона, це Kryfo не сховає.';

  @override
  String get iconSheetPrivateSpace => 'Телефон може мати свій спосіб сховати застосунки: приватний простір, у його налаштуваннях.';

  @override
  String get iconSheetSecureFolder => 'Телефон може мати свій спосіб сховати застосунки: захищену папку, у його налаштуваннях.';

  @override
  String get iconSheetXiaomi => 'Телефон може мати свій спосіб сховати застосунки: приховані застосунки, у його налаштуваннях.';

  @override
  String get androidIconNotes => 'Нотатки';

  @override
  String get androidIconWeather => 'Погода';

  @override
  String get androidIconTasks => 'Завдання';

  @override
  String get androidIconNews => 'Новини';

  @override
  String get androidServiceTitlePlain => 'Активно';

  @override
  String get lockStateUnlockPlain => 'Розблокувати';

  @override
  String get iconSheetSaves => 'Поки ввімкнено простий значок, нові фото, відео й файли зберігаються зі звичайними назвами у звичайні папки телефона. Те, що вже збережено, лишається на місці.';

  @override
  String get deliveryModeGooglePush => 'Пуш від Google';

  @override
  String get deliveryModeGoogle => 'Google';

  @override
  String get notificationsLead => 'Як нові повідомлення потрапляють на цей телефон, як звучать і що показують. Це можна змінити будь-коли.';

  @override
  String get notificationsLeadDesk => 'Як нові повідомлення потрапляють на цей комп’ютер, як звучать і що показують. Це можна змінити будь-коли.';

  @override
  String get notificationsHowTheyReachYou => 'Як до тебе доходять повідомлення';

  @override
  String get notificationsRecommended => 'Радимо';

  @override
  String get notificationsGoogleBody => 'Google бачить, коли твій телефон прокидається.\nАле не хто написав і що сказано.\nОдразу й ощадно для батареї.';

  @override
  String get notificationsGoogleOnFast => 'На режимі «Швидкий» наші сервери бачать твій IP, поки будять телефон, але ми його ніколи не зберігаємо.';

  @override
  String get notificationsGoogleStarting => 'Вмикаємо…';

  @override
  String get notificationsGoogleNoStart => 'Пуш від Google не запустився. Перевір з’єднання і спробуй ще раз.';

  @override
  String get notificationsGoogleNote => 'До справжніх пробуджень домішуються фальшиві, тож Google важче зрозуміти, коли приходять справжні повідомлення. Наш ретранслятор зберігає лише адреси, які не може пов’язати між собою. Служба пушів працює на нашому другому сервері. Разом два сервери могли б їх пов’язати, а з допомогою Google і з твоїм обліковим записом Google. Вилучити один недостатньо, але обома керуємо ми, тож ми могли б. Якщо для тебе це важливо, обери інший спосіб. Приховані чати, кімнати понад перші кілька і час від часу звичайний контакт, приблизно один місяць із п’яти, чекають на перевірку, яку Kryfo однаково робить кожні 15 хвилин.';

  @override
  String get notificationsGoogleRefused => 'Наш ретранслятор зараз не приймає частину реєстрацій цього телефона. Ці чати приходять із перевіркою кожні 15 хвилин, а Kryfo пробує далі.';

  @override
  String get notificationsSoundAndVibration => 'Звук і вібрація';

  @override
  String get notificationsSoundHint => 'У налаштуваннях самого Android';

  @override
  String get notificationsEachShows => 'Сповіщення показує';

  @override
  String get notificationsBatteryTips => 'Поради щодо батареї';

  @override
  String get notificationsBatteryAllowed => 'Дозволено';

  @override
  String get notificationsBatteryNotYet => 'Не дозволено';

  @override
  String get notificationsMakerSwitch => 'Перемикач виробника';

  @override
  String get onboardingHowYourMessages => 'Як *подорожують* твої повідомлення.';

  @override
  String get onboardingRouteLead => 'Це можна змінити будь-коли в налаштуваннях.';

  @override
  String get onboardingRoutePrivateCost => 'Через Tor. Повідомлення йде кілька секунд.';

  @override
  String get onboardingRoutePrivateGain => 'Ніхто не дізнається твою IP-адресу, навіть наші сервери.';

  @override
  String get onboardingRouteFastCost => 'Наші сервери бачать твою IP-адресу, поки ти підключений.\nТвоя мережа може бачити, що ти користуєшся Kryfo.';

  @override
  String get onboardingRouteFastGain => 'Без Tor: швидше й ощадніше для батареї.';

  @override
  String get onboardingRouteBlockedLead => 'Kryfo лишається в Tor, за потреби через міст.\n«Швидкий» є в налаштуваннях, якщо знадобиться.';

  @override
  String get onboardingRouteBlockedGain => 'Сам знаходить обхід блокувань.';

  @override
  String get onboardingDeliveryHeadline => 'Коли *приходять* повідомлення.';

  @override
  String get onboardingDeliveryLead => 'Це можна змінити будь-коли в розділі «Сповіщення».';

  @override
  String get homeGoogleTitle => 'Пуш від Google уже тут';

  @override
  String get homeGoogleLine => 'Одразу й ощадливо для батареї. Google бачить, коли телефон будять, але не хто написав і що сказано.';

  @override
  String get homeGoogleUse => 'Увімкнути';

  @override
  String get homeGoogleOn => 'Пуш від Google увімкнено';

  @override
  String get homeGoogleGoneTitle => 'Пуш від Google недоступний';

  @override
  String get appNotificationsLink => 'Сповіщення →';

  @override
  String devGooglePushes(int got, int low) {
    return 'Пуші Google $got · знижено $low';
  }

  @override
  String get passFieldLabel => 'Парольна фраза';

  @override
  String get padUseLetters => 'Ввести літерами';

  @override
  String get padUseDigits => 'Ввести цифрами';

  @override
  String get passWeak => 'Слабка';

  @override
  String get passFair => 'Середня';

  @override
  String get passStrong => 'Надійна';

  @override
  String passStrengthIs(Object level) {
    return 'Надійність: $level';
  }

  @override
  String get lockKeyBusy => 'Чип безпеки телефона зайнятий. Спробуйте ще раз за хвилину.';

  @override
  String get lockKeyLocked => 'Розблокуйте телефон один раз його власним PIN-кодом і спробуйте знову.';

  @override
  String get lockKeyWaiting => 'Чип безпеки телефона ще перевіряє';

  @override
  String get lockKeyLost => 'Телефон втратив ключ, яким перевіряються ваші PIN-коди, тож деякі з них можуть не відкрити. Kryfo можна скинути й відновити з резервної копії.';

  @override
  String get lockKeyReset => 'Скинути Kryfo';

  @override
  String get lockKeyResetTitle => 'Скинути Kryfo?';

  @override
  String get lockKeyResetLine => 'Усе, що є в Kryfo на цьому телефоні, буде видалено, і Kryfo закриється. Потім можна відновити резервну копію. Приховані чати повернуться лише з копії, зробленої, поки вони були відкриті.';

  @override
  String get lockKeyResetSureTitle => 'Цього не можна скасувати';

  @override
  String get lockKeyResetSureLine => 'Усі чати, ключі й налаштування Kryfo на цьому телефоні буде видалено просто зараз.';

  @override
  String get lockKeyResetSure => 'Видалити все';

  @override
  String get flowVaultPassLine => 'Щонайменше 12 символів. Клавіатура телефона бачить, що ви вводите, тож виберіть ту, що не запам’ятовує й не синхронізує слова.';

  @override
  String get flowVaultPassLineDesk => 'Щонайменше 12 символів. Виберіть таку, яку ви більше ніде не використовуєте.';

  @override
  String get flowVaultPassAgain => 'Та сама парольна фраза ще раз';

  @override
  String get cardTitle => 'Завершіть оновлення безпеки';

  @override
  String get cardLine => 'Якщо ви користуєтеся іншими PIN-кодами, введіть кожен тут один раз.';

  @override
  String get cardType => 'Ввести PIN-код';

  @override
  String get cardAnswer => 'Готово. Введіть ще один або натисніть «Готово», коли закінчите.';

  @override
  String get keyLine => 'Ваші PIN-коди працюють лише на цьому телефоні. Якщо телефон колись утратить ключ, яким вони перевіряються, доведеться скинути Kryfo й відновити резервну копію. Приховані чати повернуться лише з копії, зробленої, поки вони були відкриті.';

  @override
  String get keyLineUnlocked => 'Ваші PIN-коди працюють лише на цьому телефоні й лише поки він розблокований. Якщо телефон колись утратить ключ, яким вони перевіряються, доведеться скинути Kryfo й відновити резервну копію. Приховані чати повернуться лише з копії, зробленої, поки вони були відкриті.';

  @override
  String get keyLineScreenLock => 'Увімкніть блокування екрана на телефоні, щоб цей захист діяв і тоді, коли він заблокований.';

  @override
  String get fileServerTryLater => 'Файловий сервер зараз заповнений. Спробуй трохи згодом.';

  @override
  String fileTooBigUntilUpdate(String size, String max) {
    return 'Цей файл важить $size. У цьому чаті можна надсилати файли до $max, доки всі не оновлять Kryfo.';
  }

  @override
  String fileOverUntilUpdate(String max) {
    return 'У цьому чаті можна надсилати файли до $max, доки всі не оновлять Kryfo. Цей більший.';
  }

  @override
  String get fileDayLimit => 'Сьогодні ти вже надіслав багато великих файлів. Спробуй завтра.';

  @override
  String get groupShotsBlocksAll => 'Блокує знімки екрана й запис екрана на кожному телефоні в цій групі, а також копіювання, пересилання й збереження повідомлень одне одного.';

  @override
  String get groupShotsBlocksAllDesk => 'Забороняє тут копіювати, пересилати й зберігати повідомлення одне одного. Kryfo для Android також блокує знімки й запис екрана.';

  @override
  String get groupShotsStartsWhenAll => 'Чекаємо, доки всі тут зможуть блокувати знімки екрана на своєму пристрої';

  @override
  String get groupShotsOnForAll => 'Увімкнено для всіх тут';

  @override
  String get groupShotsOnForAllDesk => 'Увімкнено в Kryfo для Android';

  @override
  String get groupShotsOffAdminOnly => 'Вимкнено. Змінити це може лише адмін';

  @override
  String get groupShotsWaitAdminOnly => 'Чекаємо, доки всі тут зможуть блокувати знімки екрана на своєму пристрої. Змінити це може лише адмін';

  @override
  String get groupShotsOnAdminOnly => 'Увімкнено для всіх тут. Змінити це може лише адмін';

  @override
  String get groupShotsOnAdminOnlyDesk => 'Увімкнено в Kryfo для Android. Змінити це може лише адмін';

  @override
  String groupShotsWaitingFor(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Чекає на $countString людини',
      many: 'Чекає на $countString людей',
      few: 'Чекає на $countString людей',
      one: 'Чекає на $countString людину',
    );
    return '$_temp0';
  }

  @override
  String get groupShotsWaitingTitle => 'Поки не охоплені';

  @override
  String get groupShotsWaitingHint => 'Блокування знімків екрана пошириться на всіх, коли пристрої цих людей зможуть блокувати знімки. Торкніться людини, щоб вилучити її з групи.';

  @override
  String get groupShotsNeedsUpdate => 'Поки не може блокувати знімки екрана на своєму пристрої або відтоді не був у мережі';

  @override
  String get groupShotsBlockedByYou => 'Заблоковано тобою';

  @override
  String get groupShotsYouTurnedOnWait => 'Ви ввімкнули блокування знімків екрана. Воно діятиме для всіх, коли всі тут зможуть блокувати знімки на своєму пристрої.';

  @override
  String groupShotsTheyTurnedOnWait(String name) {
    return '$name вмикає блокування знімків екрана. Воно діятиме для всіх, коли всі тут зможуть блокувати знімки на своєму пристрої.';
  }

  @override
  String get groupShotsStarted => 'Блокування знімків екрана ввімкнено для всіх тут. Копіювати, пересилати й зберігати повідомлення одне одного теж не можна.';

  @override
  String get groupShotsStartedDesk => 'Блокування знімків екрана ввімкнено в Kryfo для Android. Копіювати, пересилати й зберігати повідомлення одне одного теж не можна.';

  @override
  String get groupShotsPaused => 'Хтось тут поки не може блокувати знімки екрана на своєму пристрої. Блокування знову діятиме для всіх, коли це стане можливо.';

  @override
  String get groupShotsCantYet => 'Поки не може блокувати знімки екрана';

  @override
  String get groupShotsAddTitle => 'Однаково додати?';

  @override
  String get groupShotsAddPauses => 'Блокування знімків екрана не діятиме для всіх тут, доки вони не зможуть блокувати знімки на своєму пристрої.';

  @override
  String get groupShotsLeaveStays => 'Блокування знімків екрана залишиться як є.';

  @override
  String get groupShotsBlockedHere => 'Kryfo блокує знімки екрана в цій групі';

  @override
  String get groupShotsBlockedHereDesk => 'У цій групі не можна копіювати, пересилати й зберігати';

  @override
  String get groupShotsMenuNote => 'У цій групі не можна копіювати, пересилати й зберігати чужі повідомлення';

  @override
  String get groupShotsKeptOpen => 'У цій групі не можна відкривати чужі файли в інших застосунках';

  @override
  String get groupShotsOldNotice => 'Я увімкнув(-ла) блокування знімків екрана в цій групі. Твій Kryfo поки так не вміє, будь ласка, онови його.';

  @override
  String get captureShotTaken => 'Зроблено знімок екрана. Більше ніхто про це не дізнався.';

  @override
  String get captureRecording => 'Цей екран записується. Більше ніхто про це не дізнався.';

  @override
  String get settingsDevices => 'Пристрої';

  @override
  String get devicesLinkedDevices => 'Пов’язані пристрої';

  @override
  String get devicesThisPhoneOnly => 'Лише цей телефон';

  @override
  String get devicesThisPhoneOnlyDesk => 'Лише цей комп’ютер';

  @override
  String get devicesNameSeparator => ', ';

  @override
  String get devicesThisPhone => 'Цей телефон';

  @override
  String get devicesThisPhoneDesk => 'Цей комп’ютер';

  @override
  String get devicesOnlyThisPhone => 'Лише цей телефон може пов’язувати й прибирати пристрої';

  @override
  String get devicesOnlyThisPhoneDesk => 'Лише цей комп’ютер може пов’язувати й прибирати пристрої';

  @override
  String devicesLinkedOn(Object date) {
    return 'Пов’язано $date';
  }

  @override
  String get devicesUsedToday => 'Використано сьогодні';

  @override
  String get devicesUsedThisWeek => 'Використано цього тижня';

  @override
  String get devicesUsedThisMonth => 'Використано цього місяця';

  @override
  String get devicesNotUsedYet => 'Ще не використано';

  @override
  String get devicesUnlinksToday => 'Відв’яжеться сьогодні, якщо його не відкрити';

  @override
  String get devicesUnlinksTomorrow => 'Відв’яжеться завтра, якщо його не відкрити';

  @override
  String devicesUnlinksSoon(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String daysString = daysNumberFormat.format(days);

    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Відв’яжеться через $daysString дня, якщо його не відкрити',
      many: 'Відв’яжеться через $daysString днів, якщо його не відкрити',
      few: 'Відв’яжеться через $daysString дні, якщо його не відкрити',
      one: 'Відв’яжеться через $daysString день, якщо його не відкрити',
    );
    return '$_temp0';
  }

  @override
  String get devicesEmptyTitle => 'Kryfo на комп’ютері';

  @override
  String get devicesEmptyLine => 'Пов’яжіть комп’ютер, щоб читати й надсилати з нього повідомлення.';

  @override
  String get devicesContactsSeeNothing => 'Застосунки ваших контактів не показують ваші пристрої.';

  @override
  String get devicesUnusedRule => 'Пристрій, який не відкривали 30 днів, сам відв’язується й стирає з себе ваші чати.';

  @override
  String get devicesFull => 'Усі місця для пристроїв зайняті. Приберіть один, щоб пов’язати інший.';

  @override
  String get devicesLinkADevice => 'Пов’язати пристрій';

  @override
  String get devicesRemoveAll => 'Прибрати всі інші пристрої';

  @override
  String get devicesRemoveAllTitle => 'Прибрати всі інші пристрої?';

  @override
  String get devicesRemoveAllLine => 'Коли застосунки ваших контактів отримають зміну, вони перестануть отримувати нові повідомлення й не зможуть писати від вашого імені. На цьому телефоні все залишиться.';

  @override
  String get devicesRemoveAllYes => 'Прибрати всі';

  @override
  String get devicesRemovedAll => 'Тепер лише цей телефон';

  @override
  String devicesRemoveTitle(Object name) {
    return 'Прибрати $name?';
  }

  @override
  String get devicesRemoveLine => 'Коли застосунки ваших контактів отримають зміну, він перестане отримувати нові повідомлення й не зможе писати від вашого імені. Він зітре ваші чати, коли наступного разу буде в мережі.';

  @override
  String get devicesRemove => 'Прибрати';

  @override
  String devicesRemoved(Object name) {
    return '$name прибрано';
  }

  @override
  String get devicesRename => 'Перейменувати';

  @override
  String devicesRenameTitle(Object name) {
    return 'Перейменувати $name';
  }

  @override
  String get devicesRenameLine => 'Цю назву бачите лише ви. Ваші контакти її не бачать.';

  @override
  String get devicesNameComputer => 'Комп’ютер';

  @override
  String get devicesDeviceCode => 'Код пристрою';

  @override
  String get devicesDeviceCodeLine => 'Той самий код видно на самому пристрої, у налаштуваннях.';

  @override
  String get devicesLinkStep1 => 'Відкрийте Kryfo на комп’ютері. Він покаже код.';

  @override
  String get devicesLinkStep2 => 'Відскануйте код цим телефоном.';

  @override
  String get devicesLinkStep3 => 'Перевірте, що на обох екранах ті самі шість цифр.';

  @override
  String get devicesHistory => 'Історія';

  @override
  String get devicesHistoryCopy => 'Перенести мої чати';

  @override
  String get devicesHistoryCopyHint => 'Ваші повідомлення, а також фото, відео й голосові за останні 30 днів.';

  @override
  String get devicesHistoryNone => 'Лише контакти й групи';

  @override
  String get devicesHistoryNoneHint => 'Вони переносяться без повідомлень.';

  @override
  String get devicesSkipMedia => 'Без фото й відео';

  @override
  String get devicesSkipMediaHint => 'Переноситься лише текст. Швидше, і на пристрої менше зберігається.';

  @override
  String get devicesHiddenStay => 'Приховані чати й приманка лишаються на цьому телефоні.';

  @override
  String get devicesHiddenStayDesk => 'Приховані чати й приманка лишаються на цьому комп’ютері.';

  @override
  String get devicesScanCode => 'Сканувати код';

  @override
  String get devicesLinkReaching => 'Зв’язуємося з пристроєм';

  @override
  String get devicesLinkReachingLine => 'Тримайте Kryfo відкритим на обох. Через Tor це може тривати хвилину.';

  @override
  String get devicesLinkCompare => 'Цифри збігаються?';

  @override
  String get devicesLinkCompareLine => 'Новий пристрій теж показує шість цифр. Пов’язуйте, лише якщо вони ті самі.';

  @override
  String get devicesLinkMatch => 'Збігаються';

  @override
  String get devicesLinkNoMatch => 'Не збігаються';

  @override
  String get devicesLinkLinking => 'Пов’язуємо';

  @override
  String get devicesLinkLinkingLine => 'Налаштовуємо новий пристрій. Тримайте обидва відкритими.';

  @override
  String get devicesLinkDone => 'Пристрій пов’язано';

  @override
  String get devicesLinkDoneLine => 'Він є в розділі Пов’язані пристрої. Там його можна перейменувати або прибрати.';

  @override
  String get devicesLinkUnreached => 'Не вдалося зв’язатися з пристроєм';

  @override
  String get devicesLinkUnreachedLine => 'Перевірте, що Kryfo відкритий на новому пристрої та показує код, і спробуйте ще раз.';

  @override
  String get devicesLinkStopped => 'Нічого не пов’язано';

  @override
  String get devicesLinkStoppedLine => 'Цифри мають збігатися. Почніть знову з новим кодом.';

  @override
  String get devicesLinkInterruptedLine => 'Пов’язування перервалося. Почніть знову з новим кодом.';

  @override
  String get devicesLinkAlreadyLine => 'Цей комп’ютер уже пов’язано. Видаліть його в розділі «Пов’язані пристрої», потім пов’яжіть знову.';

  @override
  String get scanLinkTitle => 'Сканувати код пристрою';

  @override
  String get scanLinkPoint => 'Наведіть на код на новому пристрої';

  @override
  String get scanLinkNotOne => 'Це не код для пов’язування';

  @override
  String get onboardingLinkToMyPhone => 'Пов’язати з моїм телефоном';

  @override
  String get joinTitle => 'Пов’язати з вашим телефоном';

  @override
  String get joinStep1 => 'Відкрийте Kryfo на телефоні.';

  @override
  String get joinStep2 => 'Відкрийте Налаштування, далі Пов’язані пристрої, далі Пов’язати пристрій.';

  @override
  String get joinStep3 => 'Відскануйте цей код телефоном.';

  @override
  String get joinWaiting => 'Чекаємо на ваш телефон';

  @override
  String get joinPreparing => 'Готуємо ваш код';

  @override
  String get joinPreparingLine => 'Kryfo підключається. Код з’явиться, щойно цей комп’ютер буде в мережі.';

  @override
  String get joinPreparingSlow => 'Перший запуск може тривати хвилину-дві, поки підключається Tor.';

  @override
  String get homeLinkedChatsComing => 'Ваші чати ще надходять із телефона.';

  @override
  String get joinCodeLife => 'Код діє десять хвилин.';

  @override
  String get joinCompareLine => 'Ваш телефон теж показує шість цифр. Продовжуйте, лише якщо вони ті самі.';

  @override
  String get joinLinking => 'Пов’язуємо з вашим телефоном';

  @override
  String get joinLinkingLine => 'Тримайте Kryfo відкритим на телефоні, доки це не завершиться.';

  @override
  String get joinDone => 'Пов’язано з вашим телефоном';

  @override
  String get joinDoneLine => 'Нові повідомлення тепер надходять і на цей пристрій. Номер ключа вашого облікового запису:';

  @override
  String get joinOpen => 'Відкрити Kryfo';

  @override
  String get joinUnreached => 'Не вдалося зв’язатися з телефоном';

  @override
  String get joinUnreachedLine => 'Перевірте, що телефон у мережі й Kryfo відкритий, і спробуйте новий код.';

  @override
  String get devicesNewNotice => 'Пов’язано новий пристрій';

  @override
  String devicesNewNoticeLine(Object name, Object date) {
    return '$name пов’язано з вашим обліковим записом $date. Відкрийте Пов’язані пристрої, щоб його побачити.';
  }

  @override
  String get devicesNewNoticeMany => 'Нові пристрої пов’язано';

  @override
  String devicesNewNoticeManyLine(Object names) {
    return '$names пов’язано з вашим обліковим записом. Відкрийте Пов’язані пристрої, щоб їх побачити.';
  }

  @override
  String get devicesNewNoticeOpen => 'Відкрити';

  @override
  String get settingsLinkedToLine => 'Пов’язано з вашим телефоном. Резервні копії та запрошення лишаються на телефоні.';

  @override
  String get devicesYourPhone => 'Ваш телефон';

  @override
  String get desktopLockTitle => 'Kryfo заблоковано';

  @override
  String get desktopLockBody => 'Введіть парольну фразу цього комп’ютера.';

  @override
  String get desktopLockNewTitle => 'Заблокувати Kryfo на цьому комп’ютері';

  @override
  String get desktopLockNewBody => 'Kryfo питатиме цю парольну фразу під час кожного запуску. Вона замикає ваші повідомлення, фото, голосові, файли, контакти й ключі на цьому комп’ютері.';

  @override
  String get desktopLockHonest => 'Той, хто скопіює теку Kryfo, зможе перебирати парольні фрази на своєму комп’ютері так швидко, як той дозволяє. Чотири й більше випадкових слів витримають. Коротка фраза не витримає.';

  @override
  String get desktopLockForgot => 'Без парольної фрази тут не відкрити ні ваші повідомлення, ні файли, ні ключі, навіть нам.';

  @override
  String get desktopLockField => 'Парольна фраза';

  @override
  String get desktopLockRepeat => 'Та сама парольна фраза ще раз';

  @override
  String get desktopLockSet => 'Заблокувати цією фразою';

  @override
  String get desktopLockOpen => 'Відкрити Kryfo';

  @override
  String desktopLockShort(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Мінімум символів: $countString';
  }

  @override
  String get desktopLockMismatch => 'Парольні фрази не збігаються';

  @override
  String get desktopLockWrong => 'Це не та парольна фраза';

  @override
  String get desktopLockFailed => 'Kryfo не зміг відкрити блокування. Спробуйте запустити його знову.';

  @override
  String get desktopTrayQuit => 'Вийти з Kryfo';

  @override
  String get desktopTrayTip => 'Kryfo працює й отримує повідомлення';

  @override
  String get desktopTrayLockedTip => 'Відкрий Kryfo, щоб почати отримувати повідомлення';

  @override
  String get desktopTrayStillRunning => 'Kryfo і далі працює в області сповіщень. Вийти можна через його значок там.';

  @override
  String get desktopRunSection => 'На цьому комп’ютері';

  @override
  String get desktopTrayHint => 'Повідомлення надходять і при закритому вікні.';

  @override
  String get desktopTrayOffLine => 'Якщо закрити вікно, Kryfo завершить роботу.\nПовідомлення надійдуть, коли відкриєш його знову.';

  @override
  String get desktopTrayNoneLine => 'Ця стільниця не має значка в області сповіщень.\nЯкщо закрити вікно, Kryfo завершить роботу.';

  @override
  String get desktopStartRow => 'Запускати разом із комп’ютером';

  @override
  String get desktopStartHint => 'Kryfo запускається в області сповіщень, коли ти входиш у систему на цьому комп’ютері.';

  @override
  String get desktopStartRefused => 'Цей комп’ютер не дозволив Kryfo запускатися разом із ним.\nKryfo відкриється, коли ти запустиш його сам.';

  @override
  String get desktopStartHeldOff => 'Windows вимкнув Kryfo в застосунках автозавантаження.\nУвімкни його в Параметрах Windows, Застосунки, Автозавантаження.';

  @override
  String get desktopMicBlocked => 'Kryfo зможе записувати, коли Windows дозволить класичним застосункам доступ до мікрофона: Параметри, Конфіденційність і захист, Мікрофон.';

  @override
  String get desktopMicNone => 'Підключи мікрофон, щоб записати голосове.';

  @override
  String get desktopNoCamera => 'Kryfo поки не може користуватися камерою на цьому комп’ютері. Скористайтеся посиланням або кодом.';

  @override
  String get desktopAlreadyOpen => 'Kryfo вже відкрито на цьому комп’ютері.';

  @override
  String get desktopFolderNotYours => 'Тека Kryfo належить іншому обліковому запису на цьому комп’ютері, тому Kryfo її не відкриє.';

  @override
  String get desktopFolderNotPrivate => 'Kryfo не зміг зробити свою теку доступною лише вам, тому не відкриється.';

  @override
  String get desktopLockOtherVersion => 'Це блокування створила інша версія Kryfo, яку ця прочитати не може.';

  @override
  String get desktopNoMemoryFolder => 'Kryfo потрібна особиста тека в пам’яті, поки він працює, а цей комп’ютер її не дає, тому Kryfo не відкриється.';

  @override
  String get inviteNotYet => 'Це запрошення ще не дійсне. Перевірте час на телефоні.';

  @override
  String get inviteNotYetDesk => 'Це запрошення ще не дійсне. Перевірте час на комп’ютері.';

  @override
  String get inviteExpired => 'Термін цього запрошення минув. Попросіть нове.';

  @override
  String get inviteDamaged => 'Це запрошення пошкоджене. Попросіть нове.';

  @override
  String get helloSent => 'Запит надіслано. Його побачать, коли будуть у мережі.';

  @override
  String get inviteNeeds06 => 'Потрібен Kryfo 0.6 або новіший.';

  @override
  String get helloSentOld => 'Запит надіслано. Якщо в них старіша версія Kryfo, спершу їм треба оновитися.';

  @override
  String get modesPickHow => 'Обери, як ідуть твої повідомлення. Це можна змінити будь-коли.';

  @override
  String get modesPrivate => 'Приватний';

  @override
  String get modesPrivateTag => 'Tor · мости за потреби';

  @override
  String get modesPrivateLine => 'Ніхто не дізнається твою IP-адресу чи хто ти, навіть наші сервери. Сам знаходить обхід блокувань.';

  @override
  String get modesDefault => 'Типово';

  @override
  String get modesFastTag => 'Напряму до наших серверів';

  @override
  String get modesFastLine => 'Без Tor повідомлення приходять швидше й витрачають менше заряду. Наші сервери бачать твою IP-адресу лише поки ти підключений і ніколи її не записують і не зберігають. Твої контакти її ніколи не бачать. Твоя мережа може бачити, що ти підключаєшся до Kryfo.';

  @override
  String get modesFastConnected => 'Швидкий · підключено';

  @override
  String get modesFastConnecting => 'Швидкий · підключення';

  @override
  String get modesFastDown => 'Швидкий · наші сервери не відповідають';

  @override
  String get modesBackupReady => 'Запасний завжди напоготові, тож зв’язок не зникне, навіть якщо один впаде.';

  @override
  String get modesDetails => 'Докладніше';

  @override
  String get modesBothLine => 'Обидва шифрують кожне повідомлення наскрізно. Змінюється лише те, хто бачить твою IP-адресу.';

  @override
  String get modesConnectionBridges => 'Підключення і мости';

  @override
  String get modesWhatServersSee => 'Що бачать наші сервери';

  @override
  String get serversTitle => 'Сервери режиму «Швидкий»';

  @override
  String get serversLine => 'Кожне повідомлення йде одразу на обидва сервери. Доставляє той, хто відповість першим, а якщо один зупиниться, його підхопить другий.';

  @override
  String get serversOne => 'Сервер 1';

  @override
  String get serversTwo => 'Сервер 2 · інший хостинг';

  @override
  String get serversConnected => 'Підключено';

  @override
  String get serversConnecting => 'Підключення';

  @override
  String get serversNotAnswering => 'Не відповідає';

  @override
  String serversMs(int ms) {
    return '$ms мс';
  }

  @override
  String get serversQuicker => 'Швидший';

  @override
  String get serversBackups => 'Публічні ретранслятори';

  @override
  String get serversBackupsLine => 'Використовуються, поки Сервер 1 недоступний, і лише через Tor, тож твою IP-адресу вони не бачать.';

  @override
  String get serversStandingBy => 'Напоготові';

  @override
  String get serversInUse => 'Використовуються';

  @override
  String get homeMergedTitle => 'Ретранслятор і Швидкий тепер одне';

  @override
  String get homeMergedLine => 'Ти на режимі «Швидкий». Запасний сервер завжди напоготові, тож зв’язок не зникне, навіть якщо один впаде. Наші сервери бачать твою IP-адресу, але ніколи не бачать, що ти пишеш.';

  @override
  String get homeMergedGotIt => 'Зрозуміло';

  @override
  String get homeMergedUsePrivate => 'Краще Приватний';

  @override
  String get homeOursDownTitle => 'Наші сервери не відповідають';

  @override
  String get homeOursDownLine => 'За кілька хвилин, коли Tor проб’ється, повідомлення підуть ще й через публічні ретранслятори, а щойно один із наших серверів відповість, знову через нього.';

  @override
  String get homeUsePrivate => 'Приватний';

  @override
  String get homeSwitchedToPrivate => 'Увімкнено Приватний';

  @override
  String get homeUseFast => 'Швидкий';

  @override
  String get homeSwitchedToFastRoute => 'Увімкнено Швидкий';

  @override
  String get bridgesBridgeFirstFastSeen => 'Нехай Kryfo знайде міст, який пройде. «Швидкий» теж працює, але ця мережа може бачити, що ти підключаєшся до Kryfo.';

  @override
  String get appServersNotAnswering => 'Сервери не відповідають';

  @override
  String get settingsPrivateTor => 'Приватний · Tor';

  @override
  String get seenOurServers => 'Наші сервери';

  @override
  String get seenOurServersCould => 'Наші сервери можуть';

  @override
  String get seenIpWhy => 'У режимі «Приватний» усе йде через Tor, і наші сервери бачать вихідний вузол, а не тебе. У режимі «Швидкий» з’єднання йде напряму до двох наших серверів: вони бачать твою IP-адресу, поки ти підключений, і нічого про неї не зберігають. Поки перший недоступний, «Швидкий» використовує ще й публічні ретранслятори, лише через Tor.';

  @override
  String get chatAlbumItDisappearsWithNo => 'Буде видалено для всіх.';

  @override
  String get groupChatAlbumItDisappearsWithNo => 'Буде видалено для всіх.';

  @override
  String get homeInviteSomeone => 'Запросити друга в Kryfo';

  @override
  String get onboardingInviteHeadline => 'Тепер *запроси когось*.';

  @override
  String get onboardingInviteLead => 'Надішли посилання в будь-якому месенджері.\nВоно відкриє Kryfo або покаже, де його взяти.';

  @override
  String get onboardingInviteSomeone => 'Запросити →';

  @override
  String get onboardingInviteGettingReady => 'Готуємо посилання…';

  @override
  String inviteShareText(Object myId, Object link, Object download) {
    return 'Додай мене в Kryfo. Там мене звати $myId\n\nНатисни, щоб додати мене:\n$link\n\nЩе немає Kryfo? Завантаж тут:\n$download\n\nKryfo - приватний месенджер. Без номера телефону, без пошти.';
  }

  @override
  String get inviteNotReady => 'Посилання майже готове. Спробуй ще раз трохи згодом.';

  @override
  String get photoCropTitle => 'Перемістіть і масштабуйте';

  @override
  String get photoCropUse => 'Вибрати фото';

  @override
  String get photoCropLabel => 'Ваше фото в колі. Зведіть пальці, щоб наблизити, проведіть, щоб зсунути';

  @override
  String get photoCouldNotUse => 'Спробуйте інше фото. Це не вдалося прочитати.';

  @override
  String get photoTake => 'Зробити фото';

  @override
  String get photoChoose => 'Вибрати з галереї';

  @override
  String get photoPickFace => 'Вибрати обличчя';

  @override
  String get photoView => 'Переглянути фото';

  @override
  String get photoRemove => 'Видалити фото';

  @override
  String get photoYourPhoto => 'Ваше фото';

  @override
  String get photoYourPhotoLine => 'Його бачать лише ваші контакти, з наскрізним шифруванням.';

  @override
  String get photoSetTheirs => 'Поставити фото';

  @override
  String get photoChangeTheirs => 'Змінити фото';

  @override
  String get photoOnlyHere => 'Лише на цьому телефоні';

  @override
  String get photoOnlyHereDesk => 'Лише на цьому комп’ютері';

  @override
  String photoForThem(Object name) {
    return 'Фото для $name';
  }

  @override
  String get photoOnlyHereLine => 'Його бачите лише ви. Воно залишається на цьому телефоні.';

  @override
  String get photoOnlyHereLineDesk => 'Його бачите лише ви. Воно залишається на цьому комп’ютері.';

  @override
  String photoOf(Object name) {
    return 'Фото $name';
  }

  @override
  String get groupPhotoTitle => 'Фото групи';

  @override
  String get groupPhotoLine => 'Його бачать усі в групі, з наскрізним шифруванням.';

  @override
  String get historyChatStaysShots => 'Цей чат лишається на твоєму телефоні, бо в ньому заблоковано знімки екрана.';

  @override
  String chatDeviceOlderKryfo(String name) {
    return '$name користується старішою версією Kryfo. Відповідай з телефона до оновлення.';
  }

  @override
  String chatDeviceNotYet(String name) {
    return '$name поки не може отримувати повідомлення з цього комп’ютера. Відповідай з телефона.';
  }

  @override
  String chatDeviceWaitingForApp(String name) {
    return 'Чекаємо, поки Kryfo у $name побачить цей комп’ютер. Поки що відповідай з телефона.';
  }

  @override
  String chatDeviceQuietAWhile(String name) {
    return 'Від $name давно не було повідомлень. Поки що відповідай з телефона.';
  }

  @override
  String get linkedClearHereOnly => 'Кожне повідомлення тут буде стерто лише з цього комп’ютера. Телефон їх збереже.';

  @override
  String get linkedDeleteHereOnly => 'Усі повідомлення й контакт зникнуть лише з цього комп’ютера. Телефон збереже чат.';

  @override
  String get linkedBlockHereOnly => 'Повідомлення від контакту перестануть надходити на цей комп’ютер. Йому про це не скажуть. Заблокуйте його на телефоні, щоб вони не надходили і там.';

  @override
  String get historyCopyTitle => 'Історія чатів';

  @override
  String get historyCopyMaking => 'Готуємо ваші чати';

  @override
  String get historyCopyMakingLine => 'Телефон збирає те, що буде скопійовано. Зараз почнеться.';

  @override
  String get historyCopyGoing => 'Копіюємо ваші чати';

  @override
  String get historyCopyGoingLine => 'Тримайте обидва пристрої в мережі, доки копіювання не завершиться.';

  @override
  String historyCopySize(Object size) {
    return 'Усього $size';
  }

  @override
  String get historyCopyWaiting => 'Чекаємо на інший пристрій';

  @override
  String get historyCopyWaitingLine => 'Копіювання продовжиться саме, коли обидва пристрої будуть у мережі.';

  @override
  String get historyCopyPaused => 'Копіювання ненадовго зупинилося';

  @override
  String get historyCopyPausedLine => 'Продовжиться за хвилину.';

  @override
  String get historyCopyWhole => 'Усі повідомлення й файли перенесено';

  @override
  String get historyCopyWholeLine => 'Нічого не бракує.';

  @override
  String get historyCopyRows => 'Контакти й групи перенесено';

  @override
  String get historyCopyRowsLine => 'Їх перенесено без повідомлень. Нові повідомлення з’являються на пристрої відтепер.';

  @override
  String get historyCopyGaps => 'Майже всі чати перенесено';

  @override
  String get historyCopyGapsLine => 'У цих чатах на новому пристрої менше, ніж на телефоні.';

  @override
  String historyCopyGapMessages(Object got, Object want) {
    return 'Повідомлення: $got з $want';
  }

  @override
  String historyCopyGapFiles(Object got, Object want) {
    return 'Файли: $got з $want';
  }

  @override
  String historyCopyLeft(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString елемента залишилися на телефоні',
      many: '$countString елементів залишилися на телефоні',
      few: '$countString елементи залишилися на телефоні',
      one: '$countString елемент залишився на телефоні',
    );
    return '$_temp0';
  }

  @override
  String get historyCopyLeftWhy => 'Завеликі або нечитабельні для копіювання.';

  @override
  String historyCopyLeftChats(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString чату залишилися на телефоні',
      many: '$countString чатів залишилися на телефоні',
      few: '$countString чати залишилися на телефоні',
      one: '$countString чат залишився на телефоні',
    );
    return '$_temp0';
  }

  @override
  String get historyCopyEnded => 'Копіювання зупинено';

  @override
  String get historyCopyEndedLine => 'Більше нічого не надійде. Зв’яжіть пристрій знову для нової копії.';

  @override
  String get historyCopyFailed => 'Копіювання не вдалося завершити';

  @override
  String get historyCopyFailedLine => 'Зв’яжіть пристрій знову для нової копії.';

  @override
  String get historyCopyStays => 'Залишилося на телефоні';

  @override
  String get historyCopySee => 'Переглянути копію';

  @override
  String a11yPinDigits(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString цифри',
      many: '$countString цифр',
      few: '$countString цифри',
      one: '$countString цифра',
      zero: 'Немає цифр',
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
      other: '$countString символу',
      many: '$countString символів',
      few: '$countString символи',
      one: '$countString символ',
      zero: 'Немає символів',
    );
    return '$_temp0';
  }

  @override
  String get a11yBackupProgress => 'Перебіг резервного копіювання';

  @override
  String get a11yRestoreProgress => 'Перебіг відновлення';

  @override
  String get a11yExportProgress => 'Перебіг експорту';

  @override
  String get a11yLockFileProgress => 'Перебіг замикання';

  @override
  String get a11yCleanProgress => 'Перебіг очищення';

  @override
  String get a11yMessageActions => 'Дії з повідомленням';

  @override
  String get a11yRecordVoiceNote => 'Записати голосове повідомлення';

  @override
  String get a11yRecording => 'Триває запис';

  @override
  String a11yPhotoOn(String date) {
    return 'Фото, $date';
  }

  @override
  String a11yPhotoFrom(String name, String date) {
    return 'Фото від $name, $date';
  }

  @override
  String a11yVideoOn(String date) {
    return 'Відео, $date';
  }

  @override
  String a11yVideoFrom(String name, String date) {
    return 'Відео від $name, $date';
  }

  @override
  String a11yNewMessages(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString нового повідомлення',
      many: '$countString нових повідомлень',
      few: '$countString нові повідомлення',
      one: '$countString нове повідомлення',
    );
    return '$_temp0';
  }

  @override
  String get wideSelectChat => 'Виберіть чат';

  @override
  String get wideSelectChatLine => 'Виберіть чат у списку, щоб почати писати.';

  @override
  String get wideListWidth => 'Ширина списку чатів';

  @override
  String transferDoneOf(String done, String total) {
    return '$done з $total';
  }

  @override
  String transferDoneLeft(String done, String left) {
    return '$done · $left';
  }

  @override
  String get transferLeftSoon => 'лишилося менше хвилини';

  @override
  String transferLeftMinutes(String n) {
    return 'лишилося близько $n хв';
  }

  @override
  String transferLeftHours(String n) {
    return 'лишилося близько $n год';
  }

  @override
  String transferSending(String detail) {
    return 'Надсилання · $detail';
  }

  @override
  String transferReceiving(String detail) {
    return 'Отримання · $detail';
  }

  @override
  String transferBoth(String detail) {
    return 'Надсилання й отримання · $detail';
  }

  @override
  String get transferPause => 'Пауза';

  @override
  String get transferPauseDownload => 'Призупинити завантаження';

  @override
  String get transferDownload => 'Завантажити';

  @override
  String get transferResume => 'Продовжити';

  @override
  String get transferOnWifi => 'Завантажиться через Wi-Fi';

  @override
  String transferPausedAt(String detail) {
    return 'Пауза · $detail';
  }

  @override
  String transferWaitsWifiAt(String detail) {
    return 'Чекає на Wi-Fi · $detail';
  }

  @override
  String get transferTapToDownload => 'Торкнися, щоб отримати';

  @override
  String transferSizeLine(String size, String state) {
    return '$size · $state';
  }

  @override
  String get transferNoteTitle => 'Передавання файлів';

  @override
  String get transferChannel => 'Передавання файлів';

  @override
  String get transferChannelLine => 'Видно, поки файли надсилаються чи завантажуються. Ніколи не називає чат або файл.';

  @override
  String get autoGetTitle => 'Автозавантаження';

  @override
  String get autoGetLine => 'Файли приходять без дотику, як налаштовано тут. Файл, що чекає, лишається для тебе на файловому сервері, не довше тижня.';

  @override
  String get autoGetPhotos => 'Фото';

  @override
  String get autoGetVideos => 'Відео';

  @override
  String get autoGetFiles => 'Файли';

  @override
  String get autoGetAlways => 'Через Wi-Fi і мобільний інтернет';

  @override
  String get autoGetWifi => 'Лише через Wi-Fi';

  @override
  String get autoGetNever => 'Ніколи, завантажу дотиком';

  @override
  String get autoGetVoice => 'Голосові повідомлення завантажуються завжди.';

  @override
  String get settingsFiles => 'Файли';

  @override
  String get desktopLockAccountBody => 'Усе, що Kryfo зберігає на цьому комп’ютері, зашифровано. Він відкривається з вашим обліковим записом.';

  @override
  String get desktopLockAddPassphrase => 'Додати парольну фразу';

  @override
  String get desktopLockWithoutPassphrase => 'Без неї будь-хто, хто користується вашим обліковим записом, може відкрити Kryfo.';

  @override
  String get desktopLockKeyringRefused => 'Kryfo не зміг зберегти свій ключ у в’язці ключів цього комп’ютера. Додайте натомість парольну фразу.';

  @override
  String get desktopKeyMissing => 'Цей обліковий запис не має ключа до даних Kryfo. Резервна копія Kryfo поверне все. Якщо ви перенесли папку Kryfo, додайте парольну фразу в тому обліковому записі, звідки вона прийшла, і скопіюйте папку знову.';

  @override
  String get desktopKeyUnreachable => 'Kryfo зараз не може дістатися свого ключа на цьому комп’ютері. Розблокуйте в’язку ключів, якщо комп’ютер попросить, і спробуйте ще раз.';

  @override
  String get desktopPassRow => 'Парольна фраза на цьому комп’ютері';

  @override
  String get desktopPassWindowsAccount => 'Захищено вашим обліковим записом Windows';

  @override
  String get desktopPassKeyring => 'Захищено вашою в’язкою ключів';

  @override
  String get desktopPassOffBody => 'Kryfo відкривається з вашим обліковим записом.';

  @override
  String get desktopPassOnBody => 'Kryfo питає цю парольну фразу під час кожного запуску.';

  @override
  String get desktopPassChange => 'Змінити парольну фразу';

  @override
  String get desktopPassRemove => 'Прибрати парольну фразу';

  @override
  String get desktopPassCurrent => 'Поточна парольна фраза';

  @override
  String get desktopPassNew => 'Нова парольна фраза';

  @override
  String get desktopPassStays => 'На цьому комп’ютері немає в’язки ключів, яку Kryfo може використати, тому парольна фраза лишається.';

  @override
  String get desktopPassAdded => 'Парольну фразу додано';

  @override
  String get desktopPassRemoved => 'Парольну фразу прибрано';

  @override
  String get desktopPassChanged => 'Парольну фразу змінено';

  @override
  String get desktopPassRemoveBody => 'Введіть парольну фразу, щоб прибрати її. Після цього Kryfo відкриватиметься з вашим обліковим записом.';

  @override
  String get desktopKeyUnreachableWindows => 'Kryfo зараз не може дістатися свого ключа в чипі безпеки цього комп’ютера. Спробуйте ще раз за хвилину.';

  @override
  String get desktopLockAccountRefused => 'Kryfo не зміг зберегти свій ключ у вашому обліковому записі Windows. Додайте натомість парольну фразу.';

  @override
  String get desktopPassStaysWindows => 'Kryfo не зміг зберегти свій ключ у вашому обліковому записі Windows, тому парольна фраза лишається.';

  @override
  String get desktopBackupCardTitle => 'Резервна копія час від часу';

  @override
  String get desktopBackupCardLine => 'Якщо щось станеться, резервна копія поверне все.';

  @override
  String get desktopBackupHint => 'Поверне все, якщо цей комп’ютер колись скинуть.';

  @override
  String chatHealRestored(Object name) {
    return '$name знову налаштував(-ла) Kryfo';
  }

  @override
  String chatHealNewSession(Object name) {
    return 'Пристрій $name почав новий захищений сеанс';
  }

  @override
  String chatHealHeldLine(Object name) {
    return 'Ти вже перевіряв(-ла) $name. Нічого не надсилається, доки ти не звіриш номер або не продовжиш чат. Повідомлення від $name і далі надходять.';
  }

  @override
  String get chatKeepChatting => 'Продовжити чат';

  @override
  String chatNeedsUpdateToChat(Object name) {
    return '$name треба оновити Kryfo, щоб продовжити чат';
  }

  @override
  String get restoreOlderTitle => 'Деякі чати стануть на паузу';

  @override
  String restoreOlderOne(Object name) {
    return 'У $name старіша версія Kryfo. Ваш чат стане на паузу, доки $name не оновить застосунок.';
  }

  @override
  String restoreOlderTwo(Object first, Object second) {
    return 'У $first і $second старіша версія Kryfo. Чати з ними стануть на паузу, доки вони не оновлять застосунок.';
  }

  @override
  String restoreOlderMany(Object first, Object second, int count) {
    return 'У $first, $second і ще $count старіша версія Kryfo. Чати з ними стануть на паузу, доки вони не оновлять застосунок.';
  }

  @override
  String settingsVersionAlpha(String version) {
    return '$version · альфа';
  }

  @override
  String get settingsDeskInTray => 'Працює в області сповіщень';

  @override
  String get settingsDeskWhileOpen => 'Поки Kryfo відкритий';

  @override
  String get onboardingDeskRunTitle => 'Kryfo далі *працює*.';

  @override
  String get onboardingDeskRunLead => 'Закрий вікно, і Kryfo чекатиме в області сповіщень.\nПовідомлення далі надходитимуть.\nОбидва параметри можна змінити в налаштуваннях, у розділі «Сповіщення».';

  @override
  String get savedLongPressAnyMessageDesk => 'Клацни правою кнопкою на будь-якому повідомленні й вибери «Зберегти», щоб воно було тут.';

  @override
  String get chatFailedTapToRetryDesk => 'Помилка · клацни ще раз';

  @override
  String get groupChatTapToRetryDesk => '! Клацни ще раз';

  @override
  String get chatDropHereToSend => 'Відпусти тут, щоб надіслати';

  @override
  String get chatDropHereToAdd => 'Відпустіть тут, щоб додати';

  @override
  String trayRemove(String name) {
    return 'Прибрати $name';
  }

  @override
  String trayReadyToSend(Object count) {
    return 'Готово до надсилання: $count';
  }

  @override
  String get trayPastedPicture => 'Вставлене зображення';

  @override
  String get voiceSeeTranscription => 'Показати текст';

  @override
  String get voiceTranscribing => 'Розпізнаємо…';

  @override
  String get voiceHideTranscription => 'Сховати';

  @override
  String get voiceShowOriginalOnly => 'Лише оригінал';

  @override
  String get voiceCouldNotTranscribe => 'Не вдалося розібрати слова';

  @override
  String get voiceNoSpeech => 'У цьому повідомленні немає мовлення';

  @override
  String get voiceTxNoMemory => 'Зараз бракує вільної пам\'яті';

  @override
  String get voiceTranscriptLabel => 'Текст повідомлення';

  @override
  String get voiceSettingsTitle => 'Голос у текст';

  @override
  String get voiceOnRow => 'Розпізнавати голосові';

  @override
  String get voiceOnHint => 'Пропонується під кожним голосовим';

  @override
  String get voiceOffDeletes => 'Якщо вимкнути, збережені тексти видаляться.';

  @override
  String get voiceModelTitle => 'Модель мовлення';

  @override
  String voiceModelLine(Object size) {
    return 'Одне завантаження близько $size для всіх мов.';
  }

  @override
  String get voiceModelPrivacy => 'Завантажується через Tor і зберігається на цьому телефоні. Ваші голосові ніколи його не залишають.';

  @override
  String get voiceModelPrivacyDesk => 'Завантажується через Tor і зберігається на цьому комп’ютері. Ваші голосові ніколи його не залишають.';

  @override
  String get voiceModelFailNoTor => 'Tor ще не підключений. Модель завантажується лише через Tor, тож спробуйте знову, коли він підключиться.';

  @override
  String get voiceModelRemoveTitle => 'Видалити модель мовлення?';

  @override
  String get voiceModelRemoveLine => 'Готові тексти залишаться. Для нових знову знадобиться модель.';

  @override
  String get voiceKeptNote => 'Тексти зберігаються зашифрованими разом із чатом на цьому телефоні й видаляються разом із ним.';

  @override
  String get voiceKeptNoteDesk => 'Тексти зберігаються зашифрованими разом із чатом на цьому комп’ютері й видаляються разом із ним.';

  @override
  String get voiceNotNow => 'Не зараз';

  @override
  String get linkCheckWaitLine => 'Надсилання чекає, доки не підтвердиться, що цей комп’ютер пов’язаний.';

  @override
  String get unlinkedTitle => 'Цей пристрій відв’язано';

  @override
  String get unlinkedRemovedLine => 'Ваш телефон прибрав його з облікового запису, тож Kryfo стер усе, що зберігав тут.';

  @override
  String get unlinkedUnusedLine => 'Його не відкривали 30 днів, тож Kryfo стер усе, що зберігав тут.';

  @override
  String get unlinkedSilentLine => 'Він 30 днів нічого не отримував від вашого телефона, тож Kryfo стер усе, що зберігав тут.';

  @override
  String get unlinkedClockLine => 'Його годинник перевели назад, тож Kryfo стер усе, що зберігав тут, щоб захистити ваші чати.';

  @override
  String get unlinkedBrokenLine => 'Kryfo не зміг зрозуміти, коли його відкривали востаннє, тож стер усе, що зберігав тут, щоб захистити ваші чати.';

  @override
  String get unlinkedSelfLine => 'Ви відв’язали його, тож Kryfo стер усе, що зберігав тут.';

  @override
  String get unlinkedAgainLine => 'Ваші чати лишаються на телефоні. Щоб знову користуватися Kryfo тут, пов’яжіть цей пристрій із телефоном.';

  @override
  String get unlinkedClose => 'Закрити Kryfo';

  @override
  String get devicesLeave => 'Відв’язати цей пристрій';

  @override
  String get devicesLeaveTitle => 'Відв’язати цей пристрій?';

  @override
  String get devicesLeaveLine => 'Kryfo повідомить телефон і зітре все, що зберігає тут. Ваші чати лишаться на телефоні.';

  @override
  String get devicesLeaveYes => 'Відв’язати й стерти';

  @override
  String get devicesGoneNotice => 'Пристрій прибрано';

  @override
  String devicesGoneRemovedLine(Object name, Object date) {
    return '$name прибрано з вашого облікового запису $date.';
  }

  @override
  String devicesGoneUnusedLine(Object name, Object date) {
    return '$name не використовували 30 днів, тож $date його прибрано з вашого облікового запису.';
  }

  @override
  String devicesGoneItselfLine(Object name, Object date) {
    return '$name саме відв’язалося $date і стерло те, що зберігало.';
  }

  @override
  String get devicesChangedNotice => 'Ваші пристрої змінилися';

  @override
  String get devicesChangedLine => 'Відкрийте Пов’язані пристрої, щоб побачити, що змінилося.';

  @override
  String get devicesUnknownNotice => 'Пристрій пов’язано деінде';

  @override
  String get devicesUnknownLine => 'Інша копія Kryfo пов’язала пристрій із вашим обліковим записом. Цей телефон прибрав його з вашого списку.';

  @override
  String get albumPrevious => 'Попереднє';

  @override
  String get albumNext => 'Наступне';

  @override
  String get notesHoldHintDesk => 'Клацни правою кнопкою на нотатці, щоб скопіювати або видалити її.';

  @override
  String get pinsNothingPinnedHereYetDesk => 'Тут ще нічого не закріплено. Клацни правою кнопкою на повідомленні й вибери «Закріпити», і воно чекатиме тут для всіх у чаті.';

  @override
  String get chatGalleryDesk => 'Зображення';

  @override
  String get groupChatGalleryDesk => 'Зображення';

  @override
  String get photoChooseDesk => 'Вибрати файл зображення';

  @override
  String get wallpaperFromYourPhotosDesk => 'З файлу зображення';

  @override
  String get notificationsSoundAndVibrationDesk => 'Звук';

  @override
  String get notificationsDeskSound => 'Звук сповіщень';

  @override
  String get notificationsDeskSoundKryfo => 'Звуки Kryfo';

  @override
  String get notificationsDeskSoundSystem => 'Системний звук';

  @override
  String get notificationsPlaySoundHint => 'З кожним сповіщенням на цьому комп’ютері';

  @override
  String bridgesShareBridgeN(String n) {
    return 'Поділитися мостом $n';
  }

  @override
  String get bridgesShareThisBridge => 'Поділитися цим мостом';

  @override
  String get bridgesShareItPrivately => 'Діліться ним особисто, з тими, кому довіряєте. Міст, якого немає на відкритих сторінках, працює довше.';

  @override
  String get bridgesCopyBridge => 'Копіювати міст';

  @override
  String get bridgesBridgeCopied => 'Міст скопійовано';

  @override
  String get bridgesSendBridgeTo => 'Надіслати міст';

  @override
  String get linkedAddOnPhone => 'Додавайте людей на телефоні. Вони з’являться і тут.';

  @override
  String get linkedGroupOnPhone => 'Створюйте групи на телефоні. Вони з’являться і тут.';

  @override
  String get linkedLinkOnPhone => 'Відкрийте це посилання на телефоні.';

  @override
  String get linkedDoOnPhone => 'Зробіть це на телефоні.';

  @override
  String get linkedAskSent => 'Надіслано на телефон. Людина з’явиться тут, щойно телефон її додасть.';

  @override
  String linkedAskAdded(String name) {
    return '$name тепер у контактах.';
  }

  @override
  String get linkedGroupAskSent => 'Надіслано на телефон. Група з’явиться тут, щойно телефон її створить.';

  @override
  String get linkedChangeAskSent => 'Надіслано на телефон. Зміна з’явиться тут, щойно телефон її внесе.';

  @override
  String linkedGroupMade(String name) {
    return '$name тепер у ваших групах.';
  }

  @override
  String get linkedRemoveOnPhone => 'Вилучайте учасників на телефоні.';

  @override
  String get groupMadeFromComputer => 'Створено на вашому комп’ютері.';

  @override
  String groupMadeFromNamed(String name) {
    return 'Створено на пристрої $name.';
  }

  @override
  String get tipsTitle => 'Підтримати Kryfo';

  @override
  String get tipsHeadline => 'Нехай Kryfo лишається *безкоштовним для всіх*';

  @override
  String get tipsLine => 'Без реклами, без інвесторів, без облікових записів. Чайові допомагають платити за сервери й роботу над Kryfo.';

  @override
  String get tipsLeave => 'Залишити чайові';

  @override
  String get tipsYours => 'Уже твій';

  @override
  String get tipsAsking => 'Дізнаємося ціни в Google Play';

  @override
  String get tipsBadgeOnly => 'Чайові дають значок прихильника і більше нічого. Усе в Kryfo лишається безкоштовним для всіх, із чайовими чи без.';

  @override
  String get tipsThroughPlay => 'Оплата йде через Google Play. Ми ніколи не бачимо ні даних твоєї картки, ні твого імені.';

  @override
  String get tipsBadgeStays => 'Значок живе на цьому телефоні. У розділі Я ти обираєш, чи показувати його і чи бачать його контакти.';

  @override
  String get tipsRestore => 'Повернути мій значок';

  @override
  String get tipsRestoreLine => 'Уже залишав чайові? Значок повернеться на будь-якому телефоні з тим самим обліковим записом Google.';

  @override
  String tipsRestored(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'Твій значок прихильника знову з тобою',
        'patron': 'Твій значок мецената знову з тобою',
        'guardian': 'Твій значок хранителя знову з тобою',
        'other': 'Твій значок прихильника знову з тобою',
      },
    );
    return '$_temp0';
  }

  @override
  String get tipsNothingToRestore => 'З цього облікового запису Google чайових поки не було';

  @override
  String get tipsUnavailable => 'Чайові йдуть через Google Play. Вони з’являться тут, щойно Google Play запрацює на цьому телефоні.';

  @override
  String get tipsSoon => 'Чайові скоро з’являться тут.';

  @override
  String get tipsPending => 'Google Play ще завершує оплату. Значок прийде, щойно вона пройде.';

  @override
  String get tipsFailed => 'Google Play не завершив оплату. Спробуй ще раз трохи згодом.';

  @override
  String get tipsThanks => 'Дякуємо';

  @override
  String tipsGranted(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'Тепер у тебе значок прихильника. Більше він нічого не відкриває: усе в Kryfo лишається безкоштовним для всіх.',
        'patron': 'Тепер у тебе значок мецената. Більше він нічого не відкриває: усе в Kryfo лишається безкоштовним для всіх.',
        'guardian': 'Тепер у тебе значок хранителя. Більше він нічого не відкриває: усе в Kryfo лишається безкоштовним для всіх.',
        'other': 'Тепер у тебе значок прихильника. Більше він нічого не відкриває: усе в Kryfo лишається безкоштовним для всіх.',
      },
    );
    return '$_temp0';
  }

  @override
  String tipsKept(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'Дякуємо за чайові. Твій значок прихильника лишається, він вищий.',
        'patron': 'Дякуємо за чайові. Твій значок мецената лишається, він вищий.',
        'guardian': 'Дякуємо за чайові. Твій значок хранителя лишається, він вищий.',
        'other': 'Дякуємо за чайові. Твій значок прихильника лишається, він вищий.',
      },
    );
    return '$_temp0';
  }

  @override
  String get tipsProfileCard => 'Залиш чайові, щоб Kryfo лишався незалежним';

  @override
  String chatDeviceLinked(Object name) {
    return '$name пов’язав(-ла) новий пристрій';
  }

  @override
  String chatDeviceRemoved(Object name) {
    return '$name прибрав(-ла) пристрій';
  }

  @override
  String chatDeviceListUnchecked(Object name) {
    return 'Не вдалося перевірити список пристроїв $name';
  }

  @override
  String get notesDropToKeep => 'Відпусти тут, щоб зберегти';

  @override
  String get notesKeepAnything => 'Зберігай тут текст, фото й файли. Вони з’являються на всіх твоїх пристроях.';

  @override
  String get notesGoneEverywhere => 'Її буде стерто з усіх твоїх пристроїв назавжди.';

  @override
  String get notesDeleteAllEverywhere => 'Усі нотатки буде стерто з усіх твоїх пристроїв назавжди.';

  @override
  String get notesDeleteAllHereOnly => 'Усі нотатки буде стерто лише з цього пристрою. На телефоні вони залишаться.';

  @override
  String get notesAddItem => 'Додати фото або файл';

  @override
  String get notesVoiceNotKept => 'Голосове повідомлення не збережено';

  @override
  String get handleOlderKryfo => 'У цієї людини старіша версія Kryfo. Попросіть оновитися, а потім додайте.';

  @override
  String groupMemberNeedsUpdate(Object name) {
    return 'У $name старіша версія Kryfo. Треба оновитися, щоб отримувати тут повідомлення.';
  }

  @override
  String get groupMembersNeedUpdate => 'У деяких учасників старіша версія Kryfo. Їм треба оновитися, щоб отримувати тут повідомлення.';

  @override
  String get onboardingAlwaysOnNotice => 'Android потрібне одне беззвучне постійне сповіщення, щоб повідомлення надходили, коли Kryfo закрито.';

  @override
  String get toolsSendToAChat => 'Надіслати в чат';

  @override
  String get toolsOneFileAtATime => 'По одному файлу';

  @override
  String get toolsLockThisFile => 'Замкнути цей файл';

  @override
  String get toolsLockThisFileLine => 'Kryfo може замкнути його паролем, щоб відкрити його міг лише той, хто його знає.';

  @override
  String get toolsDropHere => 'Перетягни файл сюди, щоб відкрити його в інструменті';

  @override
  String get toolsCopyPicture => 'Копіювати зображення';

  @override
  String get toolsPictureCopied => 'Зображення скопійовано';

  @override
  String get toolsCouldNotCopy => 'Не вдалося скопіювати зображення';

  @override
  String get cleanNotYetHere => 'Це зображення поки не можна очистити тут';

  @override
  String get cleanNotYetHereLine => 'В одному з наступних оновлень такі зображення очищатимуться і на комп’ютері. Твоє зображення лишилося як було.';

  @override
  String get deskLinkRowHint => 'Користуйтеся тут Kryfo з вашого телефона';

  @override
  String get deskLinkHead => 'Користуйтеся тут Kryfo з вашого телефона';

  @override
  String get deskLinkLine => 'Цей комп’ютер показуватиме чати й контакти з вашого телефона та надсилатиме від вашого імені.';

  @override
  String get deskLinkGoesTitle => 'Спершу цей комп’ютер буде стерто';

  @override
  String get deskLinkGoesLine => 'Його власну ідентичність, чати й контакти на цьому комп’ютері буде видалено. Приховані чати, приманка й Нотатки для себе теж зникнуть. Файли, збережені у ваших власних теках, лишаться.';

  @override
  String get deskLinkBackupRow => 'Спершу резервна копія';

  @override
  String get deskLinkBackupHint => 'Зберігає чати цього комп’ютера у файл під парольною фразою від 12 символів';

  @override
  String get deskLinkConfirmLine => 'Ідентичність і чати цього комп’ютера буде стерто. Потім Kryfo відкриється знову з кодом для сканування.';

  @override
  String get deskLinkConfirmYes => 'Стерти й пов’язати';

  @override
  String get deskLinkReplace => 'Замінити ідентичність цього комп’ютера';

  @override
  String get deskLinkErasing => 'Комп’ютер стирається';

  @override
  String get deskLinkErasingLine => 'Kryfo за мить відкриється знову з кодом для сканування.';

  @override
  String get deskLinkNotStarted => 'Не вдалося почати пов’язування. Спробуй пізніше.';

  @override
  String get settingsLinkedToYourPhone => 'Пов’язано з вашим телефоном';

  @override
  String get settingsLinkedPhoneHint => 'Резервні копії та запрошення лишаються на телефоні';

  @override
  String get settingsUnlinkComputer => 'Відв’язати цей комп’ютер';

  @override
  String get settingsUnlinkComputerTitle => 'Відв’язати цей комп’ютер?';

  @override
  String get settingsUnlinkComputerLine => 'Чати на цьому комп’ютері буде видалено. На телефоні лишається все.';

  @override
  String get metaReaderColourProfileName => 'назва колірного профілю';

  @override
  String get cleanPixelMarksStay => 'Позначки, приховані в самих пікселях, як-от приховані водяні знаки генераторів зображень, і все, що видно на зображенні, залишаються як є.';

  @override
  String translateOfferDownload(Object language, Object size) {
    return 'Завантажити · $language ($size)?';
  }

  @override
  String translateLineDownloading(Object language) {
    return 'Завантажується · $language…';
  }

  @override
  String translateLineWaitsWifi(Object language) {
    return 'Чекає на Wi-Fi · $language';
  }

  @override
  String translateLineNotYet(Object language) {
    return 'Переклад повідомлень поки недоступний · $language';
  }

  @override
  String get translateWaitsWifi => 'Чекає на Wi-Fi. Завантаження почнеться саме, щойно телефон підключиться до Wi-Fi.';

  @override
  String get translateWaitsWifiDesk => 'Чекає на Wi-Fi. Завантаження почнеться саме, щойно комп’ютер підключиться до Wi-Fi.';

  @override
  String get translateWaitsWifiShort => 'Чекає на Wi-Fi';

  @override
  String get translateWaitingTor => 'Чекає на Tor';

  @override
  String get translateStalled => 'Уже хвилину нічого не надходить. Пробуємо далі.';

  @override
  String translatePackLineTwo(Object language, Object other, Object size) {
    return 'Повідомлення перекладаються на цьому телефоні й ніколи його не залишають. Для цього потрібні мовні пакети «$language» і «$other», разом близько $size, завантажені один раз через Tor.';
  }

  @override
  String translatePackLineTwoDesk(Object language, Object other, Object size) {
    return 'Повідомлення перекладаються на цьому комп’ютері й ніколи його не залишають. Для цього потрібні мовні пакети «$language» і «$other», разом близько $size, завантажені один раз через Tor.';
  }

  @override
  String translatePackLineTwoFast(Object language, Object other, Object size) {
    return 'Повідомлення перекладаються на цьому телефоні й ніколи його не залишають. Для цього потрібні мовні пакети «$language» і «$other», разом близько $size, завантажені один раз з нашого сервера.';
  }

  @override
  String translatePackLineTwoFastDesk(Object language, Object other, Object size) {
    return 'Повідомлення перекладаються на цьому комп’ютері й ніколи його не залишають. Для цього потрібні мовні пакети «$language» і «$other», разом близько $size, завантажені один раз з нашого сервера.';
  }

  @override
  String get translateLanguagesHint => 'Кожна завантажується один раз, а потім перекладає на цьому телефоні';

  @override
  String get translateLanguagesHintDesk => 'Кожна завантажується один раз, а потім перекладає на цьому комп’ютері';

  @override
  String get translateSuggested => 'Запропоновані';

  @override
  String get translateMoreLanguages => 'Інші мови';

  @override
  String get translateWaysBoth => 'З англійської та англійською';

  @override
  String get translateWaysInto => 'Перекладає лише англійською';

  @override
  String get translateWaysFrom => 'Перекладає лише з англійської';

  @override
  String get translateGet => 'Завантажити';

  @override
  String get translateRemove => 'Вилучити';

  @override
  String translateRemoveTitle(Object language) {
    return 'Вилучити · $language?';
  }

  @override
  String translateRemoveLine(Object size) {
    return 'Звільниться $size. Збережені з нею переклади теж видаляться. Завантажити її знову можна будь-коли.';
  }

  @override
  String get translateResumeShort => 'Продовжити';

  @override
  String get translateTagApp => 'Мова застосунку';

  @override
  String get translateTagRead => 'Ви нею читаєте';

  @override
  String get chatInboxAnswerFromPhone => 'Відповідай у цьому чаті з телефона.';

  @override
  String get chatInboxSendsWhenPhoneOnline => 'Надішлеться, щойно телефон буде в мережі.';

  @override
  String get chatInboxFilesFromPhone => 'Файли надсилай з телефона.';

  @override
  String get devicesManyAnswersNotice => 'Перевір свій комп’ютер';

  @override
  String devicesManyAnswersLine(String name, String count) {
    return '$name намагався надіслати понад $count відповідей за годину. Якщо це був не ти, видали цей пристрій.';
  }

  @override
  String devicesManyDeletesLine(String name, String count) {
    return '$name намагався видалити понад $count твоїх повідомлень за годину. Якщо це був не ти, видали цей пристрій.';
  }

  @override
  String get fileViewInKryfo => 'Відкрити в Kryfo';

  @override
  String get fileOpenWith => 'Відкрити в…';

  @override
  String get fileOpenWithNote => 'Інший застосунок побачить цей файл. Доти Kryfo зберігає його зашифрованим.';

  @override
  String get fileOtherAppKeepsCopy => 'Інший застосунок збереже його копію.';

  @override
  String fileFrom(String name) {
    return 'Від $name';
  }

  @override
  String fileLines(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n рядка',
      many: '$n рядків',
      few: '$n рядки',
      one: '$n рядок',
    );
    return '$_temp0';
  }

  @override
  String get fileNotWords => 'Цей файл не текст. Його можна зберегти або відкрити в іншому застосунку.';

  @override
  String fileShowsFirst(String size) {
    return 'Тут показано перші $size. Збережи файл, щоб прочитати його повністю.';
  }

  @override
  String filePages(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n сторінки',
      many: '$n сторінок',
      few: '$n сторінки',
      one: '$n сторінка',
    );
    return '$_temp0';
  }

  @override
  String filePageOf(String page, String total) {
    return '$page / $total';
  }

  @override
  String filePage(String page) {
    return 'Сторінка $page';
  }

  @override
  String get fileSearchIn => 'Пошук у файлі';

  @override
  String get fileSearchHint => 'Знайти слова в цьому PDF';

  @override
  String get fileCopyOutside => 'Копія зберігається поза Kryfo.';

  @override
  String fileSheets(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n аркуша',
      many: '$n аркушів',
      few: '$n аркуші',
      one: '$n аркуш',
    );
    return '$_temp0';
  }

  @override
  String fileSlides(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n слайда',
      many: '$n слайдів',
      few: '$n слайди',
      one: '$n слайд',
    );
    return '$_temp0';
  }

  @override
  String get fileFindHint => 'Знайти в цьому файлі';

  @override
  String fileTableRows(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n рядка',
      many: '$n рядків',
      few: '$n рядки',
      one: '$n рядок',
    );
    return '$_temp0';
  }

  @override
  String get fileShowTable => 'Показати таблицею';

  @override
  String get fileShowText => 'Показати текстом';

  @override
  String fileTableRow(String n) {
    return 'Рядок $n';
  }

  @override
  String fileTableShowsRows(String n) {
    return 'Тут показано перші $n рядків. Інший застосунок відкриє всі.';
  }

  @override
  String fileTableShowsColumns(String n) {
    return 'Тут показано перші $n стовпців. Інший застосунок відкриє всі.';
  }

  @override
  String get filePictureNotHere => 'Kryfo не може показати це зображення тут. Його можна зберегти або відкрити в іншому застосунку.';

  @override
  String get fileSvgSimple => 'Показано у простому вигляді. Інший застосунок покаже всі деталі.';

  @override
  String get fileZoomIn => 'Збільшити';

  @override
  String get fileZoomOut => 'Зменшити';

  @override
  String get filePdfLocked => 'Цей PDF має пароль. Відкрий його в іншому застосунку, щоб прочитати.';

  @override
  String get filePdfUnreadable => 'Kryfo не може показати цей PDF. Його можна зберегти або відкрити в іншому застосунку.';

  @override
  String get soundOpenPlayer => 'Відкриває плеєр';

  @override
  String get soundSpeed => 'Швидкість відтворення';

  @override
  String get soundClosePlayer => 'Закрити плеєр';

  @override
  String get soundPlayingInKryfo => 'Грає в Kryfo';

  @override
  String get soundBack15 => 'Назад на 15 секунд';

  @override
  String get soundForward15 => 'Вперед на 15 секунд';

  @override
  String get soundRepeat => 'Повтор';

  @override
  String get soundUpNext => 'Далі';

  @override
  String soundVoiceFrom(String name) {
    return 'Голосове від $name';
  }

  @override
  String get sendSheetTo => 'Надіслати:';

  @override
  String get sendSheetCleaned => 'Очищується перед надсиланням';

  @override
  String get sendSheetCleanedSome => 'Фото й відео очищуються';

  @override
  String get sendSheetFiles => 'Файли';

  @override
  String get sendSheetRecent => 'Нещодавні';

  @override
  String get sendSheetChoosePhotos => 'Вибрати фото й відео';

  @override
  String get sendSheetBrowseFiles => 'Усі файли на цьому телефоні';

  @override
  String get sendSheetNoRecent => 'Тут з’являться файли, які ти надсилаєш і отримуєш у чатах.';

  @override
  String sendSheetChosen(String n) {
    return 'Вибрано, номер $n';
  }

  @override
  String get sendSheetAsFile => 'Надіслати файлом';

  @override
  String get sendSheetAsFileLine => 'Оригінальна якість, без стиснення';

  @override
  String sendSheetSend(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Надіслати $n',
    );
    return '$_temp0';
  }

  @override
  String sharedWith(String name) {
    return 'Спільне з $name';
  }

  @override
  String sharedIn(String name) {
    return 'Спільне в $name';
  }

  @override
  String get sharedTabMedia => 'Медіа';

  @override
  String get sharedTabFiles => 'Файли';

  @override
  String get sharedTabVoice => 'Голосові';

  @override
  String get sharedTabLinks => 'Посилання';

  @override
  String get sharedNoPhotos => 'Тут з’являться фото з цього чату.';

  @override
  String get sharedNoFiles => 'Тут з’являться файли з цього чату.';

  @override
  String get sharedNoVoice => 'Тут з’являться голосові з цього чату.';

  @override
  String get sharedNoLinks => 'Тут з’являться посилання з цього чату.';

  @override
  String get sharedYourVoice => 'Твоє голосове';

  @override
  String get sharedOpensLink => 'Відкриває посилання в іншому застосунку';

  @override
  String voiceSpeedLabel(String speed) {
    return '${speed}x';
  }

  @override
  String voiceSpeedA11y(String speed) {
    return 'Швидкість відтворення $speed';
  }

  @override
  String voiceSeekValue(String at, String total) {
    return '$at з $total';
  }

  @override
  String get chatReactHeart => 'Відреагувати сердечком';

  @override
  String get homeDraftLabel => 'Чернетка:';

  @override
  String homeDraftA11y(String text) {
    return 'Чернетка: $text';
  }

  @override
  String handleSuggestFree(String handle) {
    return '@$handle вільне, обрати';
  }

  @override
  String get notifRequestsChannel => 'Запити на листування';

  @override
  String get notifRequestsChannelLine => 'Перші повідомлення від людей, яких ти ще не додав';

  @override
  String get notifRequestPopups => 'Спливні сповіщення про запити';

  @override
  String get notifRequestPopupsHint => 'Увімкнено: новий запит спливає зі звуком. Вимкнено: він тихо чекає в сповіщеннях.';

  @override
  String homeGroupLine(String name, String preview) {
    return '$name: $preview';
  }

  @override
  String get bannerOpen => 'Відкрити чат';

  @override
  String bannerOpenWith(String name) {
    return 'Відкрити чат: $name';
  }

  @override
  String bannerNewMessages(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString нового повідомлення',
      many: '$countString нових повідомлень',
      few: '$countString нові повідомлення',
      one: '$countString нове повідомлення',
    );
    return '$_temp0';
  }

  @override
  String get composerSendSilent => 'Надіслати без звуку';

  @override
  String get composerSendHoldHint => 'Утримуйте, щоб побачити інші варіанти';

  @override
  String get homeGroupShotsLine => 'Повідомлення';

  @override
  String get autoGetFilesWait => 'Файли завантажуються, коли ви їх торкаєтесь.';

  @override
  String fileSetGetAll(String size) {
    return 'Завантажити все · $size';
  }

  @override
  String fileSetGetting(String done, String total) {
    return 'Завантажено $done з $total';
  }

  @override
  String fileUntil(String date) {
    return 'до $date';
  }

  @override
  String trayToSend(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'До надсилання: $n',
    );
    return '$_temp0';
  }

  @override
  String get trayHint => 'Утримуйте файл, щоб перейменувати його. Кожен файл очищується перед надсиланням.';

  @override
  String get trayHintSome => 'Утримуйте файл, щоб перейменувати його. Фото й відео очищуються. Інші файли надсилаються як є.';

  @override
  String get trayTimeSoon => 'Менше хвилини через Tor';

  @override
  String trayTimeMinutes(String n) {
    return 'Близько $n хв через Tor';
  }

  @override
  String get trayTimeSoonDirect => 'Менше хвилини';

  @override
  String trayTimeMinutesDirect(String n) {
    return 'Близько $n хв';
  }

  @override
  String get torNeedsTrying => 'Потрібне з\'єднання з Tor, пробуємо…';

  @override
  String trayMost(String size) {
    return 'до $size на файл';
  }

  @override
  String get trayRenameHint => 'Утримуйте, щоб перейменувати';

  @override
  String get trayRenameTitle => 'Перейменувати файл';

  @override
  String get traySpoiler => 'Спойлер';

  @override
  String get filesSearchHint => 'Пошук файлів за назвою';

  @override
  String get filesClearSearch => 'Очистити пошук';

  @override
  String get filesAllTypes => 'Усі типи';

  @override
  String get filesTypeTitle => 'Показати файли типу';

  @override
  String get filesTypeDocs => 'Документи';

  @override
  String get filesTypeCode => 'Код і текст';

  @override
  String get filesTypeAudio => 'Аудіо';

  @override
  String get filesTypeVideo => 'Відео';

  @override
  String get filesTypeArchives => 'Архіви';

  @override
  String get filesTypeOther => 'Інші файли';

  @override
  String get filesFromAnyone => 'Від усіх';

  @override
  String filesFrom(String name) {
    return 'Від: $name';
  }

  @override
  String get filesFromTitle => 'Показати файли від';

  @override
  String get filesSomeone => 'Учасник';

  @override
  String get filesNewest => 'Спершу нові';

  @override
  String get filesOldest => 'Спершу старі';

  @override
  String get filesLargest => 'Спершу великі';

  @override
  String get filesOrderTitle => 'Сортувати файли';

  @override
  String get filesOnPhone => 'На цьому телефоні';

  @override
  String filesCount(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n файлів',
      few: '$n файли',
      one: '$n файл',
    );
    return '$_temp0';
  }

  @override
  String get filesNoMatch => 'Спробуйте іншу назву чи фільтр.';

  @override
  String get filesOpen => 'Відкрити';

  @override
  String get filesShowInChat => 'Показати в чаті';

  @override
  String get spoilerLabel => 'Фото під спойлером';

  @override
  String get spoilerTapToSee => 'Торкніться, щоб побачити';

  @override
  String get selectStart => 'Вибрати';

  @override
  String get selectDone => 'Завершити вибір';

  @override
  String selectCount(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Вибрано: $n',
    );
    return '$_temp0';
  }

  @override
  String get filesRemoveDownload => 'Видалити завантаження';

  @override
  String get filesRemoveDownloadLine => 'Так звільниться місце на цьому телефоні. Повідомлення залишиться. Завантажити файл знову не вийде: попросіть надіслати його ще раз, якщо він потрібен.';

  @override
  String get filesRemoveDownloadYes => 'Видалити';

  @override
  String get fileNotHere => 'Видалено з цього телефона';

  @override
  String sendSheetDiscardTitle(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Скасувати $n файлів?',
      few: 'Скасувати $n файли?',
      one: 'Скасувати $n файл?',
    );
    return '$_temp0';
  }

  @override
  String get sendSheetDiscardLine => 'Ще нічого не надіслано.';

  @override
  String get sendSheetDiscard => 'Скасувати';

  @override
  String get sendSheetKeep => 'Залишити';

  @override
  String get fileDocUnreadable => 'Цей документ не можна показати тут. Його можна зберегти або відкрити в іншому застосунку.';

  @override
  String get fileDocCut => 'Решта документа задовга, щоб показати її тут.';

  @override
  String get mediaProgressPreparingNow => 'Підготовка';

  @override
  String get mediaProgressFinishing => 'Завершення';

  @override
  String archiveMore(String n) {
    return '+ ще $n';
  }

  @override
  String archiveUnpacked(String size) {
    return '$size після розпакування';
  }

  @override
  String get archiveProtected => 'Захищено';

  @override
  String get settingsShareMenu => 'Показувати чати в меню «Поділитися»';

  @override
  String get settingsShareMenuHint => 'Ваші останні чати з’являються за назвою, коли ви ділитеся з іншого застосунку.';

  @override
  String get settingsShareMenuHintLocked => 'Ваші останні чати з’являються за назвою в меню «Поділитися» інших застосунків, лише поки Kryfo розблоковано.';

  @override
  String get settingsShareMenuDisguised => 'Ваші чати залишаються поза меню «Поділитися», поки Kryfo має інший значок.';

  @override
  String get connCheckTitle => 'Перевірити зʼєднання';

  @override
  String get connCheckLine => 'Це все, чим можна поділитися: як Tor виходить звідси, скільки це зайняло і що не пройшло. Без IP-адреси, без місцезнаходження, без рядків мостів, без ідентифікаторів пристрою. Нічого не піде, доки ви самі не скопіюєте чи не надішлете.';

  @override
  String get connCheckEnglish => 'Звіт англійською, щоб усюди читався однаково.';

  @override
  String get connCheckAgain => 'Перевірити ще раз';

  @override
  String get connCheckSend => 'Надіслати Marios';

  @override
  String get storyRow => 'Поділіться своєю історією';

  @override
  String get storyHint => 'Чому ви користуєтеся Kryfo, своїми словами. Історії поширюються лише з вашої згоди.';

  @override
  String get storyHintAnon => 'Чому ви користуєтеся Kryfo, своїми словами. Можна писати анонімно, а історії поширюються лише з вашої згоди.';

  @override
  String get storyTemplate => 'Чому я користуюся Kryfo:\n\nЩо заблоковано там, де я живу:\n\nРегіон (за бажанням):\n';

  @override
  String get chatFindingMessage => 'Шукаємо повідомлення';

  @override
  String get chatMessageGone => 'Цього повідомлення більше немає.';

  @override
  String get gifFavTab => 'Обране';

  @override
  String get gifFavAdd => 'Додати в обране';

  @override
  String get gifFavAdded => 'Додано в обране';

  @override
  String get gifFavCouldNotAdd => 'Не вдалося додати в обране. Спробуй ще раз.';

  @override
  String get gifFavRemove => 'Прибрати з обраного';

  @override
  String get gifFavRemoved => 'Прибрано з обраного';

  @override
  String get gifFavEdit => 'Змінити обране';

  @override
  String get gifFavEditTitle => 'Твоє *обране*';

  @override
  String get gifFavEditHint => 'Утримуй і перетягуй, щоб змінити порядок. Торкнися хрестика, щоб прибрати.';

  @override
  String get gifFavKept => 'Зберігається на цьому телефоні, зашифровано. Працює без пошуку GIF.';

  @override
  String get gifFavKeptDesk => 'Зберігається на цьому комп’ютері, зашифровано. Працює без пошуку GIF.';

  @override
  String get gifFavEmptyTitle => 'В обраному поки порожньо';

  @override
  String get gifFavEmptyLine => 'Утримуй GIF у чаті або у вкладці GIF, щоб додати його сюди.';

  @override
  String get gifFavMoveEarlier => 'Перемістити раніше';

  @override
  String get gifFavMoveLater => 'Перемістити пізніше';

  @override
  String gifFavTileA11y(String number) {
    return 'Обраний GIF $number';
  }

  @override
  String get groupPhotoRowHint => 'Його бачать усі в групі';

  @override
  String get groupPhotoYouChanged => 'Ви змінили фото групи';

  @override
  String groupPhotoTheyChanged(String name) {
    return '$name змінив(-ла) фото групи';
  }

  @override
  String get groupPhotoYouRemoved => 'Ви прибрали фото групи';

  @override
  String groupPhotoTheyRemoved(String name) {
    return '$name прибрав(-ла) фото групи';
  }

  @override
  String get docTraceNames => 'імена авторів';

  @override
  String get docTraceDates => 'дати';

  @override
  String get docTraceApp => 'назви застосунків і пристроїв';

  @override
  String get docTraceHistory => 'історія редагувань';

  @override
  String get docTracePaths => 'шляхи до тек';

  @override
  String get docTracePreview => 'зображення попереднього перегляду';

  @override
  String get docTraceTags => 'дані треку';

  @override
  String get docTracePhotoDetails => 'дані фото';

  @override
  String get docTraceOther => 'інші приховані дані';

  @override
  String get docListSep => ', ';

  @override
  String docCleanedLine(String list) {
    return 'Очищено перед надсиланням: $list';
  }

  @override
  String get docSendAsItIsTitle => 'Надіслати як є?';

  @override
  String get docCantCleanLine => 'Kryfo не може очистити цей файл. Він піде як є.';

  @override
  String get docCantCleanLocked => 'Він захищений паролем, тож Kryfo не може його очистити. Він піде як є.';

  @override
  String get docCantCleanSigned => 'Він підписаний, і очищення зламало б підпис. Він піде як є.';

  @override
  String get docCantCleanPhoto => 'Kryfo не може очистити це фото. Воно піде як є.';

  @override
  String get docSendAsItIs => 'Надіслати як є';

  @override
  String get deskBarMinimize => 'Згорнути';

  @override
  String get deskBarMaximize => 'Розгорнути';

  @override
  String get deskBarRestore => 'Відновити вниз';

  @override
  String get appearanceSystemBar => 'Системний рядок заголовка';

  @override
  String get appearanceSystemBarHint => 'Спрацює під час наступного запуску Kryfo';

  @override
  String get reactHeart => 'Серце';

  @override
  String get reactThumbsUp => 'Палець угору';

  @override
  String get reactLaughing => 'Сміх';

  @override
  String get reactSurprised => 'Подив';

  @override
  String get reactSad => 'Сум';

  @override
  String get reactFire => 'Вогонь';

  @override
  String get reactFokia => 'Fokia';

  @override
  String reactYours(String name) {
    return '$name, ваша';
  }

  @override
  String get reactHoldHint => 'Показати великий ефект';

  @override
  String reactChipYours(String name, String count) {
    return '$name, $count, є ваша. Торкніться, щоб прибрати';
  }

  @override
  String reactChipTheirs(String name, String count) {
    return '$name, $count. Торкніться, щоб додати свою';
  }

  @override
  String get fmtBarLabel => 'Форматування';

  @override
  String get fmtBold => 'Жирний';

  @override
  String get fmtItalic => 'Курсив';

  @override
  String get fmtUnderline => 'Підкреслений';

  @override
  String get fmtStrike => 'Закреслений';

  @override
  String get fmtCode => 'Код';

  @override
  String get fmtSpoiler => 'Спойлер';

  @override
  String get fmtLink => 'Посилання';

  @override
  String get fmtQuote => 'Цитата';

  @override
  String get fmtList => 'Список';

  @override
  String get fmtLinkHint => 'Вставте або введіть посилання';

  @override
  String get fmtLinkAdd => 'Додати посилання';

  @override
  String get fmtLinkCancel => 'Залишити слова як є';

  @override
  String get fmtLinkSheetTitle => 'Відкрити це посилання?';

  @override
  String fmtLinkSheetLine(String words) {
    return 'У тексті написано «$words». Насправді посилання веде сюди:';
  }

  @override
  String get fmtLinkOpen => 'Відкрити';

  @override
  String get fmtLinkCopy => 'Скопіювати адресу';

  @override
  String get fmtLinkCopied => 'Адресу скопійовано';

  @override
  String get fmtSpoilerHidden => 'Приховані слова, торкніться, щоб показати';

  @override
  String get fmtCodeLabel => 'Код';

  @override
  String get fmtCopy => 'Копіювати';

  @override
  String get fmtCopied => 'Скопійовано';

  @override
  String get fmtCopyCode => 'Копіювати код';

  @override
  String get reactHoldPill => 'Утримуйте ❤️ 🔥 😂 або Fokia для великого ефекту';

  @override
  String get fmtTipLead => 'Виділіть текст, щоб оформити його, або наберіть';

  @override
  String get fmtTipSamples => '**жирний** _курсив_ ||спойлер||';

  @override
  String get backupTipPill => 'Час від часу робіть резервну копію, про всяк випадок';

  @override
  String get linkCheckPillChecking => 'Перевірка зв’язку…';

  @override
  String get linkCheckPillRetrying => 'Не вдалося перевірити, повторюємо';

  @override
  String get sendSheetOpenInGallery => 'Відкрити в галереї';

  @override
  String get pickNotOnPhone => 'Фото не надійшло. Якщо воно лише в хмарі, спершу відкрий його в Google Фото.';

  @override
  String get settingsBlockAi => 'Блокувати ШІ і знімки екрана';

  @override
  String get settingsBlockAiLine => 'Блокує знімки екрана й не дає Gemini та іншим асистентам читати Kryfo.';

  @override
  String get settingsBlockAiLineDesk => 'Блокує знімки та запис екрана вікна Kryfo і не пускає його у Windows Recall.';

  @override
  String get shareOfflineRow => 'Поділитися Kryfo без інтернету';

  @override
  String get shareOfflineRowHint => 'Інтернет не потрібен';

  @override
  String get shareNoKryfoYet => 'У них ще немає Kryfo?';

  @override
  String get shareGiveOffline => 'Передай без інтернету, з телефона на телефон';

  @override
  String get sharePickTitle => 'Поділитися Kryfo';

  @override
  String get sharePickHead => 'Немає інтернету?\n*Передай далі.*';

  @override
  String get sharePickLine => 'Дай Kryfo тому, хто поруч. Без магазину застосунків, без інтернету, без посередників.';

  @override
  String get shareHow => 'Як';

  @override
  String get sharePhoneToPhone => 'З телефона на телефон';

  @override
  String get shareBest => 'Найкраще';

  @override
  String get sharePhoneHint => 'Твій телефон створює маленький Wi-Fi. Вони сканують і завантажують.';

  @override
  String get sharePhoneHintOwn => 'Увімкни точку доступу. Вони сканують і завантажують.';

  @override
  String get shareSendFileHint => 'Quick Share, Bluetooth або будь-який застосунок';

  @override
  String get shareUsb => 'Зберегти на флешку або SD-карту';

  @override
  String get shareUsbHint => 'Для того, кого побачиш пізніше';

  @override
  String get shareYourWords => '4 слова твого Kryfo';

  @override
  String get shareTheirsShowSame => 'Їхній Kryfo покаже ті самі 4 слова після встановлення.';

  @override
  String sharePickFoot(String version, String size) {
    return 'Kryfo $version · $size · для телефонів на Android. iPhone встановлює застосунки лише з App Store.';
  }

  @override
  String shareMb(int mb) {
    final intl.NumberFormat mbNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String mbString = mbNumberFormat.format(mb);

    return '$mbString МБ';
  }

  @override
  String get shareStepOneTheirs => 'Крок 1 з 2 · їхній телефон';

  @override
  String get shareMakingWifi => 'Створюю маленький Wi-Fi';

  @override
  String get shareMakingWifiLine => 'Лише для цього телефона і їхнього. Кілька секунд.';

  @override
  String get shareScanToJoin => 'Скануй, щоб під’єднатися до мого Wi-Fi';

  @override
  String get shareQrJoinLabel => 'QR-код для під’єднання до Wi-Fi';

  @override
  String get shareNetwork => 'Мережа';

  @override
  String get sharePassword => 'Пароль';

  @override
  String get shareOnlyTheseTwo => 'Лише для цього телефона і їхнього. Він не під’єднаний до інтернету.';

  @override
  String get shareLeftWifi => 'Твій телефон від’єднався від свого Wi-Fi для цього. Kryfo використовує мобільний інтернет, доки ти не зупиниш передачу.';

  @override
  String get shareTheyreConnected => 'Вони під’єдналися';

  @override
  String get shareStepOneHotspot => 'Крок 1 з 2 · твоя точка доступу';

  @override
  String get shareTurnOnHotspot => 'Увімкни точку доступу';

  @override
  String get shareOwnLine => 'У цій версії Android Kryfo не може сам створити Wi-Fi. Це один перемикач у налаштуваннях.';

  @override
  String get shareOpenHotspotSettings => 'Відкрити налаштування точки доступу';

  @override
  String get shareOwnStep2 => 'Увімкни точку доступу Wi-Fi';

  @override
  String get shareOwnStep3 => 'Повернися в Kryfo';

  @override
  String get shareHotspotOn => 'Точку доступу ввімкнено';

  @override
  String get shareWaitingHotspot => 'Чекаю на точку доступу';

  @override
  String get shareOwnJoinLine => 'Вони під’єднуються у своїх налаштуваннях Wi-Fi, з назвою і паролем із твоїх налаштувань. Якщо в тебе ввімкнений мобільний інтернет, вони можуть ним користуватися, поки під’єднані.';

  @override
  String get shareStepTwo => 'Крок 2 з 2 · їхня камера';

  @override
  String get shareScanToDownload => 'Скануй, щоб завантажити';

  @override
  String get shareQrPageLabel => 'QR-код для завантаження Kryfo';

  @override
  String shareOrOpen(String link) {
    return 'Або відкрий $link';
  }

  @override
  String get shareWhileOpen => 'Код працює, поки цей екран відкритий.';

  @override
  String shareDownloadsDone(int count) {
    return 'Завантажено повністю';
  }

  @override
  String shareDownloading(int done, int total) {
    final intl.NumberFormat doneNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String doneString = doneNumberFormat.format(done);
    final intl.NumberFormat totalNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Завантаження · $doneString з $totalString МБ';
  }

  @override
  String get shareReadyNext => 'Готово для наступного';

  @override
  String get shareWaitingThem => 'Чекаємо на них';

  @override
  String get shareTheirsWillShow => 'Їхній Kryfo покаже';

  @override
  String get shareCheckTogether => 'Перевірити разом';

  @override
  String get shareKeepOpen => 'Не закривай цей екран, доки вони не закінчать.';

  @override
  String get shareStop => 'Зупинити';

  @override
  String get shareCheckTitle => 'Перевірити 4 слова';

  @override
  String get shareSameWords => 'Ті самі *4 слова?*';

  @override
  String get shareSameOk => '4 слова допомагають помітити плутанину. Щоб бути певним, що копія справжня, ділися через свій Wi-Fi або кабель.';

  @override
  String get shareSameBad => 'Слова інші: скажи не користуватися нею і видалити.';

  @override
  String get shareBackToSharing => 'Повернутися до передачі';

  @override
  String get shareDoneHead => 'Kryfo *передано*';

  @override
  String shareDoneLine(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString людини отримали його від тебе.',
      many: '$countString людей отримали його від тебе.',
      few: '$countString людини отримали його від тебе.',
      one: '$countString людина отримала його від тебе.',
    );
    return '$_temp0 Попроси перевірити 4 слова, перш ніж користуватися.';
  }

  @override
  String get shareDoneOwn => 'Передачу вимкнено. Точка доступу ще ввімкнена, вимкни її, коли закінчиш.';

  @override
  String get shareNothingKept => 'Нічого про те, хто завантажив, не зберігається.';

  @override
  String get shareWifiOffKept => 'Маленький Wi-Fi знову вимкнено. Нічого про те, хто завантажив, не зберігається.';

  @override
  String shareCheckVersionLine(String version) {
    return 'У них теж має бути Kryfo $version. Старіша версія? Попроси видалити її.';
  }

  @override
  String shareRxVersionLine(String version) {
    return 'Це копія Kryfo $version. На екрані друга має бути та сама версія.';
  }

  @override
  String sharePageVersion(String version) {
    return 'Це Kryfo $version. Під час першого запуску він показує ту саму версію.';
  }

  @override
  String get sharePageAfter => 'Після встановлення видали завантажений файл і забудь цю мережу Wi-Fi.';

  @override
  String get shareDeskOwnUnchecked => 'Ще не звірено з випуском. Kryfo перевірить, щойно підключиться Tor.';

  @override
  String get shareDeskOwnOther => 'Не збігається з випуском, тож Kryfo його не роздає.';

  @override
  String get shareDeskOwnCheckHead => 'Kryfo роздає лише перевірені інсталятори';

  @override
  String get shareWifiOffKryfoKept => 'Маленький Wi-Fi знову вимкнено. Kryfo нічого не зберігає про те, хто завантажив.';

  @override
  String get shareShowMyQr => 'Показати мій QR, щоб додати мене';

  @override
  String get shareStopped => 'Передачу зупинено';

  @override
  String get shareStoppedZero => 'Цього разу ніхто не завантажив. Маленький Wi-Fi знову вимкнено.';

  @override
  String get shareStoppedZeroOwn => 'Цього разу ніхто не завантажив. Точка доступу ще ввімкнена, вимкни її в налаштуваннях, коли захочеш.';

  @override
  String get shareStoppedLeft => 'Екран передачі закрився, тому Kryfo зупинив передачу. Завантаження, що тривало, мало 2 хвилини, щоб завершитися.';

  @override
  String get shareStoppedLock => 'Kryfo заблокувався, тому передачу зупинено. Завантаження, що тривало, мало 2 хвилини, щоб завершитися.';

  @override
  String get shareStoppedGuess => 'Хтось пробував забагато хибних посилань, тому Kryfo зупинився для безпеки. Почни знову, щоб отримати новий код.';

  @override
  String get shareStartAgain => 'Почати знову';

  @override
  String get shareFailedHead => 'Телефон не запустив Wi-Fi';

  @override
  String get shareFailedLine => 'Так буває, коли точка доступу або інша роздача Wi-Fi вже ввімкнена. Вимкни її і спробуй знову.';

  @override
  String get shareFileInstead => 'Краще надіслати файл застосунку';

  @override
  String shareSignedSize(String size) {
    return '$size · підписано Kryfo';
  }

  @override
  String get shareFileLine => 'Quick Share і Bluetooth працюють без інтернету. Після встановлення перевірте разом 4 слова.';

  @override
  String get shareChooseApp => 'Вибрати застосунок';

  @override
  String get shareUsbLine => 'Встав флешку або карту і вибери її. Kryfo збереже файл застосунку і коротку нотатку з 4 словами.';

  @override
  String get shareUsbNoteHint => '4 слова і як їх перевірити';

  @override
  String get shareChooseWhere => 'Вибрати місце';

  @override
  String get shareUsbPlace => 'флешку або карту';

  @override
  String get shareSaveToUsb => 'Зберегти на USB';

  @override
  String shareCopyingTo(String place) {
    return 'Kryfo копіюється: $place';
  }

  @override
  String get shareKeepPlugged => 'Не виймай, доки не завершиться.';

  @override
  String shareSavedTo(String place) {
    return 'Збережено: *$place*';
  }

  @override
  String get shareSavedLater => 'Тому, хто отримає це пізніше: встанови застосунок і перевір, що його 4 слова збігаються з нотаткою.';

  @override
  String shareNoSpace(String place) {
    return 'Замало місця: $place';
  }

  @override
  String shareNoSpaceLine(String need, String free) {
    return 'Kryfo потрібно там $need. Вільно $free.';
  }

  @override
  String get shareSaveFailed => 'Kryfo не зміг зберегти туди';

  @override
  String get shareSaveFailedLine => 'Можливо, флешку або карту вийняли. Спробуй знову або вибери інше місце.';

  @override
  String get shareChooseAnother => 'Вибрати інше місце';

  @override
  String shareNoteTitle(String version) {
    return 'Kryfo $version для Android';
  }

  @override
  String shareNoteHow(String file) {
    return 'Встанови $file і відкрий. Під час першого запуску Kryfo показує 4 слова. Вони мають бути такими:';
  }

  @override
  String get shareNoteSame => 'Кожна копія з F-Droid, GitHub і kryfo.app показує ці самі слова. Слова інші? Не користуйся. Видали.';

  @override
  String shareWordsSaid(String words) {
    return '4 слова: $words';
  }

  @override
  String get sharePageFriend => 'З тобою діляться Kryfo. Інтернет не потрібен.';

  @override
  String sharePageDownload(String size) {
    return 'Завантажити Kryfo · $size';
  }

  @override
  String get sharePageForAndroid => 'Для телефонів на Android';

  @override
  String get sharePageForAndroidNewer => 'Для телефонів на Android. Цей файл для новіших телефонів. Якщо старий телефон пише «Програму не встановлено», візьми Kryfo пізніше на kryfo.app або у F-Droid.';

  @override
  String get sharePageThen => 'Потім';

  @override
  String get sharePageStep1 => 'Якщо браузер запитає, натисни «Зберегти»';

  @override
  String get sharePageStep2 => 'Відкрий файл і дозволь встановлення з цього браузера';

  @override
  String get sharePageStep3 => 'Відкрий Kryfo і звір 4 слова з тим, хто ділиться';

  @override
  String get sharePageWordsLabel => 'Kryfo того, хто ділиться, показує ці 4 слова';

  @override
  String get sharePageWordsLine => 'Kryfo показує їх під час першого запуску. Слова інші? Не користуйся. Видали.';

  @override
  String sharePageVerifier(String start, String end) {
    return 'Маєш AppVerifier? Відбиток починається з $start і закінчується на $end.';
  }

  @override
  String get sharePageIosA => 'На цій сторінці Kryfo для телефонів на Android.';

  @override
  String get sharePageIosB => 'iPhone встановлює застосунки лише з App Store.';

  @override
  String get shareRxIsReal => 'Це справжній Kryfo?';

  @override
  String get shareRxCompare => 'Порівняй ці *4 слова*';

  @override
  String get shareRxLine => 'Той, хто поділився, бачить ті самі 4 слова. Вони допомагають помітити плутанину. Щоб бути певним, що копія справжня, отримай її через власний Wi-Fi друга або кабель.';

  @override
  String get shareRxSigned => 'Ті самі слова на кожній копії для Android з F-Droid, GitHub і kryfo.app';

  @override
  String get shareRxDifferent => 'Слова інші? Не користуйся. Видали і візьми Kryfo знову.';

  @override
  String get shareRxTheyDont => 'Не збігаються';

  @override
  String get shareRxTheyMatch => 'Збігаються';

  @override
  String get shareRxWelcome => 'Вітаємо в *Kryfo*';

  @override
  String get shareRxWelcomeLine => 'Слова збігаються. Налаштуймо.';

  @override
  String get shareRxSetUp => 'Налаштувати Kryfo';

  @override
  String get shareGiveOfflinePc => 'Дай їм Kryfo без інтернету, з цього комп’ютера';

  @override
  String get shareKryfoWindows => 'Kryfo для Windows';

  @override
  String get shareKryfoLinux => 'Kryfo для Linux';

  @override
  String get shareKryfoAndroid => 'Kryfo для телефонів Android';

  @override
  String get shareDeskPickLine => 'Дай Kryfo людям поруч, просто з цього комп’ютера. Без магазину застосунків, без посередників.';

  @override
  String get shareDeskSmallWifi => 'Створити маленький Wi-Fi';

  @override
  String get shareDeskSmallHintWin => 'Лише для цього комп’ютера та їхнього, найнадійніше в громадських місцях. Якщо Windows не зможе, відкриємо її налаштування точки доступу.';

  @override
  String get shareDeskSmallHintLinux => 'Лише для цього комп’ютера та їхнього, найнадійніше в громадських місцях.';

  @override
  String get shareDeskLan => 'У цьому Wi-Fi або мережі';

  @override
  String get shareDeskLanHint => 'Для інших комп’ютерів. Вони відкривають посилання і завантажують.';

  @override
  String get shareDeskLanPhones => 'Телефони Android отримують його через маленький Wi-Fi або флешку, тож ніхто в цій мережі не підмінить файл.';

  @override
  String get shareDeskLanPhonesUsb => 'Телефони Android отримують його через флешку, тож ніхто в цій мережі не підмінить файл.';

  @override
  String get sharePageAndroidLan => 'Цей комп’ютер дає Kryfo для Android лише через свій Wi-Fi або флешку, тож ніхто в спільній мережі не підмінить файл. Попроси в друга одне з двох.';

  @override
  String get shareDeskReplaceHead => 'Замінити файли з такою самою назвою?';

  @override
  String get shareDeskReplaceLine => 'У цій папці вже є файли з такими назвами. Копії Kryfo стануть на їхнє місце.';

  @override
  String get shareDeskReplace => 'Замінити';

  @override
  String get shareDeskUsb => 'Зберегти на флешку або в папку';

  @override
  String get shareDeskWhat => 'Що роздає цей комп’ютер';

  @override
  String get shareDeskReady => 'Готово';

  @override
  String get shareDeskNoCopy => 'На цьому комп’ютері ще немає копії інсталятора';

  @override
  String get shareDeskAndroidRow => 'Телефони Android';

  @override
  String get shareDeskAndroidGet => 'Ще немає на цьому комп’ютері. Завантаж один раз, через Tor.';

  @override
  String get shareDeskMakingLine => 'Лише для цього комп’ютера та їхнього телефона. Кілька секунд.';

  @override
  String get shareDeskOnlyTwo => 'Лише для цього комп’ютера та їхнього телефона. Він не під’єднаний до інтернету.';

  @override
  String get shareDeskOnlineLine => 'Лише для цього комп’ютера та їхнього телефона. Поки вони під’єднані, можуть користуватися інтернетом цього комп’ютера.';

  @override
  String get shareDeskLeftWifi => 'Заради цього комп’ютер від’єднався від свого Wi-Fi. Він під’єднається знову, коли ти завершиш роздавати.';

  @override
  String get shareDeskStepWin => 'Крок 1 з 2 · точка доступу Windows';

  @override
  String get shareDeskTurnOnWin => 'Увімкни мобільну точку доступу у Windows';

  @override
  String get shareDeskWinLine => 'Wi-Fi цього комп’ютера не може створити мережу для Kryfo. Windows може, одним перемикачем.';

  @override
  String get shareDeskWinStep2 => 'Увімкни мобільну точку доступу';

  @override
  String get shareDeskWinOn => 'Мобільна точка доступу ввімкнена';

  @override
  String get shareDeskWinWaiting => 'Чекаю на мобільну точку доступу';

  @override
  String get shareDeskWinJoin => 'Вони під’єднуються за назвою і паролем, які там показує Windows. Якщо комп’ютер у мережі, вони можуть користуватися його інтернетом, поки під’єднані.';

  @override
  String get shareDeskOnWifi => 'У цьому Wi-Fi';

  @override
  String get shareDeskFirewall => 'Windows питає, чи пустити Kryfo в цю мережу. Обери приватні мережі.';

  @override
  String get shareDeskOnlyNetwork => 'Лише в цій мережі. З інтернету недоступно.';

  @override
  String get shareDeskOnlySmall => 'Лише в цьому маленькому Wi-Fi.';

  @override
  String get shareDeskNewLink => 'Посилання нове щоразу, коли ти це відкриваєш.';

  @override
  String get shareDeskPublicHint => 'У кав’ярні чи іншому громадському Wi-Fi краще створи маленький Wi-Fi або візьми флешку.';

  @override
  String get shareDeskPublicHintUsb => 'У кав’ярні чи іншому громадському Wi-Fi краще візьми флешку.';

  @override
  String get shareDeskCanGet => 'Що можна отримати · звірте 4 слова';

  @override
  String shareDeskStartsWith(String command, String hex) {
    return '$command починається з $hex';
  }

  @override
  String get shareDeskSameAndroid => 'Ті самі слова на кожній копії для Android з F-Droid, GitHub і kryfo.app';

  @override
  String shareDeskPhonesSee(String name) {
    return 'Телефони, що відкрили посилання, бачать «На цьому комп’ютері лише $name».';
  }

  @override
  String get shareDeskKeepOpen => 'Не закривай це вікно, доки вони не закінчать.';

  @override
  String get shareDeskBlockedHead => 'Інший пристрій не може дістатися до цього комп’ютера';

  @override
  String get shareDeskBlockedWin => 'Перевірте, що ви в одному Wi-Fi. Якщо Windows питала про Kryfo, дозволь його в приватних мережах.';

  @override
  String get shareDeskBlockedLinux => 'Можливо, брандмауер на цьому комп’ютері блокує Kryfo. Дозволь його або візьми флешку.';

  @override
  String get shareDeskUseUsb => 'Краще взяти флешку';

  @override
  String get shareDeskUseUsbShort => 'Взяти флешку';

  @override
  String get shareDeskPublicHead => 'Ця мережа не підходить для роздачі';

  @override
  String get shareDeskPublicLine => 'Тут цей комп’ютер доступний з інтернету, тож Kryfo не відкриває тут сторінку. Краще створи маленький Wi-Fi або візьми флешку.';

  @override
  String get shareDeskPublicLineUsb => 'Тут цей комп’ютер доступний з інтернету, тож Kryfo не відкриває тут сторінку. Краще візьми флешку.';

  @override
  String get shareDeskOfflineHead => 'Цей комп’ютер не під’єднаний до жодної мережі';

  @override
  String get shareDeskOfflineLine => 'Під’єднайся до Wi-Fi, створи маленький Wi-Fi або візьми флешку.';

  @override
  String get shareDeskOfflineLineUsb => 'Під’єднайся до Wi-Fi чи мережі, або візьми флешку.';

  @override
  String get shareDeskFailedHead => 'Цей комп’ютер не запустив Wi-Fi';

  @override
  String get shareDeskFailedLine => 'Його Wi-Fi може бути зайнятий або вимкнений. Спробуй ще раз або роздай у цьому Wi-Fi.';

  @override
  String get shareDeskNoPageHead => 'Kryfo не зміг відкрити свою сторінку';

  @override
  String get shareDeskNoPageLine => 'Спробуй ще раз. Якщо повториться, візьми флешку.';

  @override
  String get shareDeskPageOff => 'Сторінку вимкнено, її порт закрито.';

  @override
  String get shareDeskWinOffLine => 'Сторінку Kryfo вимкнено. Коли закінчиш, вимкни мобільну точку доступу в налаштуваннях Windows.';

  @override
  String get shareDeskStoppedZero => 'Цього разу ніхто не завантажив. Сторінку вимкнено, її порт закрито.';

  @override
  String get shareDeskUsbLine => 'Обери, що зберегти, потім флешку або папку. До файлів додасться коротка нотатка з 4 словами.';

  @override
  String get shareDeskNoteHint => '4 слова і команди для хешу';

  @override
  String get shareDeskTotal => 'Усього';

  @override
  String get shareDeskChooseFolder => 'Вибрати папку';

  @override
  String get shareDeskOpenFolder => 'Відкрити папку';

  @override
  String get shareDeskSavedLater => 'Тому, хто отримає пізніше: перед запуском звір 4 слова або хеш файлу з нотаткою.';

  @override
  String get shareDeskSpaceFewer => 'Зніми позначку з файлу або обери інше місце.';

  @override
  String get shareDeskSpaceOther => 'Обери інше місце.';

  @override
  String get shareDeskPickFewer => 'Вибрати менше файлів';

  @override
  String shareDeskNoteTitle(String version) {
    return 'Kryfo $version, передано без інтернету';
  }

  @override
  String get shareDeskNoteCheck => 'Перевір файл перед запуском чи встановленням. SHA-256 хеш файлу для комп’ютера починається з тих самих знаків, що нижче. Файл для Android показує свої 4 слова, коли Kryfo відкривається вперше.';

  @override
  String get shareDeskNoCopyHead => 'На цьому комп’ютері ще немає копії його інсталятора';

  @override
  String get shareDeskNoCopyWin => 'Kryfo зберігає її, коли його встановлюють з інсталяційного файлу. У zip і старших встановлень її немає.';

  @override
  String get shareDeskNoCopyLinux => 'Kryfo зберігає її, коли install.sh отримує tar.gz, з якого він прийшов.';

  @override
  String get shareDeskStillAndroid => 'Він однаково може роздати Kryfo для телефонів Android.';

  @override
  String get shareDeskGetAndroidLine => 'Він зможе роздати Kryfo для телефонів Android, коли ти його завантажиш через Tor.';

  @override
  String get shareDeskGetAndroid => 'Завантажити версію для Android';

  @override
  String get shareDeskOtherTitle => 'Завантажити інші версії';

  @override
  String get shareDeskOtherHead => 'Завантаж їх *через Tor*';

  @override
  String get shareDeskOtherHeadRunning => 'Завантажую *через Tor*';

  @override
  String get shareDeskOtherLine => 'Зі сторінки релізів Kryfo. Кожен файл звіряється з контрольними сумами та ключем підпису Kryfo, перш ніж його зберегти.';

  @override
  String get shareDeskOtherKeep => 'Тим часом можна далі користуватися Kryfo.';

  @override
  String get shareDeskOtherTor => 'Лише файли цієї версії Kryfo. Ніщо не починається саме.';

  @override
  String shareDeskAlready(String size) {
    return 'Уже на цьому комп’ютері · $size';
  }

  @override
  String get shareDeskAndroidMost => 'Android · більшість телефонів';

  @override
  String get shareDeskAndroidOlder => 'Android · старші телефони';

  @override
  String get shareDeskMostHint => 'Менший файл, для більшості телефонів';

  @override
  String get shareDeskChecked => 'Перевірено';

  @override
  String get shareDeskNext => 'Наступний';

  @override
  String get shareDeskNotKept => 'Не збережено';

  @override
  String get shareDeskConnecting => 'Під’єднуюся через Tor';

  @override
  String shareDeskOf(int done, String total) {
    return '$done з $total';
  }

  @override
  String get shareDeskFetchSig => 'Не підписаний Kryfo, тому видалений';

  @override
  String get shareDeskFetchHash => 'Не збігся з контрольними сумами Kryfo, тому видалений';

  @override
  String get shareDeskFetchSpace => 'Бракує місця на цьому комп’ютері';

  @override
  String get shareDeskFetchNet => 'Зв’язок обірвався. Спробуй ще раз, продовжимо з того ж місця.';

  @override
  String get shareDeskStoppedGetting => 'Зупинено. Спробуй ще раз, продовжимо з того ж місця.';

  @override
  String get shareDeskGetThem => 'Завантажити';

  @override
  String get shareDeskStopGetting => 'Зупинити завантаження';

  @override
  String sharePageDownloadNamed(String name, String size) {
    return 'Завантажити $name · $size';
  }

  @override
  String get sharePageAlsoHere => 'Ще тут:';

  @override
  String get sharePageBeforeRun => 'Перед запуском';

  @override
  String get sharePageCheckPs => 'Перевір файл у PowerShell:';

  @override
  String get sharePageCheckTerm => 'Перевір файл у терміналі:';

  @override
  String sharePageHashStarts(String hex) {
    return 'Хеш починається з $hex. На екрані твого друга те саме, разом із цими 4 словами:';
  }

  @override
  String get sharePageSmartScreen => 'Windows може сказати, що захистила комп’ютер. Обери «Докладніше», потім «Усе одно запустити».';

  @override
  String get sharePageDiffStart => 'Початок інший? Не запускай. Видали файл.';

  @override
  String sharePageOnlyComputer(String name) {
    return 'На цьому комп’ютері лише $name.';
  }

  @override
  String get sharePageAskAndroid => 'Попроси друга спершу завантажити версію для Android або надіслати тобі файл застосунку іншим способом.';

  @override
  String get shareRxBadHead => 'Не користуйся цією копією';

  @override
  String get shareRxBadLine => 'Видали її зараз. Потім візьми Kryfo на kryfo.app, у F-Droid або в того, кому довіряєш.';

  @override
  String get shareRxDelete => 'Видалити цей застосунок';

  @override
  String get shareRxCompareAgain => 'Порівняти ще раз';

  @override
  String get shareRxRedHead => 'Ця копія не підписана Kryfo';

  @override
  String get shareRxRedLine => 'Її 4 слова не збігаються зі словами Kryfo. Не користуйся. Видали і візьми Kryfo знову.';

  @override
  String shareRxRedCard(String words) {
    return 'Слова Kryfo: $words, на кожній копії з F-Droid, GitHub і kryfo.app.';
  }

  @override
  String get shareAppFile => 'Надіслати файл застосунку';

  @override
  String get shareWordsAskLine => 'Попроси прочитати вголос 4 слова, які показує їхній Kryfo. Ось твої.';

  @override
  String mediaSetPhotosSaved(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Збережено $n фото',
      many: 'Збережено $n фото',
      few: 'Збережено $n фото',
      one: 'Збережено $n фото',
    );
    return '$_temp0';
  }

  @override
  String mediaSetVideosSaved(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Збережено $n відео',
      many: 'Збережено $n відео',
      few: 'Збережено $n відео',
      one: 'Збережено $n відео',
    );
    return '$_temp0';
  }

  @override
  String mediaSetItemsSaved(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Збережено фото й відео: $n',
    );
    return '$_temp0';
  }

  @override
  String mediaSetSavedSome(String saved, String total) {
    return 'Збережено $saved з $total. Відкрий решту в переглядачі, щоб зберегти їх.';
  }

  @override
  String photoQualityAbout(String size) {
    return 'близько $size';
  }

  @override
  String get voiceHowTitle => 'Як це працює';

  @override
  String get voiceHowWhat => 'Голосові повідомлення стають текстом просто під кожним із них.';

  @override
  String get voiceHowHere => 'Усе працює на цьому телефоні, навіть без інтернету. Нічого з почутого нікуди не надсилається.';

  @override
  String get voiceHowHereDesk => 'Усе працює на цьому комп’ютері, навіть без інтернету. Нічого з почутого нікуди не надсилається.';

  @override
  String voiceHowSize(String size) {
    return 'Мовна модель Whisper важить близько $size. Завдяки цьому вона розуміє багато мов без інтернету. Завантажується один раз, лише через Wi-Fi, якщо ти цього не зміниш.';
  }

  @override
  String voiceHowDelete(String model) {
    return 'Щоб видалити її, торкнися кошика поруч із «$model». Готові розшифровки залишаться.';
  }

  @override
  String deskCatchUpOne(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n нового повідомлення',
      many: '$n нових повідомлень',
      few: '$n нові повідомлення',
      one: '$n нове повідомлення',
    );
    return '$_temp0';
  }

  @override
  String deskCatchUpMany(int count, String m, String c) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Нових повідомлень: $m, у $c чатах',
      many: 'Нових повідомлень: $m, у $c чатах',
      few: 'Нових повідомлень: $m, у $c чатах',
      one: 'Нових повідомлень: $m, у $c чаті',
    );
    return '$_temp0';
  }

  @override
  String get desktopCloseRow => 'Коли я закриваю вікно';

  @override
  String get desktopCloseKeep => 'Працювати далі';

  @override
  String get desktopCloseQuit => 'Закрити Kryfo';

  @override
  String get desktopCloseKeepLine => 'Kryfo лишається в треї, і повідомлення далі надходять.';

  @override
  String get desktopCloseQuitLine => 'Kryfo закривається. Повідомлення надійдуть, коли ти знову його відкриєш.';

  @override
  String get desktopStartRowWindows => 'Запускати Kryfo разом із Windows';

  @override
  String get shareInChat => 'Надіслати в чаті Kryfo';

  @override
  String get shareInChatHint => 'Контакту з останньою версією Kryfo, який зможе передати далі';

  @override
  String get shareChatLimit => 'Файли до 50 МБ. Більшим може бути лише власний файл застосунку Kryfo.';

  @override
  String shareChatAppTitle(String version) {
    return 'Kryfo $version для Android';
  }

  @override
  String get shareChatAppPlain => 'Kryfo для Android';

  @override
  String get shareChatNeedsLatest => 'Потрібна остання версія Kryfo';

  @override
  String shareChatNeedsLatestLine(String name) {
    return '$name: потрібна остання версія Kryfo. Після оновлення спробуй знову.';
  }

  @override
  String get shareChatUnknown => 'Kryfo дізнається версію з повідомлень співрозмовника';

  @override
  String shareChatUnknownLine(String name) {
    return 'Kryfo дізнається версію з повідомлень. Коли $name тобі напише, спробуй знову.';
  }

  @override
  String get shareChatCantTake => 'Їхній Kryfo не може приймати файли застосунку';

  @override
  String get shareChatOnPhone => 'Відкрийте його на телефоні';

  @override
  String get shareChatNotSent => 'Kryfo не зміг підтвердити підпис цієї копії, тому вона залишається тут.';

  @override
  String shareChatSending(int done, int total) {
    return 'Надсилання · $done з $total МБ';
  }

  @override
  String shareChatDownload(String size) {
    return 'Завантажити · $size';
  }

  @override
  String shareChatProgress(int done, int total) {
    return '$done з $total МБ';
  }

  @override
  String shareChatNoSpace(String need, String free) {
    return 'Замало місця. Потрібно $need, вільно $free.';
  }

  @override
  String shareChatWords(String words) {
    return '4 слова: $words';
  }

  @override
  String get shareChatSave => 'Зберегти';

  @override
  String get shareChatPass => 'Передати далі';

  @override
  String get shareChatInstallLine => 'Збережені файли встановлюються із застосунку «Файли».';

  @override
  String get shareChatRefused => 'Цей файл не був підписаний Kryfo, тому Kryfo його видалив.';

  @override
  String get linkConfirmTitle => 'Підтвердіть на телефоні';

  @override
  String get linkConfirmLine => 'Відкрийте Kryfo на телефоні. Щойно він підтвердить, що цей комп’ютер досі пов’язаний, повідомлення надсилатимуться звідси.';

  @override
  String get devicesLinkOwnWarning => 'Пов’язуйте лише свій комп’ютер, який зараз перед вами. Будь-хто, кого ви пов’яжете, зможе читати й надсилати всі ваші повідомлення.';

  @override
  String get devicesNewComputerNotice => 'Пов’язано новий комп’ютер';

  @override
  String get devicesNewComputerShade => 'Він може читати й надсилати ваші повідомлення. Якщо він не ваш, відкрийте Kryfo і приберіть його.';

  @override
  String get notesSyncedWithDevices => 'Синхронізовано з вашими пристроями';

  @override
  String pcUpdateReadyTitle(String version) {
    return 'Kryfo $version готовий';
  }

  @override
  String get pcUpdateReadyLine => 'Завантажено й перевірено. Kryfo перезапуститься, щоб оновитися.';

  @override
  String get pcUpdateNow => 'Оновити';

  @override
  String get pcUpdateLater => 'Пізніше';

  @override
  String get pcUpdateRefused => 'Це завантаження не збіглося з підписаним випуском, тож нічого не встановлено. Завантажте Kryfo зі сторінки завантаження.';

  @override
  String get pcUpdateNoFolder => 'Kryfo не може оновити свою теку тут. Нова версія є на сторінці завантаження.';

  @override
  String get pcUpdateCouldNotStart => 'Не вдалося почати оновлення. Спробуйте ще раз за мить.';

  @override
  String get findNameRow => 'Знайти за @name';

  @override
  String get findNameRowLine => 'Знайдіть людину за публічним іменем';

  @override
  String get findNameHint => 'name';

  @override
  String get findNameShort => 'Введіть щонайменше 3 літери або цифри';

  @override
  String get settingsCantStop => 'Що Kryfo не може зупинити';

  @override
  String get cantStopLede => 'Кожна функція Kryfo робить те, що обіцяє. Тут сказано, де закінчується кожна.';

  @override
  String get cantStopShotsHead => 'Блокування знімків екрана в чатах, групах і кімнатах';

  @override
  String get cantStopShotsA11y => 'Застосунки, яким ти дозволив читати екран (спеціальні можливості), і далі можуть читати чат.';

  @override
  String get cantStopShotsMod => 'Телефон з root або зміненою системою, чи копія Kryfo, змінена так, щоб не зважати на блокування.';

  @override
  String get cantStopShotsDesk => 'На комп’ютерах з Linux знімки екрана заблокувати не можна. На Windows це робить «Блокувати ШІ і знімки екрана».';

  @override
  String get cantStopAiHead => 'Блокувати ШІ і знімки екрана';

  @override
  String get cantStopAiA11y => 'На Android з 8 по 13 застосунки, яким ти дав доступ до екрана (спеціальні можливості), і далі можуть читати Kryfo. З Android 14 це можуть лише справжні спеціальні можливості, як-от TalkBack.';

  @override
  String get cantStopAiGemini => 'Нова автоматизація екрана в Gemini (Android 16, деякі телефони Pixel і Galaxy) працює лише в застосунках, які ти вибрав, і Kryfo серед них немає. Ми ще не змогли її перевірити.';

  @override
  String get cantStopAiKeyboard => 'Застосунок клавіатури бачить, що ти друкуєш, у Kryfo, як і в будь-якому застосунку. Користуйся клавіатурою, якій довіряєш.';

  @override
  String get cantStopAiDesk => 'На Windows Recall і захоплення екрана заблоковано. Linux не може їх заблокувати.';

  @override
  String get cantStopIconHead => 'Сховати значок застосунку';

  @override
  String get cantStopIconApps => 'Інші застосунки на твоєму телефоні і далі бачать, що Kryfo встановлено.';

  @override
  String get cantStopIconAndroid => 'Власні вікна й запити Android можуть показувати його назву.';

  @override
  String get cantStopDeviceHead => 'Вилучити пов’язаний пристрій';

  @override
  String get cantStopDeviceKept => 'Пристрій, який хтось зламав, може зберегти повідомлення, що на ньому вже є.';

  @override
  String get cantStopCleanHead => 'Очищення фото й відео';

  @override
  String get cantStopCleanMarks => 'Невидимі водяні знаки й власний відбиток сенсора камери лишаються в знімку.';

  @override
  String get cantStopCleanShown => 'Те, що видно на знімку (обличчя, місця, відблиски), теж лишається.';

  @override
  String get cantStopPassHead => 'Парольна фраза на комп’ютері';

  @override
  String get cantStopPassGuess => 'Той, хто скопіює теку Kryfo, може підбирати парольні фрази на своєму комп’ютері. Чотири й більше випадкових слів витримають, коротка фраза ні.';

  @override
  String get cantStopOnSite => 'Читати на kryfo.app';

  @override
  String get trayVideoDeskLine => 'З комп\'ютера відео йдуть у повній якості.';

  @override
  String get fileNeedsTor => 'Великі файли йдуть через Tor. Торкніться, щоб надіслати, коли Tor під\'єднається.';

  @override
  String get shareKryfoOlder => 'Kryfo для старих телефонів';

  @override
  String get sharePickFirst => 'Вибери перший. Якщо не встановиться, спробуй інший.';

  @override
  String shareNameSize(String name, String size) {
    return '$name · $size';
  }

  @override
  String shareGetFirst(String size) {
    return 'Спершу завантажити · $size';
  }

  @override
  String get shareOlderHint => 'Для телефонів, де перший не встановлюється';

  @override
  String get shareFetchSpacePhone => 'На цьому телефоні замало місця';

  @override
  String shareGetFirstAbout(String size) {
    return 'Спершу завантажити · близько $size';
  }

  @override
  String get nameOfferTitle => 'Отримати @name';

  @override
  String get nameOfferLine => 'Щоб тебе могли додати за ім’ям';

  @override
  String get nameOfferYours => 'Твій @name';

  @override
  String handleRemoveLock(Object handle) {
    return '30 днів ніхто не зможе зайняти @$handle.';
  }

  @override
  String handleRemoved(Object handle) {
    return '@$handle видалено';
  }

  @override
  String get handleListOff => 'Вимк.: тебе все одно можна додати, ввівши точний @name.';

  @override
  String get handleListOn => 'Увімк.: твій @name з’являється, коли хтось вводить його частину в пошуку.';

  @override
  String get handleTakeBack => 'Ти нещодавно його відпустив. Повернути його можеш лише ти.';

  @override
  String get contactWhoTheyAre => 'Хто це';

  @override
  String get contactWordsAreTheirs => 'Три слова цієї людини. Номер безпеки підтверджує, що це вона.';
}
