// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get atmosphereNone => 'Нет';

  @override
  String get atmosphereEmber => 'Угли';

  @override
  String get atmosphereDusk => 'Сумерки';

  @override
  String get atmosphereMoss => 'Мох';

  @override
  String get atmosphereRose => 'Роза';

  @override
  String get atmosphereDots => 'Точки';

  @override
  String get atmosphereGrid => 'Сетка';

  @override
  String get atmosphereWaves => 'Волны';

  @override
  String get atmosphereDoodle => 'Рисунки';

  @override
  String get atmosphereRain => 'Дождь';

  @override
  String get atmosphereLateNight => 'Глубокая ночь';

  @override
  String get atmosphereWarmAfternoon => 'Тёплый день';

  @override
  String get atmosphereSnow => 'Снег';

  @override
  String get atmosphereDesert => 'Пустыня';

  @override
  String get atmospherePaper => 'Бумага';

  @override
  String get accentYellow => 'Жёлтый';

  @override
  String get accentGrey => 'Серый';

  @override
  String get accentPurple => 'Фиолетовый';

  @override
  String get accentLime => 'Лайм';

  @override
  String get accentVelvet => 'Бархатный';

  @override
  String get accentBlue => 'Синий';

  @override
  String get appearancePreview => 'Так будут выглядеть твои чаты в этом цвете';

  @override
  String get appearanceSampleIn => 'Сегодня вечером в силе?';

  @override
  String get appearanceSampleOut => 'Да. В восемь, на том же месте.';

  @override
  String get appearanceSampleButton => 'Ответить';

  @override
  String get appearanceAccentHint => 'Этим цветом будут кнопки, твои сообщения и ссылки. Значок приложения останется жёлтым.';

  @override
  String get appearanceChatWallpaper => 'Обои чатов';

  @override
  String get appearanceEveryChat => 'Все чаты';

  @override
  String get appearanceWallpaperHint => 'Собственные обои чата, выбранные в его меню, важнее. Фото остаются на этом телефоне, зашифрованные вместе с твоими чатами.';

  @override
  String get appearanceWallpaperHintDesk => 'Собственные обои чата, выбранные в его меню, важнее. Фото остаются на этом компьютере, зашифрованные вместе с твоими чатами.';

  @override
  String get backupThatPassphraseDoesNot => 'Эта парольная фраза не открывает этот файл';

  @override
  String get backupThatFileIsNot => 'Этот файл — не резервная копия Kryfo';

  @override
  String get backupThisBackupIsFrom => 'Эта резервная копия из более новой версии Kryfo. Обнови приложение и попробуй снова';

  @override
  String get backupThisFileIsDamaged => 'Этот файл повреждён, прочитать его нельзя';

  @override
  String get backupTheRestoreStoppedPartway => 'Восстановление прервалось на полпути';

  @override
  String get backupCouldNotMakeThe => 'Не удалось создать ключ';

  @override
  String get contactCardMessageMeOn => 'Пиши мне в';

  @override
  String get contactCardScanToAdd => 'Отсканируй в Kryfo, чтобы добавить меня.\nБольше эта карточка ничего о тебе не знает.';

  @override
  String contactCardMessageMeOnKryfo(Object haloId) {
    return 'Пиши мне в Kryfo · $haloId';
  }

  @override
  String get contactStatusBlocked => 'Заблокирован';

  @override
  String get contactStatusKeysVerifiedInPerson => 'Ключи проверены лично';

  @override
  String get contactStatusWaitingInRequests => 'Ждёт в запросах';

  @override
  String get deliveryModeAlwaysOn => 'Всегда на связи';

  @override
  String get deliveryModeCheckIns => 'Проверки';

  @override
  String get deliveryModeThroughAHelperApp => 'Через приложение-помощник';

  @override
  String get deliveryModeNotYet => 'пока нет';

  @override
  String get deliveryModeJustNow => 'только что';

  @override
  String deliveryModeMinAgo(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString мин назад',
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
      other: '$countString часа назад',
      many: '$countString часов назад',
      few: '$countString часа назад',
      one: '$countString час назад',
    );
    return '$_temp0';
  }

  @override
  String get deliveryModeYesterday => 'вчера';

  @override
  String deliveryModeDaysAgo(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString дня назад',
      many: '$countString дней назад',
      few: '$countString дня назад',
      one: '$countString день назад',
    );
    return '$_temp0';
  }

  @override
  String get deliveryModeConnected => 'Подключено';

  @override
  String get deliveryModeConnecting => 'Подключение';

  @override
  String get deliveryModeNotConnected => 'Не подключено';

  @override
  String get deliveryModeCheckingNow => 'Идёт проверка';

  @override
  String deliveryModeLastCheckIn(Object agoLine) {
    return 'последняя проверка $agoLine';
  }

  @override
  String get deliveryModeNoCheckInYet => 'проверок пока не было';

  @override
  String deliveryModeConnectedNow(Object last) {
    return 'Подключено сейчас · $last';
  }

  @override
  String deliveryModeConnecting2(Object last) {
    return 'Подключение · $last';
  }

  @override
  String get deliveryModeNoCheckInYet2 => 'Проверок пока не было';

  @override
  String deliveryModeLastChecked(Object agoLine) {
    return 'Последняя проверка $agoLine';
  }

  @override
  String get deliveryModeAHelperApp => 'приложение-помощник';

  @override
  String deliveryModeWokenByNoWake(Object who) {
    return 'Будит: $who · пробуждений пока не было';
  }

  @override
  String deliveryModeWokenByLastWake(Object who, Object agoLine) {
    return 'Будит: $who · последнее пробуждение $agoLine';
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
      many: 'через $countString дней',
      few: 'через $countString дня',
      one: 'через $countString день',
    );
    return '$_temp0';
  }

  @override
  String get introBudgetInAnHour => 'через час';

  @override
  String introBudgetInHours(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'через $countString часа',
      many: 'через $countString часов',
      few: 'через $countString часа',
      one: 'через $countString час',
    );
    return '$_temp0';
  }

  @override
  String get introBudgetInAFewMinutes => 'через несколько минут';

  @override
  String get lockStateUnlockKryfo => 'Разблокировать Kryfo';

  @override
  String get appInvalidUri => 'Неверный uri';

  @override
  String appBundleError(Object e) {
    return 'Ошибка пакета: $e';
  }

  @override
  String appAlreadySaved(Object parsed) {
    return 'Уже сохранено: $parsed';
  }

  @override
  String appLongWindow(Object line) {
    return '$line длинное окно';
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
      other: '$pString страницы',
      many: '$pString страниц',
      few: '$pString страницы',
      one: '$pString страница',
    );
    String _temp1 = intl.Intl.pluralLogic(
      e,
      locale: localeName,
      other: '$eString события',
      many: '$eString событий',
      few: '$eString события',
      one: '$eString событие',
    );
    return '$line ($heldString из $subsString, подключение $c с, $_temp0, $_temp1)';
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
      other: '$pString страницы',
      many: '$pString страниц',
      few: '$pString страницы',
      one: '$pString страница',
    );
    String _temp1 = intl.Intl.pluralLogic(
      e,
      locale: localeName,
      other: '$eString события',
      many: '$eString событий',
      few: '$eString события',
      one: '$eString событие',
    );
    return '$line (подключение $c с, $_temp0, $_temp1)';
  }

  @override
  String appSDropped(Object host, Object secs) {
    return '$host $secs с, обрыв';
  }

  @override
  String appS(Object host, Object secs) {
    return '$host $secs с';
  }

  @override
  String get appTorWouldNotWake => 'Tor не просыпается';

  @override
  String get appCheckStarted => 'Начата';

  @override
  String get appTorNotReadyIn => 'Tor не готов за 75 с';

  @override
  String get appOk => 'ОК';

  @override
  String get appOkNoRelayBegan => 'ОК, ретрансляторы молчат';

  @override
  String get appNoRelayReached => 'Ретрансляторы недоступны';

  @override
  String get appOkCapped => 'ОК, прервано';

  @override
  String appSBy(Object how, int secs, String why) {
    final intl.NumberFormat secsNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String secsString = secsNumberFormat.format(secs);

    String _temp0 = intl.Intl.selectLogic(
      why,
      {
        'push': '$how, $secsString с, по push',
        'other': '$how, $secsString с, по расписанию',
      },
    );
    return '$_temp0';
  }

  @override
  String get appAnAttachmentCouldNot => 'Не удалось сохранить вложение на этом телефоне';

  @override
  String get appAnAttachmentCouldNotDesk => 'Не удалось сохранить вложение на этом компьютере';

  @override
  String get appGroup2 => 'Группа';

  @override
  String get appVoiceMessage => 'Голосовое сообщение';

  @override
  String get appPhoto => 'Фото';

  @override
  String get appNewRequest => 'Новый запрос';

  @override
  String get appSomeoneYouHaveNot => 'Тебе написал кто-то, кого нет в твоих контактах';

  @override
  String appRequestFrom(String name) {
    return 'Сообщение от $name';
  }

  @override
  String get appSettingUpYourKeys => 'Готовим твои ключи';

  @override
  String get appOpeningYourChats => 'Открываем твои чаты';

  @override
  String get appStartingTor => 'Запуск Tor';

  @override
  String get appTimedMessagesAreNot => 'Исчезающие сообщения не удаляются. Перезапусти Kryfo';

  @override
  String get appVoiceMessage2 => 'Голосовое сообщение';

  @override
  String appYou(Object body) {
    return 'Ты: $body';
  }

  @override
  String get appThisRoomHasAlready => 'Срок этой комнаты уже истёк';

  @override
  String get appYouAreAlreadyIn => 'Ты уже в этой комнате';

  @override
  String get appCouldNotMakeA => 'Не удалось создать ключ комнаты';

  @override
  String appJoined(Object linkName) {
    return 'Ты в «$linkName»';
  }

  @override
  String get roomJoinWaitingToJoin => 'Ожидание входа';

  @override
  String get roomJoinNotAnswering => 'Не отвечает';

  @override
  String roomJoinWaitingFor(Object room) {
    return 'Ждём, когда «$room» тебя впустит…';
  }

  @override
  String get roomJoinWaitingLine => 'Писать здесь можно будет, когда тебя впустят.';

  @override
  String get roomJoinNoAnswer => 'Эта комната не отвечает.';

  @override
  String get roomJoinMayHaveEnded => 'Возможно, она уже закончилась.';

  @override
  String get roomJoinFullShort => 'Комната заполнена';

  @override
  String get roomJoinFull => 'Эта комната заполнена.';

  @override
  String get roomJoinFullLine => 'Свободных мест сейчас нет. Попробуй позже или спроси того, кто поделился ссылкой.';

  @override
  String get appBooting => 'Запуск...';

  @override
  String get appSettingUpYourIdentity => 'Создаём твой профиль...';

  @override
  String get appAddSomeone => 'Добавить человека';

  @override
  String get appScanTheirCodeOr => 'Отсканируй код или вставь то, что тебе дали: ссылку, @имя пользователя или ссылку на комнату.';

  @override
  String get appScanTheirCodeOrDesk => 'Вставь то, что тебе дали: ссылку, @имя пользователя или ссылку на комнату.';

  @override
  String get appScanTheirCode => 'Сканировать код';

  @override
  String get appAKryfoLinkA => 'Ссылка Kryfo, ссылка на комнату или @name';

  @override
  String get appAddThem => 'Добавить';

  @override
  String get appEveryWayToAdd => 'Все способы добавить человека';

  @override
  String get appShowYourCodeSend => 'Покажи свой код, отправь ссылку, займи имя пользователя';

  @override
  String get appHelloFromTheOther => 'Привет с той стороны';

  @override
  String get appIdentityRestored => 'Профиль восстановлен';

  @override
  String get appIdentityCreated => 'Профиль создан';

  @override
  String get appStartingTor30s => 'Запуск Tor (~30 с)...';

  @override
  String get appScanOrImportA => 'Сначала отсканируй или импортируй собеседника';

  @override
  String get appEncryptingSending30s => 'Шифрование + отправка (~30 с)...';

  @override
  String get appTapStartListeningFirst => 'Сначала нажми «Начать приём»';

  @override
  String get appYourKryfo => 'Твой Kryfo';

  @override
  String get appUriCopied => 'Uri скопирован';

  @override
  String get appCopyUri => 'Копировать uri';

  @override
  String get appAddAKryfo => 'Добавить Kryfo';

  @override
  String get appScanQr => 'Сканировать QR';

  @override
  String get appPairingCode => 'Код связи';

  @override
  String get appOrPaste => '- Или вставь -';

  @override
  String get commonCancel => 'Отмена';

  @override
  String get appImport => 'Импорт';

  @override
  String get appDev => 'Отладка';

  @override
  String get appYourKryfo2 => 'Твой Kryfo:';

  @override
  String get appRestoredFromDisk => 'Восстановлено с диска';

  @override
  String get appStartListening => 'Начать приём';

  @override
  String get appListening => 'Приём';

  @override
  String get appShowMyQr => 'Показать мой QR';

  @override
  String get appImportPeer => 'Импорт собеседника';

  @override
  String get appPeer => 'Собеседник:';

  @override
  String get appMessageWillBeEncrypted => 'Сообщение (будет зашифровано)';

  @override
  String get appEncryptSend => 'Шифровать + отправить';

  @override
  String appStatus(Object status) {
    return 'Статус: $status';
  }

  @override
  String get appSpeedPrivacy => 'Скорость и приватность →';

  @override
  String get appDisableAppLock => 'Отключить блокировку?';

  @override
  String get appThePinWillBe => 'PIN-код будет удалён. Любой, у кого окажется твой телефон, увидит Kryfo, открыв его.';

  @override
  String get appDisable => 'Отключить';

  @override
  String get appAppLockOn => 'Блокировка · вкл →';

  @override
  String get appAppLockOff => 'Блокировка · выкл →';

  @override
  String get appTorIsOff => 'Tor выключен';

  @override
  String get appConnectedRoutedThrough3 => 'Подключено · через 3 ретранслятора';

  @override
  String get appReadyToChatAddressFinishing => 'Можно общаться · адрес почти готов';

  @override
  String get appTor => 'Tor';

  @override
  String get appTorIsOffTurn => 'Tor выключен. Включи его, чтобы подключаться приватно.';

  @override
  String get appTheFirstConnectionTakes => 'Первое подключение занимает минуту-две: Tor строит приватный маршрут. Потом маршрут кэшируется, поэтому в следующий раз Kryfo откроется гораздо быстрее.';

  @override
  String get appTorNoRelayYet => 'Tor запущен, но ни один ретранслятор пока не отвечает. Kryfo продолжает пробовать, а сообщения ждут здесь, пока какой-нибудь не ответит.';

  @override
  String get appRelayAndFastModes => 'Режим «Быстрый» обходится без Tor и работает быстрее. Он в настройках, в разделе скорости и приватности, и там сказано, чем за это платишь.';

  @override
  String get appOffline => 'Не в сети';

  @override
  String get appTorOff => 'Tor выкл.';

  @override
  String get appTorReady => 'Tor готов';

  @override
  String get appConnecting2 => 'Подключение';

  @override
  String get appWaitingForARelay => 'Ждём ретранслятор';

  @override
  String appStartingTorPct(Object pct) {
    return 'Запуск Tor · $pct';
  }

  @override
  String get appGettingNewMessages => 'Получение новых сообщений';

  @override
  String mediaProgressPausedOfWaitingFor(Object count, Object count2) {
    return 'Пауза · $count из $count2 · ждём остальное';
  }

  @override
  String mediaProgressReceivingMedia(Object v) {
    return 'Получение медиа · $v';
  }

  @override
  String get mediaProgressCancelSending => 'Отменить отправку';

  @override
  String get metaReaderEndsBeforeItShould => 'обрывается раньше времени';

  @override
  String get metaReaderCouldNotBeRead => 'не читается';

  @override
  String get metaReaderExifThatCannotBe => 'нечитаемый exif';

  @override
  String get metaReaderSamsungTrailer => 'хвост samsung';

  @override
  String metaReaderChunk(Object type) {
    return 'блок $type';
  }

  @override
  String get metaReaderExifFlagSet => 'стоит флаг exif';

  @override
  String get metaReaderXmpFlagSet => 'стоит флаг xmp';

  @override
  String metaReaderAppBlock(Object id) {
    return 'блок приложения $id';
  }

  @override
  String get metaReaderUuidBox => 'блок uuid';

  @override
  String metaReaderBox(Object printable) {
    return 'блок $printable';
  }

  @override
  String get metaReaderAttachedData => 'дописанные данные';

  @override
  String metaReaderItem(Object printable) {
    return 'элемент $printable';
  }

  @override
  String get miuiAutostartAlreadyAllowedToRun => 'Работа в фоне уже разрешена';

  @override
  String get miuiAutostartLetKryfoRunIn => 'Разреши Kryfo работать в фоне';

  @override
  String get miuiAutostartYourPhonePausesApps => 'Телефон приостанавливает приложения, чтобы беречь батарею. Без исключения Kryfo не может получать сообщения, пока он закрыт.';

  @override
  String get commonAllow => 'Разрешить';

  @override
  String get commonSkip => 'Пропустить';

  @override
  String get miuiAutostartOpenSettings => 'Открыть настройки';

  @override
  String get miuiAutostartCouldnTOpenIt => 'Не открылось. Поищи автозапуск в настройках телефона';

  @override
  String get batteryGuideHuawei => 'Huawei и Honor закрывают приложения, которыми управляют сами. На следующем экране найди Kryfo, выключи «Автоматическое управление» и оставь включёнными автозапуск, косвенный запуск и работу в фоне.';

  @override
  String get batteryGuideOppo => 'Oppo и Realme останавливают приложения в фоне. На следующем экране найди Kryfo и разреши автозапуск. В разделе «Батарея» разреши ему и работу в фоне.';

  @override
  String get batteryGuideVivo => 'Vivo останавливает приложения в фоне. На следующем экране найди Kryfo и разреши ему запускаться в фоне. В разделе «Батарея» разреши ему и высокое энергопотребление в фоне.';

  @override
  String get batteryGuideSamsung => 'Samsung усыпляет приложения, которые считает неиспользуемыми. На следующем экране открой «Ограничения фонового использования» и добавь Kryfo в «Приложения, которые никогда не спят».';

  @override
  String get batteryGuideOnePlus => 'OnePlus останавливает приложения в фоне. На следующем экране найди Kryfo и разреши автозапуск. В разделе «Батарея» выбери для него «Не оптимизировать».';

  @override
  String get batteryGuideXiaomiTitle => 'Пусть Kryfo работает';

  @override
  String get batteryGuideXiaomi => 'Xiaomi останавливает приложения в фоне, даже с включённым автозапуском. Чтобы сообщения приходили:';

  @override
  String get batteryGuideXiaomiStep1 => 'Автозапуск: включи его для Kryfo.';

  @override
  String get batteryGuideXiaomiStep2 => 'Контроль активности: выбери для Kryfo «Нет ограничений».';

  @override
  String get batteryGuideXiaomiStep3 => 'Недавние приложения: удерживай Kryfo и нажми на замок, чтобы «Очистить всё» и очистка телефона его не закрывали.';

  @override
  String get batteryGuideXiaomiAfter => 'Если телефон всё равно остановит Kryfo, ничего не придёт, пока ты снова его не откроешь.';

  @override
  String get notificationsNewEncryptedMessagesFrom => 'Новые зашифрованные сообщения от твоих контактов';

  @override
  String get notificationsNewMessage => 'Новое сообщение';

  @override
  String get notificationsNewEncryptedMessagesFromYourContacts => 'Новые зашифрованные сообщения от твоих контактов';

  @override
  String get notificationsNewMessage2 => 'Новое сообщение';

  @override
  String get notificationsSomeone => 'Кто-то';

  @override
  String get notificationsEncrypted => 'Зашифровано';

  @override
  String get rooms24h => '24 ч';

  @override
  String roomsD(Object inDays) {
    return '$inDays д';
  }

  @override
  String roomsH(Object inHours) {
    return '$inHours ч';
  }

  @override
  String get rooms24Hours => 'через 24 часа';

  @override
  String roomsDays(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'через $countString дня',
      many: 'через $countString дней',
      few: 'через $countString дня',
      one: 'через $countString день',
    );
    return '$_temp0';
  }

  @override
  String get roomsAnHour => 'через час';

  @override
  String get roomsAboutAnHour => 'примерно через час';

  @override
  String roomsHours(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'через $countString часа',
      many: 'через $countString часов',
      few: 'через $countString часа',
      one: 'через $countString час',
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
      other: 'примерно через $countString часа',
      many: 'примерно через $countString часов',
      few: 'примерно через $countString часа',
      one: 'примерно через $countString час',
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
      other: 'через $countString минуты',
      many: 'через $countString минут',
      few: 'через $countString минуты',
      one: 'через $countString минуту',
    );
    return '$_temp0';
  }

  @override
  String get roomsAMinute => 'через минуту';

  @override
  String get roomsExpired => 'Истекла';

  @override
  String roomsDH(Object inDays, Object h) {
    return '$inDays д $h ч';
  }

  @override
  String roomsHM(Object inHours, Object m) {
    return '$inHours ч $m мин';
  }

  @override
  String roomsM(Object inMinutes) {
    return '$inMinutes мин';
  }

  @override
  String scamShieldGivesUsedName(Object shown) {
    return 'Представляется как $shown, но это имя здесь уже занято';
  }

  @override
  String scamShieldWarning(Object noticed) {
    return '$noticed. Не отправляй деньги и коды тем, с кем не знаком лично.';
  }

  @override
  String get scamShieldAsksForSecret => 'Просит код, PIN-код или слова восстановления';

  @override
  String get scamShieldAsksForMoneyFast => 'Просит денег и торопит';

  @override
  String get scamShieldPromisesProfit => 'Обещает лёгкую прибыль';

  @override
  String get scamShieldClaimsSupport => 'Называет себя Kryfo или службой поддержки';

  @override
  String get scamShieldDismiss => 'Скрыть';

  @override
  String scamShieldNameMatchesYourContact(Object shown) {
    return 'Имя совпадает с твоим контактом $shown';
  }

  @override
  String get scamShieldLinksToALookalike => 'Ссылка на сайт, похожий на известный';

  @override
  String get commonBack => 'Назад';

  @override
  String get archivedArchived => 'Архив';

  @override
  String get archivedCount0 => 'Ноль';

  @override
  String get archivedCount1 => 'Один';

  @override
  String get archivedCount2 => 'Два';

  @override
  String get archivedCount3 => 'Три';

  @override
  String get archivedCount4 => 'Четыре';

  @override
  String get archivedCount5 => 'Пять';

  @override
  String get archivedCount6 => 'Шесть';

  @override
  String get archivedCount7 => 'Семь';

  @override
  String get archivedCount8 => 'Восемь';

  @override
  String get archivedCount9 => 'Девять';

  @override
  String get archivedCount10 => 'Десять';

  @override
  String get archivedChatRestingHereIt => 'Чат отдыхает здесь. Молчит, пока не напишут, а потом возвращается наверх.';

  @override
  String get archivedChatsRestingHere => 'Чаты отдыхают здесь. Молчат, пока кто-нибудь не напишет, а потом возвращаются наверх.';

  @override
  String get archivedNothingArchived => 'Архив пуст';

  @override
  String get archivedArchivedChatsAreStill => 'Чаты в архиве по-прежнему под сквозным шифрованием';

  @override
  String get archivedUnarchive => 'Вернуть из архива';

  @override
  String get avatarPickerThePeopleYouMessage => 'Те, с кем ты переписываешься, тоже это видят';

  @override
  String get avatarPickerBackToYourInitial => 'Вернуть инициал';

  @override
  String get avatarPickerThatOneIsYours => 'Это твоё';

  @override
  String get avatarPickerPickAFace => 'Выбери лицо';

  @override
  String get commonSave => 'Сохранить';

  @override
  String get backupPassphraseMustBeAt => 'Парольная фраза должна быть не короче 12 символов';

  @override
  String backupPassphraseAtLeast(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Минимум символов: $countString';
  }

  @override
  String get backupPassphrasesDonTMatch => 'Парольные фразы не совпадают';

  @override
  String get backupBackupSavedKeepThe => 'Резервная копия сохранена · береги парольную фразу';

  @override
  String get backupKryfoBackup => 'Резервная копия Kryfo';

  @override
  String get backupYourEncryptedKryfoBackup => 'Твоя зашифрованная резервная копия Kryfo. Береги и этот файл, и свою парольную фразу — для восстановления нужны оба.';

  @override
  String get backupBackUpKryfo => 'Резервная копия Kryfo';

  @override
  String get backupBackUp => 'Создать копию';

  @override
  String get backupACopyToKeep => 'Копия на всякий случай. Этот телефон работает как прежде.';

  @override
  String get backupACopyToKeepDesk => 'Копия на всякий случай. Этот компьютер работает как прежде.';

  @override
  String get backupMoveToAnotherDevice => 'Перенос на другое устройство';

  @override
  String get backupTheFileTakesThis => 'Файл забирает этот профиль с собой. Как только он создан, этот телефон перестаёт работать: сюда больше ничего не приходит, и ничто отправленное отсюда ни до кого не доходит.';

  @override
  String get backupTheFileTakesThisDesk => 'Файл забирает этот профиль с собой. Как только он создан, этот компьютер перестаёт работать: сюда больше ничего не приходит, и ничто отправленное отсюда ни до кого не доходит.';

  @override
  String get backupOneEncryptedFileYour => 'Один зашифрованный файл: твой профиль, контакты, все сообщения, все фото, голосовые и файлы. Импортируй его на другом устройстве с парольной фразой. До тех пор ещё можно передумать и остаться на этом телефоне.';

  @override
  String get backupOneEncryptedFileYourIdentityYour => 'Один зашифрованный файл: твой профиль, контакты, все сообщения, все фото, голосовые и файлы, которые сейчас есть на этом телефоне. Всего, что будет написано после сегодняшнего дня, в нём нет, так что делай новую копию, когда это важно. Для восстановления нужны и файл, и парольная фраза.';

  @override
  String get backupOneEncryptedFileYourIdentityYourDesk => 'Один зашифрованный файл: твой профиль, контакты, все сообщения, все фото, голосовые и файлы, которые сейчас есть на этом компьютере. Всего, что будет написано после сегодняшнего дня, в нём нет, так что делай новую копию, когда это важно. Для восстановления нужны и файл, и парольная фраза.';

  @override
  String get backupPassphrase => 'Парольная фраза';

  @override
  String get backupConfirmPassphrase => 'Повтори парольную фразу';

  @override
  String backupWriting(Object progress) {
    return 'Запись… $progress';
  }

  @override
  String get backupSaveComesAfter => 'Когда файл будет готов, ты выберешь, куда его сохранить.';

  @override
  String get backupSaving => 'Сохранение…';

  @override
  String backupSavedIn(String place) {
    return 'Резервная копия сохранена в $place · береги парольную фразу';
  }

  @override
  String get backupNotSaved => 'Резервная копия не сохранена. Файл всё ещё здесь.';

  @override
  String get backupNotSavedNoSpace => 'В выбранном месте не хватило свободного места. Файл всё ещё здесь: выбери другое место или освободи память.';

  @override
  String get backupShareInstead => 'Поделиться вместо этого';

  @override
  String get backupSavedUnchecked => 'Резервная копия сохранена, но Kryfo не смог её проверить';

  @override
  String get backupHandedOver => 'Резервная копия передана выбранному приложению · проверь, что она дошла';

  @override
  String get backupMoveReachedTitle => 'Файл дошёл до нового телефона?';

  @override
  String get backupMoveReachedTitleDesk => 'Файл дошёл до нового устройства?';

  @override
  String get backupMoveReachedLine => 'Не расставайся с этим телефоном, пока не откроешь файл там.';

  @override
  String get backupMoveReachedLineDesk => 'Не расставайся с этим компьютером, пока не откроешь файл там.';

  @override
  String get backupFinishTheMove => 'Завершить перенос';

  @override
  String get backupNotYet => 'Ещё нет';

  @override
  String get backupCreating => 'Создание…';

  @override
  String get backupMakeTheFileAnd => 'Создать файл и перенести';

  @override
  String get backupCreateBackup => 'Создать копию';

  @override
  String get backupNotMade => 'Не удалось сделать резервную копию. Попробуй ещё раз.';

  @override
  String get backupNoSpace => 'На телефоне не хватает места для резервной копии. Освободи место и попробуй ещё раз.';

  @override
  String get backupNoSpaceDesk => 'На компьютере не хватает места для резервной копии. Освободи место и попробуй ещё раз.';

  @override
  String get commonPhoneFull => 'Память телефона заполнена. Освободи место и попробуй ещё раз.';

  @override
  String get commonPhoneFullDesk => 'На компьютере не осталось места. Освободи место и попробуй ещё раз.';

  @override
  String get backupHiddenNotIn => 'Скрытых чатов в нём нет.';

  @override
  String get backupHiddenIncluded => 'Скрытые чаты в нём тоже есть.';

  @override
  String get backupMoveHiddenStay => 'Скрытые чаты остаются на этом телефоне и стираются вместе с ним.';

  @override
  String get backupMoveHiddenStayDesk => 'Скрытые чаты остаются на этом компьютере и стираются вместе с ним.';

  @override
  String get backupHiddenGone => 'Скрытые чаты закрылись, когда Kryfo заблокировался. Открой их PIN-кодом скрытых чатов и сделай копию оттуда.';

  @override
  String get blockedBlocked => 'Заблокированные';

  @override
  String get blockedNoOneIsBlocked => 'Никто не заблокирован';

  @override
  String get commonUnblock => 'Разблокировать';

  @override
  String get bridgesConnected => 'Подключено';

  @override
  String get bridgesFromTheTorProject => 'От проекта Tor';

  @override
  String get bridgesPasteFromClipboard => 'Вставить из буфера';

  @override
  String bridges1LineSaved(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString строки сохранено',
      many: '$countString строк сохранено',
      few: '$countString строки сохранены',
      one: '$countString строка сохранена',
    );
    return '$_temp0';
  }

  @override
  String get bridgesWhenYouAskFor => 'Когда ты запрашиваешь мосты, проект Tor видит твой IP-адрес. Это нормально: так мосты получают Tor Browser и любое приложение Tor, и всё, что он из этого узнаёт, — что кто-то запросил мосты. Ничего о твоих чатах.';

  @override
  String get cameraNoCameraOnThis => 'На этом телефоне нет камеры';

  @override
  String get cameraCameraNotAvailable => 'Камера недоступна';

  @override
  String get cameraCameraPermissionIsOff => 'Нет доступа к камере';

  @override
  String get cameraOpenSettings => 'Открыть настройки';

  @override
  String get cameraCouldNotStripThat => 'Не удалось очистить фото, оно отброшено';

  @override
  String get cameraNoPhotoCameOut => 'Фото не получилось';

  @override
  String get cameraCouldNotStartRecording => 'Не удалось начать запись';

  @override
  String get cameraTheRecordingWasLost => 'Запись потеряна';

  @override
  String get cameraACopyIsIn => 'Копия есть в галерее';

  @override
  String get cameraCouldNotSaveA => 'Не удалось сохранить копию на этом телефоне';

  @override
  String get cameraTooLongForA => 'Слишком длинно для сообщения · максимум 50 МБ';

  @override
  String get cameraNeverSavedToYour => 'Никогда не сохраняется в галерею';

  @override
  String get cameraNoExifNeverSaved => 'Без EXIF, никогда не сохраняется в галерею';

  @override
  String get cameraRec => 'Запись';

  @override
  String get cameraSwitchCamera => 'Сменить камеру';

  @override
  String get cameraStopRecording => 'Остановить запись';

  @override
  String get cameraStartRecording => 'Начать запись';

  @override
  String get cameraTakeAPhoto => 'Сделать фото';

  @override
  String get cameraKeepACopy => 'Сохранить копию';

  @override
  String get cameraUseThis => 'Использовать';

  @override
  String get chatYouAreOfflineThis => 'Ты не в сети · отправится само, когда подключишься';

  @override
  String get chatStillConnectingToTor => 'Ещё подключаемся к Tor · отправится само';

  @override
  String chatS(Object seconds) {
    return '$seconds с';
  }

  @override
  String chatM(Object seconds) {
    return '$seconds мин';
  }

  @override
  String chatH(Object seconds) {
    return '$seconds ч';
  }

  @override
  String chatD(Object seconds) {
    return '$seconds д';
  }

  @override
  String get chat0s => '0 с';

  @override
  String chatHM(Object h, Object m) {
    return '$h ч $m мин';
  }

  @override
  String chatMS(Object m, Object s) {
    return '$m мин $s с';
  }

  @override
  String chatS2(Object s) {
    return '$s с';
  }

  @override
  String get chatNewMessages => 'Новые сообщения';

  @override
  String chatEarlierMessagesArrived(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Пришло $countString более раннего сообщения',
      many: 'Пришло $countString более ранних сообщений',
      few: 'Пришли $countString более ранних сообщения',
      one: 'Пришло $countString более раннее сообщение',
    );
    return '$_temp0';
  }

  @override
  String get chatUnsave => 'Убрать из сохранённых';

  @override
  String get chatForward => 'Переслать';

  @override
  String get commonShare => 'Поделиться';

  @override
  String get commonCopied => 'Скопировано';

  @override
  String get commonCopy => 'Копировать';

  @override
  String get chatUnpin => 'Открепить';

  @override
  String get chatPin => 'Закрепить';

  @override
  String get chatStopSending => 'Остановить отправку';

  @override
  String get chatUnsend => 'Отозвать';

  @override
  String get commonEdit => 'Изменить';

  @override
  String get chatYou => 'Ты';

  @override
  String get chatUnsendMessage => 'Отозвать сообщение';

  @override
  String get chatItDisappearsWithNo => 'Удалится у всех.';

  @override
  String chatThisChatHasPins(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'В этом чате уже $countString закреплённого сообщения',
      many: 'В этом чате уже $countString закреплённых сообщений',
      few: 'В этом чате уже $countString закреплённых сообщения',
      one: 'В этом чате уже $countString закреплённое сообщение',
    );
    return '$_temp0';
  }

  @override
  String get chatUnpinThisMessage => 'Открепить это сообщение?';

  @override
  String get chatPinThisMessage => 'Закрепить это сообщение?';

  @override
  String get chatItLeavesThePinned => 'Оно уйдёт из закреплённых у вас обоих.';

  @override
  String get chatItGoesUnderThe => 'Оно появится среди закреплённых вверху чата — у вас обоих.';

  @override
  String get chatPinIt => 'Закрепить';

  @override
  String get chatNotNow => 'Не сейчас';

  @override
  String get chatEditMessage => 'Изменить сообщение';

  @override
  String get chat30Seconds => '30 секунд';

  @override
  String get chat1Minute => '1 минута';

  @override
  String get chat5Minutes => '5 минут';

  @override
  String get chat1Hour => '1 час';

  @override
  String get chat24Hours => '24 часа';

  @override
  String get chatGhostTimer => 'Исчезающие сообщения';

  @override
  String get chatHowLongAfterReading => 'Через сколько после прочтения сообщения исчезнут? Твои считаются с момента отправки.';

  @override
  String get chatCamera => 'Камера';

  @override
  String get chatNoExifNeverSaved => 'Без exif, никогда не сохраняется в галерею';

  @override
  String get chatGallery => 'Галерея';

  @override
  String get chatVideo => 'Видео';

  @override
  String get chatGifFromPhone => 'GIF с телефона';

  @override
  String get chatGifFromPhoneDesk => 'GIF с компьютера';

  @override
  String get chatFile2 => 'Файл';

  @override
  String chatSendThis(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Отправить эти файлы?',
      one: 'Отправить файл?',
    );
    return '$_temp0';
  }

  @override
  String get chatSendIt => 'Отправить';

  @override
  String get chatCouldNotReadThat => 'Не удалось прочитать файл';

  @override
  String get chatFileEmpty => 'Файл пустой';

  @override
  String get chatCouldNotCleanThat => 'Не удалось очистить видео';

  @override
  String get chatGifTooBig8 => 'GIF слишком большой · максимум 8 МБ';

  @override
  String get chatCouldNotCleanThatGif => 'Не удалось очистить GIF';

  @override
  String get chatTorIsNotUp => 'Tor ещё не подключён · без превью ссылки';

  @override
  String get chatCouldnTReachIt => 'Не удалось открыть страницу · без превью ссылки';

  @override
  String get chatNoTitleCameBack => 'У страницы нет заголовка · без превью ссылки';

  @override
  String get chatCouldnTFetchIt => 'Не удалось загрузить превью';

  @override
  String get chatNoSignalSessionRe => 'Нет сессии Signal — свяжись заново';

  @override
  String get chatMessageUnavailable => 'Сообщение недоступно';

  @override
  String get chatYou2 => 'Ты';

  @override
  String get chatThem => 'Собеседник';

  @override
  String get chatVoiceMessage => 'Голосовое сообщение';

  @override
  String get chatQuotedPhoto => 'Фото';

  @override
  String get chatViewContact => 'Открыть контакт';

  @override
  String get chatUnmuteNotifications => 'Включить уведомления';

  @override
  String get chatMuteNotifications => 'Отключить уведомления';

  @override
  String get chatArchiveChat => 'Архивировать чат';

  @override
  String get chatWallpaper => 'Обои';

  @override
  String get chatNoteOnThisContact => 'Заметка о контакте';

  @override
  String get chatPinToTop => 'Закрепить наверху';

  @override
  String get chatBlockContact => 'Заблокировать контакт';

  @override
  String get chatUnpinned => 'Откреплено';

  @override
  String get chatPinnedToTop => 'Закреплено наверху';

  @override
  String get chatJustForYouNever => 'Только для тебя. Никуда не отправляется и никогда не покидает этот телефон.';

  @override
  String get chatJustForYouNeverDesk => 'Только для тебя. Никуда не отправляется и никогда не покидает этот компьютер.';

  @override
  String get chatAQuietReminder => 'Тихое напоминание…';

  @override
  String get chatNoteSaved => 'Заметка сохранена';

  @override
  String get chatEveryMessageHereIs => 'Все сообщения здесь будут стёрты с этого телефона. Очищается только твоя копия — устройство собеседника это не затрагивает.';

  @override
  String get chatEveryMessageHereIsDesk => 'Все сообщения здесь будут стёрты с этого компьютера. Очищается только твоя копия — устройство собеседника это не затрагивает.';

  @override
  String get chatClear => 'Очистить';

  @override
  String get chatClearChatTitle => 'Очистить чат';

  @override
  String chatClearAlsoFor(String name) {
    return 'Очистить и у $name';
  }

  @override
  String get chatClearOnlyYou => 'Очистить только у тебя?';

  @override
  String get chatClearForBoth => 'Очистить у обоих?';

  @override
  String get chatClearNeedsLatest => 'Нужна последняя версия Kryfo у собеседника';

  @override
  String get chatBlockThisContact => 'Заблокировать этот контакт?';

  @override
  String get chatTheirMessagesStopArriving => 'Сообщения этого контакта перестанут приходить, и он пропадёт из твоих чатов. Ему об этом никогда не сообщат. Разблокировать можно в любой момент в настройках.';

  @override
  String get commonBlock => 'Заблокировать';

  @override
  String get chatSaved => 'Сохранено';

  @override
  String get chatRemovedFromSaved => 'Убрано из сохранённых';

  @override
  String get chatForwardTo => 'Кому переслать';

  @override
  String get chatNoContactsToForward => 'Некому пересылать';

  @override
  String get chatToday => 'Сегодня';

  @override
  String get chatYesterday => 'Вчера';

  @override
  String get chatThisMessageCanT => 'Это сообщение нельзя показать';

  @override
  String get chatJumpToTheNewest => 'К новым сообщениям';

  @override
  String get chatBuildingAPrivateRoute => 'Строим приватный маршрут · первое подключение самое долгое, потом будет быстро. Всё, что ты отправишь сейчас, встанет в очередь и доставится само.';

  @override
  String get chatTheNextPhotoYou => 'Следующее фото, которое ты отправишь, откроется защищённым · Kryfo блокирует его скриншоты';

  @override
  String get chatPhotoProtectionOff => 'Защита фото выключена';

  @override
  String get chatAcceptToReplyThey => 'Прими, чтобы ответить, — до этого собеседник может прислать ещё только одно сообщение.';

  @override
  String chatIntroducedYouAcceptTo(Object introducer) {
    return 'Вас познакомили: $introducer. Прими, чтобы ответить.';
  }

  @override
  String chatIntroducedYouSayHello(Object vouchNames) {
    return 'Вас познакомили: $vouchNames. Поздоровайся — у собеседника тоже есть твоя карточка.';
  }

  @override
  String get chatIntroduceTo => 'Познакомить с...';

  @override
  String get chatAcceptThemFirst => 'Сначала прими запрос';

  @override
  String get chatMessageRequest => 'Запрос на переписку';

  @override
  String get chatSeesInRequests => 'Собеседник увидит его в запросах и сможет принять.';

  @override
  String get chatWaitingForThemTo => 'Ждём, когда собеседник примет твой запрос';

  @override
  String get chatWaitsToSend => 'Ждёт отправки';

  @override
  String get chatSendsWhenAccepted => 'Отправится, когда тебя примут';

  @override
  String get chatTheyMayNotKnow => 'Собеседник может не знать, что запрос принят';

  @override
  String get chatYouBlockedThisContact => 'Этот контакт заблокирован';

  @override
  String get chatSupporter => 'Сторонник';

  @override
  String get chatEncryptedDirect => 'Зашифровано · напрямую';

  @override
  String get chatEncryptedOverTor => 'Зашифровано · через Tor';

  @override
  String get chatSearchThisChat => 'Поиск по чату';

  @override
  String get chatContactOptions => 'Действия с контактом';

  @override
  String get commonClose => 'Закрыть';

  @override
  String get chatFindInConversation => 'Найти в переписке';

  @override
  String get chatNoMatches => 'Ничего не найдено';

  @override
  String chatOf(int count, int pos) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);
    final intl.NumberFormat posNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String posString = posNumberFormat.format(pos);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '*$posString* из $countString совпадения',
      many: '*$posString* из $countString совпадений',
      few: '*$posString* из $countString совпадений',
      one: '*$posString* из $countString совпадения',
    );
    return '$_temp0';
  }

  @override
  String get chatPreviousMatch => 'Предыдущее';

  @override
  String get chatNextMatch => 'Следующее';

  @override
  String get chatPhotoUnavailable => 'Фото недоступно';

  @override
  String get chatDelivered => 'Доставлено';

  @override
  String get chatEdited => 'Изменено';

  @override
  String get chatFailedTapToRetry => 'Ошибка · нажми, чтобы повторить';

  @override
  String get chatReplyingTo => 'Ответ собеседнику';

  @override
  String get chatReplyingToYourself => 'Ответ себе';

  @override
  String get chatReply => 'Ответить';

  @override
  String get chatSayHi => 'Поздоровайся.';

  @override
  String get chatTheirWordsComing => 'Сообщения уже в пути…';

  @override
  String get chatJustTheTwoOf => 'Только вы двое, со сквозным шифрованием.';

  @override
  String get chatSealLine => 'Сквозное шифрование';

  @override
  String get chatSayHiSoThey => 'Поздоровайся, чтобы тебя заметили';

  @override
  String get chatTheyWonTKnow => 'Человек не узнает о тебе, пока не дойдёт твоё первое сообщение.';

  @override
  String get chatWave => 'Помахать';

  @override
  String get chatMicPermissionNeeded => 'Нужен доступ к микрофону';

  @override
  String get chatTheMicWouldNot => 'Микрофон не включился. Попробуй снова';

  @override
  String get chatReleaseToCancel => 'Отпусти, чтобы отменить';

  @override
  String get chatVoiceHiddenSlideTo => 'Голос скрыт · смахни для отмены';

  @override
  String get chatSlideToCancel => 'Смахни для отмены';

  @override
  String get chatGhostMode => 'Исчезающие сообщения';

  @override
  String chatMessagesBurnAfter(Object humanBurn) {
    return 'исчезают через $humanBurn';
  }

  @override
  String get chatTimedMessages => 'Исчезающие сообщения';

  @override
  String get chatOpenTheCamera => 'Открыть камеру';

  @override
  String get chatMessage => 'Сообщение';

  @override
  String get commonSend => 'Отправить';

  @override
  String get chatHoldToRecord => 'Удерживай, чтобы записать голосовое сообщение';

  @override
  String get chatSecurityCodeChanged => 'Код безопасности изменился';

  @override
  String get chatCompareTitle => 'Сверь код безопасности';

  @override
  String chatCompareLine(Object peerName) {
    return 'Три слова можно скопировать. Чтобы знать, что этот чат правда с $peerName, сверь с ним код безопасности лично или по звонку.';
  }

  @override
  String get chatCompareLater => 'Позже';

  @override
  String get chatCompareNow => 'Сверить';

  @override
  String chatKeyHeldLine(Object peerName) {
    return 'Ты уже проверял(а) $peerName. Ничего не отправляется, пока ты не сверишь новый код или не примешь новый ключ. Сообщения от $peerName по-прежнему приходят.';
  }

  @override
  String get chatCheckTheNumber => 'Сверить код';

  @override
  String get chatAcceptNewKey => 'Принять новый ключ';

  @override
  String get chatAcceptNewKeyTitle => 'Принять новый ключ?';

  @override
  String chatAcceptNewKeyLine(Object peerName) {
    return 'Тогда Kryfo будет отправлять на новый ключ без проверки, а $peerName больше не будет отмечен(а) как проверенный контакт. Проверить можно снова в любой момент.';
  }

  @override
  String chatMayHaveReinstalledOr(Object peerName) {
    return 'Контакт $peerName мог переустановить приложение — или кто-то выдаёт себя за него. Сверь коды безопасности, чтобы убедиться.';
  }

  @override
  String get chatOk => 'Ок';

  @override
  String get chatVerify => 'Проверить';

  @override
  String get cleanKryfoCanTClean => 'Kryfo пока не умеет очищать такие файлы.';

  @override
  String get cleanThisIsAMotion => 'Это фото с движением.';

  @override
  String get cleanThisPictureIsToo => 'Эта картинка слишком большая, чтобы очистить её здесь.';

  @override
  String get cleanThisFileIsDamaged => 'Этот файл повреждён или обрезан.';

  @override
  String get cleanKryfoCouldNotMake => 'Kryfo не удалось очистить этот файл.';

  @override
  String get cleanNotEnoughRoomOn => 'На телефоне не хватает места.';

  @override
  String get cleanNotEnoughRoomOnDesk => 'На компьютере не хватает места.';

  @override
  String get cleanKryfoCouldNotOpen => 'Kryfo не удалось открыть этот файл.';

  @override
  String get cleanItCleansJpegPng => 'Очищаются JPEG, PNG, WebP, HEIC, AVIF, GIF, MP4 и MOV. Ничего не изменено.';

  @override
  String get cleanItHoldsAShort => 'Рядом с картинкой в нём хранится короткое видео, а эту часть Kryfo пока очищать не умеет. Выключи движение в камере или отправь скриншот.';

  @override
  String get cleanPicturesOver64Mb => 'Картинки больше 64 МБ на телефоне не очищаются. Ничего не изменено.';

  @override
  String get cleanPicturesOver64MbDesk => 'Картинки больше 64 МБ на компьютере не очищаются. Ничего не изменено.';

  @override
  String get cleanKryfoCouldNotRead => 'Kryfo не удалось дочитать файл до конца, так что чистым его не назвать. Копия не создана.';

  @override
  String get cleanSomethingInsideIsOf => 'Внутри есть данные, которые Kryfo не умеет удалять, поэтому копия не создана.';

  @override
  String get cleanFreeSomeSpaceAnd => 'Освободи место и попробуй снова. Ничего не изменено.';

  @override
  String get cleanTheAppThatShared => 'Возможно, приложение, которое передало файл, забрало его обратно. Попробуй поделиться им ещё раз.';

  @override
  String get cleanTheAppThatSharedDesk => 'Возможно, файл переместили или его держит открытым другое приложение. Попробуй выбрать его ещё раз.';

  @override
  String get cleanNoAppOnThis => 'Ни одно приложение на этом телефоне не приняло файл.';

  @override
  String get cleanCouldNotSaveIt => 'Не удалось сохранить. Проверь, есть ли место на телефоне.';

  @override
  String get cleanCouldNotSaveItDesk => 'Не удалось сохранить. Проверь, есть ли место на компьютере.';

  @override
  String get cleanTheOriginalIsGone => 'Оригинал удалён. Чистая копия осталась.';

  @override
  String get cleanAndroidWouldNotDelete => 'Android не дал удалить оригинал. Удали его из галереи вручную.';

  @override
  String get cleanCleanCopy => 'Чистая копия';

  @override
  String get cleanShareCleanCopy => 'Поделиться чистой копией';

  @override
  String get cleanSaveToGallery => 'Сохранить в галерею';

  @override
  String get cleanSaveToGalleryDesk => 'Сохранить чистую копию';

  @override
  String get commonStop => 'Остановить';

  @override
  String get cleanReadingTheFile => 'Читаем файл';

  @override
  String get cleanCleaning => 'Очищаем';

  @override
  String cleanOf(Object prettySize, Object prettySize2) {
    return '$prettySize из $prettySize2';
  }

  @override
  String get cleanEverythingStaysOnThis => 'Всё остаётся на этом телефоне.';

  @override
  String get cleanEverythingStaysOnThisDesk => 'Всё остаётся на этом компьютере.';

  @override
  String get cleanAlreadyClean => 'Уже чисто.';

  @override
  String get cleanClean => 'Чисто.';

  @override
  String get cleanThereWasNothingTo => 'Искать было нечего.';

  @override
  String get cleanNothingLeftToFind => 'Больше нечего искать.';

  @override
  String get cleanSameVideoSameQuality => 'То же видео, то же качество';

  @override
  String get cleanSamePictureSameQuality => 'Та же картинка, то же качество';

  @override
  String get cleanSamePicture => 'Та же картинка';

  @override
  String cleanRemoved(Object label) {
    return '$label: удалено';
  }

  @override
  String get cleanRemoved2 => 'УДАЛЕНО';

  @override
  String get cleanWithTheLocationInside => 'и в нём есть местоположение. Любой, к кому он попадёт, узнает твою улицу.';

  @override
  String get cleanWithEverythingItKnew => 'и в нём по-прежнему всё, что он знал.';

  @override
  String get cleanOriginal => 'ОРИГИНАЛ';

  @override
  String get cleanClean2 => 'ЧИСТАЯ';

  @override
  String get cleanSavedToYourGallery => 'Сохранено в галерею.';

  @override
  String get cleanSavedToYourGalleryDesk => 'Сохранено туда, куда ты выбрал.';

  @override
  String cleanTheOriginalIsStill(Object what) {
    return 'Оригинал тоже никуда не делся, $what';
  }

  @override
  String cleanTheOriginalIsStillWhereIt(Object what) {
    return 'Оригинал по-прежнему на месте, $what Отсюда Kryfo не может его удалить, так что удали его в приложении, откуда он пришёл.';
  }

  @override
  String get cleanDeleteTheOriginal => 'Удалить оригинал';

  @override
  String get cleanKeepBoth => 'Оставить оба';

  @override
  String get commonDone => 'Готово';

  @override
  String get cleanAndroidWillAskYou => 'ANDROID ПОПРОСИТ ПОДТВЕРДИТЬ';

  @override
  String get contactYourNameForThem => 'Имя контакта';

  @override
  String get contactStaysOnThisPhone => 'Остаётся на этом телефоне. Собеседник его никогда не увидит.';

  @override
  String get contactStaysOnThisPhoneDesk => 'Остаётся на этом компьютере. Собеседник его никогда не увидит.';

  @override
  String get contactClear => 'Очистить';

  @override
  String get contactMessage => 'Написать';

  @override
  String get contactKeysVerified => 'Ключи проверены';

  @override
  String get contactVerifyKeys => 'Проверить ключи';

  @override
  String get contactVouches => 'Рекомендации';

  @override
  String get contactUnmute => 'Включить звук';

  @override
  String get contactMute => 'Без звука';

  @override
  String get contactUnpin => 'Открепить';

  @override
  String get contactPinToTop => 'Закрепить наверху';

  @override
  String get contactArchive => 'Архивировать';

  @override
  String get contactOutOfTheList => 'Скрыт из списка, пока собеседник не напишет снова';

  @override
  String contactBlock(Object name) {
    return 'Заблокировать контакт $name?';
  }

  @override
  String get contactTheirMessagesStopArriving => 'Сообщения перестанут приходить. Собеседнику об этом не сообщат.';

  @override
  String get contactDeleteChat => 'Удалить чат';

  @override
  String get contactMessagesAndContactGone => 'Сообщения и контакт удаляются с этого телефона';

  @override
  String get contactMessagesAndContactGoneDesk => 'Сообщения и контакт удаляются с этого компьютера';

  @override
  String get contactDeleteThisChat => 'Удалить этот чат?';

  @override
  String get contactEveryMessageAndThe => 'Все сообщения и контакт удаляются с этого телефона. Собеседнику ничего не отправляется.';

  @override
  String get contactEveryMessageAndTheDesk => 'Все сообщения и контакт удаляются с этого компьютера. Собеседнику ничего не отправляется.';

  @override
  String get commonDelete => 'Удалить';

  @override
  String get contactDeleted => 'Удалено';

  @override
  String get contactToday => 'Сегодня';

  @override
  String contactD(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дня',
      many: '$count дней',
      few: '$count дня',
      one: '$count день',
    );
    return '$_temp0';
  }

  @override
  String contactMo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count мес',
      many: '$count мес',
      few: '$count мес',
      one: '$count мес',
    );
    return '$_temp0';
  }

  @override
  String contactY(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count года',
      many: '$count лет',
      few: '$count года',
      one: '$count год',
    );
    return '$_temp0';
  }

  @override
  String get contactVerified => 'Проверен';

  @override
  String get contactChatting => 'Общаетесь';

  @override
  String get contactNothingSharedYet => 'Общих медиа пока нет';

  @override
  String contactSharedMedia(Object count) {
    return 'Общие медиа · $count';
  }

  @override
  String get donateBitcoin => 'Bitcoin';

  @override
  String get donateText => '₿';

  @override
  String get donateBadgeUnlocks => 'Даёт значок';

  @override
  String get donateMonero => 'Monero';

  @override
  String get donateManualNoBadge => 'Вручную · без значка';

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
        'supporter': 'Твой прежний платёж в bitcoin найден · значок сторонника открыт',
        'patron': 'Твой прежний платёж в bitcoin найден · значок мецената открыт',
        'guardian': 'Твой прежний платёж в bitcoin найден · значок хранителя открыт',
        'other': 'Твой прежний платёж в bitcoin найден · значок сторонника открыт',
      },
    );
    return '$_temp0';
  }

  @override
  String get donateSupport => 'Поддержать';

  @override
  String get donateKeepKryfo => 'Сохрани Kryfo *независимым*';

  @override
  String get donateNoAdsNoInvestors => 'Без рекламы, без инвесторов, ничего не продаём. Живёт на то, что дают сторонники.';

  @override
  String get donateBackItAnonymouslyBadge => 'Поддержи анонимно. Значок — по желанию.\n*Все функции приватности бесплатны.*';

  @override
  String get donateAuditTitle => 'Помоги оплатить аудит безопасности';

  @override
  String get donateAuditLine => 'Пожертвования здесь идут на независимый аудит. Полный отчёт будет опубликован.';

  @override
  String get donateCard => 'Карта';

  @override
  String get donateCardOneTime => 'Разовое пожертвование через браузер. Сумма на твой выбор.';

  @override
  String get donateCardMarios => 'Пока у нас нет фискального спонсора, платежи картой идут напрямую на счёт Marios.';

  @override
  String get donateCardSeesName => 'Платёжная компания видит твоё имя. Если нужна приватность, выбирай криптовалюту.';

  @override
  String get donateCardPay => 'Оплатить картой';

  @override
  String get donateNoBitcoinCard => 'Нет Bitcoin? Оплати картой';

  @override
  String get donateCardNoBadge => 'Пожертвования картой не дают значок.';

  @override
  String donateAddressCheckItAgainst(Object coinName) {
    return 'Адрес $coinName · сверь его с кошельком';
  }

  @override
  String get donateAddressCopiedClearsIn => 'Адрес скопирован · очистится через 60 с';

  @override
  String get donateCopyAddress => 'Копировать адрес';

  @override
  String get donateBitcoinIsVerifiedBy => 'Платежи в bitcoin проверяет наш собственный узел, поэтому значок откроется сам, как только платёж придёт.';

  @override
  String get donateWeCanTVerify => 'Мы не можем проверить эту сеть, не спрашивая о тебе сторонний сервис, поэтому не проверяем. Отправляй, если хочешь. Значок это не откроет.';

  @override
  String get donateBitcoinBadgesNeedOnion => 'Для значков за bitcoin нужен «Приватный»';

  @override
  String get donateSwitchToOnion => 'Перейти на «Приватный»';

  @override
  String get donatePayWithBitcoin => 'Оплатить bitcoin  →';

  @override
  String get donateBadgesStartAt20 => 'Значки — от \$20';

  @override
  String get donateShowTheAddress => 'Показать адрес';

  @override
  String donateReviewAmount(String amount) {
    return '$amount в bitcoin';
  }

  @override
  String get donateWhatTheBadgeGives => 'Что даёт значок';

  @override
  String get donateGivesMark => 'Знак рядом с твоим именем. Ты решаешь, кто его видит, если вообще кто-то.';

  @override
  String get donateGivesReceipt => 'Подписанная квитанция на этом телефоне. Она подтверждает значок без всякого аккаунта.';

  @override
  String get donateGivesReceiptDesk => 'Подписанная квитанция на этом компьютере. Она подтверждает значок без всякого аккаунта.';

  @override
  String get donateGivesFree => 'Все функции приватности остаются бесплатными, со значком или без.';

  @override
  String get donateAddressOnTap => 'Адрес создаётся, только когда ты нажмёшь ниже. Он остаётся твоим целый час, и если вернёшься, получишь тот же.';

  @override
  String get donateBitcoinBusy => 'Bitcoin сейчас перегружен. Попробуй позже или оплати картой.';

  @override
  String get donateBusyPlainAddress => 'Bitcoin всё равно можно отправить на адрес ниже. Значка он не даёт.';

  @override
  String get donateSameAddressAgain => 'Это адрес, который ты открывал раньше. Если уже отправил, жди здесь.';

  @override
  String get donateReachingThePaymentService => 'Связываемся с платёжным сервисом через Tor…';

  @override
  String get donateThisCanTakeUp => 'Это может занять минуту-другую';

  @override
  String donateSThisCanTake(Object waited) {
    return '$waited с · это может занять минуту-другую';
  }

  @override
  String get donateUseTheAddressInstead => 'Использовать адрес';

  @override
  String get donateThePaymentServiceIs => 'Платёжный сервис — это onion-адрес, и достучаться до него можно только в режиме «Приватный». Ничего не отправлено.';

  @override
  String get donateTorWasSlowTo => 'Tor слишком долго добирался до платёжного сервиса. Можно отправить пожертвование на адрес ниже — просто значок не откроется автоматически. Чтобы получить значок, попробуй позже.';

  @override
  String get donateThePaymentServiceIsHavingTrouble => 'У платёжного сервиса сейчас проблемы. Можно всё равно отправить пожертвование на адрес ниже — просто значок не откроется автоматически. Чтобы получить значок, попробуй позже.';

  @override
  String get commonTryAgain => 'Повторить';

  @override
  String donateBtc(Object btc) {
    return '$btc BTC';
  }

  @override
  String donateSendExactlyThisAmount(Object fmtLeft) {
    return 'Отправь ровно эту сумму · истекает через $fmtLeft';
  }

  @override
  String get donateOpenWallet => 'Открыть кошелёк';

  @override
  String get donateThisScreenUpdatesItself => 'Экран обновится сам, как только платёж будет замечен.\nНе закрывай его — ничего не сохраняется, ничто тебя не идентифицирует.';

  @override
  String get donateWatchingTheChainFor => 'Следим за блокчейном, ждём твой платёж';

  @override
  String get donateThisInvoiceExpired => 'Срок счёта истёк';

  @override
  String get donateInvoicesTimeOutIf => 'У счетов есть срок. Если платёж уже отправлен, не закрывай экран: какое-то время мы будем раз в минуту заново спрашивать сервис, и ещё раз — когда ты в следующий раз откроешь «Поддержать». Новый счёт можно создать в любой момент.';

  @override
  String get donateNewInvoice => 'Новый счёт';

  @override
  String get donateIPaidCheckAgain => 'Оплачено, проверить снова';

  @override
  String get donateNoWallet => 'На этом телефоне нет приложения, которое открывает ссылки bitcoin. Скопируй адрес.';

  @override
  String get donateChecking => 'Проверяем…';

  @override
  String get donateNotSeenYet => 'Пока не видно. Платёж может появиться через несколько минут.';

  @override
  String get donatePaymentConfirmed => 'Платёж подтверждён';

  @override
  String get donateThankYouForKeeping => 'Спасибо, что помогаешь Kryfo оставаться независимым.';

  @override
  String donateVerifiedOnChainYou(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'Проверено в блокчейне — теперь ты сторонник. Этого у тебя никто не отнимет.',
        'patron': 'Проверено в блокчейне — теперь ты меценат. Этого у тебя никто не отнимет.',
        'guardian': 'Проверено в блокчейне — теперь ты хранитель. Этого у тебя никто не отнимет.',
        'other': 'Проверено в блокчейне — теперь ты сторонник. Этого у тебя никто не отнимет.',
      },
    );
    return '$_temp0';
  }

  @override
  String donateVerifiedBadgeStays(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'Проверено в блокчейне. Спасибо, что поддержал ещё раз. Твой значок «сторонник» остаётся с тобой.',
        'patron': 'Проверено в блокчейне. Спасибо, что поддержал ещё раз. Твой значок «меценат» остаётся с тобой.',
        'guardian': 'Проверено в блокчейне. Спасибо, что поддержал ещё раз. Твой значок «хранитель» остаётся с тобой.',
        'other': 'Проверено в блокчейне. Спасибо, что поддержал ещё раз. Твой значок «сторонник» остаётся с тобой.',
      },
    );
    return '$_temp0';
  }

  @override
  String get donateWearMyBadge => 'Носить мой значок';

  @override
  String get donateJustGladToHelp => 'Просто помогаю';

  @override
  String get gettingMessagesAlwaysOn => 'Всегда на связи';

  @override
  String get gettingMessagesMostPrivate => 'Самый приватный';

  @override
  String get gettingMessagesMessagesArriveInstantlyNothing => 'Тратит больше всего заряда.\nСразу, и ничто не выходит за пределы Tor.';

  @override
  String get gettingMessagesArriveInstantlyFast => 'Тратит больше всего заряда.\nСразу на режиме «Быстрый».';

  @override
  String get gettingMessagesCheckIns => 'Проверки';

  @override
  String get gettingMessagesLightest => 'Самый лёгкий';

  @override
  String get gettingMessagesKryfoLooksForMessages => 'Kryfo проверяет каждые 15 минут, поэтому сообщения могут опаздывать.\nБережёт батарею.';

  @override
  String get gettingMessagesAGenericAlertWith => 'Обычное уведомление без отправителя и текста сообщения';

  @override
  String get gettingMessagesShowsMessageTextIn => 'Текст сообщений виден в уведомлениях, даже когда Kryfo заблокирован.';

  @override
  String get gettingMessagesWhenThePhoneSits => 'Когда телефон долго лежит без движения, Android делает проверки реже. Строка выше показывает реальную последнюю. Пока Kryfo открыт, он остаётся на связи.';

  @override
  String get groupChatJumpToTheNewest => 'К новым сообщениям';

  @override
  String get groupChatYou => 'Ты';

  @override
  String get groupChatVoiceMessage => 'Голосовое сообщение';

  @override
  String get groupChatQuotedPhoto => 'Фото';

  @override
  String get groupChatMessageUnavailable => 'Сообщение недоступно';

  @override
  String get groupChatTorIsNotUp => 'Tor ещё не подключён · без превью ссылки';

  @override
  String get groupChatCouldnTReachIt => 'Не удалось открыть страницу · без превью ссылки';

  @override
  String get groupChatNoTitleCameBack => 'У страницы нет заголовка · без превью ссылки';

  @override
  String get groupChatCouldnTFetchIt => 'Не удалось загрузить превью';

  @override
  String get groupChatCamera => 'Камера';

  @override
  String get groupChatGallery => 'Галерея';

  @override
  String get groupChatVideo => 'Видео';

  @override
  String get groupChatGifFromPhone => 'GIF с телефона';

  @override
  String get groupChatGifFromPhoneDesk => 'GIF с компьютера';

  @override
  String get groupChatCouldNotReadThat => 'Не удалось прочитать файл';

  @override
  String get groupChatGifTooBig8 => 'GIF слишком большой · максимум 8 МБ';

  @override
  String get groupChatCouldNotCleanThat => 'Не удалось очистить GIF';

  @override
  String get groupChatCouldNotCleanThatVideo => 'Не удалось очистить видео';

  @override
  String get groupChatToday => 'Сегодня';

  @override
  String get groupChatYesterday => 'Вчера';

  @override
  String get groupChatYou2 => 'Ты';

  @override
  String groupChatThisChatHasPins(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'В этом чате уже $countString закреплённого сообщения',
      many: 'В этом чате уже $countString закреплённых сообщений',
      few: 'В этом чате уже $countString закреплённых сообщения',
      one: 'В этом чате уже $countString закреплённое сообщение',
    );
    return '$_temp0';
  }

  @override
  String get groupChatUnpinThisMessage => 'Открепить это сообщение?';

  @override
  String get groupChatPinThisMessage => 'Закрепить это сообщение?';

  @override
  String get groupChatItLeavesThePinned => 'Оно уйдёт из закреплённых у всех здесь.';

  @override
  String get groupChatItGoesUnderThe => 'Оно появится среди закреплённых вверху чата — у всех здесь.';

  @override
  String get groupChatUnpin => 'Открепить';

  @override
  String get groupChatPinIt => 'Закрепить';

  @override
  String get groupChatNotNow => 'Не сейчас';

  @override
  String get groupChatSaved => 'Сохранено';

  @override
  String get groupChatRemovedFromSaved => 'Убрано из сохранённых';

  @override
  String get groupChatForwardTo => 'Кому переслать';

  @override
  String get groupChatNoContactsToForward => 'Некому пересылать';

  @override
  String get groupChatEditMessage => 'Изменить сообщение';

  @override
  String get groupChatUnsendMessage => 'Отозвать сообщение';

  @override
  String get groupChatItDisappearsWithNo => 'Удалится у всех.';

  @override
  String get groupChatUnsend => 'Отозвать';

  @override
  String groupChatThisRoomAndEverything(Object expiryWords) {
    return 'Эта комната и всё в ней исчезнут $expiryWords';
  }

  @override
  String groupChatGhostModeOnBurns(Object fmtBurn) {
    return 'Исчезающие сообщения · исчезают через $fmtBurn';
  }

  @override
  String get groupChatGroupCreatedSayHi => 'Группа создана. Поздоровайся.';

  @override
  String get groupChatNoMessagesYet => 'Сообщений пока нет.';

  @override
  String get groupChatEveryoneHereReads => 'Все здесь читают то, что ты пишешь.';

  @override
  String get groupChatNobodyHereYet => 'Здесь пока никого нет.';

  @override
  String get groupChatShareTheRoomLink => 'Поделись ссылкой на комнату. Кто присоединится, будет читать то, что пишут с этого момента.';

  @override
  String get groupChatNobodyToReadIt => 'Здесь больше никого нет, чтобы это прочитать.';

  @override
  String get groupChatThisMessageCanT => 'Это сообщение нельзя показать';

  @override
  String groupChatS(Object s) {
    return '$s с';
  }

  @override
  String groupChatM(Object s) {
    return '$s мин';
  }

  @override
  String groupChatH(Object s) {
    return '$s ч';
  }

  @override
  String groupChatD(Object s) {
    return '$s д';
  }

  @override
  String groupChatHere(int count, Object time) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$time · здесь $countString человека',
      many: '$time · здесь $countString человек',
      few: '$time · здесь $countString человека',
      one: '$time · здесь $countString человек',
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
      other: '$countString участника',
      many: '$countString участников',
      few: '$countString участника',
      one: '$countString участник',
    );
    return '$_temp0';
  }

  @override
  String get groupChatSearchThisChat => 'Поиск по чату';

  @override
  String groupChatReplyingTo(Object name) {
    return 'Ответ: $name';
  }

  @override
  String get groupChatReplyingToYou => 'Ответ себе';

  @override
  String get groupChatOpenTheCamera => 'Открыть камеру';

  @override
  String get groupChatMessage => 'Сообщение';

  @override
  String get groupChatSupporter => 'Сторонник';

  @override
  String get groupChatEdited => 'Изменено';

  @override
  String get groupChatTapToRetry => '! Нажми для повтора';

  @override
  String groupChatFileReach(int have, int count) {
    final intl.NumberFormat haveNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String haveString = haveNumberFormat.format(have);
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      have,
      locale: localeName,
      other: 'Отправлено · есть у $haveString из $countString',
      many: 'Отправлено · есть у $haveString из $countString',
      few: 'Отправлено · есть у $haveString из $countString',
      one: 'Отправлено · есть у $haveString из $countString',
      zero: 'Отправлено · в пути',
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
      other: 'Отправлено · $countString не получили',
      many: 'Отправлено · $countString не получили',
      few: 'Отправлено · $countString не получили',
      one: 'Отправлено · $countString не получил',
    );
    return '$_temp0';
  }

  @override
  String get groupChatReply => 'Ответить';

  @override
  String get groupChatPin => 'Закрепить';

  @override
  String get groupChatUnsave => 'Убрать из сохранённых';

  @override
  String get groupChatForward => 'Переслать';

  @override
  String get groupInfoGroup => 'Группа';

  @override
  String get groupInfoRenameGroup => 'Переименовать группу';

  @override
  String get groupInfoRename => 'Переименовать';

  @override
  String get groupInfoNoContactsToAdd => 'Некого добавить';

  @override
  String get groupInfoCouldNotAdd => 'Не удалось добавить';

  @override
  String groupInfoRemove(Object haloId) {
    return 'Удалить $haloId?';
  }

  @override
  String get groupInfoTheyWillStopReceiving => 'Участник перестанет получать сообщения из этой группы.';

  @override
  String get groupInfoResetLink => 'Сбросить ссылку';

  @override
  String get groupInfoResetTheRoomLink => 'Сбросить ссылку на комнату?';

  @override
  String get groupInfoResetLinkLine => 'Старая ссылка перестанет работать. Те, кто в комнате, останутся и получат новую ссылку.';

  @override
  String get groupInfoRemoveRoomLine => 'Участник сможет снова войти по ссылке на комнату. Сбрось ссылку, чтобы он не вернулся. Те, кто остался в комнате, получат новую.';

  @override
  String get groupInfoRemoveAndResetLink => 'Удалить и сбросить ссылку';

  @override
  String get groupInfoCouldNotResetLink => 'Не удалось сбросить ссылку';

  @override
  String get roomLinkNewLinkTheOld => 'Новая ссылка. Старая больше не работает.';

  @override
  String appGroupHoldsUpTo(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'В группе может быть не больше $countString участника',
      many: 'В группе может быть не больше $countString участников',
      few: 'В группе может быть не больше $countString участников',
      one: 'В группе может быть не больше $countString участника',
    );
    return '$_temp0';
  }

  @override
  String get commonRemove => 'Удалить';

  @override
  String get groupInfoClearChat => 'Очистить чат?';

  @override
  String get groupInfoEveryMessageHereIs => 'Все сообщения здесь будут стёрты с этого телефона. Очищается только твоя копия, у остальных участников их копии останутся.';

  @override
  String get groupInfoEveryMessageHereIsDesk => 'Все сообщения здесь будут стёрты с этого компьютера. Очищается только твоя копия, у остальных участников их копии останутся.';

  @override
  String get groupInfoClear => 'Очистить';

  @override
  String get groupInfoChatCleared => 'Чат очищен';

  @override
  String get groupInfoLeaveRoom => 'Выйти из комнаты?';

  @override
  String get groupInfoLeaveGroup => 'Выйти из группы?';

  @override
  String get groupInfoEverythingInItIs => 'Всё, что в ней есть, сейчас будет стёрто с этого телефона, а твой ключ от неё пропадёт навсегда.';

  @override
  String get groupInfoEverythingInItIsDesk => 'Всё, что в ней есть, сейчас будет стёрто с этого компьютера, а твой ключ от неё пропадёт навсегда.';

  @override
  String groupChatYouWereRemovedFrom(Object name) {
    return 'Тебя удалили из «$name»';
  }

  @override
  String get groupInfoLeaveGroupLine => 'Ты перестанешь получать её сообщения, а всё, что в ней есть, будет стёрто с этого телефона.';

  @override
  String get groupInfoLeaveGroupLineDesk => 'Ты перестанешь получать её сообщения, а всё, что в ней есть, будет стёрто с этого компьютера.';

  @override
  String get groupInfoLeaveGroupAdmin => 'Ты перестанешь получать её сообщения, а всё, что в ней есть, будет стёрто с этого телефона. Ты её админ, поэтому после твоего выхода никто не сможет менять состав группы или переименовать её.';

  @override
  String get groupInfoLeaveGroupAdminDesk => 'Ты перестанешь получать её сообщения, а всё, что в ней есть, будет стёрто с этого компьютера. Ты её админ, поэтому после твоего выхода никто не сможет менять состав группы или переименовать её.';

  @override
  String get groupInfoLeaveRoomMaker => 'Всё, что в ней есть, сейчас будет стёрто с этого телефона, а твой ключ от неё пропадёт навсегда. Эта комната твоя, поэтому по её ссылке больше никто не войдёт.';

  @override
  String get groupInfoLeaveRoomMakerDesk => 'Всё, что в ней есть, сейчас будет стёрто с этого компьютера, а твой ключ от неё пропадёт навсегда. Эта комната твоя, поэтому по её ссылке больше никто не войдёт.';

  @override
  String get groupInfoLeave => 'Выйти';

  @override
  String get groupInfoGroupInfo => 'О группе';

  @override
  String groupInfo1Member(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString участника',
      many: '$countString участников',
      few: '$countString участника',
      one: '$countString участник',
    );
    return '$_temp0';
  }

  @override
  String get groupInfoAdmin => 'Админ';

  @override
  String get groupInfoMembers2 => 'Участники';

  @override
  String get groupInfoInvite => 'Пригласить';

  @override
  String get commonAdd => 'Добавить';

  @override
  String get groupInfoYou => 'Ты';

  @override
  String get groupInfoRemoveFromGroup => 'Удалить из группы';

  @override
  String get groupInfoWallpaper => 'Обои';

  @override
  String get groupInfoSharedMedia => 'Общие медиа';

  @override
  String get groupInfoLeaveRoom2 => 'Выйти из комнаты';

  @override
  String get groupInfoLeaveGroup2 => 'Выйти из группы';

  @override
  String get groupInfoAddMembers => 'Добавить участников';

  @override
  String groupInfoAdd(Object pickedLength) {
    return 'Добавить $pickedLength';
  }

  @override
  String handleYouAre(Object h) {
    return 'Ты — @$h';
  }

  @override
  String get handlePublicHandle => 'Публичное имя пользователя';

  @override
  String get handleOptionalYourThreeWords => 'Необязательно. Твои три слова работают в любом случае.';

  @override
  String get handleHintName => 'name';

  @override
  String get handleALineAboutYou => 'Пара слов о себе · необязательно';

  @override
  String get handleClaiming => 'Занимаем…';

  @override
  String get handleClaimThisHandle => 'Занять имя пользователя';

  @override
  String get handleAnyoneWithThisLink => 'Любой, у кого есть эта ссылка, может начать с тобой приватный чат. В ней только твоё приглашение и больше ничего.';

  @override
  String get handleLinkCopied => 'Ссылка скопирована';

  @override
  String get handleDeleteThisHandle => 'Удалить мой @name';

  @override
  String handleDeleteTitle(Object handle) {
    return 'Удалить @$handle?';
  }

  @override
  String get handleDeleteLine => 'Kryfo перестаёт его отправлять. Контакты увидят имя, которое они тебе дали, или твои три слова, когда их телефон проверит.';

  @override
  String get handleDeleteYes => 'Удалить мой @name';

  @override
  String get handleDeleting => 'Удаляем…';

  @override
  String get handleChecking => 'Проверяем…';

  @override
  String get handleAvailable => 'Свободно';

  @override
  String get handleAlreadyTaken => 'Уже занято';

  @override
  String get handleNameRule => 'От 5 до 20 символов: a-z, 0-9 или _';

  @override
  String get handleWhatAHandleDoes => 'Зачем нужно имя пользователя';

  @override
  String get handleAnyoneWhoKnowsIt => 'Любой, кто его знает, может попросить разрешения написать тебе. Страница хранит только твоё приглашение и строку о себе, больше ничего, и не записывает, кто её читает. Удалить её можно в любой момент.';

  @override
  String handleIsNotYoursOn(Object handle) {
    return '@$handle — не твоё имя на этом телефоне';
  }

  @override
  String handleIsNotYoursOnDesk(Object handle) {
    return '@$handle — не твоё имя на этом компьютере';
  }

  @override
  String handleTheRegistryHoldsIt(Object handle) {
    return 'Реестр хранит его под другим ключом — скорее всего, это профиль, который был на этом телефоне до восстановления. Те, кто добавляет @$handle, попадают не к тебе. Отсюда его нельзя ни освободить, ни обновить. Выбери другое имя.';
  }

  @override
  String handleTheRegistryHoldsItDesk(Object handle) {
    return 'Реестр хранит его под другим ключом — скорее всего, это профиль, который был на этом компьютере до восстановления. Те, кто добавляет @$handle, попадают не к тебе. Отсюда его нельзя ни освободить, ни обновить. Выбери другое имя.';
  }

  @override
  String get handleForgetItOnThis => 'Забыть на этом телефоне';

  @override
  String get handleForgetItOnThisDesk => 'Забыть на этом компьютере';

  @override
  String get homeAddAContact => 'Добавить контакт';

  @override
  String get commonSettings => 'Настройки';

  @override
  String get homeYourKryfo => 'Твой Kryfo';

  @override
  String homeDateWeekday(Object weekday) {
    return '$weekday,';
  }

  @override
  String get homeAnHour => 'час';

  @override
  String homeHours(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString часа',
      many: '$countString часов',
      few: '$countString часа',
      one: '$countString час',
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
      other: '$countString минуты',
      many: '$countString минут',
      few: '$countString минуты',
      one: '$countString минуту',
    );
    return '$_temp0';
  }

  @override
  String get homeKryfoIsOffline => 'Kryfo не в сети';

  @override
  String homeTorHasNotBeen(Object howLong) {
    return 'Tor не может подключиться уже $howLong. Пока он не подключится, ничего не придёт и не уйдёт.';
  }

  @override
  String get homeReconnecting => 'Переподключение';

  @override
  String get homeReconnect => 'Переподключить';

  @override
  String get homeWhatIsWrong => 'Что не так';

  @override
  String get homeKryfoWillCheckIn => 'Kryfo будет проверять сообщения каждые 15 минут';

  @override
  String get homeYourPhoneKeepsStopping => 'Телефон то и дело останавливает Kryfo';

  @override
  String get homeItHasClosedKryfo => 'Сегодня он закрыл Kryfo уже три раза, поэтому сообщения опаздывали или ждали. Проверкам это не мешает: Kryfo просыпается каждые 15 минут, а не держит подключение постоянно.';

  @override
  String get homeSwitchToCheckIns => 'Перейти на проверки';

  @override
  String get homeNotNow => 'Не сейчас';

  @override
  String get homeNotificationsAreOff => 'Уведомления выключены';

  @override
  String get homeAndroidIsBlockingThem => 'Android их блокирует, поэтому, пока Kryfo закрыт, до тебя ничего не доходит. Сообщения всё равно придут, когда ты его откроешь.';

  @override
  String get homeCouldnTOpenIt => 'Не открылось. Найди Kryfo в настройках телефона';

  @override
  String get homeTurnThemOn => 'Включить';

  @override
  String get homeLeaveThemOff => 'Оставить выключенными';

  @override
  String get homeKeepWaiting => 'Подождать ещё';

  @override
  String get homeFirstRunBridgeHint => 'Всё ещё подключается? Подключись один раз через VPN или вставь мосты.';

  @override
  String get homeOffline => 'Не в сети';

  @override
  String get homeWaiting => 'В очереди';

  @override
  String get homeNothingWaitingToSend => 'Ничего не ждёт отправки';

  @override
  String homeWaitingSendsWhenYou(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString в очереди · отправка, когда снова будешь в сети',
    );
    return '$_temp0';
  }

  @override
  String get homeNoKryfosYet => 'Здесь появятся твои чаты';

  @override
  String get homeScanTheirCodeSend => 'Отсканируй код, отправь ссылку или введи @имя пользователя, которое тебе дали.';

  @override
  String get homeScanTheirCodeSendDesk => 'Отправь ссылку или введи @имя пользователя, которое тебе дали.';

  @override
  String get homeAddSomeone => 'Добавить человека';

  @override
  String get homeArchived => 'Архив';

  @override
  String home1Chat(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString чата',
      many: '$countString чатов',
      few: '$countString чата',
      one: '$countString чат',
    );
    return '$_temp0';
  }

  @override
  String get homeGroups => 'Группы';

  @override
  String get homeRoom => 'Комната';

  @override
  String get homeNew => 'Создать';

  @override
  String homeRoomExpired(Object expiredRoomName) {
    return '$expiredRoomName · срок комнаты истёк';
  }

  @override
  String get homeMentionedYou => 'Тебя упомянули';

  @override
  String homeMembers(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString участника',
      many: '$countString участников',
      few: '$countString участника',
      one: '$countString участник',
    );
    return '$_temp0';
  }

  @override
  String get homeSupporter => 'Сторонник';

  @override
  String get homeUnmute => 'Включить звук';

  @override
  String get homeMute => 'Без звука';

  @override
  String get homeArchive => 'Архивировать';

  @override
  String get homeDeleteChat => 'Удалить чат';

  @override
  String get homeMessagesAndContactGone => 'Сообщения и контакт удаляются с этого телефона';

  @override
  String get homeMessagesAndContactGoneDesk => 'Сообщения и контакт удаляются с этого компьютера';

  @override
  String get homeDeleteThisChat => 'Удалить этот чат?';

  @override
  String homeEveryMessageWithGoes(Object c) {
    return 'Все сообщения с контактом $c удаляются, и он перестаёт быть твоим контактом. Очищается только этот телефон — у собеседника его копия остаётся. Если он напишет снова, сообщение попадёт в запросы.';
  }

  @override
  String homeEveryMessageWithGoesDesk(Object c) {
    return 'Все сообщения с контактом $c удаляются, и он перестаёт быть твоим контактом. Очищается только этот компьютер — у собеседника его копия остаётся. Если он напишет снова, сообщение попадёт в запросы.';
  }

  @override
  String get homeQueued => 'В очереди';

  @override
  String get homeBlocked => 'Заблокирован';

  @override
  String get homeRoomInvite => 'Приглашение';

  @override
  String get homeNow => 'Сейчас';

  @override
  String homeM(Object inMinutes) {
    return '$inMinutes мин';
  }

  @override
  String homeH(Object inHours) {
    return '$inHours ч';
  }

  @override
  String get homeYesterday => 'Вчера';

  @override
  String homeD(Object inDays) {
    return '$inDays д';
  }

  @override
  String get homeNoteToSelf => 'Заметки';

  @override
  String get homeOnlyOnThisPhone => 'Только на этом телефоне';

  @override
  String get homeOnlyOnThisPhoneDesk => 'Только на этом компьютере';

  @override
  String get homeSaved => 'Сохранённые';

  @override
  String get homeKeptFromEveryChat => 'Из всех чатов';

  @override
  String get homeRequests => 'Запросы';

  @override
  String home1PersonWantsTo(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString человека хотят с тобой связаться',
      many: '$countString человек хотят с тобой связаться',
      few: '$countString человека хотят с тобой связаться',
      one: '$countString человек хочет с тобой связаться',
    );
    return '$_temp0';
  }

  @override
  String introduceGotItButCould(Object b, Object c) {
    return '$b — получено, $c — не удалось связаться';
  }

  @override
  String introduceGotItButCouldNotBe(Object c, Object b) {
    return '$c — получено, $b — не удалось связаться';
  }

  @override
  String introduceIntroduced(Object b, Object c) {
    return '$b и $c получили карточки друг друга';
  }

  @override
  String get introduceCouldNotReachEither => 'Не удалось связаться ни с одним из них. Попробуй позже';

  @override
  String introduceIntroduceTo(Object peerName) {
    return 'Познакомить: $peerName и...';
  }

  @override
  String get introduceBothOfThemGet => 'Оба получат карточки друг друга. Твои имена контактов никто из них не увидит.';

  @override
  String get introduceNoOneElseTo => 'Пока не с кем знакомить. Сначала добавь ещё один контакт.';

  @override
  String get introduceANoteLikeMy => 'Заметка, например «мой кузен» — необязательно';

  @override
  String introduceOfIntroductionsLeftThis(int max, int left) {
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String maxString = maxNumberFormat.format(max);
    final intl.NumberFormat leftNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String leftString = leftNumberFormat.format(left);

    String _temp0 = intl.Intl.pluralLogic(
      max,
      locale: localeName,
      other: 'На этой неделе осталось знакомств: $leftString из $maxString',
      many: 'На этой неделе осталось знакомств: $leftString из $maxString',
      few: 'На этой неделе осталось знакомств: $leftString из $maxString',
      one: 'На этой неделе осталось знакомств: $leftString из $maxString',
    );
    return '$_temp0';
  }

  @override
  String introduceNoIntroductionsLeftNext(Object refillPhrase) {
    return 'Знакомств не осталось. Следующее освободится $refillPhrase';
  }

  @override
  String get introduceIntroduce => 'Познакомить';

  @override
  String get keyVerificationSafetyNumber => 'Код безопасности';

  @override
  String get keyVerificationNewNumber => 'Код безопасности изменился, пока эта страница была открыта. Это новый код: сравни его ещё раз.';

  @override
  String get keyVerificationKeyMoved => 'Код безопасности только что изменился. Сравни новый код.';

  @override
  String keyVerificationNoKeyYet(Object peerName) {
    return 'Ключа от $peerName пока нет. Код появится здесь, как только $peerName тебе напишет.';
  }

  @override
  String keyVerificationWith(Object peerName) {
    return 'Собеседник: $peerName';
  }

  @override
  String keyVerificationCompareAll(Object peerName) {
    return 'Сверь все 12 групп с $peerName лично или по звонку, которому ты доверяешь. Если совпадает каждая группа, между вами никого нет и ваши сообщения только для вас двоих.';
  }

  @override
  String get keyVerificationOtherChannel => 'Сверить можно и письменно: отправь его по каналу вне Kryfo, например по почте или в другом мессенджере.';

  @override
  String get keyVerificationVerified => 'Проверено';

  @override
  String get keyVerificationMarkAsVerified => 'Отметить как проверенный';

  @override
  String get lockFileThatPasswordDoesNot => 'Этот пароль его не открывает.';

  @override
  String get lockFileThisFileIsDamaged => 'Этот файл повреждён.';

  @override
  String get lockFileThisFileWasLocked => 'Этот файл заперт на ключ, а не на пароль.';

  @override
  String get lockFileThisIsNotA => 'Это не запертый файл.';

  @override
  String get lockFileNotEnoughFreeMemory => 'Сейчас не хватает свободной памяти.';

  @override
  String get lockFileStopped => 'Остановлено.';

  @override
  String get lockFileItNeedsAPassword => 'Нужен пароль.';

  @override
  String get lockFileKryfoCouldNotRead => 'Kryfo не удалось прочитать или записать файл.';

  @override
  String get lockFileCheckCapitalsAndSpaces => 'Проверь заглавные буквы и пробелы. Сбросить его не может никто.';

  @override
  String get lockFileItMayHaveBeen => 'Возможно, он оборвался по дороге. Попроси отправить его ещё раз. Ничего не сохранено.';

  @override
  String get lockFileItOpensWithThe => 'Он открывается файлом ключа того, для кого его сделали, в программе age на компьютере. Kryfo открывает те, что заперты паролем.';

  @override
  String get lockFileKryfoOpensFilesLocked => 'Kryfo открывает файлы, запертые с помощью age. Обычно их имя заканчивается на .age.';

  @override
  String get lockFileCloseAFewApps => 'Закрой несколько приложений и попробуй снова. Для проверки пароля ненадолго нужно несколько сотен мегабайт.';

  @override
  String get lockFileNothingWasSaved => 'Ничего не сохранено.';

  @override
  String get lockFileTypeOneOrLet => 'Введи свой или пусть Kryfo предложит четыре слова.';

  @override
  String get lockFileTheAppThatHolds => 'Возможно, приложение, где он хранится, забрало его обратно. Выбери его снова.';

  @override
  String get lockFileHidePassword => 'Скрыть пароль';

  @override
  String get lockFileShowPassword => 'Показать пароль';

  @override
  String get lockFileChangeFile => 'Другой файл';

  @override
  String get lockFileChange => 'Сменить';

  @override
  String lockFileOf(Object prettySize, Object prettySize2) {
    return '$prettySize из $prettySize2';
  }

  @override
  String get lockFileEverythingStaysOnThis => 'Всё остаётся на этом телефоне.';

  @override
  String get lockFileEverythingStaysOnThisDesk => 'Всё остаётся на этом компьютере.';

  @override
  String get lockFileCouldNotMakeOne => 'Не удалось придумать. Введи свой.';

  @override
  String get lockFileWriteItDownBefore => 'Запиши его, прежде чем запирать файл';

  @override
  String get lockFileNoAppOnThis => 'Ни одно приложение на этом телефоне не приняло файл.';

  @override
  String get linkNoAppOpens => 'На этом телефоне нет приложения, которое откроет эту ссылку.';

  @override
  String get linkNoAppOpensDesk => 'На этом компьютере нет приложения, которое откроет эту ссылку.';

  @override
  String get placeStubLocation => 'Геопозиция';

  @override
  String get lockFileSaved => 'Сохранено';

  @override
  String get lockFileCouldNotSaveIt => 'Не удалось сохранить туда. Попробуй другую папку.';

  @override
  String get lockFileLocked => 'Заперт';

  @override
  String get lockFileLockAFile => 'Запереть файл';

  @override
  String get lockFileMixingThePassword => 'Перемешиваем пароль';

  @override
  String get lockFileLocking => 'Запираем';

  @override
  String get lockFileSaveToFiles => 'Сохранить в «Файлы»';

  @override
  String get lockFileSaveToFilesDesk => 'Сохранить файл';

  @override
  String get lockFileLockFile => 'Запереть файл';

  @override
  String get lockFileOnePassword => 'Один пароль.';

  @override
  String get lockFileNothingElseOpensIt => 'Больше его ничто не откроет.';

  @override
  String get lockFileFile => 'Файл';

  @override
  String lockFileFromFiles(Object prettySize) {
    return '$prettySize · из «Файлов»';
  }

  @override
  String get lockFileFromFiles2 => 'Из «Файлов»';

  @override
  String get lockFilePassword => 'Пароль';

  @override
  String get lockFileSuggestFourWords => 'Предложить четыре слова';

  @override
  String get lockFileTypeItAgain => 'Введи ещё раз';

  @override
  String get lockFileTheTwoDoNot => 'Пароли пока не совпадают.';

  @override
  String get lockFileHideTheFileName => 'Скрыть имя файла';

  @override
  String lockFileItWillBeCalled(Object name) {
    return 'Он будет называться «$name». Скажи получателю, что это за файл.';
  }

  @override
  String get lockFileTheNameAloneCan => 'Одно только имя может выдать, что внутри.';

  @override
  String get lockFileAnyoneWithThePassword => 'Любой, у кого есть пароль, может открыть его — в Kryfo или на любом компьютере с бесплатной программой age. Забудешь пароль — файл пропадёт навсегда. Сбросить его не может никто.';

  @override
  String get lockFileLocked2 => 'Заперт.';

  @override
  String get lockFileOnlyThePasswordOpens => 'Открыть его может только пароль.';

  @override
  String lockFileSafeToEmailOr(Object prettySize) {
    return '$prettySize · можно без опаски отправить по почте или записать на флешку';
  }

  @override
  String get lockFileNoKryfoOnThe => 'У получателя нет Kryfo? На компьютере:';

  @override
  String get lockFileItAsksForThe => 'Программа спросит пароль. age бесплатна: age-encryption.org';

  @override
  String lockTooManyTriesS(Object lockState) {
    return 'Слишком много попыток · $lockState с';
  }

  @override
  String get lockNotIt => 'Неверно';

  @override
  String get lockYourPin => 'Твой PIN-код';

  @override
  String get lockUseFingerprint => 'По отпечатку';

  @override
  String get lockSetupUnlockWithFingerprint => 'Разблокировать отпечатком?';

  @override
  String get lockSetupThePinStillWorks => 'PIN-код работает всегда, когда захочешь. Так просто быстрее.';

  @override
  String get lockSetupUseFingerprint => 'По отпечатку';

  @override
  String get lockSetupTurningOn => 'Включение…';

  @override
  String get lockSetupPinOnly => 'Только PIN-код';

  @override
  String get lockSetupOnceMore => 'Ещё раз';

  @override
  String get lockSetupSetAPin => 'Задай PIN-код';

  @override
  String get lockSetupThoseWereDifferentFrom => 'Не совпало. Давай сначала.';

  @override
  String get lockSetupTheSameFourDigits => 'Те же цифры ещё раз';

  @override
  String get lockSetupFourDigitsAnythingYou => 'Четыре цифры или больше — любые, которые запомнишь';

  @override
  String get modesFast => 'Быстрый';

  @override
  String get modesNotChanged => 'Режим не сменился. Попробуй ещё раз.';

  @override
  String get modesSwitching => 'Переключаем…';

  @override
  String get modesSpeed => 'Скорость';

  @override
  String get modesPrivacy => 'и приватность';

  @override
  String get movedWipeThisPhone => 'Стереть Kryfo с этого телефона?';

  @override
  String get movedWipeThisPhoneDesk => 'Стереть Kryfo с этого компьютера?';

  @override
  String get movedEverythingKryfoHoldsHere => 'Всё, что Kryfo хранит здесь, исчезнет: сообщения, контакты, ключи. На другом устройстве всё это останется. Это нельзя отменить.';

  @override
  String get movedWipeIt => 'Стереть';

  @override
  String get movedNotMovingAfterAll => 'Всё-таки не переезжаешь?';

  @override
  String get movedOnlyDoThisIf => 'Делай это, только если резервную копию нигде не импортировали. Если импортировали, теперь один профиль живёт на двух устройствах, и на обоих начнут пропадать сообщения.';

  @override
  String get movedIMStayingHere => 'Остаюсь здесь';

  @override
  String get movedStayingHere => 'Остаёмся здесь';

  @override
  String movedKryfoWillCloseNow(Object myId) {
    return 'Сейчас Kryfo закроется. Нажми на иконку, чтобы снова открыть его как $myId.';
  }

  @override
  String movedKryfoWillCloseNowDesk(Object myId) {
    return 'Сейчас Kryfo закроется. Запусти его снова, чтобы открыть как $myId.';
  }

  @override
  String get movedReopenKryfo => 'Открыть Kryfo снова';

  @override
  String get movedThisKryfoHasMoved => 'Этот Kryfo переехал';

  @override
  String movedIsNowOnAnother(Object myId) {
    return '$myId теперь на другом устройстве. Этот телефон ещё может показать то, что здесь было, но ничего нового сюда не придёт, а всё, что ты отправишь отсюда, ни до кого не дойдёт.';
  }

  @override
  String movedIsNowOnAnotherDesk(Object myId) {
    return '$myId теперь на другом устройстве. Этот компьютер ещё может показать то, что здесь было, но ничего нового сюда не придёт, а всё, что ты отправишь отсюда, ни до кого не дойдёт.';
  }

  @override
  String get movedKeepItToRead => 'Оставить для чтения';

  @override
  String get movedWipeThisPhone2 => 'Стереть Kryfo с этого телефона';

  @override
  String get movedWipeThisPhone2Desk => 'Стереть Kryfo с этого компьютера';

  @override
  String get movedIMNotMoving => 'Я всё-таки не переезжаю';

  @override
  String get myKryfoAHandleIs3 => 'Имя пользователя — от 3 до 20 букв, цифр или _';

  @override
  String get myKryfoInviteCopiedClearsIn => 'Приглашение скопировано · очистится через 60 с';

  @override
  String get myKryfoAddMeOnKryfo2 => 'Добавь меня в Kryfo';

  @override
  String get myKryfoAddSomeone => 'Добавить человека';

  @override
  String get myKryfoKryfoDoesnTScan => 'Kryfo не сканирует твои контакты — в этом весь смысл.';

  @override
  String get myKryfoIfThisLinkEnds => 'Если ссылка попала не туда, сбрось её в настройках. Тогда всем, у кого она есть, понадобится новая.';

  @override
  String get myKryfoWayQr => 'Показать QR-код';

  @override
  String get myKryfoWayQrLine => 'Лучше всего, когда вы рядом';

  @override
  String get myKryfoWayCode => 'Продиктовать код';

  @override
  String get myKryfoWayCodeLine => 'Восемь цифр, десять минут';

  @override
  String get myKryfoWayLink => 'Отправить ссылку';

  @override
  String get myKryfoWayLinkLine => 'В любом мессенджере';

  @override
  String get myKryfoWayIntro => 'Пусть вас познакомят';

  @override
  String get myKryfoWayIntroLine => 'Общий знакомый';

  @override
  String get myKryfoWayName => 'Ввести @имя';

  @override
  String get myKryfoWayNameLine => 'Сработает, если человек его занял';

  @override
  String get myKryfoMakeACode => 'Создать код';

  @override
  String get myKryfoAlreadyShareAFriend => 'Есть общий друг в Kryfo? Он может познакомить вас прямо из своего чата, и запрос не понадобится.';

  @override
  String get myKryfoHandleCopied => 'Имя пользователя скопировано';

  @override
  String get myKryfoPointYourPhonesAt => 'Наведите телефоны друг на друга. Ничего не идёт через сервер.';

  @override
  String get myKryfoPointYourPhonesAtDesk => 'Собеседник сканирует этот код своим телефоном. Ничего не идёт через сервер.';

  @override
  String get myKryfoScanTheirsInstead => 'Сканировать код собеседника';

  @override
  String get myKryfoTheyReadYouA => 'Мне продиктовали код';

  @override
  String get myKryfoYourLinkAppearsOnce => 'Ссылка появится, когда ты подключишься';

  @override
  String get myKryfoTheLinkCarriesYour => 'В ссылке — твои три слова, твой адрес и ключи, чтобы начать чат. Она работает, пока ты не сбросишь её в настройках.';

  @override
  String get myKryfoSendTheLink => 'Отправить ссылку';

  @override
  String get myKryfoAsACard => 'Как карточку';

  @override
  String get myKryfoAnImageWithThe => 'Картинка с QR-кодом';

  @override
  String get myKryfoAsAFile => 'Как файл';

  @override
  String get myKryfoContactFile => 'Файл контакта';

  @override
  String get myKryfoTheLookupAsksFor => 'Поиск отправляет только это имя и ничего о тебе. Твоё первое сообщение всё равно придёт как запрос.';

  @override
  String get myKryfoLooking => 'Ищем…';

  @override
  String get myKryfoFindThem => 'Найти';

  @override
  String get myKryfoYourAddressAppearsOnce => 'Адрес появится, когда ты подключишься';

  @override
  String get myKryfoAPublicHandle => 'Публичное имя пользователя';

  @override
  String get myKryfoPutItInA => 'Укажи его в описании профиля. Любой, кто его знает, сможет тебя найти.';

  @override
  String get myKryfoANamePeopleCan => 'Имя, по которому тебя можно найти. Выключено, пока ты его не займёшь.';

  @override
  String get newGroupCouldNotCreate => 'Не удалось создать';

  @override
  String get newGroupNewGroup => 'Новая группа';

  @override
  String get newGroupCreating => 'Создаём…';

  @override
  String get newGroupCreate => 'Создать';

  @override
  String get newGroupGroupName => 'Название группы';

  @override
  String get newGroupMembers => 'Участники';

  @override
  String get newGroupPickAtLeastOne => 'Выбери хотя бы одного';

  @override
  String newGroupSelected(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Выбрано: $countString',
    );
    return '$_temp0';
  }

  @override
  String get newGroupAddAtLeastOne => 'Чтобы создать группу, сначала добавь хотя бы один контакт.';

  @override
  String get newGroupNeedsContacts => 'Группы создаются из твоих контактов';

  @override
  String get newGroupAddSomeoneFirst => 'Сначала добавь кого-нибудь. Комнате контакты не нужны: войти может любой, у кого есть ссылка.';

  @override
  String get notesDeleteThisNote => 'Удалить эту заметку?';

  @override
  String get notesHoldHint => 'Удерживай заметку, чтобы скопировать или удалить её.';

  @override
  String get notesMenu => 'Меню заметок';

  @override
  String get notesDeleteAll => 'Удалить все заметки';

  @override
  String get notesDeleteAllTitle => 'Удалить все заметки?';

  @override
  String get notesDeleteAllLine => 'Все заметки на этом телефоне исчезнут навсегда.';

  @override
  String get notesDeleteAllLineDesk => 'Все заметки на этом компьютере исчезнут навсегда.';

  @override
  String get notesDeleteAllYes => 'Удалить все';

  @override
  String get notesThisWeek => 'На этой неделе';

  @override
  String get notesShowMore => 'Показать полностью';

  @override
  String get notesShowLess => 'Свернуть';

  @override
  String get notesGoneFromThisPhone => 'Она будет стёрта с этого телефона навсегда.';

  @override
  String get notesGoneFromThisPhoneDesk => 'Она будет стёрта с этого компьютера навсегда.';

  @override
  String get notesNoteToSelf => 'Заметки';

  @override
  String get notesOnlyOnThisPhone => 'Только на этом телефоне';

  @override
  String get notesOnlyOnThisPhoneDesk => 'Только на этом компьютере';

  @override
  String get notesAQuietPlace => 'Тихое место';

  @override
  String get notesJotAnythingDownIt => 'Записывай что угодно. Всё остаётся на этом телефоне и никогда его не покидает.';

  @override
  String get notesJotAnythingDownItDesk => 'Записывай что угодно. Всё остаётся на этом компьютере и никогда его не покидает.';

  @override
  String get notesJotSomethingDown => 'Запиши что-нибудь…';

  @override
  String get notesExportNotes => 'Экспорт заметок';

  @override
  String get notesExport => 'Экспортировать';

  @override
  String get notesExportWorking => 'Экспорт…';

  @override
  String notesExportCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString заметки, от старых к новым.',
      many: '$countString заметок, от старых к новым.',
      few: '$countString заметки, от старых к новым.',
      one: '$countString заметка, от старых к новым.',
    );
    return '$_temp0';
  }

  @override
  String get notesExportZip => 'Фото и голосовые лягут вместе с ними в zip.';

  @override
  String get notesExportText => 'Простой текст';

  @override
  String get notesExportTextLine => 'Файл .txt, который откроется где угодно';

  @override
  String get notesExportMarkdown => 'Markdown';

  @override
  String get notesExportMarkdownLine => 'Файл .md с заголовками, для приложений заметок';

  @override
  String get notesExportLock => 'Запереть парольной фразой';

  @override
  String get notesExportLockLine => 'Открой в Инструментах через «Открыть запертый файл» или программой age на компьютере';

  @override
  String get notesExportPlainTitle => 'Экспортировать без парольной фразы?';

  @override
  String get notesExportPlainLine => 'Любой, к кому попадёт этот файл, сможет его прочитать.';

  @override
  String get notesExportPlainYes => 'Экспортировать без неё';

  @override
  String get notesExportKeepLock => 'Оставить парольную фразу';

  @override
  String get notesExportNotSaved => 'Заметки не сохранены. Файл всё ещё здесь.';

  @override
  String get notesExportGone => 'Файл удалён, когда Kryfo заблокировался. Экспортируй ещё раз, чтобы создать новый.';

  @override
  String get notesExportHoldsInstaller => 'В этом экспорте есть установщик приложения, поэтому им нельзя поделиться. Сохрани его на телефон.';

  @override
  String get notesExportHoldsInstallerDesk => 'В этом экспорте есть установщик приложения, поэтому им нельзя поделиться. Сохрани его на этот компьютер.';

  @override
  String get notesExportSaved => 'Заметки сохранены';

  @override
  String notesExportSavedIn(String place) {
    return 'Заметки сохранены в $place';
  }

  @override
  String get notesExportSavedUnchecked => 'Заметки сохранены, но Kryfo не смог проверить копию';

  @override
  String get notesExportFailed => 'Не удалось экспортировать заметки. Ничего не сохранено.';

  @override
  String get notesExportTooLarge => 'Слишком много для экспорта. Фото и голосовые занимают 4 ГБ или больше.';

  @override
  String get notesExportSubject => 'Заметки Kryfo';

  @override
  String get onboardingPrivateByDefault => 'Приватно по умолчанию';

  @override
  String get onboardingPrivateMessaging => 'Приватная переписка —\n*без подвоха*.';

  @override
  String get onboardingYourNameIsThree => '*Твоё имя состоит из трёх слов.*\nБез телефона, без почты, без адресной книги.';

  @override
  String get onboardingNobodyGetsInUnless => '*Никто не войдёт, пока ты не впустишь.*\nБез публичного @имени тебя никто не найдёт.\nНезнакомцы могут только постучаться.';

  @override
  String get onboardingTheFirstConnectionTakes => '*Первое подключение занимает минуту.*\nСначала Kryfo строит приватный маршрут. Потом всё быстро.';

  @override
  String get onboardingBegin => 'Начать';

  @override
  String get onboardingHaveABackupRestore => 'Есть резервная копия? Восстановить →';

  @override
  String get onboardingKryfoIsOpenSource => 'Код Kryfo открыт';

  @override
  String get onboardingYourKryfoId => 'Твоё имя';

  @override
  String get onboardingGeneratedFromAKey => 'Создано из ключа, который есть только на этом телефоне.\n*Больше ни у кого нет этих слов.*';

  @override
  String get onboardingGeneratedFromAKeyDesk => 'Создано из ключа, который есть только на этом компьютере.\n*Больше ни у кого нет этих слов.*';

  @override
  String get onboardingTryAnother => 'Другой вариант';

  @override
  String get onboardingUseThisName => 'Беру это имя →';

  @override
  String get onboardingThreeWords => 'Три слова. *Только твои.*';

  @override
  String get onboardingContinue => 'Дальше →';

  @override
  String get onboardingKryfoBuildsAPrivateRouteBefore => 'Kryfo строит приватный маршрут, прежде чем что-либо отправить. Пока ты не в сети, сообщения ждут и придут, когда ты вернёшься.';

  @override
  String get onboardingYourIdentityLivesOn => 'Твой профиль живёт на этом телефоне.\nСделай резервную копию в настройках, когда будет удобно.';

  @override
  String get onboardingYourIdentityLivesOnDesk => 'Твой профиль живёт на этом компьютере.\nСделай резервную копию в настройках, когда будет удобно.';

  @override
  String get onboardingSilentAndAtThe => 'Беззвучное, в самом низу шторки';

  @override
  String get onboardingItNeverBuzzesTurn => 'Оно никогда не вибрирует.\nВыключишь его, и сообщения будут ждать, пока ты не откроешь Kryfo.';

  @override
  String get onboardingGotIt => 'Ясно →';

  @override
  String get onboardingEveryWayToAdd => 'Все способы добавить человека';

  @override
  String get onboardingShowYourCodeSend => 'Покажи свой код, поделись ссылкой или введи @имя человека.';

  @override
  String get onboardingScanTheirs => 'Сканировать код';

  @override
  String get onboardingPointTheCameraAt => 'Наведи камеру на код собеседника';

  @override
  String get onboardingNotNowAddPeople => 'Не сейчас · добавлю людей позже';

  @override
  String get openLockedOpened => 'Открыт';

  @override
  String get openLockedOpenALockedFile => 'Открыть запертый файл';

  @override
  String get openLockedCheckingThePassword => 'Проверяем пароль';

  @override
  String get openLockedOpening => 'Открываем';

  @override
  String get openLockedFile => 'Файл';

  @override
  String get openLockedOpenFile => 'Открыть файл';

  @override
  String get openLockedTypeThePassword => 'Введи пароль.';

  @override
  String get openLockedItOpensOnThis => 'Он откроется на этом телефоне.';

  @override
  String get openLockedItOpensOnThisDesk => 'Он откроется на этом компьютере.';

  @override
  String get openLockedLockedFile => 'Запертый файл';

  @override
  String openLockedFromFiles(Object prettySize) {
    return '$prettySize · из «Файлов»';
  }

  @override
  String get openLockedFromFiles2 => 'Из «Файлов»';

  @override
  String get openLockedPassword => 'Пароль';

  @override
  String get openLockedThePasswordIsChecked => 'Сначала проверяется пароль. Только потом Kryfo спросит, куда положить открытый файл, и он сразу попадёт туда.';

  @override
  String get openLockedOpened2 => 'Открыт.';

  @override
  String get openLockedSavedWhereYouChose => 'Сохранено в выбранное место.';

  @override
  String get pairCodePairingCode => 'Код связи';

  @override
  String get pairCodeShowACode => 'Показать код';

  @override
  String get pairCodeEnterOne => 'Ввести код';

  @override
  String get pairCodeLooking => 'Ищем…';

  @override
  String get pairCodeNothingThereYetTrying => 'Пока ничего · пробуем снова';

  @override
  String get pairCodeNothingAtThatCode => 'По этому коду ничего нет. Возможно, он уже сгорел или им ещё не поделились.';

  @override
  String get pairCodeUnreached => 'Ретрансляторы не ответили. Попробуй чуть позже.';

  @override
  String get pairCodeFailed => 'Не получилось. Попробуй ещё раз.';

  @override
  String get pairCodeAddThem => 'Добавить';

  @override
  String get pairCodeKeyNumber => 'Номер ключа';

  @override
  String get pairCodeNotAdded => 'Не добавлено. Попроси новый код.';

  @override
  String get pairCodeEightDigits => 'Восемь цифр';

  @override
  String get pairCodeTypeTheEightDigits => 'Введи восемь цифр, которые тебе продиктовали.';

  @override
  String get pairCodeOldCode => 'Этот код из более старого Kryfo. На обоих телефонах нужен Kryfo 0.6 или новее.';

  @override
  String get pairCodeOldCodeDesk => 'Этот код из более старого Kryfo. На обоих устройствах нужен Kryfo 0.6 или новее.';

  @override
  String get pairCodeBothNeed06 => 'На обоих телефонах нужен Kryfo 0.6 или новее.';

  @override
  String get pairCodeBothNeed06Desk => 'На обоих устройствах нужен Kryfo 0.6 или новее.';

  @override
  String get pairCodeWaitingForThem => 'Ждём собеседника…';

  @override
  String get pairCodeStillWaiting => 'Всё ещё ждём. Если на его экране написано, что введён неверный код, сверьте цифры вместе.';

  @override
  String get pairCodeUnanswered => 'Ответа не пришло. Сверь код с собеседником и введи его ещё раз.';

  @override
  String get pairCodeTooManyTries => 'Этот код пробовали три раза. Попроси новый.';

  @override
  String get pairCodeRanOut => 'Время этого кода вышло. Попроси новый.';

  @override
  String get pairCodeMatched => 'Код совпал. Добавить друг друга?';

  @override
  String get pairCodeNotThem => 'Это не тот человек';

  @override
  String get pairCodePanelReadEightDigitsOut => 'Продиктуй восемь цифр, и вы добавите друг друга. Больше ничего передавать не нужно.';

  @override
  String get pairCodePanelOrMakeACode => 'Или создай код, чтобы продиктовать';

  @override
  String get pairCodePanelTheyOpenKryfoEight => 'Собеседник открывает Kryfo, нажимает «Добавить», выбирает «Код связи» и вводит эти восемь цифр. Для следующего человека создай новый.';

  @override
  String get pairCodePanelWrongTyped => 'Введён неверный код. Продиктуй его ещё раз, медленно.';

  @override
  String get pairCodePanelThreeWrong => 'Неверный код ввели три раза, поэтому этот код больше не действует. Создай новый.';

  @override
  String get pairCodePanelNotAdded => 'Не добавлено. Создай новый код, когда человек будет готов.';

  @override
  String get panicSetupThoseWereDifferentFrom => 'Не совпало. Давай сначала.';

  @override
  String get panicSetupOnceMore => 'Ещё раз';

  @override
  String get panicSetupTheSameFourDigits => 'Те же цифры ещё раз';

  @override
  String get photoKnowsEverythingInside => 'Всё, что внутри';

  @override
  String get photoKnowsVideo => 'Видео';

  @override
  String get photoKnowsPhoto => 'Фото';

  @override
  String get photoKnowsVideoCleaner => 'Очистка видео';

  @override
  String get photoKnowsPhotoCleaner => 'Очистка фото';

  @override
  String get photoKnowsRemoveAllOfIt => 'Удалить всё';

  @override
  String get photoKnowsKeepItAsIt => 'Оставить как есть';

  @override
  String get photoKnowsReadingTheFile => 'Читаем файл';

  @override
  String photoKnowsOf(Object prettySize, Object prettySize2) {
    return '$prettySize из $prettySize2';
  }

  @override
  String get photoKnowsEverythingStaysOnThis => 'Всё остаётся на этом телефоне.';

  @override
  String get photoKnowsEverythingStaysOnThisDesk => 'Всё остаётся на этом компьютере.';

  @override
  String photoKnowsMapWithAPin(Object place) {
    return 'Карта с меткой. $place';
  }

  @override
  String get photoKnowsDrawnOffline => 'НАРИСОВАНО ОФЛАЙН';

  @override
  String photoKnowsShowEverything(Object title) {
    return '$title. Показать всё';
  }

  @override
  String get pinsAppLock => 'Блокировка';

  @override
  String get pinsYourPin => 'Твой PIN-код';

  @override
  String get commonOn => 'Вкл.';

  @override
  String get commonOff => 'Выкл.';

  @override
  String get pinsOpensKryfoFourDigits => 'Открывает Kryfo. Его спрашивают, когда приложение выходит на передний план.';

  @override
  String get pinsChangePin => 'Сменить PIN-код';

  @override
  String get pinsSetAPin => 'Задать PIN-код';

  @override
  String get pinsTurnOff => 'Выключить';

  @override
  String get pinsTurnOffTheApp => 'Выключить блокировку?';

  @override
  String get pinsThePinGoesAnd => 'PIN-код удаляется, а вместе с ним PIN для стирания и все скрытые чаты. Любой, у кого в руках твой телефон, откроет Kryfo от твоего имени.';

  @override
  String get pinsThePinGoesAndDesk => 'PIN-код удаляется, а вместе с ним PIN для стирания и все скрытые чаты. Любой, кто сядет за твой компьютер, откроет Kryfo от твоего имени.';

  @override
  String get pinsUnlockWithFingerprint => 'Разблокировка отпечатком';

  @override
  String get pinsFingerOpensDecoy => 'Выключено, пока задана PIN-приманка: палец открывает только приманку.';

  @override
  String get pinsWipePin => 'PIN для стирания';

  @override
  String get pinsNeedsAPinFirst => 'Сначала нужен PIN-код';

  @override
  String get pinsSet => 'Задано';

  @override
  String get pinsChangeWipePin => 'Сменить PIN для стирания';

  @override
  String get pinsRemove => 'Удалить';

  @override
  String get pinsRemoveTheWipePin => 'Удалить PIN для стирания?';

  @override
  String get pinsTheLockScreenKeeps => 'Экран блокировки сохраняет твой PIN-код. PIN для стирания больше ничего не делает.';

  @override
  String profileCopied(Object what) {
    return 'Скопировано: $what';
  }

  @override
  String get profileProfile => 'Профиль';

  @override
  String get profileKryfoId => 'Твоё имя';

  @override
  String get profileOnionAddress => 'Onion-адрес';

  @override
  String get profileSupporterBadge => 'Значок сторонника';

  @override
  String profileYouAreAThank(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'Ты сторонник. Спасибо.',
        'patron': 'Ты меценат. Спасибо.',
        'guardian': 'Ты хранитель. Спасибо.',
        'other': 'Ты сторонник. Спасибо.',
      },
    );
    return '$_temp0';
  }

  @override
  String get profileShowMyBadge => 'Показывать мой значок';

  @override
  String get profileOnMyOwnScreens => 'На моих экранах';

  @override
  String get profileLetContactsSeeIt => 'Показывать контактам';

  @override
  String get profileOffByDefault => 'По умолчанию выключено';

  @override
  String get profileShareConnect => 'Поделиться и связаться';

  @override
  String get profileMyKryfoCode => 'Мой код Kryfo';

  @override
  String get profileAddContact => 'Добавить контакт';

  @override
  String get profileGiveAgain => 'Поддержать снова';

  @override
  String get profileSupportKryfo => 'Поддержать Kryfo';

  @override
  String get profileKryfoRunsOnWhat => 'Kryfo живёт на то, что дают люди';

  @override
  String get profileKeepKryfoIndependent => 'Сохрани Kryfo независимым';

  @override
  String get qrLink => 'Ссылка';

  @override
  String get qrYourLinkAsTyped => 'Твоя ссылка как есть · без следящей переадресации';

  @override
  String get qrText => 'Текст';

  @override
  String get qrStaysInTheCode => 'Остаётся в коде · никакой сервер его не хранит';

  @override
  String get qrWiFi => 'Wi-Fi';

  @override
  String get qrMadeOnThisPhone => 'Сделано на этом телефоне · ни один сайт не видел пароль';

  @override
  String get qrMadeOnThisPhoneDesk => 'Сделано на этом компьютере · ни один сайт не видел пароль';

  @override
  String get qrNetworkName => 'Имя сети';

  @override
  String get qrPassword => 'Пароль';

  @override
  String get qrContact => 'Контакт';

  @override
  String get qrOnlyWhatYouType => 'Только то, что ты вводишь · ничего из твоих контактов';

  @override
  String get qrName => 'Имя';

  @override
  String get qrPhone => 'Телефон';

  @override
  String get qrEmail => 'Почта';

  @override
  String get qrOpensTheirMailApp => 'Открывает почтовое приложение · отсюда ничего не отправляется';

  @override
  String get qrTo => 'Кому';

  @override
  String get qrSubject => 'Тема';

  @override
  String get qrANumberNothingElse => 'Номер · и ничего больше';

  @override
  String get qrNumber => 'Номер';

  @override
  String get qrSms => 'SMS';

  @override
  String get qrOpensTheirMessagesApp => 'Открывает приложение сообщений · отсюда ничего не отправляется';

  @override
  String get qrMessage => 'Сообщение';

  @override
  String get qrLocation => 'Местоположение';

  @override
  String get qrCoordinatesOnlyNoMap => 'Только координаты · картографические сервисы не запрашиваются';

  @override
  String get qrLatitude => 'Широта';

  @override
  String get qrLongitude => 'Долгота';

  @override
  String get qrBitcoin => 'Bitcoin';

  @override
  String get qrAddressAndAmountNo => 'Адрес и сумма · без платёжных сайтов посередине';

  @override
  String get qrAddress => 'Адрес';

  @override
  String get qrAmountInBtc => 'Сумма в BTC';

  @override
  String get qrInk => 'Чернила';

  @override
  String get qrAmber => 'Янтарь';

  @override
  String get qrViolet => 'Фиалка';

  @override
  String get qrCouldNotDrawThe => 'Не удалось нарисовать картинку.';

  @override
  String get qrSavedToYourGallery => 'Сохранено в галерею';

  @override
  String get qrCouldNotSaveIt => 'Не удалось сохранить. Проверь, есть ли место на телефоне.';

  @override
  String get qrCouldNotSaveItDesk => 'Не удалось сохранить. Проверь, есть ли место на компьютере.';

  @override
  String get qrNoAppOnThis => 'Ни одно приложение на этом телефоне не приняло картинку.';

  @override
  String get qrTooMuchForOne => 'Слишком много для одного кода. Сократи.';

  @override
  String get qrThisIsALot => 'Для одного кода это многовато. Старые камеры могут его не прочитать.';

  @override
  String get qrPrivateQrCode => 'Приватный QR-код';

  @override
  String get qrColour => 'Цвет';

  @override
  String get qrCopiedItLeavesThe => 'Скопировано. Через минуту исчезнет из буфера обмена';

  @override
  String get qrSecurity => 'Защита';

  @override
  String get qrNone => 'Нет';

  @override
  String get qrSaveImage => 'Сохранить картинку';

  @override
  String qrColour2(Object name) {
    return 'Цвет: $name';
  }

  @override
  String get qrTypeBelowAndThe => 'Введи текст ниже —\nкод нарисуется сам';

  @override
  String get qrQrCode => 'QR-код';

  @override
  String get qrHidePassword => 'Скрыть пароль';

  @override
  String get qrShowPassword => 'Показать пароль';

  @override
  String get qrCopyPassword => 'Копировать пароль';

  @override
  String get requestsSentAnAttachment => 'Прислано вложение';

  @override
  String get requestsWantsToConnect => 'Хочет связаться';

  @override
  String get requestsAccepted => 'Принято';

  @override
  String get requestsDeclinedNotKept => 'Отклонено. Новые сообщения от этого человека не будут сохраняться.';

  @override
  String requestsBlock(Object id) {
    return 'Заблокировать $id?';
  }

  @override
  String get requestsNothingMoreFromThem => 'От этого человека к тебе больше ничего не дойдёт. Его запрос и сообщения удаляются.';

  @override
  String get requestsRequests => 'Запросы';

  @override
  String get requestsNoRequests => 'Запросов нет';

  @override
  String get requestsMessagesFromPeopleYou => 'Сообщения от людей не из твоих контактов сначала появляются здесь.';

  @override
  String get commonAccept => 'Принять';

  @override
  String get requestsDecline => 'Отклонить';

  @override
  String get restoreThatFileIsNot => 'Этот файл — не резервная копия Kryfo';

  @override
  String get restoreThisFileIsDamaged => 'Этот файл повреждён, прочитать его нельзя';

  @override
  String get restoreTypeThePassphraseThe => 'Введи парольную фразу, с которой создан файл';

  @override
  String get restoreReplaceTheAccountOn => 'Заменить аккаунт на этом телефоне?';

  @override
  String get restoreReplaceTheAccountOnDesk => 'Заменить аккаунт на этом компьютере?';

  @override
  String get restoreWhatIsHereNow => 'Всё, что здесь сейчас есть — профиль, контакты и сообщения, — исчезнет. Его место займёт файл. Это нельзя отменить.';

  @override
  String get restoreReplaceIt => 'Заменить';

  @override
  String restoreCouldNotBeReleased(Object mine) {
    return 'Не удалось освободить @$mine';
  }

  @override
  String restoreTheRegistryDidNot(Object mine) {
    return 'Реестр не ответил. Если продолжишь, @$mine так и будет указывать на профиль, который этот телефон вот-вот потеряет. Все, кто добавит это имя, будут писать в никуда, а занять его снова будет нельзя. Лучше выйти в сеть и попробовать ещё раз.';
  }

  @override
  String restoreTheRegistryDidNotDesk(Object mine) {
    return 'Реестр не ответил. Если продолжишь, @$mine так и будет указывать на профиль, который этот компьютер вот-вот потеряет. Все, кто добавит это имя, будут писать в никуда, а занять его снова будет нельзя. Лучше выйти в сеть и попробовать ещё раз.';
  }

  @override
  String get restoreRestoreAnyway => 'Всё равно восстановить';

  @override
  String get restoreNotYet => 'Пока нет';

  @override
  String get restoreRestored => 'Восстановлено';

  @override
  String restoreKryfoWillCloseNow(Object haloId) {
    return 'Сейчас Kryfo закроется. Нажми на иконку, чтобы снова открыть его как $haloId.';
  }

  @override
  String restoreKryfoWillCloseNowDesk(Object haloId) {
    return 'Сейчас Kryfo закроется. Запусти его снова, чтобы открыть как $haloId.';
  }

  @override
  String get restorePrivacyKept => 'Настройки приватности вернутся вместе с копией. PIN-коды никогда не переносятся: задай их заново в настройках.';

  @override
  String get restoreCheckProtections => 'Настройки не входят в резервную копию. Когда Kryfo откроется, проверь «Твоя защита» в настройках.';

  @override
  String get restoreReopenKryfo => 'Открыть Kryfo снова';

  @override
  String get restoreTheRestoreDidNot => 'Восстановление не завершилось. Ничего не изменено';

  @override
  String get restoreKryfoClosesRestoreAgain => 'Часть данных здесь уже заменена. Сейчас Kryfo закроется. Открой его снова и восстанови файл ещё раз.';

  @override
  String get restoreThisIdentity => 'профиль Kryfo';

  @override
  String get restoreMoveYourKryfoHere => 'Перенести Kryfo сюда';

  @override
  String restoreThisBackupIsRestoring(Object name) {
    return 'В этой резервной копии: $name. Восстановление перенесёт этот профиль на это устройство.';
  }

  @override
  String restoreThisBackupMadeOn(Object name, Object date, Object time) {
    return 'Резервная копия от $date, $time. В ней: $name. Восстановление перенесёт этот профиль на это устройство.';
  }

  @override
  String restoreItHoldsOfPhotos(Object mb) {
    return 'Фото, голосовые и файлы в ней весят $mb. Это может занять несколько минут. Не закрывай приложение.';
  }

  @override
  String get restoreWhatFollows => 'Что переносится';

  @override
  String get restoreYourNameYourCode => 'Твоё имя, твой код и все контакты.';

  @override
  String get restoreEveryConversationBackTo => 'Вся переписка, с самого начала.';

  @override
  String get restoreYourPhotosVoiceNotes => 'Твои фото, голосовые и файлы.';

  @override
  String restoreYourPhotosVoiceNotesCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Твои фото, голосовые и файлы · $countString.',
    );
    return '$_temp0';
  }

  @override
  String get restoreYourOnionAddressSo => 'Твой onion-адрес — чтобы те, кто связывается с тобой напрямую, и дальше могли до тебя достучаться.';

  @override
  String get restoreAnythingSentToYou => 'Всё, что тебе отправили, пока старый телефон был выключен, — в течение четырнадцати дней после отправки.';

  @override
  String get restoreAnythingSentToYouDesk => 'Всё, что тебе отправили, пока старое устройство было выключено, — в течение четырнадцати дней после отправки.';

  @override
  String get restoreYourSupporterBadgeIf => 'Твой значок сторонника, если он есть.';

  @override
  String get restoreWhatDoesnT => 'Что не переносится';

  @override
  String get restoreTheOldPhoneStops => 'Старый телефон перестаёт получать сообщения в тот момент, когда ты что-нибудь отправишь отсюда. Первое сообщение, отправленное с этого устройства, — последнее, что старый телефон ещё может отследить, а всё, что придёт на него после этого, там не прочитать, и здесь оно тебя тоже не ждёт.';

  @override
  String get restoreTheOldPhoneStopsDesk => 'Старое устройство перестаёт получать сообщения в тот момент, когда ты что-нибудь отправишь отсюда. Первое сообщение, отправленное с этого компьютера, — последнее, что старое устройство ещё может отследить, а всё, что придёт на него после этого, там не прочитать, и здесь оно тебя тоже не ждёт.';

  @override
  String get restoreIfThePhoneThis => 'Если телефон, с которого этот файл, ещё используется, перестань пользоваться на нём Kryfo, прежде чем продолжить. Два телефона на одном Kryfo теряют сообщения на обоих.';

  @override
  String get restoreIfThePhoneThisDesk => 'Если устройство, с которого этот файл, ещё используется, перестань пользоваться на нём Kryfo, прежде чем продолжить. Два устройства на одном Kryfo теряют сообщения на обоих.';

  @override
  String get restoreNotificationsNeedSettingUp => 'Уведомления на этом устройстве нужно будет настроить заново.';

  @override
  String get restoreDeletedComeBack => 'Чаты, удалённые после создания этой копии, вернутся вместе с ней, и эти контакты могут увидеть, что ты заново настроил(а) Kryfo.';

  @override
  String get restoreRoomsMayShow => 'Одноразовые комнаты могут несколько дней показывать удалённые сообщения.';

  @override
  String get restoreMoveItHere => 'Перенести сюда';

  @override
  String get restoreNotNow => 'Не сейчас';

  @override
  String get restoreRestore => 'Восстановить';

  @override
  String get restoreFromABackupFile => 'Из файла резервной копии';

  @override
  String get restoreABackupBringsBack => 'Резервная копия возвращает твой профиль, контакты и сообщения, которые были на телефоне, когда создавался файл. Того, что написано после, в ней нет.';

  @override
  String get restoreABackupBringsBackDesk => 'Резервная копия возвращает твой профиль, контакты и сообщения, которые были на устройстве, когда создавался файл. Того, что написано после, в ней нет.';

  @override
  String get restoreTheFile => 'Файл';

  @override
  String get restorePickTheBackupFile => 'Выбери файл резервной копии';

  @override
  String get restoreThePassphrase => 'Парольная фраза';

  @override
  String get restoreTheOneTheFile => 'Та, с которой создан файл';

  @override
  String get restoreWhatComesBack => 'Что вернётся';

  @override
  String get restoreChecking => 'Проверяем…';

  @override
  String get restoreCheckTheFile => 'Проверить файл';

  @override
  String get restoreReleasingYourHandle => 'Освобождаем имя пользователя…';

  @override
  String restoreMoving(Object progress) {
    return 'Переносим… $progress';
  }

  @override
  String get restoreRestoring => 'Восстанавливаем…';

  @override
  String get restoreNotThisOne => 'Не этот';

  @override
  String get restoreStopRestore => 'Остановить восстановление';

  @override
  String get restoreDateUnknown => 'Дата неизвестна';

  @override
  String get restoreAnIdentity => 'Профиль';

  @override
  String get restoreMessagesSentOrReceived => 'Сообщений, отправленных или полученных после этой даты, в файле нет.';

  @override
  String restoreGb(Object bytes) {
    return '$bytes ГБ';
  }

  @override
  String restoreMb(Object bytes) {
    return '$bytes МБ';
  }

  @override
  String get roomCreateCouldNotCreateThe => 'Не удалось создать комнату';

  @override
  String get roomCreateBurnerRoom => 'Одноразовая комната';

  @override
  String get roomCreateARoomThatEnds => 'Комната, у которой есть конец. Все входят под ключом, созданным специально для неё, а когда она заканчивается, ни на одном телефоне ничего не остаётся.';

  @override
  String get roomCreateARoomThatEndsDesk => 'Комната, у которой есть конец. Все входят под ключом, созданным специально для неё, а когда она заканчивается, ни на одном устройстве ничего не остаётся.';

  @override
  String get roomCreateRoomName => 'Название комнаты';

  @override
  String get roomCreateEndsAfter => 'Закончится через';

  @override
  String get roomCreateMemberCap => 'Лимит участников';

  @override
  String roomCreateNoOnePastThe(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Максимум $countString участника',
      many: 'Максимум $countString участников',
      few: 'Максимум $countString участника',
      one: 'Максимум $countString участник',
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
      other: 'Выкл. Любой, у кого есть ссылка, максимум $countString',
    );
    return '$_temp0';
  }

  @override
  String roomCreateThisRoomAndEverything(Object expiryWords) {
    return 'Эта комната и всё в ней исчезнут $expiryWords';
  }

  @override
  String get roomCreateCreating => 'Создаём...';

  @override
  String get roomCreateCreateRoom => 'Создать комнату';

  @override
  String get roomLinkSendTheRoomTo => 'Кому отправить комнату';

  @override
  String get roomLinkTheyWillKnowThis => 'Получатель узнает, что комната от тебя. Внутри он — просто ключ, как и все остальные.';

  @override
  String get roomLinkNoContactsYet => 'Контактов пока нет';

  @override
  String roomLinkEndsIn(Object time) {
    return 'Закончится через $time';
  }

  @override
  String get roomLinkAnyoneWithThisCan => 'Любой, у кого есть эта ссылка, может войти, пока комната не закончится. Он входит под ключом, созданным для этой комнаты, и не видит ничего, что было отправлено до его прихода.';

  @override
  String get roomLinkRoomLinkCopied => 'Ссылка скопирована';

  @override
  String get roomLinkSendToAContact => 'Отправить контакту';

  @override
  String get roomLinkCopyRoomLink => 'Копировать ссылку';

  @override
  String get savedVoiceNote => 'Голосовое';

  @override
  String get savedPhoto => 'Фото';

  @override
  String get savedSaved => 'Сохранённые';

  @override
  String get savedNothingSavedYet => 'Пока ничего не сохранено';

  @override
  String get savedChatGone => 'Этого чата больше нет на этом телефоне';

  @override
  String get savedChatGoneDesk => 'Этого чата больше нет на этом компьютере';

  @override
  String get savedLongPressAnyMessage => 'Зажми любое сообщение и нажми «Сохранить», чтобы оно осталось здесь.';

  @override
  String get savedViewInChat => 'Показать в чате';

  @override
  String get savedPhoto2 => 'Фото';

  @override
  String get scanThatSNotA => 'Это не QR Kryfo · продолжай наводить';

  @override
  String get scanScanAKryfoQr => 'Сканировать QR Kryfo';

  @override
  String get scanFlash => 'Вспышка';

  @override
  String get scanPointAtAKryfo => 'Наведи на QR Kryfo · ничего не покидает твой телефон';

  @override
  String get scanFromGallery => 'Выбрать из галереи';

  @override
  String get scanChoosePicture => 'Выбрать изображение';

  @override
  String get scanQrFound => 'QR-код найден';

  @override
  String get scanPictureNoCode => 'На этом изображении нет QR-кода. Попробуй другое';

  @override
  String get scanPictureNotKryfo => 'Это QR-код, но не от Kryfo';

  @override
  String get seenWhatWeCanSee => 'Что мы можем видеть';

  @override
  String get seenEveryMessengerClaimsPrivacy => 'Вот список, по каждому маршруту, включая слабые места. Нажми на строку, чтобы узнать почему.';

  @override
  String get seenHonestAboutTheLast => 'Для последних строк и нужны блокировка приложения, PIN для стирания и зашифрованное хранилище, и никакой инструмент не спасёт, если кто-то держит в руках твой разблокированный телефон. Полная модель угроз — в файле THREAT_MODEL.md в репозитории, составлена по LINDDUN. Код открыт, так что всё это можно проверить самому.';

  @override
  String get seenHonestAboutTheLastDesk => 'Для последних строк и нужны блокировка приложения, PIN для стирания и зашифрованное хранилище, и никакой инструмент не спасёт, если кто-то сидит за твоим разблокированным компьютером. Полная модель угроз — в файле THREAT_MODEL.md в репозитории, составлена по LINDDUN. Код открыт, так что всё это можно проверить самому.';

  @override
  String get seenHidden => 'Скрыто';

  @override
  String get seenNever => 'Никогда';

  @override
  String get seenOnDevice => 'На устройстве';

  @override
  String get seenYours => 'Твой риск';

  @override
  String get seenUnaudited => 'Без аудита';

  @override
  String get seenWhoYouTalkTo => 'С кем ты общаешься';

  @override
  String get seenEachConversationGetsIts => 'У каждого разговора свой адрес, выведенный из обоих ключей. Ретранслятор видит не связанные между собой тайники, а не пару людей. В режиме «Быстрый» наши серверы видят твой IP-адрес на тайниках, которыми ты пользуешься, а если оба собеседника в «Быстром», то и что два IP-адреса делят один тайник.';

  @override
  String get seenWhatYouSay => 'Что ты говоришь';

  @override
  String get seenEndToEndEncrypted => 'Сквозное шифрование на двойном храповике Signal, а поверх — ещё одна упаковка в gift wrap. Мы не можем это прочитать.';

  @override
  String get seenYourIpAddress => 'Твой IP-адрес';

  @override
  String get seenYourContactGraph => 'Твой граф контактов';

  @override
  String get seenKryfoDoesNotScan => 'Kryfo не сканирует твои контакты. Здесь нет номера телефона, который мог бы утечь. В режиме «Быстрый» наши серверы могли бы собрать его часть по тому, какие IP-адреса делят тайники. Они ничего об этом не записывают.';

  @override
  String get seenIntroducer => 'Посредник';

  @override
  String get seenWhenAContactIntroduces => 'Когда контакт знакомит тебя с кем-то, он узнаёт, что вы теперь связаны. Больше никто. Ретранслятор видит шифротекст, а граф не видит ни один сервер.';

  @override
  String get seenTheScamShield => 'Защита от мошенников';

  @override
  String get seenScamShieldRequestsOnly => 'Работает на твоём телефоне по правилам, встроенным в приложение. Без сети, без загрузки списков. Читает только запросы от незнакомцев, никогда то, что тебе присылают контакты или группы.';

  @override
  String get seenScamShieldRequestsOnlyDesk => 'Работает на твоём компьютере по правилам, встроенным в приложение. Без сети, без загрузки списков. Читает только запросы от незнакомцев, никогда то, что тебе присылают контакты или группы.';

  @override
  String get seenBurnerRooms => 'Одноразовые комнаты';

  @override
  String get seenRoomKeys => 'Ключи комнаты';

  @override
  String get seenYouJoinARoom => 'Ты входишь в комнату под ключом, созданным для неё, так что люди внутри не узнают ничего, что пригодилось бы где-то ещё. Кто пришёл позже, не получает историю. Когда срок истекает, ключи, сообщения и медиа уничтожаются.';

  @override
  String get seenLinkPreviews => 'Превью ссылок';

  @override
  String get seenOverTor => 'Через Tor';

  @override
  String get seenAPreviewIsFetched => 'Превью загружает отправитель, через Tor, и оно идёт внутри зашифрованного сообщения. Телефон получателя ничего не запрашивает. Сайт узнаёт лишь то, что кто-то через Tor запросил страницу, и больше ничего. Картинки никогда не загружаются, а ссылка от незнакомца остаётся простым текстом.';

  @override
  String get seenAPreviewIsFetchedDesk => 'Превью загружает отправитель, через Tor, и оно идёт внутри зашифрованного сообщения. Устройство получателя ничего не запрашивает. Сайт узнаёт лишь то, что кто-то через Tor запросил страницу, и больше ничего. Картинки никогда не загружаются, а ссылка от незнакомца остаётся простым текстом.';

  @override
  String get seenASeizedUnlockedPhone => 'Изъятый разблокированный телефон';

  @override
  String get seenASeizedUnlockedPhoneDesk => 'Изъятый разблокированный компьютер';

  @override
  String get seenIfSomeoneHoldsYour => 'Если кто-то держит в руках твой разблокированный телефон, он прочитает твои сообщения. Блокировка приложения, PIN для стирания и зашифрованное хранилище помогают до этого момента, а не после.';

  @override
  String get seenIfSomeoneHoldsYourDesk => 'Если кто-то сидит за твоим разблокированным компьютером, он прочитает твои сообщения. Блокировка приложения, PIN для стирания и зашифрованное хранилище помогают до этого момента, а не после.';

  @override
  String get seenTheCryptoItself => 'Сама криптография';

  @override
  String get seenTheRatchetAndStorage => 'Храповик и слой хранения — стандартные. Слой, который их соединяет, — наш, и никто независимый его не проверял. Это альфа-версия.';

  @override
  String get seenFast => 'Быстрый';

  @override
  String get settingsWipeKryfo => 'Стереть Kryfo?';

  @override
  String get settingsIdentityMessagesContactsAnd => 'Профиль, сообщения, контакты и настройки на этом телефоне. Исчезнут навсегда, если у тебя нет резервной копии.';

  @override
  String get settingsIdentityMessagesContactsAndDesk => 'Профиль, сообщения, контакты и настройки на этом компьютере. Исчезнут навсегда, если у тебя нет резервной копии.';

  @override
  String get commonContinue => 'Продолжить';

  @override
  String settingsTypeWipeToConfirm(Object word) {
    return 'Введи «$word» для подтверждения';
  }

  @override
  String get settingsTheLastStepNothing => 'Последний шаг. После него не останется ничего.';

  @override
  String get settingsWipeWord => 'стереть';

  @override
  String get settingsWipeKryfo2 => 'Стереть Kryfo';

  @override
  String get settingsYourProtections => 'Твоя защита';

  @override
  String get settingsTorRouting => 'Маршрутизация Tor';

  @override
  String get settingsOffFastMode => 'Выкл. · быстрый режим';

  @override
  String get settingsAppLock => 'Блокировка';

  @override
  String get settingsCoverTraffic => 'Лёгкий маскирующий трафик';

  @override
  String get settingsCoverTrafficLine => 'Отправляет небольшие пустые сообщения в ваш собственный почтовый ящик, пока вы пользуетесь Kryfo.';

  @override
  String get settingsBlockedByAndroid => 'Заблокировано Android';

  @override
  String get settingsSpeedPrivacy => 'Скорость и приватность';

  @override
  String get settingsFast => 'Быстрый';

  @override
  String get settingsOnion3Hops => 'Onion · 3 узла';

  @override
  String settingsPreviewHidden(Object deliveryModeName) {
    return '$deliveryModeName · превью скрыто';
  }

  @override
  String settingsPreviewShown(Object deliveryModeName) {
    return '$deliveryModeName · превью видно';
  }

  @override
  String get settingsRunInBackground => 'Работа в фоне';

  @override
  String get settingsSoMessagesArrive => 'Чтобы сообщения доходили';

  @override
  String get settingsTransport => 'Транспорт';

  @override
  String get settingsWhatTheNetworkIs => 'Что происходит в сети';

  @override
  String get settingsBlocked => 'Заблокированные';

  @override
  String get settingsAcceptIntroductions => 'Принимать знакомства';

  @override
  String get settingsFriendsCanIntroduceYou => 'Друзья могут знакомить тебя со своими друзьями';

  @override
  String get settingsScamShield => 'Защита от мошенников';

  @override
  String get settingsScamShieldHint => 'Проверка только на твоём телефоне, ничего не покидает его';

  @override
  String get settingsScamShieldHintDesk => 'Проверка только на твоём компьютере, ничего не покидает его';

  @override
  String get typingNow => 'Печатает';

  @override
  String get recordingVoiceNow => 'Записывает голосовое сообщение';

  @override
  String get recordingVoiceShort => 'Записывает';

  @override
  String get settingsTypingIndicator => 'Индикатор набора';

  @override
  String get settingsTypingIndicatorHint => 'Вы оба видите, когда собеседник печатает или записывает голосовое сообщение. Это идёт к нему напрямую через Tor, никогда через ретранслятор.';

  @override
  String get settingsTypingOnionOnly => 'Доступно в режиме «Приватный»';

  @override
  String get settingsTypingBridgesOff => 'Выключено, пока используются мосты: тот, кто следит за вашим соединением, мог бы сопоставить сигналы набора. Включится само, когда мосты отключены.';

  @override
  String get contactTypingPhoneOnly => 'Набор текста виден только на телефоне.';

  @override
  String get settingsLightTheme => 'Светлая тема';

  @override
  String get settingsSameProtectionBrighter => 'Та же защита, только светлее';

  @override
  String get settingsAppearance => 'Оформление';

  @override
  String get settingsAccentColour => 'Цвет акцента';

  @override
  String get settingsColoursAndWallpaper => 'Цвета и обои';

  @override
  String get settingsAppLock2 => 'Блокировка';

  @override
  String get settingsYourPinAndA => 'Твой PIN-код и дополнительная защита';

  @override
  String get settingsPinWipePin => 'PIN · PIN для стирания';

  @override
  String get settingsBackUpIdentity => 'Резервная копия профиля';

  @override
  String get settingsEncryptedFile => 'Зашифрованный файл';

  @override
  String get settingsRestoreFromBackup => 'Восстановить из копии';

  @override
  String get settingsReplaceCurrent => 'Заменит текущий';

  @override
  String get settingsWhyKryfo => 'Почему Kryfo';

  @override
  String get settingsHowItProtectsYou => 'Как он тебя защищает';

  @override
  String get settingsResetMyInviteLink => 'Сбросить мою ссылку-приглашение';

  @override
  String get settingsOldLinksAndCodes => 'Старые ссылки и коды перестанут работать — для всех';

  @override
  String get settingsResetInviteLink => 'Сбросить ссылку-приглашение?';

  @override
  String get settingsAnyoneWithAnOld => 'Любой, у кого старый код или ссылка, больше не сможет с тобой связаться — ни по одному маршруту. Тем, у кого они есть, но кто ими ещё не воспользовался, понадобится новый от тебя. Контакты, чаты и история останутся.';

  @override
  String get settingsReset => 'Сбросить';

  @override
  String get settingsInviteResetShareThe => 'Приглашение сброшено · поделись новым кодом';

  @override
  String get settingsWhatWeCanSee => 'Что мы можем видеть';

  @override
  String get settingsTheHonestList => 'Честный список';

  @override
  String get settingsVersion => 'Версия';

  @override
  String get settingsReportAnIssue => 'Сообщить о проблеме';

  @override
  String get settingsReportInKryfo => 'Написать в Kryfo';

  @override
  String get settingsReportInKryfoSub => 'Чат с Marios. Можно писать анонимно.';

  @override
  String get settingsReportByEmail => 'Отправить письмо';

  @override
  String get settingsReportByEmailSub => 'gnosiworks@proton.me, из почтового приложения';

  @override
  String get settingsBugOrSecurityFlaw => 'Ошибка или уязвимость';

  @override
  String get settingsOpenSource => 'Открытый код';

  @override
  String get settingsLinkCopied => 'Ссылка скопирована';

  @override
  String get settingsTheOfflineMapIn => 'Офлайн-карта в «Инструментах» нарисована по данным Natural Earth (общественное достояние). Названия городов — из GeoNames, geonames.org, по лицензии CC BY 4.0.';

  @override
  String get settingsNotIndependentlyAuditedPre => 'Независимого аудита не было. Альфа-версия — годится для тестов, но пока не для случаев, когда на кону многое.';

  @override
  String get settingsFollowTitle => 'Следить за GnosiWorks (разработчик)';

  @override
  String get settingsFollowBrowserNote => 'Откроется в браузере, вне Kryfo.';

  @override
  String get settingsFollowOpen => 'Открыть';

  @override
  String settingsFollowOn(Object name) {
    return 'Следить в $name, вне Kryfo';
  }

  @override
  String get settingsDangerZone => 'Опасная зона';

  @override
  String get settingsWipeKryfoFromThis => 'Стереть Kryfo с этого телефона';

  @override
  String get settingsWipeKryfoFromThisDesk => 'Стереть Kryfo с этого компьютера';

  @override
  String get toolsMoreTools => 'Ещё инструменты';

  @override
  String get toolsMakeAPrivateQr => 'Сделать приватный QR-код';

  @override
  String get toolsLinksWiFiContacts => 'Ссылки, Wi-Fi, контакты и не только. Без интернета';

  @override
  String get toolsLockAFile => 'Запереть файл';

  @override
  String get toolsWithAPasswordOpens => 'Паролем. Открывается где угодно через age';

  @override
  String get toolsOpenALockedFile => 'Открыть запертый файл';

  @override
  String get toolsAnyAgeFileSomeone => 'Любой файл .age, который тебе прислали';

  @override
  String get toolsWorksOfflineNoContacts => 'Работает офлайн · контакты не нужны';

  @override
  String get toolsUsefulFrom => 'Полезно';

  @override
  String get toolsTheFirstMinute => 'с первой минуты.';

  @override
  String get toolsEverythingHereHappensOn => 'Всё здесь происходит на этом телефоне. Ничего не загружается, и никому больше не нужно быть в Kryfo.';

  @override
  String get toolsEverythingHereHappensOnDesk => 'Всё здесь происходит на этом компьютере. Ничего не загружается, и никому больше не нужно быть в Kryfo.';

  @override
  String get toolsPhotoCleaner => 'Очистка фото';

  @override
  String get toolsRemovesHiddenInfo => 'Удаляет скрытые данные (метаданные): место, время и модель телефона';

  @override
  String get toolsPickAPhotoAnd => 'Выбери фото или видео, чтобы увидеть, что оно выдаёт, а потом убери всё одним нажатием. Можно и поделиться им с Kryfo из галереи.';

  @override
  String get toolsPickAPhotoAndDesk => 'Выбери фото или видео, чтобы увидеть, что оно выдаёт, а потом убери всё одним щелчком. Его можно и перетащить сюда или вставить.';

  @override
  String get toolsPickAPhoto => 'Выбрать фото';

  @override
  String get toolsVideo => 'Видео';

  @override
  String get transportTransport => 'Транспорт';

  @override
  String get transportNothingHereLeavesThe => 'Ничто отсюда не покидает телефон. Это то же состояние, по которому движок решает, что делать.';

  @override
  String get transportNothingHereLeavesTheDesk => 'Ничто отсюда не покидает компьютер. Это то же состояние, по которому движок решает, что делать.';

  @override
  String get transportStayingAlive => 'Держит связь';

  @override
  String get transportCanSend => 'Может отправлять';

  @override
  String get commonYes => 'Да';

  @override
  String get transportNotYet => 'Пока нет';

  @override
  String get transportOnline => 'В сети';

  @override
  String get transportOffline => 'Не в сети';

  @override
  String get transportQueuedToSend => 'В очереди на отправку';

  @override
  String get transportOnionPublished => 'Onion опубликован';

  @override
  String transportYes(Object uploads) {
    return 'Да ($uploads)';
  }

  @override
  String transportTryingS(Object pubFor) {
    return 'Пробуем $pubFor с';
  }

  @override
  String transportBenchedS(Object r) {
    return 'На паузе $r с';
  }

  @override
  String transportFails(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString сбоя',
      many: '$countString сбоев',
      few: '$countString сбоя',
      one: '$countString сбой',
    );
    return '$_temp0';
  }

  @override
  String get transportOk => 'ОК';

  @override
  String get transportRelaySubscriptions => 'Подписки на ретрансляторах';

  @override
  String get transportLastSent => 'Последняя отправка';

  @override
  String get transportNever => 'Никогда';

  @override
  String transportSAgo(Object sx) {
    return '$sx с назад';
  }

  @override
  String get transportLastReceived => 'Последнее получение';

  @override
  String transportSAgo2(Object rx) {
    return '$rx с назад';
  }

  @override
  String get transportWithNoContactsThe => 'Без контактов приложение не подписывается ни на один адрес ретранслятора, поэтому до тебя не дойдёт ни одно сообщение. Отсканируй кого-нибудь, чтобы это исправить.';

  @override
  String get transportWithNoContactsTheDesk => 'Без контактов приложение не подписывается ни на один адрес ретранслятора, поэтому до тебя не дойдёт ни одно сообщение. Добавь кого-нибудь, чтобы это исправить.';

  @override
  String get transportSendAnythingWaitingNow => 'Отправить всё, что ждёт, сейчас';

  @override
  String get transportSending => 'Отправляем…';

  @override
  String get transportNothingLeftWaiting => 'Больше ничего не ждёт';

  @override
  String transportStillWaiting(Object count) {
    return 'Ещё ждёт: $count';
  }

  @override
  String get transportOff => 'Выкл.';

  @override
  String get transportStarting => 'Запуск';

  @override
  String get transportBootstrapped => 'Загрузился';

  @override
  String get transportPublishingAddress => 'Публикуем адрес';

  @override
  String get transportReachable => 'Доступен';

  @override
  String get transportOurRelayOnion => 'Наш ретранслятор (onion)';

  @override
  String get transportNever2 => 'никогда';

  @override
  String get transportJustNow => 'Только что';

  @override
  String transportMAgo(Object inMinutes) {
    return '$inMinutes мин назад';
  }

  @override
  String transportHAgo(Object inHours) {
    return '$inHours ч назад';
  }

  @override
  String transportDAgo(Object inDays) {
    return '$inDays д назад';
  }

  @override
  String transportM(Object inMinutes) {
    return '$inMinutes мин';
  }

  @override
  String transportHM(Object inHours, Object d) {
    return '$inHours ч $d мин';
  }

  @override
  String transportD(Object inDays) {
    return '$inDays д';
  }

  @override
  String transportMb(Object b) {
    return '$b МБ';
  }

  @override
  String get transportYesCheckedJustNow => 'Да · проверено только что';

  @override
  String transportNoLast(Object ago) {
    return 'Нет · посл. $ago';
  }

  @override
  String get transportLastMessageIn => 'Последнее входящее';

  @override
  String get transportBatteryExemption => 'Исключение для батареи';

  @override
  String get transportUnknown => 'Неизвестно';

  @override
  String get transportExempt => 'В исключениях';

  @override
  String get transportNotExemptTapTo => 'Нет исключения · исправить';

  @override
  String get transportProcessUp => 'Процесс работает';

  @override
  String get transportLastStop => 'Последняя остановка';

  @override
  String get transportStopKilled => 'Принудительно завершён системой';

  @override
  String get transportStopLowMemory => 'Мало памяти';

  @override
  String get transportStopCrashed => 'Сбой';

  @override
  String get transportStopNotResponding => 'Не отвечал';

  @override
  String get transportStopByYou => 'Остановлен вами';

  @override
  String get transportStopByPhone => 'Остановлен телефоном';

  @override
  String get transportStopBySecurityApp => 'Остановлен приложением безопасности';

  @override
  String get transportStopUpdated => 'Обновлён';

  @override
  String get transportStopBySystem => 'Остановлен системой';

  @override
  String get transportStopTooMuch => 'Слишком много ресурсов';

  @override
  String get transportStopPermission => 'Разрешение изменено';

  @override
  String get transportStopClosedItself => 'Закрылся сам';

  @override
  String get transportStopOther => 'Остановлен';

  @override
  String transportEngine(Object mb, Object mb2) {
    return '$mb · движок $mb2';
  }

  @override
  String get transportLastRelayArrival => 'Последнее с ретранслятора';

  @override
  String get transportLastCheckIn => 'Последняя проверка';

  @override
  String get transportNoneYet => 'Пока нет';

  @override
  String get transportLastTorReconnect => 'Последнее переподключение Tor';

  @override
  String get transportCatchUpByRelay => 'Догрузка через ретранслятор';

  @override
  String get transportControlPort => 'Порт управления';

  @override
  String get transportReconnects => 'Переподключения';

  @override
  String get transportWhyNetwork => 'Смена сети';

  @override
  String get transportWhyHand => 'Вручную';

  @override
  String get transportWhyRelays => 'Ни один ретранслятор не ответил';

  @override
  String get transportWhyStall => 'Запуск застрял';

  @override
  String get transportWhyTorOff => 'Tor был выключен';

  @override
  String get transportWhyDialer => '3 минуты без ретрансляторов';

  @override
  String get transportWhyOnion => 'Снова на Onion';

  @override
  String get transportWhyBridges => 'Смена мостов';

  @override
  String get transportWhyAuto => 'Авто';

  @override
  String get transportWhyOffline => 'Нет сети';

  @override
  String get transportWhyCircuits => 'Новые цепочки';

  @override
  String get transportWhyOther => 'Другое';

  @override
  String transportDialsTimeouts(int dials, int timeouts) {
    final intl.NumberFormat dialsNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String dialsString = dialsNumberFormat.format(dials);
    final intl.NumberFormat timeoutsNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String timeoutsString = timeoutsNumberFormat.format(timeouts);

    String _temp0 = intl.Intl.pluralLogic(
      dials,
      locale: localeName,
      other: '$dialsString попытки',
      many: '$dialsString попыток',
      few: '$dialsString попытки',
      one: '$dialsString попытка',
    );
    String _temp1 = intl.Intl.pluralLogic(
      timeouts,
      locale: localeName,
      other: '$timeoutsString тайм-аута',
      many: '$timeoutsString тайм-аутов',
      few: '$timeoutsString тайм-аута',
      one: '$timeoutsString тайм-аут',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get transportJobRuns => 'Запуски задачи';

  @override
  String transportLast(Object jobRuns, Object ago) {
    return '$jobRuns · последний $ago';
  }

  @override
  String get transportQuietStretches => 'Периоды тишины';

  @override
  String get transportNone => 'Нет';

  @override
  String get transportClearThisRecord => 'Очистить эту запись';

  @override
  String get transportNothingYetThisProcess => 'Пока ничего в этом процессе';

  @override
  String transportM2(Object mins) {
    return '$mins мин';
  }

  @override
  String transportHM2(Object mins, Object mins2) {
    return '$mins ч $mins2 мин';
  }

  @override
  String transportTo(Object t, Object t2) {
    return 'с $t до $t2';
  }

  @override
  String vouchersVouchedBy(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString рекомендации',
      many: '$countString рекомендаций',
      few: '$countString рекомендации',
      one: '$countString рекомендация',
    );
    return '$_temp0';
  }

  @override
  String get wallpaperAtmosphere => 'Атмосфера';

  @override
  String get wallpaperJustForYouThey => 'Только для тебя. Собеседник видит свои.';

  @override
  String get wallpaperYourPhoto => 'Твоё фото';

  @override
  String get wallpaperDefault => 'По умолчанию';

  @override
  String get wallpaperDim => 'Затемнить обои';

  @override
  String get wallpaperNotSet => 'Обои не установлены. Попробуй ещё раз.';

  @override
  String get wallpaperFromYourPhotos => 'Из галереи';

  @override
  String get wallpaperKeepIt => 'Оставить';

  @override
  String get whyKryfoWhyKryfo => 'Почему Kryfo';

  @override
  String get whyKryfoKryfoKreeFoGreek => 'Kryfo · КРИ-фо · по-гречески «скрытый».\nТихое место для разговоров, устроенное так, чтобы никто не подглядывал.';

  @override
  String get whyKryfoRoutedThroughTor => 'Маршрут через Tor';

  @override
  String get whyKryfoByDefaultEveryMessage => 'По умолчанию каждое сообщение идёт через Tor — цепочку ретрансляторов. Никто — ни мы, ни твоя сеть — не может видеть, с кем ты общаешься и где находишься.';

  @override
  String get whyKryfoEndToEndEncrypted => 'Сквозное шифрование';

  @override
  String get whyKryfoMessagesAreSealedWith => 'Сообщения зашифрованы ключами, которые есть только у тебя и твоего собеседника. Мы не можем их прочитать.';

  @override
  String get whyKryfoNoServersHoldingYour => 'Никаких серверов с твоей жизнью';

  @override
  String get whyKryfoNoAccountNoPhone => 'Ни аккаунта, ни номера телефона, ни центрального сервера, хранящего твои чаты. Они живут на этом телефоне, в зашифрованном виде.';

  @override
  String get whyKryfoNoAccountNoPhoneDesk => 'Ни аккаунта, ни номера телефона, ни центрального сервера, хранящего твои чаты. Они живут на этом компьютере, в зашифрованном виде.';

  @override
  String get whyKryfoNothingLeaks => 'Ничего не утекает';

  @override
  String get whyKryfoNoReceiptsTyping => 'Никаких отметок о прочтении, список контактов никуда не загружается. То, что вы печатаете, видит только тот, кому вы пишете, и только напрямую через Tor, никогда через сервер. Большинство приложений сливают метаданные. Kryfo сделан так, чтобы этого не делать.';

  @override
  String get whyKryfoVerifyItIsReally => 'Убедись, что это тот самый человек';

  @override
  String get whyKryfoCompareASafetyNumber => 'Сверь код безопасности лично или по каналу, которому доверяешь, — так ты будешь знать, что никто не выдаёт себя за твой контакт.';

  @override
  String get whyKryfoTheHonestPart => 'Если честно';

  @override
  String get whyKryfoKryfoIsPreAlpha => 'Kryfo — альфа-версия, и аудита ещё не было. Криптография настоящая, но ни один внешний эксперт её пока не проверял, так что пока не полагайся на него, если от этого зависит твоя безопасность.';

  @override
  String get cleanerLocation => 'Местоположение';

  @override
  String get cleanerAlreadyBlankedByAndroid => 'уже стёрто Android';

  @override
  String get cleanerPhoneModel => 'Модель телефона';

  @override
  String get cleanerTimeTaken => 'Время съёмки';

  @override
  String get cleanerSerialNumber => 'Серийный номер';

  @override
  String get cleanerOwnerName => 'Имя владельца';

  @override
  String get cleanerHiddenThumbnail => 'Скрытая миниатюра';

  @override
  String get cleanerContentCredentials => 'Учётные данные контента';

  @override
  String get cleanerHdrLayer => 'HDR-слой';

  @override
  String get cleanerDataAfterThePicture => 'Данные после картинки';

  @override
  String cleaner1OtherField(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ещё $countString поля',
      many: 'Ещё $countString полей',
      few: 'Ещё $countString поля',
      one: 'Ещё $countString поле',
    );
    return '$_temp0';
  }

  @override
  String get lockWordsFourRandomWordsBeat => 'Четыре случайных слова лучше одного хитрого.';

  @override
  String lockWordsTooShortAtLeast(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Слишком коротко. Минимум $countString символа.',
      many: 'Слишком коротко. Минимум $countString символов.',
      few: 'Слишком коротко. Минимум $countString символа.',
      one: 'Слишком коротко. Минимум $countString символ.',
    );
    return '$_temp0';
  }

  @override
  String get lockWordsWeakWhoeverGetsThe => 'Слабый. Тот, к кому попадёт файл, может подбирать пароль с любой скоростью.';

  @override
  String get lockWordsFairLongerIsStronger => 'Средний. Чем длиннее, тем надёжнее.';

  @override
  String get lockWordsStrongFourRandomWords => 'Надёжный. Четыре случайных слова лучше одного хитрого.';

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
      many: '$countString метров',
      few: '$countString метра',
      one: '$countString метр',
    );
    return '$_temp0';
  }

  @override
  String get photoStoryFarFromAnyTown => 'Далеко от городов';

  @override
  String photoStoryNear(Object where) {
    return 'Рядом: $where';
  }

  @override
  String photoStoryAboutKmFrom(Object near, Object where) {
    return '$where, примерно в $near км';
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
  String get photoStoryNotAKindKryfo => 'Kryfo не умеет читать такие файлы.';

  @override
  String get photoStorySoItWillNot => 'Поэтому гадать не будет.';

  @override
  String get photoStoryThisFileIsDamaged => 'Этот файл повреждён или обрезан.';

  @override
  String get photoStoryKryfoCouldNotRead => 'Kryfo не удалось дочитать его до конца.';

  @override
  String get photoStoryWhereItWasRecorded => 'Где сделана запись';

  @override
  String get photoStoryWhereItWasTaken => 'Где сделано фото';

  @override
  String photoStoryLocation(Object coordsLine) {
    return 'Местоположение: $coordsLine';
  }

  @override
  String photoStoryHeightAboveTheSea(Object fix) {
    return 'Высота над уровнем моря: $fix м';
  }

  @override
  String get photoStoryLocationHiddenByAndroid => 'Местоположение скрыто Android';

  @override
  String get photoStoryAndroidBlanksItWhen => 'Android стирает его, когда фото выбирают таким способом. Если поделиться фото с Kryfo из галереи, оно часто сохраняется. В фото в галерее оно ещё может быть.';

  @override
  String get photoStoryLocationBlankedByAndroid => 'Местоположение: стёрто Android до того, как Kryfo его увидел';

  @override
  String photoStoryF(Object r) {
    return 'f/$r';
  }

  @override
  String get photoStoryWhatTookIt => 'Чем снято';

  @override
  String photoStoryPhoneOrCamera(Object phone) {
    return 'Телефон или камера: $phone';
  }

  @override
  String get photoStoryWhenItWasRecorded => 'Когда сделана запись';

  @override
  String get photoStoryToTheSecondWith => 'До секунды, с часовым поясом';

  @override
  String get photoStoryToTheSecond => 'До секунды';

  @override
  String photoStoryTime(Object dateFormat) {
    return 'Время: $dateFormat';
  }

  @override
  String get photoStoryLens => 'Объектив';

  @override
  String photoStoryLens2(Object lens) {
    return 'Объектив: $lens';
  }

  @override
  String get photoStorySoftware => 'Программа';

  @override
  String photoStorySoftware2(Object software) {
    return 'Программа: $software';
  }

  @override
  String get photoStorySerialNumber => 'Серийный номер';

  @override
  String photoStorySerialNumber2(Object serial) {
    return 'Серийный номер: $serial';
  }

  @override
  String get photoStoryOwnerName => 'Имя владельца';

  @override
  String photoStoryOwner(Object r) {
    return 'Владелец: $r';
  }

  @override
  String get photoStoryHiddenThumbnail => 'Скрытая миниатюра';

  @override
  String get photoStoryASmallCopyOf => 'Маленькая копия картинки внутри файла. По ней видно, что было обрезано';

  @override
  String get photoStoryMakerNotes => 'Заметки производителя';

  @override
  String get photoStoryMakerNotesABlock => 'Заметки производителя: блок, который может прочитать только производитель';

  @override
  String get photoStoryEditingHistory => 'История правок';

  @override
  String get photoStoryXmpEditingHistoryAnd => 'XMP: история правок и теги';

  @override
  String get photoStoryCaptions => 'Подписи';

  @override
  String get photoStoryIptcCaptionsAndCredits => 'IPTC: подписи и авторство';

  @override
  String get photoStoryComment => 'Комментарий';

  @override
  String get photoStoryAWrittenComment => 'Текстовый комментарий';

  @override
  String get photoStoryContentCredentials => 'Учётные данные контента';

  @override
  String get photoStorySecondPicture => 'Вторая картинка';

  @override
  String get photoStoryASecondPictureInside => 'Вторая картинка внутри файла';

  @override
  String get photoStoryMotionVideo => 'Видео движения';

  @override
  String get photoStoryAShortVideoInside => 'Короткое видео внутри файла';

  @override
  String get photoStorySaveTime => 'Время сохранения';

  @override
  String get photoStoryTheTimeItWas => 'Когда файл сохранили в последний раз';

  @override
  String get photoStoryTimeStamps => 'Метки времени';

  @override
  String get photoStoryCreationTimeStamps => 'Метки времени создания';

  @override
  String get photoStoryDataAfterThePicture => 'Данные после картинки';

  @override
  String photoStoryDataAfterTheEnd(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Данные после конца картинки: $countString байта',
      many: 'Данные после конца картинки: $countString байт',
      few: 'Данные после конца картинки: $countString байта',
      one: 'Данные после конца картинки: $countString байт',
    );
    return '$_temp0';
  }

  @override
  String photoStoryTextField(Object k) {
    return 'Текстовое поле: $k';
  }

  @override
  String photoStoryVideoTag(Object k) {
    return 'Тег видео: $k';
  }

  @override
  String photoStoryAlso(Object k) {
    return 'Ещё: $k';
  }

  @override
  String photoStoryCameraSettingsFlashFocus(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString настройки камеры (вспышка, фокус, экспозиция)',
      many: '$countString настроек камеры (вспышка, фокус, экспозиция)',
      few: '$countString настройки камеры (вспышка, фокус, экспозиция)',
      one: '$countString настройка камеры (вспышка, фокус, экспозиция)',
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
      other: 'Ещё $countString поля',
      many: 'Ещё $countString полей',
      few: 'Ещё $countString поля',
      one: 'Ещё $countString поле',
    );
    return '$_temp0';
  }

  @override
  String get photoStoryCameraSettings => 'Настройки камеры';

  @override
  String photoStoryAccurateToAbout(Object metres) {
    return 'Точность: примерно $metres.';
  }

  @override
  String get photoStoryEnoughToFindThe => 'Хватит, чтобы найти дверь.';

  @override
  String get photoStoryEnoughToFindTheStreet => 'Хватит, чтобы найти улицу.';

  @override
  String get photoStoryEnoughToFindTheArea => 'Хватит, чтобы найти район.';

  @override
  String get photoStoryItKnowsWhereYou => 'Оно знает твоё местоположение.';

  @override
  String get photoStoryDownToTheBuilding => 'С точностью до здания.';

  @override
  String get photoStoryAndroidHidTheLocation => 'Android скрыл местоположение.';

  @override
  String get photoStoryTheOriginalMayStill => 'В оригинале оно ещё может быть.';

  @override
  String get photoStoryNoLocationInThis => 'Местоположения здесь нет.';

  @override
  String get photoStoryItStillSaysPlenty => 'Но и так говорит немало.';

  @override
  String get photoStoryThisOneKnowsNothing => 'Это фото ничего не знает.';

  @override
  String get photoStoryNothingToRemove => 'Удалять нечего.';

  @override
  String get qrPayloadOpensALink => 'ОТКРЫВАЕТ ССЫЛКУ';

  @override
  String qrPayloadOpens(Object host) {
    return 'ОТКРЫВАЕТ $host';
  }

  @override
  String get qrPayloadShowsANote => 'ПОКАЗЫВАЕТ ЗАМЕТКУ';

  @override
  String get qrPayloadScanToJoin => 'ПОДКЛЮЧАЕТ К СЕТИ';

  @override
  String qrPayloadScanToJoin2(Object oneLine) {
    return 'ПОДКЛЮЧАЕТ К СЕТИ · $oneLine';
  }

  @override
  String get qrPayloadANetworkNameIs => 'Имя сети — не больше 32 символов.';

  @override
  String get qrPayloadAWiFiPassword => 'Пароль Wi-Fi — не меньше 8 символов.';

  @override
  String get qrPayloadSavesAContact => 'СОХРАНЯЕТ КОНТАКТ';

  @override
  String get qrPayloadWritesAnEmail => 'ПИШЕТ ПИСЬМО';

  @override
  String get qrPayloadThatDoesNotLook => 'Это не похоже на адрес почты.';

  @override
  String get qrPayloadCallsANumber => 'ЗВОНИТ НА НОМЕР';

  @override
  String get qrPayloadWritesAText => 'ПИШЕТ SMS';

  @override
  String get qrPayloadOpensAMap => 'ОТКРЫВАЕТ КАРТУ';

  @override
  String get qrPayloadLatitudeRunsFrom90 => 'Широта — от -90 до 90, долгота — от -180 до 180.';

  @override
  String get qrPayloadPayThisAddress => 'ОПЛАТА НА ЭТОТ АДРЕС';

  @override
  String get qrPayloadABitcoinAddressIs => 'Адрес bitcoin состоит только из букв и цифр.';

  @override
  String get qrPayloadTheAmountIsIn => 'Сумма в BTC, не больше 8 знаков после запятой.';

  @override
  String vouchTextAnd(Object names, Object names2) {
    return '$names и $names2';
  }

  @override
  String vouchTextAndOtherYouKnow(Object names, Object names2, int rest) {
    final intl.NumberFormat restNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String restString = restNumberFormat.format(rest);

    String _temp0 = intl.Intl.pluralLogic(
      rest,
      locale: localeName,
      other: '$restString знакомого',
      many: '$restString знакомых',
      few: '$restString знакомых',
      one: '$restString знакомый',
    );
    return '$names, $names2 и ещё $_temp0';
  }

  @override
  String vouchTextVouchedBy(Object vouchNames) {
    return 'Рекомендовали: $vouchNames';
  }

  @override
  String vouchTextIntroducedBy(Object vouchNames) {
    return 'Вас познакомили: $vouchNames';
  }

  @override
  String vouchTextThisSharesSAddress(Object a, Object b) {
    return 'Это передаст адрес контакта $a контакту $b';
  }

  @override
  String get bootFailedKryfoCouldNotStart => 'Kryfo не запустился';

  @override
  String get bootFailedThisIsAFault => 'Это сбой на этом устройстве, а не в сети. Tor тут ни при чём.';

  @override
  String get bootFailedKeysDidNotAnswer => 'Хранилище ключей телефона перестало отвечать. Обычно помогает закрыть и снова открыть Kryfo.';

  @override
  String get bootFailedKeysDidNotAnswerDesk => 'Хранилище ключей этого компьютера перестало отвечать. Обычно помогает закрыть и снова открыть Kryfo.';

  @override
  String get bootFailedCloseAndReopen => 'Закрыть и снова открыть Kryfo';

  @override
  String get bootFailedStillStuck => 'Если повторная попытка не помогает';

  @override
  String get bootFailedRestoreBackup => 'Восстановить из копии';

  @override
  String get bootFailedStartFresh => 'Начать заново';

  @override
  String get bootFailedStartFreshTitle => 'Начать заново?';

  @override
  String get bootFailedStartFreshLine => 'Это сотрёт всё, что Kryfo хранит на этом телефоне: чаты, контакты, медиа, скрытые чаты и твои три слова. Файл резервной копии, сохранённый в другом месте, не пострадает.';

  @override
  String get bootFailedStartFreshLineDesk => 'Это сотрёт всё, что Kryfo хранит на этом компьютере: чаты, контакты, медиа, скрытые чаты и твои три слова. Файл резервной копии, сохранённый в другом месте, не пострадает.';

  @override
  String get bootFailedStartFreshNext => 'Продолжить';

  @override
  String get bootFailedStartFreshSure => 'Стереть всё на этом телефоне?';

  @override
  String get bootFailedStartFreshSureDesk => 'Стереть всё на этом компьютере?';

  @override
  String get bootFailedStartFreshSureLine => 'Это нельзя отменить. Kryfo закроется и откроется как после новой установки.';

  @override
  String get bootFailedStartFreshYes => 'Стереть и начать заново';

  @override
  String get kryfoLinkTextThatLinkIsNot => 'Эту ссылку Kryfo прочитать не может';

  @override
  String kryfoLinkTextAdd(Object who) {
    return 'Добавить контакт $who?';
  }

  @override
  String kryfoLinkTextThisIsAnInvite(Object who) {
    return 'Это приглашение пообщаться от пользователя $who. Добавляй, только если знаешь, откуда эта ссылка.';
  }

  @override
  String get kryfoLinkTextAddThem => 'Добавить';

  @override
  String get kryfoLinkTextNotNow => 'Не сейчас';

  @override
  String kryfoLinkTextYouAlreadyHave(Object who) {
    return '$who уже есть в твоих чатах';
  }

  @override
  String kryfoLinkTextSomeoneElse(Object who) {
    return 'В твоих чатах под именем $who записан другой человек. Эта ссылка от кого-то ещё. Добавляй, только если знаешь, откуда она.';
  }

  @override
  String kryfoLinkTextJoin(Object roomName) {
    return 'Войти в «$roomName»';
  }

  @override
  String get kryfoLinkTextKryfoLink => 'Ссылка Kryfo';

  @override
  String kryfoLinkTextAdd2(Object who) {
    return 'Добавить: $who';
  }

  @override
  String get kryfoLinkTextBurnerRoom => 'Одноразовая комната';

  @override
  String get kryfoLinkTextThisRoomHasClosed => 'Эта комната закрыта';

  @override
  String kryfoLinkTextClosesIn(Object time) {
    return 'Закроется через $time';
  }

  @override
  String kryfoLinkTextClosesInUpTo(int cap, Object time) {
    final intl.NumberFormat capNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String capString = capNumberFormat.format(cap);

    String _temp0 = intl.Intl.pluralLogic(
      cap,
      locale: localeName,
      other: 'Закроется через $time · до $capString человека',
      many: 'Закроется через $time · до $capString человек',
      few: 'Закроется через $time · до $capString человек',
      one: 'Закроется через $time · до $capString человека',
    );
    return '$_temp0';
  }

  @override
  String get kryfoLinkTextJoin2 => 'Войти';

  @override
  String get kryfoLinkTextYouJoinUnderA => 'Ты входишь под ключом, созданным для этой комнаты. Никто в ней не видит твои три слова.';

  @override
  String get linkStubFetchedOverTorBy => 'Загружено через Tor · твоим устройством';

  @override
  String get linkStubFetchedOverTorByTheirDevice => 'Загружено через Tor · устройством собеседника';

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
  String get mediaBubblesAudioUnavailable => 'Аудио недоступно';

  @override
  String get mediaBubblesHidden => 'Скрыто';

  @override
  String get mediaBubblesPlaying => 'Воспроизводится';

  @override
  String get mediaBubblesSendPhoto => 'Отправить фото';

  @override
  String get mediaBubblesAddACaption => 'Добавь подпись…';

  @override
  String get motionStandby => 'ОЖИДАНИЕ';

  @override
  String get motionConnecting => 'ПОДКЛЮЧЕНИЕ';

  @override
  String get motionBuilding => 'ПОСТРОЕНИЕ';

  @override
  String get motionPublishing => 'ПУБЛИКАЦИЯ';

  @override
  String get motionReady => 'ГОТОВО';

  @override
  String get motionPreparingToConnect => 'Готовимся к подключению';

  @override
  String get motionFindingAPrivatePath => 'Ищем приватный путь';

  @override
  String get motionCarvingThePath => 'Прокладываем путь';

  @override
  String get motionAnnouncingYourArrival => 'Сообщаем о твоём появлении';

  @override
  String get motionYouReAnonymous => 'Ты инкогнито';

  @override
  String get motionReadyToChat => 'Можно общаться';

  @override
  String get motionTorIsStartingIn => 'Tor запускается в фоне. Этот граф загорается по мере того, как складывается подключение.';

  @override
  String get motionMakingAFreshRoute => 'Строим новый маршрут через анонимные ретрансляторы.';

  @override
  String get motionBouncingThroughRelaysSo => 'Прыгаем по ретрансляторам, чтобы никто не смог отследить это до тебя.';

  @override
  String get motionTellingTheNetworkYou => 'Сообщаем сети, что ты онлайн, — не раскрывая, где ты.';

  @override
  String get motionYourIpIsHidden => 'Твой IP скрыт. Связаться с тобой могут только те, у кого есть твой Kryfo.';

  @override
  String get motionAddressFinishing => 'Сообщения уже идут через Tor. Твой личный адрес настраивается в фоне.';

  @override
  String get motionBuilding2 => 'строится';

  @override
  String get motionOpen => 'открыта';

  @override
  String get motionLive => 'активна';

  @override
  String motionCircuit(Object circuit) {
    return 'Цепочка · *$circuit*';
  }

  @override
  String get motionDelivered => 'Доставлено';

  @override
  String get motionSent => 'Отправлено';

  @override
  String get motion1Hop => '1 узел';

  @override
  String get motion3Hops => '3 узла';

  @override
  String get movedStripThisKryfoHasMoved => 'Этот Kryfo переехал на другое устройство. Ничто отправленное отсюда ни до кого не доходит.';

  @override
  String get navBarChats => 'Чаты';

  @override
  String get navBarTools => 'Инструменты';

  @override
  String get navBarSupport => 'Поддержать';

  @override
  String get navBarMe => 'Я';

  @override
  String get pairCodePanelPuttingYourInviteIn => 'Готовим твоё приглашение';

  @override
  String get pairCodePanelYourInviteIsNot => 'Твоё приглашение ещё не готово';

  @override
  String get pairCodePanelWorking => 'Работаем';

  @override
  String get pairCodePanelBurned => 'Этот код сгорел. Создай новый, когда человек будет готов.';

  @override
  String get pairCodePanelCodeCopied => 'Код скопирован';

  @override
  String pairCodePanelBurnsIn(Object mm, Object ss) {
    return 'Сгорит через $mm:$ss';
  }

  @override
  String get pairCodePanelTheyTapAddChoose => 'Собеседник нажимает «Добавить», выбирает код и вводит эти цифры.';

  @override
  String pinsPinnedMessages(Object count) {
    return 'Закреплённые сообщения · $count';
  }

  @override
  String get pinsPinnedMessages2 => 'Закреплённые сообщения';

  @override
  String get pinsPhoto => 'Фото';

  @override
  String get pinsVoiceMessage => 'Голосовое сообщение';

  @override
  String get pinsMessage => 'Сообщение';

  @override
  String pinsToday(Object hm) {
    return 'Сегодня · $hm';
  }

  @override
  String get pinsPinned => 'Закреплено';

  @override
  String pinsOf(Object pinsLength, Object kMaxPins) {
    return '$pinsLength из $kMaxPins';
  }

  @override
  String get pinsNothingPinnedHereYet => 'Здесь пока ничего не закреплено. Удерживай сообщение и выбери «Закрепить» — и оно будет ждать здесь всех в чате.';

  @override
  String get pinsJump => 'Перейти';

  @override
  String get pinsUnpin => 'Открепить';

  @override
  String previewStripFetchedOverTor(Object domainOf) {
    return '$domainOf · загружено через Tor';
  }

  @override
  String get previewStripDropThePreview => 'Убрать превью';

  @override
  String get previewStripAddPreview => 'Добавить превью';

  @override
  String get previewStripFetchingOverTor => 'Загружаем через Tor…';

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
  String get torBootSplashNoShortcutsNoTraces => 'Без компромиссов, без следов';

  @override
  String get torBootSplashTheNetworkThatKeeps => 'Сеть, которая хранит твою приватность, разогревается';

  @override
  String get torBootSplashMadeOnThisPhone => 'Создано на этом телефоне. Ничего никуда не отправляется.';

  @override
  String get torBootSplashMadeOnThisPhoneDesk => 'Создано на этом компьютере. Ничего никуда не отправляется.';

  @override
  String get torBootSplashFirstLaunchTakesA => 'Первый запуск занимает немного времени · только при старте';

  @override
  String get torBootSplashTakingLonger => 'Это занимает больше времени, чем обычно';

  @override
  String get torBootSplashHopEntry => 'Вход';

  @override
  String get torBootSplashHopMiddle => 'Середина';

  @override
  String get torBootSplashHopExit => 'Выход';

  @override
  String get videoBubbleNothingHereOpensThat => 'Здесь это не открыть · открываем «Поделиться»';

  @override
  String videoBubbleMb(Object b) {
    return '$b МБ';
  }

  @override
  String videoBubbleKb(Object b) {
    return '$b КБ';
  }

  @override
  String get videoBubbleVideo => 'Видео';

  @override
  String get notificationsChannelName => 'Сообщения';

  @override
  String get cameraClose => 'Закрыть';

  @override
  String get cameraFlash => 'Вспышка';

  @override
  String get cameraPhoto => 'Фото';

  @override
  String get cameraVideo => 'Видео';

  @override
  String get cameraRetake => 'Переснять';

  @override
  String get seenIntroductions => 'Знакомства';

  @override
  String get donateAddress => 'Адрес';

  @override
  String get donateCopy => 'Копировать';

  @override
  String get donateDone => 'Готово';

  @override
  String get donateTierSupporter => 'Сторонник';

  @override
  String get donateTierPatron => 'Меценат';

  @override
  String get donateTierGuardian => 'Хранитель';

  @override
  String get chatBlock => 'Заблокировать';

  @override
  String get chatDecline => 'Отклонить';

  @override
  String get chatAccept => 'Принять';

  @override
  String get bridgesConnecting => 'Подключение';

  @override
  String get restoreMade => 'Создана';

  @override
  String get restoreContacts => 'Контакты';

  @override
  String get restoreMessages => 'Сообщения';

  @override
  String get restoreAttachments => 'Вложения';

  @override
  String get restoreHiddenChats => 'Скрытые чаты';

  @override
  String get restoreHiddenFollow => 'Скрытые чаты, с новым PIN-кодом скрытых чатов, который ты выберешь в конце.';

  @override
  String get restoreChooseHiddenPin => 'В этой копии есть скрытые чаты. Выбери для них PIN-код скрытых чатов.';

  @override
  String get restoreHiddenLockFirst => 'Скрытым чатам нужна блокировка, поэтому сначала у Kryfo будет свой PIN-код.';

  @override
  String get profileIdentity => 'Профиль';

  @override
  String get avatarPickerShape => 'Форма';

  @override
  String get avatarPickerColour => 'Цвет';

  @override
  String get avatarPickerTurn => 'Поворот';

  @override
  String avatarPickerOption(String what, int n, int count) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String nString = nNumberFormat.format(n);
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$what, $nString из $countString';
  }

  @override
  String get avatarPickerYourInitial => 'Твой инициал';

  @override
  String get transportStatus => 'Статус';

  @override
  String get transportBootstrap => 'Загрузка';

  @override
  String get transportNetwork => 'Сеть';

  @override
  String get transportConnectivity => 'Связность';

  @override
  String get transportRelays => 'Ретрансляторы';

  @override
  String get transportTraffic => 'Трафик';

  @override
  String get transportContacts => 'Контакты';

  @override
  String get transportKnown => 'Известно';

  @override
  String get transportListening => 'Слушает';

  @override
  String get transportMemory => 'Память';

  @override
  String get settingsConnected => 'Подключено';

  @override
  String get settingsOn => 'Вкл.';

  @override
  String get settingsOff => 'Выкл.';

  @override
  String get settingsPaused => 'Пауза';

  @override
  String get settingsCoverFast => 'Пауза в быстром режиме';

  @override
  String get settingsCoverAlwaysOn => 'Нужен режим «Всегда на связи»';

  @override
  String get settingsCoverSaver => 'Пауза при экономии трафика';

  @override
  String get settingsCoverPush => 'Пауза на время после push';

  @override
  String get settingsCoverOffline => 'Пауза без сети';

  @override
  String get settingsCoverStarting => 'Старт…';

  @override
  String get settingsCoverStartingLine => 'Ждём готовности наших серверов';

  @override
  String get coverInfoLabel => 'О лёгком маскирующем трафике';

  @override
  String get coverInfoBody => 'Отправляет небольшие пустые сообщения в ваш собственный почтовый ящик, пока вы пользуетесь Kryfo, чтобы ваши настоящие сообщения было труднее заметить.';

  @override
  String get coverInfoRunsWhen => 'Работает, когда:';

  @override
  String get coverInfoPrivate => 'Включён приватный режим';

  @override
  String get coverInfoSaverOff => 'Экономия трафика выключена';

  @override
  String get coverInfoOpen => 'Kryfo открыт (или в трее на ПК)';

  @override
  String get coverInfoGotIt => 'Понятно';

  @override
  String get coverInfoMet => 'Да';

  @override
  String get coverInfoNotMet => 'Сейчас нет';

  @override
  String get settingsNotifications => 'Уведомления';

  @override
  String get settingsPrivacy => 'Приватность';

  @override
  String get settingsSecurity => 'Безопасность';

  @override
  String get settingsBackup => 'Резервная копия';

  @override
  String get settingsProtectBackup => 'Резервная копия';

  @override
  String get settingsBackupNotYet => 'Пока нет';

  @override
  String get settingsBackupToday => 'Сегодня';

  @override
  String get settingsBackupYesterday => 'Вчера';

  @override
  String settingsBackupDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дня назад',
      many: '$count дней назад',
      few: '$count дня назад',
      one: '$count день назад',
    );
    return '$_temp0';
  }

  @override
  String get settingsVoice => 'Голос';

  @override
  String get settingsAbout => 'О приложении';

  @override
  String get wallpaperGradients => 'Градиенты';

  @override
  String get wallpaperPatterns => 'Узоры';

  @override
  String get wallpaperMoods => 'Настроения';

  @override
  String get confirmSheetKeep => 'Оставить';

  @override
  String get confirmSheetSave => 'Сохранить';

  @override
  String get confirmSheetCancel => 'Отмена';

  @override
  String get bridgesFoundAVolunteer => 'Волонтёр найден, подключаемся';

  @override
  String get bridgesScanABridgeCode => 'Сканировать код моста';

  @override
  String get settingsBridgesForNetworksThat => 'Мосты для сетей, блокирующих Tor';

  @override
  String get bridgesCouldNotReachTheTor => 'Не удалось связаться с проектом Tor';

  @override
  String get torBootSplashConnect => 'Подключиться';

  @override
  String get bridgesOffline => 'Не в сети';

  @override
  String get bridgesNothingGotThrough => 'Пробиться не удалось';

  @override
  String get bridgesPasteABridge => 'Вставить мост';

  @override
  String get bridgesKryfoCanAskThe => 'Kryfo может попросить у проекта Tor мост, чтобы обойти блокировку.';

  @override
  String get bridgesNotNeededRightNow => 'Сейчас не нужно';

  @override
  String get bridgesBuiltInBridges => 'Встроенные мосты';

  @override
  String get bridgesKryfoCanGetAround => 'Kryfo теперь умеет обходить блокировки Tor';

  @override
  String get bridgesThatSNotABridge => 'Это не строка моста';

  @override
  String get transportBridgeError => 'Последняя ошибка';

  @override
  String get bridgesDirect => 'Напрямую';

  @override
  String get bridgesAskingTheTorProject => 'Спрашиваем у проекта Tor, что здесь работает…';

  @override
  String get bridgesNoneOfTheseAre => 'Среди этих строк нет мостов, которые понимает Kryfo.';

  @override
  String get bridgesAutomatic => 'Авто';

  @override
  String get bridgesStraightToTor => 'Напрямую к Tor, мост не нужен';

  @override
  String get bridgesKryfoConnectsAsSoon => 'Kryfo подключится, как только ты снова будешь в сети.';

  @override
  String get bridgesMore => 'Ещё';

  @override
  String bridgesTryingAnotherWayOf(String attempt, String attempts) {
    return 'Пробуем другой способ… ($attempt из $attempts)';
  }

  @override
  String get bridgesLookingForAVolunteer => 'Ищем волонтёра';

  @override
  String get bridgesFastestWhereTorIsnt => 'Быстрее всего, если Tor не заблокирован. Kryfo никогда не подключается в обход Tor.';

  @override
  String get transportBridgePhase => 'Этап';

  @override
  String get bridgesAsleepBetweenCheckIns => 'Спит между проверками';

  @override
  String get bridgesThroughABridge => 'Через мост';

  @override
  String get bridgesAskingForAFreshBridge => 'Просим у проекта Tor новый мост';

  @override
  String get bridgesBuiltIn => 'встроенный';

  @override
  String get bridgesPasteOrScanALineDesk => 'Вставь строку от проекта Tor или от того, кому доверяешь.';

  @override
  String get bridgesDetails => 'Подробнее';

  @override
  String get transportBridgeMode => 'Мосты';

  @override
  String get bridgesYourBridgeCouldNot => 'Мост не запустился';

  @override
  String get bridgesKryfoStaysOfflineRather => 'Kryfo остаётся офлайн, чтобы не подключаться без него.';

  @override
  String get bridgesSignInToThisWifi => 'Войди в эту сеть Wi-Fi';

  @override
  String get bridgesThisNetworkWantsA => 'Эта сеть сначала просит войти. Как только войдёшь, Kryfo подключится.';

  @override
  String get bridgesThisNetworkWantsADesk => 'Эта сеть сначала просит войти. Войди через браузер или проверь сетевое подключение компьютера. Как только войдёшь, Kryfo подключится.';

  @override
  String get bridgesWaitingForWifiSignIn => 'Ждём входа в Wi-Fi';

  @override
  String get bridgesOpenWifiSettings => 'Открыть настройки Wi-Fi';

  @override
  String get bridgesUsingBuiltIn => 'Через встроенные мосты';

  @override
  String get bridgesUsingSnowflake => 'Через Snowflake';

  @override
  String get bridgesUsingTorProject => 'Через мосты от проекта Tor';

  @override
  String get bridgesBridgeRemoved => 'Мост удалён';

  @override
  String get bridgesUndo => 'Отменить';

  @override
  String bridgesRemoveBridgeN(String n) {
    return 'Удалить мост $n';
  }

  @override
  String get bridgesTurnOnAutomatic => 'Включить «Авто»';

  @override
  String get bridgesPasteABridgeLine => 'Вставь строку моста';

  @override
  String get bridgesInUse => 'Используется';

  @override
  String get bridgesPasteTheLineThey => 'Вставь строку моста или отсканируй её код. Бери строки у проекта Tor или у тех, кого знаешь.';

  @override
  String get bridgesYouReOnAMode => 'Твой режим не использует Tor. Эти настройки заработают, когда ты переключишься обратно.';

  @override
  String get bridgesPasteOrScanALine => 'Вставь или отсканируй строку от проекта Tor или от того, кому доверяешь.';

  @override
  String get bridgesNothingYet => 'Пока ничего';

  @override
  String get torBootSplashIfTorIsBlocked => 'Если там, где ты, Tor заблокирован или под наблюдением, Kryfo может запуститься через мост.';

  @override
  String get bridgesScanACode => 'Сканировать код';

  @override
  String get bridgesSwitchToAutomatic => 'Перейти на «Авто»';

  @override
  String get bridgesClockWrong => 'Похоже, дата или время на телефоне неверны';

  @override
  String get bridgesClockWrongDesk => 'Похоже, дата или время на компьютере неверны';

  @override
  String get bridgesClockWrongFix => 'Исправь их в настройках телефона.';

  @override
  String get bridgesClockWrongFixDesk => 'Исправь их в настройках компьютера.';

  @override
  String get torBootSplashTorIsBlockedHere => 'Tor здесь заблокирован или под наблюдением';

  @override
  String get torBootSplashStartThroughABridge => 'Запуск через мост';

  @override
  String get torBootSplashNeverTriesTorPlainly => 'Здесь Kryfo никогда не пробует Tor напрямую. Он сам найдёт рабочий мост, или ты выберешь свой на следующем шаге.';

  @override
  String get bridgesTryingAnotherWay => 'Пробуем другой способ…';

  @override
  String get bridgesFindingAWayIn => 'Ищем способ подключиться…';

  @override
  String get bridgesGoesThroughAVolunteer => 'Идёт через компьютер волонтёра. Трудно заблокировать, но долго запускается.';

  @override
  String get bridgesTorSeemsBlocked => 'Похоже, Tor заблокирован в этой сети';

  @override
  String get bridgesTorIsBlockedOnThis => 'Tor заблокирован в этой сети';

  @override
  String bridgesKryfoCouldNotRead(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kryfo не смог прочитать $countString из этих строк',
      many: 'Kryfo не смог прочитать $countString из этих строк',
      few: 'Kryfo не смог прочитать $countString из этих строк',
      one: 'Kryfo не смог прочитать $countString из этих строк',
    );
    return '$_temp0';
  }

  @override
  String get bridgesTorNoBridge => 'Tor, без моста';

  @override
  String get bridgesKryfoFindsAWay => 'Kryfo сам находит способ, который работает там, где ты.';

  @override
  String get bridgesTorVpnLine => 'Внутри Tor-VPN вроде Orbot Kryfo начинает с моста.';

  @override
  String get bridgesThisBridgeIsnTGetting => 'Через этот мост не пробиться';

  @override
  String get bridgesBridgesTheTorProject => 'Мосты, которые проект Tor дал тебе раньше.';

  @override
  String get bridgesConnectingDots => 'Подключение…';

  @override
  String get bridgesNotNow => 'Не сейчас';

  @override
  String get bridgesObfs4BridgesThatCome => 'Мосты, которые идут вместе с Kryfo (obfs4). Быстро попробовать, но часто заблокированы.';

  @override
  String get bridgesYourNetworkMayBe => 'Возможно, твоя сеть ограничена';

  @override
  String get bridgesCheckingForMessages => 'Проверяем сообщения…';

  @override
  String get bridgesSavedLines => 'Сохранённые строки';

  @override
  String get bridgesPasteTheLineTheyDesk => 'Вставь строку моста. Бери строки у проекта Tor или у тех, кого знаешь.';

  @override
  String get bridgesPastedLower => 'вставленный';

  @override
  String get bridgesAlmostThere => 'Почти готово';

  @override
  String get bridgesUseThisBridge => 'Использовать этот мост';

  @override
  String bridgesUseTheseBridges(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Использовать эти $countString моста',
      many: 'Использовать эти $countString мостов',
      few: 'Использовать эти $countString моста',
      one: 'Использовать эти $countString мост',
    );
    return '$_temp0';
  }

  @override
  String get transportBridgeMethod => 'Способ';

  @override
  String get bridgesPointAtTheBridge => 'Наведи камеру на QR-код моста';

  @override
  String get bridgesConnectingThroughYourBridge => 'Подключаемся через твой мост…';

  @override
  String get bridgesThisLineIsTooLong => 'Эта строка слишком длинная для Tor.';

  @override
  String get bridgesAutomaticFindsAWay => 'Режим «Авто» сам находит путь, когда Tor заблокирован. Чтобы найти мост, Kryfo может с твоего согласия обратиться к проекту Tor.';

  @override
  String get bridgesFromTheTorProjectLower => 'от проекта Tor';

  @override
  String get bridgesBridgesGoDeadWithout => 'Мосты могут перестать работать без предупреждения. Режим «Авто» может найти другой путь.';

  @override
  String get bridgesWhenTorIsBlockedAutomatic => 'Когда Tor заблокирован, режим «Авто» спрашивает у проекта Tor, что работает в твоей стране.';

  @override
  String get bridgesPlainAdvice => 'Kryfo выбирает мосты сам. Snowflake и WebTunnel работают почти везде. Если один не подключается, попробуй другой, получи личный мост у проекта Tor или попроси у друга строку моста.';

  @override
  String get bridgesPrivateHint => 'Не подключается автоматически? Получи личный мост у проекта Tor и вставь его ниже.';

  @override
  String get bridgesPrivateWebsite => 'Сайт';

  @override
  String get bridgesPrivateEmail => 'Почта';

  @override
  String get bridgesPrivateEmailFrom => 'Отправь с Gmail или Riseup';

  @override
  String bridgesPrivateCopy(Object what) {
    return 'Копировать $what';
  }

  @override
  String bridgesPrivateCopied(Object what) {
    return '$what скопировано';
  }

  @override
  String bridgesPrivateOpen(Object what) {
    return 'Открыть $what';
  }

  @override
  String get bridgesWatchedTitle => 'Моя сеть под наблюдением';

  @override
  String get bridgesWatchedLine => 'Kryfo никогда не пробует Tor без моста.';

  @override
  String get bridgesWatchedFastCost => 'Твоя сеть может видеть, что ты пользуешься Kryfo.';

  @override
  String get bridgesWatchedDirectCost => 'Твоя сеть может видеть, что ты пользуешься Tor.';

  @override
  String get bridgesWatchedNowAuto => 'Теперь «Авто»: Tor всегда начинает через мост';

  @override
  String get bridgesAskTorProject => 'Спросить проект Tor';

  @override
  String get bridgesTooLongForTor => 'Слишком длинная для Tor';

  @override
  String bridgesMethodFrom(String method, String from) {
    return '$method, $from';
  }

  @override
  String get bridgesKryfoCanTUseThis => 'Kryfo не может использовать эту строку';

  @override
  String get bridgesTryAutomatic => 'Попробовать «Авто»';

  @override
  String get bridgesNoInternet => 'Нет интернета';

  @override
  String get bridgesConnection => 'Подключение';

  @override
  String get bridgesGetABridge => 'Получить мост';

  @override
  String get languageTitle => 'Язык';

  @override
  String get languageMatchPhone => 'Как на телефоне';

  @override
  String get languageMatchPhoneDesk => 'Как в системе';

  @override
  String languageMatchPhoneValue(Object language) {
    return 'Как на телефоне ($language)';
  }

  @override
  String languageMatchPhoneValueDesk(Object language) {
    return 'Как в системе ($language)';
  }

  @override
  String get languageRedrawLine => 'Kryfo перерисуется на новом языке и откроет твои чаты.';

  @override
  String languageButton(Object language) {
    return 'Язык: $language';
  }

  @override
  String get androidServiceTitle => 'Kryfo включён';

  @override
  String get androidServiceText => 'Твоё зашифрованное соединение остаётся открытым, чтобы сообщения доходили';

  @override
  String get androidChannelName => 'Постоянная связь';

  @override
  String get androidChannelDescription => 'Держит Kryfo на связи, чтобы зашифрованные сообщения приходили, пока он закрыт. Если выключить, доставка прекратится.';

  @override
  String get videoViewerPlay => 'Воспроизвести';

  @override
  String get videoViewerPause => 'Пауза';

  @override
  String get videoViewerPlayAgain => 'Смотреть снова';

  @override
  String get videoViewerCannotPlay => 'Этот телефон не может воспроизвести это видео здесь.';

  @override
  String get videoViewerCannotPlayDesk => 'Этот компьютер не может воспроизвести это видео здесь.';

  @override
  String get videoViewerOpenElsewhere => 'Открыть в другом приложении';

  @override
  String get photoKnowsLookedFor => 'Что искали';

  @override
  String get photoKnowsNotInIt => 'Нет';

  @override
  String get languageNameEn => 'Английский';

  @override
  String get languageNameDe => 'Немецкий';

  @override
  String get languageNameFr => 'Французский';

  @override
  String get languageNameEs => 'Испанский';

  @override
  String get languageNamePt => 'Португальский (Бразилия)';

  @override
  String get languageNameIt => 'Итальянский';

  @override
  String get languageNameRu => 'Русский';

  @override
  String get languageNameUk => 'Украинский';

  @override
  String get languageNameTr => 'Турецкий';

  @override
  String get languageNameZh => 'Китайский (упрощённый)';

  @override
  String get languageNameZhHant => 'Китайский (традиционный)';

  @override
  String get languageNameVi => 'Вьетнамский';

  @override
  String get languageNameId => 'Индонезийский';

  @override
  String get languageNameFa => 'Персидский';

  @override
  String get languageNameAr => 'Арабский';

  @override
  String get languageNameHi => 'Хинди';

  @override
  String get languageNamePl => 'Польский';

  @override
  String get languageNameJa => 'Японский';

  @override
  String get languageNameKo => 'Корейский';

  @override
  String get languageNameBn => 'Бенгальский';

  @override
  String get languageNameMy => 'Бирманский';

  @override
  String get languageNameUr => 'Урду';

  @override
  String get languageNameAm => 'Амхарский';

  @override
  String get languageLaterLine => 'Язык можно поменять в настройках в любой момент.';

  @override
  String get plusAdd => 'Добавить в чат';

  @override
  String get plusPhotos => 'Фото и видео';

  @override
  String get plusFile => 'Файл';

  @override
  String get plusIntroduce => 'Познакомить с кем-то';

  @override
  String get plusSendFile => 'Отправить файл';

  @override
  String get pollAttach => 'Опрос';

  @override
  String get pollNewTitle => 'Новый опрос';

  @override
  String get pollQuestionHint => 'Спроси что-нибудь у группы';

  @override
  String get pollOptionsLabel => 'Варианты';

  @override
  String pollOptionHint(Object n) {
    return 'Вариант $n';
  }

  @override
  String get pollAddOption => 'Добавить вариант';

  @override
  String get pollMaxLine => 'Не больше двенадцати вариантов.';

  @override
  String get pollMultiple => 'Несколько ответов';

  @override
  String get pollMultipleLine => 'Можно выбрать больше одного.';

  @override
  String get pollSend => 'Отправить опрос';

  @override
  String get pollKind => 'Опрос';

  @override
  String get pollKindMulti => 'Опрос · несколько ответов';

  @override
  String get pollKindClosed => 'Итоги';

  @override
  String pollVotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count голоса',
      many: '$count голосов',
      few: '$count голоса',
      one: '$count голос',
      zero: 'Пока никто не голосовал',
    );
    return '$_temp0';
  }

  @override
  String get pollVote => 'Голосовать';

  @override
  String get pollTakeBack => 'Отозвать мой голос';

  @override
  String get pollClose => 'Завершить опрос';

  @override
  String get pollCloseTitle => 'Завершить этот опрос?';

  @override
  String get pollCloseLine => 'Все увидят итоги, и голосовать больше будет нельзя.';

  @override
  String get pollCloseYes => 'Завершить';

  @override
  String pollPreview(Object question) {
    return 'Опрос: $question';
  }

  @override
  String get pollWhoVoted => 'Кто голосовал';

  @override
  String get pollNobody => 'Пока никого';

  @override
  String get pollYou => 'Ты';

  @override
  String pollOptionA11y(Object option, Object share) {
    return '$option, $share';
  }

  @override
  String get pollPickOne => 'Выбери один';

  @override
  String get pollPickSeveral => 'Выбери один или несколько';

  @override
  String get searchHint => 'Искать в чатах и сообщениях';

  @override
  String get searchFilterAll => 'Всё';

  @override
  String get searchFilterPhotos => 'Фото';

  @override
  String get searchFilterVideos => 'Видео';

  @override
  String get searchFilterFiles => 'Файлы';

  @override
  String get searchFilterLinks => 'Ссылки';

  @override
  String get searchChats => 'Чаты';

  @override
  String get searchMessages => 'Сообщения';

  @override
  String get searchIntroTitle => 'Ищи по своим чатам';

  @override
  String get searchIntroLine => 'Имена, слова, фото, файлы и ссылки. Поиск идёт на этом телефоне и ничего никуда не отправляет.';

  @override
  String get searchIntroLineDesk => 'Имена, слова, фото, файлы и ссылки. Поиск идёт на этом компьютере и ничего никуда не отправляет.';

  @override
  String get searchNothing => 'Ничего не найдено';

  @override
  String get searchNothingLine => 'Попробуй другое слово или другой фильтр.';

  @override
  String searchMatches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count совпадения',
      many: '$count совпадений',
      few: '$count совпадения',
      one: '$count совпадение',
    );
    return '$_temp0';
  }

  @override
  String searchMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ещё $count',
      many: 'ещё $count',
      few: 'ещё $count',
      one: 'ещё $count',
    );
    return '$_temp0';
  }

  @override
  String searchFilling(Object share) {
    return 'Добавляю старые сообщения · $share';
  }

  @override
  String get searchClear => 'Очистить';

  @override
  String get handleShowInSearch => 'Показывать меня в поиске';

  @override
  String handleShownAs(Object name) {
    return 'Показывается как $name';
  }

  @override
  String get handleNameInSearch => 'Имя в поиске';

  @override
  String get handleNameInSearchLine => 'Необязательно. Оно видно рядом с именем пользователя, когда кто-то ищет. Кто угодно сможет найти это имя пользователя и написать тебе.';

  @override
  String get handleNameHint => 'Твоё имя, или оставь пустым';

  @override
  String get handleShowMe => 'Показывать';

  @override
  String get handleSearchOff => 'Тебя больше нет в поиске';

  @override
  String handleSearchOn(Object handle) {
    return 'Ты в поиске как @$handle';
  }

  @override
  String get handleRegistryFailed => 'Реестр не ответил.\nПопробуй через минуту.';

  @override
  String get handleStillReaching => 'Всё ещё связываемся с реестром.\nЧерез Tor это может занять время.';

  @override
  String get handleSearchNeedsTor => 'Поиску по имени пользователя нужен Tor. Пока добавляй по QR или ссылке.';

  @override
  String get handleNeedsTor => 'Имена пользователей идут через Tor.\nВсё заработает, как только Tor подключится.';

  @override
  String get handleRegistryBusy => 'Реестр сейчас занят.\nПопробуй через минуту.';

  @override
  String get handleRefusedFull => 'Реестр отказал: сейчас он заполнен.';

  @override
  String get handleRefusedOlder => 'Реестр отказал: у него уже есть более новое изменение.\nПроверь часы и попробуй снова.';

  @override
  String get handleRefusedBadInvite => 'Реестр отказал: не смог прочитать твоё приглашение.';

  @override
  String get handleRefusedNotYourInvite => 'Реестр отказал: приглашение не от твоего ключа.';

  @override
  String get handleRefusedUpdate => 'Реестр отказал: эта версия Kryfo слишком старая.\nОбнови Kryfo, чтобы пользоваться именами.';

  @override
  String get handleRefused => 'Реестр отказал.';

  @override
  String get handleGetABridge => 'Получить мост';

  @override
  String get handleCheckClock => 'Проверь дату и время на телефоне и попробуй ещё раз.';

  @override
  String get handleCheckClockDesk => 'Проверь дату и время на компьютере и попробуй ещё раз.';

  @override
  String get searchPeople => 'Люди';

  @override
  String searchPeopleAsk(Object query) {
    return 'Искать «$query» среди публичных имён пользователей';
  }

  @override
  String get searchPeopleLine => 'Запрос идёт через Tor. Реестр ничего о нём не хранит.';

  @override
  String get searchPeopleNone => 'Ни одно публичное имя не подходит';

  @override
  String get searchPeopleOffline => 'Tor ещё не готов';

  @override
  String get searchPeopleBusy => 'Сейчас слишком много запросов. Попробуй чуть позже.';

  @override
  String get searchPeopleUnreachable => 'Реестр не ответил';

  @override
  String get peopleVerified => 'Подтверждённое имя пользователя';

  @override
  String get peopleAdd => 'Добавить';

  @override
  String peopleFingerprint(Object fp) {
    return 'Отпечаток ключа · $fp';
  }

  @override
  String get peopleFingerprintLine => 'Сверь его с тем, что видно у собеседника в приложении.';

  @override
  String get peopleAdding => 'Добавляю…';

  @override
  String handleNobodyHasClaimed(Object handle) {
    return 'Никто не занял $handle';
  }

  @override
  String get handleThatHandleIsTaken => 'Это имя пользователя уже занято';

  @override
  String get pinPickDifferent => 'Выбери другой PIN-код';

  @override
  String get lockFingerAfterPin => 'Введи PIN-код один раз, чтобы снова входить по отпечатку.';

  @override
  String get lockFingerLockedOut => 'Слишком много попыток с отпечатком. Введи PIN-код или один раз разблокируй телефон его собственной блокировкой экрана, чтобы снова входить по отпечатку.';

  @override
  String get lockFingerRefused => 'Телефон не сохранил вход по отпечатку для Kryfo, поэтому он выключен. PIN-код по-прежнему работает.';

  @override
  String get lockFingerTryAgain => 'Телефон был занят в тот момент. Попробуйте отпечаток ещё раз или введите PIN-код.';

  @override
  String get pinsFingerRefused => 'Телефон не дал включить вход по отпечатку для Kryfo. PIN-код по-прежнему работает.';

  @override
  String get pinsAdvanced => 'Дополнительная защита';

  @override
  String get pinsAdvancedLine => 'На случай, если тебя заставят разблокировать телефон.';

  @override
  String get pinsAdvancedLineDesk => 'На случай, если тебя заставят разблокировать компьютер.';

  @override
  String get pinsWipeLine => 'Если ввести его на экране блокировки, он сотрёт Kryfo с этого телефона.';

  @override
  String get pinsWipeLineDesk => 'Если ввести его на экране блокировки, он сотрёт Kryfo с этого компьютера.';

  @override
  String get pinsDecoyPin => 'PIN-приманка';

  @override
  String get pinsDecoyLine => 'Открывает пустой Kryfo, как будто его только что установили.';

  @override
  String get pinsChangeDecoyPin => 'Сменить PIN-приманку';

  @override
  String get pinsRemoveTheDecoyPin => 'Удалить PIN-приманку?';

  @override
  String get pinsTheDecoyGoes => 'Пустой Kryfo, который она открывает, исчезнет вместе с ней.';

  @override
  String get pinsTurnOffWithDecoy => 'Все PIN-коды удаляются, а вместе с ними приманка, её Kryfo и все скрытые чаты. Любой, у кого в руках твой телефон, откроет Kryfo от твоего имени.';

  @override
  String get pinsTurnOffWithDecoyDesk => 'Все PIN-коды удаляются, а вместе с ними приманка, её Kryfo и все скрытые чаты. Любой, кто сядет за твой компьютер, откроет Kryfo от твоего имени.';

  @override
  String get pinsHowThisWorks => 'Как это работает';

  @override
  String get flowEnterYourPin => 'Введи свой PIN-код';

  @override
  String get flowEnterYourPinLine => 'Тот, которым открывается Kryfo.';

  @override
  String get flowWipeTitle => 'PIN для стирания';

  @override
  String get flowWipe1 => 'Если ввести его на экране блокировки вместо твоего PIN-кода, он сотрёт Kryfo с этого телефона и закроет его. Для того, кто смотрит, приложение просто остановилось.';

  @override
  String get flowWipe1Desk => 'Если ввести его на экране блокировки вместо твоего PIN-кода, он сотрёт Kryfo с этого компьютера и закроет его. Для того, кто смотрит, приложение просто остановилось.';

  @override
  String get flowWipe2 => 'С ним уходят все чаты и твоя личность, а если есть приманка, то и она.';

  @override
  String get flowWipeChoose => 'Выбери PIN для стирания';

  @override
  String get flowWipeDone => 'PIN для стирания задан';

  @override
  String get flowWipeDoneLine => 'На экране блокировки ничто не выдаёт, что он есть.';

  @override
  String get flowDecoyTitle => 'PIN-приманка';

  @override
  String get flowDecoy1 => 'Открывает пустой Kryfo, как будто его только что установили.';

  @override
  String get flowDecoyFinger => 'Пока задана PIN-приманка, это приложение открывается только по PIN-коду. Если в приманке включён отпечаток, палец откроет приманку, но никогда не это приложение.';

  @override
  String get flowDecoyDigits => 'Возьми столько же цифр, сколько в твоём PIN-коде: любой, кто смотрит, может посчитать точки.';

  @override
  String get flowDecoyShade => 'Уведомления, которые уже в шторке, уже видели. Пока открыта приманка, новые не появляются.';

  @override
  String get flowDecoyShadeDesk => 'Уведомления, которые уже на экране, уже видели. Пока открыта приманка, новые не появляются.';

  @override
  String get flowDecoyChoose => 'Выбери PIN-приманку';

  @override
  String get flowDecoyDone => 'PIN-приманка задана';

  @override
  String get flowDecoyDoneLine => 'Введи её на экране блокировки, чтобы открыть пустой Kryfo. Чтобы выйти, переключись на другое приложение и введи свой PIN-код.';

  @override
  String get flowLaw => 'В некоторых странах отказ разблокировать телефон или сокрытие данных от властей уже само по себе правонарушение. Знай законы тех мест, куда едешь.';

  @override
  String get flowLawDesk => 'В некоторых странах отказ разблокировать устройство или сокрытие данных от властей уже само по себе правонарушение. Знай законы тех мест, куда едешь.';

  @override
  String get howWipe => 'Если ввести PIN для стирания на экране блокировки, он сотрёт все чаты, твою личность и любую приманку, а затем закроет Kryfo. Он работает, даже когда клавиатура заблокирована после неверных попыток.';

  @override
  String get howDecoy => 'PIN-приманка открывает второй, пустой Kryfo со своими тремя словами. Сообщения для настоящего Kryfo продолжают тихо приходить под ним. Чтобы выйти из приманки, переключись на другое приложение и введи свой PIN-код.';

  @override
  String get flowNotSet => 'Не получилось задать. Попробуй ещё раз.';

  @override
  String get pinsHiddenChats => 'Скрытые чаты';

  @override
  String get pinsHiddenLine => 'Выбранные чаты убраны с глаз, пока ты не введёшь PIN-код скрытых чатов: их нет ни в списке, ни в поиске, и уведомлений тоже нет.';

  @override
  String get pinsSetUp => 'Настроить';

  @override
  String get pinsChangeHiddenPin => 'Сменить PIN-код скрытых чатов';

  @override
  String get pinsHideMoreChats => 'Скрыть ещё чаты';

  @override
  String get pinsRemoveHiddenChats => 'Отключить скрытые чаты';

  @override
  String get pinsRemoveHiddenTitle => 'Отключить скрытые чаты?';

  @override
  String get pinsRemoveHiddenLine => 'Они вернутся в список чатов, а PIN-код скрытых чатов больше ничего не будет открывать.';

  @override
  String get pinsTurnOffHiddenFirst => 'Скрытым чатам нужна блокировка. Сначала отключи их, и они вернутся в список чатов.';

  @override
  String get flowVaultTitle => 'Скрытые чаты';

  @override
  String get flowVault1 => 'Выбери чаты и группы, которые нужно скрыть. Твой PIN-код открывает Kryfo без них. PIN-код скрытых чатов открывает всё, вместе со скрытыми чатами.';

  @override
  String get flowVault2 => 'Пока они скрыты, от них нет уведомлений и счётчиков. Их сообщения продолжают приходить и ждут, запечатанные, твоего PIN-кода скрытых чатов.';

  @override
  String get flowVaultFinger => 'Твой отпечаток открывает Kryfo без скрытых чатов.';

  @override
  String get flowVaultDigits => 'Сделай и свой PIN-код не короче шести цифр: любой, кто смотрит, может посчитать точки.';

  @override
  String get flowVaultReplace => 'Уже настроены? Открой Kryfo PIN-кодом скрытых чатов и выбери «Скрыть чат» в меню любого чата. Это заменит все скрытые чаты, которые уже есть на этом телефоне.';

  @override
  String get flowVaultReplaceDesk => 'Уже настроены? Открой Kryfo PIN-кодом скрытых чатов и выбери «Скрыть чат» в меню любого чата. Это заменит все скрытые чаты, которые уже есть на этом компьютере.';

  @override
  String get flowVaultChoose => 'Выбери PIN-код скрытых чатов';

  @override
  String get flowVaultChooseLine => 'Шесть цифр или больше.';

  @override
  String get flowEnterHiddenPinLine => 'Тот, которым открываются скрытые чаты.';

  @override
  String get flowVaultForgetTitle => 'Запомни этот PIN-код';

  @override
  String get flowVaultForget => 'Если ты забудешь этот PIN-код, скрытые чаты пропадут навсегда. Никто не сможет их вернуть.';

  @override
  String get flowVaultForgetOk => 'Понятно';

  @override
  String get flowVaultPickTitle => 'Выбери, какие чаты скрыть';

  @override
  String get flowVaultPickLine => 'Они сейчас уйдут из списка чатов. PIN-код скрытых чатов снова их покажет.';

  @override
  String flowVaultPickButton(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Скрыть $countString чата',
      many: 'Скрыть $countString чатов',
      few: 'Скрыть $countString чата',
      one: 'Скрыть $countString чат',
      zero: 'Пока ничего не скрывать',
    );
    return '$_temp0';
  }

  @override
  String get flowVaultPickEmpty => 'Пока нет чатов, которые можно скрыть.';

  @override
  String get flowVaultBackupTitle => 'Сделать резервную копию сейчас?';

  @override
  String get flowBackupFirst => 'Сначала сделать резервную копию?';

  @override
  String get flowVaultBackupLine => 'Резервная копия, сделанная сейчас, сохранит и скрытые чаты, под своей парольной фразой. Если ты забудешь PIN-код скрытых чатов, это единственный путь к ним.';

  @override
  String get flowVaultBackupNow => 'Сделать копию';

  @override
  String get flowVaultNotNow => 'Не сейчас';

  @override
  String get flowVaultDone => 'Скрытые чаты настроены';

  @override
  String get flowVaultDoneLine => 'Введи PIN-код скрытых чатов на экране блокировки, чтобы их увидеть. Переключись на другое приложение, и они снова будут скрыты. Чтобы потом скрыть ещё один чат, открой Kryfo этим PIN-кодом и выбери «Скрыть чат» в его меню.';

  @override
  String get flowVaultChanged => 'PIN-код скрытых чатов изменён';

  @override
  String get flowVaultChangedLine => 'Скрытые чаты теперь открываются новым. Старый больше ничего не открывает.';

  @override
  String get howVault => 'PIN-код скрытых чатов открывает Kryfo со скрытыми чатами, а твой PIN-код и отпечаток открывают его без них. Чтобы скрыть ещё чаты, открой им Kryfo и выбери «Скрыть чат». Если настроить скрытые чаты заново, они заменят те, что есть на этом телефоне. Забудешь PIN-код скрытых чатов, и они пропадут навсегда.';

  @override
  String get howVaultDesk => 'PIN-код скрытых чатов открывает Kryfo со скрытыми чатами, а твой PIN-код открывает его без них. Чтобы скрыть ещё чаты, открой им Kryfo и выбери «Скрыть чат». Если настроить скрытые чаты заново, они заменят те, что есть на этом компьютере. Забудешь PIN-код скрытых чатов, и они пропадут навсегда.';

  @override
  String get chatHide => 'Скрыть чат';

  @override
  String get groupHide => 'Скрыть группу';

  @override
  String get chatHidden => 'Скрыто';

  @override
  String get chatHiddenToast => 'Скрыто из списка чатов';

  @override
  String get chatShowInList => 'Показать в списке чатов';

  @override
  String get stickerOpen => 'Стикеры';

  @override
  String get stickerRecent => 'Недавние';

  @override
  String stickerA11y(String emoji) {
    return 'Стикер $emoji';
  }

  @override
  String get stickerRemoveRecent => 'Убрать из недавних';

  @override
  String get stickerCouldNotLoad => 'Не удалось загрузить стикеры';

  @override
  String get stickerLabel => 'Стикер';

  @override
  String get timedMessageLabel => 'Исчезающее сообщение';

  @override
  String get stickerNewer => 'Из более новой версии Kryfo';

  @override
  String get devLinkMismatch => 'В этой ссылке указан Marios, но её ключ не совпадает. Ничего не добавлено.';

  @override
  String get devName => 'Marios';

  @override
  String get devRowTitle => 'Marios · создал Kryfo';

  @override
  String get devWelcome => 'Привет, я Marios, я делаю Kryfo. Пиши мне о чём угодно: ошибки, идеи, вопросы. Я читаю всё.';

  @override
  String get devPinned => 'Встроен в Kryfo';

  @override
  String get devAnonymous => 'Анонимно';

  @override
  String get devAboutLine => 'Ключ Marios встроен в Kryfo. Каждое его сообщение проверяется по этому ключу, поэтому никто другой не может писать от его имени.';

  @override
  String get devKeyLabel => 'Его ключ';

  @override
  String get devDeleteLine => 'Все сообщения удаляются, и чат больше не вернётся.';

  @override
  String get devDeleteLineAnon => 'Все сообщения и имя, созданное для этого чата, удаляются, и чат больше не вернётся.';

  @override
  String get devDeleteLineBack => 'Все сообщения удаляются, и чат больше не вернётся. Отправленное вами тоже отзывается с телефона Marios.';

  @override
  String get devDeleteLineAnonBack => 'Все сообщения и имя, созданное для этого чата, удаляются, и чат больше не вернётся. Отправленное вами тоже отзывается с телефона Marios.';

  @override
  String devDeleteNotTakenBack(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count сообщения не удалось отозвать с телефона Marios',
      many: '$count сообщений не удалось отозвать с телефона Marios',
      few: '$count сообщения не удалось отозвать с телефона Marios',
      one: '$count сообщение не удалось отозвать с телефона Marios',
    );
    return '$_temp0';
  }

  @override
  String get devDeleteFailed => 'Не удалось удалить чат. Попробуйте ещё раз.';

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
  String get settingsWriteToMarios => 'Написать Marios';

  @override
  String get settingsWriteToMariosHint => 'Ошибки, идеи, вопросы';

  @override
  String get seenDevChat => 'Чат с Marios';

  @override
  String get seenDevChatCell => 'Если напишешь';

  @override
  String get seenDevChatLine => 'Ничего, пока ты не напишешь. Потом то, что ты отправляешь, и твои три слова, если только ты не пишешь анонимно.';

  @override
  String get devWriteAnonymously => 'Написать анонимно';

  @override
  String get devUseMyWords => 'Использовать мои три слова';

  @override
  String get devWhoSeesWhat => 'Как это работает';

  @override
  String get devWhoWords => 'С твоими тремя словами это обычный чат: Marios может ответить тебе, а твоё лицо и значок сторонника остаются у тебя.';

  @override
  String get devWhoAnon => 'Если писать анонимно, Kryfo создаёт новое имя и ключи только для этого чата. Они остаются на этом телефоне и больше нигде не используются.';

  @override
  String get devWhoAnonDesk => 'Если писать анонимно, Kryfo создаёт новое имя и ключи только для этого чата. Они остаются на этом компьютере и больше нигде не используются.';

  @override
  String get devWhoNothingYet => 'Ничего не уходит с твоего телефона, пока ты не отправишь первое сообщение.';

  @override
  String get devWhoNothingYetDesk => 'Ничего не уходит с твоего компьютера, пока ты не отправишь первое сообщение.';

  @override
  String get devWhoChoiceStays => 'Твой выбор сохранится для этого чата.';

  @override
  String get devUpdateToWrite => 'Обнови Kryfo, чтобы написать Marios.';

  @override
  String get devKeyCheckFailed => 'Не удалось проверить ключ Marios. Ничего не отправлено.';

  @override
  String get devLockLine => 'Marios их прочитает. Ты сможешь написать ещё, когда он ответит.';

  @override
  String get devNewKey => 'У Marios новый ключ';

  @override
  String get devStartNewChat => 'Начать новый чат';

  @override
  String get devKeyRetired => 'Этот ключ больше не используется. Здесь уже ничего нельзя отправить или получить.';

  @override
  String get devNamelessLine => 'Имя, созданное для этого чата, остаётся на телефоне, где его создали, поэтому здесь чат можно только читать.';

  @override
  String get devNamelessLineDesk => 'Имя, созданное для этого чата, остаётся на устройстве, где его создали, поэтому здесь чат можно только читать.';

  @override
  String get devStartNewLine => 'Все сообщения здесь удаляются, и открывается новый чат.';

  @override
  String get devVoiceDisguised => 'Твой голос в этом чате изменён';

  @override
  String get devChatOptions => 'Настройки чата';

  @override
  String get requestsSomeoneNew => 'Кто-то новый';

  @override
  String get nameTakenTitle => 'Эти слова использует кто-то другой';

  @override
  String get nameTakenLine => 'Кто-то здесь получил эти слова через запрос, знакомство или группу, с другим ключом, и их никто не проверял. Слова можно скопировать. Если эта ссылка от человека, которого ты знаешь, используй её, а потом сверь с ним код безопасности.';

  @override
  String get nameTakenChatLine => 'Твой чат с этими словами появился через запрос, знакомство или группу, с другим ключом, и его никто не проверял. Слова можно скопировать. Если эта ссылка от человека, которого ты знаешь, используй её: тот чат удалится, а код безопасности ты сверишь в новом. Не уверен, откуда ссылка? Оставь того, кто есть.';

  @override
  String get nameTakenDeletedLine => 'Ты удалил чат с этими словами, у которого был другой ключ. Если эта ссылка от человека, которого ты знаешь, используй её, а потом сверь с ним код безопасности.';

  @override
  String get nameTakenTombLine => 'Ты удалил с этого телефона того, кто был под этими словами, потому что это был не тот человек. Если эта ссылка от человека, которого ты знаешь, используй её, а потом сверь с ним код безопасности.';

  @override
  String get nameTakenTombLineDesk => 'Ты удалил с этого компьютера того, кто был под этими словами, потому что это был не тот человек. Если эта ссылка от человека, которого ты знаешь, используй её, а потом сверь с ним код безопасности.';

  @override
  String get nameTakenUse => 'Использовать ссылку';

  @override
  String get nameTakenKeep => 'Оставить того, кто есть';

  @override
  String get appYourOwnInvite => 'Это твоё собственное приглашение. Поделись им с кем-нибудь, чтобы связаться.';

  @override
  String appLinkNeedsUpdate(Object id) {
    return '$id нужно обновить Kryfo, прежде чем вы сможете добавить друг друга.';
  }

  @override
  String appLinkWordsTaken(Object id) {
    return 'Здесь уже есть $id с другим ключом. Сверь с ним код безопасности, чтобы понять, кто есть кто. Ничего не добавлено.';
  }

  @override
  String appLinkWordsVerified(Object id) {
    return 'Контакт $id уже проверен с другим ключом. Ничего не добавлено.';
  }

  @override
  String appTheyAreBlocked(Object id) {
    return '$id в списке заблокированных. Разблокируй в настройках, в разделе «Заблокированные», чтобы добавить снова.';
  }

  @override
  String get notThemNumbersDiffer => 'Коды не совпадают';

  @override
  String get notThemLine => 'Если коды правда не совпадают, возможно, кто-то другой использует его имя или стоит между вами.';

  @override
  String get notThemButton => 'Это не тот человек';

  @override
  String get notThemSheetTitle => 'Удалить этот контакт и заблокировать его ключ?';

  @override
  String get notThemSheetLine => 'Чат, его сообщения и файлы удалятся с этого телефона. Его три слова снова получит только ссылка или код, которые ты добавишь сам. Сверь код безопасности с тем, кого добавишь.';

  @override
  String get notThemSheetLineDesk => 'Чат, его сообщения и файлы удалятся с этого компьютера. Его три слова снова получит только ссылка или код, которые ты добавишь сам. Сверь код безопасности с тем, кого добавишь.';

  @override
  String get notThemRemove => 'Удалить и заблокировать';

  @override
  String get notThemDone => 'Удалено, ключ заблокирован';

  @override
  String get groupAdminGoneLine => 'Его админ удалён с этого телефона. Изменения группы к тебе больше не приходят.';

  @override
  String get groupAdminGoneLineDesk => 'Его админ удалён с этого компьютера. Изменения группы к тебе больше не приходят.';

  @override
  String get blockedKey => 'Заблокированный ключ';

  @override
  String get appKeyBlocked => 'Этот ключ заблокирован. Разблокируй его в настройках, в разделе «Заблокированные», чтобы добавить.';

  @override
  String get devLinkGone => 'Чат с Marios удалён. Чтобы начать новый, нажми «Написать Marios» в настройках.';

  @override
  String lockTooManyTriesFor(Object left) {
    return 'Слишком много попыток · $left';
  }

  @override
  String get gifBadge => 'GIF';

  @override
  String get gifPlay => 'Воспроизвести GIF';

  @override
  String get gifSentInside => 'Отправлено внутри сообщения';

  @override
  String get gifOptInTitle => 'Ищи GIF приватно';

  @override
  String get gifOptInLead => 'Поиску GIF нужен интернет, поэтому он выключен, пока ты его не захочешь.';

  @override
  String get gifOptInOverTor => 'Поиск через Tor';

  @override
  String get gifOptInThroughKryfo => 'Поиск через Kryfo';

  @override
  String get gifOptInAsksForYou => 'Сервер Kryfo запрашивает GIF-сервис за тебя. Сервис никогда тебя не видит, а сервер не хранит твои запросы.';

  @override
  String get gifOptInAsksForYouFast => 'Сервер Kryfo запрашивает GIF-сервис за тебя, поэтому сервис никогда тебя не видит. На режиме «Быстрый» наш сервер видит твой IP-адрес во время поиска и не хранит ни его, ни твои запросы.';

  @override
  String get gifOptInLikeAPhoto => 'GIF идёт зашифрованным, как фото. Телефон собеседника ничего не скачивает.';

  @override
  String get gifOptInOffWhenever => 'Выключается в любой момент';

  @override
  String get gifOptInWhereToTurnOff => 'Настройки, Приватность, Поиск GIF. GIF с телефона всегда работают и без него.';

  @override
  String get gifOptInWhereToTurnOffDesk => 'Настройки, Приватность, Поиск GIF. GIF с компьютера всегда работают и без него.';

  @override
  String get gifTurnOn => 'Включить поиск GIF';

  @override
  String get gifNotNow => 'Не сейчас';

  @override
  String gifAskOverTor(String brand) {
    return 'Поиск GIF идёт через сервер Kryfo по сети Tor. $brand никогда тебя не видит. Включить?';
  }

  @override
  String gifAskThroughKryfo(String brand) {
    return 'Поиск GIF идёт напрямую на сервер Kryfo, который на режиме «Быстрый» видит твой IP-адрес. $brand никогда тебя не видит. Включить?';
  }

  @override
  String get gifAskTurnOn => 'Включить';

  @override
  String get gifSearchOff => 'Поиск GIF выключен';

  @override
  String get gifSavedOnPhone => 'GIF, сохранённые на телефоне, лежат во вкладке *На этом телефоне*.';

  @override
  String get gifSavedOnPhoneDesk => 'GIF, сохранённые на компьютере, лежат во вкладке *На этом компьютере*.';

  @override
  String get gifTab => 'GIF';

  @override
  String get gifPhoneTab => 'На этом телефоне';

  @override
  String get gifPhoneTabDesk => 'На этом компьютере';

  @override
  String get gifSearchHint => 'Поиск GIF';

  @override
  String get gifClear => 'Очистить поиск';

  @override
  String get gifServiceNeverSeesYou => 'GIF-сервис никогда тебя не видит';

  @override
  String get gifTrending => 'Популярное';

  @override
  String get gifOffline => 'Tor ещё подключается. GIF появятся, как только он будет готов.';

  @override
  String get gifBusy => 'Сейчас слишком много запросов. Попробуй чуть позже.';

  @override
  String get gifUnreachable => 'GIF-сервис Kryfo не ответил.';

  @override
  String get gifNothingFound => 'GIF не найдены. Попробуй другие слова.';

  @override
  String get gifCouldNotLoadMore => 'Не удалось загрузить ещё';

  @override
  String get gifLoading => 'Загрузка GIF';

  @override
  String get gifCouldNotGet => 'Не удалось получить этот GIF. Попробуй ещё раз.';

  @override
  String gifPoweredBy(String brand) {
    return 'Powered by $brand';
  }

  @override
  String gifNeverSeesYou(String brand) {
    return 'Поиск через Kryfo, $brand никогда тебя не видит.';
  }

  @override
  String gifTileA11y(String number) {
    return 'GIF $number';
  }

  @override
  String get gifPhoneLine => 'GIF, сохранённые на этом телефоне. Ничего не уходит в сеть.';

  @override
  String get gifPhoneLineDesk => 'GIF, сохранённые на этом компьютере. Ничего не уходит в сеть.';

  @override
  String get gifPhoneChoose => 'Выбрать GIF';

  @override
  String get settingsGifSearch => 'Поиск GIF';

  @override
  String get settingsGifSearchHint => 'Выключен, пока ты его не включишь. Сервер Kryfo ищет за тебя, поэтому GIF-сервис никогда тебя не видит.';

  @override
  String get shareChooseChat => 'Выбрать чат';

  @override
  String get shareNoChats => 'Чатов пока нет';

  @override
  String get shareNoOne => 'Не с кем поделиться';

  @override
  String get shareCheckPhoto => 'Проверить это фото';

  @override
  String get shareCheckVideo => 'Проверить это видео';

  @override
  String get shareSendCleanLine => 'Скрытые данные сначала удаляются';

  @override
  String get shareCheckLine => 'Посмотрите, что в нём есть, прямо на этом телефоне';

  @override
  String shareFileOverLimit(String max) {
    return 'Файлы могут быть до $max. Этот больше.';
  }

  @override
  String get shareSendFile => 'Отправить этот файл?';

  @override
  String shareSendFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Отправить эти $count файла?',
      many: 'Отправить эти $count файлов?',
      few: 'Отправить эти $count файла?',
      one: 'Отправить эти $count файл?',
    );
    return '$_temp0';
  }

  @override
  String sharePhotoTooBig(String size, String max) {
    return 'Это фото весит $size. Kryfo готовит фото до $max.';
  }

  @override
  String sharePhotoOverLimit(String size, String max) {
    return 'Даже уменьшенное, это фото весит $size. Файлы в этом чате могут быть до $max.';
  }

  @override
  String get valveStillConnecting => 'Всё ещё подключаемся… Твои сообщения уйдут, как только связь вернётся.';

  @override
  String get valveCouldNotReconnect => 'Kryfo не смог переподключиться. Перезапуск это исправит, а сообщения сохранятся.';

  @override
  String get valveRestartKryfo => 'Перезапустить Kryfo';

  @override
  String get updateAvailable => 'Доступно обновление';

  @override
  String updateReady(String version) {
    return 'Kryfo $version можно скачать';
  }

  @override
  String get settingsCheckForUpdates => 'Проверять обновления';

  @override
  String get settingsCheckForUpdatesHint => 'Раз в день через Tor. Спрашивает у kryfo.app номер новой версии и ничего не отправляет о тебе.';

  @override
  String get settingsCheckNow => 'Проверить сейчас';

  @override
  String get settingsCheckNowBusy => 'Проверяем…';

  @override
  String get updateOpenPage => 'Открыть страницу загрузки';

  @override
  String get updateNewest => 'У тебя самый новый Kryfo';

  @override
  String get updateCouldNotCheck => 'Не удалось проверить. Попробуй позже.';

  @override
  String get voiceDisguiseHere => 'Изменять мой голос здесь';

  @override
  String get chatBlockScreenshots => 'Запретить скриншоты';

  @override
  String get chatShotsWhenTheyUpdate => 'Станет доступно, когда собеседник будет пользоваться последней версией Kryfo на телефоне';

  @override
  String get chatShotsWhenTheyUpdateDesk => 'Доступно в Kryfo для Android';

  @override
  String get chatShotsBothPhones => 'Kryfo запрещает скриншоты и запись экрана этого чата на обоих телефонах, а также копировать, пересылать и сохранять сообщения друг друга.';

  @override
  String get chatShotsBlocksBoth => 'Запрещает скриншоты и запись экрана на обоих телефонах, а также копировать, пересылать и сохранять сообщения друг друга.';

  @override
  String get chatShotsBlockedHere => 'Kryfo запрещает скриншоты в этом чате';

  @override
  String get chatShotsMenuNote => 'В этом чате нельзя копировать, пересылать и сохранять чужие сообщения';

  @override
  String get chatShotsKeptOpen => 'В этом чате нельзя открывать чужие файлы в других приложениях';

  @override
  String searchKeptMatches(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString совпадения · открой чат, чтобы увидеть',
      many: '$countString совпадений · открой чат, чтобы увидеть',
      few: '$countString совпадения · открой чат, чтобы увидеть',
      one: '$countString совпадение · открой чат, чтобы увидеть',
    );
    return '$_temp0';
  }

  @override
  String get savedKeptInChat => 'Из чата, где запрещены скриншоты · открой чат, чтобы увидеть';

  @override
  String get roomShotsMenuNote => 'В этой комнате нельзя копировать, пересылать и сохранять чужие сообщения';

  @override
  String get roomShotsKeptOpen => 'В этой комнате нельзя открывать чужие файлы в других приложениях';

  @override
  String get chatShotsYouTurnedOn => 'Ты включил(а) запрет скриншотов. Копировать, пересылать и сохранять сообщения друг друга тоже нельзя.';

  @override
  String get chatShotsYouTurnedOff => 'Ты выключил(а) запрет скриншотов';

  @override
  String get chatNowPostQuantum => 'Сообщения в этом чате теперь защищены постквантовым шифрованием';

  @override
  String chatShotsTheyTurnedOn(String name) {
    return '$name включил(а) запрет скриншотов. Копировать, пересылать и сохранять сообщения друг друга тоже нельзя.';
  }

  @override
  String chatShotsTheyTurnedOff(String name) {
    return '$name выключил(а) запрет скриншотов';
  }

  @override
  String get roomShotsBlocked => 'Kryfo запрещает скриншоты и запись экрана этой комнаты на каждом телефоне в ней, а также копировать, пересылать и сохранять чужие сообщения.';

  @override
  String get roomShotsBlockedDesk => 'В этой комнате нельзя копировать, пересылать и сохранять сообщения друг друга. Kryfo для Android также запрещает скриншоты и запись экрана.';

  @override
  String get roomShotsAlwaysOn => 'В комнате включено всегда, на каждом телефоне';

  @override
  String get roomShotsAlwaysOnDesk => 'В комнате включено всегда, в Kryfo для Android';

  @override
  String get homeShotsPerChat => 'Запрет скриншотов теперь настраивается в каждом чате.';

  @override
  String get homeShotsTurnOnForAll => 'Включить во всех твоих чатах?';

  @override
  String get homeShotsTurnOn => 'Включить везде';

  @override
  String get homeShotsLeaveOff => 'Оставить выключенным';

  @override
  String get homeShotsTheySeeIt => 'Kryfo запретит их и на втором телефоне, а копировать, пересылать и сохранять сообщения друг друга станет нельзя. Собеседник увидит, что это включил(а) ты.';

  @override
  String homeShotsTurnedOn(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kryfo теперь запрещает скриншоты в $countString чата',
      many: 'Kryfo теперь запрещает скриншоты в $countString чатах',
      few: 'Kryfo теперь запрещает скриншоты в $countString чатах',
      one: 'Kryfo теперь запрещает скриншоты в $countString чате',
    );
    return '$_temp0';
  }

  @override
  String get voiceDisguisedHere => 'Твой голос в этом чате изменён';

  @override
  String get voiceSlideUpToLock => 'Смахни вверх, чтобы закрепить';

  @override
  String get voiceStopRecording => 'Остановить запись';

  @override
  String get voiceDeleteNote => 'Удалить голосовое';

  @override
  String get voiceDisguised => 'Изменён';

  @override
  String get voiceYourVoice => 'Твой голос';

  @override
  String get voiceDisguiseThisNote => 'Изменить голос в этом сообщении';

  @override
  String get voiceNotDisguised => 'Не удалось изменить голос, поэтому сообщение не отправлено';

  @override
  String get voiceNoRoom => 'На телефоне недостаточно свободного места. Освободи немного места и попробуй снова.';

  @override
  String get voiceNoRoomDesk => 'На компьютере недостаточно свободного места. Освободи немного места и попробуй снова.';

  @override
  String get voiceNoRoomNotSent => 'Не хватило места, чтобы изменить голос, поэтому сообщение не отправлено';

  @override
  String get voiceDisguising => 'Голос меняется';

  @override
  String get voiceLockedNotSent => 'Kryfo заблокировался до отправки голосового сообщения, поэтому оно не отправлено';

  @override
  String get voiceNotSent => 'Голосовое сообщение не отправлено';

  @override
  String get settingsDisguiseByDefault => 'Изменять мой голос по умолчанию';

  @override
  String get settingsDisguiseByDefaultHint => 'В каждом чате это можно изменить в его меню';

  @override
  String get fileInstallerLine => 'Это установщик приложения. Устанавливай приложения только от тех, кому доверяешь.';

  @override
  String get fileAppInstaller => 'Установщик приложения';

  @override
  String get fileSaveToDevice => 'Сохранить на устройство';

  @override
  String get fileOpenHint => 'Откроется в другом приложении';

  @override
  String get fileSaved => 'Сохранено';

  @override
  String fileSavedIn(String place) {
    return 'Сохранено в $place';
  }

  @override
  String get fileSavedUnchecked => 'Сохранено, но Kryfo не смог проверить копию';

  @override
  String get fileNotSaved => 'Не удалось сохранить файл';

  @override
  String get fileNotSavedNoSpace => 'Не сохранено: там не хватает места';

  @override
  String fileTooBig(String size, String max) {
    return 'Этот файл весит $size. Файлы могут быть до $max.';
  }

  @override
  String get fileGoesAsItIs => 'Этот файл уйдёт как есть. Kryfo очищает фото, видео, файлы PDF, Office и OpenDocument, а также аудио.';

  @override
  String get fileSomeGoAsTheyAre => 'Фото, видео, документы и аудио очищаются. Остальные файлы отправляются как есть.';

  @override
  String get voiceStoppedAtLimit => 'Голосовые сообщения останавливаются на 30 минутах. Прослушай и отправь.';

  @override
  String get gettingMessagesHelperBody => 'Его сервер видит твой IP-адрес и когда приходят сообщения.\nНо не их содержание. Сразу и легко.';

  @override
  String get gettingMessagesHelperUseOnion => 'Перейти на «Приватный»';

  @override
  String get gettingMessagesHelperSetUp => 'Настроить';

  @override
  String get gettingMessagesHelperNote => 'К настоящим пробуждениям подмешиваются ложные, поэтому серверу помощника сложнее понять, когда приходят настоящие сообщения. Собственный сервер помощника сообщает нашему ретранслятору свой адрес. Скрытые чаты, комнаты сверх первых нескольких и время от времени обычный контакт, примерно один месяц из пяти, ждут проверки, которую Kryfo всё равно делает каждые 15 минут.';

  @override
  String get gettingMessagesHelperOnionOnly => 'Нужен «Приватный»';

  @override
  String get gettingMessagesHelperChecking => 'Проверяем…';

  @override
  String get gettingMessagesHelperRelayNotYet => 'Наш ретранслятор пока этого не предлагает';

  @override
  String get helperSheetNeedTitle => 'Нужно приложение-помощник';

  @override
  String get helperSheetNeedLine => 'Помощник держит одно лёгкое подключение для всех приложений и будит Kryfo, когда что-то приходит. Подойдёт любой помощник UnifiedPush, например ntfy.';

  @override
  String get helperSheetGetNtfy => 'Установить ntfy';

  @override
  String get helperSheetOtherApps => 'Другие помощники';

  @override
  String get helperSheetPickTitle => 'Выберите помощника';

  @override
  String get helperSheetPickLine => 'Kryfo просит его только разбудить приложение. Ваши сообщения через него не проходят.';

  @override
  String helperSheetSetUp(Object name) {
    return '$name настроен';
  }

  @override
  String helperSheetNoAnswer(Object name) {
    return '$name не ответил. Попробуйте ещё раз.';
  }

  @override
  String get homeHelperGoneTitle => 'Помощник удалён';

  @override
  String get homeHelperGoneLine => 'Kryfo проверяет почту каждые 15 минут, пока вы не выберете другой способ.';

  @override
  String get homeHelperGoneChoose => 'Выбрать другой способ';

  @override
  String get homeHelperRelayTitle => 'Ретранслятор больше не будит Kryfo';

  @override
  String get gettingMessagesHelperRefused => 'Наш ретранслятор сейчас не принимает часть регистраций этого телефона. Эти чаты приходят с проверкой каждые 15 минут, а Kryfo продолжает пробовать. Может помочь и другой помощник или другой сервер.';

  @override
  String albumLabel(Object count) {
    return 'Альбом · объектов: $count';
  }

  @override
  String albumCounter(Object at, Object total) {
    return '$at из $total';
  }

  @override
  String albumMore(Object count) {
    return 'Ещё $count';
  }

  @override
  String get albumOnItsWay => 'В пути';

  @override
  String get albumQuoted => 'Альбом';

  @override
  String get albumUnsendTitle => 'Отозвать этот альбом?';

  @override
  String get mediaSendAddMore => 'Добавить ещё';

  @override
  String get mediaSendRemove => 'Убрать';

  @override
  String get mediaSendProtect => 'Защитить от скриншотов';

  @override
  String get mediaSendProtectedOn => 'Защищено · скриншоты заблокированы';

  @override
  String mediaSendUpTo(Object count) {
    return 'Не больше $count за раз';
  }

  @override
  String get mediaSendVideo => 'Отправить видео';

  @override
  String get requestSenderMediaLater => 'Фото и файлы откроются, когда собеседник примет тебя: так безопаснее для вас обоих.';

  @override
  String get requestReceiverMediaLater => 'Фото и файлы откроются, когда ты примешь собеседника: так безопаснее для тебя.';

  @override
  String get groupEndedYou => 'Ты завершил(а) эту группу';

  @override
  String groupEndedBy(Object name) {
    return '$name завершил(а) эту группу';
  }

  @override
  String get groupEndedBar => 'Эта группа завершена';

  @override
  String get groupInfoEndGroup => 'Завершить группу';

  @override
  String get groupInfoEndThisGroup => 'Завершить эту группу для всех?';

  @override
  String get groupInfoEndGroupLine => 'Она удаляется у всех: её сообщения и медиа стираются с телефона каждого участника с обновлением.';

  @override
  String get groupInfoEndGroupLineDesk => 'Она удаляется у всех: её сообщения и медиа стираются с устройства каждого участника с обновлением.';

  @override
  String get groupInfoDeleteGroup => 'Удалить группу';

  @override
  String get groupInfoDeleteThisGroup => 'Удалить эту группу?';

  @override
  String get groupInfoDeleteGroupLine => 'Завершённая группа исчезнет из списка чатов.';

  @override
  String get groupEndedOldNotice => 'Я завершил(а) эту группу, так что писать в ней больше нельзя. Обнови Kryfo, чтобы видеть её завершённой.';

  @override
  String get groupInfoEndGroupDetail => 'Kryfo стирает её с телефона каждого участника, у которого есть обновление.';

  @override
  String get groupInfoEndGroupDetailDesk => 'Kryfo стирает её с устройства каждого участника, у которого есть обновление.';

  @override
  String get translateAction => 'Перевести';

  @override
  String get translateShowOriginal => 'Показать оригинал';

  @override
  String translateBarTo(Object language) {
    return 'Перевести · $language';
  }

  @override
  String get translateBarMore => 'Параметры перевода';

  @override
  String translateBarNever(Object language) {
    return 'Не предлагать · $language';
  }

  @override
  String get translateBarHide => 'Скрыть в этом чате';

  @override
  String get translateWorking => 'Перевод…';

  @override
  String get translateFailed => 'Не удалось перевести';

  @override
  String translateNotAvailable(String language) {
    return 'Перевод для языка «$language» пока недоступен';
  }

  @override
  String translateFrom(Object language) {
    return 'Перевод · $language';
  }

  @override
  String get translateViaEnglish => 'Переведено через английский';

  @override
  String get translateLangZh => 'Китайский';

  @override
  String translatePackTitle(Object language) {
    return 'Перевод на этом телефоне: $language';
  }

  @override
  String translatePackTitleDesk(Object language) {
    return 'Перевод на этом компьютере: $language';
  }

  @override
  String translatePackLine(Object language, Object size) {
    return 'Сообщения переводятся на этом телефоне и никуда с него не уходят. Для этого нужен языковой пакет «$language», около $size, который один раз скачивается через Tor.';
  }

  @override
  String translatePackLineDesk(Object language, Object size) {
    return 'Сообщения переводятся на этом компьютере и никуда с него не уходят. Для этого нужен языковой пакет «$language», около $size, который один раз скачивается через Tor.';
  }

  @override
  String translatePackLineFast(Object language, Object size) {
    return 'Сообщения переводятся на этом телефоне и никуда с него не уходят. Для этого нужен языковой пакет «$language», около $size, который один раз скачивается с нашего сервера.';
  }

  @override
  String translatePackLineFastDesk(Object language, Object size) {
    return 'Сообщения переводятся на этом компьютере и никуда с него не уходят. Для этого нужен языковой пакет «$language», около $size, который один раз скачивается с нашего сервера.';
  }

  @override
  String get translatePackNoLib => 'Перевод не работает на этом телефоне.';

  @override
  String get translatePackNoLibDesk => 'Перевод не работает на этом компьютере.';

  @override
  String translateDownload(Object size) {
    return 'Скачать · около $size';
  }

  @override
  String get translateDownloadAnyway => 'Всё равно скачать сейчас';

  @override
  String get translateResume => 'Продолжить загрузку';

  @override
  String translateProgress(Object done, Object total) {
    return '$done из $total';
  }

  @override
  String get translateFinishing => 'Проверка файлов…';

  @override
  String translateInstalled(Object size) {
    return 'На этом телефоне · $size';
  }

  @override
  String translateInstalledDesk(Object size) {
    return 'На этом компьютере · $size';
  }

  @override
  String get translateNeedsWifi => 'Включено «Только по Wi-Fi», а телефон не подключён к Wi-Fi.';

  @override
  String get translateNeedsWifiDesk => 'Включено «Только по Wi-Fi», а компьютер не подключён к Wi-Fi.';

  @override
  String get translateFailNoTor => 'Tor ещё не подключён. Попробуйте снова, когда он подключится.';

  @override
  String get translateFailNetwork => 'Загрузка прервалась. Попробуйте снова, и она продолжится с того же места.';

  @override
  String get translateFailBadFile => 'Файл не совпал с тем, что ожидает Kryfo, и был удалён. Попробуйте снова.';

  @override
  String get translateFailNoEngine => 'На этом телефоне нельзя скачать языковые пакеты.';

  @override
  String get translateFailNoEngineDesk => 'На этом компьютере нельзя скачать языковые пакеты.';

  @override
  String translatePaused(Object size) {
    return 'Пауза · скачано $size';
  }

  @override
  String get translateSettingsTitle => 'Перевод';

  @override
  String get translateSettingsRow => 'Перевод сообщений';

  @override
  String get translateSettingsHint => 'На этом телефоне, никогда на сервере';

  @override
  String get translateSettingsHintDesk => 'На этом компьютере, никогда на сервере';

  @override
  String get translatePacksSection => 'Языковые пакеты';

  @override
  String translateNotDownloaded(Object size) {
    return 'Не скачан · около $size';
  }

  @override
  String get translateDownloading => 'Скачивается через Tor';

  @override
  String get translateDownloadingFast => 'Скачивается...';

  @override
  String get translateLanguagesSection => 'Языки';

  @override
  String get translateMyLanguages => 'Языки, которые я читаю';

  @override
  String get translateMyLanguagesHint => 'Сообщения на этих языках не предлагается переводить.';

  @override
  String get translateInto => 'Переводить на';

  @override
  String get translateAppLanguage => 'Язык приложения';

  @override
  String get translateBehaviourSection => 'Загрузки и чаты';

  @override
  String get translateAutoDefault => 'Переводить чаты автоматически';

  @override
  String get translateAutoDefaultHint => 'Для чатов, где вы не настроили это сами. В каждом чате можно включить или выключить.';

  @override
  String get translateWifiOnly => 'Скачивать пакеты только по Wi-Fi';

  @override
  String get translatePrivacyTitle => 'Что остаётся в тайне';

  @override
  String get translatePrivacyNote => 'Перевод выполняется на этом телефоне. Сообщения никуда не отправляются для перевода. При скачивании пакета сервер узнаёт, какой это пакет. Загрузка идёт через Tor, поэтому сервер не знает, кто его запросил.';

  @override
  String get translatePrivacyNoteDesk => 'Перевод выполняется на этом компьютере. Сообщения никуда не отправляются для перевода. При скачивании пакета сервер узнаёт, какой это пакет. Загрузка идёт через Tor, поэтому сервер не знает, кто его запросил.';

  @override
  String get translatePrivacyNoteFast => 'Перевод выполняется на этом телефоне. Сообщения никуда не отправляются для перевода. При скачивании пакета сервер узнаёт, какой это пакет. На режиме «Быстрый» он приходит прямо с нашего сервера. Мы видим, какой это пакет, и ничего не записываем.';

  @override
  String get translatePrivacyNoteFastDesk => 'Перевод выполняется на этом компьютере. Сообщения никуда не отправляются для перевода. При скачивании пакета сервер узнаёт, какой это пакет. На режиме «Быстрый» он приходит прямо с нашего сервера. Мы видим, какой это пакет, и ничего не записываем.';

  @override
  String get translateAutoInChat => 'Переводить автоматически';

  @override
  String get translateAutoInChatHint => 'Сообщения на других языках показываются в переводе. Оригинал в одном касании.';

  @override
  String get translateAlwaysChat => 'Всегда переводить этот чат';

  @override
  String translateNeverDone(Object language) {
    return 'Сообщения остаются как есть · $language';
  }

  @override
  String get translateUndo => 'Отменить';

  @override
  String get translateNeverSection => 'Не предлагать';

  @override
  String get translateOfferAllAgain => 'Предлагать снова все';

  @override
  String get translateOfferAgain => 'Предлагать снова';

  @override
  String get translateOnHint => 'Предлагается под сообщениями на других языках';

  @override
  String get translatePrivacyKept => 'Переводы хранятся зашифрованными вместе с чатом на этом телефоне и удаляются вместе с ним.';

  @override
  String get translatePrivacyKeptDesk => 'Переводы хранятся зашифрованными вместе с чатом на этом компьютере и удаляются вместе с ним.';

  @override
  String get translateOffDeletes => 'Если выключить, сохранённые переводы удалятся.';

  @override
  String get bridgesNoneUntilOnion => 'Ничего, пока не включён Onion';

  @override
  String get bridgesRelayThisNetworkSees => 'Режим «Быстрый» проходит там, где Tor заблокирован, но эта сеть может видеть, что ты подключаешься к Kryfo.';

  @override
  String get settingsLicences => 'Лицензии';

  @override
  String get settingsLicencesValue => 'Из чего сделан Kryfo';

  @override
  String get licencesKryfoLine => 'Kryfo является свободной программой под лицензией GNU General Public License версии 3 или более поздней. Любой может читать, менять и распространять её код.';

  @override
  String get licencesSourceCode => 'Исходный код';

  @override
  String get licencesSignalTitle => 'Протокол Signal';

  @override
  String licencesSignalLine(String version) {
    return 'Kryfo содержит libsignal $version от Signal под лицензией GNU Affero General Public License версии 3. Её исходный код есть на github.com/signalapp/libsignal и рядом с каждым выпуском Kryfo.';
  }

  @override
  String get licencesAgplText => 'GNU AGPL 3.0, полный текст';

  @override
  String get licencesSignalSource => 'Исходный код libsignal';

  @override
  String get licencesParts => 'Компоненты с открытым кодом';

  @override
  String get licencesInSignal => 'В библиотеке Signal';

  @override
  String get licencesInApp => 'В приложении';

  @override
  String licencesPartCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString компонента',
      many: '$countString компонентов',
      few: '$countString компонента',
      one: '$countString компонент',
    );
    return '$_temp0';
  }

  @override
  String get licencesGplText => 'GNU GPL 3.0, полный текст';

  @override
  String get licencesInEngine => 'В сетевом движке';

  @override
  String get licencesLoadFailed => 'Не удалось загрузить';

  @override
  String get licencesInVoice => 'В распознавании голоса';

  @override
  String get licencesInTranslation => 'В переводе сообщений';

  @override
  String get settingsCopyLinkHint => 'Скопировать ссылку';

  @override
  String get motionNoRelayYet => 'РЕТРАНСЛЯТОРА ПОКА НЕТ';

  @override
  String get motionTheRouteIsUp => 'Маршрут построен';

  @override
  String get motionMessagesGoOnceARelay => 'Сообщения уйдут, как только ретранслятор ответит по этому маршруту.';

  @override
  String get motionOffline => 'НЕ В СЕТИ';

  @override
  String get motionNoNetwork => 'Нет сети';

  @override
  String get motionTorPicksUpAgain => 'Без сети ничего не уходит. Tor продолжит, как только она появится.';

  @override
  String deliveryModeStateLast(String state, Object last) {
    return '$state · $last';
  }

  @override
  String homeWaitingState(int count, String state) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count в очереди · $state',
    );
    return '$_temp0';
  }

  @override
  String get settingsIconAndNotifications => 'Значок и уведомления';

  @override
  String iconSettingsValue(String icon) {
    return '$icon, простые уведомления';
  }

  @override
  String get iconSectionTitle => 'Значок приложения';

  @override
  String get iconHint => 'Главный экран и список приложений показывают этот значок и это название вместо Kryfo.';

  @override
  String get iconHintKryfo => 'Выбери обычный значок и название для главного экрана и списка приложений.';

  @override
  String get iconWhatChanges => 'Что это меняет';

  @override
  String iconConfirmTitle(String name) {
    return 'Сменить значок на «$name»?';
  }

  @override
  String iconConfirmLine(String name) {
    return 'Kryfo закроется и откроется снова. Если значок пропадёт с главного экрана, найди «$name» среди приложений и поставь его обратно.';
  }

  @override
  String get iconConfirmButton => 'Сменить значок';

  @override
  String get iconNoPinLine => 'Кто нажмёт на него, увидит Kryfo. Задай PIN-код приложения, и вместо этого будет поле для PIN-кода.';

  @override
  String get iconSetPin => 'Задать PIN-код';

  @override
  String iconChanged(String name) {
    return 'Значок сменён на «$name»';
  }

  @override
  String iconPreviewLabel(String name) {
    return 'На главном экране будет «$name»';
  }

  @override
  String iconButtonLabel(String name) {
    return '$name, значок приложения';
  }

  @override
  String get notifShowAll => 'Имя и сообщение';

  @override
  String get notifShowNew => 'Только «Новое сообщение»';

  @override
  String get notifShowPlain => 'Простые';

  @override
  String get notifPlainHint => 'Без имени, без сообщения, без цветов Kryfo. Нейтральный значок и одна строка.';

  @override
  String get notifPlainLine => 'Что-то новое';

  @override
  String get notifPlainChannel => 'Оповещения';

  @override
  String get notifHeaderLimit => 'Вверху каждого уведомления по-прежнему написано Kryfo. Android не даёт приложениям это менять.';

  @override
  String get gettingMessagesWhatShows => 'Что видно в уведомлениях';

  @override
  String get iconSheetChangesTitle => 'Что меняется';

  @override
  String get iconSheetChanges => 'Значок и название на главном экране и в списке приложений, меню «Поделиться» и экран недавних приложений. С простыми уведомлениями ещё и то, что в них видно.';

  @override
  String get iconSheetStaysTitle => 'Что остаётся Kryfo';

  @override
  String get iconSheetStays => 'Верхняя строка каждого уведомления, страницы настроек и батареи телефона, магазин приложений и сам Kryfo, когда его кто-то открывает.';

  @override
  String get iconSheetGlance => 'Это выдержит взгляд на главный экран. От того, кто просматривает настройки телефона, это Kryfo не скроет.';

  @override
  String get iconSheetPrivateSpace => 'У телефона может быть свой способ скрыть приложения: личное пространство, в его настройках.';

  @override
  String get iconSheetSecureFolder => 'У телефона может быть свой способ скрыть приложения: защищённая папка, в его настройках.';

  @override
  String get iconSheetXiaomi => 'У телефона может быть свой способ скрыть приложения: скрытые приложения, в его настройках.';

  @override
  String get androidIconNotes => 'Заметки';

  @override
  String get androidIconWeather => 'Погода';

  @override
  String get androidIconTasks => 'Задачи';

  @override
  String get androidIconNews => 'Новости';

  @override
  String get androidServiceTitlePlain => 'Активно';

  @override
  String get lockStateUnlockPlain => 'Разблокировать';

  @override
  String get iconSheetSaves => 'Пока включён простой значок, новые фото, видео и файлы сохраняются с обычными названиями в обычные папки телефона. То, что уже сохранено, остаётся на месте.';

  @override
  String get deliveryModeGooglePush => 'Пуш от Google';

  @override
  String get deliveryModeGoogle => 'Google';

  @override
  String get notificationsLead => 'Как новые сообщения попадают на этот телефон, как звучат и что показывают. Это можно изменить когда угодно.';

  @override
  String get notificationsLeadDesk => 'Как новые сообщения попадают на этот компьютер, как звучат и что показывают. Это можно изменить когда угодно.';

  @override
  String get notificationsHowTheyReachYou => 'Как до тебя доходят сообщения';

  @override
  String get notificationsRecommended => 'Рекомендуем';

  @override
  String get notificationsGoogleBody => 'Google видит, когда твой телефон просыпается.\nНо не кто написал и что сказано.\nСразу и бережно к батарее.';

  @override
  String get notificationsGoogleOnFast => 'На режиме «Быстрый» наши серверы видят твой IP, пока будят телефон, но мы его никогда не храним.';

  @override
  String get notificationsGoogleStarting => 'Включаем…';

  @override
  String get notificationsGoogleNoStart => 'Пуш от Google не запустился. Проверь соединение и попробуй ещё раз.';

  @override
  String get notificationsGoogleNote => 'К настоящим пробуждениям подмешиваются ложные, поэтому Google сложнее понять, когда приходят настоящие сообщения. Наш ретранслятор хранит только адреса, которые не может связать между собой. Служба пушей работает на нашем втором сервере. Вместе два сервера могли бы их связать, а с помощью Google и с твоим аккаунтом Google. Изъять один недостаточно, но обоими управляем мы, так что мы могли бы. Если для тебя это важно, выбери другой способ. Скрытые чаты, комнаты сверх первых нескольких и время от времени обычный контакт, примерно один месяц из пяти, ждут проверки, которую Kryfo всё равно делает каждые 15 минут.';

  @override
  String get notificationsGoogleRefused => 'Наш ретранслятор сейчас не принимает часть регистраций этого телефона. Эти чаты приходят с проверкой каждые 15 минут, а Kryfo продолжает пробовать.';

  @override
  String get notificationsSoundAndVibration => 'Звук и вибрация';

  @override
  String get notificationsSoundHint => 'В настройках самого Android';

  @override
  String get notificationsEachShows => 'Уведомление показывает';

  @override
  String get notificationsBatteryTips => 'Советы по батарее';

  @override
  String get notificationsBatteryAllowed => 'Разрешено';

  @override
  String get notificationsBatteryNotYet => 'Не разрешено';

  @override
  String get notificationsMakerSwitch => 'Переключатель производителя';

  @override
  String get onboardingHowYourMessages => 'Как *путешествуют* твои сообщения.';

  @override
  String get onboardingRouteLead => 'Это можно изменить в любой момент в настройках.';

  @override
  String get onboardingRoutePrivateCost => 'Через Tor. Сообщение идёт несколько секунд.';

  @override
  String get onboardingRoutePrivateGain => 'Никто не узнаёт твой IP-адрес, даже наши серверы.';

  @override
  String get onboardingRouteFastCost => 'Наши серверы видят твой IP-адрес, пока ты подключён.\nТвоя сеть может видеть, что ты пользуешься Kryfo.';

  @override
  String get onboardingRouteFastGain => 'Без Tor: быстрее и бережнее к батарее.';

  @override
  String get onboardingRouteBlockedLead => 'Kryfo остаётся в Tor, если нужно, через мост.\n«Быстрый» есть в настройках, если понадобится.';

  @override
  String get onboardingRouteBlockedGain => 'Сам находит обход блокировок.';

  @override
  String get onboardingDeliveryHeadline => 'Когда *приходят* сообщения.';

  @override
  String get onboardingDeliveryLead => 'Это можно изменить когда угодно в разделе «Уведомления».';

  @override
  String get homeGoogleTitle => 'Пуш от Google уже здесь';

  @override
  String get homeGoogleLine => 'Сразу и бережно к батарее. Google видит, когда телефон будят, но не кто написал и что сказано.';

  @override
  String get homeGoogleUse => 'Включить';

  @override
  String get homeGoogleOn => 'Пуш от Google включён';

  @override
  String get homeGoogleGoneTitle => 'Пуш от Google недоступен';

  @override
  String get appNotificationsLink => 'Уведомления →';

  @override
  String devGooglePushes(int got, int low) {
    return 'Пуши Google $got · понижено $low';
  }

  @override
  String get passFieldLabel => 'Парольная фраза';

  @override
  String get padUseLetters => 'Ввести буквами';

  @override
  String get padUseDigits => 'Ввести цифрами';

  @override
  String get passWeak => 'Слабая';

  @override
  String get passFair => 'Средняя';

  @override
  String get passStrong => 'Надёжная';

  @override
  String passStrengthIs(Object level) {
    return 'Надёжность: $level';
  }

  @override
  String get lockKeyBusy => 'Чип безопасности телефона занят. Попробуйте ещё раз через минуту.';

  @override
  String get lockKeyLocked => 'Разблокируйте телефон один раз его собственным PIN-кодом и попробуйте снова.';

  @override
  String get lockKeyWaiting => 'Чип безопасности телефона ещё проверяет';

  @override
  String get lockKeyLost => 'Телефон потерял ключ, которым проверяются ваши PIN-коды, поэтому некоторые из них могут не открыть. Kryfo можно сбросить и восстановить из резервной копии.';

  @override
  String get lockKeyReset => 'Сбросить Kryfo';

  @override
  String get lockKeyResetTitle => 'Сбросить Kryfo?';

  @override
  String get lockKeyResetLine => 'Всё, что есть в Kryfo на этом телефоне, будет удалено, и Kryfo закроется. Затем можно восстановить резервную копию. Скрытые чаты вернутся только из копии, сделанной, пока они были открыты.';

  @override
  String get lockKeyResetSureTitle => 'Это нельзя отменить';

  @override
  String get lockKeyResetSureLine => 'Все чаты, ключи и настройки Kryfo на этом телефоне будут удалены прямо сейчас.';

  @override
  String get lockKeyResetSure => 'Удалить всё';

  @override
  String get flowVaultPassLine => 'Не меньше 12 символов. Клавиатура телефона видит, что вы вводите, поэтому выберите ту, что не запоминает и не синхронизирует слова.';

  @override
  String get flowVaultPassLineDesk => 'Не меньше 12 символов. Выберите ту, что вы больше нигде не используете.';

  @override
  String get flowVaultPassAgain => 'Та же парольная фраза ещё раз';

  @override
  String get cardTitle => 'Завершите обновление безопасности';

  @override
  String get cardLine => 'Если вы пользуетесь другими PIN-кодами, введите каждый здесь один раз.';

  @override
  String get cardType => 'Ввести PIN-код';

  @override
  String get cardAnswer => 'Готово. Введите ещё один или нажмите «Готово», когда закончите.';

  @override
  String get keyLine => 'Ваши PIN-коды работают только на этом телефоне. Если телефон когда-нибудь потеряет ключ, которым они проверяются, придётся сбросить Kryfo и восстановить резервную копию. Скрытые чаты вернутся только из копии, сделанной, пока они были открыты.';

  @override
  String get keyLineUnlocked => 'Ваши PIN-коды работают только на этом телефоне и только пока он разблокирован. Если телефон когда-нибудь потеряет ключ, которым они проверяются, придётся сбросить Kryfo и восстановить резервную копию. Скрытые чаты вернутся только из копии, сделанной, пока они были открыты.';

  @override
  String get keyLineScreenLock => 'Включите блокировку экрана на телефоне, чтобы эта защита действовала и тогда, когда он заблокирован.';

  @override
  String get fileServerTryLater => 'Файловый сервер сейчас заполнен. Попробуй чуть позже.';

  @override
  String fileTooBigUntilUpdate(String size, String max) {
    return 'Этот файл весит $size. В этом чате можно отправлять файлы до $max, пока все не обновят Kryfo.';
  }

  @override
  String fileOverUntilUpdate(String max) {
    return 'В этом чате можно отправлять файлы до $max, пока все не обновят Kryfo. Этот больше.';
  }

  @override
  String get fileDayLimit => 'Сегодня ты уже отправил много больших файлов. Попробуй завтра.';

  @override
  String get groupShotsBlocksAll => 'Запрещает скриншоты и запись экрана на каждом телефоне в этой группе, а также копировать, пересылать и сохранять сообщения друг друга.';

  @override
  String get groupShotsBlocksAllDesk => 'Запрещает здесь копировать, пересылать и сохранять сообщения друг друга. Kryfo для Android также запрещает скриншоты и запись экрана.';

  @override
  String get groupShotsStartsWhenAll => 'Ждём, когда все здесь смогут запрещать скриншоты на своём устройстве';

  @override
  String get groupShotsOnForAll => 'Включено для всех здесь';

  @override
  String get groupShotsOnForAllDesk => 'Включено в Kryfo для Android';

  @override
  String get groupShotsOffAdminOnly => 'Выключено. Изменить это может только админ';

  @override
  String get groupShotsWaitAdminOnly => 'Ждём, когда все здесь смогут запрещать скриншоты на своём устройстве. Изменить это может только админ';

  @override
  String get groupShotsOnAdminOnly => 'Включено для всех здесь. Изменить это может только админ';

  @override
  String get groupShotsOnAdminOnlyDesk => 'Включено в Kryfo для Android. Изменить это может только админ';

  @override
  String groupShotsWaitingFor(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ждёт $countString человека',
      many: 'Ждёт $countString человек',
      few: 'Ждёт $countString человек',
      one: 'Ждёт $countString человека',
    );
    return '$_temp0';
  }

  @override
  String get groupShotsWaitingTitle => 'Пока не охвачены';

  @override
  String get groupShotsWaitingHint => 'Запрет скриншотов распространится на всех, когда устройства этих людей смогут запрещать скриншоты. Нажмите на человека, чтобы удалить его из группы.';

  @override
  String get groupShotsNeedsUpdate => 'Пока не может запрещать скриншоты на своём устройстве или с тех пор не был в сети';

  @override
  String get groupShotsBlockedByYou => 'Заблокирован(а) тобой';

  @override
  String get groupShotsYouTurnedOnWait => 'Вы включили запрет скриншотов. Он заработает для всех, когда все здесь смогут запрещать скриншоты на своём устройстве.';

  @override
  String groupShotsTheyTurnedOnWait(String name) {
    return '$name включил(а) запрет скриншотов. Он заработает для всех, когда все здесь смогут запрещать скриншоты на своём устройстве.';
  }

  @override
  String get groupShotsStarted => 'Запрет скриншотов включён для всех здесь. Копировать, пересылать и сохранять сообщения друг друга тоже нельзя.';

  @override
  String get groupShotsStartedDesk => 'Запрет скриншотов включён в Kryfo для Android. Копировать, пересылать и сохранять сообщения друг друга тоже нельзя.';

  @override
  String get groupShotsPaused => 'Кто-то здесь пока не может запрещать скриншоты на своём устройстве. Запрет снова будет для всех, когда это станет возможно.';

  @override
  String get groupShotsCantYet => 'Пока не может запрещать скриншоты';

  @override
  String get groupShotsAddTitle => 'Всё равно добавить?';

  @override
  String get groupShotsAddPauses => 'Запрет скриншотов не будет действовать для всех здесь, пока они не смогут запрещать скриншоты на своём устройстве.';

  @override
  String get groupShotsLeaveStays => 'Запрет скриншотов останется как есть.';

  @override
  String get groupShotsBlockedHere => 'Kryfo запрещает скриншоты в этой группе';

  @override
  String get groupShotsBlockedHereDesk => 'В этой группе нельзя копировать, пересылать и сохранять';

  @override
  String get groupShotsMenuNote => 'В этой группе нельзя копировать, пересылать и сохранять чужие сообщения';

  @override
  String get groupShotsKeptOpen => 'В этой группе нельзя открывать чужие файлы в других приложениях';

  @override
  String get groupShotsOldNotice => 'Я включил(а) запрет скриншотов в этой группе. Твой Kryfo пока так не умеет, пожалуйста, обнови его.';

  @override
  String get captureShotTaken => 'Сделан скриншот. Больше никто об этом не узнал.';

  @override
  String get captureRecording => 'Этот экран записывается. Больше никто об этом не узнал.';

  @override
  String get settingsDevices => 'Устройства';

  @override
  String get devicesLinkedDevices => 'Связанные устройства';

  @override
  String get devicesThisPhoneOnly => 'Только этот телефон';

  @override
  String get devicesThisPhoneOnlyDesk => 'Только этот компьютер';

  @override
  String get devicesNameSeparator => ', ';

  @override
  String get devicesThisPhone => 'Этот телефон';

  @override
  String get devicesThisPhoneDesk => 'Этот компьютер';

  @override
  String get devicesOnlyThisPhone => 'Только этот телефон может связывать и удалять устройства';

  @override
  String get devicesOnlyThisPhoneDesk => 'Только этот компьютер может связывать и удалять устройства';

  @override
  String devicesLinkedOn(Object date) {
    return 'Связано $date';
  }

  @override
  String get devicesUsedToday => 'Использовалось сегодня';

  @override
  String get devicesUsedThisWeek => 'Использовалось на этой неделе';

  @override
  String get devicesUsedThisMonth => 'Использовалось в этом месяце';

  @override
  String get devicesNotUsedYet => 'Ещё не использовалось';

  @override
  String get devicesUnlinksToday => 'Отвяжется сегодня, если его не открыть';

  @override
  String get devicesUnlinksTomorrow => 'Отвяжется завтра, если его не открыть';

  @override
  String devicesUnlinksSoon(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String daysString = daysNumberFormat.format(days);

    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Отвяжется через $daysString дня, если его не открыть',
      many: 'Отвяжется через $daysString дней, если его не открыть',
      few: 'Отвяжется через $daysString дня, если его не открыть',
      one: 'Отвяжется через $daysString день, если его не открыть',
    );
    return '$_temp0';
  }

  @override
  String get devicesEmptyTitle => 'Kryfo на компьютере';

  @override
  String get devicesEmptyLine => 'Свяжите компьютер, чтобы читать и отправлять с него сообщения.';

  @override
  String get devicesContactsSeeNothing => 'Приложения ваших контактов не показывают ваши устройства.';

  @override
  String get devicesUnusedRule => 'Устройство, которое не открывали 30 дней, само отвязывается и стирает с себя ваши чаты.';

  @override
  String get devicesFull => 'Все места для устройств заняты. Удалите одно, чтобы связать другое.';

  @override
  String get devicesLinkADevice => 'Связать устройство';

  @override
  String get devicesRemoveAll => 'Удалить все другие устройства';

  @override
  String get devicesRemoveAllTitle => 'Удалить все другие устройства?';

  @override
  String get devicesRemoveAllLine => 'Когда приложения ваших контактов получат изменение, они перестанут получать новые сообщения и не смогут писать от вашего имени. На этом телефоне всё останется.';

  @override
  String get devicesRemoveAllYes => 'Удалить все';

  @override
  String get devicesRemovedAll => 'Теперь только этот телефон';

  @override
  String devicesRemoveTitle(Object name) {
    return 'Удалить $name?';
  }

  @override
  String get devicesRemoveLine => 'Когда приложения ваших контактов получат изменение, оно перестанет получать новые сообщения и не сможет писать от вашего имени. Оно сотрёт ваши чаты, когда в следующий раз выйдет в сеть.';

  @override
  String get devicesRemove => 'Удалить';

  @override
  String devicesRemoved(Object name) {
    return '$name удалено';
  }

  @override
  String get devicesRename => 'Переименовать';

  @override
  String devicesRenameTitle(Object name) {
    return 'Переименовать $name';
  }

  @override
  String get devicesRenameLine => 'Это имя видите только вы. Ваши контакты его не видят.';

  @override
  String get devicesNameComputer => 'Компьютер';

  @override
  String get devicesDeviceCode => 'Код устройства';

  @override
  String get devicesDeviceCodeLine => 'Тот же код виден на самом устройстве, в настройках.';

  @override
  String get devicesLinkStep1 => 'Откройте Kryfo на компьютере. Он покажет код.';

  @override
  String get devicesLinkStep2 => 'Отсканируйте код этим телефоном.';

  @override
  String get devicesLinkStep3 => 'Проверьте, что на обоих экранах одни и те же шесть цифр.';

  @override
  String get devicesHistory => 'История';

  @override
  String get devicesHistoryCopy => 'Перенести мои чаты';

  @override
  String get devicesHistoryCopyHint => 'Ваши сообщения, а также фото, видео и голосовые за последние 30 дней.';

  @override
  String get devicesHistoryNone => 'Только контакты и группы';

  @override
  String get devicesHistoryNoneHint => 'Они переносятся без сообщений.';

  @override
  String get devicesSkipMedia => 'Без фото и видео';

  @override
  String get devicesSkipMediaHint => 'Переносится только текст. Быстрее, и на устройстве меньше хранится.';

  @override
  String get devicesHiddenStay => 'Скрытые чаты и приманка остаются на этом телефоне.';

  @override
  String get devicesHiddenStayDesk => 'Скрытые чаты и приманка остаются на этом компьютере.';

  @override
  String get devicesScanCode => 'Сканировать код';

  @override
  String get devicesLinkReaching => 'Связываемся с устройством';

  @override
  String get devicesLinkReachingLine => 'Держите Kryfo открытым на обоих. Через Tor это может занять минуту.';

  @override
  String get devicesLinkCompare => 'Цифры совпадают?';

  @override
  String get devicesLinkCompareLine => 'Новое устройство тоже показывает шесть цифр. Связывайте, только если они те же.';

  @override
  String get devicesLinkMatch => 'Совпадают';

  @override
  String get devicesLinkNoMatch => 'Не совпадают';

  @override
  String get devicesLinkLinking => 'Связываем';

  @override
  String get devicesLinkLinkingLine => 'Настраиваем новое устройство. Держите оба открытыми.';

  @override
  String get devicesLinkDone => 'Устройство связано';

  @override
  String get devicesLinkDoneLine => 'Оно есть в разделе Связанные устройства. Там его можно переименовать или удалить.';

  @override
  String get devicesLinkUnreached => 'Не удалось связаться с устройством';

  @override
  String get devicesLinkUnreachedLine => 'Проверьте, что Kryfo открыт на новом устройстве и показывает код, и попробуйте снова.';

  @override
  String get devicesLinkStopped => 'Ничего не связано';

  @override
  String get devicesLinkStoppedLine => 'Цифры должны совпадать. Начните заново с новым кодом.';

  @override
  String get devicesLinkInterruptedLine => 'Связь прервалась. Начните заново с новым кодом.';

  @override
  String get devicesLinkAlreadyLine => 'Этот компьютер уже связан. Удалите его в разделе «Связанные устройства», затем свяжите снова.';

  @override
  String get scanLinkTitle => 'Сканировать код устройства';

  @override
  String get scanLinkPoint => 'Наведите на код на новом устройстве';

  @override
  String get scanLinkNotOne => 'Это не код для связи';

  @override
  String get onboardingLinkToMyPhone => 'Связать с моим телефоном';

  @override
  String get joinTitle => 'Связать с вашим телефоном';

  @override
  String get joinStep1 => 'Откройте Kryfo на телефоне.';

  @override
  String get joinStep2 => 'Откройте Настройки, затем Связанные устройства, затем Связать устройство.';

  @override
  String get joinStep3 => 'Отсканируйте этот код телефоном.';

  @override
  String get joinWaiting => 'Ждём ваш телефон';

  @override
  String get joinPreparing => 'Готовим ваш код';

  @override
  String get joinPreparingLine => 'Kryfo подключается. Код появится, как только этот компьютер будет в сети.';

  @override
  String get joinPreparingSlow => 'Первый запуск может занять минуту-другую, пока подключается Tor.';

  @override
  String get homeLinkedChatsComing => 'Ваши чаты ещё приходят с телефона.';

  @override
  String get joinCodeLife => 'Код действует десять минут.';

  @override
  String get joinCompareLine => 'Ваш телефон тоже показывает шесть цифр. Продолжайте, только если они те же.';

  @override
  String get joinLinking => 'Связываем с вашим телефоном';

  @override
  String get joinLinkingLine => 'Держите Kryfo открытым на телефоне, пока это не закончится.';

  @override
  String get joinDone => 'Связано с вашим телефоном';

  @override
  String get joinDoneLine => 'Новые сообщения теперь приходят и на это устройство. Номер ключа вашего аккаунта:';

  @override
  String get joinOpen => 'Открыть Kryfo';

  @override
  String get joinUnreached => 'Не удалось связаться с телефоном';

  @override
  String get joinUnreachedLine => 'Проверьте, что телефон в сети и Kryfo открыт, и попробуйте новый код.';

  @override
  String get devicesNewNotice => 'Связано новое устройство';

  @override
  String devicesNewNoticeLine(Object name, Object date) {
    return '$name связано с вашим аккаунтом $date. Откройте Связанные устройства, чтобы его увидеть.';
  }

  @override
  String get devicesNewNoticeMany => 'Новые устройства связаны';

  @override
  String devicesNewNoticeManyLine(Object names) {
    return '$names связаны с вашим аккаунтом. Откройте Связанные устройства, чтобы их увидеть.';
  }

  @override
  String get devicesNewNoticeOpen => 'Открыть';

  @override
  String get settingsLinkedToLine => 'Связано с вашим телефоном. Резервные копии и приглашения остаются на телефоне.';

  @override
  String get devicesYourPhone => 'Ваш телефон';

  @override
  String get desktopLockTitle => 'Kryfo заблокирован';

  @override
  String get desktopLockBody => 'Введите парольную фразу этого компьютера.';

  @override
  String get desktopLockNewTitle => 'Заблокировать Kryfo на этом компьютере';

  @override
  String get desktopLockNewBody => 'Kryfo будет спрашивать эту парольную фразу при каждом запуске. Она запирает ваши сообщения, фото, голосовые, файлы, контакты и ключи на этом компьютере.';

  @override
  String get desktopLockHonest => 'Тот, кто скопирует папку Kryfo, сможет перебирать парольные фразы на своём компьютере так быстро, как тот позволяет. Четыре и больше случайных слов выдержат. Короткая фраза не выдержит.';

  @override
  String get desktopLockForgot => 'Без парольной фразы здесь не открыть ни ваши сообщения, ни файлы, ни ключи, даже нам.';

  @override
  String get desktopLockField => 'Парольная фраза';

  @override
  String get desktopLockRepeat => 'Та же парольная фраза ещё раз';

  @override
  String get desktopLockSet => 'Заблокировать этой фразой';

  @override
  String get desktopLockOpen => 'Открыть Kryfo';

  @override
  String desktopLockShort(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Минимум символов: $countString';
  }

  @override
  String get desktopLockMismatch => 'Парольные фразы не совпадают';

  @override
  String get desktopLockWrong => 'Это не та парольная фраза';

  @override
  String get desktopLockFailed => 'Kryfo не смог открыть блокировку. Попробуйте запустить его снова.';

  @override
  String get desktopTrayQuit => 'Выйти из Kryfo';

  @override
  String get desktopTrayTip => 'Kryfo работает и принимает сообщения';

  @override
  String get desktopTrayLockedTip => 'Открой Kryfo, чтобы начать получать сообщения';

  @override
  String get desktopTrayStillRunning => 'Kryfo продолжает работать в области уведомлений. Выйти можно через его значок там.';

  @override
  String get desktopRunSection => 'На этом компьютере';

  @override
  String get desktopTrayHint => 'Сообщения приходят и при закрытом окне.';

  @override
  String get desktopTrayOffLine => 'Если закрыть окно, Kryfo завершится.\nСообщения придут, когда откроешь его снова.';

  @override
  String get desktopTrayNoneLine => 'У этого рабочего стола нет значка в области уведомлений.\nЕсли закрыть окно, Kryfo завершится.';

  @override
  String get desktopStartRow => 'Запускать вместе с компьютером';

  @override
  String get desktopStartHint => 'Kryfo запускается в области уведомлений, когда ты входишь в систему на этом компьютере.';

  @override
  String get desktopStartRefused => 'Этот компьютер не дал Kryfo запускаться вместе с ним.\nKryfo откроется, когда ты запустишь его сам.';

  @override
  String get desktopStartHeldOff => 'Windows отключил Kryfo в приложениях автозагрузки.\nВключи его в Параметрах Windows, Приложения, Автозагрузка.';

  @override
  String get desktopMicBlocked => 'Kryfo сможет записывать, когда Windows разрешит классическим приложениям доступ к микрофону: Параметры, Конфиденциальность и защита, Микрофон.';

  @override
  String get desktopMicNone => 'Подключи микрофон, чтобы записать голосовое.';

  @override
  String get desktopNoCamera => 'Kryfo пока не может пользоваться камерой на этом компьютере. Используйте ссылку или код.';

  @override
  String get desktopAlreadyOpen => 'Kryfo уже открыт на этом компьютере.';

  @override
  String get desktopFolderNotYours => 'Папка Kryfo принадлежит другой учётной записи на этом компьютере, поэтому Kryfo её не откроет.';

  @override
  String get desktopFolderNotPrivate => 'Kryfo не смог сделать свою папку доступной только вам, поэтому не откроется.';

  @override
  String get desktopLockOtherVersion => 'Эту блокировку создала другая версия Kryfo, которую эта прочитать не может.';

  @override
  String get desktopNoMemoryFolder => 'Kryfo нужна личная папка в памяти, пока он работает, а этот компьютер её не даёт, поэтому Kryfo не откроется.';

  @override
  String get inviteNotYet => 'Это приглашение ещё не действует. Проверьте время на телефоне.';

  @override
  String get inviteNotYetDesk => 'Это приглашение ещё не действует. Проверьте время на компьютере.';

  @override
  String get inviteExpired => 'Срок этого приглашения истёк. Попросите новое.';

  @override
  String get inviteDamaged => 'Это приглашение повреждено. Попросите новое.';

  @override
  String get helloSent => 'Запрос отправлен. Его увидят, когда будут в сети.';

  @override
  String get inviteNeeds06 => 'Нужен Kryfo 0.6 или новее.';

  @override
  String get helloSentOld => 'Запрос отправлен. Если у них старая версия Kryfo, им сначала нужно обновиться.';

  @override
  String get modesPickHow => 'Выбери, как идут твои сообщения. Это можно поменять в любой момент.';

  @override
  String get modesPrivate => 'Приватный';

  @override
  String get modesPrivateTag => 'Tor · мосты при необходимости';

  @override
  String get modesPrivateLine => 'Никто не узнаёт твой IP-адрес и кто ты, даже наши серверы. Сам находит обход блокировок.';

  @override
  String get modesDefault => 'По умолчанию';

  @override
  String get modesFastTag => 'Напрямую к нашим серверам';

  @override
  String get modesFastLine => 'Без Tor сообщения приходят быстрее и тратят меньше заряда. Наши серверы видят твой IP-адрес только пока ты подключён и никогда его не записывают и не хранят. Твои контакты его никогда не видят. Твоя сеть может видеть, что ты подключаешься к Kryfo.';

  @override
  String get modesFastConnected => 'Быстрый · подключено';

  @override
  String get modesFastConnecting => 'Быстрый · подключение';

  @override
  String get modesFastDown => 'Быстрый · наши серверы не отвечают';

  @override
  String get modesBackupReady => 'Запасной всегда наготове, так что связь не пропадёт, даже если один упадёт.';

  @override
  String get modesDetails => 'Подробнее';

  @override
  String get modesBothLine => 'Оба шифруют каждое сообщение сквозным шифрованием. Меняется только то, кто видит твой IP-адрес.';

  @override
  String get modesConnectionBridges => 'Подключение и мосты';

  @override
  String get modesWhatServersSee => 'Что видят наши серверы';

  @override
  String get serversTitle => 'Серверы режима «Быстрый»';

  @override
  String get serversLine => 'Каждое сообщение идёт сразу на оба сервера. Доставляет тот, кто ответит первым, а если один остановится, его подхватит второй.';

  @override
  String get serversOne => 'Сервер 1';

  @override
  String get serversTwo => 'Сервер 2 · другой хостинг';

  @override
  String get serversConnected => 'Подключён';

  @override
  String get serversConnecting => 'Подключение';

  @override
  String get serversNotAnswering => 'Не отвечает';

  @override
  String serversMs(int ms) {
    return '$ms мс';
  }

  @override
  String get serversQuicker => 'Быстрее';

  @override
  String get serversBackups => 'Публичные ретрансляторы';

  @override
  String get serversBackupsLine => 'Используются, пока Сервер 1 недоступен, и только через Tor, так что твой IP-адрес они не видят.';

  @override
  String get serversStandingBy => 'Наготове';

  @override
  String get serversInUse => 'Используются';

  @override
  String get homeMergedTitle => 'Ретранслятор и Быстрый теперь одно';

  @override
  String get homeMergedLine => 'Ты на режиме «Быстрый». Запасной сервер всегда наготове, так что связь не пропадёт, даже если один упадёт. Наши серверы видят твой IP-адрес, но никогда не видят, что ты пишешь.';

  @override
  String get homeMergedGotIt => 'Понятно';

  @override
  String get homeMergedUsePrivate => 'Лучше Приватный';

  @override
  String get homeOursDownTitle => 'Наши серверы не отвечают';

  @override
  String get homeOursDownLine => 'Через несколько минут, когда Tor пробьётся, сообщения пойдут ещё и через публичные ретрансляторы, а как только один из наших серверов ответит, снова через него.';

  @override
  String get homeUsePrivate => 'Приватный';

  @override
  String get homeSwitchedToPrivate => 'Включён Приватный';

  @override
  String get homeUseFast => 'Быстрый';

  @override
  String get homeSwitchedToFastRoute => 'Включён Быстрый';

  @override
  String get bridgesBridgeFirstFastSeen => 'Пусть Kryfo найдёт мост, который пройдёт. «Быстрый» тоже работает, но эта сеть может видеть, что ты подключаешься к Kryfo.';

  @override
  String get appServersNotAnswering => 'Серверы не отвечают';

  @override
  String get settingsPrivateTor => 'Приватный · Tor';

  @override
  String get seenOurServers => 'Наши серверы';

  @override
  String get seenOurServersCould => 'Наши серверы могут';

  @override
  String get seenIpWhy => 'В режиме «Приватный» всё уходит через Tor, и наши серверы видят выходной узел, а не тебя. В режиме «Быстрый» соединение идёт напрямую к двум нашим серверам: они видят твой IP-адрес, пока ты подключён, и ничего о нём не хранят. Пока первый недоступен, «Быстрый» использует ещё и публичные ретрансляторы, только через Tor.';

  @override
  String get chatAlbumItDisappearsWithNo => 'Удалится у всех.';

  @override
  String get groupChatAlbumItDisappearsWithNo => 'Удалится у всех.';

  @override
  String get homeInviteSomeone => 'Пригласить друга в Kryfo';

  @override
  String get onboardingInviteHeadline => 'Теперь *пригласи кого-нибудь*.';

  @override
  String get onboardingInviteLead => 'Отправь ссылку в любом мессенджере.\nОна откроет Kryfo или покажет, где его скачать.';

  @override
  String get onboardingInviteSomeone => 'Пригласить →';

  @override
  String get onboardingInviteGettingReady => 'Готовим ссылку…';

  @override
  String inviteShareText(Object myId, Object link, Object download) {
    return 'Добавь меня в Kryfo. Там меня зовут $myId\n\nНажми, чтобы добавить:\n$link\n\nЕщё нет Kryfo? Скачай здесь:\n$download\n\nKryfo — приватный мессенджер. Без номера телефона и без почты.';
  }

  @override
  String get inviteNotReady => 'Ссылка почти готова. Попробуй ещё раз чуть позже.';

  @override
  String get photoCropTitle => 'Переместите и масштабируйте';

  @override
  String get photoCropUse => 'Выбрать фото';

  @override
  String get photoCropLabel => 'Ваше фото в круге. Сведите пальцы, чтобы приблизить, проведите, чтобы сдвинуть';

  @override
  String get photoCouldNotUse => 'Попробуйте другое фото. Это не удалось прочитать.';

  @override
  String get photoTake => 'Сделать фото';

  @override
  String get photoChoose => 'Выбрать из галереи';

  @override
  String get photoPickFace => 'Выбрать лицо';

  @override
  String get photoView => 'Посмотреть фото';

  @override
  String get photoRemove => 'Удалить фото';

  @override
  String get photoYourPhoto => 'Ваше фото';

  @override
  String get photoYourPhotoLine => 'Его видят только ваши контакты, со сквозным шифрованием.';

  @override
  String get photoSetTheirs => 'Поставить фото';

  @override
  String get photoChangeTheirs => 'Сменить фото';

  @override
  String get photoOnlyHere => 'Только на этом телефоне';

  @override
  String get photoOnlyHereDesk => 'Только на этом компьютере';

  @override
  String photoForThem(Object name) {
    return 'Фото для $name';
  }

  @override
  String get photoOnlyHereLine => 'Его видите только вы. Оно остаётся на этом телефоне.';

  @override
  String get photoOnlyHereLineDesk => 'Его видите только вы. Оно остаётся на этом компьютере.';

  @override
  String photoOf(Object name) {
    return 'Фото $name';
  }

  @override
  String get groupPhotoTitle => 'Фото группы';

  @override
  String get groupPhotoLine => 'Его видят все в группе, со сквозным шифрованием.';

  @override
  String get historyChatStaysShots => 'Этот чат остаётся на твоём телефоне, потому что в нём запрещены скриншоты.';

  @override
  String chatDeviceOlderKryfo(String name) {
    return '$name пользуется более старой версией Kryfo. Отвечай с телефона до обновления.';
  }

  @override
  String chatDeviceNotYet(String name) {
    return '$name пока не может получать сообщения с этого компьютера. Ответь с телефона.';
  }

  @override
  String chatDeviceWaitingForApp(String name) {
    return 'Ждём, когда Kryfo у $name увидит этот компьютер. Пока отвечай с телефона.';
  }

  @override
  String chatDeviceQuietAWhile(String name) {
    return 'От $name давно не было сообщений. Пока отвечай с телефона.';
  }

  @override
  String get linkedClearHereOnly => 'Все сообщения здесь будут стёрты только с этого компьютера. Телефон их сохранит.';

  @override
  String get linkedDeleteHereOnly => 'Все сообщения и контакт исчезнут только с этого компьютера. Телефон сохранит чат.';

  @override
  String get linkedBlockHereOnly => 'Сообщения перестанут приходить на этот компьютер. Собеседнику об этом не сообщат. Заблокируйте его на телефоне, чтобы они не приходили и там.';

  @override
  String get historyCopyTitle => 'История чатов';

  @override
  String get historyCopyMaking => 'Готовим ваши чаты';

  @override
  String get historyCopyMakingLine => 'Телефон собирает то, что будет скопировано. Сейчас начнётся.';

  @override
  String get historyCopyGoing => 'Копируем ваши чаты';

  @override
  String get historyCopyGoingLine => 'Держите оба устройства в сети, пока копирование не закончится.';

  @override
  String historyCopySize(Object size) {
    return 'Всего $size';
  }

  @override
  String get historyCopyWaiting => 'Ждём другое устройство';

  @override
  String get historyCopyWaitingLine => 'Копирование продолжится само, когда оба устройства будут в сети.';

  @override
  String get historyCopyPaused => 'Копирование ненадолго остановилось';

  @override
  String get historyCopyPausedLine => 'Продолжится через минуту.';

  @override
  String get historyCopyWhole => 'Все сообщения и файлы перенесены';

  @override
  String get historyCopyWholeLine => 'Ничего не пропало.';

  @override
  String get historyCopyRows => 'Контакты и группы перенесены';

  @override
  String get historyCopyRowsLine => 'Они перенесены без сообщений. Новые сообщения появляются на устройстве с этого момента.';

  @override
  String get historyCopyGaps => 'Почти все чаты перенесены';

  @override
  String get historyCopyGapsLine => 'В этих чатах на новом устройстве меньше, чем на телефоне.';

  @override
  String historyCopyGapMessages(Object got, Object want) {
    return 'Сообщения: $got из $want';
  }

  @override
  String historyCopyGapFiles(Object got, Object want) {
    return 'Файлы: $got из $want';
  }

  @override
  String historyCopyLeft(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString элемента остались на телефоне',
      many: '$countString элементов остались на телефоне',
      few: '$countString элемента остались на телефоне',
      one: '$countString элемент остался на телефоне',
    );
    return '$_temp0';
  }

  @override
  String get historyCopyLeftWhy => 'Слишком большие или нечитаемые для копирования.';

  @override
  String historyCopyLeftChats(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString чата остались на телефоне',
      many: '$countString чатов остались на телефоне',
      few: '$countString чата остались на телефоне',
      one: '$countString чат остался на телефоне',
    );
    return '$_temp0';
  }

  @override
  String get historyCopyEnded => 'Копирование остановлено';

  @override
  String get historyCopyEndedLine => 'Больше ничего не придёт. Свяжите устройство заново для новой копии.';

  @override
  String get historyCopyFailed => 'Копирование не удалось завершить';

  @override
  String get historyCopyFailedLine => 'Свяжите устройство заново для новой копии.';

  @override
  String get historyCopyStays => 'Осталось на телефоне';

  @override
  String get historyCopySee => 'Посмотреть копию';

  @override
  String a11yPinDigits(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString цифры',
      many: '$countString цифр',
      few: '$countString цифры',
      one: '$countString цифра',
      zero: 'Нет цифр',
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
      other: '$countString символа',
      many: '$countString символов',
      few: '$countString символа',
      one: '$countString символ',
      zero: 'Нет символов',
    );
    return '$_temp0';
  }

  @override
  String get a11yBackupProgress => 'Ход резервного копирования';

  @override
  String get a11yRestoreProgress => 'Ход восстановления';

  @override
  String get a11yExportProgress => 'Ход экспорта';

  @override
  String get a11yLockFileProgress => 'Ход запирания';

  @override
  String get a11yCleanProgress => 'Ход очистки';

  @override
  String get a11yMessageActions => 'Действия с сообщением';

  @override
  String get a11yRecordVoiceNote => 'Записать голосовое сообщение';

  @override
  String get a11yRecording => 'Идёт запись';

  @override
  String a11yPhotoOn(String date) {
    return 'Фото, $date';
  }

  @override
  String a11yPhotoFrom(String name, String date) {
    return 'Фото от $name, $date';
  }

  @override
  String a11yVideoOn(String date) {
    return 'Видео, $date';
  }

  @override
  String a11yVideoFrom(String name, String date) {
    return 'Видео от $name, $date';
  }

  @override
  String a11yNewMessages(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString новых сообщения',
      many: '$countString новых сообщений',
      few: '$countString новых сообщения',
      one: '$countString новое сообщение',
    );
    return '$_temp0';
  }

  @override
  String get wideSelectChat => 'Выберите чат';

  @override
  String get wideSelectChatLine => 'Выберите чат в списке, чтобы начать писать.';

  @override
  String get wideListWidth => 'Ширина списка чатов';

  @override
  String transferDoneOf(String done, String total) {
    return '$done из $total';
  }

  @override
  String transferDoneLeft(String done, String left) {
    return '$done · $left';
  }

  @override
  String get transferLeftSoon => 'осталось меньше минуты';

  @override
  String transferLeftMinutes(String n) {
    return 'осталось около $n мин';
  }

  @override
  String transferLeftHours(String n) {
    return 'осталось около $n ч';
  }

  @override
  String transferSending(String detail) {
    return 'Отправка · $detail';
  }

  @override
  String transferReceiving(String detail) {
    return 'Получение · $detail';
  }

  @override
  String transferBoth(String detail) {
    return 'Отправка и получение · $detail';
  }

  @override
  String get transferPause => 'Пауза';

  @override
  String get transferPauseDownload => 'Приостановить загрузку';

  @override
  String get transferDownload => 'Скачать';

  @override
  String get transferResume => 'Продолжить';

  @override
  String get transferOnWifi => 'Скачается по Wi-Fi';

  @override
  String transferPausedAt(String detail) {
    return 'Пауза · $detail';
  }

  @override
  String transferWaitsWifiAt(String detail) {
    return 'Ждёт Wi-Fi · $detail';
  }

  @override
  String get transferTapToDownload => 'Нажми, чтобы получить';

  @override
  String transferSizeLine(String size, String state) {
    return '$size · $state';
  }

  @override
  String get transferNoteTitle => 'Передача файлов';

  @override
  String get transferChannel => 'Передача файлов';

  @override
  String get transferChannelLine => 'Видно, пока файлы отправляются или скачиваются. Никогда не называет чат или файл.';

  @override
  String get autoGetTitle => 'Автозагрузка';

  @override
  String get autoGetLine => 'Файлы приходят без нажатия, как настроено здесь. Ожидающий файл хранится для тебя на файловом сервере, не дольше недели.';

  @override
  String get autoGetPhotos => 'Фото';

  @override
  String get autoGetVideos => 'Видео';

  @override
  String get autoGetFiles => 'Файлы';

  @override
  String get autoGetAlways => 'По Wi-Fi и мобильной сети';

  @override
  String get autoGetWifi => 'Только по Wi-Fi';

  @override
  String get autoGetNever => 'Никогда, скачаю нажатием';

  @override
  String get autoGetVoice => 'Голосовые сообщения скачиваются всегда.';

  @override
  String get settingsFiles => 'Файлы';

  @override
  String get desktopLockAccountBody => 'Всё, что Kryfo хранит на этом компьютере, зашифровано. Он открывается с вашей учётной записью.';

  @override
  String get desktopLockAddPassphrase => 'Добавить парольную фразу';

  @override
  String get desktopLockWithoutPassphrase => 'Без неё любой, кто пользуется вашей учётной записью, может открыть Kryfo.';

  @override
  String get desktopLockKeyringRefused => 'Kryfo не смог сохранить свой ключ в связке ключей этого компьютера. Добавьте парольную фразу.';

  @override
  String get desktopKeyMissing => 'У этой учётной записи нет ключа к данным Kryfo. Резервная копия Kryfo вернёт всё. Если вы перенесли папку Kryfo, добавьте парольную фразу в той учётной записи, откуда она пришла, и скопируйте папку снова.';

  @override
  String get desktopKeyUnreachable => 'Kryfo сейчас не может получить свой ключ на этом компьютере. Разблокируйте связку ключей, если компьютер попросит, и попробуйте снова.';

  @override
  String get desktopPassRow => 'Парольная фраза на этом компьютере';

  @override
  String get desktopPassWindowsAccount => 'Защищено вашей учётной записью Windows';

  @override
  String get desktopPassKeyring => 'Защищено вашей связкой ключей';

  @override
  String get desktopPassOffBody => 'Kryfo открывается с вашей учётной записью.';

  @override
  String get desktopPassOnBody => 'Kryfo спрашивает эту парольную фразу при каждом запуске.';

  @override
  String get desktopPassChange => 'Сменить парольную фразу';

  @override
  String get desktopPassRemove => 'Убрать парольную фразу';

  @override
  String get desktopPassCurrent => 'Текущая парольная фраза';

  @override
  String get desktopPassNew => 'Новая парольная фраза';

  @override
  String get desktopPassStays => 'На этом компьютере нет связки ключей, которую Kryfo может использовать, поэтому парольная фраза остаётся.';

  @override
  String get desktopPassAdded => 'Парольная фраза добавлена';

  @override
  String get desktopPassRemoved => 'Парольная фраза убрана';

  @override
  String get desktopPassChanged => 'Парольная фраза изменена';

  @override
  String get desktopPassRemoveBody => 'Введите парольную фразу, чтобы убрать её. После этого Kryfo будет открываться с вашей учётной записью.';

  @override
  String get desktopKeyUnreachableWindows => 'Kryfo сейчас не может получить свой ключ из чипа безопасности этого компьютера. Попробуйте снова через минуту.';

  @override
  String get desktopLockAccountRefused => 'Kryfo не смог сохранить свой ключ в вашей учётной записи Windows. Добавьте парольную фразу.';

  @override
  String get desktopPassStaysWindows => 'Kryfo не смог сохранить свой ключ в вашей учётной записи Windows, поэтому парольная фраза остаётся.';

  @override
  String get desktopBackupCardTitle => 'Резервная копия время от времени';

  @override
  String get desktopBackupCardLine => 'Если что-то случится, резервная копия вернёт всё.';

  @override
  String get desktopBackupHint => 'Вернёт всё, если этот компьютер когда-нибудь сбросят.';

  @override
  String chatHealRestored(Object name) {
    return '$name заново настроил(а) Kryfo';
  }

  @override
  String chatHealNewSession(Object name) {
    return 'Устройство $name начало новую защищённую сессию';
  }

  @override
  String chatHealHeldLine(Object name) {
    return 'Ты уже проверял(а) $name. Ничего не отправляется, пока ты не сверишь код или не продолжишь чат. Сообщения от $name по-прежнему приходят.';
  }

  @override
  String get chatKeepChatting => 'Продолжить чат';

  @override
  String chatNeedsUpdateToChat(Object name) {
    return '$name нужно обновить Kryfo, чтобы продолжить чат';
  }

  @override
  String get restoreOlderTitle => 'Некоторые чаты встанут на паузу';

  @override
  String restoreOlderOne(Object name) {
    return 'У $name старая версия Kryfo. Ваш чат встанет на паузу, пока $name не обновит приложение.';
  }

  @override
  String restoreOlderTwo(Object first, Object second) {
    return 'У $first и $second старая версия Kryfo. Чаты с ними встанут на паузу, пока они не обновят приложение.';
  }

  @override
  String restoreOlderMany(Object first, Object second, int count) {
    return 'У $first, $second и ещё $count старая версия Kryfo. Чаты с ними встанут на паузу, пока они не обновят приложение.';
  }

  @override
  String settingsVersionAlpha(String version) {
    return '$version · альфа';
  }

  @override
  String get settingsDeskInTray => 'Работает в области уведомлений';

  @override
  String get settingsDeskWhileOpen => 'Пока Kryfo открыт';

  @override
  String get onboardingDeskRunTitle => 'Kryfo продолжает *работать*.';

  @override
  String get onboardingDeskRunLead => 'Закрой окно, и Kryfo будет ждать в области уведомлений.\nСообщения продолжат приходить.\nОба параметра можно изменить в настройках, в разделе «Уведомления».';

  @override
  String get savedLongPressAnyMessageDesk => 'Щёлкни правой кнопкой по любому сообщению и выбери «Сохранить», чтобы оно осталось здесь.';

  @override
  String get chatFailedTapToRetryDesk => 'Ошибка · щёлкни, чтобы повторить';

  @override
  String get groupChatTapToRetryDesk => '! Щёлкни для повтора';

  @override
  String get chatDropHereToSend => 'Отпусти здесь, чтобы отправить';

  @override
  String get chatDropHereToAdd => 'Отпустите здесь, чтобы добавить';

  @override
  String trayRemove(String name) {
    return 'Убрать $name';
  }

  @override
  String trayReadyToSend(Object count) {
    return 'Готово к отправке: $count';
  }

  @override
  String get trayPastedPicture => 'Вставленное изображение';

  @override
  String get voiceSeeTranscription => 'Показать текст';

  @override
  String get voiceTranscribing => 'Распознаём…';

  @override
  String get voiceHideTranscription => 'Скрыть';

  @override
  String get voiceShowOriginalOnly => 'Только оригинал';

  @override
  String get voiceCouldNotTranscribe => 'Не удалось разобрать слова';

  @override
  String get voiceNoSpeech => 'В этом сообщении нет речи';

  @override
  String get voiceTxNoMemory => 'Сейчас не хватает свободной памяти';

  @override
  String get voiceTranscriptLabel => 'Текст сообщения';

  @override
  String get voiceSettingsTitle => 'Голос в текст';

  @override
  String get voiceOnRow => 'Распознавать голосовые';

  @override
  String get voiceOnHint => 'Предлагается под каждым голосовым';

  @override
  String get voiceOffDeletes => 'Если выключить, сохранённые тексты удалятся.';

  @override
  String get voiceModelTitle => 'Модель речи';

  @override
  String voiceModelLine(Object size) {
    return 'Одна загрузка около $size для всех языков.';
  }

  @override
  String get voiceModelPrivacy => 'Скачивается через Tor и хранится на этом телефоне. Ваши голосовые никогда его не покидают.';

  @override
  String get voiceModelPrivacyDesk => 'Скачивается через Tor и хранится на этом компьютере. Ваши голосовые никогда его не покидают.';

  @override
  String get voiceModelFailNoTor => 'Tor ещё не подключён. Модель скачивается только через Tor, попробуйте снова, когда он подключится.';

  @override
  String get voiceModelRemoveTitle => 'Удалить модель речи?';

  @override
  String get voiceModelRemoveLine => 'Готовые тексты останутся. Для новых снова понадобится модель.';

  @override
  String get voiceKeptNote => 'Тексты хранятся зашифрованными вместе с чатом на этом телефоне и удаляются вместе с ним.';

  @override
  String get voiceKeptNoteDesk => 'Тексты хранятся зашифрованными вместе с чатом на этом компьютере и удаляются вместе с ним.';

  @override
  String get voiceNotNow => 'Не сейчас';

  @override
  String get linkCheckWaitLine => 'Отправка ждёт, пока не подтвердится, что этот компьютер связан.';

  @override
  String get unlinkedTitle => 'Это устройство отвязано';

  @override
  String get unlinkedRemovedLine => 'Ваш телефон удалил его из аккаунта, поэтому Kryfo стёр всё, что хранил здесь.';

  @override
  String get unlinkedUnusedLine => 'Его не открывали 30 дней, поэтому Kryfo стёр всё, что хранил здесь.';

  @override
  String get unlinkedSilentLine => 'Он 30 дней ничего не получал от вашего телефона, поэтому Kryfo стёр всё, что хранил здесь.';

  @override
  String get unlinkedClockLine => 'Его часы перевели назад, поэтому Kryfo стёр всё, что хранил здесь, чтобы защитить ваши чаты.';

  @override
  String get unlinkedBrokenLine => 'Kryfo не смог понять, когда его открывали в последний раз, поэтому стёр всё, что хранил здесь, чтобы защитить ваши чаты.';

  @override
  String get unlinkedSelfLine => 'Вы отвязали его, поэтому Kryfo стёр всё, что хранил здесь.';

  @override
  String get unlinkedAgainLine => 'Ваши чаты остаются на телефоне. Чтобы снова пользоваться Kryfo здесь, свяжите это устройство с телефоном.';

  @override
  String get unlinkedClose => 'Закрыть Kryfo';

  @override
  String get devicesLeave => 'Отвязать это устройство';

  @override
  String get devicesLeaveTitle => 'Отвязать это устройство?';

  @override
  String get devicesLeaveLine => 'Kryfo сообщит телефону и сотрёт всё, что хранит здесь. Ваши чаты останутся на телефоне.';

  @override
  String get devicesLeaveYes => 'Отвязать и стереть';

  @override
  String get devicesGoneNotice => 'Устройство удалено';

  @override
  String devicesGoneRemovedLine(Object name, Object date) {
    return '$name удалено из вашего аккаунта $date.';
  }

  @override
  String devicesGoneUnusedLine(Object name, Object date) {
    return '$name не использовалось 30 дней, поэтому $date его удалили из вашего аккаунта.';
  }

  @override
  String devicesGoneItselfLine(Object name, Object date) {
    return '$name само отвязалось $date и стёрло то, что хранило.';
  }

  @override
  String get devicesChangedNotice => 'Ваши устройства изменились';

  @override
  String get devicesChangedLine => 'Откройте Связанные устройства, чтобы увидеть, что изменилось.';

  @override
  String get devicesUnknownNotice => 'Устройство связано в другом месте';

  @override
  String get devicesUnknownLine => 'Другая копия Kryfo связала устройство с вашим аккаунтом. Этот телефон убрал его из вашего списка.';

  @override
  String get albumPrevious => 'Предыдущее';

  @override
  String get albumNext => 'Следующее';

  @override
  String get notesHoldHintDesk => 'Щёлкни правой кнопкой по заметке, чтобы скопировать или удалить её.';

  @override
  String get pinsNothingPinnedHereYetDesk => 'Здесь пока ничего не закреплено. Щёлкни правой кнопкой по сообщению и выбери «Закрепить», и оно будет ждать здесь всех в чате.';

  @override
  String get chatGalleryDesk => 'Изображения';

  @override
  String get groupChatGalleryDesk => 'Изображения';

  @override
  String get photoChooseDesk => 'Выбрать файл изображения';

  @override
  String get wallpaperFromYourPhotosDesk => 'Из файла изображения';

  @override
  String get notificationsSoundAndVibrationDesk => 'Звук';

  @override
  String get notificationsDeskSound => 'Звук уведомлений';

  @override
  String get notificationsDeskSoundKryfo => 'Звуки Kryfo';

  @override
  String get notificationsDeskSoundSystem => 'Системный звук';

  @override
  String get notificationsPlaySoundHint => 'При каждом уведомлении на этом компьютере';

  @override
  String bridgesShareBridgeN(String n) {
    return 'Поделиться мостом $n';
  }

  @override
  String get bridgesShareThisBridge => 'Поделиться этим мостом';

  @override
  String get bridgesShareItPrivately => 'Делитесь им лично, с теми, кому доверяете. Мост, которого нет на открытых страницах, работает дольше.';

  @override
  String get bridgesCopyBridge => 'Копировать мост';

  @override
  String get bridgesBridgeCopied => 'Мост скопирован';

  @override
  String get bridgesSendBridgeTo => 'Отправить мост';

  @override
  String get linkedAddOnPhone => 'Добавляйте людей на телефоне. Они появятся и здесь.';

  @override
  String get linkedGroupOnPhone => 'Создавайте группы на телефоне. Они появятся и здесь.';

  @override
  String get linkedLinkOnPhone => 'Откройте эту ссылку на телефоне.';

  @override
  String get linkedDoOnPhone => 'Сделайте это на телефоне.';

  @override
  String get linkedAskSent => 'Отправлено на телефон. Человек появится здесь, как только телефон его добавит.';

  @override
  String linkedAskAdded(String name) {
    return '$name теперь в контактах.';
  }

  @override
  String get linkedGroupAskSent => 'Отправлено на телефон. Группа появится здесь, как только телефон её создаст.';

  @override
  String get linkedChangeAskSent => 'Отправлено на телефон. Изменение появится здесь, как только телефон его внесёт.';

  @override
  String linkedGroupMade(String name) {
    return '$name теперь в ваших группах.';
  }

  @override
  String get linkedRemoveOnPhone => 'Удаляйте участников на телефоне.';

  @override
  String get groupMadeFromComputer => 'Создано на вашем компьютере.';

  @override
  String groupMadeFromNamed(String name) {
    return 'Создано на устройстве $name.';
  }

  @override
  String get tipsTitle => 'Поддержать Kryfo';

  @override
  String get tipsHeadline => 'Пусть Kryfo остаётся *бесплатным для всех*';

  @override
  String get tipsLine => 'Без рекламы, без инвесторов, без аккаунтов. Чаевые помогают платить за серверы и работу над Kryfo.';

  @override
  String get tipsLeave => 'Оставить чаевые';

  @override
  String get tipsYours => 'Уже твой';

  @override
  String get tipsAsking => 'Узнаём цены в Google Play';

  @override
  String get tipsBadgeOnly => 'Чаевые дают значок сторонника и больше ничего. Всё в Kryfo остаётся бесплатным для всех, с чаевыми или без.';

  @override
  String get tipsThroughPlay => 'Оплата идёт через Google Play. Мы никогда не видим ни данные твоей карты, ни твоё имя.';

  @override
  String get tipsBadgeStays => 'Значок живёт на этом телефоне. В разделе Я ты выбираешь, показывать ли его и видят ли его контакты.';

  @override
  String get tipsRestore => 'Вернуть мой значок';

  @override
  String get tipsRestoreLine => 'Уже оставлял чаевые? Значок вернётся на любом телефоне с тем же аккаунтом Google.';

  @override
  String tipsRestored(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'Твой значок сторонника снова с тобой',
        'patron': 'Твой значок мецената снова с тобой',
        'guardian': 'Твой значок хранителя снова с тобой',
        'other': 'Твой значок сторонника снова с тобой',
      },
    );
    return '$_temp0';
  }

  @override
  String get tipsNothingToRestore => 'С этого аккаунта Google чаевых пока не было';

  @override
  String get tipsUnavailable => 'Чаевые идут через Google Play. Они появятся здесь, как только Google Play заработает на этом телефоне.';

  @override
  String get tipsSoon => 'Чаевые скоро появятся здесь.';

  @override
  String get tipsPending => 'Google Play ещё завершает оплату. Значок придёт, как только она пройдёт.';

  @override
  String get tipsFailed => 'Google Play не завершил оплату. Попробуй ещё раз чуть позже.';

  @override
  String get tipsThanks => 'Спасибо';

  @override
  String tipsGranted(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'Теперь у тебя значок сторонника. Больше он ничего не открывает: всё в Kryfo остаётся бесплатным для всех.',
        'patron': 'Теперь у тебя значок мецената. Больше он ничего не открывает: всё в Kryfo остаётся бесплатным для всех.',
        'guardian': 'Теперь у тебя значок хранителя. Больше он ничего не открывает: всё в Kryfo остаётся бесплатным для всех.',
        'other': 'Теперь у тебя значок сторонника. Больше он ничего не открывает: всё в Kryfo остаётся бесплатным для всех.',
      },
    );
    return '$_temp0';
  }

  @override
  String tipsKept(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'Спасибо за чаевые. Твой значок сторонника остаётся, он выше.',
        'patron': 'Спасибо за чаевые. Твой значок мецената остаётся, он выше.',
        'guardian': 'Спасибо за чаевые. Твой значок хранителя остаётся, он выше.',
        'other': 'Спасибо за чаевые. Твой значок сторонника остаётся, он выше.',
      },
    );
    return '$_temp0';
  }

  @override
  String get tipsProfileCard => 'Оставь чаевые, чтобы Kryfo оставался независимым';

  @override
  String chatDeviceLinked(Object name) {
    return '$name связал(а) новое устройство';
  }

  @override
  String chatDeviceRemoved(Object name) {
    return '$name удалил(а) устройство';
  }

  @override
  String chatDeviceListUnchecked(Object name) {
    return 'Не удалось проверить список устройств $name';
  }

  @override
  String get notesDropToKeep => 'Отпусти здесь, чтобы сохранить';

  @override
  String get notesKeepAnything => 'Храни здесь текст, фото и файлы. Они появляются на всех твоих устройствах.';

  @override
  String get notesGoneEverywhere => 'Она будет стёрта со всех твоих устройств навсегда.';

  @override
  String get notesDeleteAllEverywhere => 'Все заметки будут стёрты со всех твоих устройств навсегда.';

  @override
  String get notesDeleteAllHereOnly => 'Все заметки будут стёрты только с этого устройства. На телефоне они останутся.';

  @override
  String get notesAddItem => 'Добавить фото или файл';

  @override
  String get notesVoiceNotKept => 'Голосовое сообщение не сохранено';

  @override
  String get handleOlderKryfo => 'У этого человека старая версия Kryfo. Попросите обновиться, а потом добавьте.';

  @override
  String groupMemberNeedsUpdate(Object name) {
    return 'У $name старая версия Kryfo. Нужно обновиться, чтобы получать здесь сообщения.';
  }

  @override
  String get groupMembersNeedUpdate => 'У некоторых участников старая версия Kryfo. Им нужно обновиться, чтобы получать здесь сообщения.';

  @override
  String get onboardingAlwaysOnNotice => 'Android требуется одно беззвучное постоянное уведомление, чтобы сообщения приходили, когда Kryfo закрыт.';

  @override
  String get toolsSendToAChat => 'Отправить в чат';

  @override
  String get toolsOneFileAtATime => 'По одному файлу';

  @override
  String get toolsLockThisFile => 'Запереть этот файл';

  @override
  String get toolsLockThisFileLine => 'Kryfo может запереть его паролем, чтобы открыть его мог только тот, кто его знает.';

  @override
  String get toolsDropHere => 'Перетащи файл сюда, чтобы открыть его в инструменте';

  @override
  String get toolsCopyPicture => 'Копировать изображение';

  @override
  String get toolsPictureCopied => 'Изображение скопировано';

  @override
  String get toolsCouldNotCopy => 'Не удалось скопировать изображение';

  @override
  String get cleanNotYetHere => 'Это изображение пока нельзя очистить здесь';

  @override
  String get cleanNotYetHereLine => 'В одном из следующих обновлений такие изображения будут очищаться и на компьютере. Твоё изображение осталось как было.';

  @override
  String get deskLinkRowHint => 'Пользуйтесь здесь Kryfo с вашего телефона';

  @override
  String get deskLinkHead => 'Пользуйтесь здесь Kryfo с вашего телефона';

  @override
  String get deskLinkLine => 'Этот компьютер будет показывать чаты и контакты с вашего телефона и отправлять от вашего имени.';

  @override
  String get deskLinkGoesTitle => 'Сначала этот компьютер будет стёрт';

  @override
  String get deskLinkGoesLine => 'Его собственный профиль, чаты и контакты на этом компьютере удаляются. Скрытые чаты, приманка и Заметки удаляются тоже. Файлы, сохранённые в ваших папках, останутся.';

  @override
  String get deskLinkBackupRow => 'Сначала резервная копия';

  @override
  String get deskLinkBackupHint => 'Сохраняет чаты этого компьютера в файл под парольной фразой не короче 12 символов';

  @override
  String get deskLinkConfirmLine => 'Профиль и чаты этого компьютера будут стёрты. Затем Kryfo откроется снова с кодом для сканирования.';

  @override
  String get deskLinkConfirmYes => 'Стереть и связать';

  @override
  String get deskLinkReplace => 'Заменить профиль этого компьютера';

  @override
  String get deskLinkErasing => 'Компьютер стирается';

  @override
  String get deskLinkErasingLine => 'Kryfo скоро откроется снова с кодом для сканирования.';

  @override
  String get deskLinkNotStarted => 'Не удалось начать связывание. Попробуй позже.';

  @override
  String get settingsLinkedToYourPhone => 'Связано с вашим телефоном';

  @override
  String get settingsLinkedPhoneHint => 'Резервные копии и приглашения остаются на телефоне';

  @override
  String get settingsUnlinkComputer => 'Отвязать этот компьютер';

  @override
  String get settingsUnlinkComputerTitle => 'Отвязать этот компьютер?';

  @override
  String get settingsUnlinkComputerLine => 'Чаты на этом компьютере удаляются. На телефоне остаётся всё.';

  @override
  String get metaReaderColourProfileName => 'название цветового профиля';

  @override
  String get cleanPixelMarksStay => 'Метки, скрытые в самих пикселях, например скрытые водяные знаки генераторов изображений, и всё, что видно на картинке, остаются как есть.';

  @override
  String translateOfferDownload(Object language, Object size) {
    return 'Скачать · $language ($size)?';
  }

  @override
  String translateLineDownloading(Object language) {
    return 'Скачивается · $language…';
  }

  @override
  String translateLineWaitsWifi(Object language) {
    return 'Ждёт Wi-Fi · $language';
  }

  @override
  String translateLineNotYet(Object language) {
    return 'Перевод сообщений пока недоступен · $language';
  }

  @override
  String get translateWaitsWifi => 'Ждёт Wi-Fi. Загрузка начнётся сама, как только телефон подключится к Wi-Fi.';

  @override
  String get translateWaitsWifiDesk => 'Ждёт Wi-Fi. Загрузка начнётся сама, как только компьютер подключится к Wi-Fi.';

  @override
  String get translateWaitsWifiShort => 'Ждёт Wi-Fi';

  @override
  String get translateWaitingTor => 'Ждёт Tor';

  @override
  String get translateStalled => 'Уже минуту ничего не приходит. Пробуем дальше.';

  @override
  String translatePackLineTwo(Object language, Object other, Object size) {
    return 'Сообщения переводятся на этом телефоне и никогда его не покидают. Для этого нужны языковые пакеты «$language» и «$other», вместе около $size, скачанные один раз через Tor.';
  }

  @override
  String translatePackLineTwoDesk(Object language, Object other, Object size) {
    return 'Сообщения переводятся на этом компьютере и никогда его не покидают. Для этого нужны языковые пакеты «$language» и «$other», вместе около $size, скачанные один раз через Tor.';
  }

  @override
  String translatePackLineTwoFast(Object language, Object other, Object size) {
    return 'Сообщения переводятся на этом телефоне и никогда его не покидают. Для этого нужны языковые пакеты «$language» и «$other», вместе около $size, скачанные один раз с нашего сервера.';
  }

  @override
  String translatePackLineTwoFastDesk(Object language, Object other, Object size) {
    return 'Сообщения переводятся на этом компьютере и никогда его не покидают. Для этого нужны языковые пакеты «$language» и «$other», вместе около $size, скачанные один раз с нашего сервера.';
  }

  @override
  String get translateLanguagesHint => 'Каждый скачивается один раз и потом переводит на этом телефоне';

  @override
  String get translateLanguagesHintDesk => 'Каждый скачивается один раз и потом переводит на этом компьютере';

  @override
  String get translateSuggested => 'Предложенные';

  @override
  String get translateMoreLanguages => 'Другие языки';

  @override
  String get translateWaysBoth => 'С английского и на английский';

  @override
  String get translateWaysInto => 'Переводит только на английский';

  @override
  String get translateWaysFrom => 'Переводит только с английского';

  @override
  String get translateGet => 'Скачать';

  @override
  String get translateRemove => 'Удалить';

  @override
  String translateRemoveTitle(Object language) {
    return 'Удалить · $language?';
  }

  @override
  String translateRemoveLine(Object size) {
    return 'Освободится $size. Сохранённые с ним переводы тоже удалятся. Скачать его снова можно в любой момент.';
  }

  @override
  String get translateResumeShort => 'Продолжить';

  @override
  String get translateTagApp => 'Язык приложения';

  @override
  String get translateTagRead => 'Вы его читаете';

  @override
  String get chatInboxAnswerFromPhone => 'Ответь в этом чате с телефона.';

  @override
  String get chatInboxSendsWhenPhoneOnline => 'Отправится, когда телефон будет в сети.';

  @override
  String get chatInboxFilesFromPhone => 'Файлы отправляй с телефона.';

  @override
  String get devicesManyAnswersNotice => 'Проверь свой компьютер';

  @override
  String devicesManyAnswersLine(String name, String count) {
    return '$name пытался отправить больше $count ответов за час. Если это был не ты, удали это устройство.';
  }

  @override
  String devicesManyDeletesLine(String name, String count) {
    return '$name пытался удалить больше $count твоих сообщений за час. Если это был не ты, удали это устройство.';
  }

  @override
  String get fileViewInKryfo => 'Открыть в Kryfo';

  @override
  String get fileOpenWith => 'Открыть в…';

  @override
  String get fileOpenWithNote => 'Другое приложение увидит этот файл. До тех пор Kryfo хранит его зашифрованным.';

  @override
  String get fileOtherAppKeepsCopy => 'Другое приложение сохранит его копию.';

  @override
  String fileFrom(String name) {
    return 'От $name';
  }

  @override
  String fileLines(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n строки',
      many: '$n строк',
      few: '$n строки',
      one: '$n строка',
    );
    return '$_temp0';
  }

  @override
  String get fileNotWords => 'Этот файл не текст. Его можно сохранить или открыть в другом приложении.';

  @override
  String fileShowsFirst(String size) {
    return 'Здесь показаны первые $size. Сохрани файл, чтобы прочитать его целиком.';
  }

  @override
  String filePages(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n страницы',
      many: '$n страниц',
      few: '$n страницы',
      one: '$n страница',
    );
    return '$_temp0';
  }

  @override
  String filePageOf(String page, String total) {
    return '$page / $total';
  }

  @override
  String filePage(String page) {
    return 'Страница $page';
  }

  @override
  String get fileSearchIn => 'Поиск в файле';

  @override
  String get fileSearchHint => 'Найти слова в этом PDF';

  @override
  String get fileCopyOutside => 'Копия сохраняется вне Kryfo.';

  @override
  String fileSheets(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n листа',
      many: '$n листов',
      few: '$n листа',
      one: '$n лист',
    );
    return '$_temp0';
  }

  @override
  String fileSlides(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n слайда',
      many: '$n слайдов',
      few: '$n слайда',
      one: '$n слайд',
    );
    return '$_temp0';
  }

  @override
  String get fileFindHint => 'Найти в этом файле';

  @override
  String fileTableRows(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n строки',
      many: '$n строк',
      few: '$n строки',
      one: '$n строка',
    );
    return '$_temp0';
  }

  @override
  String get fileShowTable => 'Показать таблицей';

  @override
  String get fileShowText => 'Показать текстом';

  @override
  String fileTableRow(String n) {
    return 'Строка $n';
  }

  @override
  String fileTableShowsRows(String n) {
    return 'Здесь показаны первые $n строк. Другое приложение откроет все.';
  }

  @override
  String fileTableShowsColumns(String n) {
    return 'Здесь показаны первые $n столбцов. Другое приложение откроет все.';
  }

  @override
  String get filePictureNotHere => 'Kryfo не может показать это изображение здесь. Его можно сохранить или открыть в другом приложении.';

  @override
  String get fileSvgSimple => 'Показано в простом виде. Другое приложение покажет все детали.';

  @override
  String get fileZoomIn => 'Увеличить';

  @override
  String get fileZoomOut => 'Уменьшить';

  @override
  String get filePdfLocked => 'У этого PDF есть пароль. Открой его в другом приложении, чтобы прочитать.';

  @override
  String get filePdfUnreadable => 'Kryfo не может показать этот PDF. Его можно сохранить или открыть в другом приложении.';

  @override
  String get soundOpenPlayer => 'Открывает плеер';

  @override
  String get soundSpeed => 'Скорость воспроизведения';

  @override
  String get soundClosePlayer => 'Закрыть плеер';

  @override
  String get soundPlayingInKryfo => 'Играет в Kryfo';

  @override
  String get soundBack15 => 'Назад на 15 секунд';

  @override
  String get soundForward15 => 'Вперёд на 15 секунд';

  @override
  String get soundRepeat => 'Повтор';

  @override
  String get soundUpNext => 'Далее';

  @override
  String soundVoiceFrom(String name) {
    return 'Голосовое от $name';
  }

  @override
  String get sendSheetTo => 'Отправить:';

  @override
  String get sendSheetCleaned => 'Очищается перед отправкой';

  @override
  String get sendSheetCleanedSome => 'Фото и видео очищаются';

  @override
  String get sendSheetFiles => 'Файлы';

  @override
  String get sendSheetRecent => 'Недавние';

  @override
  String get sendSheetChoosePhotos => 'Выбрать фото и видео';

  @override
  String get sendSheetBrowseFiles => 'Все файлы на этом телефоне';

  @override
  String get sendSheetNoRecent => 'Здесь появятся файлы, которые ты отправляешь и получаешь в чатах.';

  @override
  String sendSheetChosen(String n) {
    return 'Выбрано, номер $n';
  }

  @override
  String get sendSheetAsFile => 'Отправить файлом';

  @override
  String get sendSheetAsFileLine => 'Исходное качество, без сжатия';

  @override
  String sendSheetSend(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Отправить $n',
    );
    return '$_temp0';
  }

  @override
  String sharedWith(String name) {
    return 'Общее с $name';
  }

  @override
  String sharedIn(String name) {
    return 'Общее в $name';
  }

  @override
  String get sharedTabMedia => 'Медиа';

  @override
  String get sharedTabFiles => 'Файлы';

  @override
  String get sharedTabVoice => 'Голосовые';

  @override
  String get sharedTabLinks => 'Ссылки';

  @override
  String get sharedNoPhotos => 'Здесь появятся фото из этого чата.';

  @override
  String get sharedNoFiles => 'Здесь появятся файлы из этого чата.';

  @override
  String get sharedNoVoice => 'Здесь появятся голосовые из этого чата.';

  @override
  String get sharedNoLinks => 'Здесь появятся ссылки из этого чата.';

  @override
  String get sharedYourVoice => 'Твоё голосовое';

  @override
  String get sharedOpensLink => 'Открывает ссылку в другом приложении';

  @override
  String voiceSpeedLabel(String speed) {
    return '${speed}x';
  }

  @override
  String voiceSpeedA11y(String speed) {
    return 'Скорость воспроизведения $speed';
  }

  @override
  String voiceSeekValue(String at, String total) {
    return '$at из $total';
  }

  @override
  String get chatReactHeart => 'Отреагировать сердцем';

  @override
  String get homeDraftLabel => 'Черновик:';

  @override
  String homeDraftA11y(String text) {
    return 'Черновик: $text';
  }

  @override
  String handleSuggestFree(String handle) {
    return '@$handle свободно, выбрать';
  }

  @override
  String get notifRequestsChannel => 'Запросы на переписку';

  @override
  String get notifRequestsChannelLine => 'Первые сообщения от тех, кого ты ещё не добавил';

  @override
  String get notifRequestPopups => 'Всплывающие уведомления о запросах';

  @override
  String get notifRequestPopupsHint => 'Включено: новый запрос всплывает со звуком. Выключено: он тихо ждёт в уведомлениях.';

  @override
  String homeGroupLine(String name, String preview) {
    return '$name: $preview';
  }

  @override
  String get bannerOpen => 'Открыть чат';

  @override
  String bannerOpenWith(String name) {
    return 'Открыть чат: $name';
  }

  @override
  String bannerNewMessages(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString нового сообщения',
      many: '$countString новых сообщений',
      few: '$countString новых сообщения',
      one: '$countString новое сообщение',
    );
    return '$_temp0';
  }

  @override
  String get composerSendSilent => 'Отправить без звука';

  @override
  String get composerSendHoldHint => 'Удерживайте для других вариантов';

  @override
  String get homeGroupShotsLine => 'Сообщение';

  @override
  String get autoGetFilesWait => 'Файлы скачиваются, когда вы на них нажимаете.';

  @override
  String fileSetGetAll(String size) {
    return 'Скачать все · $size';
  }

  @override
  String fileSetGetting(String done, String total) {
    return 'Скачано $done из $total';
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
      other: 'К отправке: $n',
    );
    return '$_temp0';
  }

  @override
  String get trayHint => 'Удерживайте файл, чтобы переименовать его. Каждый файл очищается перед отправкой.';

  @override
  String get trayHintSome => 'Удерживайте файл, чтобы переименовать его. Фото и видео очищаются. Остальные файлы отправляются как есть.';

  @override
  String get trayTimeSoon => 'Меньше минуты через Tor';

  @override
  String trayTimeMinutes(String n) {
    return 'Около $n мин через Tor';
  }

  @override
  String get trayTimeSoonDirect => 'Меньше минуты';

  @override
  String trayTimeMinutesDirect(String n) {
    return 'Около $n мин';
  }

  @override
  String get torNeedsTrying => 'Нужно подключение к Tor, пробуем…';

  @override
  String trayMost(String size) {
    return 'до $size на файл';
  }

  @override
  String get trayRenameHint => 'Удерживайте, чтобы переименовать';

  @override
  String get trayRenameTitle => 'Переименовать файл';

  @override
  String get traySpoiler => 'Спойлер';

  @override
  String get filesSearchHint => 'Поиск файлов по имени';

  @override
  String get filesClearSearch => 'Очистить поиск';

  @override
  String get filesAllTypes => 'Все типы';

  @override
  String get filesTypeTitle => 'Показать файлы типа';

  @override
  String get filesTypeDocs => 'Документы';

  @override
  String get filesTypeCode => 'Код и текст';

  @override
  String get filesTypeAudio => 'Аудио';

  @override
  String get filesTypeVideo => 'Видео';

  @override
  String get filesTypeArchives => 'Архивы';

  @override
  String get filesTypeOther => 'Другие файлы';

  @override
  String get filesFromAnyone => 'От всех';

  @override
  String filesFrom(String name) {
    return 'От: $name';
  }

  @override
  String get filesFromTitle => 'Показать файлы от';

  @override
  String get filesSomeone => 'Участник';

  @override
  String get filesNewest => 'Сначала новые';

  @override
  String get filesOldest => 'Сначала старые';

  @override
  String get filesLargest => 'Сначала большие';

  @override
  String get filesOrderTitle => 'Сортировать файлы';

  @override
  String get filesOnPhone => 'На этом телефоне';

  @override
  String filesCount(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n файлов',
      few: '$n файла',
      one: '$n файл',
    );
    return '$_temp0';
  }

  @override
  String get filesNoMatch => 'Попробуйте другое имя или фильтр.';

  @override
  String get filesOpen => 'Открыть';

  @override
  String get filesShowInChat => 'Показать в чате';

  @override
  String get spoilerLabel => 'Фото под спойлером';

  @override
  String get spoilerTapToSee => 'Нажмите, чтобы увидеть';

  @override
  String get selectStart => 'Выбрать';

  @override
  String get selectDone => 'Завершить выбор';

  @override
  String selectCount(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Выбрано: $n',
    );
    return '$_temp0';
  }

  @override
  String get filesRemoveDownload => 'Удалить загрузку';

  @override
  String get filesRemoveDownloadLine => 'Так освободится место на этом телефоне. Сообщение останется. Скачать файл снова не получится: попросите отправить его ещё раз, если он нужен.';

  @override
  String get filesRemoveDownloadYes => 'Удалить';

  @override
  String get fileNotHere => 'Удалено с этого телефона';

  @override
  String sendSheetDiscardTitle(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Отменить $n файлов?',
      few: 'Отменить $n файла?',
      one: 'Отменить $n файл?',
    );
    return '$_temp0';
  }

  @override
  String get sendSheetDiscardLine => 'Пока ничего не отправлено.';

  @override
  String get sendSheetDiscard => 'Отменить';

  @override
  String get sendSheetKeep => 'Оставить';

  @override
  String get fileDocUnreadable => 'Этот документ нельзя показать здесь. Его можно сохранить или открыть в другом приложении.';

  @override
  String get fileDocCut => 'Остальная часть документа слишком длинная, чтобы показать её здесь.';

  @override
  String get mediaProgressPreparingNow => 'Подготовка';

  @override
  String get mediaProgressFinishing => 'Завершение';

  @override
  String archiveMore(String n) {
    return '+ ещё $n';
  }

  @override
  String archiveUnpacked(String size) {
    return '$size в распакованном виде';
  }

  @override
  String get archiveProtected => 'Защищён';

  @override
  String get settingsShareMenu => 'Показывать чаты в меню «Поделиться»';

  @override
  String get settingsShareMenuHint => 'Ваши последние чаты появляются по имени, когда вы делитесь из другого приложения.';

  @override
  String get settingsShareMenuHintLocked => 'Ваши последние чаты появляются по имени в меню «Поделиться» других приложений, только пока Kryfo разблокирован.';

  @override
  String get settingsShareMenuDisguised => 'Ваши чаты остаются вне меню «Поделиться», пока у Kryfo другой значок.';

  @override
  String get connCheckTitle => 'Проверить подключение';

  @override
  String get connCheckLine => 'Это всё, чем можно поделиться: как Tor выходит отсюда, сколько это заняло и что не прошло. Без IP-адреса, без местоположения, без строк мостов, без идентификаторов устройства. Ничего не уйдёт, пока вы сами не скопируете или не отправите.';

  @override
  String get connCheckEnglish => 'Отчёт на английском, чтобы везде читался одинаково.';

  @override
  String get connCheckAgain => 'Проверить снова';

  @override
  String get connCheckSend => 'Отправить Marios';

  @override
  String get storyRow => 'Поделитесь своей историей';

  @override
  String get storyHint => 'Почему вы пользуетесь Kryfo, своими словами. Истории публикуются только с вашего согласия.';

  @override
  String get storyHintAnon => 'Почему вы пользуетесь Kryfo, своими словами. Можно писать анонимно, а истории публикуются только с вашего согласия.';

  @override
  String get storyTemplate => 'Почему я пользуюсь Kryfo:\n\nЧто заблокировано там, где я живу:\n\nРегион (по желанию):\n';

  @override
  String get chatFindingMessage => 'Ищем сообщение';

  @override
  String get chatMessageGone => 'Этого сообщения больше нет.';

  @override
  String get gifFavTab => 'Избранное';

  @override
  String get gifFavAdd => 'Добавить в избранное';

  @override
  String get gifFavAdded => 'Добавлено в избранное';

  @override
  String get gifFavCouldNotAdd => 'Не удалось добавить в избранное. Попробуй ещё раз.';

  @override
  String get gifFavRemove => 'Убрать из избранного';

  @override
  String get gifFavRemoved => 'Убрано из избранного';

  @override
  String get gifFavEdit => 'Изменить избранное';

  @override
  String get gifFavEditTitle => 'Твоё *избранное*';

  @override
  String get gifFavEditHint => 'Удерживай и перетаскивай, чтобы поменять порядок. Нажми на крестик, чтобы убрать.';

  @override
  String get gifFavKept => 'Хранится на этом телефоне, зашифровано. Работает без поиска GIF.';

  @override
  String get gifFavKeptDesk => 'Хранится на этом компьютере, зашифровано. Работает без поиска GIF.';

  @override
  String get gifFavEmptyTitle => 'В избранном пока пусто';

  @override
  String get gifFavEmptyLine => 'Удерживай GIF в чате или во вкладке GIF, чтобы добавить его сюда.';

  @override
  String get gifFavMoveEarlier => 'Переместить раньше';

  @override
  String get gifFavMoveLater => 'Переместить позже';

  @override
  String gifFavTileA11y(String number) {
    return 'Избранный GIF $number';
  }

  @override
  String get groupPhotoRowHint => 'Его видят все в группе';

  @override
  String get groupPhotoYouChanged => 'Вы сменили фото группы';

  @override
  String groupPhotoTheyChanged(String name) {
    return '$name сменил(а) фото группы';
  }

  @override
  String get groupPhotoYouRemoved => 'Вы убрали фото группы';

  @override
  String groupPhotoTheyRemoved(String name) {
    return '$name убрал(а) фото группы';
  }

  @override
  String get docTraceNames => 'имена авторов';

  @override
  String get docTraceDates => 'даты';

  @override
  String get docTraceApp => 'названия приложений и устройств';

  @override
  String get docTraceHistory => 'история правок';

  @override
  String get docTracePaths => 'пути к папкам';

  @override
  String get docTracePreview => 'картинка предпросмотра';

  @override
  String get docTraceTags => 'данные трека';

  @override
  String get docTracePhotoDetails => 'данные фото';

  @override
  String get docTraceOther => 'другие скрытые данные';

  @override
  String get docListSep => ', ';

  @override
  String docCleanedLine(String list) {
    return 'Очищено перед отправкой: $list';
  }

  @override
  String get docSendAsItIsTitle => 'Отправить как есть?';

  @override
  String get docCantCleanLine => 'Kryfo не может очистить этот файл. Он уйдёт как есть.';

  @override
  String get docCantCleanLocked => 'Он защищён паролем, поэтому Kryfo не может его очистить. Он уйдёт как есть.';

  @override
  String get docCantCleanSigned => 'Он подписан, и очистка сломала бы подпись. Он уйдёт как есть.';

  @override
  String get docCantCleanPhoto => 'Kryfo не может очистить это фото. Оно уйдёт как есть.';

  @override
  String get docSendAsItIs => 'Отправить как есть';

  @override
  String get deskBarMinimize => 'Свернуть';

  @override
  String get deskBarMaximize => 'Развернуть';

  @override
  String get deskBarRestore => 'Свернуть в окно';

  @override
  String get appearanceSystemBar => 'Системная строка заголовка';

  @override
  String get appearanceSystemBarHint => 'Сработает при следующем запуске Kryfo';

  @override
  String get reactHeart => 'Сердце';

  @override
  String get reactThumbsUp => 'Палец вверх';

  @override
  String get reactLaughing => 'Смех';

  @override
  String get reactSurprised => 'Удивление';

  @override
  String get reactSad => 'Грусть';

  @override
  String get reactFire => 'Огонь';

  @override
  String get reactFokia => 'Fokia';

  @override
  String reactYours(String name) {
    return '$name, ваша';
  }

  @override
  String get reactHoldHint => 'Показать большой эффект';

  @override
  String reactChipYours(String name, String count) {
    return '$name, $count, есть ваша. Нажмите, чтобы убрать';
  }

  @override
  String reactChipTheirs(String name, String count) {
    return '$name, $count. Нажмите, чтобы добавить свою';
  }

  @override
  String get fmtBarLabel => 'Форматирование';

  @override
  String get fmtBold => 'Жирный';

  @override
  String get fmtItalic => 'Курсив';

  @override
  String get fmtUnderline => 'Подчёркнутый';

  @override
  String get fmtStrike => 'Зачёркнутый';

  @override
  String get fmtCode => 'Код';

  @override
  String get fmtSpoiler => 'Спойлер';

  @override
  String get fmtLink => 'Ссылка';

  @override
  String get fmtQuote => 'Цитата';

  @override
  String get fmtList => 'Список';

  @override
  String get fmtLinkHint => 'Вставьте или введите ссылку';

  @override
  String get fmtLinkAdd => 'Добавить ссылку';

  @override
  String get fmtLinkCancel => 'Оставить слова как есть';

  @override
  String get fmtLinkSheetTitle => 'Открыть эту ссылку?';

  @override
  String fmtLinkSheetLine(String words) {
    return 'В тексте написано «$words». На самом деле ссылка ведёт сюда:';
  }

  @override
  String get fmtLinkOpen => 'Открыть';

  @override
  String get fmtLinkCopy => 'Скопировать адрес';

  @override
  String get fmtLinkCopied => 'Адрес скопирован';

  @override
  String get fmtSpoilerHidden => 'Скрытые слова, нажмите, чтобы показать';

  @override
  String get fmtCodeLabel => 'Код';

  @override
  String get fmtCopy => 'Копировать';

  @override
  String get fmtCopied => 'Скопировано';

  @override
  String get fmtCopyCode => 'Копировать код';

  @override
  String get reactHoldPill => 'Удерживайте ❤️ 🔥 😂 или Fokia для большого эффекта';

  @override
  String get fmtTipLead => 'Выделите текст, чтобы оформить его, или наберите';

  @override
  String get fmtTipSamples => '**жирный** _курсив_ ||спойлер||';

  @override
  String get backupTipPill => 'Время от времени делайте резервную копию, на всякий случай';

  @override
  String get linkCheckPillChecking => 'Проверка связи…';

  @override
  String get linkCheckPillRetrying => 'Не удалось проверить, повтор';

  @override
  String get sendSheetOpenInGallery => 'Открыть в галерее';

  @override
  String get pickNotOnPhone => 'Фото не пришло. Если оно только в облаке, сначала открой его в Google Фото.';

  @override
  String get settingsBlockAi => 'Запретить ИИ и скриншоты';

  @override
  String get settingsBlockAiLine => 'Запрещает скриншоты и не даёт Gemini и другим ассистентам читать Kryfo.';

  @override
  String get settingsBlockAiLineDesk => 'Запрещает скриншоты и запись экрана окна Kryfo и не пускает его в Windows Recall.';

  @override
  String get shareOfflineRow => 'Поделиться Kryfo без интернета';

  @override
  String get shareOfflineRowHint => 'Интернет не нужен';

  @override
  String get shareNoKryfoYet => 'У них ещё нет Kryfo?';

  @override
  String get shareGiveOffline => 'Передай без интернета, с телефона на телефон';

  @override
  String get sharePickTitle => 'Поделиться Kryfo';

  @override
  String get sharePickHead => 'Нет интернета?\n*Передай дальше.*';

  @override
  String get sharePickLine => 'Дай Kryfo тому, кто рядом. Без магазина приложений, без интернета, без посредников.';

  @override
  String get shareHow => 'Как';

  @override
  String get sharePhoneToPhone => 'С телефона на телефон';

  @override
  String get shareBest => 'Лучше всего';

  @override
  String get sharePhoneHint => 'Твой телефон создаёт маленький Wi-Fi. Они сканируют и скачивают.';

  @override
  String get sharePhoneHintOwn => 'Включи точку доступа. Они сканируют и скачивают.';

  @override
  String get shareSendFileHint => 'Quick Share, Bluetooth или любое приложение';

  @override
  String get shareUsb => 'Сохранить на флешку или SD-карту';

  @override
  String get shareUsbHint => 'Для того, кого увидишь позже';

  @override
  String get shareYourWords => '4 слова твоего Kryfo';

  @override
  String get shareTheirsShowSame => 'Их Kryfo покажет те же 4 слова после установки.';

  @override
  String sharePickFoot(String version, String size) {
    return 'Kryfo $version · $size · для телефонов на Android. iPhone ставит приложения только из App Store.';
  }

  @override
  String shareMb(int mb) {
    final intl.NumberFormat mbNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String mbString = mbNumberFormat.format(mb);

    return '$mbString МБ';
  }

  @override
  String get shareStepOneTheirs => 'Шаг 1 из 2 · их телефон';

  @override
  String get shareMakingWifi => 'Создаю маленький Wi-Fi';

  @override
  String get shareMakingWifiLine => 'Только для этого телефона и их. Пара секунд.';

  @override
  String get shareScanToJoin => 'Сканируй, чтобы подключиться к моему Wi-Fi';

  @override
  String get shareQrJoinLabel => 'QR-код для подключения к Wi-Fi';

  @override
  String get shareNetwork => 'Сеть';

  @override
  String get sharePassword => 'Пароль';

  @override
  String get shareOnlyTheseTwo => 'Только для этого телефона и их. Он не подключён к интернету.';

  @override
  String get shareLeftWifi => 'Твой телефон отключился от своего Wi-Fi ради этого. Kryfo использует мобильный интернет, пока ты не остановишь передачу.';

  @override
  String get shareTheyreConnected => 'Они подключились';

  @override
  String get shareStepOneHotspot => 'Шаг 1 из 2 · твоя точка доступа';

  @override
  String get shareTurnOnHotspot => 'Включи точку доступа';

  @override
  String get shareOwnLine => 'В этой версии Android Kryfo не может сам создать Wi-Fi. Это один переключатель в настройках.';

  @override
  String get shareOpenHotspotSettings => 'Открыть настройки точки доступа';

  @override
  String get shareOwnStep2 => 'Включи точку доступа Wi-Fi';

  @override
  String get shareOwnStep3 => 'Вернись в Kryfo';

  @override
  String get shareHotspotOn => 'Точка доступа включена';

  @override
  String get shareWaitingHotspot => 'Жду точку доступа';

  @override
  String get shareOwnJoinLine => 'Они подключаются через свои настройки Wi-Fi, с именем и паролем из твоих настроек. Если у тебя включён мобильный интернет, они могут им пользоваться, пока подключены.';

  @override
  String get shareStepTwo => 'Шаг 2 из 2 · их камера';

  @override
  String get shareScanToDownload => 'Сканируй, чтобы скачать';

  @override
  String get shareQrPageLabel => 'QR-код для скачивания Kryfo';

  @override
  String shareOrOpen(String link) {
    return 'Или открой $link';
  }

  @override
  String get shareWhileOpen => 'Код работает, пока этот экран открыт.';

  @override
  String shareDownloadsDone(int count) {
    return 'Скачано полностью';
  }

  @override
  String shareDownloading(int done, int total) {
    final intl.NumberFormat doneNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String doneString = doneNumberFormat.format(done);
    final intl.NumberFormat totalNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Скачивание · $doneString из $totalString МБ';
  }

  @override
  String get shareReadyNext => 'Готово для следующего';

  @override
  String get shareWaitingThem => 'Ждём их';

  @override
  String get shareTheirsWillShow => 'Их Kryfo покажет';

  @override
  String get shareCheckTogether => 'Проверить вместе';

  @override
  String get shareKeepOpen => 'Не закрывай этот экран, пока они не закончат.';

  @override
  String get shareStop => 'Остановить';

  @override
  String get shareCheckTitle => 'Проверить 4 слова';

  @override
  String get shareSameWords => 'Те же *4 слова?*';

  @override
  String get shareSameOk => '4 слова помогают заметить путаницу. Чтобы быть уверенным, что копия настоящая, делись через свой Wi-Fi или по кабелю.';

  @override
  String get shareSameBad => 'Слова другие: скажи не пользоваться ею и удалить.';

  @override
  String get shareBackToSharing => 'Вернуться к передаче';

  @override
  String get shareDoneHead => 'Kryfo *передан*';

  @override
  String shareDoneLine(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString человека получили его от тебя.',
      many: '$countString человек получили его от тебя.',
      few: '$countString человека получили его от тебя.',
      one: '$countString человек получил его от тебя.',
    );
    return '$_temp0 Попроси проверить 4 слова, прежде чем пользоваться.';
  }

  @override
  String get shareDoneOwn => 'Передача выключена. Точка доступа ещё включена, выключи её, когда закончишь.';

  @override
  String get shareNothingKept => 'Ничего о том, кто скачал, не сохраняется.';

  @override
  String get shareWifiOffKept => 'Маленький Wi-Fi снова выключен. Ничего о том, кто скачал, не сохраняется.';

  @override
  String shareCheckVersionLine(String version) {
    return 'У них тоже должно быть Kryfo $version. Версия старее? Попроси удалить её.';
  }

  @override
  String shareRxVersionLine(String version) {
    return 'Это копия Kryfo $version. На экране друга должна быть та же версия.';
  }

  @override
  String sharePageVersion(String version) {
    return 'Это Kryfo $version. При первом запуске он показывает ту же версию.';
  }

  @override
  String get sharePageAfter => 'После установки удали скачанный файл и забудь эту сеть Wi-Fi.';

  @override
  String get shareDeskOwnUnchecked => 'Ещё не сверено с выпуском. Kryfo проверит, как только подключится Tor.';

  @override
  String get shareDeskOwnOther => 'Не совпадает с выпуском, поэтому Kryfo его не раздаёт.';

  @override
  String get shareDeskOwnCheckHead => 'Kryfo раздаёт только проверенные установщики';

  @override
  String get shareWifiOffKryfoKept => 'Маленький Wi-Fi снова выключен. Kryfo ничего не хранит о том, кто скачал.';

  @override
  String get shareShowMyQr => 'Показать мой QR, чтобы добавить меня';

  @override
  String get shareStopped => 'Передача остановлена';

  @override
  String get shareStoppedZero => 'На этот раз никто не скачал. Маленький Wi-Fi снова выключен.';

  @override
  String get shareStoppedZeroOwn => 'На этот раз никто не скачал. Точка доступа ещё включена, выключи её в настройках, когда захочешь.';

  @override
  String get shareStoppedLeft => 'Экран передачи закрылся, поэтому Kryfo остановил передачу. У загрузки, которая шла, было 2 минуты, чтобы закончиться.';

  @override
  String get shareStoppedLock => 'Kryfo заблокировался, поэтому передача остановлена. У загрузки, которая шла, было 2 минуты, чтобы закончиться.';

  @override
  String get shareStoppedGuess => 'Кто-то пробовал слишком много неверных ссылок, поэтому Kryfo остановился для безопасности. Начни заново, чтобы получить новый код.';

  @override
  String get shareStartAgain => 'Начать заново';

  @override
  String get shareFailedHead => 'Телефон не запустил Wi-Fi';

  @override
  String get shareFailedLine => 'Так бывает, когда точка доступа или другая раздача Wi-Fi уже включена. Выключи её и попробуй снова.';

  @override
  String get shareFileInstead => 'Лучше отправить файл приложения';

  @override
  String shareSignedSize(String size) {
    return '$size · подписано Kryfo';
  }

  @override
  String get shareFileLine => 'Quick Share и Bluetooth работают без интернета. После установки проверьте вместе 4 слова.';

  @override
  String get shareChooseApp => 'Выбрать приложение';

  @override
  String get shareUsbLine => 'Вставь флешку или карту и выбери её. Kryfo сохранит файл приложения и короткую заметку с 4 словами.';

  @override
  String get shareUsbNoteHint => '4 слова и как их проверить';

  @override
  String get shareChooseWhere => 'Выбрать место';

  @override
  String get shareUsbPlace => 'флешку или карту';

  @override
  String get shareSaveToUsb => 'Сохранить на USB';

  @override
  String shareCopyingTo(String place) {
    return 'Kryfo копируется: $place';
  }

  @override
  String get shareKeepPlugged => 'Не вынимай, пока не закончится.';

  @override
  String shareSavedTo(String place) {
    return 'Сохранено: *$place*';
  }

  @override
  String get shareSavedLater => 'Тому, кто получит это позже: установи приложение и проверь, что его 4 слова совпадают с заметкой.';

  @override
  String shareNoSpace(String place) {
    return 'Мало места: $place';
  }

  @override
  String shareNoSpaceLine(String need, String free) {
    return 'Kryfo нужно там $need. Свободно $free.';
  }

  @override
  String get shareSaveFailed => 'Kryfo не смог сохранить туда';

  @override
  String get shareSaveFailedLine => 'Возможно, флешку или карту вынули. Попробуй снова или выбери другое место.';

  @override
  String get shareChooseAnother => 'Выбрать другое место';

  @override
  String shareNoteTitle(String version) {
    return 'Kryfo $version для Android';
  }

  @override
  String shareNoteHow(String file) {
    return 'Установи $file и открой. При первом запуске Kryfo показывает 4 слова. Они должны быть такими:';
  }

  @override
  String get shareNoteSame => 'Каждая копия с F-Droid, GitHub и kryfo.app показывает эти же слова. Слова другие? Не пользуйся. Удали.';

  @override
  String shareWordsSaid(String words) {
    return '4 слова: $words';
  }

  @override
  String get sharePageFriend => 'С тобой делятся Kryfo. Интернет не нужен.';

  @override
  String sharePageDownload(String size) {
    return 'Скачать Kryfo · $size';
  }

  @override
  String get sharePageForAndroid => 'Для телефонов на Android';

  @override
  String get sharePageForAndroidNewer => 'Для телефонов на Android. Этот файл для новых телефонов. Если старый телефон пишет «Приложение не установлено», возьми Kryfo позже на kryfo.app или в F-Droid.';

  @override
  String get sharePageThen => 'Потом';

  @override
  String get sharePageStep1 => 'Если браузер спросит, нажми «Сохранить»';

  @override
  String get sharePageStep2 => 'Открой файл и разреши установку из этого браузера';

  @override
  String get sharePageStep3 => 'Открой Kryfo и сверь 4 слова с тем, кто делится';

  @override
  String get sharePageWordsLabel => 'Kryfo того, кто делится, показывает эти 4 слова';

  @override
  String get sharePageWordsLine => 'Kryfo показывает их при первом запуске. Слова другие? Не пользуйся. Удали.';

  @override
  String sharePageVerifier(String start, String end) {
    return 'Есть AppVerifier? Отпечаток начинается с $start и заканчивается на $end.';
  }

  @override
  String get sharePageIosA => 'На этой странице Kryfo для телефонов на Android.';

  @override
  String get sharePageIosB => 'iPhone ставит приложения только из App Store.';

  @override
  String get shareRxIsReal => 'Это настоящий Kryfo?';

  @override
  String get shareRxCompare => 'Сравни эти *4 слова*';

  @override
  String get shareRxLine => 'Тот, кто поделился, видит те же 4 слова. Они помогают заметить путаницу. Чтобы быть уверенным, что копия настоящая, получай её через собственный Wi-Fi друга или по кабелю.';

  @override
  String get shareRxSigned => 'Те же слова на любой копии для Android из F-Droid, GitHub и kryfo.app';

  @override
  String get shareRxDifferent => 'Слова другие? Не пользуйся. Удали и возьми Kryfo заново.';

  @override
  String get shareRxTheyDont => 'Не совпадают';

  @override
  String get shareRxTheyMatch => 'Совпадают';

  @override
  String get shareRxWelcome => 'Добро пожаловать в *Kryfo*';

  @override
  String get shareRxWelcomeLine => 'Слова совпадают. Давай настроим.';

  @override
  String get shareRxSetUp => 'Настроить Kryfo';

  @override
  String get shareGiveOfflinePc => 'Дай им Kryfo без интернета, с этого компьютера';

  @override
  String get shareKryfoWindows => 'Kryfo для Windows';

  @override
  String get shareKryfoLinux => 'Kryfo для Linux';

  @override
  String get shareKryfoAndroid => 'Kryfo для телефонов Android';

  @override
  String get shareDeskPickLine => 'Дай Kryfo людям рядом, прямо с этого компьютера. Без магазина приложений, без посредников.';

  @override
  String get shareDeskSmallWifi => 'Создать маленький Wi-Fi';

  @override
  String get shareDeskSmallHintWin => 'Только для этого компьютера и их, самый надёжный способ в общественных местах. Если Windows не сможет, откроем её настройки хот-спота.';

  @override
  String get shareDeskSmallHintLinux => 'Только для этого компьютера и их, самый надёжный способ в общественных местах.';

  @override
  String get shareDeskLan => 'В этом Wi-Fi или сети';

  @override
  String get shareDeskLanHint => 'Для других компьютеров. Они открывают ссылку и скачивают.';

  @override
  String get shareDeskLanPhones => 'Телефоны Android получают его через маленький Wi-Fi или флешку, так что никто в этой сети не подменит файл.';

  @override
  String get shareDeskLanPhonesUsb => 'Телефоны Android получают его через флешку, так что никто в этой сети не подменит файл.';

  @override
  String get sharePageAndroidLan => 'Этот компьютер даёт Kryfo для Android только через свой Wi-Fi или флешку, так что никто в общей сети не подменит файл. Попроси у друга одно из двух.';

  @override
  String get shareDeskReplaceHead => 'Заменить файлы с тем же именем?';

  @override
  String get shareDeskReplaceLine => 'В этой папке уже есть файлы с такими именами. Копии Kryfo встанут на их место.';

  @override
  String get shareDeskReplace => 'Заменить';

  @override
  String get shareDeskUsb => 'Сохранить на флешку или в папку';

  @override
  String get shareDeskWhat => 'Что раздаёт этот компьютер';

  @override
  String get shareDeskReady => 'Готово';

  @override
  String get shareDeskNoCopy => 'На этом компьютере пока нет копии установщика';

  @override
  String get shareDeskAndroidRow => 'Телефоны Android';

  @override
  String get shareDeskAndroidGet => 'Пока нет на этом компьютере. Скачай один раз, через Tor.';

  @override
  String get shareDeskMakingLine => 'Только для этого компьютера и их телефона. Пару секунд.';

  @override
  String get shareDeskOnlyTwo => 'Только для этого компьютера и их телефона. Он не подключён к интернету.';

  @override
  String get shareDeskOnlineLine => 'Только для этого компьютера и их телефона. Пока они подключены, они могут пользоваться интернетом этого компьютера.';

  @override
  String get shareDeskLeftWifi => 'Ради этого компьютер отключился от своего Wi-Fi. Он подключится снова, когда ты закончишь раздавать.';

  @override
  String get shareDeskStepWin => 'Шаг 1 из 2 · хот-спот Windows';

  @override
  String get shareDeskTurnOnWin => 'Включи мобильный хот-спот в Windows';

  @override
  String get shareDeskWinLine => 'Wi-Fi этого компьютера не может создать сеть для Kryfo. Windows может, одним переключателем.';

  @override
  String get shareDeskWinStep2 => 'Включи мобильный хот-спот';

  @override
  String get shareDeskWinOn => 'Мобильный хот-спот включён';

  @override
  String get shareDeskWinWaiting => 'Жду мобильный хот-спот';

  @override
  String get shareDeskWinJoin => 'Они подключаются по имени и паролю, которые там показывает Windows. Если компьютер в сети, они могут пользоваться его интернетом, пока подключены.';

  @override
  String get shareDeskOnWifi => 'В этом Wi-Fi';

  @override
  String get shareDeskFirewall => 'Windows спрашивает, пустить ли Kryfo в эту сеть. Выбери частные сети.';

  @override
  String get shareDeskOnlyNetwork => 'Только в этой сети. Из интернета недоступно.';

  @override
  String get shareDeskOnlySmall => 'Только в этом маленьком Wi-Fi.';

  @override
  String get shareDeskNewLink => 'Ссылка новая каждый раз, когда ты это открываешь.';

  @override
  String get shareDeskPublicHint => 'В кафе или другом общественном Wi-Fi лучше создай маленький Wi-Fi или возьми флешку.';

  @override
  String get shareDeskPublicHintUsb => 'В кафе или другом общественном Wi-Fi лучше возьми флешку.';

  @override
  String get shareDeskCanGet => 'Что можно получить · сверьте 4 слова';

  @override
  String shareDeskStartsWith(String command, String hex) {
    return '$command начинается с $hex';
  }

  @override
  String get shareDeskSameAndroid => 'Те же слова на любой копии для Android из F-Droid, GitHub и kryfo.app';

  @override
  String shareDeskPhonesSee(String name) {
    return 'Телефоны, открывшие ссылку, видят «На этом компьютере только $name».';
  }

  @override
  String get shareDeskKeepOpen => 'Не закрывай это окно, пока они не закончат.';

  @override
  String get shareDeskBlockedHead => 'Другое устройство не может достучаться до этого компьютера';

  @override
  String get shareDeskBlockedWin => 'Проверьте, что вы в одном Wi-Fi. Если Windows спрашивала про Kryfo, разреши его в частных сетях.';

  @override
  String get shareDeskBlockedLinux => 'Возможно, файрвол на этом компьютере блокирует Kryfo. Разреши его или возьми флешку.';

  @override
  String get shareDeskUseUsb => 'Лучше взять флешку';

  @override
  String get shareDeskUseUsbShort => 'Взять флешку';

  @override
  String get shareDeskPublicHead => 'Эта сеть не подходит для раздачи';

  @override
  String get shareDeskPublicLine => 'Здесь этот компьютер доступен из интернета, поэтому Kryfo не открывает тут страницу. Лучше создай маленький Wi-Fi или возьми флешку.';

  @override
  String get shareDeskPublicLineUsb => 'Здесь этот компьютер доступен из интернета, поэтому Kryfo не открывает тут страницу. Лучше возьми флешку.';

  @override
  String get shareDeskOfflineHead => 'Этот компьютер не подключён ни к одной сети';

  @override
  String get shareDeskOfflineLine => 'Подключись к Wi-Fi, создай маленький Wi-Fi или возьми флешку.';

  @override
  String get shareDeskOfflineLineUsb => 'Подключись к Wi-Fi или к сети, или возьми флешку.';

  @override
  String get shareDeskFailedHead => 'Этот компьютер не запустил Wi-Fi';

  @override
  String get shareDeskFailedLine => 'Его Wi-Fi может быть занят или выключен. Попробуй ещё раз или раздай в этом Wi-Fi.';

  @override
  String get shareDeskNoPageHead => 'Kryfo не смог открыть свою страницу';

  @override
  String get shareDeskNoPageLine => 'Попробуй ещё раз. Если повторится, возьми флешку.';

  @override
  String get shareDeskPageOff => 'Страница выключена, её порт закрыт.';

  @override
  String get shareDeskWinOffLine => 'Страница Kryfo выключена. Когда закончишь, выключи мобильный хот-спот в настройках Windows.';

  @override
  String get shareDeskStoppedZero => 'В этот раз никто не скачал. Страница выключена, её порт закрыт.';

  @override
  String get shareDeskUsbLine => 'Выбери, что сохранить, потом флешку или папку. К файлам добавится короткая заметка с 4 словами.';

  @override
  String get shareDeskNoteHint => '4 слова и команды для хеша';

  @override
  String get shareDeskTotal => 'Всего';

  @override
  String get shareDeskChooseFolder => 'Выбрать папку';

  @override
  String get shareDeskOpenFolder => 'Открыть папку';

  @override
  String get shareDeskSavedLater => 'Тому, кто получит позже: перед запуском сверь 4 слова или хеш файла с заметкой.';

  @override
  String get shareDeskSpaceFewer => 'Сними отметку с файла или выбери другое место.';

  @override
  String get shareDeskSpaceOther => 'Выбери другое место.';

  @override
  String get shareDeskPickFewer => 'Выбрать меньше файлов';

  @override
  String shareDeskNoteTitle(String version) {
    return 'Kryfo $version, передано без интернета';
  }

  @override
  String get shareDeskNoteCheck => 'Проверь файл перед запуском или установкой. SHA-256 хеш файла для компьютера начинается с тех же знаков, что ниже. Файл для Android показывает свои 4 слова, когда Kryfo открывается впервые.';

  @override
  String get shareDeskNoCopyHead => 'На этом компьютере пока нет копии его установщика';

  @override
  String get shareDeskNoCopyWin => 'Kryfo сохраняет её, когда его ставят из установочного файла. У zip и старых установок её нет.';

  @override
  String get shareDeskNoCopyLinux => 'Kryfo сохраняет её, когда install.sh получает tar.gz, из которого он пришёл.';

  @override
  String get shareDeskStillAndroid => 'Он всё равно может раздать Kryfo для телефонов Android.';

  @override
  String get shareDeskGetAndroidLine => 'Он сможет раздать Kryfo для телефонов Android, когда ты его скачаешь через Tor.';

  @override
  String get shareDeskGetAndroid => 'Скачать версию для Android';

  @override
  String get shareDeskOtherTitle => 'Скачать другие версии';

  @override
  String get shareDeskOtherHead => 'Скачай их *через Tor*';

  @override
  String get shareDeskOtherHeadRunning => 'Скачиваю *через Tor*';

  @override
  String get shareDeskOtherLine => 'Со страницы релизов Kryfo. Каждый файл сверяется с контрольными суммами и ключом подписи Kryfo, прежде чем его сохранить.';

  @override
  String get shareDeskOtherKeep => 'Пока можно и дальше пользоваться Kryfo.';

  @override
  String get shareDeskOtherTor => 'Только файлы этой версии Kryfo. Ничего не начинается само.';

  @override
  String shareDeskAlready(String size) {
    return 'Уже на этом компьютере · $size';
  }

  @override
  String get shareDeskAndroidMost => 'Android · большинство телефонов';

  @override
  String get shareDeskAndroidOlder => 'Android · старые телефоны';

  @override
  String get shareDeskMostHint => 'Файл поменьше, для большинства телефонов';

  @override
  String get shareDeskChecked => 'Проверено';

  @override
  String get shareDeskNext => 'Следующий';

  @override
  String get shareDeskNotKept => 'Не сохранён';

  @override
  String get shareDeskConnecting => 'Подключаюсь через Tor';

  @override
  String shareDeskOf(int done, String total) {
    return '$done из $total';
  }

  @override
  String get shareDeskFetchSig => 'Не подписан Kryfo, поэтому удалён';

  @override
  String get shareDeskFetchHash => 'Не совпал с контрольными суммами Kryfo, поэтому удалён';

  @override
  String get shareDeskFetchSpace => 'Не хватает места на этом компьютере';

  @override
  String get shareDeskFetchNet => 'Связь прервалась. Попробуй ещё раз, продолжим с того же места.';

  @override
  String get shareDeskStoppedGetting => 'Остановлено. Попробуй ещё раз, продолжим с того же места.';

  @override
  String get shareDeskGetThem => 'Скачать';

  @override
  String get shareDeskStopGetting => 'Остановить скачивание';

  @override
  String sharePageDownloadNamed(String name, String size) {
    return 'Скачать $name · $size';
  }

  @override
  String get sharePageAlsoHere => 'Ещё здесь:';

  @override
  String get sharePageBeforeRun => 'Перед запуском';

  @override
  String get sharePageCheckPs => 'Проверь файл в PowerShell:';

  @override
  String get sharePageCheckTerm => 'Проверь файл в терминале:';

  @override
  String sharePageHashStarts(String hex) {
    return 'Хеш начинается с $hex. На экране твоего друга то же самое, вместе с этими 4 словами:';
  }

  @override
  String get sharePageSmartScreen => 'Windows может сказать, что защитила компьютер. Выбери «Подробнее», потом «Выполнить в любом случае».';

  @override
  String get sharePageDiffStart => 'Начало другое? Не запускай. Удали файл.';

  @override
  String sharePageOnlyComputer(String name) {
    return 'На этом компьютере только $name.';
  }

  @override
  String get sharePageAskAndroid => 'Попроси друга сначала скачать версию для Android или прислать тебе файл приложения другим способом.';

  @override
  String get shareRxBadHead => 'Не пользуйся этой копией';

  @override
  String get shareRxBadLine => 'Удали её сейчас. Потом возьми Kryfo на kryfo.app, в F-Droid или у того, кому доверяешь.';

  @override
  String get shareRxDelete => 'Удалить это приложение';

  @override
  String get shareRxCompareAgain => 'Сравнить ещё раз';

  @override
  String get shareRxRedHead => 'Эта копия не подписана Kryfo';

  @override
  String get shareRxRedLine => 'Её 4 слова не совпадают со словами Kryfo. Не пользуйся. Удали и возьми Kryfo заново.';

  @override
  String shareRxRedCard(String words) {
    return 'Слова Kryfo: $words, на каждой копии с F-Droid, GitHub и kryfo.app.';
  }

  @override
  String get shareAppFile => 'Отправить файл приложения';

  @override
  String get shareWordsAskLine => 'Попроси прочитать вслух 4 слова, которые показывает их Kryfo. Вот твои.';

  @override
  String mediaSetPhotosSaved(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Сохранено $n фото',
      many: 'Сохранено $n фото',
      few: 'Сохранено $n фото',
      one: 'Сохранено $n фото',
    );
    return '$_temp0';
  }

  @override
  String mediaSetVideosSaved(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Сохранено $n видео',
      many: 'Сохранено $n видео',
      few: 'Сохранено $n видео',
      one: 'Сохранено $n видео',
    );
    return '$_temp0';
  }

  @override
  String mediaSetItemsSaved(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Сохранено фото и видео: $n',
    );
    return '$_temp0';
  }

  @override
  String mediaSetSavedSome(String saved, String total) {
    return 'Сохранено $saved из $total. Открой остальные в просмотре, чтобы сохранить их.';
  }

  @override
  String photoQualityAbout(String size) {
    return 'около $size';
  }

  @override
  String get voiceHowTitle => 'Как это работает';

  @override
  String get voiceHowWhat => 'Голосовые сообщения превращаются в текст прямо под каждым из них.';

  @override
  String get voiceHowHere => 'Всё работает на этом телефоне, даже без интернета. Ничего из услышанного никуда не отправляется.';

  @override
  String get voiceHowHereDesk => 'Всё работает на этом компьютере, даже без интернета. Ничего из услышанного никуда не отправляется.';

  @override
  String voiceHowSize(String size) {
    return 'Речевая модель Whisper весит около $size. Благодаря этому она понимает много языков без интернета. Скачивается один раз, только по Wi-Fi, если ты это не изменишь.';
  }

  @override
  String voiceHowDelete(String model) {
    return 'Чтобы удалить её, нажми на корзину рядом с «$model». Готовые расшифровки останутся.';
  }

  @override
  String deskCatchUpOne(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n новых сообщения',
      many: '$n новых сообщений',
      few: '$n новых сообщения',
      one: '$n новое сообщение',
    );
    return '$_temp0';
  }

  @override
  String deskCatchUpMany(int count, String m, String c) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Новых сообщений: $m, в $c чатах',
      many: 'Новых сообщений: $m, в $c чатах',
      few: 'Новых сообщений: $m, в $c чатах',
      one: 'Новых сообщений: $m, в $c чате',
    );
    return '$_temp0';
  }

  @override
  String get desktopCloseRow => 'Когда я закрываю окно';

  @override
  String get desktopCloseKeep => 'Работать дальше';

  @override
  String get desktopCloseQuit => 'Закрыть Kryfo';

  @override
  String get desktopCloseKeepLine => 'Kryfo остаётся в трее, и сообщения продолжают приходить.';

  @override
  String get desktopCloseQuitLine => 'Kryfo закрывается. Сообщения придут, когда ты снова его откроешь.';

  @override
  String get desktopStartRowWindows => 'Запускать Kryfo вместе с Windows';

  @override
  String get shareInChat => 'Отправить в чате Kryfo';

  @override
  String get shareInChatHint => 'Контакту с последней версией Kryfo, который сможет передать дальше';

  @override
  String get shareChatLimit => 'Файлы до 50 МБ. Больше может быть только собственный файл приложения Kryfo.';

  @override
  String shareChatAppTitle(String version) {
    return 'Kryfo $version для Android';
  }

  @override
  String get shareChatAppPlain => 'Kryfo для Android';

  @override
  String get shareChatNeedsLatest => 'Нужна последняя версия Kryfo';

  @override
  String shareChatNeedsLatestLine(String name) {
    return '$name: нужна последняя версия Kryfo. После обновления попробуй снова.';
  }

  @override
  String get shareChatUnknown => 'Kryfo узнаёт версию из сообщений собеседника';

  @override
  String shareChatUnknownLine(String name) {
    return 'Kryfo узнаёт версию из сообщений. Когда $name напишет тебе, попробуй снова.';
  }

  @override
  String get shareChatCantTake => 'Их Kryfo не может принимать файлы приложения';

  @override
  String get shareChatOnPhone => 'Откройте его на телефоне';

  @override
  String get shareChatNotSent => 'Kryfo не смог подтвердить подпись этой копии, поэтому она остаётся здесь.';

  @override
  String shareChatSending(int done, int total) {
    return 'Отправка · $done из $total МБ';
  }

  @override
  String shareChatDownload(String size) {
    return 'Скачать · $size';
  }

  @override
  String shareChatProgress(int done, int total) {
    return '$done из $total МБ';
  }

  @override
  String shareChatNoSpace(String need, String free) {
    return 'Мало места. Нужно $need, свободно $free.';
  }

  @override
  String shareChatWords(String words) {
    return '4 слова: $words';
  }

  @override
  String get shareChatSave => 'Сохранить';

  @override
  String get shareChatPass => 'Передать дальше';

  @override
  String get shareChatInstallLine => 'Сохранённые файлы устанавливаются из приложения «Файлы».';

  @override
  String get shareChatRefused => 'Этот файл не был подписан Kryfo, поэтому Kryfo его удалил.';

  @override
  String get linkConfirmTitle => 'Подтвердите на телефоне';

  @override
  String get linkConfirmLine => 'Откройте Kryfo на телефоне. Как только он подтвердит, что этот компьютер всё ещё связан, сообщения будут уходить отсюда.';

  @override
  String get devicesLinkOwnWarning => 'Связывайте только свой компьютер, который сейчас перед вами. Любой, кого вы свяжете, сможет читать и отправлять все ваши сообщения.';

  @override
  String get devicesNewComputerNotice => 'Связан новый компьютер';

  @override
  String get devicesNewComputerShade => 'Он может читать и отправлять ваши сообщения. Если он не ваш, откройте Kryfo и удалите его.';

  @override
  String get notesSyncedWithDevices => 'Синхронизировано с вашими устройствами';

  @override
  String pcUpdateReadyTitle(String version) {
    return 'Kryfo $version готов';
  }

  @override
  String get pcUpdateReadyLine => 'Скачано и проверено. Kryfo перезапустится, чтобы обновиться.';

  @override
  String get pcUpdateNow => 'Обновить';

  @override
  String get pcUpdateLater => 'Позже';

  @override
  String get pcUpdateRefused => 'Эта загрузка не совпала с подписанным выпуском, поэтому ничего не установлено. Скачайте Kryfo со страницы загрузки.';

  @override
  String get pcUpdateNoFolder => 'Kryfo не может обновить свою папку здесь. Новая версия есть на странице загрузки.';

  @override
  String get pcUpdateCouldNotStart => 'Не удалось начать обновление. Попробуйте ещё раз чуть позже.';

  @override
  String get findNameRow => 'Найти по @name';

  @override
  String get findNameRowLine => 'Найдите человека по публичному имени';

  @override
  String get findNameHint => 'name';

  @override
  String get findNameShort => 'Введите не меньше 3 букв или цифр';

  @override
  String get settingsCantStop => 'Что Kryfo не может остановить';

  @override
  String get cantStopLede => 'Каждая функция Kryfo делает то, что обещает. Здесь сказано, где заканчивается каждая.';

  @override
  String get cantStopShotsHead => 'Запрет скриншотов в чатах, группах и комнатах';

  @override
  String get cantStopShotsA11y => 'Приложения, которым ты разрешил читать экран (спецвозможности), по-прежнему могут читать чат.';

  @override
  String get cantStopShotsMod => 'Телефон с root или изменённой системой, или копия Kryfo, изменённая так, чтобы не соблюдать запрет.';

  @override
  String get cantStopShotsDesk => 'На компьютерах с Linux скриншоты запретить нельзя. На Windows это делает «Запретить ИИ и скриншоты».';

  @override
  String get cantStopAiHead => 'Запретить ИИ и скриншоты';

  @override
  String get cantStopAiA11y => 'На Android с 8 по 13 приложения, которым ты дал доступ к экрану (спецвозможности), по-прежнему могут читать Kryfo. С Android 14 это могут только настоящие спецвозможности вроде TalkBack.';

  @override
  String get cantStopAiGemini => 'Новая автоматизация экрана в Gemini (Android 16, некоторые телефоны Pixel и Galaxy) работает только в приложениях, которые ты выбрал, и Kryfo среди них нет. Мы пока не смогли её проверить.';

  @override
  String get cantStopAiKeyboard => 'Приложение клавиатуры видит, что ты печатаешь, в Kryfo, как и в любом приложении. Пользуйся клавиатурой, которой доверяешь.';

  @override
  String get cantStopAiDesk => 'На Windows Recall и захват экрана запрещены. Linux не может их запретить.';

  @override
  String get cantStopIconHead => 'Скрыть значок приложения';

  @override
  String get cantStopIconApps => 'Другие приложения на твоём телефоне по-прежнему видят, что Kryfo установлен.';

  @override
  String get cantStopIconAndroid => 'Собственные окна и запросы Android могут показывать его название.';

  @override
  String get cantStopDeviceHead => 'Удалить связанное устройство';

  @override
  String get cantStopDeviceKept => 'Устройство, которое кто-то взломал, может сохранить сообщения, которые на нём уже есть.';

  @override
  String get cantStopCleanHead => 'Очистка фото и видео';

  @override
  String get cantStopCleanMarks => 'Невидимые водяные знаки и собственный отпечаток сенсора камеры остаются в снимке.';

  @override
  String get cantStopCleanShown => 'То, что видно на снимке (лица, места, отражения), тоже остаётся.';

  @override
  String get cantStopPassHead => 'Кодовая фраза на компьютере';

  @override
  String get cantStopPassGuess => 'Тот, кто скопирует папку Kryfo, может подбирать кодовые фразы на своём компьютере. Четыре и больше случайных слов выдержат, короткая фраза нет.';

  @override
  String get cantStopOnSite => 'Читать на kryfo.app';

  @override
  String get trayVideoDeskLine => 'С компьютера видео уходят в полном качестве.';

  @override
  String get fileNeedsTor => 'Большие файлы идут через Tor. Нажмите, чтобы отправить, когда Tor подключится.';

  @override
  String get shareKryfoOlder => 'Kryfo для старых телефонов';

  @override
  String get sharePickFirst => 'Выбери первый. Если не установится, попробуй другой.';

  @override
  String shareNameSize(String name, String size) {
    return '$name · $size';
  }

  @override
  String shareGetFirst(String size) {
    return 'Сначала скачать · $size';
  }

  @override
  String get shareOlderHint => 'Для телефонов, где первый не ставится';

  @override
  String get shareFetchSpacePhone => 'На этом телефоне мало места';

  @override
  String shareGetFirstAbout(String size) {
    return 'Сначала скачать · около $size';
  }

  @override
  String get nameOfferTitle => 'Получить @name';

  @override
  String get nameOfferLine => 'Чтобы тебя могли добавить по имени';

  @override
  String get nameOfferYours => 'Твой @name';

  @override
  String handleRemoveLock(Object handle) {
    return '30 дней никто не сможет занять @$handle.';
  }

  @override
  String handleRemoved(Object handle) {
    return '@$handle удалён';
  }

  @override
  String get handleListOff => 'Выкл.: тебя всё равно можно добавить, введя точный @name.';

  @override
  String get handleListOn => 'Вкл.: твой @name появляется, когда кто-то вводит его часть в поиске.';

  @override
  String get handleTakeBack => 'Ты недавно его отпустил. Вернуть его можешь только ты.';

  @override
  String get contactWhoTheyAre => 'Кто это';

  @override
  String get contactWordsAreTheirs => 'Три слова этого человека. Код безопасности подтверждает, что это он.';
}
